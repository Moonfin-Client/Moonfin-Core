// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uighur Uyghur (`ug`).
class AppLocalizationsUg extends AppLocalizations {
  AppLocalizationsUg([String locale = 'ug']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'فىللېر';

  @override
  String get animeMarkerMixed => 'ئارىلاش';

  @override
  String get animeMarkerAnimeCanon => 'ئانىمې كانونى';

  @override
  String get animeMarkerMangaCanon => 'مانگا كانونى';

  @override
  String get animeMarkerSubbed => 'ئاستى خەتلىك';

  @override
  String get animeMarkerDubbed => 'ئاۋاز بېرىلگەن';

  @override
  String get animeMarkerSubbedAndDubbed => 'ئاستى خەتلىك/ئاۋاز بېرىلگەن';

  @override
  String get animeMarkerSubbedShort => 'ئاستى خەت';

  @override
  String get animeMarkerDubbedShort => 'ئاۋازلىق';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'ئاستى خەت/ئاۋازلىق';

  @override
  String get animeMarkerPending => 'ساقلىنىۋاتىدۇ';

  @override
  String get animeMarkerRecap => 'خۇلاسە';

  @override
  String get interfaceLanguage => 'كۆرۈنمە يۈز تىلى';

  @override
  String get systemLanguageDefault => 'سىستېما سۈكۈتتىكىسى';

  @override
  String get signIn => 'تىزىملىتىڭ';

  @override
  String get signingIn => 'كىرىۋاتىدۇ...';

  @override
  String get empty => 'قۇرۇق';

  @override
  String connectingToServer(String serverName) {
    return '$serverName غا ئۇلىنىۋاتىدۇ';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'پارول';

  @override
  String get username => 'ئىشلەتكۈچى ئىسمى';

  @override
  String get email => 'ئېلخەت';

  @override
  String get quickConnectInstruction =>
      'مۇلازىمېتىرنىڭ تور باشقۇرۇش سۇپىسىغا بۇ كودنى كىرگۈزۈڭ:';

  @override
  String get quickConnectScanHint =>
      'ياكى مۇلازىمېتىرىڭىزغا كىرگەن تېلېفون بىلەن بۇنى سكانىرلاڭ';

  @override
  String get quickConnectTapOrScanHint =>
      'تور كۆرگۈچتە تەستىقلاش ئۈچۈن بېسىڭ ياكى باشقا ئۈسكۈنىدە سىكاننېرلاڭ';

  @override
  String get timesUpTitle => 'ۋاقىت توشتى';

  @override
  String get timesUpMessage => 'بۇ ھېساباتنى ھازىر ئىشلەتكىلى بولمايدۇ.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name نىڭ ھېساباتىنى ھازىر ئىشلەتكىلى بولمايدۇ.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes مىنۇتتىن كېيىن قايتا ئېچىلىدۇ',
      one: '1 مىنۇتتىن كېيىن قايتا ئېچىلىدۇ',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'بۈگۈن سائەت $time دىن باشلاپ قايتا ئىشلىتەلەيسىز.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'ئەتە سائەت $time دىن باشلاپ قايتا ئىشلىتەلەيسىز.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return '$day، سائەت $time دىن باشلاپ قايتا ئىشلىتەلەيسىز.';
  }

  @override
  String get waitingForAuthorization => 'ھوقۇقنى ساقلاش ...';

  @override
  String get back => 'قايتىش';

  @override
  String get serverUnavailable => 'مۇلازىمېتىرنى ئىشلەتكىلى بولمايدۇ';

  @override
  String get loginFailed => 'كىرىش مەغلۇب بولدى';

  @override
  String get loginForbidden =>
      'بۇ ھېسابات بىلەن ھازىر كىرىشكە بولمايدۇ. ئۇ رۇخسەت قىلىنغان ۋاقىت سىرتىدا، قۇلۇپلانغان ياكى توختىتىلغان بولۇشى مۇمكىن. كېيىنرەك قايتا سىناڭ ياكى باشقۇرغۇچىدىن سوراڭ.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect نى ئىشلەتكىلى بولمايدۇ: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect نى ئىشلەتكىلى بولمايدۇ ($status): $detail';
  }

  @override
  String get whosWatching => 'كىم كۆرۈۋاتىدۇ؟';

  @override
  String get signedInOnThisDevice => 'بۇ ئۈسكۈنىدە كىرىلگەن';

  @override
  String get pinRequired => 'PIN تەلەپ قىلىنىدۇ';

  @override
  String get passwordRequired => 'پارول تەلەپ قىلىنىدۇ';

  @override
  String continueAsUser(String name) {
    return '$name بولۇپ داۋاملاشتۇرۇش';
  }

  @override
  String switchToUser(String name) {
    return '$name غا ئالماشتۇرۇش';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server دا $user بولۇپ كىرىلگەن';
  }

  @override
  String get accountActive => 'ئاكتىپ';

  @override
  String get profilePictureChange => 'سۈرەتنى ئالماشتۇرۇش';

  @override
  String get profilePictureRemove => 'سۈرەتنى ئۆچۈرۈش';

  @override
  String get profilePictureEditHint => 'پروفىل سۈرىتىنى ئالماشتۇرۇش';

  @override
  String profilePictureUnsupported(String server) {
    return 'بۇ سۈرەتنى $server دا پروفىل سۈرىتى قىلىپ ئىشلەتكىلى بولمايدۇ';
  }

  @override
  String get profilePictureFailed => 'پروفىل سۈرىتىنى يېڭىلىغىلى بولمىدى';

  @override
  String get avatarPickerTitle => 'ئاۋاتار تاللاش';

  @override
  String get avatarPickerSubtitle =>
      'بۇ سۈرەت مۇشۇ مۇلازىمېتىردىكى پروفىل سۈرىتىڭىز بولىدۇ.';

  @override
  String get avatarPickerPeople => 'كىشىلەر';

  @override
  String get avatarPickerAnimals => 'ھايۋانلار';

  @override
  String get avatarPickerUse => 'بۇ ئاۋاتارنى ئىشلىتىش';

  @override
  String get avatarPickerUpdated => 'پروفىل سۈرىتى يېڭىلاندى';

  @override
  String get avatarPickerUploadPhoto => 'رەسىم يۈكلەش';

  @override
  String get avatarPickerNow => 'ھازىر';

  @override
  String get avatarPickerNew => 'يېڭى';

  @override
  String get avatarPickerYourPicture => 'ھازىرقى سۈرىتىڭىز';

  @override
  String get avatarPickerKeepCurrent => 'ھازىرقى سۈرىتىڭىزنى ساقلاپ قېلىش';

  @override
  String get addUser => 'ئىشلەتكۈچى قوشۇڭ';

  @override
  String get selectServer => 'مۇلازىمېتىرنى تاللاڭ';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin نەشرى $version';
  }

  @override
  String get savedServers => 'ساقلانغان مۇلازىمېتىرلار';

  @override
  String get discoveredServers => 'مۇلازىمېتىرنى بايقىدى';

  @override
  String get noneFound => 'تېپىلمىدى';

  @override
  String get unableToConnectToServer => 'مۇلازىمېتىرغا ئۇلىنالمىدى';

  @override
  String get addServer => 'مۇلازىمېتىرنى قوشۇڭ';

  @override
  String get embyConnect => 'Emby ئۇلىنىش';

  @override
  String get removeServer => 'مۇلازىمېتىرنى ئۆچۈرۈڭ';

  @override
  String removeServerConfirmation(String serverName) {
    return '«$serverName» مۇلازىمېتىرلىرىڭىزدىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String get cancel => 'بىكار قىلىش';

  @override
  String get remove => 'چىقىرىۋېتىش';

  @override
  String get connectToServer => 'مۇلازىمېتىرغا ئۇلاڭ';

  @override
  String get serverAddress => 'مۇلازىمېتىر ئادرېسى';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'ئۇلاڭ';

  @override
  String get secureStorageUnavailable => 'بىخەتەر ساقلاشنى ئىشلەتكىلى بولمايدۇ';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin سىستېمىڭىزنىڭ ئاچقۇچلىرىنى زىيارەت قىلالمىدى. كىرىشنى داۋاملاشتۇرغىلى بولىدۇ ، ئەمما ئاچقۇچ ئېچىلمىغۇچە بىخەتەر بەلگە ساقلاشنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get ok => 'ماقۇل';

  @override
  String get settingsAppearanceTheme => 'ئەپ تېمىسى';

  @override
  String get detailScreenStyle => 'تەپسىلات ئېكرانى ئۇسلۇبى';

  @override
  String get detailScreenStyleSubtitle =>
      'كلاسسىك — moonfin نىڭ ئەسلى ئوتتۇرىغا توغرىلانغان ئورۇنلاشتۇرۇلۇشى. زامانىۋى — ماسلىشىشچان كىنو ئۇسلۇبىدىكى ئورۇنلاشتۇرۇلۇش.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName نىڭ ئورۇنلاشتۇرمىسى ئوچۇق چاغدا مۇزىكا، كىتاب ۋە قويۇش تىزىملىكلىرى ئۈچۈن ئىشلىتىلىدۇ';
  }

  @override
  String get detailScreenStyleMoonfin => 'كلاسسىك';

  @override
  String get detailScreenStyleModern => 'زامانىۋى';

  @override
  String get detailScreenStyleSpotlight => 'فوكۇس';

  @override
  String get spotlightMoreActions => 'تېخىمۇ كۆپ مەشغۇلاتلار';

  @override
  String get spotlightCastCrewStudios =>
      'ئارتىسلار، ئىجادىيەت گۇرۇپپىسى ۋە ستۇدىيەلەر';

  @override
  String get spotlightChaptersExtras => 'بابلار ۋە قوشۇمچە مەزمۇنلار';

  @override
  String get spotlightFileDetails => 'ھۆججەت تەپسىلاتلىرى';

  @override
  String get spotlightSimilarRecommendations => 'ئوخشاش ۋە تەۋسىيە قىلىنغانلار';

  @override
  String get spotlightSeasonsEpisodes => 'پەسىل ۋە قىسىملار';

  @override
  String get spotlightMoreEpisodes => 'باشقا قىسىملار';

  @override
  String get spotlightFilmography => 'قاتناشقان فىلىملىرى';

  @override
  String get spotlightCollectionsCard => 'توپلام';

  @override
  String get spotlightPlaylistOrder => 'قويۇش تىزىملىكى تەرتىپى';

  @override
  String get spotlightMoviesAndShows => 'كىنو ۋە يۈرۈشلۈكلەر';

  @override
  String get spotlightSimilarSeerr => 'ئوخشاشلار (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'تەۋسىيەلەر (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئادەم',
      one: '1 ئادەم',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مەلۇمات',
      one: '1 مەلۇمات',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خەتكۈچ',
      one: '1 خەتكۈچ',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئىستۇدىيە',
      one: '1 ئىستۇدىيە',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count باب',
      one: '1 باب',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قوشۇمچە مەزمۇن',
      one: '1 قوشۇمچە مەزمۇن',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پەسىل',
      one: '1 پەسىل',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قىسىم',
      one: '1 قىسىم',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كىنو',
      one: '1 كىنو',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يۈرۈشلۈك فىلىم',
      one: '1 يۈرۈشلۈك فىلىم',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ناخشا',
      one: '1 ناخشا',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تۈر',
      one: '1 تۈر',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئالبوم',
      one: '1 ئالبوم',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توپلام',
      one: '1 توپلام',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئەسەر',
      one: '1 ئەسەر',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'ئىخچام';

  @override
  String get detailScreenStyleStage => 'سەھنە';

  @override
  String get detailScreenStylePremiere => 'تۇنجى قويۇلۇش';

  @override
  String get detailScreenStyleQuickLook => 'تېز كۆرۈش';

  @override
  String get detailScreenStyleFrost => 'قىرو';

  @override
  String get detailScreenStyleMarquee => 'كىنو تاختىسى';

  @override
  String get quickLookOpenFullPage => 'تولۇق بەتنى ئېچىش';

  @override
  String get quickLookBackToClose => 'يېپىش ئۈچۈن قايتىشنى بېسىڭ';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played / $total';
  }

  @override
  String get expandedTabs => 'كېڭەيتىلگەن بەتكۈچلەر';

  @override
  String get expandedTabsSubtitle =>
      'بەتكۈچلەرنى كۆرگەندە مەزمۇنىنى ئۆزلۈكىدىن كۆرسىتىدۇ. تاقىۋەتسىڭىز، ھەر بىر بەتكۈچنى قولدا ئېچىپ-ياپىسىز.';

  @override
  String get showTechnicalDetails => 'تېخنىكىلىق تەپسىلاتلار كۆرسىتىلسۇنمۇ؟';

  @override
  String get showTechnicalDetailsSubtitle =>
      'لەۋھە خۇلاسىسىدە كودېك، ئېنىقلىق ۋە ئېقىم ئۇچۇرلىرىنى كۆرسىتىدۇ';

  @override
  String get detailShowFullDate => 'تولۇق چېسلانى كۆرسىتىش';

  @override
  String get detailShowFullDateSubtitle =>
      'تەپسىلات بەتلىرىدە پەقەت يىلنىلا ئەمەس، تولۇق تارقىتىلغان ياكى قويۇلغان چېسلانى كۆرسىتىدۇ';

  @override
  String get recommendationSystem => 'تەۋسىيە سىستېمىسى';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends يەرلىك ئامبار ئالگورىتمىنى ياكى توردىكى TMDb ئوخشاشلىق ئۆلچەملىرىنى ئىشلىتىڭ. ئەسكەرتىش: توردىكى تەۋسىيەلەرگە Seerr بىرىكمىسى كېرەك.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'مۇلازىمېتىر تەۋسىيەلىرى';

  @override
  String get recommendationSystemTmdb => 'TMDb ئوخشاشلىقى';

  @override
  String get recommendationSystemHybrid => 'ئارىلاش';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'ياش چەكلىمىسى چېكى قوللىنىلسۇنمۇ؟';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moonfin Recommends تەۋسىيەلىرىنى نىشان مېدىيانىڭ ياش چەكلىمىسى بويىچە چەكلەيدۇ';

  @override
  String get interfaceStyle => 'كۆرۈنمە يۈز ئۇسلۇبى';

  @override
  String get interfaceStyleSubtitle =>
      'ئاپتوماتىك ئۈسكۈنىڭىزگە ماسلىشىدۇ. مۇئەييەن كۆرۈنۈشنى تاللاش ئۈچۈن Apple ياكى Material نى تاللاڭ.';

  @override
  String get appIcon => 'ئەپ سىنبەلگىسى';

  @override
  String get appIconClassic => 'كلاسسىك';

  @override
  String get appIconDeepSea => 'چوڭقۇر دېڭىز';

  @override
  String get appIconPearl => 'مەرۋايىت';

  @override
  String get appIconAurora => 'قۇتۇپ نۇرى';

  @override
  String get appIconDusk => 'گۇگۇم';

  @override
  String get appIconEmber => 'چوغ';

  @override
  String get appIconLagoon => 'لاگۇنا';

  @override
  String get appIconGilded => 'ئالتۇن يالىتىلغان';

  @override
  String get appIconNeon => 'نېئون';

  @override
  String get appIconGraphite => 'گرافىت';

  @override
  String get appIconBlossom => 'چېچەك';

  @override
  String get appIconStarlight => 'يۇلتۇز نۇرى';

  @override
  String get appIconAndroidCloses =>
      'سىنبەلگىسىنى ئالماشتۇرۇش ئۈچۈن Moonfin تاقىلىدۇ. ئۇنى يېڭى سىنبەلگىدىن قايتا ئېچىڭ.';

  @override
  String get interfaceStyleAutomatic => 'ئاپتوماتىك';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'كۆرۈنمە يۈز ئورۇنلاشتۇرمىسى';

  @override
  String get interfaceLayoutSubtitle =>
      'بۇ ئۈسكۈنە خاتا تونۇلغاندا، بايقالغان ئورۇنلاشتۇرمىنى ئۆزىڭىز ئۆزگەرتىڭ. ئۆزگىرىشنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن Moonfin نى قايتا قوزغىتىڭ.';

  @override
  String get interfaceLayoutAutomatic => 'ئاپتوماتىك';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'ئۈستەل يۈزى';

  @override
  String get interfaceLayoutPhone => 'تېلېفون';

  @override
  String get glassQuality => 'ئەينەك سۈپىتى';

  @override
  String get oledMode => 'OLED ھالىتى';

  @override
  String get oledModeSubtitle =>
      'قارا رەڭنى چوڭقۇرلاشتۇرۇپ، رەسىملەرنى تېخىمۇ جانلىق كۆرسىتىدۇ. OLED ئېكرانلاردا ئەڭ ياخشى ئۈنۈم بېرىدۇ.';

  @override
  String get oledModeSubtle => 'يېنىك';

  @override
  String get oledModeVivid => 'يارقىن';

  @override
  String get glassQualitySubtitle =>
      'ئاپتوماتىك بۇ ئۈسكۈنىگە ئەڭ ماس ئەينەك ئۈنۈمىنى تاللايدۇ. تولۇق ھەقىقىي گۇڭگالاشتۇرۇشنى ئىشلىتىدۇ؛ يېنىكلىتىلگەن GPU قۇۋۋىتىنى تېجەيدىغان يېنىك ئەينەكنى ئىشلىتىدۇ.';

  @override
  String get glassQualityAuto => 'ئاپتوماتىك';

  @override
  String get glassQualityFull => 'تولۇق';

  @override
  String get glassQualityReduced => 'يېنىكلىتىلگەن';

  @override
  String get performanceMode => 'ئۈنۈم';

  @override
  String get performanceModeSubtitle =>
      'ئاپتوماتىك ھالەت بۇ ئۈسكۈنىنىڭ ئىقتىدارىنى ئۆلچەپ، ئىچكى ساقلىغۇچى ئاز ئۈسكۈنىلەردە بايلىق تېجەيدۇ؛ يەنى ساقلىغۇچتا ئازراق سۈرەت ساقلايدۇ ۋە تەشۋىقات فىلىملىرىنى تۇراقلىق سۈرەت قىلىپ كۆرسىتىدۇ. كېيىنكى قېتىم ئاچقاندا تولۇق كۈچكە ئىگە بولىدۇ.';

  @override
  String get performanceModeAuto => 'ئاپتوماتىك';

  @override
  String get performanceModeStandard => 'ئۆلچەملىك';

  @override
  String get performanceModeReduced => 'يېنىكلىتىلگەن';

  @override
  String get rendererMode => 'رېندېرلىغۇچ';

  @override
  String get rendererModeSubtitle =>
      'ئاپتوماتىك ھالەت Impeller نى راۋان ئىجرا قىلالايدىغان ئۈسكۈنىلەردە Impeller نى، قالغانلىرىدا بولسا Skia نى ئىشلىتىدۇ. جانلاندۇرۇم ياكى سىن نورمال كۆرۈنمىسە Skia نى تاللاڭ. كېيىنكى قېتىم ئاچقاندا كۈچكە ئىگە بولىدۇ.';

  @override
  String get rendererModeAuto => 'ئاپتوماتىك';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'بۇ ئۈسكۈنىدە ئىقتىدار «تۆۋەنلىتىلگەن» قىلىپ تەڭشەلگەنلىكى ئۈچۈن تاقاق';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'بۇ دېتالنى قايتا قوزغىماي Moonfin بىلەن Neon Pulse نى ئالماشتۇرۇڭ';

  @override
  String get customThemeTitle => 'ئىختىيارى تېما';

  @override
  String get customThemeSubtitle =>
      'ئىختىيارى تېمىلار Moonfin نىڭ كۆرۈنۈش ئېلېمېنتلىرىنى ئۆزگەرتىدۇ. ئۇسلۇبىڭىزغا ماس بىرىنى تاللاڭ.';

  @override
  String get keyboardStyle => 'كۇنۇپكا تاختىسى ئۇسلۇبى';

  @override
  String get keyboardStyleDescription =>
      '«سىستېما» تېلېۋىزورىڭىزنىڭ ئۆز كۇنۇپكا تاختىسىنى ئىشلىتىدۇ. «كلاسسىك» Moonfin نىڭ ئەسلى كۇنۇپكا تاختىسى. «ئەينەك» چوڭراق كۇنۇپكىلىق غۇۋا تاختا. «ئاستىغا جايلاشقان» ئېكراننىڭ ئاستى قىسمىنى ئىگىلەپ، يازغانلىرىڭىزنى كۇنۇپكىلارنىڭ ئۈستىدە كۆرسىتىدۇ.';

  @override
  String get keyboardStyleNative => 'سىستېما';

  @override
  String get keyboardStyleClassic => 'كلاسسىك';

  @override
  String get keyboardStyleGlass => 'ئەينەك';

  @override
  String get keyboardStyleDocked => 'ئاستىغا مۇقىملانغان';

  @override
  String get keyboardSpace => 'بوشلۇق';

  @override
  String get keyboardHoldForAccents => 'ئۇرغۇلۇق ھەرپلەر ئۈچۈن بېسىپ تۇرۇڭ';

  @override
  String get keyboardClose => 'تاقاش';

  @override
  String get controller => 'كونتروللىغۇچ';

  @override
  String get gamepadNavigation => 'ئويۇن كونتروللىغۇچى بىلەن باشقۇرۇش';

  @override
  String get gamepadNavigationDescription =>
      'ئۇلانغان ئويۇن كونتروللىغۇچىنىڭ فوكۇس يۆتكىشى ۋە تۈرلەرنى تاللىشىغا يول قويۇش';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'ھازىرقى Moonfin قارىسىڭىز ھەممىڭىز ياخشى كۆرۈپ قالدىڭىز';

  @override
  String get themeNeonPulse => 'نېئون پۇلس';

  @override
  String get themeNeonPulseSubtitle =>
      'Magenta پارقىراقلىقى ، سىئەن تېكىستى ۋە تېخىمۇ كۈچلۈك خروم سېلىشتۇرمىسى بىلەن Synthwave ئۇسلۇبى';

  @override
  String get themeGlass => 'ئەينەك';

  @override
  String get themeGlassSubtitle =>
      'لەيلىمە گىرادىيېنت تەگلىك، تۇمانلاشقان يۈزلەر ۋە Apple كۆكى بېزىكى بار سۇيۇق ئەينەك ئۇسلۇبى';

  @override
  String get theme8BitHero => '8-بىت قەھرىمان';

  @override
  String get theme8BitHeroSubtitle =>
      'قويۇق رەڭ تاختىسى، بۆلەكسىمان گىرۋەكلەر، قاتتىق سايىلەر ۋە پىكسېل خەت نۇسخىسى بار رېترو پىكسېل ئۇسلۇبى';

  @override
  String get embyConnectSignInSubtitle =>
      'Emby ئۇلىنىش ھېساباتىڭىز بىلەن كىرىڭ';

  @override
  String get emailOrUsername => 'ئېلېكترونلۇق خەت ياكى ئىشلەتكۈچى ئىسمى';

  @override
  String get selectAServer => 'مۇلازىمېتىرنى تاللاڭ';

  @override
  String get tryAgain => 'قايتا سىناڭ';

  @override
  String get noLinkedServers =>
      'بۇ Emby ئۇلىنىش ھېساباتىغا ئۇلانغان مۇلازىمېتىر يوق';

  @override
  String get invalidEmbyConnectCredentials => 'ئىناۋەتسىز Emby كىنىشكىنى ئۇلاڭ';

  @override
  String get invalidEmbyConnectLogin =>
      'ئىناۋەتسىز Emby ئۇلىنىش ئىشلەتكۈچى ئىسمى ياكى پارولى';

  @override
  String get embyConnectExchangeNotSupported =>
      'مۇلازىمېتىر Emby Connect ئالماشتۇرۇشنى قوللىمايدۇ';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect ياكى تاللانغان مۇلازىمېتىر بىلەن ئالاقىلاشقاندا تور خاتالىقى';

  @override
  String get signInWithPlex => 'Plex بىلەن كىرىش';

  @override
  String get plexLinkInstructions =>
      'ھەرقانداق ئۈسكۈنىدە plex.tv/link غا كىرىپ، بۇ كودنى كىرگۈزۈڭ';

  @override
  String get plexOpenLink => 'plex.tv/link نى ئېچىش';

  @override
  String get plexWaitingForApproval => 'كودنى تەستىقلىشىڭىزنى ساقلاۋاتىدۇ...';

  @override
  String get plexSignInWithPassword => 'پارول بىلەن كىرىش';

  @override
  String get plexVerificationCode => 'دەلىللەش كودى';

  @override
  String get plexNoServers => 'بۇ ھېساباتتا Plex مۇلازىمېتىرى تېپىلمىدى';

  @override
  String get loadingLinkedServers =>
      'ئۇلانغان مۇلازىمېتىرلارنى يۈكلەۋاتىدۇ ...';

  @override
  String get connectingToServerEllipsis => 'مۇلازىمېتىرغا ئۇلىنىش ...';

  @override
  String get noReachableAddress => 'يەتكىلى بولىدىغان ئادرېس تەمىنلەنمىدى';

  @override
  String get invalidServerExchangeResponse =>
      'مۇلازىمېتىر ئالماشتۇرۇش نۇقتىسىنىڭ ئىناۋەتسىز ئىنكاسى';

  @override
  String unableToConnectTo(String target) {
    return '$target غا ئۇلانغىلى بولمىدى';
  }

  @override
  String get exitApp => 'چىقىش Moonfin?';

  @override
  String get exitAppConfirmation => 'چېكىنىشنى خالامسىز؟';

  @override
  String get exit => 'چىقىش';

  @override
  String get gameMenu => 'تىزىملىك';

  @override
  String get gamePaused => 'ۋاقىتلىق توختىتىلدى';

  @override
  String get gameSaveState => 'ھالەتنى ساقلاش';

  @override
  String get games => 'ئويۇنلار';

  @override
  String get gameLoadState => 'ھالەتنى يۈكلەش';

  @override
  String get gameFastForward => 'تېز ئالدىغا سۈرۈش';

  @override
  String get gameOrientation => 'ئويۇن يۆنىلىشى';

  @override
  String get gameOrientationSubtitle =>
      'ئويۇن ئوينىغان چاغدىكى ئېكران يۆنىلىشى';

  @override
  String get landscape => 'توغرىسىغا';

  @override
  String get portrait => 'تىكىسىگە';

  @override
  String get gameEmulatorSettings => 'ئېمۇلياتور تەڭشەكلىرى';

  @override
  String get gameNoCoreOptions =>
      'بۇ يادرونىڭ تەڭشىگىلى بولىدىغان تاللانمىلىرى يوق.';

  @override
  String get gameHoldToOpenMenu => 'تىزىملىكنى ئېچىش ئۈچۈن بېسىپ تۇرۇڭ';

  @override
  String get gameKeepPlaying => 'داۋاملىق ئويناش';

  @override
  String get gameSaveAndExit => 'ساقلاپ چىقىش';

  @override
  String get gameExitGame => 'ئويۇندىن چىقىش';

  @override
  String get gameSavingBeforeExit => 'ساقلاۋاتىدۇ…';

  @override
  String get gameSaveFailedStillPlaying =>
      'ھالەتنى ساقلىغىلى بولمىدى. ئويۇن داۋاملىشىۋاتىدۇ.';

  @override
  String get gamePlaybackUnsupported =>
      'بۇ ئۈسكۈنە ئويۇن ئوينىتىشنى تېخى قوللىمايدۇ.';

  @override
  String get noHomeRowsLoaded => 'ھېچقانداق ئۆي قۇرلىرىنى يۈكلەشكە بولمايدۇ';

  @override
  String get noHomeRowsHint =>
      'ئاكتىپ ئائىلە بۆلەكلىرىنى يېڭىلاش ياكى ئازايتىشنى سىناپ بېقىڭ.';

  @override
  String get retryHomeRows => 'ئۆي قۇرلىرىنى قايتا سىناڭ';

  @override
  String get guide => 'يېتەكچى';

  @override
  String get recordings => 'خاتىرىلەنگەن پروگراممىلار';

  @override
  String get schedule => 'ۋاقىت جەدۋىلى';

  @override
  String get series => 'تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get noItemsFound => 'ھېچقانداق نەرسە تېپىلمىدى';

  @override
  String get home => 'باش بەت';

  @override
  String get browseAll => 'ھەممىنى كۆرۈڭ';

  @override
  String get genres => 'ژانىرلار';

  @override
  String get collectionPlaceholder => 'يىغىش تۈرلىرى بۇ يەردە كۆرۈنىدۇ';

  @override
  String get browseByLetter => 'خەت ئارقىلىق كۆرۈڭ';

  @override
  String get alphabeticalBrowsePlaceholder => 'ئېلىپبە كۆرۈش بۇ يەردە كۆرۈنىدۇ';

  @override
  String get suggestions => 'تەكلىپ';

  @override
  String get suggestionsPlaceholder =>
      'تەكلىپ قىلىنغان تۈرلەر بۇ يەردە كۆرۈنىدۇ';

  @override
  String get failedToLoadLibraries => 'كۈتۈپخانىلارنى يۈكلىيەلمىدى';

  @override
  String get noLibrariesFound => 'كۈتۈپخانىلار تېپىلمىدى';

  @override
  String get library => 'مېدىيا ئامبىرى';

  @override
  String get displaySettings => 'تەڭشەكلەرنى كۆرسىتىش';

  @override
  String get allGenres => 'بارلىق ژانىرلار';

  @override
  String get noGenresFound => 'ھېچقانداق ژانىر تېپىلمىدى';

  @override
  String failedToLoadFolderError(String error) {
    return 'قىسقۇچ يۈكلىنەلمىدى: $error';
  }

  @override
  String get thisFolderIsEmpty => 'بۇ ھۆججەت قىسقۇچ قۇرۇق';

  @override
  String itemCountLabel(int count) {
    return '$count تۈر';
  }

  @override
  String get failedToLoadFavorites => 'ياقتۇرىدىغانلارنى يۈكلىيەلمىدى';

  @override
  String get retry => 'قايتا سىناڭ';

  @override
  String get noFavoritesYet => 'ياقتۇرىدىغانلار تېخى يوق';

  @override
  String get favorites => 'ياقتۇرىدىغانلار';

  @override
  String totalCountItems(int count) {
    return '$count تۈر';
  }

  @override
  String get continuing => 'داۋاملاشتۇرۇش';

  @override
  String get ended => 'ئاخىرلاشتى';

  @override
  String get seriesStatusUnreleased => 'تېخى چىقمىغان';

  @override
  String get sortAndFilter => 'تەرتىپلەش ۋە سۈزۈش';

  @override
  String get type => 'تىپ';

  @override
  String get sortBy => 'تەرتىپلەش ئاساسى';

  @override
  String get display => 'كۆرسىتىش';

  @override
  String get imageType => 'رەسىم تىپى';

  @override
  String get posterSize => 'ئېلان چوڭلۇقى';

  @override
  String get small => 'كىچىك';

  @override
  String get medium => 'ئوتتۇراھال';

  @override
  String get large => 'چوڭ';

  @override
  String get extraLarge => 'قوشۇمچە چوڭ';

  @override
  String get uiScaleGrandparents => 'بوۋا-مومىلار';

  @override
  String get uiScaleGreatGrandparents => 'چوڭ بوۋا-مومىلار';

  @override
  String get scrollDirection => 'سىيرىش يۆنىلىشى';

  @override
  String get scrollDirectionVertical => 'تىك';

  @override
  String get scrollDirectionHorizontal => 'توغرىسىغا';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ژانىرلار';
  }

  @override
  String get views => 'كۆرۈنۈشلەر';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'پىلاستىنكا سەنئەتكارلىرى';

  @override
  String get artists => 'سەنئەتكارلار';

  @override
  String get bookmarks => 'خەتكۈچلەر';

  @override
  String get noSavedBookmarks =>
      'بۇ ماۋزۇ ئۈچۈن ھازىرغىچە ساقلانغان خەتكۈچ يوق.';

  @override
  String get openBook => 'ئوچۇق كىتاب';

  @override
  String get chapter => 'باب';

  @override
  String get page => 'بەت';

  @override
  String get bookmark => 'خەتكۈچ';

  @override
  String get justNow => 'ھازىر';

  @override
  String minutesAgo(int count) {
    return '$count مىنۇت ئىلگىرى';
  }

  @override
  String hoursAgo(int count) {
    return '$count سائەت ئىلگىرى';
  }

  @override
  String daysAgo(int count) {
    return '$count كۈن ئىلگىرى';
  }

  @override
  String get discoverySubjects => 'بايقاش سۇبيېكتى';

  @override
  String get apply => 'قوللىنىش';

  @override
  String get openLink => 'ئۇلىنىشنى ئېچىڭ';

  @override
  String get scanWithYourPhone => 'تېلېفونىڭىز بىلەن سايىلەڭ';

  @override
  String get audiobookGenres => 'ئۈندىدار ژانىرى';

  @override
  String get scrollLeft => 'سولغا يۆتكەڭ';

  @override
  String get scrollRight => 'ئوڭغا يۆتكەڭ';

  @override
  String get scrollToTop => 'ئەڭ ئۈستىگە قايتىش';

  @override
  String get couldNotLoadGenre => 'ھازىر بۇ ژانىرنى يۈكلىيەلمىدى.';

  @override
  String get continueReading => 'داۋاملىق ئوقۇش';

  @override
  String get savedHighlights => 'ساقلانغان يارقىن نۇقتىلار';

  @override
  String get continueListening => 'داۋاملىق ئاڭلاڭ';

  @override
  String get listen => 'ئاڭلاڭ';

  @override
  String get resume => 'داۋاملاشتۇرۇش';

  @override
  String get failedToLoadLibrary => 'كۈتۈپخانىنى يۈكلىيەلمىدى';

  @override
  String get popularNow => 'ھازىر مودا';

  @override
  String get savedForLater => 'كېيىن ساقلاندى';

  @override
  String get topListens => 'ئەڭ كۆپ ئاڭلانغانلار';

  @override
  String get unreadDiscoveries => 'ئوقۇلمىغان بايقاشلار';

  @override
  String get pickUpAgain => 'قايتا تاللاڭ';

  @override
  String get bookHighlightsDescription =>
      'كىتابلىرىڭىز يارقىن نۇقتىلار ، ياقتۇرىدىغان ياكى ئوقۇش ئىلگىرىلەشلىرى بار.';

  @override
  String get handPickedFromLibrary => 'كۈتۈپخانىڭىزدىن قولدا تاللانغان.';

  @override
  String get handPickedFromListeningQueue =>
      'ئاڭلاش سېپىڭىزدىن قولدا تاللانغان.';

  @override
  String get booksWithHighlights =>
      'يارقىن نۇقتىلار ، ياقتۇرىدىغانلار ياكى ئوقۇش ئىلگىرىلەشلىرى بار كىتابلار.';

  @override
  String get jumpBackNarration => 'ئورنىڭىزنى ئوۋلىماي بايانغا قايتىڭ.';

  @override
  String get unreadBooksReady =>
      'ئوقۇلمىغان كىتابلار كېيىنكى جىمجىت سائەت ئۈچۈن تەييار.';

  @override
  String get quickAccessFavorites =>
      'سىز قايتىپ كەلگەن كىتابلارنى تېز زىيارەت قىلىڭ.';

  @override
  String get searchAudiobooks => 'ئۈندىدارنى ئىزدەڭ';

  @override
  String get searchYourLibrary => 'كۈتۈپخانىڭىزنى ئىزدەڭ';

  @override
  String get pickUpStory => 'سىز قالدۇرغان ھېكايىنى ئېلىڭ';

  @override
  String get savedPlacesChapters =>
      'ساقلىغان جايلىرىڭىز ۋە تاماملانمىغان بابلىرىڭىز';

  @override
  String authorsCount(int count) {
    return '$count ئاپتور';
  }

  @override
  String genresCount(int count) {
    return '$count ژانىر';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% تاماملاندى';
  }

  @override
  String get readyWhenYouAre => 'تەييار بولغاندا تەييار';

  @override
  String get details => 'تەپسىلاتى';

  @override
  String get listeningRoom => 'ئاڭلاش ئۆيى';

  @override
  String get bookmarksAndProgress => 'خەتكۈچ ۋە ئىلگىرىلەش';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'ئوقۇشقا قولايلىق كۆرۈش ئۈچۈن $count ئەسەر تىزىلدى.';
  }

  @override
  String get titles => 'ماۋزۇلار';

  @override
  String get allTitles => 'بارلىق ماۋزۇلار';

  @override
  String get authors => 'ئاپتورلار';

  @override
  String get browseByAuthor => 'ئاپتور تەرىپىدىن كۆرۈڭ';

  @override
  String get browseByGenre => 'ژانىرغا قاراڭ';

  @override
  String get discover => 'بايقاش';

  @override
  String get noBookmarkedItems => 'تېخى خەتكۈچلەنمىگەن تۈرلەر يوق';

  @override
  String get nothingMatchesSection =>
      'بۇ بۆلەككە تېخى ماس كەلمەيدۇ. باشقا بەتكۈچنى سىناپ بېقىڭ ياكى كۈتۈپخانا ماسقەدەملەش ئاخىرلاشقاندىن كېيىن قايتىپ كېلىڭ.';

  @override
  String get audiobooks => 'ئۈندىدار';

  @override
  String noLabelFound(String label) {
    return '$label تېپىلمىدى';
  }

  @override
  String get folder => 'ھۆججەت قىسقۇچ';

  @override
  String get filters => 'سۈزگۈچ';

  @override
  String get readingStatus => 'ئوقۇش ھالىتى';

  @override
  String get playedStatus => 'ئوينىغان ھالەت';

  @override
  String get readStatus => 'ئوقۇ';

  @override
  String get watched => 'كۆرۈلگەن';

  @override
  String get unread => 'ئوقۇمىغان';

  @override
  String get unwatched => 'كۆرۈلمىگەن';

  @override
  String get seriesStatus => 'يۈرۈشلۈك ھالىتى';

  @override
  String get allLibraries => 'بارلىق كۇتۇپخانىلار';

  @override
  String get books => 'كىتابلار';

  @override
  String get latestBooks => 'ئەڭ يېڭى كىتابلار';

  @override
  String get latestAudiobooks => 'ئەڭ يېڭى ئاۋازلىق كىتابلار';

  @override
  String get latestComics => 'ئەڭ يېڭى كومىكسلار';

  @override
  String get comics => 'كومىكلار';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كىتاب',
      one: '1 كىتاب',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'كىتاب';

  @override
  String get bookFormatAudiobook => 'ئاۋازلىق كىتاب';

  @override
  String get bookFormatComic => 'كومىك';

  @override
  String get noBooksFound => 'بۇ ئاپتور ئۈچۈن ھېچقانداق كىتاب تېپىلمىدى.';

  @override
  String get noBooksFoundDescription =>
      'بۇ كۈتۈپخانىدا تېخى ھېچقانداق كىتاب، ئاۋازلىق كىتاب ياكى كومىكس يوق.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% ئوقۇلدى';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time قالدى';
  }

  @override
  String get bookHeroRead => 'ئوقۇش';

  @override
  String get bookHeroListen => 'ئاڭلاش';

  @override
  String get author => 'ئاپتور';

  @override
  String get unknownAuthor => 'نامەلۇم ئاپتور';

  @override
  String get uncategorized => 'تۈرگە ئايرىلمىغان';

  @override
  String get overview => 'ئومۇمىي چۈشەنچە';

  @override
  String get noLibrivoxDescription =>
      'بۇ ماۋزۇ ئۈچۈن LibriVox تەمىنلىگەن ھېچقانداق چۈشەندۈرۈش يوق.';

  @override
  String get readers => 'ئوقۇرمەنلەر';

  @override
  String get openLinks => 'ئۇلىنىشلارنى ئېچىڭ';

  @override
  String get librivoxPage => 'LibriVox بېتى';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS قانىلى';

  @override
  String get downloadZip => 'Zip نى چۈشۈرۈڭ';

  @override
  String sectionCountLabel(int count) {
    return '$count بۆلەك';
  }

  @override
  String firstPublished(int year) {
    return 'تۇنجى نەشرى $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'بۇ ماۋزۇ ئۈچۈن Open Library دىن ئومۇمىي چۈشەنچە يوق.';

  @override
  String get subjects => 'تېما';

  @override
  String get all => 'ھەممىسى';

  @override
  String booksCount(int count) {
    return '$count كىتاب';
  }

  @override
  String get couldNotLoadSubject => 'بۇ تېمىنى ھازىرچە يۈكلىيەلمىدى.';

  @override
  String get audiobookDetails => 'ئۈندىدار تەپسىلاتى';

  @override
  String authorsCountTitle(int count) {
    return '$count ئاپتور';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئاۋازلىق كىتاب',
      one: '1 ئاۋازلىق كىتاب',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ئىز تىزىملىكى';

  @override
  String get itemListPlaceholder => 'تۈر تىزىملىكى بۇ يەردە كۆرۈنىدۇ';

  @override
  String get failedToLoad => 'يۈكلەش مەغلۇپ بولدى';

  @override
  String get delete => 'ئۆچۈرۈش';

  @override
  String get save => 'ساقلاش';

  @override
  String get moreLikeThis => 'بۇنىڭغا ئوخشاش';

  @override
  String get castAndCrew => 'ئارتىسلار ۋە خادىملار';

  @override
  String get collection => 'توپلام';

  @override
  String get episodes => 'بۆلۈملەر';

  @override
  String get nextUp => 'كېيىنكىسى';

  @override
  String get seasons => 'پەسىللەر';

  @override
  String get chapters => 'باب';

  @override
  String get features => 'ئالاھىدە مەزمۇنلار';

  @override
  String get movies => 'كىنولار';

  @override
  String get musicVideos => 'مۇزىكا سىنلىرى';

  @override
  String get other => 'باشقىلىرى';

  @override
  String get discography => 'ئالبوملار';

  @override
  String get similarArtists => 'مۇشۇنىڭغا ئوخشاش سەنئەتكارلار';

  @override
  String get tableOfContents => 'مەزمۇن جەدۋىلى';

  @override
  String get tracklist => 'ئىز قوغلاش تىزىملىكى';

  @override
  String discNumber(int number) {
    return 'دىسكا $number';
  }

  @override
  String get biography => 'تەرجىمىھالى';

  @override
  String get authorDetails => 'ئاپتور تەپسىلاتلىرى';

  @override
  String get noOverviewAvailable => 'بۇ ماۋزۇغا ھازىرچە ئومۇمىي چۈشەنچە يوق.';

  @override
  String get noBiographyAvailable => 'بۇ ئاپتورنىڭ تەرجىمىھالى يوق.';

  @override
  String get unableToLoadAuthorDetails =>
      'ئاپتور تەپسىلاتلىرىنى ھازىرچە يۈكلىيەلمىدى.';

  @override
  String published(int year) {
    return 'نەشرى $year';
  }

  @override
  String get publicationDateUnknown => 'ئېلان قىلىنغان ۋاقتى نامەلۇم';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پەسىل',
      one: '1 پەسىل',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time دە ئاخىرلىشىدۇ';
  }

  @override
  String get items => 'تۈرلەر';

  @override
  String get extras => 'قوشۇمچىلار';

  @override
  String get additionalParts => 'قوشۇمچە بۆلەكلەر';

  @override
  String get behindTheScenes => 'سەھنە ئارقىسى';

  @override
  String get deletedScenes => 'ئۆچۈرۈلگەن كۆرۈنۈشلەر';

  @override
  String get featurettes => 'قىسقا تونۇشتۇرمىلار';

  @override
  String get interviews => 'سۆھبەتلەر';

  @override
  String get scenes => 'كۆرۈنۈشلەر';

  @override
  String get shorts => 'قىسقا فىلىملەر';

  @override
  String get trailers => 'ئالدىن كۆرۈنۈشلەر';

  @override
  String timeRemaining(String time) {
    return '$time قالدى';
  }

  @override
  String endsIn(String time) {
    return '$time دىن كېيىن ئاخىرلىشىدۇ';
  }

  @override
  String get view => 'كۆرۈش';

  @override
  String get resumeReading => 'ئوقۇشنى ئەسلىگە كەلتۈرۈش';

  @override
  String get read => 'ئوقۇ';

  @override
  String resumeFrom(String position) {
    return '$position دىن داۋاملاشتۇرۇش';
  }

  @override
  String get play => 'قويۇش';

  @override
  String get startOver => 'باشلاش';

  @override
  String get restart => 'قايتا قوزغىتىڭ';

  @override
  String get readOffline => 'تورسىز ئوقۇش';

  @override
  String get playOffline => 'Offline نى ئويناڭ';

  @override
  String get audio => 'ئاۋاز';

  @override
  String get subtitles => 'ئېكران خېتى';

  @override
  String get version => 'نەشرى';

  @override
  String get cast => 'ئېكرانغا چىقىرىش';

  @override
  String get castMembers => 'ئېكرانغا چىقىرىش';

  @override
  String get trailer => 'ئالدىن كۆرۈنۈش';

  @override
  String get finished => 'تاماملاندى';

  @override
  String get favorited => 'ياقتۇرىدىغان';

  @override
  String get favorite => 'ئامراق';

  @override
  String get playlist => 'قويۇش تىزىملىكى';

  @override
  String get downloaded => 'چۈشۈرۈلدى';

  @override
  String get finalizingDownload => 'تاماملىنىۋاتىدۇ…';

  @override
  String get queuedDownload => 'نۆۋەت ساقلاۋاتىدۇ';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يەنە $count تۈر نۆۋەتتە',
      one: 'يەنە 1 تۈر نۆۋەتتە',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'ھەممىنى چۈشۈرۈڭ';

  @override
  String get download => 'چۈشۈرۈش';

  @override
  String get deleteDownloaded => 'چۈشۈرۈشنى ئۆچۈرۈڭ';

  @override
  String get goToSeries => 'يۈرۈشلۈككە بېرىڭ';

  @override
  String get goToAlbum => 'ئالبۇمغا بېرىڭ';

  @override
  String get goToArtist => 'سەنئەتكارغا بېرىڭ';

  @override
  String get goToAlbumOrArtist => 'ئالبوم ياكى سەنئەتكارغا بېرىش';

  @override
  String get editMetadata => 'Metadata نى تەھرىرلەڭ';

  @override
  String get less => 'ئاز';

  @override
  String get more => 'تېخىمۇ كۆپ';

  @override
  String get deleteItem => 'تۈرنى ئۆچۈرۈڭ';

  @override
  String get deletePlaylist => 'Playlist نى ئۆچۈرۈڭ';

  @override
  String get deletePlaylistMessage =>
      'بۇ قويۇش تىزىملىكىنى مۇلازىمېتىردىن ئۆچۈرەمسىز؟';

  @override
  String get deleteItemMessage => 'بۇ تۈرنى مۇلازىمېتىردىن ئۆچۈرەمسىز؟';

  @override
  String get failedToDeletePlaylist => 'قويۇش تىزىملىكىنى ئۆچۈرەلمىدى';

  @override
  String get failedToDeleteItem => 'تۈرنى ئۆچۈرەلمىدى';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'ئۆچۈرۈش مەشغۇلاتى تۆۋەندىكى خاتالىق سەۋەبىدىن مەغلۇب بولدى: $error';
  }

  @override
  String get renamePlaylist => 'قويۇش تىزىملىكىنىڭ نامىنى ئۆزگەرتىڭ';

  @override
  String get playlistName => 'قويۇش تىزىملىكى';

  @override
  String get deleteDownloadedAlbum => 'چۈشۈرۈلگەن پىلاستىنكىنى ئۆچۈرۈڭ';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '«$title» نىڭ چۈشۈرۈلگەن ناخشىلىرى ئۆچۈرۈلسۇنمۇ؟';
  }

  @override
  String get downloadedTracksDeleted => 'چۈشۈرۈلگەن ئىزلار ئۆچۈرۈلدى';

  @override
  String get downloadedTracksDeleteFailed =>
      'چۈشۈرۈلگەن بەزى ئىزلارنى ئۆچۈرگىلى بولمىدى';

  @override
  String get noTracksLoaded => 'ھېچقانداق يۈك يوق';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel يۈكلەنمىدى';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title چۈشۈرۈلۈۋاتىدۇ ($count تۈر)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return '«$name» مۇلازىمېتىردىن راستىنلا ئۆچۈرۈلسۇنمۇ؟ بۇ مەشغۇلاتنى ئەسلىگە قايتۇرغىلى بولمايدۇ.';
  }

  @override
  String get itemDeleted => 'تۈر ئۆچۈرۈلدى';

  @override
  String get noPlayableTrailerFound =>
      'قويغىلى بولىدىغان يۈك ماشىنىسى تېپىلمىدى.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'قوللىمايدىغان كىتاب فورماتى: .$extension';
  }

  @override
  String get audioTrack => 'ئاۋاز يولى';

  @override
  String get noOtherAudioTracks => 'باشقا ئاۋاز يولى يوق';

  @override
  String get subtitleTrack => 'ئېكران خېتى يولى';

  @override
  String get none => 'يوق';

  @override
  String get downloadSubtitlesLabel => 'Subtitles نى چۈشۈرۈڭ ...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles قىستۇرمىسىنى ئىشلىتىپ ئىزدەڭ';

  @override
  String get downloadSubtitles => 'Subtitles نى چۈشۈرۈڭ';

  @override
  String get searchingSubtitles => 'ئاستى خەت ئىزدىلىۋاتىدۇ…';

  @override
  String get fetchingSubtitles => 'ئاستى خەت يۈكلىنىۋاتىدۇ';

  @override
  String get downloadingSubtitle => 'ئاستى خەت چۈشۈرۈلۈۋاتىدۇ…';

  @override
  String get selectedSubtitleInvalid => 'تاللانغان تارماق ئىناۋەتسىز.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'ئېكران خېتى چۈشۈرۈلۈپ تاللاندى: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitle download. Jellyfin بۇ نەرسىنى يېڭىلىغاندا بىر ئاز ۋاقىت كېتىشى مۇمكىن.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language ئۈچۈن توردىن ئېكران خېتى تېپىلمىدى.';
  }

  @override
  String get selectVersion => 'نەشرىنى تاللاڭ';

  @override
  String versionNumber(int number) {
    return 'نەشر $number';
  }

  @override
  String get downloadAllQuality => 'ھەممىنى چۈشۈرۈش - سۈپەت';

  @override
  String get downloadQuality => 'سۈپەتنى چۈشۈرۈش';

  @override
  String get downloadQualityHigh => 'ئېگىز';

  @override
  String get downloadQualityMedium => 'ئوتتۇراھال';

  @override
  String get downloadQualityLow => 'تۆۋەن';

  @override
  String get downloadQualityMobile => 'كۆچمە';

  @override
  String get originalFileNoReencoding => 'ئەسلى ھۆججەت ، قايتا كودلاش يوق';

  @override
  String get originalFilesNoReencoding => 'ئەسلى ھۆججەتلەر ، قايتا كودلاش يوق';

  @override
  String get noEpisodesLoaded => 'ھېچقانداق بۆلەك يۈكلەنمىدى';

  @override
  String get downloadScopeTitle => 'چۈشۈرىدىغان مەزمۇن';

  @override
  String get downloadAllEpisodes => 'بارلىق قىسىملار';

  @override
  String get downloadUnwatchedEpisodes => 'بارلىق كۆرۈلمىگەن قىسىملار';

  @override
  String get downloadAllMovies => 'بارلىق كىنولار';

  @override
  String get downloadUnwatchedMovies => 'بارلىق كۆرۈلمىگەن كىنولار';

  @override
  String get downloadAllItems => 'بارلىق تۈرلەر';

  @override
  String get downloadUnwatchedItems => 'بارلىق كۆرۈلمىگەن تۈرلەر';

  @override
  String get downloadScopeLoading => 'تۈرلەر يۈكلىنىۋاتىدۇ...';

  @override
  String get downloadScopeLoadFailed =>
      'چۈشۈرىدىغان تۈرلەرنى يۈكلىگىلى بولمىدى';

  @override
  String downloadEstimateTotal(String size) {
    return 'جەمئىي ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total دىن $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'جەمئىي $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count نامەلۇم';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name چۈشۈرۈلۈۋاتىدۇ ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'چۈشۈرۈلگەن ھۆججەتلەرنى ئۆچۈرۈڭ';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel نىڭ يەرلىك ھۆججەتلىرى ئۆچۈرۈلسۇنمۇ؟\n\nبۇ ساقلاش بوشلۇقىنى بىكارلايدۇ. كېيىن قايتا چۈشۈرەلەيسىز.';
  }

  @override
  String get downloadedFilesDeleted => 'چۈشۈرۈلگەن ھۆججەتلەر ئۆچۈرۈلدى';

  @override
  String get failedToDeleteFiles => 'ھۆججەتلەرنى ئۆچۈرەلمىدى';

  @override
  String get deleteFiles => 'ھۆججەتلەرنى ئۆچۈرۈڭ';

  @override
  String get director => 'رېژىسسور';

  @override
  String get starring => 'باش رولدا';

  @override
  String get directors => 'رېژىسسورلار';

  @override
  String get writer => 'سىنارىيەچى';

  @override
  String get writers => 'يازغۇچىلار';

  @override
  String get episodeDirector => 'قىسىم رېژىسسورى';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (قىسىم رېژىسسورى)';
  }

  @override
  String get episodeWriter => 'قىسىم سېنارىستى';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (قىسىم سېنارىستى)';
  }

  @override
  String get guestStar => 'مېھمان ئارتىس';

  @override
  String guestStarWithRole(String role) {
    return '$role (مېھمان ئارتىس)';
  }

  @override
  String get studio => 'ئىستۇدىيە';

  @override
  String studioMoreCount(int count) {
    return 'يەنە +$count';
  }

  @override
  String totalEpisodes(int count) {
    return '$count بۆلۈم';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number-بۆلۈم';
  }

  @override
  String chapterNumber(int number) {
    return '$number-باب';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ناخشا',
      one: '1 ناخشا',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count باب',
      one: '1 باب',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'تۇغۇلغان: $date';
  }

  @override
  String died(String date) {
    return 'ۋاپات بولغان: $date';
  }

  @override
  String age(int age) {
    return 'يېشى: $age';
  }

  @override
  String get showLess => 'ئازراق كۆرسەت';

  @override
  String get readMore => 'تېخىمۇ كۆپ ئوقۇڭ';

  @override
  String get shuffle => 'تەرتىپسىز قويۇش';

  @override
  String get shuffleAll => 'ھەممىسىنى ئارىلاشتۇرۇش';

  @override
  String get shuffleAllMusic => 'بارلىق مۇزىكىنى تەرتىپسىز قويۇش';

  @override
  String get carSignInPrompt => 'تېلېفونىڭىزدا Moonfin غا كىرىڭ';

  @override
  String get carServerUnreachable => 'مۇلازىمېتىرىڭىزغا ئۇلانغىلى بولمىدى';

  @override
  String get carListenNow => 'ھازىر ئاڭلاش';

  @override
  String get carRecentlyPlayed => 'يېقىندا قويۇلغانلار';

  @override
  String get carInstantMix => 'تېز ئارىلاشما';

  @override
  String downloadsCount(int count) {
    return '$count قېتىم چۈشۈرۈلگەن';
  }

  @override
  String get perfectMatch => 'مۇكەممەل ماسلاشتۇرۇش';

  @override
  String get aiTranslated => 'AI تەرجىمىسى';

  @override
  String get machineTranslated => 'ماشىنا تەرجىمىسى';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'مونو';

  @override
  String get stereo => 'ستېرېئو';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'توردىن ئېكران خېتى $action مەشغۇلاتىغا بۇ ئىشلەتكۈچىنىڭ Jellyfin ئېكران خېتى باشقۇرۇش ھوقۇقى كېرەك.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'توردىن ئېكران خېتى $action ئۈچۈن بۇ تۈر مۇلازىمېتىردىن تېپىلمىدى.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'توردىن ئېكران خېتى $action مەغلۇپ بولدى: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'توردىن ئېكران خېتى $action مەغلۇپ بولدى (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'توردىكى ئېكران خېتىنى $action قىلىش مەغلۇپ بولدى.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '«$name» نىڭ بارلىق چۈشۈرۈلگەن بۆلۈملىرى';
  }

  @override
  String get deleteSeasonFiles => 'بۇ مەۋسۇمدىكى بارلىق چۈشۈرۈلگەن بۆلەكلەر';

  @override
  String get stillWatching => 'يەنىلا كۆرۈۋاتامسىز؟';

  @override
  String get unableToLoadTrailerStream => 'يول ئېقىمىنى يۈكلىيەلمىدى.';

  @override
  String get trailerTimedOut => 'يۈك ماشىنىسى يۈكلەۋاتقاندا ۋاقتى ئۆتۈپ كەتتى.';

  @override
  String get playbackFailedForTrailer => 'بۇ يولدا قويۇش مەغلۇب بولدى.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'تورسىز قويۇش جەريانىدا رول ئالغىلى بولمايدۇ.';

  @override
  String castActionFailed(String label, String error) {
    return '$label مەشغۇلاتى مەغلۇپ بولدى: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'ئېكرانغا يوللاش ئاۋاز مىقدارىنى تەڭشەش مەغلۇپ بولدى: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label كونتروللىرى';
  }

  @override
  String get deviceVolume => 'ئۈسكۈنىنىڭ ھەجىمى';

  @override
  String get unavailable => 'ئىشلەتكىلى بولمايدۇ';

  @override
  String get pause => 'ۋاقىتلىق توختىتىش';

  @override
  String get syncPosition => 'ماس قەدەم ئورنى';

  @override
  String stopCast(String label) {
    return '$label نى توختىتىش';
  }

  @override
  String get playerQueue => 'قويۇش نۆۋىتى';

  @override
  String get playerPreviousQueueItem => 'قويۇش نۆۋىتىدىكى ئالدىنقى تۈر';

  @override
  String get playerNextQueueItem => 'قويۇش نۆۋىتىدىكى كېيىنكى تۈر';

  @override
  String get queueIsEmpty => 'ئۆچرەت قۇرۇق';

  @override
  String trackNumber(int number) {
    return '$number-ناخشا';
  }

  @override
  String get remotePlayback => 'يىراقتىن قويۇش';

  @override
  String get castingToGoogleCast => 'Google Cast غا قۇيۇش';

  @override
  String get castingViaAirPlay => 'AirPlay ئارقىلىق قۇيۇش';

  @override
  String get castingViaDlna => 'DLNA ئارقىلىق قۇيۇش';

  @override
  String secondsCount(int seconds) {
    return '$seconds سېكۇنت';
  }

  @override
  String get longPressToUnlock => 'قۇلۇپنى ئۇزۇن بېسىڭ';

  @override
  String get off => 'تاقاق';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ئاپتوماتىك';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ئاۋاز كېچىكتۈرۈش';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'ئېكران خېتى كېچىكتۈرۈش';

  @override
  String get reset => 'ئەسلىگە قايتۇرۇش';

  @override
  String get unknown => 'نامەلۇم';

  @override
  String get unknownSize => 'نامەلۇم سىغىم';

  @override
  String get unknownCodec => 'نامەلۇم كودېك';

  @override
  String get playbackInformation => 'قويۇش ئۇچۇرى';

  @override
  String get showMpvStats => 'mpv ستاتىستىكىسىنى كۆرسىتىش (Shift+I)';

  @override
  String get hideMpvStats => 'mpv ستاتىستىكىسىنى يوشۇرۇش (Shift+I)';

  @override
  String get showPlaybackStats => 'قويۇش ستاتىستىكىسىنى كۆرسىتىش';

  @override
  String get hidePlaybackStats => 'قويۇش ستاتىستىكىسىنى يوشۇرۇش';

  @override
  String get playbackStatsNetworkActivity => 'تور پائالىيىتى';

  @override
  String get playbackStatsBufferHealth => 'بۇفېر ھالىتى';

  @override
  String get playbackStatsBufferMemory => 'بۇففېر ساقلىغۇچى';

  @override
  String get playbackStatsRebuffers => 'قايتا بۇفېرلاش';

  @override
  String get keyboardShortcutsTitle => 'كۇنۇپكا تېزلەتمىلىرى';

  @override
  String get keyboardShortcutsSubtitle =>
      'ئەپ، سىن قويغۇچ ۋە ئوقۇغۇچ كۇنۇپكىلىرى';

  @override
  String get keyboardShortcutsPlayerHint =>
      'سىن قويۇلۇۋاتقاندا قويغۇچتىن چىقمايلا بۇ تىزىملىكنى كۆرۈش ئۈچۈن ? ياكى F1 نى بېسىڭ.';

  @override
  String get keyboardShortcutsSectionApp => 'ھەممە يەردە';

  @override
  String get keyboardShortcutsSectionAppScope => 'خالىغان ئېكراندا';

  @override
  String get keyboardShortcutsSectionPlayer => 'سىن قويغۇچ';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'سىن ئوچۇق، قويۇلۇۋاتقان ياكى ۋاقىتلىق توختىتىلغان چاغدا';

  @override
  String get keyboardShortcutsSectionReader => 'كىتاب ۋە كومىكس ئوقۇغۇچ';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'كىتاب ياكى كومىكس ئوقۇۋاتقان چاغدا';

  @override
  String get keyNameArrowKeys => 'يۆنىلىش كۇنۇپكىلىرى';

  @override
  String get keyNameSpace => 'بوشلۇق';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'ئۆچۈرۈش كۇنۇپكىسى';

  @override
  String get keyNameDelete => 'ئۆچۈرۈش';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'باش بەت';

  @override
  String get keyNameEnd => 'ئاخىرلىشىش';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'دومىلىتىش چاقى';

  @override
  String get shortcutMoveFocus => 'تۈرلەر ئارىسىدا يۆتكىلىش';

  @override
  String get shortcutActivate => 'تاللانغان تۈرنى ئېچىش';

  @override
  String get shortcutGoBack => 'قايتىش';

  @override
  String get shortcutToggleFullscreen => 'پۈتۈن ئېكراننى ئېچىش ياكى تاقاش';

  @override
  String get shortcutQuit => 'Moonfin دىن چىقىش';

  @override
  String get shortcutPlayPause => 'قويۇش ياكى ۋاقىتلىق توختىتىش';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'تىزگىنلەرنى كۆرسىتىش، كۆرۈنۈپ تۇرغان بولسا قويۇش/ۋاقىتلىق توختىتىش';

  @override
  String get shortcutSeekBack =>
      'ئارقىغا سۈرۈش (چوڭراق ئاتلاش ئۈچۈن بېسىپ تۇرۇڭ)';

  @override
  String get shortcutSeekForward =>
      'ئالدىغا سۈرۈش (چوڭراق ئاتلاش ئۈچۈن بېسىپ تۇرۇڭ)';

  @override
  String get shortcutVolumeUp => 'ئاۋازنى كۆتۈرۈش';

  @override
  String get shortcutVolumeDown => 'ئاۋازنى پەسەيتىش';

  @override
  String get shortcutMute => 'ئاۋازنى ئۆچۈرۈش ياكى ئېچىش';

  @override
  String get shortcutToggleSubtitles => 'ئاستى خەتنى ئېچىش ياكى تاقاش';

  @override
  String get shortcutSlower => 'ئاستىلىتىش';

  @override
  String get shortcutFaster => 'تېزلىتىش';

  @override
  String get shortcutPlaybackInfo => 'قويۇش ئۇچۇرىنى كۆرسىتىش';

  @override
  String get shortcutMpvStats => 'mpv ستاتىستىكىسىنى ئېچىش ياكى تاقاش';

  @override
  String get shortcutRecropBlackBars => 'قارا گىرۋەكلەرنى قايتا كېسىش';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'پۈتۈن ئېكراندىن چىقىش، ئۇنداق بولمىسا توختىتىش';

  @override
  String get shortcutHideControls => 'تىزگىنلەرنى يوشۇرۇش';

  @override
  String get shortcutStopPlayback => 'قويۇشنى توختىتىش';

  @override
  String get shortcutNextItem => 'كېيىنكى تۈر';

  @override
  String get shortcutPreviousItem => 'ئالدىنقى تۈر';

  @override
  String get shortcutSkipSegment =>
      'كۆرۈنگەندە باشلىنىشنى ياكى ئاخىرقى تىزىمنى ئاتلاش';

  @override
  String get shortcutShowShortcuts => 'بۇ تىزىملىكنى كۆرسىتىش';

  @override
  String get shortcutNextPage => 'كېيىنكى بەت';

  @override
  String get shortcutPreviousPage => 'ئالدىنقى بەت';

  @override
  String get shortcutScrollPage => 'بەتنى دومىلىتىش (ئېلېكترونلۇق كىتاب)';

  @override
  String get shortcutFirstPage => 'تۇنجى بەت ياكى بابنىڭ بېشى';

  @override
  String get shortcutLastPage => 'ئاخىرقى بەت ياكى بابنىڭ ئاخىرى';

  @override
  String get shortcutZoom => 'چوڭايتىش ياكى كىچىكلىتىش (كومىكس)';

  @override
  String get shortcutResetZoom => 'چوڭايتىشنى ئەسلىگە قايتۇرۇش (كومىكس)';

  @override
  String get playback => 'قويۇش';

  @override
  String get playMethod => 'ئويناش ئۇسۇلى';

  @override
  String get directPlay => 'بىۋاسىتە قويۇش';

  @override
  String get directStream => 'بىۋاسىتە ئېقىم';

  @override
  String get transcoding => 'كود ئۆزگەرتىش';

  @override
  String get transcodeReasons => 'Transcode سەۋەبلىرى';

  @override
  String get player => 'قويغۇچ';

  @override
  String get container => 'كونتېينېر';

  @override
  String get bitrate => 'بىت نىسبىتى';

  @override
  String get video => 'سىن';

  @override
  String get resolution => 'قارار';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'سىن رېندېرلىغۇچ';

  @override
  String get videoRendererDescription =>
      'ئەسلى كۆزنەك ئەڭ راۋان ھەرىكەت بىلەن تەمىنلەيدۇ ھەمدە HDR نى ئېكرانغا شۇ پېتى يەتكۈزىدۇ. سىندا مەسىلە كۆرۈلسە، باشقا تاللاشنى سىناپ بېقىڭ.';

  @override
  String get videoRendererNativeWindow => 'ئەسلى كۆزنەك (تەۋسىيە قىلىنىدۇ)';

  @override
  String get videoRendererNativeHdrOnly => 'پەقەت HDR ئۈچۈن ئەسلى كۆزنەك';

  @override
  String get videoRendererInApp => 'ئەپ ئىچىدە (كونا)';

  @override
  String get track => 'ئاۋاز يولى';

  @override
  String get channels => 'قاناللار';

  @override
  String get format => 'فورماتى';

  @override
  String get external => 'سىرتقى';

  @override
  String get embedded => 'قىستۇرما';

  @override
  String castSessionError(String protocol) {
    return '$protocol سېئانس خاتالىقى';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'كىتاب تەپسىلاتلىرى يۈكلىنەلمىدى: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'بۇ سۇپىدا EPUB نى كۆرسىتىش تېخىچە يوق.';

  @override
  String get bookReadingUnavailableTitle =>
      'Apple TV دا كىتاب ئوقۇغىلى بولمايدۇ';

  @override
  String get bookReadingUnavailableMessage =>
      'ئوقۇش ئۈچۈن ئۇنى تېلېفون، تاختا كومپيۇتېر ياكى كومپيۇتېردىكى Moonfin دا ئېچىڭ. ئاۋازلىق كىتابلارنى يەنىلا مۇشۇ يەردە قويغىلى بولىدۇ.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'بۇ فورماتنى (.$extension) ئەپ ئىچىدە تېخى كۆرسەتكىلى بولمايدۇ.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'قىستۇرما ھۆججەتلەرنى بۇ سۇپىدا ئىشلەتكىلى بولمايدۇ.';

  @override
  String get couldNotOpenExternalViewer => 'سىرتقى كۆرگۈچنى ئاچالمىدى.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ئەپ ئىچىدىكى ئوقۇغۇچ ئېچىلمىدى: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label دا خەتكۈش ئاللىبۇرۇن ساقلانغان.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'خەتكۈش قوشۇلدى: $label';
  }

  @override
  String get noBookmarksYet =>
      'خەتكۈچ يوق.\nئورنىڭىزنى ساقلاش ئۈچۈن ئوقۇۋاتقاندا خەتكۈچ سىنبەلگىسىنى چېكىڭ.';

  @override
  String get noTableOfContentsAvailable => 'جەدۋەل يوق';

  @override
  String pageLabel(int number) {
    return '$number-بەت';
  }

  @override
  String get position => 'ئورنى';

  @override
  String get bookReader => 'كىتاب ئوقۇغۇچ';

  @override
  String formatExtension(String extension) {
    return 'فورماتى: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% ئوقۇلدى';
  }

  @override
  String get updating => 'يېڭىلاش ...';

  @override
  String get markUnread => 'ئوقۇلمىغان بەلگە';

  @override
  String get markAsRead => 'ئوقۇش دەپ بەلگە قويۇڭ';

  @override
  String get reloadReader => 'Reader Reader';

  @override
  String get noPagesFound => 'ھېچقانداق بەت تېپىلمىدى.';

  @override
  String get failedToDecodePageImage => 'بەت رەسىمىنى يېشىش مەغلۇب بولدى.';

  @override
  String resetZoom(String zoom) {
    return 'چوڭايتىشنى ئەسلىگە قايتۇرۇش (${zoom}x)';
  }

  @override
  String get singlePage => 'يەككە بەت';

  @override
  String get twoPageSpread => 'ئىككى بەتلىك تارقىلىش';

  @override
  String get addBookmark => 'خەتكۈچ قوشۇڭ';

  @override
  String get bookmarksEllipsis => 'خەتكۈچلەر ...';

  @override
  String get markedAsRead => 'ئوقۇشقا بەلگە قويۇلغان';

  @override
  String get markedAsUnread => 'ئوقۇلمىغان دەپ بەلگە قويۇلغان';

  @override
  String failedToUpdateReadState(String error) {
    return 'ئوقۇلغان ھالەتنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get themeSystem => 'تېما: سىستېما';

  @override
  String get themeLight => 'تېما: نۇر';

  @override
  String get themeDark => 'تېما: قاراڭغۇ';

  @override
  String get themeSepia => 'تېما: سېپىيە';

  @override
  String get invertColorsFixedLayout =>
      'رەڭلەرنى ئۆزگەرتىش (مۇقىم ئورۇنلاشتۇرۇش)';

  @override
  String get invertColorsPdf => 'رەڭلەرنى ئۆزگەرتىش (PDF)';

  @override
  String get preparingInAppReader => 'ئەپ ئوقۇغۇچ تەييارلاش ...';

  @override
  String get pdfDataNotAvailable => 'PDF سانلىق مەلۇماتلىرى يوق.';

  @override
  String get readerFallbackModeActive => 'ئوقۇرمەنلەرنىڭ چېكىنىش ھالىتى ئاكتىپ';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'بۇ سۇپا $extension ھۆججەتلىرى ئۈچۈن قىستۇرما پۈتۈك ماتورىنى قوللىمايدۇ.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'قوللايدىغان سۇپا نىشانىغا (ئاندىرويىد ، iOS ، macOS) غا ئالماشتۇرغاندىن كېيىن قايتا يۈكلىگۈچنى ئىشلىتىڭ.';

  @override
  String get openExternally => 'سىرتقا ئېچىڭ';

  @override
  String get noEpubChaptersFound => 'EPUB بابى تېپىلمىدى.';

  @override
  String get readerNotReady => 'ئوقۇرمەن تەييار ئەمەس.';

  @override
  String get seriesRecordings => 'تىياتىر خاتىرىلەنمىلىرى';

  @override
  String get now => 'ھازىر';

  @override
  String get sports => 'تەنھەرىكەت';

  @override
  String get news => 'خەۋەرلەر';

  @override
  String get kids => 'بالىلار';

  @override
  String get premiere => 'تۇنجى قويۇلۇش';

  @override
  String get guideRepeatBadge => 'تەكرارلاڭ';

  @override
  String get guideTimeline => 'يېتەكچى ۋاقىت';

  @override
  String failedToLoadGuide(String error) {
    return 'پروگرامما جەدۋىلى يۈكلىنەلمىدى: $error';
  }

  @override
  String get noChannelsFound => 'ھېچقانداق قانال تېپىلمىدى';

  @override
  String get noProgramData => 'پروگرامما ئۇچۇرى يوق';

  @override
  String get liveBadge => 'بىۋاسىتە';

  @override
  String get liveTvJumpToLive => 'بىۋاسىتە تارقىتىشقا ئۆتۈش';

  @override
  String guideNextProgram(String time, String title) {
    return 'كېيىنكىسى: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes مىنۇت قالدى';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours سائەت قالدى';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours سائەت $minutes مىنۇت قالدى';
  }

  @override
  String get movie => 'كىنو';

  @override
  String get removedFromFavoriteChannels =>
      'ياقتۇرىدىغان قاناللاردىن چىقىرىۋېتىلدى';

  @override
  String get addedToFavoriteChannels => 'ياقتۇرىدىغان قاناللارغا قوشۇلدى';

  @override
  String get failedToUpdateFavoriteChannel =>
      'ياقتۇرىدىغان قانالنى يېڭىلاش مەغلۇب بولدى';

  @override
  String get unfavoriteChannel => 'ياقتۇرمايدىغان قانال';

  @override
  String get favoriteChannel => 'ياقتۇرىدىغان قانال';

  @override
  String get record => 'خاتىرىلەش';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'كېيىنكى يۈرۈشلۈك خاتىرىلەش: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'يۈرۈشلۈك خاتىرىلەش پىلانلانغان، ئەمما پروگرامما يېتەكچىسىدە كېلىدىغان قىسىملار يوق';

  @override
  String get seriesRecordingSkipsShowing =>
      'يۈرۈشلۈكنى خاتىرىلەش بۇ تارقىتىشنى ئاتلايدۇ';

  @override
  String get seriesRecordingEpisodesQuestion => 'قايسى قىسىملار خاتىرىلەنسۇن؟';

  @override
  String get seriesRecordingAllEpisodes => 'بارلىق بۆلۈملەر';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'تەكرارلىرىنى ئۆز ئىچىگە ئالغان بارلىق تارقىتىلىشلار';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'تېخى خاتىرىلەنمىگەن قىسىملار';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'كۈتۈپخانىڭىزدا بار قىسىملارنى ئاتلاپ، ھەر بىر قىسىمنى بىرلا قېتىم خاتىرىلەيدۇ';

  @override
  String get seriesRecordingNewEpisodesOnly => 'پەقەت يېڭى قىسىملار';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'پەقەت تۇنجى تارقىتىلىشلار، تەكرار يوق';

  @override
  String get seriesRecordingSettings => 'يۈرۈشلۈك تەڭشەكلىرى';

  @override
  String get seriesRecordingUpdated => 'يۈرۈشلۈك خاتىرىلەش يېڭىلاندى';

  @override
  String get failedToUpdateSeriesRecording =>
      'يۈرۈشلۈك خاتىرىلەشنى يېڭىلىغىلى بولمىدى';

  @override
  String get recordCurrentEpisode => 'بۇ قىسىمنى خاتىرىلەش';

  @override
  String get recordCurrentProgram => 'بۇ پروگراممىنى خاتىرىلەش';

  @override
  String get cancelCurrentRecording => 'بۇ خاتىرىلەشنى بىكار قىلىش';

  @override
  String get cancelRecordingAction => 'خاتىرىلەشنى بىكار قىلىش';

  @override
  String get programSetToRecord => 'پروگرامما خاتىرىلەشكە بەلگىلەندى';

  @override
  String get recordingCancelled => 'خاتىرىلەش بىكار قىلىندى';

  @override
  String get unableToCreateRecording => 'خاتىرىلەش قۇرغىلى بولمىدى';

  @override
  String get recordSeries => 'يۈرۈشلۈكنى خاتىرىلەش';

  @override
  String get seriesSetToRecord => 'يۈرۈشلۈك خاتىرىلەشكە تەڭشەلدى';

  @override
  String get seriesRecordingCancelled => 'يۈرۈشلۈك خاتىرىلەش بىكار قىلىندى';

  @override
  String get unableToCreateSeriesRecording =>
      'يۈرۈشلۈك خاتىرىلەشنى قۇرغىلى بولمىدى';

  @override
  String get watch => 'كۆرۈش';

  @override
  String get watchChannelLive => 'قانالنى بىۋاسىتە كۆرۈش';

  @override
  String get liveTvWatchFromStart => 'باشتىن كۆرۈش';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'بۇ پروگرامما خاتىرىلىنىۋاتىدۇ، شۇڭا ئۇنى بېشىدىن كۆرەلەيسىز.';

  @override
  String get close => 'تاقاش';

  @override
  String failedToPlayChannel(String name) {
    return '$name نى قويغىلى بولمىدى';
  }

  @override
  String get playbackStreamLost =>
      'قويۇش توختاپ قالدى، ئەسلىگە كەلتۈرگىلى بولمىدى.';

  @override
  String get playbackVideoUnsupported =>
      'بۇ ئۈسكۈنە بۇ سىن فورماتىنى قويالمايدۇ. سىرتقى قويغۇچنى سىناپ بېقىڭ.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'قايتا ئۇلىنىۋاتىدۇ… ($attempt/$total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'ئېكران $fps fps قىلىپ ماسلاشتۇرۇلۇۋاتىدۇ…';
  }

  @override
  String get playerLoadingStream => 'ئېقىم يۈكلىنىۋاتىدۇ...';

  @override
  String get playerStoppingPrevious => 'ئالدىنقى قويۇش توختىتىلىۋاتىدۇ...';

  @override
  String get playerRestoringPosition =>
      'قويۇش ئورنى ئەسلىگە كەلتۈرۈلۈۋاتىدۇ...';

  @override
  String get failedToLoadRecordings => 'خاتىرىلەرنى يۈكلىيەلمىدى';

  @override
  String get scheduledInNext24Hours =>
      'كېيىنكى 24 سائەت ئىچىدە ئورۇنلاشتۇرۇلغان';

  @override
  String get recentRecordings => 'يېقىنقى خاتىرىلەر';

  @override
  String get tvSeries => 'تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get failedToLoadSchedule => 'ۋاقىت جەدۋىلىنى يۈكلىيەلمىدى';

  @override
  String get noScheduledRecordings => 'پىلانلانغان خاتىرىلەر يوق';

  @override
  String get cancelRecording => 'خاتىرىلەشنى ئەمەلدىن قالدۇرامسىز؟';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '«$name» نىڭ پىلانلانغان خاتىرىلىشى بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String get no => 'ياق';

  @override
  String get yesCancel => 'ھەئە ، بىكار قىلىڭ';

  @override
  String get failedToCancelRecording => 'خاتىرىلەشنى ئەمەلدىن قالدۇرمىدى';

  @override
  String get failedToLoadSeriesRecordings =>
      'يۈرۈشلۈك خاتىرىلەرنى يۈكلىيەلمىدى';

  @override
  String get noSeriesRecordings => 'يۈرۈشلۈك خاتىرىلەر يوق';

  @override
  String get cancelSeriesRecording => 'يۈرۈشلۈك خاتىرىلەرنى ئەمەلدىن قالدۇرۇڭ';

  @override
  String get cancelSeriesRecordingQuestion =>
      'يۈرۈشلۈك خاتىرىلەرنى بىكار قىلامسىز؟';

  @override
  String stopRecordingName(String name) {
    return '«$name» نى خاتىرىلەش توختىتىلسۇنمۇ؟';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'يۈرۈشلۈك خاتىرىلەرنى ئەمەلدىن قالدۇرمىدى';

  @override
  String get searchThisLibrary => 'بۇ كۇتۇپخانىنى ئىزدەڭ ...';

  @override
  String get searchEllipsis => 'ئىزدەش ...';

  @override
  String noResultsForQuery(String query) {
    return '«$query» ئۈچۈن نەتىجە يوق';
  }

  @override
  String searchFailedError(String error) {
    return 'ئىزدەش مەغلۇپ بولدى: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return '$sources تېخى ئىزدىلىۋاتىدۇ';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr ھېسابات تىپى';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'يەرلىك';

  @override
  String get savedMedia => 'ساقلانغان مېدىيا';

  @override
  String get tvShows => 'TV Show';

  @override
  String get music => 'مۇزىكا';

  @override
  String get musicAlbums => 'مۇزىكا پىلاستىنكىسى';

  @override
  String get noMediaInFilter => 'بۇ سۈزگۈچتە ھېچقانداق مېدىيا يوق';

  @override
  String get noDownloadedMediaYet => 'تېخى چۈشۈرۈلگەن مېدىيا يوق';

  @override
  String get browseLibrary => 'كۈتۈپخانىنى كۆرۈڭ';

  @override
  String get deleteDownload => 'چۈشۈرۈشنى ئۆچۈرۈڭ';

  @override
  String removeItemAndFiles(String name) {
    return '«$name» ۋە ھۆججەتلىرى چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String tracksCount(int count) {
    return '$count ناخشا';
  }

  @override
  String get album => 'ئالبوم';

  @override
  String get playAlbum => 'پىلاستىنكا قويۇڭ';

  @override
  String failedToLoadAlbum(String error) {
    return 'ئالبوم يۈكلىنەلمىدى: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name ئۈچۈن چۈشۈرۈلگەن ناخشا تېپىلمىدى.';
  }

  @override
  String get season => 'پەسىل';

  @override
  String get errorLoadingEpisodes => 'بۆلەكلەرنى يۈكلەشتە خاتالىق';

  @override
  String get noDownloadedEpisodes => 'چۈشۈرۈلگەن قىسىم يوق';

  @override
  String get deleteEpisode => 'بۆلەكنى ئۆچۈرۈڭ';

  @override
  String removeName(String name) {
    return '«$name» چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes مىنۇت';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return '$number-بۆلۈم';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return '$first-$last-قىسىم';
  }

  @override
  String get seriesNotFound => 'يۈرۈشلۈك تېپىلمىدى';

  @override
  String get errorLoadingSeries => 'يۈكلەش يۈرۈشلۈكلىرى';

  @override
  String get downloadedEpisodes => 'چۈشۈرۈلگەن بۆلەكلەر';

  @override
  String seasonNumber(int number) {
    return '$number-پەسىل';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'ئالاھىدە';

  @override
  String get deleteSeason => 'مەۋسۇمنى ئۆچۈرۈڭ';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season دىكى بارلىق چۈشۈرۈلگەن بۆلۈملەر ئۆچۈرۈلسۇنمۇ؟';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بۆلۈم',
      one: '1 بۆلۈم',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ساقلاش باشقۇرۇش';

  @override
  String get storageBreakdown => 'ساقلاش بوشلۇقى تەپسىلاتى';

  @override
  String get downloadedItems => 'چۈشۈرۈلگەن تۈرلەر';

  @override
  String get activeDownloads => 'ئاكتىپ چۈشۈرۈشلەر';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تۈر',
      one: '1 تۈر',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit دىن $used';
  }

  @override
  String get savedMediaSelectItems => 'تۈرلەرنى تاللاش';

  @override
  String get savedMediaNoDownloads => 'تېخى ھېچنېمە ساقلانمىدى';

  @override
  String get savedMediaNoDownloadsDetail =>
      'باشلىغان چۈشۈرۈشلىرىڭىز بۇ يەردە كۆرۈنىدۇ ھەمدە تور ئۇلانمىسىمۇ قويغىلى بولىدۇ.';

  @override
  String get savedMediaNoActiveDownloads => 'ھازىر ھېچنېمە چۈشۈرۈلمەيۋاتىدۇ';

  @override
  String get savedMediaNoResults => 'بۇ ئىزدەشكە ماس كېلىدىغان چۈشۈرۈش يوق';

  @override
  String get savedMediaPlayFromStart => 'بېشىدىن قويۇش';

  @override
  String get savedMediaGoToDetails => 'تەپسىلاتلارغا ئۆتۈش';

  @override
  String get savedMediaDeleteDownload => 'چۈشۈرۈشنى ئۆچۈرۈش';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season نى ئۆچۈرۈش';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قىسىمنى ئۆچۈرۈش',
      one: '1 قىسىمنى ئۆچۈرۈش',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'يۈرۈشلۈكنى ئېچىش';

  @override
  String get savedMediaPlayNextUnwatched => 'كېيىنكى كۆرۈلمىگەن قىسىمنى قويۇش';

  @override
  String get savedMediaRead => 'ئوقۇ';

  @override
  String get savedMediaCancelDownload => 'چۈشۈرۈشنى بىكار قىلىش';

  @override
  String get sortBySize => 'چوڭلۇق';

  @override
  String get sortByName => 'ئىسمى';

  @override
  String get sortByDateAdded => 'قوشۇلغان ۋاقتى';

  @override
  String get storageLimit => 'ساقلاش چەكلىمىسى';

  @override
  String get noLimit => 'چەكلىمىسى يوق';

  @override
  String get deleteAllDownloads => 'بارلىق چۈشۈرۈشلەرنى ئۆچۈرۈڭ';

  @override
  String get deleteAllDownloadsWarning =>
      'بۇ چۈشۈرۈلگەن بارلىق مېدىيا ھۆججەتلىرىنى ئۆچۈرۈۋېتىدۇ ، ئەمەلدىن قالدۇرغىلى بولمايدۇ.';

  @override
  String get deleteAll => 'ھەممىنى ئۆچۈرۈڭ';

  @override
  String get deleteSelected => 'تاللانغاننى ئۆچۈرۈڭ';

  @override
  String deleteSelectedCount(int count) {
    return '$count چۈشۈرۈلگەن تۈر ئۆچۈرۈلسۇنمۇ؟';
  }

  @override
  String get musicAndAudiobooks => 'مۇزىكا ۋە ئاۋازلىق كىتاب';

  @override
  String get images => 'سۈرەتلەر';

  @override
  String get database => 'ساندان';

  @override
  String ofStorageLimit(String limit) {
    return '$limit چېكىدىن';
  }

  @override
  String get settings => 'تەڭشەك';

  @override
  String get settingsSearchHint => 'تەڭشەكلەرنى ئىزدەش';

  @override
  String get authentication => 'دەلىللەش';

  @override
  String get autoLoginServerManagement =>
      'ئاپتوماتىك كىرىش ، مۇلازىمېتىر باشقۇرۇش';

  @override
  String get pinCode => 'PIN كودى';

  @override
  String get setUpPinCodeProtection => 'PIN كود قوغداشنى تەڭشەڭ';

  @override
  String get parentalControls => 'ئاتا-ئانىلارنىڭ كونتروللۇقى';

  @override
  String get contentRatingRestrictions => 'مەزمۇن دەرىجىسىنى چەكلەش';

  @override
  String get bitRateResolutionBehavior => 'بىت نىسبىتى، ئېنىقلىق، ھەرىكەت';

  @override
  String get languageSizeAppearance => 'تىل ، چوڭ-كىچىكلىكى ، كۆرۈنۈشى';

  @override
  String get qualityStorage => 'سۈپەت ، ساقلاش';

  @override
  String get mediaRequestIntegration => 'مېدىيا بىر گەۋدىلىشىشنى تەلەپ قىلىدۇ';

  @override
  String get switchServer => 'مۇلازىمېتىرنى ئالماشتۇرۇش';

  @override
  String get signOut => 'چېكىنىش';

  @override
  String get versionLicenses => 'نەشرى ، ئىجازەتنامە';

  @override
  String get account => 'ھېسابات';

  @override
  String get signInAndSecurity => 'كىرىش ۋە بىخەتەرلىك';

  @override
  String get administration => 'باشقۇرۇش';

  @override
  String get serverSettingsUsersLibraries =>
      'مۇلازىمېتىر تەڭشىكى ، ئىشلەتكۈچى ، كۈتۈپخانىلار';

  @override
  String get customization => 'خاسلاشتۇرۇش';

  @override
  String get themeAndLayout => 'تېما ۋە ئورۇنلاشتۇرۇش';

  @override
  String get videoAndSubtitles => 'سىن ۋە ئېكران خېتى';

  @override
  String get pluginAndRequests => 'قىستۇرما ۋە تەلەپلەر';

  @override
  String get customizeAccountPlaybackInterface =>
      'ھېسابات ، قويۇش ۋە كۆرۈنمە يۈز ھەرىكىتىنى خاسلاشتۇرۇڭ';

  @override
  String optionsCount(int count) {
    return '$count تاللانما';
  }

  @override
  String get themeAndAppearance => 'تېما ۋە كۆرۈنۈش';

  @override
  String get focusBorderColor => 'فوكۇس چېگرا رەڭگى';

  @override
  String get focusColorThemeDefault => 'تېما سۈكۈتتىكىسى';

  @override
  String get watchedIndicators => 'كۆزىتىلگەن كۆرسەتكۈچ';

  @override
  String get showPosterLabels => 'پوستېر بەلگىلىرى';

  @override
  String get showPosterLabelsSubtitle =>
      'پوستېرلاردا 4K ياكى HDR قاتارلىق بەلگىلەرنى كۆرسىتىش.';

  @override
  String get always => 'ھەمىشە';

  @override
  String get mixedRowsOnly => 'پەقەت ئارىلاش قۇرلار';

  @override
  String get hideUnwatched => 'كۆزىتىلمىگەننى يوشۇر';

  @override
  String get episodesOnly => 'بۆلۈملەرلا';

  @override
  String get never => 'ھەرگىز بولمايدۇ';

  @override
  String get focusExpansionAnimation => 'فوكۇس كېڭەيتىش كارتون فىلىمى';

  @override
  String get desktopUiScale => 'ئۈستەل يۈزى UI ئۆلچىمى';

  @override
  String get scaleFocusedCards =>
      'تارازا فوكۇسلانغان ياكى يانتۇ كارتا ۋە كاھىش';

  @override
  String get seriesThumbnails => 'Series Thumbnails';

  @override
  String get seriesThumbnailsDescription =>
      'پەقەت بۆلەكلەر: ھەر بىر قۇر رەسىم تىپىغا ماس كېلىدىغان يۈرۈشلۈك سەنئەت ئەسەرلىرىنى ئىشلىتىڭ';

  @override
  String get homeRowInfoOverlay => 'باش بەت ئۇچۇرى';

  @override
  String get showTitleMetadataOnHomeRows =>
      'ئائىلە قۇرلىرىنى كۆرگەندە ماۋزۇ ۋە مېتا سانلىق مەلۇماتنى كۆرسىتىڭ';

  @override
  String get clockDisplay => 'سائەت كۆرسىتىش';

  @override
  String get inMenus => 'تىزىملىكلەردە';

  @override
  String get inVideo => 'سىندا';

  @override
  String get seasonalEffects => 'پەسىل خاراكتېرلىك ئۈنۈم';

  @override
  String get seasonalEffectsDescription =>
      'كۆرۈنۈش ئۈنۈمى ۋە پەسىللىك بېزەكلەر';

  @override
  String get loadingAnimation => 'يۈكلىنىش جانلاندۇرمىسى';

  @override
  String get loadingAnimationDescription =>
      'Moonfin نىڭ بارلىق يەرلىرىدە ئىشلىتىلىدىغان يۈكلەش ئانىماتسىيىلىرىنى خاسلاشتۇرۇش';

  @override
  String get loadingAnimationConfiguration =>
      'يۈكلىنىش جانلاندۇرمىسى سەپلىمىسى';

  @override
  String get loadingAnimationImage => 'رەسىم';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin لوگوسى';

  @override
  String get loadingAnimationImageSpinner => 'ئايلانما بەلگە';

  @override
  String get loadingAnimationImageRunner => 'يۈگۈرگۈچى';

  @override
  String get loadingAnimationImageMoonPhases => 'ئاي باسقۇچلىرى';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin باسقۇچلىرى';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin باسقۇچلىرى';

  @override
  String get loadingAnimationSize => 'جانلاندۇرۇم چوڭلۇقى';

  @override
  String get loadingAnimationSizeThumbnail => 'كىچىك كۆرۈنۈش';

  @override
  String get loadingAnimationSizeSmall => 'كىچىك';

  @override
  String get loadingAnimationSizeMedium => 'ئوتتۇراھال';

  @override
  String get loadingAnimationSizeLarge => 'چوڭ';

  @override
  String get loadingAnimationPosition => 'جانلاندۇرۇم ئورنى';

  @override
  String get loadingAnimationPositionTopLeft => 'ئۈستى-سول';

  @override
  String get loadingAnimationPositionTopCenter => 'ئۈستى-ئوتتۇرا';

  @override
  String get loadingAnimationPositionTopRight => 'ئۈستى-ئوڭ';

  @override
  String get loadingAnimationPositionMiddleLeft => 'ئوتتۇرا سول';

  @override
  String get loadingAnimationPositionMiddle => 'ئوتتۇرا';

  @override
  String get loadingAnimationPositionMiddleRight => 'ئوتتۇرا ئوڭ';

  @override
  String get loadingAnimationPositionBottomLeft => 'ئاستى-سول';

  @override
  String get loadingAnimationPositionBottomCenter => 'ئاستى-ئوتتۇرا';

  @override
  String get loadingAnimationPositionBottomRight => 'ئاستى-ئوڭ';

  @override
  String get loadingAnimationPositionBouncing => 'سەكرەيدىغان';

  @override
  String get loadingAnimationSpeed => 'جانلاندۇرۇم سۈرئىتى';

  @override
  String get loadingAnimationSpeedSlow => 'ئاستا';

  @override
  String get loadingAnimationSpeedModerate => 'ئوتتۇراھال';

  @override
  String get loadingAnimationSpeedFast => 'تېز';

  @override
  String get loadingAnimationSpeedUltra => 'ئۇلترا تېز';

  @override
  String get showLoadingAnimationText => 'تېكىستنى كۆرسىتىش';

  @override
  String get loadingAnimationPreview => 'ئالدىن كۆرۈش';

  @override
  String get snow => 'قار';

  @override
  String get fireworks => 'پوجاڭزا';

  @override
  String get confetti => 'رەڭلىك قەغەزلەر';

  @override
  String get fallingLeaves => 'يىقىلىپ چۈشۈش';

  @override
  String get seasonalChristmas => 'روژدېستۋو';

  @override
  String get seasonalPetals => 'باھار گۈل ياپراقلىرى';

  @override
  String get seasonalFireflies => 'يالتىراق قوڭغۇزلار';

  @override
  String get seasonalHalloween => 'خېللوۋىن';

  @override
  String get seasonalDensity => 'زىچلىق';

  @override
  String get seasonalDensityLight => 'يېنىك';

  @override
  String get seasonalDensityNormal => 'نورمال';

  @override
  String get seasonalDensityHeavy => 'قويۇق';

  @override
  String get seasonalFollower => 'فوكۇس ئەگەشكۈچىسى';

  @override
  String get seasonalFollowerDescription =>
      'باش بەتتە تاللىغان تۈرىڭىزگە بايراملىق بېزەك (مەسىلەن، ھاللوۋىننىڭ پىلانشېتى) ئەگىشىپ ماڭىدۇ';

  @override
  String get seasonalFollowerPointerDescription =>
      'بايراملىق بېزەك، مەسىلەن Halloween دىكى پال كۆرسەتكۈچى (planchette)، باش بەتتە مائۇس كۆرسەتكۈچىنىڭ ئورنىنى ئالىدۇ';

  @override
  String get seasonalRow => 'پەسىللىك قۇر';

  @override
  String get seasonalRowDescription =>
      'كۈتۈپخانىڭىزدىكى بايراملىق كىنولاردىن بىر قۇر كۆرسىتىش، بار بولسا Seerr تەۋسىيەلىرىمۇ قوشۇلىدۇ.';

  @override
  String get seasonalRowSubtitle => 'پەسىللىك';

  @override
  String get seasonalRowCountry => 'دۆلەت';

  @override
  String get seasonalRowCountryAuto => 'ئاپتوماتىك';

  @override
  String get countryUnitedStates => 'ئامېرىكا قوشما شتاتلىرى';

  @override
  String get countryCanada => 'كانادا';

  @override
  String get seasonalRowCountryOther => 'باشقىلىرى';

  @override
  String get seasonalRowHolidays => 'بايراملار';

  @override
  String get seasonalRowHolidaysHint =>
      'بايرام قۇرىنى يوشۇرۇش ئۈچۈن تاللاشنى ئېلىۋېتىڭ.';

  @override
  String get seasonalRowAllYear => 'يىل بويى كۆرسىتىش';

  @override
  String get seasonalRowAllYearDescription =>
      'بايرام كۈنلىرىنىڭ سىرتىدىمۇ بىر بايرام قۇرى كۆرسىتىدۇ، ھەر كۈنى تاللانغان باشقا بىر بايرام چىقىدۇ.';

  @override
  String get holidayNewYear => 'يېڭى يىل';

  @override
  String get holidayValentines => 'ئاشىقلار بايرىمى';

  @override
  String get holidayEaster => 'پاسخا بايرىمى';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'خېللوۋىن';

  @override
  String get holidayThanksgiving => 'شۈكۈر ئېيتىش بايرىمى';

  @override
  String get holidayChristmas => 'روژدېستۋو كىنولىرى';

  @override
  String get holidayLunarNewYear => 'ئاي كالېندارى يېڭى يىلى';

  @override
  String get holidayDiwali => 'دىۋالى';

  @override
  String get themeMusic => 'تېما مۇزىكىسى';

  @override
  String get playThemeMusicOnDetailPages =>
      'باشتېما مۇزىكىسىنى تەپسىلىي بەتلەردە قويۇڭ';

  @override
  String get themeMusicVolume => 'تېما مۇزىكا ھەجىمى';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'ئائىلە قۇرلىرىدىكى تېما مۇزىكىسى';

  @override
  String get playWhenBrowsingHomeScreen => 'ئائىلە ئېكرانىنى كۆرگەندە ئويناڭ';

  @override
  String get loopThemeMusic => 'تېما مۇزىكىسىنى تەكرارلاش';

  @override
  String get loopThemeMusicSubtitle =>
      'بىر قېتىملا قويماي، ناخشىنى تەكرار قويىدۇ';

  @override
  String get detailsBackgroundBlur => 'تەپسىلاتى ئارقا كۆرۈنۈش';

  @override
  String get detailsBackgroundOpacity => 'ئارقا كۆرۈنۈش غەيرىي سۈزۈكلۈكى';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ئارقا كۆرۈنۈشنى كۆرۈش';

  @override
  String get maxStreamingBitrate => 'ئەڭ يۇقىرى ئېقىم بىت نىسبىتى';

  @override
  String get maxResolution => 'ئەڭ يۇقىرى ئېنىقلىق';

  @override
  String get playerZoomMode => 'قويغۇچ چوڭايتىش ھالىتى';

  @override
  String get settingsScrollWheelAction => 'مائۇس سىيرىش چاقى';

  @override
  String get settingsScrollWheelActionDescription =>
      'قويۇش جەريانىدا مائۇس چاقىنى سىن ئۈستىدە سىيرىغاندا نېمە بولىدىغانلىقىنى تاللاڭ.';

  @override
  String get scrollWheelActionOff => 'تاقاق';

  @override
  String get scrollWheelActionSeek => 'ئاتلاش (ئالدىغا / كەينىگە)';

  @override
  String get scrollWheelActionVolume => 'ئاۋاز مىقدارى';

  @override
  String get playerTooltipVolume => 'ئاۋاز مىقدارى';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'ئاپتوماتىك كېسىش';

  @override
  String get cropBlackBars => 'قارا گىرۋەكلەرنى كېسىش';

  @override
  String get settingsCropBlackBarsDescription =>
      'قويۇش باشلانغاندىن كېيىن كودلانغان قارا گىرۋەكلەرنى بايقاپ كېسىپ، ئېكراننى تولدۇرىدۇ. قويغۇچنىڭ چوڭايتىش كۇنۇپكىسىدىن قايتا كېسىڭ.';

  @override
  String get cropBlackBarsRecropInterval => 'قايتا كېسىش ئارىلىقى';

  @override
  String get cropBlackBarsOnce => 'باشلانغاندا بىر قېتىم';

  @override
  String get cropBlackBarsEverySecond => 'ھەر سېكۇنتتا';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'قويۇش جەريانىدا كۆرۈنۈش نىسبىتى ئۆزگىرىشلىرىگە ئەگىشىدۇ.';

  @override
  String get playerRecroppingBlackBars => 'قارا گىرۋەكلەر قايتا كېسىلىۋاتىدۇ';

  @override
  String get playerBlackBarsCropped => 'قارا گىرۋەكلەر كېسىلدى';

  @override
  String get playerNoBlackBarsFound => 'قارا گىرۋەك تېپىلمىدى';

  @override
  String get playerBlackBarsNotDetected =>
      'قارا گىرۋەكلەرنى بايقىغىلى بولمىدى. يورۇقراق كۆرۈنۈشتە قايتا سىناپ بېقىڭ';

  @override
  String get stretch => 'سوزۇش';

  @override
  String get refreshRateSwitching => 'باھا ئالماشتۇرۇشنى يېڭىلاش';

  @override
  String get disabled => 'تاقالغان';

  @override
  String get manual => 'قولدا';

  @override
  String get autoDetect => 'ئاپتوماتىك بايقاش';

  @override
  String get scaleOnTv => 'تېلېۋىزوردىكى كۆلەم';

  @override
  String get scaleOnDevice => 'ئۈسكۈنىدىكى كۆلەم';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'ئىزدىگەندە ئالدىن كۆرۈش كىچىك كۆرۈنۈشىنى كۆرسىتىڭ';

  @override
  String get trickplayDisplayStyleSingle => 'يەككە كىچىك سۈرەت';

  @override
  String get trickplayDisplayStyleStrip => 'فىلىم لېنتىسى';

  @override
  String get trickplayModeFull => 'پۈتۈن ئېكران';

  @override
  String get trickplaySettingsPreviewHint =>
      'ۋاقىت سۈرۈشنى ئالدىن كۆرۈش ئۈچۈن سىيرىغۇچنى سۆرەڭ';

  @override
  String get trickplayPreviewScale => 'ئالدىن كۆرۈش چوڭلۇقى';

  @override
  String get trickplayVerticalOffset => 'سۈرۈش بالدىقىدىن ئارىلىق';

  @override
  String get trickplayFollowScrubPosition => 'سۈرۈش ئورنىغا ئەگىشىش';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'ئالدىن كۆرۈش كۆزنىكى ئوتتۇرىدا تۇرۇۋالماي، سىز سۈرگەنسېرى سۈرۈش بالدىقى بويلاپ سىيرىلىدۇ';

  @override
  String get trickplayPauseWhileScrubbing => 'سۈرگەندە ۋاقىتلىق توختىتىش';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'ۋاقىت سۈرگەندە قويۇش ۋاقىتلىق توختاپ، قويۇش كۇنۇپكىسىنى باسقاندا داۋاملىشىدۇ. ئۈزۈلمەي قويۇلۇپ يېڭى ئورۇنغا ئۇدۇل سەكرىشى ئۈچۈن بۇنى تاقاڭ';

  @override
  String get showDescriptionOnPause => 'توختاپ قېلىشنى چۈشەندۈرۈڭ';

  @override
  String get dimVideoShowOverview =>
      'توختاپ قالغاندا سىننى كۆرسىتىش ۋە ئومۇمىي تېكىستنى كۆرسىتىش';

  @override
  String get showChapterMarkers => 'باب بەلگىلىرى';

  @override
  String get showChapterMarkersDescription =>
      'سۈرۈش بالدىقىدا ھەر بىر بابنىڭ باشلىنىش ئورنىنى بەلگىلەش';

  @override
  String get osdLockButton => 'OSD قۇلۇپلاش كۇنۇپكىسى';

  @override
  String get osdLockButtonDescription =>
      'ئۇزۇن ۋاقىت بېسىلغۇچە چەكمە كىرگۈزۈشنى چەكلەيدىغان قۇلۇپ كۇنۇپكىسىنى كۆرسىتىڭ';

  @override
  String get playerSwipeGestures => 'ئاۋاز ۋە يورۇقلۇقنى سىيرىپ تەڭشەش';

  @override
  String get playerSwipeGesturesDescription =>
      'سول تەرەپتە يورۇقلۇقنى، ئوڭ تەرەپتە ئاۋازنى ئۆزگەرتىش ئۈچۈن قويغۇچتا ئۈستىگە ياكى ئاستىغا سىيرىڭ';

  @override
  String get playerSwipeSeek => 'سىيرىپ سۈرۈش';

  @override
  String get playerSwipeSeekDescription =>
      'تىزگىنلەر يوشۇرۇن ۋاقىتتا ئارقىغا ياكى ئالدىغا ئۆتۈش ئۈچۈن قويغۇچتا سولغا ياكى ئوڭغا سىيرىڭ';

  @override
  String get invertGestureIndicators => 'ئىشارەت كۆرسەتكۈچلىرىنى تەتۈر قىلىش';

  @override
  String get invertGestureIndicatorsDescription =>
      'يورۇقلۇق ۋە ئاۋاز كۆرسەتكۈچلىرىنى ئېكراننىڭ سىيرىغان تەرىپىدە ياكى قارشى تەرىپىدە كۆرسىتىش';

  @override
  String get gestureIndicatorSame => 'ئوخشاش';

  @override
  String get gestureIndicatorInverted => 'تەتۈر';

  @override
  String get osdButtons => 'قويغۇچ كۇنۇپكىلىرى';

  @override
  String get osdButtonsDescription =>
      'قويغۇچتا كۆرسىتىلىدىغان كۇنۇپكىلارنى تاللاش';

  @override
  String get osdButtonsSectionDescription =>
      'قويۇش تىزگىنلىرى ھەمىشە كۆرسىتىلىدۇ. تۆۋەندىكىلەرنىڭ ھەممىسى ئۆز تاللىشىڭىزغا باغلىق، ھەر بىر تۈردىكى ئۈسكۈنىنىڭ ئۆز تىزىملىكى ساقلىنىدۇ.';

  @override
  String get detailButtons => 'مەشغۇلات كۇنۇپكىلىرى';

  @override
  String get detailButtonsDescription =>
      'تەپسىلاتلار ئېكرانىدا كۆرسىتىلىدىغان كۇنۇپكىلارنى تاللاش';

  @override
  String get detailButtonsSectionDescription =>
      'قويۇش كۇنۇپكىسى ھەمىشە بىرىنچى ئورۇندا تۇرىدۇ، قۇلۇپلانغان كۇنۇپكىلار ھەمىشە كۆرسىتىلىدۇ. قالغانلىرىنىڭ ھەممىسى ئۆز تاللىشىڭىزغا باغلىق، ھەر بىر تۈردىكى ئۈسكۈنىنىڭ ئۆز تىزىملىكى ساقلىنىدۇ.';

  @override
  String get actionButtonsOnScreen => 'ئېكراندىكى مەشغۇلات كۇنۇپكىلىرى';

  @override
  String get actionButtonsOnScreenDescription =>
      '«تېخىمۇ كۆپ مەشغۇلات» تىزىملىكىگە يىغىلىشتىن بۇرۇن قانچە مەشغۇلات كۇنۇپكىسى كۆرۈنىدىغانلىقىنى خاسلاشتۇرۇڭ.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage ئەڭ كۆپ بولغاندا 5 كۇنۇپكا، Quick Look 6 كۇنۇپكا، Frost بولسا ئېكرانغا قاراپ 5 ياكى 6 كۇنۇپكا كۆرسىتىدۇ. قالغانلىرى «تېخىمۇ كۆپ» ئىچىدە بولىدۇ.';

  @override
  String get actionButtonsOnScreenAuto => 'ئاپتوماتىك (تېما سۈكۈتتىكىسى)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (پەقەت قويۇش)';

  @override
  String get actionButtonsOnScreenAll => 'ھەممىسى (توغرىسىغا سىيرىش)';

  @override
  String get detailMetadata => 'مېتامەلۇمات قۇرى';

  @override
  String get detailMetadataDescription =>
      'تەپسىلاتلار ئېكرانىدا كۆرسىتىلىدىغان مېتا سانلىق مەلۇماتلارنى تاللاش ۋە تەرتىپلەش';

  @override
  String get detailMetadataSectionDescription =>
      'مېتا ئۇچۇر تۈرلىرىنى ئېچىڭ ياكى تاقاڭ ھەمدە ئۇلارنىڭ تەپسىلاتلار ئېكرانىدا كۆرۈنۈش تەرتىپىنى تەڭشەڭ. ھەر بىر تۈردىكى ئۈسكۈنىنىڭ ئۆز تىزىملىكى ساقلىنىدۇ.';

  @override
  String get detailMetadataYear => 'تارقىتىلغان يىلى';

  @override
  String get detailMetadataParentalRating => 'ئاتا-ئانىلار دەرىجىسى';

  @override
  String get detailMetadataRuntimeAndSeasons => 'قويۇلۇش ۋاقتى ۋە پەسىللەر';

  @override
  String get detailMetadataStatus => 'يۈرۈشلۈك ھالىتى';

  @override
  String get detailMetadataStatusSubtitle =>
      'يۈرۈشلۈكنىڭ داۋاملىشىۋاتقانلىقى، ئاخىرلاشقانلىقى ياكى قايتىپ كېلىدىغانلىقىنى كۆرسىتىدۇ';

  @override
  String get detailMetadataGenres => 'ژانىرلار';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr مەۋجۇتلۇقى';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr دىن تەلەپ ۋە مېدىيا بار-يوقلۇق ھالىتىنى كۆرسىتىدۇ';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'پات ئارىدىكى قىسىملار';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Sonarr ۋە TMDB ئارقىلىق پات ئارىدىكى تارقىتىش كۈنلىرىنى كۆرسىتىدۇ';

  @override
  String get detailSections => 'بۆلەكلەر';

  @override
  String get detailSectionsDescription =>
      'تەپسىلاتلار ئېكرانىنىڭ قايسى بۆلەكلىرىنى كۆرسىتىشنى تاللاش';

  @override
  String get detailSectionsScreenDescription =>
      'پەقەت نۆۋەتتىكى تەپسىلات بېتى ئۇسلۇبى كۆرسىتەلەيدىغان بۆلەكلەرلا تىزىلدى. بىرەر بۆلەكنى يوشۇرسىڭىز، ئۇ شۇ بۆلەك بار بارلىق ئۇسلۇبلاردا يوشۇرۇلىدۇ.';

  @override
  String get detailSectionGroupHeader => 'باش قىسىم';

  @override
  String get detailSectionGroupSections => 'بۆلەكلەر';

  @override
  String get detailSectionGroupPerson => 'شەخس بەتلىرى';

  @override
  String get detailSectionGroupCollection => 'توپلام بەتلىرى';

  @override
  String get detailSectionGroupOther => 'باشقىلىرى';

  @override
  String get detailSectionLogo => 'لوگو';

  @override
  String get detailSectionLogoSubtitle =>
      'ئۆچۈرۈلگەندە ئەسەر ئىسمىنى تېكىست قىلىپ كۆرسىتىدۇ';

  @override
  String get detailSectionTagline => 'خەتكۈچ';

  @override
  String get detailSectionPoster => 'پوستېر';

  @override
  String get detailSectionVersionBadge => 'نەشر بەلگىسى';

  @override
  String get detailSectionUpNext => 'كېيىنكىسى';

  @override
  String get detailSectionLyrics => 'ناخشا تېكىستى';

  @override
  String get detailSectionCast => 'ئېكرانغا چىقىرىش';

  @override
  String get detailSectionCastSubtitle => 'توپلام بەتلىرىدىمۇ كۆرسىتىش';

  @override
  String get detailSectionCrew => 'رېژىسسور ۋە سېنارىستلار';

  @override
  String get detailSectionStudios => 'ئىستۇدىيەلەر';

  @override
  String get detailSectionChapters => 'باب';

  @override
  String get detailSectionExtras => 'قوشۇمچىلار';

  @override
  String get detailSectionCollections => 'توپلام';

  @override
  String get detailSectionMoreLikeThis => 'بۇنىڭغا ئوخشاش';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'ئوخشاش ئالبوم ۋە سەنئەتكارلارنىمۇ كۆرسىتىش';

  @override
  String get detailSectionMoreEpisodes => 'باشقا قىسىملار';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'قىسىم بەتلىرىدە';

  @override
  String get detailSectionMediaInfo => 'مېدىيا ئۇچۇرى';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ھۆججەت، ئېقىملار ۋە بىۋاسىتە قويۇش تەكشۈرۈشى';

  @override
  String get detailSectionSeerrGenresTags => 'ژانىر ۋە خەتكۈچلەر';

  @override
  String get detailSectionSeerrStats => 'ستاتىستىكا';

  @override
  String get detailSectionSeerrStreaming => 'ئېقىم مۇلازىمەتلىرى';

  @override
  String get seerrStreamingOn => 'قويۇلۇۋاتقان سۇپىلار';

  @override
  String get detailSectionSeerrRecommendations => 'تەۋسىيە';

  @override
  String get detailSectionSeerrSimilar => 'ئوخشاش ئەسەرلەر';

  @override
  String get detailSectionSeerrCollection => 'توپلام بەننەرى';

  @override
  String get detailSectionSeerrPersonAppearances => 'قاتناشقان ئەسەرلەر';

  @override
  String get detailSectionSeerrPersonCrew =>
      'ئىجادىيەت گۇرۇپپىسىدىكى ئەسەرلىرى';

  @override
  String get detailSectionPersonPagesSubtitle => 'شەخس بەتلىرىدە';

  @override
  String get detailSectionBiography => 'تەرجىمىھالى';

  @override
  String get detailSectionBirthplace => 'تۇغۇلغان جاي';

  @override
  String get detailSectionPersonLinks => 'ئۇلانمىلار';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb، TMDB ۋە ئىجتىمائىي تاراتقۇلار';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist ئۇسلۇبى Spotlight قا تاپشۇرغان بەتلەردە كۆرسىتىلىدۇ';

  @override
  String get detailSectionGuestAppearances => 'مېھمان سۈپىتىدە قاتناشقانلىرى';

  @override
  String get detailSectionMusicVideos => 'مۇزىكا سىنلىرى';

  @override
  String get detailSectionPlaylistOrder => 'قويۇش تىزىملىكى تەرتىپى';

  @override
  String get detailSectionBookGenres => 'كىتاب ژانىرلىرى';

  @override
  String get detailSectionPhotoExif => 'سۈرەت تەپسىلاتلىرى';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'كېيىنكىسى: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'بۈگۈن';

  @override
  String get upcomingEpisodeTomorrow => 'ئەتە';

  @override
  String get radarrCalendarRow => 'پات ئارىدا چىقىدىغان كىنولار (Radarr)';

  @override
  String get sonarrCalendarRow => 'پات ئارىدا چىقىدىغان يۈرۈشلۈكلەر (Sonarr)';

  @override
  String get mergedCalendarRow => 'پات ئارىدا چىقىدىغانلار';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr ۋە Sonarr كالېندارلىرى';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr كالېندارى';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr كالېندارى';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days كۈندىن كېيىن',
      one: 'ئەتە',
      zero: 'بۈگۈن',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'كىنوخانا';

  @override
  String get calendarReleaseDigital => 'رەقەملىك';

  @override
  String get calendarReleasePhysical => 'فىزىكىلىق';

  @override
  String get upcomingCalendars => 'پات ئارىدىكى كالېندارلار';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr ۋە Sonarr قۇرلىرىدا نېمە كۆرسىتىلىدىغانلىقىنى تاللاڭ.';

  @override
  String get radarrCalendarShowCinema =>
      'يېقىندا كىنوخانىغا چىقىدىغان كىنولارنى كۆرسىتىش';

  @override
  String get radarrCalendarShowDigital =>
      'يېقىندا رەقەملىك چىقىدىغان كىنولارنى كۆرسىتىش';

  @override
  String get radarrCalendarShowPhysical =>
      'يېقىندا دىسكىدا چىقىدىغان كىنولارنى كۆرسىتىش';

  @override
  String get calendarShowReleaseDate => 'باش بەتتە تارقىتىش ۋاقتىنى كۆرسىتىش';

  @override
  String get radarrCalendarHideDownloaded =>
      'مۇلازىمېتىردا بار كىنولارنى يوشۇرۇش';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'قىسىم ئۇچۇرىنى كۆرسىتىش';

  @override
  String get sonarrCalendarHideDownloaded =>
      'مۇلازىمېتىردا بار قىسىملارنى يوشۇرۇش';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr ۋە Radarr كالېندارلىرىنى بىرلەشتۈرۈش';

  @override
  String get moveUp => 'يۆتكەڭ';

  @override
  String get moveDown => 'تۆۋەنگە يۆتكەڭ';

  @override
  String get buttonOrderHint =>
      'تەرتىپنى ئۆزگەرتىش ئۈچۈن ئوق كۇنۇپكىلىرىنى ئىشلىتىڭ. يىراقتىن تىزگىنلىگۈچتە سول ۋە ئوڭ كۇنۇپكا گەۋدىلەنگەن كۇنۇپكىنى يۆتكەيدۇ. بىرىنى تاقىسىڭىز، ئۇ باشقىلىرىنىڭ ئاستىغا چۈشۈپ كېتىدۇ.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'پەقەت بىرگە كۆرۈش گۇرۇپپىسىدا بولغاندا كۆرسىتىلىدۇ';

  @override
  String get orientationLock => 'يۆنىلىش قۇلۇپى';

  @override
  String get fullscreen => 'پۈتۈن ئېكران';

  @override
  String get audioBehavior => 'ئاۋاز ھەرىكىتى';

  @override
  String get downmixToStereo => 'ستېرېئوغا تۆۋەنلىتىش';

  @override
  String get defaultAudioLanguage => 'كۆڭۈلدىكى ئاۋاز تىلى';

  @override
  String get fallbackAudioLanguage => 'زاپاس ئاۋاز تىلى';

  @override
  String get preferDefaultAudioTrack => 'سۈكۈتتىكى ئاۋاز يولىنى ئالدىن تاللاش';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'تىللارنى ماسلاشتۇرۇشتىن بۇرۇن ھۆججەتتە سۈكۈتتىكى دەپ بەلگىلەنگەن يولنى تاللاش.';

  @override
  String get preferAudioDescription =>
      'ئاۋازلىق چۈشەندۈرۈش يوللىرىنى ئالدىن تاللاش';

  @override
  String get preferAudioDescriptionDescription =>
      'نورمال يوللاردىن كۆرە ئاۋازلىق چۈشەندۈرۈش يوللىرىنى ئالدىن تاللايدۇ.';

  @override
  String get autoServerDefault => 'ئاپتوماتىك (مۇلازىمېتىر سۈكۈتتىكى)';

  @override
  String get english => 'ئىنگىلىزچە';

  @override
  String get spanish => 'ئىسپانچە';

  @override
  String get french => 'فىرانسۇزچە';

  @override
  String get german => 'گېرمانچە';

  @override
  String get italian => 'ئىتالىيانچە';

  @override
  String get portuguese => 'پورتۇگال تىلى';

  @override
  String get japanese => 'ياپون';

  @override
  String get korean => 'كورېيە';

  @override
  String get chinese => 'خەنزۇچە';

  @override
  String get russian => 'رۇسچە';

  @override
  String get arabic => 'ئەرەبچە';

  @override
  String get hindi => 'ھىندىچە';

  @override
  String get dutch => 'گوللاندىيە';

  @override
  String get swedish => 'شىۋىتسىيە';

  @override
  String get norwegian => 'نورۋېگچە';

  @override
  String get danish => 'دانىيەچە';

  @override
  String get finnish => 'فىنلاندىيە';

  @override
  String get polish => 'پولشا';

  @override
  String get ac3Passthrough => 'AC3 بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get dtsPassthrough => 'DTS بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get trueHdSupport => 'TrueHD قوللاش';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ئاۋاز پەقەت AVR غا; قوبۇللىغۇچنى قوللاش ۋە DTS مەنبە يولىنى تەلەپ قىلىدۇ';

  @override
  String get settingsAudioFallbackCodec => 'زاپاس ئاۋاز كودېكى';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'مەنبە ئېقىمنى بىۋاسىتە قويغىلى ياكى بىۋاسىتە ئۆتكۈزگىلى بولمىغاندا، كۆپ قاناللىق ئاۋازنى كود ئۆزگەرتىدىغان نىشان فورماتنى تاللاڭ.';

  @override
  String get transcodeAudioCodecs => 'كود ئايلاندۇرىدىغان ئاۋاز كودېكلىرى';

  @override
  String get transcodeAudioCodecsDescription =>
      'مۇلازىمېتىر بۇ فورماتلاردىكى ئاۋازلارنى ئەسلى پېتى ئەۋەتمەستىن ئايلاندۇرىدۇ.';

  @override
  String get settingsAudioFallbackCodecAuto => 'ئاپتوماتىك تونۇش\n(تەۋسىيە)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(سۈكۈتتىكى)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(پەقەت ستېرېئو)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(ئۈنۈملۈك)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(يوقىتىشسىز)';

  @override
  String get settingsMaxAudioChannels => 'ئەڭ كۆپ ئاۋاز قاناللىرى';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'ئاۋاز ئۈسكۈنىڭىزنىڭ ئەڭ كۆپ قانال سانىنى تەڭشەڭ. بۇ چەكتىن ئاشقان كۆپ قاناللىق ئېقىملار تۆۋەنلىتىلىدۇ ياكى كود ئۆزگەرتىلىدۇ.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ئاپتوماتىك تونۇش\n(قاتتىق دېتال سۈكۈتتىكىسى)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 مونو';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ستېرېئو';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 تۆت قاناللىق';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 ئورام ئاۋاز';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 ئورام ئاۋاز';

  @override
  String get settingsAudioPassthroughAdvanced => 'بىۋاسىتە ئۆتكۈزۈش (ئالىي)';

  @override
  String get settingsAudioCodecPassthrough => 'كودېك بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'پەقەت AVR ياكى HDMI ئۈسكۈنىڭىز قوللايدىغان فورماتلارنىلا قوزغىتىڭ.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS يادرو بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioPassthroughMode => 'بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'قىسىلغان ئايلانما ئاۋازنىڭ تېلېۋىزور ياكى قوبۇللىغۇچقا قانداق يەتكۈزۈلۈشى.';

  @override
  String get settingsAudioDelayDecoded => 'ئاۋاز كېچىكىشى (كود يېشىلگەن)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'بۇ ئۈسكۈنە ئاۋاز كودىنى يەشكەندە بارلىق سىنلارغا قوللىنىلىدۇ. مەنپىي قىممەت ئاۋازنى بالدۇرراق قويىدۇ.';

  @override
  String get settingsAudioDelayPassthrough =>
      'ئاۋاز كېچىكىشى (بىۋاسىتە ئۆتكۈزۈش)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'ئاۋاز تېلېۋىزورىڭىز ياكى قوبۇللىغۇچىڭىزغا بىۋاسىتە ئۆتكۈزۈلگەندە بارلىق سىنلارغا قوللىنىلىدۇ. مەنپىي قىممەت ئاۋازنى بالدۇرراق قويىدۇ.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'تاقالغان (ھەمىشە بۇ ئۈسكۈنىدە كود يېشىلىدۇ)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'ئاپتوماتىك (بايقالغان ئۈسكۈنە ئىقتىدارىغا ماسلاشتۇرۇش)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'قولدا (تۆۋەندىن فورماتلارنى تاللاڭ)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Apple ئۈسكۈنىڭىز قايسى ئاۋازنىڭ قوبۇللىغۇچىڭىزغا شۇ پېتى يەتكۈزۈلىدىغانلىقىنى ئۆزى قارار قىلىدۇ. DTS ۋە TrueHD ھەمىشە ئاۋۋال ئۈسكۈنىدە كودى يېشىلىدۇ.';

  @override
  String get settingsAudioPassthroughOutput => 'بىۋاسىتە ئۆتكۈزۈش چىقىشى';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI ئۇلىنىشى ئۈچۈن بىت ئېقىمىنى ئوراش ئۇسۇلى. بۇ ئۈسكۈنىدە بىۋاسىتە ئۆتكۈزۈشتە ئاۋاز چىقمىسا ياكى ئۈزۈلۈپ قالسا، ئەپ ئورىغۇچىنى سىناپ بېقىڭ.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'ئاپتوماتىك، سىستېما ئورىغۇچى (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'ئەپ ئورىغۇچى (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'ئەپ (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'پەقەت TrueHD ئۈچۈن ئەپ ئورىغۇچى';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'ئەپ (پەقەت TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'كۆپىنچە تېلېۋىزور ۋە قوبۇللىغۇچلار بىلەن نورمال ئىشلەيدۇ. مۇشۇنىڭدىن باشلاڭ.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'ئاپتوماتىك ھالەتتە بىۋاسىتە ئۆتكۈزۈشتە ئاۋاز چىقمىسا ياكى ئۈزۈلۈپ قالسا، بۇنى سىناپ بېقىڭ.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'ئاپتوماتىك ھالەتتە TrueHD قويۇلغاندا Atmos چىقمىسا، ئەمما ئەپ ئورىغۇچى بىلەن باشقا فورماتلار باشلانمىسا، بۇنى سىناپ بېقىڭ.';

  @override
  String get settingsAudioPassthroughFallback =>
      'ئاۋازسىز بىۋاسىتە ئۆتكۈزۈشنىڭ كودىنى يېشىش';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'ئەگەر چىقىش ئۈسكۈنىسى بىۋاسىتە ئۆتكۈزۈش يولىنى قويالماي ئاۋازسىز قالسا، ئۇنىڭ ئورنىغا كودىنى بۇ ئۈسكۈنىدە يېشىدۇ.';

  @override
  String get settingsDownmixToStereoDescription =>
      'كودى يېشىلگەن بارلىق ئاۋازنى ئىككى قانالغا قىسقارتىپ ئارىلاشتۇرىدۇ.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'E-AC-3 نى بىۋاسىتە ئۆتكۈزۈش، Dolby Atmos (JOC) نىمۇ ئۆز ئىچىگە ئالىدۇ.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS-HD نى بىۋاسىتە ئۆتكۈزۈش، DTS:X نىمۇ ئۆز ئىچىگە ئالىدۇ.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'TrueHD نى بىۋاسىتە ئۆتكۈزۈش، Dolby Atmos نىمۇ ئۆز ئىچىگە ئالىدۇ.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsDetectedAudioCapabilities => 'تونۇلغان ئاۋاز ئىقتىدارلىرى';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ئىجرا ۋاقتى ئىقتىدار كۆرۈنۈشى تېخى يوق.';

  @override
  String get settingsAudioRouteLabel => 'يۆنىلىش';

  @override
  String get settingsAudioDecodeLabel => 'كودسىزلاش';

  @override
  String get settingsAudioPassthroughLabel => 'بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get settingsAudioHdRoute => 'HD ئاۋاز يۆنىلىشى';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ياڭراتقۇ';

  @override
  String get settingsAudioRouteHeadphones => 'تىڭشىغۇچ';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count قانال PCM';
  }

  @override
  String get nightMode => 'كېچە ھالىتى';

  @override
  String get compressDynamicRange => 'ھەرىكەتچان دائىرىنى پىرىسلاش';

  @override
  String get advancedMpv => 'ئىلغار mpv';

  @override
  String get enableCustomMpvConf => 'Custom mpv.conf نى قوزغىتىڭ';

  @override
  String get applyMpvConfBeforePlayback =>
      'قويۇش باشلىنىشتىن بۇرۇن ئىشلەتكۈچى بەلگىلىگەن mpv.conf نى ئىشلىتىڭ';

  @override
  String get unsafeAdvancedMpvOptions => 'بىخەتەر ئىلغار mpv تاللانمىلىرى';

  @override
  String get unsafeMpvOptionsDescription =>
      'تېخىمۇ كەڭ بولغان mpv تاللانمىلىرىغا يول قويۇڭ. ئويناش ھەرىكىتىنى بۇزۇشى مۇمكىن.';

  @override
  String get hardwareDecoding => 'قاتتىق دېتال يېشىش';

  @override
  String get hardwareDecodingSubtitle =>
      'ئىقتىدارنى ئۆستۈرۈشى مۇمكىن ، ئەمما بەزى ئۈسكۈنىلەردە قويۇش مەسىلىسى كېلىپ چىقىشى مۇمكىن.';

  @override
  String get nextUpAndQueuing => 'كېيىنكى Up & ئۆچرەت';

  @override
  String get nextUpDisplay => 'كېيىنكىسى كۆرسىتىلىشى';

  @override
  String get extended => 'كېڭەيتىلگەن';

  @override
  String get minimal => 'ئاددىي';

  @override
  String get nextUpTimeout => 'كېيىنكىسى ۋاقىت چېكى';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'مېدىيا ئۆچرەت';

  @override
  String get autoQueueNextEpisodes => 'كېيىنكى بۆلەكلەر ئاپتوماتىك ئۆچرەت';

  @override
  String get stillWatchingPrompt => 'يەنىلا كۆزىتىۋاتىدۇ';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes بۆلۈم / $hours سائەتتىن كېيىن';
  }

  @override
  String get resumeAndSkip => 'ئەسلىگە كەلتۈرۈش ۋە ئاتلاش';

  @override
  String get resumeRewind => 'ئەسلىگە كەلتۈرۈش';

  @override
  String get unpauseRewind => 'Rewind نى توختىتىڭ';

  @override
  String get fiveSeconds => '5 سېكۇنت';

  @override
  String get tenSeconds => '10 سېكۇنت';

  @override
  String get fifteenSeconds => '15 سېكۇنت';

  @override
  String get thirtySeconds => '30 سېكۇنت';

  @override
  String get skipBackLength => 'كەينىگە قايتىش';

  @override
  String get skipForwardLength => 'ئالغا ئىلگىرىلەش ئۇزۇنلۇقىدىن ئاتلاڭ';

  @override
  String get customMpvConfPath => 'خاسلاشتۇرۇلغان mpv.conf يولى';

  @override
  String get notSetMpvConf =>
      'تەڭشەلمىدى. Moonfin ئەپ / سانلىق مەلۇمات قىسقۇچتا سۈكۈتتىكى mpv.conf نى سىنايدۇ.';

  @override
  String get selectMpvConf => 'mpv.conf نى تاللاڭ';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'ئۇسلۇب تەڭشىكى (چوڭ-كىچىكلىكى ، رەڭگى ، offset) تېكىستنى ئاساس قىلغان تارماق مەزمۇنلارغا ئىشلىتىلىدۇ (SRT, VTT, TTML). «ASS / SSA Direct Play» ئېتىۋېتىلمىسە ، ASS / SSA تارماق تېمىسى ئۆزىگە قىستۇرۇلغان ئۇسلۇبنى ئىشلىتىدۇ. Bitmap subtitles (PGS, DVB, VobSub) نى ئەسلىگە كەلتۈرگىلى بولمايدۇ.';

  @override
  String get defaultSubtitleLanguage => 'سۈكۈتتىكى تېما تىلى';

  @override
  String get subtitleDownloadLanguages => 'ئاستى خەت چۈشۈرۈش تىللىرى';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'ئاستى خەت چۈشۈرگەندە ئىزدىلىدىغان تىللار، ئەڭ كۆپ بولغاندا 5 تىل. ئاپتوماتىك ھالەتتە سۈكۈتتىكى ئاستى خەت تىلىڭىز ياكى سىندىن تاللانغان بىر تىل ئىزدىلىدۇ.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'ئالدىن تاللىنىدىغان قوشۇمچە ئاستى خەت تىلى';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'بىرلا ۋاقىتتا ئىككىنچى ئاستى خەت يولىنىمۇ كۆرسىتىش. ئاستى خەت تىزىملىكىدە ئالدى بىلەن ئاساسىي ياكى ئىككىنچى يول سورىلىدۇ';

  @override
  String get defaultToNoSubtitles => 'سۈكۈتتىكى مەزمۇن يوق';

  @override
  String get turnOffSubtitlesByDefault => 'سۈكۈتتىكى مەزمۇنلارنى ئېتىۋېتىڭ';

  @override
  String get subtitleSize => 'ئېكران خېتى چوڭلۇقى';

  @override
  String get primarySubtitleSlot => 'ئاساسلىق يول';

  @override
  String get secondarySubtitleSlot => 'قوشۇمچە يول';

  @override
  String get secondarySubtitleTrack => 'ئىككىنچى ئاستى خەت';

  @override
  String get secondaryDelayAdjustment => 'قوشۇمچە كېچىكىش تەڭشىكى';

  @override
  String decreaseValue(String setting) {
    return '$setting نى ئازايتىش';
  }

  @override
  String increaseValue(String setting) {
    return '$setting نى ئاشۇرۇش';
  }

  @override
  String get textFillColor => 'تېكىست تولدۇرۇش رەڭگى';

  @override
  String get backgroundColor => 'تەگلىك رەڭگى';

  @override
  String get textStrokeColor => 'خەت گىرۋەك رەڭگى';

  @override
  String get subtitleCustomization => 'ئېكران خېتىنى خاسلاشتۇرۇش';

  @override
  String get subtitleCustomizationDescription => 'تارماق كۆرۈنۈشنى خاسلاشتۇرۇڭ';

  @override
  String get subtitleMode => 'ئېكران خېتى ھالىتى';

  @override
  String get subtitleModeFlagged => 'بەلگىلەنگەن';

  @override
  String get subtitleModeAlways => 'ھەمىشە';

  @override
  String get subtitleModeForeign => 'چەت تىلى';

  @override
  String get subtitleModeForced => 'مەجبۇرىي';

  @override
  String get subtitleModeFlaggedDescription =>
      'مېدىيا ھۆججىتىنىڭ مېتا ئۇچۇرىدا «سۈكۈتتىكى» ياكى «مەجبۇرىي» دەپ بەلگىلەنگەن يوللارنى قويىدۇ.';

  @override
  String get subtitleModeAlwaysDescription =>
      'سىن ھەر قېتىم باشلانغاندا ئېكران خېتىنى ئۆزلۈكىدىن يۈكلەپ كۆرسىتىدۇ.';

  @override
  String get subtitleModeForeignDescription =>
      'سۈكۈتتىكى ئاۋاز يولى چەت تىلىدا بولسا، ئېكران خېتىنى ئۆزلۈكىدىن ئاچىدۇ.';

  @override
  String get subtitleModeForcedDescription =>
      'پەقەت مەجبۇرىي مېتا بەلگىسى قويۇلغان ئېكران خەتلىرىنىلا يۈكلەيدۇ.';

  @override
  String get subtitleModeNoneDescription =>
      'ئېكران خېتىنى ئۆزلۈكىدىن يۈكلەشنى پۈتۈنلەي تاقايدۇ.';

  @override
  String get fallbackSubtitleLanguage => 'زاپاس ئېكران خېتى تىلى';

  @override
  String get subtitleStream => 'ئېكران خېتى ئېقىمى';

  @override
  String get subtitlePreviewText =>
      'تېز قوڭۇر تۈلكە ھورۇن ئىتنىڭ ئۈستىگە سەكرىدى';

  @override
  String get verticalOffset => 'تىك يۆنىلىشتىكى ئېغىش';

  @override
  String get pgsDirectPlay => 'PGS بىۋاسىتە قويۇش';

  @override
  String get directPlayPgsSubtitles => 'بىۋاسىتە PGS تارماق تېمىسى';

  @override
  String get assSsaDirectPlay => 'ASS / SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles =>
      'بىۋاسىتە ئويناش ASS / SSA تارماق تېما';

  @override
  String get white => 'ئاق';

  @override
  String get black => 'قارا';

  @override
  String get yellow => 'سېرىق';

  @override
  String get green => 'يېشىل';

  @override
  String get cyan => 'يېشىل كۆك';

  @override
  String get red => 'قىزىل';

  @override
  String get transparent => 'سۈزۈك';

  @override
  String get semiTransparentBlack => 'يېرىم سۈزۈك قارا';

  @override
  String get semiTransparentWhite => 'يېرىم سۈزۈك ئاق';

  @override
  String get lightGray => 'ئاچ كۈلرەڭ';

  @override
  String get darkGray => 'قېنىق كۈلرەڭ';

  @override
  String get blue => 'كۆك';

  @override
  String get magenta => 'قىزغۇچ بىنەپشە';

  @override
  String get global => 'ئومۇمىي';

  @override
  String get desktop => 'ئۈستەل يۈزى';

  @override
  String get mobile => 'كۆچمە';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile ئارخىپىنىڭ تەڭشەكلىرى يۈكلەندى.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile ئارخىپىنىڭ تەڭشەكلىرىنى يۈكلەش مەغلۇپ بولدى.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'يەرلىك تەڭشەكلەر $profile ئارخىپىغا ماسقەدەملەندى.';
  }

  @override
  String get syncing => 'ماسقەدەملەش ...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile نى ئەسلىگە قايتۇرامسىز؟';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'بۇ مەشغۇلات $profile پروفىلىنى مۇلازىمېتىردىن ئۆچۈرىدۇ ھەمدە بۇ ئۈسكۈنىدىكى بارلىق ماسقەدەملەنگەن تەڭشەكلەرنى سۈكۈتتىكى ھالىتىگە قايتۇرىدۇ.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'بۇ مەشغۇلات ساقلانغان بارلىق پروفىللارنى مۇلازىمېتىردىن ئۆچۈرىدۇ ھەمدە بۇ ئۈسكۈنىدىكى بارلىق ماسقەدەملەنگەن تەڭشەكلەرنى سۈكۈتتىكى ھالىتىگە قايتۇرىدۇ.';

  @override
  String profileReset(String profile) {
    return '$profile پروفىلى سۈكۈتتىكى ھالىتىگە قايتۇرۇلدى.';
  }

  @override
  String get resetRatingsTitle => 'باھالارنى ئەسلىگە قايتۇرامسىز؟';

  @override
  String get resetRatingsDescription =>
      'بۇ مەشغۇلات قايسى مەنبەلەرنىڭ كۆرۈنىدىغانلىقى ۋە كۆرۈنۈش تەرتىپىنى ئۆز ئىچىگە ئالغان بارلىق باھا تەڭشەكلىرىنى سۈكۈتتىكى ھالىتىگە قايتۇرىدۇ.';

  @override
  String get ratingsReset => 'باھا تەڭشەكلىرى سۈكۈتتىكى ھالىتىگە قايتۇرۇلدى.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile پروفىلىنى ئەسلىگە قايتۇرۇش مەغلۇب بولدى.';
  }

  @override
  String get profileSyncHidden => 'ئارخىپ ماسقەدەملەش يوشۇرۇنغان';

  @override
  String get enablePluginSyncDescription =>
      'قىستۇرما تەڭشەكلىرىدە مۇلازىمېتىر قىستۇرما ماسقەدەملەشنى قوزغىتىپ ، بۇ يەردىكى ئارخىپ كونتروللىرىنى كۆرسىتىدۇ.';

  @override
  String get quality => 'سۈپەت';

  @override
  String get defaultDownloadQuality => 'سۈكۈتتىكى چۈشۈرۈش سۈپىتى';

  @override
  String get network => 'تور';

  @override
  String get wifiOnlyDownloads => 'پەقەت WiFi نىلا چۈشۈرۈش';

  @override
  String get tvOfflineDownloads => 'تورسىز چۈشۈرۈشنى قوزغىتىش';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'مەزمۇن بەتلىرىدە چۈشۈرۈش مەشغۇلاتلىرىنى كۆرسىتىش';

  @override
  String get reportDownloadsActivity => 'چۈشۈرۈشلەرنى مۇلازىمېتىردا كۆرسىتىش';

  @override
  String get reportDownloadsActivitySubtitle =>
      'مۇلازىمېتىر باشقۇرغۇچىسىنىڭ كود ئۆزگەرتىلگەن چۈشۈرۈشلىرىڭىزنى باشقۇرۇش تاختىسىدا كۆرۈشىگە يول قويىدۇ';

  @override
  String get onlyDownloadOnWifi => 'پەقەت WiFi غا ئۇلانغاندىلا چۈشۈرۈڭ';

  @override
  String get storage => 'ساقلاش';

  @override
  String get storageUsed => 'ساقلاش بوشلۇقى ئىشلىتىلىدۇ';

  @override
  String get manage => 'باشقۇرۇش';

  @override
  String get calculating => 'ھېسابلاش ...';

  @override
  String get downloadLocation => 'ئورنى چۈشۈرۈڭ';

  @override
  String get defaultLabel => 'سۈكۈتتىكى';

  @override
  String get sdCard => 'SD كارتا';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android پەقەت Moonfin نىڭ ئۆز قىسقۇچلىرىغىلا يېزىشىغا يول قويىدۇ، بۇ ئۈسكۈنىدە بولسا ئېلىۋېتىشكە بولىدىغان ساقلىغۇچ يوق. چۈشۈرۈلگەن مەزمۇنلارنى باشقا ئەپلەرمۇ زىيارەت قىلالايدىغان ئورۇندا ساقلاش ئۈچۈن، يۇقىرىدىكى «چۈشۈرۈش قىسقۇچىغا ساقلاش» تاللانمىسىنى قوزغىتىڭ.';

  @override
  String get saveToDownloadsFolder => 'چۈشۈرۈش قىسقۇچىغا ساقلاڭ';

  @override
  String get downloadsVisibleToOtherApps =>
      'چۈشۈرۈش / Moonfin - باشقا ئەپلەرگە كۆرۈنىدۇ';

  @override
  String get dangerZone => 'خەتەر رايونى';

  @override
  String get clearAllDownloads => 'بارلىق چۈشۈرۈشلەرنى تازىلاڭ';

  @override
  String get original => 'ئەسلى';

  @override
  String get changeDownloadLocation => 'چۈشۈرۈش ئورنىنى ئۆزگەرتىش';

  @override
  String get changeDownloadLocationDescription =>
      'يېڭى چۈشۈرۈشلەر تاللانغان ھۆججەت قىسقۇچقا ساقلىنىدۇ. ھازىر بار بولغان چۈشۈرۈشلەر ھازىرقى ئورنىدا ساقلىنىدۇ ، ساقلاش تەڭشىكىدىن باشقۇرغىلى بولىدۇ.';

  @override
  String get confirm => 'جەزملەشتۈرۈڭ';

  @override
  String get cannotWriteToFolder =>
      'تاللانغان قىسقۇچقا يازغىلى بولمايدۇ. باشقا ئورۇننى تاللاڭ ياكى ساقلاش ئىجازەتنامىسى بېرىڭ.';

  @override
  String get saveToDownloadsFolderQuestion => 'چۈشۈرۈش قىسقۇچىغا ساقلامسىز؟';

  @override
  String get saveToDownloadsFolderDescription =>
      'چۈشۈرۈلگەن مېدىيا ئۈسكۈنىڭىزدىكى چۈشۈرۈش / Moonfin غا ساقلىنىدۇ. بۇ ھۆججەتلەر سىزنىڭ رەسىم ئامبىرىڭىز ياكى مۇزىكا قويغۇچ قاتارلىق باشقا ئەپلەرگە كۆرۈنىدۇ.\n\nھازىر بار بولغان چۈشۈرۈشلەر ھازىرقى ئورنىدا قالىدۇ.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'كود ئايلاندۇرۇلۇۋاتىدۇ: قالغان ۋاقىت نامەلۇم';

  @override
  String get enable => 'قوزغىتىش';

  @override
  String get clearAllDownloadsWarning =>
      'بۇ چۈشۈرۈلگەن بارلىق مېدىيانى ئۆچۈرۈۋېتىدۇ ، ئەمەلدىن قالدۇرغىلى بولمايدۇ.';

  @override
  String get clearAll => 'ھەممىنى تازىلاش';

  @override
  String get navigationStyle => 'يول باشلاش ئۇسلۇبى';

  @override
  String get topBar => 'ئۈستى بالداق';

  @override
  String get leftSidebar => 'سول تەرەپ يانبالدىقى';

  @override
  String get showShuffleButton => 'Shuffle كۇنۇپكىسىنى كۆرسەت';

  @override
  String get showGenresButton => 'ژانىر كۇنۇپكىسىنى كۆرسەت';

  @override
  String get showFavoritesButton => 'ياقتۇرىدىغان كۇنۇپكىنى كۆرسەت';

  @override
  String get showLiveTvButton => 'بىۋاسىتە تېلېۋىزىيە كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get showDownloadsButton => 'چۈشۈرۈش كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get showLibrariesInButton => 'قورالبالدىقىدا كۈتۈپخانىلارنى كۆرسەت';

  @override
  String get showLibrariesIndividually => 'كۈتۈپخانىلارنى ئايرىم كۆرسىتىش';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'ھەر بىر كۈتۈپخانىنى كۈتۈپخانىلار تىزىملىكىنىڭ ئورنىغا يېتەكلەش بالدىقىدا ئايرىم كۇنۇپكا قىلىپ كۆرسىتىش';

  @override
  String get navbarAlwaysExpanded =>
      'يولباشچى بالداق خەتلىرىنى ھەمىشە كۆرسىتىش';

  @override
  String get showSeerrButton => 'Seerr كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get navbarOpacity => 'يولباشچى بالداق تۇتۇقلۇقى';

  @override
  String get navbarColor => 'Navbar رەڭ';

  @override
  String get mediaBarOverlayColor => 'قاپلىما رەڭگى';

  @override
  String get mediaBarOverlayOpacity => 'قاپلىما تۇتۇقلۇقى';

  @override
  String get gray => 'كۈلرەڭ';

  @override
  String get darkBlue => 'قېنىق كۆك';

  @override
  String get purple => 'بىنەپشە';

  @override
  String get teal => 'كۆكۈش يېشىل';

  @override
  String get navy => 'دېڭىز ئارمىيىسى';

  @override
  String get charcoal => 'كۆمۈر';

  @override
  String get brown => 'قوڭۇر';

  @override
  String get darkRed => 'قېنىق قىزىل';

  @override
  String get darkGreen => 'قېنىق يېشىل';

  @override
  String get slate => 'تاش كۈلرەڭ';

  @override
  String get indigo => 'كۆك بىنەپشە';

  @override
  String get libraryDisplay => 'كۈتۈپخانا كۆرسىتىش';

  @override
  String get posterLabel => 'پوستېر';

  @override
  String get thumbnailLabel => 'كىچىك كۆرۈنۈش';

  @override
  String get bannerLabel => 'بايراق';

  @override
  String get overridePerLibrarySettings =>
      'كۈتۈپخانىنىڭ تەڭشەكلىرىنى قاپلىۋېتىڭ';

  @override
  String get applyImageTypeToAllLibraries =>
      'رەسىم ئامبىرىنى بارلىق كۈتۈپخانىلارغا ئىشلىتىڭ';

  @override
  String get multiServerLibraries => 'كۆپ مۇلازىمېتىر كۈتۈپخانىلىرى';

  @override
  String get showLibrariesFromAllServers =>
      'بارلىق ئۇلانغان مۇلازىمېتىرلاردىكى كۈتۈپخانىلارنى كۆرسەت';

  @override
  String get mergeLibrariesByType =>
      'كىنو ۋە يۈرۈشلۈك كۈتۈپخانىلىرىنى بىرلەشتۈرۈش';

  @override
  String get mergeLibrariesByTypeDescription =>
      'كۆپ مۇلازىمېتىرلىق كۈتۈپخانىلار قوزغىتىلغاندا، بارلىق مۇلازىمېتىرلار ئۈچۈن بىر «كىنولار» كۈتۈپخانىسى ۋە بىر «يۈرۈشلۈكلەر» كۈتۈپخانىسى كۆرسىتىلىدۇ. بىر قانچە مۇلازىمېتىردا بار مەزمۇن پەقەت بىر قېتىملا تىزىلىدۇ.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مۇلازىمېتىردا',
      one: '$count مۇلازىمېتىردا',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return '$servers دا ئۆزگەرتىلمىدى';
  }

  @override
  String get recentlyAddedAndReleased => 'يېقىندا قوشۇلغان ۋە تارقىتىلغانلار';

  @override
  String get hideWatchedInRecentRows => 'كۆرۈلگەنلەرنى يوشۇرۇش';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'يېقىندا قوشۇلغان ۋە تارقىتىلغان باش بەت قۇرلىرىدىن كۆرۈلگەن مەزمۇنلارنى يوشۇرىدۇ.';

  @override
  String get mergeRecentRowsByType =>
      'يېقىنقى قۇرلارنى تۈرى بويىچە بىرلەشتۈرۈش';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'باش بەتتىكى «يېقىندا قوشۇلغان» ۋە «يېقىندا تارقىتىلغان» قۇرلىرى ئۈچۈن ئوخشاش تۈردىكى ئايرىم كۈتۈپخانىلارنى بىرلەشتۈرىدۇ.';

  @override
  String get libraryView => 'كۈتۈپخانا كۆرۈنۈشى';

  @override
  String get libraryStyle => 'سىن كۈتۈپخانىسى ئۇسلۇبى';

  @override
  String get libraryStyleDescription =>
      'كلاسسىك ئۇسلۇب سىنبەلگە كۇنۇپكىلىرى بار ئەسلى باش قۇردۇر. زامانىۋى ئۇسلۇب ئىزدەش بىلەن نامى يېزىلغان تەرتىپلەش، گۇرۇپپىلاش ۋە سۈزگۈچ كۇنۇپكىلىرىنى بىر بالداققا ئورۇنلاشتۇرىدۇ. چاپلانغان ئۇسلۇب كونتروللار بىلەن ھەرپلەرنى يان تاختىغا يۆتكەيدۇ.';

  @override
  String get libraryStyleDescriptionPhone =>
      'كلاسسىك ئۇسلۇب سىنبەلگە كۇنۇپكىلىرى بار ئەسلى باش قۇردۇر. زامانىۋى ئۇسلۇب ئىزدەشنىڭ ئاستىغا نامى يېزىلغان تەرتىپلەش، گۇرۇپپىلاش ۋە سۈزگۈچ تاللانما كۇنۇپكىلىرىنى قوشىدۇ. چاپلانغان ئۇسلۇب كونتروللارنى ئېكراننىڭ ئاستىدىكى بالداقتا تۇتىدۇ.';

  @override
  String get libraryStyleClassic => 'كلاسسىك';

  @override
  String get libraryStyleModern => 'زامانىۋى';

  @override
  String get libraryStyleDocked => 'ئاستىغا مۇقىملانغان';

  @override
  String get bookLibraryStyle => 'كىتاب كۈتۈپخانىسى ئۇسلۇبى';

  @override
  String get bookLibraryStyleDescription =>
      'كلاسسىك — تەۋسىيە ئەسەر ئاستىدىكى ئەسلىدىكى تەكچىلەر. ئوقۇش زالى — ھازىر ئوقۇۋاتقان كىتابىڭىزنى چوڭ كارتىلاردا ئالدىدا كۆرسىتىدۇ. كىتابخانا — پۈتكۈل كۈتۈپخانىنى كاتەكچە شەكلىدە كۆزدىن كەچۈرىدۇ.';

  @override
  String get bookLibraryStyleClassic => 'كلاسسىك';

  @override
  String get bookLibraryStyleReadingRoom => 'ئوقۇش زالى';

  @override
  String get bookLibraryStyleBookstore => 'كىتابخانا';

  @override
  String get musicLibraryStyle => 'مۇزىكا كۈتۈپخانىسى ئۇسلۇبى';

  @override
  String get musicLibraryStyleDescription =>
      'كلاسسىك — «داۋاملاشتۇرۇش» كارتىسى ئاستىدىكى ئەسلىدىكى قۇرلار. تېز زىيارەت — يېقىنقى ئالبوم ۋە قويۇش تىزىملىكلىرىڭىزنىڭ كاتەكچە كۆرۈنۈشىدىن باشلىنىدۇ. تەسىرلىك — ھازىر ئاڭلاۋاتقان ئالبومىڭىز بىلەن باشلىنىدۇ.';

  @override
  String get musicLibraryStyleClassic => 'كلاسسىك';

  @override
  String get musicLibraryStyleQuickAccess => 'تېز زىيارەت';

  @override
  String get musicLibraryStyleImmersive => 'تولۇق كۆرۈنۈشلۈك';

  @override
  String get jumpBackIn => 'داۋاملىق ئاڭلاش';

  @override
  String get yourPlaylists => 'قويۇش تىزىملىكلىرىڭىز';

  @override
  String get fromThisAlbum => 'بۇ ئالبومدىن';

  @override
  String get searchMusic => 'مۇزىكا ئىزدەش';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يۈرۈشلۈك كىتاب',
      one: '1 يۈرۈشلۈك كىتاب',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count داۋاملىشىۋاتىدۇ';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بارلىق $count ئەسەرنى كۆرۈش',
      one: '1 ئەسەرنى كۆرۈش',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'كىتاب ئىزدەش';

  @override
  String get libraryShowLabel => 'كۆرسىتىش';

  @override
  String get libraryAToZ => 'A-Z';

  @override
  String get libraryJumpToLetter => 'ھەرپكە ئاتلاش';

  @override
  String get groupItemsIntoCollections => 'تۈرلەرنى توپلاملارغا گۇرۇپپىلاش';

  @override
  String get hideCollectionAssociatedItems =>
      'ئامبارلارنى كۆرگەندە توپلامغا تەۋە تۈرلەرنى يوشۇرىدۇ';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'ئامبار گۇرۇپپىلاش ئەسكەرتىشى';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'بۇ تەڭشەكنى ئىشلىتىش ئۈچۈن، Jellyfin ياكى Emby مۇلازىمېتىرىڭىزدىكى ئامبارنىڭ كۆرسىتىش تەڭشەكلىرىدە «كىنولارنى توپلاملارغا گۇرۇپپىلاش» ۋە/ياكى «تىياتىرلارنى توپلاملارغا گۇرۇپپىلاش» تاللانمىلىرىنىڭ قوزغىتىلغانلىقىنى جەزملەڭ.';

  @override
  String get libraryVisibility => 'كۈتۈپخانىنىڭ كۆرۈنۈشچانلىقى';

  @override
  String get libraryVisibilityDescription =>
      'ھەر بىر كۈتۈپخانىنىڭ باش بېتىنىڭ كۆرۈنۈشىنى توغرىلاڭ. ئۆزگەرتىشنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن Moonfin نى قايتا قوزغىتىڭ.';

  @override
  String get showInNavigation => 'يول باشلاش';

  @override
  String get showInLatestMedia => 'ئەڭ يېڭى تاراتقۇلاردا كۆرسىتىڭ';

  @override
  String get libraryOrder => 'كۈتۈپخانا تەرتىپى';

  @override
  String get libraryOrderSubtitle => 'كۈتۈپخانىلىرىڭىزنىڭ تەرتىپىنى تاللاش';

  @override
  String get libraryOrderDescription =>
      'كۈتۈپخانىلىرىڭىز «مېنىڭ مېدىيام»، يېقىندا قوشۇلغانلار قۇرى ۋە يولباشلاش بالدىقىدا مۇشۇ تەرتىپ بويىچە كۆرۈنىدۇ. بۇ تەرتىپ مۇلازىمېتىر ھېساباتىڭىزدا ساقلىنىدۇ، شۇڭا سىز كىرگەن باشقا ئەپلەرمۇ ئۇنى ئىشلىتىدۇ.';

  @override
  String get libraryOrderTvHint =>
      'تاللانغان كۈتۈپخانىنى يۆتكەش ئۈچۈن سول ياكى ئوڭنى بېسىڭ.';

  @override
  String get libraryOrderSaveFailed => 'كۈتۈپخانا تەرتىپىنى ساقلىغىلى بولمىدى';

  @override
  String get sourceLibraries => 'مەنبە كۈتۈپخانىلار';

  @override
  String get sourceCollections => 'مەنبە توپلىمى';

  @override
  String get excludedGenres => 'چىقىرىۋېتىلگەن ژانىرلار';

  @override
  String get selectAll => 'ھەممىنى تاللاڭ';

  @override
  String itemsSelected(int count) {
    return '$count تاللاندى';
  }

  @override
  String get mediaBar => 'مېدىيا بالدىقى';

  @override
  String get mediaSources => 'Media Source';

  @override
  String get behavior => 'ھەرىكەت';

  @override
  String get seconds => 'سېكۇنت';

  @override
  String get mediaBarMode => 'مېدىيا بالدىقى ئۇسلۇبى';

  @override
  String get mediaBarModeDescription =>
      'Moonfin ، MakD نى تاللاڭ ياكى مېدىيا بالدىقىنى ئېتىۋېتىڭ';

  @override
  String get peekHomeRows => 'باش بەت قۇرلىرىنى ئازراق كۆرسىتىش';

  @override
  String get peekHomeRowsDescription =>
      'مېدىيا بالدىقىنىڭ ئاستىدا بىرىنچى قۇرنىڭ ئۈستۈنكى يېرىمىنى كۆرسىتىش';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'تاقاق';

  @override
  String get mediaBarModeBookshelf => 'كىتاب جازىسى';

  @override
  String get mediaBarModeGallery => 'گالېرېيە';

  @override
  String get mediaBarModeBanner => 'بايراق';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Media Bar نى قوزغىتىڭ';

  @override
  String get showFeaturedContentSlideshow =>
      'ئۆيدە ئالاھىدە مەزمۇن تام تەسۋىرىنى كۆرسىتىڭ';

  @override
  String get contentType => 'مەزمۇن تىپى';

  @override
  String get mediaBarSourceType => 'مەنبە';

  @override
  String get mediaBarSourceRandom => 'ئىختىيارىي';

  @override
  String get mediaBarSortOrder => 'تەرتىپلەش ئۇسۇلى';

  @override
  String get mediaBarSortOrderDescription =>
      'مېدىيا بالدىقىدىكى تاللانغان سىلايدلارنىڭ كۆرۈنۈش تەرتىپى';

  @override
  String get mediaBarSortDefault => 'مەنبە سۈكۈتتىكىسى';

  @override
  String get mediaBarSortRandom => 'ئىختىيارىي';

  @override
  String get mediaBarSortDateAddedNewest => 'قوشۇلغان چېسلا (يېڭىسى ئالدىدا)';

  @override
  String get mediaBarSortDateAddedOldest => 'قوشۇلغان چېسلا (كونىسى ئالدىدا)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'چىققان ۋاقتى (ئەڭ يېڭىسى ئاۋۋال)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'چىققان ۋاقتى (ئەڭ كونىسى ئاۋۋال)';

  @override
  String get mediaBarNewReleaseBanner => 'يېڭى تارقىتىش بەننىرى';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'قىسىم تارقىتىلغاندىن كېيىن قانچە ۋاقىتقىچە يېڭى دەپ ھېسابلىنىدىغانلىقى.';

  @override
  String get mediaBarNewSeries => 'يېڭى يۈرۈشلۈك';

  @override
  String get mediaBarNewSeason => 'يېڭى پەسىل';

  @override
  String get mediaBarNewEpisode => 'يېڭى قىسىم';

  @override
  String get mediaBarNewEpisodes => 'يېڭى قىسىملار';

  @override
  String get mediaBarNewMovie => 'يېڭى كىنو';

  @override
  String get mediaBarNewReleasesSection => 'يېڭى تارقىتىلغانلار';

  @override
  String get mediaBarSourceNewReleasesAll => 'يېڭى تارقىتىلغانلار';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'يېڭى يۈرۈشلۈك، پەسىل، قىسىم ۋە كىنولارغا بەلگە قويىدۇ.';

  @override
  String get mediaBarNewReleaseKinds => 'بەلگىلەر';

  @override
  String get mediaBarNewEpisodeDays => 'يېڭى قىسىم مۇددىتى';

  @override
  String get mediaBarNewMovieDays => 'يېڭى كىنو مۇددىتى';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'كىنو تارقىتىلغاندىن كېيىن قانچىلىك ۋاقىت «يېڭى» ھېسابلىنىدىغانلىقى. كىنوخانىدا قويۇلغان كىنولار كۆپىنچە تارقىتىلىپ بىر مەزگىلدىن كېيىن مۇلازىمېتىرغا چىقىدۇ، شۇڭا بۇ مۇددەتنى قىسىملارنىڭكىدىن ئۇزۇنراق بەلگىلەڭ.';

  @override
  String get mediaBarNewMovieDetail => 'تەشۋىقات جۈملىسىنى كۆرسىتىش';

  @override
  String get mediaBarNewMovieDetailDescription =>
      '«يېڭى كىنو» بەلگىسىنىڭ ئاستىدا كىنونىڭ تەشۋىقات جۈملىسىنى كۆرسىتىدۇ. ئەگەر بولمىسا، بەلگىنىڭ ئۆزىلا كۆرۈنىدۇ.';

  @override
  String get mediaBarFollowedFirst => 'ئەگەشكەن يۈرۈشلۈكلەر ئالدىدا';

  @override
  String get mediaBarFollowedFirstDescription =>
      'باشلىغان ياكى ياقتۇرغانلارغا قوشقان يۈرۈشلۈكلىرىڭىز ئالدىدا كۆرۈنىدۇ.';

  @override
  String get moviesAndTvShows => 'كىنو ۋە تېلېۋىزىيە پروگراممىلىرى';

  @override
  String get moviesOnly => 'پەقەت كىنو';

  @override
  String get tvShowsOnly => 'پەقەت تېلېۋىزىيە پروگراممىلىرى';

  @override
  String get itemCount => 'تۈر سانى';

  @override
  String get noneSelected => 'ھېچقايسىسى تاللانمىدى';

  @override
  String get noneExcluded => 'ھېچكىم چىقىرىۋېتىلمىدى';

  @override
  String get autoAdvance => 'ئاپتوماتىك ئىلگىرىلەش';

  @override
  String get autoAdvanceSlides =>
      'كېيىنكى تام تەسۋىرگە ئاپتوماتىك ئىلگىرىلەيدۇ';

  @override
  String get autoAdvanceInterval => 'ئاپتوماتىك ئىلگىرىلەش ئارىلىقى';

  @override
  String get trailerPreview => 'ئالدىن كۆرسىتىلمە قويۇش';

  @override
  String get autoPlayTrailers =>
      'مېدىيا ستونىدا 3 سېكۇنتتىن كېيىن ئاپتوماتىك ئويناش';

  @override
  String get trailerAudio => 'ئالدىن كۆرسىتىلمە ئاۋازى';

  @override
  String get enableTrailerAudio =>
      'مېدىيا بالداقتىكى ئالدىن كۆرسىتىلمىلەرنىڭ ئاۋازىنى قوزغىتىدۇ';

  @override
  String get trailerVolume => 'تەشۋىقات فىلىمى ئاۋازى';

  @override
  String get trailerVolumeDescription =>
      'مېدىيا بالدىقىدىكى تەشۋىقات فىلىملىرىنىڭ ئاۋاز يۇقىرىلىقى';

  @override
  String get trailerCaptions => 'تەشۋىقات فىلىمى ئاستى خېتى';

  @override
  String get trailerCaptionsDescription =>
      'YouTube تەشۋىقات فىلىملىرىدە ئاستى خەتنى كۆرسىتىش';

  @override
  String get episodePreview => 'بۆلۈمنى ئالدىن كۆرۈش';

  @override
  String get mediaPreview => 'مېدىيا ئالدىن كورۇش';

  @override
  String get episodePreviewDescription =>
      'فوكۇسلانغان ، يانتۇ ياكى ئۇزۇن بېسىلغان كارتىلاردا 30 سېكۇنتلۇق ئالدىن كۆرۈشنى ئويناڭ';

  @override
  String get mediaPreviewDescription =>
      'فوكۇسلانغان ، يانتۇ ياكى ئۇزۇن بېسىلغان كارتىلاردا 30 سېكۇنتلۇق ئالدىن كۆرۈشنى ئويناڭ';

  @override
  String get previewAudio => 'ئالدىن كۆرۈش';

  @override
  String get enablePreviewAudio =>
      'يوللانما ۋە بۆلەكلەرنى ئالدىن كۆرۈش ئۈچۈن ئاۋاز قوزغىتىڭ';

  @override
  String get previewVolume => 'ئالدىن كۆرۈش ئاۋاز مىقدارى';

  @override
  String get previewVolumeDescription =>
      'كارتىلاردىكى مېدىيا ئالدىن كۆرۈش ئاۋازىنىڭ يۇقىرى-تۆۋەنلىكى';

  @override
  String get latestMedia => 'ئەڭ يېڭى مېدىيا';

  @override
  String get recentlyReleased => 'يېقىندا ئېلان قىلىندى';

  @override
  String get recentlyReleasedSeriesType =>
      'يېقىندا چىققان يۈرۈشلۈكلەرنى تەرتىپلەش ئۆلچىمى';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'باش بەتتىكى يېقىندا تارقىتىلغان يۈرۈشلۈكلەر قۇرلىرىنى يۈرۈشلۈك، ئەڭ يېڭى پەسىل ياكى ئەڭ يېڭى قىسىمنىڭ تارقىتىلىش چېسلاسى بويىچە تەرتىپلەش';

  @override
  String get myMedia => 'مېنىڭ مېدىيا';

  @override
  String get myMediaSmall => 'مېنىڭ مېدىيا (كىچىك)';

  @override
  String get continueWatching => 'داۋاملىق كۆزىتىڭ';

  @override
  String get resumeAudio => 'ئاۋازنى ئەسلىگە كەلتۈرۈش';

  @override
  String get resumeBooks => 'كىتابلارنى ئەسلىگە كەلتۈرۈش';

  @override
  String get activeRecordings => 'ئاكتىپ خاتىرىلەر';

  @override
  String get playlists => 'قويۇش تىزىملىكى';

  @override
  String get liveTV => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get favoriteChannels => 'ياقتۇرغان قاناللار';

  @override
  String get resetToDefaults => 'سۈكۈتتىكى ھالەتكە قايتىڭ';

  @override
  String get homeRowPosterSize => 'باش بەت قۇرى پوستېر چوڭلۇقى';

  @override
  String get configureImageTypeForEachRow =>
      'ھەر بىر قوزغىتىلغان ئائىلە قۇرنىڭ رەسىم تىپىنى سەپلەڭ';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'بىرلەشتۈرۈش داۋاملىق كۆزىتىش ۋە كېيىنكى باسقۇچ';

  @override
  String get combineBothRows => 'ھەر ئىككى قۇرنى بىر ئۆي بۆلىكىگە بىرلەشتۈرۈڭ';

  @override
  String get continueWatchingDefaultAction => 'سۈكۈتتىكى مەشغۇلات';

  @override
  String get continueWatchingDefaultActionDescription =>
      '«داۋاملىق كۆرۈش» ياكى «كېيىنكىسى» تۈرىنى تاللىغاندا قىلىنىدىغان ھەرىكەت';

  @override
  String get goToDetailsScreen => 'تەپسىلاتلارغا ئۆتۈش';

  @override
  String get playImmediately => 'دەرھال قويۇش';

  @override
  String get nextUpMaxDays => '«كېيىنكىسى» قۇرىدىكى ئەڭ كۆپ كۈن';

  @override
  String get nextUpMaxDaysDescription =>
      'ئاخىرقى قېتىم كۆرگەندىن كېيىن، يۈرۈشلۈكنىڭ «كېيىنكىسى»دە قانچىلىك تۇرىدىغانلىقى';

  @override
  String daysValue(int days) {
    return '$days كۈن';
  }

  @override
  String get fullScreenRows => 'كېڭەيتىلگەن باش بەت قۇرلىرى';

  @override
  String get fullScreenRowsDescription =>
      'ھەر ئېكرانغا باش بەت قۇرىنى 1 قۇر بىلەن چەكلەيدۇ';

  @override
  String get homeRowsPadding => 'قۇر ئارىلىقى';

  @override
  String get homeRowsPaddingDescription =>
      'باش بەت قۇرلىرى ئارىسىدىكى بوشلۇقنى خاسلاشتۇرۇش';

  @override
  String get homeRowsPaddingClassic => 'كلاسسىك قۇر ئارىلىقى';

  @override
  String get homeRowsPaddingModern => 'زامانىۋى قۇر ئارىلىقى';

  @override
  String get homeRowsGenresAndStudios => 'ژانىرلار ۋە ستۇدىيەلەر';

  @override
  String get homeRowsExternalLists => 'سىرتقى تىزىملىكلەر';

  @override
  String get homeRowsStreamingServices => 'ئېقىم مۇلازىمەتلىرى';

  @override
  String get perRowSettings => 'ھەر بىر قۇر تەڭشىكى';

  @override
  String get autoLogin => 'ئاپتوماتىك كىرىش';

  @override
  String get lastUser => 'ئاخىرقى ئىشلەتكۈچى';

  @override
  String get currentUser => 'نۆۋەتتىكى ئىشلەتكۈچى';

  @override
  String get alwaysAuthenticate => 'ھەمىشە دەلىللەش';

  @override
  String get requirePasswordWithToken =>
      'ساقلانغان بەلگە بىلەنمۇ پارول تەلەپ قىلىڭ';

  @override
  String get confirmExit => 'چېكىنىشنى جەزملەشتۈرۈڭ';

  @override
  String get showConfirmationBeforeExiting =>
      'چىقىشتىن بۇرۇن جەزملەشتۈرۈشنى كۆرسىتىڭ';

  @override
  String get blockContentWithRatings => 'تۆۋەندىكى باھا بىلەن مەزمۇننى چەكلەڭ:';

  @override
  String get noContentRatingsFound =>
      'بۇ مۇلازىمېتىردا ھېچقانداق مەزمۇن دەرىجىسى تېپىلمىدى.';

  @override
  String get couldNotLoadServerRatings =>
      'مۇلازىمېتىر دەرىجىسىنى يۈكلىيەلمىدى. پەقەت ساقلانغان باھانىلا كۆرسىتىش.';

  @override
  String get couldNotRefreshRatings =>
      'مۇلازىمېتىرنىڭ باھاسىنى يېڭىلىيالمىدى. ساقلانغان باھانى كۆرسىتىش.';

  @override
  String get enablePinCode => 'PIN كودىنى قوزغىتىڭ';

  @override
  String get pinSynced => 'PIN ماسقەدەملەندى';

  @override
  String get pinResetFailed =>
      'مۇلازىمېتىردىكى PIN نى تازىلىغىلى بولمىدى. ئەگەر ئۇ يەنىلا تەڭشەلگەن بولسا، مۇلازىمېتىر باشقۇرغۇچىسىدىن ئۇنى ئۆچۈرۈپ بېرىشىنى سوراڭ.';

  @override
  String get requirePinToAccess => 'ھېساباتىڭىزغا كىرىش ئۈچۈن PIN تەلەپ قىلىڭ';

  @override
  String get changePin => 'PIN نى ئۆزگەرتىڭ';

  @override
  String get setNewPinCode => 'يېڭى PIN كودى بەلگىلەڭ';

  @override
  String get removePin => 'PIN نى ئۆچۈرۈڭ';

  @override
  String get removePinProtection => 'PIN كود قوغداشنى ئۆچۈرۈڭ';

  @override
  String get screensaver => 'ئېكران ئېكرانى';

  @override
  String get inAppScreensaver => 'App-Screenaver';

  @override
  String get enableBuiltInScreensaver => 'قاچىلانغان ئېكراننى قوزغىتىڭ';

  @override
  String get mode => 'ھالەت';

  @override
  String get libraryArt => 'كۈتۈپخانا سەنئىتى';

  @override
  String get logo => 'لوگو';

  @override
  String get clock => 'سائەت';

  @override
  String get timeout => 'ۋاقىت';

  @override
  String minutesShort(int minutes) {
    return '$minutes مىنۇت';
  }

  @override
  String get dimmingLevel => 'غۇۋالاشتۇرۇش دەرىجىسى';

  @override
  String get screensaverDuringAudio => 'مۇزىكا ۋە ئاۋازلىق كىتابتا كۆرسىتىش';

  @override
  String get screensaverDuringAudioDescription =>
      'ئاۋاز قويۇلۇۋاتقاندا مۇقاۋا سۈرىتى ئېكراندا نەچچە سائەت تۇرۇپ قالماسلىقى ئۈچۈن ئېكران قوغدىغۇچنىڭ قوزغىلىشىغا يول قويۇش.';

  @override
  String get sleepAfterIdle => 'تېلېۋىزورنى ئۇخلىتىش ۋاقتى';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'كۇنۇپكا باسماي مۇشۇنچىلىك ۋاقىت ئۆتسە، تېلېۋىزورىڭىزنىڭ ئۆز ئېكران قوغدىغۇچى بىلەن ئۇخلاش ۋاقىت بەلگىلىگۈچى ئىشلىشى ئۈچۈن Moonfin نى تاقايدۇ. ۋاقىتلىق توختىتىلغان مەزمۇن داۋاملاشتۇرۇش نۇقتىسى ساقلىنىشى ئۈچۈن ئالدى بىلەن توختىتىلىدۇ.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'مۇشۇنچىلىك ۋاقىت ھېچقانداق كۇنۇپكا بېسىلمىسا، ئېكران Apple TV نىڭ ئۆز ئېكران قوغدىغۇچىسى ۋە ئۇخلاش تەڭشىكىگە قايتۇرۇلىدۇ. Moonfin ئوچۇق تۇرىدۇ، شۇڭا توختىغان يېرىڭىزدىن داۋاملاشتۇرالايسىز.';

  @override
  String get maxAgeRating => 'ئەڭ يۇقىرى ياش چەكلىمىسى';

  @override
  String get any => 'ھەر قانداق';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'ياش دەرىجىسىنى تەلەپ قىلىڭ';

  @override
  String get onlyShowRatedContent => 'پەقەت باھالانغان مەزمۇننىلا كۆرسىتىدۇ';

  @override
  String get displayClockDuringScreensaver =>
      'ئېكران ئېكرانىدا سائەتنى كۆرسىتىش';

  @override
  String get clockModeStatic => 'مۇقىم';

  @override
  String get clockModeBouncing => 'سەكرەيدىغان';

  @override
  String get screensaverGeneralSettings => 'ئادەتتىكى تەڭشەكلەر';

  @override
  String get screensaverVisualComponents => 'كۆرۈنۈش تەركىبلىرى';

  @override
  String get screensaverLibraryContent => 'كۈتۈپخانا مەزمۇنى';

  @override
  String get screensaverBackdrop => 'ئارقا كۆرۈنۈش';

  @override
  String get screensaverBackdropBlack => 'قارا';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'تىنىچ';

  @override
  String get screensaverBackdropNeonPulse => 'نېئون پۇلس';

  @override
  String get screensaverBackdropAurora => 'قۇتۇپ نۇرى';

  @override
  String get screensaverAdditionalComponent => 'قوشۇمچە بۆلەك';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin لوگوسى';

  @override
  String get screensaverComponentRunner => 'يۈگۈرگۈچى';

  @override
  String get screensaverComponentMovement => 'بۆلەك ھەرىكىتى';

  @override
  String get screensaverComponentPosition => 'بۆلەك ئورنى';

  @override
  String get screensaverComponentSize => 'بۆلەك چوڭلۇقى';

  @override
  String get screensaverSourceLibrariesDefault => 'ھەممىسى (سۈكۈتتىكى)';

  @override
  String get rottenTomatoesCritics => 'چىرىگەن پەمىدۇر (تەنقىدچىلەر)';

  @override
  String get rottenTomatoesAudience => 'چىرىگەن پەمىدۇر (تاماشىبىنلار)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (ئىشلەتكۈچى)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'خەت ساندۇقى';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'مەھەللە دەرىجىسى';

  @override
  String get ratings => 'باھالار';

  @override
  String get additionalRatings => 'قوشۇمچە باھا';

  @override
  String get mdblistWatchingNow => 'MDBList تا كۆرۈلۈۋاتقانلار';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count كىشى كۆرۈۋاتىدۇ';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users كىشى ھازىر كۆرۈۋاتىدۇ · $movies كىنو · $shows يۈرۈشلۈك';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users كىشى بۈگۈن كۆردى · $movies كىنو · $shows يۈرۈشلۈك';
  }

  @override
  String get showMdbListAndTmdbRatings => 'MDBList ۋە TMDB دەرىجىسىنى كۆرسەت';

  @override
  String get ratingLabels => 'باھا بەلگىسى';

  @override
  String get showLabelsNextToIcons =>
      'باھالاش سىنبەلگىسىنىڭ يېنىدىكى بەلگىلەرنى كۆرسەت';

  @override
  String get ratingBadges => 'باھا بەلگىسى';

  @override
  String get showDecorativeBadges =>
      'باھانىڭ ئارقىسىدىكى بېزەك بەلگىسىنى كۆرسىتىڭ';

  @override
  String get episodeRatings => 'بۆلۈم باھالىرى';

  @override
  String get showRatingsOnEpisodes => 'ئايرىم بۆلەكلەرگە باھا كۆرسەت';

  @override
  String get ratingSources => 'باھا مەنبەسى';

  @override
  String get ratingSourcesDescription =>
      'پۈتۈن دېتالدا كۆرسىتىلگەن باھالاش مەنبەلىرىنى قوزغىتىڭ ۋە رەتلەڭ';

  @override
  String get pluginDetected => 'قىستۇرما بايقالدى';

  @override
  String get pluginNotDetected => 'قىستۇرما بايقالمىدى';

  @override
  String get pluginNotDetectedDescription =>
      'مۇلازىمېتىر قىستۇرمىسى ھازىرچە بايقالمىدى. يەرلىك تەڭشەكلەر يەنىلا ساقلانغان قىممەتلىرىنى ياكى كۆڭۈلدىكى كۆڭۈلدىكى قىممەتنى ئىشلىتىدۇ.';

  @override
  String get moonbaseAddress => 'Moonbase ئادرېسى';

  @override
  String get pluginConnected => 'ئۇلاندى';

  @override
  String pluginConnectedVersion(String version) {
    return 'ئۇلاندى، نەشرى $version';
  }

  @override
  String get pluginSyncOn => 'ماسقەدەملەش ئوچۇق';

  @override
  String get pluginSyncOff => 'ماسقەدەملەش تاقاق';

  @override
  String get syncProfileDescription =>
      'باشقىسىنى تاللىغۇچە، بۇ ئۈسكۈنە سىز تاللىغان پروفىل بىلەن ماسقەدەملىنىدۇ.';

  @override
  String get profileAppliesEverywhere => 'ھەممە جايدا قوللىنىلىدۇ';

  @override
  String get profileOverridesGlobal => 'ئومۇمىي تەڭشەكتىن ئۈستۈن تۇرىدۇ';

  @override
  String get profileThisDevice => 'بۇ ئۈسكۈنە';

  @override
  String get profileLoad => 'يۈكلەش';

  @override
  String get profileLoadSubtitle => 'مۇلازىمېتىردىن بۇ ئۈسكۈنىگە';

  @override
  String get profileSaveSubtitle => 'بۇ ئۈسكۈنىدىن مۇلازىمېتىرغا';

  @override
  String resetNamedProfile(String profile) {
    return '$profile پروفىلىنى ئەسلىگە قايتۇرۇش';
  }

  @override
  String get recentRequests => 'يېقىنقى تەلەپلەر';

  @override
  String get recentlyAdded => 'يېقىندا قوشۇلدى';

  @override
  String get trending => 'يۈزلىنىش';

  @override
  String get popularMovies => 'داڭلىق كىنولار';

  @override
  String get movieGenres => 'كىنو ژانىرلىرى';

  @override
  String get upcomingMovies => 'كەلگۈسىدىكى كىنولار';

  @override
  String get studios => 'ئىستۇدىيەلەر';

  @override
  String get popularSeries => 'ئاممىباب يۈرۈشلۈكلىرى';

  @override
  String get seriesGenres => 'تىياتىر ژانىرلىرى';

  @override
  String get upcomingSeries => 'كېلەچەك';

  @override
  String get networks => 'تور';

  @override
  String get tags => 'خەتكۈچ';

  @override
  String get genresAndTags => 'ژانىرلار ۋە خەتكۈچلەر';

  @override
  String get seerrDiscoveryRows => 'Seerr بايقاش قۇرلىرى';

  @override
  String get seerrDiscoverSliders => 'Seerr بايقاش سىيرىلمىلىرى';

  @override
  String get yourWatchlist => 'كۆرۈش تىزىملىكىڭىز';

  @override
  String get resetRowsToDefaults => 'قۇرلارنى سۈكۈتتىكى ھالەتكە قايتۇرۇش';

  @override
  String get enableSeerr => 'Seerr نى قوزغىتىڭ';

  @override
  String get showSeerrInNavigation =>
      'يول باشلاشتا Seerr نى كۆرسەت (مۇلازىمېتىر قىستۇرمىسىنى تەلەپ قىلىدۇ)';

  @override
  String get seerrUnavailable =>
      'مۇلازىمېتىر قىستۇرمىسى Seerr قوللاش ئىقتىدارى چەكلەنگەنلىكى ئۈچۈن ئىشلەتكىلى بولمايدۇ.';

  @override
  String get nsfwFilter => 'NSFW سۈزگۈچ';

  @override
  String get hideAdultContent => 'نەتىجىدە چوڭلارنىڭ مەزمۇنىنى يوشۇرۇش';

  @override
  String get showMissingCollectionItems =>
      'توپلامدىكى كەم مەزمۇنلارنى كۆرسىتىش';

  @override
  String get showMissingCollectionItemsDesc =>
      'توپلام بەتلىرىدە كەم تۈرلەرنى ئۆز ئىچىگە ئېلىش';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr مەۋجۇتلۇق بەلگىلىرىنى كۆرسىتىش';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'پۈتۈن ئەپتىكى پوستېر ۋە پەسىللەردە Seerr ھالىتىنى كۆرسىتىش';

  @override
  String get seerrBadgeStyle => 'بەلگە ئۇسلۇبى';

  @override
  String get seerrBadgeStyleDescription =>
      'بەلگە Seerr نىڭ نۇقتىسىنى بۇلۇڭغا قويىدۇ. بەننەر ھالەتنى پوستېرنىڭ ئۈستىگە توغرىسىغا كۆرسىتىدۇ.';

  @override
  String get seerrBadgeStyleBadge => 'بەلگە';

  @override
  String get seerrNotificationsSection => 'ئۇقتۇرۇشلار';

  @override
  String get seerrNotifyNewRequestsTitle => 'يېڭى ئىلتىماس ئۇقتۇرۇشلىرى';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'بىرسى ئىلتىماس يوللىغاندا ماڭا ئۇقتۇرسۇن';

  @override
  String get seerrNotifyLibraryAddedTitle => 'ئىلتىماس يېڭىلانمىلىرى';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'تەستىقلانغان، رەت قىلىنغان ۋە ئامبىرىڭىزغا قوشۇلغانلار';

  @override
  String get seerrNotifyIssuesTitle => 'مەسىلە يېڭىلانمىلىرى';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'يېڭى مەسىلىلەر، جاۋابلار ۋە ھەل قىلىنىشلار';

  @override
  String get seerrNotifyNewMediaTitle => 'يېڭى مېدىيا قوشۇلدى';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'مۇلازىمېتىر كۈتۈپخانىسىغا قوشۇلغان بارلىق يېڭى مەزمۇنلار';

  @override
  String get seerrTestNotification => 'سىناق ئۇقتۇرۇشى ئەۋەتىش';

  @override
  String get seerrTestNotificationDesc =>
      'ئەپ ئىچىدىكى ۋە ئارقا سۇپىدىكى ئىتتىرمە ئۇقتۇرۇش يەتكۈزۈشنى دەلىللەش';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ئۈسكۈنىگە',
      one: '1 ئۈسكۈنىگە',
    );
    return '$_temp0 ئەۋەتىلدى.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'ئەپ ئىچىدىكى ئۇقتۇرۇش ئەۋەتىلدى. مۇلازىمېتىر ئىتتىرىش ئۇقتۇرۇشى قوزغىتىلمىغان.';

  @override
  String get seerrTestNotificationFailed =>
      'سىناق ئۇقتۇرۇشىنى ئەۋەتىش مەغلۇب بولدى';

  @override
  String get seerrPushServerStatus => 'مۇلازىمېتىر ئىتتىرمە ئۇقتۇرۇشى';

  @override
  String get seerrPushDeviceStatus => 'ئۈسكۈنە ئىتتىرمە ئۇقتۇرۇشى';

  @override
  String get seerrPushDeviceRegistered => 'تىزىملانغان';

  @override
  String get seerrPushDeviceNotRegistered => 'تىزىملانمىغان';

  @override
  String get notificationsTitle => 'ئۇقتۇرۇشلار';

  @override
  String get notificationsSettingsSubtitle =>
      'مۇلازىمېتىرىڭىزنىڭ ئاگاھلاندۇرۇشلىرى، جىمجىت سائەتلەر ۋە تارىخ';

  @override
  String get notificationsSeerrLink =>
      'قايسى تەلەپ، مەسىلە ۋە كۈتۈپخانا ئاگاھلاندۇرۇشلىرىنى ئالىدىغانلىقىڭىزنى تاللاڭ';

  @override
  String get notificationsLibrarySection => 'مېدىيا ئامبىرى';

  @override
  String get notificationsNewEpisodes => 'يېڭى قىسىملار';

  @override
  String get notificationsNewEpisodesDescription =>
      'كىنولار ھەمىشە ئۇقتۇرۇش ئەۋەتىدۇ. سىز كۆرىدىغان يۈرۈشلۈكلەر ياقتۇرغان ياكى باشلىغان يۈرۈشلۈكلەرنى كۆرسىتىدۇ.';

  @override
  String get notificationsNewEpisodesAll => 'بارلىق يۈرۈشلۈكلەر';

  @override
  String get notificationsNewEpisodesWatching =>
      'پەقەت مەن كۆرىدىغان يۈرۈشلۈكلەر';

  @override
  String get notificationsRecordings => 'خاتىرىلەنگەن پروگراممىلار';

  @override
  String get notificationsRecordingsSubtitle =>
      'پىلانلىغان خاتىرىلىشىڭىز تاماملانغاندا ياكى مەغلۇب بولغاندا';

  @override
  String get notificationsOtherSection => 'باشقىلىرى';

  @override
  String get quietHours => 'جىمجىت سائەتلەر';

  @override
  String get quietHoursSubtitle =>
      'تېلېفون ئۇقتۇرۇشلىرىنى تۇتۇپ تۇرۇپ، بۇ ۋاقىت ئاخىرلاشقاندا بىر خۇلاسە ئەۋەتىدۇ';

  @override
  String get quietHoursStart => 'باشلىنىش';

  @override
  String get quietHoursEnd => 'ئاخىرلىشىش';

  @override
  String get notificationHistory => 'ئۇقتۇرۇش تارىخى';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ئوقۇلمىغان $countString ئۇقتۇرۇش',
      one: 'ئوقۇلمىغان 1 ئۇقتۇرۇش',
      zero: 'ئوقۇلمىغان ئۇقتۇرۇش يوق',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'تېخى ئۇقتۇرۇش يوق';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ئۈسكۈنىگە',
      one: '1 ئۈسكۈنىگە',
    );
    return '$_temp0 ئەۋەتىلدى.';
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
      other: '$countString ئۈسكۈنە ئەمدى تىزىمدا بولمىغاچقا ئۆچۈرۈلدى.',
      one: '1 ئۈسكۈنە ئەمدى تىزىمدا بولمىغاچقا ئۆچۈرۈلدى.',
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
      other: '$countString ئۈسكۈنىگە يەتكۈزگىلى بولمىدى.',
      one: '1 ئۈسكۈنىگە يەتكۈزگىلى بولمىدى.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'ئەپ ئىچىدىكى ئۇقتۇرۇش ئەۋەتىلدى. ئىتتىرىش ئۇقتۇرۇشى ئۈچۈن تىزىملانغان ئۈسكۈنە يوق.';

  @override
  String get notificationChannelGeneral => 'ئادەتتىكى';

  @override
  String get notificationChannelRequests => 'يېڭى تەلەپلەر';

  @override
  String get notificationChannelRequestUpdates => 'تەلەپ يېڭىلانمىلىرى';

  @override
  String get notificationChannelIssues => 'مەسىلىلەر';

  @override
  String get notificationChannelNewMedia => 'يېڭى مېدىيا';

  @override
  String get notificationChannelReminders => 'ئەسكەرتىشلەر';

  @override
  String get notificationChannelMessages => 'مۇلازىمېتىر ئۇچۇرلىرى';

  @override
  String get notificationChannelWatchParty => 'بىرلىكتە كۆرۈش پائالىيەتلىرى';

  @override
  String get notificationChannelRecordings => 'خاتىرىلەنگەن پروگراممىلار';

  @override
  String loggedInAs(String username) {
    return 'كىرگەن ھېسابات: $username';
  }

  @override
  String get discoverRows => 'Seerr بايقاش بېتى';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr باش بېتىدە كۆرسىتىلىدىغان قۇرلارنى قوزغىتىڭ. تەرتىپىنى سۆرەپ ئۆزگەرتىڭ. ئىختىيارى تەرتىپ Moonbase بىلەن ماسقەدەملىنىدۇ.';

  @override
  String get discoverRowsDescription =>
      'Seerr باش بېتىدە كۆرسىتىلىدىغان قۇرلارنى قوزغىتىڭ. تەرتىپىنى سۆرەپ ئۆزگەرتىڭ. ئىختىيارى تەرتىپ Moonbase بىلەن ماسقەدەملىنىدۇ.';

  @override
  String get enabled => 'قوزغىتىلغان';

  @override
  String get hidden => 'يۇشۇرۇن';

  @override
  String get aboutTitle => 'ھەققىدە';

  @override
  String versionValue(String version) {
    return 'نەشر $version';
  }

  @override
  String get openSourceLicenses => 'ئوچۇق كود ئىجازەتنامىسى';

  @override
  String get sourceCode => 'مەنبە كودى';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'يېڭىلانمىلارنى تەكشۈرۈڭ';

  @override
  String get checksLatestDesktopRelease =>
      'بۇ سۇپىنىڭ ئەڭ يېڭى ئۈستەل يۈزى ئېلان قىلىنىشىنى تەكشۈرىدۇ';

  @override
  String get youAreUpToDate => 'سىز ئەڭ يېڭى.';

  @override
  String get couldNotCheckForUpdates => 'ھازىر يېڭىلانمىلارنى تەكشۈرەلمىدىم.';

  @override
  String get noCompatibleUpdate =>
      'بۇ سۇپىغا ماس كېلىدىغان يېڭىلاش بولىقى تېپىلمىدى.';

  @override
  String get updateChecksNotSupported =>
      'يېڭىلاش تەكشۈرۈشى بۇ سۇپىدا قوللىمايدۇ.';

  @override
  String get updateNotificationsDisabled => 'يېڭىلاش ئۇقتۇرۇشى چەكلەنگەن.';

  @override
  String get pleaseWaitBeforeChecking =>
      'قايتا تەكشۈرۈشتىن بۇرۇن ساقلاپ تۇرۇڭ.';

  @override
  String get latestUpdateAlreadyShown =>
      'ئەڭ يېڭى يېڭىلاش ئاللىبۇرۇن كۆرسىتىلدى.';

  @override
  String get updateAvailable => 'يېڭىلاشنى ئىشلەتكىلى بولىدۇ.';

  @override
  String updateAvailableVersion(String version) {
    return 'يېڭىلانما بار: v$version';
  }

  @override
  String get updateNotifications => 'ئۇقتۇرۇشلارنى يېڭىلاش';

  @override
  String get showWhenUpdatesAvailable =>
      'يېڭىلانمىلارنىڭ قاچان بولىدىغانلىقىنى كۆرسىتىڭ';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version چىقتى';
  }

  @override
  String get readReleaseNotes => 'ئېلان قىلىش خاتىرىسىنى ئوقۇڭ';

  @override
  String get downloadingUpdate => 'يېڭىلاشنى چۈشۈرۈش ...';

  @override
  String get updateDownloadFailed =>
      'چۈشۈرۈش چۈشۈرۈش مەغلۇب بولدى. قايتا سىناڭ.';

  @override
  String get openReleasesPage => 'ئېلان قىلىش بېتى';

  @override
  String get navigation => 'يول باشلاش';

  @override
  String get watchedIndicatorsBackdrops =>
      'كۆزىتىلگەن كۆرسەتكۈچ ، ئارقا كۆرۈنۈش';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'فوكۇس رەڭ ، كۆزىتىلگەن كۆرسەتكۈچ ، ئارقا كۆرۈنۈش';

  @override
  String get navbarStyleToolbarAppearance =>
      'يولباشچى ئۇسلۇبى ، قورالبالدىقى كۇنۇپكىسى ، كۆرۈنۈشى';

  @override
  String get featuredContentAppearance => 'ئالاھىدە مەزمۇن ، كۆرۈنۈش';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'رەسىم غەملەك چېكى';

  @override
  String get clearImageCache => 'رەسىم غەملىكىنى تازىلاش';

  @override
  String get imageCacheCleared => 'رەسىم غەملىكى تازىلاندى';

  @override
  String get clear => 'تازىلاش';

  @override
  String get browse => 'توركۆرگۈ';

  @override
  String get noResults => 'ھېچقانداق نەتىجە يوق';

  @override
  String get seerrAvailableStatus => 'ئىشلەتكىلى بولىدۇ';

  @override
  String get seerrRequestedStatus => 'تەلەپ قىلىندى';

  @override
  String get seerrDownloading => 'چۈشۈرۈش';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'چۈشۈرۈلۈۋاتىدۇ · $done / $total';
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
    return 'چۈشۈرۈلۈۋاتىدۇ · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ئەكىرىلىۋاتىدۇ';

  @override
  String get seerrWaitingForImport => 'چۈشۈرۈلدى، كىرگۈزۈلۈشنى ساقلاۋاتىدۇ';

  @override
  String get seerrDownloadStalled => 'توختاپ قالغان';

  @override
  String get seerrDownloadFailed => 'چۈشۈرۈش مەغلۇب بولدى';

  @override
  String get seerrImportBlocked => 'كىرگۈزۈش توسۇلدى';

  @override
  String get seerrNotFoundYet => 'تېخى تېپىلمىدى';

  @override
  String get seerrSearchingIndexers => 'ئىندېكسلىغۇچلاردا ئىزدىلىۋاتىدۇ';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'تېخى تېپىلمىدى · $when ئىزدەلگەن';
  }

  @override
  String get seerrNotAvailableYet => 'تېخى تارقىتىلمىدى';

  @override
  String seerrAvailableOn(String date) {
    return '$date تارقىتىلىدۇ';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'كېيىنكى قىسىم $date';
  }

  @override
  String get seerrGetDifferentRelease => 'باشقا نەشرىنى ئېلىش';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service چۈشۈرۈش دېتالىدىن $release نى چىقىرىۋېتىدۇ، قايتا ئېلىنماسلىقى ئۈچۈن چەكلەيدۇ ۋە باشقا نەشرىنى ئىزدەيدۇ.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'چىقىرىۋېتىلدى. $service باشقا نەشرىنى ئىزدەۋاتىدۇ.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'چۈشۈرۈشنى چىقىرىۋەتكىلى بولمىدى';

  @override
  String itemsCount(int count) {
    return '$count تۈر';
  }

  @override
  String get seerrSettings => 'Seerr تەڭشەكلىرى';

  @override
  String get requestMore => 'تېخىمۇ كۆپ تەلەپ';

  @override
  String get requestMore4k => '4K دا تېخىمۇ كۆپ تەلەپ قىلىش';

  @override
  String get request => 'تەلەپ';

  @override
  String get request4k => '4K تەلەپ قىلىش';

  @override
  String get requested4k => '4K تەلەپ قىلىندى';

  @override
  String get cancelRequest => 'تەلەپنى بىكار قىلىش';

  @override
  String get cancelRequest4k => '4K تەلىپىنى بىكار قىلىش';

  @override
  String get playInMoonfin => 'Moonfin دە ئويناڭ';

  @override
  String get requestedByLabel => 'تەلەپ قىلغۇچى';

  @override
  String requestedByName(String name) {
    return '$name ئىلتىماس قىلغان';
  }

  @override
  String get manageRequests => 'تەلەپلەرنى باشقۇرۇش';

  @override
  String get watchlist => 'كۆرۈش تىزىملىكى';

  @override
  String get onWatchlist => 'كۆرۈش تىزىملىكىدە';

  @override
  String get approve => 'تەستىق';

  @override
  String get declineAction => 'رەت قىلىش';

  @override
  String get similar => 'مۇشۇنىڭغا ئوخشاش';

  @override
  String get recommendations => 'تەۋسىيە';

  @override
  String cancelRequestForTitle(String title) {
    return '«$title» ئۈچۈن ئىلتىماس بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '«$title» ئۈچۈن $count ئىلتىماس بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String get keep => 'ساقلاڭ';

  @override
  String get removeRequest => 'تەلەپنى ئۆچۈرۈش';

  @override
  String removeFailedRequestForTitle(String title) {
    return '«$title» ئۈچۈن قىلغان مەغلۇب بولغان تەلىپىڭىز ئۆچۈرۈلىدۇ. كېيىن قايتا تەلەپ قىلالايسىز.';
  }

  @override
  String get removeFailedRequestRefused =>
      'تەلەپ ئۆچۈرۈلمىدى. قايتا سىنالدى ياكى بىر قىسمى يېتىپ كەلدى.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name نىڭ «$title» ئۈچۈن قىلغان مەغلۇب بولغان تەلىپى ئۆچۈرۈلىدۇ. ئۇ كېيىن قايتا تەلەپ قىلالايدۇ.';
  }

  @override
  String get removeFailedRequestError =>
      'تەلەپنى ئۆچۈرگىلى بولمىدى. قايتا سىناڭ.';

  @override
  String get itemNotFoundInLibrary => 'Moonfin كۈتۈپخانىسىدا تېپىلمىغان تۈر';

  @override
  String get errorSearchingLibrary => 'كۈتۈپخانىنى ئىزدەشتە خاتالىق';

  @override
  String budgetAmount(String amount) {
    return 'مەبلىغى: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'كىرىمى: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type ئىلتىماس قىلىش';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type تەلەپ قىلىش';
  }

  @override
  String get submitRequest => 'تەلەپنى يوللاش';

  @override
  String get allSeasons => 'بارلىق پەسىللەر';

  @override
  String get seerrSeriesContinuing =>
      'يۈرۈشلۈك داۋاملىشىۋاتىدۇ · كەلگۈسى پەسىللەرنى تەلەپ قىلغىلى بولىدۇ';

  @override
  String get seerrSeriesMatchDescription =>
      'بۇ يۈرۈشلۈكنى ئاپتوماتىك ماسلاشتۇرغىلى بولمىدى. تۆۋەندىن توغرىسىنى تاللاڭ.';

  @override
  String get seerrSeriesNoMatch =>
      'بۇ يۈرۈشلۈككە ماس كېلىدىغان نەتىجە تېپىلمىدى، شۇڭا ئۇنى تەلەپ قىلغىلى بولمايدۇ.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr بۇ يۈرۈشلۈككە ماس كېلىدىغان نەتىجە تاپالمىدى ياكى ئۇنىڭغا ئۇلىنالمىدى. قايتا سىناڭ ياكى بۇ يۈرۈشلۈكنى Seerr دا تەكشۈرۈڭ.';

  @override
  String get advancedOptions => 'ئالىي تاللانمىلار';

  @override
  String get noServiceServersConfigured => 'ھېچقانداق مۇلازىمېتىر سەپلەنمىگەن';

  @override
  String get server => 'مۇلازىمېتىر';

  @override
  String get qualityProfile => 'سۈپەت ئارخىپى';

  @override
  String get rootFolder => 'غول قىسقۇچ';

  @override
  String get showMore => 'تېخىمۇ كۆپ كۆرسىتىش';

  @override
  String get appearances => 'قاتناشقان ئەسەرلەر';

  @override
  String get crewSection => 'خادىملار';

  @override
  String get noRequests => 'تەلەپ يوق';

  @override
  String get pendingStatus => 'ساقلىنىۋاتىدۇ';

  @override
  String get declinedStatus => 'رەت قىلىندى';

  @override
  String get partiallyAvailable => 'قىسمەن ئىشلەتكىلى بولىدۇ';

  @override
  String get downloadingStatus => 'چۈشۈرۈش';

  @override
  String get approvedStatus => 'تەستىقلاندى';

  @override
  String get notRequestedStatus => 'تەلەپ قىلىنمايدۇ';

  @override
  String get blocklistedStatus => 'چەكلەنگەن';

  @override
  String get deletedStatus => 'ئۆچۈرۈلدى';

  @override
  String get failedStatus => 'مەغلۇپ بولدى';

  @override
  String get processingStatus => 'بىر تەرەپ قىلىنىۋاتىدۇ';

  @override
  String modifiedByName(String name) {
    return '$name ئۆزگەرتكەن';
  }

  @override
  String get completedStatus => 'تاماملاندى';

  @override
  String get requestErrorDuplicate => 'بۇ ئەسەر ئاللىبۇرۇن ئىلتىماس قىلىنغان';

  @override
  String get requestErrorQuota => 'ئىلتىماس چېكىگە يېتىلدى';

  @override
  String get requestErrorBlocklisted => 'بۇ ئەسەر قارا تىزىملىكتە';

  @override
  String get requestErrorNoSeasons => 'ئىلتىماس قىلغۇدەك پەسىل قالمىدى';

  @override
  String get requestErrorPermission => 'بۇ ئىلتىماسنى قىلىش ھوقۇقىڭىز يوق';

  @override
  String get seerrRequestsTitle => 'ئىلتىماسلار';

  @override
  String get seerrIssuesTitle => 'مەسىلىلەر';

  @override
  String get sortNewest => 'ئەڭ يېڭى';

  @override
  String get sortLastModified => 'ئەڭ يېڭى ئۆزگەرتىلگەن';

  @override
  String get noIssues => 'مەسىلە يوق';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit كىنو ئىلتىماسىدىن $remaining قالدى';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit پەسىل ئىلتىماسىدىن $remaining قالدى';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name نىڭ بىر قىسمى';
  }

  @override
  String get viewCollection => 'توپلامنى كۆرۈش';

  @override
  String get requestCollection => 'توپلامنى ئىلتىماس قىلىش';

  @override
  String requestMoviesCount(int count) {
    return '$count كىنونى ئىلتىماس قىلىش';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total دىن $current ئىلتىماس قىلىنىۋاتىدۇ...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count كىنو ئىلتىماس قىلىندى';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total كىنودىن $ok سى ئىلتىماس قىلىندى';
  }

  @override
  String get reportIssue => 'مەسىلە مەلۇم قىلىش';

  @override
  String get issueTypeVideo => 'سىن';

  @override
  String get issueTypeAudio => 'ئاۋاز';

  @override
  String get issueTypeMetadata => 'تەپسىلاتلار ياكى رەسىملەر';

  @override
  String get issueTypeVersion => 'خاتا نۇسخا ياكى نەشر';

  @override
  String get issueDetailsOptional => 'تەپسىلاتلار (ئىختىيارىي)';

  @override
  String get issueDetailsRequiredHint =>
      'مەسىلىنى «باشقا» تۈرىدە مەلۇم قىلىش ئۈچۈن ئۇنى چۈشەندۈرۈپ بېرىڭ.';

  @override
  String issueDetailsTooLong(int max) {
    return 'ئەڭ كۆپ بولغاندا $max ھەرپ ئىشلىتىڭ.';
  }

  @override
  String get issueReportPrivate =>
      'مەلۇماتىڭىزنى پەقەت سىز ۋە باشقۇرغۇچىلارلا كۆرەلەيدۇ.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo دا مەلۇماتىڭىزنى پەقەت سىز ۋە باشقۇرغۇچىلارلا كۆرەلەيدۇ. ئۇ يەنە ئىسمىڭىز بىلەن بىللە باشقۇرغۇچىلار ئىشلىتىدىغان مەسىلە ئىزلىگۈچكىمۇ ئەۋەتىلىدۇ.';

  @override
  String get issueReported => 'مەسىلە مەلۇم قىلىندى';

  @override
  String get issueStatusDismissed => 'رەت قىلىندى';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئىنكاس',
      one: '1 ئىنكاس',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name ۋە يەنە $count كىشى مەلۇم قىلدى';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'ئىنكاسلار يەنە مۇلازىمېتىرىڭىزنىڭ باشقۇرغۇچىلىرى ئىشلىتىدىغان مەسىلە ئىزلىگۈچكىمۇ ئەۋەتىلىدۇ.';

  @override
  String get withdrawIssueAction => 'مەسىلىنى قايتۇرۇۋېلىش';

  @override
  String get withdrawIssueConfirm =>
      'بۇ مەسىلىنى قايتۇرۇۋالامسىز؟ دوكلاتىڭىز ۋە ئىنكاسلىرىڭىز ئۆچۈرۈلىدۇ.';

  @override
  String get deleteSiloIssueConfirm =>
      'بۇ مەسىلىنى ئۆچۈرەمسىز؟ ئۇنىڭ دوكلاتلىرى ۋە ۋاقىت لىنىيىسى ئۆچۈرۈلىدۇ. مەسىلە ئىزلىغۇچتىكى نۇسخىسى ساقلىنىپ قالىدۇ.';

  @override
  String get issueReportDisabled =>
      'بۇ مۇلازىمېتىردا مەسىلە مەلۇم قىلىش ئېتىۋېتىلگەن.';

  @override
  String get issueReportUnavailable => 'بۇ ئەسەر ئەمدى سىزگە ئوچۇق ئەمەس.';

  @override
  String get issueReportQuota =>
      'ئوچۇق مەسىلىلىرىڭىز بەك كۆپ. بەزىلىرى ھەل قىلىنغاندىن كېيىن يەنە مەلۇم قىلالايسىز.';

  @override
  String get issueReportLater =>
      'ھازىر تېخىمۇ كۆپ مەسىلە مەلۇم قىلالمايسىز. سەل تۇرۇپ قايتا سىناڭ.';

  @override
  String get issueReportFailed =>
      'بۇ مەسىلىنى مەلۇم قىلغىلى بولمىدى. قايتا سىناڭ.';

  @override
  String get issueActionFailed =>
      'بۇ مەسىلىنى يېڭىلىغىلى بولمىدى. قايتا سىناڭ.';

  @override
  String get whatsWrong => 'نېمە مەسىلە بار؟';

  @override
  String get allEpisodes => 'بارلىق بۆلۈملەر';

  @override
  String get episode => 'بۆلۈم';

  @override
  String get openStatus => 'ئوچۇق';

  @override
  String get resolvedStatus => 'ھەل قىلىندى';

  @override
  String get resolveAction => 'ھەل قىلىش';

  @override
  String get reopenAction => 'قايتا ئېچىش';

  @override
  String reportedByName(String name) {
    return '$name مەلۇم قىلغان';
  }

  @override
  String commentsCount(int count) {
    return '$count ئىنكاس';
  }

  @override
  String get addComment => 'ئىنكاس يېزىڭ';

  @override
  String get deleteIssueConfirm => 'بۇ مەسىلە ئۆچۈرۈلسۇنمۇ؟';

  @override
  String get submitReport => 'دوكلات يوللاش';

  @override
  String get tmdbScore => 'TMDB نومۇر';

  @override
  String get releaseDateLabel => 'ئېلان قىلىنغان ۋاقىت';

  @override
  String get firstAirDateLabel => 'تۇنجى ھاۋا ۋاقتى';

  @override
  String get revenueLabel => 'كىرىم';

  @override
  String get runtimeLabel => 'ئۇزۇنلۇقى';

  @override
  String get budgetLabel => 'خامچوت';

  @override
  String get originalLanguageLabel => 'ئەسلى تىل';

  @override
  String get seasonsLabel => 'پەسىللەر';

  @override
  String get episodesLabel => 'بۆلۈملەر';

  @override
  String get access => 'زىيارەت';

  @override
  String get add => 'قوشۇش';

  @override
  String get address => 'ئادرېس';

  @override
  String get analytics => 'ئىستاتىستىكا';

  @override
  String get catalog => 'مۇندەرىجە';

  @override
  String get content => 'مەزمۇن';

  @override
  String get copy => 'كۆچۈرۈڭ';

  @override
  String get create => 'قۇرۇش';

  @override
  String get disable => 'چەكلەش';

  @override
  String get done => 'تامام';

  @override
  String get edit => 'تەھرىرلەش';

  @override
  String get encoding => 'كودلاش';

  @override
  String get error => 'خاتالىق';

  @override
  String get forward => 'ئالغا سۈرۈش';

  @override
  String get general => 'ئادەتتىكى';

  @override
  String get go => 'كەت';

  @override
  String get install => 'قاچىلاش';

  @override
  String get installed => 'قاچىلاندى';

  @override
  String get interval => 'ئارىلىق';

  @override
  String get name => 'ئىسمى';

  @override
  String get networking => 'تور';

  @override
  String get next => 'كېيىنكى';

  @override
  String get path => 'يول';

  @override
  String get paused => 'توختاپ قالدى';

  @override
  String get permissions => 'ئىجازەت';

  @override
  String get processing => 'بىر تەرەپ قىلىش';

  @override
  String get profile => 'ئارخىپ';

  @override
  String get provider => 'تەمىنلىگۈچى';

  @override
  String get refresh => 'يېڭىلاش';

  @override
  String get remote => 'يىراقتىن باشقۇرۇش';

  @override
  String get rename => 'ئىسىم ئۆزگەرتىش';

  @override
  String get revoke => 'بىكار قىلىش';

  @override
  String get role => 'رولى';

  @override
  String get root => 'يىلتىز';

  @override
  String get run => 'ئىجرا';

  @override
  String get search => 'ئىزدەش';

  @override
  String get select => 'تاللاڭ';

  @override
  String get send => 'ئەۋەتىڭ';

  @override
  String get sessions => 'يىغىن';

  @override
  String get set => 'Set';

  @override
  String get status => 'ھالەت';

  @override
  String get stop => 'توختىتىش';

  @override
  String get streaming => 'ئېقىم قويۇش';

  @override
  String get time => 'ۋاقىت';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'ئۆچۈرۈۋېتىڭ';

  @override
  String get up => 'Up';

  @override
  String get update => 'يېڭىلاش';

  @override
  String get upload => 'يۈكلەش';

  @override
  String get unmute => 'ئاۋازنى ئېچىش';

  @override
  String get mute => 'ئۈنسىز';

  @override
  String get branding => 'ماركا';

  @override
  String get adminDrawerDashboard => 'باش تاختا';

  @override
  String get adminDrawerAnalytics => 'ئىستاتىستىكا';

  @override
  String get adminDrawerSettings => 'تەڭشەك';

  @override
  String get adminDrawerBranding => 'ماركا';

  @override
  String get adminDrawerUsers => 'ئىشلەتكۈچى';

  @override
  String get adminDrawerLibraries => 'مېدىيا ئامبارلىرى';

  @override
  String get adminDrawerDisplay => 'كۆرسىتىش';

  @override
  String get adminDrawerMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminDrawerNfo => 'NFO تەڭشەكلىرى';

  @override
  String get adminDrawerTranscoding => 'كود ئۆزگەرتىش';

  @override
  String get adminDrawerResume => 'داۋاملاشتۇرۇش';

  @override
  String get adminDrawerStreaming => 'ئېقىم قويۇش';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'ئۈسكۈنىلەر';

  @override
  String get adminDrawerActivity => 'پائالىيەت';

  @override
  String get adminDrawerNetworking => 'تور';

  @override
  String get adminDrawerApiKeys => 'API ئاچقۇچ';

  @override
  String get adminDrawerBackups => 'زاپاسلاش';

  @override
  String get adminDrawerLogs => 'خاتىرە';

  @override
  String get adminDrawerScheduledTasks => 'پىلانلانغان ۋەزىپە';

  @override
  String get adminDrawerPlugins => 'قىستۇرمىلار';

  @override
  String get adminDrawerRepositories => 'ئامبار';

  @override
  String get adminDrawerLiveTv => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get adminExitTooltip => 'باشقۇرغۇچىدىن چېكىنىش';

  @override
  String get adminPremiereNoteLiveTv =>
      'بىۋاسىتە تېلېۋىزىيە ئۈچۈن Emby Premiere كېرەك. ئۇ بولمىسا مۇلازىمېتىر قاناللارنى كىرگۈزمەيدۇ ۋە ھېچنېمىنى خاتىرىلىمەيدۇ.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore نىڭ سىناق مۇددىتى ئاخىرلاشقاندىن كېيىن Emby Premiere كېرەك بولىدۇ.';

  @override
  String get adminGeneralRunAtStartup =>
      'قوزغالغاندا مۇلازىمېتىرنى ئىجرا قىلىش';

  @override
  String get adminGeneralLaunchWebApp =>
      'مۇلازىمېتىر قوزغالغاندا تور ئەپىنى توركۆرگۈچتە ئېچىش';

  @override
  String get adminGeneralBannerText => 'باش بەت بەننەر تېكىستى';

  @override
  String get adminGeneralBannerTextHelp =>
      'بارلىق ئىشلەتكۈچىلەرنىڭ باش بېتىدە كۆرسىتىلىدۇ';

  @override
  String get adminGeneralSectionMaintenance => 'ئاسراش ھالىتى';

  @override
  String get adminGeneralMaintenanceMode =>
      'مۇلازىمېتىرنى ئاسراش ھالىتىگە كىرگۈزۈش';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'ئىشلەتكۈچىلەر پەقەت ئاسراش ئۇچۇرىنىلا كۆرىدۇ.';

  @override
  String get adminGeneralMaintenanceMessage => 'ئاسراش ئۇچۇرى';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'ھەر بىر ئىشلەتكۈچىنىڭ ئۆز تىلىدا ئومۇمىي ئۇچۇر كۆرۈنۈشى ئۈچۈن بۇ يەرنى بوش قالدۇرۇڭ.';

  @override
  String get adminGeneralSectionUpdates => 'ئاپتوماتىك يېڭىلاش';

  @override
  String get adminGeneralAutoUpdate => 'مۇلازىمېتىرنى ئاپتوماتىك يېڭىلاش';

  @override
  String get adminGeneralAutoRestart =>
      'يېڭىلانمىلارنى قوللىنىش ئۈچۈن ئاپتوماتىك قايتا قوزغىتىش';

  @override
  String get adminGeneralAutoRestartHelp =>
      'مۇلازىمېتىر پەقەت ھېچقانداق ئاكتىپ ئىشلەتكۈچى يوق ۋاقىتتىلا قايتا قوزغىلىدۇ.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'سىستېما ھادىسىسىدىن كېيىن ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 كۈنلۈك ھەقسىز سىناقتىن كېيىن Emby Premiere كېرەك بولىدۇ';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby ئۆزىنىڭ Backup & Restore قىستۇرمىسى ئارقىلىق زاپاسلايدۇ.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore قىستۇرمىسى قاچىلانمىغان. بۇ مۇلازىمېتىرنى زاپاسلاش ئۈچۈن ئۇنى قىستۇرما مۇندەرىجىسىدىن قاچىلاڭ.';

  @override
  String get adminEmbyBackupNow => 'ھازىر زاپاسلاش';

  @override
  String get adminEmbyFullBackup => 'تولۇق زاپاس نۇسخا';

  @override
  String get adminEmbyLightBackups => 'ساندان زاپاس نۇسخىلىرى';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name نى ئەسلىگە كەلتۈرەمسىز؟ ئۇ بۇ مۇلازىمېتىرنىڭ كۈتۈپخانىلىرى، تەڭشەكلىرى، ئىشلەتكۈچىلىرى ۋە پاروللىرىنى ئالماشتۇرىدۇ ھەمدە تاماملانغاندا مۇلازىمېتىر تاقىلىدۇ. ئۇنى ئۆزىڭىز قايتا قوزغىتىشىڭىزغا توغرا كېلىشى مۇمكىن.';
  }

  @override
  String get adminEmbyRestoreServerId => 'مۇلازىمېتىر ID سىنى ئەسلىگە كەلتۈرۈش';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'ئوخشاش بىر زاپاس نۇسخىنى بىردىن ئارتۇق مۇلازىمېتىرغا ئەسلىگە كەلتۈرگەندە بۇنى تاقاپ قويۇڭ.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'ئەسلىگە كەلتۈرۈش تاماملاندى، مۇلازىمېتىر تاقىلىۋاتىدۇ. ئەگەر ئۆزلۈكىدىن قايتا قوزغالمىسا، قولدا قوزغىتىڭ.';

  @override
  String get adminHiddenRemotely =>
      'يىراقتىن ئۇلانغاندا كىرىش ئېكرانلىرىدا يوشۇرۇش';

  @override
  String get adminHiddenFromUnusedDevices =>
      'بۇرۇن كىرىپ باقمىغان ئۈسكۈنىلەرنىڭ كىرىش ئېكرانلىرىدا يوشۇرۇش';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'بۇ ئىشلەتكۈچىنىڭ بىرلا ۋاقىتتا قويالايدىغان سىن سانىنى چەكلەيدۇ.';

  @override
  String get adminUnlimited => 'چەكسىز';

  @override
  String get adminAutoRemoteQuality =>
      'ئاپتوماتىك يىراقتىن كۆرۈش سۈپىتى (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'قويغۇچ ئاپتوماتىك سۈپەتكە تەڭشەلگەندە يىراقتىن ئىشلىتىلىدۇ. ئاپتوماتىك بايقاش ئۈچۈن بوش قويۇڭ.';

  @override
  String get adminAllowCameraUpload => 'كامېرادىن يۈكلەشكە يول قويۇش';

  @override
  String get adminAllowSubtitleDownloading => 'ئاستى خەت چۈشۈرۈشكە يول قويۇش';

  @override
  String get adminAllowMediaConversion => 'مېدىيا ئايلاندۇرۇشقا يول قويۇش';

  @override
  String get adminAllowSyncTranscoding =>
      'كود ئايلاندۇرۇش تەلەپ قىلىدىغان چۈشۈرۈشلەرگە يول قويۇش';

  @override
  String get adminAllowSharingPersonalItems =>
      'قويۇش تىزىملىكلىرىنى باشقا ئىشلەتكۈچىلەر بىلەن ھەمبەھىرلەشكە يول قويۇش';

  @override
  String get adminAllowPreferenceAccess =>
      'ئۆزىنىڭ پارولى ۋە پروفىل رەسىمىنى ئۆزگەرتىشكە يول قويۇش';

  @override
  String get adminTagMode => 'خەتكۈچ ھالىتى';

  @override
  String get adminEmbyConnect => 'Emby ئۇلىنىش';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect ئىشلەتكۈچى ئىسمى ياكى ئېلخەت ئادرېسى';

  @override
  String get adminEmbyConnectHelp =>
      'ئىشلەتكۈچىنىڭ مۇلازىمېتىر ئادرېسىنى بىلمەي تۇرۇپمۇ، خالىغان Emby ئەپىدىن كىرىشىگە يول قويىدۇ.';

  @override
  String get adminEmbyConnectLink => 'ئۇلاش';

  @override
  String get adminEmbyConnectUnlink => 'ئۇلىنىشنى ئۈزۈش';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect بىلەن ئۇلانغان';

  @override
  String get adminEmbyConnectPending =>
      'تەكلىپ ئەۋەتىلدى. قارشى تەرەپ قوبۇل قىلغاندىن كېيىن ئۇلىنىدۇ.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect ئۇلىنىشى ئۆچۈرۈلدى';

  @override
  String get adminEmbyConnectNotFound =>
      'بۇ ئىشلەتكۈچى ئىسمى ياكى ئېلخەت ئادرېسىغا ئىگە Emby Connect ھېساباتى يوق.';

  @override
  String get adminLibImportPlaylists => 'قويۇش تىزىملىكى ھۆججەتلىرىنى ئەكىرىش';

  @override
  String get adminLibExcludeFromSearch => 'ئومۇمىي ئىزدەشتىن چىقىرىۋېتىش';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'پەقەت مەجبۇرىي ئاستى خەتلەرنى چۈشۈرۈش';

  @override
  String get adminLibImportCollections =>
      'مېتا سانلىق مەلۇمات چۈشۈرگۈچىلەردىن توپلاملارنى ئەكىرىش';

  @override
  String get adminLibThumbnailInterval =>
      'ئالدىن كۆرۈش كىچىك سۈرىتىنىڭ ئارىلىقى';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'ھەر $count سېكۇنتتا';
  }

  @override
  String get adminLibThumbnailAtChapters => 'باب بەلگىلىرىدە';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'ئالدىن كۆرۈش كىچىك سۈرەتلىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibrarySectionMarkers => 'باشلىنىش بەلگىلىرى';

  @override
  String get adminLibIntroDetection => 'باشلىنىشلارنى بايقاش';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'كۈتۈپخانىنى تەكشۈرگەندە باشلىنىشلارنى بايقاش';

  @override
  String get adminProviderEmbyGuide =>
      'Emby پروگرامما يېتەكچىسى سانلىق مەلۇماتلىرى';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'قانال تىزىملىكىنى تاللاڭ. ئەگەر تىزىملىكتە ھېچنېمە بولمىسا، پوچتا نومۇرىنى تەكشۈرۈڭ. قانال تىزىملىكلىرى ئۈچۈن Emby Premiere كېرەك.';

  @override
  String get adminLiveTvWakeServer => 'خاتىرىلەش ئۈچۈن مۇلازىمېتىرنى ئويغىتىش';

  @override
  String get adminDrawerLiveTvChannels => 'بىۋاسىتە تېلېۋىزىيە قاناللىرى';

  @override
  String get adminPageDescLiveTvChannels =>
      'قاناللارنى ئېچىپ-ئېتىش ۋە تەرتىپىنى بەلگىلەش';

  @override
  String get adminLiveTvChannelsEmpty =>
      'تېخى قانال يوق. سىگنال قوبۇللىغۇچ تەڭشىلىپ، مۇلازىمېتىر ئۇنىڭ قاناللىرىنى ئەكىرگەندىن كېيىن بۇ يەردە كۆرۈنىدۇ.';

  @override
  String get adminTranscodingHwaAdvanced => 'ئالىي';

  @override
  String get adminTranscodingHwaHelp =>
      'ئىلغار ھالەت قاتتىق دېتال كودېكلىرىنى تاللاش ۋە تەرتىپلەشكە يول قويىدۇ.';

  @override
  String get adminTranscodingHwDecoders =>
      'ئالدىن تاللىنىدىغان قاتتىق دېتال كود يەشكۈچلىرى';

  @override
  String get adminTranscodingHwEncoders =>
      'ئالدىن تاللىنىدىغان قاتتىق دېتال كودلىغۇچلىرى';

  @override
  String get adminTranscodingTempPathHelp =>
      'كود ئايلاندۇرغۇچ خىزمەت ھۆججەتلىرىنى ساقلايدىغان ئورۇن. مۇلازىمېتىرنىڭ سانلىق مەلۇمات قىسقۇچىنى ئىشلىتىش ئۈچۈن بوش قويۇڭ.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU ئىشلىتىشىنى تۆۋەنلىتىش ئۈچۈن، يېتەرلىك بۇففېرلانغاندىن كېيىن كود ئايلاندۇرۇشنى ئاستىلىتىدۇ.';

  @override
  String get adminTranscodingDownmixHelp =>
      'ئاۋاز قاناللىرى قىسقارتىپ بىرلەشتۈرۈلگەندە ئاۋازنى كۈچەيتىدۇ. 1 قىلىپ بەلگىلەنسە ئەسلىدىكى ئاۋاز مىقدارى ساقلىنىدۇ.';

  @override
  String get adminTranscodingFontExtraction =>
      'ئىجرا جەريانىدا خەت نۇسخىلىرىنى ئايرىۋېلىشقا يول قويۇش';

  @override
  String get adminTranscodingMaxResolution =>
      'ئەڭ يۇقىرى كود ئايلاندۇرۇش ئېنىقلىقى';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'ئەپ قانداق سۈپەت تەلەپ قىلىشىدىن قەتئىينەزەر، بارلىق كود ئايلاندۇرۇشلارغا قويۇلىدىغان چەكلىمە.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'يۇمشاق دېتاللىق كود ئايلاندۇرۇشتا رەڭ تونىنى ماسلاشتۇرۇش';

  @override
  String get adminTranscodingToneMapHardware =>
      'قاتتىق دېتاللىق كود ئايلاندۇرۇشتا رەڭ تونىنى ماسلاشتۇرۇش';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR سىن كود ئايلاندۇرۇلغاندا تۇتۇق ۋە سۇس كۆرۈنۈپ قېلىشىنىڭ ئالدىنى ئالىدۇ.';

  @override
  String get adminNetworkingLocalAddress => 'يەرلىك IP ئادرېسى';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'مۇلازىمېتىر ئەپلەرگە بېرىدىغان يەرلىك ئادرېس. ئاپتوماتىك بايقاش ئۈچۈن بوش قويۇڭ.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS نى تەتۈر ۋاكالەتچى بىر تەرەپ قىلىدۇ';

  @override
  String get adminNetworkingExternalDomain => 'تاشقى دومېين';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'يىراقتىن ئۇلىنىش ئۈچۈن ئىشلىتىلىدىغان دومېين ياكى دىنامىك DNS نامى (كېلىشىم ۋە ئېغىز نومۇرىسىز). ئىختىيارى گۇۋاھنامە ئۈچۈن بۇ كېرەك.';

  @override
  String get adminNetworkingUpnp => 'ئاپتوماتىك ئېغىز خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP ئارقىلىق ئاممىۋى ئېغىزنى يەرلىك ئېغىزغا خەرىتىلەشكە ئۇرۇنىدۇ. بەزى روتېرلار بۇنى قوللىمايدۇ.';

  @override
  String get adminNetworkingProxyHeaders =>
      'خېرىدار ئادرېسلىرى ئۈچۈن ۋاكالەتچى ماۋزۇلىرىنى ئوقۇش';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'ھەر بىر خېرىدارنىڭ ئادرېسىنى تېپىش ئۈچۈن X-Forwarded-For غا ئوخشاش ماۋزۇلارنى ئىشلىتىدۇ. بۇنى پەقەت تەتۈر ۋاكالەتچى ئارقىسىدىلا ئېچىڭ.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'پەقەت ئۇلاردا يىراق ئادرېسلار بولغاندىلا';

  @override
  String get adminNetworkingIpv4Only => 'چىقىدىغان تەلەپلەرگە IPv4 ئىشلىتىش';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'مېتا سانلىق مەلۇمات تەمىنلىگۈچىلىرى ۋە باشقا مۇلازىمەتلەرگە IPv6 ئارقىلىق ئۇلانغىلى بولمىغاندا ئىشلىتىلىدۇ.';

  @override
  String get adminOnePerLine => 'ھەر قۇردا بىردىن';

  @override
  String get adminStreamingStreamLimit =>
      'بىرلا ۋاقىتتا قويۇلىدىغان ئەڭ كۆپ سىن ئېقىمى';

  @override
  String get adminStreamingStreamLimitHelp =>
      'مۇلازىمېتىردا بىرلا ۋاقىتتا قانچە سىن قويغىلى بولىدىغانلىقى. 0 چەكلىمە يوق دېگەنلىك.';

  @override
  String get adminSyncJobsConversions => 'ئايلاندۇرۇش ۋەزىپىلىرى';

  @override
  String get adminSyncJobsDownloads => 'چۈشۈرۈش ۋەزىپىلىرى';

  @override
  String get adminSyncJobsEmpty => 'ۋەزىپە يوق';

  @override
  String get adminSyncJobCancel => 'ۋەزىپىنى بىكار قىلىش';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name نى بىكار قىلىپ، تىزىملىكتىن چىقىرىۋېتەمسىز؟';
  }

  @override
  String get adminSyncJobConverting => 'ئايلاندۇرۇلۇۋاتىدۇ';

  @override
  String get adminSyncJobReady => 'يۆتكەشكە تەييار';

  @override
  String get adminSyncJobTransferring => 'يۆتكىلىۋاتىدۇ';

  @override
  String get adminSyncJobCompletedWithError => 'خاتالىق بىلەن تاماملاندى';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تۈر',
      one: '1 تۈر',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'ساندان';

  @override
  String get adminPageDescDatabase => 'كەش سىغىمى ۋە ئاسراش';

  @override
  String get adminDatabaseWarning =>
      'بۇلار ئىلغار تاللانمىلار. ئۆزگەرتىش سەۋەبىڭىز بولمىسا، سۈكۈتتىكى قىممەتتە قالدۇرۇڭ.';

  @override
  String get adminDatabaseCacheSize => 'سانلىق مەلۇمات ئامبىرى كەش سىغىمى (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'مۇلازىمېتىر ھەر بىر سانلىق مەلۇمات ئامبىرى ھۆججىتىدىن ئىچكى ساقلىغۇچتا قانچىلىك ساقلايدىغانلىقى. كۆپرەك بولسا مۇلازىمېتىرنى تېزلىتىشى مۇمكىن. قايتا قوزغاتقاندىن كېيىن كۈچكە ئىگە بولىدۇ.';

  @override
  String get adminDatabaseOptimize =>
      'مۇلازىمېتىر تاقالغاندا سانلىق مەلۇمات ئامبىرىنى ئەلالاشتۇرۇش';

  @override
  String get adminDatabaseOptimizeHelp =>
      'بۇ ئادەتتە ھېچقانداق مەشغۇلات قىلمايدۇ، ئەمما پات-پات مۇلازىمېتىرنىڭ سۈرۈشتۈرۈشلىرىگە ياردەم بېرىدىغان تەھلىلنى ئىجرا قىلىدۇ. تاقىلىش ۋاقتى ئۇزارىپ كېتىشى مۇمكىن.';

  @override
  String get adminDatabaseAnalysisLimit => 'تەھلىل قۇر چەكلىمىسى';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'ئەلالاشتۇرۇش باسقۇچى ھەر بىر ئىندېكستىن تەخمىنەن قانچە قۇر ئوقۇيدىغانلىقى. قۇر كۆپ بولسا ئۈنۈمى ياخشى، ئەمما تاقىلىشنى ئاستىلىتىشى مۇمكىن.';

  @override
  String get adminDatabaseVacuum =>
      'كېيىنكى قوزغىتىشتا سانلىق مەلۇمات ئامبىرىنى تازىلاپ ئىخچاملاش';

  @override
  String get adminDatabaseVacuumHelp =>
      'سانلىق مەلۇمات ئامبىرى ھۆججىتىنى ئەڭ ئاز بوشلۇق ئىگىلەيدىغان قىلىپ قايتا قۇرىدۇ، بۇ ئىقتىدارنى ياخشىلاشقا ياردەم بېرىشى مۇمكىن. ئۇ ئىجرا بولۇۋاتقاندا مۇلازىمېتىرنى ئىشلەتكىلى بولمايدۇ، شۇنداقلا ئىلگىرىلەش كۆرسىتىلمەيدۇ، شۇڭا ئۇنى مەجبۇرىي تاقىماڭ. شۇ قېتىملىق قوزغىتىشتىن كېيىن ئۆزلۈكىدىن قايتا ئېتىلىدۇ.';

  @override
  String get adminDrawerCinemaIntros => 'كىنو باشلىنىشلىرى';

  @override
  String get adminPageDescCinemaIntros =>
      'قويۇشتىن بۇرۇنقى تەشۋىقات فىلىملىرى ۋە باشلىنىشلار';

  @override
  String get adminCinemaIntrosPlayBefore =>
      'تۆۋەندىكىلەردىن بۇرۇن باشلىنىشلارنى قويۇش';

  @override
  String get adminCinemaIntrosUpcoming =>
      'يېڭى ۋە پات ئارىدا قويۇلىدىغان كىنولارنىڭ تەشۋىقات فىلىملىرىنى قوشۇش';

  @override
  String get adminCinemaIntrosOlder =>
      'كونا كىنولارنىڭ تەشۋىقات فىلىملىرىنى قوشۇش';

  @override
  String get adminCinemaIntrosLibrary =>
      'كۈتۈپخانىلىرىمدىكى كىنولارنىڭ تەشۋىقات فىلىملىرىنى قوشۇش';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'يەرلىك تەشۋىقات فىلىملىرىنى تەڭشەش كېرەك.';

  @override
  String get adminCinemaIntrosCount => 'قويۇلىدىغان تەشۋىقات فىلىملىرىنىڭ سانى';

  @override
  String get adminCinemaIntrosParental => 'ئەقلىي ئاتا-ئانىلار نازارىتى';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'پەقەت كۆرۈلۈۋاتقان مەزمۇننىڭ دەرىجىسى بىلەن تەڭ ياكى ئۇنىڭدىن تۆۋەن دەرىجىلىك تەشۋىقات فىلىملىرىنىلا تاللايدۇ.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'باشلىنىشلارنى پەقەت كۆرۈلمىگەن مەزمۇنلاردىن بۇرۇنلا قويۇش';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'پەقەت كۆرۈلۈۋاتقان مەزمۇنغا ئوخشاپ كېتىدىغان تەشۋىقات فىلىملىرىنىلا قويۇش';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'ئورتاق ژانىر، خەتكۈچ، ستۇدىيە قاتارلىقلارغا ئاساسەن.';

  @override
  String get adminCinemaIntrosCustom => 'ئىختىيارى باشلىنىشلار';

  @override
  String get adminCinemaIntrosCustomPath => 'ئىختىيارى باشلىنىشلار قىسقۇچى';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'سىنلار بار قىسقۇچ. ئىچىدىن بىرى تاسادىپىي تاللىنىپ، تەشۋىقات فىلىملىرىدىن كېيىن قويۇلىدۇ.';

  @override
  String get adminCinemaIntrosCodecPath => 'كودېك باشلىنىشلىرى قىسقۇچى';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'سىنلار بار قىسقۇچ. ھۆججەت نامى سىن كودېكى، ئاۋاز كودېكى، ئاۋاز پروفىلى ياكى خەتكۈچكە ماس كېلىدىغان بىرى ئاساسىي فىلىمدىن بۇرۇن قويۇلىدۇ.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To ۋە DLNA مۇلازىمېتىرى';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To نى قوزغىتىش';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby تورىڭىزدىكى ئۈسكۈنىلەرنى تېپىپ، ئۇلارنى يىراقتىن كونترول قىلالايدۇ.';

  @override
  String get adminDlnaServer => 'DLNA مۇلازىمېتىرىنى قوزغىتىش';

  @override
  String get adminDlnaServerHelp =>
      'مۇلازىمېتىرنىڭ DLNA ئۈسكۈنىلىرىگە مېدىيا ئېقىمى يوللىشىغا يول قويىدۇ.';

  @override
  String get adminDlnaDefaultUser => 'سۈكۈتتىكى ئىشلەتكۈچى';

  @override
  String get adminDlnaDefaultUserHelp =>
      'ئۇلانغان ئۈسكۈنىلەرنىڭ كىمنىڭ كۈتۈپخانىلىرىنى كۆرىدىغانلىقى. ئۈسكۈنە پروفىلى بۇنىڭدىن ئۈستۈن تۇرىدۇ.';

  @override
  String get adminDlnaDebugLog => 'DLNA سازلاش خاتىرىسىنى قوزغىتىش';

  @override
  String get adminDlnaDebugLogHelp =>
      'چوڭ خاتىرە ھۆججەتلىرىنى ھاسىل قىلىدۇ. پەقەت مەسىلە ھەل قىلغاندىلا ئېچىڭ.';

  @override
  String get adminDrawerCameraUpload => 'كامېرادىن يۈكلەش';

  @override
  String get adminPageDescCameraUpload =>
      'تېلېفوندىكى سۈرەتلەر ساقلىنىدىغان ئورۇن';

  @override
  String get adminCameraUploadPath => 'كامېرادىن يۈكلەش قىسقۇچى';

  @override
  String get adminCameraUploadPathHelp =>
      'سۈكۈتتىكى قىسقۇچنى ئىشلىتىش ئۈچۈن بوش قويۇڭ. ئىختىيارى قىسقۇچنىمۇ كۈتۈپخانا قىلىپ قوشۇش كېرەك.';

  @override
  String get adminCameraUploadSubfolders =>
      'ھەر بىر ئۈسكۈنە ئۈچۈن تارماق قىسقۇچ قۇرۇش';

  @override
  String get adminDrawerConversions => 'ئايلاندۇرۇشلار';

  @override
  String get adminPageDescConversions => 'ئايلاندۇرۇلغان مېدىيا ۋە چۈشۈرۈشلەر';

  @override
  String get adminConversionsTempPath => 'ۋاقىتلىق ھۆججەت قىسقۇچى';

  @override
  String get adminConversionsTempPathHelp =>
      'ئايلاندۇرۇلۇۋاتقان مېدىيا ساقلىنىدىغان ئورۇن.';

  @override
  String get adminConversionsFullSpeed => 'تولۇق سۈرئەتتە ئايلاندۇرۇش';

  @override
  String get adminConversionsFullSpeedHelp =>
      'يۈكنى تۆۋەن ساقلاش ئۈچۈن، ئايلاندۇرۇشلار سۈكۈتتىكى ھالەتتە ئاستا ئىجرا بولىدۇ.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'ئىجازەتنامە ھالىتى ۋە ئاچقۇچى';

  @override
  String get adminPremiereActive => 'Premiere بۇ مۇلازىمېتىردا ئاكتىپ.';

  @override
  String get adminPremiereInactive => 'بۇ مۇلازىمېتىردا Premiere ئاچقۇچى يوق.';

  @override
  String get adminPremiereKeyInvalid =>
      'ئاچقۇچ تەڭشەلگەن، ئەمما ئاكتىپ ئەمەس. خاتا كىرگۈزۈلگەن ياكى ۋاقتى ئۆتكەن بولۇشى مۇمكىن.';

  @override
  String get adminPremiereCurrentKey => 'نۆۋەتتىكى ئاچقۇچ';

  @override
  String get adminPremiereNewKey => 'يېڭى ئاچقۇچ';

  @override
  String get adminPremiereNewKeyHint =>
      'Emby Premiere ئېلخېتىڭىزدىكى ئاچقۇچنى چاپلاڭ.';

  @override
  String get adminPremiereSaveKey => 'ئاچقۇچنى ساقلاش';

  @override
  String get adminPremiereRemoveKey => 'ئاچقۇچنى چىقىرىۋېتىش';

  @override
  String get adminPremiereKeyRejected =>
      'Emby ئاچقۇچنى ساقلىدى، ئەمما قوبۇل قىلمىدى.';

  @override
  String get adminPremiereLoadFailed => 'Premiere ھالىتىنى يۈكلىيەلمىدى';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere تەلەپ قىلىنىدۇ';

  @override
  String get embyPremiereRequiredBody =>
      'بۇنىڭ ئۈچۈن مۇلازىمېتىردا ئاكتىپ Emby Premiere مۇشتەرىلىكى كېرەك.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'بۇنىڭ ئۈچۈن ئاكتىپ Emby Premiere مۇشتەرىلىكى كېرەك. Emby تەڭشەكنى ساقلايدۇ، ئەمما Premiere ئاكتىپ بولغۇچە ئىشلەتمەيدۇ.';

  @override
  String get embyPremiereLearnMore => 'تېخىمۇ كۆپ بىلىش';

  @override
  String get embyPremiereSaveAnyway => 'بەرىبىر ساقلاش';

  @override
  String get embyPremiereEnterKey => 'ئاچقۇچ كىرگۈزۈش';

  @override
  String get adminPremiereNote =>
      'Emby Premiere كېرەك. مۇلازىمېتىر بۇ تەڭشەكنى ساقلايدۇ، ئەمما Premiere ئاكتىپ بولغۇچە ئىشلەتمەيدۇ.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'شەخس';

  @override
  String get adminExternalIdTypeArtist => 'سەنئەتكار';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ئالبوم سەنئەتكارى';

  @override
  String get adminExternalIdTypeOtherArtist => 'باشقا سەنئەتكار';

  @override
  String get adminExternalIdTypeReleaseGroup => 'نەشر گۇرۇپپىسى';

  @override
  String get adminExternalIdTypeBook => 'كىتاب';

  @override
  String get adminPlaybackHwAccelWarning =>
      'قاتتىق دېتال تېزلىتىشى بەزى سىستېمىلاردا مۇقىمسىز بولۇشى مۇمكىن. مەشغۇلات سىستېمىسى ۋە سىن قوزغاتقۇچلىرىنى ئەڭ يېڭى ھالەتتە ساقلاڭ، ئەگەر سىن قويۇش توختاپ قالسا بۇنى «يوق» قا قايتۇرۇڭ.';

  @override
  String get adminLibMetadataChangeHelp =>
      'مېتا مەلۇمات تەڭشەكلىرىدىكى ئۆزگىرىشلەر يېڭى مەزمۇنلارغا قوللىنىلىدۇ. بار بولغان مەزمۇنلارنى يېڭىلاش ئۈچۈن، تەپسىلات بېتىدىن يېڭىلاڭ ياكى كۈتۈپخانىنى يېڭىلاڭ.';

  @override
  String get adminLibFetcherSettings => 'ئالغۇچ تەڭشەكلىرى';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type ئۈچۈن رەسىم تاللانمىلىرى';
  }

  @override
  String get adminLibFetchImages => 'رەسىملەرنى ئېلىش';

  @override
  String get adminLibMaxBackdrops =>
      'ھەر بىر تۈردىكى ئەڭ كۆپ ئارقا كۆرۈنۈش سانى';

  @override
  String get adminLibMinBackdropWidth =>
      'ئارقا كۆرۈنۈش چۈشۈرۈشنىڭ ئەڭ كىچىك كەڭلىكى';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'قۇتا';

  @override
  String get adminImageTypeBoxRear => 'قۇتا (ئارقا)';

  @override
  String get adminImageTypeDisc => 'دىسكا';

  @override
  String get adminImageTypeMenu => 'تىزىملىك';

  @override
  String get adminActivityMediaDetails => 'مېدىيا تەپسىلاتلىرى';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'مەسىلەن، 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'ئەسلى تىلى';

  @override
  String get adminMetadataFieldDateAdded => 'قوشۇلغان ۋاقتى';

  @override
  String get adminMetadataFieldArtists => 'سەنئەتكارلار';

  @override
  String get adminMetadataFieldAlbumArtists => 'ئالبوم سەنئەتكارلىرى';

  @override
  String get adminMetadataFieldAlbum => 'ئالبوم';

  @override
  String get adminMetadataFieldSeriesName => 'يۈرۈشلۈك نامى';

  @override
  String get adminMetadataFieldEpisodeNumber => 'قىسىم نومۇرى';

  @override
  String get adminMetadataFieldSeasonNumber => 'پەسىل نومۇرى';

  @override
  String get adminMetadataFieldTrackNumber => 'نەغمە نومۇرى';

  @override
  String get adminMetadataFieldDiscNumber => 'دىسكا نومۇرى';

  @override
  String get adminMetadataFieldAirTime => 'كۆرسىتىلىش ۋاقتى';

  @override
  String get adminMetadataFieldRuntime => 'داۋاملىشىش ۋاقتى (مىنۇت)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'تۇغۇلغان يېرى';

  @override
  String get adminMetadataFieldBirthDate => 'تۇغۇلغان كۈنى';

  @override
  String get adminMetadataFieldBirthYear => 'تۇغۇلغان يىلى';

  @override
  String get adminMetadataFieldDeathDate => 'ۋاپات بولغان كۈنى';

  @override
  String get adminMetadataFieldAspectRatio => 'ئەسلى كەڭلىك-ئېگىزلىك نىسبىتى';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'پەسىلدىن بۇرۇن كۆرسىتىلىدۇ';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'پەسىلدىن كېيىن كۆرسىتىلىدۇ';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'قىسىمدىن بۇرۇن كۆرسىتىلىدۇ';

  @override
  String get adminMetadataNamesHelp =>
      'بىر نەچچە نامنى چېكىتلىك پەش (؛) بىلەن ئاجرىتىڭ.';

  @override
  String get adminMetadataSectionRatings => 'باھالار';

  @override
  String get adminMetadataItemLocked =>
      'بۇ تۈرنىڭ مېتا مەلۇماتى قۇلۇپلانغان. پەرقلەندۈرۈشتىن بۇرۇن قۇلۇپىنى ئېچىڭ.';

  @override
  String get adminMetadataNameOrIdRequired => 'نام ياكى سىرتقى ID كىرگۈزۈڭ.';

  @override
  String get adminLibMetadataReaders => 'مېتا مەلۇمات ئوقۇغۇچلىرى';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ئوخشاش تۈر تەمىنلىگۈچىلىرى: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'مېدىيا بۆلىكى تەمىنلىگۈچىلىرى';

  @override
  String get adminLibEnableLibrary => 'كۈتۈپخانىنى قوزغىتىش';

  @override
  String get adminLibEnableLibraryHelp =>
      'كۈتۈپخانىنى تاقىسىڭىز، بارلىق ئىشلەتكۈچى كۆرۈنۈشلىرىدىن يوشۇرۇلىدۇ.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'ناخشا تېكىستىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'ئىختىيارى خەتكۈچ ئايرىغۇچ ئىشلىتىش';

  @override
  String get adminLibCustomTagDelimiters => 'ئىختىيارى خەتكۈچ ئايرىغۇچ';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'خەتكۈچلەرنى ئايرىش ئۈچۈن ئىشلىتىلىدىغان ھەرپ-بەلگىلەر.';

  @override
  String get adminLibDelimiterWhitelist => 'ئايرىغۇچ ئاق تىزىملىكى';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'خەتكۈچ بۆلۈشتىن چىقىرىۋېتىلىدىغان تۈرلەر، ھەر قۇرغا بىردىن.';

  @override
  String get adminLibDownloadLanguages => 'چۈشۈرۈش تىللىرى';

  @override
  String get adminLibraryFolderRequired =>
      'بۇ كۈتۈپخانىغا كەم دېگەندە بىر قىسقۇچ قوشۇڭ.';

  @override
  String get adminRenameLibraryWarning =>
      'كۈتۈپخانا نامىنى ئۆزگەرتسىڭىز، بارلىق مېتا مەلۇماتلىرى يوقىلىدۇ. ئېھتىيات بىلەن داۋاملاشتۇرۇڭ.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" كۈتۈپخانىسىنى چىقىرىۋېتەمسىز؟ دىسكىدىكى ھۆججەتلەر ئۆچۈرۈلمەيدۇ.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'تۆۋەندىكى مېدىيا ئورۇنلىرى كۈتۈپخانىدىن چىقىرىۋېتىلىدۇ:';

  @override
  String get adminRefreshMode => 'يېڭىلاش ھالىتى';

  @override
  String get adminRefreshModeScan => 'يېڭى ۋە يېڭىلانغان ھۆججەتلەرنى تەكشۈرۈش';

  @override
  String get adminRefreshModeMissing => 'كەم مېتا مەلۇماتلارنى ئىزدەش';

  @override
  String get adminReplaceTrickplayImages =>
      'بار بولغان trickplay رەسىملىرىنى ئالماشتۇرۇش';

  @override
  String get adminRefreshDialogHelp =>
      'مېتا مەلۇماتلار باشقۇرۇش تاختىسىدا قوزغىتىلغان تەڭشەكلەر ۋە ئىنتېرنېت مۇلازىمەتلىرىگە ئاساسەن يېڭىلىنىدۇ.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total دىن $shown';
  }

  @override
  String get adminLiveTvTabSources => 'قوبۇللىغۇچلار ۋە پروگرامما يېتەكچىسى';

  @override
  String get adminLiveTvTabRecordings => 'خاتىرىلەنگەن پروگراممىلار';

  @override
  String get adminLiveTvAddTuner => 'قوبۇللىغۇچ ئۈسكۈنىسى قوشۇش';

  @override
  String get adminLiveTvEditTuner => 'قوبۇللىغۇچ ئۈسكۈنىسىنى تەھرىرلەش';

  @override
  String get adminLiveTvTunerType => 'قوبۇللىغۇچ تۈرى';

  @override
  String get adminLiveTvDetectDevices => 'ئۈسكۈنىلىرىمنى بايقاش';

  @override
  String get adminLiveTvNoNewDevices => 'يېڭى ئۈسكۈنە تېپىلمىدى';

  @override
  String get adminLiveTvDrmNote => 'DRM بار قاناللار ئەكىرىلمەيدۇ.';

  @override
  String get adminLiveTvTunerSaved => 'قوبۇللىغۇچ ساقلاندى';

  @override
  String get adminLiveTvDeleteTuner => 'قوبۇللىغۇچ ئۈسكۈنىسىنى ئۆچۈرۈش';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'بۇ قوبۇللىغۇچ ئۈسكۈنىسىنى راستتىنلا ئۆچۈرەمسىز؟';

  @override
  String get adminLiveTvDeleteProvider =>
      'پروگرامما يېتەكچىسى تەمىنلىگۈچىسىنى ئۆچۈرۈش';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'بۇ پروگرامما يېتەكچىسى تەمىنلىگۈچىسىنى راستتىنلا ئۆچۈرەمسىز؟';

  @override
  String get adminLiveTvProviderSaved =>
      'پروگرامما يېتەكچىسى تەمىنلىگۈچىسى ساقلاندى';

  @override
  String get adminLiveTvAddProvider => 'تەمىنلىگۈچى قوشۇش';

  @override
  String get adminLiveTvRefreshGuide =>
      'پروگرامما يېتەكچىسى مەلۇماتلىرىنى يېڭىلاش';

  @override
  String get adminLiveTvMapChannels => 'قاناللارنى ماسلاشتۇرۇش';

  @override
  String get adminLiveTvNoTunerChannels => 'قوبۇللىغۇچ قاناللىرى تېپىلمىدى';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV ھۆججىتىنىڭ يولى ياكى URL ئادرېسى. مۇلازىمېتىر ئۇنى ئوقۇيدۇ ۋە يېڭىلانمىلارنى تەكشۈرىدۇ. ھۆججەتنى قۇرۇش ۋە يېڭىلاشقا سىز مەسئۇل بولىسىز.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url دا ھېسابات قۇرۇڭ';
  }

  @override
  String get adminLiveTvSdSignIn => 'كىرىش';

  @override
  String get adminLiveTvSdLineup => 'قانال تىزىملىكى';

  @override
  String get adminLiveTvSdSelectLineup =>
      'بىر قانال تىزىملىكى تاللاڭ. ئەگەر ھېچقايسىسى كۆرسىتىلمىسە، ئىشلەتكۈچى نامىڭىز، پارولىڭىز ۋە پوچتا نومۇرىڭىزنى تەكشۈرۈڭ.';

  @override
  String get adminLiveTvGuideDays =>
      'چۈشۈرۈلىدىغان پروگرامما يېتەكچىسى مەلۇماتلىرىنىڭ كۈن سانى';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'كۈن سانى كۆپ بولسا تېخىمۇ ئالدىن پىلانلاپ، تېخىمۇ كۆپ پروگرامما كۆرەلەيسىز، ئەمما چۈشۈرۈشكە ئۇزۇنراق ۋاقىت كېتىدۇ. «ئاپتوماتىك» تاللانمىسى قانال سانىغا قاراپ بىر قىممەت تاللايدۇ.';

  @override
  String get adminLiveTvRecordingPath => 'سۈكۈتتىكى خاتىرىلەش يولى';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'خاتىرىلەنگەن پروگراممىلار ساقلىنىدىغان ئورۇن. قۇرۇق قويۇلسا، مۇلازىمېتىرنىڭ پروگرامما سانلىق مەلۇمات قىسقۇچى ئىشلىتىلىدۇ.';

  @override
  String get adminLiveTvStartWhenPossible => 'مۇمكىن بولسا باشلاش';

  @override
  String get adminLiveTvStopWhenPossible => 'مۇمكىن بولسا توختىتىش';

  @override
  String get adminLiveTvMinutesBefore => 'مىنۇت بۇرۇن';

  @override
  String get adminLiveTvMinutesAfter => 'مىنۇت كېيىن';

  @override
  String get adminLiveTvSectionGuide => 'پروگرامما يېتەكچىسى مەلۇماتلىرى';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'سۈكۈتتىكى خاتىرىلەش تەڭشەكلىرى';

  @override
  String get adminLiveTvSectionMetadata => 'خاتىرىلەش مېتا مەلۇماتلىرى';

  @override
  String adminUserLastActivity(String time) {
    return 'ئاخىرقى پائالىيەت $time';
  }

  @override
  String get adminCurrentPassword => 'نۆۋەتتىكى پارول';

  @override
  String get adminChannelAccess => 'قانال زىيارىتى';

  @override
  String get adminDeviceAccess => 'ئۈسكۈنە زىيارىتى';

  @override
  String get adminDeleteFromAllLibraries => 'بارلىق كۈتۈپخانىلار';

  @override
  String get adminUserDisabledBanner =>
      'بۇ ئىشلەتكۈچى چەكلەنگەن. ئۇنىڭ قايتا كىرىشىگە يول قويۇش ئۈچۈن، «ئىجازەتلەر» ئاستىدىكى «چەكلەنگەن» نى تاقاڭ.';

  @override
  String get adminNewPasswordEmpty => 'يېڭى پارول قۇرۇق بولسا بولمايدۇ';

  @override
  String get adminScheduleStartBeforeEnd =>
      'باشلىنىش ۋاقتى ئاخىرلىشىش ۋاقتىدىن بۇرۇن بولۇشى كېرەك';

  @override
  String get adminDashboardAlerts => 'ئاگاھلاندۇرۇشلار';

  @override
  String get adminSessionGoHome => 'باش بەتكە بېرىش';

  @override
  String get adminPlayMethodRemux => 'Remux قىلىنىۋاتىدۇ';

  @override
  String get adminPlayMethodDirectStream => 'بىۋاسىتە ئېقىم قىلىنىۋاتىدۇ';

  @override
  String get adminPlayMethodDirectPlay => 'بىۋاسىتە قويۇلۇۋاتىدۇ';

  @override
  String get adminLogLevelTrace => 'ئىزلاش';

  @override
  String get adminLogLevelDebug => 'سازلاش';

  @override
  String get adminLogLevelInformation => 'ئۇچۇر';

  @override
  String get adminLogLevelWarning => 'ئاگاھلاندۇرۇش';

  @override
  String get adminLogLevelError => 'خاتالىق';

  @override
  String get adminLogLevelCritical => 'جىددىي';

  @override
  String get adminLogLevelNone => 'يوق';

  @override
  String get adminActivityAllUsers => 'بارلىق ئىشلەتكۈچىلەر';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'ئاخىرقى قېتىم $time ئىجرا بولدى، $duration داۋاملاشتى.';
  }

  @override
  String get adminTaskResultFailed => 'مەغلۇپ بولدى';

  @override
  String get adminTaskResultCancelled => 'بىكار قىلىندى';

  @override
  String get adminTaskResultAborted => 'مۇلازىمېتىر تاقالغاچقا توختىتىلدى';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds سېكۇنت';
  }

  @override
  String get adminDeleteTaskTrigger => 'ۋەزىپە قوزغاتقۇچنى ئۆچۈرۈش';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'بۇ ۋەزىپە قوزغاتقۇچنى راستىنلا ئۆچۈرەمسىز؟';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'ھەر $minutes مىنۇتتا';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'ھەر $hours سائەتتە';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes مىنۇت';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours سائەت';
  }

  @override
  String get adminTimeLimitHours => 'ۋاقىت چەكلىمىسى (سائەت)';

  @override
  String get adminTranscodingDecodingFor =>
      'تۆۋەندىكىلەر ئۈچۈن قاتتىق دېتالدا كود يېشىشنى قوزغىتىش';

  @override
  String get adminTranscodingThreadCountHelp =>
      'كود ئايلاندۇرۇشتا ئىشلىتىلىدىغان ئەڭ كۆپ لىنىيە سانى. لىنىيە ئاز بولسا CPU ئىشلىتىش نىسبىتى تۆۋەنلەيدۇ، ئەمما راۋان قويۇش ئۈچۈن بەك ئاستا بولۇپ قېلىشى مۇمكىن.';

  @override
  String get adminTranscodingThreadMax => 'ئەڭ كۆپ';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg يولى';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'مۇلازىمېتىر ئىجرا قىلىدىغان FFmpeg. ئۇ بۇ يەردە ئەمەس، مۇلازىمېتىردا تەڭشىلىدۇ.';

  @override
  String get adminTranscodingAudioSeek => 'ئاۋاز سۈرۈش ئۇسۇلى';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS ئېقىمىدا سۈرگەندە مۇلازىمېتىرنىڭ ئاۋازنى قانداق بىر تەرەپ قىلىشى.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'كۆچۈرۈلگەن ئاۋازنى كېسىش';

  @override
  String get adminTranscodingTranscodeAudio => 'ئاۋازنى كود ئايلاندۇرۇش';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ئاۋازلىق كىتابنى داۋاملاشتۇرۇشنىڭ ئەڭ قىسقا ۋاقتى (مىنۇت)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'بۇ ۋاقىتتىن بۇرۇن توختىتىلغان ئاۋازلىق كىتابلار قويۇلمىغان دەپ ھېسابلىنىدۇ.';

  @override
  String get adminResumeAudiobookRemaining =>
      'ئاۋازلىق كىتابنى داۋاملاشتۇرۇشتىكى قالدۇق مىنۇت';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'قالدۇق ۋاقتى بۇ مىنۇتتىن ئاز بولغاندا توختىتىلغان ئاۋازلىق كىتابلار قويۇلغان دەپ ھېسابلىنىدۇ.';

  @override
  String get adminBrandingSplashSection => 'قوزغىلىش ئېكرانى';

  @override
  String get adminBrandingSectionWebClient => 'تور خېرىدارى';

  @override
  String get adminBrandingSplashSizeHint =>
      'خاس رەسىملەرنىڭ كەڭلىك-ئېگىزلىك نىسبىتى 16x9، ئەڭ كىچىك چوڭلۇقى 1920x1080 بولۇشى كېرەك.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'مۇلازىمېتىر ئادرېسى تەڭشەكلىرى';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS تەڭشەكلىرى';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'يىراقتىن زىيارەت قىلىش تەڭشەكلىرى';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP كېلىشىملىرى';

  @override
  String get adminNetworkingSectionDiscovery => 'توردا بايقاش';

  @override
  String get adminNetworkingSectionFirewall =>
      'مۇداپىئە تېمى ۋە ۋاكالەتچى تەڭشەكلىرى';

  @override
  String get adminNetworkingLocalHttpPort => 'يەرلىك HTTP ئېغىز نومۇرى';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP مۇلازىمېتىرىنىڭ TCP ئېغىز نومۇرى.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS ئېغىزىنى تىڭشاش. بۇنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن ئىناۋەتلىك گۇۋاھنامىمۇ تەڭشىلىشى كېرەك.';

  @override
  String get adminNetworkingLocalHttpsPort => 'يەرلىك HTTPS ئېغىز نومۇرى';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS مۇلازىمېتىرىنىڭ TCP ئېغىز نومۇرى.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'مۇلازىمېتىر URL غا تارماق مۇندەرىجە قوشىدۇ، مەسىلەن https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'يەرلىك تور ئادرېسىغا باغلاش';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP مۇلازىمېتىرىنىڭ يەرلىك IP ئادرېسىنى ئۆزگەرتىدۇ. بارلىق ئادرېسلارغا باغلاش ئۈچۈن بوش قالدۇرۇڭ. ئۆزگەرتكەندىن كېيىن قايتا قوزغىتىش كېرەك.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'تور كەڭلىكى ۋە يىراقتىن زىيارەت چەكلىمىسىدە يەرلىك دەپ قارىلىدىغان تورلارنىڭ IP ئادرېسلىرى ياكى IP/تور ماسكىسى تۈرلىرى. بارلىق RFC1918 ئادرېسلىرىنى يەرلىك دەپ قاراش ئۈچۈن بوش قالدۇرۇڭ.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'بۇ مۇلازىمېتىرنىڭ ئالدىدىكى ۋاكالەتچىلەرنىڭ IP ئادرېسلىرى ياكى خوست ئىسىملىرى. X-Forwarded-For ماۋزۇلىرىنى ئوقۇش ئۈچۈن زۆرۈر. ئۆزگەرتكەندىن كېيىن قايتا قوزغىتىش كېرەك.';

  @override
  String get adminNetworkingCustomCertPath => 'خاس SSL گۇۋاھنامە يولى';

  @override
  String get adminNetworkingCertPathHelp =>
      'خاس دومېندا TLS ئىشلىتىش ئۈچۈن، گۇۋاھنامە ۋە شەخسىي ئاچقۇچ بار PKCS #12 ھۆججىتىنىڭ يولى.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'گۇۋاھنامىڭىز پارول تەلەپ قىلسا كىرگۈزۈڭ.';

  @override
  String get adminNetworkingAllowRemote =>
      'بۇ مۇلازىمېتىرغا يىراقتىن ئۇلىنىشقا رۇخسەت قىلىش';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'ئۆچۈرۈلگەندە، بارلىق يىراقتىن ئۇلىنىشلار چەكلىنىدۇ.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'يىراق تورلارنىڭ IP ئادرېسلىرى ياكى IP/تور ماسكىسى تۈرلىرى. بارلىق يىراق ئادرېسلارغا رۇخسەت قىلىش ئۈچۈن بوش قالدۇرۇڭ.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'يىراق IP ئادرېس سۈزگۈچ ھالىتى';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'يەرلىك HTTP ئېغىزىغا ماسلاشتۇرۇلغان ئاممىۋى ئېغىز.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'يەرلىك HTTPS ئېغىزىغا ماسلاشتۇرۇلغان ئاممىۋى ئېغىز.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'ئاپتوماتىك بايقاشنى قوزغىتىش';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'ئەپلەرنىڭ بۇ مۇلازىمېتىرنى UDP 7359 ئېغىزىدا تېپىشىغا يول قويىدۇ.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'ئىچكى ۋە تاشقى زىيارەت ئۈچۈن ئوخشاش ئېلان قىلىنغان مۇلازىمېتىر URI سىنى ئىشلىتىش';

  @override
  String get adminNetworkingPublishedUri => 'ئېلان قىلىنغان مۇلازىمېتىر URI سى';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'ئىنتېرفېيس ياكى خېرىدار IP ئادرېسىغا ئاساسەن، مۇلازىمېتىر تەمىنلەيدىغان URI نى ئۆزگەرتىدۇ.';

  @override
  String get adminNetworkingInternalUri => 'ئىچكى URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'ئىچكى زىيارەت ئۈچۈن ئېلان قىلىنغان مۇلازىمېتىر URI سى.';

  @override
  String get adminNetworkingExternalUri => 'تاشقى URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'تاشقى زىيارەت ئۈچۈن ئېلان قىلىنغان مۇلازىمېتىر URI سى.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'باشقا ئېلان قىلىنغان URI لار';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'بىر تارماق تور ياكى ئىنتېرفېيس ئۈچۈن URI لار، subnet=URI شەكلىدە يېزىلىدۇ.';

  @override
  String get adminBackupsHelp =>
      'مۇلازىمېتىرىڭىزنىڭ زاپاس كۆچۈرمىلىرىنى قۇرۇڭ ۋە ئەسلىگە كەلتۈرۈڭ. ئۇلار ساندان، مېتا سانلىق مەلۇمات، ئاستى خەت ۋە سۈرۈپ كۆرۈش سۈرەتلىرىنى ئۆز ئىچىگە ئالالايدۇ.';

  @override
  String get adminBackupDisclaimer =>
      'كۈتۈپخانىڭىزنىڭ چوڭ-كىچىكلىكىگە ئاساسەن، زاپاسلاش بىرئاز ۋاقىت ئېلىشى مۇمكىن.';

  @override
  String get adminBackupTasksWarningTitle =>
      'پىلانلانغان ۋەزىپىلەر ئىجرا بولۇۋاتىدۇ';

  @override
  String get adminBackupTasksWarning =>
      'زاپاس نۇسخا قۇرۇشتىن بۇرۇن بۇ ۋەزىپىلەرنى توختىتىڭ ياكى تاماملىنىشىنى ساقلاڭ.';

  @override
  String get adminBackupArchiveNotFound =>
      'مۇلازىمېتىر بۇ زاپاس ئارخىپنى تاپالمىدى.';

  @override
  String get adminRestoreInProgress => 'ئەسلىگە كەلتۈرۈلۈۋاتىدۇ';

  @override
  String get adminRestoreWaitingForServer =>
      'مۇلازىمېتىرنىڭ قايتا قوزغىلىشى ساقلىنىۋاتىدۇ.';

  @override
  String get adminRestoreSucceeded => 'ئەسلىگە كەلتۈرۈش تاماملاندى';

  @override
  String get adminLogWatch => 'كۆرۈش';

  @override
  String get adminLogStopWatching => 'كۆزىتىشنى توختىتىش';

  @override
  String get adminPluginInstallConfirmTitle =>
      'قىستۇرما ئورنىتىشنى جەزملەشتۈرۈش';

  @override
  String get adminPluginInstallDisclaimer =>
      'ئۈچىنچى تەرەپ قىستۇرمىسىنى ئورنىتىشنىڭ خەتىرى بار. ئۇنىڭدا مۇقىمسىز ياكى زىيانلىق كود بولۇشى، شۇنداقلا خالىغان ۋاقىتتا ئۆزگىرىشى مۇمكىن. پەقەت ئۆزىڭىز ئىشىنىدىغان ئاپتورلارنىڭ قىستۇرمىلىرىنىلا ئورنىتىڭ ۋە ئۇلارنىڭ تاشقى مۇلازىمەتلەرنى سۈرۈشتۈرۈش، كۈتۈپخانا سىكانېرلاشنى ئاستىلىتىش ياكى ئارقا سۇپا ۋەزىپىلىرىنى قوشۇش قاتارلىق ئىشلارنى قىلالايدىغانلىقىدىن خەۋەردار بولۇڭ.';

  @override
  String get adminGroupOverview => 'ئومۇمىي چۈشەنچە';

  @override
  String get adminGroupLibrary => 'مېدىيا ئامبىرى';

  @override
  String get adminGroupPlayback => 'قويۇش';

  @override
  String get adminGroupPeople => 'كىشىلەر';

  @override
  String get adminGroupSystem => 'سىستېما';

  @override
  String get adminAreasLabel => 'باشقۇرۇش بۆلۈملىرى';

  @override
  String get adminPagesLabel => 'بەتلەر';

  @override
  String get adminPageDescDashboard =>
      'مۇلازىمېتىر ھالىتى، سېسسىيەلەر ۋە يېقىنقى پائالىيەتلەر';

  @override
  String get adminPageDescAnalytics =>
      'كۈتۈپخانا چوڭلۇقلىرى، كودېكلار ۋە فورماتلار';

  @override
  String get adminPageDescActivity => 'مۇلازىمېتىردا يۈز بەرگەن بارلىق ۋەقەلەر';

  @override
  String get adminPageDescTasks =>
      'سىكانېرلاش، تازىلاش ۋە ئۇلارنىڭ قوزغاتقۇچلىرى';

  @override
  String get adminPageDescLibraries =>
      'قىسقۇچلار، سىكانېرلىغۇچلار ۋە مېتا سانلىق مەلۇمات ئالغۇچلار';

  @override
  String get adminPageDescDisplay =>
      'كۈتۈپخانىلارنىڭ ئىشلەتكۈچىلەرگە قانداق كۆرۈنۈشى';

  @override
  String get adminPageDescMetadata => 'سۈكۈتتىكى تىل، دۆلەت ۋە رەسىملەر';

  @override
  String get adminPageDescNfo => 'Kodi NFO ئوقۇش ۋە ساقلاش';

  @override
  String get adminPageDescLiveTv =>
      'قوبۇللىغۇچلار، پروگرامما يېتەكچىسى سانلىق مەلۇماتى ۋە خاتىرىلەنگەنلەر';

  @override
  String get adminPageDescTranscoding =>
      'قاتتىق دېتال تېزلىتىش، كودلىغۇچلار، رەڭ تۈسىنى ماسلاشتۇرۇش';

  @override
  String get adminPageDescResume =>
      'تۈرلەرنىڭ قاچان باشلانغان ياكى قويۇلغان دەپ ھېسابلىنىشى';

  @override
  String get adminPageDescStreaming => 'يىراقتىن زىيارەت بىت سۈرئىتى چەكلىمىسى';

  @override
  String get adminPageDescTrickplay => 'سۈرۈپ كۆرۈش كىچىك سۈرەتلىرى';

  @override
  String get adminPageDescUsers =>
      'ھېساباتلار، زىيارەت ۋە ئاتا-ئانىلار نازارىتى';

  @override
  String get adminPageDescDevices => 'كىرگەن ئۈسكۈنىلەر ۋە ئۇلارنىڭ ئىسىملىرى';

  @override
  String get adminPageDescApiKeys => 'ئەپ ۋە سكرىپتلار ئۈچۈن ئاچقۇچلار';

  @override
  String get adminPageDescSettings => 'مۇلازىمېتىر نامى، تىل، يوللار، ئىقتىدار';

  @override
  String get adminPageDescBranding => 'كىرىش ئۇچۇرى، خاس CSS، قوزغىلىش ئېكرانى';

  @override
  String get adminPageDescNetworking =>
      'ئېغىزلار، HTTPS، LAN ۋە يىراقتىن زىيارەت';

  @override
  String get adminPageDescPlugins => 'ئورنىتىلغان قىستۇرمىلار ۋە كاتالوگ';

  @override
  String get adminPageDescRepositories => 'قىستۇرمىلارنىڭ مەنبەسى';

  @override
  String get adminPageDescBackups =>
      'مۇلازىمېتىر زاپاس نۇسخىلىرىنى قۇرۇش ۋە ئەسلىگە كەلتۈرۈش';

  @override
  String get adminPageDescLogs => 'مۇلازىمېتىر خاتىرە ھۆججەتلىرى';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count تەڭشەكتىن ئىزدەش';
  }

  @override
  String get adminSearchNoResults => 'ماس كېلىدىغان تەڭشەك يوق';

  @override
  String get adminSearchClear => 'ئىزدەشنى تازىلاش';

  @override
  String get adminUnsavedChanges => 'ساقلانمىغان ئۆزگىرىشلەر';

  @override
  String get adminDiscard => 'ۋاز كېچىش';

  @override
  String get adminLeaveTitle => 'ساقلانمىغان ئۆزگىرىشلەردىن ۋاز كېچەمسىز؟';

  @override
  String get adminLeaveMessage => 'بۇ بەتتىكى ئۆزگىرىشلەر تېخى ساقلانمىدى.';

  @override
  String get adminKeepEditing => 'تەھرىرلەشنى داۋاملاشتۇرۇش';

  @override
  String get adminDashboardLoadFailed => 'باشقۇرۇش تاختىسىنى يۈكلىيەلمىدى';

  @override
  String get adminMediaOverview => 'مېدىيا ئومۇمىي كۆرۈنۈشى';

  @override
  String get adminMediaTotalsError =>
      'مۇلازىمېتىر مېدىيا ئومۇمىي مىقدارىنى يۈكلىيەلمىدى.';

  @override
  String get adminMediaOverviewSubtitle =>
      'بۇ مۇلازىمېتىردا قانچىلىك مەزمۇن بارلىقىنى تېز ئوقۇڭ.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'يېڭىلانمىسى بار قىستۇرمىلار: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'قايتا قوزغىتىش كېرەك قىستۇرمىلار: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'مەغلۇپ بولغان پىلانلىق ۋەزىپىلەر: $count';
  }

  @override
  String get analyticsMediaDistribution => 'مېدىيا تەقسىماتى';

  @override
  String get analyticsVideoCodecs => 'سىن كودېكلىرى';

  @override
  String get analyticsAudioCodecs => 'ئاۋاز كودېكلىرى';

  @override
  String get analyticsContainers => 'كونتېينېر';

  @override
  String get analyticsTopGenres => 'ئالدىنقى ژانىرلار';

  @override
  String get analyticsReleaseYears => 'يىللارنى قويۇپ بېرىش';

  @override
  String get analyticsContentRatings => 'مەزمۇن دەرىجىسى';

  @override
  String get analyticsRuntimeBuckets => 'ئۇزۇنلۇق ئارىلىقلىرى';

  @override
  String get analyticsFileFormats => 'ھۆججەت فورماتى';

  @override
  String get analyticsNoData => 'سانلىق مەلۇمات يوق.';

  @override
  String get adminServerInfo => 'مۇلازىمېتىر ئۇچۇرى';

  @override
  String get adminRestartPending => 'ساقلىنىۋاتىدۇ';

  @override
  String get adminServerPaths => 'مۇلازىمېتىر يوللىرى';

  @override
  String get adminServerActions => 'مۇلازىمېتىر ھەرىكىتى';

  @override
  String get adminRestartServer => 'مۇلازىمېتىرنى قايتا قوزغىتىڭ';

  @override
  String get adminShutdownServer => 'مۇلازىمېتىرنى تاقاش';

  @override
  String get adminLibraryScanStarted => 'كۈتۈپخانىنى تەكشۈرۈش باشلاندى';

  @override
  String errorGeneric(String error) {
    return 'خاتالىق: $error';
  }

  @override
  String get adminServerRebootInProgress => 'مۇلازىمېتىر قايتا قوزغىتىلىۋاتىدۇ';

  @override
  String get adminServerRebootMessage =>
      'مۇلازىمېتىرنى قايتا قوزغىتىش باسقۇچىدا ، Moonfin نى قايتا قوزغىتىڭ';

  @override
  String get adminActiveSessions => 'ئاكتىپ يىغىن';

  @override
  String get adminSessionsLoadFailed => 'ئولتۇرۇشنى يۈكلىيەلمىدى';

  @override
  String get adminNoActiveSessions => 'ئاكتىپ يىغىن يوق';

  @override
  String get adminRecentActivity => 'يېقىنقى پائالىيەت';

  @override
  String get adminNoRecentActivity => 'يېقىنقى پائالىيەت يوق';

  @override
  String adminCommandFailed(String error) {
    return 'بۇيرۇق مەغلۇپ بولدى: $error';
  }

  @override
  String get adminSendMessage => 'ئۇچۇر ئەۋەتىش';

  @override
  String get adminMessageTextHint => 'ئۇچۇر تېكىستى';

  @override
  String get adminSetVolume => 'ھەجىمىنى تەڭشەش';

  @override
  String get sessionPrev => 'ئالدىنقى';

  @override
  String get sessionRewind => 'مۇكاپاتلاش';

  @override
  String get sessionForward => 'ئالغا سۈرۈش';

  @override
  String get sessionNext => 'كېيىنكى';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'ئاۋاز +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'ھازىر ئويناۋاتىدۇ';

  @override
  String get volume => 'ئاۋاز مىقدارى';

  @override
  String get actions => 'ھەرىكەتلەر';

  @override
  String get videoCodec => 'سىن كودېكى';

  @override
  String get audioCodec => 'ئاۋاز كودېكى';

  @override
  String get hwAccel => 'قاتتىق دېتال تېزلىتىش';

  @override
  String get completion => 'تامام';

  @override
  String get adminClearDates => 'چېسلانى ئېنىقلاش';

  @override
  String get adminActivitySeverityAll => 'بارلىق دەرىجىلەر';

  @override
  String get adminActivityDateRange => 'چېسلا دائىرىسى';

  @override
  String adminActivityLoadFailed(String error) {
    return 'پائالىيەت خاتىرىسى يۈكلىنەلمىدى: $error';
  }

  @override
  String get adminNoActivityEntries => 'ھېچقانداق پائالىيەت تۈرى يوق';

  @override
  String get adminEditDeviceName => 'ئۈسكۈنىنىڭ نامىنى تەھرىرلەش';

  @override
  String get adminCustomName => 'ئىختىيارى ئىسىم';

  @override
  String get adminDeviceNameUpdated => 'ئۈسكۈنىنىڭ ئىسمى يېڭىلاندى';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ئۈسكۈنىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminDeleteDevice => 'ئۈسكۈنىنى ئۆچۈرۈڭ';

  @override
  String get adminDeviceDeleted => 'ئۈسكۈنى ئۆچۈرۈلدى';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ئۈسكۈنىنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '«$name» ئۈسكۈنىسى چىقىرىۋېتىلسۇنمۇ؟ ئىشلەتكۈچى بۇ ئۈسكۈنىدە قايتا كىرىشى كېرەك بولىدۇ.';
  }

  @override
  String get adminDeleteAllDevices => 'بارلىق ئۈسكۈنىلەرنى ئۆچۈرۈش';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count ئۈسكۈنە چىقىرىۋېتىلسۇنمۇ؟ مۇناسىۋەتلىك ئىشلەتكۈچىلەر قايتا كىرىشى كېرەك بولىدۇ. نۆۋەتتىكى ئۈسكۈنىڭىزگە تەسىر يەتمەيدۇ.';
  }

  @override
  String get adminDevicesDeletedAll => 'ئۈسكۈنىلەر چىقىرىۋېتىلدى';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'بىر قىسىم ئۈسكۈنىلەر چىقىرىۋېتىلدى؛ $count ئۈسكۈنىنى چىقىرىۋەتكىلى بولمىدى.';
  }

  @override
  String get adminDevicesLoadFailed => 'ئۈسكۈنىلەرنى يۈكلىيەلمىدى';

  @override
  String get adminSearchDevices => 'ئىزدەش ئۈسكۈنىلىرى';

  @override
  String get adminThisDevice => 'بۇ ئۈسكۈنە';

  @override
  String get adminEditName => 'ئىسىمنى تەھرىرلەش';

  @override
  String get adminLibrariesLoadFailed => 'كۈتۈپخانىلارنى يۈكلىيەلمىدى';

  @override
  String get adminNoLibraries => 'كۈتۈپخانىلار سەپلەنمىدى';

  @override
  String get adminScanAllLibraries => 'بارلىق كۈتۈپخانىلارنى سايىلەڭ';

  @override
  String get adminAddLibrary => 'كۈتۈپخانىنى قوشۇڭ';

  @override
  String adminScanFailed(String error) {
    return 'سايىلەشنى باشلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRenameLibrary => 'كۈتۈپخانىنىڭ نامىنى ئۆزگەرتىڭ';

  @override
  String get adminNewName => 'يېڭى ئىسىم';

  @override
  String adminLibraryRenamed(String name) {
    return 'ئامبار ئىسمى «$name» غا ئۆزگەرتىلدى';
  }

  @override
  String adminRenameFailed(String error) {
    return 'ئىسىم ئۆزگەرتىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminDeleteLibrary => 'كۈتۈپخانىنى ئۆچۈرۈڭ';

  @override
  String adminLibraryDeleted(String name) {
    return '«$name» ئامبىرى ئۆچۈرۈلدى';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'ئامبارنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'يول قوشۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRemovePath => 'يولنى ئۆچۈرۈڭ';

  @override
  String adminRemovePathConfirm(String path) {
    return '«$path» بۇ ئامباردىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'يولنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'كۈتۈپخانىنى يۈكلىيەلمىدى';

  @override
  String get adminNoMediaPaths => 'ھېچقانداق مېدىيا يولى سەپلەنمىدى';

  @override
  String get adminAddPath => 'يول قوشۇڭ';

  @override
  String get adminBrowseFilesystem => 'مۇلازىمېتىر ھۆججەت سىستېمىسىنى كۆرۈڭ:';

  @override
  String get adminPreferredMetadataLanguage =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات تىلى';

  @override
  String get adminMetadataLanguageHint => 'مەسىلەن en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata دۆلەت كودى';

  @override
  String get adminMetadataCountryHint => 'مەسىلەن US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'يوللار';

  @override
  String get adminLibraryTabOptions => 'تاللانمىلار';

  @override
  String get adminLibraryTabDownloaders => 'چۈشۈرگۈچلەر';

  @override
  String get adminLibMetadataSavers => 'مېتا ئۇچۇر ساقلىغۇچلار';

  @override
  String get adminLibSubtitleDownloaders => 'ئېكران خېتى چۈشۈرگۈچلەر';

  @override
  String get adminLibLyricDownloaders => 'ناخشا تېكىستى چۈشۈرگۈچلەر';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'مېتا ئۇچۇر چۈشۈرگۈچلەر: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'رەسىم ئالغۇچلار: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'بۇ مۇلازىمېتىر بۇ ئامبار تىپى ئۈچۈن چۈشۈرگۈچ تەمىنلىمەيدۇ.';

  @override
  String get adminLibrarySectionGeneral => 'ئادەتتىكى';

  @override
  String get adminLibrarySectionMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminLibrarySectionEmbedded => 'سىڭدۈرۈلگەن ئۇچۇر';

  @override
  String get adminLibrarySectionSubtitles => 'ئېكران خېتى';

  @override
  String get adminLibrarySectionImages => 'رەسىملەر';

  @override
  String get adminLibrarySectionSeries => 'تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get adminLibrarySectionMusic => 'مۇزىكا';

  @override
  String get adminLibrarySectionMovies => 'كىنولار';

  @override
  String get adminLibRealtimeMonitor => 'دەل ۋاقىتلىق كۆزىتىشنى قوزغىتىش';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ھۆججەت ئۆزگىرىشلىرىنى بايقاپ ئۆزلۈكىدىن بىر تەرەپ قىلىدۇ.';

  @override
  String get adminLibEnablePhotos => 'سۈرەتلەرنى كۆرسىتىش';

  @override
  String get adminLibSaveLocalMetadata =>
      'بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibRefreshInterval => 'مېتا ئۇچۇرنى ئاپتوماتىك يېڭىلاش';

  @override
  String get adminLibRefreshNever => 'ھەرگىز';

  @override
  String get adminLibDefault => 'سۈكۈتتىكى';

  @override
  String get adminLibDisplayTitle => 'كۆرسىتىش';

  @override
  String get adminLibDisplaySection => 'ئامبار كۆرسىتىلىشى';

  @override
  String get adminLibFolderView =>
      'ئاددىي مېدىيا قىسقۇچلىرىنى كۆرسىتىدىغان قىسقۇچ كۆرۈنۈشىنى كۆرسىتىش';

  @override
  String get adminLibSpecialsInSeasons =>
      'ئالاھىدە بۆلۈملەرنى تارقىتىلغان پەسىللىرى ئىچىدە كۆرسىتىش';

  @override
  String get adminLibGroupMovies => 'كىنولارنى توپلاملارغا گۇرۇپپىلاش';

  @override
  String get adminLibGroupShows => 'تىياتىرلارنى توپلاملارغا گۇرۇپپىلاش';

  @override
  String get adminLibExternalSuggestions =>
      'تەۋسىيەلەردە سىرتقى مەزمۇنلارنى كۆرسىتىش';

  @override
  String get adminLibDateAddedSection => 'قوشۇلغان چېسلا ھەرىكىتى';

  @override
  String get adminLibDateAddedLabel => 'قوشۇلغان چېسلا مەنبەسى';

  @override
  String get adminLibDateAddedImport => 'ئامبارغا سايىلانغان چېسلا';

  @override
  String get adminLibDateAddedFile => 'ھۆججەت قۇرۇلغان چېسلا';

  @override
  String get adminLibMetadataTitle => 'مېتا ئۇچۇر ۋە رەسىملەر';

  @override
  String get adminLibMetadataLangSection => 'ئالدىن تاللانغان مېتا ئۇچۇر تىلى';

  @override
  String get adminLibChaptersSection => 'بابلار';

  @override
  String get adminLibDummyChapterDuration => 'ساختا باب ئۇزۇنلۇقى (سېكۇنت)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'بابى يوق مېدىيا ئۈچۈن ھاسىللىنىدىغان بابلارنىڭ ئۇزۇنلۇقى. تاقاش ئۈچۈن 0 قىلىڭ.';

  @override
  String get adminLibChapterImageResolution => 'باب رەسىمى ئېنىقلىقى';

  @override
  String get adminLibNfoTitle => 'NFO تەڭشەكلىرى';

  @override
  String get adminLibNfoHelp =>
      'NFO مېتا ئۇچۇرى Kodi ۋە شۇنىڭغا ئوخشاش خېرىدارلار بىلەن ماس كېلىدۇ. تەڭشەكلەر NFO مېتا ئۇچۇرى ساقلايدىغان بارلىق ئامبارلارغا قوللىنىلىدۇ.';

  @override
  String get adminLibKodiUser =>
      'NFO ھۆججەتلىرىدە كۆرۈش سانلىق مەلۇماتى ساقلىنىدىغان ئىشلەتكۈچى';

  @override
  String get adminLibSaveImagePaths =>
      'رەسىم يوللىرىنى NFO ھۆججەتلىرى ئىچىگە ساقلاش';

  @override
  String get adminLibPathSubstitution =>
      'NFO رەسىم يوللىرى ئۈچۈن يول ئالماشتۇرۇشنى قوزغىتىش';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart رەسىملىرىنى extrathumbs قىسقۇچىغا كۆچۈرۈش';

  @override
  String get adminLibNone => 'يوق';

  @override
  String adminLibRefreshDays(int days) {
    return '$days كۈن';
  }

  @override
  String get adminLibEmbeddedTitles => 'سىڭدۈرۈلگەن ماۋزۇلارنى ئىشلىتىش';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'قوشۇمچىلار ئۈچۈن سىڭدۈرۈلگەن ماۋزۇلارنى ئىشلىتىش';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'سىڭدۈرۈلگەن بۆلۈم ئۇچۇرىنى ئىشلىتىش';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'سىڭدۈرۈلگەن ئېكران خېتىگە يول قويۇش';

  @override
  String get adminLibEmbeddedAllowAll => 'ھەممىسىگە يول قويۇش';

  @override
  String get adminLibEmbeddedAllowText => 'پەقەت تېكىست';

  @override
  String get adminLibEmbeddedAllowImage => 'پەقەت رەسىم';

  @override
  String get adminLibEmbeddedAllowNone => 'يوق';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'سىڭدۈرۈلگەن ئېكران خېتى بولسا چۈشۈرۈشتىن ئاتلاش';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ئاۋاز يولى چۈشۈرۈش تىلىغا ماس كەلسە چۈشۈرۈشتىن ئاتلاش';

  @override
  String get adminLibRequirePerfectMatch =>
      'ئېكران خېتىنىڭ پۈتۈنلەي ماس كېلىشىنى تەلەپ قىلىش';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'ئېكران خېتىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibChapterImageExtraction => 'باب رەسىملىرىنى ئاجرىتىش';

  @override
  String get adminLibChapterImagesDuringScan =>
      'ئامبار سايىلەش جەريانىدا باب رەسىملىرىنى ئاجرىتىش';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay رەسىم ئاجرىتىشنى قوزغىتىش';

  @override
  String get adminLibTrickplayDuringScan =>
      'ئامبار سايىلەش جەريانىدا trickplay رەسىملىرىنى ئاجرىتىش';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'كۆپ قىسقۇچقا تارقالغان تىياتىرلارنى ئاپتوماتىك بىرلەشتۈرۈش';

  @override
  String get adminLibSeasonZeroName => 'نۆل-پەسىل كۆرسىتىلىش ئىسمى';

  @override
  String get adminLibLufsScan => 'ئاۋاز نورمىلاش ئۈچۈن LUFS سايىلەشنى قوزغىتىش';

  @override
  String get adminLibPreferNonstandardArtist =>
      'ئۆلچەمدىن باشقا سەنئەتكار بەلگىسىنى ئالدىن تاللاش';

  @override
  String get adminLibAutoAddToCollection =>
      'كىنولارنى توپلاملارغا ئاپتوماتىك قوشۇش';

  @override
  String get adminLibraryNameRequired => 'كۈتۈپخانىنىڭ ئىسمى تەلەپ قىلىنىدۇ';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'ئامبار قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLibraryName => 'كۈتۈپخانىنىڭ ئىسمى';

  @override
  String get adminSelectedPaths => 'تاللانغان يوللار:';

  @override
  String get adminCreateLibrary => 'كۈتۈپخانا قۇرۇش';

  @override
  String get paths => 'يول:';

  @override
  String get adminDisableUser => 'ئىشلەتكۈچىنى چەكلەش';

  @override
  String get adminEnableUser => 'ئىشلەتكۈچىنى قوزغىتىش';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name چەكلەنسۇنمۇ؟ ئۇ كىرەلمەيدىغان بولىدۇ.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name قوزغىتىلسۇنمۇ؟ ئۇ قايتا كىرەلەيدىغان بولىدۇ.';
  }

  @override
  String adminUserDisabled(String name) {
    return '«$name» ئىشلەتكۈچى چەكلەندى';
  }

  @override
  String adminUserEnabled(String name) {
    return '«$name» ئىشلەتكۈچى قوزغىتىلدى';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ئىشلەتكۈچى تۈزۈمىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUsersLoadFailed => 'ئىشلەتكۈچىنى يۈكلىيەلمىدى';

  @override
  String get adminSearchUsers => 'ئىشلەتكۈچىنى ئىزدە';

  @override
  String get adminEditUser => 'ئىشلەتكۈچىنى تەھرىرلەش';

  @override
  String get adminAddUser => 'ئىشلەتكۈچى قوشۇڭ';

  @override
  String adminUserCreateFailed(String error) {
    return 'ئىشلەتكۈچى قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminCreateUser => 'ئىشلەتكۈچى قۇرۇش';

  @override
  String get adminPasswordOptional => 'پارول (ئىختىيارى)';

  @override
  String get adminUsernameRequired => 'ئىشلەتكۈچى ئىسمى قۇرۇق بولمايدۇ';

  @override
  String adminSaveFailed(String error) {
    return 'ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminPasswordsMismatch => 'پارول ماس كەلمەيدۇ';

  @override
  String adminFailed(String error) {
    return 'مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUserLoadFailed => 'ئىشلەتكۈچىنى يۈكلىيەلمىدى';

  @override
  String get adminDeleteUser => 'ئىشلەتكۈچىنى ئۆچۈرۈڭ';

  @override
  String get admin => 'باشقۇرغۇچى';

  @override
  String get adminFullAccessWarning =>
      'باشقۇرغۇچى مۇلازىمېتىرنى تولۇق زىيارەت قىلالايدۇ. ئېھتىيات بىلەن بېرىڭ.';

  @override
  String get administrator => 'باشقۇرغۇچى';

  @override
  String get adminHiddenUser => 'يوشۇرۇن ئىشلەتكۈچى';

  @override
  String get adminAllowMediaPlayback => 'مېدىيا قويۇشقا يول قويۇڭ';

  @override
  String get adminAllowAudioTranscoding => 'ئاۋازنىڭ كودلىنىشىغا يول قويۇڭ';

  @override
  String get adminAllowVideoTranscoding => 'سىننىڭ يۆتكىلىشىگە يول قويۇڭ';

  @override
  String get adminAllowRemuxing => 'قايتا ئىشلەشكە يول قويۇڭ';

  @override
  String get adminForceRemoteTranscoding =>
      'يىراق مۇساپىلىك مەنبەدىن ھالقىشنى زورلاش';

  @override
  String get adminAllowContentDownloading => 'مەزمۇن چۈشۈرۈشكە يول قويۇڭ';

  @override
  String get adminAllowPublicSharing => 'ئاممىۋى ئورتاقلىشىشقا يول قويۇڭ';

  @override
  String get adminAllowRemoteControl =>
      'باشقا ئىشلەتكۈچىلەرنىڭ يىراقتىن كونترول قىلىشىغا يول قويۇڭ';

  @override
  String get adminAllowSharedDeviceControl =>
      'ئورتاق ئۈسكۈنىنى كونترول قىلىشقا يول قويۇڭ';

  @override
  String get adminAllowRemoteAccess => 'يىراقتىن زىيارەت قىلىشقا يول قويۇڭ';

  @override
  String get adminLeaveEmptyNoLimit => 'چەكسىز بوش قويۇڭ';

  @override
  String get adminMaxActiveSessions => 'ئاكتىپ يىغىنلار';

  @override
  String get adminAllowLiveTvAccess => 'Live TV زىيارەت قىلىشىغا يول قويۇڭ';

  @override
  String get adminAllowLiveTvManagement =>
      'نەق مەيدان تېلېۋىزىيە باشقۇرۇشىغا يول قويۇڭ';

  @override
  String get adminAllowCollectionManagement => 'يىغىپ باشقۇرۇشقا يول قويۇڭ';

  @override
  String get adminAllowSubtitleManagement => 'تېما باشقۇرۇشقا يول قويۇڭ';

  @override
  String get adminAllowLyricManagement => 'لىرىك باشقۇرۇشقا يول قويۇڭ';

  @override
  String get adminEnableAllLibraryAccess =>
      'بارلىق كۈتۈپخانىلارنى زىيارەت قىلالايسىز';

  @override
  String get adminChangePassword => 'پارولنى ئۆزگەرتىش';

  @override
  String get adminNewPassword => 'يېڭى پارول';

  @override
  String get adminConfirmPassword => 'پارولنى جەزملەشتۈرۈڭ';

  @override
  String get adminSetPassword => 'پارول بەلگىلەڭ';

  @override
  String get adminResetPassword => 'پارولنى ئەسلىگە كەلتۈرۈش';

  @override
  String get adminPasswordReset => 'پارولنى ئەسلىگە كەلتۈرۈش';

  @override
  String get adminPasswordUpdated => 'پارول يېڭىلاندى';

  @override
  String get adminUserSettings => 'ئىشلەتكۈچى تەڭشەكلىرى';

  @override
  String get adminLibraryAccess => 'كۈتۈپخانىغا كىرىش';

  @override
  String get adminEnableAllDevices => 'بارلىق ئۈسكۈنىلەرنى زىيارەت قىلالايسىز';

  @override
  String get adminEnableAllChannels => 'بارلىق قاناللارنى زىيارەت قىلىڭ';

  @override
  String get adminParentalControl => 'ئاتا-ئانا كونتروللۇقى';

  @override
  String get adminMaxParentalRating =>
      'يول قويۇلىدىغان ئەڭ يۇقىرى ياش چەكلىمىسى';

  @override
  String get adminMaxParentalRatingHint =>
      'بۇنىڭدىن يۇقىرى باھالانغان مەزمۇنلار بۇ ئىشلەتكۈچىدىن يوشۇرۇلىدۇ.';

  @override
  String get adminParentalRatingNone => 'يوق';

  @override
  String get adminBlockUnratedItems =>
      'باھا ئۇچۇرى يوق ياكى تونۇلمايدىغان تۈرلەرنى چەكلەش';

  @override
  String get adminUnratedBook => 'كىتابلار';

  @override
  String get adminUnratedChannelContent => 'قاناللار';

  @override
  String get adminUnratedLiveTvChannel => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get adminUnratedMovie => 'كىنولار';

  @override
  String get adminUnratedMusic => 'مۇزىكا';

  @override
  String get adminUnratedTrailer => 'ئالدىن كۆرۈنۈشلەر';

  @override
  String get adminUnratedSeries => 'تىياتىرلار';

  @override
  String get adminAccessSchedules => 'زىيارەت ۋاقىت جەدۋەللىرى';

  @override
  String get adminAccessSchedulesHint =>
      'پەقەت تۆۋەندىكى بەلگىلەنگەن ۋاقىتلاردىلا زىيارەتكە يول قويىدۇ. جەدۋەل بەلگىلەنمىسە پۈتۈن كۈن زىيارەتكە يول قويۇلىدۇ.';

  @override
  String get adminAddSchedule => 'جەدۋەل قوشۇش';

  @override
  String get adminScheduleDay => 'كۈن';

  @override
  String get adminScheduleStart => 'باشلىنىش';

  @override
  String get adminScheduleEnd => 'ئاخىرلىشىش';

  @override
  String get adminDayEveryday => 'ھەر كۈنى';

  @override
  String get adminDayWeekday => 'خىزمەت كۈنلىرى';

  @override
  String get adminDayWeekend => 'ھەپتە ئاخىرى';

  @override
  String get adminDaySunday => 'يەكشەنبە';

  @override
  String get adminDayMonday => 'دۈشەنبە';

  @override
  String get adminDayTuesday => 'سەيشەنبە';

  @override
  String get adminDayWednesday => 'چارشەنبە';

  @override
  String get adminDayThursday => 'پەيشەنبە';

  @override
  String get adminDayFriday => 'جۈمە';

  @override
  String get adminDaySaturday => 'شەنبە';

  @override
  String get adminAllowedTags => 'يول قويۇلغان بەلگىلەر';

  @override
  String get adminAllowedTagsHint =>
      'پەقەت بۇ بەلگىلەر بار مەزمۇنلارلا كۆرسىتىلىدۇ. ھەممىسىگە يول قويۇش ئۈچۈن قۇرۇق قويۇڭ.';

  @override
  String get adminBlockedTags => 'چەكلەنگەن بەلگىلەر';

  @override
  String get adminBlockedTagsHint =>
      'بۇ بەلگىلەر بار مەزمۇنلار بۇ ئىشلەتكۈچىدىن يوشۇرۇلىدۇ.';

  @override
  String get adminAddTag => 'بەلگە قوشۇش';

  @override
  String get adminAuthProvider => 'كىملىك دەلىللەش تەمىنلىگۈچى';

  @override
  String get adminPasswordResetProvider => 'پارول ئەسلىگە قايتۇرۇش تەمىنلىگۈچى';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'قۇلۇپلىنىشتىن بۇرۇنقى ئەڭ كۆپ مەغلۇپ كىرىش سىنىقى';

  @override
  String get adminLoginAttemptsHint =>
      'سۈكۈتتىكى ئۈچۈن 0، قۇلۇپلاشنى تاقاش ئۈچۈن -1 قىلىڭ.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay زىيارىتى';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'گۇرۇپپا قۇرۇش ۋە قوشۇلۇشقا يول قويۇش';

  @override
  String get adminSyncPlayJoin => 'گۇرۇپپىغا قوشۇلۇشقا يول قويۇش';

  @override
  String get adminSyncPlayNone => 'زىيارەت يوق';

  @override
  String get adminContentDeletionFolders =>
      'مەزمۇن ئۆچۈرۈشكە يول قويۇلىدىغان جايلار';

  @override
  String get adminResetPasswordWarning =>
      'بۇ پارولنى ئۆچۈرۈۋېتىدۇ. ئىشلەتكۈچى پارولسىز كىرەلەيدۇ.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'مۇلازىمېتىر HTTP $status قايتۇردى';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name نى راستىنلا ئۆچۈرەمسىز؟';
  }

  @override
  String adminUserDeleted(String name) {
    return '«$name» ئىشلەتكۈچى ئۆچۈرۈلدى';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ئىشلەتكۈچىنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminCreateApiKey => 'API ئاچقۇچى قۇرۇش';

  @override
  String get adminAppName => 'ئەپ ئىسمى';

  @override
  String get adminApiKeyCreated => 'API ئاچقۇچ قۇرۇلدى';

  @override
  String get adminApiKeyCreatedNoToken =>
      'ئاچقۇچ مۇۋەپپەقىيەتلىك قۇرۇلدى. مۇلازىمېتىر بەلگە قايتۇرمىدى. مۇلازىمېتىر API كۇنۇپكىسىنى تەكشۈرۈڭ.';

  @override
  String get adminKeyCopied => 'كۇنۇپكا تاختىسىغا كۆچۈرۈلگەن';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'ئاچقۇچ قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'مۇلازىمېتىرنىڭ ئىنكاسىدىن يوقاپ كەتكەن ئاچقۇچ بەلگىسى';

  @override
  String get adminRevokeApiKey => 'API ئاچقۇچىنى بىكار قىلىڭ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name نىڭ ئاچقۇچى بىكار قىلىنسۇنمۇ؟';
  }

  @override
  String get adminApiKeyRevoked => 'API ئاچقۇچى بىكار قىلىندى';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'ئاچقۇچنى بىكار قىلىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API كۇنۇپكىسىنى يۈكلىيەلمىدى';

  @override
  String get adminApiKeysTitle => 'API ئاچقۇچ';

  @override
  String get adminCreateKey => 'ئاچقۇچ قۇرۇش';

  @override
  String get adminNoApiKeys => 'API كۇنۇپكىسى تېپىلمىدى';

  @override
  String get adminUnknownApp => 'نامەلۇم ئەپ';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nقۇرۇلغان: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'زاپاس نۇسخا قۇرۇش';

  @override
  String get adminBackupDatabase => 'ساندان';

  @override
  String get adminBackupDatabaseAlways => 'ھەمىشە كىرىدۇ';

  @override
  String get adminBackupMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminBackupSubtitles => 'ئېكران خېتى';

  @override
  String get adminBackupTrickplay => 'Trickplay رەسىملىرى';

  @override
  String get adminCreatingBackup => 'زاپاسلاش ...';

  @override
  String get adminBackupCreated => 'زاپاسلاش مۇۋەپپەقىيەتلىك قۇرۇلدى';

  @override
  String adminBackupCreateFailed(String error) {
    return 'زاپاس نۇسخا قۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'مۇلازىمېتىرنىڭ ئىنكاسىدا زاپاسلاش يولى يوقاپ كەتتى';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifest نى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminConfirmRestore => 'ئەسلىگە كەلتۈرۈشنى جەزملەشتۈرۈڭ';

  @override
  String get adminRestoringBackup => 'زاپاسلاشنى ئەسلىگە كەلتۈرۈش ...';

  @override
  String adminRestoreFailed(String error) {
    return 'زاپاس نۇسخىنى ئەسلىگە كەلتۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'زاپاسلاشنى يۈكلىيەلمىدى';

  @override
  String get adminCreateBackup => 'زاپاسلاش';

  @override
  String get adminNoBackups => 'زاپاسلاش تېپىلمىدى';

  @override
  String get adminViewDetails => 'تەپسىلاتلارنى كۆرۈش';

  @override
  String get restore => 'ئەسلىگە كەلتۈرۈش';

  @override
  String get adminLogsLoadFailed => 'مۇلازىمېتىر خاتىرىسىنى يۈكلىيەلمىدى';

  @override
  String get adminNoLogFiles => 'خاتىرە ھۆججەت تېپىلمىدى';

  @override
  String get adminLogCopied => 'چاپلاش تاختىسىغا كۆچۈرۈلدى';

  @override
  String get adminSaveLogFile => 'خاتىرە ھۆججىتىنى ساقلاڭ';

  @override
  String adminSavedTo(String path) {
    return '$path غا ساقلاندى';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ھۆججەتنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName نى يۈكلەش مەغلۇپ بولدى';
  }

  @override
  String get adminSearchInLog => 'تىزىمدىن ئىزدەڭ';

  @override
  String get adminNoMatchingLines => 'ماس كېلىدىغان قۇر يوق';

  @override
  String adminTasksLoadFailed(String error) {
    return 'ۋەزىپىلەرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoScheduledTasks => 'پىلانلانغان ۋەزىپە تېپىلمىدى';

  @override
  String get adminNoTasksMatchFilter =>
      'نۆۋەتتىكى سۈزگۈچكە ھېچقانداق ۋەزىپە ماس كەلمەيدۇ';

  @override
  String adminTaskStartFailed(String error) {
    return 'ۋەزىپىنى باشلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'ۋەزىپىنى توختىتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'ۋەزىپىنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRunNow => 'ھازىر ئىجرا قىلىڭ';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'قوزغاتقۇچنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'قوزغاتقۇچ قوشۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLastExecution => 'ئاخىرقى ئىجرا';

  @override
  String get adminTriggers => 'قوزغاتقۇچلار';

  @override
  String get adminAddTrigger => 'Trigger نى قوشۇڭ';

  @override
  String get adminNoTriggers => 'قوزغاتقۇچ سەپلەنمىدى';

  @override
  String get adminTriggerType => 'قوزغاتقۇچ تىپى';

  @override
  String get adminNoLimit => 'چەكلىمىسى يوق';

  @override
  String adminHours(String hours) {
    return '$hours سائەت';
  }

  @override
  String get adminDayOfWeek => 'ھەپتە';

  @override
  String get adminSearchPlugins => 'قىستۇرمىلارنى ئىزدەش ...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'قىستۇرمىنى ئالماشتۇرۇش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUninstallPlugin => 'قىستۇرمىنى ئۆچۈرۈڭ';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '«$name» راستىنلا قاچىلاشتىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'قىستۇرمىنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'بوغچىنى قاچىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'يېڭىلانمىنى قاچىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'قىستۇرمىلارنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'ھېچقانداق قىستۇرما ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminNoPluginsInstalled => 'قىستۇرما ئورنىتىلمىدى';

  @override
  String adminInstallUpdate(String version) {
    return 'يېڭىلانمىنى قاچىلاش (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'كاتالوگنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'ھېچقانداق ئورالما سىزنىڭ ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminNoPackagesAvailable => 'ئورالما يوق';

  @override
  String get adminExperimentalIntegration => 'تەجرىبە بىر گەۋدىلەشتۈرۈش';

  @override
  String get adminExperimentalWarning =>
      'قىستۇرما تەڭشەكلىرىنى بىرلەشتۈرۈش يەنىلا سىناق. بەزى تەڭشەك بەتلىرى توغرا كۆرسىتىلمەسلىكى مۇمكىن.';

  @override
  String get continueAction => 'داۋاملاشتۇر';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '«$name» مۇلازىمېتىر قايتا قوزغىتىلغاندىن كېيىن چىقىرىۋېتىلىدۇ';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '«$name» v$version گە يېڭىلىنىۋاتىدۇ...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'قىستۇرمىنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminPluginNotFound => 'قىستۇرما تېپىلمىدى';

  @override
  String adminPluginVersion(String version) {
    return 'نەشر $version';
  }

  @override
  String get adminEnablePlugin => 'قىستۇرمىنى قوزغىتىڭ';

  @override
  String get adminPluginSettingsPage => 'قىستۇرما تەڭشەك بېتى';

  @override
  String get adminRevisionHistory => 'تۈزىتىش تارىخى';

  @override
  String get adminNoChangelog => 'ئۆزگەرتكىلى بولمايدۇ.';

  @override
  String get adminRemoveRepository => 'ئامبارنى ئۆچۈرۈڭ';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '«$name» نى راستىنلا چىقىرىۋېتەمسىز؟';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'خەزىنىلەرنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'خەزىنىلەرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRepositoryNameHint => 'مەسىلەن Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'ئامبار ئادرېسى';

  @override
  String get adminAddEntry => 'كىرگۈزۈش';

  @override
  String get adminInvalidUrl => 'ئىناۋەتسىز URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'قىستۇرما تەڭشەكلىرىنى يۈكلىگىلى بولمىدى: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri نى ئاچقىلى بولمىدى';
  }

  @override
  String get adminOpenInBrowser => 'توركۆرگۈدە ئېچىڭ';

  @override
  String get adminOpenExternally => 'سىرتقا ئېچىڭ';

  @override
  String get adminGeneralSettings => 'ئادەتتىكى تەڭشەكلەر';

  @override
  String get adminServerName => 'مۇلازىمېتىر ئىسمى';

  @override
  String get adminPreferredMetadataCountry =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات دۆلىتى';

  @override
  String get adminCachePath => 'كەش يولى';

  @override
  String get adminMetadataPath => 'مېتا ئۇچۇر يولى';

  @override
  String get adminLibraryScanConcurrency => 'كۈتۈپخانىنى سىكانىرلاش';

  @override
  String get adminParallelImageEncodingLimit => 'پاراللېل رەسىم كودلاش چېكى';

  @override
  String get adminSlowResponseThreshold => 'ئاستا جاۋاب قايتۇرۇش چېكى (ms)';

  @override
  String get adminBrandingLoadFailed => 'ماركا تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminLoginDisclaimer => 'كىرىشنى رەت قىلىش';

  @override
  String get adminLoginDisclaimerHint =>
      'كىرىش جەدۋىلىنىڭ ئاستىدا HTML كۆرسىتىلدى';

  @override
  String get adminCustomCss => 'ئىختىيارى CSS';

  @override
  String get adminCustomCssHint =>
      'ئىختىيارى CSS تور كۆرۈنمە يۈزىگە قوللىنىلدى';

  @override
  String get adminEnableSplashScreen => 'چاقماق ئېكرانىنى قوزغىتىڭ';

  @override
  String get adminStreamingLoadFailed => 'ئېقىم تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminStreamingDescription =>
      'يىراقتىن ئۇلىنىش ئۈچۈن يەرشارى ئېقىمى bitrate چەكلىمىسىنى بەلگىلەڭ.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'يىراقتىكى خېرىدار بىت چەكلىمىسى (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'بوش قالدۇرۇڭ ياكى 0 چەكسىز';

  @override
  String get adminPlaybackLoadFailed => 'قويۇش تەڭشەكلىرىنى يۈكلىيەلمىدى';

  @override
  String get adminHardwareAcceleration => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminVaapiDevice => 'VA-API ئۈسكۈنىسى';

  @override
  String get adminEnableHardwareEncoding => 'قاتتىق دېتال كودلاشنى قوزغىتىڭ';

  @override
  String get adminEnableHardwareDecoding => 'قاتتىق دېتال يېشىشنى قوزغىتىڭ:';

  @override
  String get adminEncodingThreads => 'كودلاش';

  @override
  String get adminAutomatic => '0 = ئاپتوماتىك';

  @override
  String get adminTranscodingTempPath => 'Transpoding temp path';

  @override
  String get adminEnableFallbackFont => 'چۈشۈش خەت نۇسخىسىنى قوزغىتىڭ';

  @override
  String get adminFallbackFontPath => 'خاتالىق خەت شەكلى';

  @override
  String get adminAllowSegmentDeletion => 'بۆلەكنى ئۆچۈرۈشىگە يول قويۇڭ';

  @override
  String get adminSegmentKeepSeconds => 'بۆلەك ساقلاش (سېكۇنت)';

  @override
  String get adminThrottleBuffering => 'غەملەشنى چەكلەش';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay تەڭشەكلىرىنى يۈكلەش مەغلۇپ بولدى';

  @override
  String get adminEnableHardwareAcceleration => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminEnableKeyFrameExtraction =>
      'ئاچقۇچ رامكىسىنىلا چىقىرىشنى قوزغىتىڭ';

  @override
  String get adminKeyFrameSubtitle =>
      'تېخىمۇ تېز ، ئەمما ئېنىقلىق دەرىجىسى تۆۋەن';

  @override
  String get adminScanBehavior => 'سىكانېرلاش ھەرىكىتى';

  @override
  String get adminProcessPriority => 'جەرياننىڭ مۇھىم نۇقتىسى';

  @override
  String get adminImageSettings => 'رەسىم تەڭشىكى';

  @override
  String get adminIntervalMs => 'ئارىلىق (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'رامكىنى قانچە قېتىم تۇتۇش';

  @override
  String get adminWidthResolutions => 'كەڭلىك ئېنىقلىق';

  @override
  String get adminTileWidth => 'كاھىش كەڭلىكى';

  @override
  String get adminTileHeight => 'كاھىش ئېگىزلىكى';

  @override
  String get adminQualitySubtitle =>
      'تۆۋەن قىممەت = تېخىمۇ سۈپەتلىك ، چوڭ ھۆججەتلەر';

  @override
  String get adminProcessThreads => 'تېما بىر تەرەپ قىلىش';

  @override
  String get adminResumeLoadFailed => 'ئەسلىگە كەلتۈرۈش تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminResumeDescription =>
      'مەزمۇننى قىسمەن ئوينىغان ياكى تولۇق ئوينىغان دەپ بەلگىلەڭ.';

  @override
  String get adminMinResumePercentage => 'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminMinResumeSubtitle =>
      'ئىلگىرىلەشنى تېجەش ئۈچۈن مەزمۇن چوقۇم بۇ پىرسەنتتىن ئېشىپ كېتىشى كېرەك';

  @override
  String get adminMaxResumePercentage => 'ئەڭ يۇقىرى ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminMaxResumeSubtitle =>
      'بۇ نىسبەتتىن كېيىن مەزمۇن تولۇق ئوينىلىدۇ';

  @override
  String get adminMinResumeDuration =>
      'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش ۋاقتى (سېكۇنت)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'بۇنىڭدىن قىسقا تۈرلەر ئەسلىگە كەلتۈرۈلمەيدۇ';

  @override
  String get adminMinAudiobookResume =>
      'ئەڭ تۆۋەن ئاۋازلىق كىتابنىڭ ئەسلىگە كېلىش نىسبىتى';

  @override
  String get adminMaxAudiobookResume =>
      'ئەڭ يۇقىرى ئاۋازلىق كىتابنىڭ ئەسلىگە كېلىش نىسبىتى';

  @override
  String get adminNetworkingLoadFailed => 'تور تەڭشىكىنى يۈكلىيەلمىدى';

  @override
  String get adminNetworkingWarning =>
      'تور تەڭشىكىنى ئۆزگەرتىش مۇلازىمېتىرنى قايتا قوزغىتىشنى تەلەپ قىلىشى مۇمكىن.';

  @override
  String get adminEnableRemoteAccess => 'يىراقتىن زىيارەت قىلىشنى قوزغىتىڭ';

  @override
  String get ports => 'ئېغىزلار';

  @override
  String get adminHttpPort => 'HTTP ئېغىزى';

  @override
  String get adminHttpsPort => 'HTTPS ئېغىزى';

  @override
  String get adminPublicHttpsPort => 'ئاممىۋى HTTPS ئېغىزى';

  @override
  String get adminBaseUrl => 'ئاساسى URL';

  @override
  String get adminBaseUrlHint => 'مەسىلەن / jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS نى قوزغىتىڭ';

  @override
  String get adminLocalNetwork => 'يەرلىك تور';

  @override
  String get adminLocalNetworkAddresses => 'يەرلىك تور ئادرېسلىرى';

  @override
  String get adminKnownProxies => 'داڭلىق ۋاكالەتچىلەر';

  @override
  String get adminRemoteIpFilter => 'يىراقتىكى IP سۈزگۈچ';

  @override
  String get adminRemoteIpFilterEntries => 'يىراقتىكى IP سۈزگۈچ';

  @override
  String get adminCertificatePath => 'گۇۋاھنامە يولى';

  @override
  String get whitelist => 'ئاق تىزىملىك';

  @override
  String get blacklist => 'قارا تىزىملىك';

  @override
  String get notSet => 'تەڭشەلمىدى';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'مېتا ئۇچۇرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminRefreshMetadata => 'Metadata نى يېڭىلاڭ';

  @override
  String get recursive => 'تەكرار';

  @override
  String get adminReplaceAllMetadata =>
      'بارلىق مېتا سانلىق مەلۇماتلارنى ئالماشتۇرۇڭ';

  @override
  String get adminMetadataRefreshRequested => 'Metadata يېڭىلاش تەلەپ قىلىندى';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'مېتا ئۇچۇرنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminNoRemoteMatches => 'يىراقتىن ماس كېلىدىغان تېپىلمىدى';

  @override
  String get adminRemoteResults => 'يىراقتىن نەتىجە';

  @override
  String get adminRemoteMetadataApplied =>
      'يىراقتىكى مېتا سانلىق مەلۇمات قوللىنىلدى';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'يىراقتىن ئىزدەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUpdateContentType => 'مەزمۇن تىپىنى يېڭىلاش';

  @override
  String get adminContentType => 'مەزمۇن تىپى';

  @override
  String get adminContentTypeUpdated => 'مەزمۇن تىپى يېڭىلاندى';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'مەزمۇن تىپىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'مېتا سانلىق مەلۇمات تەھرىرلىگۈچنى يۈكلىيەلمىدى';

  @override
  String get adminNoPeopleEntries => 'ئادەم كىرگۈزمەيدۇ';

  @override
  String get adminNoExternalIds => 'سىرتقى كىملىك ​​يوق';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType رەسىمى يېڭىلاندى';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'رەسىم چۈشۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'قوللىمايدىغان رەسىم فورماتى';

  @override
  String get adminImageReadFailed => 'تاللانغان رەسىمنى ئوقۇش مەغلۇب بولدى';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType رەسىمى يوللاندى';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'رەسىم يوللاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType رەسىمىنى ئۆچۈرۈش';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType رەسىمى ئۆچۈرۈلدى';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'رەسىمنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminAllProviders => 'بارلىق تەمىنلىگۈچىلەر';

  @override
  String get adminNoRemoteImages => 'يىراقتىن رەسىم تېپىلمىدى';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'تيۇنېر بايقاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U تيۇنېرى';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ھۆججەت ياكى URL';

  @override
  String get adminTunerIpAddress => 'تيۇنېر IP ئادرېسى';

  @override
  String get adminTunerFriendlyName => 'قولايلىق ئىسىم';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'بىرلا ۋاقىتتىكى ئۇلىنىش چېكى';

  @override
  String get adminTunerCountHelp =>
      'تيۇنېرنىڭ بىرلا ۋاقىتتا يول قويىدىغان ئەڭ كۆپ ئېقىم سانى. چەكسىز ئۈچۈن 0 قىلىڭ.';

  @override
  String get adminTunerFallbackBitrate => 'زاپاس ئەڭ يۇقىرى ئېقىم بىت نىسبىتى';

  @override
  String get adminTunerImportFavoritesOnly =>
      'پەقەت ئامراق قاناللارنىلا ئەكىرىش';

  @override
  String get adminTunerAllowHwTranscoding =>
      'قاتتىق دېتاللىق كود ئۆزگەرتىشكە يول قويۇش';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 كود ئۆزگەرتىش قاچىسىغا يول قويۇش';

  @override
  String get adminTunerAllowStreamSharing => 'ئېقىم ھەمبەھىرلەشكە يول قويۇش';

  @override
  String get adminTunerEnableStreamLooping => 'ئېقىم دەۋرىيلىكىنى قوزغىتىش';

  @override
  String get adminTunerIgnoreDts => 'DTS نى نەزەردىن ساقىت قىلىش';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'كىرگۈزۈشنى ئەسلى كادر تېزلىكىدە ئوقۇش';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ھۆججەت ياكى URL';

  @override
  String get adminXmltvMoviePrefix => 'كىنو ئالدى قوشۇلغۇچىسى';

  @override
  String get adminXmltvMovieCategories => 'كىنو تۈرلىرى';

  @override
  String get adminXmltvCategoriesHelp => 'كۆپ تۈرنى تىك سىزىق بىلەن ئايرىڭ.';

  @override
  String get adminXmltvKidsCategories => 'بالىلار تۈرلىرى';

  @override
  String get adminXmltvNewsCategories => 'خەۋەر تۈرلىرى';

  @override
  String get adminXmltvSportsCategories => 'تەنتەربىيە تۈرلىرى';

  @override
  String get adminSdUsername => 'ئىشلەتكۈچى ئىسمى';

  @override
  String get adminSdPassword => 'پارول';

  @override
  String get adminSdCountry => 'دۆلەت';

  @override
  String get adminSdCountrySelect => 'دۆلەت تاللاڭ';

  @override
  String get adminSdPostalCode => 'پوچتا نومۇرى';

  @override
  String get adminEnableAllTuners => 'بارلىق تيۇنېرلارنى قوزغىتىش';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'تيۇنېرنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'تەمىنلىگۈچىنى چىقىرىۋېتىش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'يۈرۈشلۈك خاتىرىلەش يولى';

  @override
  String get adminMovieRecordingPath => 'كىنو خاتىرىلەش يولى';

  @override
  String get adminGuideDaysAuto => 'ئاپتوماتىك';

  @override
  String get adminRecordingPostProcessor =>
      'كېيىنكى بىر تەرەپ قىلىش پروگراممىسىنىڭ يولى';

  @override
  String get adminRecordingPostProcessorArgs =>
      'كېيىنكى بىر تەرەپ قىلغۇچ پارامېتىرلىرى';

  @override
  String get adminSaveRecordingNfo => 'خاتىرىلەنمە NFO مېتا ئۇچۇرىنى ساقلاش';

  @override
  String get adminSaveRecordingImages => 'خاتىرىلەنمە رەسىملىرىنى ساقلاش';

  @override
  String get adminLiveTvSectionPaths => 'خاتىرىلەش يوللىرى';

  @override
  String get adminLiveTvSectionPostProcessing => 'كېيىنكى بىر تەرەپ قىلىش';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'تەڭشەكلەرنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'نەق مەيدان تېلېۋىزىيە باشقۇرۇشنى يۈكلىيەلمىدى';

  @override
  String get adminTunerDevices => 'تەڭشىگۈچ ئۈسكۈنىلىرى';

  @override
  String get adminNoTunerHosts => 'ھېچقانداق تەڭشىگۈچ ئورۇنلاشتۇرۇلمىدى';

  @override
  String get adminGuideProviders => 'يېتەكچى تەمىنلىگۈچىلەر';

  @override
  String get adminGuideRefreshStarted =>
      'جەدۋەل سانلىق مەلۇماتىنى يېڭىلاش باشلاندى';

  @override
  String get adminGuideRefreshUnavailable =>
      'بۇ مۇلازىمېتىردا جەدۋەل يېڭىلاش ۋەزىپىسى يوق.';

  @override
  String get adminNoListingProviders => 'تىزىملىك ​​تەمىنلىگۈچىلەر سەپلەنمىگەن';

  @override
  String get adminSettingsSaved => 'تەڭشەكلەر ساقلاندى';

  @override
  String get adminBackupsNotAvailable =>
      'بۇ مۇلازىمېتىردا زاپاسلاشنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get adminRestoreWarning1 =>
      'ئەسلىگە كەلتۈرۈش نۆۋەتتىكى بارلىق مۇلازىمېتىر سانلىق مەلۇماتلىرىنى زاپاس سانلىق مەلۇمات بىلەن ئالماشتۇرىدۇ.';

  @override
  String get adminRestoreWarning2 =>
      'نۆۋەتتىكى مۇلازىمېتىر تەڭشىكى ، ئىشلەتكۈچى ۋە كۈتۈپخانا سانلىق مەلۇماتلىرى يېزىلىدۇ.';

  @override
  String get adminRestoreWarning3 =>
      'ئەسلىگە كەلگەندىن كېيىن مۇلازىمېتىر قايتا قوزغىلىدۇ.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name زاپاس نۇسخىسى ھازىر ئەسلىگە كەلتۈرۈلسۇنمۇ؟';
  }

  @override
  String get adminBackupsTitle => 'زاپاسلاش';

  @override
  String get adminUnknownDate => 'نامەلۇم ۋاقىت';

  @override
  String get adminUnnamedBackup => 'نامسىز زاپاسلاش';

  @override
  String get adminApply => 'قوللىنىش';

  @override
  String get adminLogsTitle => 'مۇلازىمېتىر خاتىرىسى';

  @override
  String get adminLogsNewestFirst => 'ئەڭ يېڭى بىرىنچى';

  @override
  String get adminLogsOldestFirst => 'كونىسى ئالدىدا';

  @override
  String get adminLogsJustNow => 'ھازىر';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes مىنۇت ئىلگىرى';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours سائەت ئىلگىرى';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days كۈن ئىلگىرى';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName نى يۈكلەش مەغلۇپ بولدى';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count نەتىجە';
  }

  @override
  String get adminLogViewerNoMatches => 'ماس كېلىدىغان قۇر يوق';

  @override
  String get adminMetadataEditorTitle => 'مېتا ئۇچۇر تەھرىرلىگۈچ';

  @override
  String get adminMetadataIdentify => 'تونۇش';

  @override
  String get adminMetadataType => 'تىپ';

  @override
  String get adminMetadataDetails => 'تەپسىلاتى';

  @override
  String get adminMetadataExternalIds => 'سىرتقى كىملىك';

  @override
  String get adminMetadataImages => 'سۈرەتلەر';

  @override
  String get adminMetadataFieldTitle => 'ماۋزۇ';

  @override
  String get adminMetadataFieldSortTitle => 'ماۋزۇ تىزىش';

  @override
  String get adminMetadataFieldOriginalTitle => 'ئەسلى ئىسمى';

  @override
  String get adminMetadataFieldPremiereDate => 'قويۇلۇش ۋاقتى (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'ئاخىرلىشىش ۋاقتى (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'ئىشلەپچىقىرىش يىلى';

  @override
  String get adminMetadataFieldOfficialRating => 'رەسمىي باھا';

  @override
  String get adminMetadataFieldCommunityRating => 'مەھەللە دەرىجىسى';

  @override
  String get adminMetadataFieldCriticRating => 'تەنقىد دەرىجىسى';

  @override
  String get adminMetadataFieldCustomRating => 'خاس دەرىجە';

  @override
  String get adminMetadataFieldTagline => 'خەتكۈچ';

  @override
  String get adminMetadataFieldOverview => 'ئومۇمىي چۈشەنچە';

  @override
  String get adminMetadataFieldDisplayOrder => 'كۆرسىتىش تەرتىپى';

  @override
  String get adminMetadataDisplayOrderAired => 'تارقىتىلغان';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'تۇنجى تارقىتىلغان ۋاقتى';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'مۇتلەق';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'رەقەملىك';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'ھېكايە لىنىيەسى';

  @override
  String get adminMetadataDisplayOrderProduction => 'ئىشلەپچىقىرىش';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'ئالتېرناتىپ';

  @override
  String get adminMetadataDisplayOrderRegional => 'رايونلۇق';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'ئالتېرناتىپ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'ئۆزگەرتىلگەن چېسلا';

  @override
  String get adminMetadataDisplayOrderSortName => 'تەرتىپلەش نامى';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'تارقىتىلغان چېسلا';

  @override
  String get adminMetadataSettings => 'مېتا سانلىق مەلۇمات تەڭشەكلىرى';

  @override
  String get adminMetadataDownloadLanguage => 'ئەۋزەل چۈشۈرۈش تىلى';

  @override
  String get adminMetadataCountryRegion => 'دۆلەت/رايون';

  @override
  String get adminMetadataInheritHelp =>
      'يۇقىرى تۈردىن ياكى مۇلازىمېتىر سۈكۈتتىكىسىدىن تەڭشەك ئېلىش ئۈچۈن بۇنى سۈكۈتتىكى ھالەتتە قويۇڭ.';

  @override
  String get adminMetadataField3DFormat => '3D فورماتى';

  @override
  String get adminMetadataPersonKindActor => 'ئارتىس';

  @override
  String get adminMetadataPersonKindDirector => 'رېژىسسور';

  @override
  String get adminMetadataPersonKindComposer => 'كومپوزىتور';

  @override
  String get adminMetadataPersonKindWriter => 'ئاپتور';

  @override
  String get adminMetadataPersonKindGuestStar => 'تەكلىپلىك ئارتىس';

  @override
  String get adminMetadataPersonKindProducer => 'پرودىيۇسېر';

  @override
  String get adminMetadataPersonKindConductor => 'دىرىژور';

  @override
  String get adminMetadataPersonKindLyricist => 'تېكىست ئاپتورى';

  @override
  String get adminMetadataPersonKindArranger => 'مۇزىكا ئورۇنلاشتۇرغۇچى';

  @override
  String get adminMetadataPersonKindEngineer => 'ئىنژېنېر';

  @override
  String get adminMetadataPersonKindMixer => 'ئاۋاز ئارىلاشتۇرغۇچى';

  @override
  String get adminMetadataPersonKindRemixer => 'رېمىكس ئىشلىگۈچى';

  @override
  String get adminMetadataPersonKindCreator => 'ئىجادكار';

  @override
  String get adminMetadataPersonKindArtist => 'سەنئەتكار';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ئالبوم ئارتىسى';

  @override
  String get adminMetadataPersonKindAuthor => 'ئاپتور';

  @override
  String get adminMetadataPersonKindIllustrator => 'رەسسام';

  @override
  String get adminMetadataPersonKindPenciller => 'قارا قەلەم رەسسامى';

  @override
  String get adminMetadataPersonKindInker => 'سىياھ رەسسامى';

  @override
  String get adminMetadataPersonKindColorist => 'رەڭلىگۈچى';

  @override
  String get adminMetadataPersonKindLetterer => 'خەت لايىھەلىگۈچى';

  @override
  String get adminMetadataPersonKindCoverArtist => 'مۇقاۋا رەسسامى';

  @override
  String get adminMetadataPersonKindEditor => 'تەھرىر';

  @override
  String get adminMetadataPersonKindTranslator => 'تەرجىمان';

  @override
  String get adminMetadataPersonKindNarrator => 'بايانچى';

  @override
  String get adminMetadataAirDays => 'قويۇلىدىغان كۈنلەر';

  @override
  String get adminMetadataLockItem =>
      'مېتا سانلىق مەلۇماتلارنىڭ كېيىن ئۆزگىرىشىنى توسۇش ئۈچۈن بۇ تۈرنى قۇلۇپلاش';

  @override
  String get adminMetadataEnabledFields => 'قوزغىتىلغان بۆلەكلەر';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'بىر بۆلەكنىڭ تاللىشىنى ئېلىۋەتسىڭىز، ئۇ قۇلۇپلىنىپ، سانلىق مەلۇماتلىرى ئۆزگەرتىلمەيدۇ.';

  @override
  String get adminMetadataLockFieldName => 'ئىسمى';

  @override
  String get adminMetadataLockFieldOverview => 'ئومۇمىي چۈشەنچە';

  @override
  String get adminMetadataLockFieldGenres => 'ژانىرلار';

  @override
  String get adminMetadataLockFieldOfficialRating => 'ئاتا-ئانىلار دەرىجىسى';

  @override
  String get adminMetadataLockFieldCast => 'كىشىلەر';

  @override
  String get adminMetadataLockFieldProductionLocations => 'ئىشلەنگەن ئورۇنلار';

  @override
  String get adminMetadataLockFieldBirthLocation => 'تۇغۇلغان جاي';

  @override
  String get adminMetadataLockFieldRuntime => 'ئۇزۇنلۇقى';

  @override
  String get adminMetadataLockFieldStudios => 'ئىستۇدىيەلەر';

  @override
  String get adminMetadataLockFieldTags => 'خەتكۈچ';

  @override
  String get adminMetadataGenres => 'ژانىرلار';

  @override
  String get adminMetadataTags => 'خەتكۈچ';

  @override
  String get adminMetadataStudios => 'ئىستۇدىيەلەر';

  @override
  String get adminMetadataPeople => 'كىشىلەر';

  @override
  String get adminMetadataAddGenre => 'ژانىر قوشۇڭ';

  @override
  String get adminMetadataAddTag => 'خەتكۈچ قوشۇڭ';

  @override
  String get adminMetadataAddStudio => 'ستۇدېنت قوشۇڭ';

  @override
  String get adminMetadataAddPerson => 'ئادەم قوشۇڭ';

  @override
  String get adminMetadataEditPerson => 'تەھرىرلەش';

  @override
  String get adminMetadataRole => 'رولى';

  @override
  String get adminMetadataImagePrimary => 'ئاساسىي';

  @override
  String get adminMetadataImageBackdrop => 'ئارقا كۆرۈنۈش';

  @override
  String get adminMetadataImageLogo => 'لوگو';

  @override
  String get adminMetadataImageBanner => 'بايراق';

  @override
  String get adminMetadataImageThumb => 'كىچىك كۆرۈنۈش';

  @override
  String get adminMetadataProvider => 'تەمىنلىگۈچى';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType رەسىمى يېڭىلاندى';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType رەسىمى يوللاندى';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType رەسىمى ئۆچۈرۈلدى';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'رەسىم چۈشۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'تاللانغان رەسىمنى ئوقۇش مەغلۇب بولدى';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'رەسىم يوللاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType رەسىمىنى ئۆچۈرۈش';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'بۇ نۆۋەتتىكى رەسىمنى تۈردىن چىقىرىپ تاشلايدۇ.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'رەسىمنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType رەسىمى تاللاش';
  }

  @override
  String get adminMetadataUpload => 'يۈكلەش';

  @override
  String get adminMetadataUpdate => 'يېڭىلاش';

  @override
  String get adminMetadataRemoteImage => 'يىراقتىكى رەسىم';

  @override
  String get adminPluginsInstalled => 'قاچىلاندى';

  @override
  String get adminPluginsCatalog => 'مۇندەرىجە';

  @override
  String get adminPluginsActive => 'ئاكتىپ';

  @override
  String get adminPluginsRestart => 'قايتا قوزغىتىڭ';

  @override
  String get adminPluginsRestartRequired => 'قايتا قوزغىتىش كېرەك';

  @override
  String get adminPluginsNoSearchResults =>
      'ھېچقانداق قىستۇرما ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminPluginsNoneInstalled => 'قىستۇرما ئورنىتىلمىدى';

  @override
  String get adminPluginsNoneActive => 'ئاكتىپ قىستۇرمىلار يوق';

  @override
  String get adminPluginsNoneRequireRestart =>
      'مۇلازىمېتىرنى قايتا قوزغىتىشنى تەلەپ قىلىدىغان قىستۇرمىلار يوق';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'يېڭىلانما بار: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric =>
      'يېڭىلاشنى ئىشلەتكىلى بولىدۇ';

  @override
  String get adminPluginsPendingRemoval =>
      'قايتا قوزغىتىلغاندىن كېيىن ئېلىۋېتىشنى ساقلاۋاتىدۇ';

  @override
  String get adminPluginsChangesPending => 'قايتا قوزغىتىشنى ساقلاۋاتىدۇ';

  @override
  String get adminPluginsEnable => 'قوزغىتىش';

  @override
  String get adminPluginsDisable => 'چەكلەش';

  @override
  String get adminPluginsInstallUpdate => 'يېڭىلاشنى قاچىلاڭ';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'يېڭىلانمىنى قاچىلاش (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'ھېچقانداق ئورالما سىزنىڭ ئىزدىشىڭىزگە ماس كەلمەيدۇ';

  @override
  String get adminPluginsCatalogEmpty => 'ئورالما يوق';

  @override
  String adminPluginsInstalling(String name) {
    return '«$name» قاچىلىنىۋاتىدۇ...';
  }

  @override
  String get adminPluginDetailExperimental => 'تەجرىبە بىر گەۋدىلەشتۈرۈش';

  @override
  String get adminPluginDetailExperimentalContent =>
      'قىستۇرما تەڭشەكلىرىنى بىرلەشتۈرۈش يەنىلا سىناق. بەزى ساھە ياكى ئورۇنلاشتۇرۇشلار تېخى توغرا كۆرسىتىلمەسلىكى مۇمكىن.';

  @override
  String get adminPluginDetailToggle404 =>
      'قىستۇرمىنى ئالماشتۇرۇش مەغلۇب بولدى. مۇلازىمېتىر بۇ قىستۇرما نۇسخىسىنى تاپالمىدى. قىستۇرمىلارنى يېڭىلاپ سىناپ بېقىڭ.';

  @override
  String get adminPluginDetailToggleDioError =>
      'قىستۇرمىنى ئالماشتۇرۇش مەغلۇب بولدى. تەپسىلاتلار ئۈچۈن مۇلازىمېتىر خاتىرىسىنى تەكشۈرۈپ بېقىڭ.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name تەڭشەكلىرى';
  }

  @override
  String get adminPluginDetailDetails => 'تەپسىلاتى';

  @override
  String get adminPluginDetailDeveloper => 'ئىجادىيەتچى';

  @override
  String get adminPluginDetailRepository => 'ئامبار';

  @override
  String get adminPluginDetailBundled => 'باغلاندى';

  @override
  String get adminPluginDetailEnablePlugin => 'قىستۇرمىنى قوزغىتىڭ';

  @override
  String get adminPluginDetailRestartRequired =>
      'ئۆزگەرتىشلەرنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن مۇلازىمېتىرنى قايتا قوزغىتىش تەلەپ قىلىنىدۇ.';

  @override
  String get adminPluginDetailRemovalPending =>
      'مۇلازىمېتىر قايتا قوزغىتىلغاندىن كېيىن بۇ قىستۇرما ئۆچۈرۈلىدۇ.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'بۇ قىستۇرما كاشىلا كۆرۈلگەن بولۇپ ، نورمال ئىشلىمەسلىكى مۇمكىن.';

  @override
  String get adminPluginDetailNotSupported =>
      'بۇ قىستۇرمىنى نۆۋەتتىكى مۇلازىمېتىر نەشرى قوللىمايدۇ.';

  @override
  String get adminPluginDetailSuperseded =>
      'بۇ قىستۇرما يېڭى نەشرىگە ئالماشتۇرۇلدى.';

  @override
  String adminReposLoadFailed(String error) {
    return 'خەزىنىلەرنى يۈكلەش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminReposRemoveTitle => 'ئامبارنى ئۆچۈرۈڭ';

  @override
  String adminReposRemoveConfirm(String name) {
    return '«$name» نى راستىنلا چىقىرىۋېتەمسىز؟';
  }

  @override
  String get adminReposRemove => 'چىقىرىۋېتىش';

  @override
  String adminReposSaveFailed(String error) {
    return 'خەزىنىلەرنى ساقلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminReposEmpty => 'ئامبار سەپلەنمىدى';

  @override
  String get adminReposEmptySubtitle =>
      'ئىشلەتكىلى بولىدىغان قىستۇرمىلارنى كۆرۈش ئۈچۈن ئامبار قوشۇڭ';

  @override
  String get adminReposUnnamed => '(نامسىز)';

  @override
  String get adminReposEditTitle => 'ئامبارنى تەھرىرلەش';

  @override
  String get adminReposAddTitle => 'ئامبار قوشۇڭ';

  @override
  String get adminReposUrl => 'ئامبار ئادرېسى';

  @override
  String get adminReposNameHint => 'مەسىلەن Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'ئىناۋەتسىز URL';

  @override
  String get adminGeneralSettingsTitle => 'ئادەتتىكى تەڭشەكلەر';

  @override
  String get adminGeneralMetadataLanguage =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات تىلى';

  @override
  String get adminGeneralMetadataLanguageHint => 'مەسىلەن en, de, fr';

  @override
  String get adminGeneralMetadataCountry =>
      'ياقتۇرىدىغان مېتا سانلىق مەلۇمات دۆلىتى';

  @override
  String get adminGeneralMetadataCountryHint => 'مەسىلەن US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'كۈتۈپخانىنى سىكانىرلاش';

  @override
  String get adminGeneralImageEncodingLimit => 'پاراللېل رەسىم كودلاش چېكى';

  @override
  String get adminUnknownError => 'نامەلۇم خاتالىق';

  @override
  String get adminBrowse => 'توركۆرگۈ';

  @override
  String get adminCloseBrowser => 'توركۆرگۈنى تاقاڭ';

  @override
  String get adminNetworkingTitle => 'تور';

  @override
  String get adminNetworkingRestartWarning =>
      'تور تەڭشىكىنى ئۆزگەرتىش مۇلازىمېتىرنى قايتا قوزغىتىشنى تەلەپ قىلىشى مۇمكىن.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS نى قوزغىتىڭ';

  @override
  String get adminNetworkingAddressHint => 'مەسىلەن 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'داڭلىق ۋاكالەتچىلەر';

  @override
  String get adminNetworkingProxyHint => 'مەسىلەن 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ئاق تىزىملىك';

  @override
  String get adminNetworkingBlacklist => 'قارا تىزىملىك';

  @override
  String get adminNetworkingAddEntry => 'كىرگۈزۈش';

  @override
  String get adminBrandingTitle => 'ماركا';

  @override
  String get adminBrandingLoginDisclaimer => 'كىرىشنى رەت قىلىش';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'كىرىش جەدۋىلىنىڭ ئاستىدا HTML كۆرسىتىلدى';

  @override
  String get adminBrandingCustomCss => 'ئىختىيارى CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'ئىختىيارى CSS تور كۆرۈنمە يۈزىگە قوللىنىلدى';

  @override
  String get adminBrandingEnableSplash => 'چاقماق ئېكرانىنى قوزغىتىڭ';

  @override
  String get adminBrandingSplashUpload => 'رەسىم يوللاش';

  @override
  String get adminBrandingSplashUploaded => 'قوزغىلىش ئېكرانى يېڭىلاندى';

  @override
  String get adminBrandingSplashUploadFailed =>
      'قوزغىلىش ئېكرانىنى يوللاش مەغلۇپ بولدى';

  @override
  String get adminBrandingSplashDeleted => 'قوزغىلىش ئېكرانى چىقىرىۋېتىلدى';

  @override
  String get adminBrandingNoSplash => 'ئىختىيارى قوزغىلىش ئېكرانى يوق';

  @override
  String get adminPlaybackHwAccel => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminPlaybackHwAccelLabel => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminPlaybackEnableHwEncoding => 'قاتتىق دېتال كودلاشنى قوزغىتىڭ';

  @override
  String get adminPlaybackQsvDevice => 'QSV ئۈسكۈنىسى';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'كۈچەيتىلگەن NVDEC كودسىزلىغۇچنى قوزغىتىش';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'سىستېمىنىڭ ئۆز قاتتىق دېتال كودسىزلىغۇچىنى ئالدىن تاللاش';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 بىتلىق HEVC كودسىزلاش';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 بىتلىق VP9 كودسىزلاش';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 بىتلىق كودسىزلاش';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 بىتلىق كودسىزلاش';

  @override
  String get adminPlaybackHwEncodingSection => 'قاتتىق دېتال كودلاش';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC كودلاشقا يول قويۇش';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 كودلاشقا يول قويۇش';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel تۆۋەن قۇۋۋەتلىك H.264 كودلىغۇچنى قوزغىتىش';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel تۆۋەن قۇۋۋەتلىك HEVC كودلىغۇچنى قوزغىتىش';

  @override
  String get adminPlaybackToneMapping => 'رەڭ تونى خەرىتىلەش';

  @override
  String get adminPlaybackEnableTonemapping => 'رەڭ تونى خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP رەڭ تونى خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox رەڭ تونى خەرىتىلەشنى قوزغىتىش';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'رەڭ تونى خەرىتىلەش ئالگورىتمى';

  @override
  String get adminPlaybackTonemappingMode => 'رەڭ تونى خەرىتىلەش ھالىتى';

  @override
  String get adminPlaybackTonemappingRange => 'رەڭ تونى خەرىتىلەش دائىرىسى';

  @override
  String get adminPlaybackTonemappingDesat =>
      'رەڭ تونى خەرىتىلەش رەڭسىزلەندۈرۈشى';

  @override
  String get adminPlaybackTonemappingPeak => 'رەڭ تونى خەرىتىلەش چوققىسى';

  @override
  String get adminPlaybackTonemappingParam => 'رەڭ تونى خەرىتىلەش پارامېتىرى';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP رەڭ تونى خەرىتىلەش يورۇقلۇقى';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP رەڭ تونى خەرىتىلەش سېلىشتۇرمىسى';

  @override
  String get adminPlaybackEncoderPreset => 'كودلىغۇچ ئالدىن تەڭشىكى';

  @override
  String get adminPlaybackH264Crf => 'H.264 كودلاش CRF قىممىتى';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) كودلاش CRF قىممىتى';

  @override
  String get adminPlaybackDeinterlaceMethod =>
      'ئارىلاشما سىزىقنى يوقىتىش ئۇسۇلى';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ئارىلاشما سىزىقنى يوقىتىشتا كادر تېزلىكىنى ھەسسىلەش';

  @override
  String get adminPlaybackAudioSection => 'ئاۋاز';

  @override
  String get adminPlaybackEnableAudioVbr => 'ئاۋاز VBR كودلاشنى قوزغىتىش';

  @override
  String get adminPlaybackDownmixBoost => 'ئاۋاز تۆۋەنلىتىش كۈچەيتىشى';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ستېرېئوغا تۆۋەنلىتىش ئالگورىتمى';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'ئەڭ چوڭ بىرلەشتۈرۈش ئۆچرىتىنىڭ چوڭلۇقى';

  @override
  String get adminPlaybackAutoOption => 'ئاپتوماتىك';

  @override
  String get adminPlaybackEncoding => 'كودلاش';

  @override
  String get adminPlaybackEncodingThreads => 'كودلاش';

  @override
  String get adminPlaybackFallbackFont => 'چۈشۈش خەت نۇسخىسىنى قوزغىتىڭ';

  @override
  String get adminPlaybackFallbackFontPath => 'خاتالىق خەت شەكلى';

  @override
  String get adminPlaybackStreaming => 'ئېقىم قويۇش';

  @override
  String get adminResumeVideo => 'سىن';

  @override
  String get adminResumeAudiobooks => 'ئۈندىدار';

  @override
  String get adminStreamingBitrateLimit =>
      'يىراقتىكى خېرىدار بىت چەكلىمىسى (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'بوش قالدۇرۇڭ ياكى 0 چەكسىز';

  @override
  String get adminTrickplayHwAccel => 'قاتتىق دېتالنى تېزلىتىش';

  @override
  String get adminTrickplayHwEncoding => 'قاتتىق دېتال كودلاشنى قوزغىتىڭ';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'ئاچقۇچ رامكىسىنىلا چىقىرىشنى قوزغىتىڭ';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'تېخىمۇ تېز ، ئەمما ئېنىقلىق دەرىجىسى تۆۋەن';

  @override
  String get adminTrickplayNonBlocking => 'توسۇۋالماسلىق';

  @override
  String get adminTrickplayBlocking => 'توسۇش';

  @override
  String get adminTrickplayPriorityHigh => 'ئېگىز';

  @override
  String get adminTrickplayPriorityAboveNormal => 'ئۈستىدىكى نورمال';

  @override
  String get adminTrickplayPriorityNormal => 'نورمال';

  @override
  String get adminTrickplayPriorityBelowNormal => 'تۆۋەندە نورمال';

  @override
  String get adminTrickplayPriorityIdle => 'بىكار';

  @override
  String get adminTrickplayImageSettings => 'رەسىم تەڭشىكى';

  @override
  String get adminTrickplayInterval => 'ئارىلىق (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'رامكىنى قانچە قېتىم تۇتۇش';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'پەش بىلەن ئايرىلغان پېكسىل كەڭلىكى (مەسىلەن 320)';

  @override
  String get adminTrickplayQuality => 'سۈپەت';

  @override
  String get adminTrickplayQScale => 'سۈپەت ئۆلچىمى';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'تۆۋەن قىممەت = تېخىمۇ سۈپەتلىك ، چوڭ ھۆججەتلەر';

  @override
  String get adminTrickplayJpegQuality => 'JPEG سۈپىتى';

  @override
  String get adminTrickplayProcessing => 'بىر تەرەپ قىلىش';

  @override
  String get adminTasksEmpty => 'پىلانلانغان ۋەزىپە تېپىلمىدى';

  @override
  String get adminTasksNoFilterMatch =>
      'نۆۋەتتىكى سۈزگۈچكە ھېچقانداق ۋەزىپە ماس كەلمەيدۇ';

  @override
  String get adminTaskCancelling => 'بىكار قىلىش ...';

  @override
  String get adminTaskRunning => 'يۈگۈرۈش ...';

  @override
  String get adminTaskNeverRun => 'ھەرگىز يۈگۈرمەڭ';

  @override
  String get adminTaskStop => 'توختىتىش';

  @override
  String get adminRunningTasks => 'ئىجرا بولۇۋاتقان ۋەزىپىلەر';

  @override
  String get adminTaskRun => 'ئىجرا';

  @override
  String get adminTaskDetailLastExecution => 'ئاخىرقى ئىجرا';

  @override
  String get adminTaskDetailStarted => 'باشلاندى';

  @override
  String get adminTaskDetailEnded => 'ئاخىرلاشتى';

  @override
  String get adminTaskDetailDuration => 'داۋاملىشىش ۋاقتى';

  @override
  String get adminTaskDetailErrorLabel => 'خاتالىق:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'ھەر كۈنى $time دە';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ھەر $day $time دە';
  }

  @override
  String get adminTaskTriggerStartup => 'قوللىنىشچان پروگراممىدا';

  @override
  String get adminTaskTriggerTypeDaily => 'كۈندىلىك';

  @override
  String get adminTaskTriggerTypeWeekly => 'ھەپتىلىك';

  @override
  String get adminTaskTriggerTypeInterval => 'ئارىلىقتا';

  @override
  String get adminTaskTriggerIntervalLabel => 'ئارىلىق';

  @override
  String get adminTaskTriggerEveryHour => 'ھەر سائەت';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سائەت',
      one: '1 سائەت',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'ۋاقىت';

  @override
  String get adminActivityJustNow => 'ھازىر';

  @override
  String get adminActivityLastHour => 'ئالدىنقى سائەت';

  @override
  String get adminActivityToday => 'بۈگۈن';

  @override
  String get adminActivityYesterday => 'تۈنۈگۈن';

  @override
  String get adminActivityOlder => 'بۇرۇنقىلار';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days كۈن ئىلگىرى';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours سائەت ئىلگىرى';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes مىنۇت ئىلگىرى';
  }

  @override
  String get adminActivityNow => 'ھازىر';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes مىنۇت';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours سائەت';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days كۈن';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'ئاتلاپ كۆرۈشتىكى ئالدىن كۆرۈش كىچىك رەسىملىرى ئۈچۈن trickplay رەسىم ھاسىللاشنى تەڭشەڭ.';

  @override
  String get adminNetworkingPublicHttpsPort => 'ئاممىۋى HTTPS ئېغىزى';

  @override
  String get adminNetworkingBaseUrl => 'ئاساسى URL';

  @override
  String get adminNetworkingBaseUrlHint => 'مەسىلەن / jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'ئاممىۋى HTTP ئېغىزى';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS تەلەپ قىلىش';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'بارلىق يىراقتىن كەلگەن تەلەپلەرنى HTTPS قا يۆتكەيدۇ. مۇلازىمېتىردا ئىناۋەتلىك گۇۋاھنامە بولمىسا كۈچكە ئىگە ئەمەس.';

  @override
  String get adminNetworkingCertPassword => 'گۇۋاھنامە پارولى';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 نى قوزغىتىش';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 نى قوزغىتىش';

  @override
  String get adminNetworkingLocalSubnets => 'LAN تورلىرى';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'يىراقتىكى IP سۈزگۈچ';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ئۈسكۈنىسى';

  @override
  String get adminPlaybackAutomatic => '0 = ئاپتوماتىك';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transpoding temp path';

  @override
  String get adminPlaybackSegmentDeletion => 'بۆلەكنى ئۆچۈرۈشىگە يول قويۇڭ';

  @override
  String get adminPlaybackSegmentKeep => 'بۆلەك ساقلاش (سېكۇنت)';

  @override
  String get adminPlaybackThrottleBuffering => 'غەملەشنى چەكلەش';

  @override
  String get adminPlaybackThrottleDelay => 'چەكلەش كېچىكتۈرۈشى (سېكۇنت)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'ئېكران خېتىنى شۇئان ئاجرىتىشقا يول قويۇش';

  @override
  String get adminResumeMinPct => 'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminResumeMinPctSubtitle =>
      'ئىلگىرىلەشنى تېجەش ئۈچۈن مەزمۇن چوقۇم بۇ پىرسەنتتىن ئېشىپ كېتىشى كېرەك';

  @override
  String get adminResumeMaxPct => 'ئەڭ يۇقىرى ئەسلىگە كەلتۈرۈش نىسبىتى';

  @override
  String get adminResumeMaxPctSubtitle =>
      'بۇ نىسبەتتىن كېيىن مەزمۇن تولۇق ئوينىلىدۇ';

  @override
  String get adminResumeMinDuration =>
      'ئەڭ تۆۋەن ئەسلىگە كەلتۈرۈش ۋاقتى (سېكۇنت)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'بۇنىڭدىن قىسقا تۈرلەر ئەسلىگە كەلتۈرۈلمەيدۇ';

  @override
  String get adminTrickplayScanBehavior => 'سىكانېرلاش ھەرىكىتى';

  @override
  String get adminTrickplayProcessPriority => 'جەرياننىڭ مۇھىم نۇقتىسى';

  @override
  String get adminTrickplayTileWidth => 'كاھىش كەڭلىكى';

  @override
  String get adminTrickplayTileHeight => 'كاھىش ئېگىزلىكى';

  @override
  String get adminTrickplayProcessThreads => 'تېما بىر تەرەپ قىلىش';

  @override
  String get adminTrickplayWidthResolutions => 'كەڭلىك ئېنىقلىق';

  @override
  String get adminMetadataDefault => 'سۈكۈتتىكى';

  @override
  String get adminMetadataContentTypeUpdated => 'مەزمۇن تىپى يېڭىلاندى';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'مەزمۇن تىپىنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'ئاستا جاۋاب قايتۇرۇش چېكى (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'ئاستا ئىنكاس ئاگاھلاندۇرۇشلىرىنى قوزغىتىش';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect نى قوزغىتىش';

  @override
  String get adminGeneralSectionServer => 'مۇلازىمېتىر';

  @override
  String get adminGeneralSectionMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminGeneralSectionPaths => 'يوللار';

  @override
  String get adminGeneralSectionPerformance => 'ئۈنۈم';

  @override
  String get adminGeneralCachePath => 'كەش يولى';

  @override
  String get adminGeneralMetadataPath => 'مېتا ئۇچۇر يولى';

  @override
  String get adminGeneralServerName => 'مۇلازىمېتىر ئىسمى';

  @override
  String get adminGeneralDisplayLanguage => 'ئالدىن تاللانغان كۆرسىتىش تىلى';

  @override
  String get adminSettingsLoadFailed => 'تەڭشەكلەرنى يۈكلىيەلمىدى';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'ماسلاشتۇرۇشلارنى يېڭىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'ۋاقىت چېكى: $duration';
  }

  @override
  String get folders => 'ھۆججەت قىسقۇچ';

  @override
  String get libraries => 'مېدىيا ئامبارلىرى';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay چەكلەنگەن';

  @override
  String get syncPlayDisabledMessage =>
      'ماس قەدەملىك قويۇشنى ئىشلىتىش ئۈچۈن تەڭشەكتىكى SyncPlay نى قوزغىتىڭ.';

  @override
  String get syncPlayServerUnsupportedTitle => 'مۇلازىمېتىر قوللىمايدۇ';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay Jellyfin مۇلازىمېتىرىنى تەلەپ قىلىدۇ. نۆۋەتتىكى مۇلازىمېتىر ئۇنى قوللىمايدۇ.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay گۇرۇپپىسى';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay گۇرۇپپىسى';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# قاتناشقۇچى',
      one: '# قاتناشقۇچى',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'ساقلاشقا پەرۋا قىلماڭ';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'بۇ ئۈسكۈنىنى بۇففېر قىلغاندا گۇرۇپپىنى تۇتماڭ';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'ئاستا ئەزالارنى ساقلىماي يەرلىكنى داۋاملاشتۇرۇڭ';

  @override
  String get syncPlayRepeat => 'تەكرارلاڭ';

  @override
  String get syncPlayRepeatSubtitle =>
      'بىر تۈرنى ياكى پۈتۈن قويۇش نۆۋىتىنى تەكرارلاش';

  @override
  String get syncPlayRepeatOne => 'بىرى';

  @override
  String get syncPlayShuffleSubtitle =>
      'قويۇش نۆۋىتىنى تەرتىپ بويىچە ياكى ئارىلاشتۇرۇپ قويۇش';

  @override
  String get syncPlayShuffleModeShuffled => 'تەرتىپسىز';

  @override
  String get syncPlayShuffleModeSorted => 'تەرتىپلەنگەن';

  @override
  String get syncPlayParticipantYou => 'سىز';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'تېخى ھېچنېمە نۆۋەتكە قوشۇلمىغان';

  @override
  String get syncPlayOthersCanJoinHint =>
      'بۇ گۇرۇپپا مەۋجۇت بولغاندا، باشقىلار ئۆزىنىڭ SyncPlay ئېكرانىدىن قوشۇلالايدۇ.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'نۆۋەتتىكى قويۇش لىنىيىسىنى ماسقەدەملەڭ';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'گۇرۇپپا ئۆچرەتلىرىنى يەرلىكتە ئويناۋاتقان نەرسىگە ئالماشتۇرۇڭ';

  @override
  String get syncPlayLeaveGroup => 'گۇرۇپپىدىن ئايرىلىش';

  @override
  String get syncPlayGroupQueue => 'گۇرۇپپا ئۆچرەت';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'تۈر $index';
  }

  @override
  String get syncPlayPlayNow => 'ھازىر ئويناڭ';

  @override
  String get syncPlayCreateNewGroup => 'يېڭى گۇرۇپپا قۇرۇڭ';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'قوشۇلغانلارنىڭ ھەممىسى بىلەن بىللە كۆرۈش';

  @override
  String get syncPlayGroupName => 'گۇرۇپپا ئىسمى';

  @override
  String get syncPlayDefaultGroupName => 'مېنىڭ SyncPlay گۇرۇپپىسى';

  @override
  String get syncPlayCreateGroup => 'گۇرۇپپا قۇرۇش';

  @override
  String get syncPlayAvailableGroups => 'ئىشلەتكىلى بولىدىغان گۇرۇپپىلار';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'مەۋجۇت گۇرۇپپىلار · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'گۇرۇپپا يوق';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'باشقىلار بۇ مۇلازىمېتىردا قۇرغان گۇرۇپپىلار بۇ يەردە كۆرۈنىدۇ.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay گۇرۇپپىسىغا قوشۇلۇڭ؟';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay گۇرۇپپىسىغا قوشۇلسىڭىز نۆۋەتتىكى قويۇش ئۆچرەتلىرىڭىزنىڭ ئورنىنى ئېلىشى مۇمكىن. داۋاملاشتۇرامسىز؟';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'بىر گۇرۇپپىغا قوشۇلۇش ھازىرقى قويۇش نۆۋىتىڭىزنى ئالماشتۇرۇۋېتىشى مۇمكىن.';

  @override
  String get syncPlayJoin => 'قوشۇلۇڭ';

  @override
  String get syncPlayStateIdle => 'بىكار';

  @override
  String get syncPlayStateWaiting => 'ساقلاش';

  @override
  String get syncPlayStatePaused => 'توختاپ قالدى';

  @override
  String get syncPlayStatePlaying => 'ئويناش';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay گۇرۇپپىسىغا قوشۇلدى';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay گۇرۇپپىسىدىن ئايرىلدى';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay زىيارەت قىلىش رەت قىلىندى';

  @override
  String get syncPlayAccessDeniedMessage =>
      'بۇ SyncPlay گۇرۇپپىسىدىكى بىر ياكى بىر نەچچە تۈرنى زىيارەت قىلالمايسىز. گۇرۇپپا ئىگىسىدىن كۈتۈپخانىنىڭ ئىجازىتىنى دەلىللەشنى ياكى باشقىچە ئۆچرەت تاللاشنى تەلەپ قىلىڭ.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'قويۇش $groupName بىلەن ماسقەدەملىنىۋاتىدۇ';
  }

  @override
  String get voiceSearchUnavailable => 'ئاۋازلىق ئىزدەش مۇمكىن ئەمەس.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play مەغلۇب بولدى';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'بۇ Dolby Vision ئېقىمىغا بىۋاسىتە ئويناش مەغلۇپ بولدى. مۇلازىمېتىر كودنى ئىشلىتىپ قايتا سىناڭ؟';

  @override
  String get retryWithTranscode => 'Transcode بىلەن قايتا سىناڭ';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision قوللىمايدۇ';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'بۇ ئۈسكۈنە Dolby Vision مەزمۇنىنى بىۋاسىتە يېشىپ بېرەلمەيدۇ. HDR10 چۈشۈشنى ئىشلىتىڭ ياكى مۇلازىمېتىرنىڭ كودلاشتۇرۇشىنى تەلەپ قىلىڭ.';

  @override
  String get rememberMyChoice => 'مېنىڭ تاللىشىمنى ئېسىڭىزدە تۇتۇڭ';

  @override
  String get playHdr10Fallback => 'HDR10 چۈشۈشنى ئويناڭ';

  @override
  String get requestTranscode => 'كودنى تەلەپ قىلىڭ';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# قۇر بايقالدى',
      one: '# قۇر بايقالدى',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'ھەممىنى كۆرۈڭ';

  @override
  String get noItems => 'ھېچقانداق نەرسە يوق';

  @override
  String get switchUser => 'ئىشلەتكۈچىنى ئالماشتۇرۇش';

  @override
  String get remoteControl => 'يىراقتىن كونترول قىلىش';

  @override
  String get mediaBarLoading => 'مېدىيا بالدىقىنى يۈكلەۋاتىدۇ ...';

  @override
  String get mediaBarError => 'مېدىيا بالدىقى يۈكلەنمىدى';

  @override
  String get offlineServerUnavailable =>
      'تورغا ئۇلانغان ، ئەمما نۆۋەتتىكى مۇلازىمېتىرنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get offlineNoInternet =>
      'سىز تورسىز. پەقەت چۈشۈرۈلگەن مەزمۇنلارنىلا ئىشلەتكىلى بولىدۇ.';

  @override
  String get offlineFileNotAvailable => 'ھۆججەت يوق';

  @override
  String get offlineSwitchServer => 'مۇلازىمېتىرنى ئالماشتۇرۇش';

  @override
  String get offlineSavedMedia => 'ساقلانغان مېدىيا';

  @override
  String get offlineBannerTitle => 'توردا ئەمەسسىز';

  @override
  String get offlineBannerSubtitle => 'چۈشۈرۈلمىلىرىڭىز كۆرسىتىلىۋاتىدۇ';

  @override
  String get serverUnreachableBannerTitle =>
      'مۇلازىمېتىرىڭىزغا ئۇلانغىلى بولمىدى';

  @override
  String get serverUnreachableBannerSubtitle =>
      'قايتا ئۇلانغۇچە چۈشۈرۈلمىلەردىن قويۇلىدۇ';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'يىراقتىن قويۇش';

  @override
  String castControlFailed(String error) {
    return 'ئېكرانغا يوللاش كونترولى مەغلۇپ بولدى: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind كونتروللىرى';
  }

  @override
  String get castDeviceVolume => 'ئۈسكۈنىنىڭ ھەجىمى';

  @override
  String get castVolumeUnavailable => 'ئىشلەتكىلى بولمايدۇ';

  @override
  String castStopKind(String kind) {
    return '$kind نى توختىتىش';
  }

  @override
  String get audioLabel => 'ئاۋاز';

  @override
  String get subtitlesLabel => 'ئېكران خېتى';

  @override
  String get pinConfirmTitle => 'PIN نى جەزملەشتۈرۈڭ';

  @override
  String get pinSetTitle => 'PIN نى تەڭشەڭ';

  @override
  String get pinEnterTitle => 'PIN نى كىرگۈزۈڭ';

  @override
  String get pinReenterToConfirm => 'جەزملەشتۈرۈش ئۈچۈن PIN نى قايتا كىرگۈزۈڭ';

  @override
  String pinEnterNDigit(int length) {
    return '$length خانىلىق PIN كىرگۈزۈڭ';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'ئۆزىڭىزنىڭ $length خانىلىق PIN كودىنى كىرگۈزۈڭ';
  }

  @override
  String get kidsMode => 'بالىلار ھالىتى';

  @override
  String get kidsModeSubtitle =>
      'ئەپنى ئاددىيلاشتۇرۇپ، چىقىشنى PIN بىلەن قۇلۇپلاش';

  @override
  String get kidsModeExit => 'بالىلار ھالىتىدىن چىقىش';

  @override
  String get kidsModeExitSubtitle =>
      'تولۇق ئەپنى ئەسلىگە قايتۇرۇش ئۈچۈن PIN كودىڭىزنى كىرگۈزۈڭ';

  @override
  String get kidsModeNoPin =>
      'بۇ ئۈسكۈنىدە بالىلار ھالىتى PIN كودى يوق، شۇڭا ئۇ داۋاملىق ئاكتىپ تۇرىدۇ. ئەپ سانلىق مەلۇماتلىرىنى تازىلىسىڭىز تاقىلىدۇ.';

  @override
  String get kidsShowsTitle => 'مېنىڭ يۈرۈشلۈكلىرىم';

  @override
  String get kidsShowsSayIt => 'سۆزلەڭ';

  @override
  String get kidsShowsSpellIt => 'ھەرپلەپ يېزىڭ';

  @override
  String get kidsShowsEmpty => 'بۇ يەردە تېخى يۈرۈشلۈك يوق';

  @override
  String get kidsSpellPickLetter => 'بىر ھەرپ تاللاڭ';

  @override
  String kidsSpellNoMatch(String letters) {
    return '«$letters» دېگەن ھېچنېمە يوق';
  }

  @override
  String get kidsSpellTryAnother =>
      'باشقا ھەرپ سىناپ باق ياكى مۇنۇلاردىن بىرىنى تاللا';

  @override
  String get kidsMoviesTitle => 'مېنىڭ كىنولىرىم';

  @override
  String get kidsMoviesEmpty => 'بۇ يەردە تېخى كىنو يوق';

  @override
  String get kidsGamesTitle => 'مېنىڭ ئويۇنلىرىم';

  @override
  String get kidsGamesEmpty => 'بۇ يەردە تېخى ئويۇن يوق';

  @override
  String kidsHomeGreeting(String name) {
    return 'سالام، $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names دىن سوراش';
  }

  @override
  String get kidsModeAskSubtitle =>
      'بالىلار ھالىتىنى تاقاش ئۈچۈن ئۇلارغا ئۇچۇر ئەۋەتىدۇ';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ياكى $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names دىن جاۋاب كۈتۈلۈۋاتىدۇ';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title ماقۇل دېدى';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ھازىرچە بولمايدۇ دېدى';
  }

  @override
  String get kidsModeAskEnded =>
      'ھېچكىم جاۋاب بەرمىدى. كېيىنرەك يەنە سوراپ باقساڭ بولىدۇ.';

  @override
  String get kidsModeAskFailed => 'ئۇچۇر يېتىپ بارمىدى. قايتا سىناپ باق.';

  @override
  String kidsAskTitle(String name) {
    return '$name بالىلار ھالىتىدىن چىقماقچى';
  }

  @override
  String kidsAskBody(String name) {
    return 'تەستىقلىسىڭىز، $name ئىشلىتىۋاتقان ئۈسكۈنىدە بالىلار ھالىتى تاقىلىدۇ.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name ئۈچۈن بالىلار ھالىتى تاقىلىۋاتىدۇ';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name ئۈچۈن بالىلار ھالىتى داۋاملىق ئوچۇق تۇرىدۇ';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ئاللىبۇرۇن جاۋاب بەردى';
  }

  @override
  String get kidsAskGone => 'بۇ ئىلتىماس ئاخىرلاشتى';

  @override
  String get kidsAskInKidsMode =>
      'بۇ ئۈسكۈنە بالىلار ھالىتىدە بولغاچقا، چوڭلار ئۆز ئۈسكۈنىسىدە جاۋاب بېرىشى كېرەك.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name غا ئالمىشىش ئۈچۈن بالىلار ھالىتى PIN نومۇرىنى كىرگۈزۈڭ';
  }

  @override
  String get kidsPlayerWords => 'ئېكراندىكى خەتلەر';

  @override
  String get kidsPlayerAlmostDone => 'تۈگەي دەپ قالدى!';

  @override
  String get pinIncorrect => 'PIN خاتا';

  @override
  String pinTryAgainIn(String wait) {
    return 'سىناش قېتىم سانى بەك كۆپ. $wait دىن كېيىن قايتا سىناڭ.';
  }

  @override
  String get pinMismatch => 'PIN ماس كەلمەيدۇ';

  @override
  String get pinForgot => 'PIN نى ئۇنتۇپ قالدىڭىزمۇ؟';

  @override
  String get pinClear => 'تازىلاش';

  @override
  String get pinBackspace => 'ئۆچۈرۈش كۇنۇپكىسى';

  @override
  String get quickConnectAuthorized => 'Quick Connect تەلىپى تەستىقلاندى.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect كودى ئىناۋەتسىز ياكى ۋاقتى ئۆتكەن.';

  @override
  String get quickConnectNotSupported =>
      'بۇ مۇلازىمېتىر Quick Connect نى قوللىمايدۇ.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect كودىنى تەستىقلاش مەغلۇپ بولدى.';

  @override
  String get quickConnectDisabled => 'بۇ مۇلازىمېتىردا Quick Connect تاقالغان.';

  @override
  String get quickConnectForbidden =>
      'ھېساباتىڭىز بۇ Quick Connect تەلىپىنى تەستىقلىيالمايدۇ.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect كودى تېپىلمىدى. يېڭى كود سىناڭ.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect مەغلۇپ بولدى: $message';
  }

  @override
  String get quickConnectEnterCode => 'كود كىرگۈزۈڭ';

  @override
  String get quickConnectAuthorize => 'ھوقۇق بېرىش';

  @override
  String remoteCommandFailed(String error) {
    return 'بۇيرۇق مەغلۇپ بولدى: $error';
  }

  @override
  String get remoteControlTitle => 'يىراقتىن كونترول قىلىش';

  @override
  String get remoteFailedToLoadSessions => 'ئولتۇرۇشنى يۈكلىيەلمىدى';

  @override
  String get remoteNoSessions => 'كونترول قىلغىلى بولىدىغان يىغىن يوق';

  @override
  String get remoteStartPlayback => 'باشقا ئۈسكۈنىدە قويۇشنى باشلاڭ';

  @override
  String get unknownUser => 'نامەلۇم';

  @override
  String get unknownItem => 'نامەلۇم';

  @override
  String get remoteNothingPlaying => 'بۇ ئولتۇرۇشتا ھېچ نەرسە ئوينىمايدۇ';

  @override
  String get castingStarted => 'تاللانغان ئۈسكۈنىدە قۇيۇش باشلاندى';

  @override
  String castingFailed(String error) {
    return 'ئېكرانغا يوللاشنى باشلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get noRemoteDevices => 'يىراقتىن قويۇش ئۈسكۈنىسى يوق.';

  @override
  String get noRemoteDevicesIos =>
      'يىراقتىن قويۇش ئۈسكۈنىسى يوق.\n\nIOS دا ، تەقلىدلىگۈچتە AirPlay نىشانلىرى يوق بولۇشى مۇمكىن.';

  @override
  String get trackActionPlayNext => 'كېيىنكى ئوينى';

  @override
  String get trackActionViewDetails => 'تەپسىلاتلارنى كۆرۈش';

  @override
  String get trackActionAddToQueue => 'ئۆچرەتكە قوشۇڭ';

  @override
  String get trackActionAddToPlaylist => 'قويۇش تىزىملىكىگە قوشۇڭ';

  @override
  String get trackActionCancelDownload => 'چۈشۈرۈشنى ئەمەلدىن قالدۇرۇڭ';

  @override
  String get trackActionDeleteFromPlaylist => 'قويۇش تىزىملىكىدىن ئۆچۈرۈڭ';

  @override
  String get trackActionMoveUp => 'يۆتكەڭ';

  @override
  String get trackActionMoveDown => 'تۆۋەنگە يۆتكەڭ';

  @override
  String get trackActionRemoveFromFavorites => 'ياقتۇرىدىغانلاردىن ئۆچۈرۈڭ';

  @override
  String get trackActionAddToFavorites => 'ياقتۇرىدىغانلارغا قوشۇڭ';

  @override
  String get trackActionGoToAlbum => 'ئالبۇمغا بېرىڭ';

  @override
  String get trackActionGoToArtist => 'سەنئەتكارغا بېرىڭ';

  @override
  String trackActionDownloading(String name) {
    return '$name چۈشۈرۈلۈۋاتىدۇ...';
  }

  @override
  String get trackActionDeletedFile => 'چۈشۈرۈلگەن ھۆججەت ئۆچۈرۈلدى';

  @override
  String get trackActionDeleteFileFailed => 'چۈشۈرۈلگەن ھۆججەتنى ئۆچۈرەلمىدى';

  @override
  String get shuffleBy => 'تەرتىپسىز قويۇش ئاساسى';

  @override
  String get shuffleLibrary => 'مېدىيا ئامبىرى';

  @override
  String get shuffleGenre => 'ژانىر';

  @override
  String get posterDisplayTitle => 'كۆرسىتىش';

  @override
  String get posterImageType => 'رەسىم تىپى';

  @override
  String get imageTypePoster => 'پوستېر';

  @override
  String get imageTypeThumbnail => 'كىچىك كۆرۈنۈش';

  @override
  String get imageTypeBanner => 'بايراق';

  @override
  String get playlistAddFailed => 'قويۇش تىزىملىكىگە قوشۇلمىدى';

  @override
  String get playlistCreateFailed => 'قويۇش تىزىملىكى قۇرالمىدى';

  @override
  String get playlistNew => 'يېڭى قويۇش تىزىملىكى';

  @override
  String get playlistCreate => 'قۇرۇش';

  @override
  String get playlistCreateNew => 'يېڭى قويۇش تىزىملىكى قۇرۇش';

  @override
  String get playlistNoneFound => 'قويغۇچ تىزىملىكى تېپىلمىدى';

  @override
  String get addToPlaylist => 'قويۇش تىزىملىكىگە قوشۇڭ';

  @override
  String get removeFromPlaylist => 'قويۇش تىزىملىكىدىن چىقىرىش';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$item نى $playlist دىن چىقىرىۋېتەمسىز؟';
  }

  @override
  String get removeFromPlaylistFailed =>
      'قويۇش تىزىملىكىدىن چىقىرىۋەتكىلى بولمىدى';

  @override
  String get lyricsNotAvailable => 'تېكىست يوق';

  @override
  String get upNext => 'كېيىنكىسى';

  @override
  String get playNext => 'كېيىنكى ئوينى';

  @override
  String get stillWatchingContent => 'قويۇش توختىتىلدى. ھازىرمۇ كۆرۈۋاتامسىز؟';

  @override
  String get stillWatchingStop => 'توختىتىش';

  @override
  String get stillWatchingContinue => 'داۋاملاشتۇر';

  @override
  String skipSegment(String segment) {
    return '$segment دىن ئاتلاش';
  }

  @override
  String get liveTv => 'بىۋاسىتە تېلېۋىزىيە';

  @override
  String get continueWatchingAndNextUp => 'داۋاملىق كۆرۈش ۋە كېيىنكى باسقۇچ';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'چۈشۈرۈلۈۋاتىدۇ $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName چۈشۈرۈلۈۋاتىدۇ';
  }

  @override
  String get nextEpisode => 'كېيىنكى بۆلۈم';

  @override
  String get moreFromThisSeason => 'بۇ پەسىلدىن تېخىمۇ كۆپ';

  @override
  String get playerTooltipPlaybackSpeed => 'قويۇش سۈرئىتى';

  @override
  String get playerTooltipCastControls => 'كونترول كونتروللىرى';

  @override
  String get playerTooltipPlaybackQuality => 'بىت نىسبىتى';

  @override
  String get playerTooltipEnterFullscreen => 'پۈتۈن ئېكراننى كىرگۈزۈڭ';

  @override
  String get playerTooltipExitFullscreen => 'پۈتۈن ئېكراندىن چىقىڭ';

  @override
  String get playerTooltipFloatOnTop => 'ئۈستىدە لەيلەپ تۇرۇڭ';

  @override
  String get playerTooltipExitFloatOnTop => 'ئۈستىدىكى لەيلىمىنى چەكلەڭ';

  @override
  String get playerTooltipPictureInPicture => 'رەسىم ئىچىدە رەسىم';

  @override
  String get playerTooltipExitPictureInPicture => 'رەسىم ئىچىدە رەسىمدىن چىقىش';

  @override
  String get playerPlayingInPictureInPicture =>
      'رەسىم ئىچىدە رەسىمدە قويۇلۇۋاتىدۇ';

  @override
  String get playerTooltipLockLandscape => 'قۇلۇپ مەنزىرىسى';

  @override
  String get playerTooltipUnlockOrientation => 'ئايلىنىشقا يول قويۇڭ';

  @override
  String get playerTooltipPrevious => 'ئالدىنقى';

  @override
  String get playerTooltipSeekBack => 'قايتا ئىزدەڭ';

  @override
  String get playerTooltipSeekForward => 'ئالدىغا قاراپ بېقىڭ';

  @override
  String get playerTooltipMinimize => 'قويغۇچنى كىچىكلىتىش';

  @override
  String get miniPlayerOpenPlayer => 'قويغۇچنى ئېچىش';

  @override
  String get contextMenuMarkWatched => 'كۆزىتىلگەندەك بەلگە';

  @override
  String get contextMenuMarkUnwatched => 'كۆزىتىلمىگەن دەپ بەلگە قويۇڭ';

  @override
  String get contextMenuAddToFavorites => 'ياقتۇرىدىغانلارغا قوشۇڭ';

  @override
  String get contextMenuRemoveFromFavorites => 'ياقتۇرىدىغانلاردىن ئۆچۈرۈڭ';

  @override
  String get contextMenuGoToSeason => 'پەسىلگە ئۆتۈش';

  @override
  String get contextMenuGoToSeries => 'يۈرۈشلۈككە بېرىڭ';

  @override
  String get contextMenuHideFromContinueWatching =>
      'كۆرۈشنى داۋاملاشتۇرۇشتىن يوشۇرۇش';

  @override
  String get contextMenuHideFromNextUp => 'كېيىنكىسىدىن يوشۇرۇش';

  @override
  String get contextMenuAddToCollection => 'توپلامغا قوشۇش';

  @override
  String get contextMenuRemoveFromCollection => 'توپلامدىن چىقىرىش';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$item نى $collection توپلىمىدىن چىقىرامسىز؟ بۇ تۈر كۈتۈپخانىڭىزدا ساقلىنىپ قالىدۇ.';
  }

  @override
  String get removeFromCollectionFailed => 'توپلامدىن چىقىرىۋەتكىلى بولمىدى';

  @override
  String get settingsAdministrationSubtitle =>
      'مۇلازىمېتىر باشقۇرۇش تاختىسىغا كىرىڭ';

  @override
  String get settingsDynamicContent => 'ھەرىكەتچان مەزمۇن';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar ۋە كۆرۈنۈش قاپلاش';

  @override
  String get settingsAboutSubtitle =>
      'ئەپ نۇسخىسى ، قانۇنىي ئۇچۇرلار ۋە ئىناۋەت';

  @override
  String get settingsSortServersBy => 'مۇلازىمېتىرلارنى تەرتىپلەش';

  @override
  String get settingsLastUsed => 'ئاخىرقى قېتىم ئىشلىتىلگەن';

  @override
  String get settingsAlphabetical => 'ئېلىپبە';

  @override
  String get settingsAllowSelfSignedCerts =>
      'ئۆزى ئىمزالانغان گۇۋاھنامىلەرگە يول قويۇش';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'ئۆزى ئىمزالانغان ياكى شەخسىي CA TLS گۇۋاھنامىسى ئىشلىتىدىغان مۇلازىمېتىرلارغا ئىشىنىدۇ. پەقەت ئۆزىڭىز باشقۇرىدىغان مۇلازىمېتىرلار ئۈچۈنلا قوزغىتىڭ. بۇ بارلىق ئۇلىنىشلاردا گۇۋاھنامە دەلىللەشنى تاقايدۇ.';

  @override
  String get untrustedServerCertificate =>
      'بۇ مۇلازىمېتىرنىڭ گۇۋاھنامىسى ئىشەنچلىك ئەمەس. ئەگەر ئۇ ئۆزىڭىزنىڭ مۇلازىمېتىرى بولۇپ، ئۆز-ئۆزىگە ئىمزا قويغان ياكى شەخسىي گۇۋاھنامە ئىشلەتسە، بۇ يەردە ئۇنىڭغا رۇخسەت قىلالايسىز.';

  @override
  String get clientCertTitle => 'خېرىدار گۇۋاھنامىسى';

  @override
  String clientCertHost(String host) {
    return '$host ئۈچۈن گۇۋاھنامە';
  }

  @override
  String get clientCertChooseFile => 'ھۆججەت تاللاش';

  @override
  String get clientCertPassword => 'گۇۋاھنامە پارولى';

  @override
  String get clientCertStartUpload => 'تېلېفوندىن ئەۋەتىش';

  @override
  String get clientCertUploadHint =>
      'تېلېفونىڭىز بىلەن بۇ كودنى سىكانىرلاڭ ياكى توركۆرگۈچتە بۇ ئادرېسنى ئېچىڭ، ئاندىن ھۆججەتنى تاللاپ پارولىنى كىرگۈزۈڭ.';

  @override
  String get clientCertStopUpload => 'كۈتۈشنى توختىتىش';

  @override
  String get clientCertNoFileData => 'ھۆججەتنى ئوقۇغىلى بولمىدى. قايتا سىناڭ.';

  @override
  String get clientCertPickFailed => 'ھۆججەت تاللىغۇچنى ئاچقىلى بولمىدى.';

  @override
  String get clientCertUploadFailed =>
      'يۈكلەش بېتىنى قوزغاتقىلى بولمىدى. قايتا سىناڭ.';

  @override
  String get clientCertNoSecureStorage =>
      'بۇ ئۈسكۈنىدە بىخەتەر ساقلاش بوشلۇقى يوق، شۇڭا گۇۋاھنامىنى ساقلىغىلى بولمايدۇ. Linux دا libsecret نى قاچىلاپ قايتا سىناڭ.';

  @override
  String get clientCertDecodeFailed =>
      'بۇ ھۆججەتنى گۇۋاھنامە سۈپىتىدە ئوقۇغىلى بولمىدى. ئۇنىڭ .p12 ياكى .pfx ھۆججىتى ئىكەنلىكىگە كاپالەتلىك قىلىڭ.';

  @override
  String get clientCertWrongPassword => 'بۇ پارول گۇۋاھنامىنى ئاچالمايدۇ.';

  @override
  String get clientCertRequired =>
      'بۇ مۇلازىمېتىرغا خېرىدار گۇۋاھنامىسى (mTLS) لازىم. داۋاملاشتۇرۇش ئۈچۈن بۇ ئادرېسقا بىرنى قوشۇڭ.';

  @override
  String clientCertExpired(String date) {
    return 'بۇ مۇلازىمېتىر گۇۋاھنامىسىنىڭ ۋاقتى $date كۈنى ئۆتۈپ كەتكەن. داۋاملاشتۇرۇش ئۈچۈن ئۇنى ئالماشتۇرۇڭ.';
  }

  @override
  String get clientCertAddButton => 'خېرىدار گۇۋاھنامىسى قوشۇش';

  @override
  String get settingsClientCertificates => 'خېرىدار گۇۋاھنامىلىرى';

  @override
  String get settingsClientCertificatesSubtitle =>
      'بۇ ئەپ گۇۋاھنامە تەلەپ قىلىدىغان مۇلازىمېتىرلارغا تەمىنلەيدىغان گۇۋاھنامىلەر (mTLS)';

  @override
  String get clientCertSubject => 'ئىگىسى';

  @override
  String clientCertExpires(String date) {
    return '$date دا ۋاقتى توشىدۇ';
  }

  @override
  String get clientCertReplace => 'ئالماشتۇرۇش';

  @override
  String get clientCertAdd => 'گۇۋاھنامە قوشۇش';

  @override
  String get clientCertAddHostPrompt =>
      'قايسى مۇلازىمېتىر ئادرېسىغا گۇۋاھنامە لازىم؟';

  @override
  String get itemBlockedByParentalControls => 'بۇنى كۆرگىلى بولمايدۇ';

  @override
  String get blockedRatingsCeilingHint =>
      'بىر دەرىجىنى چەكلىسىڭىز، ئۇنىڭدىن يۇقىرى بارلىق دەرىجىلەرمۇ چەكلىنىدۇ.';

  @override
  String get blockedRatingsUnrankedSection => 'پەقەت ئۆزىنىلا چەكلەيدۇ';

  @override
  String get settingsHomePage => 'باش بەت';

  @override
  String get settingsTwentyFourHourClock => '24 سائەتلىك سائەت';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'سائەت كۆرسىتىلگەن يەردە 24 سائەت ۋاقىت فورماتىنى ئىشلىتىڭ';

  @override
  String get settingsDateFormat => 'چېسلا فورماتى';

  @override
  String get settingsDateFormatDescription =>
      'كالېندار ۋە تارقىتىلغان چېسلالار ئۈچۈن ئاي-كۈن، كۈن-ئاي ياكى تىل رايونى سۈكۈتتىكىسىنى تاللاڭ';

  @override
  String get dateFormatSystem => 'تىل رايونى سۈكۈتتىكىسى';

  @override
  String get dateFormatMonthDay => 'ئاي / كۈن (نويابىر 10)';

  @override
  String get dateFormatDayMonth => 'كۈن / ئاي (10 نويابىر)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'يولباشچى ستونىدا ئالماشتۇرۇش كۇنۇپكىسىنى كۆرسىتىڭ';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'يولباشچى ستونىدا ژانىر كۇنۇپكىسىنى كۆرسىتىڭ';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'يولباشچى ستونىدا ياقتۇرىدىغان كۇنۇپكىنى كۆرسىتىڭ';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'مۇلازىمېتىردا بىۋاسىتە تېلېۋىزىيە كۈتۈپخانىسى بولغاندا يېتەكلەش بالدىقىدا بىۋاسىتە تېلېۋىزىيە كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'يولباشچى ستونىدىكى كۈتۈپخانىلار كۇنۇپكىسىنى كۆرسەت';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Seerr كۇنۇپكىسىنى يولباشچى بالداقتا كۆرسىتىش';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'ئۈستى يولباشچى بالداقتا تېكىست خەتلىرىنى ھەمىشە كۆرسىتىش';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ھەر بىر كۈتۈپخانىنىڭ باش بېتىنىڭ كۆرۈنۈشىنى توغرىلاڭ. ئۆزگەرتىشنىڭ كۈچكە ئىگە بولۇشى ئۈچۈن Moonfin نى قايتا قوزغىتىڭ.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'مېدىيا بالدىقى ۋە يەرلىك ئالدىن كۆرۈشلەر';

  @override
  String get settingsVisualOverlays => 'كۆرۈنۈش قاپلىمىلىرى';

  @override
  String get settingsSeasonalSurprise => 'پەسىل خاراكتېرلىك ھەيران قېلىش';

  @override
  String get useNativeEmulator => 'ئەسلىي تەقلىدلىگۈچ';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS تور قويغۇچىنىڭ ئورنىغا ئەسلىي يادرولار بىلەن ئويۇن ئويناش';

  @override
  String get emulatorCores => 'تەقلىدلىگۈچ يادرولىرى';

  @override
  String get emulatorCoresSubtitle =>
      'ئويۇنلارنى ئەسلىي ھالەتتە ئويناش ئۈچۈن سىستېمىلارنى چۈشۈرۈش';

  @override
  String get emulatorCoresDescription =>
      'قايسى سىستېمىلارنى قاچىلاشنى تاللاڭ. يادرولار libretro تۈرى تەرىپىدىن تەمىنلىنىدۇ ۋە ئويۇنلارنىڭ توركۆرگۈچ كۆرۈنۈشىدە ئەمەس، بەلكى ئەسلىي ھالەتتە ئىجرا بولۇشىغا يول قويىدۇ.';

  @override
  String get emulatorCoreDownloading => 'چۈشۈرۈش';

  @override
  String get emulatorCoreUnavailable => 'بۇ ئۈسكۈنىدە ئىشلەتكىلى بولمايدۇ';

  @override
  String get emulatorCoreDownloadFailed =>
      'يادرونى چۈشۈرگىلى بولمىدى. تور ئۇلىنىشىڭىزنى تەكشۈرۈپ قايتا سىناڭ.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system تەڭشەكلىرىنى سۈكۈتتىكى ھالىتىگە قايتۇرۇش';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'تەڭشەكلەر سۈكۈتتىكى ھالىتىگە قايتۇرۇلدى.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'تەڭشەكلەرنى ئەسلىگە قايتۇرغىلى بولمىدى. تور ئۇلىنىشىڭىزنى تەكشۈرۈپ قايتا سىناڭ.';

  @override
  String get downloadedGames => 'چۈشۈرۈلگەن ئويۇنلار';

  @override
  String get downloadedGamesSubtitle =>
      'ئويۇن ھۆججەتلىرى ئىگىلىگەن بوشلۇقنى بوشىتىش';

  @override
  String get downloadedGamesDescription =>
      'ئويۇنلار ئوينىلىشتىن بۇرۇن بۇ ئۈسكۈنىگە كۆچۈرۈلىدۇ. بوشلۇق بوشىتىش ئۈچۈن ئويناپ بولغان ئويۇنلارنى چىقىرىۋېتىڭ. ساقلانمىلار مۇلازىمېتىردا ساقلىنىدۇ ۋە ئۆچۈرۈلمەيدۇ.';

  @override
  String get downloadedGamesEmpty => 'بۇ ئۈسكۈنىگە تېخى ئويۇن چۈشۈرۈلمىدى.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count ئويۇن، $size';
  }

  @override
  String get removeAllDownloadedGames => 'ھەممىسىنى چىقىرىۋېتىش';

  @override
  String removeDownloadedGameConfirm(String title) {
    return '$title نى بۇ ئۈسكۈنىدىن چىقىرىۋېتەمسىز؟ كېيىنكى قېتىم ئوينىغاندا ئۇ قايتا چۈشۈرۈلىدۇ.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'چۈشۈرۈلگەن بارلىق ئويۇنلارنى بۇ ئۈسكۈنىدىن چىقىرىۋېتەمسىز؟ كېيىنكى قېتىم ئوينىغاندا ئۇلار قايتا چۈشۈرۈلىدۇ.';

  @override
  String get settingsHigh => 'ئېگىز';

  @override
  String get settingsLow => 'تۆۋەن';

  @override
  String get settingsCustomPath => 'ئىختىيارى يول';

  @override
  String get settingsEnterDownloadFolderPath =>
      'چۈشۈرۈش قىسقۇچ يولىنى كىرگۈزۈڭ';

  @override
  String get settingsConcurrentDownloads => 'ماس قەدەملىك چۈشۈرۈش';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'بىراقلا چۈشۈرەلەيدىغان ئەڭ كۆپ تۈر.';

  @override
  String get settingsAppInfo => 'ئەپ ئۇچۇرى';

  @override
  String get settingsReportAnIssue => 'مەلۇم بىر مەسىلىنى دوكلات قىلىڭ';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHub دا مەسىلە ئىز قوغلىغۇچنى ئېچىڭ';

  @override
  String get settingsJoinDiscord => 'Discord غا قوشۇلۇڭ';

  @override
  String get settingsJoinDiscordSubtitle => 'مەھەللە بىلەن پاراڭلىشىڭ';

  @override
  String get settingsJoinTheDiscord => 'Discord غا قوشۇلۇڭ';

  @override
  String get settingsSupportMoonfin => 'Moonfin نى قوللاڭ';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'ئىجادىيەتچىگە بىر چىنە قەھۋە ئىئانە قىلىڭ';

  @override
  String get settingsLegal => 'قانۇنىي ئۇچۇرلار';

  @override
  String get settingsLicenses => 'ئىجازەتنامە';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'ئوچۇق كودلۇق ئىجازەتنامە ئۇقتۇرۇشى';

  @override
  String get settingsPrivacyPolicy => 'مەخپىيەتلىك تۈزۈمى';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin سانلىق مەلۇماتلىرىڭىزنى قانداق بىر تەرەپ قىلىدۇ';

  @override
  String get settingsCheckForUpdates => 'يېڭىلانمىلارنى تەكشۈرۈڭ';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Moonfin نىڭ ئەڭ يېڭى تارقىتىلغانلىقىنى تەكشۈرۈڭ';

  @override
  String get settingsBoth => 'ھەر ئىككىلىسى';

  @override
  String get settingsShuffleContentTypeFilter => 'Shuffle مەزمۇن تىپى سۈزگۈچ';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ئاۋاز يولى ، بىر تەرەپ قىلىش ۋە ئۆتكەلدىن ئۆتۈش تاللانمىلىرى';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'ئاپتوماتىك قويۇش ۋە تەرتىپلەش';

  @override
  String get settingsSyncplaySubtitle =>
      'گۇرۇپپا يىغىنلىرىنىڭ ماس قەدەملىك لوگىكىسى';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Intros ۋە Outros نى ئاتلاپ ئۆتۈپ كېتەمسىز؟';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment بۆلەكلىرى';
  }

  @override
  String get settingsMediaSegmentCountdown => 'مېدىيا بۆلىكى تەتۈر ساناش';

  @override
  String get settingsProgressBar => 'ئىلگىرىلەش بالدىقى';

  @override
  String get settingsTimer => 'ۋاقىت ساناقچىسى';

  @override
  String get settingsNone => 'يوق';

  @override
  String get settingsSkipButtonAutoHide =>
      'ئاتلاش كۇنۇپكىسىنى ئاپتوماتىك يوشۇرۇش';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'بىر نەچچە سېكۇنتتىن كېيىن باشلىنىشنى ۋە ئاخىرىنى ئاتلاش كۇنۇپكىسىنى ئاپتوماتىك يوشۇرىدۇ.';

  @override
  String get settingsPromptUser => 'تېز ئىشلەتكۈچى';

  @override
  String get settingsSkip => 'ئاتلاش';

  @override
  String get settingsDoNothing => 'ھېچ ئىش قىلماڭ';

  @override
  String get settingsMaxBitrateDescription =>
      'ئاقما بىتنى قاپلاڭ. بۇ چەكتىن يۇقىرى مەزمۇنلار ماسلاشتۇرۇلىدۇ.';

  @override
  String get settingsMaxResolutionDescription =>
      'قويغۇچ تەلەپ قىلىدىغان ئەڭ چوڭ ئېنىقلىقنى چەكلەڭ. تېخىمۇ يۇقىرى ئېنىقلىقتىكى مەزمۇنلار كودلىنىدۇ.';

  @override
  String get settingsPlayerZoomDescription =>
      'سىننى ئېكرانغا قانداق ماسلاشتۇرۇش كېرەك.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'قويۇش ماتورى (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'ئاندىرويىد تېلېۋىزور ئۈسكۈنىلىرىدە سۈكۈتتىكى قويۇش ماتورىنى تاللاڭ. كېيىنكى قېتىملىق قويۇش يىغىنىغا ئۆزگەرتىشلەر قوللىنىلىدۇ.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (تەۋسىيە قىلىنغان)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (مىراس)';

  @override
  String get settingsRedetectDisplay => 'ئېكراننى قايتا بايقاش';

  @override
  String get settingsRedetectDisplayDescription =>
      'تېلېۋىزورنىڭ قايسى HDR فورماتلىرىنى قوللايدىغانلىقىنى قايتا سوراڭ. ئەگەر تېلېۋىزور ياكى قوبۇللىغۇچ كېيىن ئېچىلغانلىقتىن Dolby Vision ياكى HDR10 مەزمۇنلىرى كود ئايلاندۇرۇلۇۋاتقان بولسا، بۇنى ئىشلىتىڭ.';

  @override
  String get settingsDisplayIsSdr => 'تېلېۋىزورۇم HDR ئەمەس';

  @override
  String get settingsDisplayIsSdrDescription =>
      'بۇ ئېكراننىڭ HDR قوللايدىغانلىقىنى بىلدۈرۈشنى توختىتىڭ. پەقەت بايقاش نەتىجىسى تېلېۋىزورىڭىز ئەمەلىيەتتە كۆرسىتەلمەيدىغان HDR نى داۋاملىق كۆرسىتىۋەرگەندىلا بۇنى ئىشلىتىڭ.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'ئېكران قايتا بايقالدى: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'ھېچقانداق HDR فورماتى بايقالمىدى';

  @override
  String get settingsDisplayMarkedSdr => 'ئېكران SDR دەپ ساقلاندى';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision چۈشۈش';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision كودلاش ئۈسكۈنىسى بولمىغان ئۈسكۈنىلەردە Dolby Vision ماۋزۇسىنىڭ ھەرىكىتى.';

  @override
  String get settingsAskEachTime => 'ھەر قېتىم سوراڭ';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 چۈشۈشنى ياخشى كۆرۈڭ';

  @override
  String get settingsPreferServerTranscode =>
      'مۇلازىمېتىرنىڭ كود نومۇرىنى تاللاڭ';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision ئارخىپى 7 بىۋاسىتە ئويۇن';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision ئارخىپى 7 كۈچەيتمە قەۋەت ئېقىمىنىڭ بىۋاسىتە ئوينىشى كېرەكلىكىنى كونترول قىلىدۇ.';

  @override
  String get settingsAutoAftkrtEnabled => 'ئاپتوماتىك';

  @override
  String get settingsEnabledOnThisDevice => 'قوزغىتىلغان';

  @override
  String get settingsDisabledPreferTranscode => 'تاقاق';

  @override
  String get settingsResumeRewindDescription =>
      'قويۇشنى ئەسلىگە كەلتۈرگەندە (داۋاملىق كۆرۈشنى ياكى مېدىيا تۈر بېتىدىن) ، قانچە سېكۇنتنى قايتۇرۇش كېرەك؟';

  @override
  String get settingsUnpauseRewindDescription =>
      'ۋاقىتلىق توختىتىش كۇنۇپكىسىنى باسقاندىن كېيىن قايتا ئويناشنى ئەسلىگە كەلتۈرگەندە ، قانچە سېكۇنت قايتىشى كېرەك؟';

  @override
  String get settingsSkipBackLengthDescription =>
      'كەينىگە قايتۇرۇش كۇنۇپكىسىنى باسقاندىن كېيىن قانچە سېكۇنت كەينىگە سەكرىگىلى بولىدۇ.';

  @override
  String get settingsOneSecond => '1 سېكۇنت';

  @override
  String get settingsThreeSeconds => '3 سېكۇنت';

  @override
  String get settingsFortyFiveSeconds => '45 سېكۇنت';

  @override
  String get settingsSixtySeconds => '60 سېكۇنت';

  @override
  String get settingsSkipForwardLengthDescription =>
      'تېز ئىلگىرىلەش كۇنۇپكىسىنى باسقاندىن كېيىن قانچە سېكۇنت سەكرەش.';

  @override
  String get settingsHideControlsAfter => 'كونتروللارنى يوشۇرۇش ۋاقتى';

  @override
  String get settingsHideControlsAfterDescription =>
      'ئاخىرقى قېتىم كۇنۇپكا باسقان، ئېكرانغا تەگكەن ياكى مائۇسنى يۆتكىگەندىن كېيىن، قويغۇچ كونتروللىرىنىڭ ئېكراندا قانچىلىك ۋاقىت كۆرۈنۈپ تۇرىدىغانلىقى.';

  @override
  String get settingsHdrControlsDimming => 'HDR دا كونتروللارنى غۇۋالاشتۇرۇش';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'ئاق رەڭ HDR سىن يېنىدا خېلىلا يورۇق كۆرۈنىدۇ، شۇڭا سىن قويۇلۇۋاتقاندا قويغۇچ كونتروللىرى مۇشۇنچىلىك غۇۋالىشىدۇ.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 دىن سىرتقى كود يەشكۈچ';

  @override
  String get settingsCinemaMode => 'كىنوخانا ھالىتى';

  @override
  String get settingsCinemaModeSubtitle =>
      'ئاساسلىق ئىقتىداردىن بۇرۇن يول باشلاش / ئالدىن ئويناش';

  @override
  String get settingsCinemaModeEpisodes => 'قىسىملار ئۈچۈن Cinema Mode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'يۈرۈشلۈك قىسىملىرىدىن بۇرۇنمۇ ئالدى قىستۇرما سىن قويۇش';

  @override
  String get settingsNextUpDisplayDescription =>
      'كېڭەيتىلگەن بۆلەك سەنئەت ئەسەرلىرى ۋە تەسۋىرلىرى تولۇق كارتىنى كۆرسىتىدۇ. Minimal ئىخچام تەتۈر ساناقنى كۆرسىتىدۇ. چەكلەنگەنلەر ئەسكەرتىشنى پۈتۈنلەي يوشۇرىدۇ.';

  @override
  String get settingsShort => 'قىسقا';

  @override
  String get settingsLong => 'ئۇزۇن';

  @override
  String get settingsVeryLong => 'بەك ئۇزۇن';

  @override
  String get settingsVideoStartDelay => 'سىن باشلىنىش كېچىكتۈرۈشى';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'بىۋاسىتە تېلېۋىزىيەنى بىۋاسىتە قويۇش';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'نەق مەيدان تېلېۋىزىيە ئۈچۈن بىۋاسىتە قويۇشنى قوزغىتىڭ';

  @override
  String get settingsOpenGroups => 'گۇرۇپپىلارنى ئېچىڭ';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay گۇرۇپپىسىنى قۇرۇش ، قوشۇش ياكى باشقۇرۇش';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay قوزغىتىلدى';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'گۇرۇپپا كۆرۈش ئىقتىدارىنى قوزغىتىڭ';

  @override
  String get settingsSyncplayButton => 'SyncPlay كۇنۇپكىسى';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'يولباشچى ستونىدا SyncPlay كۇنۇپكىسىنى كۆرسەت';

  @override
  String get settingsSyncplayAdvancedCorrection => 'ئالىي تۈزىتىش';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'ئىنچىكە ماس قەدەملىك لوگىكىنى قوزغىتىڭ';

  @override
  String get settingsSyncplaySyncCorrection => 'ماسقەدەملەش';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ماس قەدەمدە تۇرۇش ئۈچۈن قويۇشنى ئاپتوماتىك تەڭشەڭ';

  @override
  String get settingsSyncplaySpeedToSync => 'ماسقەدەملەش';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'ماس قەدەمدە قويۇش سۈرئىتىنى تەڭشەشنى ئىشلىتىڭ';

  @override
  String get settingsSyncplaySkipToSync => 'ماسقەدەملەش';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'ماسقەدەملەشنى ئىزدەڭ';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'ئەڭ تۆۋەن سۈرئەت كېچىكىشى';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'ئەڭ تېز سۈرئەتنى كېچىكتۈرۈش';

  @override
  String get settingsSyncplaySpeedDuration => 'سۈرئەت ۋاقتى';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'ئەڭ تۆۋەن ئاتلاپ كېچىكىش';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay قوشۇمچە Offset';

  @override
  String get onNow => 'ھازىر';

  @override
  String get collections => 'توپلام';

  @override
  String get lastPlayed => 'ئەڭ ئاخىرقى قويۇلغان';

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
    return 'يېقىندا تارقىتىلغان $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'كېيىنكى بۆلۈمنى ئاپتوماتىك قويۇش';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'كېيىنكى بۆلۈم بار بولسا ئۆزلۈكىدىن قويىدۇ.';

  @override
  String get skipSilenceTitle => 'جىمجىتلىقتىن ئاتلاش';

  @override
  String get skipSilenceSubtitle =>
      'ئېقىم قوللىغاندا ئۈنسىز ئاۋاز بۆلەكلىرىدىن ئۆزلۈكىدىن ئاتلايدۇ.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'سىرتقى ئاۋاز ئۈنۈملىرىگە يول قويۇش';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'تەڭشىگۈچ ۋە ئۈنۈم ئەپلىرىنىڭ (مەسىلەن Wavelet) Media3 قويۇش سېئانسلىرىغا ئۇلىنىشىغا يول قويىدۇ.';

  @override
  String get disableTunnelingTitle => 'تونېللاشنى تاقاش';

  @override
  String get disableTunnelingSubtitle =>
      'تونېلسىز قويۇشقا زورلايدۇ. تونېللىق ئاۋاز/سىن ئۈزۈلۈشى بار ئۈسكۈنىلەردە پايدىلىق.';

  @override
  String get enableTunnelingTitle => 'تونېللاشنى قوزغىتىش';

  @override
  String get enableTunnelingSubtitle =>
      'ئالىي تەڭشەك. ئاۋاز ۋە سىننى ماسلاشقان قاتتىق دېتال يولى ئارقىلىق ئۆتكۈزىدۇ. بەزى ئۈسكۈنىلەردە ئاۋاز/سىن ئۈزۈلۈشى پەيدا قىلغاچقا، سۈكۈتتە تاقاق.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision profile 7 نى HEVC قا خەرىتىلەش';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision profile 7 ئېقىملىرىنى DV يوق ئۈسكۈنىلەردە HDR10 غا ماس HEVC سۈپىتىدە قويىدۇ.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Dolby Vision ۋە HDR10+ بار سىننى HDR10+ سۈپىتىدە قويۇش';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ بار سىنلاردىن Dolby Vision قەۋىتىنى چىقىرىۋېتىدۇ. ئەگەر بۇنداق سىنلار ئاۋازى بار، لېكىن ئېكرانى قارا بولۇپ قويۇلسا، بۇنى ئېچىڭ.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'سىڭدۈرۈلگەن ئېكران خېتى ئۇسلۇبلىرىنى ئىشلىتىش';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'ئېكران خېتى يولىغا سىڭدۈرۈلگەن رەڭ، خەت نۇسخىسى ۋە ئورۇنلاشتۇرۇشنى قوللىنىدۇ. ئۆزىڭىزنىڭ ئۇسلۇب مايىللىقلىرىنى ئىشلىتىش ئۈچۈن تاقاڭ.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'سىڭدۈرۈلگەن ئېكران خېتى خەت چوڭلۇقىنى ئىشلىتىش';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'ئېكران خېتى يولىغا سىڭدۈرۈلگەن خەت چوڭلۇقى ئۇچۇرلىرىنى قوللىنىدۇ. ئۇسلۇب مايىللىقىڭىزدىكى ئېكران خېتى چوڭلۇقىنى ئىشلىتىش ئۈچۈن تاقاڭ.';

  @override
  String get showMediaDetailsOnLibraryPage => 'مېدىيا تەپسىلاتلىرىنى كۆرسىتىش';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'ئامبار بەتلىرىنىڭ ئۈستىدە تاللانغان تۈرنىڭ تەپسىلاتلىرىنى كۆرسىتىدۇ.';

  @override
  String get libraryCardTitles => 'پوستېر ئاستىدىكى ئىسىملار';

  @override
  String get libraryCardTitlesDescription =>
      'كۈتۈپخانا كاتەكچىسىدە ھەر بىر تۈرنىڭ رەسىمى ئاستىدا ئىسمى ۋە تەپسىلاتىنى كۆرسىتىدۇ.';

  @override
  String get useDetailedSubHeadings => 'تەپسىلىي تارماق ماۋزۇلارنى ئىشلىتىش';

  @override
  String get useDetailedSubHeadingsDescription =>
      'ئامبار بەتلىرىدە تەپسىلىي ياكى ئاددىي تارماق قۇرنى كۆرسىتىدۇ.';

  @override
  String get savedThemesDeleteDialogTitle => 'ساقلانغان تېما ئۆچۈرۈلسۇنمۇ؟';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '«$themeName» بۇ ئۈسكۈنىنىڭ غەملىكىدىن چىقىرىۋېتىلسۇنمۇ؟';
  }

  @override
  String get themeStore => 'تېما دۇكىنى';

  @override
  String get themeStoreSubtitle => 'جامائەت تېمىلىرىنى كۆرۈپ ساقلاڭ';

  @override
  String get themeStoreDescription =>
      'تېمىنى ساقلىسىڭىز، باشقا ساقلانغان تېمىلىرىڭىزدەك ئىشلىتەلەيسىز.';

  @override
  String get themeStoreEmpty => 'ھازىرچە تېما يوق.';

  @override
  String get themeStoreLoadFailed =>
      'تېما دۇكىنىنى يۈكلىگىلى بولمىدى. ئۇلىنىشىڭىزنى تەكشۈرۈپ قايتا سىناڭ.';

  @override
  String get themeStoreSave => 'ساقلاش';

  @override
  String get themeStoreSaveAndApply => 'ساقلاپ قوللىنىش';

  @override
  String get themeStoreSaved => 'ساقلاندى';

  @override
  String get themeStoreInvalidMessage => 'بۇ تېمىنى يۈكلىگىلى بولمىدى.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'بۇ تېمىنى چۈشۈرگىلى بولمىدى. تور ئۇلىنىشىڭىزنى تەكشۈرۈپ، قايتا سىناڭ.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '«$themeName» ساقلاندى.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '«$themeName» بۇ ئۈسكۈنىدىن ئۆچۈرۈلدى.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '«$themeName» نى ئۆچۈرگىلى بولمىدى.';
  }

  @override
  String get savedThemesTitle => 'ساقلانغان تېمىلار';

  @override
  String get savedThemesEmpty =>
      'بۇ مۇلازىمېتىر ئۈچۈن ساقلانغان تېما تېپىلمىدى.';

  @override
  String get savedThemesListDescription =>
      'مۇلازىمېتىرىڭىزدىكى تېمىلار ۋە تېما دۇكىنىدىن ساقلىۋالغان تېمىلار. بۇ يەردە پەقەت تېما دۇكىنى تېمىلىرىنىلا ئۆچۈرگىلى بولىدۇ.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • ھازىر ئاكتىپ';
  }

  @override
  String get savedThemesDeleteTooltip => 'ساقلانغان تېمىنى ئۆچۈرۈش';

  @override
  String get savedThemesManageSubtitle =>
      'بۇ ئۈسكۈنىدىكى چۈشۈرۈلگەن قىستۇرما تېمىلىرىنى باشقۇرۇش';

  @override
  String get themePreview => 'ئالدىن كۆرۈش';

  @override
  String get themePreviewKeep => 'ساقلاڭ';

  @override
  String get themePreviewRevert => 'ئەسلىگە قايتۇرۇش';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName نىڭ ئۆزىگە خاس ئورۇنلاشتۇرمىسى بار';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'ئۇنىڭ ئورۇنلاشتۇرمىسىنى بۇ ئۈسكۈنىدىمۇ ئىشلىتەمسىز؟ ئۆزگەرتىدىغان تەڭشەكلەر: $settings.';
  }

  @override
  String get themeLayoutUse => 'ئورۇنلاشتۇرۇشىنى ئىشلىتىش';

  @override
  String get themeLayoutKeepMine => 'ئۆزۈمنىڭكىنى ساقلاش';

  @override
  String get themeLayoutRestore =>
      'ئالدىنقى ئورۇنلاشتۇرۇشۇمنى ئەسلىگە قايتۇرۇش';

  @override
  String get themeLayoutScreens => 'تەپسىلات بېتى ئورۇنلاشتۇرۇشى';

  @override
  String get themeLayoutMediaBar => 'مېدىيا بالدىقى ئورۇنلاشتۇرۇشى';

  @override
  String get themeScreenLayouts => 'تېما ئورۇنلاشتۇرۇشىنى ئىشلىتىش';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName يۇقىرىدىكى ھالەتنىڭ ئورنىغا مېدىيا بالدىقىنى ئۆز ئۇسۇلى بويىچە ئورۇنلاشتۇرىدۇ';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName يۇقىرىدىكى ئۇسلۇبنىڭ ئورنىغا بۇ بەتنى ئۆز ئۇسۇلى بويىچە ئورۇنلاشتۇرىدۇ';
  }

  @override
  String get themeEditor => 'تېما تەھرىرلىگۈچ';

  @override
  String get themeEditorSubtitle =>
      'Moonfin تېما تەھرىرلىگۈچىنى تور كۆرگۈچىڭىزدە ئېچىش';

  @override
  String get homeScreen => 'باش ئېكران';

  @override
  String get bottomBar => 'ئاستى بالداق';

  @override
  String get homeRowsStyleClassic => 'كلاسسىك';

  @override
  String get homeRowsStyleModern => 'زامانىۋى';

  @override
  String get homeRowsStyleCarousel => 'كارۇسېل';

  @override
  String get homeRowsSection => 'باش بەت قۇرلىرى';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'كلاسسىك ھەر قۇرنىڭ رەسىم تىپى ۋە ئۇچۇر قاپلىمىسىنى ساقلايدۇ. زامانىۋى بوي پوستېردىن تەگلىككە ئۆتىدىغان قۇرلارنى ئىشلىتىدۇ.';

  @override
  String get modernCardsOnMyMediaRow =>
      'مېنىڭ مېدىيام قۇرىدا زامانىۋى كارتىلار';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'فوكۇس چۈشكەندە كېڭىيىدىغان خاسلاشتۇرغىلى بولىدىغان پوستېرلارنى كۆرسىتىدۇ. دائىم توغرىسىغا كىچىك سۈرەت كۆرسىتىش ئۈچۈن تاقاڭ.';

  @override
  String get homeRowsAllRows => 'بارلىق قۇرلار';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '«بارلىق قۇرلارغا ئەگىشىش» قىلىپ تەڭشەلگەن قۇرلار مۇشۇنى ئىشلىتىدۇ';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '«بارلىق قۇرلارغا ئەگىشىش» قىلىپ تەڭشەلگەن قۇرلارنىڭ كارتا رەسىمى';

  @override
  String get homeRowTypeCarouselDescription => 'قۇر ئاستىدىكى تەپسىلات تاختىسى';

  @override
  String get homeRowTypeModernDescription => 'كارتا ئاستىدىكى قىسقا ئۇچۇر قۇرى';

  @override
  String get homeRowTypeClassicDescription =>
      'رەسىم تۈرىنى تاللاڭ، تەپسىلاتلار باش بەتنىڭ ئۈستىدە';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'كارتىلار شەكلىنى ساقلايدۇ، تەپسىلاتلار كۆرۈنمەيدۇ';

  @override
  String get homeRowFollowAllRows => 'بارلىق قۇرلارغا ئەگىشىش';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'ھازىر $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'بارلىق قۇرلارغا ئەگىشىش ($type)';
  }

  @override
  String get homeRowDetailsOn => 'تەپسىلاتلار ئوچۇق';

  @override
  String get homeRowDetailsOff => 'تەپسىلاتلار يېپىق';

  @override
  String get homeRowDetailsCarouselDescription =>
      'نۆۋەتتىكى تۈرنىڭ تەپسىلاتلىرىنى قۇر ئاستىدىكى تاختىدا كۆرسىتىش';

  @override
  String get homeRowDetailsModernDescription =>
      'نۆۋەتتىكى تۈرنىڭ باھالىرى ۋە قىسقا مەزمۇنىنى كارتا ئاستىدا كۆرسىتىش';

  @override
  String get homeRowDetailsClassicDescription =>
      'نۆۋەتتىكى تۈرنىڭ تەپسىلاتلىرىنى باش بەتنىڭ ئۈستىدە كۆرسىتىش';

  @override
  String get homeRowImageTypeDescription => 'بۇ قۇرنىڭ كارتا رەسىمى';

  @override
  String get homeRowOptions => 'تاللانمىلار';

  @override
  String get homeRowShowOnHome => 'باش بەتتە كۆرسىتىش';

  @override
  String get homeRowMusicNote =>
      'مۇزىكا قۇرلىرى چاسا مۇقاۋىلىرىنى ساقلايدۇ ھەمدە تەپسىلات كۆرسەتمەيدۇ، شۇڭا بۇ يەردە كارۇسېل، رەسىم تۈرى ۋە تەپسىلاتلار تەمىنلەنمەيدۇ.';

  @override
  String get homeRowMyMediaNote =>
      '«مېدىيالىرىم» كۈتۈپخانا كارتىلىرىنى ساقلايدۇ ھەمدە تەپسىلات كۆرسەتمەيدۇ، شۇڭا بۇ يەردە كارۇسېل، رەسىم تۈرى ۋە تەپسىلاتلار تەمىنلەنمەيدۇ.';

  @override
  String get homeRowMergedNextUpNote =>
      '«داۋاملىق كۆرۈش» بىلەن بىرلەشتۈرۈلگەن بولۇپ، بۇ قۇرنىڭ كۆرۈنۈشىنى شۇ بەلگىلەيدۇ.';

  @override
  String get sortOrder => 'تەرتىپلەش ئۇسۇلى';

  @override
  String get ascending => 'ئۆسۈش تەرتىپى';

  @override
  String get descending => 'كېمىيىش تەرتىپى';

  @override
  String get displayFavoritesRows => 'ئامراقلار قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayFavoritesRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە ئامراق كىنولار، تىياتىرلار ۋە باشقا ئامراق قۇرلارنى كۆرسىتىدۇ.';

  @override
  String get favoritesRowSorting => 'ئامراقلار قۇرى تەرتىپلىنىشى';

  @override
  String get favoritesRowSortingDescription =>
      'ئامراقلار قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get favoritesRowSortOrderDescription =>
      'ياقتۇرغانلار قۇرلىرىنى ئۆسۈش ياكى كېمىيىش بويىچە تەرتىپلەيدۇ.';

  @override
  String get displayCollectionsRows => 'توپلام قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayCollectionsRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە توپلام قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get collectionsRowSorting => 'توپلام قۇرى تەرتىپلىنىشى';

  @override
  String get collectionsRowSortingDescription =>
      'توپلام قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get collectionsRowSortOrderDescription =>
      'توپلاملار قۇرلىرىنى ئۆسۈش ياكى كېمىيىش بويىچە تەرتىپلەيدۇ.';

  @override
  String get collectionsRowShowEpisodes => 'قىسىملارنى ئايرىم كۆرسىتىش';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'يۈرۈشلۈكلەرنى كېڭەيتىپ، ھەر بىر قىسىمنى ئايرىم كۆرسىتىدۇ.';

  @override
  String get displayGenresRows => 'ژانىر قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayGenresRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە ژانىر قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get genresRowSorting => 'ژانىر قۇرى تەرتىپلىنىشى';

  @override
  String get genresRowSortingDescription =>
      'ژانىر قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get genresRowSortOrderDescription =>
      'ژانىرلار قۇرلىرىنى ئۆسۈش ياكى كېمىيىش بويىچە تەرتىپلەيدۇ.';

  @override
  String get genresRowItems => 'ژانىر قۇرى تۈرلىرى';

  @override
  String get genresRowItemsDescription =>
      'ژانىر قۇرلىرىدا كىنو، تىياتىر ياكى ھەر ئىككىسىنى كۆرسىتىدۇ.';

  @override
  String get displayStudiosRows => 'ستۇدىيە قۇرىنى كۆرسىتىش';

  @override
  String get displayStudiosRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە ستۇدىيە قۇرىنى كۆرسىتىدۇ.';

  @override
  String get sinceYouWatched => 'كۆرگەنلىرىڭىزگە ئاساسەن';

  @override
  String get sinceYouWatchedRowTitle => 'كۆرگەنلىكىڭىز ئۈچۈن';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return '«$title» نى كۆرگەنلىكىڭىز ئۈچۈن';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'كۆرگەنلىرىڭىزگە ئاساسەن $number-قۇر';
  }

  @override
  String get displaySinceYouWatchedRows =>
      '«كۆرگەنلىرىڭىزگە ئاساسەن» قۇرلىرىنى كۆرسىتىش';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە «كۆرگەنلىرىڭىزگە ئاساسەن» قۇرلىرىنى كۆرسىتىڭ ۋە خاسلاشتۇرۇڭ.';

  @override
  String get sinceYouWatchedSource => 'تەۋسىيە مەنبەسى';

  @override
  String get sinceYouWatchedSourceDescription =>
      'تەۋسىيە مەنبەسىنى تاللاڭ (Moonfin تەۋسىيەسى — خاس يەرلىك ئالگورىزم، مۇلازىمېتىر تەۋسىيەسى — مېدىيا مۇلازىمېتىرىڭىزدىن، ياكى TMDb نىڭ ئوخشاشلىق ئۆلچىمى. ئەسكەرتىش: تور تەۋسىيەلىرى Seerr بىرلەشتۈرۈلۈشىنى تەلەپ قىلىدۇ).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'مۇلازىمېتىر تەۋسىيەلىرى';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb ئوخشاشلىقى';

  @override
  String get sinceYouWatchedSourceType => 'مەنبە تىپى';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'تەۋسىيە قىلىنىدىغان تۈرلەرنىڭ تىپىنى تاللاش';

  @override
  String get sinceYouWatchedSourceItem => 'مەنبە تۈرى';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'تەۋسىيەلەرنىڭ قايسى مەنبە تۈرگە ئاساسلىنىدىغانلىقىنى تاللاش';

  @override
  String get sinceYouWatchedRecentlyWatched => 'يېقىندا كۆرۈلگەن';

  @override
  String get sinceYouWatchedNumRows => 'قوشىدىغان قۇر سانى';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'كۆرسىتىلىدىغان «كۆرگەنلىرىڭىزگە ئاساسەن» قۇر سانىنى تاللاڭ (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'ئىلگىرى كۆرۈلگەنلەرنى ئۆز ئىچىگە ئېلىش';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'تەۋسىيەلەردە كۆرۈلگەن تۈرلەرنى ئۆز ئىچىگە ئېلىش';

  @override
  String get studiosRowSorting => 'ستۇدىيە قۇرىنى تەرتىپلەش';

  @override
  String get studiosRowSortingDescription =>
      'نامى، يېقىندا قوشۇلغانلىرى ۋە باشقىلار بويىچە ستۇدىيە قۇرى.';

  @override
  String get studiosRowSortOrderDescription =>
      'ئۆسكۈچى ياكى كېمەيگۈچى تەرتىپنى تاللاڭ.';

  @override
  String get selectStudiosToInclude => 'قوشىدىغان ستۇدىيەلەرنى تاللاش';

  @override
  String get selectStudiosToIncludeDescription =>
      'باش بەت قۇرىغا قوشىدىغان ستۇدىيەلەرنى تاللاڭ.';

  @override
  String get selectAllStudios => 'ھەممىنى تاللاڭ';

  @override
  String get deselectAllStudios => 'ھەممىسىنى بىكار قىلىش';

  @override
  String get tvStudiosFilter => 'تېلېۋىزىيە ستۇدىيەلىرى';

  @override
  String get movieStudiosFilter => 'كىنو ستۇدىيەلىرى';

  @override
  String get selectedStudiosFilter => 'تاللانغان ستۇدىيەلەر';

  @override
  String get unselectedStudiosFilter => 'تاللانمىغان ستۇدىيەلەر';

  @override
  String get filtersHeader => 'سۈزگۈچ';

  @override
  String get showHeader => 'كۆرسىتىش';

  @override
  String get displayPlaylistsRows => 'قويۇش تىزىملىكى قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە قويۇش تىزىملىكى قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get playlistsRowSorting => 'قويۇش تىزىملىكى قۇرى تەرتىپلىنىشى';

  @override
  String get playlistsRowSortingDescription =>
      'قويۇش تىزىملىكى قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get playlistsRowSortOrderDescription =>
      'قويۇش تىزىملىكى قۇرلىرىنى ئۆسۈش ياكى كېمىيىش بويىچە تەرتىپلەيدۇ.';

  @override
  String get playlistsRowShowEpisodes => 'قىسىملارنى ئايرىم كۆرسىتىش';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'يۈرۈشلۈكلەرنى كېڭەيتىپ، ھەر بىر قىسىمنى ئايرىم كۆرسىتىدۇ.';

  @override
  String get displayAudioRows => 'ئاۋاز قۇرلىرىنى كۆرسىتىش';

  @override
  String get displayAudioRowsSubtitle =>
      'باش بەت بۆلەكلىرىدە ئاۋاز قۇرلىرىنى كۆرسىتىدۇ.';

  @override
  String get audioRowsSorting => 'ئاۋاز قۇرلىرى تەرتىپلىنىشى';

  @override
  String get audioRowsSortingDescription =>
      'ئاۋاز قۇرلىرىنى قوشۇلغان چېسلا، تارقىتىلغان چېسلا، ئېلىپبە تەرتىپى ۋە باشقىلار بويىچە تەرتىپلەيدۇ.';

  @override
  String get audioRowsSortOrderDescription =>
      'ئاۋاز قۇرلىرىنى ئۆسۈش ياكى كېمىيىش بويىچە تەرتىپلەيدۇ.';

  @override
  String get sorting => 'تەرتىپلەش';

  @override
  String get imdbRowsSorting => 'IMDb قۇر تەرتىپلەش';

  @override
  String get imdbRowsSortingDescription =>
      'IMDb قۇرلىرىنى نامى، تارقىتىش كۈنى، باھاسى قاتارلىقلار بويىچە تەرتىپلەش.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb قۇرلىرىنى ئۆسۈش ياكى كېمىيىش تەرتىپىدە تىزىش.';

  @override
  String get tmdbRowsSorting => 'TMDB قۇرلىرىنى تەرتىپلەش';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB قۇرلىرىنى نامى، تارقىتىلغان ۋاقتى، باھاسى ۋە باشقىلار بويىچە تەرتىپلەڭ.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB قۇرلىرىنى ئۆرلەش ياكى تۆۋەنلەش تەرتىپىدە تەرتىپلەڭ.';

  @override
  String get seerrRowsSorting => 'Seerr قۇر تەرتىپلەش';

  @override
  String get seerrRowsSortingDescription =>
      'Seerr قۇرلىرىنى نامى، تارقىتىش كۈنى، باھاسى قاتارلىقلار بويىچە تەرتىپلەش.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr قۇرلىرىنى ئۆرلەش ياكى تۆۋەنلەش تەرتىپىدە تەرتىپلەڭ.';

  @override
  String get externalRowSortDefault => 'سۈكۈتتىكىسى (تىزىملىك تەرتىپى)';

  @override
  String get externalRowSortName => 'ئىسمى';

  @override
  String get externalRowSortReleaseDate => 'ئېلان قىلىنغان ۋاقىت';

  @override
  String get externalRowSortRating => 'باھا';

  @override
  String get externalRowSortPopularity => 'ئاممىبابلىق';

  @override
  String get externalRowSortShuffle => 'تەرتىپسىز قويۇش';

  @override
  String get audioPlaylists => 'ئاۋاز قويۇش تىزىملىكلىرى';

  @override
  String get appearance => 'كۆرۈنۈش';

  @override
  String get layout => 'ئورۇنلاشتۇرۇش';

  @override
  String get theme => 'تېما';

  @override
  String get keyboard => 'ھەرپتاختا';

  @override
  String get navButtons => 'كۇنۇپكىلار';

  @override
  String get rendering => 'سىزىش';

  @override
  String get mpvConfiguration => 'MPV سەپلىمىسى';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'سىرتقى قويغۇچ ئەپ';

  @override
  String get externalPlayerAppDescription =>
      'ئۇزۇن بېسىپ قويۇش تاللانمىسىنى ئېچىش ئۈچۈن سىرتقى قويغۇچنى تەڭشەڭ';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'قويۇش باشلانغاندا ئەپ تاللىغۇچنى كۆرسىتىدۇ.';

  @override
  String get loadingInstalledPlayers => 'قاچىلانغان قويغۇچلار يۈكلىنىۋاتىدۇ...';

  @override
  String get connection => 'ئۇلىنىش';

  @override
  String get locallyDecodedCodecs => 'يەرلىكتە يېشىلىدىغان كودېكلار';

  @override
  String get transcodeTargetCodecs => 'كود ئايلاندۇرۇش نىشان كودېكلىرى';

  @override
  String get passthrough => 'بىۋاسىتە ئۆتكۈزۈش';

  @override
  String get supportedOnThisDevice => 'بۇ ئۈسكۈنە قوللايدۇ';

  @override
  String get notSupportedOnThisDevice => 'بۇ ئۈسكۈنە قوللىمايدۇ';

  @override
  String get mediaPlayerBehavior => 'مېدىيا قويغۇچ ھەرىكىتى';

  @override
  String get playbackEnhancements => 'قويۇش كۈچەيتمىلىرى';

  @override
  String get alwaysOn => 'ھەمىشە ئوچۇق.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'ئاخىرقى قىسىمدىن ئاتلاشنى كېيىنكىسى كۆرسىتىلىشىگە ئالماشتۇرۇش';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'ئاخىرقى قىسىمدىن ئاتلاش كۇنۇپكىسىنىڭ ئورنىغا كېيىنكىسى قاپلىمىسىنى كۆرسىتىدۇ.';

  @override
  String get playerRouting => 'قويغۇچ يۆنىلىشى';

  @override
  String get preferSoftwareDecoders =>
      'يۇمشاق دېتال كودسىزلىغۇچلارنى ئالدىن تاللاش';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'قاتتىق دېتال كودسىزلىغۇچتىن بۇرۇن FFmpeg (ئاۋاز) ۋە libgav1 (AV1) نى ئىشلىتىدۇ. HDMI ئاۋاز بىۋاسىتە ئۆتكۈزۈش بۇزۇلسا تاقاڭ.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC نى بىۋاسىتە قويۇش (يۇمشاق دېتال بىلەن يېشىش)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'مۇلازىمېتىردىن كود ئايلاندۇرۇشنى سورىماستىن، 1080p غىچە بولغان HEVC نى ئەسلى ھۆججەتتىن قويىدۇ. بۇ Apple TV ئۇنى يۇمشاق دېتال بىلەن يېشىدۇ، شۇڭا ئېغىر 10-bit ياكى يۇقىرى بىت سۈرئەتلىك ھۆججەتلەر قېتىۋېلىشى مۇمكىن.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 نى بىۋاسىتە قويۇش (يۇمشاق دېتال بىلەن يېشىش)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'مۇلازىمېتىردىن كود ئايلاندۇرۇشنى سورىماستىن، HDR10 نى ئۆز ئىچىگە ئالغان 1080p دىن يۇقىرى AV1 نى ئەسلى ھۆججەتتىن قويىدۇ. بۇ ئۈسكۈنە AV1 نى يۇمشاق دېتال بىلەن يېشىدۇ، شۇڭا ئېغىر 4K ياكى يۇقىرى بىت سۈرئەتلىك ھۆججەتلەر قېتىۋېلىشى مۇمكىن.';

  @override
  String get cadenceSlowdown => '60 Hz تېلېۋىزوردا سىلىق 24 fps قويۇش';

  @override
  String get cadenceSlowdownSubtitle =>
      'كادر نىسبىتىنى ماسلاشتۇرۇش ئېتىك بولغاندا، كادر چۈشۈپ قالماي تېلېۋىزورغا ماسلىشىشى ئۈچۈن 24 fps سىننى 0.1% ئاستىراق قويىدۇ. ئاۋاز قوبۇللىغۇچقا بىۋاسىتە ئۆتكۈزۈلگەندە ئىشلىتىلمەيدۇ.';

  @override
  String get upscaleLowResolutionVideo => '1080p دىن تۆۋەن سىننى چوڭايتىش';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'SD ۋە 720p سىننى ئېكرانىڭىزغا ماسلاشتۇرۇپ سۈزۈكلەشتۈرىدۇ. iOS، tvOS ياكى macOS 26 كېرەك، شۇنداقلا كۆپرەك توك سەرپ قىلىدۇ. HDR ۋە Dolby Vision ئادەتتىكىدەك قويۇلىدۇ.';

  @override
  String get upscaleFullHdVideo => '1080p سىننى چوڭايتىش';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K تېلېۋىزورغا ئوخشاش 1080p دىن چوڭ ئېكرانلاردا 1080p سىننى سۈزۈكلەشتۈرىدۇ. iOS، tvOS ياكى macOS 26 كېرەك، شۇنداقلا كۆپرەك توك سەرپ قىلىدۇ. Apple TV دا Dolby Digital Plus ئىچىدىكى Dolby Atmos ئادەتتىكى ئەتراپ ئاۋازى بولۇپ قويۇلىدۇ.';

  @override
  String get upscaleAnimationLineArt => 'ئانىمېنى سىزىق ئاساسىدا چوڭايتىش';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'كارتون فىلىملەر ۋە ئانىمې ژانىرىدىكى 1080p غىچە بولغان بارلىق مەزمۇنلاردا قولدا سىزىلغان كارتون ئۈچۈن ياسالغان چوڭايتقۇچنى ئىشلىتىدۇ. iOS، tvOS ياكى macOS 26 كېرەك، شۇنداقلا كۆپرەك توك سەرپ قىلىدۇ.';

  @override
  String get hdrToneMapping => 'HDR تون ماسلاشتۇرۇش';

  @override
  String get hdrToneMappingDescription =>
      'بۇنى ئېكرانىڭىزنىڭ ئەڭ يۇقىرى يورۇقلۇقىغا تەڭشەڭ، تېخىمۇ يورۇق ئىشلەنگەن HDR10 مەزمۇنلىرى ئېكران تەرىپىدىن ئەمەس، Moonfin دا شۇنىڭغا ماسلاشتۇرۇلىدۇ. tvOS ياكى macOS 26 كېرەك. Dolby Vision ۋە HDR10+ ئادەتتىكىدەك قويۇلىدۇ. Apple TV دا Dolby Digital Plus ئىچىدىكى Dolby Atmos ئادەتتىكى ئەتراپ ئاۋازى بولۇپ قويۇلىدۇ.';

  @override
  String get binauralHeadphones => 'تىڭشىغۇچ ئۈچۈن بىنورال ئاۋاز';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 ۋە 7.1 ئاۋازنى 3D ستېرېئو قىلىپ قويۇپ، ئەتراپ ئاۋازىنى ئەتراپىڭىزدىن كېلىۋاتقاندەك ئاڭلىتىدۇ. پەقەت تىڭشىغۇچ ئۇلانغاندا ئىشلىتىلىدۇ.';

  @override
  String get atmosSpeakerLayout => 'Atmos ياڭراتقۇ جايلىشىشى';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 قاتارلىق Apple TV ئۆزى يېشىدىغان سىنلاردا Dolby Atmos نى ساقلاپ قالىدۇ. قوبۇللىغۇچ ياكى ئاۋاز بالدىقىڭىزنىڭ ياڭراتقۇ جايلىشىشىنى تاللاڭ، Atmos بولمىسا ئېتىك قويۇڭ.';

  @override
  String get loudnessTarget => 'ئاۋاز كۈچى نىشانى';

  @override
  String get loudnessTargetDescription =>
      'ئاۋازى پەس ئىشلەنگەن كىنو ۋە يۈرۈشلۈكلەرنى تەكشى ئاۋاز كۈچىگە كۆتۈرىدۇ. ھېچنېمىنى پەسەيتمەيدۇ. بۇ ئوچۇق بولغاندا، Atmos ئادەتتىكى ئەتراپ ئاۋازى بولۇپ قويۇلىدۇ ۋە بىۋاسىتە ئۆتكۈزۈش ئېتىلىدۇ.';

  @override
  String get loudnessTargetStandard => 'ئۆلچەملىك (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'يۇقىرى (-16 LUFS)';

  @override
  String get bufferAhead => 'ئالدىن بۇففېرلاش';

  @override
  String get bufferAheadDescription =>
      'سىن قويۇلۇۋاتقاندا قانچىلىك ئالدىن يۈكلىنىدىغانلىقى. كۆپرەك قىلسىڭىز تور ئاجىز ۋاقىتتا پايدىلىق، بىراق ساقلاش بوشلۇقىنى كۆپرەك ئىشلىتىدۇ. بىۋاسىتە تېلېۋىزىيە ۋە كود ئايلاندۇرۇلغان سىنلارغا تەسىر قىلمايدۇ.';

  @override
  String get bufferAheadWholeVideo => 'پۈتۈن سىن';

  @override
  String get cadenceTipTitle => 'كادر نىسبىتىنى ماسلاشتۇرۇشنى ئېچىش';

  @override
  String get cadenceTipMessage =>
      'بۇ سىن تېلېۋىزورىڭىزنىڭ ھازىرقى يېڭىلاش نىسبىتىدە سىلىق قويۇلمايدۇ. Apple TV دا «تەڭشەكلەر > سىن ۋە ئاۋاز > مەزمۇننى ماسلاشتۇرۇش»نى ئېچىپ، «كادر نىسبىتىنى ماسلاشتۇرۇش»نى قوزغىتىڭ.';

  @override
  String get cadenceTipSlowdownHint =>
      'ياكى Moonfin دا «قويۇش > سۈپەت ۋە يېشىش» بۆلىكىدىن «60 Hz تېلېۋىزوردا سىلىق 24 fps قويۇش»نى قوزغىتىڭ.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV دا سىن قويۇشنى تاللانغان سىرتقى ئەپتە ئاچىدۇ.';

  @override
  String get externalPlayerLiveTvOnly => 'پەقەت بىۋاسىتە تېلېۋىزىيە';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'بىۋاسىتە تېلېۋىزىيە ئۈچۈن سىرتقى قويغۇچنى ئىشلىتىپ، قالغان بارلىق مەزمۇننى ئىچكى قويغۇچتا قويىدۇ.';

  @override
  String get automaticQueuing => 'ئاپتوماتىك ئۆچرەتكە قوشۇش';

  @override
  String get preferSdhSubtitles => 'SDH ئېكران خېتىنى ئالدىن تاللاش';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'ئۆزلۈكىدىن تاللىغاندا SDH/CC ئېكران خېتى يوللىرىنى ئالدىنقى ئورۇنغا قويىدۇ.';

  @override
  String get preferTextSubtitles => 'تېكىست ئاستى خەتنى ئالدىن تاللاش';

  @override
  String get preferTextSubtitlesSubtitle =>
      'رەسىم فورماتلىق ئاستى خەتلەردىن (PGS، VobSub) تېكىست ئاساسىدىكى ئاستى خەتلەرنى (SRT، VTT) ئالدىنقى ئورۇنغا قويىدۇ.';

  @override
  String get preferExternalSubtitles => 'سىرتقى ئاستى خەتنى ئالدىن تاللاش';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'ئىچكى قىستۇرما يوللاردىن سىرتقى ئاستى خەت ھۆججەتلىرىنى ئالدىنقى ئورۇنغا قويىدۇ.';

  @override
  String get rewindSubtitles => 'كەينىگە قىسقا سۈرگەندە ئاستى خەت كۆرسىتىش';

  @override
  String get rewindSubtitlesDescription =>
      'ئاستى خەت تاقالغاندا، 30 سېكۇنت ياكى ئۇنىڭدىن ئاز كەينىگە سۈرسىڭىز، قويۇش ئەسلى ئورنىغا يەتكۈچە كۆرسىتىلىدۇ.';

  @override
  String get quickSubtitleToggle => 'ئاستى خەتنى تېز ئېچىپ-يېپىش';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'كونترول كۇنۇپكىلىرى يوشۇرۇن ۋاقىتتا يۇقىرى كۇنۇپكىسىنى بېسىڭ ياكى تىزگىنەكتىكى CC كۇنۇپكىسىنى قىسقا بېسىپ ئاستى خەتنى ئېچىپ ئېتىڭ. يول تاللاش ئۈچۈن CC نى ئۇزۇن بېسىڭ.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'ئاستى خەت كۇنۇپكىسىنى چېكىپ ئاستى خەتنى ئېچىپ ئېتىڭ. يول تاللاش ئۈچۈن ئۇزۇن بېسىڭ.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'C كۇنۇپكىسىنى بېسىڭ ياكى ئاستى خەت كۇنۇپكىسىنى چېكىپ ئاستى خەتنى ئېچىپ ئېتىڭ. يول تاللاش ئۈچۈن كۇنۇپكىنى ئۇزۇن بېسىڭ.';

  @override
  String get quickSubtitleToggleToast => 'ئاستى خەت ئېچىپ-يېپىش ئۇقتۇرۇشى';

  @override
  String get quickSubtitleToggleToastDescription =>
      'ئاستى خەتنى تېز ئېچىپ-ياپقاندا قىسقا ئۇقتۇرۇش كۆرسىتىش.';

  @override
  String get playerSubtitlesOff => 'ئاستى خەت: يېپىق';

  @override
  String playerSubtitlesOn(String track) {
    return 'ئاستى خەت: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'ئاستى خەت يوق';

  @override
  String get webDiagnostics => 'تور دىئاگنوزى';

  @override
  String get webDiagnosticsTitle => 'Moonfin تور دىئاگنوزى';

  @override
  String get webDiagnosticsIntro =>
      'بۇ بەتنى تور كۆرگۈچ ئۇلىنىش مەسىلىلىرىنى (CORS، ئارىلاش مەزمۇن ۋە بايقاش تەڭشەكلىرى) دىئاگنوز قىلىشقا ئىشلىتىڭ.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'ئارىلاش مەزمۇن خاتالىقى بايقالدى';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight خاتالىقى بايقالدى';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin بىر HTTPS بەتنىڭ HTTP مۇلازىمېتىر URL ئادرېسىنى چاقىرماقچى بولغانلىقىنى بايقىدى. تور كۆرگۈچلەر بۇ تەلەپنى مۇلازىمېتىرىڭىزغا يېتىشتىن بۇرۇن توسىدۇ.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin كۆپىنچە مېدىيا مۇلازىمېتىرىدا CORS ياكى preflight قېشى كەم بولغاندا كۆرۈلىدىغان تور كۆرگۈچ دەرىجىلىك تەلەپ خاتالىقىنى بايقىدى.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'نىشان URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'تەپسىلات: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'نۆۋەتتىكى ئىجرا مۇھىتى';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Scheme';

  @override
  String get webDiagnosticsPluginMode => 'قىستۇرما ھالىتى';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC سايىلەش';

  @override
  String get webDiagnosticsForcedServerUrl => 'مەجبۇرىي مۇلازىمېتىر URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'سۈكۈتتىكى مۇلازىمېتىر URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'بايقاش ۋاكالەتچى URL';

  @override
  String get notConfigured => 'سەپلەنمىگەن';

  @override
  String get webDiagnosticsMixedContent => 'ئارىلاش مەزمۇن';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'بۇ بەت HTTPS ئارقىلىق يۈكلەنگەن، ئەمما سەپلەنگەن بىر ياكى بىرنەچچە URL بولسا HTTP. تور كۆرگۈچلەر HTTPS بەتلەرنىڭ HTTP API چاقىرىشىنى توسىدۇ.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'ھەل قىلىش: مېدىيا مۇلازىمېتىرىڭىز ياكى ۋاكالەتچى ئېغىزىڭىزنى HTTPS ئارقىلىق تەمىنلەڭ، ياكى Moonfin نى پەقەت ئىشەنچلىك يەرلىك تورلاردىلا HTTP ئارقىلىق ئېچىڭ.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'نۆۋەتتىكى ئىجرا تەڭشەكلىرىدىن ئېنىق ئارىلاش مەزمۇن سەپلىمىسى بايقالمىدى.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS تەكشۈرۈش تىزىملىكى';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• تور كۆرگۈچ Origin نى Access-Control-Allow-Origin غا كىرگۈزۈڭ.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Authorization، X-Emby-Authorization ۋە X-Emby-Token نى Access-Control-Allow-Headers غا كىرگۈزۈڭ.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ئېقىم قويۇش ۋە ئاتلاش ئۈچۈن Content-Range ۋە Accept-Ranges نى ئاشكارىلاڭ.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight تەلەپلىرىگە 204 قايتۇرۇڭ.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'قاش مىسال پارچىسى (nginx ئۇسلۇبى)';

  @override
  String get note => 'ئەسكەرتىش';

  @override
  String get webDiagnosticsNonWebNote =>
      'بۇ دىئاگنوز بېتى تور نەشرى ئۈچۈن. باشقا سۇپىدا كۆرۈۋاتقان بولسىڭىز، بۇ تەكشۈرۈشلەر ماس كەلمەسلىكى مۇمكىن.';

  @override
  String get backToServerSelect => 'مۇلازىمېتىر تاللاشقا قايتىش';

  @override
  String get signOutAllUsers => 'بارلىق ئىشلەتكۈچىلەرنى چىقىرىش';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'مىكروفون ھوقۇقى مەڭگۈلۈك رەت قىلىنغان. سىستېما تەڭشەكلىرىدىن قوزغىتىڭ.';

  @override
  String get voiceSearchPermissionRequired =>
      'ئاۋازلىق ئىزدەشكە مىكروفون ھوقۇقى كېرەك.';

  @override
  String get voiceSearchNoMatch => 'ئېنىق ئاڭلانمىدى. قايتا سىناڭ.';

  @override
  String get voiceSearchNoSpeechDetected => 'سۆز بايقالمىدى.';

  @override
  String get voiceSearchMicrophoneError => 'مىكروفون خاتالىقى.';

  @override
  String get voiceSearchNeedsInternet => 'ئاۋازلىق ئىزدەشكە تور كېرەك.';

  @override
  String get voiceSearchServiceBusy =>
      'ئاۋاز مۇلازىمىتى ئالدىراش. قايتا سىناڭ.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'مىكروفون ھوقۇقى مەڭگۈلۈك رەت قىلىنغان.';

  @override
  String get microphonePermissionDenied => 'مىكروفون ھوقۇقى رەت قىلىندى.';

  @override
  String get speechRecognitionUnavailable =>
      'بۇ ئۈسكۈنىدە سۆز تونۇش ئىقتىدارى يوق.';

  @override
  String get openIosRoutePicker => 'iOS يۆنىلىش تاللىغۇچنى ئېچىش';

  @override
  String get airPlayRoutePickerUnavailable =>
      'بۇ ئۈسكۈنىدە AirPlay يۆنىلىش تاللىغۇچ يوق.';

  @override
  String get videos => 'سىنلار';

  @override
  String get programs => 'پروگراممىلار';

  @override
  String get songs => 'ناخشىلار';

  @override
  String get photoAlbums => 'سۈرەت ئالبوملىرى';

  @override
  String get photos => 'سۈرەتلەر';

  @override
  String get people => 'كىشىلەر';

  @override
  String get recentlyReleasedEpisodes => 'يېقىندا تارقىتىلغان بۆلۈملەر';

  @override
  String get watchAgain => 'قايتا كۆرۈش';

  @override
  String get guestAppearances => 'مېھمان روللىرى';

  @override
  String get appearancesSeerr => 'قاتناشقان ئەسەرلەر (Seerr)';

  @override
  String get crewContributionsSeerr => 'خادىم تۆھپىلىرى (Seerr)';

  @override
  String get personWebsite => 'رەسمىي تور بېكەت';

  @override
  String get watchWithGroup => 'گۇرۇپپا بىلەن كۆرۈش';

  @override
  String get watchPartyGroupSubtitles => 'ھەممەيلەن ئۈچۈن ئاستى خەت';

  @override
  String get watchPartyOwnSubtitles => 'ھەر كىمنىڭ ئۆز تاللىشى';

  @override
  String get watchPartyLobby => 'كۈتۈش زالىدا';

  @override
  String get watchPartyUpNextLabel => 'كېيىنكىسى';

  @override
  String get watchPartyRoomSettings => 'ئۆي تەڭشەكلىرى';

  @override
  String get watchPartyCodeOrLink => 'ئۆي كودى ياكى تەكلىپ ئۇلانمىسى';

  @override
  String get watchPartyCopyInvite => 'تەكلىپ ئۇلانمىسىنى كۆچۈرۈش';

  @override
  String get watchPartyInviteCopied => 'تەكلىپ ئۇلانمىسى كۆچۈرۈلدى';

  @override
  String get watchPartyLetEveryoneVote =>
      'ھەممەيلەننىڭ كىنولارغا ئاۋاز بېرىشىگە رۇخسەت قىلىش';

  @override
  String get watchPartyVoteHelp =>
      'ھەممەيلەن ئاۋاز بېرىشى ئۈچۈن كىنولارنى قوشۇڭ، ئاندىن خالىغىنىڭىزنى قويۇڭ. تېلېۋىزىيە قىسىملىرىنى يەنىلا ئۆزىڭىز تاللايسىز.';

  @override
  String get watchPartyGuestVoteHelp =>
      'كۆرمەكچى بولغىنىڭىزغا ئاۋاز بېرىڭ. ساھىبخان بىرىنى قويىدۇ.';

  @override
  String get watchPartySearchMovies => 'كىنو ئىزدەش';

  @override
  String get watchPartyNoSuggestions => 'ھازىرچە ئاۋاز بېرىلىدىغان كىنو يوق.';

  @override
  String get watchPartySuggested => 'بىرگە كۆرۈش ئاۋاز بېرىشىگە قوشۇلدى';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئاۋاز',
      one: '$count ئاۋاز',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'بىرگە كۆرۈش';

  @override
  String get watchPartyUnavailable =>
      'بۇ مۇلازىمېتىردا بىرگە كۆرۈش ئىقتىدارى يوق.';

  @override
  String get watchPartyRoomCode => 'ئۆي كودى';

  @override
  String get watchPartyStart => 'ئورتاق كۆرۈشنى باشلاش';

  @override
  String get watchPartyPickTitle =>
      'بىر مەزمۇننى ئېچىپ «گۇرۇپپا بىلەن كۆرۈش» نى تاللاش ئارقىلىق ھەممەيلەن كۆرىدىغاننى بەلگىلەڭ.';

  @override
  String get watchPartyWaitingForHost =>
      'ساھىبخاننىڭ بىرەر مەزمۇن تاللىشىنى كۈتۈۋاتىدۇ.';

  @override
  String get watchPartyShareCode =>
      'باشقىلار ئۆزلىرىنىڭ بىرگە كۆرۈش ئېكرانىدىن بۇ كود ئارقىلىق قوشۇلىدۇ.';

  @override
  String get watchPartyReconnecting => 'قايتا ئۇلىنىۋاتىدۇ...';

  @override
  String get watchPartyOffline => 'توردا ئەمەس';

  @override
  String get watchPartyStartForEveryone => 'ھەممەيلەن ئۈچۈن باشلاش';

  @override
  String watchPartyResumeAt(String time) {
    return '$time دىن داۋاملاشتۇرۇش';
  }

  @override
  String get watchPartyStartFromBeginning => 'بېشىدىن باشلاش';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name توختىغان جاي، يىغىلىشتىكىلەر ئارىسىدا ئەڭ ئارقىدا قالغان ئورۇن.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'بۇ يەردىكىلەر يەتكەن ئەڭ دەسلەپكى ئورۇن.';

  @override
  String get watchPartyResumeYours =>
      'توختىغان يېرىڭىز. ھەممەيلەن شۇ يەردىن باشلايدۇ.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئادەم تېخى باشلىمىغان.',
      one: '1 ئادەم تېخى باشلىمىغان.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'كۈتۈش زالىغا قايتىش';

  @override
  String get watchPartyGuestsCanPause =>
      'مېھمانلار قويالايدۇ ۋە ۋاقىتلىق توختىتالايدۇ';

  @override
  String get watchPartyEnd => 'ھەممەيلەن ئۈچۈن ئاخىرلاشتۇرۇش';

  @override
  String get watchPartyEnded => 'بىرگە كۆرۈش ئاخىرلاشتى.';

  @override
  String get watchPartyStaged => 'بىرگە كۆرۈش ئۈچۈن تاللاندى';

  @override
  String watchPartyUpNext(String title) {
    return 'كېيىنكىسى: $title';
  }

  @override
  String get watchParties => 'SyncPlay قوزغىتىلدى';

  @override
  String get watchPartyStartWith => 'ئورتاق كۆرۈشنى باشلاش ئۇسۇلى';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'پاراڭلىشىش، ئىنكاس ۋە ئاۋاز بېرىش. Moonbase دا ئىشلەيدۇ.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin نىڭ ئۆز ئىقتىدارى. باشقا Jellyfin ئەپلىرىدىكى دوستلىرىڭىز قاتنىشالايدۇ.';

  @override
  String get watchPartyServiceNote =>
      'ھەر ئىككى خىل ئۆيگە قاتنىشالايسىز. بۇ پەقەت سىز باشلايدىغان تۈرنى تاللايدۇ.';

  @override
  String get watchPartyDuringParty => 'بىللە كۆرۈش جەريانىدا';

  @override
  String get watchPartyChatOverlay => 'سۆھبەتنى سىن ئۈستىدە كۆرسىتىش';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'يېڭى ئۇچۇرلار بىر نەچچە سېكۇنت كۆرۈنىدۇ';

  @override
  String get watchPartyAlerts => 'بىللە كۆرۈش ئەسكەرتىشلىرى';

  @override
  String get watchPartyAlertsSubtitle =>
      'بۇ مۇلازىمېتىردا بىرەرسى بىللە كۆرۈشنى باشلىغاندا خەۋەر قىلىش';

  @override
  String get watchPartyJoinWithCode => 'كود بىلەن قوشۇلۇش';

  @override
  String get watchPartyOnThisServer => 'بۇ مۇلازىمېتىردا';

  @override
  String watchPartyCountOnServer(int count) {
    return 'بۇ مۇلازىمېتىردا $count يىغىلىش';
  }

  @override
  String get watchPartyRoomsHint =>
      'قاتنىشىش ئۈچۈن مەزمۇننى كۆرۈش ھوقۇقىڭىز بولۇشى كېرەك. ئەڭ ئاخىرقى كىشى چىققاندا ئۆي تاقىلىدۇ.';

  @override
  String get watchPartyRoomsEmpty =>
      'سىز كۆرەلەيدىغان بىللە كۆرۈش ئۆيلىرى بۇ يەردە كۆرۈنىدۇ. بىرەرسىدىن كود ئالدىڭىزمۇ؟ «كود بىلەن قوشۇلۇش»نى تاللاڭ.';

  @override
  String get watchPartyPasteHint =>
      'بۇ يەرگە تەكلىپ ئۇلانمىسىنى چاپلىسىڭىزمۇ بولىدۇ. تېلېفوندا بۇ ئۇلانما Moonfin نى بىۋاسىتە بىللە كۆرۈش ئۆيىدە ئاچىدۇ.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كىشى كۆرۈۋاتىدۇ',
      one: '$count كىشى كۆرۈۋاتىدۇ',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name نىڭ بىللە كۆرۈش ئۆيى';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'ھەممەيلەن كونترول قىلىدۇ';

  @override
  String get watchPartyVotingNow => 'نېمە كۆرۈشنى ئاۋازغا قويۇۋاتىدۇ';

  @override
  String get watchPartyNeedsMoonbase =>
      'كۆرۈش يىغىلىشلىرى ئۈچۈن بۇ مۇلازىمېتىردا Moonbase كېرەك';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'مۇلازىمېتىر باشقۇرغۇچىدىن Moonbase قىستۇرمىسىنى ئورنىتىشنى سوراڭ. Jellyfin دا SyncPlay ئۇنىڭسىزمۇ ئىشلەيدۇ.';

  @override
  String get watchPartyWrongPin => 'بۇ PIN توغرا ئەمەس. قايتا سىناڭ.';

  @override
  String get watchPartyTooManyTries =>
      'ئۇرۇنۇش قېتىم سانى بەك كۆپ. بىر مىنۇت ساقلاڭ.';

  @override
  String get watchPartyFull => 'بۇ ئورتاق كۆرۈش ئۆيى تولۇپ كەتتى.';

  @override
  String get watchPartyNoSuchCode => 'بۇ كودلۇق ئۆي يوق.';

  @override
  String get watchPartyNoAccess =>
      'ئۇلار كۆرۈۋاتقان مەزمۇننى كۆرۈش ھوقۇقىڭىز يوق.';

  @override
  String get watchPartyRemoved => 'ساھىبخان سىزنى ئورتاق كۆرۈشتىن چىقىرىۋەتتى.';

  @override
  String get watchPartyYours => 'كۆرۈش يىغىلىشىڭىز';

  @override
  String get watchPartyInviteHint =>
      'خالىغان پاراڭغا چاپلاڭ. ئۇ بۇ مۇلازىمېتىردا «Moonfin دا ئېچىش» كۇنۇپكىسى بار بەتنى ئاچىدۇ.';

  @override
  String get watchPartySendInvite => 'تەكلىپ ئەۋەتىش';

  @override
  String get watchPartyScanInvite =>
      'تەكلىپ ئۇلانمىسىنى ئېلىش ئۈچۈن تېلېفونىڭىز بىلەن سىكانىرلاڭ، ئاندىن شۇ يەردىن ئەۋەتىڭ. ياكى بولمىسا كودنىلا ھەمبەھىرلەڭ.';

  @override
  String get watchPartyStartsTogether =>
      'قويۇش ھەممەيلەننىڭ قويغۇچىنى ئەڭ كۆپ دېگەندە 10 سېكۇنت ساقلايدۇ، ئاندىن 3، 2، 1 دەپ تەتۈر سانايدۇ.';

  @override
  String get watchPartyStatusInSync => 'ماسقەدەم';

  @override
  String get watchPartyStatusCatchingUp => 'يېتىشىۋاتىدۇ';

  @override
  String get watchPartyStatusBuffering => 'بۇففېرلىنىۋاتىدۇ';

  @override
  String get watchPartyStatusNotWatching => 'كۆرمەيۋاتىدۇ';

  @override
  String get watchPartyStatusReady => 'تەييار';

  @override
  String get watchPartyStatusJoining => 'قوشۇلۇۋاتىدۇ';

  @override
  String get watchPartyHost => 'ساھىبخان';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name نىڭ قويغۇچىنى ساقلاۋاتىدۇ';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قويغۇچ كۈتۈلۈۋاتىدۇ',
      one: '$count قويغۇچ كۈتۈلۈۋاتىدۇ',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'بەرىبىر $seconds سېكۇنتتىن كېيىن باشلىنىدۇ';
  }

  @override
  String get watchPartyStartingTogether => 'بىرگە باشلىنىۋاتىدۇ';

  @override
  String watchPartyToastPaused(String name) {
    return '$name ۋاقىتلىق توختاتتى';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name داۋاملاشتۇردى';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time غا ئاتلىدى';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name قوشۇلدى';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name چىقىپ كەتتى';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name «$title» غا ئالماشتۇردى';
  }

  @override
  String get watchPartyToastYouAreHost => 'ئەمدى ساھىبخان سىز';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name ئەمدى ساھىبخان';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'ئەمدى ھەممەيلەن قويۇشنى كونترول قىلالايدۇ';

  @override
  String get watchPartyToastHostControls =>
      'ھازىر قويۇشنى پەقەت ساھىبخانلا كونترول قىلىدۇ';

  @override
  String get watchPartyOnlyHostControls =>
      'قويۇشنى پەقەت ساھىبخانلا كونترول قىلالايدۇ.';

  @override
  String get watchPartyToastReconnecting =>
      'بىللە كۆرۈش ئۆيىگە قايتا ئۇلىنىۋاتىدۇ...';

  @override
  String get watchPartyToastReconnected => 'يىغىلىشقا قايتىپ كەلدىڭىز';

  @override
  String watchPartyToastEnded(String name) {
    return '$name بىللە كۆرۈشنى ئاخىرلاشتۇردى';
  }

  @override
  String get watchPartyChat => 'سۆھبەت';

  @override
  String get watchPartySendToParty => 'ئۆيدىكىلەرگە ئەۋەتىش';

  @override
  String get watchPartyBackToClose => 'يېپىش ئۈچۈن قايتىشنى بېسىڭ';

  @override
  String get watchPartyType => 'تىپ';

  @override
  String get watchPartyReplyHaha => 'ھاھا';

  @override
  String get watchPartyReplyNoWay => 'مۇمكىن ئەمەس';

  @override
  String get watchPartyReplyPausePlease => 'ۋاقىتلىق توختىتىپ قويۇڭ';

  @override
  String get watchPartyReplyBrb => 'ھازىرلا قايتىمەن';

  @override
  String get watchPartyReplyAgain => 'يەنە بىر قېتىم!';

  @override
  String get watchPartyReactionLove => 'مۇھەببەت';

  @override
  String get watchPartyReactionHaha => 'ھاھا';

  @override
  String get watchPartyReactionWow => 'ۋاھ';

  @override
  String get watchPartyReactionSad => 'غەمكىن';

  @override
  String get watchPartyReactionFire => 'ئوت';

  @override
  String get watchPartyReactionPopcorn => 'پوپكورن';

  @override
  String get watchPartyMakeHost => 'ساھىبخان قىلىش';

  @override
  String get watchPartyEveryoneControls =>
      'ھەممەيلەن قويۇشنى كونترول قىلالايدۇ';

  @override
  String get watchPartyEveryoneControlsHint =>
      'ھەممەيلەن قويالايدۇ، ۋاقىتلىق توختىتالايدۇ ۋە ئاتلىيالايدۇ';

  @override
  String get watchPartyRoomPin => 'ئۆي PIN كودى';

  @override
  String get watchPartyRoomPinHint => 'قاتنىشىشتىن بۇرۇن PIN تەلەپ قىلىش';

  @override
  String get watchPartyPinDigits => '4 تىن 8 گىچە رەقەم';

  @override
  String get watchPartyLeave => 'چىقىپ كېتىش';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'چىقىش · $name باشقۇرىدۇ';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name كۆرۈش يىغىلىشى باشلىدى';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · كۈتۈش زالىدا $count كىشى',
      one: '$title · كۈتۈش زالىدا $count كىشى',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'ئۇ باش بەتتىكى بىرلىكتە كۆرۈش قۇرىنىڭ ئەڭ ئالدىدا تۇرىدۇ';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'بۇ تەكلىپ سىز تېخى قوشمىغان $address مۇلازىمېتىرى ئۈچۈن. قاتنىشىش ئۈچۈن ئۇنى قوشۇپ كىرىڭ.';
  }

  @override
  String get disk => 'دىسكا';

  @override
  String get openInBrowser => 'تور كۆرگۈچتە ئېچىش';

  @override
  String get achievementBadges => 'ئۇتۇق بەلگىلىرى';

  @override
  String get achievementBadgesSubtitle =>
      'كۆرگەنلىرىڭىزدىن ئېرىشكەن بەلگە، دەرىجە ۋە ۋەزىپىلەر';

  @override
  String get achievementsBadges => 'بەلگىلەر';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total بەلگىدىن $unlocked دانىسى';
  }

  @override
  String get achievementsUnlockToasts => 'بەلگە ئېچىلىش ئۇقتۇرۇشلىرى';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'بەلگىگە ئېرىشكەندە ئۇقتۇرۇش كۆرسىتىش';

  @override
  String get achievementsUnlockedNotification => 'مۇۋەپپەقىيەت ئېچىلدى';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مۇۋەپپەقىيەت ئېچىلدى',
      one: '$count مۇۋەپپەقىيەت ئېچىلدى',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return 'يەنە +$count';
  }

  @override
  String get achievementsQuests => 'ۋەزىپىلەر';

  @override
  String achievementsQuestCount(int count) {
    return '$count تاماملاندى';
  }

  @override
  String get achievementsLeaderboard => 'ئالدىنقىلار تىزىملىكى';

  @override
  String get achievementsLeaderboardSubtitle =>
      'بۇ مۇلازىمېتىردىكى باشقا ئىشلەتكۈچىلەر بىلەن بولغان سېلىشتۇرمىڭىز';

  @override
  String get achievementsRecap => 'خۇلاسە';

  @override
  String get achievementsRecapSubtitle => 'يېقىندا كۆرگەنلىرىڭىز';

  @override
  String get achievementsLibraryCompletion => 'كۈتۈپخانا تاماملىنىشى';

  @override
  String achievementsLibraryCount(int count) {
    return '$count كۈتۈپخانا';
  }

  @override
  String achievementsScore(int score) {
    return '$score نومۇر';
  }

  @override
  String get achievementsScoreLabel => 'نومۇر';

  @override
  String get achievementsTopRank => 'ئەڭ يۇقىرى دەرىجىگە يەتتىڭىز';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier دەرىجىسىگە يەنە $points نومۇر';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days كۈن ئۇدا';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'ئەڭ ياخشىسى: $days كۈن';
  }

  @override
  String get achievementsShowcase => 'كۆرگەزمە';

  @override
  String get achievementsUnlocked => 'ئېچىلغان';

  @override
  String get achievementsLocked => 'قۇلۇپلانغان';

  @override
  String get achievementsNothingHere => 'بۇ يەردە تېخى ھېچنېمە يوق.';

  @override
  String get achievementsHiddenBadge => 'يوشۇرۇن مۇۋەپپەقىيەت';

  @override
  String achievementsUnlockedOn(String date) {
    return '$date ئېچىلدى';
  }

  @override
  String achievementsPoints(int points) {
    return '$points نومۇر';
  }

  @override
  String get achievementsDailyQuests => 'كۈندىلىك';

  @override
  String get achievementsWeeklyQuests => 'ھەپتىلىك';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'كۈندىلىك ۋەزىپىلەرنى قايتا تارتىش';

  @override
  String get achievementsRerollWeekly => 'ھەپتىلىك ۋەزىپىلەرنى قايتا تارتىش';

  @override
  String get achievementsRerollOffer => 'بۇ گۇرۇپپىنى باشقىسىغا ئالماشتۇرۇش';

  @override
  String get achievementsRerollSpentDaily =>
      'بۈگۈن ئىشلىتىلدى، يېرىم كېچىدە (UTC) يېڭىلىنىدۇ';

  @override
  String get achievementsRerollSpentWeekly =>
      'بۇ ھەپتە ئىشلىتىلدى، دۈشەنبە (UTC) يېڭىلىنىدۇ';

  @override
  String get achievementsRerollConfirm => 'بۇ ۋەزىپىلەرنى قايتا تارتامسىز؟';

  @override
  String get achievementsRerollConfirmBody =>
      'كۈندە بىر قېتىم، ھەپتىدە بىر قېتىم قايتا ئالماشتۇرۇش پۇرسىتىڭىز بار؛ بۇ ھەرىكەت شۇ پۇرسەتنى ئىشلىتىدۇ.';

  @override
  String get achievementsRerollFailed =>
      'بۇ ۋەزىپىلەرنى ئالماشتۇرغىلى بولمىدى.';

  @override
  String get achievementsSuggested => 'كۆرۈشكە تەۋسىيە قىلىنغان مەزمۇنلار';

  @override
  String get achievementsNoSuggestions =>
      'بۇ بەلگە ئۈچۈن تەۋسىيە قىلىدىغان مەزمۇن يوق.';

  @override
  String get achievementsProgressLabel => 'ئىلگىرىلەش';

  @override
  String get achievementsLoadout => 'جابدۇقلار';

  @override
  String get achievementsLoadoutSubtitle =>
      'خەجلەيدىغان نومۇر ۋە سىزدىكى كۈچەيتكۈچلەر';

  @override
  String get achievementsAppearance => 'كۆرۈنۈش';

  @override
  String get achievementsAppearanceSubtitle =>
      'پروفىلىڭىزدىكى باش سۈرەت ۋە ئۇنۋان';

  @override
  String get achievementsAvatars => 'ئاۋاتارلار';

  @override
  String get achievementsTitles => 'ماۋزۇلار';

  @override
  String get achievementsEquipped => 'ئىشلىتىلىۋاتىدۇ';

  @override
  String get achievementsOwned => 'ئىگىلەنگەن';

  @override
  String achievementsEarnedAt(int score) {
    return 'ئومۇمىي نومۇر $score غا يەتكەندە ئېرىشىلىدۇ';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'بۇ مۇلازىمېتىردا ئىشلىتىشكە بولىدىغان باش سۈرەت ياكى ئۇنۋان يوق.';

  @override
  String get achievementsAppearanceFailed =>
      'پروفىل كۆرۈنۈشىنى ئۆزگەرتىشكە بولمىدى.';

  @override
  String get achievementsPowerUps => 'كۈچەيتكۈچلەر';

  @override
  String get achievementsStats => 'ستاتىستىكا';

  @override
  String get achievementsStatsSubtitle =>
      'رېكورتلىرىڭىز ۋە مۇلازىمېتىرنىڭ ئەھۋالى';

  @override
  String get achievementsStatsWatched => 'كۆرۈلگەن';

  @override
  String get achievementsStatsBests => 'ئەڭ ياخشى نەتىجىلەر';

  @override
  String get achievementsStatsHabits => 'ئادەتلەر';

  @override
  String get achievementsStatsVariety => 'كۆپ خىللىق';

  @override
  String get achievementsStatsServer => 'بۇ مۇلازىمېتىر';

  @override
  String get achievementsStatsClock => 'كۆرىدىغان ۋاقتىڭىز';

  @override
  String get achievementsStatItems => 'كۆرۈلگەن تۈرلەر';

  @override
  String get achievementsStatMovies => 'كۆرۈلگەن كىنولار';

  @override
  String get achievementsStatSeries => 'تاماملانغان يۈرۈشلۈكلەر';

  @override
  String get achievementsStatHours => 'كۆرۈلگەن سائەت';

  @override
  String get achievementsStatDays => 'كۆرگەن كۈنلەر';

  @override
  String get achievementsStatRewatches => 'قايتا كۆرۈشلەر';

  @override
  String get achievementsStatBestWatchStreak => 'ئەڭ ئۇزۇن ئۇدا كۆرۈش رېكورتى';

  @override
  String get achievementsStatBestLoginStreak => 'ئەڭ ئۇزۇن ئۇدا كىرىش رېكورتى';

  @override
  String get achievementsStatMostEpisodes => 'بىر كۈندىكى ئەڭ كۆپ قىسىم';

  @override
  String get achievementsStatMostMovies => 'بىر كۈندىكى ئەڭ كۆپ كىنو';

  @override
  String get achievementsStatLongestItem => 'ئەڭ ئۇزۇن يەككە تۈر';

  @override
  String get achievementsStatBestCombo => 'ئەڭ ياخشى بىرىكمە';

  @override
  String get achievementsStatLateNight => 'يېرىم كېچىلىك كۆرۈشلەر';

  @override
  String get achievementsStatEarlyMorning => 'سەھەرلىك كۆرۈشلەر';

  @override
  String get achievementsStatWeekend => 'ھەپتە ئاخىرىدىكى كۆرۈشلەر';

  @override
  String get achievementsStatDaysSignedIn => 'كىرگەن كۈنلەر';

  @override
  String get achievementsStatLibraries => 'زىيارەت قىلىنغان كۈتۈپخانىلار';

  @override
  String get achievementsStatGenres => 'كۆرۈلگەن ژانىرلار';

  @override
  String get achievementsStatDecades => 'كۆرۈلگەن ئون يىللىقلار';

  @override
  String get achievementsStatCountries => 'كۆرۈلگەن دۆلەتلەر';

  @override
  String get achievementsStatLanguages => 'كۆرۈلگەن تىللار';

  @override
  String get achievementsStatUsers => 'ئىشلەتكۈچى';

  @override
  String get achievementsStatBadgesUnlocked => 'ئېچىلغان بەلگىلەر';

  @override
  String get achievementsStatScoreEarned => 'توپلانغان نومۇر';

  @override
  String get achievementsStatCommonBadge => 'ئەڭ كۆپ ئۇچرايدىغان بەلگە';

  @override
  String get achievementsActivity => 'پائالىيەت';

  @override
  String get achievementsActivitySubtitle =>
      'مۇلازىمېتىردا يېقىندا ئېچىلغانلار';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user $badge بەلگىسىنى ئاچتى';
  }

  @override
  String get achievementsShop => 'دۇكان';

  @override
  String get achievementsShopSubtitle =>
      'نومۇر بىلەن تېخىمۇ كۆپ كۈچەيتكۈچ سېتىۋېلىش';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'ھازىرچە سېتىلىدىغان نەرسە يوق.';

  @override
  String get achievementsBuyConfirm => 'بۇنى سېتىۋالامسىز؟';

  @override
  String get achievementsBuyConfirmBody =>
      'بۇ بىۋاسىتە نومۇر بانكىڭىزدىن تۇتۇلىدۇ.';

  @override
  String get achievementsBuyFailed => 'ئۇنى سېتىۋېلىشقا بولمىدى.';

  @override
  String get achievementsScoreBank => 'نومۇر ئامبىرى';

  @override
  String get achievementsBoost => 'XP كۈچەيتكۈچ';

  @override
  String get achievementsBoostBody =>
      'بىر سائەت داۋامىدا نومۇرنى ئىككى ھەسسە قىلىدۇ. قايتا ئىشلەتسىڭىز بىر سائەتلىك ۋاقىت قايتىدىن باشلىنىدۇ.';

  @override
  String get achievementsDoubleCredit => 'قوش نومۇر';

  @override
  String get achievementsDoubleCreditBody =>
      'كېيىنكى تاماملىغان مەزمۇنىڭىز بەلگىلەرگە ئىككى ھەسسە ھېسابلىنىدۇ.';

  @override
  String get achievementsStreakFreeze => 'ئۇدا كۈن توڭلىتىش';

  @override
  String get achievementsStreakFreezeBody =>
      'ئۆتكۈزۈپ قويغان بىر كۈننى تولۇقلايدۇ. پەقەت بىر دانىلا زاپاس ساقلىغىلى بولىدۇ.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دانە بار',
      one: '1 دانە بار',
      zero: 'بىرىمۇ يوق',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'ھازىر ئاكتىپ';

  @override
  String get achievementsUsePowerUp => 'بۇ كۈچەيتكۈچنى ئىشلىتەمسىز؟';

  @override
  String get achievementsUsePowerUpBody => 'جەزملەشتۈرگەن ھامان سەرپ قىلىنىدۇ.';

  @override
  String get achievementsPowerUpFailed => 'بۇ كۈچەيتكۈچنى ئىشلەتكىلى بولمىدى.';

  @override
  String get achievementsHours => 'سائەت';

  @override
  String get achievementsStreak => 'ئۇدا كۈن';

  @override
  String get achievementsPeriodWeek => 'ھەپتە';

  @override
  String get achievementsPeriodMonth => 'ئاي';

  @override
  String get achievementsPeriodYear => 'يىل';

  @override
  String achievementsDaysWatched(int count) {
    return '$count كۈن كۆرۈلدى';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count بەلگە قولغا كەلتۈرۈلدى';
  }

  @override
  String get achievementsTopDirectors => 'ئەڭ كۆپ كۆرۈلگەن رېژىسسورلار';

  @override
  String get achievementsTopActors => 'ئەڭ كۆپ كۆرۈلگەن ئارتىسلار';

  @override
  String get achievementsLoadFailed =>
      'مۇۋەپپەقىيەتلىرىڭىزنى يۈكلىگىلى بولمىدى.';

  @override
  String get friends => 'دوستلار';

  @override
  String get friendsSubtitle =>
      'توردىكىلەرنى كۆرۈش ۋە بۇ مۇلازىمېتىردىكى كىشىلەر بىلەن پاراڭلىشىش';

  @override
  String get friendsShowButton => 'دوستلار كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges قىستۇرمىسىدىكى دوستلار ۋە سۆھبەت';

  @override
  String get friendsMessages => 'ئۇچۇرلار';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ئوقۇلمىغان $count ئۇچۇر',
      one: 'ئوقۇلمىغان 1 ئۇچۇر',
      zero: 'ئوقۇلمىغان ئۇچۇر يوق',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'دوستلۇق تەلەپلىرى';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تەلەپ سىزنى كۈتۈۋاتىدۇ',
      one: '1 تەلەپ سىزنى كۈتۈۋاتىدۇ',
      zero: 'كۈتۈۋاتقان تەلەپ يوق',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'دوست قوشۇش';

  @override
  String get friendsAddSubtitle => 'بۇ مۇلازىمېتىردىكى كىشىلەرنى تېپىش';

  @override
  String get friendsPrivacy => 'مەخپىيەتلىك';

  @override
  String get friendsPrivacySubtitle => 'دوستلىرىڭىز كۆرەلەيدىغان مەزمۇنلار';

  @override
  String get friendsOnline => 'توردا';

  @override
  String get friendsOffline => 'تور سىرتىدا';

  @override
  String get friendsNone =>
      'تېخى دوست يوق. بۇ يەردە كۆرۈش ئۈچۈن، بۇ مۇلازىمېتىردىكى كىشىلەرنى قوشۇڭ.';

  @override
  String friendsWatching(String title) {
    return '«$title» نى كۆرۈۋاتىدۇ';
  }

  @override
  String friendsLastWatched(String title) {
    return 'ئاخىرقى قېتىم كۆرگىنى $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'ئاخىرقى قېتىم كۆرۈنگىنى $time';
  }

  @override
  String get friendsLoadFailed =>
      'بۇنى يۈكلىگىلى بولمىدى. ئۇلىنىشىڭىزنى تەكشۈرۈپ قايتا سىناڭ.';

  @override
  String get friendsActionFailed =>
      'مەشغۇلات ئەمەلگە ئاشمىدى. بىرئازدىن كېيىن قايتا سىناڭ.';

  @override
  String get friendsIncoming => 'سىزنى كۈتۈۋاتقانلار';

  @override
  String get friendsOutgoing => 'سىز ئەۋەتكەنلەر';

  @override
  String get friendsNoRequests => 'دوستلۇق تەلىپى يوق.';

  @override
  String get friendsAccept => 'قوبۇل قىلىش';

  @override
  String get friendsDecline => 'رەت قىلىش';

  @override
  String get friendsCancelRequest => 'تەلەپنى بىكار قىلىش';

  @override
  String friendsRequestFrom(String name) {
    return '$name دوست بولۇشنى خالايدۇ';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name غا ئەۋەتكەن تەلىپىڭىزنى قايتۇرۇۋالامسىز؟';
  }

  @override
  String get friendsSearchHint => 'كىشىلەرنى ئىزدەش';

  @override
  String get friendsNoMatches => 'بۇ ئىسىمغا ماس كېلىدىغان ھېچكىم تېپىلمىدى.';

  @override
  String friendsRequestSent(String name) {
    return '$name غا تەلەپ ئەۋەتىلدى';
  }

  @override
  String get friendsSendRequest => 'دوست قىلىپ قوشۇش';

  @override
  String get friendsSendMessage => 'ئۇچۇر ئەۋەتىش';

  @override
  String friendsOpenItem(String title) {
    return '$title نى ئېچىش';
  }

  @override
  String get friendsRemove => 'دوستلۇقتىن چىقىرىش';

  @override
  String friendsRemoveBody(String name) {
    return '$name نى دوستلىرىڭىزدىن چىقىرامسىز؟ كېيىن قايتا قوشالايسىز.';
  }

  @override
  String get friendsBlock => 'چەكلەش';

  @override
  String get friendsUnblock => 'چەكلەشنى بىكار قىلىش';

  @override
  String friendsBlockBody(String name) {
    return '$name نى چەكلەمسىز؟ ئىككىڭلار بىر-بىرىڭلارغا بىۋاسىتە ئۇچۇر يوللىيالمايسىلەر. ئورتاق گۇرۇپپا سۆھبەتلىرى ئوچۇق قالىدۇ.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name نى چەكلەشنى بىكار قىلامسىز؟';
  }

  @override
  String get friendsBlocked => 'چەكلەنگەن ئىشلەتكۈچىلەر';

  @override
  String friendsProfileHidden(String name) {
    return '$name پروفىلىنى مەخپىي ساقلايدۇ.';
  }

  @override
  String get friendsAppearOffline => 'تورسىز كۆرۈنۈش';

  @override
  String get friendsAppearOfflineSubtitle =>
      'دوستلىرىڭىز سىزنى ھەمىشە توردا يوق دەپ كۆرىدۇ';

  @override
  String get friendsHideNowPlaying => 'كۆرۈۋاتقىنىمنى يوشۇرۇش';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'دوستلىرىڭىز سىزنى يەنىلا توردا كۆرىدۇ، ئەمما نېمە قويۇلۇۋاتقانلىقىنى كۆرمەيدۇ';

  @override
  String get friendsHideLastWatched => 'ئەڭ ئاخىرقى كۆرگىنىمنى يوشۇرۇش';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'توردا يوق ۋاقتىڭىزدا دوستلىرىڭىز ئەڭ ئاخىرى نېمە كۆرگەنلىكىڭىزنى كۆرمەيدۇ';

  @override
  String get friendsMessageNotifications => 'ئۇچۇر ئۇقتۇرۇشلىرى';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'دوستىڭىز سىزگە ئۇچۇر ئەۋەتكەندە بەننەر كۆرسىتىش';

  @override
  String get friendsMuteDuringPlayback => 'قويۇش جەريانىدا ئۈنسىز قىلىش';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'سىن قويۇلۇۋاتقاندا ياكى ئويۇن ئويناۋاتقاندا ئۇچۇر بەننەرلىرى كۆرۈنمەيدۇ';

  @override
  String get friendsSaveFailed => 'تەڭشەكلىرىڭىزنى ساقلىغىلى بولمىدى.';

  @override
  String get chatNew => 'يېڭى ئۇچۇر';

  @override
  String get chatNewSubtitle => 'دوستىڭىز بىلەن سۆھبەت باشلاش';

  @override
  String get chatNewGroup => 'يېڭى گۇرۇپپا';

  @override
  String get chatNewGroupSubtitle =>
      'بىر نەچچە دوست بىلەن بىرلا ۋاقىتتا سۆھبەتلىشىش';

  @override
  String get chatNone => 'تېخى ئۇچۇر يوق.';

  @override
  String get chatYou => 'سىز';

  @override
  String chatYouSaid(String text) {
    return 'سىز: $text';
  }

  @override
  String get chatPhoto => 'سۈرەت';

  @override
  String get chatEmoji => 'ئېموجى';

  @override
  String get chatEmojiSearch => 'ئېموجى ئىزدەش';

  @override
  String get chatNoRecentEmoji => 'يېقىندا ئىشلىتىلگەن ئېموجى يوق';

  @override
  String get chatViewPhoto => 'سۈرەتنى كۆرۈش';

  @override
  String get chatHint => 'ئۇچۇر يېزىڭ';

  @override
  String get chatAttach => 'سۈرەت ئەۋەتىش';

  @override
  String get chatEdited => 'تەھرىرلەندى';

  @override
  String get chatSeen => 'كۆرۈلدى';

  @override
  String get chatSent => 'ئەۋەتىلدى';

  @override
  String get chatEditing => 'ئۇچۇر تەھرىرلىنىۋاتىدۇ';

  @override
  String get chatMessageOptions => 'ئۇچۇر تاللانمىلىرى';

  @override
  String get chatDeleteBody => 'بۇ ئۇچۇرنى ھەممەيلەن ئۈچۈن ئۆچۈرەمسىز؟';

  @override
  String get chatClear => 'سۆھبەتنى تازىلاش';

  @override
  String get chatClearBody =>
      'بۇ سۆھبەتتىكى بارلىق ئۇچۇرلارنى ھەممەيلەن ئۈچۈن ئۆچۈرەمسىز؟';

  @override
  String get chatGroupInfo => 'گۇرۇپپا ئۇچۇرى';

  @override
  String get chatGroupName => 'گۇرۇپپا ئىسمى';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئەزا',
      one: '1 ئەزا',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'قۇرغۇچى';

  @override
  String get chatAdmin => 'باشقۇرغۇچى';

  @override
  String get chatMakeAdmin => 'باشقۇرغۇچى قىلىش';

  @override
  String get chatRemoveAdmin => 'باشقۇرغۇچىلىقنى ئېلىۋېتىش';

  @override
  String get chatRemoveMember => 'گۇرۇپپىدىن چىقىرىش';

  @override
  String get chatAddMember => 'كىشى قوشۇش';

  @override
  String get chatNobodyToAdd => 'قوشىدىغان ھېچكىم قالمىدى.';

  @override
  String get chatLeave => 'گۇرۇپپىدىن ئايرىلىش';

  @override
  String get chatLeaveBody =>
      'بۇ گۇرۇپپىدىن چىقىپ كېتەمسىز؟ قايتا قوشۇلۇش ئۈچۈن بىرسى سىزنى يەنە قوشۇشى كېرەك.';

  @override
  String get chatCreate => 'گۇرۇپپا قۇرۇش';

  @override
  String get chatPickMembers => 'ئاز دېگەندە ئىككى دوست تاللاڭ';

  @override
  String chatNewMessageFrom(String name) {
    return '$name دىن يېڭى ئۇچۇر';
  }

  @override
  String get chatImageTooLarge => 'بۇ سۈرەت 8 MB دىن چوڭ.';

  @override
  String get chatImageUnsupported =>
      'پەقەت PNG، JPEG، GIF ۋە WebP سۈرەتلىرىنىلا ئەۋەتكىلى بولىدۇ.';

  @override
  String get embeddedBrowserNotAvailable =>
      'بۇ سۇپىدا قىستۇرما تور كۆرگۈچ يوق.';

  @override
  String get adminRestartServerConfirmation =>
      'مۇلازىمېتىرنى راستىنلا قايتا قوزغىتامسىز؟';

  @override
  String get adminShutdownServerConfirmation =>
      'مۇلازىمېتىرنى راستىنلا تاقامسىز؟ ئۇنى قولدا قايتا قوزغىتىشىڭىز كېرەك بولىدۇ.';

  @override
  String get internal => 'ئىچكى';

  @override
  String get idle => 'بىكار';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'ئىشلەتكۈچى تېپىلمىدى';

  @override
  String get adminNoUsersMatchSearch => 'ئىزدىگىنىڭىزگە ماس ئىشلەتكۈچى يوق';

  @override
  String get adminNoDevicesFound => 'ئۈسكۈنە تېپىلمىدى';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'نۆۋەتتىكى سۈزگۈچلەرگە ماس ئۈسكۈنە يوق';

  @override
  String get remoteAccess => 'يىراقتىن زىيارەت';

  @override
  String get localOnly => 'پەقەت يەرلىك';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'مېدىيا ئىستاتىستىكىسىنى يۈكلەش مەغلۇپ بولدى';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'بارلىق مېدىيا ئامبارلىرىنىڭ بىرلەشتۈرۈلگەن ئىستاتىستىكىسى.';

  @override
  String get analyticsTopArtists => 'ئالدىنقى سەنئەتكارلار';

  @override
  String get analyticsTopAuthors => 'ئالدىنقى ئاپتورلار';

  @override
  String get analyticsTopContributors => 'ئالدىنقى تۆھپىكارلار';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئامبار',
      one: '1 ئامبار',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'بۇ تاللاش ئۈچۈن ئىندېكسلانغان مېدىيا ئومۇمىي سانلىرى تېخى يوق.';

  @override
  String get analyticsLibraryDetails => 'ئامبار تەپسىلاتلىرى';

  @override
  String get analyticsLibraryBreakdown => 'ئامبار تەقسىماتى';

  @override
  String get analyticsNoLibrariesAvailable => 'ئامبار يوق.';

  @override
  String get analyticsLibraryShare => 'كۈتۈپخانا بويىچە مەزمۇن نىسبىتى';

  @override
  String get analyticsTopRating => 'ئەڭ كۆپ ئۇچرايدىغان دەرىجە';

  @override
  String get analyticsTypicalRuntime => 'ئادەتتىكى قويۇلۇش ۋاقتى';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% مەزمۇن';
  }

  @override
  String get adminServerAdministrationTitle => 'مۇلازىمېتىر باشقۇرۇش';

  @override
  String get adminServerPathData => 'سانلىق مەلۇمات';

  @override
  String get adminServerPathImageCache => 'رەسىم غەملىكى';

  @override
  String get adminServerPathCache => 'غەملەك';

  @override
  String get adminServerPathLogs => 'خاتىرىلەر';

  @override
  String get adminServerPathMetadata => 'مېتا ئۇچۇر';

  @override
  String get adminServerPathTranscode => 'كود ئۆزگەرتىش';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'بۇ مۇلازىمېتىر ھېچقانداق يول قايتۇرمىدى.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ئىشلىتىلگەن';
  }

  @override
  String get userActivity => 'ئىشلەتكۈچى پائالىيىتى';

  @override
  String get systemEvents => 'سىستېما ھادىسىلىرى';

  @override
  String get needsAttention => 'دىققەت تەلەپ قىلىدۇ';

  @override
  String get homeVideos => 'ئائىلە سىنلىرى';

  @override
  String get mixedContent => 'ئارىلاش مەزمۇن';

  @override
  String get homeVideosAndPhotos => 'ئائىلە سىنلىرى ۋە سۈرەتلەر';

  @override
  String get mixedMoviesAndShows => 'ئارىلاش كىنو ۋە تىياتىرلار';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'خاتىرىلەنمە تېپىلمىدى';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension ئارخىپىدىن رەسىم بەتلىرى تېپىلمىدى.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'قىستۇرما سىزغۇچ مەغلۇپ بولدى ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB سىزغۇچى مەغلۇپ بولدى ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'ئوقۇغۇچ ئۈچۈن يەرلىك ھۆججەت كەم: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri دىن كىتاب سانلىق مەلۇماتىنى ئېچىۋاتقاندا HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'ئوقۇغىلى بولىدىغان كىتاب ئېغىزى يوق';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'قوللىمايدىغان كومىكس ئارخىپى فورماتى: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'بۇ سۇپىدا CBR ئاجرىتىش قىستۇرمىسى يوق.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr ئارخىپىنى ئاجرىتىش مەغلۇپ بولدى.';

  @override
  String get cb7ExtractionUnavailable =>
      'بۇ سۇپىدا CB7 ئاجرىتىش ئىقتىدارى يوق.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'بۇ سۇپىدا CB7 ئاجرىتىش قىستۇرمىسى يوق.';

  @override
  String get autoHdrSwitching => 'ئاپتوماتىك HDR ئالماشتۇرۇش';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR سىن قويۇلغاندا HDR نى ئۆزلۈكىدىن قوزغىتىپ، چېكىنگەندە ئېكران ھالىتىنى ئەسلىگە قايتۇرىدۇ.';

  @override
  String get whenFullscreen => 'پۈتۈن ئېكران بولغاندا';

  @override
  String get changeArtwork => 'بېزەك رەسىمىنى ئۆزگەرتىش';

  @override
  String get missing => 'كەم';

  @override
  String get clearAllArtworkButton => 'بارلىق بېزەك رەسىملىرى تازىلانسۇنمۇ؟';

  @override
  String get clearAllArtworkWarning =>
      'بارلىق چۈشۈرۈلگەن بېزەك رەسىملىرىنى راستىنلا تازىلامسىز؟';

  @override
  String get confirmClear => 'تازىلاشنى جەزملەش';

  @override
  String confirmClearMessage(String itemType) {
    return 'بۇ $itemType نى راستىنلا تازىلامسىز؟';
  }

  @override
  String get uploadButton => 'يوللامسىز؟';

  @override
  String get resolutionLabel => 'ئېنىقلىق: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'پەقەت كۆرۈنمە يۈز تىلىدىكى بېزەك رەسىملىرىنىلا كۆرسىتىش';

  @override
  String get confirmClearAll => 'ھەممىنى تازىلاشنى جەزملەش';

  @override
  String get imageUploadSuccess => 'رەسىم مۇۋەپپەقىيەتلىك يوللاندى!';

  @override
  String imageUploadFailed(String error) {
    return 'رەسىم يوللاش مەغلۇپ بولدى: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'رەسىمنى تەڭشەش مەغلۇپ بولدى: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'رەسىمنى ئۆچۈرۈش مەغلۇپ بولدى: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'بارلىق بېزەك رەسىملىرىنى تازىلاش مەغلۇپ بولدى: $error';
  }

  @override
  String get yes => 'ھەئە';

  @override
  String get posterCategory => 'پوستېر';

  @override
  String get backdropsCategory => 'تەگلىكلەر';

  @override
  String get bannerCategory => 'لەۋھە';

  @override
  String get logoCategory => 'لوگو';

  @override
  String get thumbnailCategory => 'كىچىك كۆرۈنۈش';

  @override
  String get artCategory => 'بېزەك';

  @override
  String get discArtCategory => 'دىسكا بېزىكى';

  @override
  String get screenshotCategory => 'ئېكران كۆرۈنۈشى';

  @override
  String get boxCoverCategory => 'قاپ مۇقاۋىسى';

  @override
  String get boxRearCoverCategory => 'قاپ ئارقا مۇقاۋىسى';

  @override
  String get menuArtCategory => 'تىزىملىك بېزىكى';

  @override
  String get confirmItemPoster => 'پوستېر';

  @override
  String get confirmItemBackdrop => 'تەگلىك';

  @override
  String get confirmItemBanner => 'لەۋھە';

  @override
  String get confirmItemLogo => 'لوگو';

  @override
  String get confirmItemThumbnail => 'كىچىك كۆرۈنۈش';

  @override
  String get confirmItemArt => 'بېزەك';

  @override
  String get confirmItemDiscArt => 'دىسكا بېزىكى';

  @override
  String get confirmItemScreenshot => 'ئېكران كۆرۈنۈشى';

  @override
  String get confirmItemBoxCover => 'قاپ مۇقاۋىسى';

  @override
  String get confirmItemBoxRearCover => 'قاپ ئارقا مۇقاۋىسى';

  @override
  String get confirmItemMenuArt => 'تىزىملىك بېزىكى';

  @override
  String get resolutionAll => 'ھەممىسى';

  @override
  String get resolutionHigh => 'يۇقىرى (1080p+)';

  @override
  String get resolutionMedium => 'ئوتتۇرا (720p)';

  @override
  String get resolutionLow => 'تۆۋەن (<720p)';

  @override
  String get sources => 'مەنبەلەر';

  @override
  String get audiobookChapters => 'بابلار';

  @override
  String get audiobookBookmarks => 'خەتكۈشلەر';

  @override
  String get audiobookNotes => 'ئىزاھاتلار';

  @override
  String get audiobookQueue => 'ئۆچرەت';

  @override
  String get audiobookTimeline => 'ۋاقىت ئوقى';

  @override
  String get audiobookTimelineEmpty => 'ۋاقىت ئوقى قۇرۇق';

  @override
  String get audiobookFocusedTimeline => 'مەركەزلەشكەن ۋاقىت ئوقى';

  @override
  String get audiobookFullTimeline => 'تولۇق ۋاقىت سىزىقى';

  @override
  String get audiobookExportBookmarks => 'خەتكۈشلەرنى چىقىرىش';

  @override
  String get audiobookExportNotes => 'ئىزاھاتلارنى چىقىرىش';

  @override
  String get audiobookExportAll => 'ھەممىنى چىقىرىش';

  @override
  String audiobookExportSuccess(String path) {
    return '$path غا چىقىرىلدى';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'چىقىرىش مەغلۇپ بولدى: $error';
  }

  @override
  String get audiobookLyrics => 'ناخشا تېكىستى';

  @override
  String get audiobookAddBookmark => 'خەتكۈش قوشۇش';

  @override
  String get audiobookAddNote => 'ئىزاھات قوشۇش';

  @override
  String get audiobookEditNote => 'ئىزاھاتنى تەھرىرلەش';

  @override
  String get audiobookNoteHint => 'بۇ پەيت ئۈچۈن ئىزاھات يېزىڭ';

  @override
  String get audiobookSleepTimer => 'ئۇيقۇ ۋاقىت ساناقچىسى';

  @override
  String get audiobookSleepOff => 'تاقاق';

  @override
  String get audiobookSleepEndOfChapter => 'باب ئاخىرى';

  @override
  String get audiobookSleepCustom => 'ئىختىيارى';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining قالدى';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مىنۇت',
      one: '1 مىنۇت',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'قويۇش سۈرئىتى';

  @override
  String get audiobookRemainingTime => 'قالغىنى';

  @override
  String get audiobookElapsedTime => 'ئۆتكىنى';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds سېكۇنت كەينىگە';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds سېكۇنت ئالدىغا';
  }

  @override
  String get audiobookPreviousChapter => 'ئالدىنقى باب';

  @override
  String get audiobookNextChapter => 'كېيىنكى باب';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total بابتىن $current-باب';
  }

  @override
  String get audiobookNoChapters => 'باب يوق';

  @override
  String get audiobookNoBookmarks => 'تېخى خەتكۈش يوق';

  @override
  String get audiobookNoNotes => 'تېخى ئىزاھات يوق';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position غا خەتكۈش قوشۇلدى';
  }

  @override
  String get audiobookSpeedReset => '1.0x قا قايتۇرۇش';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'ساقلاش';

  @override
  String get audiobookCancel => 'بىكار قىلىش';

  @override
  String get audiobookDelete => 'ئۆچۈرۈش';

  @override
  String get subtitlePreferencesDescription =>
      'ئېكران خېتى ھالەتلىرى، سۈكۈتتىكى تىللار، كۆرۈنۈش ۋە سىزىش تاللانمىلىرىنى ئۆزگەرتىڭ.';

  @override
  String get subtitleRendering => 'ئېكران خېتى سىزىلىشى';

  @override
  String get displayOptions => 'كۆرسىتىش تاللانمىلىرى';

  @override
  String get releaseDateAscending => 'تارقىتىلغان چېسلا (ئۆسۈش تەرتىپى)';

  @override
  String get releaseDateDescending => 'تارقىتىلغان چېسلا (كېمىيىش تەرتىپى)';

  @override
  String get groupContributions => 'تۆھپىلەرنى گۇرۇپپىلاش';

  @override
  String get groupMultipleRoles => 'كۆپ روللارنى گۇرۇپپىلاش';

  @override
  String get libraryWriteAccessWarningTitle =>
      'ئامبارغا يېزىش ھوقۇقى ئاگاھلاندۇرۇشى';

  @override
  String get libraryWriteAccessHowToFix => 'ھەل قىلىش ئۇسۇلى:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. مۇلازىمېتىردىكى مېدىيا ئامبار قىسقۇچلىرىڭىز ئۈچۈن Jellyfin مۇلازىمەت ئىشلەتكۈچىسىگە (مەسىلەن jellyfin ياكى Docker PUID/PGID) يېزىش ھوقۇقى بېرىڭ.\n\n2. ياكى Jellyfin باشقۇرۇش تاختىسى -> ئامبارلار غا بېرىپ، بۇ ئامبارنى تەھرىرلەپ، بېزەك رەسىملىرىنى Jellyfin نىڭ ئىچكى ساندانىدا ساقلاش ئۈچۈن «بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش» نى تاقاڭ.';

  @override
  String get dismiss => 'يېپىش';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return '«$libraryName» ئامبىرىڭىز بېزەك رەسىملىرىنى بىۋاسىتە مېدىيا قىسقۇچلىرىغا ساقلايدىغان قىلىپ سەپلەنگەن («بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش» قوزغىتىلغان). ئەمما Jellyfin يېزىش ھوقۇقىنى سىناپ كۆردى ۋە بۇ مۇندەرىجىگە ھۆججەت يازالمايدۇ:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin بېزەك رەسىمىنى يېڭىلىيالمىغاندەك قىلىدۇ. ئامبىرىڭىز بېزەك رەسىملىرىنى بىۋاسىتە مېدىيا قىسقۇچلىرىغا ساقلايدىغان قىلىپ سەپلەنگەن («بېزەك رەسىملىرىنى مېدىيا قىسقۇچلىرىغا ساقلاش» قوزغىتىلغان). بۇ خاتالىق ئادەتتە Jellyfin مۇلازىمېتىر جەريانىنىڭ مېدىيا مۇندەرىجىلىرىڭىزگە ھۆججەت يېزىش ھوقۇقى بولمىغاندا كۆرۈلىدۇ.';

  @override
  String get replay => 'قايتا قويۇش';

  @override
  String get fileInformation => 'ھۆججەت ئۇچۇرى';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'چوڭلۇقى: $size  •  فورماتى: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'قوشۇلغان ۋاقتى: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'بارلىق ($count) ئاۋاز يوللىرىنى كۆرسىتىش';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'بارلىق ($count) ئېكران خېتى يوللىرىنى كۆرسىتىش';
  }

  @override
  String get checkingDirectPlay =>
      'بىۋاسىتە قويۇش ئىقتىدارى تەكشۈرۈلۈۋاتىدۇ...';

  @override
  String get directPlayCapabilityLabel => 'بىۋاسىتە قويۇش ئىقتىدارى: ';

  @override
  String get forced => 'مەجبۇرىي';

  @override
  String get transcodeContainerNotSupported =>
      'قاچا فورماتىنى قويغۇچ قوللىمايدۇ.';

  @override
  String get transcodeVideoCodecNotSupported => 'سىن كودېكىنى قوللىمايدۇ.';

  @override
  String get transcodeAudioCodecNotSupported => 'ئاۋاز كودېكىنى قوللىمايدۇ.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'ئېكران خېتى فورماتىنى قوللىمايدۇ (كۆيدۈرۈش كېرەك).';

  @override
  String get transcodeAudioProfileNotSupported => 'ئاۋاز پروفىلىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoProfileNotSupported => 'سىن پروفىلىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoLevelNotSupported => 'سىن دەرىجىسىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'بۇ ئۈسكۈنە سىن ئېنىقلىقىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'سىن بىت چوڭقۇرلۇقىنى قوللىمايدۇ.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'سىن كادر تېزلىكىنى قوللىمايدۇ.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ھۆججەت بىت نىسبىتى قويغۇچنىڭ ئېقىم چېكىدىن ئېشىپ كەتتى.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'سىن بىت نىسبىتى ئېقىم چېكىدىن ئېشىپ كەتتى.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ئاۋاز بىت نىسبىتى ئېقىم چېكىدىن ئېشىپ كەتتى.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ئاۋاز قاناللىرىنىڭ سانىنى قوللىمايدۇ.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'ئاۋاز كودېكىنى ($codec) بىۋاسىتە قوللىمايدۇ.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'كۆرسەتمە: ئاۋاز قوبۇللىغۇچ ياكى ئاۋاز بالدىقىڭىز $codec نى قوللىسا، ئاۋاز تەڭشەكلىرىدىن «بىۋاسىتە ئۆتكۈزۈش»نى قوزغىتىڭ.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ئاۋاز قانال سانى (${channels}ch) قويغۇچ چەكلىمىسىدىن ئېشىپ كەتتى.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'كۆرسەتمە: ئاۋاز تەڭشەكلىرىدىن «ئەڭ كۆپ ئاۋاز قانىلى» ياكى كۆپ قاناللىق تۆۋەنلىتىپ ئارىلاشتۇرۇشنى تەڭشەڭ.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'بىۋاسىتە قويۇش تاقالغانلىقى ئۈچۈن، ASS/SSA ئاستى خەتلىرى كود ئايلاندۇرۇشنى تەلەپ قىلىدۇ.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'كۆرسەتمە: كود ئايلاندۇرماي بىۋاسىتە قويۇش ئۈچۈن، قويۇش تەڭشەكلىرىدىن «ASS/SSA بىۋاسىتە قويۇش»نى قوزغىتىڭ.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'بىۋاسىتە قويۇش تاقالغانلىقى ئۈچۈن، PGS ئاستى خەتلىرى كود ئايلاندۇرۇشنى تەلەپ قىلىدۇ.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'كۆرسەتمە: كود ئايلاندۇرماي بىۋاسىتە قويۇش ئۈچۈن، قويۇش تەڭشەكلىرىدىن «PGS بىۋاسىتە قويۇش»نى قوزغىتىڭ.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'ئاستى خەت فورماتى ($codec) بىۋاسىتە قوللانمايدۇ، شۇڭا سىنغا سىڭدۈرۈلۈشى كېرەك.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ھۆججەت بىت سۈرئىتى ($fileBitrate) تەڭشەلگەن ئېقىم چېكىدىن ($maxBitrate) ئېشىپ كەتتى.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ھۆججەتنىڭ بىت سۈرئىتى ($fileBitrate) مۇلازىمېتىردا بەلگىلەنگەن ئېقىم چەكلىمىسىدىن ($maxBitrate) ئېشىپ كەتكەن.';
  }

  @override
  String get transcodeBitrateHint =>
      'كۆرسەتمە: بىۋاسىتە ئېقىمغا رۇخسەت قىلىش ئۈچۈن، قويۇش تەڭشەكلىرىدىن «ئەڭ يۇقىرى ئېقىم بىت سۈرئىتى»نى ئاشۇرۇڭ.';

  @override
  String get transcodeResolutionHint =>
      'كۆرسەتمە: بىۋاسىتە ئېقىمغا رۇخسەت قىلىش ئۈچۈن، قويۇش تەڭشەكلىرىدىن «ئەڭ يۇقىرى ئېنىقلىق»نى ئاشۇرۇڭ.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'بۇ ئېكران سىننىڭ دىنامىك دائىرىسىنى (مەسىلەن: Dolby Vision / HDR) قوللىمايدۇ.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 كۈچەيتىش قاتلىمىنى بىۋاسىتە قويۇش ئېتىك.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'كۆرسەتمە: ئېكرانىڭىز قوللىسا، قويۇش تەڭشەكلىرىدىن «Dolby Vision Profile 7 بىۋاسىتە قويۇش»نى قوزغىتىڭ.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'ئىشلەتكۈچى تەڭشەكلىرىگە ئاساسەن، Dolby Vision زاپاس ھالىتى ئۈچۈن كود ئايلاندۇرۇش ئالدىن تاللانغان.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'كۆرسەتمە: كود ئايلاندۇرۇشتىن ساقلىنىش ئۈچۈن، قويۇش تەڭشەكلىرىدىن «Dolby Vision زاپاس ھالىتى»نى «HDR10 قىلىپ قويۇش»قا تەڭشەڭ.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'ئۇلانغان ئېكران HDR ياكى Dolby Vision نى قوللايدىغانلىقىنى بىلدۈرمىدى.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'ئۇلانغان ئېكراندا Dolby Vision زاپاس ھالىتى ئۈچۈن زۆرۈر بولغان HDR10 قوللىشى يوق.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ئاۋاز ئەۋرىشكە چاستوتىسىنى قوللىمايدۇ.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ئاۋاز بىت چوڭقۇرلۇقىنى قوللىمايدۇ.';

  @override
  String get transcodeRefFramesNotSupported =>
      'سىننىڭ پايدىلىنىش كادىرلىرى قويغۇچنىڭ چەكلىمىسىدىن ئېشىپ كەتتى.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'ئانامورفىك سىننى قوللىمايدۇ.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'قۇر ئاتلىما سىننى قوللىمايدۇ.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'ئىككىنچى ئاۋاز ئېقىمى ئۈچۈن كود ئايلاندۇرۇش زۆرۈر.';

  @override
  String get transcodeDirectPlayError =>
      'بۇ مېدىيا فورماتىدا بىۋاسىتە قويۇش قوللانمايدۇ.';

  @override
  String get sortServerOrder => 'مۇلازىمېتىر تەرتىپى';

  @override
  String get sortAlphabetical => 'ئېلىپبە تەرتىپى';

  @override
  String get sortReleaseAscending => 'تارقىتىلىش تەرتىپى (ئۆسۈش)';

  @override
  String get sortReleaseDescending => 'تارقىتىلىش تەرتىپى (كېمىيىش)';

  @override
  String get sortCustomDragDrop => 'ئىختىيارى (سۆرەپ-تاشلاش)';

  @override
  String sortCurrent(String option) {
    return 'تەرتىپلەش: $option';
  }

  @override
  String get playlistSortOptions => 'قويۇش تىزىملىكى تەرتىپلەش تاللانمىلىرى';

  @override
  String playlistSortPill(String sort) {
    return 'تەرتىپلەش: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'سۈزگۈچ: $filter';
  }

  @override
  String get resetSort => 'تەرتىپنى ئەسلىگە قايتۇرۇش';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode نى قايتا كۆرۈش';
  }

  @override
  String get rewatchPlaylist => 'قايتا كۆرۈش تىزىملىكى';

  @override
  String get noSubtitlesFound => 'ئېكران خېتى تېپىلمىدى.';

  @override
  String get adminControls => 'باشقۇرغۇچى كونتروللىرى';

  @override
  String get impellerRendering => 'سىزىش ماتورى (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller بولسا Flutter نىڭ زامانىۋى GPU سىزغۇچى بولۇپ، ھەرىكەتلەرنى تېخىمۇ سىلىق قىلىپ توختاپ قېلىشنى ئازايتىدۇ. بەزى TV قۇتىلىرى ۋە كونا GPU لاردا خاتالىق ياكى قارا سىن پەيدا قىلىشى مۇمكىن؛ شۇنداق ئەھۋال كۆرۈلسە ئۇنى تاقاق قىلىڭ. ئاپتوماتىك ئۈسكۈنىڭىزگە ئەڭ ماس سۈكۈتتىكىنى تاللايدۇ. قوللىنىش ئۈچۈن Moonfin نى قايتا قوزغىتىڭ.';

  @override
  String get impellerAuto => 'ئاپتوماتىك';

  @override
  String get impellerOn => 'ئوچۇق';

  @override
  String get impellerOff => 'تاقاق';

  @override
  String get impellerRestartTitle => 'قايتا قوزغىتىش كېرەك';

  @override
  String get impellerRestartMessage =>
      'سىزىش ماتورىنى ئۆزگەرتىش ئۈچۈن Moonfin قايتا قوزغىتىلىشى كېرەك. ئەپنى ھازىر تاقاپ، ئاندىن قايتا ئېچىڭ.';

  @override
  String get impellerCloseNow => 'ئەپنى ھازىر تاقاش';

  @override
  String get adminRefreshLibrary => 'ئامبارنى يېڭىلاش';

  @override
  String get adminRefreshAllLibraries => 'بارلىق ئامبارلارنى يېڭىلاش';

  @override
  String get adminRepoSortDateOldest => 'قوشۇلغان چېسلا (كونىسى ئالدىدا)';

  @override
  String get adminRepoSortDateNewest => 'قوشۇلغان چېسلا (يېڭىسى ئالدىدا)';

  @override
  String get adminRepoSortNameAsc => 'ئېلىپبە تەرتىپى (A دىن Z گە)';

  @override
  String get adminRepoSortNameDesc => 'ئېلىپبە تەرتىپى (Z دىن A غا)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'مۇلازىمېتىر ئىستاتىستىكىسى يۈكلىنىۋاتىدۇ... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'مەنبەگە ماسلاش';

  @override
  String get imdbTop250Movies => 'IMDb ئالدىنقى 250 كىنو';

  @override
  String get imdbTop250TvShows => 'IMDb ئالدىنقى 250 تېلېۋىزىيە تىياتىرى';

  @override
  String get imdbMostPopularMovies => 'IMDb ئەڭ ئالقىشلانغان كىنولار';

  @override
  String get imdbMostPopularTvShows =>
      'IMDb ئەڭ ئالقىشلانغان تېلېۋىزىيە تىياتىرلىرى';

  @override
  String get imdbLowestRatedMovies => 'IMDb ئەڭ تۆۋەن باھالانغان كىنولار';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb ئەڭ يۇقىرى باھالانغان ئىنگلىزچە كىنولار';

  @override
  String get addToWatchlist => 'كۆرۈش تىزىملىكىگە قوشۇش';

  @override
  String get removeFromWatchlist => 'كۆرۈش تىزىملىكىدىن چىقىرىش';

  @override
  String get watchlistUpdateFailed => 'كۆرۈش تىزىملىكىنى يېڭىلىغىلى بولمىدى';

  @override
  String get adminSearchParameters => 'ئىزدەش پارامېتىرلىرى';

  @override
  String get adminCurrentMetadata => 'ھازىرقى مېتا سانلىق مەلۇماتلار';

  @override
  String get adminLabelYear => 'يىل';

  @override
  String get adminReplaceImages => 'مەۋجۇت سۈرەتلەرنى ئالماشتۇرۇش';

  @override
  String get adminBackToSearch => 'ئىزدەش شەرتلىرىگە قايتىش';

  @override
  String get grouping => 'گۇرۇپپىلاش';

  @override
  String get groupByType => 'تۈرى بويىچە گۇرۇپپىلاش';

  @override
  String get playlistTypes => 'قويۇش تىزىملىكى تۈرلىرى';

  @override
  String get playlistTypeVideo => 'سىن';

  @override
  String get playlistTypeMusicVideo => 'مۇزىكا سىنى';

  @override
  String get playlistTypeAudio => 'ئاۋاز (مۇزىكا)';

  @override
  String get playlistTypeAudiobook => 'ئاۋازلىق كىتاب';

  @override
  String get playlistTypeBook => 'كىتاب';

  @override
  String get playlistTypePhoto => 'سۈرەت';

  @override
  String get playlistTypeMixed => 'ئارىلاش';

  @override
  String get videoPlaylistsSection => 'سىن قويۇش تىزىملىكلىرى';

  @override
  String get musicVideoPlaylistsSection => 'مۇزىكا سىن قويۇش تىزىملىكلىرى';

  @override
  String get audioPlaylistsSection => 'ئاۋاز قويۇش تىزىملىكلىرى';

  @override
  String get audiobookPlaylistsSection => 'ئاۋازلىق كىتاب قويۇش تىزىملىكلىرى';

  @override
  String get bookPlaylistsSection => 'كىتاب قويۇش تىزىملىكلىرى';

  @override
  String get photoPlaylistsSection => 'سۈرەت قويۇش تىزىملىكلىرى';

  @override
  String get mixedPlaylistsSection => 'ئارىلاش قويۇش تىزىملىكلىرى';

  @override
  String get currentTime => 'ھازىرقى ۋاقىت';

  @override
  String get playbackTimeDisplay => 'ئىلگىرىلەش بالدىقى ۋاقتى';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'قويۇش ئىلگىرىلەش بالدىقى ئەتراپىدا قايسى ۋاقىت بەلگىلىرىنىڭ كۆرۈنىدىغانلىقىنى تاللاڭ.';

  @override
  String get playbackTimeTotal => 'ئومۇمىي ۋاقىت';

  @override
  String get playbackTimeRemaining => 'قالغان ۋاقىت';

  @override
  String get playbackTimeEndsAt => 'تۈگەش ۋاقتى';

  @override
  String get playbackTimeElapsed => 'ئۆتكەن ۋاقىت';

  @override
  String get playbackTimeVideoSection => 'سىن قويغۇچ';

  @override
  String get playbackTimeMusicSection => 'مۇزىكا قويغۇچ';

  @override
  String get playbackTimeSlotDescription =>
      'بۇ يەردە نېمە كۆرسىتىلىدىغانلىقىنى تاللاڭ، ياكى يوشۇرۇڭ.';

  @override
  String get playbackTimeAboveBarLeft => 'بالداق ئۈستى، سول';

  @override
  String get playbackTimeAboveBarCenter => 'بالداق ئۈستى، ئوتتۇرا';

  @override
  String get playbackTimeAboveBarRight => 'بالداق ئۈستى، ئوڭ';

  @override
  String get playbackTimeBelowBarLeft => 'بالداق ئاستى، سول';

  @override
  String get playbackTimeBelowBarCenter => 'بالداق ئاستى، ئوتتۇرا';

  @override
  String get playbackTimeBelowBarRight => 'بالداق ئاستى، ئوڭ';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'مۇزىكا ئىلگىرىلەش بالدىقىنىڭ ئوڭ تەرىپىدە نېمە كۆرسىتىلىدىغانلىقىنى تاللاڭ.';

  @override
  String get groupByTitle => 'گۇرۇپپىلاش ئۇسۇلى';

  @override
  String get groupByDecade => 'ئون يىللىق (يىل)';

  @override
  String get groupByParentalRating => 'ئاتا-ئانىلار دەرىجىسى';

  @override
  String get groupByStudio => 'ستۇدىيە';

  @override
  String get showAlphabeticalFilters => 'ئېلىپبە كۆرسىتىش';

  @override
  String get libraryFolderView => 'قىسقۇچ كۆرۈنۈشى';

  @override
  String get personalRatingStyle => 'شەخسىي باھا ئۇسلۇبى';

  @override
  String get personalRatingThumbs => 'ياقتۇرۇش / ياقتۇرماسلىق';

  @override
  String get personalRatingStars => '5 يۇلتۇز';

  @override
  String get personalRatingNumeric => '10 باللىق رەقەملىك باھا';

  @override
  String get personalRatingIntervals => 'باھا ئارىلىقى';

  @override
  String get personalRatingIntervalWhole => 'پۈتۈن (1)';

  @override
  String get personalRatingIntervalHalf => 'يېرىم (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'چارەك (0.25)';

  @override
  String get rate => 'باھا بېرىش';

  @override
  String get like => 'ياقتۇرۇش';

  @override
  String get dislike => 'ياقتۇرماسلىق';

  @override
  String get personalRatingClear => 'باھانى تازىلاش';

  @override
  String get personalRatingRated => 'باھا بېرىلگەن';

  @override
  String get personalRatingMine => 'مېنىڭ باھام';

  @override
  String get personalRatingSaveFailed => 'باھانى ساقلىغىلى بولمىدى';

  @override
  String get increase => 'ئاشۇرۇش';

  @override
  String get decrease => 'كېمەيتىش';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'كۆرۈلۈۋاتقان';

  @override
  String get filterUnreleased => 'تېخى چىقمىغان';

  @override
  String get filterTrailers => 'ئالدىن كۆرۈنۈشلەر';

  @override
  String get filterExtras => 'قوشۇمچىلار';

  @override
  String get filterThemeSongs => 'تېما ناخشىلىرى';

  @override
  String get filterThemeVideos => 'تېما سىنلىرى';

  @override
  String get source => 'مەنبە';

  @override
  String get years => 'يىللار';

  @override
  String get audioLanguage => 'ئاۋاز تىلى';

  @override
  String get subtitleLanguage => 'ئاستى خەت تىلى';

  @override
  String get clearFilters => 'سۈزگۈچلەرنى تازىلاش';

  @override
  String get seerrShortcutsRow => 'Seerr كۆز يۈگۈرتۈش';

  @override
  String get seerrReleased => 'تارقىتىلغان ۋاقتى';

  @override
  String get seerrMinRating => 'ئەڭ تۆۋەن باھا';

  @override
  String get seerrMinVotes => 'ئەڭ تۆۋەن ئاۋاز سانى';

  @override
  String get seerrOriginalLanguage => 'ئەسلى تىل';

  @override
  String get seerrRuntime => 'ئۇزۇنلۇقى';

  @override
  String get seerrStatusReturning => 'داۋاملىشىۋاتىدۇ';

  @override
  String get seerrStatusPlanned => 'پىلانلانغان';

  @override
  String get seerrStatusInProduction => 'ئىشلىنىۋاتىدۇ';

  @override
  String get seerrStatusCanceled => 'بىكار قىلىندى';

  @override
  String get seerrStatusPilot => 'سىناق قىسىم';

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
  String get subtitleHdrSeparate => 'ئايرىم HDR ئۇسلۇبى';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR دا ئاق رەڭ SDR دىكىگە قارىغاندا كۆپ يورۇق بولىدۇ، شۇڭا بۇ يەردە سۇسراق ئۇسلۇب تاللىسىڭىز كۆزنى چاقمايدۇ';

  @override
  String get subtitleBold => 'توم خەت';

  @override
  String get subtitleStrokeWidth => 'خەت گىرۋىكى قېلىنلىقى';

  @override
  String get subtitleFont => 'خەت نۇسخىسى';

  @override
  String get subtitleFontDescription =>
      'خەت نۇسخىلىرى تۇنجى قېتىم تاللانغاندا Google Fonts دىن چۈشۈرۈلىدۇ';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font نى چۈشۈرگىلى بولمىدى';
  }

  @override
  String get subtitleShadow => 'خەت سايىسى';

  @override
  String get subtitleShadowIntensity => 'سايە قويۇقلۇقى';

  @override
  String get subtitleShadowOffset => 'سايە سىلجىشى';

  @override
  String get subtitleShadowBlur => 'سايە غۇۋالىقى';

  @override
  String get scrollSensitivity => 'سىيرىش سېزگۈرلۈكى';

  @override
  String get scrollSensitivitySubtitle =>
      'چاشقىنەك چاقىنى بىر قەدەم دومىلاتقاندا سىيرىلىدىغان ئارىلىق';

  @override
  String get mediaDetailsAndSpoilers =>
      'مېدىيا تەپسىلاتلىرى ۋە ۋەقەلىك ئاشكارىلاش';

  @override
  String get openTrailersExternally =>
      'تەشۋىقات فىلىملىرىنى سىرتقى ئەپتە ئېچىش';

  @override
  String get openTrailersExternallySubtitle =>
      'تەشۋىقات فىلىملىرى ئىچكى قويغۇچ ئورنىغا YouTube ئەپى ياكى توركۆرگۈدە ئېچىلىدۇ';

  @override
  String get hideDetailsMediaDescription => 'مېدىيا چۈشەندۈرۈشىنى يوشۇرۇش';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'كىنو ياكى قىسىمنىڭ چۈشەندۈرۈش تېكىستىنى يوشۇرۇش.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'مېدىيا چۈشەندۈرۈشىنى كۆرسىتىش/يوشۇرۇش';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'ھەرخىل تەپسىلات بەتلىرىدىن مېدىيا چۈشەندۈرۈشلىرىنى يوشۇرىدۇ.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'مېدىيا چۈشەندۈرۈشىنىڭ كۆرۈنۈشى';

  @override
  String get hideMediaDescriptionMovie => 'كىنو بەتلىرى';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'كىنو تەپسىلات بەتلىرىدىكى چۈشەندۈرۈشلەرنى يوشۇرۇش';

  @override
  String get hideMediaDescriptionShow => 'يۈرۈشلۈك بەتلىرى';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'يۈرۈشلۈك تەپسىلات بەتلىرىدىكى چۈشەندۈرۈشلەرنى يوشۇرۇش';

  @override
  String get hideMediaDescriptionSeason => 'پەسىل بەتلىرى';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'پەسىل تەپسىلات بەتلىرىدىكى چۈشەندۈرۈشلەرنى يوشۇرۇش';

  @override
  String get hideMediaDescriptionEpisode => 'قىسىم بەتلىرى';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'قىسىم تەپسىلات بەتلىرى، پەسىل قىسىم تىزىملىكلىرى ۋە قويغۇچ تارتمىسىدىكى چۈشەندۈرۈشلەرنى يوشۇرۇش';

  @override
  String get hideMediaDescriptionBoxSet => 'توپلام بەتلىرى';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'توپلام ۋە يىغما توپلام بەتلىرىدىكى چۈشەندۈرۈشلەرنى يوشۇرۇش';

  @override
  String get detailUseSeriesThumbnails => 'يۈرۈشلۈك كىچىك سۈرەتلىرىنى ئىشلىتىش';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'كلاسسىك تەپسىلاتلار بېتىدىكى بارلىق كىچىك سۈرەتلەرنى يۈرۈشلۈكنىڭ كىچىك سۈرىتىگە ئالماشتۇرۇش';

  @override
  String get minimalistEpisodeDetails => 'ئىخچام قىسىم تەپسىلاتلىرى';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'ئىخچام ئۇسلۇبىدىكى قىسىم كارتىلىرىدا ھەربىر قىسىمنىڭ چۈشەندۈرۈشى، ئۇزۇنلۇقى ۋە كۆرۈش ئىلگىرىلىشىنى كۆرسىتىدۇ.';

  @override
  String get hideHomeMediaDescription => 'مېدىيا چۈشەندۈرۈشىنى يوشۇرۇش';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'كىنو ياكى قىسىمنىڭ چۈشەندۈرۈش تېكىستىنى يوشۇرۇش.';

  @override
  String get hideHomeWatchProgress => 'كۆرۈش جەريانىنى يوشۇرۇش';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'كۆرۈشنى باشلىغان پوستېرلاردىكى جەريان بالدىقىنى يوشۇرۇش.';

  @override
  String get hideHomeUnwatchedCount => 'كۆرۈلمىگەن قىسىم سانىنى يوشۇرۇش';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'قانچە كۆرۈلمىگەن قىسىم بارلىقىنى كۆرسىتىدىغان بەلگىنى يوشۇرۇش.';

  @override
  String get continueWatchingAndNextUpHeader => 'داۋاملىق كۆرۈش ۋە كېيىنكىسى';

  @override
  String get setupSkip => 'تەڭشەشنى ئاتلاش';

  @override
  String get setupNavbarQuestion => 'يولباشلاش بالدىقى قەيەردە تۇرسۇن؟';

  @override
  String get setupMediaBarQuestion =>
      'باش بېتىڭىزنىڭ ئۈستى قىسمى قانداق كۆرۈنۈشى كېرەك؟';

  @override
  String get setupHomeRowsQuestion => 'قاتارلىرىڭىز قانداق كۆرۈنۈشى كېرەك؟';

  @override
  String get setupDetailQuestion =>
      'كىنو ياكى يۈرۈشلۈكنى ئاچقاندا قانداق كۆرۈنۈشى كېرەك؟';

  @override
  String get setupTourQuestion =>
      'ھەممىسى تەييار. يەنە نېمىلەر بارلىقىنى كۆرۈڭ.';

  @override
  String get setupPlaybackLanguages => 'قويۇش تىللىرى';

  @override
  String get setupOptional => 'ئىختىيارىي';

  @override
  String get setupStyleClassic => 'كلاسسىك';

  @override
  String get setupStyleModern => 'زامانىۋى';

  @override
  String get setupRowsClassicHint =>
      'ئىخچام. ئېكراندا بىرلا ۋاقىتتا تېخىمۇ كۆپ قۇر كۆرۈنىدۇ.';

  @override
  String get setupRowsModernHint => 'ئاستىدا ماۋزۇسى بار چوڭراق كارتىلار.';

  @override
  String get setupRowsCarouselHint =>
      'ئاستىدا چوڭ تەپسىلاتلار تاختىسى بار پوستېرلار.';

  @override
  String get setupDetailClassicHint => 'ھەممىسى مەركەزدە بىر قاتار تىزىلغان.';

  @override
  String get setupDetailModernHint =>
      'كىنوچە ئۇسلۇبتا، ئارتىسلار ۋە قوشۇمچە مەزمۇنلار بەتكۈچلىرى بار.';

  @override
  String get setupStyleSpotlight => 'فوكۇس';

  @override
  String get setupDetailSpotlightHint =>
      'باش سۈرەت ئاساس قىلىنىدۇ، ئارتىسلار ۋە قوشۇمچە مەزمۇنلار قاڭقىما كارتا شەكلىدە كۆرسىتىلىدۇ.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'تولۇق ئېكران، بەتكۈچلەرنىڭ ئورنىغا بۆلەكلەر ئۈستى-ئۈستىگە تىزىلىدۇ.';

  @override
  String get setupStyleMinimalist => 'ئىخچام';

  @override
  String get setupDetailMinimalistHint =>
      'سۈرەت، بىرلا قويۇش كۇنۇپكىسى ۋە قىسىملار.';

  @override
  String get setupStyleStage => 'سەھنە';

  @override
  String get setupDetailStageHint =>
      'پوستېر ئالدىدا، ئاستىدا قويۇش كۇنۇپكىسى، يېنىدا تەپسىلاتلار كۆرۈنىدۇ.';

  @override
  String get setupStylePremiere => 'تۇنجى قويۇلۇش';

  @override
  String get setupDetailPremiereHint =>
      'ئىسمى پۈتۈن ئېكرانلىق ئارقا كۆرۈنۈشنىڭ ئوتتۇرىسىدا، قالغان ھەممىسى تۆۋەندە كۆرۈنىدۇ.';

  @override
  String get setupStyleQuickLook => 'تېز كۆرۈش';

  @override
  String get setupDetailQuickLookHint =>
      'ھازىرقى ئېكران ئۈستىدە ئېچىلىدىغان تارتىلما كۆزنەك بولۇپ، قويۇش كۇنۇپكىسى ۋە ئاساسىي ئۇچۇرلارنى كۆرسىتىدۇ؛ تولۇق بېتىنى بىرلا بېسىپ ئاچالايسىز.';

  @override
  String get setupStyleFrost => 'قىرو';

  @override
  String get setupDetailFrostHint =>
      'ئىسمى تۇتۇقلاشتۇرۇلغان رەسىمى ئۈستىدىكى ئەينەك كۆزنەكتە، بەتكۈچلەر كۇنۇپكىلارنىڭ ئاستىدا كۆرۈنىدۇ.';

  @override
  String get setupStyleMarquee => 'كىنو تاختىسى';

  @override
  String get setupDetailMarqueeHint =>
      'ماۋزۇ ئۈستىدە چىراغلىق بەتكۈچلەر، قويۇش ئۈچۈن بېلەت كۇنۇپكىسى ۋە بەتنىڭ ھەر بىر قىسمى ئايرىم بەتكۈچتە.';

  @override
  String get marqueeNowShowing => 'ھازىر قويۇلۇۋاتىدۇ';

  @override
  String get marqueeDirectorsWriters => 'رېژىسسورلار ۋە سېنارىيە ئاپتورلىرى';

  @override
  String get marqueePartOf => 'تەۋە توپلام';

  @override
  String marqueeEpisodeNumber(int episode) {
    return '$episode-قىسىم';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'بۇ ئۈسكۈنىدە بىۋاسىتە قويۇش';

  @override
  String get marqueeEpisodeDetails => 'قىسىم تەپسىلاتلىرى';

  @override
  String get marqueeOpenSeason => 'پەسىلنى ئېچىش';

  @override
  String get marqueeNowReading => 'ھازىر ئوقۇلۇۋاتىدۇ';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series، $number-كىتاب';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$count بابنىڭ $number-بابى';
  }

  @override
  String get marqueePerson => 'شەخس';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئەسەردە',
      one: '1 ئەسەردە',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'پات يېقىندا';

  @override
  String get marqueeNotInLibrary => 'كۈتۈپخانىڭىزدا يوق';

  @override
  String marqueeRequestedOn(String date) {
    return 'تەلەپ قىلىنغان: $date';
  }

  @override
  String get marqueeArtist => 'سەنئەتكار';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تۈر',
      one: '1 تۈر',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كىنو',
      one: '1 كىنو',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position / $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'كۈتۈپخانىڭىزدا $count دانە بار';
  }

  @override
  String get marqueeDirectPlayNo => 'بۇ ئۈسكۈنىدە كود ئايلاندۇرۇلىدۇ';

  @override
  String get setupNavbarStyleQuestion => 'ئاستى بالداق قانداق كۆرۈنسۇن؟';

  @override
  String get setupTopNavbarStyleQuestion =>
      'ئۈستى بالداق قانداق كۆرۈنۈشى كېرەك؟';

  @override
  String get setupSidebarStyleQuestion => 'يان بالداق قانداق كۆرۈنۈشى كېرەك؟';

  @override
  String get setupNavbarStyleDockHint =>
      'ھەر بىر بەتكۈچنىڭ ئاستىدا نامى بار لەيلىمە كاپسۇل.';

  @override
  String get setupNavbarStyleSplitHint =>
      'ئىزدەشنىڭ ئۆز كۇنۇپكىسى بولىدۇ، سىيرىغاندا بالداق كىچىكلەيدۇ.';

  @override
  String get setupNavbarStyleStripHint =>
      'ئاستىنقى گىرۋەك بويىچە سوزۇلغان تولۇق كەڭلىكتىكى بالداق.';

  @override
  String get setupPickALook => 'كۆرۈنۈش تاللاڭ';

  @override
  String get setupTourMoreHeader =>
      'تەڭشەكلەردە تېخىمۇ كۆپ ئىقتىدارلار كۈتۈۋاتىدۇ';

  @override
  String get setupTourBulletRequests => 'Seerr تەلەپلىرى';

  @override
  String get setupTourBulletThemes => 'ئىختىيارىي تېمىلار';

  @override
  String get setupTourBulletDownloads => 'تورسىز چۈشۈرۈشلەر';

  @override
  String get setupTourBulletMore => 'ۋە يەنە نۇرغۇنلىرى';

  @override
  String setupStepOf(int current, int total) {
    return '$total قەدەمنىڭ $current-قەدىمى';
  }

  @override
  String get setupCurrent => 'نۆۋەتتىكى';

  @override
  String get setupMoonbaseTitle => 'مۇلازىمېتىرىڭىزغا Moonbase نى قوشۇش';

  @override
  String get setupMoonbaseHint =>
      'Moonfin نىڭ تېخىمۇ كۆپ ئىقتىدارلىرىنى ئاچىدىغان ھەقسىز مۇلازىمېتىر قىستۇرمىسى';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase ھەقسىز بولۇپ، مۇلازىمېتىرىڭىزدا ئىشلەيدۇ. ئۇنىڭ بىلەن Moonfin تۆۋەندىكى ئىقتىدارلارغا ئېرىشىدۇ:';

  @override
  String get setupMoonbaseAskAdmin =>
      'ئۇنى پەقەت مۇلازىمېتىر باشقۇرغۇچىسىلا قاچىلىيالايدۇ. ئۇلارغا بۇ ئۇلانمىنى ئەۋەتىڭ.';

  @override
  String get setupMoonbaseManualSteps =>
      'مۇلازىمېتىرىڭىزغا قاچىلاش ئۈچۈن بىرقانچە قەدەم كېتىدۇ. بارلىق قەدەملەر مۇشۇ ئۇلانمىدا.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase قاچىلىنىۋاتىدۇ...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase قاچىلاندى. ئۇ مۇلازىمېتىر قايتا قوزغالغاندا ئىشقا كىرىشىدۇ، بۇ ھازىر قويۇلۇۋاتقان ھەرقانداق مەزمۇننى توختىتىدۇ.';

  @override
  String get setupMoonbaseRestarting =>
      'مۇلازىمېتىر قايتا قوزغىلىۋاتىدۇ. قايتا ئېچىلغاندا Moonbase قوزغىلىدۇ.';

  @override
  String get moonbaseFeatureSync =>
      'تەڭشەكلەر ئۈسكۈنىلىرىڭىز ئارا ماسقەدەملىنىدۇ';

  @override
  String get moonbaseFeatureRatings => 'قوشۇمچە باھالار ۋە TMDB ئوبزورلىرى';

  @override
  String get moonbaseFeatureRows =>
      'ياقتۇرغان تىزىملىكلىرىڭىزدىن قۇرۇلغان خاس قۇرلار';

  @override
  String get moonbaseFeatureGames =>
      'ساقلانمىلىرى ماسقەدەملەنگەن رېترو ئويۇنلار';

  @override
  String get moonbaseFeatureCalendar => 'يېقىندا چىقىدىغان مەزمۇنلار كالېندارى';

  @override
  String get moonbaseFeatureCollections =>
      'ھەر بىر توپلام ئۈچۈن ئۆزىڭىزنىڭ تەرتىپى';

  @override
  String get moonbaseFeatureMessages =>
      'مۇلازىمېتىر باشقۇرغۇچىڭىزدىن كەلگەن ئۇچۇرلار';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase نى قاچىلىغىلى بولمىدى. $error';
  }

  @override
  String get setupTvHint =>
      'ئۈستى-ئاستى: ئالدىن كۆرۈش · OK: تاللاش · ئىككى قېتىم قايتىش: ئاتلاش';

  @override
  String get setupNavbarTopHint => 'بەتكۈچلەر ئېكراننىڭ ئۈستىدە جايلىشىدۇ.';

  @override
  String get setupNavbarLeftHint => 'سول تەرەپتىكى ئىنچىكە سىنبەلگە بالدىقى.';

  @override
  String get setupNavbarBottomHint =>
      'ئاستىنقى گىرۋەكتىكى بەتكۈچلەر، باش بارمىقىڭىزغا قولاي جايدا.';

  @override
  String get setupMediaBarMoonfinHint =>
      'ماۋزۇ، تەپسىلاتلار ۋە قىسقىچە تونۇشتۇرۇش ئۈستىگە قويۇلغان چوڭ سۈرەت.';

  @override
  String get setupMediaBarMakdHint =>
      'چوڭ ماۋزۇ لوگوسى ئاساس قىلىنغان چوڭ سۈرەت.';

  @override
  String get setupMediaBarBookshelfHint =>
      'ئەسەرلەر كىتاب قىرىدەك تىزىلىپ، تاللانغىنى ئالدىغا قارىتىپ كۆرسىتىلىدۇ.';

  @override
  String get setupMediaBarGalleryHint =>
      'تاللانغان ئەسەر كېڭەيتىلىپ، كېيىنكى بىر قانچىسى يېنىدا تىزىلىپ كۆرۈنىدۇ.';

  @override
  String get setupMediaBarBannerHint =>
      'قۇرلىرىڭىز ئۈستىدىكى قىسقىراق بەننەر بولۇپ، ئېكرانغا تېخىمۇ كۆپ قۇر سىغىدۇ.';

  @override
  String get setupMediaBarAyaHint =>
      'رامكىلىق تاختىدا سۈرەت ئاساسىي ئورۇندا، دەل ئاستىدا قۇرلىرىڭىز كۆرۈنىدۇ.';

  @override
  String get setupMediaBarOffHint =>
      'تەۋسىيە رايونى يوق. باش بەت بىۋاسىتە قۇرلىرىڭىزدىن ئېچىلىدۇ.';

  @override
  String get runSetupAgain => 'تەڭشەشنى قايتا باشلاش';

  @override
  String get serverMessages => 'ئۇچۇرلار';

  @override
  String get serverMessagesEmpty => 'مۇلازىمېتىرىڭىزدىن تېخى ئۇچۇر كەلمىدى';

  @override
  String get serverMessagesMarkAllRead => 'ھەممىسىنى ئوقۇلدى دەپ بەلگىلەش';

  @override
  String get serverMessagesShowButton => 'ئۇچۇرلار كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'مۇلازىمېتىر باشقۇرغۇچىڭىز ئەۋەتكەن ئۇچۇرلار ئۈچۈن تىزىملىككە كۇنۇپكا قوشىدۇ';

  @override
  String get showBookDiscoverTab => 'كىتاب كۈتۈپخانىسىدا بايقاشنى كۆرسىتىش';

  @override
  String get showBookDiscoverTabDescription =>
      'كىتاب ۋە ئاۋازلىق كىتاب كۈتۈپخانىلىرىڭىزدا Open Library ۋە LibriVox تىكى ئەسەرلەرنى كۆرۈش';

  @override
  String get bookFoldersAsSeries => 'كىتاب قىسقۇچلىرىنى يۈرۈشلۈك دەپ قاراش';

  @override
  String get bookFoldersAsSeriesDescription =>
      'ھەر بىر كىتابنىڭ مېتا سانلىق مەلۇماتىغا تايانماي، كىتاب بار قىسقۇچلارنى يۈرۈشلۈك دەپ قاراش';

  @override
  String get autoDownloadNewEpisodes => 'يېڭى قىسىملارنى ئاپتوماتىك چۈشۈرۈش';

  @override
  String get autoDownloadStop => 'ئاپتوماتىك چۈشۈرۈشنى توختىتىش';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'يېڭى قىسىملارنى چۈشۈرىدۇ، بىر ۋاقىتتا ئەڭ كۆپ بولغاندا كۆرۈلمىگەن $count قىسىم ساقلايدۇ',
      one: 'يېڭى قىسىملارنى چۈشۈرىدۇ، بىر ۋاقىتتا ئەڭ كۆپ بولغاندا كۆرۈلمىگەن 1 قىسىم ساقلايدۇ',
      zero: 'ھەر بىر يېڭى قىسىمنى چۈشۈرىدۇ',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'ئاكتىپ • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'كود ئايلاندۇرۇلغان سۈپەتلەر پەقەت Moonfin ئوچۇق ۋاقىتتىلا چۈشۈرۈلىدۇ. ئەسلى سۈپەت ئارقا سۇپىدىمۇ چۈشۈرۈلىدۇ.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'كود ئايلاندۇرۇلغان چۈشۈرۈشلەر ئۈزۈلۈپ قالسا داۋاملاشماي باشتىن قايتا باشلىنىدۇ. ئەسلى سۈپەتنى داۋاملاشتۇرغىلى بولىدۇ.';

  @override
  String get autoDownloadForegroundOnly =>
      'پەقەت Moonfin ئوچۇق ۋاقىتتىلا چۈشۈرۈلىدۇ';

  @override
  String get autoDownloadQualityTitle => 'ئاپتوماتىك چۈشۈرۈش سۈپىتى';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title ئۈچۈن ئاپتوماتىك چۈشۈرۈش قوزغىتىلدى';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title ئۈچۈن ئاپتوماتىك چۈشۈرۈش توختىتىلدى';
  }

  @override
  String get smartDownloadsSection => 'ئەقلىي چۈشۈرۈشلەر';

  @override
  String get smartDownloadsEnable => 'كېيىنكى قىسىملارنى چۈشۈرۈش';

  @override
  String get smartDownloadsEnableDescription =>
      'خالىغان ئۈسكۈنىدە بىر قىسىمنى كۆرۈپ بولغىنىڭىزدا، Moonfin كېيىنكى قىسىملارنى چۈشۈرىدۇ. ئۇ چۈشۈرگەن قىسىملار كۆرۈلگەندىن كېيىن ئۆچۈرۈلىدۇ.';

  @override
  String get smartDownloadsKeepReady => 'چۈشۈرۈپ ساقلىنىدىغان قىسىم سانى';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كېيىنكى $count قىسىمنى چۈشۈرۈپ ساقلايدۇ',
      one: 'كېيىنكى قىسىمنى چۈشۈرۈپ ساقلايدۇ',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'ئاللىقاچان چۈشۈرۈلگەن قىسىملار ئۈسكۈنىڭىزدە قالىدۇ. يېڭى سان كېيىنكى چۈشۈرۈشلەرگە قوللىنىلىدۇ.';

  @override
  String get autoDownloadSection => 'ئاپتوماتىك چۈشۈرۈشلەر';

  @override
  String get autoDownloadEnable => 'ئاپتوماتىك چۈشۈرۈشنى قوزغىتىش';

  @override
  String get autoDownloadEnableSubtitle =>
      'ئەگەشكەن يۈرۈشلۈكلىرىڭىزنىڭ يېڭى قىسىملىرىنى چۈشۈرىدۇ. مەۋجۇت قىسىملارنى يەنىلا قولدا چۈشۈرگىلى بولىدۇ.';

  @override
  String get autoDownloadKeepUnwatched => 'كۆرۈلمىگەن قىسىملارنى ساقلاش';

  @override
  String get autoDownloadKeepAll => 'ھەممىسى';

  @override
  String get autoDownloadDelete => 'چۈشۈرۈلگەن قىسىملارنى ئۆچۈرۈش';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'ئەگەشكەن يۈرۈشلۈكلىرىڭىز ئۈچۈن چۈشۈرۈلگەن قىسىملارنى كۆرگەندىن كېيىن قاچان ئۆچۈرۈش';

  @override
  String get removeWatchedDownloads => 'كۆرۈلگەن چۈشۈرۈشلەرنى ئۆچۈرۈش';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'ئۆزىڭىز چۈشۈرگەن قىسىم ۋە كىنولارنى قاچان ئۆچۈرۈش. پەقەت بۇ تەڭشەكنى قوزغاتقاندىن كېيىن كۆرگەنلىرىڭىزلا ئۆچۈرۈلىدۇ';

  @override
  String get removeWatchedAsk => 'مەندىن سوراش';

  @override
  String get deleteFinishedDownloadTitle => 'بۇ چۈشۈرۈلمىنى ئۆچۈرەمسىز؟';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return '$title نى كۆرۈپ بولدىڭىز. بوشلۇق بىكارلاش ئۈچۈن چۈشۈرۈلمىسىنى ئۆچۈرۈڭ، ياكى ساقلاپ قېلىپ قايتا سورىماسلىقنى تاللاڭ.';
  }

  @override
  String get notNow => 'ھازىر ئەمەس';

  @override
  String get keepDownloaded => 'چۈشۈرۈلگەن ھالەتتە ساقلاش';

  @override
  String get keepDownloadedSubtitle =>
      'كۆرۈپ بولغاندىن كېيىن ئاپتوماتىك ئۆچۈرمەسلىك';

  @override
  String get autoDownloadDeleteNever => 'ھەرگىز بولمايدۇ';

  @override
  String get autoDownloadDeleteImmediately => 'كۆرۈپ بولۇپلا';

  @override
  String get autoDownloadDeleteAfterDay => 'كۆرگەندىن 1 كۈن كېيىن';

  @override
  String get autoDownloadDeleteAfterWeek => 'كۆرگەندىن 1 ھەپتە كېيىن';

  @override
  String get autoDownloadBackgroundRefresh => 'ئارقا سۇپىدا تەكشۈرۈش';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin يېپىق ۋاقىتتا سىستېمىنىڭ يېڭى قىسىملارنى قەرەللىك تەكشۈرۈشىگە يول قويۇش';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin ئۈچۈن ئارقا سۇپىدا ئەپ يېڭىلاش ئېتىلگەن. ئۇنى iOS تەڭشەكلىرىدىن قوزغىتىڭ.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android تەڭشەكلىرىدە Moonfin نىڭ ئارقا سۇپىدا ئىشلىتىلىشى چەكلەنگەن.';

  @override
  String get autoDownloadCheckNow => 'ھازىر تەكشۈرۈش';

  @override
  String get autoDownloadChecking => 'تەكشۈرۈلۈۋاتىدۇ...';

  @override
  String get autoDownloadNeverChecked => 'تېخى تەكشۈرۈلمىدى';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued قىسىم نۆۋەتكە قوشۇلدى',
      one: '1 قىسىم نۆۋەتكە قوشۇلدى',
      zero: 'يېڭى مەزمۇن يوق',
    );
    return 'ئاخىرقى تەكشۈرۈش $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'ئاخىرقى تەكشۈرۈش ($when) مەغلۇب بولدى: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'ئەگەشكەن يۈرۈشلۈكلەر';

  @override
  String get autoDownloadNoSubscriptions =>
      'بىر يۈرۈشلۈكنى ئېچىپ، چۈشۈرۈش تىزىملىكىدىن \"يېڭى قىسىملارنى ئاپتوماتىك چۈشۈرۈش\" نى تاللاڭ';

  @override
  String get autoDownloadRemove => 'ئەگىشىشنى توختىتىش';

  @override
  String get autoDownloadStorageFull => 'ساقلاش بوشلۇقى يېتەرلىك ئەمەس';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi نى كۈتۈۋاتىدۇ';

  @override
  String get downloadNotificationRunning => 'چۈشۈرۈش';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'چۈشۈرۈلۈۋاتىدۇ ($done/$total)';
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
      other: 'چۈشۈرۈشلەر تاماملاندى',
      one: 'چۈشۈرۈش تاماملاندى',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name تورسىز ئىشلىتىش ئۈچۈن ساقلاندى';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تۈر تور سىرتىدا ئىشلىتىش ئۈچۈن ساقلاندى',
      one: '1 تۈر تور سىرتىدا ئىشلىتىش ئۈچۈن ساقلاندى',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قىسىم',
      one: '1 قىسىم',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'چۈشۈرۈش مەغلۇب بولدى';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'يىراقتىن كەلگەن ئۇچۇر';

  @override
  String get serverMessagesNotificationReceived => 'ئۇچۇر تاپشۇرۇۋېلىندى';

  @override
  String get downloadStorageLimitReached =>
      'ساقلاش چەكلىمىسىگە يەتتى. بوشلۇق بىكارلاڭ ياكى چەكلىمىنى چوڭايتىڭ.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'ساقلاش بوشلۇقى يېتەرلىك ئەمەس: $needed كېرەك، $free بوش';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'يېڭى قىسىملار ئۈچۈن ساقلاش بوشلۇقى يېتەرلىك ئەمەس';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قىسىم بوشلۇق كۈتۈۋاتىدۇ.',
      one: '$name ئۈچۈن $size بوشلۇق كېرەك.',
    );
    return '$_temp0 ئورۇن بوشىتىڭ ياكى چۈشۈرۈش چەكلىمىسىنى ئاشۇرۇڭ.';
  }

  @override
  String get pageTransitions => 'بەت ئالمىشىش';

  @override
  String get pageTransitionsSubtitle =>
      'بەتلەر ئارا ئالماشقاندا سۇسلىشىش ۋاقتىنى تەڭشەيدۇ';

  @override
  String get navigationSpeed => 'يۆتكىلىش سۈرئىتى';

  @override
  String get navigationSpeedSubtitle =>
      'فوكۇس بەلگىسىنىڭ تۈرلەر ۋە قۇرلار ئارىسىدا يۆتكىلىش تېزلىكىنى تەڭشەيدۇ';

  @override
  String get modernCardsTransitionSpeed => 'زامانىۋى كارتا ئۆتۈش سۈرئىتى';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'تاللانغان زامانىۋى كارتىلار كېڭەيگەندىكى ئانىماتسىيە سۈرئىتىنى تەڭشەيدۇ';

  @override
  String get animationSpeedExtraSlow => 'ئىنتايىن ئاستا';

  @override
  String get animationSpeedSlow => 'ئاستا';

  @override
  String get animationSpeedMedium => 'ئوتتۇراھال';

  @override
  String get animationSpeedFast => 'تېز';

  @override
  String get animationSpeedOff => 'تاقاق';

  @override
  String get pageTransitionFadeNone => 'سۇسلىشىش يوق';

  @override
  String get pageTransitionFadeShort => 'قىسقا سۇسلىشىش';

  @override
  String get pageTransitionFadeMedium => 'ئوتتۇراھال سۇسلىشىش';

  @override
  String get pageTransitionFadeLong => 'ئۇزۇن سۇسلىشىش';

  @override
  String get siriRemoteSwipeSensitivity => 'سېزىمچان تاختا سىيرىش سېزگۈرلۈكى';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote سېزىمچان تاختىسىنى بىر قېتىم سىيرىغاندا فوكۇس يۆتكىلىدىغان ئارىلىق';

  @override
  String get appleTvHomeScreen => 'Apple TV باش ئېكرانى';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Moonfin سىنبەلگىسى تاللانغاندا Apple TV باش ئېكرانىدا ئۇنىڭ ئۈستىدە كۆرسىتىلىدىغان مەزمۇن. بۇ تەڭشەك مۇشۇ ئۈسكۈنىدە ساقلىنىدۇ.';

  @override
  String get topShelfLatestMedia => 'ئەڭ يېڭى مېدىيا';

  @override
  String get topShelfAppBanner => 'Moonfin بەننەرى';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'سىننى Dynamic Island نىڭ سىرتىدا كۆرسىتىش';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'توغرا يۆنىلىشتە كامېرا رامكىسى ئېكراننىڭ بىر گىرۋىكىنى يېپىپ قويىدۇ. بۇ تەڭشەك سۈرەتنى ئۇنىڭدىن يىراق تۇتىدۇ، بۇ پەقەت شۇ يەرگىچە يېتىدىغان كەڭ سىنلارغىلا تەسىر كۆرسىتىدۇ.';

  @override
  String get bottomNavbarStyle => 'ئاستى بالداق ئۇسلۇبى';

  @override
  String get bottomNavbarStyleDock => 'دوك';

  @override
  String get bottomNavbarStyleSplit => 'ئايرىلغان';

  @override
  String get bottomNavbarStyleStrip => 'تاسما';

  @override
  String get bottomNavbarTabs => 'ئاستى بالداق بەتكۈچلىرى';

  @override
  String get bottomNavbarTabsDescription =>
      'باش بەت بىلەن سىز بەتكۈچى ئارىسىغا ئەڭ كۆپ بولغاندا 3 بەتكۈچ قادىيالايسىز. قالغانلىرىنىڭ ھەممىسى ئاستى بالداق مەركىزىدە.';

  @override
  String get bottomNavbarTabsAutomatic => 'ئاپتوماتىك';

  @override
  String get bottomNavbarTabsPinned => 'قادالغانلار';

  @override
  String get bottomNavbarTabsAvailable => 'ئىشلەتكىلى بولىدۇ';

  @override
  String get bottomNavbarTabsReset => 'ئاپتوماتىك ھالەتكە قايتۇرۇش';

  @override
  String get bottomNavbarTabsLimit =>
      'ئەڭ كۆپ بولغاندا 3 بەتكۈچ قادىيالايسىز. باشقىسىنى قاداش ئۈچۈن بىرىنى چىقىرىۋېتىڭ.';

  @override
  String get bottomNavbarTabTurnedOff => 'كۇنۇپكىلار بۆلىكىدە ئېتىلگەن';

  @override
  String get bottomNavbarSplitSearchNote =>
      'ئايرىلغان ئۇسلۇبتا، ئىزدەشنىڭ ھەمىشە ئۆز كۇنۇپكىسى بولىدۇ.';

  @override
  String get bottomNavbarButtonsNote =>
      'بۇلار ئاستى بالداق مەركىزىدە نېمىلەرنىڭ كۆرسىتىلىدىغانلىقىنى ۋە ئاستى بالداققا قايسى بەتكۈچلەرنى قادىيالايدىغانلىقىڭىزنى بەلگىلەيدۇ. بالداقتا بار بولغان بەتكۈچلەر بۇ يەردە كۆرسىتىلمەيدۇ.';

  @override
  String get navYou => 'سىز';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode ئاتلاش كۇنۇپكىسى';

  @override
  String get cinemaSkipPrerollsDescription =>
      'كىنوخانا ھالىتىدىكى تەشۋىقات فىلىملىرى، ئېلانلار ۋە باشقا ئالدىن قويۇلىدىغان كۆرۈنۈشلەر جەريانىدا «ئاتلاش» كۇنۇپكىسىنى كۆرسىتىش.';

  @override
  String get detailsPage => 'تەپسىلاتلار بېتى';

  @override
  String get storageAndDownloads => 'ساقلاش ۋە چۈشۈرۈشلەر';

  @override
  String get integrations => 'بىرىكتۈرۈش';

  @override
  String get settingsSync => 'تەڭشەك ماسقەدەملەش';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase قىستۇرمىسىنى ماسقەدەملەش ۋە خاسلاشتۇرۇش پروفىللىرى';

  @override
  String get navigationBar => 'يول باشلاش بالدىقى';

  @override
  String get homeRows => 'قۇرلار';

  @override
  String get arrangeRows => 'قۇرلارنى ئورۇنلاشتۇرۇش';

  @override
  String get arrangeRowsSubtitle =>
      'قۇرلارنى ئېچىپ-ئېتىش ۋە سول، ئوڭ كۇنۇپكىلار بىلەن يۆتكەش';

  @override
  String get homeRowsSubtitle =>
      'قۇرلارنى ئېچىش ياكى ئېتىش ۋە تەرتىپىنى ئۆزگەرتىش';

  @override
  String get rowOptions => 'قۇر تاللانمىلىرى';

  @override
  String get rowOptionsSubtitle => 'ھەر بىر قۇرنىڭ تەرتىپى ۋە مەزمۇنى';

  @override
  String get imageTypePerRow => 'ھەر بىر قۇرنىڭ رەسىم تۈرى';

  @override
  String get externalSources => 'سىرتقى مەنبەلەر';

  @override
  String get qualityAndDecoding => 'سۈپەت ۋە كود يېشىش';

  @override
  String get qualityAndDecodingSubtitle =>
      'بىت سۈرئىتى، ئېنىقلىق، كود يېشىش، HDR ۋە Dolby Vision';

  @override
  String get skippingAndAutoplay => 'ئاتلاش ۋە ئاپتوماتىك قويۇش';

  @override
  String get advancedPlayback => 'ئىلغار قويۇش';

  @override
  String get advancedPlaybackSubtitle =>
      'قويغۇچقا يۆنەلتىش، سىرتقى قويغۇچلار ۋە mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'سىرتقى قويغۇچتا ئېچىش';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'كود ئايلاندۇرۇلغان ئېقىم: يۇقىرى سۈپەت (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'كود ئايلاندۇرۇلغان ئېقىم: ئوتتۇراھال سۈپەت (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'كود ئايلاندۇرۇلغان ئېقىم: تۆۋەن سۈپەت (480p)';

  @override
  String get settingsAccountSubtitle =>
      'كىرىش، PIN كودى، بالىلار ھالىتى، ئاتا-ئانىلار نازارىتى ۋە تەڭشەكلەرنى ماسقەدەملەش';

  @override
  String get settingsGeneralSubtitle => 'تىل، سائەت، كىرگۈزۈش ۋە ئىقتىدار';

  @override
  String get settingsAppearanceSubtitle =>
      'يول باشلاش، باش بەت، كۈتۈپخانىلار، تەپسىلات بېتى ۋە تېمىلار';

  @override
  String get settingsHomeScreenSubtitle =>
      'قۇرلار، مېدىيا بالدىقى، كۆرۈنۈش ۋە سىرتقى مەنبەلەر';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'كۈتۈپخانا كۆرسىتىلىشى، تەرتىپى ۋە كۈتۈپخانا بەتلىرى';

  @override
  String get settingsDetailsPageSubtitle =>
      'جايلاشتۇرۇش، كۇنۇپكىلار، بۆلەكلەر، باھالار ۋە تېما مۇزىكىسى';

  @override
  String get settingsPlaybackSubtitle =>
      'قويغۇچ، سۈپەت، ئاۋاز، ئاستى خەت، ئاتلاش ۋە بىرلىكتە كۆرۈش';

  @override
  String get settingsStorageSubtitle =>
      'چۈشۈرۈشلەر، ساقلاش ئورنى ۋە رەسىم كەشى';

  @override
  String get settingsServicesSubtitle => 'Seerr ۋە مۇۋەپپەقىيەت بەلگىلىرى';

  @override
  String get settingsSignInSection => 'كىرىش';

  @override
  String get settingsFamilySection => 'ئائىلە';

  @override
  String get settingsServersSection => 'مۇلازىمېتىرلار';

  @override
  String get settingsLanguageSection => 'تىل';

  @override
  String get settingsInputSection => 'كىرگۈزۈش';

  @override
  String get settingsMotionSection => 'ھەرىكەت';

  @override
  String get settingsContentsSection => 'مەزمۇنلار';

  @override
  String get settingsLooksSection => 'كۆرۈنۈش';

  @override
  String get settingsAudioAndSubtitlesSection => 'ئاۋاز ۋە ئاستى خەت';

  @override
  String get settingsSkippingAndQueueSection => 'ئاتلاش ۋە قويۇش نۆۋىتى';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay قوزغىتىلدى';

  @override
  String get settingsAdvancedSection => 'ئالىي';

  @override
  String get settingsDecodingAndRenderingSection => 'كود يېشىش ۋە رەندەرلەش';

  @override
  String get settingsAudioStreamSection => 'ئاۋاز ئېقىمى';

  @override
  String get settingsAudioOutputSection => 'ئاۋاز چىقىرىش';

  @override
  String get settingsPassthroughSettingsSection =>
      'بىۋاسىتە ئۆتكۈزۈش تەڭشەكلىرى';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr باش بەت قۇرلىرى';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'ساقلانغان ئىختىيارى باش بەت قۇرلىرى';

  @override
  String get settingsRewatchSection => 'قايتا كۆرۈش';

  @override
  String get favoritesSwitchViewSection => 'كۆرۈنۈشنى ئالماشتۇرۇش';

  @override
  String get playerSettingsSubtitle =>
      'كونتروللار، ئالغا-كەينىگە سۈرۈش، قويغۇچ كۇنۇپكىلىرى ۋە تېز سۈرۈپ كۆرۈش';

  @override
  String get siloPasswordChangeTitle => 'يېڭى پارول بېكىتىڭ';

  @override
  String get siloPasswordChangeMessage =>
      'بۇ ھېساباتنىڭ ۋاقىتلىق پارولى بار. كىرىشنى تاماملاش ئۈچۈن يېڭى پارول بېكىتىڭ.';

  @override
  String get siloPasswordChangeNew => 'يېڭى پارول';

  @override
  String get siloPasswordChangeConfirm => 'يېڭى پارولنى جەزملەشتۈرۈش';

  @override
  String get siloPasswordChangeSubmit => 'پارولنى ئۆزگەرتىش';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ئاز دېگەندە $count ھەرپ-بەلگە ئىشلىتىڭ',
      one: 'ئاز دېگەندە 1 ھەرپ-بەلگە ئىشلىتىڭ',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'بۇ پارول بەك ئۇزۇن';

  @override
  String get siloPasswordChangeMismatch => 'پاروللار ماس كەلمىدى';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'ۋاقىتلىق پارولدىن پەرقلىق پارول تاللاڭ';

  @override
  String get siloPasswordChangeFailed =>
      'پارولنى ئۆزگەرتكىلى بولمىدى. قايتا سىناڭ.';

  @override
  String get siloPasswordChangeUnavailable =>
      'بۇ ھېساباتنىڭ ۋاقىتلىق پارولى بار، بۇ مۇلازىمېتىر ئۇنى بۇ يەردە ئۆزگەرتىشكە يول قويمايدۇ. ئۇنى Silo نىڭ تور ئەپىدە ئۆزگەرتىپ، قايتا كىرىڭ.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'پارولىڭىز ئۆزگەرتىلدى. يېڭى پارول بىلەن كىرىڭ.';

  @override
  String get siloServerRowSubtitle => 'مۇلازىمېتىرىڭىزدىن';

  @override
  String get playlistSortReleaseDate => 'ئېلان قىلىنغان ۋاقىت';

  @override
  String get playlistSortCriticRating => 'تەنقىدچىلەر باھاسى';

  @override
  String get playlistSortRuntime => 'ئۇزۇنلۇقى';

  @override
  String get playlistSortLastPlayed => 'ئەڭ ئاخىرقى قويۇلغان';

  @override
  String get playlistSortPlayCount => 'قويۇش قېتىم سانى';

  @override
  String get playlistSortRandom => 'ئىختىيارىي';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئاكتىپ',
      one: '1 ئاكتىپ',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'ئاكتىپ سۈزگۈچلەرگە ماس كېلىدىغان يول يوق';

  @override
  String get librarySortPlaylistOrder => 'قويۇش تىزىملىكى تەرتىپى';

  @override
  String get librarySortDateAdded => 'قوشۇلغان ۋاقتى';

  @override
  String get librarySortDateEpisodeAdded => 'قىسىم قوشۇلغان ۋاقتى';

  @override
  String get librarySortParentalRating => 'ئاتا-ئانىلار دەرىجىسى';

  @override
  String get librarySortMyRating => 'مېنىڭ باھام';

  @override
  String get librarySortAlbumArtist => 'ئالبوم سەنئەتكارى';

  @override
  String get librarySortAlbum => 'ئالبوم';

  @override
  String get librarySortArtist => 'سەنئەتكار';

  @override
  String get librarySortTrackNumber => 'ناخشا نومۇرى';

  @override
  String get librarySortGenre => 'ژانىر';

  @override
  String get librarySortFoldersFirst => 'قىسقۇچلار ئالدىدا';

  @override
  String get librarySortLength => 'ئۇزۇنلۇقى';

  @override
  String get homeScreenBackdrop => 'باش بەت ئارقا كۆرۈنۈشى';

  @override
  String get homeScreenBackdropFullScreen => 'پۈتۈن ئېكران';

  @override
  String get homeScreenBackdropCorner => 'بۇلۇڭ';

  @override
  String get homeScreenBackdropTop => 'ئۈستى';

  @override
  String get detailsScreenBackdrop => 'تەپسىلات ئېكرانىنىڭ ئارقا كۆرۈنۈشى';

  @override
  String get shuffleBackdrops => 'ئارقا كۆرۈنۈشلەرنى ئارىلاشتۇرۇش';

  @override
  String get shuffleBackdropsDescription =>
      'ئارقا كۆرۈنۈشلەرنى مۇلازىمېتىر تەرتىپى ياكى ئارىلاش تەرتىپتە كۆرسىتىش';

  @override
  String get backdropDuration => 'ئارقا كۆرۈنۈش داۋاملىشىش ۋاقتى';

  @override
  String get detailsBackdropSize => 'ئارقا كۆرۈنۈش چوڭلۇقى';

  @override
  String get detailsBackdropFullScreen => 'پۈتۈن ئېكران';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'كۈتۈپخانا ئارقا كۆرۈنۈشلىرى';

  @override
  String get playbackInfoChannel => 'قانال';

  @override
  String get playbackInfoProgram => 'پروگرامما';

  @override
  String get playbackInfoWhy => 'سەۋەبى';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'مۇلازىمېتىر ماسلىشىش تەكشۈرۈشى';

  @override
  String get playbackInfoBitrateUnavailable => 'بىت سۈرئىتى مەۋجۇت ئەمەس';

  @override
  String get playbackInfoQualityLimit => 'سۈپەت چەكلىمىسى';

  @override
  String get playbackInfoFrameRate => 'كادر سۈرئىتى';

  @override
  String get playbackInfoDelivery => 'يەتكۈزۈش';

  @override
  String get playbackInfoFile => 'ھۆججەت';

  @override
  String get playbackInfoTechnical => 'تېخنىكىلىق';

  @override
  String get playbackInfoDevice => 'ئۈسكۈنە';

  @override
  String get playbackInfoAudioRoute => 'ئاۋاز چىقىرىش يولى';

  @override
  String get playbackInfoSurround51 => '5.1 قورشىما ئاۋاز';

  @override
  String get playbackInfoSurround71 => '7.1 قورشىما ئاۋاز';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count قانال';
  }

  @override
  String get playbackInfoBurnedIn => 'مۇلازىمېتىر تەرىپىدىن سىنغا سىڭدۈرۈلگەن';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (ئەسلى $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source دىن ئۆزگەرتىلگەن)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size، $source دىن ئۆزگەرتىلگەن)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'ئەسلى ھۆججەت ئۆزگەرتىلمەي قويۇلۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteDirectStream =>
      'مۇلازىمېتىر ھۆججەتنى ئايلاندۇرمايلا قايتا بوغچىلاۋاتىدۇ.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'مۇلازىمېتىر قانالنى ئۆزگەرتمەستىن يەتكۈزۈۋاتىدۇ.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ئېقىم بېشى';

  @override
  String get playbackInfoRateSourceMeasured => 'ئۆلچەنگەن';

  @override
  String get playbackInfoRateSourceServer => 'مۇلازىمېتىر';

  @override
  String get playbackInfoServerFrameRate => 'مۇلازىمېتىر كادىر سۈرئىتى';

  @override
  String get playbackInfoScan => 'سكاننېرلاش';

  @override
  String get playbackInfoProgressive => 'تەدرىجىي';

  @override
  String get playbackInfoInterlaced => 'گىرەلەشمە';

  @override
  String get playbackInfoRepeatedFields => 'تېلېسىن (تەكرارلانغان مەيدانلار)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI چىقىرىش';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'سۈرئەت تۈزىتىشلىرى';

  @override
  String get playbackInfoAudioOutput => 'چىقىرىش';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'بىۋاسىتە ئۆتكۈزۈش ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'يېشىلگەن ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'بۇ ئۈسكۈنىدە قويۇش ئۈچۈن مۇلازىمېتىر سىننى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'بۇ ئۈسكۈنىدە قويۇش ئۈچۈن مۇلازىمېتىر ئاۋازنى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'بۇ ئۈسكۈنىدە قويۇش ئۈچۈن مۇلازىمېتىر سىن ۋە ئاۋازنى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'بۇ ئۈسكۈنىدە قويۇش ئۈچۈن مۇلازىمېتىر بۇ ھۆججەتنى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'مۇلازىمېتىر ئېقىم چەكلىمىسىدىن ئېشىپ كەتمەسلىك ئۈچۈن سىننى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'مۇلازىمېتىر ئېقىم چەكلىمىسىدىن ئېشىپ كەتمەسلىك ئۈچۈن ئاۋازنى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'مۇلازىمېتىر ئېقىم چەكلىمىسىدىن ئېشىپ كەتمەسلىك ئۈچۈن سىن ۋە ئاۋازنى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'مۇلازىمېتىر ئېقىم چەكلىمىسىدىن ئېشىپ كەتمەسلىك ئۈچۈن بۇ ھۆججەتنى ئايلاندۇرۇۋاتىدۇ.';

  @override
  String get playbackInfoNoteOffline => 'چۈشۈرۈلگەن نۇسخا قويۇلۇۋاتىدۇ.';

  @override
  String get playbackInfoWhyForced =>
      'تەڭشەكلەردە كود ئايلاندۇرۇش مەجبۇرىي قىلىنغان';

  @override
  String get playbackInfoWhyBitrate => 'بىت سۈرئىتى ئېقىم چەكلىمىسىدىن يۇقىرى';

  @override
  String get playbackInfoWhyContainer =>
      'بۇ ئۈسكۈنە بۇ ھۆججەت تىپىنى قويالمايدۇ';

  @override
  String get playbackInfoWhyVideo => 'بۇ ئۈسكۈنە بۇ سىن فورماتىنى قويالمايدۇ';

  @override
  String get playbackInfoWhyHdr => 'بۇ ئۈسكۈنە بۇ HDR فورماتىنى كۆرسىتەلمەيدۇ';

  @override
  String get playbackInfoWhyAudio => 'بۇ ئۈسكۈنە بۇ ئاۋاز فورماتىنى قويالمايدۇ';

  @override
  String get playbackInfoWhySubtitles => 'ئاستى خەت سىنغا سىڭدۈرۈلۈۋاتىدۇ';

  @override
  String get playbackInfoWhyOther => 'ھۆججەتنى بىۋاسىتە قويغىلى بولمىدى';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate سۈرئىتى $limit ئېقىم چەكلىمىسىدىن يۇقىرى';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'بۇ ئۈسكۈنە $container ھۆججەتلىرىنى ئاچالمايدۇ';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'بۇ ئۈسكۈنە $codec سىننى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'مۇلازىمېتىر بۇ ئېقىمنىڭ $codec پروفىلىنى دەلىللىيەلمىدى.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'بۇ ئۈسكۈنە $codec $profile سىننى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'بۇ ئۈسكۈنە $level-دەرىجىلىك $codec سىننى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'بۇ ئۈسكۈنە $bits بىتلىق سىننى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'بۇ ئۈسكۈنە $resolution سىننى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'بۇ ئۈسكۈنە $fps fps سىننى قويالمايدۇ';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'بۇ ئۈسكۈنە گىرەلەشمە سىننى قويالمايدۇ';

  @override
  String get playbackInfoWhyAnamorphic =>
      'بۇ ئۈسكۈنە ئانامورفىك سىننى قويالمايدۇ';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'بۇ ئۈسكۈنە $range نى كۆرسىتەلمەيدۇ';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'بۇ ئۈسكۈنە $format ئاۋازنى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'بۇ ئۈسكۈنە $fullFormat نى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'بۇ ئۈسكۈنە $channels ئاۋازنى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'بۇ ئۈسكۈنە $rate kHz ئاۋازنى قويالمايدۇ';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'بۇ ئۈسكۈنە $bits بىتلىق ئاۋازنى قويالمايدۇ';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'ئاۋاز يولى ئايرىم ھۆججەتتە';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'بۇ ئۈسكۈنە پەقەت تۇنجى ئاۋاز يولىنىلا قويالايدۇ';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format ئاستى خەت سىنغا سىڭدۈرۈلۈۋاتىدۇ';
  }

  @override
  String get playbackInfoDroppedFrames => 'تاشلانغان كادرلار';

  @override
  String get playFromServer => 'مۇلازىمېتىردىن قويۇش';

  @override
  String get settingsApplePlayerUi => 'سىن قويغۇچ';

  @override
  String get settingsApplePlayerUiStandard => 'ئۆلچەملىك';

  @override
  String get settingsApplePlayerUiNative => 'ئەسلى Apple ئۇسلۇبى';

  @override
  String get playerTransportPosition => 'قويۇش كۇنۇپكىلىرى';

  @override
  String get playerTransportPositionDescription =>
      'قويۇش، ئاتلاش ۋە ئالدى-كەينىگە سۈرۈش كۇنۇپكىلىرىنى سىننىڭ ئوتتۇرىسىدا ياكى ئاستى بالداقتا كۆرسىتىش';

  @override
  String get playerTransportOnScreen => 'ئېكراندا';

  @override
  String get playerTransportDocked => 'ئاستىغا مۇقىملانغان';

  @override
  String get incompleteRecording => 'تولۇق ئەمەس';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded / $expected مىنۇت';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'تولۇق قويۇلۇشى پىلانلاندى: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'تولۇق نۇسخىسى خاتىرىلەندى: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'تولۇق تارقىتىلىشى تېپىلمىدى';

  @override
  String get keepAsComplete => 'تولۇق دەپ ساقلاش';

  @override
  String get keptAsComplete => 'تاماملاندى دەپ بەلگىلەندى';

  @override
  String get unableToKeepAsComplete => 'تاماملاندى دەپ بەلگىلىگىلى بولمىدى';

  @override
  String recordPromptTitle(String name) {
    return '$name نى خاتىرىلەش';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'بۇ پروگرامما $minutes مىنۇت بۇرۇن باشلانغان، شۇڭا خاتىرىلەشتە باش قىسمى چۈشۈپ قالىدۇ.',
      one: 'بۇ پروگرامما 1 مىنۇت بۇرۇن باشلانغان، شۇڭا خاتىرىلەشتە باش قىسمى چۈشۈپ قالىدۇ.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'تولۇق خاتىرىلەش ئۈچۈن كېيىنكى قويۇلۇشنىمۇ خاتىرىلەمسىز؟';

  @override
  String get recordPromptSearchLater =>
      'تولۇق خاتىرىلەش ئۈچۈن، كەلگۈسىدىكى كۆرسىتىلىش تېپىلغان ھامان ئۇمۇ ئاپتوماتىك خاتىرىلەنسۇنمۇ؟';

  @override
  String get recordPromptNow => 'ھازىر';

  @override
  String get recordPromptLater => 'كەلگۈسى قويۇلۇش';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes مىنۇت قويۇلۇپ بولدى',
      one: '1 مىنۇت قويۇلۇپ بولدى',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'پەقەت نامى ۋە چۈشەندۈرۈشى بويىچىلا ماسلاشتۇرۇلدى. ئوخشاش پروگرامما ئىكەنلىكىنى تەكشۈرۈڭ.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'چۈشەندۈرۈشلەر ئوخشىمايدۇ، شۇڭا بۇ باشقا بىر پروگرامما بولۇشى مۇمكىن.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'ئوخشاش قىسىم (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled =>
      'خاتىرىلەشكە ئاللىقاچان بەلگىلەنگەن';

  @override
  String get recordPromptTomorrow => 'ئەتە';

  @override
  String get recordNowOnly => 'پەقەت ھازىر خاتىرىلەش';

  @override
  String recordNowAnd(String when) {
    return 'ھازىر ۋە $when خاتىرىلەش';
  }

  @override
  String get recordNowAndLater => 'ھازىرقى ۋە كېيىنكى تارقىتىلىشنى خاتىرىلەش';

  @override
  String recordOnlyLater(String when) {
    return 'پەقەت $when خاتىرىلەش';
  }

  @override
  String get recordLaterShowingOnly => 'پەقەت كېيىنكى تارقىتىلىشنى خاتىرىلەش';

  @override
  String get laterShowingOnlyRequested => 'كېيىنكى قويۇلۇشى خاتىرىلىنىدۇ.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'كېلەركى قويۇلۇشنى تەلەپ قىلغىلى بولمىدى، شۇڭا ھېچنېمە خاتىرىلەنمەيدۇ.';

  @override
  String get laterShowingRequested =>
      'خاتىرىلەش باشلاندى. كېيىنكى تارقىتىلىشمۇ خاتىرىلىنىدۇ.';

  @override
  String get unableToRequestLaterShowing =>
      'خاتىرىلەش باشلاندى، ئەمما كېيىنكى تارقىتىلىشنى تەلەپ قىلغىلى بولمىدى.';

  @override
  String get siloCodeSignIn => 'كود بىلەن كىرىش';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'يانفونىڭىز بىلەن QR كودنى سىكانېرلاڭ، ياكى ھېساباتىڭىزغا كىرگەن ھەر قانداق ئۈسكۈنىدە $address نى ئېچىپ، بۇ كودنى كىرگۈزۈڭ:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'ھېساباتىڭىزغا كىرگەن بىر ئۈسكۈنىدە Silo دا بۇ كودنى كىرگۈزۈڭ:';

  @override
  String get siloCodeSignInOpened =>
      'كود تېپىلدى. باشقا ئۈسكۈنىڭىزدە كىرىشنى تەستىقلاڭ.';

  @override
  String get siloCodeSignInDenied => 'بۇ كىرىش تەلىپى رەت قىلىندى.';

  @override
  String get siloCodeSignInNewCode => 'يېڭى كود ئېلىش';

  @override
  String get siloCodeSignInOff => 'بۇ مۇلازىمېتىردا كود بىلەن كىرىش تاقالغان.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'بۇ ھېساباتنىڭ ۋاقىتلىق پارولى بار. ئۇنى ئالماشتۇرۇش ئۈچۈن بىر قېتىم پارول بىلەن كىرىڭ.';

  @override
  String get siloApproveSignIn => 'كىرىشنى تەستىقلاش';

  @override
  String get siloApproveSignInHint => 'باشقا ئۈسكۈنىدە كۆرۈنگەن كود';

  @override
  String get siloApproveSignInApprove => 'تەستىق';

  @override
  String get siloApproveSignInDone => 'تەستىقلاندى. باشقا ئۈسكۈنە كىرىۋاتىدۇ.';

  @override
  String get siloApproveSignInNoRequest =>
      'بۇ كود بىلەن ساقلىنىۋاتقان كىرىش تەلىپى يوق. كودنى تەكشۈرۈڭ ياكى باشقا ئۈسكۈنىدە يېڭى كود ئېلىڭ.';

  @override
  String get siloNativeOfferTitle => 'Silo غا بىۋاسىتە ئۇلامسىز؟';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'بۇ ئادرېس $serverName نىڭ Jellyfin غا ماس كېلىدىغان مۇلازىمىتى. Moonfin $address ئادرېسىدىن Silo غا بىۋاسىتە ئۇلىنىپ، Silo نىڭ ئۆز ئىقتىدارلىرىنى ئىشلىتەلەيدۇ.';
  }

  @override
  String get siloNativeOfferUse => 'Silo نى ئىشلىتىش';

  @override
  String get siloNativeOfferKeep => 'Jellyfin نى ساقلاش';

  @override
  String get siloAppUpdateRequired =>
      'بۇ Silo مۇلازىمېتىرى Moonfin نىڭ يېڭىراق نەشرىنى تەلەپ قىلىدۇ. ئىشلىتىش ئۈچۈن Moonfin نى يېڭىلاڭ.';

  @override
  String get siloServerUpdateRequired =>
      'بۇ Silo مۇلازىمېتىرى Moonfin نىڭ بۇ نەشرى ئۈچۈن بەك كونا. ئىشلىتىش ئۈچۈن Silo نى يېڭىلاڭ.';

  @override
  String get siloTooManyAttempts =>
      'ئۇرۇنۇش قېتىم سانى بەك كۆپ. كېيىنرەك قايتا سىناڭ.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'سىناش قېتىم سانى بەك كۆپ. $wait دىن كېيىن قايتا سىناڭ.';
  }

  @override
  String get siloServerBusy =>
      'مۇلازىمېتىر ئالدىراش ياكى تېخى قوزغىلىۋاتىدۇ. كېيىنرەك قايتا سىناڭ.';

  @override
  String siloServerBusyWait(String wait) {
    return 'مۇلازىمېتىر ئالدىراش ياكى تېخى قوزغىلىۋاتىدۇ. $wait كېيىن قايتا سىناڭ.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سېكۇنت',
      one: '1 سېكۇنت',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مىنۇت',
      one: '1 مىنۇت',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'بۇ Silo مۇلازىمېتىرىدا قويۇشنى ئىشلەتكىلى بولمايدۇ.';

  @override
  String get siloPlaybackUpdateRequired =>
      'بۇ Silo مۇلازىمېتىرىدا قويۇش ئۈچۈن Moonfin نىڭ يېڭىراق نەشرى كېرەك.';

  @override
  String get siloPlaybackEndedOnServer =>
      'قويۇش Silo مۇلازىمېتىرى تەرىپىدىن توختىتىلدى.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'قويۇش Silo مۇلازىمېتىرىدا توختىتىلدى.';

  @override
  String siloPinTitle(String name) {
    return '$name نىڭ PIN كودى';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'قۇلۇپ ئېچىش';

  @override
  String get siloPinRemember => 'بۇ ئۈسكۈنىدە PIN نى ئەستە ساقلاش';

  @override
  String get siloPinWrong => 'بۇ PIN توغرا ئەمەس.';

  @override
  String get siloPinLocked =>
      'PIN بەك كۆپ قېتىم خاتا كىرگۈزۈلدى. كېيىنرەك قايتا سىناڭ.';

  @override
  String siloPinLockedWait(String wait) {
    return 'PIN بەك كۆپ قېتىم خاتا كىرگۈزۈلدى. $wait دىن كېيىن قايتا سىناڭ.';
  }

  @override
  String get siloPinFailed => 'PIN نى تەكشۈرگىلى بولمىدى. قايتا سىناڭ.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تەشۋىقات فىلىمى',
      one: '1 تەشۋىقات فىلىمى',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return '$number-تەشۋىقات فىلىمى';
  }

  @override
  String get subtitled => 'ئاستى خەتلىك';

  @override
  String get rommAccount => 'RomM ھېساباتى';

  @override
  String get rommAccountIntro =>
      'ئۆزىڭىزنىڭ RomM كۈتۈپخانىسىدىن ئويۇن ئويناش ۋە ساقلىمىلىرىڭىزنى RomM دا ساقلاش ئۈچۈن RomM ھېساباتىڭىزنى باغلاڭ.';

  @override
  String get rommLinkAccount => 'RomM ھېساباتىنى باغلاش';

  @override
  String get rommLinkInstructions =>
      'ھېساباتىڭىزنى باغلاش ئۈچۈن RomM غا كىرىپ، بۇ كودنى كىرگۈزۈڭ.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'يانفونىڭىز بىلەن QR كودنى سىكانېرلاڭ ياكى $url نى ئېچىڭ';
  }

  @override
  String get rommOpen => 'RomM نى ئېچىش';

  @override
  String get rommWaitingForApproval =>
      'RomM دا كودنى تەستىقلىشىڭىزنى كۈتۈۋاتىدۇ...';

  @override
  String rommLinkedAs(String username) {
    return '$username سۈپىتىدە باغلاندى';
  }

  @override
  String get rommLinked => 'RomM ھېساباتىڭىز باغلاندى.';

  @override
  String get rommUnlinkNote =>
      'باغلىنىشنى ئۈزسىڭىز، Moonfin سىزنىڭ RomM ئاچقۇچىڭىزنى ئىشلىتىشنى توختىتىدۇ. ئاچقۇچنى RomM دىكى API توكېنلىرىڭىزدىن ئۆچۈرمىگۈچە، ئۇ RomM دا ساقلىنىپ قالىدۇ.';

  @override
  String get rommUnlink => 'ئۇلىنىشنى ئۈزۈش';

  @override
  String get rommLinkExpired =>
      'كود تەستىقلىنىشتىن بۇرۇن ۋاقتى توشتى. يېڭى كود ئېلىش ئۈچۈن قايتا باغلاڭ.';

  @override
  String get rommLinkDenied => 'RomM دا باغلاش تەلىپى رەت قىلىندى.';

  @override
  String get rommUnreachable =>
      'Moonfin ھازىر RomM غا ئۇلىنالمىدى. سەل تۇرۇپ قايتا سىناڭ.';

  @override
  String get rommNotAvailable => 'بۇ مۇلازىمېتىردا RomM كۈتۈپخانىسى يوق.';

  @override
  String get rommAccountLoadFailed => 'RomM ھېساباتىڭىزنى يۈكلىگىلى بولمىدى.';

  @override
  String get reviews => 'ئوبزورلار';

  @override
  String get detailSectionReviews => 'ئوبزورلار';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ئوبزور',
      one: '1 ئوبزور',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB دا ئوقۇش';

  @override
  String get addServerButtonSubtitle =>
      'ئادرېس، Plex ياكى Emby Connect ھېساباتى ئارقىلىق';

  @override
  String get addServerChooseHow =>
      'قانداق ئۇلىنىشنى خالايدىغانلىقىڭىزنى تاللاڭ.';

  @override
  String get addServerAddressChoice =>
      'يەرلىك تورىڭىزدىكى ياكى توردىكى Jellyfin، Emby ياكى Silo';

  @override
  String get addServerPlexChoice =>
      'مۇلازىمېتىرلىرىنى تېپىش ئۈچۈن Plex ھېساباتىڭىزنى ئىشلىتىڭ';

  @override
  String get addServerAddressHelp =>
      'پورتىنى قوشقان ھالدا، تور كۆرگۈچتە ئاچىدىغان ئوخشاش ئادرېس.';

  @override
  String get addServerDetectNote =>
      'Jellyfin، Emby ۋە Silo بىلەن ئىشلەيدۇ. Plex ئادرېسى كىرگۈزۈلسە Plex كىرىش ئېكرانى ئېچىلىدۇ.';

  @override
  String addServerChecking(String address) {
    return '$address تەكشۈرۈلۈۋاتىدۇ';
  }

  @override
  String get addServerUnreachableDetail =>
      'ئادرېس، پورت ۋە مۇلازىمېتىرنىڭ ئىشلەۋاتقانلىقىنى تەكشۈرۈڭ.';

  @override
  String get addServerFound => 'مۇلازىمېتىر تېپىلدى';

  @override
  String get addServerFoundNote =>
      'كىمنىڭ كىرىدىغانلىقىنى تاللاش ئۈچۈن داۋاملاشتۇرۇڭ.';

  @override
  String get addServerUseDifferentAddress => 'باشقا ئادرېس ئىشلىتىش';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سەنئەتكار',
      one: '1 سەنئەتكار',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ناخشا',
      one: '1 ناخشا',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قويۇش تىزىملىكى',
      one: '1 قويۇش تىزىملىكى',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قېتىم قويۇلدى',
      one: '1 قېتىم قويۇلدى',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'بارلىق سەنئەتكارلار';

  @override
  String get libraryZToA => 'Z دىن A غا';

  @override
  String get musicSortYear => 'يىل';

  @override
  String get musicFilter => 'سۈزگۈچ';

  @override
  String get musicGenreFilterTitle => 'ژانىر بويىچە سۈزۈش';

  @override
  String get openAlbum => 'ئالبومنى ئېچىش';

  @override
  String get openPlaylist => 'قويۇش تىزىملىكىنى ئېچىش';

  @override
  String get allSongsAToZ => 'بارلىق ناخشىلار (A-Z)';

  @override
  String get musicMix => 'ئارىلاشما';

  @override
  String get musicMixEverything => 'ھەممىسى';

  @override
  String get musicMixEverythingSubtitle => 'تاسادىپىي تاللانغان 300 ناخشا';

  @override
  String get mostPlayed => 'ئەڭ كۆپ قويۇلغانلار';

  @override
  String get musicMixMostPlayedSubtitle => 'ئالدىنقى 100 تاللانمىڭىز';

  @override
  String get musicMixFreshArrivals => 'يېڭى كەلگەنلەر';

  @override
  String get musicMixFreshArrivalsSubtitle => 'ئەڭ يېڭى 100 ناخشا';

  @override
  String get musicMixRediscover => 'قايتا بايقاش';

  @override
  String get musicMixRediscoverSubtitle =>
      'يېقىندىن بۇيان قويمىغان ياقتۇرغانلىرىڭىز';

  @override
  String get musicSortMostAlbums => 'ئالبومى ئەڭ كۆپ';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$index-كىتاب (جەمئىي $total)';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ياقتۇرغان $count تۈر',
      one: 'ياقتۇرغان 1 تۈر',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z دىن A غا';

  @override
  String get bookSortMostTitles => 'ئەسىرى ئەڭ كۆپ';

  @override
  String get bookSurpriseMe => 'ئىختىيارىي تاللاش';

  @override
  String get bookShuffleAudiobooks => 'ئاۋازلىق كىتابلارنى ئارىلاشتۇرۇش';

  @override
  String get bookStartReading => 'ئوقۇشنى باشلاش';

  @override
  String get bookOtherBooks => 'باشقا كىتابلار';

  @override
  String get bookDiscoverSearchBooks => 'Open Library دىن ئىزدەش';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox دىن ئىزدەش';

  @override
  String get bookDiscoverFeatured => 'ئالاھىدە تەۋسىيە';

  @override
  String get bookReaderControlsAutoHide => 'كونتروللار ئاپتوماتىك يوشۇرۇنىدۇ';

  @override
  String get bookReaderControlsStayVisible =>
      'كونتروللار داۋاملىق كۆرۈنۈپ تۇرىدۇ';

  @override
  String get settingsLivePreview => 'بىۋاسىتە ئالدىن كۆرۈنۈش';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen ئالدىن كۆرۈنۈشىدە كۆرۈنىدۇ';
  }

  @override
  String get settingsPreviewNotShown => 'ئالدىن كۆرۈنۈشتە كۆرۈنمەيدۇ';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'ئالبوملار، سەنئەتكارلار ۋە ئاۋاز قويۇش تىزىملىكلىرىنىڭ ھەممىسى تاقالغان. بىرەرسىنى كۆرسىتىش ئۈچۈن «قۇرلار» غا بېرىپ، $disabled ئاستىدىكى $group نى ئېچىپ قوزغىتىڭ.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'باش بەتتە ئالبوملار، سەنئەتكارلار ياكى ئاۋاز قويۇش تىزىملىكلىرىنى كۆرۈش ئۈچۈن، ئالدى بىلەن $setting نى قوزغىتىڭ. ئاندىن «قۇرلار» غا بېرىپ، $disabled ئاستىدىكى $group نى ئېچىڭ ۋە بىرەرسىنى قوزغىتىڭ.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'توپلاملار قۇرى ئۆچۈرۈلگەن. كۆرسىتىش ئۈچۈن «قۇرلار»غا بېرىپ، $disabled ئاستىدىكى $group نى ئېچىڭ ۋە ياندۇرۇڭ.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'باش بەتتە توپلاملار قۇرىنى كۆرۈش ئۈچۈن، ئاۋۋال $setting نى ياندۇرۇڭ. ئاندىن «قۇرلار»غا بېرىپ، $disabled ئاستىدىكى $group نى ئېچىپ، ئۇنى ياندۇرۇڭ.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'بالىلار ھالىتى بۇ قۇرلارنى باش بەتتىن يوشۇرىدۇ، شۇڭا بۇ تەڭشەكلەر ئۇنى ئۆزگەرتمەيدۇ.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return '«قۇرلار»دىكى $disabled ئاستىدىن بىر قۇرنى قوزغىتىڭ';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting نى قوزغىتىڭ، ئاندىن «قۇرلار»دىن بىر قۇرنى قوزغىتىڭ';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'بالىلار ھالىتى بۇنى باش بەتتىن يوشۇرىدۇ';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'كۆرسىتىدىغان مۇزىكا يوق، شۇڭا باش بەت بۇ قۇرلارنى كۆرسەتمەيدۇ.';

  @override
  String get settingsPreviewRowsEmpty =>
      'بۇ قۇرلاردا كۆرسىتىدىغان نەرسە يوق، شۇڭا باش بەتتە كۆرسىتىلمەيدۇ.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'كۆرسىتىدىغان توپلام يوق، شۇڭا باش بەت بۇ قۇرنى كۆرسەتمەيدۇ.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'بۇ پەقەت «قۇرلار»دىن قوشۇلغان يەككە توپلام قۇرلىرىنىلا ئۆزگەرتىدۇ. توپلاملار قۇرى ئەسلىدىكىدەك كۆرۈنىدۇ.';

  @override
  String get settingsPreviewSaved => 'ساقلاندى';

  @override
  String get smartSearch => 'ئەقلىي ئىزدەش';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr دىكى ئەقلىي ئىزدەش';
  }

  @override
  String get calendar => 'كالېندار';

  @override
  String get showCalendarButton => 'كالېندار كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get showCalendarButtonSubtitle =>
      'يول باشلاش بالدىقىدا يېقىندا چىقىدىغان قىسىم ۋە كىنولارنىڭ كالېندارىنى كۆرسىتىش';

  @override
  String get calendarFullCalendar => 'تولۇق كالېندار';

  @override
  String get calendarUpcoming => 'پات ئارىدا';

  @override
  String get calendarRecentlyAired => 'يېقىندا تارقىتىلغانلار';

  @override
  String get calendarRemindMe => 'ماڭا ئەسكەرتىڭ';

  @override
  String get calendarReminderSet => 'ئەسكەرتىش بېكىتىلدى';

  @override
  String get calendarReminderFailed => 'ئەسكەرتىشنى ساقلىغىلى بولمىدى';

  @override
  String get calendarReadyToWatch => 'كۆرۈشكە تەييار';

  @override
  String get calendarComingUpThisWeek => 'بۇ ھەپتە چىقىدىغانلار';

  @override
  String get calendarNothingUpcoming => 'ئالدىمىزدا تارقىتىلىدىغان مەزمۇن يوق';

  @override
  String get calendarNothingRecent => 'يېقىندا ھېچنېمە تارقىتىلمىدى';

  @override
  String get calendarEmptyDay => 'بۇ كۈندە ھېچنېمە يوق';

  @override
  String get calendarStartsIn => 'باشلىنىشىغا';

  @override
  String get calendarUnitDays => 'كۈن';

  @override
  String get calendarUnitHours => 'سائەت';

  @override
  String get calendarUnitMinutes => 'مىنۇت';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day، سائەت $time';
  }

  @override
  String get calendarAllDay => 'پۈتۈن كۈن';

  @override
  String get calendarBadgeSeriesPremiere => 'يۈرۈشلۈكنىڭ تۇنجى قىسمى';

  @override
  String get calendarBadgeSeasonPremiere => 'يېڭى پەسىل';

  @override
  String get calendarBadgeSeasonFinale => 'ئاخىرقى قىسىم';

  @override
  String get calendarBadgeMidseasonFinale =>
      'پەسىل ئوتتۇرىسىدىكى ئاخىرقى قىسىم';

  @override
  String get calendarBadgeSeriesFinale => 'يۈرۈشلۈكنىڭ ئاخىرقى قىسمى';

  @override
  String get calendarBadgeNew => 'يېڭى';

  @override
  String get calendarStatusInLibrary => 'كۈتۈپخانىدا بار';

  @override
  String get calendarNotMonitored => 'كۆزىتىلمىگەن';

  @override
  String get calendarMovieDetails => 'كىنو تەپسىلاتلىرى';

  @override
  String get calendarProblemAdminsOnly =>
      'بۇ مۇلازىمېتىردا كالېندار پەقەت باشقۇرغۇچىلارغىلا ئېچىۋېتىلگەن.';

  @override
  String get calendarProblemNeedsSeerr =>
      'كالېندار يۈكلىنىشى ئۈچۈن باشقۇرغۇچى ئالدى بىلەن Moonfin دا Seerr غا كىرىشى كېرەك.';

  @override
  String get calendarProblemNotConfigured =>
      'تېخى Sonarr ياكى Radarr مۇلازىمېتىرى ئۇلانمىغان.';

  @override
  String get calendarProblemFailed => 'كالېندارنى يۈكلىگىلى بولمىدى.';

  @override
  String get calendarSettingsSubtitle =>
      'كالېندارنىڭ ئۇسلۇبى، سۈزگۈچلىرى ۋە مەشغۇلاتلىرى';

  @override
  String get calendarSettingsView => 'كۆرۈش';

  @override
  String get calendarSettingsStyle => 'كالېندار ئۇسلۇبى';

  @override
  String get calendarSettingsStyleDescription =>
      'كالېندار كۇنۇپكىسىنىڭ نېمىنى ئاچىدىغانلىقى. ھەر ئىككىسىدە تولۇق ئاينى بىر كۇنۇپكا بىلەنلا ئاچقىلى بولىدۇ.';

  @override
  String get calendarSettingsStyleAgenda => 'كۈن تەرتىپى';

  @override
  String get calendarSettingsStyleCountdown => 'تەتۈر ساناق';

  @override
  String get calendarSettingsWeekStart => 'ھەپتە باشلىنىش كۈنى';

  @override
  String get calendarSettingsWhatShows => 'كۆرسىتىلىدىغان مەزمۇنلار';

  @override
  String get calendarSettingsScope => 'كۆرسىتىش';

  @override
  String get calendarSettingsScopeDescription =>
      '«مېنىڭ يۈرۈشلۈكلىرىم» سىز ياقتۇرغان ياكى كۆرۈشنى باشلىغان يۈرۈشلۈكلەرنىلا قالدۇرىدۇ';

  @override
  String get calendarSettingsScopeEverything => 'ھەممىسى';

  @override
  String get calendarSettingsScopeMyShows => 'مېنىڭ يۈرۈشلۈكلىرىم';

  @override
  String get calendarSettingsUnmonitored => 'كۆزىتىلمىگەنلەرنىمۇ قوشۇش';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr ۋە Radarr چۈشۈرۈشكە تەڭشىمىگەن قىسىم ۋە كىنولارنىمۇ تىزىملىكتە كۆرسىتىش';

  @override
  String get calendarSettingsSpecials => 'ئالاھىدە';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0-پەسىل قىسىملىرى، مەسىلەن قوشۇمچە ماتېرىياللار ۋە بايراملىق ئالاھىدە قىسىملار';

  @override
  String get calendarSettingsBadges =>
      'تۇنجى قويۇلۇش ۋە ئاخىرقى قىسىم بەلگىلىرى';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'تۇنجى قويۇلۇش، ئاخىرقى قىسىم ۋە يېڭى پەسىللەرنى بەلگىلەش';

  @override
  String get calendarSettingsColorBy => 'رەڭ ئاساسى';

  @override
  String get calendarSettingsColorByDescription =>
      'تۈر قىسىم بىلەن كىنونى پەرقلەندۈرىدۇ. ھالەت كۈتۈپخانىڭىزدىكى، پات ئارىدا چىقىدىغان ياكى كەم بولغانلىرىنى كۆرسىتىدۇ.';

  @override
  String get calendarSettingsColorByType => 'تىپ';

  @override
  String get calendarSettingsImageType => 'كارتا رەسىمى';

  @override
  String get calendarSettingsImageTypeDescription =>
      'تەتۈر ساناق قۇرلىرىدىكى رەسىم';

  @override
  String get calendarSettingsSpoilerSafe => 'ۋەقەلىكنى يوشۇرۇش';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'كۆرۈپ يېتىشەلمىگەن يۈرۈشلۈكلەرنىڭ قىسىم نامى ۋە سۈرەتلىرىنى يوشۇرۇش';

  @override
  String get calendarSettingsActions => 'ھەرىكەتلەر';

  @override
  String get calendarSettingsSelectAction => 'تۈرنى تاللاش';

  @override
  String get calendarSettingsSelectActionDescription =>
      'كۈتۈپخانىڭىزدا بار مەزمۇنغا OK باسقاندا ياكى چەككەندە قىلىنىدىغان ھەرىكەت';

  @override
  String get calendarSettingsSelectDetails => 'تەپسىلاتلارنى ئېچىش';

  @override
  String get calendarSettingsSelectPlay => 'كۈتۈپخانىدا بولسا قويۇش';

  @override
  String get calendarSettingsRequestButton => 'تەلەپ قىلىش كۇنۇپكىسى';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'كەم كىنو ۋە پەسىللەردە Seerr تەلەپ كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get calendarSettingsReminders => 'ئەسكەرتىشلەر';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'بىرەر ئەسەر كۈتۈپخانىڭىزغا قوشۇلغاندا ئۇقتۇرۇش ئەۋەتىدىغان «ماڭا ئەسكەرتىڭ» كۇنۇپكىسىنى كۆرسىتىش';

  @override
  String get calendarRowSeeAll => '«ھەممىسىنى كۆرۈش» كارتىسى';

  @override
  String get calendarRowSeeAllSubtitle =>
      'يېقىندا چىقىدىغان قۇرلارنىڭ ئاخىرىغا كالېندارنى ئاچىدىغان كارتا قوشۇش';

  @override
  String get showNextAirDate => 'ئاخىرىدا كېيىنكى تارقىتىلىش كۈنى';

  @override
  String get showNextAirDateSubtitle =>
      'كېيىنكى قىسىم كۈتۈپخانىڭىزدا تېخى بولمىسا، قىسىم ئاخىرىدىكى كارتىدا ئۇنىڭ قاچان قويۇلىدىغانلىقى كۆرسىتىلىدۇ';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours ئېچىلدى';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يەنە $count قېتىم بېسىڭ',
      one: 'يەنە 1 قېتىم بېسىڭ',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يەنە $count قېتىم چېكىڭ',
      one: 'يەنە 1 قېتىم چېكىڭ',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'قويۇش';

  @override
  String get afterHoursLeaderboards => 'نەتىجە جەدۋەللىرى';

  @override
  String get afterHoursTop3 => 'ئالدىنقى 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server نەتىجىلىرى';
  }

  @override
  String get afterHoursScoresOnDevice => 'بۇ ئۈسكۈنىدىكى نەتىجىلەر';

  @override
  String get afterHoursGameOver => 'ئويۇن تۈگىدى';

  @override
  String afterHoursNewRank(int rank) {
    return 'جەدۋەلدە يېڭى #$rank-ئورۇن';
  }

  @override
  String get afterHoursPlayAgain => 'قايتا ئويناش';

  @override
  String get afterHoursBackToArcade => 'ئويۇنخانىغا قايتىش';

  @override
  String get afterHoursArcade => 'ئويۇنخانا';

  @override
  String get afterHoursLandscapeNote => 'ئوينىغاندا توغرىسىغا ئايلىنىدۇ';

  @override
  String get afterHoursTouch => 'سېزىمچان';

  @override
  String get afterHoursNewTag => 'يېڭى';

  @override
  String get afterHoursNoScores => 'ھازىرچە نەتىجە يوق';

  @override
  String get afterHoursPerfect => 'مۇكەممەل';

  @override
  String get afterHoursBoxSet => 'توپلام قۇتىسى';

  @override
  String get afterHoursBufferRun => 'بۇفېر يۈگۈرۈشى';

  @override
  String get afterHoursBufferRunGenre =>
      'تارتىش كۈچى ئالمىشىدىغان چەكسىز يۈگۈرۈش ئويۇنى';

  @override
  String get afterHoursBufferRunPitch =>
      'يۈكلەش ئېكرانىدىكى يۈگۈرگۈچى ئاخىرى ماڭىدىغان يەر تاپتى. قوش سەكرىسىڭىز، تارتىش كۈچى ئۇنى تورۇسقا ئۆرۈپ قويىدۇ.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK سەكرەيدۇ، ھاۋادا قايتا باسسا ئۆرۈلىدۇ. تۆۋەن سىيرىلىدۇ. تورۇستا ئۈستى-تۆۋەن ئالمىشىدۇ.';

  @override
  String get afterHoursBufferRunTouch =>
      'چېكىپ سەكرەڭ، ھاۋادا يەنە چېكىپ ئۆرۈلۈڭ. يۈگۈرۈۋاتقان تەرەپكە سىيرىپ تېيىلىڭ.';

  @override
  String get afterHoursFastForward => 'تېز ئىلگىرىلەش';

  @override
  String get afterHoursFastForwardGenre => 'ئۈچ يوللۇق يۈگۈرۈش ئويۇنى';

  @override
  String get afterHoursFastForwardPitch =>
      'كىنوخانا زالىدىكى ئۈچ يولدا تېز يۈگۈرۈش. پەس توساقلاردىن ئاتلاڭ، پوپكورن ھارۋىلىرىنىڭ ھېچكىمگە يول بەرمەيدىغانلىقىنى ئۇنتۇماڭ.';

  @override
  String get afterHoursFastForwardRemote =>
      'يۇقىرى-تۆۋەن بىلەن يول ئالماشتۇرۇڭ. OK بىلەن سەكرەڭ.';

  @override
  String get afterHoursFastForwardTouch =>
      'يول ئالماشتۇرۇش ئۈچۈن ئۈستىگە ياكى ئاستىغا سىيرىڭ. چېكىپ سەكرەڭ.';

  @override
  String get afterHoursCableCrawl => 'كابېل ئۆمىلەش';

  @override
  String get afterHoursCableCrawlGenre => 'كاتەكچىدە ئۆمىلەش ئويۇنى';

  @override
  String get afterHoursCableCrawlPitch =>
      'HDMI كابېلىنى تېلېۋىزور ئىشكاپىنىڭ كەينىدە باشقۇرۇپ سىگنالغا ئۇلاڭ. ھەر بىر سىگنال بالدىقى ئۇنى تېخىمۇ ئۇزۇن قىلىدۇ.';

  @override
  String get afterHoursCableCrawlRemote =>
      'يۆنىلىش كۇنۇپكىلىرى بىلەن بۇراڭ. كابېل توختىمايدۇ.';

  @override
  String get afterHoursCableCrawlTouch => 'بۇرۇلۇش ئۈچۈن سىيرىڭ.';

  @override
  String get afterHoursCaseStack => 'قاپ تىزىش';

  @override
  String get afterHoursCaseStackGenre => 'بىر كۇنۇپكىلىق تىزىش ئويۇنى';

  @override
  String get afterHoursCaseStackPitch =>
      'ئۆز كۈتۈپخانىڭىزدىكى ئەسەرلەرنىڭ Blu-ray قاپلىرىدىن تەكچە بويى مۇنار قۇرۇڭ. چەتتىن چىقىپ قالغان قىسمى قىرقىلىپ كېتىدۇ، شۇڭا دەل ئۈستىگە چۈشۈرۈڭ.';

  @override
  String get afterHoursCaseStackRemote => 'OK قاپنى تاشلايدۇ.';

  @override
  String get afterHoursCaseStackTouch => 'تاشلاش ئۈچۈن خالىغان يەرنى چېكىڭ.';

  @override
  String get afterHoursPixelPurge => 'پىكسېل تازىلاش';

  @override
  String get afterHoursPixelPurgeGenre => 'تاختايچىلىق پارچىلاش ئويۇنى';

  @override
  String get afterHoursPixelPurgePitch =>
      'ناچار كودلاش سەۋەبىدىن سۈرەت كاتەكچە بۇرمىلىنىشلارغا تولۇپ كەتتى، ئۇلار ھەر سېكۇنتتا ئازراق پەسكە سىلجىيدۇ. قويۇش كۇنۇپكىسىنى سۈرۈش بالدىقىدا قاڭقىتىپ، ئۇلار يېتىپ كېلىشتىن بۇرۇن تازىلاڭ.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'سول ۋە ئوڭ بىلەن سۈرۈش بالدىقىنى سىيرىڭ. توپ ئۆزى ئېتىلىدۇ.';

  @override
  String get afterHoursPixelPurgeTouch => 'سۈرۈش بالدىقىنى سۆرەپ سىيرىڭ.';

  @override
  String get afterHoursHowToPlay => 'ئويناش ئۇسۇلى';

  @override
  String get afterHoursStart => 'باشلىنىش';

  @override
  String get afterHoursBackToGame => 'ئويۇنغا قايتىش';

  @override
  String get afterHoursEnemies => 'دۈشمەنلەر';

  @override
  String get afterHoursObstacles => 'توسالغۇلار';

  @override
  String get afterHoursPowerups => 'كۈچەيتكۈچلەر';

  @override
  String get afterHoursCastShieldLine => 'بىر زەربىنى توسىدىغان قالقان.';

  @override
  String get afterHoursCastPointsLine => 'ھەر بىرى 25 نومۇر.';

  @override
  String get afterHoursCastLagBat => 'كېچىكىش شەپەرىڭى';

  @override
  String get afterHoursCastLagBatLine =>
      'باش ئېگىزلىكىدە ئۇچۇپ كېلىدۇ. ئاستىدىن تېيىلىپ ئۆتۈڭ.';

  @override
  String get afterHoursCastGremlin => 'شاۋقۇن جىن';

  @override
  String get afterHoursCastGremlinLine =>
      'يەر ياكى تورۇستىن سەكرەپ كېلىدۇ. ئۈستىدىن سەكرەپ ئۆتۈڭ.';

  @override
  String get afterHoursCastCable => 'كابېل ئورامى';

  @override
  String get afterHoursCastCableLine =>
      'يەر ياكى تورۇستا پەس تۇرىدۇ. ئۈستىدىن سەكرەپ ئۆتۈڭ.';

  @override
  String get afterHoursCastBanner => 'بۇفېرلاش بەننىرى';

  @override
  String get afterHoursCastBannerLine =>
      'بەلگە ئاستىدىن سىيرىلىڭ. تۈۋرۈكى ئۇ تەرەپتە تام بولىدۇ.';

  @override
  String get afterHoursCastSkipIntro => 'باشلىنىشنى ئاتلاش';

  @override
  String get afterHoursCastSkipIntroLine =>
      'ھەممىنى سوقۇپ ئۆتىدىغان 3 سېكۇنتلۇق ئېتىلىش.';

  @override
  String get afterHoursCastPopcorn => 'پوپكورن';

  @override
  String get afterHoursCastRollingReel => 'بوشىغان غالتەك';

  @override
  String get afterHoursCastRollingReelLine =>
      'يولىڭىزدا سىزدىن تېز دومىلايدۇ. سەكرەپ ئۆتۈڭ.';

  @override
  String get afterHoursCastUsher => 'زال خىزمەتچىسى';

  @override
  String get afterHoursCastUsherLine =>
      'ئالدىڭىزغا كېلىپ يولىنى بىر قېتىم ئۆزگەرتىدۇ.';

  @override
  String get afterHoursCastVelvetRope => 'مەخمەل ئارقان';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'پەس. سەكرەپ ئۆتۈڭ ياكى يول ئۆزگەرتىڭ.';

  @override
  String get afterHoursCastPopcornCart => 'پوپكورن ھارۋىسى';

  @override
  String get afterHoursCastPopcornCartLine =>
      'سەكرىگىلى بەك ئېگىز. يول ئۆزگەرتىڭ.';

  @override
  String get afterHoursCastFrontRowPass => 'ئالدى رەت بېلىتى';

  @override
  String get afterHoursCastMagnet => 'ماگنىت';

  @override
  String get afterHoursCastMagnetLine =>
      '8 سېكۇنت بارلىق يولدىكى بېلەتلەرنى تارتىدۇ.';

  @override
  String get afterHoursCastTicket => 'بېلەت';

  @override
  String get afterHoursCastBug => 'كاشىلا قۇرتى';

  @override
  String get afterHoursCastBugLine => 'ئىختىيارىي ئايلىنىپ يۈرىدۇ.';

  @override
  String get afterHoursCastTangle => 'چىگىش سىم';

  @override
  String get afterHoursCastTangleLine => 'ئۇلىغۇچىڭىزنى ئاستا قوغلايدۇ.';

  @override
  String get afterHoursCastStatic => 'مۇقىم';

  @override
  String get afterHoursCastStaticLine =>
      'ئۆلۈك كاتەك. ھەر 3 سىگنالدا بىرى چىقىدۇ.';

  @override
  String get afterHoursCastBrick => 'توك قۇتىسى';

  @override
  String get afterHoursCastBrickLine => 'ھەر 5 سىگنالدا بىر 2×2 بۆلەك.';

  @override
  String get afterHoursCastGhost => 'ئارۋاھ';

  @override
  String get afterHoursCastGhostLine =>
      '5 سېكۇنت گىرۋەكتىن باشقا ھەممىدىن ئۆتىدۇ.';

  @override
  String get afterHoursCastSnip => 'كېسىش';

  @override
  String get afterHoursCastSnipLine =>
      'سىمنى يېرىمدىن كېسىپ، قوشۇمچە نومۇر بېرىدۇ.';

  @override
  String get afterHoursCastSignal => 'سىگنال';

  @override
  String get afterHoursCastSignalLine => 'نومۇر ۋە يەنە 2 بۆلەك قوشىدۇ.';

  @override
  String get afterHoursCastShelfCat => 'تەكچە مۈشۈكى';

  @override
  String get afterHoursCastShelfCatLine =>
      'قاپنى كەلگەندە ئۇرۇپ، تېخىمۇ تېز سىيرىتىدۇ.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray قېپى';

  @override
  String get afterHoursCastBluCaseLine =>
      'كۈتۈپخانىڭىزدىكى بىر ئەسەر. چىقىپ قالغان قىسمى كېسىلىدۇ.';

  @override
  String get afterHoursCastSteelbook => 'پولاد قاپ';

  @override
  String get afterHoursCastSteelbookLine => 'ھەر 10-قاپ. تېخىمۇ تېز سىيرىلىدۇ.';

  @override
  String get afterHoursCastPerfect => 'مۇكەممەل تاشلاش';

  @override
  String get afterHoursCastPerfectLine =>
      'دەل ئۈستىگە چۈشسە، دۆۋە سەل كېڭىيىدۇ.';

  @override
  String get afterHoursCastBoxSet => 'قۇتىلىق توپلام';

  @override
  String get afterHoursCastBoxSetLine =>
      'ئۇدا 3 مۇكەممەل تاشلىسىڭىز كۆپ كېڭىيىدۇ.';

  @override
  String get afterHoursCastDeadPixel => 'ئۆلۈك پىكسېل';

  @override
  String get afterHoursCastDeadPixelLine =>
      'تازىلانغان بۆلەكتىن چۈشىدۇ. تۇتسىڭىز بالداق كىچىكلەيدۇ.';

  @override
  String get afterHoursCastMacroblock => 'ماكرو بۆلەك';

  @override
  String get afterHoursCastMacroblockLine => 'بىر زەربىدە يوقىلىدۇ.';

  @override
  String get afterHoursCastKeyframe => 'ئاچقۇچلۇق كادىر';

  @override
  String get afterHoursCastKeyframeLine =>
      '3 زەربىدە بۇزۇلۇپ، كۈچەيتكۈچ چۈشۈرىدۇ.';

  @override
  String get afterHoursCastHdrLine =>
      'ۋاقىت بالدىقى 8 سېكۇنت 2 ھەسسە كېڭىيىدۇ.';

  @override
  String get afterHoursCastBufferNet => 'بۇففېر';

  @override
  String get afterHoursCastBufferNetLine =>
      'ۋاقىت بالدىقى ئاستىدىكى بىر خاتالىقنى توسىدىغان تور.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'چېكىپ سەكرەڭ، ھاۋادا يەنە چېكىپ ئۆرۈلۈڭ. ئۆز تەرىپىڭىزگە سىيرىپ تېيىلىڭ.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'سول ۋە ئوڭ ۋاقىت بالدىقىنى سۈرىدۇ.';

  @override
  String get remoteMediaNotificationTitle => 'يىراقتىن قويۇش ئۇقتۇرۇشى';

  @override
  String get remoteMediaNotificationSubtitle =>
      'باشقا ئۈسكۈنىدە كۆرۈۋاتقاندا سىستېما مېدىيا كونتروللىرىنى كۆرسىتىش';

  @override
  String get remoteActivityWatching => 'Moonfin دا كۆرۈلمەكتە';

  @override
  String get remoteActivityListening => 'Moonfin دا ئاڭلانماقتا';

  @override
  String get clickpadSeeking => 'چېكىش تاختىسىدا سۈرۈشكە يول قويۇش';

  @override
  String get clickpadSeekingDescription =>
      'سول، ئوڭ ۋە سېزىمچان تاختا سىيرىشلىرىنىڭ قاچان سۈرەلەيدىغانلىقىنى بەلگىلەيدۇ. بولمىسا تۇنجىسى كونتروللارنى چىقىرىدۇ.';

  @override
  String get clickpadSeekingControlsVisible => 'كونتروللار كۆرۈنۈپ تۇرغاندا';

  @override
  String get clickpadSeekingPausedOnly => 'پەقەت ۋاقىتلىق توختىتىلغاندا';

  @override
  String get topNavbarStyle => 'ئۈستى بالداق ئۇسلۇبى';

  @override
  String get topNavbarStyleClassic => 'كلاسسىك';

  @override
  String get topNavbarStyleTabline => 'سىزىقلىق بەتكۈچ';

  @override
  String get topNavbarStyleAtlas => 'ئاتلاس';

  @override
  String get topNavbarStyleClassicHint => 'ئۆلچەملىك بالداق';

  @override
  String get topNavbarStyleTablineHint =>
      'تەگلىكسىز، ئاستى سىزىلغان تېكىست بەتكۈچلەر';

  @override
  String get topNavbarStyleAtlasHint =>
      'بەتكۈچلەر تېزلەتمە ۋە سۈرەتلىك تاختا ئاچىدۇ';

  @override
  String get sidebarStyle => 'يان بالداق ئۇسلۇبى';

  @override
  String get sidebarStyleClassic => 'كلاسسىك';

  @override
  String get sidebarStyleReel => 'غالتەك';

  @override
  String get sidebarStyleMosaic => 'موزائىكا';

  @override
  String get sidebarStyleClassicHint => 'ئۆلچەملىك يان بالداق';

  @override
  String get sidebarStyleReelHint => 'نىشانلار ئارىسىدا ئايلىنىدىغان چاق';

  @override
  String get sidebarStyleMosaicHint => 'كۈتۈپخانا سۈرەتلىرى بار كاتەكچە تاختا';

  @override
  String navContinueIn(String section) {
    return '$section دا داۋاملاشتۇرۇش';
  }

  @override
  String navFeatured(String title) {
    return 'تەۋسىيە: $title';
  }

  @override
  String get navOpenMenu => 'تىزىملىكنى ئېچىش';

  @override
  String get navReelSwipeHint =>
      'ئايلاندۇرۇش ئۈچۈن سىيرىڭ، ئۆتۈش ئۈچۈن ئوتتۇرىسىنى چېكىڭ';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return '$genres نى ياقتۇرغىنىڭىز ئۈچۈن';
  }

  @override
  String get siloSectionBecauseYouWatched => 'كۆرگەنلىرىڭىزگە ئاساسەن';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return '$title نى كۆرگىنىڭىز ئۈچۈن';
  }

  @override
  String get siloSectionForYou => 'سىز ئۈچۈن';

  @override
  String get siloSectionHiddenGems => 'يوشۇرۇن گۆھەرلەر';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'كۈتۈپخانىڭىزدىكى يۇقىرى باھالىقلار';

  @override
  String get siloSectionNextInYourSeries => 'يۈرۈشلۈكلىرىڭىزدىكى كېيىنكىسى';

  @override
  String get siloSectionPickedFromYourHistory => 'تارىخىڭىزدىن تاللانغان';

  @override
  String get siloSectionPopularOnServer => 'بۇ مۇلازىمېتىردا ئالقىشلانغانلار';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'سىزگە ئوخشاش پروفىللار ياقتۇرغانلار';

  @override
  String get siloSectionRandomPicks => 'تاسادىپىي تاللانمىلار';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'يېقىندا قوشۇلغان ئاۋازلىق كىتابلار';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'يېقىندا قوشۇلغان ئېلېكترونلۇق كىتابلار';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library غا يېقىندا قوشۇلغانلار';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'يېقىندا قوشۇلغان مانگالار';

  @override
  String get siloSectionRecentlyAddedMovies => 'يېقىندا قوشۇلغان كىنولار';

  @override
  String get siloSectionRecentlyAddedTv => 'يېقىندا قوشۇلغان يۈرۈشلۈكلەر';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'يېقىندا چىققان ئاۋازلىق كىتابلار';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'يېقىندا چىققان ئېلېكترونلۇق كىتابلار';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library دا يېقىندا چىققان قىسىملار';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library دا يېقىندا چىققانلار';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'يېقىندا چىققان مانگالار';

  @override
  String get siloSectionRecentlyReleasedMovies => 'يېقىندا چىققان كىنولار';

  @override
  String get siloSectionRecommendedForYou => 'سىزگە تەۋسىيە قىلىنغانلار';

  @override
  String get siloSectionReturningShows => 'قايتىپ كېلىدىغان يۈرۈشلۈكلەر';

  @override
  String get siloSectionSeasonalChristmasClassics => 'روژدېستۋو كلاسسىكلىرى';

  @override
  String get siloSectionSeasonalChristmasComedies => 'روژدېستۋو كومېدىيەلىرى';

  @override
  String get siloSectionSeasonalChristmasFamily => 'ئائىلىۋى روژدېستۋو';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'ياقتۇرۇلغان روژدېستۋو ئەسەرلىرى';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark روژدېستۋوسى';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'روژدېستۋو رومانتىك كومېدىيەلىرى';

  @override
  String get siloSectionSeasonalEasterFaith => 'پاسخا ھېكايىلىرى';

  @override
  String get siloSectionSeasonalEasterFamily => 'پاسخا كىنولىرى';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'پۈتۈن ئائىلە ياقتۇرىدىغانلار';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'ئائىلە كىنو كېچىسى';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'ھاللوۋېن كارتونلىرى';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'ئائىلىۋى ھاللوۋىن';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'ھاللوۋىن ياقتۇرغانلىرى';

  @override
  String get siloSectionSeasonalHalloweenHorror =>
      'ھاللوۋىن قورقۇنچلۇق فىلىملىرى';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ھاللوۋىن يۈرۈشلۈكلىرى';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'يېڭى يىل كىنولىرى';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'شەنبە ئەتىگەنلىك كارتونلار';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'شەنبە ئەتىگەنلىك ياقتۇرۇلغانلار';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-يىللار شەنبە سەھەرلىرى';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'ئىرلاندىيە كىنولىرى';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'ئىرلاندىيە تېلېۋىزىيەسى';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'يازلىق داڭلىق كىنولار';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'كلاسسىك يازلىق كىنولار';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'يازلىق ئەسلىمىلەر';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'شۈكۈر ئېيتىش بايرىمى كىنولىرى';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'كۆڭۈللۈك ياقتۇرغانلار';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'ئاشىقلار بايرىمىدىكى ياقتۇرغانلار';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'كلاسسىك مۇھەببەت ھېكايىلىرى';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'رومانتىك درامىلار';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'ئاشىقلار بايرىمىلىق رومانتىك كومېدىيىلەر';

  @override
  String get siloSectionSeasonalPicks => 'پەسىللىك تاللانمىلار';

  @override
  String siloSectionTopGenre(String genre) {
    return 'ئەڭ ياخشى $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'بۈگۈنكى تاللانمىلار';

  @override
  String get siloSectionTopRated => 'باھاسى ئەڭ يۇقىرى';

  @override
  String get siloSectionTopRatedMovies => 'ئەڭ يۇقىرى باھالانغان كىنولار';

  @override
  String get siloSectionTopRatedTv => 'ئەڭ يۇقىرى باھالانغان يۈرۈشلۈكلەر';

  @override
  String get siloSectionTrendingOnServer => 'مۇلازىمېتىردا ئالقىشلىق';

  @override
  String get siloSectionTrendingThisWeek => 'بۇ ھەپتىدىكى ئالقىشلىقلار';

  @override
  String get recordingsScopeMine => 'مېنىڭكى';

  @override
  String get recordingsScopeEveryone => 'ھەممەيلەن';

  @override
  String get myRecordings => 'مېنىڭ خاتىرىلىرىم';

  @override
  String get myRecordingsEmpty => 'سىز پىلانلىغان خاتىرىلەر بۇ يەردە كۆرۈنىدۇ.';

  @override
  String get addToMyRecordings => 'مېنىڭ خاتىرىلىرىمگە قوشۇش';

  @override
  String get addedToMyRecordings => 'مېنىڭ خاتىرىلىرىمگە قوشۇلدى';

  @override
  String get addSeriesToMyRecordings => 'يۈرۈشلۈكنى مېنىڭ خاتىرىلىرىمگە قوشۇش';

  @override
  String ownerRecordingOne(String name) {
    return '$name بۇنى خاتىرىلەۋاتىدۇ';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first ۋە $second بۇنى خاتىرىلەۋاتىدۇ';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باشقا $count ئىشلەتكۈچى بۇنى خاتىرىلەۋاتىدۇ',
      one: 'باشقا $count ئىشلەتكۈچى بۇنى خاتىرىلەۋاتىدۇ',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name مۇ بۇنى ساقلاۋاتىدۇ';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first بىلەن $second مۇ بۇنى ساقلاۋاتىدۇ';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باشقا $count ئىشلەتكۈچىمۇ بۇنى كۈتۈۋاتىدۇ',
      one: 'باشقا $count ئىشلەتكۈچىمۇ بۇنى كۈتۈۋاتىدۇ',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'بۇ $name نىڭ «مېنىڭ خاتىرىلىرىم» تىزىمىدىمۇ بار. بىكار قىلسىڭىز، ھەممەيلەن ئۈچۈن توختايدۇ.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'بۇ $first بىلەن $second نىڭ «مېنىڭ خاتىرىلىرىم» تىزىمىدىمۇ بار. بىكار قىلسىڭىز، ھەممەيلەن ئۈچۈن توختايدۇ.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'باشقا $count ئىشلەتكۈچىدىمۇ بۇ «خاتىرىلىرىم»دە بار. بىكار قىلسىڭىز، ھەممەيلەن ئۈچۈن توختايدۇ.',
      one:
          'باشقا $count ئىشلەتكۈچىدىمۇ بۇ «خاتىرىلىرىم»دە بار. بىكار قىلسىڭىز، ھەممەيلەن ئۈچۈن توختايدۇ.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name مۇ بۇنى «مېنىڭ خاتىرىلىرىم» تىزىملىكىگە قوشقان. ئۆچۈرۈلسە، ھەممەيلەننىڭ تىزىملىكىدىن چىقىرىۋېتىلىدۇ.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first ۋە $second مۇ بۇنى «مېنىڭ خاتىرىلىرىم» تىزىملىكىگە قوشقان. ئۆچۈرۈلسە، ھەممەيلەننىڭ تىزىملىكىدىن چىقىرىۋېتىلىدۇ.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'باشقا $count ئىشلەتكۈچىدىمۇ بۇ «خاتىرىلىرىم»دە بار. ئۆچۈرسىڭىز، ھەممەيلەن ئۈچۈن ئۆچۈرۈلىدۇ.',
      one:
          'باشقا $count ئىشلەتكۈچىدىمۇ بۇ «خاتىرىلىرىم»دە بار. ئۆچۈرسىڭىز، ھەممەيلەن ئۈچۈن ئۆچۈرۈلىدۇ.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'ساقلاڭ';

  @override
  String get sharedCancelForEveryone => 'ھەممەيلەن ئۈچۈن بىكار قىلىش';

  @override
  String get sharedDeleteForEveryone => 'ھەممەيلەن ئۈچۈن ئۆچۈرۈش';

  @override
  String get sharedSeriesChange =>
      'باشقا ئىشلەتكۈچىلەرمۇ بۇ يۈرۈشلۈكنى خاتىرىلەيدۇ. ئۆزگىرىشلەر ھەممەيلەنگە قوللىنىلىدۇ.';

  @override
  String get sharedKeepAsIs => 'ئەينەن ساقلاش';

  @override
  String get sharedChangeForEveryone => 'ھەممەيلەن ئۈچۈن ئۆزگەرتىش';

  @override
  String get showOriginalTitle => 'ئەسلى نامىنى كۆرسىتىش';

  @override
  String get showOriginalTitleDetailsDescription =>
      'يەرلىكلەشتۈرۈلگەن نامىدىن پەرقلىق بولغاندا، تەپسىلات بەتلىرىدە ئەسلى نامىنى كۆرسىتىدۇ';

  @override
  String get showOriginalTitleLibraryDescription =>
      'يەرلىكلەشتۈرۈلگەن نامىدىن پەرقلىق بولغاندا، كۈتۈپخانا مەزمۇنلىرىدا ئەسلى نامىنى كۆرسىتىدۇ';

  @override
  String get originalTitleModeOff => 'تاقاق';

  @override
  String get originalTitleModeReplace => 'ئەسلى نامىنى كۆرسىتىش';

  @override
  String get originalTitleModeSubtitle => 'قوشۇمچە نام سۈپىتىدە كۆرسىتىش';

  @override
  String get originalTitleModeParentheses => 'تىرناق ئىچىدە كۆرسىتىش';

  @override
  String get readerLayoutSingle => 'يەككە بەت';

  @override
  String get readerLayoutTwoPage => 'قوش بەت';

  @override
  String get readerLayoutVertical => 'تىك';

  @override
  String get readerRightToLeft => 'ئوڭدىن سولغا (مانگا)';

  @override
  String get readerLeftToRight => 'سولدىن ئوڭغا';

  @override
  String get readerThumbnails => 'كىچىك سۈرەتلەر';

  @override
  String get readerHighlight => 'ئالاھىدە بەلگىلەش';

  @override
  String get readerHighlightSaved => 'ئالاھىدە بەلگە ساقلاندى';

  @override
  String get readerTextSelected => 'تېكىست تاللاندى';

  @override
  String get readerSearchInDocument => 'ھۆججەتتىن ئىزدەش';

  @override
  String get readerContents => 'مەزمۇنلار';

  @override
  String get readerHighlights => 'گەۋدىلەندۈرۈلگەنلەر';

  @override
  String get readerNoHighlights => 'تېخى گەۋدىلەندۈرۈلگەن مەزمۇن يوق';

  @override
  String get readerSettings => 'ئوقۇش تەڭشەكلىرى';

  @override
  String get readerThemeOriginal => 'ئەسلى';

  @override
  String get readerThemePaper => 'قەغەز';

  @override
  String get readerThemeQuiet => 'تىنچ';

  @override
  String get readerThemeCalm => 'تىنىچ';

  @override
  String get readerThemeNight => 'كېچە';

  @override
  String get readerFontSystem => 'سىستېما';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'مونو';

  @override
  String get readerJustify => 'ئىككى تەرەپتىن تەكشىلەش';

  @override
  String get readerBold => 'قېلىن';

  @override
  String get readerScroll => 'سىيرىش';

  @override
  String get readerInvertColors => 'رەڭلەرنى تەتۈر قىلىش';

  @override
  String get readerMarkRead => 'ئوقۇلدى دەپ بەلگىلەش';

  @override
  String get readerReload => 'قايتا يۈكلەش';

  @override
  String get readerFontBook => 'كىتاب';

  @override
  String get readerLinkFailed => 'بۇ ئۇلانمىنى ئاچقىلى بولمىدى';

  @override
  String get readerFitPage => 'بەتنى سىغدۇرۇش';

  @override
  String get readerFitWidth => 'كەڭلىككە ماسلاشتۇرۇش';

  @override
  String get readerFitHeight => 'ئېگىزلىككە ماسلاشتۇرۇش';

  @override
  String get readerZoom => 'چوڭايتىش';

  @override
  String get readerReadNextIssue => 'كېيىنكى ساننى ئوقۇش';

  @override
  String get readerPdfWrongPassword => 'بۇ پارول بىلەن PDF نى ئاچقىلى بولمىدى';

  @override
  String get shufflePickBadge => 'تاللاپ بېرىڭ';

  @override
  String shufflePickProgress(int current, int total) {
    return '$total سوئالدىن $current-سى';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current / $total';
  }

  @override
  String get shufflePickYourAnswers => 'جاۋابلىرىڭىز';

  @override
  String get shufflePickChange => 'ئۆزگەرتىش';

  @override
  String shufflePickQuestionCaption(int number) {
    return '$number-سوئال';
  }

  @override
  String get shufflePickTypeTitle => 'كىنومۇ ياكى يۈرۈشلۈكمۇ؟';

  @override
  String get shufflePickTypeSub =>
      'بىرىنى تاللاڭ، ياكى ئىككىلىسى بولسىمۇ بولىدۇ.';

  @override
  String get shufflePickMovie => 'كىنو';

  @override
  String get shufflePickShow => 'يۈرۈشلۈك';

  @override
  String get shufflePickEither => 'خالىغان بىرى';

  @override
  String get shufflePickAnythingGoes => 'ھەرقاندىقى بولىدۇ';

  @override
  String get shufflePickMovieOrShow => 'كىنو ياكى يۈرۈشلۈك';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString كىنو',
      one: '1 كىنو',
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
      other: '$countString يۈرۈشلۈك فىلىم',
      one: '1 يۈرۈشلۈك فىلىم',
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
      other: '$countString ئەسەر',
      one: '1 ئەسەر',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'قايسى كۈتۈپخانا؟';

  @override
  String get shufflePickLibrarySubMovies =>
      'پەقەت كىنو بار كۈتۈپخانىلارلا تىزىلدى.';

  @override
  String get shufflePickLibrarySubShows =>
      'پەقەت يۈرۈشلۈك بار كۈتۈپخانىلارلا تىزىلدى.';

  @override
  String get shufflePickLibrarySubBoth =>
      'پەقەت كىنو ياكى يۈرۈشلۈك بار كۈتۈپخانىلارلا تىزىلدى.';

  @override
  String get shufflePickAllLibraries => 'بارلىق كۈتۈپخانىلار';

  @override
  String get shufflePickGenreTitle => 'كۆڭلىڭىزدە بىرەر ژانىر بارمۇ؟';

  @override
  String get shufflePickGenreSub => 'بىرىنى تاللاڭ ياكى چەكلىمەڭ.';

  @override
  String get shufflePickAnyGenre => 'خالىغان ژانىر';

  @override
  String get shufflePickTimeTitle => 'قانچىلىك ۋاقتىڭىز بار؟';

  @override
  String get shufflePickTimeSub =>
      'پەقەت ۋاقتىڭىزغا ماس كېلىدىغان كىنولارنىلا تاللايمىز.';

  @override
  String get shufflePickTimeShort => '90 مىنۇتتىن قىسقا';

  @override
  String get shufflePickTimeShortHint => 'تېز كۆرۈپ بولىدىغان';

  @override
  String get shufflePickTimeNormal => 'تەخمىنەن 2 سائەت';

  @override
  String get shufflePickTimeNormalHint => 'ئادەتتىكى كىنو كېچىسى';

  @override
  String get shufflePickTimeLong => 'ئېپىك كىنو';

  @override
  String get shufflePickTimeLongHint => 'ئۇزۇنلىرىمۇ بولىدۇ';

  @override
  String get shufflePickDoesntMatter => 'پەرقى يوق';

  @override
  String get shufflePickAnyLength => 'خالىغان ئۇزۇنلۇق';

  @override
  String get shufflePickSeenTitle => 'بۇرۇن كۆرۈپ باققانمۇ؟';

  @override
  String get shufflePickSeenSub =>
      'يېڭىلىرىنى تاللاڭ ياكى كونا ياقتۇرغانلىرىڭىزغا قايتىڭ.';

  @override
  String get shufflePickSomethingNew => 'يېڭى مەزمۇن';

  @override
  String get shufflePickSomethingNewHint => 'تېخى كۆرمىگەن';

  @override
  String get shufflePickRewatch => 'قايتا كۆرۈش';

  @override
  String get shufflePickRewatchHint => 'ياقتۇرغان كونا ئەسەر';

  @override
  String get shufflePickSeenOrNot => 'كۆرگەن ياكى كۆرمىگەن';

  @override
  String get shufflePickProgressTitle => 'يېڭى نەرسىمۇ ياكى داۋاملىق كۆرۈشمۇ؟';

  @override
  String get shufflePickProgressSub =>
      'يېڭى يۈرۈشلۈك باشلاڭ ياكى كۆرۈۋاتقىنىڭىزنى داۋاملاشتۇرۇڭ.';

  @override
  String get shufflePickStartNew => 'يېڭىسىنى باشلاش';

  @override
  String get shufflePickStartNewHint => 'تېخى باشلىمىغان يۈرۈشلۈكلەر';

  @override
  String get shufflePickKeepWatching => 'داۋاملىق كۆرۈش';

  @override
  String get shufflePickKeepWatchingHint => 'توختىغان يەردىن داۋاملاشتۇرۇڭ';

  @override
  String get shufflePickNewOrStarted => 'يېڭى ياكى باشلانغان';

  @override
  String get shufflePickSurprise => 'ھەيران قالدۇرۇڭ';

  @override
  String get shufflePickPicked => 'سىز ئۈچۈن تاللاندى';

  @override
  String get shufflePickClosest => 'ئەڭ يېقىن ماس كەلگىنى';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ھەممە جاۋابقا ماس كېلىدىغان ئەسەر تېپىلمىدى، شۇڭا بۇ تاللاشتا $answers جاۋابلىرىڭىز نەزەردىن ساقىت قىلىندى.',
      one:
          'ھەممە جاۋابقا ماس كېلىدىغان ئەسەر تېپىلمىدى، شۇڭا بۇ تاللاشتا $answers جاۋابىڭىز نەزەردىن ساقىت قىلىندى.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'كۆرگەن-كۆرمىگەن';

  @override
  String get shufflePickRelaxProgress => 'يېڭى ياكى باشلانغان';

  @override
  String get shufflePickRelaxTime => 'ۋاقىت';

  @override
  String get shufflePickRelaxGenre => 'ژانىر';

  @override
  String get shufflePickRelaxLibrary => 'كۈتۈپخانا';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ۋە $second';
  }

  @override
  String get shufflePickMoreInfo => 'تېخىمۇ كۆپ ئۇچۇر';

  @override
  String get shufflePickNotThisOne => 'بۇ ئەمەس';

  @override
  String get shufflePickShuffleAgain => 'قايتا ئارىلاشتۇرۇش';

  @override
  String get shufflePickStartOver => 'باشتىن باشلاش';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString ماس نەتىجىدىن $current-تاللاش',
      one: '1 ماس نەتىجىدىن $current-تاللاش',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'يەنە ماس كېلىدىغانلار';

  @override
  String get shufflePickInProgress => 'كۆرۈلۈۋاتىدۇ';

  @override
  String get shufflePickNothing => 'تاللاشقا مەزمۇن يوق';

  @override
  String get shufflePickLoadFailed => 'مۇلازىمېتىردىن يۈكلىگىلى بولمىدى.';

  @override
  String get subtitleSyncTitle => 'ئاۋازغا ماسقەدەملەش';

  @override
  String get subtitleSyncAction => 'ماسقەدەملەش';

  @override
  String get subtitleSyncReset => 'ۋاقىتنى ئەسلىگە قايتۇرۇش';

  @override
  String get subtitleSyncOriginalTiming => 'ئەسلى ۋاقىت';

  @override
  String get subtitleSyncHint =>
      'مۇلازىمېتىر ئاۋازنى تىڭشاپ، ئاستى خەتنى شۇنىڭغا ماسلاشتۇرىدۇ. ئۇزۇن سىنلاردا بۇ بىر نەچچە مىنۇت ۋاقىت ئېلىشى مۇمكىن.';

  @override
  String get subtitleSyncQueued => 'مۇلازىمېتىرنى ساقلاۋاتىدۇ';

  @override
  String get subtitleSyncAnalyzing => 'ئاۋازنى ئاڭلاۋاتىدۇ';

  @override
  String get subtitleSyncMatching => 'ئاستى خەتنى ماسلاشتۇرۇۋاتىدۇ';

  @override
  String get subtitleSyncAlreadySynced =>
      'ئاستى خەت ئاۋاز بىلەن ئەسلىدىنلا ماسلاشقان.';

  @override
  String get subtitleSyncNoMatch =>
      'بۇ ئاستى خەت ئاۋاز بىلەن ماسلاشمىدى. ئۇ بەلكىم باشقا نەشرى ئۈچۈن بولۇشى مۇمكىن.';

  @override
  String get subtitleSyncNoAudio =>
      'مۇلازىمېتىر بۇ سىننىڭ ئاۋازىنى ئوقۇيالمايدۇ.';

  @override
  String get subtitleSyncUnavailable =>
      'مۇلازىمېتىر ھازىر ئاستى خەتنى ماسقەدەملىيەلمەيدۇ. كېيىنرەك قايتا سىناڭ.';

  @override
  String get subtitleSyncChanged =>
      'ماسقەدەملەش جەريانىدا ئاستى خەت ئۆزگىرىپ كەتتى. قايتا سىناڭ.';

  @override
  String get subtitleSyncFailed => 'ئاستى خەتنى ماسقەدەملىگىلى بولمىدى.';

  @override
  String get subtitleSyncResetDone => 'ۋاقىت ئەسلىگە قايتۇرۇلدى.';

  @override
  String get subtitleSyncError =>
      'مۇلازىمېتىرنىڭ ئاستى خەت ماسقەدەملەش مۇلازىمىتىگە ئۇلانغىلى بولمىدى.';

  @override
  String get subtitleSyncForbidden =>
      'بۇ ھېسابات ئاستى خەتنى ماسقەدەملىيەلمەيدۇ.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'ماسقەدەملەندى ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'مۇلازىمېتىر تېخىچە ماسقەدەملەۋاتىدۇ. يېڭى ۋاقىت ئاستى خەت كېيىنكى قېتىم يۈكلەنگەندە كۆرۈنىدۇ.';

  @override
  String get favoriteMoviesRow => 'ياقتۇرغان كىنولار';

  @override
  String get favoriteSeriesRow => 'ياقتۇرغان يۈرۈشلۈكلەر';

  @override
  String get favoriteEpisodesRow => 'ياقتۇرغان قىسىملار';

  @override
  String get favoritePeopleRow => 'ياقتۇرغان شەخسلەر';

  @override
  String get favoriteArtistsRow => 'ياقتۇرغان سەنئەتكارلار';

  @override
  String get favoriteMusicVideosRow => 'ياقتۇرغان مۇزىكا فىلىملىرى';

  @override
  String get favoriteAlbumsRow => 'ياقتۇرغان ئالبوملار';

  @override
  String get favoriteSongsRow => 'ياقتۇرغان ناخشىلار';

  @override
  String get imdbListsTitle => 'IMDb تىزىملىكلىرى';

  @override
  String get imdbListsSubtitle => 'IMDb تىزىملىك قۇرلىرىنى تەرتىپلەڭ.';

  @override
  String get tmdbListsTitle => 'TMDB تىزىملىكلىرى';

  @override
  String get tmdbListsSubtitle => 'TMDB تىزىملىك قۇرلىرىنى تەرتىپلەڭ.';

  @override
  String get tmdbListsNeedsKey =>
      'بۇ ئىقتىدارنى ئىشلىتىش ئۈچۈن Moonbase تەڭشەكلىرىدە TMDB API ئاچقۇچىنى سەپلەش كېرەك.';

  @override
  String get seerrRowsTitle => 'Seerr قۇرلىرى';

  @override
  String get seerrRowsSubtitle => 'Seerr بايقاش قۇرلىرىنى تەڭشەش.';

  @override
  String get customRowsTitle => 'خاس قۇرلار';

  @override
  String get customRowsSubtitle =>
      'ئىلغار: ھەر خىل مەنبەلەردىن خاسلاشتۇرۇلغان باش بەت قۇرلىرىنى سەپلەڭ.';

  @override
  String get mediaTypeBadgesTitle => 'مېدىيا تۈرى بەلگىلىرى';

  @override
  String get mediaTypeBadgesSubtitle =>
      'سىرتقى باش بەت قۇرىدىكى كارتىلاردا كىنو / يۈرۈشلۈك بەلگىلىرىنى كۆرسىتىدۇ';

  @override
  String get refreshCustomRowsTitle => 'خاس قۇرلارنى يېڭىلاش';

  @override
  String get refreshCustomRowsSubtitle =>
      'خاس قۇر كەشلىرىنى مەجبۇرىي ھالدا تولۇق يېڭىلاڭ.';

  @override
  String get refreshCustomRowsProgressTitle => 'خاس قۇرلار يېڭىلىنىۋاتىدۇ';

  @override
  String get refreshCustomRowsProgressBody =>
      'خاس قۇرلىرىڭىز قايتا يۈكلىنىپ، كەشلىرى يېڭىلىنىۋاتىدۇ...';

  @override
  String get refreshCustomRowsDone => 'خاس قۇرلىرىڭىز يېڭىلاندى.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'خاس قۇرلارنى يېڭىلاش مەغلۇب بولدى: $detail';
  }

  @override
  String get rewatchRowTitle => 'قايتا كۆرۈش';

  @override
  String get displayRewatchRow => 'قايتا كۆرۈش قۇرىنى كۆرسىتىش';

  @override
  String get displayRewatchRowSubtitle =>
      'باش بەت بۆلەكلىرىدە قايتا كۆرۈش قۇرىنى كۆرسىتىدۇ.';

  @override
  String get rewatchSortDescription =>
      'تاماملانغان تۈرلەرنى تەرتىپلەش ئۇسۇلىنى تاللاش';

  @override
  String get rewatchSortRecentlyWatched => 'يېقىندا كۆرۈلگەن';

  @override
  String get rewatchSortRandom => 'ئىختىيارىي';

  @override
  String get rewatchIncludeMovies => 'كىنولارنى ئۆز ئىچىگە ئېلىش';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'قايتا كۆرۈش قۇرىدا كۆرۈلگەن كىنولارنى كۆرسىتىش';

  @override
  String get rewatchIncludeShows => 'يۈرۈشلۈكلەرنى ئۆز ئىچىگە ئېلىش';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'قايتا كۆرۈش قۇرىدا كۆرۈلگەن يۈرۈشلۈكلەرنى كۆرسىتىش';

  @override
  String get rewatchIncludeCollections => 'توپلاملارنى ئۆز ئىچىگە ئېلىش';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'قايتا كۆرۈش قۇرىدا كۆرۈلگەن توپلاملارنى كۆرسىتىش';

  @override
  String get homeRowKindCollections => 'توپلاملار قۇرى';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server دىكى توپلاملار قۇرى';
  }

  @override
  String get homeRowKindGenres => 'ژانىرلار قاتارى';

  @override
  String get homeRowKindPlaylists => 'قويۇش تىزىملىكلىرى قۇرى';

  @override
  String get homeRowKindAudio => 'ئاۋاز قۇرى';

  @override
  String get stillWatchingPromptDescription =>
      'ئۇدا X قىسىم كۆرگەندىن كېيىن، داۋاملىق كۆرۈشنى ئەسكەرتىدۇ.';

  @override
  String get audioRedetectTitle => 'قايتا بايقاپ، تەۋسىيەنى قوللىنىش';

  @override
  String get audioRedetectSubtitle =>
      'ئاۋاز بايقاشنى قايتا ئىجرا قىلىپ، تەڭشەكلەرنى تەۋسىيە قىلىنغان ھالىتىگە قايتۇرۇڭ.';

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
