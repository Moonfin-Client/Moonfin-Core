// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'ফিলার';

  @override
  String get animeMarkerMixed => 'মিশ্র';

  @override
  String get animeMarkerAnimeCanon => 'অ্যানিমে ক্যানন';

  @override
  String get animeMarkerMangaCanon => 'মাঙ্গা ক্যানন';

  @override
  String get animeMarkerSubbed => 'সাবড';

  @override
  String get animeMarkerDubbed => 'ডাবড';

  @override
  String get animeMarkerSubbedAndDubbed => 'সাবড/ডাবড';

  @override
  String get animeMarkerSubbedShort => 'সাব';

  @override
  String get animeMarkerDubbedShort => 'ডাব';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'সাব/ডাব';

  @override
  String get animeMarkerPending => 'মুলতুবি';

  @override
  String get animeMarkerRecap => 'রিক্যাপ';

  @override
  String get interfaceLanguage => 'ইন্টারফেসের ভাষা';

  @override
  String get systemLanguageDefault => 'সিস্টেম ডিফল্ট';

  @override
  String get signIn => 'সাইন ইন করুন';

  @override
  String get signingIn => 'সাইন ইন হচ্ছে..।';

  @override
  String get empty => 'খালি';

  @override
  String connectingToServer(String serverName) {
    return '$serverName এর সাথে সংযুক্ত হচ্ছে';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get username => 'ব্যবহারকারীর নাম';

  @override
  String get email => 'ইমেইল';

  @override
  String get quickConnectInstruction =>
      'আপনার সার্ভারের ওয়েব ড্যাশবোর্ডে এই কোডটি লিখুন:';

  @override
  String get quickConnectScanHint =>
      'অথবা আপনার সার্ভারে সাইন ইন করা ফোন দিয়ে এটি স্ক্যান করুন';

  @override
  String get quickConnectTapOrScanHint =>
      'আপনার ব্রাউজারে অনুমোদন করতে ট্যাপ করুন, অথবা অন্য ডিভাইস দিয়ে এটি স্ক্যান করুন';

  @override
  String get timesUpTitle => 'সময় শেষ';

  @override
  String get timesUpMessage => 'এই অ্যাকাউন্টটি এখন উপলব্ধ নেই।';

  @override
  String timesUpMessageNamed(String name) {
    return '$name-এর অ্যাকাউন্টটি এই মুহূর্তে ব্যবহারযোগ্য নয়।';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes মিনিটে আবার চালু হবে',
      one: '$minutes মিনিটে আবার চালু হবে',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'আজ $time থেকে আপনি এটি আবার ব্যবহার করতে পারবেন।';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'আগামীকাল $time থেকে আপনি এটি আবার ব্যবহার করতে পারবেন।';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return '$day $time থেকে আপনি এটি আবার ব্যবহার করতে পারবেন।';
  }

  @override
  String get waitingForAuthorization => 'অনুমোদনের জন্য অপেক্ষা করা হচ্ছে...';

  @override
  String get back => 'ফিরে যান';

  @override
  String get serverUnavailable => 'সার্ভার অনুপলব্ধ';

  @override
  String get loginFailed => 'লগইন ব্যর্থ হয়েছে';

  @override
  String get loginForbidden =>
      'এই অ্যাকাউন্ট দিয়ে এখন সাইন ইন করা যাচ্ছে না। এটি অনুমোদিত সময়ের বাইরে, লক করা বা নিষ্ক্রিয় থাকতে পারে। পরে আবার চেষ্টা করুন অথবা অ্যাডমিনিস্ট্রেটরের সাথে যোগাযোগ করুন।';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect অনুপলব্ধ: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect অনুপলব্ধ ($status): $detail';
  }

  @override
  String get whosWatching => 'কে দেখছে?';

  @override
  String get signedInOnThisDevice => 'এই ডিভাইসে সাইন ইন করা আছে';

  @override
  String get pinRequired => 'PIN প্রয়োজন';

  @override
  String get passwordRequired => 'পাসওয়ার্ড প্রয়োজন';

  @override
  String continueAsUser(String name) {
    return '$name হিসেবে চালিয়ে যান';
  }

  @override
  String switchToUser(String name) {
    return '$name-এ সুইচ করুন';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server-এ $user হিসেবে সাইন ইন করা আছে';
  }

  @override
  String get accountActive => 'সক্রিয়';

  @override
  String get profilePictureChange => 'ছবি পরিবর্তন করুন';

  @override
  String get profilePictureRemove => 'ছবি সরিয়ে দিন';

  @override
  String get profilePictureEditHint => 'প্রোফাইলের ছবি পরিবর্তন করুন';

  @override
  String profilePictureUnsupported(String server) {
    return 'এই ছবিটি $server-এ প্রোফাইলের ছবি হিসেবে ব্যবহার করা যাবে না';
  }

  @override
  String get profilePictureFailed => 'প্রোফাইল ছবি আপডেট করা যায়নি';

  @override
  String get avatarPickerTitle => 'অ্যাভাটার বেছে নিন';

  @override
  String get avatarPickerSubtitle =>
      'এটি এই সার্ভারে আপনার প্রোফাইলের ছবি হবে।';

  @override
  String get avatarPickerPeople => 'মানুষ';

  @override
  String get avatarPickerAnimals => 'প্রাণী';

  @override
  String get avatarPickerUse => 'এই অ্যাভাটার ব্যবহার করুন';

  @override
  String get avatarPickerUpdated => 'প্রোফাইল ছবি আপডেট করা হয়েছে';

  @override
  String get avatarPickerUploadPhoto => 'ছবি আপলোড করুন';

  @override
  String get avatarPickerNow => 'এখন';

  @override
  String get avatarPickerNew => 'নতুন';

  @override
  String get avatarPickerYourPicture => 'আপনার বর্তমান ছবি';

  @override
  String get avatarPickerKeepCurrent => 'বর্তমান ছবিই রাখুন';

  @override
  String get addUser => 'ব্যবহারকারী যোগ করুন';

  @override
  String get selectServer => 'সার্ভার নির্বাচন করুন';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin সংস্করণ $version';
  }

  @override
  String get savedServers => 'সংরক্ষিত সার্ভার';

  @override
  String get discoveredServers => 'আবিষ্কৃত সার্ভার';

  @override
  String get noneFound => 'একটিও পাওয়া যায়নি';

  @override
  String get unableToConnectToServer => 'সার্ভারের সাথে সংযোগ করতে অক্ষম৷';

  @override
  String get addServer => 'সার্ভার যোগ করুন';

  @override
  String get embyConnect => 'Emby সংযোগ করুন';

  @override
  String get removeServer => 'সার্ভার সরান';

  @override
  String removeServerConfirmation(String serverName) {
    return 'আপনার সার্ভার থেকে \"$serverName\" সরাতে চান?';
  }

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get remove => 'সরান';

  @override
  String get connectToServer => 'সার্ভারের সাথে সংযোগ করুন';

  @override
  String get serverAddress => 'সার্ভার ঠিকানা';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'সংযোগ করুন';

  @override
  String get secureStorageUnavailable => 'নিরাপদ সঞ্চয়স্থান অনুপলব্ধ৷';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin আপনার সিস্টেম কীরিং অ্যাক্সেস করতে পারেনি। লগইন চালিয়ে যেতে পারে, কিন্তু কীরিং আনলক না হওয়া পর্যন্ত নিরাপদ টোকেন স্টোরেজ অনুপলব্ধ হতে পারে।';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get settingsAppearanceTheme => 'অ্যাপ থিম';

  @override
  String get detailScreenStyle => 'বিস্তারিত স্ক্রিনের স্টাইল';

  @override
  String get detailScreenStyleSubtitle =>
      'ক্লাসিক হলো Moonfin-এর মূল কেন্দ্রীভূত লেআউট। মডার্ন হলো একটি রেসপনসিভ সিনেম্যাটিক লেআউট।';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName-এর লেআউট চালু থাকাকালীন মিউজিক, বই এবং প্লেলিস্টের জন্য ব্যবহৃত হয়';
  }

  @override
  String get detailScreenStyleMoonfin => 'ক্লাসিক';

  @override
  String get detailScreenStyleModern => 'মডার্ন';

  @override
  String get detailScreenStyleSpotlight => 'স্পটলাইট';

  @override
  String get spotlightMoreActions => 'আরও অ্যাকশন';

  @override
  String get spotlightCastCrewStudios => 'অভিনয়শিল্পী, কুশলী এবং স্টুডিও';

  @override
  String get spotlightChaptersExtras => 'অধ্যায় এবং এক্সট্রা';

  @override
  String get spotlightFileDetails => 'ফাইলের বিবরণ';

  @override
  String get spotlightSimilarRecommendations => 'অনুরূপ এবং সুপারিশ';

  @override
  String get spotlightSeasonsEpisodes => 'সিজন ও পর্ব';

  @override
  String get spotlightMoreEpisodes => 'আরও পর্ব';

  @override
  String get spotlightFilmography => 'ফিল্মোগ্রাফি';

  @override
  String get spotlightCollectionsCard => 'সংগ্রহ';

  @override
  String get spotlightPlaylistOrder => 'প্লেলিস্টের ক্রম';

  @override
  String get spotlightMoviesAndShows => 'মুভি ও শো';

  @override
  String get spotlightSimilarSeerr => 'অনুরূপ (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'সুপারিশ (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countজন ব্যক্তি',
      one: '$countজন ব্যক্তি',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি তথ্য',
      one: '$countটি তথ্য',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ট্যাগ',
      one: '$countটি ট্যাগ',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি স্টুডিও',
      one: '$countটি স্টুডিও',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অধ্যায়',
      one: '$countটি অধ্যায়',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি এক্সট্রা',
      one: '$countটি এক্সট্রা',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সিজন',
      one: '$countটি সিজন',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পর্ব',
      one: '$countটি পর্ব',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি মুভি',
      one: '$countটি মুভি',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সিরিজ',
      one: '$countটি সিরিজ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ট্র্যাক',
      one: '$countটি ট্র্যাক',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যালবাম',
      one: '$countটি অ্যালবাম',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সংগ্রহ',
      one: '$countটি সংগ্রহ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি টাইটেল',
      one: '$countটি টাইটেল',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'মিনিমালিস্ট';

  @override
  String get detailScreenStyleStage => 'স্টেজ';

  @override
  String get detailScreenStylePremiere => 'প্রিমিয়ার';

  @override
  String get detailScreenStyleQuickLook => 'একনজরে';

  @override
  String get detailScreenStyleFrost => 'ফ্রস্ট';

  @override
  String get detailScreenStyleMarquee => 'মার্কি';

  @override
  String get quickLookOpenFullPage => 'সম্পূর্ণ পেজ খুলুন';

  @override
  String get quickLookBackToClose => 'বন্ধ করতে Back চাপুন';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total-এর মধ্যে $played';
  }

  @override
  String get expandedTabs => 'বিস্তৃত ট্যাব';

  @override
  String get expandedTabsSubtitle =>
      'ট্যাব ব্রাউজ করার সময় স্বয়ংক্রিয়ভাবে ট্যাবের বিষয়বস্তু দেখান। প্রতিটি ট্যাব নিজে খুলতে ও বন্ধ করতে চাইলে বন্ধ রাখুন।';

  @override
  String get showTechnicalDetails => 'টেকনিক্যাল বিবরণ দেখাবেন?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'ব্যানার সারাংশে কোডেক, রেজোলিউশন এবং স্ট্রিমের তথ্য দেখান';

  @override
  String get detailShowFullDate => 'সম্পূর্ণ তারিখ দেখান';

  @override
  String get detailShowFullDateSubtitle =>
      'বিস্তারিত পেজে শুধু সালের বদলে সম্পূর্ণ মুক্তি বা প্রচারের তারিখ দেখান';

  @override
  String get recommendationSystem => 'সুপারিশ সিস্টেম';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends-এর লোকাল-লাইব্রেরি অ্যালগরিদম অথবা অনলাইন TMDb-এর সাদৃশ্য মেট্রিক ব্যবহার করুন। দ্রষ্টব্য: অনলাইন সুপারিশের জন্য Seerr ইন্টিগ্রেশন প্রয়োজন।';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'সার্ভারের সুপারিশ';

  @override
  String get recommendationSystemTmdb => 'TMDb সাদৃশ্য';

  @override
  String get recommendationSystemHybrid => 'হাইব্রিড';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'প্যারেন্টাল রেটিং সীমা প্রয়োগ করবেন?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'লক্ষ্য মিডিয়ার প্যারেন্টাল রেটিং অনুযায়ী Moonfin Recommends-এর সাজেশন সীমিত করুন';

  @override
  String get interfaceStyle => 'ইন্টারফেস স্টাইল';

  @override
  String get interfaceStyleSubtitle =>
      'স্বয়ংক্রিয় আপনার ডিভাইসের সাথে মিলিয়ে নেয়। নির্দিষ্ট চেহারা বেছে নিতে Apple বা Material নির্বাচন করুন।';

  @override
  String get appIcon => 'অ্যাপ আইকন';

  @override
  String get appIconClassic => 'ক্লাসিক';

  @override
  String get appIconDeepSea => 'গভীর সাগর';

  @override
  String get appIconPearl => 'মুক্তা';

  @override
  String get appIconAurora => 'অরোরা';

  @override
  String get appIconDusk => 'গোধূলি';

  @override
  String get appIconEmber => 'অঙ্গার';

  @override
  String get appIconLagoon => 'লেগুন';

  @override
  String get appIconGilded => 'সোনালি';

  @override
  String get appIconNeon => 'নিয়ন';

  @override
  String get appIconGraphite => 'গ্রাফাইট';

  @override
  String get appIconBlossom => 'মুকুল';

  @override
  String get appIconStarlight => 'তারার আলো';

  @override
  String get appIconAndroidCloses =>
      'আইকন পরিবর্তন করতে Moonfin বন্ধ হয়ে যাবে। নতুন আইকন থেকে এটি আবার খুলুন।';

  @override
  String get interfaceStyleAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'ইন্টারফেস লেআউট';

  @override
  String get interfaceLayoutSubtitle =>
      'এই ডিভাইসটি ভুলভাবে শনাক্ত হলে লেআউটটি নিজে পরিবর্তন করুন। পরিবর্তন কার্যকর করতে Moonfin রিস্টার্ট করুন।';

  @override
  String get interfaceLayoutAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get interfaceLayoutTv => 'টিভি';

  @override
  String get interfaceLayoutDesktop => 'ডেস্কটপ';

  @override
  String get interfaceLayoutPhone => 'ফোন';

  @override
  String get glassQuality => 'Glass কোয়ালিটি';

  @override
  String get oledMode => 'OLED মোড';

  @override
  String get oledModeSubtitle =>
      'কালো রং আরও গভীর করে এবং আর্টওয়ার্ক সমৃদ্ধ করে। OLED ডিসপ্লের জন্য সেরা।';

  @override
  String get oledModeSubtle => 'মৃদু';

  @override
  String get oledModeVivid => 'প্রাণবন্ত';

  @override
  String get glassQualitySubtitle =>
      'অটো এই ডিভাইসের জন্য সেরা glass ইফেক্ট বেছে নেয়। ফুল আসল ব্লার ব্যবহার করে; রিডিউসড হালকা glass ব্যবহার করে যা GPU শক্তি বাঁচায়।';

  @override
  String get glassQualityAuto => 'অটো';

  @override
  String get glassQualityFull => 'ফুল';

  @override
  String get glassQualityReduced => 'রিডিউসড';

  @override
  String get performanceMode => 'পারফরম্যান্স';

  @override
  String get performanceModeSubtitle =>
      'স্বয়ংক্রিয় মোড এই ডিভাইসটি যাচাই করে কম মেমোরির ডিভাইসে ব্যবহার সীমিত রাখে, ফলে মেমোরিতে কম ছবি থাকে এবং ট্রেলারগুলো স্থির ছবি হিসেবে দেখায়। পরবর্তী বার চালু করলে এটি পুরোপুরি কার্যকর হবে।';

  @override
  String get performanceModeAuto => 'অটো';

  @override
  String get performanceModeStandard => 'স্ট্যান্ডার্ড';

  @override
  String get performanceModeReduced => 'রিডিউসড';

  @override
  String get rendererMode => 'রেন্ডারার';

  @override
  String get rendererModeSubtitle =>
      'যেসব ডিভাইসের গ্রাফিক্সে Impeller মসৃণভাবে চলে সেখানে স্বয়ংক্রিয়ভাবে Impeller এবং বাকি সব জায়গায় Skia ব্যবহৃত হয়। অ্যানিমেশন বা ভিডিও ঠিকমতো না দেখালে Skia বেছে নিন। পরবর্তী বার চালু করলে এটি কার্যকর হবে।';

  @override
  String get rendererModeAuto => 'অটো';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'এই ডিভাইসের জন্য পারফরম্যান্স সীমিত হিসেবে সেট করা থাকায় বন্ধ আছে';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'অ্যাপ রিস্টার্ট না করে Moonfin এবং Neon Pulse এর মধ্যে পাল্টান';

  @override
  String get customThemeTitle => 'কাস্টম থিম';

  @override
  String get customThemeSubtitle =>
      'কাস্টম থিম Moonfin জুড়ে ভিজ্যুয়াল উপাদান বদলে দেয়। আপনার পছন্দ অনুযায়ী একটি বেছে নিন।';

  @override
  String get keyboardStyle => 'কিবোর্ড স্টাইল';

  @override
  String get keyboardStyleDescription =>
      'নেটিভ আপনার টিভির নিজস্ব কিবোর্ড ব্যবহার করে। ক্লাসিক হলো মূল Moonfin কিবোর্ড। গ্লাস হলো বড় কি-সহ ফ্রস্টেড প্যানেল। ডকড স্ক্রিনের নিচের অংশ জুড়ে থাকে এবং আপনি যা টাইপ করেন তা কি-গুলোর উপরে দেখায়।';

  @override
  String get keyboardStyleNative => 'নেটিভ';

  @override
  String get keyboardStyleClassic => 'ক্লাসিক';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'ডক করা';

  @override
  String get keyboardSpace => 'স্পেস';

  @override
  String get keyboardHoldForAccents => 'অ্যাকসেন্টের জন্য চেপে ধরুন';

  @override
  String get keyboardClose => 'বন্ধ করুন';

  @override
  String get controller => 'কন্ট্রোলার';

  @override
  String get gamepadNavigation => 'গেমপ্যাড নেভিগেশন';

  @override
  String get gamepadNavigationDescription =>
      'সংযুক্ত গেম কন্ট্রোলার দিয়ে ফোকাস সরাতে এবং আইটেম নির্বাচন করতে দিন';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'বর্তমান Moonfin দেখুন আপনারা সবাই প্রেমে পড়েছেন';

  @override
  String get themeNeonPulse => 'নিয়ন পালস';

  @override
  String get themeNeonPulseSubtitle =>
      'ম্যাজেন্টা গ্লো, সায়ান টেক্সট এবং শক্তিশালী ক্রোম কনট্রাস্ট সহ সিনথওয়েভ স্টাইলিং';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'ভাসমান গ্রেডিয়েন্ট ব্যাকড্রপ, ফ্রস্টেড সারফেস এবং Apple-নীল অ্যাকসেন্ট সহ liquid-glass স্টাইলিং';

  @override
  String get theme8BitHero => '৮-বিট হিরো';

  @override
  String get theme8BitHeroSubtitle =>
      'মোটা প্যালেট, ব্লকি বর্ডার, কড়া ড্রপ-শ্যাডো এবং পিক্সেল ফন্ট সহ রেট্রো পিক্সেল-আর্ট স্টাইলিং';

  @override
  String get embyConnectSignInSubtitle =>
      'আপনার Emby কানেক্ট অ্যাকাউন্ট দিয়ে সাইন ইন করুন';

  @override
  String get emailOrUsername => 'ইমেল বা ব্যবহারকারীর নাম';

  @override
  String get selectAServer => 'একটি সার্ভার নির্বাচন করুন';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get noLinkedServers =>
      'এই Emby সংযোগ অ্যাকাউন্টের সাথে কোন সার্ভার লিঙ্ক করা নেই';

  @override
  String get invalidEmbyConnectCredentials => 'অবৈধ Emby সংযোগ শংসাপত্র';

  @override
  String get invalidEmbyConnectLogin =>
      'অবৈধ Emby ব্যবহারকারীর নাম বা পাসওয়ার্ড সংযুক্ত করুন';

  @override
  String get embyConnectExchangeNotSupported =>
      'সার্ভার Emby সংযোগ বিনিময় সমর্থন করে না';

  @override
  String get embyConnectNetworkError =>
      'Emby সংযোগ বা নির্বাচিত সার্ভারের সাথে যোগাযোগ করার সময় নেটওয়ার্ক ত্রুটি';

  @override
  String get signInWithPlex => 'Plex দিয়ে সাইন ইন করুন';

  @override
  String get plexLinkInstructions =>
      'যেকোনো ডিভাইস থেকে plex.tv/link খুলে এই কোডটি দিন';

  @override
  String get plexOpenLink => 'plex.tv/link খুলুন';

  @override
  String get plexWaitingForApproval =>
      'কোডটি অনুমোদনের জন্য আপনার অপেক্ষায়..।';

  @override
  String get plexSignInWithPassword => 'পাসওয়ার্ড দিয়ে সাইন ইন করুন';

  @override
  String get plexVerificationCode => 'যাচাইকরণ কোড';

  @override
  String get plexNoServers => 'এই অ্যাকাউন্টে কোনো Plex সার্ভার পাওয়া যায়নি';

  @override
  String get loadingLinkedServers => 'লিঙ্ক করা সার্ভার লোড হচ্ছে...';

  @override
  String get connectingToServerEllipsis => 'সার্ভারে সংযুক্ত হচ্ছে...';

  @override
  String get noReachableAddress => 'কোন পৌঁছানো ঠিকানা প্রদান করা হয়েছে';

  @override
  String get invalidServerExchangeResponse =>
      'সার্ভার এক্সচেঞ্জ এন্ডপয়েন্ট থেকে অবৈধ প্রতিক্রিয়া';

  @override
  String unableToConnectTo(String target) {
    return '$target এর সাথে সংযোগ করতে অক্ষম';
  }

  @override
  String get exitApp => 'প্রস্থান করুন Moonfin?';

  @override
  String get exitAppConfirmation => 'আপনি কি নিশ্চিত আপনি প্রস্থান করতে চান?';

  @override
  String get exit => 'প্রস্থান করুন';

  @override
  String get gameMenu => 'মেনু';

  @override
  String get gamePaused => 'পজ করা হয়েছে';

  @override
  String get gameSaveState => 'স্টেট সংরক্ষণ করুন';

  @override
  String get games => 'গেম';

  @override
  String get gameLoadState => 'স্টেট লোড করুন';

  @override
  String get gameFastForward => 'ফাস্ট-ফরওয়ার্ড';

  @override
  String get gameOrientation => 'গেমের ওরিয়েন্টেশন';

  @override
  String get gameOrientationSubtitle => 'গেম খেলার সময় স্ক্রিনের ওরিয়েন্টেশন';

  @override
  String get landscape => 'ল্যান্ডস্কেপ';

  @override
  String get portrait => 'পোর্ট্রেট';

  @override
  String get gameEmulatorSettings => 'এমুলেটর সেটিংস';

  @override
  String get gameNoCoreOptions => 'এই কোরে পরিবর্তনযোগ্য কোনো অপশন নেই।';

  @override
  String get gameHoldToOpenMenu => 'মেনু খুলতে চেপে ধরে রাখুন';

  @override
  String get gameKeepPlaying => 'খেলা চালিয়ে যান';

  @override
  String get gameSaveAndExit => 'সংরক্ষণ করে বের হন';

  @override
  String get gameExitGame => 'গেম থেকে বের হন';

  @override
  String get gameSavingBeforeExit => 'সংরক্ষণ হচ্ছে…';

  @override
  String get gameSaveFailedStillPlaying =>
      'অবস্থা সংরক্ষণ করা যায়নি। এখনো খেলা চলছে।';

  @override
  String get gamePlaybackUnsupported => 'এই ডিভাইসে এখনও গেম খেলা সমর্থিত নয়।';

  @override
  String get noHomeRowsLoaded => 'কোন হোম সারি লোড করা যাবে না';

  @override
  String get noHomeRowsHint =>
      'সক্রিয় হোম বিভাগগুলিকে রিফ্রেশ বা হ্রাস করার চেষ্টা করুন।';

  @override
  String get retryHomeRows => 'হোম সারি পুনরায় চেষ্টা করুন';

  @override
  String get guide => 'গাইড';

  @override
  String get recordings => 'রেকর্ডিং';

  @override
  String get schedule => 'সময়সূচী';

  @override
  String get series => 'সিরিজ';

  @override
  String get noItemsFound => 'কোন আইটেম পাওয়া যায়নি';

  @override
  String get home => 'হোম';

  @override
  String get browseAll => 'সব ব্রাউজ করুন';

  @override
  String get genres => 'জেনারস';

  @override
  String get collectionPlaceholder => 'সংগ্রহ আইটেম এখানে প্রদর্শিত হবে';

  @override
  String get browseByLetter => 'চিঠি দ্বারা ব্রাউজ করুন';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'বর্ণানুক্রমিক ব্রাউজ এখানে প্রদর্শিত হবে';

  @override
  String get suggestions => 'পরামর্শ';

  @override
  String get suggestionsPlaceholder => 'প্রস্তাবিত আইটেম এখানে প্রদর্শিত হবে';

  @override
  String get failedToLoadLibraries => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get noLibrariesFound => 'কোনো লাইব্রেরি পাওয়া যায়নি';

  @override
  String get library => 'লাইব্রেরি';

  @override
  String get displaySettings => 'প্রদর্শন সেটিংস';

  @override
  String get allGenres => 'সমস্ত জেনার';

  @override
  String get noGenresFound => 'কোন শৈলী পাওয়া যায়নি';

  @override
  String failedToLoadFolderError(String error) {
    return 'ফোল্ডার লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get thisFolderIsEmpty => 'এই ফোল্ডারটি খালি';

  @override
  String itemCountLabel(int count) {
    return '$count আইটেম';
  }

  @override
  String get failedToLoadFavorites => 'প্রিয় লোড করতে ব্যর্থ হয়েছে';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get noFavoritesYet => 'এখনও কোন প্রিয়';

  @override
  String get favorites => 'প্রিয়';

  @override
  String totalCountItems(int count) {
    return '$count আইটেম';
  }

  @override
  String get continuing => 'অব্যাহত';

  @override
  String get ended => 'শেষ হয়েছে';

  @override
  String get seriesStatusUnreleased => 'মুক্তি পায়নি';

  @override
  String get sortAndFilter => 'বাছাই এবং ফিল্টার';

  @override
  String get type => 'টাইপ';

  @override
  String get sortBy => 'অনুসারে সাজান';

  @override
  String get display => 'প্রদর্শন';

  @override
  String get imageType => 'ছবির ধরন';

  @override
  String get posterSize => 'পোস্টার সাইজ';

  @override
  String get small => 'ছোট';

  @override
  String get medium => 'মাঝারি';

  @override
  String get large => 'বড়';

  @override
  String get extraLarge => 'অতিরিক্ত বড়';

  @override
  String get uiScaleGrandparents => 'দাদা-দাদি';

  @override
  String get uiScaleGreatGrandparents => 'পরদাদা-পরদাদি';

  @override
  String get scrollDirection => 'স্ক্রল করার দিক';

  @override
  String get scrollDirectionVertical => 'উল্লম্ব';

  @override
  String get scrollDirectionHorizontal => 'অনুভূমিক';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ধরন';
  }

  @override
  String get views => 'ভিউ';

  @override
  String get albums => 'অ্যালবাম';

  @override
  String get albumArtists => 'অ্যালবাম শিল্পী';

  @override
  String get artists => 'শিল্পী';

  @override
  String get bookmarks => 'বুকমার্ক';

  @override
  String get noSavedBookmarks =>
      'এই শিরোনামের জন্য এখনও কোনও সংরক্ষিত বুকমার্ক নেই৷';

  @override
  String get openBook => 'বই খুলুন';

  @override
  String get chapter => 'অধ্যায়';

  @override
  String get page => 'পাতা';

  @override
  String get bookmark => 'বুকমার্ক';

  @override
  String get justNow => 'এইমাত্র';

  @override
  String minutesAgo(int count) {
    return '$count মিঃ আগে';
  }

  @override
  String hoursAgo(int count) {
    return '$count ঘন্টা আগে';
  }

  @override
  String daysAgo(int count) {
    return '$count দিন আগে';
  }

  @override
  String get discoverySubjects => 'আবিষ্কার বিষয়';

  @override
  String get apply => 'প্রয়োগ করুন';

  @override
  String get openLink => 'লিঙ্ক খুলুন';

  @override
  String get scanWithYourPhone => 'আপনার ফোন দিয়ে স্ক্যান করুন';

  @override
  String get audiobookGenres => 'অডিওবুক জেনারস';

  @override
  String get scrollLeft => 'বাম দিকে স্ক্রোল করুন';

  @override
  String get scrollRight => 'ডানদিকে স্ক্রোল করুন';

  @override
  String get scrollToTop => 'উপরে স্ক্রোল করুন';

  @override
  String get couldNotLoadGenre => 'এই ধারাটি এখনই লোড করা যায়নি।';

  @override
  String get continueReading => 'পড়া চালিয়ে যান';

  @override
  String get savedHighlights => 'সংরক্ষিত হাইলাইট';

  @override
  String get continueListening => 'শোনা চালিয়ে যান';

  @override
  String get listen => 'শুনুন';

  @override
  String get resume => 'পুনরায় শুরু করুন';

  @override
  String get failedToLoadLibrary => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get popularNow => 'এখন জনপ্রিয়';

  @override
  String get savedForLater => 'পরে জন্য সংরক্ষিত';

  @override
  String get topListens => 'টপ লিসেনস';

  @override
  String get unreadDiscoveries => 'অপঠিত আবিষ্কার';

  @override
  String get pickUpAgain => 'আবার পিক আপ';

  @override
  String get bookHighlightsDescription =>
      'হাইলাইট, পছন্দ, বা পড়ার অগ্রগতি সহ আপনার বই।';

  @override
  String get handPickedFromLibrary => 'আপনার লাইব্রেরি থেকে হাতে বাছাই করা.';

  @override
  String get handPickedFromListeningQueue =>
      'আপনার শ্রবণ সারি থেকে হাতে-বাছাই করা.';

  @override
  String get booksWithHighlights => 'হাইলাইট, পছন্দ, বা পড়ার অগ্রগতি সহ বই।';

  @override
  String get jumpBackNarration =>
      'আপনার জায়গার জন্য শিকার না করে বর্ণনায় ফিরে যান।';

  @override
  String get unreadBooksReady => 'অপঠিত বই পরবর্তী শান্ত ঘন্টার জন্য প্রস্তুত.';

  @override
  String get quickAccessFavorites =>
      'আপনি যে বইগুলিতে ফিরে আসছেন সেগুলিতে দ্রুত অ্যাক্সেস।';

  @override
  String get searchAudiobooks => 'অডিওবুক অনুসন্ধান করুন';

  @override
  String get searchYourLibrary => 'আপনার লাইব্রেরি অনুসন্ধান করুন';

  @override
  String get pickUpStory => 'আপনি যেখানে ছেড়েছিলেন সেই গল্পটি তুলে ধরুন';

  @override
  String get savedPlacesChapters => 'আপনার সংরক্ষিত স্থান এবং অসমাপ্ত অধ্যায়';

  @override
  String authorsCount(int count) {
    return '$count লেখক';
  }

  @override
  String genresCount(int count) {
    return '$count জেনার';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% সম্পন্ন হয়েছে';
  }

  @override
  String get readyWhenYouAre => 'আপনি যখন প্রস্তুত';

  @override
  String get details => 'বিস্তারিত';

  @override
  String get listeningRoom => 'শোনার ঘর';

  @override
  String get bookmarksAndProgress => 'বুকমার্ক এবং অগ্রগতি';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count শিরোনাম পড়া-প্রথম ব্রাউজিংয়ের জন্য সাজানো হয়েছে।';
  }

  @override
  String get titles => 'শিরোনাম';

  @override
  String get allTitles => 'সব শিরোনাম';

  @override
  String get authors => 'লেখক';

  @override
  String get browseByAuthor => 'লেখক দ্বারা ব্রাউজ করুন';

  @override
  String get browseByGenre => 'জেনার দ্বারা ব্রাউজ করুন';

  @override
  String get discover => 'আবিষ্কার করুন';

  @override
  String get noBookmarkedItems => 'এখনও কোন বুকমার্ক করা আইটেম';

  @override
  String get nothingMatchesSection =>
      'এই বিভাগে এখনও কিছু মেলে না। অন্য ট্যাব ব্যবহার করে দেখুন বা লাইব্রেরি সিঙ্ক শেষ হওয়ার পরে ফিরে আসুন।';

  @override
  String get audiobooks => 'অডিওবুক';

  @override
  String noLabelFound(String label) {
    return '$label পাওয়া যায়নি';
  }

  @override
  String get folder => 'ফোল্ডার';

  @override
  String get filters => 'ফিল্টার';

  @override
  String get readingStatus => 'পড়ার অবস্থা';

  @override
  String get playedStatus => 'খেলার স্থিতি';

  @override
  String get readStatus => 'পড়ুন';

  @override
  String get watched => 'দেখা হয়েছে';

  @override
  String get unread => 'অপঠিত';

  @override
  String get unwatched => 'দেখা হয়নি';

  @override
  String get seriesStatus => 'সিরিজ স্ট্যাটাস';

  @override
  String get allLibraries => 'সব লাইব্রেরি';

  @override
  String get books => 'বই';

  @override
  String get latestBooks => 'সর্বশেষ বই';

  @override
  String get latestAudiobooks => 'সর্বশেষ অডিওবুক';

  @override
  String get latestComics => 'নতুন কমিকস';

  @override
  String get comics => 'কমিকস';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি বই',
      one: '১টি বই',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'বই';

  @override
  String get bookFormatAudiobook => 'অডিওবুক';

  @override
  String get bookFormatComic => 'কমিক';

  @override
  String get noBooksFound => 'এই লেখকের জন্য কোন বই পাওয়া যায়নি।';

  @override
  String get noBooksFoundDescription =>
      'এই লাইব্রেরিতে এখনও কোনো বই, অডিওবুক বা কমিক নেই।';

  @override
  String bookPercentRead(int percent) {
    return '$percent% পড়া হয়েছে';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time বাকি';
  }

  @override
  String get bookHeroRead => 'পড়ুন';

  @override
  String get bookHeroListen => 'শুনুন';

  @override
  String get author => 'লেখক';

  @override
  String get unknownAuthor => 'অজানা লেখক';

  @override
  String get uncategorized => 'অশ্রেণীভুক্ত';

  @override
  String get overview => 'ওভারভিউ';

  @override
  String get noLibrivoxDescription =>
      'এই শিরোনামের জন্য LibriVox দ্বারা এখনো কোনো বিবরণ দেওয়া হয়নি।';

  @override
  String get readers => 'পাঠক';

  @override
  String get openLinks => 'লিঙ্ক খুলুন';

  @override
  String get librivoxPage => 'LibriVox পৃষ্ঠা';

  @override
  String get internetArchive => 'ইন্টারনেট আর্কাইভ';

  @override
  String get rssFeed => 'আরএসএস ফিড';

  @override
  String get downloadZip => 'জিপ ডাউনলোড করুন';

  @override
  String sectionCountLabel(int count) {
    return '$count বিভাগ';
  }

  @override
  String firstPublished(int year) {
    return 'প্রথম প্রকাশিত $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'এই শিরোনামের জন্য Open Library থেকে এখনও কোনো ওভারভিউ উপলব্ধ নেই।';

  @override
  String get subjects => 'বিষয়';

  @override
  String get all => 'সব';

  @override
  String booksCount(int count) {
    return '$count বই';
  }

  @override
  String get couldNotLoadSubject => 'এই মুহূর্তে এই বিষয় লোড করা যায়নি.';

  @override
  String get audiobookDetails => 'অডিওবুকের বিবরণ';

  @override
  String authorsCountTitle(int count) {
    return '$count লেখক';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অডিওবুক',
      one: '১টি অডিওবুক',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ট্র্যাক তালিকা';

  @override
  String get itemListPlaceholder => 'আইটেম তালিকা এখানে প্রদর্শিত হবে';

  @override
  String get failedToLoad => 'লোড করতে ব্যর্থ হয়েছে';

  @override
  String get delete => 'মুছুন';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get moreLikeThis => 'এই মত আরো';

  @override
  String get castAndCrew => 'কাস্ট এবং ক্রু';

  @override
  String get collection => 'সংগ্রহ';

  @override
  String get episodes => 'পর্বগুলি';

  @override
  String get nextUp => 'পরবর্তী আপ';

  @override
  String get seasons => 'সিজন';

  @override
  String get chapters => 'অধ্যায়';

  @override
  String get features => 'বৈশিষ্ট্য';

  @override
  String get movies => 'সিনেমা';

  @override
  String get musicVideos => 'মিউজিক ভিডিও';

  @override
  String get other => 'অন্যান্য';

  @override
  String get discography => 'ডিসকোগ্রাফি';

  @override
  String get similarArtists => 'অনুরূপ শিল্পী';

  @override
  String get tableOfContents => 'সূচিপত্র';

  @override
  String get tracklist => 'ট্র্যাকলিস্ট';

  @override
  String discNumber(int number) {
    return 'ডিস্ক $number';
  }

  @override
  String get biography => 'জীবনী';

  @override
  String get authorDetails => 'লেখক বিস্তারিত';

  @override
  String get noOverviewAvailable =>
      'এই শিরোনামের জন্য এখনও কোনো ওভারভিউ উপলব্ধ নেই৷';

  @override
  String get noBiographyAvailable => 'এই লেখকের জন্য কোন জীবনী উপলব্ধ নেই।';

  @override
  String get unableToLoadAuthorDetails =>
      'এই মুহূর্তে লেখকের বিবরণ লোড করতে অক্ষম৷';

  @override
  String published(int year) {
    return 'প্রকাশিত $year';
  }

  @override
  String get publicationDateUnknown => 'প্রকাশের তারিখ অজানা';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সিজন',
      one: '১টি সিজন',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time এ শেষ হয়';
  }

  @override
  String get items => 'আইটেম';

  @override
  String get extras => 'এক্সট্রা';

  @override
  String get additionalParts => 'অতিরিক্ত অংশ';

  @override
  String get behindTheScenes => 'নেপথ্যের দৃশ্য';

  @override
  String get deletedScenes => 'বাদ দেওয়া দৃশ্য';

  @override
  String get featurettes => 'ফিচারেট';

  @override
  String get interviews => 'সাক্ষাৎকার';

  @override
  String get scenes => 'দৃশ্য';

  @override
  String get shorts => 'শর্টস';

  @override
  String get trailers => 'ট্রেলার';

  @override
  String timeRemaining(String time) {
    return '$time বাকি';
  }

  @override
  String endsIn(String time) {
    return '$time-এ শেষ হবে';
  }

  @override
  String get view => 'দেখুন';

  @override
  String get resumeReading => 'পড়া পুনরায় শুরু করুন';

  @override
  String get read => 'পড়ুন';

  @override
  String resumeFrom(String position) {
    return '$position থেকে পুনরায় শুরু করুন';
  }

  @override
  String get play => 'প্লে করুন';

  @override
  String get startOver => 'ওভার শুরু করুন';

  @override
  String get restart => 'রিস্টার্ট করুন';

  @override
  String get readOffline => 'অফলাইনে পড়ুন';

  @override
  String get playOffline => 'অফলাইনে খেলুন';

  @override
  String get audio => 'অডিও';

  @override
  String get subtitles => 'সাবটাইটেল';

  @override
  String get version => 'সংস্করণ';

  @override
  String get cast => 'কাস্ট করুন';

  @override
  String get castMembers => 'কাস্ট করুন';

  @override
  String get trailer => 'ট্রেলার';

  @override
  String get finished => 'সমাপ্ত';

  @override
  String get favorited => 'পছন্দের';

  @override
  String get favorite => 'প্রিয়';

  @override
  String get playlist => 'প্লেলিস্ট';

  @override
  String get downloaded => 'ডাউনলোড করা হয়েছে';

  @override
  String get finalizingDownload => 'চূড়ান্ত করা হচ্ছে…';

  @override
  String get queuedDownload => 'কিউতে আছে';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আরও $countটি কিউতে আছে',
      one: 'আরও $countটি কিউতে আছে',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'সব ডাউনলোড করুন';

  @override
  String get download => 'ডাউনলোড করুন';

  @override
  String get deleteDownloaded => 'ডাউনলোড করা মুছুন';

  @override
  String get goToSeries => 'সিরিজে যান';

  @override
  String get goToAlbum => 'অ্যালবামে যান';

  @override
  String get goToArtist => 'শিল্পীর কাছে যান';

  @override
  String get goToAlbumOrArtist => 'অ্যালবাম বা শিল্পীতে যান';

  @override
  String get editMetadata => 'মেটাডেটা সম্পাদনা করুন';

  @override
  String get less => 'কম';

  @override
  String get more => 'আরও';

  @override
  String get deleteItem => 'আইটেম মুছুন';

  @override
  String get deletePlaylist => 'প্লেলিস্ট মুছুন';

  @override
  String get deletePlaylistMessage => 'সার্ভার থেকে এই প্লেলিস্ট মুছবেন?';

  @override
  String get deleteItemMessage => 'সার্ভার থেকে এই আইটেমটি মুছবেন?';

  @override
  String get failedToDeletePlaylist => 'প্লেলিস্ট মুছে ফেলতে ব্যর্থ হয়েছে৷';

  @override
  String get failedToDeleteItem => 'আইটেম মুছে ফেলতে ব্যর্থ হয়েছে';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'মুছে ফেলার কাজটি এই ত্রুটির কারণে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get renamePlaylist => 'প্লেলিস্টের নাম পরিবর্তন করুন';

  @override
  String get playlistName => 'প্লেলিস্টের নাম';

  @override
  String get deleteDownloadedAlbum => 'ডাউনলোড করা অ্যালবাম মুছুন';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" এর জন্য ডাউনলোড করা ট্র্যাকগুলি মুছবেন?';
  }

  @override
  String get downloadedTracksDeleted => 'ডাউনলোড করা ট্র্যাক মুছে ফেলা হয়েছে';

  @override
  String get downloadedTracksDeleteFailed =>
      'কিছু ডাউনলোড করা ট্র্যাক মুছে ফেলা যায়নি৷';

  @override
  String get noTracksLoaded => 'কোন ট্র্যাক লোড';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel লোড করা হয়নি';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'ডাউনলোড হচ্ছে $title ($count আইটেম)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'আপনি কি সার্ভার থেকে \"$name\" মুছে ফেলার বিষয়ে নিশ্চিত? এই ক্রিয়াটি পূর্বাবস্থায় ফেরানো যাবে না৷';
  }

  @override
  String get itemDeleted => 'আইটেম মুছে ফেলা হয়েছে';

  @override
  String get noPlayableTrailerFound =>
      'কোনো খেলার যোগ্য ট্রেলার পাওয়া যায়নি।';

  @override
  String unsupportedBookFormat(String extension) {
    return 'অসমর্থিত বই বিন্যাস: .$extension';
  }

  @override
  String get audioTrack => 'অডিও ট্র্যাক';

  @override
  String get noOtherAudioTracks => 'অন্য কোনো অডিও ট্র্যাক নেই';

  @override
  String get subtitleTrack => 'সাবটাইটেল ট্র্যাক';

  @override
  String get none => 'কোনোটিই নয়';

  @override
  String get downloadSubtitlesLabel => 'সাবটাইটেল ডাউনলোড করুন...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles প্লাগইন ব্যবহার করে অনুসন্ধান করুন';

  @override
  String get downloadSubtitles => 'সাবটাইটেল ডাউনলোড করুন';

  @override
  String get searchingSubtitles => 'সাবটাইটেল অনুসন্ধান করা হচ্ছে…';

  @override
  String get fetchingSubtitles => 'সাবটাইটেল আনা হচ্ছে';

  @override
  String get downloadingSubtitle => 'সাবটাইটেল ডাউনলোড হচ্ছে…';

  @override
  String get selectedSubtitleInvalid => 'নির্বাচিত সাবটাইটেলটি অবৈধ৷';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'সাবটাইটেল ডাউনলোড করা হয়েছে এবং নির্বাচিত হয়েছে: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'সাবটাইটেল ডাউনলোড করা হয়েছে। Jellyfin আইটেমটি রিফ্রেশ করার সময় এটি প্রদর্শিত হতে কিছুক্ষণ সময় নিতে পারে৷';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language এর জন্য কোনো দূরবর্তী সাবটাইটেল পাওয়া যায়নি।';
  }

  @override
  String get selectVersion => 'সংস্করণ নির্বাচন করুন';

  @override
  String versionNumber(int number) {
    return 'সংস্করণ $number';
  }

  @override
  String get downloadAllQuality => 'সব ডাউনলোড করুন — গুণমান';

  @override
  String get downloadQuality => 'ডাউনলোড কোয়ালিটি';

  @override
  String get downloadQualityHigh => 'উচ্চ';

  @override
  String get downloadQualityMedium => 'মাঝারি';

  @override
  String get downloadQualityLow => 'কম';

  @override
  String get downloadQualityMobile => 'মোবাইল';

  @override
  String get originalFileNoReencoding => 'আসল ফাইল, কোন রি-এনকোডিং নেই';

  @override
  String get originalFilesNoReencoding => 'আসল ফাইল, কোন রি-এনকোডিং নেই';

  @override
  String get noEpisodesLoaded => 'কোনো পর্ব লোড করা হয়নি';

  @override
  String get downloadScopeTitle => 'কী ডাউনলোড করবেন';

  @override
  String get downloadAllEpisodes => 'সব পর্ব';

  @override
  String get downloadUnwatchedEpisodes => 'দেখা হয়নি এমন সব পর্ব';

  @override
  String get downloadAllMovies => 'সব মুভি';

  @override
  String get downloadUnwatchedMovies => 'দেখা হয়নি এমন সব মুভি';

  @override
  String get downloadAllItems => 'সব আইটেম';

  @override
  String get downloadUnwatchedItems => 'দেখা হয়নি এমন সব আইটেম';

  @override
  String get downloadScopeLoading => 'আইটেম লোড হচ্ছে..।';

  @override
  String get downloadScopeLoadFailed => 'ডাউনলোডের আইটেমগুলো লোড করা যায়নি';

  @override
  String downloadEstimateTotal(String size) {
    return 'মোট ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total-এর মধ্যে $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'মোট $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count অজানা';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'ডাউনলোড হচ্ছে $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'ডাউনলোড করা ফাইল মুছুন';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel এর জন্য স্থানীয় ফাইল মুছে ফেলবেন?\n\nএটি স্টোরেজ স্পেস খালি করবে। আপনি পরে আবার ডাউনলোড করতে পারেন.';
  }

  @override
  String get downloadedFilesDeleted => 'ডাউনলোড করা ফাইল মুছে ফেলা হয়েছে';

  @override
  String get failedToDeleteFiles => 'ফাইল মুছে ফেলতে ব্যর্থ হয়েছে';

  @override
  String get deleteFiles => 'ফাইল মুছুন';

  @override
  String get director => 'পরিচালক';

  @override
  String get starring => 'অভিনয়ে';

  @override
  String get directors => 'পরিচালক';

  @override
  String get writer => 'লেখক';

  @override
  String get writers => 'লেখক';

  @override
  String get episodeDirector => 'পর্ব পরিচালক';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (পর্ব পরিচালক)';
  }

  @override
  String get episodeWriter => 'পর্ব লেখক';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (পর্ব লেখক)';
  }

  @override
  String get guestStar => 'অতিথি শিল্পী';

  @override
  String guestStarWithRole(String role) {
    return '$role (অতিথি শিল্পী)';
  }

  @override
  String get studio => 'স্টুডিও';

  @override
  String studioMoreCount(int count) {
    return '+$count আরও';
  }

  @override
  String totalEpisodes(int count) {
    return '$count পর্বগুলি৷';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'পর্ব $number';
  }

  @override
  String chapterNumber(int number) {
    return 'অধ্যায় $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ট্র্যাক',
      one: '১টি ট্র্যাক',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অধ্যায়',
      one: '১টি অধ্যায়',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'জন্ম $date';
  }

  @override
  String died(String date) {
    return 'মারা গেছেন $date';
  }

  @override
  String age(int age) {
    return 'বয়স $age';
  }

  @override
  String get showLess => 'কম দেখান';

  @override
  String get readMore => 'আরও পড়ুন';

  @override
  String get shuffle => 'শাফেল';

  @override
  String get shuffleAll => 'সব শাফেল করুন';

  @override
  String get shuffleAllMusic => 'সব মিউজিক শাফল করুন';

  @override
  String get carSignInPrompt => 'আপনার ফোনে Moonfin-এ সাইন ইন করুন';

  @override
  String get carServerUnreachable => 'আপনার সার্ভারে পৌঁছানো যাচ্ছে না';

  @override
  String get carListenNow => 'এখনই শুনুন';

  @override
  String get carRecentlyPlayed => 'সম্প্রতি শোনা';

  @override
  String get carInstantMix => 'ইনস্ট্যান্ট মিক্স';

  @override
  String downloadsCount(int count) {
    return '$count ডাউনলোড';
  }

  @override
  String get perfectMatch => 'নিখুঁত ম্যাচ';

  @override
  String get aiTranslated => 'AI-অনুবাদিত';

  @override
  String get machineTranslated => 'মেশিন অনুবাদিত';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'মোনো';

  @override
  String get stereo => 'স্টেরিও';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'রিমোট সাবটাইটেল $action এই ব্যবহারকারীর জন্য Jellyfin সাবটাইটেল পরিচালনার অনুমতি প্রয়োজন।';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'এই আইটেমটি দূরবর্তী সাবটাইটেল $action সার্ভারে পাওয়া যায়নি।';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'রিমোট সাবটাইটেল $action ব্যর্থ হয়েছে: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'রিমোট সাবটাইটেল $action ব্যর্থ হয়েছে (HTTP $status)।';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return '$action দূরবর্তী সাবটাইটেল করতে ব্যর্থ হয়েছে৷';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" এর জন্য ডাউনলোড করা সমস্ত পর্ব';
  }

  @override
  String get deleteSeasonFiles => 'এই সিজনে সব ডাউনলোড করা পর্ব';

  @override
  String get stillWatching => 'এখনও দেখছেন?';

  @override
  String get unableToLoadTrailerStream => 'ট্রেলার স্ট্রীম লোড করতে অক্ষম৷';

  @override
  String get trailerTimedOut => 'লোড করার সময় ট্রেলারের সময় শেষ হয়েছে৷';

  @override
  String get playbackFailedForTrailer =>
      'এই ট্রেলারের জন্য প্লেব্যাক ব্যর্থ হয়েছে৷';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'অফলাইন প্লেব্যাকের সময় কাস্টিং অনুপলব্ধ৷';

  @override
  String castActionFailed(String label, String error) {
    return '$label অ্যাকশন ব্যর্থ হয়েছে: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'কাস্ট ভলিউম সেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label নিয়ন্ত্রণ';
  }

  @override
  String get deviceVolume => 'ডিভাইসের ভলিউম';

  @override
  String get unavailable => 'অনুপলব্ধ';

  @override
  String get pause => 'পজ করুন';

  @override
  String get syncPosition => 'সিঙ্ক অবস্থান';

  @override
  String stopCast(String label) {
    return 'থামুন $label';
  }

  @override
  String get playerQueue => 'প্লেব্যাক কিউ';

  @override
  String get playerPreviousQueueItem => 'কিউ-এর আগের আইটেম';

  @override
  String get playerNextQueueItem => 'কিউ-এর পরের আইটেম';

  @override
  String get queueIsEmpty => 'সারি খালি';

  @override
  String trackNumber(int number) {
    return '$number ট্র্যাক করুন';
  }

  @override
  String get remotePlayback => 'রিমোট প্লেব্যাক';

  @override
  String get castingToGoogleCast => 'Google Cast এ কাস্ট করা হচ্ছে';

  @override
  String get castingViaAirPlay => 'AirPlay এর মাধ্যমে কাস্ট করা হচ্ছে';

  @override
  String get castingViaDlna => 'DLNA এর মাধ্যমে কাস্ট করা হচ্ছে';

  @override
  String secondsCount(int seconds) {
    return '$seconds সেকেন্ড';
  }

  @override
  String get longPressToUnlock => 'আনলক করতে দীর্ঘক্ষণ টিপুন';

  @override
  String get off => 'বন্ধ';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'অটো';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps এমবিপিএস';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'অডিও বিলম্ব';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'সাবটাইটেল বিলম্ব';

  @override
  String get reset => 'রিসেট করুন';

  @override
  String get unknown => 'অজানা';

  @override
  String get unknownSize => 'অজানা আকার';

  @override
  String get unknownCodec => 'অজানা কোডেক';

  @override
  String get playbackInformation => 'প্লেব্যাক তথ্য';

  @override
  String get showMpvStats => 'mpv পরিসংখ্যান দেখান (Shift+I)';

  @override
  String get hideMpvStats => 'mpv পরিসংখ্যান লুকান (Shift+I)';

  @override
  String get showPlaybackStats => 'প্লেব্যাক পরিসংখ্যান দেখান';

  @override
  String get hidePlaybackStats => 'প্লেব্যাক পরিসংখ্যান লুকান';

  @override
  String get playbackStatsNetworkActivity => 'নেটওয়ার্ক কার্যকলাপ';

  @override
  String get playbackStatsBufferHealth => 'বাফার অবস্থা';

  @override
  String get playbackStatsBufferMemory => 'বাফার মেমোরি';

  @override
  String get playbackStatsRebuffers => 'রিবাফার';

  @override
  String get keyboardShortcutsTitle => 'কিবোর্ড শর্টকাট';

  @override
  String get keyboardShortcutsSubtitle =>
      'অ্যাপ, ভিডিও প্লেয়ার ও রিডারের জন্য শর্টকাট কি';

  @override
  String get keyboardShortcutsPlayerHint =>
      'প্লেয়ার থেকে বের না হয়ে এই তালিকা দেখতে ভিডিও চলার সময় ? অথবা F1 চাপুন।';

  @override
  String get keyboardShortcutsSectionApp => 'সব জায়গায়';

  @override
  String get keyboardShortcutsSectionAppScope => 'যেকোনো স্ক্রিনে';

  @override
  String get keyboardShortcutsSectionPlayer => 'ভিডিও প্লেয়ার';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'ভিডিও খোলা, চালু বা বিরতি থাকা অবস্থায়';

  @override
  String get keyboardShortcutsSectionReader => 'বই ও কমিক রিডার';

  @override
  String get keyboardShortcutsSectionReaderScope => 'বই বা কমিক পড়ার সময়';

  @override
  String get keyNameArrowKeys => 'অ্যারো কি';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'ব্যাকস্পেস';

  @override
  String get keyNameDelete => 'মুছুন';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'হোম';

  @override
  String get keyNameEnd => 'শেষ';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'স্ক্রল হুইল';

  @override
  String get shortcutMoveFocus => 'আইটেমগুলোর মধ্যে যান';

  @override
  String get shortcutActivate => 'নির্বাচিত আইটেম খুলুন';

  @override
  String get shortcutGoBack => 'ফিরে যান';

  @override
  String get shortcutToggleFullscreen => 'ফুলস্ক্রিন চালু বা বন্ধ করুন';

  @override
  String get shortcutQuit => 'Moonfin বন্ধ করুন';

  @override
  String get shortcutPlayPause => 'চালান বা বিরতি দিন';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'কন্ট্রোল দেখান, অথবা দেখানো থাকলে চালান/বিরতি দিন';

  @override
  String get shortcutSeekBack => 'পিছিয়ে যান (বড় ধাপের জন্য চেপে ধরে রাখুন)';

  @override
  String get shortcutSeekForward =>
      'এগিয়ে যান (বড় ধাপের জন্য চেপে ধরে রাখুন)';

  @override
  String get shortcutVolumeUp => 'ভলিউম বাড়ান';

  @override
  String get shortcutVolumeDown => 'ভলিউম কমান';

  @override
  String get shortcutMute => 'মিউট বা আনমিউট করুন';

  @override
  String get shortcutToggleSubtitles => 'সাবটাইটেল চালু বা বন্ধ করুন';

  @override
  String get shortcutSlower => 'গতি কমান';

  @override
  String get shortcutFaster => 'গতি বাড়ান';

  @override
  String get shortcutPlaybackInfo => 'প্লেব্যাকের তথ্য দেখান';

  @override
  String get shortcutMpvStats => 'mpv পরিসংখ্যান চালু বা বন্ধ করুন';

  @override
  String get shortcutRecropBlackBars => 'কালো বার আবার ক্রপ করুন';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'ফুলস্ক্রিন থেকে বের হন, বা ফুলস্ক্রিনে না থাকলে থামান';

  @override
  String get shortcutHideControls => 'কন্ট্রোল লুকান';

  @override
  String get shortcutStopPlayback => 'প্লেব্যাক থামান';

  @override
  String get shortcutNextItem => 'পরবর্তী আইটেম';

  @override
  String get shortcutPreviousItem => 'পূর্ববর্তী আইটেম';

  @override
  String get shortcutSkipSegment =>
      'অপশন দেখানো হলে ইন্ট্রো বা ক্রেডিট এড়িয়ে যান';

  @override
  String get shortcutShowShortcuts => 'এই তালিকাটি দেখান';

  @override
  String get shortcutNextPage => 'পরবর্তী পৃষ্ঠা';

  @override
  String get shortcutPreviousPage => 'পূর্ববর্তী পৃষ্ঠা';

  @override
  String get shortcutScrollPage => 'পৃষ্ঠা স্ক্রল করুন (ই-বুক)';

  @override
  String get shortcutFirstPage => 'প্রথম পৃষ্ঠা, বা অধ্যায়ের শুরু';

  @override
  String get shortcutLastPage => 'শেষ পৃষ্ঠা, বা অধ্যায়ের শেষ';

  @override
  String get shortcutZoom => 'জুম ইন বা আউট করুন (কমিক্স)';

  @override
  String get shortcutResetZoom => 'জুম রিসেট করুন (কমিক্স)';

  @override
  String get playback => 'প্লেব্যাক';

  @override
  String get playMethod => 'খেলার পদ্ধতি';

  @override
  String get directPlay => 'সরাসরি খেলা';

  @override
  String get directStream => 'সরাসরি প্রবাহ';

  @override
  String get transcoding => 'ট্রান্সকোডিং';

  @override
  String get transcodeReasons => 'ট্রান্সকোড কারণ';

  @override
  String get player => 'প্লেয়ার';

  @override
  String get container => 'ধারক';

  @override
  String get bitrate => 'বিটরেট';

  @override
  String get video => 'ভিডিও';

  @override
  String get resolution => 'রেজোলিউশন';

  @override
  String get hdr => 'এইচডিআর';

  @override
  String get videoRenderer => 'ভিডিও রেন্ডারার';

  @override
  String get videoRendererDescription =>
      'নেটিভ উইন্ডো সবচেয়ে মসৃণ গতি দেয় এবং HDR অপরিবর্তিত অবস্থায় ডিসপ্লেতে পাঠায়। ভিডিওতে সমস্যা হলে অন্য অপশন চেষ্টা করুন।';

  @override
  String get videoRendererNativeWindow => 'নেটিভ উইন্ডো (সুপারিশকৃত)';

  @override
  String get videoRendererNativeHdrOnly => 'শুধু HDR-এর জন্য নেটিভ উইন্ডো';

  @override
  String get videoRendererInApp => 'অ্যাপের ভেতরে (লিগ্যাসি)';

  @override
  String get track => 'ট্র্যাক';

  @override
  String get channels => 'চ্যানেল';

  @override
  String get format => 'বিন্যাস';

  @override
  String get external => 'বাহ্যিক';

  @override
  String get embedded => 'এমবেডেড';

  @override
  String castSessionError(String protocol) {
    return '$protocol সেশন ত্রুটি';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'বইয়ের বিবরণ লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB রেন্ডারিং ইন-অ্যাপ এখনও এই প্ল্যাটফর্মে উপলব্ধ নয়৷';

  @override
  String get bookReadingUnavailableTitle => 'Apple TV-তে বই পড়া যায় না';

  @override
  String get bookReadingUnavailableMessage =>
      'এটি পড়তে ফোন, ট্যাবলেট বা কম্পিউটারে Moonfin-এ খুলুন। অডিওবুক এখানে ঠিকই চলবে।';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'এই ফর্ম্যাটটি (.$extension) এখনও অ্যাপ-এর মধ্যে রেন্ডার করা যাবে না।';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'এমবেডেড নথি রেন্ডারিং এই প্ল্যাটফর্মে অনুপলব্ধ৷';

  @override
  String get couldNotOpenExternalViewer => 'বাহ্যিক ভিউয়ার খুলতে পারেনি৷';

  @override
  String failedToOpenInAppReader(String error) {
    return 'অ্যাপ-মধ্যস্থ রিডার খুলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'বুকমার্ক ইতিমধ্যে $label এ সংরক্ষিত হয়েছে।';
  }

  @override
  String bookmarkAdded(String label) {
    return 'বুকমার্ক যোগ করা হয়েছে: $label';
  }

  @override
  String get noBookmarksYet =>
      'এখনও কোন বুকমার্ক নেই.\nআপনার অবস্থান সংরক্ষণ করতে পড়ার সময় বুকমার্ক আইকনে আলতো চাপুন।';

  @override
  String get noTableOfContentsAvailable =>
      'বিষয়বস্তুর কোন সারণী পাওয়া যায় না';

  @override
  String pageLabel(int number) {
    return 'পৃষ্ঠা $number';
  }

  @override
  String get position => 'অবস্থান';

  @override
  String get bookReader => 'বই পাঠক';

  @override
  String formatExtension(String extension) {
    return 'বিন্যাস: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% পঠিত';
  }

  @override
  String get updating => 'আপডেট হচ্ছে...';

  @override
  String get markUnread => 'অপঠিত চিহ্নিত করুন';

  @override
  String get markAsRead => 'পঠিত হিসাবে চিহ্নিত করুন';

  @override
  String get reloadReader => 'রিডার রিলোড করুন';

  @override
  String get noPagesFound => 'কোন পেজ পাওয়া যায়নি.';

  @override
  String get failedToDecodePageImage => 'পৃষ্ঠার ছবি ডিকোড করতে ব্যর্থ হয়েছে৷';

  @override
  String resetZoom(String zoom) {
    return 'জুম রিসেট করুন (${zoom}x)';
  }

  @override
  String get singlePage => 'একক পৃষ্ঠা';

  @override
  String get twoPageSpread => 'দুই পৃষ্ঠার স্প্রেড';

  @override
  String get addBookmark => 'বুকমার্ক যোগ করুন';

  @override
  String get bookmarksEllipsis => 'বুকমার্ক...';

  @override
  String get markedAsRead => 'পঠিত হিসাবে চিহ্নিত করা হয়েছে৷';

  @override
  String get markedAsUnread => 'অপঠিত হিসাবে চিহ্নিত করা হয়েছে৷';

  @override
  String failedToUpdateReadState(String error) {
    return 'পঠিত অবস্থা আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get themeSystem => 'থিম: সিস্টেম';

  @override
  String get themeLight => 'থিম: হালকা';

  @override
  String get themeDark => 'থিম: অন্ধকার';

  @override
  String get themeSepia => 'থিম: সেপিয়া';

  @override
  String get invertColorsFixedLayout => 'উল্টানো রং (স্থির বিন্যাস)';

  @override
  String get invertColorsPdf => 'ইনভার্ট কালার (পিডিএফ)';

  @override
  String get preparingInAppReader => 'অ্যাপ-মধ্যস্থ পাঠক প্রস্তুত করা হচ্ছে...';

  @override
  String get pdfDataNotAvailable => 'PDF ডেটা উপলব্ধ নেই।';

  @override
  String get readerFallbackModeActive => 'রিডার ফলব্যাক মোড সক্রিয়';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'এই প্ল্যাটফর্মটি $extension ফাইলের জন্য এমবেডেড ডকুমেন্ট ইঞ্জিন হোস্ট করতে পারে না।';
  }

  @override
  String get reloadReaderPlatformHint =>
      'একটি সমর্থিত প্ল্যাটফর্ম টার্গেটে স্যুইচ করার পরে রিলোড রিডার ব্যবহার করুন (Android, iOS, macOS)।';

  @override
  String get openExternally => 'বাহ্যিকভাবে খুলুন';

  @override
  String get noEpubChaptersFound => 'কোনো EPUB অধ্যায় পাওয়া যায়নি।';

  @override
  String get readerNotReady => 'পাঠক প্রস্তুত নয়।';

  @override
  String get seriesRecordings => 'সিরিজ রেকর্ডিং';

  @override
  String get now => 'এখন';

  @override
  String get sports => 'খেলাধুলা';

  @override
  String get news => 'খবর';

  @override
  String get kids => 'বাচ্চাদের';

  @override
  String get premiere => 'প্রিমিয়ার';

  @override
  String get guideRepeatBadge => 'পুনরাবৃত্তি করুন';

  @override
  String get guideTimeline => 'গাইড টাইমলাইন';

  @override
  String failedToLoadGuide(String error) {
    return 'গাইড লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get noChannelsFound => 'কোনো চ্যানেল পাওয়া যায়নি';

  @override
  String get noProgramData => 'অনুষ্ঠানের তথ্য নেই';

  @override
  String get liveBadge => 'লাইভ';

  @override
  String get liveTvJumpToLive => 'লাইভে ফিরে যান';

  @override
  String guideNextProgram(String time, String title) {
    return 'পরবর্তী: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesমি বাকি';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursঘ বাকি';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursঘ $minutesমি বাকি';
  }

  @override
  String get movie => 'মুভি';

  @override
  String get removedFromFavoriteChannels => 'প্রিয় চ্যানেল থেকে সরানো হয়েছে';

  @override
  String get addedToFavoriteChannels => 'প্রিয় চ্যানেল যোগ করা হয়েছে';

  @override
  String get failedToUpdateFavoriteChannel =>
      'প্রিয় চ্যানেল আপডেট করতে ব্যর্থ হয়েছে';

  @override
  String get unfavoriteChannel => 'অপছন্দের চ্যানেল';

  @override
  String get favoriteChannel => 'প্রিয় চ্যানেল';

  @override
  String get record => 'রেকর্ড করুন';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'পরবর্তী সিরিজ রেকর্ডিং: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'সিরিজ রেকর্ডিং নির্ধারিত আছে, কিন্তু গাইডে কোনো আসন্ন পর্ব নেই';

  @override
  String get seriesRecordingSkipsShowing =>
      'সিরিজ রেকর্ডিং এই সম্প্রচারটি এড়িয়ে যাবে';

  @override
  String get seriesRecordingEpisodesQuestion => 'কোন পর্বগুলো রেকর্ড করা হবে?';

  @override
  String get seriesRecordingAllEpisodes => 'সব পর্ব';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'পুনঃপ্রচারসহ প্রতিটি সম্প্রচার';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'যে পর্বগুলো এখনো রেকর্ড হয়নি';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'আপনার লাইব্রেরিতে আগে থেকেই থাকা পর্বগুলো এড়িয়ে যায় এবং প্রতিটি পর্ব একবারই রেকর্ড করে';

  @override
  String get seriesRecordingNewEpisodesOnly => 'শুধু নতুন পর্ব';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'শুধু প্রথম সম্প্রচার, পুনঃপ্রচার নয়';

  @override
  String get seriesRecordingSettings => 'সিরিজ সেটিংস';

  @override
  String get seriesRecordingUpdated => 'সিরিজ রেকর্ডিং আপডেট করা হয়েছে';

  @override
  String get failedToUpdateSeriesRecording => 'সিরিজ রেকর্ডিং আপডেট করা যায়নি';

  @override
  String get recordCurrentEpisode => 'এই পর্বটি রেকর্ড করুন';

  @override
  String get recordCurrentProgram => 'এই অনুষ্ঠানটি রেকর্ড করুন';

  @override
  String get cancelCurrentRecording => 'এই রেকর্ডিং বাতিল করুন';

  @override
  String get cancelRecordingAction => 'রেকর্ডিং বাতিল করুন';

  @override
  String get programSetToRecord => 'প্রোগ্রাম রেকর্ড সেট';

  @override
  String get recordingCancelled => 'রেকর্ডিং বাতিল করা হয়েছে';

  @override
  String get unableToCreateRecording => 'রেকর্ডিং তৈরি করতে অক্ষম৷';

  @override
  String get recordSeries => 'সিরিজ রেকর্ড করুন';

  @override
  String get seriesSetToRecord => 'সিরিজ রেকর্ডিং নির্ধারিত হয়েছে';

  @override
  String get seriesRecordingCancelled => 'সিরিজ রেকর্ডিং বাতিল করা হয়েছে';

  @override
  String get unableToCreateSeriesRecording => 'সিরিজ রেকর্ডিং তৈরি করা যায়নি';

  @override
  String get watch => 'দেখুন';

  @override
  String get watchChannelLive => 'চ্যানেল লাইভ দেখুন';

  @override
  String get liveTvWatchFromStart => 'শুরু থেকে দেখুন';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'এই অনুষ্ঠানটি রেকর্ড হচ্ছে, তাই আপনি শুরু থেকে এটি দেখতে পারবেন।';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String failedToPlayChannel(String name) {
    return '$name খেলতে ব্যর্থ হয়েছে';
  }

  @override
  String get playbackStreamLost =>
      'প্লেব্যাক বন্ধ হয়ে গেছে এবং আবার চালু করা যায়নি।';

  @override
  String get playbackVideoUnsupported =>
      'এই ডিভাইসে ভিডিওটির ফরম্যাট চালানো যাচ্ছে না। কোনো এক্সটার্নাল প্লেয়ার ব্যবহার করে দেখুন।';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'পুনরায় সংযোগ হচ্ছে… ($total-এর মধ্যে $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'ডিসপ্লে $fps fps-এর সাথে মেলানো হচ্ছে…';
  }

  @override
  String get playerLoadingStream => 'স্ট্রিম লোড হচ্ছে..।';

  @override
  String get playerStoppingPrevious => 'আগের প্লেব্যাক থামানো হচ্ছে..।';

  @override
  String get playerRestoringPosition => 'আগের অবস্থানে ফিরে যাওয়া হচ্ছে..।';

  @override
  String get failedToLoadRecordings => 'রেকর্ডিং লোড করতে ব্যর্থ হয়েছে';

  @override
  String get scheduledInNext24Hours => 'পরবর্তী 24 ঘন্টার মধ্যে নির্ধারিত';

  @override
  String get recentRecordings => 'সাম্প্রতিক রেকর্ডিং';

  @override
  String get tvSeries => 'টিভি সিরিজ';

  @override
  String get failedToLoadSchedule => 'শিডিউল লোড করা যায়নি';

  @override
  String get noScheduledRecordings => 'কোন নির্ধারিত রেকর্ডিং';

  @override
  String get cancelRecording => 'রেকর্ডিং বাতিল করবেন?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" এর নির্ধারিত রেকর্ডিং বাতিল করবেন?';
  }

  @override
  String get no => 'না';

  @override
  String get yesCancel => 'হ্যাঁ, বাতিল করুন';

  @override
  String get failedToCancelRecording => 'রেকর্ডিং বাতিল করতে ব্যর্থ হয়েছে';

  @override
  String get failedToLoadSeriesRecordings => 'সিরিজ রেকর্ডিং লোড করতে ব্যর্থ';

  @override
  String get noSeriesRecordings => 'কোনো সিরিজ রেকর্ডিং নেই';

  @override
  String get cancelSeriesRecording => 'সিরিজ রেকর্ডিং বাতিল করুন';

  @override
  String get cancelSeriesRecordingQuestion => 'সিরিজ রেকর্ডিং বাতিল করবেন?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" রেকর্ড করা বন্ধ করবেন?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'সিরিজ রেকর্ডিং বাতিল করতে ব্যর্থ হয়েছে';

  @override
  String get searchThisLibrary => 'এই লাইব্রেরিতে অনুসন্ধান করুন...';

  @override
  String get searchEllipsis => 'অনুসন্ধান করুন...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" এর জন্য কোন ফলাফল নেই';
  }

  @override
  String searchFailedError(String error) {
    return 'অনুসন্ধান ব্যর্থ হয়েছে: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'এখনো $sources অনুসন্ধান করা হচ্ছে';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr অ্যাকাউন্টের ধরন';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'স্থানীয়';

  @override
  String get savedMedia => 'সংরক্ষিত মিডিয়া';

  @override
  String get tvShows => 'টিভি শো';

  @override
  String get music => 'সঙ্গীত';

  @override
  String get musicAlbums => 'মিউজিক অ্যালবাম';

  @override
  String get noMediaInFilter => 'এই ফিল্টারে কোনো মিডিয়া নেই৷';

  @override
  String get noDownloadedMediaYet => 'এখনও কোন ডাউনলোড করা মিডিয়া';

  @override
  String get browseLibrary => 'লাইব্রেরি ব্রাউজ করুন';

  @override
  String get deleteDownload => 'ডাউনলোড মুছুন';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" এবং এর ফাইলগুলি সরান?';
  }

  @override
  String tracksCount(int count) {
    return '$count ট্র্যাক';
  }

  @override
  String get album => 'অ্যালবাম';

  @override
  String get playAlbum => 'অ্যালবাম চালান';

  @override
  String failedToLoadAlbum(String error) {
    return 'অ্যালবাম লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name এর জন্য কোনো ডাউনলোড করা ট্র্যাক পাওয়া যায়নি।';
  }

  @override
  String get season => 'সিজন';

  @override
  String get errorLoadingEpisodes => 'পর্বগুলি লোড করার সময় ত্রুটি৷';

  @override
  String get noDownloadedEpisodes => 'কোনো ডাউনলোড করা পর্ব নেই';

  @override
  String get deleteEpisode => 'পর্ব মুছুন';

  @override
  String removeName(String name) {
    return '\"$name\" সরান?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes মিনিট';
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
    return 'পর্ব $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'পর্ব $first-$last';
  }

  @override
  String get seriesNotFound => 'সিরিজ পাওয়া যায়নি';

  @override
  String get errorLoadingSeries => 'সিরিজ লোড করার সময় ত্রুটি';

  @override
  String get downloadedEpisodes => 'ডাউনলোড করা পর্ব';

  @override
  String seasonNumber(int number) {
    return 'ঋতু $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'বিশেষ';

  @override
  String get deleteSeason => 'সিজন মুছুন';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season এ ডাউনলোড করা সমস্ত পর্ব মুছে ফেলবেন?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পর্ব',
      one: '১টি পর্ব',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'স্টোরেজ ম্যানেজমেন্ট';

  @override
  String get storageBreakdown => 'স্টোরেজ ব্রেকডাউন';

  @override
  String get downloadedItems => 'ডাউনলোড করা আইটেম';

  @override
  String get activeDownloads => 'সক্রিয় ডাউনলোড';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit-এর মধ্যে $used';
  }

  @override
  String get savedMediaSelectItems => 'আইটেম নির্বাচন করুন';

  @override
  String get savedMediaNoDownloads => 'এখনও কিছু সংরক্ষণ করা হয়নি';

  @override
  String get savedMediaNoDownloadsDetail =>
      'আপনার শুরু করা ডাউনলোডগুলো এখানে দেখা যাবে এবং সংযোগ ছাড়াই চালানো যাবে।';

  @override
  String get savedMediaNoActiveDownloads => 'এই মুহূর্তে কিছু ডাউনলোড হচ্ছে না';

  @override
  String get savedMediaNoResults => 'এই অনুসন্ধানের সাথে কোনো ডাউনলোড মেলেনি';

  @override
  String get savedMediaPlayFromStart => 'শুরু থেকে চালান';

  @override
  String get savedMediaGoToDetails => 'বিস্তারিত দেখুন';

  @override
  String get savedMediaDeleteDownload => 'ডাউনলোড মুছে ফেলুন';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season মুছে ফেলুন';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পর্ব মুছে ফেলুন',
      one: '$countটি পর্ব মুছে ফেলুন',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'সিরিজ খুলুন';

  @override
  String get savedMediaPlayNextUnwatched => 'পরবর্তী না দেখা পর্ব চালান';

  @override
  String get savedMediaRead => 'পড়ুন';

  @override
  String get savedMediaCancelDownload => 'ডাউনলোড বাতিল করুন';

  @override
  String get sortBySize => 'আকার';

  @override
  String get sortByName => 'নাম';

  @override
  String get sortByDateAdded => 'যোগ করার তারিখ';

  @override
  String get storageLimit => 'স্টোরেজ সীমা';

  @override
  String get noLimit => 'কোন সীমা নেই';

  @override
  String get deleteAllDownloads => 'সমস্ত ডাউনলোড মুছুন';

  @override
  String get deleteAllDownloadsWarning =>
      'এটি সমস্ত ডাউনলোড করা মিডিয়া ফাইল মুছে ফেলবে এবং পূর্বাবস্থায় ফেরানো যাবে না৷';

  @override
  String get deleteAll => 'সব মুছুন';

  @override
  String get deleteSelected => 'নির্বাচিত মুছুন';

  @override
  String deleteSelectedCount(int count) {
    return '$count ডাউনলোড করা আইটেম মুছবেন?';
  }

  @override
  String get musicAndAudiobooks => 'সঙ্গীত ও অডিওবুক';

  @override
  String get images => 'ছবি';

  @override
  String get database => 'ডাটাবেস';

  @override
  String ofStorageLimit(String limit) {
    return '$limit সীমা';
  }

  @override
  String get settings => 'সেটিংস';

  @override
  String get settingsSearchHint => 'সেটিংস অনুসন্ধান করুন';

  @override
  String get authentication => 'প্রমাণীকরণ';

  @override
  String get autoLoginServerManagement =>
      'স্বয়ংক্রিয় লগইন, সার্ভার ব্যবস্থাপনা';

  @override
  String get pinCode => 'পিন কোড';

  @override
  String get setUpPinCodeProtection => 'পিন কোড সুরক্ষা সেট আপ করুন৷';

  @override
  String get parentalControls => 'অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get contentRatingRestrictions => 'বিষয়বস্তু রেটিং সীমাবদ্ধতা';

  @override
  String get bitRateResolutionBehavior => 'বিটরেট, রেজোলিউশন, আচরণ';

  @override
  String get languageSizeAppearance => 'ভাষা, আকার, চেহারা';

  @override
  String get qualityStorage => 'গুণমান, স্টোরেজ';

  @override
  String get mediaRequestIntegration => 'মিডিয়া অনুরোধ ইন্টিগ্রেশন';

  @override
  String get switchServer => 'সার্ভার স্যুইচ করুন';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get versionLicenses => 'সংস্করণ, লাইসেন্স';

  @override
  String get account => 'হিসাব';

  @override
  String get signInAndSecurity => 'সাইন ইন এবং নিরাপত্তা';

  @override
  String get administration => 'প্রশাসন';

  @override
  String get serverSettingsUsersLibraries =>
      'সার্ভার সেটিংস, ব্যবহারকারী, লাইব্রেরি';

  @override
  String get customization => 'কাস্টমাইজেশন';

  @override
  String get themeAndLayout => 'থিম এবং বিন্যাস';

  @override
  String get videoAndSubtitles => 'ভিডিও এবং সাবটাইটেল';

  @override
  String get pluginAndRequests => 'প্লাগইন এবং অনুরোধ';

  @override
  String get customizeAccountPlaybackInterface =>
      'অ্যাকাউন্ট, প্লেব্যাক এবং ইন্টারফেস আচরণ কাস্টমাইজ করুন';

  @override
  String optionsCount(int count) {
    return '$count বিকল্প';
  }

  @override
  String get themeAndAppearance => 'থিম এবং চেহারা';

  @override
  String get focusBorderColor => 'ফোকাস বর্ডার রঙ';

  @override
  String get focusColorThemeDefault => 'থিমের ডিফল্ট';

  @override
  String get watchedIndicators => 'প্রেক্ষিত সূচক';

  @override
  String get showPosterLabels => 'পোস্টার লেবেল';

  @override
  String get showPosterLabelsSubtitle =>
      'পোস্টারে লেবেল দেখান, যেমন 4K বা HDR।';

  @override
  String get always => 'সর্বদা';

  @override
  String get mixedRowsOnly => 'শুধু মিশ্র সারিতে';

  @override
  String get hideUnwatched => 'লুকান Unwatched';

  @override
  String get episodesOnly => 'শুধুমাত্র পর্ব';

  @override
  String get never => 'কখনই না';

  @override
  String get focusExpansionAnimation => 'ফোকাস সম্প্রসারণ অ্যানিমেশন';

  @override
  String get desktopUiScale => 'ডেস্কটপ UI স্কেল';

  @override
  String get scaleFocusedCards => 'স্কেল ফোকাসড বা হোভার্ড কার্ড এবং টাইলস';

  @override
  String get seriesThumbnails => 'সিরিজ থাম্বনেল';

  @override
  String get seriesThumbnailsDescription =>
      'শুধুমাত্র পর্বগুলি: সিরিজ আর্টওয়ার্ক ব্যবহার করুন যা প্রতিটি সারির চিত্রের প্রকারের সাথে মেলে';

  @override
  String get homeRowInfoOverlay => 'হোম সারি তথ্য ওভারলে';

  @override
  String get showTitleMetadataOnHomeRows =>
      'হোম সারি ব্রাউজ করার সময় শিরোনাম এবং মেটাডেটা দেখান';

  @override
  String get clockDisplay => 'ঘড়ি প্রদর্শন';

  @override
  String get inMenus => 'মেনুতে';

  @override
  String get inVideo => 'ভিডিওতে';

  @override
  String get seasonalEffects => 'মৌসুমি প্রভাব';

  @override
  String get seasonalEffectsDescription => 'ভিজ্যুয়াল এফেক্ট এবং ঋতু সজ্জা';

  @override
  String get loadingAnimation => 'লোডিং অ্যানিমেশন';

  @override
  String get loadingAnimationDescription =>
      'Moonfin জুড়ে ব্যবহৃত লোডিং অ্যানিমেশন কাস্টমাইজ করুন';

  @override
  String get loadingAnimationConfiguration => 'লোডিং অ্যানিমেশন কনফিগারেশন';

  @override
  String get loadingAnimationImage => 'ছবি';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin লোগো';

  @override
  String get loadingAnimationImageSpinner => 'স্পিনার';

  @override
  String get loadingAnimationImageRunner => 'রানার';

  @override
  String get loadingAnimationImageMoonPhases => 'চাঁদের দশা';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'অ্যানিমেশনের আকার';

  @override
  String get loadingAnimationSizeThumbnail => 'থাম্বনেইল';

  @override
  String get loadingAnimationSizeSmall => 'ছোট';

  @override
  String get loadingAnimationSizeMedium => 'মাঝারি';

  @override
  String get loadingAnimationSizeLarge => 'বড়';

  @override
  String get loadingAnimationPosition => 'অ্যানিমেশনের অবস্থান';

  @override
  String get loadingAnimationPositionTopLeft => 'উপরে-বামে';

  @override
  String get loadingAnimationPositionTopCenter => 'উপরে-মাঝে';

  @override
  String get loadingAnimationPositionTopRight => 'উপরে-ডানে';

  @override
  String get loadingAnimationPositionMiddleLeft => 'মাঝ-বামে';

  @override
  String get loadingAnimationPositionMiddle => 'মাঝখানে';

  @override
  String get loadingAnimationPositionMiddleRight => 'মাঝ-ডানে';

  @override
  String get loadingAnimationPositionBottomLeft => 'নিচে-বামে';

  @override
  String get loadingAnimationPositionBottomCenter => 'নিচে-মাঝখানে';

  @override
  String get loadingAnimationPositionBottomRight => 'নিচে-ডানে';

  @override
  String get loadingAnimationPositionBouncing => 'বাউন্সিং';

  @override
  String get loadingAnimationSpeed => 'অ্যানিমেশনের গতি';

  @override
  String get loadingAnimationSpeedSlow => 'ধীর';

  @override
  String get loadingAnimationSpeedModerate => 'মাঝারি';

  @override
  String get loadingAnimationSpeedFast => 'দ্রুত';

  @override
  String get loadingAnimationSpeedUltra => 'আল্ট্রা';

  @override
  String get showLoadingAnimationText => 'টেক্সট দেখান';

  @override
  String get loadingAnimationPreview => 'প্রিভিউ';

  @override
  String get snow => 'তুষার';

  @override
  String get fireworks => 'আতশবাজি';

  @override
  String get confetti => 'কনফেটি';

  @override
  String get fallingLeaves => 'ঝরে পড়া পাতা';

  @override
  String get seasonalChristmas => 'বড়দিন';

  @override
  String get seasonalPetals => 'বসন্তের পাপড়ি';

  @override
  String get seasonalFireflies => 'জোনাকি';

  @override
  String get seasonalHalloween => 'হ্যালোইন';

  @override
  String get seasonalDensity => 'ঘনত্ব';

  @override
  String get seasonalDensityLight => 'হালকা';

  @override
  String get seasonalDensityNormal => 'স্বাভাবিক';

  @override
  String get seasonalDensityHeavy => 'ঘন';

  @override
  String get seasonalFollower => 'ফোকাস ফলোয়ার';

  @override
  String get seasonalFollowerDescription =>
      'হোমে আপনি যা নির্বাচন করবেন, হ্যালোইনের প্ল্যানশেটের মতো উৎসবের একটি চিহ্ন সেটিকে অনুসরণ করবে';

  @override
  String get seasonalFollowerPointerDescription =>
      'হোমে মাউস পয়েন্টারের বদলে উৎসবের একটি প্রতীক থাকবে, যেমন হ্যালোইনের প্ল্যানচেট';

  @override
  String get seasonalRow => 'মৌসুমি সারি';

  @override
  String get seasonalRowDescription =>
      'উপলব্ধ থাকলে Seerr-এর পরামর্শসহ আপনার লাইব্রেরি থেকে উৎসবের মুভির একটি সারি দেখান।';

  @override
  String get seasonalRowSubtitle => 'মৌসুমি';

  @override
  String get seasonalRowCountry => 'দেশ';

  @override
  String get seasonalRowCountryAuto => 'স্বয়ংক্রিয়';

  @override
  String get countryUnitedStates => 'যুক্তরাষ্ট্র';

  @override
  String get countryCanada => 'কানাডা';

  @override
  String get seasonalRowCountryOther => 'অন্যান্য';

  @override
  String get seasonalRowHolidays => 'ছুটির দিন';

  @override
  String get seasonalRowHolidaysHint =>
      'কোনো ছুটির দিনের সারি লুকাতে তার টিক তুলে দিন।';

  @override
  String get seasonalRowAllYear => 'সারা বছর দেখান';

  @override
  String get seasonalRowAllYearDescription =>
      'ছুটির তারিখের বাইরেও একটি ছুটির দিনের সারি দেখান, প্রতিদিন টিক দেওয়া ভিন্ন একটি ছুটির দিন।';

  @override
  String get holidayNewYear => 'নববর্ষ';

  @override
  String get holidayValentines => 'ভ্যালেন্টাইনস ডে';

  @override
  String get holidayEaster => 'ইস্টার';

  @override
  String get holidayPride => 'প্রাইড';

  @override
  String get holidayHalloween => 'হ্যালোইন';

  @override
  String get holidayThanksgiving => 'থ্যাঙ্কসগিভিং';

  @override
  String get holidayChristmas => 'বড়দিনের মুভি';

  @override
  String get holidayLunarNewYear => 'চান্দ্র নববর্ষ';

  @override
  String get holidayDiwali => 'দীপাবলি';

  @override
  String get themeMusic => 'থিম সঙ্গীত';

  @override
  String get playThemeMusicOnDetailPages =>
      'বিস্তারিত পৃষ্ঠাগুলিতে থিম সঙ্গীত চালান';

  @override
  String get themeMusicVolume => 'থিম মিউজিক ভলিউম';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'হোম সারি থিম সঙ্গীত';

  @override
  String get playWhenBrowsingHomeScreen => 'হোম স্ক্রীন ব্রাউজ করার সময় খেলুন';

  @override
  String get loopThemeMusic => 'থিম মিউজিক লুপ করুন';

  @override
  String get loopThemeMusicSubtitle =>
      'একবার চালানোর বদলে ট্র্যাকটি বারবার চালান';

  @override
  String get detailsBackgroundBlur => 'বিশদ বিবরণ পটভূমি ঝাপসা';

  @override
  String get detailsBackgroundOpacity => 'ব্যাকগ্রাউন্ডের অস্বচ্ছতা';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ব্রাউজিং ব্যাকগ্রাউন্ড ব্লার';

  @override
  String get maxStreamingBitrate => 'সর্বোচ্চ স্ট্রিমিং বিটরেট';

  @override
  String get maxResolution => 'সর্বোচ্চ রেজোলিউশন';

  @override
  String get playerZoomMode => 'প্লেয়ার জুম মোড';

  @override
  String get settingsScrollWheelAction => 'মাউস স্ক্রল হুইল';

  @override
  String get settingsScrollWheelActionDescription =>
      'প্লেব্যাকের সময় ভিডিওর উপর মাউস হুইল স্ক্রল করলে কী হবে তা বেছে নিন।';

  @override
  String get scrollWheelActionOff => 'বন্ধ';

  @override
  String get scrollWheelActionSeek => 'সিক (সামনে / পিছনে)';

  @override
  String get scrollWheelActionVolume => 'ভলিউম';

  @override
  String get playerTooltipVolume => 'ভলিউম';

  @override
  String get fit => 'ফিট';

  @override
  String get autoCrop => 'অটো ক্রপ';

  @override
  String get cropBlackBars => 'কালো বার ক্রপ করুন';

  @override
  String get settingsCropBlackBarsDescription =>
      'প্লেব্যাক শুরু হওয়ার পর এনকোড করা লেটারবক্স বার শনাক্ত করে ক্রপ করবে এবং স্ক্রিন পূর্ণ করবে। প্লেয়ারের জুম বোতাম থেকে আবার ক্রপ করতে পারবেন।';

  @override
  String get cropBlackBarsRecropInterval => 'আবার ক্রপ করার ব্যবধান';

  @override
  String get cropBlackBarsOnce => 'শুরুতে একবার';

  @override
  String get cropBlackBarsEverySecond => 'প্রতি সেকেন্ডে';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'প্লেব্যাক চলাকালে অ্যাসপেক্ট রেশিওর পরিবর্তন অনুসরণ করে।';

  @override
  String get playerRecroppingBlackBars => 'কালো বার আবার ক্রপ করা হচ্ছে';

  @override
  String get playerBlackBarsCropped => 'কালো বার ক্রপ করা হয়েছে';

  @override
  String get playerNoBlackBarsFound => 'কোনো কালো বার পাওয়া যায়নি';

  @override
  String get playerBlackBarsNotDetected =>
      'কালো বার শনাক্ত করা যায়নি। আরও উজ্জ্বল দৃশ্যে আবার চেষ্টা করুন';

  @override
  String get stretch => 'প্রসারিত';

  @override
  String get refreshRateSwitching => 'রিফ্রেশ হার সুইচিং';

  @override
  String get disabled => 'নিষ্ক্রিয়';

  @override
  String get manual => 'ম্যানুয়াল';

  @override
  String get autoDetect => 'স্বয়ংক্রিয় শনাক্তকরণ';

  @override
  String get scaleOnTv => 'টিভিতে স্কেল';

  @override
  String get scaleOnDevice => 'ডিভাইসে স্কেল';

  @override
  String get trickPlay => 'ট্রিক প্লে';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'খোঁজার সময় পূর্বরূপ থাম্বনেল দেখান';

  @override
  String get trickplayDisplayStyleSingle => 'একক থাম্বনেইল';

  @override
  String get trickplayDisplayStyleStrip => 'ফিল্মস্ট্রিপ';

  @override
  String get trickplayModeFull => 'ফুল স্ক্রিন';

  @override
  String get trickplaySettingsPreviewHint =>
      'স্লাইডারটি টেনে স্ক্রাবিং প্রিভিউ দেখুন';

  @override
  String get trickplayPreviewScale => 'প্রিভিউয়ের আকার';

  @override
  String get trickplayVerticalOffset => 'সিকবার থেকে দূরত্ব';

  @override
  String get trickplayFollowScrubPosition => 'স্ক্রাবের অবস্থান অনুসরণ করুন';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'মাঝখানে স্থির না থেকে স্ক্রাব করার সাথে সাথে প্রিভিউ সিকবার বরাবর সরে যাবে';

  @override
  String get trickplayPauseWhileScrubbing => 'স্ক্রাব করার সময় বিরতি';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'সিক করার সময় প্লেব্যাক বিরতিতে থাকবে এবং \'চালান\' চাপলে আবার চালু হবে। প্লেব্যাক চালু রেখে সরাসরি নতুন অংশে যেতে এটি বন্ধ করুন';

  @override
  String get showDescriptionOnPause => 'পজ এ বর্ণনা দেখান';

  @override
  String get dimVideoShowOverview =>
      'পজ করার সময় ভিডিও ম্লান করুন এবং ওভারভিউ টেক্সট দেখান';

  @override
  String get showChapterMarkers => 'অধ্যায়ের চিহ্ন';

  @override
  String get showChapterMarkersDescription =>
      'সিক বারে প্রতিটি অধ্যায় কোথায় শুরু হয়েছে তা চিহ্নিত করুন';

  @override
  String get osdLockButton => 'ওএসডি লক বোতাম';

  @override
  String get osdLockButtonDescription =>
      'একটি লক বোতাম দেখান যা দীর্ঘক্ষণ চাপ না হওয়া পর্যন্ত স্পর্শ ইনপুটকে অবরুদ্ধ করে';

  @override
  String get playerSwipeGestures => 'ভলিউম ও উজ্জ্বলতা সোয়াইপ';

  @override
  String get playerSwipeGesturesDescription =>
      'প্লেয়ারে ওপর-নিচে স্লাইড করে বাম পাশে উজ্জ্বলতা ও ডান পাশে ভলিউম পরিবর্তন করুন';

  @override
  String get playerSwipeSeek => 'সিক করতে সোয়াইপ করুন';

  @override
  String get playerSwipeSeekDescription =>
      'কন্ট্রোল লুকানো থাকলে পিছিয়ে বা এগিয়ে যেতে প্লেয়ারে বামে বা ডানে স্লাইড করুন';

  @override
  String get invertGestureIndicators => 'জেসচার নির্দেশক উল্টে দিন';

  @override
  String get invertGestureIndicatorsDescription =>
      'উজ্জ্বলতা ও ভলিউমের নির্দেশক সোয়াইপের একই পাশে নাকি বিপরীত পাশে দেখাবে';

  @override
  String get gestureIndicatorSame => 'একই পাশে';

  @override
  String get gestureIndicatorInverted => 'বিপরীত পাশে';

  @override
  String get osdButtons => 'প্লেয়ার বাটন';

  @override
  String get osdButtonsDescription =>
      'প্লেয়ারে কোন বাটনগুলো দেখাবে তা বেছে নিন';

  @override
  String get osdButtonsSectionDescription =>
      'প্লেব্যাক কন্ট্রোল সবসময় দেখানো হয়। নিচের সবকিছু আপনার পছন্দমতো সাজাতে পারবেন, এবং প্রতিটি ধরনের ডিভাইসের জন্য আলাদা তালিকা থাকে।';

  @override
  String get detailButtons => 'অ্যাকশন বাটন';

  @override
  String get detailButtonsDescription =>
      'বিস্তারিত স্ক্রিনে কোন বাটনগুলো দেখাবে তা বেছে নিন';

  @override
  String get detailButtonsSectionDescription =>
      'চালান বোতামটি সবসময় প্রথমে থাকে এবং লক করা বোতামগুলো সবসময় দেখানো হয়। বাকি সবকিছু আপনার পছন্দমতো সাজাতে পারবেন, এবং প্রতিটি ধরনের ডিভাইসের জন্য আলাদা তালিকা থাকে।';

  @override
  String get actionButtonsOnScreen => 'স্ক্রিনে দৃশ্যমান অ্যাকশন বাটন';

  @override
  String get actionButtonsOnScreenDescription =>
      '\'আরও অ্যাকশন\' মেনুতে চলে যাওয়ার আগে কয়টি অ্যাকশন বোতাম দেখা যাবে তা কাস্টমাইজ করুন।';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage সর্বোচ্চ 5টি, Quick Look 6টি এবং Frost স্ক্রিনভেদে 5 বা 6টি বোতাম দেখায়। বাকিগুলো \'আরও\'-তে থাকে।';

  @override
  String get actionButtonsOnScreenAuto => 'স্বয়ংক্রিয় (থিম ডিফল্ট)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (শুধু চালান)';

  @override
  String get actionButtonsOnScreenAll => 'সব (অনুভূমিক স্ক্রল)';

  @override
  String get detailMetadata => 'মেটাডেটা সারি';

  @override
  String get detailMetadataDescription =>
      'বিস্তারিত স্ক্রিনে কোন মেটাডেটা দেখাবে তা বেছে নিন ও সাজান';

  @override
  String get detailMetadataSectionDescription =>
      'মেটাডেটা আইটেমগুলো চালু বা বন্ধ করুন এবং বিস্তারিত স্ক্রিনে সেগুলো যে ক্রমে দেখাবে তা সাজান। প্রতিটি ধরনের ডিভাইসের জন্য আলাদা তালিকা থাকে।';

  @override
  String get detailMetadataYear => 'মুক্তির বছর';

  @override
  String get detailMetadataParentalRating => 'অভিভাবকীয় রেটিং';

  @override
  String get detailMetadataRuntimeAndSeasons => 'দৈর্ঘ্য ও সিজন';

  @override
  String get detailMetadataStatus => 'সিরিজ স্ট্যাটাস';

  @override
  String get detailMetadataStatusSubtitle =>
      'সিরিজটি চলমান, শেষ নাকি ফিরে আসছে তা দেখায়';

  @override
  String get detailMetadataGenres => 'জেনারস';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr প্রাপ্যতা';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr থেকে অনুরোধ ও মিডিয়ার প্রাপ্যতার অবস্থা দেখায়';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'আসন্ন পর্ব';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'আসন্ন মুক্তির তারিখ দেখাতে Sonarr ও TMDB ব্যবহার করে';

  @override
  String get detailSections => 'বিভাগ';

  @override
  String get detailSectionsDescription =>
      'বিস্তারিত স্ক্রিনের কোন অংশগুলো দেখানো হবে তা বেছে নিন';

  @override
  String get detailSectionsScreenDescription =>
      'বর্তমান বিবরণ পেজ স্টাইলে যেসব সেকশন দেখানো যায় কেবল সেগুলোই তালিকাভুক্ত আছে। কোনোটি লুকালে সেটি থাকা সব স্টাইল থেকেই লুকিয়ে যাবে।';

  @override
  String get detailSectionGroupHeader => 'হেডার';

  @override
  String get detailSectionGroupSections => 'বিভাগ';

  @override
  String get detailSectionGroupPerson => 'ব্যক্তির পেজ';

  @override
  String get detailSectionGroupCollection => 'সংগ্রহ পৃষ্ঠা';

  @override
  String get detailSectionGroupOther => 'অন্যান্য';

  @override
  String get detailSectionLogo => 'লোগো';

  @override
  String get detailSectionLogoSubtitle =>
      'বন্ধ থাকলে শিরোনাম টেক্সট হিসেবে দেখায়';

  @override
  String get detailSectionTagline => 'ট্যাগলাইন';

  @override
  String get detailSectionPoster => 'পোস্টার';

  @override
  String get detailSectionVersionBadge => 'সংস্করণ ব্যাজ';

  @override
  String get detailSectionUpNext => 'পরবর্তী আপ';

  @override
  String get detailSectionLyrics => 'লিরিক্স';

  @override
  String get detailSectionCast => 'কাস্ট করুন';

  @override
  String get detailSectionCastSubtitle => 'সংগ্রহ পেজেও';

  @override
  String get detailSectionCrew => 'পরিচালক ও লেখক';

  @override
  String get detailSectionStudios => 'স্টুডিও';

  @override
  String get detailSectionChapters => 'অধ্যায়';

  @override
  String get detailSectionExtras => 'এক্সট্রা';

  @override
  String get detailSectionCollections => 'সংগ্রহ';

  @override
  String get detailSectionMoreLikeThis => 'এই মত আরো';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'একই ধরনের অ্যালবাম ও শিল্পীও';

  @override
  String get detailSectionMoreEpisodes => 'আরও পর্ব';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'পর্বের পেজে';

  @override
  String get detailSectionMediaInfo => 'মিডিয়া তথ্য';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ফাইল, স্ট্রিম ও ডাইরেক্ট প্লে যাচাই';

  @override
  String get detailSectionSeerrGenresTags => 'জনরা ও ট্যাগ';

  @override
  String get detailSectionSeerrStats => 'পরিসংখ্যান';

  @override
  String get detailSectionSeerrStreaming => 'স্ট্রিমিং পরিষেবা';

  @override
  String get seerrStreamingOn => 'যেখানে স্ট্রিম হচ্ছে';

  @override
  String get detailSectionSeerrRecommendations => 'সুপারিশ';

  @override
  String get detailSectionSeerrSimilar => 'অনুরূপ শিরোনাম';

  @override
  String get detailSectionSeerrCollection => 'সংগ্রহ ব্যানার';

  @override
  String get detailSectionSeerrPersonAppearances => 'উপস্থিতি';

  @override
  String get detailSectionSeerrPersonCrew => 'কুশলী ক্রেডিট';

  @override
  String get detailSectionPersonPagesSubtitle => 'ব্যক্তির পেজে';

  @override
  String get detailSectionBiography => 'জীবনী';

  @override
  String get detailSectionBirthplace => 'জন্মস্থান';

  @override
  String get detailSectionPersonLinks => 'লিঙ্ক';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB ও সোশ্যাল মিডিয়া';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist যে পৃষ্ঠাগুলো Spotlight-কে দেয়, সেগুলোতে দেখানো হয়';

  @override
  String get detailSectionGuestAppearances => 'অতিথি উপস্থিতি';

  @override
  String get detailSectionMusicVideos => 'মিউজিক ভিডিও';

  @override
  String get detailSectionPlaylistOrder => 'প্লেলিস্টের ক্রম';

  @override
  String get detailSectionBookGenres => 'বইয়ের জনরা';

  @override
  String get detailSectionPhotoExif => 'ছবির বিস্তারিত';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'পরবর্তী: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'আজ';

  @override
  String get upcomingEpisodeTomorrow => 'আগামীকাল';

  @override
  String get radarrCalendarRow => 'আসন্ন মুভি (Radarr)';

  @override
  String get sonarrCalendarRow => 'আসন্ন টিভি শো (Sonarr)';

  @override
  String get mergedCalendarRow => 'আসন্ন রিলিজ';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr এবং Sonarr ক্যালেন্ডার';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr ক্যালেন্ডার';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr ক্যালেন্ডার';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days দিন পর',
      one: '$days দিন পর',
      zero: 'আজ',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'সিনেমা';

  @override
  String get calendarReleaseDigital => 'ডিজিটাল';

  @override
  String get calendarReleasePhysical => 'ফিজিক্যাল';

  @override
  String get upcomingCalendars => 'আসন্ন ক্যালেন্ডার';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr ও Sonarr সারিতে কী দেখানো হবে তা বেছে নিন।';

  @override
  String get radarrCalendarShowCinema => 'আসন্ন সিনেমা রিলিজ দেখান';

  @override
  String get radarrCalendarShowDigital => 'আসন্ন ডিজিটাল রিলিজ দেখান';

  @override
  String get radarrCalendarShowPhysical => 'আসন্ন ফিজিক্যাল রিলিজ দেখান';

  @override
  String get calendarShowReleaseDate => 'হোম স্ক্রিনে মুক্তির তারিখ দেখান';

  @override
  String get radarrCalendarHideDownloaded =>
      'সার্ভারে ইতিমধ্যে থাকা মুভিগুলো লুকান';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'পর্বের তথ্য দেখান';

  @override
  String get sonarrCalendarHideDownloaded =>
      'সার্ভারে ইতিমধ্যে থাকা পর্বগুলো লুকান';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr ও Radarr ক্যালেন্ডার একত্র করুন';

  @override
  String get moveUp => 'উপরে সরান';

  @override
  String get moveDown => 'নিচে সরান';

  @override
  String get buttonOrderHint =>
      'ক্রম বদলাতে তীর চিহ্নগুলো ব্যবহার করুন। রিমোটে বাম ও ডান চেপে হাইলাইট করা বোতামটি সরানো যাবে। কোনোটি বন্ধ করলে সেটি বাকিগুলোর নিচে চলে যাবে।';

  @override
  String get buttonShownInSyncPlayGroup => 'শুধু ওয়াচ পার্টিতে থাকলে দেখাবে';

  @override
  String get orientationLock => 'ওরিয়েন্টেশন লক';

  @override
  String get fullscreen => 'ফুলস্ক্রিন';

  @override
  String get audioBehavior => 'অডিও আচরণ';

  @override
  String get downmixToStereo => 'ডাউনমিক্স থেকে স্টেরিও';

  @override
  String get defaultAudioLanguage => 'ডিফল্ট অডিও ভাষা';

  @override
  String get fallbackAudioLanguage => 'ফলব্যাক অডিও ভাষা';

  @override
  String get preferDefaultAudioTrack => 'ডিফল্ট অডিও ট্র্যাককে অগ্রাধিকার দিন';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'ভাষা মেলানোর আগে ফাইলে ডিফল্ট হিসেবে চিহ্নিত ট্র্যাকটি নির্বাচন করুন।';

  @override
  String get preferAudioDescription =>
      'অডিও ডেসক্রিপশন ট্র্যাককে অগ্রাধিকার দিন';

  @override
  String get preferAudioDescriptionDescription =>
      'সাধারণ ট্র্যাকের বদলে অডিও ডেসক্রিপশন ট্র্যাককে অগ্রাধিকার দিন।';

  @override
  String get autoServerDefault => 'স্বয়ংক্রিয় (সার্ভার ডিফল্ট)';

  @override
  String get english => 'ইংরেজি';

  @override
  String get spanish => 'স্প্যানিশ';

  @override
  String get french => 'ফরাসি';

  @override
  String get german => 'জার্মান';

  @override
  String get italian => 'ইতালীয়';

  @override
  String get portuguese => 'পর্তুগিজ';

  @override
  String get japanese => 'জাপানিজ';

  @override
  String get korean => 'কোরিয়ান';

  @override
  String get chinese => 'চাইনিজ';

  @override
  String get russian => 'রাশিয়ান';

  @override
  String get arabic => 'আরবি';

  @override
  String get hindi => 'হিন্দি';

  @override
  String get dutch => 'ডাচ';

  @override
  String get swedish => 'সুইডিশ';

  @override
  String get norwegian => 'নরওয়েজিয়ান';

  @override
  String get danish => 'ড্যানিশ';

  @override
  String get finnish => 'ফিনিশ';

  @override
  String get polish => 'পোলিশ';

  @override
  String get ac3Passthrough => 'AC3 পাসথ্রু';

  @override
  String get dtsPassthrough => 'ডিটিএস পাসথ্রু';

  @override
  String get trueHdSupport => 'TrueHD সমর্থন';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS অডিও শুধুমাত্র AVR থেকে; রিসিভার সমর্থন এবং DTS উৎস ট্র্যাক প্রয়োজন';

  @override
  String get settingsAudioFallbackCodec => 'অডিও ফলব্যাক কোডেক';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'সোর্স স্ট্রিম ডাইরেক্ট-প্লে বা পাসথ্রু করা না গেলে মাল্টি-চ্যানেল অডিও কোন ফরম্যাটে ট্রান্সকোড হবে তা নির্বাচন করুন।';

  @override
  String get transcodeAudioCodecs => 'ট্রান্সকোড অডিও কোডেক';

  @override
  String get transcodeAudioCodecsDescription =>
      'সার্ভার এই ফরম্যাটের অডিও সরাসরি না পাঠিয়ে রূপান্তর করে পাঠায়।';

  @override
  String get settingsAudioFallbackCodecAuto => 'অটো শনাক্ত\n(প্রস্তাবিত)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ডিফল্ট)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(শুধু স্টেরিও)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(সাশ্রয়ী)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(লসলেস)';

  @override
  String get settingsMaxAudioChannels => 'সর্বোচ্চ অডিও চ্যানেল';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'আপনার অডিও সেটআপের সর্বোচ্চ চ্যানেল সংখ্যা নির্ধারণ করুন। এই সীমা ছাড়ানো মাল্টিচ্যানেল স্ট্রিম ডাউনমিক্স বা ট্রান্সকোড হবে।';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'অটো শনাক্ত\n(হার্ডওয়্যার ডিফল্ট)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 মনো';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 স্টেরিও';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 কোয়াড্রাফোনিক';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 সারাউন্ড';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 সারাউন্ড';

  @override
  String get settingsAudioPassthroughAdvanced => 'পাসথ্রু (উন্নত)';

  @override
  String get settingsAudioCodecPassthrough => 'কোডেক পাসথ্রু';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'শুধুমাত্র আপনার AVR বা HDMI সিঙ্ক সমর্থন করে এমন ফর্ম্যাটগুলি সক্ষম করুন৷';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 পাসথ্রু';

  @override
  String get settingsAudioDtsCorePassthrough => 'ডিটিএস কোর পাসথ্রু';

  @override
  String get settingsAudioDtsHdPassthrough => 'ডিটিএস-এইচডি এমএ পাসথ্রু';

  @override
  String get settingsAudioPassthroughMode => 'পাসথ্রু';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'কম্প্রেসড সারাউন্ড সাউন্ড কীভাবে আপনার টিভি বা রিসিভারে পৌঁছায়।';

  @override
  String get settingsAudioDelayDecoded => 'অডিও ডিলে (ডিকোডেড)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'এই ডিভাইস অডিও ডিকোড করলে প্রতিটি ভিডিওতে এটি প্রযোজ্য হয়। নেগেটিভ মান দিলে শব্দ আগে বাজবে।';

  @override
  String get settingsAudioDelayPassthrough => 'অডিও ডিলে (পাসথ্রু)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'আপনার টিভি বা রিসিভারে অডিও পাসথ্রু করা হলে প্রতিটি ভিডিওতে এটি প্রযোজ্য হয়। নেগেটিভ মান দিলে শব্দ আগে বাজবে।';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'নিষ্ক্রিয় (সবসময় এই ডিভাইসে ডিকোড হবে)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'স্বয়ংক্রিয় (ডিভাইসের সমর্থন অনুযায়ী)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'ম্যানুয়াল (নিচে ফরম্যাট বেছে নিন)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'কোন অডিও অপরিবর্তিত অবস্থায় আপনার রিসিভারে যাবে তা আপনার Apple ডিভাইস নিজেই ঠিক করে। DTS এবং TrueHD সবসময় আগে ডিভাইসেই ডিকোড হয়।';

  @override
  String get settingsAudioPassthroughOutput => 'পাসথ্রু আউটপুট';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI লিঙ্কের জন্য কোনটি বিটস্ট্রিম প্যাক করবে। এই ডিভাইসে পাসথ্রুতে শব্দ না এলে বা সমস্যা হলে অ্যাপ প্যাকার চেষ্টা করুন।';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'স্বয়ংক্রিয়, সিস্টেম প্যাকার (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'অ্যাপ প্যাকার (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'অ্যাপ (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'শুধু TrueHD-এর জন্য অ্যাপ প্যাকার';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'অ্যাপ (শুধু TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'বেশিরভাগ টিভি ও রিসিভারে কাজ করে। এটি দিয়ে শুরু করুন।';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'স্বয়ংক্রিয় মোডে পাসথ্রুতে শব্দ না এলে বা সমস্যা হলে এটি চেষ্টা করুন।';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'স্বয়ংক্রিয় মোডে TrueHD যদি Atmos ছাড়া চলে, কিন্তু অ্যাপ প্যাকারে অন্য ফরম্যাট চালু না হয়, তবে এটি চেষ্টা করুন।';

  @override
  String get settingsAudioPassthroughFallback => 'নিঃশব্দ পাসথ্রু ডিকোড করুন';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'আউটপুট পাসথ্রু ট্র্যাক চালাতে না পেরে নিঃশব্দ থাকলে সেটি এই ডিভাইসে ডিকোড করুন।';

  @override
  String get settingsDownmixToStereoDescription =>
      'ডিকোড করা সব অডিওকে দুটি চ্যানেলে মিক্স ডাউন করুন।';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) সহ E-AC-3 বিটস্ট্রিম করুন।';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X সহ DTS-HD বিটস্ট্রিম করুন।';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos সহ TrueHD বিটস্ট্রিম করুন।';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD পাসথ্রু';

  @override
  String get settingsDetectedAudioCapabilities => 'সনাক্ত করা অডিও ক্ষমতা';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'কোন রানটাইম ক্ষমতা স্ন্যাপশট এখনও উপলব্ধ.';

  @override
  String get settingsAudioRouteLabel => 'রুট';

  @override
  String get settingsAudioDecodeLabel => 'ডিকোড';

  @override
  String get settingsAudioPassthroughLabel => 'পাসথ্রু';

  @override
  String get settingsAudioHdRoute => 'এইচডি অডিও রুট';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'ব্লুটুথ';

  @override
  String get settingsAudioRouteSpeaker => 'স্পিকার';

  @override
  String get settingsAudioRouteHeadphones => 'হেডফোন';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'নাইট মোড';

  @override
  String get compressDynamicRange => 'গতিশীল পরিসীমা সংকুচিত করুন';

  @override
  String get advancedMpv => 'উন্নত mpv';

  @override
  String get enableCustomMpvConf => 'কাস্টম mpv.conf সক্ষম করুন';

  @override
  String get applyMpvConfBeforePlayback =>
      'প্লেব্যাক শুরু করার আগে একটি ব্যবহারকারী-নির্দিষ্ট mpv.conf প্রয়োগ করুন';

  @override
  String get unsafeAdvancedMpvOptions => 'অনিরাপদ উন্নত mpv বিকল্প';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv বিকল্পগুলির একটি বিস্তৃত সেটের অনুমতি দিন। প্লেব্যাক আচরণ ভাঙতে পারে।';

  @override
  String get hardwareDecoding => 'হার্ডওয়্যার ডিকোডিং';

  @override
  String get hardwareDecodingSubtitle =>
      'কর্মক্ষমতা উন্নত করতে পারে কিন্তু কিছু ডিভাইসে প্লেব্যাকের সমস্যা হতে পারে।';

  @override
  String get nextUpAndQueuing => 'পরবর্তী আপ এবং সারিবদ্ধ';

  @override
  String get nextUpDisplay => 'নেক্সট আপ ডিসপ্লে';

  @override
  String get extended => 'বর্ধিত';

  @override
  String get minimal => 'ন্যূনতম';

  @override
  String get nextUpTimeout => 'নেক্সট আপ টাইমআউট';

  @override
  String secondsValue(int value) {
    return '$valueসে';
  }

  @override
  String get mediaQueuing => 'মিডিয়া সারিবদ্ধ';

  @override
  String get autoQueueNextEpisodes => 'পরের পর্বগুলি স্বয়ংক্রিয়-সারি';

  @override
  String get stillWatchingPrompt => 'এখনও প্রম্পট দেখছেন';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes পর্বের পরে / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'পুনরায় শুরু করুন এবং এড়িয়ে যান';

  @override
  String get resumeRewind => 'রিওয়াইন্ড পুনরায় শুরু করুন';

  @override
  String get unpauseRewind => 'রিওয়াইন্ড আনপজ করুন';

  @override
  String get fiveSeconds => '5 সেকেন্ড';

  @override
  String get tenSeconds => '10 সেকেন্ড';

  @override
  String get fifteenSeconds => '15 সেকেন্ড';

  @override
  String get thirtySeconds => '30 সেকেন্ড';

  @override
  String get skipBackLength => 'পিছনের দৈর্ঘ্য এড়িয়ে যান';

  @override
  String get skipForwardLength => 'এগিয়ে যান দৈর্ঘ্য';

  @override
  String get customMpvConfPath => 'কাস্টম mpv.conf পাথ';

  @override
  String get notSetMpvConf =>
      'সেট করা হয়নি। Moonfin অ্যাপ/ডেটা ফোল্ডারে একটি ডিফল্ট mpv.conf চেষ্টা করবে।';

  @override
  String get selectMpvConf => 'mpv.conf নির্বাচন করুন';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'স্টাইল সেটিংস (আকার, রঙ, অফসেট) পাঠ্য-ভিত্তিক সাবটাইটেলগুলিতে (SRT, VTT, TTML) প্রযোজ্য। ASS/SSA সাবটাইটেলগুলি তাদের নিজস্ব এমবেডেড স্টাইলিং ব্যবহার করে যদি না \"ASS/SSA ডাইরেক্ট প্লে\" বন্ধ করা থাকে। বিটম্যাপ সাবটাইটেল (PGS, DVB, VobSub) রিস্টাইল করা যাবে না।';

  @override
  String get defaultSubtitleLanguage => 'ডিফল্ট সাবটাইটেল ভাষা';

  @override
  String get subtitleDownloadLanguages => 'সাবটাইটেল ডাউনলোডের ভাষা';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'সাবটাইটেল ডাউনলোডের সময় সর্বোচ্চ 5টি ভাষা অনুসন্ধান করা হবে। স্বয়ংক্রিয় মোডে আপনার ডিফল্ট সাবটাইটেলের ভাষা অথবা ভিডিও অনুযায়ী একটি ভাষা অনুসন্ধান করা হয়।';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'পছন্দের দ্বিতীয় সাবটাইটেল ভাষা';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'একই সাথে দ্বিতীয় সাবটাইটেল ট্র্যাক দেখান। তখন সাবটাইটেল মেনুতে আগে প্রধান বা দ্বিতীয় ট্র্যাক বেছে নিতে বলবে';

  @override
  String get defaultToNoSubtitles => 'কোন সাবটাইটেল না ডিফল্ট';

  @override
  String get turnOffSubtitlesByDefault => 'ডিফল্টরূপে সাবটাইটেল বন্ধ করুন';

  @override
  String get subtitleSize => 'সাবটাইটেল সাইজ';

  @override
  String get primarySubtitleSlot => 'প্রাথমিক ট্র্যাক';

  @override
  String get secondarySubtitleSlot => 'দ্বিতীয় ট্র্যাক';

  @override
  String get secondarySubtitleTrack => 'দ্বিতীয় সাবটাইটেল';

  @override
  String get secondaryDelayAdjustment => 'দ্বিতীয় সাবটাইটেলের বিলম্ব সমন্বয়';

  @override
  String decreaseValue(String setting) {
    return '$setting কমান';
  }

  @override
  String increaseValue(String setting) {
    return '$setting বাড়ান';
  }

  @override
  String get textFillColor => 'টেক্সট ফিল কালার';

  @override
  String get backgroundColor => 'পটভূমির রঙ';

  @override
  String get textStrokeColor => 'টেক্সট স্ট্রোক রঙ';

  @override
  String get subtitleCustomization => 'সাবটাইটেল কাস্টমাইজেশন';

  @override
  String get subtitleCustomizationDescription =>
      'সাবটাইটেল চেহারা কাস্টমাইজ করুন';

  @override
  String get subtitleMode => 'সাবটাইটেল মোড';

  @override
  String get subtitleModeFlagged => 'ফ্ল্যাগ করা';

  @override
  String get subtitleModeAlways => 'সর্বদা';

  @override
  String get subtitleModeForeign => 'বিদেশি';

  @override
  String get subtitleModeForced => 'ফোর্সড';

  @override
  String get subtitleModeFlaggedDescription =>
      'মিডিয়া ফাইলের মেটাডেটায় \"default\" বা \"forced\" হিসেবে ফ্ল্যাগ করা ট্র্যাক চালায়।';

  @override
  String get subtitleModeAlwaysDescription =>
      'প্রতিবার ভিডিও শুরু হলে স্বয়ংক্রিয়ভাবে সাবটাইটেল লোড করে দেখায়।';

  @override
  String get subtitleModeForeignDescription =>
      'ডিফল্ট অডিও ট্র্যাক বিদেশি ভাষায় হলে স্বয়ংক্রিয়ভাবে সাবটাইটেল চালু করে।';

  @override
  String get subtitleModeForcedDescription =>
      'শুধু forced মেটাডেটা ফ্ল্যাগ দেওয়া সাবটাইটেল লোড করে।';

  @override
  String get subtitleModeNoneDescription =>
      'স্বয়ংক্রিয় সাবটাইটেল লোডিং সম্পূর্ণ বন্ধ করে দেয়।';

  @override
  String get fallbackSubtitleLanguage => 'ফলব্যাক সাবটাইটেল ভাষা';

  @override
  String get subtitleStream => 'সাবটাইটেল স্ট্রিম';

  @override
  String get subtitlePreviewText =>
      'দ্রুত বাদামী শিয়াল অলস কুকুরের উপর ঝাঁপিয়ে পড়ে';

  @override
  String get verticalOffset => 'উল্লম্ব অফসেট';

  @override
  String get pgsDirectPlay => 'পিজিএস ডাইরেক্ট প্লে';

  @override
  String get directPlayPgsSubtitles => 'সরাসরি খেলা PGS সাবটাইটেল';

  @override
  String get assSsaDirectPlay => 'ASS/SSA সরাসরি খেলা';

  @override
  String get directPlayAssSsaSubtitles => 'সরাসরি খেলা ASS/SSA সাবটাইটেল';

  @override
  String get white => 'সাদা';

  @override
  String get black => 'কালো';

  @override
  String get yellow => 'হলুদ';

  @override
  String get green => 'সবুজ';

  @override
  String get cyan => 'সায়ান';

  @override
  String get red => 'লাল';

  @override
  String get transparent => 'স্বচ্ছ';

  @override
  String get semiTransparentBlack => 'আধা-স্বচ্ছ কালো';

  @override
  String get semiTransparentWhite => 'অর্ধস্বচ্ছ সাদা';

  @override
  String get lightGray => 'হালকা ধূসর';

  @override
  String get darkGray => 'গাঢ় ধূসর';

  @override
  String get blue => 'নীল';

  @override
  String get magenta => 'ম্যাজেন্টা';

  @override
  String get global => 'গ্লোবাল';

  @override
  String get desktop => 'ডেস্কটপ';

  @override
  String get mobile => 'মোবাইল';

  @override
  String get tv => 'টিভি';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile প্রোফাইল সেটিংস লোড হয়েছে৷';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile প্রোফাইল সেটিংস লোড করতে ব্যর্থ হয়েছে৷';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return '$profile প্রোফাইলে স্থানীয় সেটিংস সিঙ্ক করা হয়েছে।';
  }

  @override
  String get syncing => 'সিঙ্ক হচ্ছে...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile রিসেট করবেন?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'এতে সার্ভার থেকে $profile প্রোফাইল মুছে ফেলা হবে এবং এই ডিভাইসের সিঙ্ক করা প্রতিটি সেটিং ডিফল্টে ফিরে যাবে।';
  }

  @override
  String get resetGlobalProfileDescription =>
      'এতে সার্ভার থেকে সংরক্ষিত সব প্রোফাইল মুছে ফেলা হবে এবং এই ডিভাইসের সিঙ্ক করা প্রতিটি সেটিং ডিফল্টে ফিরে যাবে।';

  @override
  String profileReset(String profile) {
    return '$profile প্রোফাইল ডিফল্টে রিসেট করা হয়েছে।';
  }

  @override
  String get resetRatingsTitle => 'রেটিং রিসেট করবেন?';

  @override
  String get resetRatingsDescription =>
      'এতে রেটিংয়ের প্রতিটি সেটিং ডিফল্টে ফিরে যাবে, যার মধ্যে কোন সোর্সগুলো দেখাবে এবং সেগুলোর ক্রম কী হবে তাও অন্তর্ভুক্ত।';

  @override
  String get ratingsReset => 'রেটিং সেটিংস ডিফল্টে রিসেট করা হয়েছে।';

  @override
  String failedToResetProfile(String profile) {
    return '$profile প্রোফাইল রিসেট করা যায়নি।';
  }

  @override
  String get profileSyncHidden => 'প্রোফাইল সিঙ্ক লুকানো';

  @override
  String get enablePluginSyncDescription =>
      'এখানে প্রোফাইল নিয়ন্ত্রণগুলি দেখাতে প্লাগইন সেটিংসে সার্ভার প্লাগইন সিঙ্ক সক্ষম করুন৷';

  @override
  String get quality => 'গুণমান';

  @override
  String get defaultDownloadQuality => 'ডিফল্ট ডাউনলোড গুণমান';

  @override
  String get network => 'নেটওয়ার্ক';

  @override
  String get wifiOnlyDownloads => 'শুধুমাত্র ওয়াইফাই ডাউনলোড';

  @override
  String get tvOfflineDownloads => 'অফলাইন ডাউনলোড চালু করুন';

  @override
  String get tvOfflineDownloadsSubtitle => 'আইটেম পেজে ডাউনলোডের অপশন দেখান';

  @override
  String get reportDownloadsActivity => 'সার্ভারে ডাউনলোড দেখান';

  @override
  String get reportDownloadsActivitySubtitle =>
      'সার্ভার অ্যাডমিনকে ড্যাশবোর্ডে আপনার ট্রান্সকোড করা ডাউনলোড দেখতে দিন';

  @override
  String get onlyDownloadOnWifi =>
      'শুধুমাত্র WiFi এর সাথে সংযুক্ত হলেই ডাউনলোড করুন';

  @override
  String get storage => 'স্টোরেজ';

  @override
  String get storageUsed => 'স্টোরেজ ব্যবহার করা হয়েছে';

  @override
  String get manage => 'পরিচালনা করুন';

  @override
  String get calculating => 'গণনা করা হচ্ছে...';

  @override
  String get downloadLocation => 'অবস্থান ডাউনলোড করুন';

  @override
  String get defaultLabel => 'ডিফল্ট';

  @override
  String get sdCard => 'SD কার্ড';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android শুধু Moonfin-এর নিজস্ব ফোল্ডারে ফাইল সংরক্ষণ করতে দেয়, আর এই ডিভাইসে কোনো রিমুভেবল স্টোরেজ নেই। অন্য অ্যাপ থেকে ডাউনলোডগুলো দেখতে চাইলে উপরের \'ডাউনলোড ফোল্ডারে সংরক্ষণ করুন\' অপশনটি চালু করুন।';

  @override
  String get saveToDownloadsFolder => 'ডাউনলোড ফোল্ডারে সংরক্ষণ করুন';

  @override
  String get downloadsVisibleToOtherApps =>
      'ডাউনলোড/Moonfin — অন্যান্য অ্যাপে দৃশ্যমান';

  @override
  String get dangerZone => 'ডেঞ্জার জোন';

  @override
  String get clearAllDownloads => 'সমস্ত ডাউনলোড সাফ করুন';

  @override
  String get original => 'আসল';

  @override
  String get changeDownloadLocation => 'ডাউনলোডের অবস্থান পরিবর্তন করুন';

  @override
  String get changeDownloadLocationDescription =>
      'নতুন ডাউনলোডগুলি নির্বাচিত ফোল্ডারে সংরক্ষণ করা হবে৷ বিদ্যমান ডাউনলোডগুলি তাদের বর্তমান অবস্থানে থাকবে এবং স্টোরেজ সেটিংস থেকে পরিচালনা করা যেতে পারে৷';

  @override
  String get confirm => 'নিশ্চিত করুন';

  @override
  String get cannotWriteToFolder =>
      'নির্বাচিত ফোল্ডারে লেখা যাবে না। অনুগ্রহ করে একটি ভিন্ন অবস্থান চয়ন করুন বা সঞ্চয়স্থানের অনুমতি দিন৷';

  @override
  String get saveToDownloadsFolderQuestion => 'ডাউনলোড ফোল্ডারে সংরক্ষণ করবেন?';

  @override
  String get saveToDownloadsFolderDescription =>
      'ডাউনলোড করা মিডিয়া আপনার ডিভাইসে ডাউনলোড/Moonfin এ সংরক্ষণ করা হবে। এই ফাইলগুলি অন্যান্য অ্যাপ যেমন আপনার গ্যালারি বা মিউজিক প্লেয়ারে দৃশ্যমান হবে।\n\nবিদ্যমান ডাউনলোডগুলি তাদের বর্তমান অবস্থানে থাকবে৷';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'ট্রান্সকোডিং: বাকি সময় অনুপলব্ধ';

  @override
  String get enable => 'সক্ষম করুন';

  @override
  String get clearAllDownloadsWarning =>
      'এটি সমস্ত ডাউনলোড করা মিডিয়া মুছে ফেলবে এবং পূর্বাবস্থায় ফেরানো যাবে না৷';

  @override
  String get clearAll => 'সব সাফ করুন';

  @override
  String get navigationStyle => 'নেভিগেশন শৈলী';

  @override
  String get topBar => 'শীর্ষ বার';

  @override
  String get leftSidebar => 'বাম সাইডবার';

  @override
  String get showShuffleButton => 'শাফেল বোতাম দেখান';

  @override
  String get showGenresButton => 'ধরন বোতাম দেখান';

  @override
  String get showFavoritesButton => 'ফেভারিট বোতাম দেখান';

  @override
  String get showLiveTvButton => 'লাইভ টিভি বাটন দেখান';

  @override
  String get showDownloadsButton => 'ডাউনলোড বাটন দেখান';

  @override
  String get showLibrariesInButton => 'টুলবারে লাইব্রেরি দেখান';

  @override
  String get showLibrariesIndividually => 'লাইব্রেরিগুলো আলাদাভাবে দেখান';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'লাইব্রেরি মেনুর বদলে নেভিগেশন বারে প্রতিটি লাইব্রেরি আলাদা বাটন হিসেবে দেখান';

  @override
  String get navbarAlwaysExpanded => 'নেভিগেশন বারের লেবেল সবসময় দেখান';

  @override
  String get showSeerrButton => 'Seerr বোতাম দেখান';

  @override
  String get navbarOpacity => 'নববার অস্বচ্ছতা';

  @override
  String get navbarColor => 'নববার রঙ';

  @override
  String get mediaBarOverlayColor => 'ওভারলে রঙ';

  @override
  String get mediaBarOverlayOpacity => 'ওভারলে অস্বচ্ছতা';

  @override
  String get gray => 'ধূসর';

  @override
  String get darkBlue => 'গাঢ় নীল';

  @override
  String get purple => 'বেগুনি';

  @override
  String get teal => 'টিল';

  @override
  String get navy => 'নৌবাহিনী';

  @override
  String get charcoal => 'কাঠকয়লা';

  @override
  String get brown => 'বাদামী';

  @override
  String get darkRed => 'গাঢ় লাল';

  @override
  String get darkGreen => 'গাঢ় সবুজ';

  @override
  String get slate => 'স্লেট';

  @override
  String get indigo => 'নীল';

  @override
  String get libraryDisplay => 'লাইব্রেরি ডিসপ্লে';

  @override
  String get posterLabel => 'পোস্টার';

  @override
  String get thumbnailLabel => 'থাম্বনেইল';

  @override
  String get bannerLabel => 'ব্যানার';

  @override
  String get overridePerLibrarySettings =>
      'প্রতি-লাইব্রেরি সেটিংস ওভাররাইড করুন';

  @override
  String get applyImageTypeToAllLibraries =>
      'সমস্ত লাইব্রেরিতে চিত্রের ধরন প্রয়োগ করুন';

  @override
  String get multiServerLibraries => 'মাল্টি-সার্ভার লাইব্রেরি';

  @override
  String get showLibrariesFromAllServers =>
      'সমস্ত সংযুক্ত সার্ভার থেকে লাইব্রেরি দেখান';

  @override
  String get mergeLibrariesByType => 'মুভি ও টিভি শো লাইব্রেরি একত্রিত করুন';

  @override
  String get mergeLibrariesByTypeDescription =>
      'মাল্টি-সার্ভার লাইব্রেরি চালু থাকলে সব সার্ভারের জন্য একটি মুভি লাইব্রেরি এবং একটি টিভি শো লাইব্রেরি দেখানো হবে। একাধিক সার্ভারে থাকা একই টাইটেল একবারই তালিকাভুক্ত হবে।';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সার্ভারে',
      one: '$countটি সার্ভারে',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'পরিবর্তন হয়নি: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'সম্প্রতি যোগ করা ও প্রকাশিত';

  @override
  String get hideWatchedInRecentRows => 'দেখা কনটেন্ট লুকান';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'সম্প্রতি যোগ করা ও সম্প্রতি মুক্তিপ্রাপ্ত হোম সারিগুলো থেকে দেখা কনটেন্ট লুকান।';

  @override
  String get mergeRecentRowsByType =>
      'ধরন অনুযায়ী সাম্প্রতিক সারিগুলো একত্রিত করুন';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'সম্প্রতি যোগ করা ও সম্প্রতি প্রকাশিত হোম সারির জন্য একই ধরনের আলাদা লাইব্রেরিগুলো একত্র করুন।';

  @override
  String get libraryView => 'লাইব্রেরি ভিউ';

  @override
  String get libraryStyle => 'ভিডিও লাইব্রেরির স্টাইল';

  @override
  String get libraryStyleDescription =>
      'ক্লাসিক হলো আইকন বাটনসহ মূল হেডার। মডার্ন একই বারে অনুসন্ধান এবং লেবেলযুক্ত সাজান, গ্রুপ ও ফিল্টার বাটন দেখায়। ডকড নিয়ন্ত্রণ ও অক্ষরগুলো একটি সাইড প্যানেলে সরিয়ে নেয়।';

  @override
  String get libraryStyleDescriptionPhone =>
      'ক্লাসিক হলো আইকন বাটনসহ মূল হেডার। মডার্ন অনুসন্ধানের নিচে লেবেলযুক্ত সাজান, গ্রুপ ও ফিল্টার চিপ যোগ করে। ডকড নিয়ন্ত্রণগুলো স্ক্রিনের নিচের একটি বারে রাখে।';

  @override
  String get libraryStyleClassic => 'ক্লাসিক';

  @override
  String get libraryStyleModern => 'মডার্ন';

  @override
  String get libraryStyleDocked => 'ডক করা';

  @override
  String get bookLibraryStyle => 'বই লাইব্রেরির স্টাইল';

  @override
  String get bookLibraryStyleDescription =>
      'ক্লাসিক হলো ফিচার্ড শিরোনামের নিচে মূল শেলফগুলো। রিডিং রুম বড় কার্ডে আপনি যা পড়ছেন তা দিয়ে শুরু হয়। বুকস্টোর পুরো লাইব্রেরিটি একটি গ্রিডে দেখায়।';

  @override
  String get bookLibraryStyleClassic => 'ক্লাসিক';

  @override
  String get bookLibraryStyleReadingRoom => 'রিডিং রুম';

  @override
  String get bookLibraryStyleBookstore => 'বুকস্টোর';

  @override
  String get musicLibraryStyle => 'মিউজিক লাইব্রেরি স্টাইল';

  @override
  String get musicLibraryStyleDescription =>
      'ক্লাসিক হলো \'আবার শুরু করুন\' কার্ডের নিচে মূল সারিগুলো। কুইক অ্যাক্সেস শুরু হয় আপনার সাম্প্রতিক অ্যালবাম ও প্লেলিস্টের গ্রিড দিয়ে। ইমারসিভ শুরু হয় আপনি যে অ্যালবামটি শুনছেন তা দিয়ে।';

  @override
  String get musicLibraryStyleClassic => 'ক্লাসিক';

  @override
  String get musicLibraryStyleQuickAccess => 'দ্রুত অ্যাক্সেস';

  @override
  String get musicLibraryStyleImmersive => 'ইমার্সিভ';

  @override
  String get jumpBackIn => 'যেখানে থেমেছিলেন';

  @override
  String get yourPlaylists => 'আপনার প্লেলিস্ট';

  @override
  String get fromThisAlbum => 'এই অ্যালবাম থেকে';

  @override
  String get searchMusic => 'সংগীত অনুসন্ধান করুন';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সিরিজ',
      one: '$countটি সিরিজ',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$countটি চলমান';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সব $countটি টাইটেল ব্রাউজ করুন',
      one: '$countটি টাইটেল ব্রাউজ করুন',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'বই অনুসন্ধান করুন';

  @override
  String get libraryShowLabel => 'দেখান';

  @override
  String get libraryAToZ => 'A থেকে Z';

  @override
  String get libraryJumpToLetter => 'অক্ষরে যান';

  @override
  String get groupItemsIntoCollections => 'আইটেমগুলো কালেকশনে গোষ্ঠীবদ্ধ করুন';

  @override
  String get hideCollectionAssociatedItems =>
      'লাইব্রেরি ব্রাউজ করার সময় কালেকশনভুক্ত লাইব্রেরি আইটেম লুকান';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'লাইব্রেরি গ্রুপিং বিজ্ঞপ্তি';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'এই সেটিংটি ব্যবহার করতে, আপনার Jellyfin বা Emby সার্ভারে লাইব্রেরির Display সেটিংসে \"Group movies into collections\" এবং/অথবা \"Group shows into collections\" লাইব্রেরি সেটিং চালু আছে কিনা নিশ্চিত করুন।';

  @override
  String get libraryVisibility => 'লাইব্রেরি দৃশ্যমানতা';

  @override
  String get libraryVisibilityDescription =>
      'লাইব্রেরি প্রতি হোম পেজ দৃশ্যমানতা টগল করুন। পরিবর্তনগুলি কার্যকর করার জন্য Moonfin পুনরায় চালু করুন৷';

  @override
  String get showInNavigation => 'নেভিগেশন দেখান';

  @override
  String get showInLatestMedia => 'সাম্প্রতিক মিডিয়াতে দেখান';

  @override
  String get libraryOrder => 'লাইব্রেরির ক্রম';

  @override
  String get libraryOrderSubtitle => 'আপনার লাইব্রেরিগুলোর ক্রম বেছে নিন';

  @override
  String get libraryOrderDescription =>
      'আমার মিডিয়া, সম্প্রতি যোগ করা সারি এবং নেভিগেশন বারে আপনার লাইব্রেরিগুলো এই ক্রমে দেখাবে। ক্রমটি আপনার সার্ভার অ্যাকাউন্টে সংরক্ষিত থাকে, তাই অন্য যে অ্যাপগুলোতে আপনি সাইন ইন করবেন সেগুলোতেও এটি ব্যবহৃত হবে।';

  @override
  String get libraryOrderTvHint =>
      'হাইলাইট করা লাইব্রেরিটি সরাতে বাম বা ডান চাপুন।';

  @override
  String get libraryOrderSaveFailed => 'লাইব্রেরির ক্রম সংরক্ষণ করা যায়নি';

  @override
  String get sourceLibraries => 'উৎস লাইব্রেরি';

  @override
  String get sourceCollections => 'উৎস সংগ্রহ';

  @override
  String get excludedGenres => 'বর্জিত জেনারস';

  @override
  String get selectAll => 'সব নির্বাচন করুন';

  @override
  String itemsSelected(int count) {
    return '$count নির্বাচিত';
  }

  @override
  String get mediaBar => 'মিডিয়া বার';

  @override
  String get mediaSources => 'মিডিয়া সূত্র';

  @override
  String get behavior => 'আচরণ';

  @override
  String get seconds => 'সেকেন্ড';

  @override
  String get mediaBarMode => 'মিডিয়া বার স্টাইল';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD এর মধ্যে বেছে নিন অথবা মিডিয়া বার বন্ধ করুন';

  @override
  String get peekHomeRows => 'হোম সারি আংশিক দেখান';

  @override
  String get peekHomeRowsDescription =>
      'মিডিয়া বারের নিচে প্রথম সারির ওপরের অর্ধাংশ দেখান';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'ম্যাকডি';

  @override
  String get mediaBarModeOff => 'বন্ধ';

  @override
  String get mediaBarModeBookshelf => 'বুকশেলফ';

  @override
  String get mediaBarModeGallery => 'গ্যালারি';

  @override
  String get mediaBarModeBanner => 'ব্যানার';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'মিডিয়া বার সক্রিয় করুন';

  @override
  String get showFeaturedContentSlideshow =>
      'বাড়িতে বৈশিষ্ট্যযুক্ত বিষয়বস্তু স্লাইডশো দেখান';

  @override
  String get contentType => 'বিষয়বস্তুর প্রকার';

  @override
  String get mediaBarSourceType => 'উৎস';

  @override
  String get mediaBarSourceRandom => 'রেন্ডম';

  @override
  String get mediaBarSortOrder => 'সাজানোর ক্রম';

  @override
  String get mediaBarSortOrderDescription =>
      'নির্বাচিত মিডিয়া বার স্লাইডগুলো যে ক্রমে দেখানো হবে';

  @override
  String get mediaBarSortDefault => 'সোর্স ডিফল্ট';

  @override
  String get mediaBarSortRandom => 'রেন্ডম';

  @override
  String get mediaBarSortDateAddedNewest => 'যোগ করার তারিখ (নতুন আগে)';

  @override
  String get mediaBarSortDateAddedOldest => 'যোগ করার তারিখ (পুরোনো আগে)';

  @override
  String get mediaBarSortReleaseDateNewest => 'মুক্তির তারিখ (নতুনগুলো আগে)';

  @override
  String get mediaBarSortReleaseDateOldest => 'মুক্তির তারিখ (পুরোনোগুলো আগে)';

  @override
  String get mediaBarNewReleaseBanner => 'নতুন রিলিজ ব্যানার';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'কোনো পর্ব প্রচারিত হওয়ার পর কতদিন পর্যন্ত সেটি নতুন হিসেবে গণ্য হবে।';

  @override
  String get mediaBarNewSeries => 'নতুন সিরিজ';

  @override
  String get mediaBarNewSeason => 'নতুন সিজন';

  @override
  String get mediaBarNewEpisode => 'নতুন পর্ব';

  @override
  String get mediaBarNewEpisodes => 'নতুন পর্বসমূহ';

  @override
  String get mediaBarNewMovie => 'নতুন মুভি';

  @override
  String get mediaBarNewReleasesSection => 'নতুন মুক্তি';

  @override
  String get mediaBarSourceNewReleasesAll => 'নতুন মুক্তি';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'নতুন সিরিজ, সিজন, পর্ব ও মুভি চিহ্নিত করুন।';

  @override
  String get mediaBarNewReleaseKinds => 'লেবেল';

  @override
  String get mediaBarNewEpisodeDays => 'নতুন পর্বের সময়সীমা';

  @override
  String get mediaBarNewMovieDays => 'নতুন মুভির সময়সীমা';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'মুক্তির পর একটি মুভি কতদিন নতুন হিসেবে দেখানো হবে। প্রেক্ষাগৃহে মুক্তিপ্রাপ্ত মুভিগুলো প্রায়ই কিছুটা দেরিতে সার্ভারে আসে, তাই পর্বের তুলনায় এই সময়সীমা বেশি রাখুন।';

  @override
  String get mediaBarNewMovieDetail => 'ট্যাগলাইন দেখান';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'নতুন মুভি লেবেলের নিচে মুভির ট্যাগলাইন দেখান। ট্যাগলাইন না থাকলে শুধু লেবেলটিই দেখাবে।';

  @override
  String get mediaBarFollowedFirst => 'অনুসরণ করা সিরিজ আগে';

  @override
  String get mediaBarFollowedFirstDescription =>
      'আপনি যে সিরিজগুলো শুরু করেছেন বা প্রিয় হিসেবে চিহ্নিত করেছেন, সেগুলো আগে আসবে।';

  @override
  String get moviesAndTvShows => 'সিনেমা ও টিভি শো';

  @override
  String get moviesOnly => 'শুধুমাত্র সিনেমা';

  @override
  String get tvShowsOnly => 'শুধুমাত্র টিভি শো';

  @override
  String get itemCount => 'আইটেম গণনা';

  @override
  String get noneSelected => 'কোনোটিই নির্বাচিত নয়';

  @override
  String get noneExcluded => 'কোনোটাই বাদ যায়নি';

  @override
  String get autoAdvance => 'অটো অ্যাডভান্স';

  @override
  String get autoAdvanceSlides => 'স্বয়ংক্রিয়ভাবে পরবর্তী স্লাইডে অগ্রসর হন';

  @override
  String get autoAdvanceInterval => 'অটো অ্যাডভান্স ইন্টারভাল';

  @override
  String get trailerPreview => 'ট্রেলার প্রিভিউ';

  @override
  String get autoPlayTrailers =>
      '3 সেকেন্ড পরে মিডিয়া বারে অটো-প্লে ট্রেলারগুলি৷';

  @override
  String get trailerAudio => 'ট্রেলার অডিও';

  @override
  String get enableTrailerAudio => 'মিডিয়া বারে ট্রেলারের অডিও চালু করুন';

  @override
  String get trailerVolume => 'ট্রেলারের ভলিউম';

  @override
  String get trailerVolumeDescription => 'মিডিয়া বারের ট্রেলার কত জোরে চলবে';

  @override
  String get trailerCaptions => 'ট্রেলার ক্যাপশন';

  @override
  String get trailerCaptionsDescription => 'YouTube ট্রেলারে ক্যাপশন দেখান';

  @override
  String get episodePreview => 'পর্বের পূর্বরূপ';

  @override
  String get mediaPreview => 'মিডিয়া প্রিভিউ';

  @override
  String get episodePreviewDescription =>
      'একটি 30-সেকেন্ডের ইনলাইন প্রিভিউ খেলুন ফোকাস করা, হোভার করা, বা দীর্ঘ চাপ দেওয়া কার্ড';

  @override
  String get mediaPreviewDescription =>
      'একটি 30-সেকেন্ডের ইনলাইন প্রিভিউ খেলুন ফোকাস করা, হোভার করা, বা দীর্ঘ চাপ দেওয়া কার্ড';

  @override
  String get previewAudio => 'পূর্বরূপ অডিও';

  @override
  String get enablePreviewAudio =>
      'ট্রেলার এবং পর্বের পূর্বরূপের জন্য অডিও সক্ষম করুন৷';

  @override
  String get previewVolume => 'প্রিভিউ ভলিউম';

  @override
  String get previewVolumeDescription => 'কার্ডে মিডিয়া প্রিভিউ কত জোরে চলবে';

  @override
  String get latestMedia => 'সর্বশেষ মিডিয়া';

  @override
  String get recentlyReleased => 'সম্প্রতি মুক্তি পেয়েছে';

  @override
  String get recentlyReleasedSeriesType =>
      'সম্প্রতি প্রকাশিত সিরিজ সাজানোর ধরন';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'সিরিজ, সর্বশেষ সিজন বা সর্বশেষ পর্ব প্রচারের তারিখ অনুযায়ী সম্প্রতি প্রকাশিত সিরিজের হোম সারি সাজান';

  @override
  String get myMedia => 'আমার মিডিয়া';

  @override
  String get myMediaSmall => 'আমার মিডিয়া (ছোট)';

  @override
  String get continueWatching => 'দেখা চালিয়ে যান';

  @override
  String get resumeAudio => 'অডিও পুনরায় শুরু করুন';

  @override
  String get resumeBooks => 'পুনঃসূচনা বই';

  @override
  String get activeRecordings => 'সক্রিয় রেকর্ডিং';

  @override
  String get playlists => 'প্লেলিস্ট';

  @override
  String get liveTV => 'লাইভ টিভি';

  @override
  String get favoriteChannels => 'প্রিয় চ্যানেল';

  @override
  String get resetToDefaults => 'ডিফল্টে রিসেট করুন';

  @override
  String get homeRowPosterSize => 'হোম সারি পোস্টার সাইজ';

  @override
  String get configureImageTypeForEachRow =>
      'প্রতিটি সক্রিয় হোম সারির জন্য চিত্রের প্রকার কনফিগার করুন';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'দেখা চালিয়ে যান এবং পরবর্তী আপ মার্জ করুন';

  @override
  String get combineBothRows => 'একটি একক হোম বিভাগে উভয় সারি একত্রিত করুন';

  @override
  String get continueWatchingDefaultAction => 'ডিফল্ট অ্যাকশন';

  @override
  String get continueWatchingDefaultActionDescription =>
      'দেখা চালিয়ে যান বা পরবর্তীতে তালিকা থেকে কোনো আইটেম নির্বাচন করলে কী হবে';

  @override
  String get goToDetailsScreen => 'বিস্তারিত দেখুন';

  @override
  String get playImmediately => 'এখনই চালান';

  @override
  String get nextUpMaxDays => 'পরবর্তীতে সারিতে সর্বোচ্চ দিন';

  @override
  String get nextUpMaxDaysDescription =>
      'শেষবার দেখার পর একটি সিরিজ কতক্ষণ \'পরবর্তীতে\' সারিতে থাকবে';

  @override
  String daysValue(int days) {
    return '$days দিন';
  }

  @override
  String get fullScreenRows => 'বিস্তৃত হোম সারি';

  @override
  String get fullScreenRowsDescription =>
      'প্রতি স্ক্রিনে হোম সারি ১টিতে সীমাবদ্ধ করুন';

  @override
  String get homeRowsPadding => 'সারির প্যাডিং';

  @override
  String get homeRowsPaddingDescription =>
      'হোম সারির মাঝের ফাঁকা জায়গা কাস্টমাইজ করুন';

  @override
  String get homeRowsPaddingClassic => 'ক্লাসিক সারির প্যাডিং';

  @override
  String get homeRowsPaddingModern => 'মডার্ন সারির প্যাডিং';

  @override
  String get homeRowsGenresAndStudios => 'জনরা ও স্টুডিও';

  @override
  String get homeRowsExternalLists => 'বাহ্যিক তালিকা';

  @override
  String get homeRowsStreamingServices => 'স্ট্রিমিং সার্ভিস';

  @override
  String get perRowSettings => 'প্রতি-সারি সেটিংস';

  @override
  String get autoLogin => 'স্বয়ংক্রিয় লগইন';

  @override
  String get lastUser => 'শেষ ব্যবহারকারী';

  @override
  String get currentUser => 'বর্তমান ব্যবহারকারী';

  @override
  String get alwaysAuthenticate => 'সর্বদা প্রমাণীকরণ';

  @override
  String get requirePasswordWithToken =>
      'এমনকি সঞ্চিত টোকেন সহ পাসওয়ার্ড প্রয়োজন';

  @override
  String get confirmExit => 'প্রস্থান নিশ্চিত করুন';

  @override
  String get showConfirmationBeforeExiting =>
      'প্রস্থান করার আগে নিশ্চিতকরণ দেখান';

  @override
  String get blockContentWithRatings =>
      'নিম্নলিখিত রেটিং সহ সামগ্রী ব্লক করুন:';

  @override
  String get noContentRatingsFound =>
      'এই সার্ভারে এখনও কোন বিষয়বস্তুর রেটিং পাওয়া যায়নি।';

  @override
  String get couldNotLoadServerRatings =>
      'সার্ভার রেটিং লোড করা যায়নি. শুধুমাত্র সংরক্ষিত রেটিং দেখানো হচ্ছে।';

  @override
  String get couldNotRefreshRatings =>
      'সার্ভার থেকে রেটিং রিফ্রেশ করা যায়নি. সংরক্ষিত রেটিং দেখাচ্ছে।';

  @override
  String get enablePinCode => 'পিন কোড সক্ষম করুন';

  @override
  String get pinSynced => 'PIN সিঙ্ক হয়েছে';

  @override
  String get pinResetFailed =>
      'সার্ভারের PIN মুছে ফেলা যায়নি। এটি এখনো সেট করা থাকলে সার্ভার অ্যাডমিনিস্ট্রেটরকে তা সরিয়ে দিতে বলুন।';

  @override
  String get requirePinToAccess =>
      'আপনার অ্যাকাউন্ট অ্যাক্সেস করার জন্য একটি পিন প্রয়োজন৷';

  @override
  String get changePin => 'পিন পরিবর্তন করুন';

  @override
  String get setNewPinCode => 'একটি নতুন পিন কোড সেট করুন';

  @override
  String get removePin => 'পিন সরান';

  @override
  String get removePinProtection => 'পিন কোড সুরক্ষা সরান';

  @override
  String get screensaver => 'স্ক্রিনসেভার';

  @override
  String get inAppScreensaver => 'ইন-অ্যাপ স্ক্রিনসেভার';

  @override
  String get enableBuiltInScreensaver =>
      'অন্তর্নির্মিত স্ক্রিনসেভার সক্রিয় করুন';

  @override
  String get mode => 'মোড';

  @override
  String get libraryArt => 'লাইব্রেরি আর্ট';

  @override
  String get logo => 'লোগো';

  @override
  String get clock => 'ঘড়ি';

  @override
  String get timeout => 'টাইম আউট';

  @override
  String minutesShort(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get dimmingLevel => 'ডিমিং লেভেল';

  @override
  String get screensaverDuringAudio => 'গান ও অডিওবুকের সময় দেখান';

  @override
  String get screensaverDuringAudioDescription =>
      'অডিও চলার সময় স্ক্রিনসেভার চালু হতে দিন, যাতে কভার আর্ট ঘণ্টার পর ঘণ্টা স্ক্রিনে স্থির না থাকে।';

  @override
  String get sleepAfterIdle => 'কতক্ষণ পর টিভি স্লিপে যাবে';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'কোনো বোতাম না চাপা হলে এতক্ষণ পর Moonfin বন্ধ হবে, যাতে আপনার টিভির নিজস্ব স্ক্রিনসেভার ও স্লিপ টাইমার চালু হতে পারে। বিরতিতে থাকা কিছু থাকলে তা আগে থামানো হয়, যাতে আগের অবস্থান বজায় থাকে।';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'কোনো বাটন না চাপা অবস্থায় এই সময় পার হলে স্ক্রিন আপনার Apple TV-এর নিজস্ব স্ক্রিনসেভার ও স্লিপ সেটিংসে ফিরে যাবে। Moonfin খোলাই থাকবে, তাই যেখান থেকে ছেড়েছিলেন সেখান থেকেই আবার শুরু করতে পারবেন।';

  @override
  String get maxAgeRating => 'সর্বোচ্চ বয়স রেটিং';

  @override
  String get any => 'যে কোন';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'বয়স রেটিং প্রয়োজন';

  @override
  String get onlyShowRatedContent => 'শুধুমাত্র রেট করা বিষয়বস্তু দেখান';

  @override
  String get displayClockDuringScreensaver =>
      'স্ক্রিনসেভার চলাকালীন ঘড়ি প্রদর্শন করুন';

  @override
  String get clockModeStatic => 'স্থির';

  @override
  String get clockModeBouncing => 'বাউন্সিং';

  @override
  String get screensaverGeneralSettings => 'সাধারণ সেটিংস';

  @override
  String get screensaverVisualComponents => 'ভিজ্যুয়াল উপাদান';

  @override
  String get screensaverLibraryContent => 'লাইব্রেরির কনটেন্ট';

  @override
  String get screensaverBackdrop => 'ব্যাকড্রপ';

  @override
  String get screensaverBackdropBlack => 'কালো';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'শান্ত';

  @override
  String get screensaverBackdropNeonPulse => 'নিয়ন পালস';

  @override
  String get screensaverBackdropAurora => 'অরোরা';

  @override
  String get screensaverAdditionalComponent => 'অতিরিক্ত উপাদান';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin লোগো';

  @override
  String get screensaverComponentRunner => 'রানার';

  @override
  String get screensaverComponentMovement => 'উপাদানের চলাচল';

  @override
  String get screensaverComponentPosition => 'উপাদানের অবস্থান';

  @override
  String get screensaverComponentSize => 'উপাদানের আকার';

  @override
  String get screensaverSourceLibrariesDefault => 'সব (ডিফল্ট)';

  @override
  String get rottenTomatoesCritics => 'পচা টমেটো (সমালোচক)';

  @override
  String get rottenTomatoesAudience => 'পচা টমেটো (শ্রোতা)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'মেটাক্রিটিক';

  @override
  String get metacriticUser => 'মেটাক্রিটিক (ব্যবহারকারী)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'লেটারবক্সডি';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'অ্যানিলিস্ট';

  @override
  String get communityRating => 'সম্প্রদায় রেটিং';

  @override
  String get ratings => 'রেটিং';

  @override
  String get additionalRatings => 'অতিরিক্ত রেটিং';

  @override
  String get mdblistWatchingNow => 'MDBList-এ দেখছেন';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count জন দেখছেন';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users জন এখন দেখছেন · $movies মুভি · $shows শো';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users জন আজ দেখেছেন · $movies মুভি · $shows শো';
  }

  @override
  String get showMdbListAndTmdbRatings => 'MDBList এবং TMDB রেটিং দেখান';

  @override
  String get ratingLabels => 'রেটিং লেবেল';

  @override
  String get showLabelsNextToIcons => 'রেটিং আইকনগুলির পাশে লেবেলগুলি দেখান৷';

  @override
  String get ratingBadges => 'রেটিং ব্যাজ';

  @override
  String get showDecorativeBadges => 'রেটিং পিছনে আলংকারিক ব্যাজ দেখান';

  @override
  String get episodeRatings => 'পর্ব রেটিং';

  @override
  String get showRatingsOnEpisodes => 'পৃথক পর্বে রেটিং দেখান';

  @override
  String get ratingSources => 'রেটিং সূত্র';

  @override
  String get ratingSourcesDescription =>
      'অ্যাপ্লিকেশান জুড়ে দেখানো রেটিং উত্সগুলি সক্ষম করুন এবং পুনরায় সাজান৷';

  @override
  String get pluginDetected => 'প্লাগইন শনাক্ত হয়েছে';

  @override
  String get pluginNotDetected => 'প্লাগইন সনাক্ত করা যায়নি';

  @override
  String get pluginNotDetectedDescription =>
      'সার্ভার প্লাগইন বর্তমানে সনাক্ত করা হয়নি. স্থানীয় সেটিংস এখনও তাদের সংরক্ষিত মান বা বিল্ট-ইন ডিফল্ট ব্যবহার করে।';

  @override
  String get moonbaseAddress => 'Moonbase ঠিকানা';

  @override
  String get pluginConnected => 'সংযুক্ত';

  @override
  String pluginConnectedVersion(String version) {
    return 'সংযুক্ত, সংস্করণ $version';
  }

  @override
  String get pluginSyncOn => 'সিঙ্ক চালু';

  @override
  String get pluginSyncOff => 'সিঙ্ক বন্ধ';

  @override
  String get syncProfileDescription =>
      'অন্যটি বেছে না নেওয়া পর্যন্ত এই ডিভাইসটি আপনার নির্বাচিত প্রোফাইলের সাথে সিঙ্ক থাকবে।';

  @override
  String get profileAppliesEverywhere => 'সব জায়গায় প্রযোজ্য';

  @override
  String get profileOverridesGlobal => 'গ্লোবাল সেটিংস ওভাররাইড করে';

  @override
  String get profileThisDevice => 'এই ডিভাইস';

  @override
  String get profileLoad => 'লোড করুন';

  @override
  String get profileLoadSubtitle => 'সার্ভার থেকে এই ডিভাইসে';

  @override
  String get profileSaveSubtitle => 'এই ডিভাইস থেকে সার্ভারে';

  @override
  String resetNamedProfile(String profile) {
    return '$profile প্রোফাইল রিসেট করুন';
  }

  @override
  String get recentRequests => 'সাম্প্রতিক অনুরোধ';

  @override
  String get recentlyAdded => 'সম্প্রতি যোগ করা হয়েছে';

  @override
  String get trending => 'প্রবণতা';

  @override
  String get popularMovies => 'জনপ্রিয় সিনেমা';

  @override
  String get movieGenres => 'সিনেমার ধরন';

  @override
  String get upcomingMovies => 'আসন্ন সিনেমা';

  @override
  String get studios => 'স্টুডিও';

  @override
  String get popularSeries => 'জনপ্রিয় সিরিজ';

  @override
  String get seriesGenres => 'সিরিজ জেনারস';

  @override
  String get upcomingSeries => 'আসন্ন সিরিজ';

  @override
  String get networks => 'নেটওয়ার্ক';

  @override
  String get tags => 'ট্যাগ';

  @override
  String get genresAndTags => 'জনরা ও ট্যাগ';

  @override
  String get seerrDiscoveryRows => 'Seerr ডিসকভারি সারি';

  @override
  String get seerrDiscoverSliders => 'Seerr আবিষ্কার স্লাইডার';

  @override
  String get yourWatchlist => 'আপনার দেখার তালিকা';

  @override
  String get resetRowsToDefaults => 'সারি ডিফল্টে রিসেট করুন';

  @override
  String get enableSeerr => 'Seerr সক্ষম করুন';

  @override
  String get showSeerrInNavigation =>
      'নেভিগেশনে Seerr দেখান (সার্ভার প্লাগইন প্রয়োজন)';

  @override
  String get seerrUnavailable =>
      'অনুপলব্ধ কারণ সার্ভার প্লাগইন Seerr সমর্থন অক্ষম করা হয়েছে৷';

  @override
  String get nsfwFilter => 'NSFW ফিল্টার';

  @override
  String get hideAdultContent => 'ফলাফলে প্রাপ্তবয়স্কদের সামগ্রী লুকান';

  @override
  String get showMissingCollectionItems => 'সংগ্রহের অনুপস্থিত আইটেম দেখান';

  @override
  String get showMissingCollectionItemsDesc =>
      'সংগ্রহ পৃষ্ঠায় অনুপস্থিত আইটেমগুলো অন্তর্ভুক্ত করুন';

  @override
  String get showSeerrAvailabilityBadges => 'Seerr উপলব্ধতার ব্যাজ দেখান';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'অ্যাপজুড়ে পোস্টার ও সিজনে Seerr স্ট্যাটাস দেখান';

  @override
  String get seerrBadgeStyle => 'ব্যাজ স্টাইল';

  @override
  String get seerrBadgeStyleDescription =>
      'ব্যাজ পোস্টারের এক কোণে Seerr-এর ডট দেখায়। ব্যানার পোস্টারের ওপর জুড়ে স্ট্যাটাসটি দেখায়।';

  @override
  String get seerrBadgeStyleBadge => 'ব্যাজ';

  @override
  String get seerrNotificationsSection => 'বিজ্ঞপ্তি';

  @override
  String get seerrNotifyNewRequestsTitle => 'নতুন অনুরোধের বিজ্ঞপ্তি';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'কেউ অনুরোধ জমা দিলে আমাকে জানান';

  @override
  String get seerrNotifyLibraryAddedTitle => 'অনুরোধের আপডেট';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'অনুমোদিত, প্রত্যাখ্যাত এবং লাইব্রেরিতে যোগ হওয়া';

  @override
  String get seerrNotifyIssuesTitle => 'ইস্যুর আপডেট';

  @override
  String get seerrNotifyIssuesSubtitle => 'নতুন ইস্যু, উত্তর এবং সমাধান';

  @override
  String get seerrNotifyNewMediaTitle => 'নতুন মিডিয়া যোগ হয়েছে';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'সার্ভার লাইব্রেরিতে নতুন কিছু যোগ হলে';

  @override
  String get seerrTestNotification => 'টেস্ট নোটিফিকেশন পাঠান';

  @override
  String get seerrTestNotificationDesc =>
      'অ্যাপের ভেতরে ও ব্যাকগ্রাউন্ডে পুশ ডেলিভারি যাচাই করুন';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি ডিভাইসে',
      one: '$countStringটি ডিভাইসে',
    );
    return '$_temp0 পাঠানো হয়েছে।';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'ইন-অ্যাপ নোটিফিকেশন পাঠানো হয়েছে। সার্ভার পুশ চালু নেই।';

  @override
  String get seerrTestNotificationFailed => 'টেস্ট নোটিফিকেশন পাঠানো যায়নি';

  @override
  String get seerrPushServerStatus => 'সার্ভার পুশ';

  @override
  String get seerrPushDeviceStatus => 'ডিভাইস পুশ';

  @override
  String get seerrPushDeviceRegistered => 'নিবন্ধিত';

  @override
  String get seerrPushDeviceNotRegistered => 'নিবন্ধিত নয়';

  @override
  String get notificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get notificationsSettingsSubtitle =>
      'সার্ভারের অ্যালার্ট, নীরব সময় ও ইতিহাস';

  @override
  String get notificationsSeerrLink =>
      'কোন অনুরোধ, সমস্যা ও লাইব্রেরির অ্যালার্ট পাবেন তা বেছে নিন';

  @override
  String get notificationsLibrarySection => 'লাইব্রেরি';

  @override
  String get notificationsNewEpisodes => 'নতুন পর্বসমূহ';

  @override
  String get notificationsNewEpisodesDescription =>
      'মুভির ক্ষেত্রে সবসময় নোটিফিকেশন পাঠানো হয়। আপনি যে শো প্রিয় হিসেবে চিহ্নিত করেছেন বা দেখা শুরু করেছেন, সেগুলো আপনার দেখা শো।';

  @override
  String get notificationsNewEpisodesAll => 'সব শো';

  @override
  String get notificationsNewEpisodesWatching => 'শুধু আমার দেখা শো';

  @override
  String get notificationsRecordings => 'রেকর্ডিং';

  @override
  String get notificationsRecordingsSubtitle =>
      'আপনার নির্ধারিত কোনো রেকর্ডিং শেষ হলে বা ব্যর্থ হলে';

  @override
  String get notificationsOtherSection => 'অন্যান্য';

  @override
  String get quietHours => 'নীরব সময়';

  @override
  String get quietHoursSubtitle =>
      'ফোনের নোটিফিকেশন আটকে রেখে নীরব সময় শেষে একটি সারাংশ পাঠান';

  @override
  String get quietHoursStart => 'শুরু';

  @override
  String get quietHoursEnd => 'শেষ';

  @override
  String get notificationHistory => 'নোটিফিকেশনের ইতিহাস';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি অপঠিত',
      one: '$countStringটি অপঠিত',
      zero: 'অপঠিত কিছু নেই',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'এখনো কোনো নোটিফিকেশন নেই';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি ডিভাইসে',
      one: '$countStringটি ডিভাইসে',
    );
    return '$_temp0 পাঠানো হয়েছে।';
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
      other: '$countStringটি ডিভাইস আর নিবন্ধিত নেই, তাই সরিয়ে দেওয়া হয়েছে।',
      one: '$countStringটি ডিভাইস আর নিবন্ধিত নেই, তাই সরিয়ে দেওয়া হয়েছে।',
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
      other: '$countStringটি ডিভাইসে পৌঁছানো যায়নি।',
      one: '$countStringটি ডিভাইসে পৌঁছানো যায়নি।',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'ইন-অ্যাপ নোটিফিকেশন পাঠানো হয়েছে। পুশের জন্য কোনো ডিভাইস নিবন্ধিত নেই।';

  @override
  String get notificationChannelGeneral => 'সাধারণ';

  @override
  String get notificationChannelRequests => 'নতুন অনুরোধ';

  @override
  String get notificationChannelRequestUpdates => 'অনুরোধের আপডেট';

  @override
  String get notificationChannelIssues => 'ইস্যু';

  @override
  String get notificationChannelNewMedia => 'নতুন মিডিয়া';

  @override
  String get notificationChannelReminders => 'রিমাইন্ডার';

  @override
  String get notificationChannelMessages => 'সার্ভারের বার্তা';

  @override
  String get notificationChannelWatchParty => 'ওয়াচ পার্টি';

  @override
  String get notificationChannelRecordings => 'রেকর্ডিং';

  @override
  String loggedInAs(String username) {
    return 'লগ ইন করেছেন: $username';
  }

  @override
  String get discoverRows => 'Seerr ডিসকভারি পেজ';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr-এর মূল পেজে যে সারিগুলো দেখতে চান সেগুলো চালু করুন। ক্রম বদলাতে টেনে নিন। কাস্টম ক্রম Moonbase-এর সাথে সিঙ্ক হয়।';

  @override
  String get discoverRowsDescription =>
      'Seerr-এর মূল পেজে যে সারিগুলো দেখতে চান সেগুলো চালু করুন। ক্রম বদলাতে টেনে নিন। কাস্টম ক্রম Moonbase-এর সাথে সিঙ্ক হয়।';

  @override
  String get enabled => 'সক্রিয়';

  @override
  String get hidden => 'লুকানো';

  @override
  String get aboutTitle => 'সম্পর্কে';

  @override
  String versionValue(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get openSourceLicenses => 'ওপেন সোর্স লাইসেন্স';

  @override
  String get sourceCode => 'সোর্স কোড';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'এখন আপডেটের জন্য চেক করুন';

  @override
  String get checksLatestDesktopRelease =>
      'এই প্ল্যাটফর্মের জন্য সর্বশেষ ডেস্কটপ রিলিজ পরীক্ষা করে';

  @override
  String get youAreUpToDate => 'আপনি আপ টু ডেট.';

  @override
  String get couldNotCheckForUpdates =>
      'এই মুহূর্তে আপডেটের জন্য চেক করা যায়নি.';

  @override
  String get noCompatibleUpdate =>
      'এই প্ল্যাটফর্মের জন্য কোনো সামঞ্জস্যপূর্ণ আপডেট প্যাকেজ পাওয়া যায়নি।';

  @override
  String get updateChecksNotSupported =>
      'এই প্ল্যাটফর্মে আপডেট চেক সমর্থিত নয়।';

  @override
  String get updateNotificationsDisabled =>
      'আপডেট বিজ্ঞপ্তি নিষ্ক্রিয় করা হয়েছে.';

  @override
  String get pleaseWaitBeforeChecking =>
      'অনুগ্রহ করে আবার চেক করার আগে অপেক্ষা করুন।';

  @override
  String get latestUpdateAlreadyShown =>
      'সর্বশেষ আপডেট ইতিমধ্যে দেখানো হয়েছে.';

  @override
  String get updateAvailable => 'আপডেট উপলব্ধ।';

  @override
  String updateAvailableVersion(String version) {
    return 'আপডেট উপলব্ধ: v$version';
  }

  @override
  String get updateNotifications => 'আপডেট বিজ্ঞপ্তি';

  @override
  String get showWhenUpdatesAvailable => 'আপডেট উপলব্ধ হলে দেখান';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version উপলব্ধ';
  }

  @override
  String get readReleaseNotes => 'রিলিজ নোট পড়ুন';

  @override
  String get downloadingUpdate => 'আপডেট ডাউনলোড হচ্ছে...';

  @override
  String get updateDownloadFailed =>
      'আপডেট ডাউনলোড ব্যর্থ হয়েছে. আবার চেষ্টা করুন.';

  @override
  String get openReleasesPage => 'রিলিজ পৃষ্ঠা খুলুন';

  @override
  String get navigation => 'নেভিগেশন';

  @override
  String get watchedIndicatorsBackdrops => 'প্রেক্ষিত সূচক, ব্যাকড্রপ';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'ফোকাস রঙ, দেখা সূচক, ব্যাকড্রপ';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar শৈলী, টুলবার বোতাম, চেহারা';

  @override
  String get featuredContentAppearance => 'বৈশিষ্ট্যযুক্ত বিষয়বস্তু, চেহারা';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'ইমেজ ক্যাশের সীমা';

  @override
  String get clearImageCache => 'ইমেজ ক্যাশ পরিষ্কার করুন';

  @override
  String get imageCacheCleared => 'ইমেজ ক্যাশ পরিষ্কার করা হয়েছে';

  @override
  String get clear => 'সাফ করুন';

  @override
  String get browse => 'ব্রাউজ করুন';

  @override
  String get noResults => 'কোনো ফলাফল নেই';

  @override
  String get seerrAvailableStatus => 'পাওয়া যায়';

  @override
  String get seerrRequestedStatus => 'অনুরোধ করেছেন';

  @override
  String get seerrDownloading => 'ডাউনলোড হচ্ছে';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'ডাউনলোড হচ্ছে · $done / $total';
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
    return 'ডাউনলোড হচ্ছে · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ইমপোর্ট হচ্ছে';

  @override
  String get seerrWaitingForImport => 'ডাউনলোড সম্পন্ন, ইম্পোর্টের অপেক্ষায়';

  @override
  String get seerrDownloadStalled => 'আটকে গেছে';

  @override
  String get seerrDownloadFailed => 'ডাউনলোড ব্যর্থ হয়েছে';

  @override
  String get seerrImportBlocked => 'ইম্পোর্ট অবরুদ্ধ';

  @override
  String get seerrNotFoundYet => 'এখনো পাওয়া যায়নি';

  @override
  String get seerrSearchingIndexers => 'ইনডেক্সার অনুসন্ধান করা হচ্ছে';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'এখনো পাওয়া যায়নি · অনুসন্ধান: $when';
  }

  @override
  String get seerrNotAvailableYet => 'এখনো উপলব্ধ নয়';

  @override
  String seerrAvailableOn(String date) {
    return 'উপলব্ধ: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'পরবর্তী পর্ব: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'অন্য রিলিজ নিন';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service ডাউনলোড ক্লায়েন্ট থেকে $release সরিয়ে দেবে, এটি যেন আবার ডাউনলোড না হয় সেজন্য ব্লক করবে এবং অন্য একটি রিলিজ খুঁজবে।';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'সরানো হয়েছে। $service অন্য একটি রিলিজ খুঁজছে।';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'ডাউনলোডটি সরানো যায়নি';

  @override
  String itemsCount(int count) {
    return '$count আইটেম';
  }

  @override
  String get seerrSettings => 'Seerr সেটিংস';

  @override
  String get requestMore => 'আরো অনুরোধ';

  @override
  String get requestMore4k => '4K-তে আরও অনুরোধ করুন';

  @override
  String get request => 'অনুরোধ';

  @override
  String get request4k => '4K অনুরোধ করুন';

  @override
  String get requested4k => '4K অনুরোধ করা হয়েছে';

  @override
  String get cancelRequest => 'অনুরোধ বাতিল করুন';

  @override
  String get cancelRequest4k => '4K অনুরোধ বাতিল করুন';

  @override
  String get playInMoonfin => 'Moonfin এ খেলুন';

  @override
  String get requestedByLabel => 'অনুরোধকারী';

  @override
  String requestedByName(String name) {
    return '$name দ্বারা অনুরোধ করা হয়েছে';
  }

  @override
  String get manageRequests => 'অনুরোধ পরিচালনা করুন';

  @override
  String get watchlist => 'দেখার তালিকা';

  @override
  String get onWatchlist => 'দেখার তালিকায় আছে';

  @override
  String get approve => 'অনুমোদন করুন';

  @override
  String get declineAction => 'প্রত্যাখ্যান';

  @override
  String get similar => 'অনুরূপ';

  @override
  String get recommendations => 'সুপারিশ';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\"-এর অনুরোধ বাতিল করবেন?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" এর জন্য $count অনুরোধগুলি বাতিল করবেন?';
  }

  @override
  String get keep => 'রাখা';

  @override
  String get removeRequest => 'অনুরোধ সরিয়ে দিন';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\"-এর জন্য আপনার ব্যর্থ অনুরোধটি মুছে ফেলা হবে। আপনি পরে আবার অনুরোধ করতে পারবেন।';
  }

  @override
  String get removeFailedRequestRefused =>
      'অনুরোধটি সরানো যায়নি। এটি আবার চেষ্টা করা হয়েছে, অথবা এর কিছু অংশ চলে এসেছে।';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '\"$title\"-এর জন্য $name-এর ব্যর্থ অনুরোধটি মুছে ফেলা হবে। তিনি পরে আবার অনুরোধ করতে পারবেন।';
  }

  @override
  String get removeFailedRequestError =>
      'অনুরোধটি সরানো যায়নি। আবার চেষ্টা করুন।';

  @override
  String get itemNotFoundInLibrary =>
      'আপনার Moonfin লাইব্রেরিতে আইটেম পাওয়া যায়নি';

  @override
  String get errorSearchingLibrary => 'লাইব্রেরি অনুসন্ধানে ত্রুটি৷';

  @override
  String budgetAmount(String amount) {
    return 'বাজেট: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'আয়: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'অনুরোধ $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type অনুরোধ করুন';
  }

  @override
  String get submitRequest => 'অনুরোধ জমা দিন';

  @override
  String get allSeasons => 'সব ঋতু';

  @override
  String get seerrSeriesContinuing =>
      'সিরিজ চলছে · ভবিষ্যতের সিজন অনুরোধ করা যাবে';

  @override
  String get seerrSeriesMatchDescription =>
      'সিরিজটি স্বয়ংক্রিয়ভাবে মেলানো যায়নি। নিচ থেকে সঠিকটি বেছে নিন।';

  @override
  String get seerrSeriesNoMatch =>
      'এই সিরিজের কোনো মিল পাওয়া যায়নি, তাই এটি অনুরোধ করা যাবে না।';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr এই সিরিজের কোনো মিল খুঁজে পায়নি অথবা সংযোগ করা যায়নি। আবার চেষ্টা করুন, অথবা Seerr-এ সিরিজটি যাচাই করুন।';

  @override
  String get advancedOptions => 'উন্নত বিকল্প';

  @override
  String get noServiceServersConfigured =>
      'কোনো সার্ভিস সার্ভার কনফিগার করা নেই';

  @override
  String get server => 'সার্ভার';

  @override
  String get qualityProfile => 'গুণমান প্রোফাইল';

  @override
  String get rootFolder => 'রুট ফোল্ডার';

  @override
  String get showMore => 'আরও দেখান';

  @override
  String get appearances => 'উপস্থিতি';

  @override
  String get crewSection => 'ক্রু';

  @override
  String get noRequests => 'কোন অনুরোধ নেই';

  @override
  String get pendingStatus => 'মুলতুবি';

  @override
  String get declinedStatus => 'অস্বীকার করেছে';

  @override
  String get partiallyAvailable => 'আংশিকভাবে উপলব্ধ';

  @override
  String get downloadingStatus => 'ডাউনলোড হচ্ছে';

  @override
  String get approvedStatus => 'অনুমোদিত';

  @override
  String get notRequestedStatus => 'অনুরোধ করা হয়নি';

  @override
  String get blocklistedStatus => 'ব্লকলিস্টেড';

  @override
  String get deletedStatus => 'মুছে ফেলা হয়েছে';

  @override
  String get failedStatus => 'ব্যর্থ';

  @override
  String get processingStatus => 'প্রক্রিয়াধীন';

  @override
  String modifiedByName(String name) {
    return '$name পরিবর্তন করেছেন';
  }

  @override
  String get completedStatus => 'সম্পন্ন';

  @override
  String get requestErrorDuplicate => 'এই টাইটেলটি ইতিমধ্যে অনুরোধ করা হয়েছে';

  @override
  String get requestErrorQuota => 'অনুরোধের সীমা শেষ';

  @override
  String get requestErrorBlocklisted => 'এই টাইটেলটি ব্লকলিস্টে আছে';

  @override
  String get requestErrorNoSeasons => 'অনুরোধ করার মতো আর কোনো সিজন নেই';

  @override
  String get requestErrorPermission => 'এই অনুরোধ করার অনুমতি আপনার নেই';

  @override
  String get seerrRequestsTitle => 'অনুরোধ';

  @override
  String get seerrIssuesTitle => 'ইস্যু';

  @override
  String get sortNewest => 'নতুন';

  @override
  String get sortLastModified => 'সর্বশেষ পরিবর্তিত';

  @override
  String get noIssues => 'কোনো ইস্যু নেই';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limitটির মধ্যে $remainingটি মুভি অনুরোধ বাকি';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limitটির মধ্যে $remainingটি সিজন অনুরোধ বাকি';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name-এর অংশ';
  }

  @override
  String get viewCollection => 'কালেকশন দেখুন';

  @override
  String get requestCollection => 'কালেকশন অনুরোধ করুন';

  @override
  String requestMoviesCount(int count) {
    return '$countটি মুভি অনুরোধ করুন';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$totalটির মধ্যে $currentটি অনুরোধ করা হচ্ছে...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$countটি মুভি অনুরোধ করা হয়েছে';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$totalটির মধ্যে $okটি মুভি অনুরোধ করা হয়েছে';
  }

  @override
  String get reportIssue => 'ইস্যু রিপোর্ট করুন';

  @override
  String get issueTypeVideo => 'ভিডিও';

  @override
  String get issueTypeAudio => 'অডিও';

  @override
  String get issueTypeMetadata => 'বিবরণ বা আর্টওয়ার্ক';

  @override
  String get issueTypeVersion => 'ভুল ভার্সন বা সংস্করণ';

  @override
  String get issueDetailsOptional => 'বিবরণ (ঐচ্ছিক)';

  @override
  String get issueDetailsRequiredHint =>
      '“অন্যান্য” হিসেবে রিপোর্ট করতে সমস্যাটি বর্ণনা করুন।';

  @override
  String issueDetailsTooLong(int max) {
    return '$max বা তার কম অক্ষর ব্যবহার করুন।';
  }

  @override
  String get issueReportPrivate =>
      'শুধু আপনি এবং অ্যাডমিনরা আপনার রিপোর্ট দেখতে পারবেন।';

  @override
  String get issueReportSharedWithTracker =>
      'Silo-তে শুধু আপনি এবং অ্যাডমিনরা আপনার রিপোর্ট দেখতে পারবেন। এটি আপনার নামসহ অ্যাডমিনদের ব্যবহৃত ইস্যু ট্র্যাকারেও পাঠানো হয়।';

  @override
  String get issueReported => 'সমস্যা রিপোর্ট করা হয়েছে';

  @override
  String get issueStatusDismissed => 'খারিজ';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিপোর্ট',
      one: '$countটি রিপোর্ট',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name এবং আরও $count জন রিপোর্ট করেছেন';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'মন্তব্যগুলো আপনার সার্ভারের অ্যাডমিনদের ব্যবহৃত ইস্যু ট্র্যাকারেও যায়।';

  @override
  String get withdrawIssueAction => 'সমস্যা প্রত্যাহার করুন';

  @override
  String get withdrawIssueConfirm =>
      'এই সমস্যাটি প্রত্যাহার করবেন? আপনার রিপোর্ট ও মন্তব্য মুছে ফেলা হবে।';

  @override
  String get deleteSiloIssueConfirm =>
      'এই সমস্যাটি মুছে ফেলবেন? এর রিপোর্ট ও টাইমলাইন মুছে ফেলা হবে। ইস্যু ট্র্যাকারে থাকা যেকোনো কপি রয়ে যাবে।';

  @override
  String get issueReportDisabled => 'এই সার্ভারে সমস্যা রিপোর্ট করা বন্ধ আছে।';

  @override
  String get issueReportUnavailable => 'এই টাইটেলটি আর আপনার জন্য উপলব্ধ নেই।';

  @override
  String get issueReportQuota =>
      'আপনার অনেকগুলো অমীমাংসিত সমস্যা আছে। কয়েকটি সমাধান হলে আরও রিপোর্ট করতে পারবেন।';

  @override
  String get issueReportLater =>
      'আপনি এখন আর কোনো সমস্যা রিপোর্ট করতে পারবেন না। পরে আবার চেষ্টা করুন।';

  @override
  String get issueReportFailed =>
      'সমস্যাটি রিপোর্ট করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get issueActionFailed =>
      'সমস্যাটি আপডেট করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get whatsWrong => 'সমস্যাটি কী?';

  @override
  String get allEpisodes => 'সব পর্ব';

  @override
  String get episode => 'পর্ব';

  @override
  String get openStatus => 'খোলা';

  @override
  String get resolvedStatus => 'সমাধান হয়েছে';

  @override
  String get resolveAction => 'সমাধান করুন';

  @override
  String get reopenAction => 'আবার খুলুন';

  @override
  String reportedByName(String name) {
    return '$name রিপোর্ট করেছেন';
  }

  @override
  String commentsCount(int count) {
    return '$countটি মন্তব্য';
  }

  @override
  String get addComment => 'একটি মন্তব্য যোগ করুন';

  @override
  String get deleteIssueConfirm => 'এই ইস্যুটি মুছবেন?';

  @override
  String get submitReport => 'রিপোর্ট জমা দিন';

  @override
  String get tmdbScore => 'TMDB স্কোর';

  @override
  String get releaseDateLabel => 'মুক্তির তারিখ';

  @override
  String get firstAirDateLabel => 'প্রথম এয়ারের তারিখ';

  @override
  String get revenueLabel => 'রাজস্ব';

  @override
  String get runtimeLabel => 'রানটাইম';

  @override
  String get budgetLabel => 'বাজেট';

  @override
  String get originalLanguageLabel => 'মূল ভাষা';

  @override
  String get seasonsLabel => 'সিজন';

  @override
  String get episodesLabel => 'পর্বগুলি';

  @override
  String get access => 'অ্যাক্সেস';

  @override
  String get add => 'যোগ করুন';

  @override
  String get address => 'ঠিকানা';

  @override
  String get analytics => 'বিশ্লেষণ';

  @override
  String get catalog => 'ক্যাটালগ';

  @override
  String get content => 'বিষয়বস্তু';

  @override
  String get copy => 'কপি';

  @override
  String get create => 'তৈরি করুন';

  @override
  String get disable => 'নিষ্ক্রিয় করুন';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get edit => 'সম্পাদনা করুন';

  @override
  String get encoding => 'এনকোডিং';

  @override
  String get error => 'ত্রুটি';

  @override
  String get forward => 'ফরোয়ার্ড';

  @override
  String get general => 'সাধারণ';

  @override
  String get go => 'যাও';

  @override
  String get install => 'ইনস্টল করুন';

  @override
  String get installed => 'ইনস্টল করা হয়েছে';

  @override
  String get interval => 'ব্যবধান';

  @override
  String get name => 'নাম';

  @override
  String get networking => 'নেটওয়ার্কিং';

  @override
  String get next => 'পরবর্তী';

  @override
  String get path => 'পথ';

  @override
  String get paused => 'বিরতি দেওয়া হয়েছে';

  @override
  String get permissions => 'অনুমতি';

  @override
  String get processing => 'প্রক্রিয়াকরণ';

  @override
  String get profile => 'প্রোফাইল';

  @override
  String get provider => 'প্রদানকারী';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get remote => 'রিমোট';

  @override
  String get rename => 'নাম পরিবর্তন করুন';

  @override
  String get revoke => 'প্রত্যাহার করুন';

  @override
  String get role => 'ভূমিকা';

  @override
  String get root => 'রুট';

  @override
  String get run => 'চালান';

  @override
  String get search => 'অনুসন্ধান';

  @override
  String get select => 'নির্বাচন করুন';

  @override
  String get send => 'পাঠান';

  @override
  String get sessions => 'সেশন';

  @override
  String get set => 'সেট';

  @override
  String get status => 'স্ট্যাটাস';

  @override
  String get stop => 'থামান';

  @override
  String get streaming => 'স্ট্রিমিং';

  @override
  String get time => 'সময়';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'আনইনস্টল করুন';

  @override
  String get up => 'উপরে';

  @override
  String get update => 'আপডেট';

  @override
  String get upload => 'আপলোড করুন';

  @override
  String get unmute => 'আনমিউট করুন';

  @override
  String get mute => 'মিউট';

  @override
  String get branding => 'ব্র্যান্ডিং';

  @override
  String get adminDrawerDashboard => 'ড্যাশবোর্ড';

  @override
  String get adminDrawerAnalytics => 'বিশ্লেষণ';

  @override
  String get adminDrawerSettings => 'সেটিংস';

  @override
  String get adminDrawerBranding => 'ব্র্যান্ডিং';

  @override
  String get adminDrawerUsers => 'ব্যবহারকারীদের';

  @override
  String get adminDrawerLibraries => 'লাইব্রেরি';

  @override
  String get adminDrawerDisplay => 'ডিসপ্লে';

  @override
  String get adminDrawerMetadata => 'মেটাডেটা';

  @override
  String get adminDrawerNfo => 'NFO সেটিংস';

  @override
  String get adminDrawerTranscoding => 'ট্রান্সকোডিং';

  @override
  String get adminDrawerResume => 'পুনরায় শুরু';

  @override
  String get adminDrawerStreaming => 'স্ট্রিমিং';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'ডিভাইস';

  @override
  String get adminDrawerActivity => 'কার্যকলাপ';

  @override
  String get adminDrawerNetworking => 'নেটওয়ার্কিং';

  @override
  String get adminDrawerApiKeys => 'API কী';

  @override
  String get adminDrawerBackups => 'ব্যাকআপ';

  @override
  String get adminDrawerLogs => 'লগ';

  @override
  String get adminDrawerScheduledTasks => 'নির্ধারিত কাজ';

  @override
  String get adminDrawerPlugins => 'প্লাগইন';

  @override
  String get adminDrawerRepositories => 'ভান্ডার';

  @override
  String get adminDrawerLiveTv => 'লাইভ টিভি';

  @override
  String get adminExitTooltip => 'অ্যাডমিন থেকে প্রস্থান করুন';

  @override
  String get adminPremiereNoteLiveTv =>
      'লাইভ টিভির জন্য Emby Premiere প্রয়োজন। এটি ছাড়া সার্ভার কোনো চ্যানেল ইমপোর্ট করে না বা কিছু রেকর্ড করে না।';

  @override
  String get adminPremiereNoteBackups =>
      'ট্রায়াল শেষ হলে Backup & Restore-এর জন্য Emby Premiere প্রয়োজন।';

  @override
  String get adminGeneralRunAtStartup => 'স্টার্টআপে সার্ভার চালু করুন';

  @override
  String get adminGeneralLaunchWebApp =>
      'সার্ভার চালু হলে ব্রাউজারে ওয়েব অ্যাপ খুলুন';

  @override
  String get adminGeneralBannerText => 'হোম স্ক্রিন ব্যানার টেক্সট';

  @override
  String get adminGeneralBannerTextHelp =>
      'প্রতিটি ব্যবহারকারীর হোম স্ক্রিনে দেখানো হবে';

  @override
  String get adminGeneralSectionMaintenance => 'রক্ষণাবেক্ষণ মোড';

  @override
  String get adminGeneralMaintenanceMode => 'সার্ভারকে রক্ষণাবেক্ষণ মোডে রাখুন';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'ব্যবহারকারীরা শুধু রক্ষণাবেক্ষণ বার্তাটি দেখতে পাবেন।';

  @override
  String get adminGeneralMaintenanceMessage => 'রক্ষণাবেক্ষণ বার্তা';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'প্রতিটি ব্যবহারকারীর ভাষায় সাধারণ একটি বার্তা দেখাতে এটি ফাঁকা রাখুন।';

  @override
  String get adminGeneralSectionUpdates => 'স্বয়ংক্রিয় আপডেট';

  @override
  String get adminGeneralAutoUpdate => 'সার্ভার স্বয়ংক্রিয়ভাবে আপডেট করুন';

  @override
  String get adminGeneralAutoRestart =>
      'আপডেট প্রয়োগ করতে স্বয়ংক্রিয়ভাবে রিস্টার্ট করুন';

  @override
  String get adminGeneralAutoRestartHelp =>
      'কোনো ব্যবহারকারী সক্রিয় না থাকলেই শুধু সার্ভার রিস্টার্ট হবে।';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'সিস্টেম ইভেন্টের পর ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 দিনের ফ্রি ট্রায়ালের পর Emby Premiere প্রয়োজন';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby তার Backup & Restore প্লাগইনের মাধ্যমে ব্যাকআপ নেয়।';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore প্লাগইনটি ইনস্টল করা নেই। এই সার্ভারের ব্যাকআপ নিতে প্লাগইন ক্যাটালগ থেকে এটি ইনস্টল করুন।';

  @override
  String get adminEmbyBackupNow => 'এখনই ব্যাকআপ নিন';

  @override
  String get adminEmbyFullBackup => 'সম্পূর্ণ ব্যাকআপ';

  @override
  String get adminEmbyLightBackups => 'ডেটাবেস ব্যাকআপ';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name রিস্টোর করবেন? এটি এই সার্ভারের লাইব্রেরি, সেটিংস, ব্যবহারকারী ও পাসওয়ার্ড প্রতিস্থাপন করবে এবং কাজ শেষে সার্ভার বন্ধ হয়ে যাবে। আপনাকে নিজে এটি আবার চালু করতে হতে পারে।';
  }

  @override
  String get adminEmbyRestoreServerId => 'সার্ভার ID রিস্টোর করুন';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'একই ব্যাকআপ একাধিক সার্ভারে রিস্টোর করার সময় এটি বন্ধ রাখুন।';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'রিস্টোর সম্পন্ন হয়েছে এবং সার্ভার বন্ধ হচ্ছে। নিজে থেকে রিস্টার্ট না হলে এটি আবার চালু করুন।';

  @override
  String get adminHiddenRemotely =>
      'দূর থেকে সংযুক্ত থাকলে লগইন স্ক্রিন থেকে লুকান';

  @override
  String get adminHiddenFromUnusedDevices =>
      'যেসব ডিভাইসে কখনো সাইন ইন করা হয়নি সেগুলোর লগইন স্ক্রিন থেকে লুকান';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'এই ব্যবহারকারী একসাথে কতটি ভিডিও চালাতে পারবেন তা সীমাবদ্ধ করে।';

  @override
  String get adminUnlimited => 'সীমাহীন';

  @override
  String get adminAutoRemoteQuality => 'স্বয়ংক্রিয় রিমোট কোয়ালিটি (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'প্লেয়ারে স্বয়ংক্রিয় কোয়ালিটি সেট করা থাকলে দূর থেকে সংযোগের সময় এটি ব্যবহৃত হয়। স্বয়ংক্রিয়ভাবে নির্ণয় করতে ফাঁকা রাখুন।';

  @override
  String get adminAllowCameraUpload => 'ক্যামেরা আপলোডের অনুমতি দিন';

  @override
  String get adminAllowSubtitleDownloading => 'সাবটাইটেল ডাউনলোডের অনুমতি দিন';

  @override
  String get adminAllowMediaConversion => 'মিডিয়া রূপান্তরের অনুমতি দিন';

  @override
  String get adminAllowSyncTranscoding =>
      'ট্রান্সকোডিং প্রয়োজন এমন ডাউনলোডের অনুমতি দিন';

  @override
  String get adminAllowSharingPersonalItems =>
      'অন্য ব্যবহারকারীদের সাথে প্লেলিস্ট শেয়ার করার অনুমতি দিন';

  @override
  String get adminAllowPreferenceAccess =>
      'নিজের পাসওয়ার্ড ও প্রোফাইল ছবি পরিবর্তনের অনুমতি দিন';

  @override
  String get adminTagMode => 'ট্যাগ মোড';

  @override
  String get adminEmbyConnect => 'Emby সংযোগ করুন';

  @override
  String get adminEmbyConnectUser => 'Emby Connect ইউজারনেম বা ইমেইল';

  @override
  String get adminEmbyConnectHelp =>
      'সার্ভারের ঠিকানা না জেনেই এই ব্যবহারকারী যেকোনো Emby অ্যাপ থেকে সাইন ইন করতে পারবেন।';

  @override
  String get adminEmbyConnectLink => 'লিঙ্ক করুন';

  @override
  String get adminEmbyConnectUnlink => 'আনলিঙ্ক করুন';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect-এর সাথে লিঙ্ক করা হয়েছে';

  @override
  String get adminEmbyConnectPending =>
      'আমন্ত্রণ পাঠানো হয়েছে। তিনি গ্রহণ করলেই লিঙ্ক তৈরি হবে।';

  @override
  String get adminEmbyConnectUnlinked =>
      'Emby Connect লিঙ্ক সরিয়ে দেওয়া হয়েছে';

  @override
  String get adminEmbyConnectNotFound =>
      'এই ইউজারনেম বা ইমেইলে কোনো Emby Connect অ্যাকাউন্ট নেই।';

  @override
  String get adminLibImportPlaylists => 'প্লেলিস্ট ফাইল ইম্পোর্ট করুন';

  @override
  String get adminLibExcludeFromSearch => 'গ্লোবাল অনুসন্ধান থেকে বাদ দিন';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'শুধু ফোর্সড সাবটাইটেল ডাউনলোড করুন';

  @override
  String get adminLibImportCollections =>
      'মেটাডেটা ডাউনলোডার থেকে সংগ্রহ ইম্পোর্ট করুন';

  @override
  String get adminLibThumbnailInterval => 'প্রিভিউ থাম্বনেইলের ব্যবধান';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'প্রতি $count সেকেন্ডে';
  }

  @override
  String get adminLibThumbnailAtChapters => 'অধ্যায় মার্কারে';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'মিডিয়া ফোল্ডারে প্রিভিউ থাম্বনেইল সংরক্ষণ করুন';

  @override
  String get adminLibrarySectionMarkers => 'ইন্ট্রো মার্কার';

  @override
  String get adminLibIntroDetection => 'ইন্ট্রো শনাক্ত করুন';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'লাইব্রেরি স্ক্যান করার সময় ইন্ট্রো শনাক্ত করুন';

  @override
  String get adminProviderEmbyGuide => 'Emby গাইড ডেটা';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'একটি লাইনআপ নির্বাচন করুন। কোনোটি তালিকাভুক্ত না থাকলে পোস্টাল কোড যাচাই করুন। লাইনআপের জন্য Emby Premiere প্রয়োজন।';

  @override
  String get adminLiveTvWakeServer => 'রেকর্ডিংয়ের জন্য সার্ভার জাগিয়ে তুলুন';

  @override
  String get adminDrawerLiveTvChannels => 'লাইভ টিভি চ্যানেল';

  @override
  String get adminPageDescLiveTvChannels =>
      'চ্যানেল চালু বা বন্ধ করুন এবং ক্রম নির্ধারণ করুন';

  @override
  String get adminLiveTvChannelsEmpty =>
      'এখনো কোনো চ্যানেল নেই। টিউনার সেট আপ করার পর সার্ভার চ্যানেলগুলো ইম্পোর্ট করলে সেগুলো এখানে দেখা যাবে।';

  @override
  String get adminTranscodingHwaAdvanced => 'উন্নত';

  @override
  String get adminTranscodingHwaHelp =>
      'অ্যাডভান্সড নির্বাচন করলে হার্ডওয়্যার কোডেক বেছে নিতে ও সেগুলোর ক্রম সাজাতে পারবেন।';

  @override
  String get adminTranscodingHwDecoders => 'পছন্দের হার্ডওয়্যার ডিকোডার';

  @override
  String get adminTranscodingHwEncoders => 'পছন্দের হার্ডওয়্যার এনকোডার';

  @override
  String get adminTranscodingTempPathHelp =>
      'ট্রান্সকোডার যেখানে কাজের ফাইল রাখে। সার্ভারের ডেটা ফোল্ডার ব্যবহার করতে এটি ফাঁকা রাখুন।';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU ব্যবহার কমাতে পর্যাপ্ত বাফার হয়ে গেলে ট্রান্সকোডিংয়ের গতি কমিয়ে দেয়।';

  @override
  String get adminTranscodingDownmixHelp =>
      'অডিও ডাউনমিক্স করার সময় ভলিউম বাড়ায়। 1 দিলে মূল ভলিউম বজায় থাকে।';

  @override
  String get adminTranscodingFontExtraction =>
      'তাৎক্ষণিকভাবে ফন্ট এক্সট্র্যাক্ট করার অনুমতি দিন';

  @override
  String get adminTranscodingMaxResolution => 'সর্বোচ্চ ট্রান্সকোডিং রেজোলিউশন';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'অ্যাপ যে মানই চাক না কেন, প্রতিটি ট্রান্সকোডে এই সীমা প্রযোজ্য।';

  @override
  String get adminTranscodingToneMapSoftware =>
      'সফটওয়্যার ট্রান্সকোডে টোন ম্যাপিং';

  @override
  String get adminTranscodingToneMapHardware =>
      'হার্ডওয়্যার ট্রান্সকোডে টোন ম্যাপিং';

  @override
  String get adminTranscodingToneMapHelp =>
      'ট্রান্সকোড করার সময় HDR ভিডিও অনুজ্জ্বল ও ফ্যাকাশে হয়ে যাওয়া রোধ করে।';

  @override
  String get adminNetworkingLocalAddress => 'লোকাল IP ঠিকানা';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'সার্ভার অ্যাপগুলোকে যে লোকাল ঠিকানা দেয়। স্বয়ংক্রিয়ভাবে শনাক্ত করতে এটি ফাঁকা রাখুন।';

  @override
  String get adminNetworkingBehindProxy =>
      'রিভার্স প্রক্সির মাধ্যমে HTTPS পরিচালিত হয়';

  @override
  String get adminNetworkingExternalDomain => 'এক্সটার্নাল ডোমেইন';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'রিমোট সংযোগের জন্য প্রোটোকল বা পোর্ট ছাড়া একটি ডোমেইন বা ডাইনামিক DNS নাম। কাস্টম সার্টিফিকেটের জন্য এটি প্রয়োজন।';

  @override
  String get adminNetworkingUpnp => 'স্বয়ংক্রিয় পোর্ট ম্যাপিং চালু করুন';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP ব্যবহার করে পাবলিক পোর্টটি লোকাল পোর্টের সাথে ম্যাপ করার চেষ্টা করে। কিছু রাউটার এটি সমর্থন করে না।';

  @override
  String get adminNetworkingProxyHeaders =>
      'ক্লায়েন্টের ঠিকানার জন্য প্রক্সি হেডার পড়ুন';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'প্রতিটি ক্লায়েন্টের ঠিকানা খুঁজে পেতে X-Forwarded-For-এর মতো হেডার ব্যবহার করে। শুধু রিভার্স প্রক্সির পেছনে থাকলে এটি চালু করুন।';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'শুধু তখনই, যখন সেগুলোতে রিমোট ঠিকানা থাকে';

  @override
  String get adminNetworkingIpv4Only =>
      'বহির্গামী অনুরোধের জন্য IPv4 ব্যবহার করুন';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'IPv6-এর মাধ্যমে মেটাডেটা প্রদানকারী ও অন্যান্য সেবায় পৌঁছানো না গেলে ব্যবহারের জন্য।';

  @override
  String get adminOnePerLine => 'প্রতি লাইনে একটি';

  @override
  String get adminStreamingStreamLimit => 'একসাথে সর্বোচ্চ ভিডিও স্ট্রিম';

  @override
  String get adminStreamingStreamLimitHelp =>
      'পুরো সার্ভারে একসাথে সর্বোচ্চ কতটি ভিডিও চলতে পারে। 0 মানে কোনো সীমা নেই।';

  @override
  String get adminSyncJobsConversions => 'রূপান্তরের কাজ';

  @override
  String get adminSyncJobsDownloads => 'ডাউনলোডের কাজ';

  @override
  String get adminSyncJobsEmpty => 'কোনো কাজ নেই';

  @override
  String get adminSyncJobCancel => 'কাজ বাতিল করুন';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name বাতিল করে তালিকা থেকে সরিয়ে দেবেন?';
  }

  @override
  String get adminSyncJobConverting => 'রূপান্তর হচ্ছে';

  @override
  String get adminSyncJobReady => 'স্থানান্তরের জন্য প্রস্তুত';

  @override
  String get adminSyncJobTransferring => 'স্থানান্তর হচ্ছে';

  @override
  String get adminSyncJobCompletedWithError => 'ত্রুটিসহ সম্পন্ন হয়েছে';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'ডাটাবেস';

  @override
  String get adminPageDescDatabase => 'ক্যাশের আকার ও রক্ষণাবেক্ষণ';

  @override
  String get adminDatabaseWarning =>
      'এগুলো অ্যাডভান্সড অপশন। পরিবর্তনের কোনো কারণ না থাকলে এগুলো ডিফল্ট অবস্থায় রাখুন।';

  @override
  String get adminDatabaseCacheSize => 'ডেটাবেস ক্যাশের আকার (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'প্রতিটি ডেটাবেস ফাইলের কতটুকু সার্ভার মেমোরিতে রাখে। বেশি রাখলে সার্ভার দ্রুত হতে পারে। রিস্টার্টের পর এটি কার্যকর হয়।';

  @override
  String get adminDatabaseOptimize =>
      'সার্ভার বন্ধ হওয়ার সময় ডেটাবেস অপ্টিমাইজ করুন';

  @override
  String get adminDatabaseOptimizeHelp =>
      'সাধারণত এটি কিছু করে না, তবে মাঝে মাঝে একটি বিশ্লেষণ চালায় যা সার্ভারের কোয়েরিতে সাহায্য করে। এতে সার্ভার বন্ধ হতে বেশি সময় লাগতে পারে।';

  @override
  String get adminDatabaseAnalysisLimit => 'বিশ্লেষণের সারি সীমা';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'অপ্টিমাইজ ধাপে প্রতিটি ইনডেক্সের আনুমানিক কতটি সারি পড়া হয়। বেশি সারি হলে ভালো কাজ করে, তবে সার্ভার বন্ধ হতে বেশি সময় লাগতে পারে।';

  @override
  String get adminDatabaseVacuum =>
      'পরবর্তী স্টার্টআপে ডেটাবেস ভ্যাকুয়াম করুন';

  @override
  String get adminDatabaseVacuumHelp =>
      'ডেটাবেস ফাইলটি নতুন করে তৈরি করে যাতে সবচেয়ে কম জায়গা লাগে, যা পারফরম্যান্স বাড়াতে সাহায্য করতে পারে। এটি চলাকালীন সার্ভার ব্যবহার করা যাবে না এবং কোনো অগ্রগতিও দেখাবে না, তাই জোর করে বন্ধ করবেন না। সেই স্টার্টআপের পর এটি নিজে থেকেই আবার বন্ধ হয়ে যাবে।';

  @override
  String get adminDrawerCinemaIntros => 'সিনেমা ইন্ট্রো';

  @override
  String get adminPageDescCinemaIntros => 'প্লেব্যাকের আগে ট্রেলার ও ইন্ট্রো';

  @override
  String get adminCinemaIntrosPlayBefore => 'যার আগে ইন্ট্রো চলবে';

  @override
  String get adminCinemaIntrosUpcoming =>
      'নতুন ও আসন্ন মুভির ট্রেলার অন্তর্ভুক্ত করুন';

  @override
  String get adminCinemaIntrosOlder => 'পুরোনো মুভির ট্রেলার অন্তর্ভুক্ত করুন';

  @override
  String get adminCinemaIntrosLibrary =>
      'আমার লাইব্রেরির মুভির ট্রেলার অন্তর্ভুক্ত করুন';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'লোকাল ট্রেলার সেট আপ করা থাকতে হবে।';

  @override
  String get adminCinemaIntrosCount => 'কয়টি ট্রেলার চালানো হবে';

  @override
  String get adminCinemaIntrosParental => 'স্মার্ট অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'যা দেখা হচ্ছে, শুধু তার সমান বা কম রেটিংয়ের ট্রেলারই বাছাই করে।';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'শুধু দেখা হয়নি এমন কনটেন্টের আগে ইন্ট্রো চালান';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'যা দেখা হচ্ছে, শুধু তার সাথে মিল থাকা ট্রেলারই চালান';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'একই জনরা, ট্যাগ, স্টুডিও ইত্যাদির ভিত্তিতে।';

  @override
  String get adminCinemaIntrosCustom => 'কাস্টম ইন্ট্রো';

  @override
  String get adminCinemaIntrosCustomPath => 'কাস্টম ইন্ট্রো ফোল্ডার';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'ভিডিওর একটি ফোল্ডার। এখান থেকে যেকোনো একটি বেছে নিয়ে ট্রেলারের পরে চালানো হয়।';

  @override
  String get adminCinemaIntrosCodecPath => 'কোডেক ইন্ট্রো ফোল্ডার';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'ভিডিওর একটি ফোল্ডার। যেটির ফাইলের নাম ভিডিও কোডেক, অডিও কোডেক, অডিও প্রোফাইল বা কোনো ট্যাগের সাথে মেলে, সেটি মূল কনটেন্টের আগে চালানো হয়।';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To ও DLNA সার্ভার';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To চালু করুন';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby আপনার নেটওয়ার্কের ডিভাইসগুলো খুঁজে বের করে দূর থেকে নিয়ন্ত্রণ করতে পারে।';

  @override
  String get adminDlnaServer => 'DLNA সার্ভার চালু করুন';

  @override
  String get adminDlnaServerHelp =>
      'সার্ভারকে DLNA ডিভাইসে মিডিয়া স্ট্রিম করার সুবিধা দেয়।';

  @override
  String get adminDlnaDefaultUser => 'ডিফল্ট ব্যবহারকারী';

  @override
  String get adminDlnaDefaultUserHelp =>
      'সংযুক্ত ডিভাইসগুলো কার লাইব্রেরি দেখতে পাবে। ডিভাইস প্রোফাইলের মাধ্যমে এটি পরিবর্তন করা যেতে পারে।';

  @override
  String get adminDlnaDebugLog => 'DLNA ডিবাগ লগিং চালু করুন';

  @override
  String get adminDlnaDebugLogHelp =>
      'বড় আকারের লগ ফাইল তৈরি করে। শুধু সমস্যা সমাধানের সময় এটি চালু করুন।';

  @override
  String get adminDrawerCameraUpload => 'ক্যামেরা আপলোড';

  @override
  String get adminPageDescCameraUpload =>
      'ফোন থেকে আসা ছবি যেখানে সংরক্ষণ করা হয়';

  @override
  String get adminCameraUploadPath => 'ক্যামেরা আপলোড ফোল্ডার';

  @override
  String get adminCameraUploadPathHelp =>
      'ডিফল্ট ফোল্ডার ব্যবহার করতে এটি ফাঁকা রাখুন। কাস্টম ফোল্ডারটি লাইব্রেরি হিসেবেও যোগ করতে হবে।';

  @override
  String get adminCameraUploadSubfolders =>
      'প্রতিটি ডিভাইসের জন্য একটি সাবফোল্ডার তৈরি করুন';

  @override
  String get adminDrawerConversions => 'রূপান্তর';

  @override
  String get adminPageDescConversions => 'রূপান্তরিত মিডিয়া ও ডাউনলোড';

  @override
  String get adminConversionsTempPath => 'অস্থায়ী ফাইল ফোল্ডার';

  @override
  String get adminConversionsTempPathHelp =>
      'রূপান্তরের সময় মিডিয়া যেখানে রাখা হয়।';

  @override
  String get adminConversionsFullSpeed => 'পূর্ণ গতিতে রূপান্তর করুন';

  @override
  String get adminConversionsFullSpeedHelp =>
      'লোড কম রাখতে ডিফল্টভাবে রূপান্তর ধীরে চলে।';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'লাইসেন্সের অবস্থা ও কী';

  @override
  String get adminPremiereActive => 'এই সার্ভারে Premiere সক্রিয় আছে।';

  @override
  String get adminPremiereInactive => 'এই সার্ভারে কোনো Premiere কী নেই।';

  @override
  String get adminPremiereKeyInvalid =>
      'একটি কী সেট করা আছে, তবে সেটি সক্রিয় নয়। এটি ভুল টাইপ করা বা মেয়াদোত্তীর্ণ হতে পারে।';

  @override
  String get adminPremiereCurrentKey => 'বর্তমান কী';

  @override
  String get adminPremiereNewKey => 'নতুন কী';

  @override
  String get adminPremiereNewKeyHint =>
      'আপনার Emby Premiere ইমেইল থেকে কী পেস্ট করুন।';

  @override
  String get adminPremiereSaveKey => 'কী সংরক্ষণ করুন';

  @override
  String get adminPremiereRemoveKey => 'কী সরিয়ে দিন';

  @override
  String get adminPremiereKeyRejected =>
      'Emby কীটি সংরক্ষণ করেছে, কিন্তু তা গ্রহণ করেনি।';

  @override
  String get adminPremiereLoadFailed => 'Premiere স্ট্যাটাস লোড করা যায়নি';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere প্রয়োজন';

  @override
  String get embyPremiereRequiredBody =>
      'এর জন্য সার্ভারে একটি সক্রিয় Emby Premiere সাবস্ক্রিপশন প্রয়োজন।';

  @override
  String get embyPremiereRequiredSaveBody =>
      'এর জন্য একটি সক্রিয় Emby Premiere সাবস্ক্রিপশন প্রয়োজন। Emby সেটিংটি রেখে দেবে, তবে Premiere সক্রিয় না হওয়া পর্যন্ত এটি ব্যবহার করবে না।';

  @override
  String get embyPremiereLearnMore => 'আরও জানুন';

  @override
  String get embyPremiereSaveAnyway => 'তবুও সংরক্ষণ করুন';

  @override
  String get embyPremiereEnterKey => 'কী লিখুন';

  @override
  String get adminPremiereNote =>
      'Emby Premiere প্রয়োজন। সার্ভার এই সেটিংটি রেখে দেবে, তবে Premiere সক্রিয় না হওয়া পর্যন্ত এটি ব্যবহার করবে না।';

  @override
  String adminExternalIdLabel(String name) {
    return '$name আইডি';
  }

  @override
  String get adminExternalIdTypePerson => 'ব্যক্তি';

  @override
  String get adminExternalIdTypeArtist => 'শিল্পী';

  @override
  String get adminExternalIdTypeAlbumArtist => 'অ্যালবাম শিল্পী';

  @override
  String get adminExternalIdTypeOtherArtist => 'অন্য শিল্পী';

  @override
  String get adminExternalIdTypeReleaseGroup => 'রিলিজ গ্রুপ';

  @override
  String get adminExternalIdTypeBook => 'বই';

  @override
  String get adminPlaybackHwAccelWarning =>
      'কিছু সিস্টেমে হার্ডওয়্যার অ্যাক্সিলারেশন অস্থিতিশীল হতে পারে। অপারেটিং সিস্টেম ও ভিডিও ড্রাইভার আপ-টু-ডেট রাখুন এবং ভিডিও চলা বন্ধ হয়ে গেলে এটি আবার \'কোনটিই নয়\'-এ সেট করুন।';

  @override
  String get adminLibMetadataChangeHelp =>
      'মেটাডেটা সেটিংসের পরিবর্তন নতুন কনটেন্টে প্রযোজ্য হয়। বিদ্যমান কনটেন্ট আপডেট করতে এর বিস্তারিত পেজ থেকে রিফ্রেশ করুন অথবা লাইব্রেরি রিফ্রেশ করুন।';

  @override
  String get adminLibFetcherSettings => 'ফেচার সেটিংস';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type-এর ছবির অপশন';
  }

  @override
  String get adminLibFetchImages => 'ছবি সংগ্রহ করুন';

  @override
  String get adminLibMaxBackdrops => 'প্রতিটি আইটেমে সর্বোচ্চ ব্যাকড্রপ সংখ্যা';

  @override
  String get adminLibMinBackdropWidth => 'ব্যাকড্রপ ডাউনলোডের ন্যূনতম প্রস্থ';

  @override
  String get adminImageTypeArt => 'ক্লিয়ারআর্ট';

  @override
  String get adminImageTypeBox => 'বক্স';

  @override
  String get adminImageTypeBoxRear => 'বক্স (পেছন)';

  @override
  String get adminImageTypeDisc => 'ডিস্ক';

  @override
  String get adminImageTypeMenu => 'মেনু';

  @override
  String get adminActivityMediaDetails => 'মিডিয়ার বিবরণ';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'যেমন: 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'মূল ভাষা';

  @override
  String get adminMetadataFieldDateAdded => 'যোগ করার তারিখ';

  @override
  String get adminMetadataFieldArtists => 'শিল্পী';

  @override
  String get adminMetadataFieldAlbumArtists => 'অ্যালবাম শিল্পী';

  @override
  String get adminMetadataFieldAlbum => 'অ্যালবাম';

  @override
  String get adminMetadataFieldSeriesName => 'সিরিজের নাম';

  @override
  String get adminMetadataFieldEpisodeNumber => 'পর্ব নম্বর';

  @override
  String get adminMetadataFieldSeasonNumber => 'সিজন নম্বর';

  @override
  String get adminMetadataFieldTrackNumber => 'ট্র্যাক নম্বর';

  @override
  String get adminMetadataFieldDiscNumber => 'ডিস্ক নম্বর';

  @override
  String get adminMetadataFieldAirTime => 'প্রচারের সময়';

  @override
  String get adminMetadataFieldRuntime => 'মিনিটে সময়কাল';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'জন্মস্থান';

  @override
  String get adminMetadataFieldBirthDate => 'জন্মতারিখ';

  @override
  String get adminMetadataFieldBirthYear => 'জন্মসাল';

  @override
  String get adminMetadataFieldDeathDate => 'মৃত্যুতারিখ';

  @override
  String get adminMetadataFieldAspectRatio => 'মূল অ্যাস্পেক্ট রেশিও';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'যে সিজনের আগে প্রচারিত হয়';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'যে সিজনের পরে প্রচারিত হয়';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'যে পর্বের আগে প্রচারিত হয়';

  @override
  String get adminMetadataNamesHelp => 'একাধিক নাম সেমিকোলন দিয়ে আলাদা করুন।';

  @override
  String get adminMetadataSectionRatings => 'রেটিং';

  @override
  String get adminMetadataItemLocked =>
      'এই আইটেমের মেটাডেটা লক করা আছে। শনাক্ত করার আগে এটি আনলক করুন।';

  @override
  String get adminMetadataNameOrIdRequired => 'একটি নাম বা বাহ্যিক আইডি লিখুন।';

  @override
  String get adminLibMetadataReaders => 'মেটাডেটা রিডার';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'অনুরূপ আইটেম প্রদানকারী: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'মিডিয়া সেগমেন্ট প্রদানকারী';

  @override
  String get adminLibEnableLibrary => 'লাইব্রেরি সক্রিয় করুন';

  @override
  String get adminLibEnableLibraryHelp =>
      'লাইব্রেরি নিষ্ক্রিয় করলে এটি সব ব্যবহারকারীর ভিউ থেকে লুকানো থাকবে।';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'মিডিয়া ফোল্ডারে লিরিক্স সংরক্ষণ করুন';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'কাস্টম ট্যাগ বিভাজক ব্যবহার করুন';

  @override
  String get adminLibCustomTagDelimiters => 'কাস্টম ট্যাগ বিভাজক';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'যে অক্ষরগুলো ট্যাগ আলাদা করার বিভাজক হিসেবে ব্যবহৃত হবে।';

  @override
  String get adminLibDelimiterWhitelist => 'বিভাজকের অনুমোদিত তালিকা';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'ট্যাগ বিভাজন থেকে বাদ দেওয়া আইটেম, প্রতি লাইনে একটি।';

  @override
  String get adminLibDownloadLanguages => 'ডাউনলোডের ভাষা';

  @override
  String get adminLibraryFolderRequired =>
      'এই লাইব্রেরিতে অন্তত একটি ফোল্ডার যোগ করুন।';

  @override
  String get adminRenameLibraryWarning =>
      'লাইব্রেরির নাম পরিবর্তন করলে এর সব মেটাডেটা মুছে যাবে। সতর্কতার সাথে এগিয়ে যান।';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" লাইব্রেরিটি সরিয়ে দেবেন? ডিস্কের ফাইল মুছে ফেলা হবে না।';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'এই মিডিয়া লোকেশনগুলো লাইব্রেরি থেকে সরিয়ে দেওয়া হবে:';

  @override
  String get adminRefreshMode => 'রিফ্রেশ মোড';

  @override
  String get adminRefreshModeScan => 'নতুন ও আপডেট হওয়া ফাইল স্ক্যান করুন';

  @override
  String get adminRefreshModeMissing => 'অনুপস্থিত মেটাডেটা অনুসন্ধান করুন';

  @override
  String get adminReplaceTrickplayImages =>
      'বিদ্যমান ট্রিকপ্লে ছবি প্রতিস্থাপন করুন';

  @override
  String get adminRefreshDialogHelp =>
      'ড্যাশবোর্ডে সক্রিয় থাকা সেটিংস ও ইন্টারনেট সেবার ওপর ভিত্তি করে মেটাডেটা রিফ্রেশ করা হয়।';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total-এর মধ্যে $shown';
  }

  @override
  String get adminLiveTvTabSources => 'টিউনার ও গাইড';

  @override
  String get adminLiveTvTabRecordings => 'রেকর্ডিং';

  @override
  String get adminLiveTvAddTuner => 'টিউনার ডিভাইস যোগ করুন';

  @override
  String get adminLiveTvEditTuner => 'টিউনার ডিভাইস সম্পাদনা করুন';

  @override
  String get adminLiveTvTunerType => 'টিউনারের ধরন';

  @override
  String get adminLiveTvDetectDevices => 'আমার ডিভাইস শনাক্ত করুন';

  @override
  String get adminLiveTvNoNewDevices => 'কোনো নতুন ডিভাইস পাওয়া যায়নি';

  @override
  String get adminLiveTvDrmNote => 'DRM যুক্ত চ্যানেলগুলো আমদানি করা হবে না।';

  @override
  String get adminLiveTvTunerSaved => 'টিউনার সংরক্ষণ করা হয়েছে';

  @override
  String get adminLiveTvDeleteTuner => 'টিউনার ডিভাইস মুছে ফেলুন';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'আপনি কি নিশ্চিত যে এই টিউনার ডিভাইসটি মুছে ফেলতে চান?';

  @override
  String get adminLiveTvDeleteProvider => 'গাইড প্রদানকারী মুছে ফেলুন';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'আপনি কি নিশ্চিত যে এই গাইড প্রদানকারীটি মুছে ফেলতে চান?';

  @override
  String get adminLiveTvProviderSaved => 'গাইড প্রদানকারী সংরক্ষণ করা হয়েছে';

  @override
  String get adminLiveTvAddProvider => 'প্রদানকারী যোগ করুন';

  @override
  String get adminLiveTvRefreshGuide => 'গাইড ডেটা রিফ্রেশ করুন';

  @override
  String get adminLiveTvMapChannels => 'চ্যানেল ম্যাপ করুন';

  @override
  String get adminLiveTvNoTunerChannels => 'কোনো টিউনার চ্যানেল পাওয়া যায়নি';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'একটি XMLTV ফাইলের পাথ বা URL। সার্ভার এটি পড়ে এবং আপডেটের জন্য যাচাই করে। ফাইলটি তৈরি ও আপডেট করার দায়িত্ব আপনার।';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url-এ একটি অ্যাকাউন্ট তৈরি করুন';
  }

  @override
  String get adminLiveTvSdSignIn => 'সাইন ইন করুন';

  @override
  String get adminLiveTvSdLineup => 'লাইনআপ';

  @override
  String get adminLiveTvSdSelectLineup =>
      'একটি লাইনআপ নির্বাচন করুন। কোনোটি তালিকাভুক্ত না থাকলে আপনার ইউজারনেম, পাসওয়ার্ড ও পোস্টাল কোড যাচাই করুন।';

  @override
  String get adminLiveTvGuideDays => 'যত দিনের গাইড ডেটা ডাউনলোড করা হবে';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'বেশি দিন নির্বাচন করলে আরও আগে থেকে শিডিউল করা ও বেশি তালিকা দেখা যায়, তবে ডাউনলোডে বেশি সময় লাগে। স্বয়ংক্রিয় মোডে চ্যানেল সংখ্যার ভিত্তিতে একটি মান বেছে নেওয়া হয়।';

  @override
  String get adminLiveTvRecordingPath => 'ডিফল্ট রেকর্ডিং পাথ';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'রেকর্ডিং যেখানে সংরক্ষণ করা হয়। ফাঁকা রাখলে সার্ভারের প্রোগ্রাম ডেটা ফোল্ডার ব্যবহৃত হয়।';

  @override
  String get adminLiveTvStartWhenPossible => 'সম্ভব হলে শুরু করুন';

  @override
  String get adminLiveTvStopWhenPossible => 'সম্ভব হলে থামান';

  @override
  String get adminLiveTvMinutesBefore => 'মিনিট আগে';

  @override
  String get adminLiveTvMinutesAfter => 'মিনিট পরে';

  @override
  String get adminLiveTvSectionGuide => 'গাইড ডেটা';

  @override
  String get adminLiveTvSectionDefaultRecording => 'ডিফল্ট রেকর্ডিং সেটিংস';

  @override
  String get adminLiveTvSectionMetadata => 'রেকর্ডিং মেটাডেটা';

  @override
  String adminUserLastActivity(String time) {
    return 'সর্বশেষ কার্যক্রম $time';
  }

  @override
  String get adminCurrentPassword => 'বর্তমান পাসওয়ার্ড';

  @override
  String get adminChannelAccess => 'চ্যানেল অ্যাক্সেস';

  @override
  String get adminDeviceAccess => 'ডিভাইস অ্যাক্সেস';

  @override
  String get adminDeleteFromAllLibraries => 'সব লাইব্রেরি';

  @override
  String get adminUserDisabledBanner =>
      'এই ব্যবহারকারী নিষ্ক্রিয় করা আছে। পুনরায় সাইন ইন করার সুযোগ দিতে অনুমতি অংশে \'নিষ্ক্রিয়\' বন্ধ করুন।';

  @override
  String get adminNewPasswordEmpty => 'নতুন পাসওয়ার্ড ফাঁকা রাখা যাবে না';

  @override
  String get adminScheduleStartBeforeEnd =>
      'শুরুর সময় অবশ্যই শেষের সময়ের আগে হতে হবে';

  @override
  String get adminDashboardAlerts => 'সতর্কবার্তা';

  @override
  String get adminSessionGoHome => 'হোম স্ক্রিনে যান';

  @override
  String get adminPlayMethodRemux => 'রিমাক্স হচ্ছে';

  @override
  String get adminPlayMethodDirectStream => 'ডাইরেক্ট স্ট্রিমিং হচ্ছে';

  @override
  String get adminPlayMethodDirectPlay => 'ডাইরেক্ট প্লে হচ্ছে';

  @override
  String get adminLogLevelTrace => 'ট্রেস';

  @override
  String get adminLogLevelDebug => 'ডিবাগ';

  @override
  String get adminLogLevelInformation => 'তথ্য';

  @override
  String get adminLogLevelWarning => 'সতর্কতা';

  @override
  String get adminLogLevelError => 'ত্রুটি';

  @override
  String get adminLogLevelCritical => 'গুরুতর';

  @override
  String get adminLogLevelNone => 'কোনোটিই নয়';

  @override
  String get adminActivityAllUsers => 'সব ব্যবহারকারী';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'সর্বশেষ চালানো হয়েছে $time, সময় লেগেছে $duration।';
  }

  @override
  String get adminTaskResultFailed => 'ব্যর্থ';

  @override
  String get adminTaskResultCancelled => 'বাতিল';

  @override
  String get adminTaskResultAborted => 'সার্ভার বন্ধ হওয়ায় বাতিল হয়েছে';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds সেকেন্ড';
  }

  @override
  String get adminDeleteTaskTrigger => 'টাস্ক ট্রিগার মুছে ফেলুন';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'আপনি কি নিশ্চিত যে এই টাস্ক ট্রিগারটি মুছে ফেলতে চান?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'প্রতি $minutes মিনিটে';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'প্রতি $hours ঘণ্টায়';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes মিনিট';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String get adminTimeLimitHours => 'সময়সীমা (ঘণ্টা)';

  @override
  String get adminTranscodingDecodingFor =>
      'যেগুলোর জন্য হার্ডওয়্যার ডিকোডিং চালু করবেন';

  @override
  String get adminTranscodingThreadCountHelp =>
      'একটি ট্রান্সকোড সর্বোচ্চ যতগুলো থ্রেড ব্যবহার করতে পারবে। কম থ্রেড CPU ব্যবহার কমায়, তবে মসৃণ প্লেব্যাকের জন্য তা ধীর হতে পারে।';

  @override
  String get adminTranscodingThreadMax => 'সর্বোচ্চ';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg পাথ';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'সার্ভার যে FFmpeg চালায়। এটি সার্ভারে সেট করা হয়, এখানে নয়।';

  @override
  String get adminTranscodingAudioSeek => 'অডিও সিক পদ্ধতি';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS স্ট্রিমে সিক করার সময় সার্ভার কীভাবে অডিও প্রক্রিয়া করে।';

  @override
  String get adminTranscodingTrimCopiedAudio => 'কপি করা অডিও ট্রিম করুন';

  @override
  String get adminTranscodingTranscodeAudio => 'অডিও ট্রান্সকোড করুন';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'অডিওবুক চালিয়ে যাওয়ার সর্বনিম্ন সময় (মিনিট)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'এই সময়ের আগে বন্ধ করা অডিওবুক শোনা হয়নি হিসেবে গণ্য হবে।';

  @override
  String get adminResumeAudiobookRemaining =>
      'অডিওবুক চালিয়ে যাওয়ার বাকি সময় (মিনিট)';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'এর চেয়ে কম মিনিট বাকি থাকতে বন্ধ করা অডিওবুক শোনা হয়েছে হিসেবে গণ্য হবে।';

  @override
  String get adminBrandingSplashSection => 'স্প্ল্যাশ স্ক্রিন';

  @override
  String get adminBrandingSectionWebClient => 'ওয়েব ক্লায়েন্ট';

  @override
  String get adminBrandingSplashSizeHint =>
      'কাস্টম ছবির অনুপাত 16x9 এবং আকার কমপক্ষে 1920x1080 হওয়া উচিত।';

  @override
  String get adminNetworkingSectionServerAddress => 'সার্ভার ঠিকানা সেটিংস';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS সেটিংস';

  @override
  String get adminNetworkingSectionRemoteAccess => 'রিমোট অ্যাক্সেস সেটিংস';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP প্রোটোকল';

  @override
  String get adminNetworkingSectionDiscovery => 'নেটওয়ার্ক আবিষ্কার';

  @override
  String get adminNetworkingSectionFirewall => 'ফায়ারওয়াল ও প্রক্সি সেটিংস';

  @override
  String get adminNetworkingLocalHttpPort => 'লোকাল HTTP পোর্ট নম্বর';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP সার্ভারের TCP পোর্ট নম্বর।';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS পোর্টে সংযোগ গ্রহণ করুন। এটি কার্যকর করতে একটি বৈধ সার্টিফিকেটও সেট থাকতে হবে।';

  @override
  String get adminNetworkingLocalHttpsPort => 'লোকাল HTTPS পোর্ট নম্বর';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS সার্ভারের TCP পোর্ট নম্বর।';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'সার্ভার URL-এ একটি সাবডিরেক্টরি (যেমন https://example.com/jellyfin) যোগ করে।';

  @override
  String get adminNetworkingBindAddress =>
      'লোকাল নেটওয়ার্ক ঠিকানায় বাইন্ড করুন';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP সার্ভারের লোকাল IP ঠিকানা প্রতিস্থাপন করে। সব ঠিকানায় বাইন্ড করতে এটি খালি রাখুন। পরিবর্তন কার্যকর করতে রিস্টার্ট প্রয়োজন।';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'ব্যান্ডউইথ ও রিমোট অ্যাক্সেস সীমার ক্ষেত্রে লোকাল হিসেবে গণ্য হবে এমন নেটওয়ার্কের IP ঠিকানা বা IP/netmask এন্ট্রি। সব RFC1918 ঠিকানাকে লোকাল হিসেবে গণ্য করতে এটি খালি রাখুন।';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'এই সার্ভারের সামনে থাকা প্রক্সিগুলোর IP ঠিকানা বা হোস্টনেম। X-Forwarded-For হেডার পড়ার জন্য এটি প্রয়োজন। পরিবর্তনের জন্য রিস্টার্ট লাগবে।';

  @override
  String get adminNetworkingCustomCertPath => 'কাস্টম SSL সার্টিফিকেট পাথ';

  @override
  String get adminNetworkingCertPathHelp =>
      'কাস্টম ডোমেইনে TLS ব্যবহারের জন্য সার্টিফিকেট ও প্রাইভেট কীসহ একটি PKCS #12 ফাইলের পাথ।';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'আপনার সার্টিফিকেটে পাসওয়ার্ড প্রয়োজন হলে তা লিখুন।';

  @override
  String get adminNetworkingAllowRemote =>
      'এই সার্ভারে রিমোট সংযোগের অনুমতি দিন';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'বন্ধ থাকলে সব রিমোট সংযোগ ব্লক করা হবে।';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'রিমোট নেটওয়ার্কের IP ঠিকানা বা IP/netmask এন্ট্রি। সব রিমোট ঠিকানার অনুমতি দিতে এটি খালি রাখুন।';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'রিমোট IP ঠিকানা ফিল্টার মোড';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'লোকাল HTTP পোর্টের সাথে ম্যাপ করা পাবলিক পোর্ট।';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'লোকাল HTTPS পোর্টের সাথে ম্যাপ করা পাবলিক পোর্ট।';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'স্বয়ংক্রিয় আবিষ্কার চালু করুন';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'অ্যাপগুলোকে UDP পোর্ট 7359-এ এই সার্ভারটি খুঁজে পেতে দেয়।';

  @override
  String get adminNetworkingSamePublishedUri =>
      'অভ্যন্তরীণ ও বাহ্যিক অ্যাক্সেসের জন্য একই প্রকাশিত সার্ভার URI ব্যবহার করুন';

  @override
  String get adminNetworkingPublishedUri => 'প্রকাশিত সার্ভার URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'ইন্টারফেস বা ক্লায়েন্ট IP ঠিকানার ওপর ভিত্তি করে সার্ভার যে URI প্রদান করে, তা প্রতিস্থাপন করে।';

  @override
  String get adminNetworkingInternalUri => 'অভ্যন্তরীণ URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'অভ্যন্তরীণ অ্যাক্সেসের জন্য প্রকাশিত সার্ভার URI।';

  @override
  String get adminNetworkingExternalUri => 'বাহ্যিক URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'বাহ্যিক অ্যাক্সেসের জন্য প্রকাশিত সার্ভার URI।';

  @override
  String get adminNetworkingOtherPublishedUris => 'অন্যান্য প্রকাশিত URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'একটি সাবনেট বা ইন্টারফেসের জন্য URI, যা subnet=URI আকারে লেখা হয়।';

  @override
  String get adminBackupsHelp =>
      'আপনার সার্ভারের স্ন্যাপশট তৈরি ও পুনরুদ্ধার করুন। এতে ডেটাবেজ, মেটাডেটা, সাবটাইটেল ও ট্রিকপ্লে ছবি অন্তর্ভুক্ত থাকতে পারে।';

  @override
  String get adminBackupDisclaimer =>
      'আপনার লাইব্রেরির আকার অনুযায়ী ব্যাকআপ নিতে কিছুটা সময় লাগতে পারে।';

  @override
  String get adminBackupTasksWarningTitle => 'নির্ধারিত টাস্ক চলছে';

  @override
  String get adminBackupTasksWarning =>
      'ব্যাকআপ তৈরি করার আগে এই টাস্কগুলো থামান অথবা শেষ হওয়া পর্যন্ত অপেক্ষা করুন।';

  @override
  String get adminBackupArchiveNotFound =>
      'সার্ভার এই ব্যাকআপ আর্কাইভটি খুঁজে পায়নি।';

  @override
  String get adminRestoreInProgress => 'পুনরুদ্ধার চলছে';

  @override
  String get adminRestoreWaitingForServer =>
      'সার্ভার আবার চালু হওয়ার অপেক্ষা করা হচ্ছে।';

  @override
  String get adminRestoreSucceeded => 'পুনরুদ্ধার সম্পন্ন হয়েছে';

  @override
  String get adminLogWatch => 'দেখুন';

  @override
  String get adminLogStopWatching => 'দেখা বন্ধ করুন';

  @override
  String get adminPluginInstallConfirmTitle => 'প্লাগইন ইনস্টলেশন নিশ্চিত করুন';

  @override
  String get adminPluginInstallDisclaimer =>
      'তৃতীয় পক্ষের প্লাগইন ইনস্টল করা ঝুঁকিপূর্ণ। এতে অস্থিতিশীল বা ক্ষতিকর কোড থাকতে পারে এবং এটি যেকোনো সময় পরিবর্তিত হতে পারে। কেবল আপনার বিশ্বস্ত নির্মাতাদের প্লাগইনই ইনস্টল করুন এবং জেনে নিন সেগুলো কী করতে পারে—যেমন বাইরের সার্ভিসে অনুরোধ পাঠানো, লাইব্রেরি স্ক্যান ধীর করা বা ব্যাকগ্রাউন্ডে অতিরিক্ত কাজ যোগ করা।';

  @override
  String get adminGroupOverview => 'ওভারভিউ';

  @override
  String get adminGroupLibrary => 'লাইব্রেরি';

  @override
  String get adminGroupPlayback => 'প্লেব্যাক';

  @override
  String get adminGroupPeople => 'মানুষ';

  @override
  String get adminGroupSystem => 'সিস্টেম';

  @override
  String get adminAreasLabel => 'অ্যাডমিন বিভাগ';

  @override
  String get adminPagesLabel => 'পৃষ্ঠা';

  @override
  String get adminPageDescDashboard =>
      'সার্ভারের অবস্থা, সেশন ও সাম্প্রতিক কার্যকলাপ';

  @override
  String get adminPageDescAnalytics => 'লাইব্রেরির আকার, কোডেক ও ফরম্যাট';

  @override
  String get adminPageDescActivity => 'সার্ভারে ঘটে যাওয়া সবকিছু';

  @override
  String get adminPageDescTasks => 'স্ক্যান, ক্লিনআপ ও সেগুলোর ট্রিগার';

  @override
  String get adminPageDescLibraries => 'ফোল্ডার, স্ক্যানার ও মেটাডেটা ফেচার';

  @override
  String get adminPageDescDisplay =>
      'ব্যবহারকারীদের কাছে লাইব্রেরি যেভাবে দেখাবে';

  @override
  String get adminPageDescMetadata => 'ডিফল্ট ভাষা, দেশ ও ছবি';

  @override
  String get adminPageDescNfo => 'Kodi NFO পড়া ও সংরক্ষণ';

  @override
  String get adminPageDescLiveTv => 'টিউনার, গাইড ডেটা ও রেকর্ডিং';

  @override
  String get adminPageDescTranscoding =>
      'হার্ডওয়্যার অ্যাক্সিলারেশন, এনকোডার, টোন ম্যাপিং';

  @override
  String get adminPageDescResume =>
      'কখন কোনো আইটেম শুরু হয়েছে বা দেখা হয়েছে হিসেবে গণ্য হবে';

  @override
  String get adminPageDescStreaming => 'রিমোট বিটরেট সীমা';

  @override
  String get adminPageDescTrickplay => 'সিক প্রিভিউ থাম্বনেইল';

  @override
  String get adminPageDescUsers =>
      'অ্যাকাউন্ট, অ্যাক্সেস ও অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get adminPageDescDevices => 'সাইন ইন করা ডিভাইস ও সেগুলোর নাম';

  @override
  String get adminPageDescApiKeys => 'অ্যাপ ও স্ক্রিপ্টের জন্য কী';

  @override
  String get adminPageDescSettings => 'সার্ভারের নাম, ভাষা, পাথ, পারফরম্যান্স';

  @override
  String get adminPageDescBranding =>
      'লগইন বার্তা, কাস্টম CSS, স্প্ল্যাশ স্ক্রিন';

  @override
  String get adminPageDescNetworking => 'পোর্ট, HTTPS, LAN ও রিমোট অ্যাক্সেস';

  @override
  String get adminPageDescPlugins => 'ইনস্টল করা প্লাগইন ও ক্যাটালগ';

  @override
  String get adminPageDescRepositories => 'প্লাগইনের উৎস';

  @override
  String get adminPageDescBackups => 'সার্ভার ব্যাকআপ তৈরি ও পুনরুদ্ধার করুন';

  @override
  String get adminPageDescLogs => 'সার্ভার লগ ফাইল';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count সেটিংস অনুসন্ধান করুন';
  }

  @override
  String get adminSearchNoResults => 'কোনো সেটিংস মেলেনি';

  @override
  String get adminSearchClear => 'অনুসন্ধান সাফ করুন';

  @override
  String get adminUnsavedChanges => 'অসংরক্ষিত পরিবর্তন';

  @override
  String get adminDiscard => 'বাদ দিন';

  @override
  String get adminLeaveTitle => 'অসংরক্ষিত পরিবর্তনগুলো বাদ দেবেন?';

  @override
  String get adminLeaveMessage =>
      'এই পৃষ্ঠার পরিবর্তনগুলো এখনো সংরক্ষণ করা হয়নি।';

  @override
  String get adminKeepEditing => 'সম্পাদনা চালিয়ে যান';

  @override
  String get adminDashboardLoadFailed => 'ড্যাশবোর্ড লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminMediaOverview => 'মিডিয়া ওভারভিউ';

  @override
  String get adminMediaTotalsError => 'সার্ভার মিডিয়া মোট লোড করা যায়নি.';

  @override
  String get adminMediaOverviewSubtitle =>
      'এই সার্ভারে কত বিষয়বস্তু আছে তা দ্রুত পঠন।';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'প্লাগইন আপডেট উপলব্ধ: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'প্ল্যাগইনগুলি পুনরায় চালু করতে হবে: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'নির্ধারিত কাজ ব্যর্থ হয়েছে: $count';
  }

  @override
  String get analyticsMediaDistribution => 'মিডিয়া বিতরণ';

  @override
  String get analyticsVideoCodecs => 'ভিডিও কোডেক';

  @override
  String get analyticsAudioCodecs => 'অডিও কোডেক';

  @override
  String get analyticsContainers => 'পাত্রে';

  @override
  String get analyticsTopGenres => 'শীর্ষ ঘরানার';

  @override
  String get analyticsReleaseYears => 'মুক্তির বছর';

  @override
  String get analyticsContentRatings => 'বিষয়বস্তু রেটিং';

  @override
  String get analyticsRuntimeBuckets => 'রানটাইম বালতি';

  @override
  String get analyticsFileFormats => 'ফাইল ফরম্যাট';

  @override
  String get analyticsNoData => 'কোন ডেটা উপলব্ধ নেই।';

  @override
  String get adminServerInfo => 'সার্ভার তথ্য';

  @override
  String get adminRestartPending => 'মুলতুবি রিস্টার্ট করুন';

  @override
  String get adminServerPaths => 'সার্ভার পাথ';

  @override
  String get adminServerActions => 'সার্ভার অ্যাকশন';

  @override
  String get adminRestartServer => 'সার্ভার পুনরায় চালু করুন';

  @override
  String get adminShutdownServer => 'শাটডাউন সার্ভার';

  @override
  String get adminLibraryScanStarted => 'লাইব্রেরি স্ক্যান শুরু হয়েছে';

  @override
  String errorGeneric(String error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get adminServerRebootInProgress => 'সার্ভার রিবুট চলছে';

  @override
  String get adminServerRebootMessage =>
      'সার্ভার রিবুট চলছে, অনুগ্রহ করে পুনরায় চালু করুন Moonfin';

  @override
  String get adminActiveSessions => 'সক্রিয় সেশন';

  @override
  String get adminSessionsLoadFailed => 'সেশনগুলি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNoActiveSessions => 'কোনো সক্রিয় সেশন নেই';

  @override
  String get adminRecentActivity => 'সাম্প্রতিক কার্যকলাপ';

  @override
  String get adminNoRecentActivity => 'কোনো সাম্প্রতিক কার্যকলাপ নেই';

  @override
  String adminCommandFailed(String error) {
    return 'কমান্ড ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminSendMessage => 'বার্তা পাঠান';

  @override
  String get adminMessageTextHint => 'বার্তা পাঠ্য';

  @override
  String get adminSetVolume => 'ভলিউম সেট করুন';

  @override
  String get sessionPrev => 'পূর্ববর্তী';

  @override
  String get sessionRewind => 'রিওয়াইন্ড';

  @override
  String get sessionForward => 'ফরোয়ার্ড';

  @override
  String get sessionNext => 'পরবর্তী';

  @override
  String get sessionVolumeDown => 'ভলিউম -';

  @override
  String get sessionVolumeUp => 'ভলিউম +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'এখন চলছে';

  @override
  String get volume => 'ভলিউম';

  @override
  String get actions => 'কর্ম';

  @override
  String get videoCodec => 'ভিডিও কোডেক';

  @override
  String get audioCodec => 'অডিও কোডেক';

  @override
  String get hwAccel => 'হার্ডওয়্যার অ্যাক্সেল';

  @override
  String get completion => 'সমাপ্তি';

  @override
  String get adminClearDates => 'তারিখগুলি পরিষ্কার করুন';

  @override
  String get adminActivitySeverityAll => 'সব তীব্রতা';

  @override
  String get adminActivityDateRange => 'তারিখের পরিসর';

  @override
  String adminActivityLoadFailed(String error) {
    return 'কার্যকলাপ লগ লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoActivityEntries => 'কোন কার্যকলাপ এন্ট্রি';

  @override
  String get adminEditDeviceName => 'ডিভাইসের নাম সম্পাদনা করুন';

  @override
  String get adminCustomName => 'কাস্টম নাম';

  @override
  String get adminDeviceNameUpdated => 'ডিভাইসের নাম আপডেট করা হয়েছে';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ডিভাইস আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminDeleteDevice => 'ডিভাইস মুছুন';

  @override
  String get adminDeviceDeleted => 'ডিভাইস মুছে ফেলা হয়েছে';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ডিভাইস মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\"$name\" ডিভাইসটি সরাবেন? ব্যবহারকারীকে এই ডিভাইসে আবার সাইন ইন করতে হবে।';
  }

  @override
  String get adminDeleteAllDevices => 'সব ডিভাইস মুছুন';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$countটি ডিভাইস সরাবেন? প্রভাবিত ব্যবহারকারীদের আবার সাইন ইন করতে হবে। আপনার বর্তমান ডিভাইস প্রভাবিত হবে না।';
  }

  @override
  String get adminDevicesDeletedAll => 'ডিভাইস সরানো হয়েছে';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'কিছু ডিভাইস সরানো হয়েছে; $countটি সরানো যায়নি।';
  }

  @override
  String get adminDevicesLoadFailed => 'ডিভাইস লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminSearchDevices => 'ডিভাইস অনুসন্ধান করুন';

  @override
  String get adminThisDevice => 'এই ডিভাইস';

  @override
  String get adminEditName => 'নাম সম্পাদনা করুন';

  @override
  String get adminLibrariesLoadFailed => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNoLibraries => 'কোনো লাইব্রেরি কনফিগার করা নেই';

  @override
  String get adminScanAllLibraries => 'সমস্ত লাইব্রেরি স্ক্যান করুন';

  @override
  String get adminAddLibrary => 'লাইব্রেরি যোগ করুন';

  @override
  String adminScanFailed(String error) {
    return 'স্ক্যান শুরু করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRenameLibrary => 'লাইব্রেরির নাম পরিবর্তন করুন';

  @override
  String get adminNewName => 'নতুন নাম';

  @override
  String adminLibraryRenamed(String name) {
    return 'লাইব্রেরির নাম পরিবর্তন করে \"$name\" করা হয়েছে';
  }

  @override
  String adminRenameFailed(String error) {
    return 'নাম পরিবর্তন করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminDeleteLibrary => 'লাইব্রেরি মুছুন';

  @override
  String adminLibraryDeleted(String name) {
    return 'লাইব্রেরি \"$name\" মুছে ফেলা হয়েছে৷';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'লাইব্রেরি মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'পথ যোগ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRemovePath => 'পথ সরান';

  @override
  String adminRemovePathConfirm(String path) {
    return 'এই লাইব্রেরি থেকে \"$path\" সরাতে চান?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'পথ সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'লাইব্রেরি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNoMediaPaths => 'কোনো মিডিয়া পাথ কনফিগার করা নেই';

  @override
  String get adminAddPath => 'পথ যোগ করুন';

  @override
  String get adminBrowseFilesystem => 'সার্ভার ফাইল সিস্টেম ব্রাউজ করুন:';

  @override
  String get adminPreferredMetadataLanguage => 'পছন্দের মেটাডেটা ভাষা';

  @override
  String get adminMetadataLanguageHint => 'যেমন en, de, fr';

  @override
  String get adminMetadataCountryCode => 'মেটাডেটা দেশের কোড';

  @override
  String get adminMetadataCountryHint => 'যেমন US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'পাথ';

  @override
  String get adminLibraryTabOptions => 'অপশন';

  @override
  String get adminLibraryTabDownloaders => 'ডাউনলোডার';

  @override
  String get adminLibMetadataSavers => 'মেটাডেটা সেভার';

  @override
  String get adminLibSubtitleDownloaders => 'সাবটাইটেল ডাউনলোডার';

  @override
  String get adminLibLyricDownloaders => 'লিরিক ডাউনলোডার';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'মেটাডেটা ডাউনলোডার: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'ছবি ফেচার: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'এই সার্ভারে এই লাইব্রেরি ধরনের জন্য কোনও ডাউনলোডার নেই।';

  @override
  String get adminLibrarySectionGeneral => 'সাধারণ';

  @override
  String get adminLibrarySectionMetadata => 'মেটাডেটা';

  @override
  String get adminLibrarySectionEmbedded => 'এমবেড করা তথ্য';

  @override
  String get adminLibrarySectionSubtitles => 'সাবটাইটেল';

  @override
  String get adminLibrarySectionImages => 'ছবি';

  @override
  String get adminLibrarySectionSeries => 'সিরিজ';

  @override
  String get adminLibrarySectionMusic => 'মিউজিক';

  @override
  String get adminLibrarySectionMovies => 'সিনেমা';

  @override
  String get adminLibRealtimeMonitor => 'রিয়েল-টাইম মনিটরিং চালু করুন';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ফাইলের পরিবর্তন শনাক্ত করে স্বয়ংক্রিয়ভাবে প্রক্রিয়া করুন।';

  @override
  String get adminLibEnablePhotos => 'ছবি দেখান';

  @override
  String get adminLibSaveLocalMetadata =>
      'মিডিয়া ফোল্ডারে আর্টওয়ার্ক সংরক্ষণ করুন';

  @override
  String get adminLibRefreshInterval => 'স্বয়ংক্রিয় মেটাডেটা রিফ্রেশ';

  @override
  String get adminLibRefreshNever => 'কখনও নয়';

  @override
  String get adminLibDefault => 'ডিফল্ট';

  @override
  String get adminLibDisplayTitle => 'প্রদর্শন';

  @override
  String get adminLibDisplaySection => 'লাইব্রেরি প্রদর্শন';

  @override
  String get adminLibFolderView =>
      'সাধারণ মিডিয়া ফোল্ডার দেখাতে একটি ফোল্ডার ভিউ দেখান';

  @override
  String get adminLibSpecialsInSeasons =>
      'স্পেশালগুলি যে সিজনে প্রচারিত হয়েছিল সেই সিজনেই দেখান';

  @override
  String get adminLibGroupMovies => 'সিনেমাগুলি কালেকশনে গ্রুপ করুন';

  @override
  String get adminLibGroupShows => 'শোগুলি কালেকশনে গ্রুপ করুন';

  @override
  String get adminLibExternalSuggestions => 'সাজেশনে বাইরের কনটেন্ট দেখান';

  @override
  String get adminLibDateAddedSection => 'যোগ করার তারিখের আচরণ';

  @override
  String get adminLibDateAddedLabel => 'যোগ করার তারিখ নিন';

  @override
  String get adminLibDateAddedImport => 'লাইব্রেরিতে স্ক্যান করার তারিখ';

  @override
  String get adminLibDateAddedFile => 'ফাইল তৈরির তারিখ';

  @override
  String get adminLibMetadataTitle => 'মেটাডেটা ও ছবি';

  @override
  String get adminLibMetadataLangSection => 'পছন্দের মেটাডেটা ভাষা';

  @override
  String get adminLibChaptersSection => 'অধ্যায়';

  @override
  String get adminLibDummyChapterDuration => 'ডামি অধ্যায়ের দৈর্ঘ্য (সেকেন্ড)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'যেসব মিডিয়ায় অধ্যায় নেই, তার জন্য তৈরি করা অধ্যায়ের দৈর্ঘ্য। বন্ধ করতে 0 দিন।';

  @override
  String get adminLibChapterImageResolution => 'অধ্যায়ের ছবির রেজোলিউশন';

  @override
  String get adminLibNfoTitle => 'NFO সেটিংস';

  @override
  String get adminLibNfoHelp =>
      'NFO মেটাডেটা Kodi ও অনুরূপ ক্লায়েন্টের সঙ্গে সামঞ্জস্যপূর্ণ। যেসব লাইব্রেরি NFO মেটাডেটা সংরক্ষণ করে, এই সেটিংস সেগুলির সবগুলিতেই প্রযোজ্য।';

  @override
  String get adminLibKodiUser =>
      'NFO ফাইলে যে ব্যবহারকারীর দেখার তথ্য রাখা হবে';

  @override
  String get adminLibSaveImagePaths => 'NFO ফাইলে ছবির পাথ সংরক্ষণ করুন';

  @override
  String get adminLibPathSubstitution =>
      'NFO ছবির পাথের জন্য পাথ প্রতিস্থাপন চালু করুন';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart ছবিগুলি extrathumbs ফোল্ডারে কপি করুন';

  @override
  String get adminLibNone => 'কোনোটিই নয়';

  @override
  String adminLibRefreshDays(int days) {
    return '$days দিন';
  }

  @override
  String get adminLibEmbeddedTitles => 'এমবেড করা টাইটেল ব্যবহার করুন';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'এক্সট্রার জন্য এমবেড করা টাইটেল ব্যবহার করুন';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'এমবেড করা পর্বের তথ্য ব্যবহার করুন';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'এমবেড করা সাবটাইটেল অনুমোদন করুন';

  @override
  String get adminLibEmbeddedAllowAll => 'সব অনুমোদন করুন';

  @override
  String get adminLibEmbeddedAllowText => 'শুধু টেক্সট';

  @override
  String get adminLibEmbeddedAllowImage => 'শুধু ছবি';

  @override
  String get adminLibEmbeddedAllowNone => 'কোনোটিই নয়';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'এমবেড করা সাবটাইটেল থাকলে ডাউনলোড এড়িয়ে যান';

  @override
  String get adminLibSkipIfAudioMatches =>
      'অডিও ট্র্যাক ডাউনলোডের ভাষার সঙ্গে মিললে ডাউনলোড এড়িয়ে যান';

  @override
  String get adminLibRequirePerfectMatch => 'নিখুঁত সাবটাইটেল মিল আবশ্যক করুন';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'মিডিয়া ফোল্ডারে সাবটাইটেল সংরক্ষণ করুন';

  @override
  String get adminLibChapterImageExtraction => 'অধ্যায়ের ছবি বের করুন';

  @override
  String get adminLibChapterImagesDuringScan =>
      'লাইব্রেরি স্ক্যানের সময় অধ্যায়ের ছবি বের করুন';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay ছবি এক্সট্র্যাকশন চালু করুন';

  @override
  String get adminLibTrickplayDuringScan =>
      'লাইব্রেরি স্ক্যানের সময় Trickplay ছবি বের করুন';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'মিডিয়া ফোল্ডারে Trickplay ছবি সংরক্ষণ করুন';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'একাধিক ফোল্ডারে ছড়িয়ে থাকা সিরিজ স্বয়ংক্রিয়ভাবে একত্র করুন';

  @override
  String get adminLibSeasonZeroName => 'সিজন শূন্যের প্রদর্শন নাম';

  @override
  String get adminLibLufsScan =>
      'অডিও নরমালাইজেশনের জন্য LUFS স্ক্যান চালু করুন';

  @override
  String get adminLibPreferNonstandardArtist =>
      'নন-স্ট্যান্ডার্ড আর্টিস্ট ট্যাগ অগ্রাধিকার দিন';

  @override
  String get adminLibAutoAddToCollection =>
      'সিনেমাগুলি স্বয়ংক্রিয়ভাবে কালেকশনে যোগ করুন';

  @override
  String get adminLibraryNameRequired => 'লাইব্রেরির নাম প্রয়োজন';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'লাইব্রেরি তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLibraryName => 'লাইব্রেরির নাম';

  @override
  String get adminSelectedPaths => 'নির্বাচিত পথ:';

  @override
  String get adminCreateLibrary => 'লাইব্রেরি তৈরি করুন';

  @override
  String get paths => 'পথ:';

  @override
  String get adminDisableUser => 'ব্যবহারকারী অক্ষম করুন';

  @override
  String get adminEnableUser => 'ব্যবহারকারী সক্ষম করুন';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name নিষ্ক্রিয় করবেন? তারা সাইন ইন করতে সক্ষম হবে না.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name সক্ষম করবেন? তারা আবার সাইন ইন করতে পারবে।';
  }

  @override
  String adminUserDisabled(String name) {
    return 'ব্যবহারকারী \"$name\" নিষ্ক্রিয়';
  }

  @override
  String adminUserEnabled(String name) {
    return 'ব্যবহারকারী \"$name\" সক্ষম';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ব্যবহারকারী নীতি আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUsersLoadFailed => 'ব্যবহারকারীদের লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminSearchUsers => 'ব্যবহারকারীদের অনুসন্ধান করুন';

  @override
  String get adminEditUser => 'ব্যবহারকারী সম্পাদনা করুন';

  @override
  String get adminAddUser => 'ব্যবহারকারী যোগ করুন';

  @override
  String adminUserCreateFailed(String error) {
    return 'ব্যবহারকারী তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminCreateUser => 'ব্যবহারকারী তৈরি করুন';

  @override
  String get adminPasswordOptional => 'পাসওয়ার্ড (ঐচ্ছিক)';

  @override
  String get adminUsernameRequired => 'ব্যবহারকারীর নাম খালি থাকতে পারে না';

  @override
  String adminSaveFailed(String error) {
    return 'সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminPasswordsMismatch => 'পাসওয়ার্ড মেলে না';

  @override
  String adminFailed(String error) {
    return 'ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUserLoadFailed => 'ব্যবহারকারী লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminDeleteUser => 'ব্যবহারকারী মুছুন';

  @override
  String get admin => 'অ্যাডমিন';

  @override
  String get adminFullAccessWarning =>
      'প্রশাসকদের সার্ভারে সম্পূর্ণ অ্যাক্সেস আছে। সতর্কতার সাথে মঞ্জুর করুন।';

  @override
  String get administrator => 'প্রশাসক';

  @override
  String get adminHiddenUser => 'লুকানো ব্যবহারকারী';

  @override
  String get adminAllowMediaPlayback => 'মিডিয়া প্লেব্যাকের অনুমতি দিন';

  @override
  String get adminAllowAudioTranscoding => 'অডিও ট্রান্সকোডিংয়ের অনুমতি দিন';

  @override
  String get adminAllowVideoTranscoding => 'ভিডিও ট্রান্সকোডিংয়ের অনুমতি দিন';

  @override
  String get adminAllowRemuxing => 'রিমক্সিং এর অনুমতি দিন';

  @override
  String get adminForceRemoteTranscoding => 'রিমোট সোর্স ট্রান্সকোডিং জোর করে';

  @override
  String get adminAllowContentDownloading => 'কন্টেন্ট ডাউনলোড করার অনুমতি দিন';

  @override
  String get adminAllowPublicSharing => 'পাবলিক শেয়ারিং অনুমতি দিন';

  @override
  String get adminAllowRemoteControl =>
      'অন্যান্য ব্যবহারকারীদের রিমোট কন্ট্রোলের অনুমতি দিন';

  @override
  String get adminAllowSharedDeviceControl =>
      'শেয়ার করা ডিভাইস নিয়ন্ত্রণের অনুমতি দিন';

  @override
  String get adminAllowRemoteAccess => 'দূরবর্তী অ্যাক্সেসের অনুমতি দিন';

  @override
  String get adminLeaveEmptyNoLimit => 'কোন সীমা জন্য খালি ছেড়ে দিন';

  @override
  String get adminMaxActiveSessions => 'সর্বাধিক সক্রিয় সেশন';

  @override
  String get adminAllowLiveTvAccess => 'লাইভ টিভি অ্যাক্সেসের অনুমতি দিন';

  @override
  String get adminAllowLiveTvManagement => 'লাইভ টিভি পরিচালনার অনুমতি দিন';

  @override
  String get adminAllowCollectionManagement => 'সংগ্রহ পরিচালনার অনুমতি দিন';

  @override
  String get adminAllowSubtitleManagement => 'সাবটাইটেল পরিচালনার অনুমতি দিন';

  @override
  String get adminAllowLyricManagement => 'লিরিক পরিচালনার অনুমতি দিন';

  @override
  String get adminEnableAllLibraryAccess =>
      'সমস্ত লাইব্রেরিতে অ্যাক্সেস সক্ষম করুন৷';

  @override
  String get adminChangePassword => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String get adminNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get adminConfirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get adminSetPassword => 'পাসওয়ার্ড সেট করুন';

  @override
  String get adminResetPassword => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get adminPasswordReset => 'পাসওয়ার্ড রিসেট';

  @override
  String get adminPasswordUpdated => 'পাসওয়ার্ড আপডেট করা হয়েছে';

  @override
  String get adminUserSettings => 'ব্যবহারকারীর সেটিংস';

  @override
  String get adminLibraryAccess => 'লাইব্রেরি অ্যাক্সেস';

  @override
  String get adminEnableAllDevices => 'সমস্ত ডিভাইসে অ্যাক্সেস সক্ষম করুন';

  @override
  String get adminEnableAllChannels => 'সমস্ত চ্যানেলে অ্যাক্সেস সক্ষম করুন৷';

  @override
  String get adminParentalControl => 'অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get adminMaxParentalRating => 'সর্বোচ্চ অনুমোদিত অভিভাবকীয় রেটিং';

  @override
  String get adminMaxParentalRatingHint =>
      'এর চেয়ে বেশি রেটিংয়ের কনটেন্ট এই ব্যবহারকারীর কাছে লুকানো থাকবে।';

  @override
  String get adminParentalRatingNone => 'কোনোটিই নয়';

  @override
  String get adminBlockUnratedItems =>
      'রেটিং তথ্য নেই বা অচেনা, এমন আইটেম ব্লক করুন';

  @override
  String get adminUnratedBook => 'বই';

  @override
  String get adminUnratedChannelContent => 'চ্যানেল';

  @override
  String get adminUnratedLiveTvChannel => 'লাইভ টিভি';

  @override
  String get adminUnratedMovie => 'সিনেমা';

  @override
  String get adminUnratedMusic => 'মিউজিক';

  @override
  String get adminUnratedTrailer => 'ট্রেলার';

  @override
  String get adminUnratedSeries => 'শো';

  @override
  String get adminAccessSchedules => 'অ্যাক্সেসের সময়সূচি';

  @override
  String get adminAccessSchedulesHint =>
      'শুধু নিচের নির্ধারিত সময়ে অ্যাক্সেস অনুমোদন করুন। কোনও সময়সূচি না থাকলে সারাদিনই অ্যাক্সেস অনুমোদিত।';

  @override
  String get adminAddSchedule => 'সময়সূচি যোগ করুন';

  @override
  String get adminScheduleDay => 'দিন';

  @override
  String get adminScheduleStart => 'শুরু';

  @override
  String get adminScheduleEnd => 'শেষ';

  @override
  String get adminDayEveryday => 'প্রতিদিন';

  @override
  String get adminDayWeekday => 'কর্মদিবস';

  @override
  String get adminDayWeekend => 'সপ্তাহান্ত';

  @override
  String get adminDaySunday => 'রবিবার';

  @override
  String get adminDayMonday => 'সোমবার';

  @override
  String get adminDayTuesday => 'মঙ্গলবার';

  @override
  String get adminDayWednesday => 'বুধবার';

  @override
  String get adminDayThursday => 'বৃহস্পতিবার';

  @override
  String get adminDayFriday => 'শুক্রবার';

  @override
  String get adminDaySaturday => 'শনিবার';

  @override
  String get adminAllowedTags => 'অনুমোদিত ট্যাগ';

  @override
  String get adminAllowedTagsHint =>
      'শুধু এই ট্যাগযুক্ত কনটেন্ট দেখানো হবে। সব অনুমোদন করতে খালি রাখুন।';

  @override
  String get adminBlockedTags => 'ব্লক করা ট্যাগ';

  @override
  String get adminBlockedTagsHint =>
      'এই ট্যাগযুক্ত কনটেন্ট এই ব্যবহারকারীর কাছে লুকানো থাকবে।';

  @override
  String get adminAddTag => 'ট্যাগ যোগ করুন';

  @override
  String get adminAuthProvider => 'অথেনটিকেশন প্রোভাইডার';

  @override
  String get adminPasswordResetProvider => 'পাসওয়ার্ড রিসেট প্রোভাইডার';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'লকআউটের আগে সর্বোচ্চ ব্যর্থ লগইন চেষ্টা';

  @override
  String get adminLoginAttemptsHint =>
      'ডিফল্টের জন্য 0 দিন, অথবা লকআউট বন্ধ করতে -1 দিন।';

  @override
  String get adminSyncPlayAccess => 'SyncPlay অ্যাক্সেস';

  @override
  String get adminSyncPlayCreateAndJoin => 'গ্রুপ তৈরি ও যোগদানের অনুমতি দিন';

  @override
  String get adminSyncPlayJoin => 'গ্রুপে যোগদানের অনুমতি দিন';

  @override
  String get adminSyncPlayNone => 'অ্যাক্সেস নেই';

  @override
  String get adminContentDeletionFolders => 'কনটেন্ট মুছে ফেলার অনুমতি দিন';

  @override
  String get adminResetPasswordWarning =>
      'এটি পাসওয়ার্ড মুছে ফেলবে। ব্যবহারকারী পাসওয়ার্ড ছাড়াই লগ ইন করতে পারবেন।';

  @override
  String adminServerReturnedHttp(int status) {
    return 'সার্ভার HTTP $status ফেরত দিয়েছে';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'আপনি কি $name মুছতে চান?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'ব্যবহারকারী \"$name\" মুছে ফেলা হয়েছে';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ব্যবহারকারী মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminCreateApiKey => 'API কী তৈরি করুন';

  @override
  String get adminAppName => 'অ্যাপের নাম';

  @override
  String get adminApiKeyCreated => 'API কী তৈরি করা হয়েছে';

  @override
  String get adminApiKeyCreatedNoToken =>
      'কী সফলভাবে তৈরি করা হয়েছে। সার্ভার টোকেন ফেরত দেয়নি। সার্ভার API কী চেক করুন।';

  @override
  String get adminKeyCopied => 'ক্লিপবোর্ডে কী কপি করা হয়েছে';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'কী তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'সার্ভার প্রতিক্রিয়া থেকে কী টোকেন অনুপস্থিত৷';

  @override
  String get adminRevokeApiKey => 'API কী প্রত্যাহার করুন';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name এর জন্য কী প্রত্যাহার করবেন?';
  }

  @override
  String get adminApiKeyRevoked => 'API কী প্রত্যাহার করা হয়েছে৷';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'কী প্রত্যাহার করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API কী লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminApiKeysTitle => 'API কী';

  @override
  String get adminCreateKey => 'কী তৈরি করুন';

  @override
  String get adminNoApiKeys => 'কোনো API কী পাওয়া যায়নি';

  @override
  String get adminUnknownApp => 'অজানা অ্যাপ';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'টোকেন: $token\\nনির্মিত: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'ব্যাকআপ তৈরি করুন';

  @override
  String get adminBackupDatabase => 'ডেটাবেস';

  @override
  String get adminBackupDatabaseAlways => 'সবসময় অন্তর্ভুক্ত';

  @override
  String get adminBackupMetadata => 'মেটাডেটা';

  @override
  String get adminBackupSubtitles => 'সাবটাইটেল';

  @override
  String get adminBackupTrickplay => 'Trickplay ছবি';

  @override
  String get adminCreatingBackup => 'ব্যাকআপ তৈরি করা হচ্ছে...';

  @override
  String get adminBackupCreated => 'ব্যাকআপ সফলভাবে তৈরি করা হয়েছে';

  @override
  String adminBackupCreateFailed(String error) {
    return 'ব্যাকআপ তৈরি করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'সার্ভার প্রতিক্রিয়ায় ব্যাকআপ পথ অনুপস্থিত৷';

  @override
  String adminBackupManifest(String name) {
    return 'ম্যানিফেস্ট: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'ম্যানিফেস্ট লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminConfirmRestore => 'পুনরুদ্ধার নিশ্চিত করুন';

  @override
  String get adminRestoringBackup => 'ব্যাকআপ পুনরুদ্ধার করা হচ্ছে...';

  @override
  String adminRestoreFailed(String error) {
    return 'ব্যাকআপ পুনরুদ্ধার করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'ব্যাকআপ লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminCreateBackup => 'ব্যাকআপ তৈরি করুন';

  @override
  String get adminNoBackups => 'কোন ব্যাকআপ পাওয়া যায়নি';

  @override
  String get adminViewDetails => 'বিস্তারিত দেখুন';

  @override
  String get restore => 'পুনরুদ্ধার করুন';

  @override
  String get adminLogsLoadFailed => 'সার্ভার লগ লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminNoLogFiles => 'কোনো লগ ফাইল পাওয়া যায়নি';

  @override
  String get adminLogCopied => 'ক্লিপবোর্ডে লগ কপি করা হয়েছে';

  @override
  String get adminSaveLogFile => 'লগ ফাইল সংরক্ষণ করুন';

  @override
  String adminSavedTo(String path) {
    return '$path এ সংরক্ষিত';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ফাইল সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName লোড করতে ব্যর্থ হয়েছে';
  }

  @override
  String get adminSearchInLog => 'লগ ইন অনুসন্ধান করুন';

  @override
  String get adminNoMatchingLines => 'কোন মিল লাইন';

  @override
  String adminTasksLoadFailed(String error) {
    return 'কার্যগুলি লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoScheduledTasks => 'কোনো নির্ধারিত কাজ পাওয়া যায়নি';

  @override
  String get adminNoTasksMatchFilter =>
      'বর্তমান ফিল্টারের সাথে কোনো কাজ মেলে না';

  @override
  String adminTaskStartFailed(String error) {
    return 'কাজ শুরু করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'টাস্ক থামাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'টাস্ক লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRunNow => 'এখন চালান';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ট্রিগার সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ট্রিগার যোগ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLastExecution => 'শেষ মৃত্যুদন্ড';

  @override
  String get adminTriggers => 'ট্রিগার';

  @override
  String get adminAddTrigger => 'ট্রিগার যোগ করুন';

  @override
  String get adminNoTriggers => 'কোনো ট্রিগার কনফিগার করা নেই';

  @override
  String get adminTriggerType => 'ট্রিগার প্রকার';

  @override
  String get adminNoLimit => 'কোন সীমা নেই';

  @override
  String adminHours(String hours) {
    return '$hours ঘন্টা(গুলি)';
  }

  @override
  String get adminDayOfWeek => 'সপ্তাহের দিন';

  @override
  String get adminSearchPlugins => 'প্লাগইন অনুসন্ধান করুন...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'প্লাগইন টগল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUninstallPlugin => 'প্লাগইন আনইনস্টল করুন';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'আপনি কি \"$name\" আনইনস্টল করার বিষয়ে নিশ্চিত?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'প্লাগইন আনইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'প্যাকেজ ইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'আপডেট ইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'প্লাগইনগুলি লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'কোনো প্লাগইন আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminNoPluginsInstalled => 'কোন প্লাগইন ইনস্টল করা নেই';

  @override
  String adminInstallUpdate(String version) {
    return 'আপডেট ইনস্টল করুন (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'ক্যাটালগ লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'কোনো প্যাকেজ আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminNoPackagesAvailable => 'কোন প্যাকেজ উপলব্ধ';

  @override
  String get adminExperimentalIntegration => 'পরীক্ষামূলক ইন্টিগ্রেশন';

  @override
  String get adminExperimentalWarning =>
      'প্লাগইন সেটিংস ইন্টিগ্রেশন এখনও পরীক্ষামূলক। কিছু সেটিংস পৃষ্ঠা সঠিকভাবে রেন্ডার নাও হতে পারে।';

  @override
  String get continueAction => 'চালিয়ে যান';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'সার্ভার পুনরায় চালু করার পরে \"$name\" সরানো হবে';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'আনইনস্টল করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" আপডেট করা হচ্ছে v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'প্লাগইন লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminPluginNotFound => 'প্লাগইন পাওয়া যায়নি';

  @override
  String adminPluginVersion(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get adminEnablePlugin => 'প্লাগইন সক্ষম করুন';

  @override
  String get adminPluginSettingsPage => 'প্লাগইন সেটিংস পৃষ্ঠা';

  @override
  String get adminRevisionHistory => 'পুনর্বিবেচনার ইতিহাস';

  @override
  String get adminNoChangelog => 'কোন চেঞ্জলগ উপলব্ধ নেই।';

  @override
  String get adminRemoveRepository => 'সংগ্রহস্থল সরান';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'আপনি কি \"$name\" সরানোর বিষয়ে নিশ্চিত?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'সংগ্রহস্থল সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'সংগ্রহস্থল লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRepositoryNameHint => 'যেমন Jellyfin স্থিতিশীল';

  @override
  String get adminRepositoryUrl => 'সংগ্রহস্থল URL';

  @override
  String get adminAddEntry => 'এন্ট্রি যোগ করুন';

  @override
  String get adminInvalidUrl => 'অবৈধ URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'প্লাগইন সেটিংস লোড করতে অক্ষম: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'খোলা যায়নি $uri';
  }

  @override
  String get adminOpenInBrowser => 'ব্রাউজারে খুলুন';

  @override
  String get adminOpenExternally => 'বাহ্যিকভাবে খুলুন';

  @override
  String get adminGeneralSettings => 'সাধারণ সেটিংস';

  @override
  String get adminServerName => 'সার্ভারের নাম';

  @override
  String get adminPreferredMetadataCountry => 'পছন্দের মেটাডেটা দেশ';

  @override
  String get adminCachePath => 'ক্যাশে পথ';

  @override
  String get adminMetadataPath => 'মেটাডেটা পথ';

  @override
  String get adminLibraryScanConcurrency => 'লাইব্রেরি স্ক্যান কনকারেন্সি';

  @override
  String get adminParallelImageEncodingLimit => 'সমান্তরাল ছবি এনকোডিং সীমা';

  @override
  String get adminSlowResponseThreshold => 'ধীর প্রতিক্রিয়া থ্রেশহোল্ড (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'ব্র্যান্ডিং সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminLoginDisclaimer => 'লগইন দাবিত্যাগ';

  @override
  String get adminLoginDisclaimerHint =>
      'লগইন ফর্মের নিচে এইচটিএমএল প্রদর্শিত হবে';

  @override
  String get adminCustomCss => 'কাস্টম সিএসএস';

  @override
  String get adminCustomCssHint =>
      'কাস্টম CSS ওয়েব ইন্টারফেসে প্রয়োগ করা হয়েছে';

  @override
  String get adminEnableSplashScreen => 'স্প্ল্যাশ স্ক্রিন সক্ষম করুন';

  @override
  String get adminStreamingLoadFailed =>
      'স্ট্রিমিং সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminStreamingDescription =>
      'দূরবর্তী সংযোগের জন্য বিশ্বব্যাপী স্ট্রিমিং বিটরেট সীমা সেট করুন।';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'দূরবর্তী ক্লায়েন্ট বিটরেট সীমা (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'সীমাহীনের জন্য খালি বা 0 ছেড়ে দিন';

  @override
  String get adminPlaybackLoadFailed => 'প্লেব্যাক সেটিংস লোড করতে ব্যর্থ৷';

  @override
  String get adminHardwareAcceleration => 'হার্ডওয়্যার ত্বরণ';

  @override
  String get adminVaapiDevice => 'VA-API ডিভাইস';

  @override
  String get adminEnableHardwareEncoding => 'হার্ডওয়্যার এনকোডিং সক্ষম করুন';

  @override
  String get adminEnableHardwareDecoding =>
      'এর জন্য হার্ডওয়্যার ডিকোডিং সক্ষম করুন:';

  @override
  String get adminEncodingThreads => 'থ্রেড এনকোডিং';

  @override
  String get adminAutomatic => '0 = স্বয়ংক্রিয়';

  @override
  String get adminTranscodingTempPath => 'টেম্প পাথ ট্রান্সকোডিং';

  @override
  String get adminEnableFallbackFont => 'ফলব্যাক ফন্ট সক্রিয় করুন';

  @override
  String get adminFallbackFontPath => 'ফলব্যাক ফন্ট পাথ';

  @override
  String get adminAllowSegmentDeletion => 'সেগমেন্ট মুছে ফেলার অনুমতি দিন';

  @override
  String get adminSegmentKeepSeconds => 'সেগমেন্ট রাখা (সেকেন্ড)';

  @override
  String get adminThrottleBuffering => 'থ্রটল বাফারিং';

  @override
  String get adminTrickplayLoadFailed => 'Trickplay সেটিংস লোড করা যায়নি';

  @override
  String get adminEnableHardwareAcceleration => 'হার্ডওয়্যার ত্বরণ সক্ষম করুন';

  @override
  String get adminEnableKeyFrameExtraction =>
      'কী ফ্রেম শুধুমাত্র নিষ্কাশন সক্ষম করুন';

  @override
  String get adminKeyFrameSubtitle => 'দ্রুত কিন্তু কম নির্ভুলতা';

  @override
  String get adminScanBehavior => 'স্ক্যান আচরণ';

  @override
  String get adminProcessPriority => 'প্রক্রিয়া অগ্রাধিকার';

  @override
  String get adminImageSettings => 'ইমেজ সেটিংস';

  @override
  String get adminIntervalMs => 'ব্যবধান (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'কত ঘন ঘন ফ্রেম ক্যাপচার';

  @override
  String get adminWidthResolutions => 'প্রস্থ রেজল্যুশন';

  @override
  String get adminTileWidth => 'টালি প্রস্থ';

  @override
  String get adminTileHeight => 'টালি উচ্চতা';

  @override
  String get adminQualitySubtitle => 'নিম্ন মান = ভাল মানের, বড় ফাইল';

  @override
  String get adminProcessThreads => 'প্রক্রিয়া থ্রেড';

  @override
  String get adminResumeLoadFailed =>
      'জীবনবৃত্তান্ত সেটিংস লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminResumeDescription =>
      'কন্টেন্ট কখন আংশিকভাবে বাজানো বা সম্পূর্ণভাবে বাজানো হিসাবে চিহ্নিত করা উচিত তা কনফিগার করুন।';

  @override
  String get adminMinResumePercentage => 'ন্যূনতম জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminMinResumeSubtitle =>
      'বিষয়বস্তু অগ্রগতি সংরক্ষণ করতে এই শতাংশ অতিক্রম করা আবশ্যক';

  @override
  String get adminMaxResumePercentage => 'সর্বোচ্চ জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminMaxResumeSubtitle =>
      'এই শতাংশের পরে বিষয়বস্তু সম্পূর্ণরূপে বাজানো বলে মনে করা হয়';

  @override
  String get adminMinResumeDuration =>
      'ন্যূনতম জীবনবৃত্তান্তের সময়কাল (সেকেন্ড)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'এর চেয়ে ছোট আইটেমগুলি পুনরায় শুরু করা যায় না';

  @override
  String get adminMinAudiobookResume => 'ন্যূনতম অডিওবুক সারসংকলন শতাংশ';

  @override
  String get adminMaxAudiobookResume => 'সর্বাধিক অডিওবুক সারসংকলন শতাংশ';

  @override
  String get adminNetworkingLoadFailed =>
      'নেটওয়ার্কিং সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminNetworkingWarning =>
      'নেটওয়ার্কিং সেটিংসে পরিবর্তনের জন্য সার্ভার পুনরায় চালু করার প্রয়োজন হতে পারে।';

  @override
  String get adminEnableRemoteAccess => 'দূরবর্তী অ্যাক্সেস সক্ষম করুন';

  @override
  String get ports => 'বন্দর';

  @override
  String get adminHttpPort => 'HTTP পোর্ট';

  @override
  String get adminHttpsPort => 'HTTPS পোর্ট';

  @override
  String get adminPublicHttpsPort => 'পাবলিক HTTPS পোর্ট';

  @override
  String get adminBaseUrl => 'বেস URL';

  @override
  String get adminBaseUrlHint => 'যেমন /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS সক্ষম করুন';

  @override
  String get adminLocalNetwork => 'স্থানীয় নেটওয়ার্ক';

  @override
  String get adminLocalNetworkAddresses => 'স্থানীয় নেটওয়ার্ক ঠিকানা';

  @override
  String get adminKnownProxies => 'পরিচিত প্রক্সি';

  @override
  String get adminRemoteIpFilter => 'রিমোট আইপি ফিল্টার';

  @override
  String get adminRemoteIpFilterEntries => 'দূরবর্তী আইপি ফিল্টার';

  @override
  String get adminCertificatePath => 'শংসাপত্রের পথ';

  @override
  String get whitelist => 'হোয়াইটলিস্ট';

  @override
  String get blacklist => 'কালো তালিকা';

  @override
  String get notSet => 'সেট করা হয়নি';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'মেটাডেটা লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminRefreshMetadata => 'মেটাডেটা রিফ্রেশ করুন';

  @override
  String get recursive => 'পুনরাবৃত্তিমূলক';

  @override
  String get adminReplaceAllMetadata => 'সমস্ত মেটাডেটা প্রতিস্থাপন করুন';

  @override
  String get adminMetadataRefreshRequested =>
      'মেটাডেটা রিফ্রেশ অনুরোধ করা হয়েছে';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'মেটাডেটা রিফ্রেশ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminNoRemoteMatches => 'কোনো দূরবর্তী মিল খুঁজে পাওয়া যায়নি';

  @override
  String get adminRemoteResults => 'দূরবর্তী ফলাফল';

  @override
  String get adminRemoteMetadataApplied =>
      'দূরবর্তী মেটাডেটা প্রয়োগ করা হয়েছে';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'দূরবর্তী অনুসন্ধান ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUpdateContentType => 'কন্টেন্ট টাইপ আপডেট করুন';

  @override
  String get adminContentType => 'বিষয়বস্তুর প্রকার';

  @override
  String get adminContentTypeUpdated => 'বিষয়বস্তুর প্রকার আপডেট করা হয়েছে';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'বিষয়বস্তুর প্রকার আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'মেটাডেটা সম্পাদক লোড করতে ব্যর্থ হয়েছে';

  @override
  String get adminNoPeopleEntries => 'কোন মানুষ এন্ট্রি';

  @override
  String get adminNoExternalIds => 'কোন বহিরাগত আইডি উপলব্ধ';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType ছবি আপডেট করা হয়েছে';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'ছবি ডাউনলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'অসমর্থিত চিত্র বিন্যাস';

  @override
  String get adminImageReadFailed => 'নির্বাচিত ছবি পড়তে ব্যর্থ হয়েছে';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType ছবি আপলোড করা হয়েছে';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'ছবি আপলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType ছবি মুছুন';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType ছবি মুছে ফেলা হয়েছে';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'ছবি মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminAllProviders => 'সমস্ত প্রদানকারী';

  @override
  String get adminNoRemoteImages => 'কোন দূরবর্তী ছবি পাওয়া যায়নি';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'টিউনার আবিষ্কার ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U টিউনার';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ফাইল বা URL';

  @override
  String get adminTunerIpAddress => 'টিউনারের IP ঠিকানা';

  @override
  String get adminTunerFriendlyName => 'সহজবোধ্য নাম';

  @override
  String get adminTunerUserAgent => 'ইউজার এজেন্ট';

  @override
  String get adminTunerCount => 'একযোগে সংযোগের সীমা';

  @override
  String get adminTunerCountHelp =>
      'টিউনার একসঙ্গে সর্বাধিক যতগুলি স্ট্রিম অনুমোদন করে। সীমাহীন করতে 0 দিন।';

  @override
  String get adminTunerFallbackBitrate => 'ফলব্যাক সর্বোচ্চ স্ট্রিমিং বিটরেট';

  @override
  String get adminTunerImportFavoritesOnly =>
      'শুধু পছন্দের চ্যানেল ইমপোর্ট করুন';

  @override
  String get adminTunerAllowHwTranscoding =>
      'হার্ডওয়্যার ট্রান্সকোডিং অনুমোদন করুন';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 ট্রান্সকোডিং কনটেইনার অনুমোদন করুন';

  @override
  String get adminTunerAllowStreamSharing => 'স্ট্রিম শেয়ারিং অনুমোদন করুন';

  @override
  String get adminTunerEnableStreamLooping => 'স্ট্রিম লুপিং চালু করুন';

  @override
  String get adminTunerIgnoreDts => 'DTS উপেক্ষা করুন';

  @override
  String get adminTunerReadAtNativeFramerate => 'নেটিভ ফ্রেম রেটে ইনপুট পড়ুন';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ফাইল বা URL';

  @override
  String get adminXmltvMoviePrefix => 'সিনেমার প্রিফিক্স';

  @override
  String get adminXmltvMovieCategories => 'সিনেমার বিভাগ';

  @override
  String get adminXmltvCategoriesHelp =>
      'একাধিক বিভাগ ভার্টিক্যাল বার দিয়ে আলাদা করুন।';

  @override
  String get adminXmltvKidsCategories => 'শিশুদের বিভাগ';

  @override
  String get adminXmltvNewsCategories => 'সংবাদের বিভাগ';

  @override
  String get adminXmltvSportsCategories => 'খেলাধুলার বিভাগ';

  @override
  String get adminSdUsername => 'ব্যবহারকারীর নাম';

  @override
  String get adminSdPassword => 'পাসওয়ার্ড';

  @override
  String get adminSdCountry => 'দেশ';

  @override
  String get adminSdCountrySelect => 'একটি দেশ বেছে নিন';

  @override
  String get adminSdPostalCode => 'পোস্টাল কোড';

  @override
  String get adminEnableAllTuners => 'সব টিউনার চালু করুন';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'টিউনার সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'প্রদানকারী সরাতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'সিরিজ রেকর্ডিং পাথ';

  @override
  String get adminMovieRecordingPath => 'সিনেমা রেকর্ডিংয়ের পাথ';

  @override
  String get adminGuideDaysAuto => 'স্বয়ংক্রিয়';

  @override
  String get adminRecordingPostProcessor => 'পোস্ট-প্রসেসিং অ্যাপ্লিকেশনের পাথ';

  @override
  String get adminRecordingPostProcessorArgs => 'পোস্ট-প্রসেসরের আর্গুমেন্ট';

  @override
  String get adminSaveRecordingNfo => 'রেকর্ডিংয়ের NFO মেটাডেটা সংরক্ষণ করুন';

  @override
  String get adminSaveRecordingImages => 'রেকর্ডিংয়ের ছবি সংরক্ষণ করুন';

  @override
  String get adminLiveTvSectionPaths => 'রেকর্ডিংয়ের পাথ';

  @override
  String get adminLiveTvSectionPostProcessing => 'পোস্ট-প্রসেসিং';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'সেটিংস সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'লাইভ টিভি প্রশাসন লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get adminTunerDevices => 'টিউনার ডিভাইস';

  @override
  String get adminNoTunerHosts => 'কোনো টিউনার হোস্ট কনফিগার করা নেই';

  @override
  String get adminGuideProviders => 'গাইড প্রদানকারী';

  @override
  String get adminGuideRefreshStarted => 'গাইড ডেটা রিফ্রেশ শুরু হয়েছে';

  @override
  String get adminGuideRefreshUnavailable =>
      'এই সার্ভারে গাইড রিফ্রেশ টাস্কটি নেই।';

  @override
  String get adminNoListingProviders =>
      'কোনো তালিকা প্রদানকারী কনফিগার করা নেই';

  @override
  String get adminSettingsSaved => 'সেটিংস সংরক্ষিত';

  @override
  String get adminBackupsNotAvailable =>
      'এই সার্ভার বিল্ডে ব্যাকআপ পাওয়া যায় না।';

  @override
  String get adminRestoreWarning1 =>
      'পুনরুদ্ধার করা সমস্ত বর্তমান সার্ভার ডেটা ব্যাকআপ ডেটা দিয়ে প্রতিস্থাপন করবে।';

  @override
  String get adminRestoreWarning2 =>
      'বর্তমান সার্ভার সেটিংস, ব্যবহারকারী এবং লাইব্রেরি ডেটা ওভাররাইট করা হবে।';

  @override
  String get adminRestoreWarning3 =>
      'পুনরুদ্ধারের পরে সার্ভার পুনরায় চালু হবে।';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name এখন ব্যাকআপ পুনরুদ্ধার করবেন?';
  }

  @override
  String get adminBackupsTitle => 'ব্যাকআপ';

  @override
  String get adminUnknownDate => 'অজানা তারিখ';

  @override
  String get adminUnnamedBackup => 'নামহীন ব্যাকআপ';

  @override
  String get adminApply => 'প্রয়োগ করুন';

  @override
  String get adminLogsTitle => 'সার্ভার লগ';

  @override
  String get adminLogsNewestFirst => 'নতুন প্রথম';

  @override
  String get adminLogsOldestFirst => 'প্রাচীনতম প্রথম';

  @override
  String get adminLogsJustNow => 'এইমাত্র';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes মিঃ আগে';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours ঘন্টা আগে';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days দিন আগে';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName লোড করতে ব্যর্থ হয়েছে';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count মিল';
  }

  @override
  String get adminLogViewerNoMatches => 'কোন মিল লাইন';

  @override
  String get adminMetadataEditorTitle => 'মেটাডেটা সম্পাদক';

  @override
  String get adminMetadataIdentify => 'শনাক্ত করুন';

  @override
  String get adminMetadataType => 'টাইপ';

  @override
  String get adminMetadataDetails => 'বিস্তারিত';

  @override
  String get adminMetadataExternalIds => 'বাহ্যিক আইডি';

  @override
  String get adminMetadataImages => 'ছবি';

  @override
  String get adminMetadataFieldTitle => 'শিরোনাম';

  @override
  String get adminMetadataFieldSortTitle => 'বাছাই শিরোনাম';

  @override
  String get adminMetadataFieldOriginalTitle => 'মূল শিরোনাম';

  @override
  String get adminMetadataFieldPremiereDate =>
      'প্রিমিয়ারের তারিখ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'শেষ তারিখ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'উৎপাদন বছর';

  @override
  String get adminMetadataFieldOfficialRating => 'অফিসিয়াল রেটিং';

  @override
  String get adminMetadataFieldCommunityRating => 'সম্প্রদায় রেটিং';

  @override
  String get adminMetadataFieldCriticRating => 'সমালোচক রেটিং';

  @override
  String get adminMetadataFieldCustomRating => 'কাস্টম রেটিং';

  @override
  String get adminMetadataFieldTagline => 'ট্যাগলাইন';

  @override
  String get adminMetadataFieldOverview => 'ওভারভিউ';

  @override
  String get adminMetadataFieldDisplayOrder => 'প্রদর্শনের ক্রম';

  @override
  String get adminMetadataDisplayOrderAired => 'প্রচারিত';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'মূল প্রচারের তারিখ';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'অ্যাবসলিউট';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'ডিজিটাল';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'কাহিনির ধারা';

  @override
  String get adminMetadataDisplayOrderProduction => 'প্রযোজনা';

  @override
  String get adminMetadataDisplayOrderTv => 'টিভি';

  @override
  String get adminMetadataDisplayOrderAlternate => 'বিকল্প';

  @override
  String get adminMetadataDisplayOrderRegional => 'আঞ্চলিক';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'বিকল্প DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'পরিবর্তনের তারিখ';

  @override
  String get adminMetadataDisplayOrderSortName => 'সাজানোর নাম';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'মুক্তির তারিখ';

  @override
  String get adminMetadataSettings => 'মেটাডেটা সেটিংস';

  @override
  String get adminMetadataDownloadLanguage => 'পছন্দের ডাউনলোড ভাষা';

  @override
  String get adminMetadataCountryRegion => 'দেশ/অঞ্চল';

  @override
  String get adminMetadataInheritHelp =>
      'মূল আইটেম বা সার্ভারের ডিফল্ট থেকে সেটিংটি নিতে এটি ডিফল্ট অবস্থায় রাখুন।';

  @override
  String get adminMetadataField3DFormat => '3D ফরম্যাট';

  @override
  String get adminMetadataPersonKindActor => 'অভিনয়শিল্পী';

  @override
  String get adminMetadataPersonKindDirector => 'পরিচালক';

  @override
  String get adminMetadataPersonKindComposer => 'সুরকার';

  @override
  String get adminMetadataPersonKindWriter => 'লেখক';

  @override
  String get adminMetadataPersonKindGuestStar => 'অতিথি শিল্পী';

  @override
  String get adminMetadataPersonKindProducer => 'প্রযোজক';

  @override
  String get adminMetadataPersonKindConductor => 'কন্ডাক্টর';

  @override
  String get adminMetadataPersonKindLyricist => 'গীতিকার';

  @override
  String get adminMetadataPersonKindArranger => 'সংগীত আয়োজক';

  @override
  String get adminMetadataPersonKindEngineer => 'ইঞ্জিনিয়ার';

  @override
  String get adminMetadataPersonKindMixer => 'মিক্সার';

  @override
  String get adminMetadataPersonKindRemixer => 'রিমিক্সার';

  @override
  String get adminMetadataPersonKindCreator => 'নির্মাতা';

  @override
  String get adminMetadataPersonKindArtist => 'শিল্পী';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'অ্যালবাম শিল্পী';

  @override
  String get adminMetadataPersonKindAuthor => 'লেখক';

  @override
  String get adminMetadataPersonKindIllustrator => 'চিত্রকর';

  @override
  String get adminMetadataPersonKindPenciller => 'পেন্সিল শিল্পী';

  @override
  String get adminMetadataPersonKindInker => 'ইঙ্কার';

  @override
  String get adminMetadataPersonKindColorist => 'কালারিস্ট';

  @override
  String get adminMetadataPersonKindLetterer => 'লেটারার';

  @override
  String get adminMetadataPersonKindCoverArtist => 'প্রচ্ছদ শিল্পী';

  @override
  String get adminMetadataPersonKindEditor => 'সম্পাদক';

  @override
  String get adminMetadataPersonKindTranslator => 'অনুবাদক';

  @override
  String get adminMetadataPersonKindNarrator => 'বর্ণনাকারী';

  @override
  String get adminMetadataAirDays => 'সম্প্রচারের দিন';

  @override
  String get adminMetadataLockItem =>
      'ভবিষ্যতে মেটাডেটা পরিবর্তন আটকাতে এই আইটেমটি লক করুন';

  @override
  String get adminMetadataEnabledFields => 'সক্রিয় ফিল্ড';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'কোনো ফিল্ড লক করতে এবং সেটির তথ্য পরিবর্তন হওয়া আটকাতে টিকচিহ্ন তুলে নিন।';

  @override
  String get adminMetadataLockFieldName => 'নাম';

  @override
  String get adminMetadataLockFieldOverview => 'ওভারভিউ';

  @override
  String get adminMetadataLockFieldGenres => 'জেনারস';

  @override
  String get adminMetadataLockFieldOfficialRating => 'অভিভাবকীয় রেটিং';

  @override
  String get adminMetadataLockFieldCast => 'মানুষ';

  @override
  String get adminMetadataLockFieldProductionLocations => 'প্রযোজনার স্থান';

  @override
  String get adminMetadataLockFieldBirthLocation => 'জন্মস্থান';

  @override
  String get adminMetadataLockFieldRuntime => 'রানটাইম';

  @override
  String get adminMetadataLockFieldStudios => 'স্টুডিও';

  @override
  String get adminMetadataLockFieldTags => 'ট্যাগ';

  @override
  String get adminMetadataGenres => 'জেনারস';

  @override
  String get adminMetadataTags => 'ট্যাগ';

  @override
  String get adminMetadataStudios => 'স্টুডিও';

  @override
  String get adminMetadataPeople => 'মানুষ';

  @override
  String get adminMetadataAddGenre => 'জেনার যোগ করুন';

  @override
  String get adminMetadataAddTag => 'ট্যাগ যোগ করুন';

  @override
  String get adminMetadataAddStudio => 'স্টুডিও যোগ করুন';

  @override
  String get adminMetadataAddPerson => 'ব্যক্তি যোগ করুন';

  @override
  String get adminMetadataEditPerson => 'ব্যক্তি সম্পাদনা করুন';

  @override
  String get adminMetadataRole => 'ভূমিকা';

  @override
  String get adminMetadataImagePrimary => 'প্রাথমিক';

  @override
  String get adminMetadataImageBackdrop => 'ব্যাকড্রপ';

  @override
  String get adminMetadataImageLogo => 'লোগো';

  @override
  String get adminMetadataImageBanner => 'ব্যানার';

  @override
  String get adminMetadataImageThumb => 'থাম্ব';

  @override
  String get adminMetadataProvider => 'প্রদানকারী';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType ছবি আপডেট করা হয়েছে';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType ছবি আপলোড করা হয়েছে';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType ছবি মুছে ফেলা হয়েছে';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'ছবি ডাউনলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'নির্বাচিত ছবি পড়তে ব্যর্থ হয়েছে';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'ছবি আপলোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType ছবি মুছুন';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'এটি আইটেম থেকে বর্তমান চিত্রটি সরিয়ে দেয়।';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'ছবি মুছে ফেলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType ছবি বেছে নিন';
  }

  @override
  String get adminMetadataUpload => 'আপলোড করুন';

  @override
  String get adminMetadataUpdate => 'আপডেট';

  @override
  String get adminMetadataRemoteImage => 'দূরবর্তী ছবি';

  @override
  String get adminPluginsInstalled => 'ইনস্টল করা হয়েছে';

  @override
  String get adminPluginsCatalog => 'ক্যাটালগ';

  @override
  String get adminPluginsActive => 'সক্রিয়';

  @override
  String get adminPluginsRestart => 'রিস্টার্ট করুন';

  @override
  String get adminPluginsRestartRequired => 'রিস্টার্ট প্রয়োজন';

  @override
  String get adminPluginsNoSearchResults =>
      'কোনো প্লাগইন আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminPluginsNoneInstalled => 'কোন প্লাগইন ইনস্টল করা নেই';

  @override
  String get adminPluginsNoneActive => 'কোনো সক্রিয় প্লাগইন নেই';

  @override
  String get adminPluginsNoneRequireRestart =>
      'কোনো প্লাগইনের জন্য সার্ভার রিস্টার্ট করার প্রয়োজন নেই';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'আপডেট উপলব্ধ: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'আপডেট উপলব্ধ';

  @override
  String get adminPluginsPendingRemoval => 'পুনঃসূচনা করার পরে অপসারণ মুলতুবি';

  @override
  String get adminPluginsChangesPending => 'পরিবর্তন মুলতুবি পুনঃসূচনা';

  @override
  String get adminPluginsEnable => 'সক্ষম করুন';

  @override
  String get adminPluginsDisable => 'নিষ্ক্রিয় করুন';

  @override
  String get adminPluginsInstallUpdate => 'আপডেট ইনস্টল করুন';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'আপডেট ইনস্টল করুন (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'কোনো প্যাকেজ আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminPluginsCatalogEmpty => 'কোন প্যাকেজ উপলব্ধ';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ইনস্টল করা হচ্ছে...';
  }

  @override
  String get adminPluginDetailExperimental => 'পরীক্ষামূলক ইন্টিগ্রেশন';

  @override
  String get adminPluginDetailExperimentalContent =>
      'প্লাগইন সেটিংস ইন্টিগ্রেশন এখনও পরীক্ষামূলক। কিছু ক্ষেত্র বা লেআউট এখনও সঠিকভাবে রেন্ডার নাও হতে পারে।';

  @override
  String get adminPluginDetailToggle404 =>
      'প্লাগইন টগল করতে ব্যর্থ হয়েছে৷ সার্ভার এই প্লাগইন সংস্করণ খুঁজে পায়নি. রিফ্রেশ প্লাগইন চেষ্টা করুন, তারপর আবার চেষ্টা করুন.';

  @override
  String get adminPluginDetailToggleDioError =>
      'প্লাগইন টগল করতে ব্যর্থ হয়েছে৷ বিস্তারিত জানার জন্য সার্ভার লগ চেক করুন.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name সেটিংস';
  }

  @override
  String get adminPluginDetailDetails => 'বিস্তারিত';

  @override
  String get adminPluginDetailDeveloper => 'বিকাশকারী';

  @override
  String get adminPluginDetailRepository => 'ভান্ডার';

  @override
  String get adminPluginDetailBundled => 'বান্ডিল';

  @override
  String get adminPluginDetailEnablePlugin => 'প্লাগইন সক্ষম করুন';

  @override
  String get adminPluginDetailRestartRequired =>
      'পরিবর্তনগুলি কার্যকর করার জন্য একটি সার্ভার পুনরায় চালু করতে হবে৷';

  @override
  String get adminPluginDetailRemovalPending =>
      'সার্ভার পুনরায় চালু করার পরে এই প্লাগইনটি সরানো হবে।';

  @override
  String get adminPluginDetailMalfunctioned =>
      'এই প্লাগইনটি ত্রুটিপূর্ণ হয়েছে এবং সঠিকভাবে কাজ নাও করতে পারে।';

  @override
  String get adminPluginDetailNotSupported =>
      'এই প্লাগইন বর্তমান সার্ভার সংস্করণ দ্বারা সমর্থিত নয়.';

  @override
  String get adminPluginDetailSuperseded =>
      'এই প্লাগইনটি একটি নতুন সংস্করণ দ্বারা বাতিল করা হয়েছে৷';

  @override
  String adminReposLoadFailed(String error) {
    return 'সংগ্রহস্থল লোড করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminReposRemoveTitle => 'সংগ্রহস্থল সরান';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'আপনি কি \"$name\" সরানোর বিষয়ে নিশ্চিত?';
  }

  @override
  String get adminReposRemove => 'সরান';

  @override
  String adminReposSaveFailed(String error) {
    return 'সংগ্রহস্থল সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminReposEmpty => 'কোন সংগ্রহস্থল কনফিগার করা নেই';

  @override
  String get adminReposEmptySubtitle =>
      'উপলব্ধ প্লাগইন ব্রাউজ করতে একটি সংগ্রহস্থল যোগ করুন';

  @override
  String get adminReposUnnamed => '(নামহীন)';

  @override
  String get adminReposEditTitle => 'সংগ্রহস্থল সম্পাদনা করুন';

  @override
  String get adminReposAddTitle => 'সংগ্রহস্থল যোগ করুন';

  @override
  String get adminReposUrl => 'সংগ্রহস্থল URL';

  @override
  String get adminReposNameHint => 'যেমন Jellyfin স্থিতিশীল';

  @override
  String get adminPluginSettingsInvalidUrl => 'অবৈধ URL';

  @override
  String get adminGeneralSettingsTitle => 'সাধারণ সেটিংস';

  @override
  String get adminGeneralMetadataLanguage => 'পছন্দের মেটাডেটা ভাষা';

  @override
  String get adminGeneralMetadataLanguageHint => 'যেমন en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'পছন্দের মেটাডেটা দেশ';

  @override
  String get adminGeneralMetadataCountryHint => 'যেমন US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'লাইব্রেরি স্ক্যান কনকারেন্সি';

  @override
  String get adminGeneralImageEncodingLimit => 'সমান্তরাল ছবি এনকোডিং সীমা';

  @override
  String get adminUnknownError => 'অজানা ত্রুটি';

  @override
  String get adminBrowse => 'ব্রাউজ করুন';

  @override
  String get adminCloseBrowser => 'ব্রাউজার বন্ধ করুন';

  @override
  String get adminNetworkingTitle => 'নেটওয়ার্কিং';

  @override
  String get adminNetworkingRestartWarning =>
      'নেটওয়ার্কিং সেটিংসে পরিবর্তনের জন্য সার্ভার পুনরায় চালু করার প্রয়োজন হতে পারে।';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS সক্ষম করুন';

  @override
  String get adminNetworkingAddressHint => 'যেমন 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'পরিচিত প্রক্সি';

  @override
  String get adminNetworkingProxyHint => 'যেমন 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'হোয়াইটলিস্ট';

  @override
  String get adminNetworkingBlacklist => 'কালো তালিকা';

  @override
  String get adminNetworkingAddEntry => 'এন্ট্রি যোগ করুন';

  @override
  String get adminBrandingTitle => 'ব্র্যান্ডিং';

  @override
  String get adminBrandingLoginDisclaimer => 'লগইন দাবিত্যাগ';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'লগইন ফর্মের নিচে এইচটিএমএল প্রদর্শিত হবে';

  @override
  String get adminBrandingCustomCss => 'কাস্টম সিএসএস';

  @override
  String get adminBrandingCustomCssHint =>
      'কাস্টম CSS ওয়েব ইন্টারফেসে প্রয়োগ করা হয়েছে';

  @override
  String get adminBrandingEnableSplash => 'স্প্ল্যাশ স্ক্রিন সক্ষম করুন';

  @override
  String get adminBrandingSplashUpload => 'ছবি আপলোড করুন';

  @override
  String get adminBrandingSplashUploaded => 'স্প্ল্যাশস্ক্রিন আপডেট হয়েছে';

  @override
  String get adminBrandingSplashUploadFailed =>
      'স্প্ল্যাশস্ক্রিন আপলোড করা যায়নি';

  @override
  String get adminBrandingSplashDeleted => 'স্প্ল্যাশস্ক্রিন সরানো হয়েছে';

  @override
  String get adminBrandingNoSplash => 'কোনও কাস্টম স্প্ল্যাশস্ক্রিন নেই';

  @override
  String get adminPlaybackHwAccel => 'হার্ডওয়্যার ত্বরণ';

  @override
  String get adminPlaybackHwAccelLabel => 'হার্ডওয়্যার ত্বরণ';

  @override
  String get adminPlaybackEnableHwEncoding => 'হার্ডওয়্যার এনকোডিং সক্ষম করুন';

  @override
  String get adminPlaybackQsvDevice => 'QSV ডিভাইস';

  @override
  String get adminPlaybackEnhancedNvdec => 'উন্নত NVDEC ডিকোডার চালু করুন';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'সিস্টেমের নেটিভ হার্ডওয়্যার ডিকোডার অগ্রাধিকার দিন';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-বিট HEVC ডিকোডিং';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-বিট VP9 ডিকোডিং';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-বিট ডিকোডিং';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-বিট ডিকোডিং';

  @override
  String get adminPlaybackHwEncodingSection => 'হার্ডওয়্যার এনকোডিং';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC এনকোডিং অনুমোদন করুন';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 এনকোডিং অনুমোদন করুন';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel লো-পাওয়ার H.264 এনকোডার চালু করুন';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel লো-পাওয়ার HEVC এনকোডার চালু করুন';

  @override
  String get adminPlaybackToneMapping => 'টোন ম্যাপিং';

  @override
  String get adminPlaybackEnableTonemapping => 'টোন ম্যাপিং চালু করুন';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP টোন ম্যাপিং চালু করুন';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox টোন ম্যাপিং চালু করুন';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'টোন ম্যাপিং অ্যালগরিদম';

  @override
  String get adminPlaybackTonemappingMode => 'টোন ম্যাপিং মোড';

  @override
  String get adminPlaybackTonemappingRange => 'টোন ম্যাপিং রেঞ্জ';

  @override
  String get adminPlaybackTonemappingDesat => 'টোন ম্যাপিং ডিস্যাচুরেশন';

  @override
  String get adminPlaybackTonemappingPeak => 'টোন ম্যাপিং পিক';

  @override
  String get adminPlaybackTonemappingParam => 'টোন ম্যাপিং প্যারামিটার';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP টোন ম্যাপিং উজ্জ্বলতা';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP টোন ম্যাপিং কনট্রাস্ট';

  @override
  String get adminPlaybackEncoderPreset => 'এনকোডার প্রিসেট';

  @override
  String get adminPlaybackH264Crf => 'H.264 এনকোডিং CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) এনকোডিং CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'ডিইন্টারলেস পদ্ধতি';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ডিইন্টারলেস করার সময় ফ্রেম রেট দ্বিগুণ করুন';

  @override
  String get adminPlaybackAudioSection => 'অডিও';

  @override
  String get adminPlaybackEnableAudioVbr => 'অডিও VBR এনকোডিং চালু করুন';

  @override
  String get adminPlaybackDownmixBoost => 'অডিও ডাউনমিক্স বুস্ট';

  @override
  String get adminPlaybackDownmixAlgorithm => 'স্টেরিও ডাউনমিক্স অ্যালগরিদম';

  @override
  String get adminPlaybackMaxMuxingQueue => 'সর্বোচ্চ মাক্সিং কিউ সাইজ';

  @override
  String get adminPlaybackAutoOption => 'স্বয়ংক্রিয়';

  @override
  String get adminPlaybackEncoding => 'এনকোডিং';

  @override
  String get adminPlaybackEncodingThreads => 'থ্রেড এনকোডিং';

  @override
  String get adminPlaybackFallbackFont => 'ফলব্যাক ফন্ট সক্রিয় করুন';

  @override
  String get adminPlaybackFallbackFontPath => 'ফলব্যাক ফন্ট পাথ';

  @override
  String get adminPlaybackStreaming => 'স্ট্রিমিং';

  @override
  String get adminResumeVideo => 'ভিডিও';

  @override
  String get adminResumeAudiobooks => 'অডিওবুক';

  @override
  String get adminStreamingBitrateLimit =>
      'দূরবর্তী ক্লায়েন্ট বিটরেট সীমা (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'সীমাহীনের জন্য খালি বা 0 ছেড়ে দিন';

  @override
  String get adminTrickplayHwAccel => 'হার্ডওয়্যার ত্বরণ সক্ষম করুন';

  @override
  String get adminTrickplayHwEncoding => 'হার্ডওয়্যার এনকোডিং সক্ষম করুন';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'কী ফ্রেম শুধুমাত্র নিষ্কাশন সক্ষম করুন';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'দ্রুত কিন্তু কম নির্ভুলতা';

  @override
  String get adminTrickplayNonBlocking => 'নন-ব্লকিং';

  @override
  String get adminTrickplayBlocking => 'ব্লকিং';

  @override
  String get adminTrickplayPriorityHigh => 'উচ্চ';

  @override
  String get adminTrickplayPriorityAboveNormal => 'স্বাভাবিকের উপরে';

  @override
  String get adminTrickplayPriorityNormal => 'স্বাভাবিক';

  @override
  String get adminTrickplayPriorityBelowNormal => 'স্বাভাবিকের নিচে';

  @override
  String get adminTrickplayPriorityIdle => 'নিষ্ক্রিয়';

  @override
  String get adminTrickplayImageSettings => 'ইমেজ সেটিংস';

  @override
  String get adminTrickplayInterval => 'ব্যবধান (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'কত ঘন ঘন ফ্রেম ক্যাপচার';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'কমা দ্বারা পৃথক করা পিক্সেল প্রস্থ (যেমন 320)';

  @override
  String get adminTrickplayQuality => 'গুণমান';

  @override
  String get adminTrickplayQScale => 'গুণমানের স্কেল';

  @override
  String get adminTrickplayQScaleSubtitle => 'নিম্ন মান = ভাল মানের, বড় ফাইল';

  @override
  String get adminTrickplayJpegQuality => 'JPEG গুণমান';

  @override
  String get adminTrickplayProcessing => 'প্রক্রিয়াকরণ';

  @override
  String get adminTasksEmpty => 'কোনো নির্ধারিত কাজ পাওয়া যায়নি';

  @override
  String get adminTasksNoFilterMatch =>
      'বর্তমান ফিল্টারের সাথে কোনো কাজ মেলে না';

  @override
  String get adminTaskCancelling => 'বাতিল হচ্ছে...';

  @override
  String get adminTaskRunning => 'চলছে...';

  @override
  String get adminTaskNeverRun => 'কখনো দৌড়াবেন না';

  @override
  String get adminTaskStop => 'থামান';

  @override
  String get adminRunningTasks => 'চলমান টাস্ক';

  @override
  String get adminTaskRun => 'চালান';

  @override
  String get adminTaskDetailLastExecution => 'শেষ মৃত্যুদন্ড';

  @override
  String get adminTaskDetailStarted => 'শুরু হয়েছে';

  @override
  String get adminTaskDetailEnded => 'শেষ হয়েছে';

  @override
  String get adminTaskDetailDuration => 'সময়কাল';

  @override
  String get adminTaskDetailErrorLabel => 'ত্রুটি:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'প্রতিদিন $time এ';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'প্রতি $day $time এ';
  }

  @override
  String get adminTaskTriggerStartup => 'অ্যাপ্লিকেশন স্টার্টআপে';

  @override
  String get adminTaskTriggerTypeDaily => 'দৈনিক';

  @override
  String get adminTaskTriggerTypeWeekly => 'সাপ্তাহিক';

  @override
  String get adminTaskTriggerTypeInterval => 'একটি বিরতিতে';

  @override
  String get adminTaskTriggerIntervalLabel => 'ব্যবধান';

  @override
  String get adminTaskTriggerEveryHour => 'প্রতি ঘণ্টায়';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ঘণ্টা',
      one: '১ ঘণ্টা',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'সময়';

  @override
  String get adminActivityJustNow => 'এইমাত্র';

  @override
  String get adminActivityLastHour => 'শেষ ঘন্টা';

  @override
  String get adminActivityToday => 'আজ';

  @override
  String get adminActivityYesterday => 'গতকাল';

  @override
  String get adminActivityOlder => 'বয়স্ক';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days দিন আগে';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours ঘন্টা আগে';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes মিঃ আগে';
  }

  @override
  String get adminActivityNow => 'এখন';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesমি';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursঘ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysদি';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'সিক প্রিভিউ থাম্বনেইলের জন্য Trickplay ছবি তৈরি কনফিগার করুন।';

  @override
  String get adminNetworkingPublicHttpsPort => 'পাবলিক HTTPS পোর্ট';

  @override
  String get adminNetworkingBaseUrl => 'বেস URL';

  @override
  String get adminNetworkingBaseUrlHint => 'যেমন /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'পাবলিক HTTP পোর্ট';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS আবশ্যক করুন';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'সব রিমোট রিকোয়েস্ট HTTPS-এ পাঠান। সার্ভারে বৈধ সার্টিফিকেট না থাকলে এটি কার্যকর হবে না।';

  @override
  String get adminNetworkingCertPassword => 'সার্টিফিকেটের পাসওয়ার্ড';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 চালু করুন';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 চালু করুন';

  @override
  String get adminNetworkingLocalSubnets => 'LAN নেটওয়ার্ক';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'দূরবর্তী আইপি ফিল্টার';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ডিভাইস';

  @override
  String get adminPlaybackAutomatic => '0 = স্বয়ংক্রিয়';

  @override
  String get adminPlaybackTranscodeTempPath => 'টেম্প পাথ ট্রান্সকোডিং';

  @override
  String get adminPlaybackSegmentDeletion => 'সেগমেন্ট মুছে ফেলার অনুমতি দিন';

  @override
  String get adminPlaybackSegmentKeep => 'সেগমেন্ট রাখা (সেকেন্ড)';

  @override
  String get adminPlaybackThrottleBuffering => 'থ্রটল বাফারিং';

  @override
  String get adminPlaybackThrottleDelay => 'থ্রটল বিলম্ব (সেকেন্ড)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'চলার সময় সাবটাইটেল এক্সট্র্যাকশন অনুমোদন করুন';

  @override
  String get adminResumeMinPct => 'ন্যূনতম জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminResumeMinPctSubtitle =>
      'বিষয়বস্তু অগ্রগতি সংরক্ষণ করতে এই শতাংশ অতিক্রম করা আবশ্যক';

  @override
  String get adminResumeMaxPct => 'সর্বোচ্চ জীবনবৃত্তান্ত শতাংশ';

  @override
  String get adminResumeMaxPctSubtitle =>
      'এই শতাংশের পরে বিষয়বস্তু সম্পূর্ণরূপে বাজানো বলে মনে করা হয়';

  @override
  String get adminResumeMinDuration =>
      'ন্যূনতম জীবনবৃত্তান্তের সময়কাল (সেকেন্ড)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'এর চেয়ে ছোট আইটেমগুলি পুনরায় শুরু করা যায় না';

  @override
  String get adminTrickplayScanBehavior => 'স্ক্যান আচরণ';

  @override
  String get adminTrickplayProcessPriority => 'প্রক্রিয়া অগ্রাধিকার';

  @override
  String get adminTrickplayTileWidth => 'টালি প্রস্থ';

  @override
  String get adminTrickplayTileHeight => 'টালি উচ্চতা';

  @override
  String get adminTrickplayProcessThreads => 'প্রক্রিয়া থ্রেড';

  @override
  String get adminTrickplayWidthResolutions => 'প্রস্থ রেজল্যুশন';

  @override
  String get adminMetadataDefault => 'ডিফল্ট';

  @override
  String get adminMetadataContentTypeUpdated =>
      'বিষয়বস্তুর প্রকার আপডেট করা হয়েছে';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'বিষয়বস্তুর প্রকার আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'ধীর প্রতিক্রিয়া থ্রেশহোল্ড (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'ধীর রেসপন্সের সতর্কতা চালু করুন';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect চালু করুন';

  @override
  String get adminGeneralSectionServer => 'সার্ভার';

  @override
  String get adminGeneralSectionMetadata => 'মেটাডেটা';

  @override
  String get adminGeneralSectionPaths => 'পাথ';

  @override
  String get adminGeneralSectionPerformance => 'পারফরম্যান্স';

  @override
  String get adminGeneralCachePath => 'ক্যাশে পথ';

  @override
  String get adminGeneralMetadataPath => 'মেটাডেটা পথ';

  @override
  String get adminGeneralServerName => 'সার্ভারের নাম';

  @override
  String get adminGeneralDisplayLanguage => 'পছন্দের প্রদর্শন ভাষা';

  @override
  String get adminSettingsLoadFailed => 'সেটিংস লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'ম্যাপিং আপডেট করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'সময়সীমা: $duration';
  }

  @override
  String get folders => 'ফোল্ডার';

  @override
  String get libraries => 'লাইব্রেরি';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay নিষ্ক্রিয়';

  @override
  String get syncPlayDisabledMessage =>
      'সিঙ্ক্রোনাইজ প্লেব্যাক ব্যবহার করতে সেটিংসে SyncPlay সক্ষম করুন৷';

  @override
  String get syncPlayServerUnsupportedTitle => 'সার্ভার অসমর্থিত';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay একটি Jellyfin সার্ভার প্রয়োজন৷ বর্তমান সার্ভার এটি সমর্থন করে না।';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay গ্রুপ';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay গ্রুপ';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# জন অংশগ্রহণকারী',
      one: '# জন অংশগ্রহণকারী',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'অপেক্ষা উপেক্ষা করুন';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'এই ডিভাইসটি বাফার করার সময় গ্রুপটিকে ধরে রাখবেন না';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'ধীরগতির সদস্যদের জন্য অপেক্ষা না করে স্থানীয়ভাবে চালিয়ে যান';

  @override
  String get syncPlayRepeat => 'পুনরাবৃত্তি করুন';

  @override
  String get syncPlayRepeatSubtitle => 'একটি আইটেম বা পুরো কিউ আবার চালান';

  @override
  String get syncPlayRepeatOne => 'এক';

  @override
  String get syncPlayShuffleSubtitle => 'কিউটি ক্রমানুসারে বা শাফেল করে চালান';

  @override
  String get syncPlayShuffleModeShuffled => 'এলোমেলো';

  @override
  String get syncPlayShuffleModeSorted => 'সাজানো';

  @override
  String get syncPlayParticipantYou => 'আপনি';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'এখনো কিছু কিউতে নেই';

  @override
  String get syncPlayOthersCanJoinHint =>
      'এই গ্রুপটি থাকা অবস্থায় অন্যরা তাদের SyncPlay স্ক্রিন থেকে যোগ দিতে পারবেন।';

  @override
  String get syncPlaySyncCurrentQueue => 'বর্তমান প্লেব্যাক সারি সিঙ্ক করুন';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'স্থানীয়ভাবে যা চলছে তা দিয়ে গোষ্ঠী সারি প্রতিস্থাপন করুন';

  @override
  String get syncPlayLeaveGroup => 'গ্রুপ ত্যাগ করুন';

  @override
  String get syncPlayGroupQueue => 'গ্রুপ সারি';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'আইটেম $index';
  }

  @override
  String get syncPlayPlayNow => 'এখন খেলা';

  @override
  String get syncPlayCreateNewGroup => 'একটি নতুন গ্রুপ তৈরি করুন';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'যারা যোগ দেবেন তাদের সবার সাথে একসাথে দেখুন';

  @override
  String get syncPlayGroupName => 'গ্রুপের নাম';

  @override
  String get syncPlayDefaultGroupName => 'আমার SyncPlay গ্রুপ';

  @override
  String get syncPlayCreateGroup => 'গ্রুপ তৈরি করুন';

  @override
  String get syncPlayAvailableGroups => 'উপলব্ধ গ্রুপ';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'উপলব্ধ গ্রুপ · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'কোন গ্রুপ উপলব্ধ নেই';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'এই সার্ভারে অন্যরা যে গ্রুপ তৈরি করবেন, সেগুলো এখানে দেখা যাবে।';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay গ্রুপে যোগ দেবেন?';

  @override
  String get syncPlayJoinGroupWarning =>
      'একটি SyncPlay গোষ্ঠীতে যোগদান আপনার বর্তমান প্লেব্যাক সারি প্রতিস্থাপন করতে পারে৷ চালিয়ে যান?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'কোনো গ্রুপে যোগ দিলে আপনার বর্তমান প্লেব্যাক কিউ বদলে যেতে পারে।';

  @override
  String get syncPlayJoin => 'যোগদান করুন';

  @override
  String get syncPlayStateIdle => 'নিষ্ক্রিয়';

  @override
  String get syncPlayStateWaiting => 'অপেক্ষা করছে';

  @override
  String get syncPlayStatePaused => 'বিরতি দেওয়া হয়েছে';

  @override
  String get syncPlayStatePlaying => 'বাজানো';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay গ্রুপে যোগ দিয়েছেন';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName বাম SyncPlay গ্রুপ';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay অ্যাক্সেস অস্বীকৃত';

  @override
  String get syncPlayAccessDeniedMessage =>
      'এই SyncPlay গ্রুপে আপনার এক বা একাধিক আইটেমের অ্যাক্সেস নেই। গ্রুপের মালিককে লাইব্রেরির অনুমতি যাচাই করতে বলুন বা একটি ভিন্ন সারি বেছে নিতে বলুন।';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName এ প্লেব্যাক সিঙ্ক করা হচ্ছে';
  }

  @override
  String get voiceSearchUnavailable => 'ভয়েস অনুসন্ধান অনুপলব্ধ.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision সরাসরি খেলা ব্যর্থ হয়েছে';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'এই Dolby Vision স্ট্রীমের জন্য সরাসরি খেলা শুরু হতে ব্যর্থ হয়েছে৷ সার্ভার ট্রান্সকোড ব্যবহার করে আবার চেষ্টা করবেন?';

  @override
  String get retryWithTranscode => 'ট্রান্সকোড দিয়ে আবার চেষ্টা করুন';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision সমর্থিত নয়';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'এই ডিভাইসটি Dolby Vision বিষয়বস্তু সরাসরি ডিকোড করতে পারে না। HDR10 ফলব্যাক ব্যবহার করুন বা সার্ভার ট্রান্সকোডিংয়ের অনুরোধ করুন।';

  @override
  String get rememberMyChoice => 'আমার পছন্দ মনে রাখবেন';

  @override
  String get playHdr10Fallback => 'HDR10 ফলব্যাক চালান';

  @override
  String get requestTranscode => 'ট্রান্সকোড অনুরোধ করুন';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# টি সারি পাওয়া গেছে',
      one: '# টি সারি পাওয়া গেছে',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get noItems => 'কোনো আইটেম নেই';

  @override
  String get switchUser => 'ব্যবহারকারী পরিবর্তন করুন';

  @override
  String get remoteControl => 'রিমোট কন্ট্রোল';

  @override
  String get mediaBarLoading => 'মিডিয়া বার লোড হচ্ছে...';

  @override
  String get mediaBarError => 'মিডিয়া বার লোড হতে ব্যর্থ হয়েছে';

  @override
  String get offlineServerUnavailable =>
      'ইন্টারনেটের সাথে সংযুক্ত, কিন্তু বর্তমান সার্ভারটি অনুপলব্ধ৷';

  @override
  String get offlineNoInternet =>
      'আপনি অফলাইনে আছেন। শুধুমাত্র ডাউনলোড করা সামগ্রী উপলব্ধ।';

  @override
  String get offlineFileNotAvailable => 'ফাইল উপলব্ধ নেই';

  @override
  String get offlineSwitchServer => 'সার্ভার স্যুইচ করুন';

  @override
  String get offlineSavedMedia => 'সংরক্ষিত মিডিয়া';

  @override
  String get offlineBannerTitle => 'আপনি অফলাইনে আছেন';

  @override
  String get offlineBannerSubtitle => 'আপনার ডাউনলোড দেখানো হচ্ছে';

  @override
  String get serverUnreachableBannerTitle => 'আপনার সার্ভারে পৌঁছানো যাচ্ছে না';

  @override
  String get serverUnreachableBannerSubtitle =>
      'সার্ভার ফিরে না আসা পর্যন্ত ডাউনলোড থেকে চালানো হচ্ছে';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'রিমোট প্লেব্যাক';

  @override
  String castControlFailed(String error) {
    return 'কাস্ট নিয়ন্ত্রণ ব্যর্থ হয়েছে: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind নিয়ন্ত্রণ';
  }

  @override
  String get castDeviceVolume => 'ডিভাইসের ভলিউম';

  @override
  String get castVolumeUnavailable => 'অনুপলব্ধ';

  @override
  String castStopKind(String kind) {
    return 'থামুন $kind';
  }

  @override
  String get audioLabel => 'অডিও';

  @override
  String get subtitlesLabel => 'সাবটাইটেল';

  @override
  String get pinConfirmTitle => 'পিন নিশ্চিত করুন';

  @override
  String get pinSetTitle => 'পিন সেট করুন';

  @override
  String get pinEnterTitle => 'পিন লিখুন';

  @override
  String get pinReenterToConfirm => 'নিশ্চিত করতে আপনার পিন পুনরায় লিখুন';

  @override
  String pinEnterNDigit(int length) {
    return 'একটি $length-সংখ্যার পিন লিখুন';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'আপনার $length-সংখ্যার পিন লিখুন';
  }

  @override
  String get kidsMode => 'কিডস মোড';

  @override
  String get kidsModeSubtitle =>
      'অ্যাপটি সহজ করুন এবং PIN দিয়ে বের হওয়ার পথ লক করুন';

  @override
  String get kidsModeExit => 'কিডস মোড থেকে বের হন';

  @override
  String get kidsModeExitSubtitle =>
      'পূর্ণাঙ্গ অ্যাপ ফিরে পেতে আপনার PIN লিখুন';

  @override
  String get kidsModeNoPin =>
      'এই ডিভাইসে কোনো কিডস মোড PIN নেই, তাই কিডস মোড চালু থাকবে। অ্যাপের ডেটা মুছে ফেললে এটি বন্ধ হবে।';

  @override
  String get kidsShowsTitle => 'আমার শোগুলো';

  @override
  String get kidsShowsSayIt => 'বলো';

  @override
  String get kidsShowsSpellIt => 'বানান করো';

  @override
  String get kidsShowsEmpty => 'এখানে এখনো কোনো শো নেই';

  @override
  String get kidsSpellPickLetter => 'একটি অক্ষর বেছে নাও';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” নামে কিছু নেই';
  }

  @override
  String get kidsSpellTryAnother =>
      'অন্য কোনো অক্ষর চেষ্টা করো, অথবা এগুলোর একটি বেছে নাও';

  @override
  String get kidsMoviesTitle => 'আমার মুভিগুলো';

  @override
  String get kidsMoviesEmpty => 'এখানে এখনো কোনো মুভি নেই';

  @override
  String get kidsGamesTitle => 'আমার গেমগুলো';

  @override
  String get kidsGamesEmpty => 'এখানে এখনো কোনো গেম নেই';

  @override
  String kidsHomeGreeting(String name) {
    return 'হাই, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names-কে জিজ্ঞাসা করো';
  }

  @override
  String get kidsModeAskSubtitle =>
      'কিডস মোড বন্ধ করার জন্য তাঁদের কাছে একটি বার্তা পাঠায়';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first বা $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names-এর উত্তরের অপেক্ষায়';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title হ্যাঁ বলেছেন';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title বলেছেন, এখন নয়';
  }

  @override
  String get kidsModeAskEnded =>
      'কেউ উত্তর দেননি। পরে আবার জিজ্ঞাসা করতে পারো।';

  @override
  String get kidsModeAskFailed => 'বার্তাটি যায়নি। আবার চেষ্টা করো।';

  @override
  String kidsAskTitle(String name) {
    return '$name কিডস মোড থেকে বের হতে চায়';
  }

  @override
  String kidsAskBody(String name) {
    return 'অনুমোদন করলে $name যে ডিভাইসটি ব্যবহার করছে, সেটিতে কিডস মোড বন্ধ হয়ে যাবে।';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name-এর জন্য কিডস মোড বন্ধ হচ্ছে';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name-এর জন্য কিডস মোড চালু থাকছে';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title আগেই উত্তর দিয়েছেন';
  }

  @override
  String get kidsAskGone => 'এই অনুরোধটি শেষ হয়ে গেছে';

  @override
  String get kidsAskInKidsMode =>
      'এই ডিভাইসটি কিডস মোডে আছে, তাই একজন অভিভাবককে নিজের ডিভাইস থেকে উত্তর দিতে হবে।';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name-এ যেতে কিডস মোডের PIN লিখুন';
  }

  @override
  String get kidsPlayerWords => 'স্ক্রিনের লেখা';

  @override
  String get kidsPlayerAlmostDone => 'প্রায় শেষ!';

  @override
  String get pinIncorrect => 'ভুল পিন';

  @override
  String pinTryAgainIn(String wait) {
    return 'অনেকবার চেষ্টা করা হয়েছে। $wait পরে আবার চেষ্টা করুন।';
  }

  @override
  String get pinMismatch => 'পিন মেলে না';

  @override
  String get pinForgot => 'পিন ভুলে গেছেন?';

  @override
  String get pinClear => 'সাফ করুন';

  @override
  String get pinBackspace => 'ব্যাকস্পেস';

  @override
  String get quickConnectAuthorized => 'Quick Connect অনুরোধ অনুমোদিত হয়েছে।';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect কোডটি ভুল বা মেয়াদোত্তীর্ণ।';

  @override
  String get quickConnectNotSupported =>
      'এই সার্ভারে Quick Connect সমর্থিত নয়।';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect কোড অনুমোদন করা যায়নি।';

  @override
  String get quickConnectDisabled => 'এই সার্ভারে Quick Connect বন্ধ আছে।';

  @override
  String get quickConnectForbidden =>
      'আপনার অ্যাকাউন্ট এই Quick Connect অনুরোধ অনুমোদন করতে পারবে না।';

  @override
  String get quickConnectNotFound =>
      'Quick Connect কোড পাওয়া যায়নি। নতুন একটি কোড দিয়ে চেষ্টা করুন।';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ব্যর্থ হয়েছে: $message';
  }

  @override
  String get quickConnectEnterCode => 'কোড লিখুন';

  @override
  String get quickConnectAuthorize => 'অনুমোদন করুন';

  @override
  String remoteCommandFailed(String error) {
    return 'কমান্ড ব্যর্থ হয়েছে: $error';
  }

  @override
  String get remoteControlTitle => 'রিমোট কন্ট্রোল';

  @override
  String get remoteFailedToLoadSessions => 'সেশনগুলি লোড করতে ব্যর্থ হয়েছে৷';

  @override
  String get remoteNoSessions => 'কোনো নিয়ন্ত্রণযোগ্য সেশন নেই';

  @override
  String get remoteStartPlayback => 'অন্য ডিভাইসে প্লেব্যাক শুরু করুন';

  @override
  String get unknownUser => 'অজানা';

  @override
  String get unknownItem => 'অজানা';

  @override
  String get remoteNothingPlaying => 'এই সেশনে কিছুই চলছে না';

  @override
  String get castingStarted => 'নির্বাচিত ডিভাইসে কাস্টিং শুরু হয়েছে৷';

  @override
  String castingFailed(String error) {
    return 'কাস্টিং শুরু করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get noRemoteDevices => 'কোন দূরবর্তী প্লেব্যাক ডিভাইস উপলব্ধ.';

  @override
  String get noRemoteDevicesIos =>
      'কোন দূরবর্তী প্লেব্যাক ডিভাইস উপলব্ধ.\n\niOS-এ, AirPlay লক্ষ্যগুলি সিমুলেটরে অনুপলব্ধ হতে পারে৷';

  @override
  String get trackActionPlayNext => 'পরবর্তী খেলুন';

  @override
  String get trackActionViewDetails => 'বিস্তারিত দেখুন';

  @override
  String get trackActionAddToQueue => 'সারিতে যোগ করুন';

  @override
  String get trackActionAddToPlaylist => 'প্লেলিস্টে যোগ করুন';

  @override
  String get trackActionCancelDownload => 'ডাউনলোড বাতিল করুন';

  @override
  String get trackActionDeleteFromPlaylist => 'প্লেলিস্ট থেকে মুছুন';

  @override
  String get trackActionMoveUp => 'উপরে সরান';

  @override
  String get trackActionMoveDown => 'নিচে সরান';

  @override
  String get trackActionRemoveFromFavorites => 'প্রিয় থেকে সরান';

  @override
  String get trackActionAddToFavorites => 'ফেভারিটে যোগ করুন';

  @override
  String get trackActionGoToAlbum => 'অ্যালবামে যান';

  @override
  String get trackActionGoToArtist => 'শিল্পীর কাছে যান';

  @override
  String trackActionDownloading(String name) {
    return 'ডাউনলোড হচ্ছে $name...';
  }

  @override
  String get trackActionDeletedFile => 'ডাউনলোড করা ফাইল মুছে ফেলা হয়েছে';

  @override
  String get trackActionDeleteFileFailed => 'ডাউনলোড করা ফাইল মুছে ফেলা যায়নি';

  @override
  String get shuffleBy => 'এলোমেলো করে';

  @override
  String get shuffleLibrary => 'লাইব্রেরি';

  @override
  String get shuffleGenre => 'ধারা';

  @override
  String get posterDisplayTitle => 'প্রদর্শন';

  @override
  String get posterImageType => 'ছবির ধরন';

  @override
  String get imageTypePoster => 'পোস্টার';

  @override
  String get imageTypeThumbnail => 'থাম্বনেইল';

  @override
  String get imageTypeBanner => 'ব্যানার';

  @override
  String get playlistAddFailed => 'প্লেলিস্টে যোগ করতে ব্যর্থ হয়েছে৷';

  @override
  String get playlistCreateFailed => 'প্লেলিস্ট তৈরি করতে ব্যর্থ হয়েছে৷';

  @override
  String get playlistNew => 'নতুন প্লেলিস্ট';

  @override
  String get playlistCreate => 'তৈরি করুন';

  @override
  String get playlistCreateNew => 'নতুন প্লেলিস্ট তৈরি করুন';

  @override
  String get playlistNoneFound => 'কোনো প্লেলিস্ট পাওয়া যায়নি';

  @override
  String get addToPlaylist => 'প্লেলিস্টে যোগ করুন';

  @override
  String get removeFromPlaylist => 'প্লেলিস্ট থেকে সরিয়ে দিন';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist থেকে $item সরিয়ে দেবেন?';
  }

  @override
  String get removeFromPlaylistFailed => 'প্লেলিস্ট থেকে সরানো যায়নি';

  @override
  String get lyricsNotAvailable => 'কোন গান উপলব্ধ';

  @override
  String get upNext => 'আপ নেক্সট';

  @override
  String get playNext => 'পরবর্তী খেলুন';

  @override
  String get stillWatchingContent =>
      'প্লেব্যাক বিরাম দেওয়া হয়েছে. আপনি কি এখনও দেখছেন?';

  @override
  String get stillWatchingStop => 'থামান';

  @override
  String get stillWatchingContinue => 'চালিয়ে যান';

  @override
  String skipSegment(String segment) {
    return 'এড়িয়ে যান $segment';
  }

  @override
  String get liveTv => 'লাইভ টিভি';

  @override
  String get continueWatchingAndNextUp => 'দেখা চালিয়ে যান এবং পরবর্তী';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'ডাউনলোড হচ্ছে $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'ডাউনলোড হচ্ছে $fileName';
  }

  @override
  String get nextEpisode => 'পরবর্তী পর্ব';

  @override
  String get moreFromThisSeason => 'এই ঋতু থেকে আরো';

  @override
  String get playerTooltipPlaybackSpeed => 'প্লেব্যাক গতি';

  @override
  String get playerTooltipCastControls => 'কাস্ট নিয়ন্ত্রণ';

  @override
  String get playerTooltipPlaybackQuality => 'বিটরেট';

  @override
  String get playerTooltipEnterFullscreen => 'পূর্ণস্ক্রীনে প্রবেশ করুন';

  @override
  String get playerTooltipExitFullscreen => 'পূর্ণস্ক্রীন থেকে প্রস্থান করুন';

  @override
  String get playerTooltipFloatOnTop => 'উপরে ভাসা';

  @override
  String get playerTooltipExitFloatOnTop => 'উপরে ফ্লোট অক্ষম করুন';

  @override
  String get playerTooltipPictureInPicture => 'পিকচার-ইন-পিকচার';

  @override
  String get playerTooltipExitPictureInPicture =>
      'পিকচার-ইন-পিকচার থেকে বের হন';

  @override
  String get playerPlayingInPictureInPicture => 'পিকচার-ইন-পিকচারে চলছে';

  @override
  String get playerTooltipLockLandscape => 'লক ল্যান্ডস্কেপ';

  @override
  String get playerTooltipUnlockOrientation => 'ঘূর্ণনের অনুমতি দিন';

  @override
  String get playerTooltipPrevious => 'পূর্ববর্তী';

  @override
  String get playerTooltipSeekBack => 'ফিরে চাও';

  @override
  String get playerTooltipSeekForward => 'সামনে তাকান';

  @override
  String get playerTooltipMinimize => 'প্লেয়ার ছোট করুন';

  @override
  String get miniPlayerOpenPlayer => 'প্লেয়ার খুলুন';

  @override
  String get contextMenuMarkWatched => 'দেখা হয়েছে হিসেবে চিহ্নিত করুন';

  @override
  String get contextMenuMarkUnwatched => 'অপরিবর্তিত হিসাবে চিহ্নিত করুন';

  @override
  String get contextMenuAddToFavorites => 'ফেভারিটে যোগ করুন';

  @override
  String get contextMenuRemoveFromFavorites => 'প্রিয় থেকে সরান';

  @override
  String get contextMenuGoToSeason => 'সিজনে যান';

  @override
  String get contextMenuGoToSeries => 'সিরিজে যান';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Continue Watching থেকে লুকান';

  @override
  String get contextMenuHideFromNextUp => 'Next Up থেকে লুকান';

  @override
  String get contextMenuAddToCollection => 'কালেকশনে যোগ করুন';

  @override
  String get contextMenuRemoveFromCollection => 'সংগ্রহ থেকে সরিয়ে দিন';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$collection থেকে $item সরিয়ে দেবেন? এটি আপনার লাইব্রেরিতে থাকবে।';
  }

  @override
  String get removeFromCollectionFailed => 'সংগ্রহ থেকে সরানো যায়নি';

  @override
  String get settingsAdministrationSubtitle =>
      'সার্ভার প্রশাসন প্যানেল অ্যাক্সেস করুন';

  @override
  String get settingsDynamicContent => 'ডায়নামিক কন্টেন্ট';

  @override
  String get settingsDynamicContentSubtitle =>
      'মিডিয়া বার এবং ভিজ্যুয়াল ওভারলে';

  @override
  String get settingsAboutSubtitle => 'অ্যাপ সংস্করণ, আইনি তথ্য এবং ক্রেডিট';

  @override
  String get settingsSortServersBy => 'দ্বারা সার্ভার সাজান';

  @override
  String get settingsLastUsed => 'সর্বশেষ ব্যবহৃত';

  @override
  String get settingsAlphabetical => 'বর্ণানুক্রমিক';

  @override
  String get settingsAllowSelfSignedCerts =>
      'সেলফ-সাইনড সার্টিফিকেট অনুমোদন করুন';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'সেলফ-সাইনড বা প্রাইভেট-CA TLS সার্টিফিকেট ব্যবহার করা সার্ভারকে বিশ্বাস করুন। শুধু আপনার নিজের নিয়ন্ত্রণে থাকা সার্ভারের জন্য চালু করুন। এটি সব সংযোগের সার্টিফিকেট যাচাই বন্ধ করে দেয়।';

  @override
  String get untrustedServerCertificate =>
      'এই সার্ভারের সার্টিফিকেটটি বিশ্বস্ত নয়। এটি যদি আপনার নিজের সার্ভার হয় এবং সেলফ-সাইন্ড বা প্রাইভেট সার্টিফিকেট ব্যবহার করে, তবে এখান থেকে তা অনুমোদন করতে পারবেন।';

  @override
  String get clientCertTitle => 'ক্লায়েন্ট সার্টিফিকেট';

  @override
  String clientCertHost(String host) {
    return '$host-এর সার্টিফিকেট';
  }

  @override
  String get clientCertChooseFile => 'ফাইল বেছে নিন';

  @override
  String get clientCertPassword => 'সার্টিফিকেটের পাসওয়ার্ড';

  @override
  String get clientCertStartUpload => 'ফোন থেকে পাঠান';

  @override
  String get clientCertUploadHint =>
      'আপনার ফোন দিয়ে এই কোডটি স্ক্যান করুন অথবা ফোনের ব্রাউজারে ঠিকানাটি খুলুন, তারপর ফাইলটি বেছে নিয়ে এর পাসওয়ার্ড দিন।';

  @override
  String get clientCertStopUpload => 'অপেক্ষা বন্ধ করুন';

  @override
  String get clientCertNoFileData => 'ফাইলটি পড়া যায়নি। আবার চেষ্টা করুন।';

  @override
  String get clientCertPickFailed => 'ফাইল পিকার খোলা যায়নি।';

  @override
  String get clientCertUploadFailed =>
      'আপলোড পেজ চালু করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get clientCertNoSecureStorage =>
      'এই ডিভাইসে নিরাপদ স্টোরেজ নেই, তাই সার্টিফিকেটটি সংরক্ষণ করা যাবে না। Linux-এ libsecret ইনস্টল করে আবার চেষ্টা করুন।';

  @override
  String get clientCertDecodeFailed =>
      'ফাইলটি সার্টিফিকেট হিসেবে পড়া যায়নি। এটি .p12 বা .pfx ফাইল কি না তা নিশ্চিত করুন।';

  @override
  String get clientCertWrongPassword =>
      'এই পাসওয়ার্ড দিয়ে সার্টিফিকেটটি আনলক করা যাচ্ছে না।';

  @override
  String get clientCertRequired =>
      'এই সার্ভারের জন্য একটি ক্লায়েন্ট সার্টিফিকেট (mTLS) প্রয়োজন। চালিয়ে যেতে এই হোস্টের জন্য একটি যোগ করুন।';

  @override
  String clientCertExpired(String date) {
    return 'এই সার্ভারের সার্টিফিকেটটির মেয়াদ $date তারিখে শেষ হয়েছে। চালিয়ে যেতে এটি প্রতিস্থাপন করুন।';
  }

  @override
  String get clientCertAddButton => 'ক্লায়েন্ট সার্টিফিকেট যোগ করুন';

  @override
  String get settingsClientCertificates => 'ক্লায়েন্ট সার্টিফিকেট';

  @override
  String get settingsClientCertificatesSubtitle =>
      'ক্লায়েন্ট সার্টিফিকেট প্রয়োজন এমন সার্ভারে (mTLS) এই অ্যাপ যে সার্টিফিকেট পাঠায়';

  @override
  String get clientCertSubject => 'সাবজেক্ট';

  @override
  String clientCertExpires(String date) {
    return 'মেয়াদ শেষ $date';
  }

  @override
  String get clientCertReplace => 'প্রতিস্থাপন করুন';

  @override
  String get clientCertAdd => 'সার্টিফিকেট যোগ করুন';

  @override
  String get clientCertAddHostPrompt =>
      'কোন সার্ভার হোস্টের জন্য সার্টিফিকেট প্রয়োজন?';

  @override
  String get itemBlockedByParentalControls => 'এটি উপলব্ধ নেই';

  @override
  String get blockedRatingsCeilingHint =>
      'কোনো রেটিং ব্লক করলে তার চেয়ে কঠোর সব রেটিংও ব্লক হবে।';

  @override
  String get blockedRatingsUnrankedSection => 'শুধু এই রেটিংটিই ব্লক করে';

  @override
  String get settingsHomePage => 'হোম পেজ';

  @override
  String get settingsTwentyFourHourClock => '24 ঘন্টা ঘড়ি';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'যেখানে ঘড়ি দেখানো হয় সেখানে 24-ঘন্টা সময় বিন্যাস ব্যবহার করুন';

  @override
  String get settingsDateFormat => 'তারিখের ফরম্যাট';

  @override
  String get settingsDateFormatDescription =>
      'ক্যালেন্ডার ও মুক্তির তারিখের জন্য মাস-দিন, দিন-মাস অথবা লোকেলের ডিফল্ট বেছে নিন';

  @override
  String get dateFormatSystem => 'লোকেলের ডিফল্ট';

  @override
  String get dateFormatMonthDay => 'মাস / দিন (নভেম্বর 10)';

  @override
  String get dateFormatDayMonth => 'দিন / মাস (10 নভেম্বর)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'নেভিগেশন বারে শাফেল বোতামটি দেখান';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'নেভিগেশন বারে জেনার বোতামটি দেখান';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'নেভিগেশন বারে পছন্দের বোতামটি দেখান';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'সার্ভারে লাইভ টিভি লাইব্রেরি থাকলে নেভিগেশন বারে লাইভ টিভি বাটন দেখান';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'নেভিগেশন বারে লাইব্রেরি বোতামটি দেখান';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'নেভিগেশন বারে Seerr বোতাম দেখান';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'উপরের নেভিগেশন বারে সবসময় টেক্সট লেবেল দেখান';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'লাইব্রেরি প্রতি হোম পেজ দৃশ্যমানতা টগল করুন। পরিবর্তনগুলি কার্যকর করার জন্য Moonfin পুনরায় চালু করুন৷';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'মিডিয়া বার এবং স্থানীয় পূর্বরূপ';

  @override
  String get settingsVisualOverlays => 'ভিজ্যুয়াল ওভারলে';

  @override
  String get settingsSeasonalSurprise => 'ঋতু চমক';

  @override
  String get useNativeEmulator => 'নেটিভ ইমুলেশন';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS ওয়েব প্লেয়ারের বদলে নেটিভ কোর দিয়ে গেম খেলুন';

  @override
  String get emulatorCores => 'ইমুলেটর কোর';

  @override
  String get emulatorCoresSubtitle =>
      'নেটিভভাবে গেম খেলার জন্য সিস্টেম ডাউনলোড করুন';

  @override
  String get emulatorCoresDescription =>
      'কোন সিস্টেমগুলো ইনস্টল করবেন তা বেছে নিন। কোরগুলো libretro প্রকল্প থেকে দেওয়া হয় এবং এগুলো ব্রাউজারের বদলে নেটিভভাবে গেম চালানোর সুবিধা দেয়।';

  @override
  String get emulatorCoreDownloading => 'ডাউনলোড হচ্ছে';

  @override
  String get emulatorCoreUnavailable => 'এই ডিভাইসের জন্য উপলব্ধ নয়';

  @override
  String get emulatorCoreDownloadFailed =>
      'কোরটি ডাউনলোড করা যায়নি। আপনার সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system-এর সেটিংস ডিফল্টে রিসেট করুন';
  }

  @override
  String get emulatorCoreSettingsReset => 'সেটিংস ডিফল্টে রিসেট হয়েছে।';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'সেটিংস রিসেট করা যায়নি। আপনার সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get downloadedGames => 'ডাউনলোড করা গেম';

  @override
  String get downloadedGamesSubtitle => 'গেম ফাইলের ব্যবহৃত জায়গা খালি করুন';

  @override
  String get downloadedGamesDescription =>
      'খেলার আগে গেমগুলো এই ডিভাইসে কপি করা হয়। জায়গা খালি করতে খেলা শেষ হওয়া গেমগুলো সরিয়ে দিন। সেভ ফাইলগুলো সার্ভারে থাকে এবং মুছে ফেলা হয় না।';

  @override
  String get downloadedGamesEmpty =>
      'এই ডিভাইসে এখনো কোনো গেম ডাউনলোড করা হয়নি।';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count গেম, $size';
  }

  @override
  String get removeAllDownloadedGames => 'সব সরিয়ে দিন';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'এই ডিভাইস থেকে $title সরিয়ে দেবেন? পরের বার খেলার সময় এটি আবার ডাউনলোড হবে।';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'এই ডিভাইস থেকে ডাউনলোড করা সব গেম সরিয়ে দেবেন? পরের বার খেলার সময় সেগুলো আবার ডাউনলোড হবে।';

  @override
  String get settingsHigh => 'উচ্চ';

  @override
  String get settingsLow => 'কম';

  @override
  String get settingsCustomPath => 'কাস্টম পথ';

  @override
  String get settingsEnterDownloadFolderPath => 'ডাউনলোড ফোল্ডার পাথ লিখুন';

  @override
  String get settingsConcurrentDownloads => 'সমসাময়িক ডাউনলোড';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'একবারে ডাউনলোড করার জন্য সর্বাধিক আইটেম সংখ্যা।';

  @override
  String get settingsAppInfo => 'অ্যাপ তথ্য';

  @override
  String get settingsReportAnIssue => 'একটি সমস্যা রিপোর্ট করুন';

  @override
  String get settingsReportAnIssueSubtitle => 'GitHub এ ইস্যু ট্র্যাকার খুলুন';

  @override
  String get settingsJoinDiscord => 'যোগ দিন Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'সম্প্রদায়ের সাথে চ্যাট করুন';

  @override
  String get settingsJoinTheDiscord => 'যোগ দিন Discord';

  @override
  String get settingsSupportMoonfin => 'সমর্থন Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'বিকাশকারীকে একটি কফি দান করুন';

  @override
  String get settingsLegal => 'আইনি';

  @override
  String get settingsLicenses => 'লাইসেন্স';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'ওপেন সোর্স লাইসেন্স বিজ্ঞপ্তি';

  @override
  String get settingsPrivacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin কীভাবে আপনার ডেটা পরিচালনা করে';

  @override
  String get settingsCheckForUpdates => 'আপডেটের জন্য চেক করুন';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'সর্বশেষ Moonfin রিলিজের জন্য চেক করুন';

  @override
  String get settingsBoth => 'উভয়';

  @override
  String get settingsShuffleContentTypeFilter =>
      'কন্টেন্ট টাইপ ফিল্টার এলোমেলো করুন';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'অডিও ট্র্যাক, প্রক্রিয়াকরণ, এবং পাসথ্রু বিকল্প';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'স্বয়ংক্রিয় প্লেব্যাক এবং সিকোয়েন্সিং';

  @override
  String get settingsSyncplaySubtitle =>
      'গ্রুপ সেশনের জন্য সিঙ্ক্রোনাইজেশন লজিক';

  @override
  String get settingsSkipIntrosAndOutros => 'Intros এবং Outros এড়িয়ে যান?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment সেগমেন্ট';
  }

  @override
  String get settingsMediaSegmentCountdown => 'মিডিয়া সেগমেন্ট কাউন্টডাউন';

  @override
  String get settingsProgressBar => 'প্রোগ্রেস বার';

  @override
  String get settingsTimer => 'টাইমার';

  @override
  String get settingsNone => 'কোনোটিই নয়';

  @override
  String get settingsSkipButtonAutoHide => 'স্কিপ বাটন স্বয়ংক্রিয়ভাবে লুকান';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'কয়েক সেকেন্ড পর ইন্ট্রো ও আউটরো এড়িয়ে যাওয়ার বাটনটি স্বয়ংক্রিয়ভাবে লুকিয়ে যাবে।';

  @override
  String get settingsPromptUser => 'প্রম্পট ব্যবহারকারী';

  @override
  String get settingsSkip => 'এড়িয়ে যান';

  @override
  String get settingsDoNothing => 'কিছুই করবেন না';

  @override
  String get settingsMaxBitrateDescription =>
      'স্ট্রিমিং বিটরেট ক্যাপ করুন। এই থ্রেশহোল্ডের উপরে কন্টেন্ট ফিট করার জন্য ট্রান্সকোড করা হবে।';

  @override
  String get settingsMaxResolutionDescription =>
      'প্লেয়ার অনুরোধ করবে সর্বোচ্চ রেজোলিউশন সীমিত. উচ্চ-রেজোলিউশনের বিষয়বস্তু ট্রান্সকোড করা হবে।';

  @override
  String get settingsPlayerZoomDescription =>
      'স্ক্রীনে ফিট করার জন্য ভিডিওকে কীভাবে স্কেল করা উচিত।';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'প্লেব্যাক ইঞ্জিন (অ্যান্ড্রয়েড টিভি)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV ডিভাইসে ডিফল্ট প্লেব্যাক ইঞ্জিন বেছে নিন। পরিবর্তনগুলি পরবর্তী প্লেব্যাক সেশনে প্রযোজ্য।';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (প্রস্তাবিত)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (উত্তরাধিকার)';

  @override
  String get settingsRedetectDisplay => 'ডিসপ্লে আবার শনাক্ত করুন';

  @override
  String get settingsRedetectDisplayDescription =>
      'টিভিটি কোন কোন HDR ফরম্যাট সমর্থন করে তা আবার যাচাই করুন। টিভি বা রিসিভার দেরিতে চালু করার পর Dolby Vision বা HDR10 কনটেন্ট ট্রান্সকোড হলে এটি ব্যবহার করুন।';

  @override
  String get settingsDisplayIsSdr => 'আমার টিভি HDR নয়';

  @override
  String get settingsDisplayIsSdrDescription =>
      'এই ডিসপ্লের জন্য HDR সমর্থন দেখানো বন্ধ করুন। আপনার টিভি আসলে দেখাতে পারে না এমন HDR বারবার শনাক্ত হতে থাকলেই কেবল এটি ব্যবহার করুন।';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'ডিসপ্লে আবার শনাক্ত হয়েছে: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'কোনো HDR ফরম্যাট শনাক্ত হয়নি';

  @override
  String get settingsDisplayMarkedSdr => 'ডিসপ্লে SDR হিসেবে সংরক্ষিত হয়েছে';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision ফলব্যাক';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision ডিকোডিং ছাড়া ডিভাইসে Dolby Vision শিরোনামের জন্য আচরণ।';

  @override
  String get settingsAskEachTime => 'প্রতিবার জিজ্ঞাসা করুন';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 ফলব্যাক পছন্দ করুন';

  @override
  String get settingsPreferServerTranscode => 'সার্ভার ট্রান্সকোড পছন্দ করুন';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision প্রোফাইল 7 ডাইরেক্ট প্লে';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision প্রোফাইল 7 এনহান্সমেন্ট-লেয়ার স্ট্রীম সরাসরি প্লে করা উচিত কিনা তা নিয়ন্ত্রণ করে।';

  @override
  String get settingsAutoAftkrtEnabled => 'অটো';

  @override
  String get settingsEnabledOnThisDevice => 'সক্রিয়';

  @override
  String get settingsDisabledPreferTranscode => 'বন্ধ';

  @override
  String get settingsResumeRewindDescription =>
      'প্লেব্যাক পুনরায় শুরু করার সময় (দেখা চালিয়ে যাওয়া বা একটি মিডিয়া আইটেম পৃষ্ঠা থেকে), কত সেকেন্ড রিওয়াউন্ড করা উচিত?';

  @override
  String get settingsUnpauseRewindDescription =>
      'বিরতি বোতাম টিপে প্লেব্যাক পুনরায় শুরু করার সময়, কত সেকেন্ড রিওয়াউন্ড করতে হবে?';

  @override
  String get settingsSkipBackLengthDescription =>
      'রিওয়াইন্ড বোতাম টিপে কত সেকেন্ড পিছনে লাফ দিতে হবে।';

  @override
  String get settingsOneSecond => '1 সেকেন্ড';

  @override
  String get settingsThreeSeconds => '3 সেকেন্ড';

  @override
  String get settingsFortyFiveSeconds => '45 সেকেন্ড';

  @override
  String get settingsSixtySeconds => '60 সেকেন্ড';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ফাস্ট ফরওয়ার্ড বোতাম টিপে কত সেকেন্ড এগিয়ে যেতে হবে।';

  @override
  String get settingsHideControlsAfter => 'কন্ট্রোল লুকানোর সময়';

  @override
  String get settingsHideControlsAfterDescription =>
      'সর্বশেষ বোতাম চাপা, ট্যাপ বা মাউস নাড়ানোর পর প্লেয়ারের নিয়ন্ত্রণগুলো কতক্ষণ স্ক্রিনে থাকবে।';

  @override
  String get settingsHdrControlsDimming => 'HDR-এ কন্ট্রোলের উজ্জ্বলতা কমান';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR ভিডিওর পাশে সাদা রং অনেক বেশি উজ্জ্বল দেখায়, তাই প্লেব্যাকের সময় প্লেয়ারের কন্ট্রোলগুলো এই পরিমাণ অনুজ্জ্বল থাকে।';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'বিটস্ট্রিম AC3 থেকে বাহ্যিক ডিকোডার';

  @override
  String get settingsCinemaMode => 'সিনেমা মোড';

  @override
  String get settingsCinemaModeSubtitle =>
      'একটি প্রধান বৈশিষ্ট্যের আগে ট্রেলার/প্রিরোল চালান';

  @override
  String get settingsCinemaModeEpisodes => 'পর্বের জন্য সিনেমা মোড';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'টিভি পর্ব শুরুর আগেও প্রিরোল চালান';

  @override
  String get settingsNextUpDisplayDescription =>
      'বর্ধিত পর্বের আর্টওয়ার্ক এবং বিবরণ সহ একটি সম্পূর্ণ কার্ড দেখায়। ন্যূনতম একটি কমপ্যাক্ট কাউন্টডাউন ওভারলে দেখায়। অক্ষম সম্পূর্ণরূপে প্রম্পট লুকায়।';

  @override
  String get settingsShort => 'সংক্ষিপ্ত';

  @override
  String get settingsLong => 'দীর্ঘ';

  @override
  String get settingsVeryLong => 'খুব দীর্ঘ';

  @override
  String get settingsVideoStartDelay => 'ভিডিও শুরু করতে বিলম্ব';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'লাইভ টিভি সরাসরি';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'লাইভ টিভির জন্য সরাসরি খেলা সক্ষম করুন৷';

  @override
  String get settingsOpenGroups => 'গ্রুপ খুলুন';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay গ্রুপ তৈরি করুন, যোগদান করুন বা পরিচালনা করুন';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay সক্ষম';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'গ্রুপ দেখার বৈশিষ্ট্যগুলি সক্ষম করুন৷';

  @override
  String get settingsSyncplayButton => 'SyncPlay বোতাম';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'নেভিগেশন বারে SyncPlay বোতামটি দেখান';

  @override
  String get settingsSyncplayAdvancedCorrection => 'উন্নত সংশোধন';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'সূক্ষ্ম সিঙ্ক লজিক সক্ষম করুন৷';

  @override
  String get settingsSyncplaySyncCorrection => 'সিঙ্ক সংশোধন';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'সিঙ্কে থাকার জন্য স্বয়ংক্রিয়ভাবে প্লেব্যাক সামঞ্জস্য করুন';

  @override
  String get settingsSyncplaySpeedToSync => 'সিঙ্ক করার গতি';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'সিঙ্ক করতে প্লেব্যাক গতি সমন্বয় ব্যবহার করুন';

  @override
  String get settingsSyncplaySkipToSync => 'সিঙ্ক এ যান';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'সিঙ্ক করতে চাওয়া ব্যবহার করুন';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'ন্যূনতম গতি বিলম্ব';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'সর্বোচ্চ গতি বিলম্ব';

  @override
  String get settingsSyncplaySpeedDuration => 'গতির সময়কাল';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'ন্যূনতম বিলম্ব এড়িয়ে যান';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay অতিরিক্ত অফসেট';

  @override
  String get onNow => 'এখন অন';

  @override
  String get collections => 'সংগ্রহ';

  @override
  String get lastPlayed => 'শেষ খেলা';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'সর্বশেষ $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'সম্প্রতি মুক্তিপ্রাপ্ত $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'অটোপ্লে পরবর্তী পর্ব';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'উপলব্ধ হলে স্বয়ংক্রিয়ভাবে পরের পর্বটি চালান।';

  @override
  String get skipSilenceTitle => 'নীরবতা এড়িয়ে যান';

  @override
  String get skipSilenceSubtitle =>
      'স্ট্রিম দ্বারা সমর্থিত হলে স্বয়ংক্রিয়ভাবে নীরব অডিও সেগমেন্টগুলি এড়িয়ে যান।';

  @override
  String get allowExternalAudioEffectsTitle =>
      'বাহ্যিক অডিও প্রভাবের অনুমতি দিন';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Media3 প্লেব্যাক সেশনে ইকুয়ালাইজার এবং ইফেক্ট অ্যাপগুলিকে (যেমন ওয়েভলেট) সংযুক্ত করার অনুমতি দিন।';

  @override
  String get disableTunnelingTitle => 'টানেলিং অক্ষম করুন';

  @override
  String get disableTunnelingSubtitle =>
      'অ-টানেল প্লেব্যাক জোর করুন। টানেলিং অডিও/ভিডিও বন্ধ থাকা ডিভাইসগুলিতে দরকারী।';

  @override
  String get enableTunnelingTitle => 'টানেলিং চালু করুন';

  @override
  String get enableTunnelingSubtitle =>
      'উন্নত। অডিও ও ভিডিওকে একটি যুক্ত হার্ডওয়্যার পথে পাঠায়। কিছু ডিভাইসে অডিও/ভিডিও কেটে যাওয়ার কারণে ডিফল্টভাবে বন্ধ রাখা হয়েছে।';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision প্রোফাইল 7 HEVC-তে ম্যাপ করুন';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision প্রোফাইল ৭টি স্ট্রীম HDR10-সামঞ্জস্যপূর্ণ HEVC হিসেবে নন-ডিভি ডিভাইসে চালান।';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Dolby Vision ও HDR10+ যুক্ত ভিডিও HDR10+ হিসেবে চালান';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ ও Dolby Vision দুটোই আছে এমন ভিডিও থেকে Dolby Vision লেয়ার বাদ দিন। এ ধরনের ভিডিওতে শব্দ চললেও স্ক্রিন কালো দেখালে এটি চালু করুন।';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'এমবেডেড সাবটাইটেল শৈলী ব্যবহার করুন';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'সাবটাইটেল ট্র্যাকে এমবেড করা রং, ফন্ট এবং পজিশনিং প্রয়োগ করুন। পরিবর্তে আপনার ক্যাপশন শৈলী পছন্দগুলি ব্যবহার করতে অক্ষম করুন৷';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'এমবেডেড সাবটাইটেল ফন্ট আকার ব্যবহার করুন';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'সাবটাইটেল ট্র্যাকে এমবেড করা ফন্ট-আকারের ইঙ্গিতগুলি প্রয়োগ করুন৷ আপনার শৈলী পছন্দগুলি থেকে সাবটাইটেল আকার ব্যবহার করতে অক্ষম করুন৷';

  @override
  String get showMediaDetailsOnLibraryPage => 'মিডিয়ার বিস্তারিত দেখান';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'লাইব্রেরি পেজের উপরে নির্বাচিত আইটেমের বিস্তারিত দেখান।';

  @override
  String get libraryCardTitles => 'পোস্টারের নিচে শিরোনাম';

  @override
  String get libraryCardTitlesDescription =>
      'লাইব্রেরি গ্রিডে প্রতিটি আইটেমের আর্টওয়ার্কের নিচে এর শিরোনাম ও বিবরণ দেখান।';

  @override
  String get useDetailedSubHeadings => 'বিস্তারিত উপ-শিরোনাম ব্যবহার করুন';

  @override
  String get useDetailedSubHeadingsDescription =>
      'লাইব্রেরির পাতায় বিস্তারিত বা ন্যূনতম সাবরো দেখান।';

  @override
  String get savedThemesDeleteDialogTitle => 'সংরক্ষিত থিম মুছবেন?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'এই ডিভাইস ক্যাশে থেকে \"$themeName\" সরাতে চান?';
  }

  @override
  String get themeStore => 'থিম স্টোর';

  @override
  String get themeStoreSubtitle => 'কমিউনিটি থিম দেখুন ও সংরক্ষণ করুন';

  @override
  String get themeStoreDescription =>
      'থিমটি সংরক্ষণ করলে আপনার অন্যান্য সংরক্ষিত থিমের মতোই ব্যবহার করতে পারবেন।';

  @override
  String get themeStoreEmpty => 'এই মুহূর্তে কোনো থিম নেই।';

  @override
  String get themeStoreLoadFailed =>
      'থিম স্টোর লোড করা যায়নি। আপনার সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get themeStoreSave => 'সংরক্ষণ করুন';

  @override
  String get themeStoreSaveAndApply => 'সংরক্ষণ ও প্রয়োগ করুন';

  @override
  String get themeStoreSaved => 'সংরক্ষিত';

  @override
  String get themeStoreInvalidMessage => 'এই থিমটি লোড করা যায়নি।';

  @override
  String get themeStoreNetworkErrorMessage =>
      'এই থিমটি ডাউনলোড করা যায়নি। আপনার সংযোগ যাচাই করে আবার চেষ্টা করুন।';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" সংরক্ষিত হয়েছে।';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'এই ডিভাইস থেকে \"$themeName\" মুছে ফেলা হয়েছে।';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" মুছে ফেলা যায়নি।';
  }

  @override
  String get savedThemesTitle => 'সংরক্ষিত থিম';

  @override
  String get savedThemesEmpty =>
      'এই সার্ভারের জন্য কোনো সংরক্ষিত থিম পাওয়া যায়নি।';

  @override
  String get savedThemesListDescription =>
      'আপনার সার্ভারের থিম এবং থিম স্টোর থেকে সংরক্ষণ করা থিমগুলো। এখানে কেবল থিম স্টোরের থিমই মুছে ফেলা যাবে।';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • বর্তমানে সক্রিয়';
  }

  @override
  String get savedThemesDeleteTooltip => 'সংরক্ষিত থিম মুছুন';

  @override
  String get savedThemesManageSubtitle =>
      'এই ডিভাইসে ডাউনলোড করা প্লাগইন থিম পরিচালনা করুন';

  @override
  String get themePreview => 'প্রিভিউ';

  @override
  String get themePreviewKeep => 'রাখা';

  @override
  String get themePreviewRevert => 'আগেরটিতে ফিরুন';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName-এর নিজস্ব লেআউট রয়েছে';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'এই ডিভাইসেও কি এর লেআউট ব্যবহার করবেন? এটি যা পরিবর্তন করবে: $settings।';
  }

  @override
  String get themeLayoutUse => 'এর লেআউট ব্যবহার করুন';

  @override
  String get themeLayoutKeepMine => 'আমারটি রাখুন';

  @override
  String get themeLayoutRestore => 'আমার আগের লেআউট ফিরিয়ে আনুন';

  @override
  String get themeLayoutScreens => 'বিস্তারিত পৃষ্ঠার লেআউট';

  @override
  String get themeLayoutMediaBar => 'মিডিয়া বারের লেআউট';

  @override
  String get themeScreenLayouts => 'থিমের লেআউট ব্যবহার করুন';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'উপরের মোডের বদলে $themeName নিজের মতো করে মিডিয়া বার সাজায়';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'উপরের স্টাইলের বদলে $themeName নিজের মতো করে এই পেজটি সাজায়';
  }

  @override
  String get themeEditor => 'থিম সম্পাদক';

  @override
  String get themeEditorSubtitle => 'আপনার ব্রাউজারে Moonfin থিম এডিটর খুলুন';

  @override
  String get homeScreen => 'হোম স্ক্রীন';

  @override
  String get bottomBar => 'নিচের বার';

  @override
  String get homeRowsStyleClassic => 'ক্লাসিক';

  @override
  String get homeRowsStyleModern => 'আধুনিক';

  @override
  String get homeRowsStyleCarousel => 'ক্যারোজেল';

  @override
  String get homeRowsSection => 'বাড়ির সারি';

  @override
  String get rowsType => 'সারি টাইপ';

  @override
  String get rowsTypeDescription =>
      'ক্লাসিক প্রতি-সারি ছবির ধরন এবং তথ্য ওভারলে রাখে। আধুনিক পোর্ট্রেট-টু-ব্যাকড্রপ সারি ব্যবহার করে।';

  @override
  String get modernCardsOnMyMediaRow => 'আমার মিডিয়া সারিতে আধুনিক কার্ড';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'ফোকাস করলে বড় হয় এমন কাস্টমাইজযোগ্য পোস্টার দেখান। সবসময় ল্যান্ডস্কেপ থাম্বনেইল দেখতে এটি বন্ধ রাখুন।';

  @override
  String get homeRowsAllRows => 'সব সারি';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '“সব সারির মতো” সেট করা সারিগুলো এটি ব্যবহার করে';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '“সব সারির মতো” সেট করা সারিগুলোর কার্ডের ছবি';

  @override
  String get homeRowTypeCarouselDescription => 'সারির নিচে বিবরণ প্যানেল';

  @override
  String get homeRowTypeModernDescription =>
      'কার্ডের নিচে সংক্ষিপ্ত তথ্যের লাইন';

  @override
  String get homeRowTypeClassicDescription =>
      'ছবির ধরন বেছে নিন, হোমের উপরে বিবরণ';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'কার্ডের আকার অপরিবর্তিত থাকে, কোনো বিবরণ নেই';

  @override
  String get homeRowFollowAllRows => 'সব সারির মতো';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'বর্তমানে $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'সব সারির মতো ($type)';
  }

  @override
  String get homeRowDetailsOn => 'বিবরণ চালু';

  @override
  String get homeRowDetailsOff => 'বিবরণ বন্ধ';

  @override
  String get homeRowDetailsCarouselDescription =>
      'ফোকাস করা আইটেমের বিবরণ সারির নিচের প্যানেলে দেখান';

  @override
  String get homeRowDetailsModernDescription =>
      'ফোকাস করা আইটেমের রেটিং ও সারসংক্ষেপ কার্ডের নিচে দেখান';

  @override
  String get homeRowDetailsClassicDescription =>
      'ফোকাস করা আইটেমের বিবরণ হোমের উপরে দেখান';

  @override
  String get homeRowImageTypeDescription => 'এই সারির কার্ডের ছবি';

  @override
  String get homeRowOptions => 'অপশন';

  @override
  String get homeRowShowOnHome => 'হোমে দেখান';

  @override
  String get homeRowMusicNote =>
      'মিউজিক সারিতে বর্গাকার কভার থাকে এবং কখনোই বিবরণ দেখানো হয় না, তাই এখানে ক্যারোসেল, ছবির ধরন ও বিবরণ অপশনগুলো দেওয়া হয়নি।';

  @override
  String get homeRowMyMediaNote =>
      '“আমার মিডিয়া”-এর লাইব্রেরি টাইলস অপরিবর্তিত থাকে এবং কখনোই বিবরণ দেখানো হয় না, তাই এখানে ক্যারোসেল, ছবির ধরন ও বিবরণ অপশনগুলো দেওয়া হয়নি।';

  @override
  String get homeRowMergedNextUpNote =>
      '“দেখা চালিয়ে যান” সারির সাথে একত্র করা হয়েছে, তাই সেটিই এই সারির রূপ নির্ধারণ করে।';

  @override
  String get sortOrder => 'সাজানোর ক্রম';

  @override
  String get ascending => 'ঊর্ধ্বক্রম';

  @override
  String get descending => 'অবরোহী';

  @override
  String get displayFavoritesRows => 'পছন্দের সারি প্রদর্শন করুন';

  @override
  String get displayFavoritesRowsSubtitle =>
      'হোম বিভাগে প্রিয় সিনেমা, সিরিজ এবং অন্যান্য প্রিয় সারি দেখান।';

  @override
  String get favoritesRowSorting => 'প্রিয় সারি বাছাই';

  @override
  String get favoritesRowSortingDescription =>
      'যোগ করা তারিখ, প্রকাশের তারিখ, বর্ণানুক্রমিকভাবে, এবং আরও অনেক কিছু অনুসারে পছন্দের সারিগুলি সাজান৷';

  @override
  String get favoritesRowSortOrderDescription =>
      'প্রিয় তালিকার সারিগুলো আরোহী বা অবরোহী ক্রমে সাজান।';

  @override
  String get displayCollectionsRows => 'সংগ্রহের সারি প্রদর্শন করুন';

  @override
  String get displayCollectionsRowsSubtitle =>
      'হোম বিভাগে সংগ্রহের সারি দেখান।';

  @override
  String get collectionsRowSorting => 'সংগ্রহ সারি বাছাই';

  @override
  String get collectionsRowSortingDescription =>
      'যোগ করা তারিখ, প্রকাশের তারিখ, বর্ণানুক্রমিকভাবে এবং আরও অনেক কিছু অনুসারে সংগ্রহের সারি সাজান।';

  @override
  String get collectionsRowSortOrderDescription =>
      'সংগ্রহ সারিগুলো আরোহী বা অবরোহী ক্রমে সাজান।';

  @override
  String get collectionsRowShowEpisodes => 'প্রতিটি পর্ব আলাদাভাবে দেখান';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'প্রতিটি পর্ব আলাদাভাবে দেখাতে টিভি শো প্রসারিত করুন।';

  @override
  String get displayGenresRows => 'জেনার সারি প্রদর্শন করুন';

  @override
  String get displayGenresRowsSubtitle => 'হোম সেকশনে জেনারের সারি দেখান।';

  @override
  String get genresRowSorting => 'জেনারস সারি বাছাই';

  @override
  String get genresRowSortingDescription =>
      'যোগ করা তারিখ, প্রকাশের তারিখ, বর্ণানুক্রমিকভাবে, এবং আরও অনেক কিছু অনুসারে জেনার সারি সাজান।';

  @override
  String get genresRowSortOrderDescription =>
      'জনরা সারিগুলো আরোহী বা অবরোহী ক্রমে সাজান।';

  @override
  String get genresRowItems => 'জেনারস সারি আইটেম';

  @override
  String get genresRowItemsDescription =>
      'সিনেমা, সিরিজ বা উভয় প্রকারের সারিতে দেখান।';

  @override
  String get displayStudiosRows => 'স্টুডিও সারি দেখান';

  @override
  String get displayStudiosRowsSubtitle => 'হোম বিভাগে স্টুডিও সারিটি দেখান।';

  @override
  String get sinceYouWatched => 'আপনি যা দেখেছেন তার ভিত্তিতে';

  @override
  String get sinceYouWatchedRowTitle => 'যেহেতু আপনি দেখেছেন';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'যেহেতু আপনি \"$title\" দেখেছেন';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return '\'যেহেতু আপনি দেখেছেন\' সারি $number';
  }

  @override
  String get displaySinceYouWatchedRows => '\'যেহেতু আপনি দেখেছেন\' সারি দেখান';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'হোম সেকশনে \'যেহেতু আপনি দেখেছেন\' সারিগুলো দেখান ও কাস্টমাইজ করুন।';

  @override
  String get sinceYouWatchedSource => 'সুপারিশের উৎস';

  @override
  String get sinceYouWatchedSourceDescription =>
      'সুপারিশের উৎস বেছে নিন (Moonfin Recommends কাস্টম লোকাল অ্যালগরিদম, আপনার মিডিয়া সার্ভারের Server Recommends, অথবা TMDb-এর সাদৃশ্য মেট্রিক্স। দ্রষ্টব্য: অনলাইন সুপারিশের জন্য Seerr ইন্টিগ্রেশন প্রয়োজন)।';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'সার্ভারের সুপারিশ';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb সাদৃশ্য';

  @override
  String get sinceYouWatchedSourceType => 'উৎসের ধরন';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'সুপারিশ করার জন্য আইটেমের ধরন বেছে নিন';

  @override
  String get sinceYouWatchedSourceItem => 'উৎস আইটেম';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'কোন উৎস আইটেমের ওপর ভিত্তি করে সুপারিশ দেখানো হবে তা বেছে নিন';

  @override
  String get sinceYouWatchedRecentlyWatched => 'সম্প্রতি দেখা';

  @override
  String get sinceYouWatchedNumRows => 'যোগ করার সারির সংখ্যা';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      '\'যেহেতু আপনি দেখেছেন\' কয়টি সারি দেখানো হবে তা বেছে নিন (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'আগে দেখা আইটেম অন্তর্ভুক্ত করুন';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'সুপারিশে দেখা আইটেমগুলো অন্তর্ভুক্ত করুন';

  @override
  String get studiosRowSorting => 'স্টুডিও সারি সাজানো';

  @override
  String get studiosRowSortingDescription =>
      'নাম, সাম্প্রতিক সংযোজন এবং আরও অনেক কিছুর ভিত্তিতে স্টুডিও সারি।';

  @override
  String get studiosRowSortOrderDescription =>
      'সাজানোর ক্রম হিসেবে ঊর্ধ্বক্রম বা অধঃক্রম বেছে নিন।';

  @override
  String get selectStudiosToInclude => 'যুক্ত করার জন্য স্টুডিও নির্বাচন করুন';

  @override
  String get selectStudiosToIncludeDescription =>
      'হোম সারিতে কোন কোন স্টুডিও যুক্ত থাকবে তা নির্বাচন করুন।';

  @override
  String get selectAllStudios => 'সব নির্বাচন করুন';

  @override
  String get deselectAllStudios => 'সব নির্বাচন বাতিল করুন';

  @override
  String get tvStudiosFilter => 'টিভি স্টুডিও';

  @override
  String get movieStudiosFilter => 'মুভি স্টুডিও';

  @override
  String get selectedStudiosFilter => 'নির্বাচিত স্টুডিও';

  @override
  String get unselectedStudiosFilter => 'অনির্বাচিত স্টুডিও';

  @override
  String get filtersHeader => 'ফিল্টার';

  @override
  String get showHeader => 'দেখান';

  @override
  String get displayPlaylistsRows => 'প্লেলিস্ট রো দেখান';

  @override
  String get displayPlaylistsRowsSubtitle => 'হোম সেকশনে প্লেলিস্ট রো দেখান।';

  @override
  String get playlistsRowSorting => 'প্লেলিস্ট রো সাজানো';

  @override
  String get playlistsRowSortingDescription =>
      'প্লেলিস্ট রো যোগ করার তারিখ, মুক্তির তারিখ, বর্ণানুক্রম এবং আরও নানাভাবে সাজান।';

  @override
  String get playlistsRowSortOrderDescription =>
      'প্লেলিস্ট সারিগুলো আরোহী বা অবরোহী ক্রমে সাজান।';

  @override
  String get playlistsRowShowEpisodes => 'প্রতিটি পর্ব আলাদাভাবে দেখান';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'প্রতিটি পর্ব আলাদাভাবে দেখাতে টিভি শো প্রসারিত করুন।';

  @override
  String get displayAudioRows => 'অডিও রো দেখান';

  @override
  String get displayAudioRowsSubtitle => 'হোম সেকশনে অডিও রো দেখান।';

  @override
  String get audioRowsSorting => 'অডিও রো সাজানো';

  @override
  String get audioRowsSortingDescription =>
      'অডিও রো যোগ করার তারিখ, মুক্তির তারিখ, বর্ণানুক্রম এবং আরও নানাভাবে সাজান।';

  @override
  String get audioRowsSortOrderDescription =>
      'অডিও সারিগুলো আরোহী বা অবরোহী ক্রমে সাজান।';

  @override
  String get sorting => 'সাজানো';

  @override
  String get imdbRowsSorting => 'IMDb সারি সাজানো';

  @override
  String get imdbRowsSortingDescription =>
      'নাম, মুক্তির তারিখ, রেটিং এবং আরও অনেক কিছু অনুসারে IMDb সারি সাজান।';

  @override
  String get imdbRowsSortOrderDescription =>
      'আরোহী বা অবরোহী ক্রমে IMDb সারি সাজান।';

  @override
  String get tmdbRowsSorting => 'TMDB সারি সাজানো';

  @override
  String get tmdbRowsSortingDescription =>
      'নাম, মুক্তির তারিখ, রেটিং এবং আরও অনেক কিছু অনুযায়ী TMDB সারিগুলো সাজান।';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB সারিগুলো ঊর্ধ্বক্রম বা অধঃক্রমে সাজান।';

  @override
  String get seerrRowsSorting => 'Seerr সারি সাজানো';

  @override
  String get seerrRowsSortingDescription =>
      'নাম, মুক্তির তারিখ, রেটিং এবং আরও অনেক কিছু অনুসারে Seerr সারি সাজান।';

  @override
  String get seerrRowsSortOrderDescription =>
      'আরোহী বা অবরোহী ক্রমে Seerr সারি সাজান।';

  @override
  String get externalRowSortDefault => 'ডিফল্ট (তালিকার ক্রম)';

  @override
  String get externalRowSortName => 'নাম';

  @override
  String get externalRowSortReleaseDate => 'মুক্তির তারিখ';

  @override
  String get externalRowSortRating => 'রেটিং';

  @override
  String get externalRowSortPopularity => 'জনপ্রিয়তা';

  @override
  String get externalRowSortShuffle => 'শাফেল';

  @override
  String get audioPlaylists => 'অডিও প্লেলিস্ট';

  @override
  String get appearance => 'চেহারা';

  @override
  String get layout => 'লেআউট';

  @override
  String get theme => 'থিম';

  @override
  String get keyboard => 'কীবোর্ড';

  @override
  String get navButtons => 'বোতাম';

  @override
  String get rendering => 'রেন্ডারিং';

  @override
  String get mpvConfiguration => 'MPV কনফিগারেশন';

  @override
  String get cardSize => 'কার্ড সাইজ';

  @override
  String get externalPlayerApp => 'এক্সটার্নাল প্লেয়ার অ্যাপ';

  @override
  String get externalPlayerAppDescription =>
      'লং-প্রেস করে চালানোর অপশন পেতে এক্সটার্নাল প্লেয়ার সেট করুন';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'প্লেব্যাক শুরু হলে অ্যাপ চয়নকারী দেখান।';

  @override
  String get loadingInstalledPlayers => 'ইনস্টল করা প্লেয়ার লোড হচ্ছে...';

  @override
  String get connection => 'সংযোগ';

  @override
  String get locallyDecodedCodecs => 'লোকালি ডিকোড করা কোডেক';

  @override
  String get transcodeTargetCodecs => 'ট্রান্সকোড টার্গেট কোডেক';

  @override
  String get passthrough => 'পাসথ্রু';

  @override
  String get supportedOnThisDevice => 'এই ডিভাইসে সমর্থিত';

  @override
  String get notSupportedOnThisDevice => 'এই ডিভাইসে সমর্থিত নয়';

  @override
  String get mediaPlayerBehavior => 'মিডিয়া প্লেয়ার আচরণ';

  @override
  String get playbackEnhancements => 'প্লেব্যাক বর্ধিতকরণ';

  @override
  String get alwaysOn => 'সর্বদা চালু';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'নেক্সট আপ ডিসপ্লে দিয়ে স্কিপ আউটরো প্রতিস্থাপন করুন';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Skip Outro বোতামের পরিবর্তে Next Up ওভারলে দেখান।';

  @override
  String get playerRouting => 'প্লেয়ার রাউটিং';

  @override
  String get preferSoftwareDecoders => 'সফ্টওয়্যার ডিকোডার পছন্দ করুন';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'হার্ডওয়্যার ডিকোডারের আগে FFmpeg (অডিও) এবং libgav1 (AV1) ব্যবহার করুন। HDMI অডিও পাসথ্রু বিরতি হলে অক্ষম করুন।';

  @override
  String get hevcSoftwareDirectPlay => 'HEVC ডাইরেক্ট প্লে (সফটওয়্যার ডিকোড)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'সার্ভারকে ট্রান্সকোড করতে না বলে মূল ফাইল থেকেই 1080p পর্যন্ত HEVC চালান। এই Apple TV সফটওয়্যারের মাধ্যমে এটি ডিকোড করে, তাই ভারী 10-bit বা উচ্চ বিটরেটের ফাইল আটকে যেতে পারে।';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 ডাইরেক্ট প্লে (সফটওয়্যার ডিকোড)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'সার্ভারকে ট্রান্সকোড করতে না বলে মূল ফাইল থেকেই HDR10-সহ 1080p-এর উপরের AV1 চালান। এই ডিভাইসটি সফটওয়্যারের মাধ্যমে AV1 ডিকোড করে, তাই ভারী 4K বা উচ্চ বিটরেটের ফাইল আটকে যেতে পারে।';

  @override
  String get cadenceSlowdown => '60 Hz টিভিতে স্মুথ 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'Match Frame Rate বন্ধ থাকলে ফ্রেম ড্রপ ছাড়াই টিভির সাথে মানাতে 24 fps ভিডিও 0.1% ধীরগতিতে চালানো হয়। কোনো রিসিভারে অডিও পাসথ্রু করা হলে এটি ব্যবহার করা হয় না।';

  @override
  String get upscaleLowResolutionVideo => '1080p-এর নিচের ভিডিও আপস্কেল';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'আপনার স্ক্রিনের সাথে মানাতে SD ও 720p ভিডিও আরও শার্প করে। এর জন্য iOS, tvOS বা macOS 26 প্রয়োজন এবং এতে বেশি পাওয়ার খরচ হয়। HDR ও Dolby Vision স্বাভাবিকভাবেই চলে।';

  @override
  String get upscaleFullHdVideo => '1080p ভিডিও আপস্কেল';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K টিভির মতো 1080p-এর চেয়ে বড় স্ক্রিনে 1080p ভিডিও আরও শার্প করে। এর জন্য iOS, tvOS বা macOS 26 প্রয়োজন এবং এতে বেশি পাওয়ার খরচ হয়। Apple TV-তে Dolby Digital Plus-এর Dolby Atmos সাধারণ সারাউন্ড সাউন্ড হিসেবে চলে।';

  @override
  String get upscaleAnimationLineArt => 'লাইন আর্ট দিয়ে অ্যানিমে আপস্কেল';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      '1080p পর্যন্ত অ্যানিমেটেড শো এবং Anime জনরার যেকোনো কনটেন্টে আঁকা অ্যানিমেশনের জন্য তৈরি স্কেলার ব্যবহার করে। এর জন্য iOS, tvOS বা macOS 26 প্রয়োজন এবং এতে বেশি পাওয়ার খরচ হয়।';

  @override
  String get hdrToneMapping => 'HDR টোন ম্যাপিং';

  @override
  String get hdrToneMappingDescription =>
      'এটি আপনার স্ক্রিনের সর্বোচ্চ উজ্জ্বলতা অনুযায়ী সেট করুন; এর চেয়ে উজ্জ্বল HDR10 ভিডিওগুলো স্ক্রিনের বদলে Moonfin নিজেই টোন ম্যাপ করবে। এর জন্য tvOS বা macOS 26 প্রয়োজন। Dolby Vision ও HDR10+ স্বাভাবিকভাবেই চলে। Apple TV-তে Dolby Digital Plus-এর Dolby Atmos সাধারণ সারাউন্ড সাউন্ড হিসেবে চলে।';

  @override
  String get binauralHeadphones => 'হেডফোনের জন্য বাইনরাল অডিও';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 ও 7.1 অডিওকে 3D স্টেরিও হিসেবে চালায়, যাতে চারপাশ থেকে সারাউন্ড সাউন্ড শোনা যায়। শুধু হেডফোন যুক্ত থাকলেই এটি কাজ করে।';

  @override
  String get atmosSpeakerLayout => 'Atmos স্পিকার লেআউট';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1-এর মতো যেসব ভিডিও Apple TV নিজেই ডিকোড করে, সেগুলোতে Dolby Atmos বজায় রাখে। আপনার রিসিভার বা সাউন্ডবারের স্পিকার লেআউট বেছে নিন, অথবা Atmos না থাকলে এটি বন্ধ রাখুন।';

  @override
  String get loudnessTarget => 'লাউডনেস টার্গেট';

  @override
  String get loudnessTargetDescription =>
      'কম শব্দের মুভি ও শোগুলোর ভলিউম বাড়িয়ে সমান লাউডনেসে নিয়ে আসে। এটি কোনো শব্দের মাত্রা কখনো কমায় না। এটি চালু থাকলে Atmos সাধারণ সারাউন্ড সাউন্ড হিসেবে চলে এবং পাসথ্রু বন্ধ থাকে।';

  @override
  String get loudnessTargetStandard => 'স্ট্যান্ডার্ড (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'লাউড (-16 LUFS)';

  @override
  String get bufferAhead => 'অগ্রিম বাফার';

  @override
  String get bufferAheadDescription =>
      'ভিডিও চলার সময় কতটুকু আগে থেকে লোড হবে। বেশি রাখলে দুর্বল ইন্টারনেট সংযোগে সুবিধা হয়, তবে স্টোরেজ বেশি লাগে। লাইভ টিভি এবং ট্রান্সকোড করা ভিডিওতে এটি প্রযোজ্য নয়।';

  @override
  String get bufferAheadWholeVideo => 'পুরো ভিডিও';

  @override
  String get cadenceTipTitle => 'Match Frame Rate চালু করুন';

  @override
  String get cadenceTipMessage =>
      'আপনার টিভির বর্তমান রিফ্রেশ রেটে ভিডিওটি মসৃণভাবে চালানো যাচ্ছে না। আপনার Apple TV-তে Settings > Video and Audio > Match Content খুলে Match Frame Rate চালু করুন।';

  @override
  String get cadenceTipSlowdownHint =>
      'অথবা Moonfin-এর প্লেব্যাক > কোয়ালিটি ও ডিকোডিং থেকে \"60 Hz টিভিতে স্মুথ 24 fps\" চালু করুন।';

  @override
  String get useExternalPlayer => 'বাহ্যিক প্লেয়ার ব্যবহার করুন';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV-তে আপনার নির্বাচিত বাহ্যিক অ্যাপে ভিডিও প্লেব্যাক খুলুন।';

  @override
  String get externalPlayerLiveTvOnly => 'শুধু লাইভ টিভি';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'লাইভ টিভির জন্য এক্সটার্নাল প্লেয়ার ব্যবহার করুন এবং বাকি সবকিছু বিল্ট-ইন প্লেয়ারেই রাখুন।';

  @override
  String get automaticQueuing => 'স্বয়ংক্রিয় সারিবদ্ধ';

  @override
  String get preferSdhSubtitles => 'SDH সাবটাইটেল পছন্দ করুন';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'স্বয়ংক্রিয়ভাবে নির্বাচন করার সময় SDH/CC সাবটাইটেল ট্র্যাকগুলিকে অগ্রাধিকার দিন৷';

  @override
  String get preferTextSubtitles => 'টেক্সট সাবটাইটেলকে অগ্রাধিকার দিন';

  @override
  String get preferTextSubtitlesSubtitle =>
      'ইমেজ-ভিত্তিক ফরম্যাটের (PGS, VobSub) চেয়ে টেক্সট-ভিত্তিক সাবটাইটেলকে (SRT, VTT) অগ্রাধিকার দিন।';

  @override
  String get preferExternalSubtitles =>
      'এক্সটার্নাল সাবটাইটেলকে অগ্রাধিকার দিন';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'এমবেডেড ট্র্যাকের চেয়ে এক্সটার্নাল সাবটাইটেল ফাইলকে অগ্রাধিকার দিন।';

  @override
  String get rewindSubtitles => 'অল্প রিওয়াইন্ডে সাবটাইটেল';

  @override
  String get rewindSubtitlesDescription =>
      'সাবটাইটেল বন্ধ থাকা অবস্থায় 30 সেকেন্ড বা তার কম পেছনে গেলে প্লেব্যাক আগের জায়গায় ফিরে আসা পর্যন্ত সেগুলো দেখাবে।';

  @override
  String get quickSubtitleToggle => 'দ্রুত সাবটাইটেল টগল';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'কন্ট্রোল লুকানো অবস্থায় \'উপরে\' (Up) বোতাম চাপুন অথবা রিমোটের CC বোতামটি একবার চেপে সাবটাইটেল চালু বা বন্ধ করুন। ট্র্যাক বেছে নিতে CC বোতামটি কিছুক্ষণ চেপে ধরে রাখুন।';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'সাবটাইটেল চালু বা বন্ধ করতে সাবটাইটেল বোতামে ট্যাপ করুন। ট্র্যাক বেছে নিতে এটি কিছুক্ষণ চেপে ধরে রাখুন।';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'সাবটাইটেল চালু বা বন্ধ করতে C চাপুন অথবা সাবটাইটেল বোতামে ক্লিক করুন। ট্র্যাক বেছে নিতে বোতামটি কিছুক্ষণ চেপে ধরে রাখুন।';

  @override
  String get quickSubtitleToggleToast => 'সাবটাইটেল টগল নোটিফিকেশন';

  @override
  String get quickSubtitleToggleToastDescription =>
      'দ্রুত সাবটাইটেল চালু বা বন্ধ করার সময় সংক্ষিপ্ত নোটিফিকেশন দেখান।';

  @override
  String get playerSubtitlesOff => 'সাবটাইটেল: বন্ধ';

  @override
  String playerSubtitlesOn(String track) {
    return 'সাবটাইটেল: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'কোনো সাবটাইটেল উপলব্ধ নেই';

  @override
  String get webDiagnostics => 'ওয়েব ডায়াগনস্টিকস';

  @override
  String get webDiagnosticsTitle => 'Moonfin ওয়েব ডায়াগনস্টিকস';

  @override
  String get webDiagnosticsIntro =>
      'ব্রাউজার সংযোগ সমস্যা (CORS, মিশ্র বিষয়বস্তু, এবং আবিষ্কার সেটিংস) নির্ণয় করতে এই পৃষ্ঠাটি ব্যবহার করুন।';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'মিশ্র-সামগ্রী ব্যর্থতা সনাক্ত করা হয়েছে';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'সনাক্ত করা CORS/প্রিফ্লাইট ব্যর্থতা';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin একটি HTTPS পৃষ্ঠা সনাক্ত করেছে যা একটি HTTP সার্ভার URL কল করার চেষ্টা করছে৷ ব্রাউজার এই অনুরোধটি আপনার সার্ভারে পৌঁছানোর আগেই ব্লক করে।';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin একটি ব্রাউজার-স্তরের অনুরোধ ব্যর্থতা সনাক্ত করেছে যা সাধারণত মিডিয়া সার্ভারে CORS বা প্রিফ্লাইট হেডার অনুপস্থিত হওয়ার কারণে ঘটে।';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'টার্গেট URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'বিস্তারিত: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'বর্তমান রানটাইম প্রসঙ্গ';

  @override
  String get webDiagnosticsOrigin => 'উৎপত্তি';

  @override
  String get webDiagnosticsScheme => 'স্কিম';

  @override
  String get webDiagnosticsPluginMode => 'প্লাগইন মোড';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC স্ক্যান';

  @override
  String get webDiagnosticsForcedServerUrl => 'ফোর্সড সার্ভার URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'ডিফল্ট সার্ভার URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'আবিষ্কার প্রক্সি URL';

  @override
  String get notConfigured => 'কনফিগার করা হয়নি';

  @override
  String get webDiagnosticsMixedContent => 'মিশ্র বিষয়বস্তু';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'এই পৃষ্ঠাটি HTTPS-এর মাধ্যমে লোড করা হয়েছে, কিন্তু এক বা একাধিক কনফিগার করা URL হল HTTP৷ ব্রাউজার HTTPS পৃষ্ঠাগুলিকে HTTP API কল করা থেকে ব্লক করে।';

  @override
  String get webDiagnosticsMixedContentFix =>
      'ঠিক করুন: HTTPS এর মাধ্যমে আপনার মিডিয়া সার্ভার বা প্রক্সি এন্ডপয়েন্ট পরিবেশন করুন, অথবা শুধুমাত্র বিশ্বস্ত স্থানীয় নেটওয়ার্কগুলিতে HTTP-এর উপর Moonfin লোড করুন।';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'বর্তমান রানটাইম সেটিংস থেকে কোনো সুস্পষ্ট মিশ্র-সামগ্রী কনফিগারেশন সনাক্ত করা যায়নি।';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS চেকলিস্ট';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• অ্যাক্সেস-কন্ট্রোল-অ্যালো-অরিজিনে ব্রাউজার অরিজিনকে অনুমতি দিন।';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• অনুমোদন, X-Emby-অনুমোদন, এবং X-Emby-টোকেন অ্যাক্সেস-কন্ট্রোল-অ্যালো-হেডার অন্তর্ভুক্ত করুন।';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• স্ট্রিমিং এবং চাওয়ার আচরণের জন্য বিষয়বস্তু-পরিসীমা এবং গ্রহণ-পরিসীমা প্রকাশ করুন।';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight অনুরোধে 204 রিটার্ন করুন।';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'উদাহরণ হেডার স্নিপেট (nginx-শৈলী)';

  @override
  String get note => 'দ্রষ্টব্য';

  @override
  String get webDiagnosticsNonWebNote =>
      'এই ডায়াগনস্টিক রুটটি ওয়েব বিল্ডের উদ্দেশ্যে। আপনি যদি এটি অন্য প্ল্যাটফর্মে দেখে থাকেন তবে এই চেকগুলি প্রযোজ্য নাও হতে পারে৷';

  @override
  String get backToServerSelect => 'ব্যাক টু সার্ভার সিলেক্ট';

  @override
  String get signOutAllUsers => 'সাইন আউট সব ব্যবহারকারী';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'মাইক্রোফোন অনুমতি স্থায়ীভাবে অস্বীকার করা হয়েছে. সিস্টেম সেটিংসে এটি সক্ষম করুন।';

  @override
  String get voiceSearchPermissionRequired =>
      'ভয়েস অনুসন্ধানের জন্য মাইক্রোফোনের অনুমতি প্রয়োজন৷';

  @override
  String get voiceSearchNoMatch => 'সেটা ধরতে পারিনি। আবার চেষ্টা করুন';

  @override
  String get voiceSearchNoSpeechDetected => 'কোন বক্তৃতা সনাক্ত করা যায়নি.';

  @override
  String get voiceSearchMicrophoneError => 'মাইক্রোফোন ত্রুটি।';

  @override
  String get voiceSearchNeedsInternet => 'ভয়েস অনুসন্ধান ইন্টারনেট প্রয়োজন.';

  @override
  String get voiceSearchServiceBusy => 'ভয়েস সার্ভিস ব্যস্ত। আবার চেষ্টা করুন';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'মাইক্রোফোন অনুমতি স্থায়ীভাবে অস্বীকার করা হয়েছে.';

  @override
  String get microphonePermissionDenied =>
      'মাইক্রোফোন অনুমতি অস্বীকার করা হয়েছে.';

  @override
  String get speechRecognitionUnavailable =>
      'এই ডিভাইসে বক্তৃতা শনাক্তকরণ অনুপলব্ধ৷';

  @override
  String get openIosRoutePicker => 'iOS রুট পিকার খুলুন';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay রুট পিকার এই ডিভাইসে অনুপলব্ধ৷';

  @override
  String get videos => 'ভিডিও';

  @override
  String get programs => 'প্রোগ্রাম';

  @override
  String get songs => 'গান';

  @override
  String get photoAlbums => 'ফটো অ্যালবাম';

  @override
  String get photos => 'ফটো';

  @override
  String get people => 'মানুষ';

  @override
  String get recentlyReleasedEpisodes => 'সম্প্রতি প্রকাশিত পর্বগুলি';

  @override
  String get watchAgain => 'আবার দেখুন';

  @override
  String get guestAppearances => 'অতিথি উপস্থিতি';

  @override
  String get appearancesSeerr => 'উপস্থিতি (Seerr)';

  @override
  String get crewContributionsSeerr => 'কলাকুশলীর অবদান (Seerr)';

  @override
  String get personWebsite => 'অফিসিয়াল ওয়েবসাইট';

  @override
  String get watchWithGroup => 'গ্রুপের সাথে দেখুন';

  @override
  String get watchPartyGroupSubtitles => 'সবার জন্য সাবটাইটেল';

  @override
  String get watchPartyOwnSubtitles => 'প্রত্যেকের নিজের পছন্দ';

  @override
  String get watchPartyLobby => 'লবিতে';

  @override
  String get watchPartyUpNextLabel => 'পরবর্তীতে';

  @override
  String get watchPartyRoomSettings => 'রুম সেটিংস';

  @override
  String get watchPartyCodeOrLink => 'রুম কোড বা আমন্ত্রণ লিংক';

  @override
  String get watchPartyCopyInvite => 'আমন্ত্রণ লিংক কপি করুন';

  @override
  String get watchPartyInviteCopied => 'আমন্ত্রণ লিংক কপি করা হয়েছে';

  @override
  String get watchPartyLetEveryoneVote => 'সবাইকে মুভিতে ভোট দিতে দিন';

  @override
  String get watchPartyVoteHelp =>
      'সবার ভোটের জন্য মুভি যোগ করুন, তারপর আপনার পছন্দেরটি চালান। টিভি পর্বগুলো আগের মতোই আপনিই বেছে নেবেন।';

  @override
  String get watchPartyGuestVoteHelp =>
      'যা দেখতে চান তাতে ভোট দিন। হোস্ট যেকোনো একটি চালাবেন।';

  @override
  String get watchPartySearchMovies => 'মুভি অনুসন্ধান করুন';

  @override
  String get watchPartyNoSuggestions => 'ভোট দেওয়ার মতো এখনও কোনো মুভি নেই।';

  @override
  String get watchPartySuggested => 'ওয়াচ পার্টি ভোটে যোগ করা হয়েছে';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ভোট',
      one: '$countটি ভোট',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'ওয়াচ পার্টি';

  @override
  String get watchPartyUnavailable => 'এই সার্ভারে ওয়াচ পার্টি সুবিধা নেই।';

  @override
  String get watchPartyRoomCode => 'রুম কোড';

  @override
  String get watchPartyStart => 'ওয়াচ পার্টি শুরু করুন';

  @override
  String get watchPartyPickTitle =>
      'সবাই কী দেখবে তা বেছে নিতে একটি টাইটেল খুলুন এবং ‘একসাথে দেখুন’ নির্বাচন করুন।';

  @override
  String get watchPartyWaitingForHost =>
      'হোস্টের কোনো কিছু বেছে নেওয়ার অপেক্ষায়।';

  @override
  String get watchPartyShareCode =>
      'অন্যরা তাদের ওয়াচ পার্টি স্ক্রিন থেকে এই কোড দিয়ে যোগ দিতে পারবেন।';

  @override
  String get watchPartyReconnecting => 'পুনরায় সংযোগ করা হচ্ছে..।';

  @override
  String get watchPartyOffline => 'অফলাইন';

  @override
  String get watchPartyStartForEveryone => 'সবার জন্য শুরু করুন';

  @override
  String watchPartyResumeAt(String time) {
    return '$time থেকে চালিয়ে যান';
  }

  @override
  String get watchPartyStartFromBeginning => 'শুরু থেকে চালান';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name যেখানে থেমেছিলেন, যা এখানে সবার মধ্যে সবচেয়ে শুরুর অবস্থান।';
  }

  @override
  String get watchPartyResumeEarliest => 'এখানে সবাই অন্তত যে পর্যন্ত দেখেছেন।';

  @override
  String get watchPartyResumeYours =>
      'আপনি যেখানে থামিয়েছিলেন। সবাই সেখান থেকেই শুরু করবেন।';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countজন এখনো এটি শুরু করেননি।',
      one: '$countজন এখনো এটি শুরু করেননি।',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'লবিতে ফিরে যান';

  @override
  String get watchPartyGuestsCanPause => 'অতিথিরা চালাতে ও বিরতি দিতে পারবেন';

  @override
  String get watchPartyEnd => 'সবার জন্য শেষ করুন';

  @override
  String get watchPartyEnded => 'ওয়াচ পার্টি শেষ হয়েছে।';

  @override
  String get watchPartyStaged => 'ওয়াচ পার্টির জন্য বেছে নেওয়া হয়েছে';

  @override
  String watchPartyUpNext(String title) {
    return 'পরবর্তীতে: $title';
  }

  @override
  String get watchParties => 'SyncPlay সক্ষম';

  @override
  String get watchPartyStartWith => 'পার্টি শুরু করার মাধ্যম';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'চ্যাট, রিঅ্যাকশন ও ভোটিং। এটি Moonbase-এ চলে।';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin-এর নিজস্ব ফিচার। অন্য Jellyfin অ্যাপ ব্যবহারকারী বন্ধুরাও যোগ দিতে পারবেন।';

  @override
  String get watchPartyServiceNote =>
      'আপনি দুই ধরনের রুমেই যোগ দিতে পারবেন। এটি শুধু আপনি কোন ধরনের রুম শুরু করবেন তা নির্ধারণ করে।';

  @override
  String get watchPartyDuringParty => 'পার্টি চলাকালীন';

  @override
  String get watchPartyChatOverlay => 'ভিডিওর ওপর চ্যাট দেখান';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'নতুন মেসেজ কয়েক সেকেন্ড দেখানো হয়';

  @override
  String get watchPartyAlerts => 'পার্টি অ্যালার্ট';

  @override
  String get watchPartyAlertsSubtitle =>
      'এই সার্ভারে কেউ পার্টি শুরু করলে আমাকে জানান';

  @override
  String get watchPartyJoinWithCode => 'কোড দিয়ে যোগ দিন';

  @override
  String get watchPartyOnThisServer => 'এই সার্ভারে';

  @override
  String watchPartyCountOnServer(int count) {
    return 'এই সার্ভারে $countটি';
  }

  @override
  String get watchPartyRoomsHint =>
      'যোগ দিতে আইটেমটি দেখার অনুমতি থাকতে হবে। শেষ সদস্য চলে গেলে রুমটি বন্ধ হয়ে যায়।';

  @override
  String get watchPartyRoomsEmpty =>
      'আপনি দেখতে পারবেন এমন পার্টিগুলো এখানে দেখাবে। কারও কাছ থেকে কোড পেয়েছেন? \'কোড দিয়ে যোগ দিন\' বেছে নিন।';

  @override
  String get watchPartyPasteHint =>
      'এখানে আমন্ত্রণ লিংক পেস্ট করলেও কাজ হবে। ফোনে এই লিংকে চাপলে Moonfin সরাসরি পার্টিতে খুলে যাবে।';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countজন দেখছেন',
      one: '$countজন দেখছেন',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name-এর পার্টি';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'সবার নিয়ন্ত্রণ';

  @override
  String get watchPartyVotingNow => 'কী দেখা হবে তা নিয়ে ভোটিং চলছে';

  @override
  String get watchPartyNeedsMoonbase =>
      'ওয়াচ পার্টির জন্য এই সার্ভারে Moonbase প্রয়োজন';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'যিনি সার্ভার পরিচালনা করেন, তাঁকে Moonbase প্লাগইন ইনস্টল করতে বলুন। Jellyfin-এ এটি ছাড়াই SyncPlay কাজ করবে।';

  @override
  String get watchPartyWrongPin => 'PIN-টি কাজ করেনি। আবার চেষ্টা করুন।';

  @override
  String get watchPartyTooManyTries =>
      'অনেকবার চেষ্টা করা হয়েছে। এক মিনিট অপেক্ষা করুন।';

  @override
  String get watchPartyFull => 'এই পার্টিতে আর জায়গা নেই।';

  @override
  String get watchPartyNoSuchCode => 'এই কোডের কোনো রুম নেই।';

  @override
  String get watchPartyNoAccess => 'তারা যা দেখছেন, তা দেখার অনুমতি আপনার নেই।';

  @override
  String get watchPartyRemoved => 'হোস্ট আপনাকে পার্টি থেকে সরিয়ে দিয়েছেন।';

  @override
  String get watchPartyYours => 'আপনার ওয়াচ পার্টি';

  @override
  String get watchPartyInviteHint =>
      'যেকোনো চ্যাটে এটি পেস্ট করুন। এটি এই সার্ভারে একটি পেজ খুলবে, যেখানে \"Moonfin-এ খুলুন\" বোতাম থাকবে।';

  @override
  String get watchPartySendInvite => 'আমন্ত্রণ পাঠান';

  @override
  String get watchPartyScanInvite =>
      'আমন্ত্রণ লিঙ্ক পেতে আপনার ফোন দিয়ে স্ক্যান করুন, তারপর সেখান থেকে পাঠিয়ে দিন। অথবা শুধু কোডটি শেয়ার করুন।';

  @override
  String get watchPartyStartsTogether =>
      '\'চালান\' সবার প্লেয়ারের জন্য সর্বোচ্চ 10 সেকেন্ড অপেক্ষা করে, তারপর 3, 2, 1 গুনে শুরু হয়।';

  @override
  String get watchPartyStatusInSync => 'সিঙ্কে আছে';

  @override
  String get watchPartyStatusCatchingUp => 'সিঙ্ক হচ্ছে';

  @override
  String get watchPartyStatusBuffering => 'বাফারিং';

  @override
  String get watchPartyStatusNotWatching => 'দেখছেন না';

  @override
  String get watchPartyStatusReady => 'প্রস্তুত';

  @override
  String get watchPartyStatusJoining => 'যোগ দিচ্ছে';

  @override
  String get watchPartyHost => 'হোস্ট';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name-এর প্লেয়ারের অপেক্ষায়';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্লেয়ারের জন্য অপেক্ষা করা হচ্ছে',
      one: '$countটি প্লেয়ারের জন্য অপেক্ষা করা হচ্ছে',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'তবুও $seconds সেকেন্ডে শুরু হচ্ছে';
  }

  @override
  String get watchPartyStartingTogether => 'একসাথে শুরু হচ্ছে';

  @override
  String watchPartyToastPaused(String name) {
    return '$name বিরতি দিয়েছেন';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name আবার চালু করেছেন';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name সরাসরি $time-এ গেছেন';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name যোগ দিয়েছেন';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name বেরিয়ে গেছেন';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name পরিবর্তে $title চালু করেছেন';
  }

  @override
  String get watchPartyToastYouAreHost => 'আপনি এখন হোস্ট';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name এখন হোস্ট';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'এখন সবাই প্লেব্যাক নিয়ন্ত্রণ করতে পারবে';

  @override
  String get watchPartyToastHostControls =>
      'এখন কেবল হোস্টই প্লেব্যাক নিয়ন্ত্রণ করবেন';

  @override
  String get watchPartyOnlyHostControls =>
      'কেবল হোস্টই প্লেব্যাক নিয়ন্ত্রণ করতে পারবেন।';

  @override
  String get watchPartyToastReconnecting => 'পার্টিতে আবার সংযোগ করা হচ্ছে..।';

  @override
  String get watchPartyToastReconnected => 'পার্টিতে ফিরে এসেছেন';

  @override
  String watchPartyToastEnded(String name) {
    return '$name পার্টি শেষ করেছেন';
  }

  @override
  String get watchPartyChat => 'চ্যাট';

  @override
  String get watchPartySendToParty => 'পার্টিতে পাঠান';

  @override
  String get watchPartyBackToClose => 'বন্ধ করতে Back চাপুন';

  @override
  String get watchPartyType => 'টাইপ';

  @override
  String get watchPartyReplyHaha => 'হাহা';

  @override
  String get watchPartyReplyNoWay => 'হতেই পারে না';

  @override
  String get watchPartyReplyPausePlease => 'একটু বিরতি দিন';

  @override
  String get watchPartyReplyBrb => 'এখনই আসছি';

  @override
  String get watchPartyReplyAgain => 'আবার!';

  @override
  String get watchPartyReactionLove => 'ভালোবাসা';

  @override
  String get watchPartyReactionHaha => 'হাহা';

  @override
  String get watchPartyReactionWow => 'বাহ';

  @override
  String get watchPartyReactionSad => 'মন খারাপ';

  @override
  String get watchPartyReactionFire => 'আগুন';

  @override
  String get watchPartyReactionPopcorn => 'পপকর্ন';

  @override
  String get watchPartyMakeHost => 'হোস্ট করুন';

  @override
  String get watchPartyEveryoneControls =>
      'সবাই প্লেব্যাক নিয়ন্ত্রণ করতে পারবে';

  @override
  String get watchPartyEveryoneControlsHint =>
      'সবাই চালাতে, বিরতি দিতে ও এড়িয়ে যেতে পারবেন';

  @override
  String get watchPartyRoomPin => 'রুমের PIN';

  @override
  String get watchPartyRoomPinHint => 'কেউ যোগ দেওয়ার আগে PIN চাওয়া হবে';

  @override
  String get watchPartyPinDigits => '4 থেকে 8 ডিজিট';

  @override
  String get watchPartyLeave => 'বেরিয়ে যান';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'ছেড়ে যান · $name হোস্ট হবেন';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name একটি ওয়াচ পার্টি শুরু করেছেন';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $countজন লবিতে আছেন',
      one: '$title · $countজন লবিতে আছেন',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'হোমের ওয়াচ পার্টিতে এটি সবার প্রথমে রয়েছে';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'এই আমন্ত্রণটি $address সার্ভারের, যা আপনি এখনো যোগ করেননি। যোগ দিতে এটি যুক্ত করুন এবং সাইন ইন করুন।';
  }

  @override
  String get disk => 'ডিস্ক';

  @override
  String get openInBrowser => 'ব্রাউজারে খুলুন';

  @override
  String get achievementBadges => 'অ্যাচিভমেন্ট ব্যাজ';

  @override
  String get achievementBadgesSubtitle =>
      'আপনি যা দেখেন তা থেকে অর্জিত ব্যাজ, অবস্থান ও কোয়েস্ট';

  @override
  String get achievementsBadges => 'ব্যাজ';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$totalটি ব্যাজের মধ্যে $unlockedটি';
  }

  @override
  String get achievementsUnlockToasts => 'আনলক নোটিফিকেশন';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'কোনো ব্যাজ আনলক করলে নোটিফিকেশন দেখান';

  @override
  String get achievementsUnlockedNotification => 'অর্জন আনলক হয়েছে';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অর্জন আনলক হয়েছে',
      one: '$countটি অর্জন আনলক হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count আরও';
  }

  @override
  String get achievementsQuests => 'কোয়েস্ট';

  @override
  String achievementsQuestCount(int count) {
    return '$countটি সম্পন্ন';
  }

  @override
  String get achievementsLeaderboard => 'লিডারবোর্ড';

  @override
  String get achievementsLeaderboardSubtitle =>
      'এই সার্ভারের অন্যান্য ব্যবহারকারীর সাথে আপনার তুলনা';

  @override
  String get achievementsRecap => 'রিক্যাপ';

  @override
  String get achievementsRecapSubtitle => 'সম্প্রতি আপনি যা দেখেছেন';

  @override
  String get achievementsLibraryCompletion => 'লাইব্রেরি সমাপ্তি';

  @override
  String achievementsLibraryCount(int count) {
    return '$count লাইব্রেরি';
  }

  @override
  String achievementsScore(int score) {
    return '$score পয়েন্ট';
  }

  @override
  String get achievementsScoreLabel => 'স্কোর';

  @override
  String get achievementsTopRank => 'সর্বোচ্চ অবস্থানে পৌঁছেছেন';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier অর্জন করতে আর $points পয়েন্ট বাকি';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days দিনের স্ট্রিক';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'সেরা: $days দিন';
  }

  @override
  String get achievementsShowcase => 'শোকেস';

  @override
  String get achievementsUnlocked => 'আনলক করা';

  @override
  String get achievementsLocked => 'লক করা';

  @override
  String get achievementsNothingHere => 'এখানে এখনো কিছু নেই।';

  @override
  String get achievementsHiddenBadge => 'গোপন অর্জন';

  @override
  String achievementsUnlockedOn(String date) {
    return 'আনলক হয়েছে: $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points পয়েন্ট';
  }

  @override
  String get achievementsDailyQuests => 'দৈনিক';

  @override
  String get achievementsWeeklyQuests => 'সাপ্তাহিক';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'দৈনিক কোয়েস্ট বদলে নিন';

  @override
  String get achievementsRerollWeekly => 'সাপ্তাহিক কোয়েস্ট বদলে নিন';

  @override
  String get achievementsRerollOffer => 'এই সেটটি অন্য একটি দিয়ে বদলে নিন';

  @override
  String get achievementsRerollSpentDaily =>
      'আজ ব্যবহৃত হয়েছে, মধ্যরাত UTC-তে আবার পাওয়া যাবে';

  @override
  String get achievementsRerollSpentWeekly =>
      'এই সপ্তাহে ব্যবহৃত হয়েছে, সোমবার UTC-তে আবার পাওয়া যাবে';

  @override
  String get achievementsRerollConfirm => 'এই কোয়েস্টগুলো বদলে নেবেন?';

  @override
  String get achievementsRerollConfirmBody =>
      'আপনি প্রতিদিন একটি ও প্রতি সপ্তাহে একটি রিরোল পান, আর এটি ব্যবহার করলে তা খরচ হয়ে যাবে।';

  @override
  String get achievementsRerollFailed => 'ওই কোয়েস্টগুলো রিরোল করা যায়নি।';

  @override
  String get achievementsSuggested => 'দেখার জন্য প্রস্তাবিত আইটেম';

  @override
  String get achievementsNoSuggestions =>
      'এই ব্যাজের জন্য সুপারিশ করার মতো কিছু নেই।';

  @override
  String get achievementsProgressLabel => 'অগ্রগতি';

  @override
  String get achievementsLoadout => 'লোডআউট';

  @override
  String get achievementsLoadoutSubtitle =>
      'খরচ করার মতো স্কোর এবং আপনার কাছে থাকা বুস্টগুলো';

  @override
  String get achievementsAppearance => 'চেহারা';

  @override
  String get achievementsAppearanceSubtitle =>
      'আপনার প্রোফাইলের অ্যাভাটার ও উপাধি';

  @override
  String get achievementsAvatars => 'অ্যাভাটার';

  @override
  String get achievementsTitles => 'শিরোনাম';

  @override
  String get achievementsEquipped => 'সজ্জিত';

  @override
  String get achievementsOwned => 'সংগৃহীত';

  @override
  String achievementsEarnedAt(int score) {
    return '$score সর্বমোট স্কোরে অর্জিত';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'এই সার্ভারে ব্যবহারের জন্য কোনো অ্যাভাটার বা উপাধি নেই।';

  @override
  String get achievementsAppearanceFailed =>
      'প্রোফাইলের রূপ পরিবর্তন করা যায়নি।';

  @override
  String get achievementsPowerUps => 'পাওয়ার-আপ';

  @override
  String get achievementsStats => 'পরিসংখ্যান';

  @override
  String get achievementsStatsSubtitle => 'আপনার রেকর্ড এবং সার্ভারের অবস্থা';

  @override
  String get achievementsStatsWatched => 'দেখা হয়েছে';

  @override
  String get achievementsStatsBests => 'সেরা রেকর্ড';

  @override
  String get achievementsStatsHabits => 'অভ্যাস';

  @override
  String get achievementsStatsVariety => 'বৈচিত্র্য';

  @override
  String get achievementsStatsServer => 'এই সার্ভার';

  @override
  String get achievementsStatsClock => 'আপনি কখন দেখেন';

  @override
  String get achievementsStatItems => 'দেখা আইটেম';

  @override
  String get achievementsStatMovies => 'দেখা মুভি';

  @override
  String get achievementsStatSeries => 'সম্পন্ন সিরিজ';

  @override
  String get achievementsStatHours => 'দেখার ঘণ্টা';

  @override
  String get achievementsStatDays => 'দেখার দিন';

  @override
  String get achievementsStatRewatches => 'পুনরায় দেখা';

  @override
  String get achievementsStatBestWatchStreak => 'দেখার সেরা স্ট্রিক';

  @override
  String get achievementsStatBestLoginStreak => 'সেরা লগইন স্ট্রিক';

  @override
  String get achievementsStatMostEpisodes => 'এক দিনে সর্বোচ্চ পর্ব';

  @override
  String get achievementsStatMostMovies => 'এক দিনে সর্বোচ্চ মুভি';

  @override
  String get achievementsStatLongestItem => 'সবচেয়ে দীর্ঘ একক আইটেম';

  @override
  String get achievementsStatBestCombo => 'সেরা কম্বো';

  @override
  String get achievementsStatLateNight => 'গভীর রাতের সেশন';

  @override
  String get achievementsStatEarlyMorning => 'ভোরের সেশন';

  @override
  String get achievementsStatWeekend => 'সপ্তাহান্তের সেশন';

  @override
  String get achievementsStatDaysSignedIn => 'সাইন ইন করা দিন';

  @override
  String get achievementsStatLibraries => 'ভিজিট করা লাইব্রেরি';

  @override
  String get achievementsStatGenres => 'দেখা জনরা';

  @override
  String get achievementsStatDecades => 'দেখা দশক';

  @override
  String get achievementsStatCountries => 'দেখা দেশ';

  @override
  String get achievementsStatLanguages => 'দেখা ভাষা';

  @override
  String get achievementsStatUsers => 'ব্যবহারকারীদের';

  @override
  String get achievementsStatBadgesUnlocked => 'আনলক করা ব্যাজ';

  @override
  String get achievementsStatScoreEarned => 'অর্জিত স্কোর';

  @override
  String get achievementsStatCommonBadge => 'সবচেয়ে সাধারণ ব্যাজ';

  @override
  String get achievementsActivity => 'কার্যকলাপ';

  @override
  String get achievementsActivitySubtitle => 'সম্প্রতি সার্ভারে যা আনলক হয়েছে';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user $badge আনলক করেছেন';
  }

  @override
  String get achievementsShop => 'শপ';

  @override
  String get achievementsShopSubtitle => 'আরও বুস্ট পেতে স্কোর খরচ করুন';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'এই মুহূর্তে বিক্রির জন্য কিছু নেই।';

  @override
  String get achievementsBuyConfirm => 'এটি কিনবেন?';

  @override
  String get achievementsBuyConfirmBody =>
      'এটি সরাসরি আপনার স্কোর ব্যাংক থেকে কাটা হবে।';

  @override
  String get achievementsBuyFailed => 'এটি কেনা যায়নি।';

  @override
  String get achievementsScoreBank => 'স্কোর ব্যাংক';

  @override
  String get achievementsBoost => 'XP বুস্ট';

  @override
  String get achievementsBoostBody =>
      'এক ঘণ্টার জন্য স্কোর দ্বিগুণ করে। আবার ব্যবহার করলে সময় নতুন করে শুরু হয়।';

  @override
  String get achievementsDoubleCredit => 'ডাবল ক্রেডিট';

  @override
  String get achievementsDoubleCreditBody =>
      'পরবর্তীতে আপনি যা শেষ করবেন, ব্যাজের ক্ষেত্রে তা দ্বিগুণ গণনা করা হবে।';

  @override
  String get achievementsStreakFreeze => 'স্ট্রিক ফ্রিজ';

  @override
  String get achievementsStreakFreezeBody =>
      'বাদ পড়া একটি দিন পূরণ করে। একসাথে কেবল একটিই জমা রাখা যায়।';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আছে',
      one: '$countটি আছে',
      zero: 'কোনোটি নেই',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'এখন চলছে';

  @override
  String get achievementsUsePowerUp => 'এই পাওয়ার-আপ ব্যবহার করবেন?';

  @override
  String get achievementsUsePowerUpBody =>
      'নিশ্চিত করার সাথে সাথেই এটি খরচ হয়ে যাবে।';

  @override
  String get achievementsPowerUpFailed => 'পাওয়ার-আপটি ব্যবহার করা যায়নি।';

  @override
  String get achievementsHours => 'ঘণ্টা';

  @override
  String get achievementsStreak => 'স্ট্রিক';

  @override
  String get achievementsPeriodWeek => 'সপ্তাহ';

  @override
  String get achievementsPeriodMonth => 'মাস';

  @override
  String get achievementsPeriodYear => 'বছর';

  @override
  String achievementsDaysWatched(int count) {
    return '$count দিন দেখা হয়েছে';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$countটি ব্যাজ অর্জিত হয়েছে';
  }

  @override
  String get achievementsTopDirectors => 'শীর্ষ পরিচালক';

  @override
  String get achievementsTopActors => 'শীর্ষ অভিনয়শিল্পী';

  @override
  String get achievementsLoadFailed => 'আপনার অর্জনগুলো লোড করা যায়নি।';

  @override
  String get friends => 'বন্ধুরা';

  @override
  String get friendsSubtitle =>
      'কে অনলাইনে আছেন দেখুন এবং এই সার্ভারের অন্যদের সাথে চ্যাট করুন';

  @override
  String get friendsShowButton => 'বন্ধু বোতাম দেখান';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges প্লাগইনের বন্ধু ও চ্যাট';

  @override
  String get friendsMessages => 'বার্তা';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অপঠিত বার্তা',
      one: '$countটি অপঠিত বার্তা',
      zero: 'কোনো অপঠিত বার্তা নেই',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'বন্ধুত্বের অনুরোধ';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আপনার অপেক্ষায়',
      one: '$countটি আপনার অপেক্ষায়',
      zero: 'কোনোটি অপেক্ষায় নেই',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'বন্ধু যোগ করুন';

  @override
  String get friendsAddSubtitle => 'এই সার্ভারে মানুষ খুঁজুন';

  @override
  String get friendsPrivacy => 'গোপনীয়তা';

  @override
  String get friendsPrivacySubtitle => 'আপনার বন্ধুরা যা দেখতে পাবেন';

  @override
  String get friendsOnline => 'অনলাইন';

  @override
  String get friendsOffline => 'অফলাইন';

  @override
  String get friendsNone =>
      'এখনো কোনো বন্ধু নেই। এখানে দেখতে এই সার্ভারের ব্যবহারকারীদের যোগ করুন।';

  @override
  String friendsWatching(String title) {
    return '$title দেখছেন';
  }

  @override
  String friendsLastWatched(String title) {
    return 'সর্বশেষ দেখেছে $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'সর্বশেষ দেখা গেছে $time';
  }

  @override
  String get friendsLoadFailed =>
      'এটি লোড করা যায়নি। আপনার সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get friendsActionFailed => 'কাজটি হয়নি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get friendsIncoming => 'আপনার অপেক্ষায়';

  @override
  String get friendsOutgoing => 'আপনার পাঠানো';

  @override
  String get friendsNoRequests => 'কোনো ফ্রেন্ড রিকোয়েস্ট নেই।';

  @override
  String get friendsAccept => 'গ্রহণ করুন';

  @override
  String get friendsDecline => 'প্রত্যাখ্যান';

  @override
  String get friendsCancelRequest => 'অনুরোধ বাতিল করুন';

  @override
  String friendsRequestFrom(String name) {
    return '$name বন্ধু হতে চান';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name-কে পাঠানো অনুরোধটি ফিরিয়ে নেবেন?';
  }

  @override
  String get friendsSearchHint => 'মানুষ অনুসন্ধান করুন';

  @override
  String get friendsNoMatches => 'এই নামে কাউকে পাওয়া যায়নি।';

  @override
  String friendsRequestSent(String name) {
    return '$name-কে অনুরোধ পাঠানো হয়েছে';
  }

  @override
  String get friendsSendRequest => 'বন্ধু হিসেবে যোগ করুন';

  @override
  String get friendsSendMessage => 'বার্তা পাঠান';

  @override
  String friendsOpenItem(String title) {
    return '$title খুলুন';
  }

  @override
  String get friendsRemove => 'বন্ধু তালিকা থেকে সরিয়ে দিন';

  @override
  String friendsRemoveBody(String name) {
    return '$name-কে বন্ধু তালিকা থেকে সরিয়ে দেবেন? পরে আবার যোগ করতে পারবেন।';
  }

  @override
  String get friendsBlock => 'ব্লক করুন';

  @override
  String get friendsUnblock => 'আনব্লক করুন';

  @override
  String friendsBlockBody(String name) {
    return '$name-কে ব্লক করবেন? আপনারা কেউই একে অপরকে সরাসরি মেসেজ পাঠাতে পারবেন না। আপনাদের যৌথ গ্রুপ চ্যাটগুলো খোলা থাকবে।';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name-কে আনব্লক করবেন?';
  }

  @override
  String get friendsBlocked => 'ব্লক করা ব্যবহারকারী';

  @override
  String friendsProfileHidden(String name) {
    return '$name নিজের প্রোফাইল ব্যক্তিগত রেখেছেন।';
  }

  @override
  String get friendsAppearOffline => 'অফলাইন হিসেবে দেখান';

  @override
  String get friendsAppearOfflineSubtitle =>
      'বন্ধুরা আপনাকে সবসময় অফলাইন দেখবে';

  @override
  String get friendsHideNowPlaying => 'আমি কী দেখছি তা লুকান';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'বন্ধুরা আপনাকে অনলাইন দেখবে, তবে কী চলছে তা দেখতে পাবে না';

  @override
  String get friendsHideLastWatched => 'আমার সর্বশেষ দেখা আইটেম লুকান';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'আপনি অফলাইনে থাকলে সর্বশেষ কী দেখেছেন বন্ধুরা তা দেখতে পাবে না';

  @override
  String get friendsMessageNotifications => 'মেসেজ নোটিফিকেশন';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'কোনো বন্ধু বার্তা পাঠালে ব্যানার দেখান';

  @override
  String get friendsMuteDuringPlayback => 'প্লেব্যাক চলাকালীন মিউট রাখুন';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'ভিডিও বা গেম চলার সময় কোনো মেসেজ ব্যানার দেখাবে না';

  @override
  String get friendsSaveFailed => 'আপনার সেটিংস সংরক্ষণ করা যায়নি।';

  @override
  String get chatNew => 'নতুন মেসেজ';

  @override
  String get chatNewSubtitle => 'একজন বন্ধুর সাথে চ্যাট শুরু করুন';

  @override
  String get chatNewGroup => 'নতুন গ্রুপ';

  @override
  String get chatNewGroupSubtitle => 'একসাথে একাধিক বন্ধুর সাথে চ্যাট করুন';

  @override
  String get chatNone => 'এখনো কোনো মেসেজ নেই।';

  @override
  String get chatYou => 'আপনি';

  @override
  String chatYouSaid(String text) {
    return 'আপনি: $text';
  }

  @override
  String get chatPhoto => 'ছবি';

  @override
  String get chatEmoji => 'ইমোজি';

  @override
  String get chatEmojiSearch => 'ইমোজি অনুসন্ধান';

  @override
  String get chatNoRecentEmoji => 'সাম্প্রতিক কোনো ইমোজি নেই';

  @override
  String get chatViewPhoto => 'ছবি দেখুন';

  @override
  String get chatHint => 'বার্তা লিখুন';

  @override
  String get chatAttach => 'ছবি পাঠান';

  @override
  String get chatEdited => 'সম্পাদিত';

  @override
  String get chatSeen => 'দেখেছেন';

  @override
  String get chatSent => 'পাঠানো হয়েছে';

  @override
  String get chatEditing => 'বার্তা সম্পাদনা করা হচ্ছে';

  @override
  String get chatMessageOptions => 'মেসেজ অপশন';

  @override
  String get chatDeleteBody => 'সবার জন্য এই বার্তাটি মুছে ফেলবেন?';

  @override
  String get chatClear => 'কথোপকথন মুছে ফেলুন';

  @override
  String get chatClearBody =>
      'এই চ্যাটে থাকা সবার জন্য প্রতিটি বার্তা মুছে ফেলবেন?';

  @override
  String get chatGroupInfo => 'গ্রুপের তথ্য';

  @override
  String get chatGroupName => 'গ্রুপের নাম';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countজন সদস্য',
      one: '$countজন সদস্য',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'মালিক';

  @override
  String get chatAdmin => 'অ্যাডমিন';

  @override
  String get chatMakeAdmin => 'অ্যাডমিন করুন';

  @override
  String get chatRemoveAdmin => 'অ্যাডমিন পদ সরিয়ে দিন';

  @override
  String get chatRemoveMember => 'গ্রুপ থেকে সরিয়ে দিন';

  @override
  String get chatAddMember => 'সদস্য যোগ করুন';

  @override
  String get chatNobodyToAdd => 'যোগ করার মতো আর কেউ নেই।';

  @override
  String get chatLeave => 'গ্রুপ ত্যাগ করুন';

  @override
  String get chatLeaveBody =>
      'এই গ্রুপ থেকে বেরিয়ে যাবেন? আবার যোগ দিতে হলে কাউকে আপনাকে পুনরায় যুক্ত করতে হবে।';

  @override
  String get chatCreate => 'গ্রুপ তৈরি করুন';

  @override
  String get chatPickMembers => 'অন্তত দুইজন বন্ধু বেছে নিন';

  @override
  String chatNewMessageFrom(String name) {
    return '$name-এর নতুন মেসেজ';
  }

  @override
  String get chatImageTooLarge => 'ছবিটির আকার 8 MB-এর বেশি।';

  @override
  String get chatImageUnsupported =>
      'শুধু PNG, JPEG, GIF এবং WebP ছবি পাঠানো যাবে।';

  @override
  String get embeddedBrowserNotAvailable =>
      'এমবেডেড ব্রাউজার এই প্ল্যাটফর্মে উপলব্ধ নয়।';

  @override
  String get adminRestartServerConfirmation =>
      'আপনি কি সার্ভারটি পুনরায় চালু করার বিষয়ে নিশ্চিত?';

  @override
  String get adminShutdownServerConfirmation =>
      'আপনি কি নিশ্চিত যে আপনি সার্ভার বন্ধ করতে চান? আপনাকে ম্যানুয়ালি এটি পুনরায় চালু করতে হবে।';

  @override
  String get internal => 'অভ্যন্তরীণ';

  @override
  String get idle => 'নিষ্ক্রিয়';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'কোনো ব্যবহারকারী পাওয়া যায়নি';

  @override
  String get adminNoUsersMatchSearch =>
      'কোনো ব্যবহারকারী আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminNoDevicesFound => 'কোনো ডিভাইস পাওয়া যায়নি';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'বর্তমান ফিল্টারগুলির সাথে কোনো ডিভাইস মেলে না৷';

  @override
  String get remoteAccess => 'দূরবর্তী অ্যাক্সেস';

  @override
  String get localOnly => 'শুধুমাত্র স্থানীয়';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'মিডিয়া বিশ্লেষণ লোড করতে ব্যর্থ হয়েছে';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'সমস্ত মিডিয়া লাইব্রেরি জুড়ে সম্মিলিত বিশ্লেষণ।';

  @override
  String get analyticsTopArtists => 'শীর্ষ শিল্পী';

  @override
  String get analyticsTopAuthors => 'শীর্ষ লেখক';

  @override
  String get analyticsTopContributors => 'শীর্ষ অবদানকারী';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লাইব্রেরি',
      one: '১টি লাইব্রেরি',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'এই নির্বাচনের জন্য কোনো সূচিবদ্ধ মিডিয়া মোট এখনও উপলব্ধ নেই।';

  @override
  String get analyticsLibraryDetails => 'লাইব্রেরির বিবরণ';

  @override
  String get analyticsLibraryBreakdown => 'লাইব্রেরি ব্রেকডাউন';

  @override
  String get analyticsNoLibrariesAvailable => 'কোন লাইব্রেরি পাওয়া যায় না.';

  @override
  String get analyticsLibraryShare => 'লাইব্রেরি অনুযায়ী আইটেমের অংশ';

  @override
  String get analyticsTopRating => 'সবচেয়ে প্রচলিত রেটিং';

  @override
  String get analyticsTypicalRuntime => 'সাধারণ সময়কাল';

  @override
  String analyticsShareOfItems(String percent) {
    return 'মোট আইটেমের $percent%';
  }

  @override
  String get adminServerAdministrationTitle => 'সার্ভার প্রশাসন';

  @override
  String get adminServerPathData => 'ডেটা';

  @override
  String get adminServerPathImageCache => 'ইমেজ ক্যাশে';

  @override
  String get adminServerPathCache => 'ক্যাশে';

  @override
  String get adminServerPathLogs => 'লগ';

  @override
  String get adminServerPathMetadata => 'মেটাডেটা';

  @override
  String get adminServerPathTranscode => 'ট্রান্সকোড';

  @override
  String get adminServerPathWeb => 'ওয়েব';

  @override
  String get adminNoServerPathsReturned =>
      'কোন সার্ভার পাথ এই সার্ভার দ্বারা ফেরত.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ব্যবহার করা হয়েছে';
  }

  @override
  String get userActivity => 'ব্যবহারকারী কার্যকলাপ';

  @override
  String get systemEvents => 'সিস্টেম ইভেন্ট';

  @override
  String get needsAttention => 'মনোযোগ প্রয়োজন';

  @override
  String get homeVideos => 'হোম ভিডিও';

  @override
  String get mixedContent => 'মিশ্র বিষয়বস্তু';

  @override
  String get homeVideosAndPhotos => 'হোম ভিডিও এবং ফটো';

  @override
  String get mixedMoviesAndShows => 'মিশ্র চলচ্চিত্র ও শো';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'কোন রেকর্ডিং পাওয়া যায়নি';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'ভিতরে কোন ইমেজ পেজ পাওয়া যায়নি।$extension আর্কাইভ।';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'এমবেডেড রেন্ডারার ব্যর্থ হয়েছে ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB রেন্ডারার ব্যর্থ হয়েছে ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'পাঠকের জন্য অনুপস্থিত স্থানীয় ফাইল: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status $uri থেকে বই ডেটা খোলার সময়';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'কোন পঠনযোগ্য বই শেষ পয়েন্ট উপলব্ধ';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'অসমর্থিত কমিক সংরক্ষণাগার বিন্যাস: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'এই প্ল্যাটফর্মে CBR নিষ্কাশন প্লাগইন উপলব্ধ নেই।';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr সংরক্ষণাগার বের করতে ব্যর্থ হয়েছে৷';

  @override
  String get cb7ExtractionUnavailable =>
      'এই প্ল্যাটফর্মে CB7 নিষ্কাশন উপলব্ধ নয়।';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'এই প্ল্যাটফর্মে CB7 নিষ্কাশন প্লাগইন উপলব্ধ নয়।';

  @override
  String get autoHdrSwitching => 'অটো এইচডিআর সুইচিং';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR ভিডিও প্লেব্যাকের জন্য স্বয়ংক্রিয়ভাবে HDR সক্ষম করুন এবং প্রস্থান করার সময় প্রদর্শন মোড পুনরুদ্ধার করুন।';

  @override
  String get whenFullscreen => 'যখন ফুলস্ক্রিন';

  @override
  String get changeArtwork => 'আর্টওয়ার্ক পরিবর্তন করুন';

  @override
  String get missing => 'অনুপস্থিত';

  @override
  String get clearAllArtworkButton => 'সব আর্টওয়ার্ক মুছবেন?';

  @override
  String get clearAllArtworkWarning =>
      'আপনি কি ডাউনলোড করা সব আর্টওয়ার্ক মুছে ফেলতে চান?';

  @override
  String get confirmClear => 'মোছার নিশ্চিতকরণ';

  @override
  String confirmClearMessage(String itemType) {
    return 'আপনি কি এই $itemType মুছে ফেলতে চান?';
  }

  @override
  String get uploadButton => 'আপলোড করবেন?';

  @override
  String get resolutionLabel => 'রেজোলিউশন: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'শুধু ইন্টারফেসের ভাষার আর্টওয়ার্ক দেখান';

  @override
  String get confirmClearAll => 'সব মোছার নিশ্চিতকরণ';

  @override
  String get imageUploadSuccess => 'ছবি সফলভাবে আপলোড হয়েছে!';

  @override
  String imageUploadFailed(String error) {
    return 'ছবি আপলোড করা যায়নি: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'ছবি সেট করা যায়নি: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'ছবি মুছে ফেলা যায়নি: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'সব আর্টওয়ার্ক মোছা যায়নি: $error';
  }

  @override
  String get yes => 'হ্যাঁ';

  @override
  String get posterCategory => 'পোস্টার';

  @override
  String get backdropsCategory => 'ব্যাকড্রপ';

  @override
  String get bannerCategory => 'ব্যানার';

  @override
  String get logoCategory => 'লোগো';

  @override
  String get thumbnailCategory => 'থাম্বনেইল';

  @override
  String get artCategory => 'আর্ট';

  @override
  String get discArtCategory => 'ডিস্ক আর্ট';

  @override
  String get screenshotCategory => 'স্ক্রিনশট';

  @override
  String get boxCoverCategory => 'বক্স কভার';

  @override
  String get boxRearCoverCategory => 'বক্সের পেছনের কভার';

  @override
  String get menuArtCategory => 'মেনু আর্ট';

  @override
  String get confirmItemPoster => 'পোস্টার';

  @override
  String get confirmItemBackdrop => 'ব্যাকড্রপ';

  @override
  String get confirmItemBanner => 'ব্যানার';

  @override
  String get confirmItemLogo => 'লোগো';

  @override
  String get confirmItemThumbnail => 'থাম্বনেইল';

  @override
  String get confirmItemArt => 'আর্ট';

  @override
  String get confirmItemDiscArt => 'ডিস্ক আর্ট';

  @override
  String get confirmItemScreenshot => 'স্ক্রিনশট';

  @override
  String get confirmItemBoxCover => 'বক্স কভার';

  @override
  String get confirmItemBoxRearCover => 'বক্সের পেছনের কভার';

  @override
  String get confirmItemMenuArt => 'মেনু আর্ট';

  @override
  String get resolutionAll => 'সব';

  @override
  String get resolutionHigh => 'উচ্চ (1080p+)';

  @override
  String get resolutionMedium => 'মাঝারি (720p)';

  @override
  String get resolutionLow => 'নিম্ন (<720p)';

  @override
  String get sources => 'উৎস';

  @override
  String get audiobookChapters => 'অধ্যায়';

  @override
  String get audiobookBookmarks => 'বুকমার্ক';

  @override
  String get audiobookNotes => 'নোট';

  @override
  String get audiobookQueue => 'কিউ';

  @override
  String get audiobookTimeline => 'টাইমলাইন';

  @override
  String get audiobookTimelineEmpty => 'টাইমলাইন খালি';

  @override
  String get audiobookFocusedTimeline => 'নির্দিষ্ট টাইমলাইন';

  @override
  String get audiobookFullTimeline => 'সম্পূর্ণ টাইমলাইন';

  @override
  String get audiobookExportBookmarks => 'বুকমার্ক এক্সপোর্ট করুন';

  @override
  String get audiobookExportNotes => 'নোট এক্সপোর্ট করুন';

  @override
  String get audiobookExportAll => 'সব এক্সপোর্ট করুন';

  @override
  String audiobookExportSuccess(String path) {
    return '$path-এ এক্সপোর্ট হয়েছে';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'এক্সপোর্ট ব্যর্থ হয়েছে: $error';
  }

  @override
  String get audiobookLyrics => 'লিরিক্স';

  @override
  String get audiobookAddBookmark => 'বুকমার্ক যোগ করুন';

  @override
  String get audiobookAddNote => 'নোট যোগ করুন';

  @override
  String get audiobookEditNote => 'নোট সম্পাদনা করুন';

  @override
  String get audiobookNoteHint => 'এই মুহূর্তটির জন্য একটি নোট লিখুন';

  @override
  String get audiobookSleepTimer => 'স্লিপ টাইমার';

  @override
  String get audiobookSleepOff => 'বন্ধ';

  @override
  String get audiobookSleepEndOfChapter => 'অধ্যায়ের শেষে';

  @override
  String get audiobookSleepCustom => 'কাস্টম';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining বাকি';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
      one: '১ মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'প্লেব্যাকের গতি';

  @override
  String get audiobookRemainingTime => 'বাকি';

  @override
  String get audiobookElapsedTime => 'অতিবাহিত';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds সেকেন্ড পেছনে';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds সেকেন্ড সামনে';
  }

  @override
  String get audiobookPreviousChapter => 'পূর্ববর্তী অধ্যায়';

  @override
  String get audiobookNextChapter => 'পরবর্তী অধ্যায়';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'অধ্যায় $current / $total';
  }

  @override
  String get audiobookNoChapters => 'কোনো অধ্যায় নেই';

  @override
  String get audiobookNoBookmarks => 'এখনও কোনো বুকমার্ক নেই';

  @override
  String get audiobookNoNotes => 'এখনও কোনো নোট নেই';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position-এ বুকমার্ক যোগ হয়েছে';
  }

  @override
  String get audiobookSpeedReset => '1.0x-এ রিসেট করুন';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'সংরক্ষণ করুন';

  @override
  String get audiobookCancel => 'বাতিল করুন';

  @override
  String get audiobookDelete => 'মুছুন';

  @override
  String get subtitlePreferencesDescription =>
      'সাবটাইটেলের মোড, ডিফল্ট ভাষা, চেহারা এবং রেন্ডারিং অপশন পরিবর্তন করুন।';

  @override
  String get subtitleRendering => 'সাবটাইটেল রেন্ডারিং';

  @override
  String get displayOptions => 'প্রদর্শন অপশন';

  @override
  String get releaseDateAscending => 'মুক্তির তারিখ (ঊর্ধ্বক্রম)';

  @override
  String get releaseDateDescending => 'মুক্তির তারিখ (নিম্নক্রম)';

  @override
  String get groupContributions => 'অবদান গ্রুপ করুন';

  @override
  String get groupMultipleRoles => 'একাধিক ভূমিকা একসাথে গ্রুপ করুন';

  @override
  String get libraryWriteAccessWarningTitle =>
      'লাইব্রেরি রাইট অ্যাক্সেস সতর্কতা';

  @override
  String get libraryWriteAccessHowToFix => 'যেভাবে সমাধান করবেন:';

  @override
  String get libraryWriteAccessFixSteps =>
      '১. সার্ভারে আপনার মিডিয়া লাইব্রেরি ফোল্ডারগুলোর জন্য Jellyfin সার্ভিস ইউজারকে (যেমন jellyfin বা Docker PUID/PGID) রাইট পারমিশন দিন।\n\n২. অথবা, আপনার Jellyfin Dashboard -> Libraries-এ যান, এই লাইব্রেরিটি সম্পাদনা করুন এবং \'Save artwork into media folders\' বন্ধ করে দিন, যাতে আর্টওয়ার্ক Jellyfin-এর নিজস্ব ডেটাবেসে সংরক্ষিত হয়।';

  @override
  String get dismiss => 'বন্ধ করুন';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'আপনার \"$libraryName\" লাইব্রেরিটি আর্টওয়ার্ক সরাসরি মিডিয়া ফোল্ডারে সংরক্ষণ করার জন্য কনফিগার করা আছে (\'Save artwork into media folders\' চালু রয়েছে)। কিন্তু Jellyfin রাইট অ্যাক্সেস পরীক্ষা করে দেখেছে যে এই ডিরেক্টরিতে ফাইল লেখার অনুমতি নেই:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'মনে হচ্ছে Jellyfin আর্টওয়ার্ক আপডেট করতে পারেনি। আপনার লাইব্রেরিটি আর্টওয়ার্ক সরাসরি মিডিয়া ফোল্ডারে সংরক্ষণ করার জন্য কনফিগার করা আছে (\'Save artwork into media folders\' চালু রয়েছে)। সাধারণত Jellyfin সার্ভার প্রসেসের আপনার মিডিয়া ডিরেক্টরিতে ফাইল লেখার অনুমতি না থাকলে এই ত্রুটি হয়।';

  @override
  String get replay => 'আবার চালান';

  @override
  String get fileInformation => 'ফাইলের তথ্য';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'আকার: $size  •  ফরম্যাট: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'যোগ করার তারিখ: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'সব ($count) অডিও ট্র্যাক দেখান';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'সব ($count) সাবটাইটেল ট্র্যাক দেখান';
  }

  @override
  String get checkingDirectPlay => 'Direct Play সক্ষমতা পরীক্ষা করা হচ্ছে...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play সক্ষমতা: ';

  @override
  String get forced => 'ফোর্সড';

  @override
  String get transcodeContainerNotSupported =>
      'কন্টেইনার ফরম্যাটটি প্লেয়ারে সমর্থিত নয়।';

  @override
  String get transcodeVideoCodecNotSupported => 'ভিডিও কোডেক সমর্থিত নয়।';

  @override
  String get transcodeAudioCodecNotSupported => 'অডিও কোডেক সমর্থিত নয়।';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'সাবটাইটেল ফরম্যাট সমর্থিত নয় (বার্ন করা প্রয়োজন)।';

  @override
  String get transcodeAudioProfileNotSupported => 'অডিও প্রোফাইল সমর্থিত নয়।';

  @override
  String get transcodeVideoProfileNotSupported => 'ভিডিও প্রোফাইল সমর্থিত নয়।';

  @override
  String get transcodeVideoLevelNotSupported => 'ভিডিও লেভেল সমর্থিত নয়।';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'এই ডিভাইসে ভিডিও রেজোলিউশনটি সমর্থিত নয়।';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'ভিডিও বিট ডেপথ সমর্থিত নয়।';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'ভিডিও ফ্রেমরেট সমর্থিত নয়।';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ফাইলের বিটরেট প্লেয়ারের স্ট্রিমিং সীমা ছাড়িয়ে গেছে।';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'ভিডিও বিটরেট স্ট্রিমিং সীমা ছাড়িয়ে গেছে।';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'অডিও বিটরেট স্ট্রিমিং সীমা ছাড়িয়ে গেছে।';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'অডিও চ্যানেলের সংখ্যা সমর্থিত নয়।';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'অডিও কোডেক ($codec) সরাসরি সমর্থিত নয়।';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'পরামর্শ: আপনার অডিও রিসিভার বা সাউন্ডবার $codec সমর্থন করলে অডিও সেটিংস থেকে \'অডিও পাসথ্রু\' চালু করুন।';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'অডিও চ্যানেলের সংখ্যা (${channels}ch) প্লেয়ারের সীমার চেয়ে বেশি।';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'পরামর্শ: অডিও সেটিংস থেকে \'সর্বোচ্চ অডিও চ্যানেল\' বা মাল্টিচ্যানেল ডাউনমিক্সিং পরিবর্তন করুন।';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ডাইরেক্ট প্লে বন্ধ থাকায় ASS/SSA সাবটাইটেল চালাতে ট্রান্সকোড করা প্রয়োজন।';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'পরামর্শ: ট্রান্সকোড ছাড়াই সরাসরি চালাতে প্লেব্যাক সেটিংস থেকে \'ASS/SSA ডাইরেক্ট প্লে\' চালু করুন।';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'ডাইরেক্ট প্লে বন্ধ থাকায় PGS সাবটাইটেল চালাতে ট্রান্সকোড প্রয়োজন।';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'পরামর্শ: ট্রান্সকোড ছাড়াই সরাসরি চালাতে প্লেব্যাক সেটিংস থেকে \'PGS ডাইরেক্ট প্লে\' চালু করুন।';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'সাবটাইটেল ফরম্যাট ($codec) সরাসরি সমর্থিত নয়, তাই এটি ভিডিওতে বার্ন-ইন করতে হবে।';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ফাইলের বিটরেট ($fileBitrate) নির্ধারিত স্ট্রিমিং সীমা ($maxBitrate) ছাড়িয়ে গেছে।';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ফাইলের বিটরেট ($fileBitrate) সার্ভারে সেট করা স্ট্রিমিং সীমা ($maxBitrate) ছাড়িয়ে গেছে।';
  }

  @override
  String get transcodeBitrateHint =>
      'পরামর্শ: ডাইরেক্ট স্ট্রিমিংয়ের অনুমতি দিতে প্লেব্যাক সেটিংস থেকে \'সর্বোচ্চ স্ট্রিমিং বিটরেট\' বাড়ান।';

  @override
  String get transcodeResolutionHint =>
      'পরামর্শ: ডাইরেক্ট স্ট্রিমিংয়ের অনুমতি দিতে প্লেব্যাক সেটিংস থেকে \'সর্বোচ্চ রেজোলিউশন\' বাড়ান।';

  @override
  String get transcodeVideoRangeNotSupported =>
      'এই ডিসপ্লেটি ভিডিওর ডাইনামিক রেঞ্জ (যেমন: Dolby Vision / HDR) সমর্থন করে না।';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision প্রোফাইল 7 এনহ্যান্সমেন্ট লেয়ার ডাইরেক্ট প্লে বন্ধ আছে।';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'পরামর্শ: আপনার ডিসপ্লে সমর্থন করলে প্লেব্যাক সেটিংস থেকে \'Dolby Vision প্রোফাইল 7 ডাইরেক্ট প্লে\' চালু করুন।';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'ব্যবহারকারীর সেটিংস অনুযায়ী Dolby Vision ফলব্যাকের জন্য ট্রান্সকোডকে অগ্রাধিকার দেওয়া হয়েছে।';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'পরামর্শ: ট্রান্সকোড এড়াতে প্লেব্যাক সেটিংসে \'Dolby Vision ফলব্যাক\' অপশনটি \'HDR10 হিসেবে চালান\'-এ সেট করুন।';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'সংযুক্ত ডিসপ্লেটি HDR বা Dolby Vision সমর্থনের তথ্য জানায়নি।';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Dolby Vision ফলব্যাকের জন্য প্রয়োজনীয় HDR10 সমর্থন সংযুক্ত ডিসপ্লেতে নেই।';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'অডিও স্যাম্পল রেট সমর্থিত নয়।';

  @override
  String get transcodeAudioBitDepthNotSupported => 'অডিও বিট ডেপথ সমর্থিত নয়।';

  @override
  String get transcodeRefFramesNotSupported =>
      'ভিডিওর রেফারেন্স ফ্রেম প্লেয়ারের সীমা ছাড়িয়ে গেছে।';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'অ্যানামরফিক ভিডিও সমর্থিত নয়।';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'ইন্টারলেসড ভিডিও সমর্থিত নয়।';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'দ্বিতীয় অডিও স্ট্রিমের জন্য ট্রান্সকোডিং প্রয়োজন।';

  @override
  String get transcodeDirectPlayError =>
      'এই মিডিয়া ফরম্যাটের জন্য ডাইরেক্ট প্লে সমর্থিত নয়।';

  @override
  String get sortServerOrder => 'সার্ভারের ক্রম';

  @override
  String get sortAlphabetical => 'বর্ণানুক্রমিক';

  @override
  String get sortReleaseAscending => 'মুক্তির ক্রম (ঊর্ধ্বক্রম)';

  @override
  String get sortReleaseDescending => 'মুক্তির ক্রম (নিম্নক্রম)';

  @override
  String get sortCustomDragDrop => 'কাস্টম (ড্র্যাগ-অ্যান্ড-ড্রপ)';

  @override
  String sortCurrent(String option) {
    return 'সাজান: $option';
  }

  @override
  String get playlistSortOptions => 'প্লেলিস্ট সাজানোর অপশন';

  @override
  String playlistSortPill(String sort) {
    return 'সাজান: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'ফিল্টার: $filter';
  }

  @override
  String get resetSort => 'সাজানো রিসেট করুন';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode আবার দেখুন';
  }

  @override
  String get rewatchPlaylist => 'প্লেলিস্ট আবার দেখুন';

  @override
  String get noSubtitlesFound => 'কোনো সাবটাইটেল পাওয়া যায়নি।';

  @override
  String get adminControls => 'অ্যাডমিন নিয়ন্ত্রণ';

  @override
  String get impellerRendering => 'রেন্ডারিং ইঞ্জিন (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller হলো Flutter-এর আধুনিক GPU রেন্ডারার, যা আরও মসৃণ অ্যানিমেশন ও কম আটকানো নিশ্চিত করে। কিছু টিভি বক্স ও পুরোনো GPU-তে এটি গ্লিচ বা কালো ভিডিওর কারণ হতে পারে; এমন হলে এটি বন্ধ করে দিন। স্বয়ংক্রিয় আপনার ডিভাইসের জন্য সেরা ডিফল্টটি বেছে নেয়। প্রয়োগ করতে Moonfin রিস্টার্ট করুন।';

  @override
  String get impellerAuto => 'স্বয়ংক্রিয়';

  @override
  String get impellerOn => 'চালু';

  @override
  String get impellerOff => 'বন্ধ';

  @override
  String get impellerRestartTitle => 'রিস্টার্ট প্রয়োজন';

  @override
  String get impellerRestartMessage =>
      'রেন্ডারিং ইঞ্জিন পরিবর্তন করতে Moonfin রিস্টার্ট করা প্রয়োজন। এখন অ্যাপটি বন্ধ করে আবার চালু করলে পরিবর্তনটি প্রয়োগ হবে।';

  @override
  String get impellerCloseNow => 'এখনই অ্যাপ বন্ধ করুন';

  @override
  String get adminRefreshLibrary => 'লাইব্রেরি রিফ্রেশ করুন';

  @override
  String get adminRefreshAllLibraries => 'সব লাইব্রেরি রিফ্রেশ করুন';

  @override
  String get adminRepoSortDateOldest => 'যোগ করার তারিখ (পুরোনো আগে)';

  @override
  String get adminRepoSortDateNewest => 'যোগ করার তারিখ (নতুন আগে)';

  @override
  String get adminRepoSortNameAsc => 'বর্ণানুক্রমিক (A থেকে Z)';

  @override
  String get adminRepoSortNameDesc => 'বর্ণানুক্রমিক (Z থেকে A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'সার্ভার অ্যানালিটিক্স লোড হচ্ছে... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'উৎসের সাথে মিলিয়ে';

  @override
  String get imdbTop250Movies => 'IMDb-র সেরা ২৫০ সিনেমা';

  @override
  String get imdbTop250TvShows => 'IMDb-র সেরা ২৫০ টিভি শো';

  @override
  String get imdbMostPopularMovies => 'IMDb-র সবচেয়ে জনপ্রিয় সিনেমা';

  @override
  String get imdbMostPopularTvShows => 'IMDb-র সবচেয়ে জনপ্রিয় টিভি শো';

  @override
  String get imdbLowestRatedMovies => 'IMDb-র সর্বনিম্ন রেটিং পাওয়া সিনেমা';

  @override
  String get imdbTopEnglishMovies => 'IMDb-র সেরা রেটিং পাওয়া ইংরেজি সিনেমা';

  @override
  String get addToWatchlist => 'দেখার তালিকায় যোগ করুন';

  @override
  String get removeFromWatchlist => 'দেখার তালিকা থেকে সরিয়ে দিন';

  @override
  String get watchlistUpdateFailed => 'দেখার তালিকা আপডেট করা যায়নি';

  @override
  String get adminSearchParameters => 'অনুসন্ধানের প্যারামিটার';

  @override
  String get adminCurrentMetadata => 'বর্তমান মেটাডেটা';

  @override
  String get adminLabelYear => 'বছর';

  @override
  String get adminReplaceImages => 'বিদ্যমান ছবি প্রতিস্থাপন করুন';

  @override
  String get adminBackToSearch => 'অনুসন্ধানের শর্তাবলিতে ফিরে যান';

  @override
  String get grouping => 'গ্রুপিং';

  @override
  String get groupByType => 'ধরন অনুযায়ী গ্রুপ করুন';

  @override
  String get playlistTypes => 'প্লেলিস্টের ধরন';

  @override
  String get playlistTypeVideo => 'ভিডিও';

  @override
  String get playlistTypeMusicVideo => 'মিউজিক ভিডিও';

  @override
  String get playlistTypeAudio => 'অডিও (মিউজিক)';

  @override
  String get playlistTypeAudiobook => 'অডিওবুক';

  @override
  String get playlistTypeBook => 'বই';

  @override
  String get playlistTypePhoto => 'ছবি';

  @override
  String get playlistTypeMixed => 'মিশ্র';

  @override
  String get videoPlaylistsSection => 'ভিডিও প্লেলিস্ট';

  @override
  String get musicVideoPlaylistsSection => 'মিউজিক ভিডিও প্লেলিস্ট';

  @override
  String get audioPlaylistsSection => 'অডিও প্লেলিস্ট';

  @override
  String get audiobookPlaylistsSection => 'অডিওবুক প্লেলিস্ট';

  @override
  String get bookPlaylistsSection => 'বইয়ের প্লেলিস্ট';

  @override
  String get photoPlaylistsSection => 'ছবির প্লেলিস্ট';

  @override
  String get mixedPlaylistsSection => 'মিশ্র প্লেলিস্ট';

  @override
  String get currentTime => 'বর্তমান সময়';

  @override
  String get playbackTimeDisplay => 'প্রগ্রেস বারের সময়';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'প্লেব্যাক প্রগ্রেস বারের আশপাশে কোন সময়ের লেবেলগুলো দেখাবে তা বেছে নিন।';

  @override
  String get playbackTimeTotal => 'মোট সময়কাল';

  @override
  String get playbackTimeRemaining => 'বাকি সময়';

  @override
  String get playbackTimeEndsAt => 'শেষ হবে';

  @override
  String get playbackTimeElapsed => 'অতিবাহিত সময়';

  @override
  String get playbackTimeVideoSection => 'ভিডিও প্লেয়ার';

  @override
  String get playbackTimeMusicSection => 'মিউজিক প্লেয়ার';

  @override
  String get playbackTimeSlotDescription =>
      'এখানে কী দেখাবে তা বেছে নিন, অথবা এটি লুকিয়ে রাখুন।';

  @override
  String get playbackTimeAboveBarLeft => 'বারের উপরে, বামে';

  @override
  String get playbackTimeAboveBarCenter => 'বারের উপরে, মাঝে';

  @override
  String get playbackTimeAboveBarRight => 'বারের উপরে, ডানে';

  @override
  String get playbackTimeBelowBarLeft => 'বারের নিচে, বামে';

  @override
  String get playbackTimeBelowBarCenter => 'বারের নিচে, মাঝে';

  @override
  String get playbackTimeBelowBarRight => 'বারের নিচে, ডানে';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'মিউজিক প্রগ্রেস বারের ডান পাশে কী দেখাবে তা বেছে নিন।';

  @override
  String get groupByTitle => 'গ্রুপ করুন';

  @override
  String get groupByDecade => 'দশক (বছর)';

  @override
  String get groupByParentalRating => 'অভিভাবকীয় রেটিং';

  @override
  String get groupByStudio => 'স্টুডিও';

  @override
  String get showAlphabeticalFilters => 'বর্ণমালা দেখান';

  @override
  String get libraryFolderView => 'ফোল্ডার ভিউ';

  @override
  String get personalRatingStyle => 'ব্যক্তিগত রেটিং স্টাইল';

  @override
  String get personalRatingThumbs => 'পছন্দ / অপছন্দ';

  @override
  String get personalRatingStars => '5 স্টার';

  @override
  String get personalRatingNumeric => '10-এর মধ্যে সংখ্যাসূচক স্কোর';

  @override
  String get personalRatingIntervals => 'রেটিংয়ের ব্যবধান';

  @override
  String get personalRatingIntervalWhole => 'পূর্ণসংখ্যা (1)';

  @override
  String get personalRatingIntervalHalf => 'অর্ধেক (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'এক-চতুর্থাংশ (0.25)';

  @override
  String get rate => 'রেটিং দিন';

  @override
  String get like => 'পছন্দ';

  @override
  String get dislike => 'অপছন্দ';

  @override
  String get personalRatingClear => 'রেটিং সরিয়ে দিন';

  @override
  String get personalRatingRated => 'রেটিং দেওয়া হয়েছে';

  @override
  String get personalRatingMine => 'আমার রেটিং';

  @override
  String get personalRatingSaveFailed => 'রেটিং সংরক্ষণ করা যায়নি';

  @override
  String get increase => 'বাড়ান';

  @override
  String get decrease => 'কমান';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'চলমান';

  @override
  String get filterUnreleased => 'মুক্তি পায়নি';

  @override
  String get filterTrailers => 'ট্রেলার';

  @override
  String get filterExtras => 'এক্সট্রা';

  @override
  String get filterThemeSongs => 'থিম সং';

  @override
  String get filterThemeVideos => 'থিম ভিডিও';

  @override
  String get source => 'উৎস';

  @override
  String get years => 'বছরসমূহ';

  @override
  String get audioLanguage => 'অডিও ভাষা';

  @override
  String get subtitleLanguage => 'সাবটাইটেলের ভাষা';

  @override
  String get clearFilters => 'ফিল্টার সরিয়ে দিন';

  @override
  String get seerrShortcutsRow => 'Seerr ব্রাউজ';

  @override
  String get seerrReleased => 'মুক্তিপ্রাপ্ত';

  @override
  String get seerrMinRating => 'সর্বনিম্ন রেটিং';

  @override
  String get seerrMinVotes => 'সর্বনিম্ন ভোট';

  @override
  String get seerrOriginalLanguage => 'মূল ভাষা';

  @override
  String get seerrRuntime => 'রানটাইম';

  @override
  String get seerrStatusReturning => 'ফিরে আসছে';

  @override
  String get seerrStatusPlanned => 'পরিকল্পিত';

  @override
  String get seerrStatusInProduction => 'প্রযোজনাধীন';

  @override
  String get seerrStatusCanceled => 'বাতিল করা হয়েছে';

  @override
  String get seerrStatusPilot => 'পাইলট';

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
  String get subtitleHdrSeparate => 'আলাদা HDR স্টাইল';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'SDR-এর চেয়ে HDR-এ সাদা রঙ অনেক বেশি উজ্জ্বল থাকে, তাই এখানে একটু কম উজ্জ্বল স্টাইল ব্যবহার করলে চোখে লাগে না';

  @override
  String get subtitleBold => 'বোল্ড টেক্সট';

  @override
  String get subtitleStrokeWidth => 'টেক্সট আউটলাইনের পুরুত্ব';

  @override
  String get subtitleFont => 'ফন্ট';

  @override
  String get subtitleFontDescription =>
      'প্রথমবার বেছে নেওয়ার সময় Google Fonts থেকে ফন্ট ডাউনলোড করা হয়';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font ডাউনলোড করা যায়নি';
  }

  @override
  String get subtitleShadow => 'টেক্সট শ্যাডো';

  @override
  String get subtitleShadowIntensity => 'শ্যাডোর গাঢ়ত্ব';

  @override
  String get subtitleShadowOffset => 'শ্যাডোর দূরত্ব';

  @override
  String get subtitleShadowBlur => 'শ্যাডো ব্লার';

  @override
  String get scrollSensitivity => 'স্ক্রল সংবেদনশীলতা';

  @override
  String get scrollSensitivitySubtitle =>
      'মাউস হুইলের এক ধাপ ঘোরানোয় কতটা স্ক্রল হবে';

  @override
  String get mediaDetailsAndSpoilers => 'মিডিয়ার বিবরণ ও স্পয়লার';

  @override
  String get openTrailersExternally => 'বাইরের অ্যাপে ট্রেলার খুলুন';

  @override
  String get openTrailersExternallySubtitle =>
      'বিল্ট-ইন প্লেয়ারের পরিবর্তে YouTube অ্যাপ বা ব্রাউজারে ট্রেলার খুলবে';

  @override
  String get hideDetailsMediaDescription => 'মিডিয়ার বিবরণ লুকান';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'মুভি বা পর্বের বিবরণ লুকান।';

  @override
  String get toggleMediaDescriptionVisibility =>
      'মিডিয়া বিবরণের দৃশ্যমানতা বদলান';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'বিভিন্ন বিস্তারিত পেজ থেকে মিডিয়া বিবরণ লুকান।';

  @override
  String get mediaDescriptionVisibilityTitle => 'মিডিয়া বিবরণের দৃশ্যমানতা';

  @override
  String get hideMediaDescriptionMovie => 'মুভি পেজ';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'মুভির বিস্তারিত পৃষ্ঠায় বর্ণনা লুকান';

  @override
  String get hideMediaDescriptionShow => 'শো পৃষ্ঠা';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'টিভি শো-এর বিস্তারিত পৃষ্ঠায় বর্ণনা লুকান';

  @override
  String get hideMediaDescriptionSeason => 'সিজন পৃষ্ঠা';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'সিজনের বিস্তারিত পৃষ্ঠায় বর্ণনা লুকান';

  @override
  String get hideMediaDescriptionEpisode => 'পর্ব পৃষ্ঠা';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'পর্বের বিস্তারিত পৃষ্ঠা, সিজনের পর্ব তালিকা এবং প্লেয়ার ড্রয়ারে বর্ণনা লুকান';

  @override
  String get hideMediaDescriptionBoxSet => 'সংগ্রহ পৃষ্ঠা';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'সংগ্রহ এবং বক্স সেট পৃষ্ঠায় বর্ণনা লুকান';

  @override
  String get detailUseSeriesThumbnails => 'সিরিজের থাম্বনেইল ব্যবহার করুন';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'ক্লাসিক বিবরণ পেজের সব থাম্বনেইল সিরিজের থাম্বনেইল দিয়ে বদলে দিন';

  @override
  String get minimalistEpisodeDetails => 'মিনিমালিস্ট স্টাইলে পর্বের বিবরণ';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'মিনিমালিস্ট স্টাইলের পর্বের কার্ডগুলোতে প্রতিটি পর্বের বিবরণ, সময়কাল ও অগ্রগতি দেখান।';

  @override
  String get hideHomeMediaDescription => 'মিডিয়ার বিবরণ লুকান';

  @override
  String get hideHomeMediaDescriptionSubtitle => 'মুভি বা পর্বের বিবরণ লুকান।';

  @override
  String get hideHomeWatchProgress => 'দেখার অগ্রগতি লুকান';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'যেসব পোস্টার দেখা শুরু করেছেন, সেগুলোতে অগ্রগতির বার লুকান।';

  @override
  String get hideHomeUnwatchedCount => 'না-দেখা সংখ্যা লুকান';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'দেখার বাকি থাকা পর্বের সংখ্যা দেখানো ব্যাজ লুকান।';

  @override
  String get continueWatchingAndNextUpHeader =>
      'দেখা চালিয়ে যান এবং পরবর্তীতে';

  @override
  String get setupSkip => 'সেটআপ এড়িয়ে যান';

  @override
  String get setupNavbarQuestion => 'নেভিগেশন বার কোথায় থাকবে?';

  @override
  String get setupMediaBarQuestion =>
      'আপনার হোম স্ক্রিনের উপরের অংশ দেখতে কেমন হবে?';

  @override
  String get setupHomeRowsQuestion => 'আপনার সারিগুলো দেখতে কেমন হবে?';

  @override
  String get setupDetailQuestion =>
      'কোনো মুভি বা সিরিজ খুললে তা দেখতে কেমন হবে?';

  @override
  String get setupTourQuestion => 'সব প্রস্তুত। এখানে আর কী কী আছে দেখুন।';

  @override
  String get setupPlaybackLanguages => 'প্লেব্যাকের ভাষা';

  @override
  String get setupOptional => 'ঐচ্ছিক';

  @override
  String get setupStyleClassic => 'ক্লাসিক';

  @override
  String get setupStyleModern => 'মডার্ন';

  @override
  String get setupRowsClassicHint => 'কমপ্যাক্ট। একসাথে স্ক্রিনে আরও সারি।';

  @override
  String get setupRowsModernHint => 'নিচে শিরোনামসহ বড় কার্ড।';

  @override
  String get setupRowsCarouselHint => 'নিচে বড় বিবরণ প্যানেলসহ পোস্টার।';

  @override
  String get setupDetailClassicHint => 'সবকিছু মাঝখানে একই কলামে সাজানো।';

  @override
  String get setupDetailModernHint =>
      'সিনেম্যাটিক, অভিনয়শিল্পী ও এক্সট্রার জন্য ট্যাবসহ।';

  @override
  String get setupStyleSpotlight => 'স্পটলাইট';

  @override
  String get setupDetailSpotlightHint =>
      'হিরো-কেন্দ্রিক লেআউট, যেখানে অভিনয়শিল্পী ও অতিরিক্ত তথ্যের জন্য পপ-আপ কার্ড থাকে।';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'ফুল-স্ক্রিন লেআউট, যেখানে ট্যাবের বদলে সেকশনগুলো ওপর-নিচে সাজানো থাকে।';

  @override
  String get setupStyleMinimalist => 'মিনিমালিস্ট';

  @override
  String get setupDetailMinimalistHint =>
      'আর্টওয়ার্ক, একটি প্লে বাটন আর পর্বগুলো।';

  @override
  String get setupStyleStage => 'স্টেজ';

  @override
  String get setupDetailStageHint =>
      'সামনে পোস্টার, তার নিচে চালান বোতাম এবং পাশে বিবরণ।';

  @override
  String get setupStylePremiere => 'প্রিমিয়ার';

  @override
  String get setupDetailPremiereHint =>
      'ফুল-স্ক্রিন ব্যাকড্রপের মাঝে শিরোনাম, আর বাকি সব তথ্য পৃষ্ঠার নিচে।';

  @override
  String get setupStyleQuickLook => 'একনজরে';

  @override
  String get setupDetailQuickLookHint =>
      'আপনি যে স্ক্রিনে ছিলেন তার উপরেই একটি ড্রয়ার খোলে, যাতে চালানোর সুবিধা ও প্রয়োজনীয় তথ্য থাকে, আর এক চাপেই পুরো পেজে যাওয়া যায়।';

  @override
  String get setupStyleFrost => 'ফ্রস্ট';

  @override
  String get setupDetailFrostHint =>
      'ঝাপসা আর্টওয়ার্কের ওপর কাচের উইন্ডোতে শিরোনাম, আর বোতামের নিচে ট্যাব।';

  @override
  String get setupStyleMarquee => 'মার্কি';

  @override
  String get setupDetailMarqueeHint =>
      'শিরোনামের উপরে আলোকিত ট্যাব, চালানোর জন্য টিকিটের মতো বোতাম এবং পৃষ্ঠার প্রতিটি অংশ আলাদা ট্যাবে।';

  @override
  String get marqueeNowShowing => 'এখন চলছে';

  @override
  String get marqueeDirectorsWriters => 'পরিচালক ও লেখক';

  @override
  String get marqueePartOf => 'যার অংশ';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'পর্ব $episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'পর্ব $first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'এই ডিভাইসে ডাইরেক্ট প্লে';

  @override
  String get marqueeEpisodeDetails => 'পর্বের বিবরণ';

  @override
  String get marqueeOpenSeason => 'সিজন খুলুন';

  @override
  String get marqueeNowReading => 'এখন পড়ছেন';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, বই $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'অধ্যায় $number/$count';
  }

  @override
  String get marqueePerson => 'ব্যক্তি';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি টাইটেলে',
      one: '$countটি টাইটেলে',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'শীঘ্রই আসছে';

  @override
  String get marqueeNotInLibrary => 'আপনার লাইব্রেরিতে নেই';

  @override
  String marqueeRequestedOn(String date) {
    return '$date তারিখে অনুরোধ করা হয়েছে';
  }

  @override
  String get marqueeArtist => 'শিল্পী';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '$countটি আইটেম',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি মুভি',
      one: '$countটি মুভি',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$count-এর মধ্যে $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'আপনার লাইব্রেরিতে $countটি আছে';
  }

  @override
  String get marqueeDirectPlayNo => 'এই ডিভাইসে ট্রান্সকোড হয়';

  @override
  String get setupNavbarStyleQuestion => 'নিচের বারটি দেখতে কেমন হবে?';

  @override
  String get setupTopNavbarStyleQuestion => 'উপরের বার দেখতে কেমন হবে?';

  @override
  String get setupSidebarStyleQuestion => 'সাইডবার দেখতে কেমন হবে?';

  @override
  String get setupNavbarStyleDockHint =>
      'প্রতিটি ট্যাবের নিচে লেবেলসহ একটি ভাসমান পিল।';

  @override
  String get setupNavbarStyleSplitHint =>
      'অনুসন্ধানের জন্য আলাদা বাটন থাকবে, আর স্ক্রল করার সময় বারটি ছোট হয়ে যাবে।';

  @override
  String get setupNavbarStyleStripHint =>
      'নিচের প্রান্ত জুড়ে পূর্ণ প্রস্থের একটি বার।';

  @override
  String get setupPickALook => 'একটি লুক বেছে নিন';

  @override
  String get setupTourMoreHeader => 'সেটিংসে আরও অনেক কিছু রয়েছে';

  @override
  String get setupTourBulletRequests => 'Seerr অনুরোধ';

  @override
  String get setupTourBulletThemes => 'কাস্টম থিম';

  @override
  String get setupTourBulletDownloads => 'অফলাইন ডাউনলোড';

  @override
  String get setupTourBulletMore => 'আরও অনেক কিছু';

  @override
  String setupStepOf(int current, int total) {
    return 'ধাপ $current/$total';
  }

  @override
  String get setupCurrent => 'বর্তমান';

  @override
  String get setupMoonbaseTitle => 'আপনার সার্ভারে Moonbase যোগ করুন';

  @override
  String get setupMoonbaseHint =>
      'একটি ফ্রি সার্ভার প্লাগইন, যা Moonfin-এর আরও ফিচার আনলক করে';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase বিনামূল্যে আপনার সার্ভারে চলে। এর মাধ্যমে Moonfin পাবে:';

  @override
  String get setupMoonbaseAskAdmin =>
      'কেবল সার্ভার অ্যাডমিনই এটি ইনস্টল করতে পারবেন। তাঁকে এই লিংকটি পাঠান।';

  @override
  String get setupMoonbaseManualSteps =>
      'আপনার সার্ভারে এটি ইনস্টল করতে কয়েকটি ধাপ অনুসরণ করতে হবে। সব ধাপ এই লিংকে পাবেন।';

  @override
  String get setupMoonbaseInstalling => 'Moonbase ইনস্টল হচ্ছে..।';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase ইনস্টল হয়েছে। সার্ভার রিস্টার্ট হলে এটি চালু হবে, এতে বর্তমানে চলমান সবকিছু বন্ধ হয়ে যাবে।';

  @override
  String get setupMoonbaseRestarting =>
      'সার্ভার রিস্টার্ট হচ্ছে। এটি ফিরে এলেই Moonbase চালু হবে।';

  @override
  String get moonbaseFeatureSync => 'আপনার সব ডিভাইসে সিঙ্ক করা সেটিংস';

  @override
  String get moonbaseFeatureRatings => 'অতিরিক্ত রেটিং ও TMDB রিভিউ';

  @override
  String get moonbaseFeatureRows => 'আপনার প্রিয় তালিকাগুলো থেকে কাস্টম সারি';

  @override
  String get moonbaseFeatureGames => 'সিঙ্ক করা সেভসহ রেট্রো গেম';

  @override
  String get moonbaseFeatureCalendar => 'সামনে কী আসছে তার ক্যালেন্ডার';

  @override
  String get moonbaseFeatureCollections =>
      'প্রতিটি সংগ্রহের জন্য আপনার নিজস্ব ক্রম';

  @override
  String get moonbaseFeatureMessages => 'আপনার সার্ভার অ্যাডমিনের বার্তা';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase ইনস্টল করা যায়নি। $error';
  }

  @override
  String get setupTvHint =>
      'প্রিভিউ দেখতে উপরে ও নিচে · বাছাই করতে OK · এড়িয়ে যেতে Back দুবার';

  @override
  String get setupNavbarTopHint => 'স্ক্রিনের ওপর বরাবর ট্যাব।';

  @override
  String get setupNavbarLeftHint => 'বাম পাশে আইকনের একটি সরু বার।';

  @override
  String get setupNavbarBottomHint =>
      'নিচের প্রান্তে থাকা ট্যাব, বুড়ো আঙুলের সহজ নাগালে।';

  @override
  String get setupMediaBarMoonfinHint =>
      'প্রশস্ত আর্টওয়ার্কের ওপর শিরোনাম, বিবরণ ও সারসংক্ষেপ।';

  @override
  String get setupMediaBarMakdHint =>
      'প্রশস্ত আর্টওয়ার্ক ও প্রধান আকর্ষণ হিসেবে বড় টাইটেল লোগো।';

  @override
  String get setupMediaBarBookshelfHint =>
      'বইয়ের তাকের মতো শিরোনামগুলো সারিবদ্ধ, আর বাছাই করাটি সামনে মুখ করে থাকে।';

  @override
  String get setupMediaBarGalleryHint =>
      'বাছাই করা শিরোনামটি বড় হয়ে খোলা থাকে, আর পরের কয়েকটি পাশে সাজানো থাকে।';

  @override
  String get setupMediaBarBannerHint =>
      'আপনার সারিগুলোর উপরে ছোট একটি ব্যানার, যাতে স্ক্রিনে আরও বেশি সারি দেখা যায়।';

  @override
  String get setupMediaBarAyaHint =>
      'ফ্রেমযুক্ত প্যানেলে আর্টওয়ার্ক সবার আগে, আর ঠিক তার নিচেই আপনার সারিগুলো।';

  @override
  String get setupMediaBarOffHint =>
      'কোনো ফিচার্ড অংশ থাকবে না। হোম সরাসরি আপনার সারিগুলোতে খুলবে।';

  @override
  String get runSetupAgain => 'আবার সেটআপ চালু করুন';

  @override
  String get serverMessages => 'বার্তা';

  @override
  String get serverMessagesEmpty => 'আপনার সার্ভার থেকে এখনো কোনো বার্তা আসেনি';

  @override
  String get serverMessagesMarkAllRead => 'সবগুলো পঠিত হিসেবে চিহ্নিত করুন';

  @override
  String get serverMessagesShowButton => 'বার্তা বোতাম দেখান';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'আপনার সার্ভার অ্যাডমিনের পাঠানো বার্তার জন্য মেনুতে একটি বাটন যোগ করে';

  @override
  String get showBookDiscoverTab => 'বই লাইব্রেরির আবিষ্কার দেখান';

  @override
  String get showBookDiscoverTabDescription =>
      'আপনার বই ও অডিওবুক লাইব্রেরিতে Open Library এবং LibriVox-এর টাইটেলগুলো দেখুন';

  @override
  String get bookFoldersAsSeries => 'বইয়ের ফোল্ডারগুলোকে সিরিজ হিসেবে ধরুন';

  @override
  String get bookFoldersAsSeriesDescription =>
      'আলাদা বইয়ের মেটাডেটার ওপর নির্ভর না করে বই থাকা ফোল্ডারগুলোকে সিরিজ হিসেবে গণ্য করুন';

  @override
  String get autoDownloadNewEpisodes =>
      'নতুন পর্ব স্বয়ংক্রিয়ভাবে ডাউনলোড করুন';

  @override
  String get autoDownloadStop => 'স্বয়ংক্রিয় ডাউনলোড বন্ধ করুন';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'নতুন পর্ব ডাউনলোড করে, তবে একসাথে সর্বোচ্চ $countটি অদেখা পর্ব রাখে',
      one:
          'নতুন পর্ব ডাউনলোড করে, তবে একসাথে সর্বোচ্চ $countটি অদেখা পর্ব রাখে',
      zero: 'প্রতিটি নতুন পর্ব ডাউনলোড করে',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'চালু • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'ট্রান্সকোড করা কোয়ালিটি কেবল Moonfin খোলা থাকলে ডাউনলোড হয়। আসল কোয়ালিটি ব্যাকগ্রাউন্ডেও ডাউনলোড হয়।';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'মাঝপথে বন্ধ হয়ে গেলে ট্রান্সকোড করা ডাউনলোড পুনরায় চালিয়ে যাওয়া যায় না এবং প্রথম থেকে শুরু হয়। আসল কোয়ালিটির ডাউনলোড পুনরায় চালিয়ে যাওয়া যায়।';

  @override
  String get autoDownloadForegroundOnly =>
      'কেবল Moonfin খোলা থাকলেই ডাউনলোড হয়';

  @override
  String get autoDownloadQualityTitle => 'স্বয়ংক্রিয় ডাউনলোডের কোয়ালিটি';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title-এর জন্য স্বয়ংক্রিয় ডাউনলোড চালু হয়েছে';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title-এর জন্য স্বয়ংক্রিয় ডাউনলোড বন্ধ হয়েছে';
  }

  @override
  String get smartDownloadsSection => 'স্মার্ট ডাউনলোড';

  @override
  String get smartDownloadsEnable => 'পরবর্তী পর্ব ডাউনলোড করুন';

  @override
  String get smartDownloadsEnableDescription =>
      'যেকোনো ডিভাইসে একটি পর্ব দেখা শেষ করলে Moonfin পরবর্তী পর্বগুলো ডাউনলোড করবে। এভাবে ডাউনলোড করা পর্ব দেখা হলেই মুছে ফেলা হবে।';

  @override
  String get smartDownloadsKeepReady => 'ডাউনলোড করে রাখার পর্বের সংখ্যা';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'পরবর্তী $countটি পর্ব ডাউনলোড করে রাখে',
      one: 'পরবর্তী $countটি পর্ব ডাউনলোড করে রাখে',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'আগে থেকেই ডাউনলোড করা পর্ব আপনার ডিভাইসে থেকে যাবে। নতুন সংখ্যাটি ভবিষ্যতের ডাউনলোডের ক্ষেত্রে প্রযোজ্য হবে।';

  @override
  String get autoDownloadSection => 'স্বয়ংক্রিয় ডাউনলোড';

  @override
  String get autoDownloadEnable => 'স্বয়ংক্রিয় ডাউনলোড চালু করুন';

  @override
  String get autoDownloadEnableSubtitle =>
      'আপনার অনুসরণ করা সিরিজের নতুন পর্ব ডাউনলোড করে। আগের পর্বগুলো ম্যানুয়ালি ডাউনলোড করা যাবে।';

  @override
  String get autoDownloadKeepUnwatched => 'দেখা হয়নি এমন পর্ব রাখুন';

  @override
  String get autoDownloadKeepAll => 'সব';

  @override
  String get autoDownloadDelete => 'ডাউনলোড করা পর্ব মুছে ফেলুন';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'অনুসরণ করা সিরিজের ডাউনলোড করা পর্ব দেখার পর কখন মুছে ফেলা হবে';

  @override
  String get removeWatchedDownloads => 'দেখা হয়ে যাওয়া ডাউনলোড সরিয়ে দিন';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'আপনার নিজের ডাউনলোড করা পর্ব ও মুভি কখন সরিয়ে দেওয়া হবে। কেবল এটি চালু করার পর যেগুলো দেখবেন, সেগুলোই সরিয়ে দেওয়া হবে';

  @override
  String get removeWatchedAsk => 'আমাকে জিজ্ঞাসা করুন';

  @override
  String get deleteFinishedDownloadTitle => 'এই ডাউনলোডটি মুছে ফেলবেন?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'আপনি $title দেখা শেষ করেছেন। জায়গা খালি করতে ডাউনলোডটি মুছে ফেলুন, অথবা রেখে দিন যাতে আর জিজ্ঞাসা করা না হয়।';
  }

  @override
  String get notNow => 'এখন নয়';

  @override
  String get keepDownloaded => 'ডাউনলোড করে রাখুন';

  @override
  String get keepDownloadedSubtitle =>
      'দেখার পর এটি কখনোই স্বয়ংক্রিয়ভাবে সরিয়ে দেওয়া হবে না';

  @override
  String get autoDownloadDeleteNever => 'কখনই না';

  @override
  String get autoDownloadDeleteImmediately => 'দেখার পরপরই';

  @override
  String get autoDownloadDeleteAfterDay => 'দেখার 1 দিন পর';

  @override
  String get autoDownloadDeleteAfterWeek => 'দেখার 1 সপ্তাহ পর';

  @override
  String get autoDownloadBackgroundRefresh => 'ব্যাকগ্রাউন্ডে যাচাই করুন';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin বন্ধ থাকলেও সিস্টেমকে নিয়মিত নতুন পর্ব যাচাই করার অনুমতি দিন';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin-এর জন্য ব্যাকগ্রাউন্ড অ্যাপ রিফ্রেশ বন্ধ করা আছে। iOS সেটিংসে এটি চালু করুন।';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android সেটিংসে Moonfin-এর ব্যাকগ্রাউন্ড ব্যবহার সীমাবদ্ধ করা আছে।';

  @override
  String get autoDownloadCheckNow => 'এখনই যাচাই করুন';

  @override
  String get autoDownloadChecking => 'যাচাই করা হচ্ছে..।';

  @override
  String get autoDownloadNeverChecked => 'এখনো যাচাই করা হয়নি';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queuedটি পর্ব কিউতে আছে',
      one: '$queuedটি পর্ব কিউতে আছে',
      zero: 'নতুন কিছু নেই',
    );
    return 'শেষ যাচাই $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'সর্বশেষ যাচাই ($when) ব্যর্থ হয়েছে: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'অনুসরণ করা সিরিজ';

  @override
  String get autoDownloadNoSubscriptions =>
      'একটি সিরিজ খুলুন এবং এর ডাউনলোড মেনু থেকে \"নতুন পর্ব স্বয়ংক্রিয়ভাবে ডাউনলোড করুন\" বেছে নিন';

  @override
  String get autoDownloadRemove => 'অনুসরণ বন্ধ করুন';

  @override
  String get autoDownloadStorageFull => 'পর্যাপ্ত স্টোরেজ নেই';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi-এর জন্য অপেক্ষা করছে';

  @override
  String get downloadNotificationRunning => 'ডাউনলোড হচ্ছে';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'ডাউনলোড হচ্ছে ($done/$total)';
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
    return '$name..।';
  }

  @override
  String downloadNotificationCompleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ডাউনলোডগুলো সম্পন্ন',
      one: 'ডাউনলোড সম্পন্ন',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'অফলাইনের জন্য $name সংরক্ষিত হয়েছে';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম অফলাইনের জন্য সংরক্ষিত',
      one: '$countটি আইটেম অফলাইনের জন্য সংরক্ষিত',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পর্ব',
      one: '$countটি পর্ব',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'ডাউনলোড ব্যর্থ হয়েছে';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'রিমোট বার্তা';

  @override
  String get serverMessagesNotificationReceived => 'বার্তা পাওয়া গেছে';

  @override
  String get downloadStorageLimitReached =>
      'স্টোরেজ সীমা পূর্ণ হয়েছে। জায়গা খালি করুন অথবা সীমা বাড়ান।';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'পর্যাপ্ত স্টোরেজ নেই: $needed প্রয়োজন, $free খালি আছে';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'নতুন পর্বের জন্য পর্যাপ্ত স্টোরেজ নেই';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পর্ব জায়গার অপেক্ষায় আছে।',
      one: '$countটি পর্ব জায়গার অপেক্ষায় আছে।',
    );
    return '$_temp0 জায়গা খালি করুন অথবা ডাউনলোড সীমা বাড়ান।';
  }

  @override
  String get pageTransitions => 'পেজ ট্রানজিশন';

  @override
  String get pageTransitionsSubtitle =>
      'এক পেজ থেকে অন্য পেজে যাওয়ার সময় ফেডের স্থায়িত্ব ঠিক করে';

  @override
  String get navigationSpeed => 'নেভিগেশনের গতি';

  @override
  String get navigationSpeedSubtitle =>
      'আইটেম ও সারির মধ্যে ফোকাস চিহ্ন কত দ্রুত সরবে তা ঠিক করে';

  @override
  String get modernCardsTransitionSpeed => 'মডার্ন কার্ড ট্রানজিশন গতি';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'ফোকাস করা আধুনিক কার্ড বড় হওয়ার অ্যানিমেশনের গতি সামঞ্জস্য করে';

  @override
  String get animationSpeedExtraSlow => 'অত্যন্ত ধীর';

  @override
  String get animationSpeedSlow => 'ধীর';

  @override
  String get animationSpeedMedium => 'মাঝারি';

  @override
  String get animationSpeedFast => 'দ্রুত';

  @override
  String get animationSpeedOff => 'বন্ধ';

  @override
  String get pageTransitionFadeNone => 'ফেড নেই';

  @override
  String get pageTransitionFadeShort => 'সংক্ষিপ্ত ফেড';

  @override
  String get pageTransitionFadeMedium => 'মাঝারি ফেড';

  @override
  String get pageTransitionFadeLong => 'দীর্ঘ ফেড';

  @override
  String get siriRemoteSwipeSensitivity => 'টাচপ্যাড সোয়াইপ সংবেদনশীলতা';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote টাচপ্যাডে প্রতিটি সোয়াইপে ফোকাস কতদূর সরবে';

  @override
  String get appleTvHomeScreen => 'Apple TV হোম স্ক্রিন';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Moonfin আইকন নির্বাচিত থাকলে Apple TV হোম স্ক্রিনে এর ওপরে কী দেখা যাবে। এই সেটিংটি কেবল এই ডিভাইসেই থাকবে।';

  @override
  String get topShelfLatestMedia => 'সর্বশেষ মিডিয়া';

  @override
  String get topShelfAppBanner => 'Moonfin ব্যানার';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Dynamic Island-এর আড়াল থেকে ভিডিও মুক্ত রাখুন';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'ল্যান্ডস্কেপ মোডে ক্যামেরার অংশটি স্ক্রিনের এক প্রান্ত ঢেকে রাখে। এটি ছবিকে সেই অংশ থেকে দূরে রাখে, যা কেবল সেই পর্যন্ত পৌঁছানো প্রশস্ত ভিডিওর ক্ষেত্রেই কার্যকর হয়।';

  @override
  String get bottomNavbarStyle => 'নিচের বারের স্টাইল';

  @override
  String get bottomNavbarStyleDock => 'ডক';

  @override
  String get bottomNavbarStyleSplit => 'স্প্লিট';

  @override
  String get bottomNavbarStyleStrip => 'স্ট্রিপ';

  @override
  String get bottomNavbarTabs => 'নিচের বারের ট্যাব';

  @override
  String get bottomNavbarTabsDescription =>
      'হোম ও আপনি ট্যাবের মাঝে সর্বোচ্চ 3টি ট্যাব পিন করুন। বাকি সব কিছু নিচের নেভিগেশন বার হাবে থাকবে।';

  @override
  String get bottomNavbarTabsAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get bottomNavbarTabsPinned => 'পিন করা';

  @override
  String get bottomNavbarTabsAvailable => 'পাওয়া যায়';

  @override
  String get bottomNavbarTabsReset => 'স্বয়ংক্রিয় মোডে রিসেট করুন';

  @override
  String get bottomNavbarTabsLimit =>
      'সর্বোচ্চ 3টি ট্যাব পিন করা যাবে। অন্যটি পিন করতে একটি সরিয়ে দিন।';

  @override
  String get bottomNavbarTabTurnedOff => 'বাটন অংশে বন্ধ করা আছে';

  @override
  String get bottomNavbarSplitSearchNote =>
      'স্প্লিট স্টাইলে অনুসন্ধান সবসময় নিজের আলাদা বাটনে থাকে।';

  @override
  String get bottomNavbarButtonsNote =>
      'নিচের নেভিগেশন বার হাবে কী দেখা যাবে এবং নিচের বারে কোন ট্যাবগুলো পিন করা যাবে তা এগুলোই নির্ধারণ করে। আগে থেকেই বারে থাকা ট্যাবগুলো এখানে দেখানো হয় না।';

  @override
  String get navYou => 'আপনি';

  @override
  String get cinemaSkipPrerolls => 'সিনেমা মোড এড়িয়ে যাওয়ার বাটন';

  @override
  String get cinemaSkipPrerollsDescription =>
      'সিনেমা মোডের ট্রেলার, বিজ্ঞাপন ও অন্যান্য প্রি-রোল চলাকালীন ‘এড়িয়ে যান’ বোতাম দেখান।';

  @override
  String get detailsPage => 'বিস্তারিত পৃষ্ঠা';

  @override
  String get storageAndDownloads => 'স্টোরেজ ও ডাউনলোড';

  @override
  String get integrations => 'ইন্টিগ্রেশন';

  @override
  String get settingsSync => 'সেটিংস সিঙ্ক';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase প্লাগইন সিঙ্ক ও কাস্টমাইজেশন প্রোফাইল';

  @override
  String get navigationBar => 'নেভিগেশন বার';

  @override
  String get homeRows => 'সারি';

  @override
  String get arrangeRows => 'সারি সাজান';

  @override
  String get arrangeRowsSubtitle =>
      'সারি চালু বা বন্ধ করুন এবং বাম ও ডান দিয়ে সেগুলোর অবস্থান বদলান';

  @override
  String get homeRowsSubtitle =>
      'সারি চালু বা বন্ধ করুন এবং সেগুলোর ক্রম বদলান';

  @override
  String get rowOptions => 'সারির বিকল্প';

  @override
  String get rowOptionsSubtitle => 'প্রতিটি সারির ক্রম ও বিষয়বস্তু';

  @override
  String get imageTypePerRow => 'প্রতি সারির ছবির ধরন';

  @override
  String get externalSources => 'বাহ্যিক উৎস';

  @override
  String get qualityAndDecoding => 'মান ও ডিকোডিং';

  @override
  String get qualityAndDecodingSubtitle =>
      'বিটরেট, রেজোলিউশন, ডিকোডিং, HDR এবং Dolby Vision';

  @override
  String get skippingAndAutoplay => 'এড়িয়ে যাওয়া ও অটোপ্লে';

  @override
  String get advancedPlayback => 'অ্যাডভান্সড প্লেব্যাক';

  @override
  String get advancedPlaybackSubtitle =>
      'প্লেয়ার রাউটিং, বাইরের প্লেয়ার এবং mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'বাইরের প্লেয়ারে খুলুন';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'ট্রান্সকোড স্ট্রিম: উচ্চ কোয়ালিটি (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'ট্রান্সকোড স্ট্রিম: মাঝারি কোয়ালিটি (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'ট্রান্সকোড স্ট্রিম: নিম্ন কোয়ালিটি (480p)';

  @override
  String get settingsAccountSubtitle =>
      'সাইন ইন, PIN কোড, কিডস মোড, অভিভাবকীয় নিয়ন্ত্রণ এবং সেটিংস সিঙ্ক';

  @override
  String get settingsGeneralSubtitle => 'ভাষা, ঘড়ি, ইনপুট ও পারফরম্যান্স';

  @override
  String get settingsAppearanceSubtitle =>
      'নেভিগেশন, হোম স্ক্রিন, লাইব্রেরি, বিবরণ পেজ ও থিম';

  @override
  String get settingsHomeScreenSubtitle =>
      'সারি, মিডিয়া বার, চেহারা ও বাহ্যিক উৎস';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'লাইব্রেরির দৃশ্যমানতা, ক্রম ও লাইব্রেরি পেজ';

  @override
  String get settingsDetailsPageSubtitle =>
      'লেআউট, বাটন, সেকশন, রেটিং ও থিম মিউজিক';

  @override
  String get settingsPlaybackSubtitle =>
      'প্লেয়ার, কোয়ালিটি, অডিও, সাবটাইটেল, স্কিপিং এবং ওয়াচ পার্টি';

  @override
  String get settingsStorageSubtitle =>
      'ডাউনলোড, স্টোরেজের স্থান এবং ছবির ক্যাশে';

  @override
  String get settingsServicesSubtitle => 'Seerr ও অর্জন ব্যাজ';

  @override
  String get settingsSignInSection => 'সাইন ইন';

  @override
  String get settingsFamilySection => 'পরিবার';

  @override
  String get settingsServersSection => 'সার্ভার';

  @override
  String get settingsLanguageSection => 'ভাষা';

  @override
  String get settingsInputSection => 'ইনপুট';

  @override
  String get settingsMotionSection => 'মোশন';

  @override
  String get settingsContentsSection => 'বিষয়বস্তু';

  @override
  String get settingsLooksSection => 'লুক';

  @override
  String get settingsAudioAndSubtitlesSection => 'অডিও ও সাবটাইটেল';

  @override
  String get settingsSkippingAndQueueSection => 'এড়িয়ে যাওয়া ও কিউ';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay সক্ষম';

  @override
  String get settingsAdvancedSection => 'উন্নত';

  @override
  String get settingsDecodingAndRenderingSection => 'ডিকোডিং ও রেন্ডারিং';

  @override
  String get settingsAudioStreamSection => 'অডিও স্ট্রিম';

  @override
  String get settingsAudioOutputSection => 'অডিও আউটপুট';

  @override
  String get settingsPassthroughSettingsSection => 'পাসথ্রু সেটিংস';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr হোম পেজের সারি';

  @override
  String get settingsSavedCustomHomeRowsSection => 'সংরক্ষিত কাস্টম হোম সারি';

  @override
  String get settingsRewatchSection => 'আবার দেখুন';

  @override
  String get favoritesSwitchViewSection => 'ভিউ পরিবর্তন';

  @override
  String get playerSettingsSubtitle =>
      'কন্ট্রোল, সিকিং, প্লেয়ার বোতাম ও ট্রিক প্লে';

  @override
  String get siloPasswordChangeTitle => 'নতুন পাসওয়ার্ড বেছে নিন';

  @override
  String get siloPasswordChangeMessage =>
      'এই অ্যাকাউন্টে একটি অস্থায়ী পাসওয়ার্ড রয়েছে। সাইন ইন সম্পন্ন করতে একটি নতুন পাসওয়ার্ড বেছে নিন।';

  @override
  String get siloPasswordChangeNew => 'নতুন পাসওয়ার্ড';

  @override
  String get siloPasswordChangeConfirm => 'নতুন পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get siloPasswordChangeSubmit => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'কমপক্ষে $countটি ক্যারেক্টার ব্যবহার করুন',
      one: 'কমপক্ষে $countটি ক্যারেক্টার ব্যবহার করুন',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'এই পাসওয়ার্ডটি অতিরিক্ত লম্বা';

  @override
  String get siloPasswordChangeMismatch => 'পাসওয়ার্ড দুটি মিলছে না';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'অস্থায়ী পাসওয়ার্ড থেকে আলাদা একটি পাসওয়ার্ড বেছে নিন';

  @override
  String get siloPasswordChangeFailed =>
      'পাসওয়ার্ড পরিবর্তন করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get siloPasswordChangeUnavailable =>
      'এই অ্যাকাউন্টে একটি অস্থায়ী পাসওয়ার্ড রয়েছে এবং এই সার্ভারে এখান থেকে তা পরিবর্তন করার অনুমতি নেই। Silo-এর ওয়েব অ্যাপে পরিবর্তন করে আবার সাইন ইন করুন।';

  @override
  String get siloPasswordChangedSignInAgain =>
      'আপনার পাসওয়ার্ড পরিবর্তন করা হয়েছে। নতুন পাসওয়ার্ড দিয়ে সাইন ইন করুন।';

  @override
  String get siloServerRowSubtitle => 'আপনার সার্ভার থেকে';

  @override
  String get playlistSortReleaseDate => 'মুক্তির তারিখ';

  @override
  String get playlistSortCriticRating => 'সমালোচকদের রেটিং';

  @override
  String get playlistSortRuntime => 'রানটাইম';

  @override
  String get playlistSortLastPlayed => 'শেষ খেলা';

  @override
  String get playlistSortPlayCount => 'চালানোর সংখ্যা';

  @override
  String get playlistSortRandom => 'রেন্ডম';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সক্রিয়',
      one: '$countটি সক্রিয়',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'সক্রিয় ফিল্টারের সাথে কোনো ট্র্যাক মেলেনি';

  @override
  String get librarySortPlaylistOrder => 'প্লেলিস্টের ক্রম';

  @override
  String get librarySortDateAdded => 'যোগ করার তারিখ';

  @override
  String get librarySortDateEpisodeAdded => 'পর্ব যোগ করার তারিখ';

  @override
  String get librarySortParentalRating => 'অভিভাবকীয় রেটিং';

  @override
  String get librarySortMyRating => 'আমার রেটিং';

  @override
  String get librarySortAlbumArtist => 'অ্যালবাম শিল্পী';

  @override
  String get librarySortAlbum => 'অ্যালবাম';

  @override
  String get librarySortArtist => 'শিল্পী';

  @override
  String get librarySortTrackNumber => 'ট্র্যাক নম্বর';

  @override
  String get librarySortGenre => 'ধারা';

  @override
  String get librarySortFoldersFirst => 'ফোল্ডার আগে';

  @override
  String get librarySortLength => 'দৈর্ঘ্য';

  @override
  String get homeScreenBackdrop => 'হোম স্ক্রিন ব্যাকড্রপ';

  @override
  String get homeScreenBackdropFullScreen => 'ফুল স্ক্রিন';

  @override
  String get homeScreenBackdropCorner => 'কোণা';

  @override
  String get homeScreenBackdropTop => 'উপরে';

  @override
  String get detailsScreenBackdrop => 'বিবরণ স্ক্রিনের ব্যাকড্রপ';

  @override
  String get shuffleBackdrops => 'ব্যাকড্রপ শাফেল';

  @override
  String get shuffleBackdropsDescription =>
      'সার্ভারের ক্রম অনুযায়ী অথবা শাফেল করে ব্যাকড্রপ দেখান';

  @override
  String get backdropDuration => 'ব্যাকড্রপ প্রদর্শনের সময়';

  @override
  String get detailsBackdropSize => 'ব্যাকড্রপের আকার';

  @override
  String get detailsBackdropFullScreen => 'ফুল স্ক্রিন';

  @override
  String get detailsBackdropFit => 'ফিট';

  @override
  String get libraryBackdrops => 'লাইব্রেরি ব্যাকড্রপ';

  @override
  String get playbackInfoChannel => 'চ্যানেল';

  @override
  String get playbackInfoProgram => 'অনুষ্ঠান';

  @override
  String get playbackInfoWhy => 'কারণ';

  @override
  String get playbackInfoServerCompatibilityCheck => 'সার্ভার সামঞ্জস্য যাচাই';

  @override
  String get playbackInfoBitrateUnavailable => 'বিটরেট অনুপলব্ধ';

  @override
  String get playbackInfoQualityLimit => 'মানের সীমা';

  @override
  String get playbackInfoFrameRate => 'ফ্রেম রেট';

  @override
  String get playbackInfoDelivery => 'ডেলিভারি';

  @override
  String get playbackInfoFile => 'ফাইল';

  @override
  String get playbackInfoTechnical => 'কারিগরি';

  @override
  String get playbackInfoDevice => 'ডিভাইস';

  @override
  String get playbackInfoAudioRoute => 'অডিও রুট';

  @override
  String get playbackInfoSurround51 => '5.1 সারাউন্ড';

  @override
  String get playbackInfoSurround71 => '7.1 সারাউন্ড';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count চ্যানেল';
  }

  @override
  String get playbackInfoBurnedIn => 'সার্ভার থেকে ভিডিওতে বার্ন-ইন করা';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (মূল $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source থেকে রূপান্তরিত)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source থেকে রূপান্তরিত)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'মূল ফাইলটি কোনো পরিবর্তন ছাড়াই চালানো হচ্ছে।';

  @override
  String get playbackInfoNoteDirectStream =>
      'সার্ভার রূপান্তর না করেই ফাইলটি পুনরায় প্যাকেজ করছে।';

  @override
  String get playbackInfoNoteLiveRelay =>
      'সার্ভারটি রূপান্তর ছাড়াই চ্যানেলটি সরাসরি রিলে করছে।';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'স্ট্রিম হেডার';

  @override
  String get playbackInfoRateSourceMeasured => 'পরিমাপকৃত';

  @override
  String get playbackInfoRateSourceServer => 'সার্ভার';

  @override
  String get playbackInfoServerFrameRate => 'সার্ভার ফ্রেম রেট';

  @override
  String get playbackInfoScan => 'স্ক্যান';

  @override
  String get playbackInfoProgressive => 'প্রোগ্রেসিভ';

  @override
  String get playbackInfoInterlaced => 'ইন্টারলেসড';

  @override
  String get playbackInfoRepeatedFields => 'টেলিসাইনড (পুনরাবৃত্ত ফিল্ড)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI আউটপুট';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'রেট সংশোধন';

  @override
  String get playbackInfoAudioOutput => 'আউটপুট';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'পাসথ্রু ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'ডিকোডেড ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'এই ডিভাইসে চালানোর জন্য সার্ভার ভিডিওটি রূপান্তর করছে।';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'এই ডিভাইসে চালানোর জন্য সার্ভার অডিওটি রূপান্তর করছে।';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'এই ডিভাইসে চালানোর জন্য সার্ভার ভিডিও ও অডিও রূপান্তর করছে।';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'এই ডিভাইসে চালানোর জন্য সার্ভার ফাইলটি রূপান্তর করছে।';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'স্ট্রিমিং সীমার মধ্যে রাখতে সার্ভার ভিডিও রূপান্তর করছে।';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'স্ট্রিমিং সীমার মধ্যে রাখতে সার্ভার অডিও রূপান্তর করছে।';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'স্ট্রিমিং সীমার মধ্যে রাখতে সার্ভার ভিডিও এবং অডিও রূপান্তর করছে।';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'স্ট্রিমিং সীমার মধ্যে রাখতে সার্ভার এই ফাইলটি রূপান্তর করছে।';

  @override
  String get playbackInfoNoteOffline => 'ডাউনলোড করা কপি চালানো হচ্ছে।';

  @override
  String get playbackInfoWhyForced =>
      'সেটিংসে ট্রান্সকোডিং বাধ্যতামূলক করা হয়েছে';

  @override
  String get playbackInfoWhyBitrate => 'বিটরেট স্ট্রিমিং সীমার চেয়ে বেশি';

  @override
  String get playbackInfoWhyContainer =>
      'এই ডিভাইসে এই ধরনের ফাইল চালানো যাবে না';

  @override
  String get playbackInfoWhyVideo =>
      'এই ডিভাইসে এই ভিডিও ফরম্যাট চালানো যাবে না';

  @override
  String get playbackInfoWhyHdr => 'ডিভাইসটি এই HDR ফরম্যাট দেখাতে পারে না';

  @override
  String get playbackInfoWhyAudio =>
      'এই ডিভাইসে এই অডিও ফরম্যাট চালানো যাবে না';

  @override
  String get playbackInfoWhySubtitles => 'সাবটাইটেল ভিডিওতে বার্ন-ইন করা হচ্ছে';

  @override
  String get playbackInfoWhyOther => 'ফাইলটি সরাসরি চালানো যায়নি';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate, $limit স্ট্রিমিং সীমার চেয়ে বেশি';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'এই ডিভাইস $container ফাইল খুলতে পারে না';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'এই ডিভাইসে $codec ভিডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'সার্ভার এই স্ট্রিমের $codec প্রোফাইল যাচাই করতে পারেনি।';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'এই ডিভাইসে $codec $profile ভিডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'এই ডিভাইসে $codec লেভেল $level ভিডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'এই ডিভাইসে $bits-বিট ভিডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'এই ডিভাইসে $resolution ভিডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'এই ডিভাইসে $fps fps ভিডিও চালানো যাবে না';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'এই ডিভাইসে ইন্টারলেসড ভিডিও চালানো যাবে না';

  @override
  String get playbackInfoWhyAnamorphic =>
      'এই ডিভাইস অ্যানামরফিক ভিডিও চালাতে পারে না';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'এই ডিভাইস $range দেখাতে পারে না';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'এই ডিভাইসে $format অডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'এই ডিভাইসে $fullFormat চালানো যাবে না';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'এই ডিভাইসে $channels অডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'এই ডিভাইসে $rate kHz অডিও চালানো যাবে না';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'এই ডিভাইসে $bits-বিট অডিও চালানো যাবে না';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'অডিও ট্র্যাকটি আলাদা একটি ফাইলে রয়েছে';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'এই ডিভাইস শুধু প্রথম অডিও ট্র্যাকটি চালাতে পারে';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'ভিডিওতে $format সাবটাইটেল বার্ন করা হচ্ছে';
  }

  @override
  String get playbackInfoDroppedFrames => 'বাদ পড়া ফ্রেম';

  @override
  String get playFromServer => 'সার্ভার থেকে চালান';

  @override
  String get settingsApplePlayerUi => 'ভিডিও প্লেয়ার';

  @override
  String get settingsApplePlayerUiStandard => 'স্ট্যান্ডার্ড';

  @override
  String get settingsApplePlayerUiNative => 'নেটিভ Apple স্টাইল';

  @override
  String get playerTransportPosition => 'প্লে বোতাম';

  @override
  String get playerTransportPositionDescription =>
      'প্লে, স্কিপ ও সিক বোতাম ভিডিওর মাঝে অথবা নিচের বারে দেখান';

  @override
  String get playerTransportOnScreen => 'স্ক্রিনে';

  @override
  String get playerTransportDocked => 'ডক করা';

  @override
  String get incompleteRecording => 'অসম্পূর্ণ';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expected মিনিটের মধ্যে $recorded মিনিট';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'সম্পূর্ণ সম্প্রচার নির্ধারিত হয়েছে: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'সম্পূর্ণ কপি রেকর্ড করা হয়েছে: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'কোনো সম্পূর্ণ সম্প্রচার পাওয়া যায়নি';

  @override
  String get keepAsComplete => 'সম্পূর্ণ হিসেবে রাখুন';

  @override
  String get keptAsComplete => 'সম্পন্ন হিসেবে চিহ্নিত করা হয়েছে';

  @override
  String get unableToKeepAsComplete => 'সম্পূর্ণ হিসেবে চিহ্নিত করা যায়নি';

  @override
  String recordPromptTitle(String name) {
    return '$name রেকর্ড করুন';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'এই অনুষ্ঠানটি $minutes মিনিট আগে শুরু হয়েছে, তাই রেকর্ডিংয়ে শুরুর অংশ বাদ পড়বে।',
      one:
          'এই অনুষ্ঠানটি $minutes মিনিট আগে শুরু হয়েছে, তাই রেকর্ডিংয়ে শুরুর অংশ বাদ পড়বে।',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'সম্পূর্ণ রেকর্ডিং পেতে ভবিষ্যতের সম্প্রচারটিও রেকর্ড করবেন?';

  @override
  String get recordPromptSearchLater =>
      'সম্পূর্ণ রেকর্ডিং পেতে ভবিষ্যতে কোনো সম্প্রচার পাওয়া গেলে সেটিও স্বয়ংক্রিয়ভাবে রেকর্ড করবেন?';

  @override
  String get recordPromptNow => 'এখন';

  @override
  String get recordPromptLater => 'পরবর্তী সম্প্রচার';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ইতিমধ্যে $minutes মিনিট প্রচারিত',
      one: 'ইতিমধ্যে $minutes মিনিট প্রচারিত',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'শুধু শিরোনাম ও বিবরণ দিয়ে মেলানো হয়েছে। এটি একই অনুষ্ঠান কি না তা যাচাই করে নিন।';

  @override
  String get recordPromptDescriptionsDiffer =>
      'বিবরণে পার্থক্য আছে, তাই এটি ভিন্ন কোনো অনুষ্ঠান হতে পারে।';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'একই পর্ব (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'ইতিমধ্যে রেকর্ডিং নির্ধারিত আছে';

  @override
  String get recordPromptTomorrow => 'আগামীকাল';

  @override
  String get recordNowOnly => 'শুধু এখনকারটি রেকর্ড করুন';

  @override
  String recordNowAnd(String when) {
    return 'এখন এবং $when রেকর্ড করুন';
  }

  @override
  String get recordNowAndLater => 'এখনকার ও পরবর্তী সম্প্রচার রেকর্ড করুন';

  @override
  String recordOnlyLater(String when) {
    return 'শুধু $when রেকর্ড করুন';
  }

  @override
  String get recordLaterShowingOnly => 'শুধু পরবর্তী সম্প্রচার রেকর্ড করুন';

  @override
  String get laterShowingOnlyRequested =>
      'ভবিষ্যতের সম্প্রচারটি রেকর্ড করা হবে।';

  @override
  String get unableToRequestLaterShowingOnly =>
      'ভবিষ্যতের প্রচারটি অনুরোধ করা যায়নি, তাই কিছু রেকর্ড করা হবে না।';

  @override
  String get laterShowingRequested =>
      'রেকর্ডিং শুরু হয়েছে। পরবর্তী সম্প্রচারও রেকর্ড করা হবে।';

  @override
  String get unableToRequestLaterShowing =>
      'রেকর্ডিং শুরু হয়েছে, তবে পরবর্তী সম্প্রচারের অনুরোধ করা যায়নি।';

  @override
  String get siloCodeSignIn => 'কোড দিয়ে সাইন ইন করুন';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'আপনার ফোন দিয়ে QR কোডটি স্ক্যান করুন অথবা সাইন ইন করা যেকোনো ডিভাইসে $address-এ গিয়ে এই কোডটি লিখুন:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'যে ডিভাইসে সাইন ইন করা আছে, সেখানে Silo-তে এই কোডটি লিখুন:';

  @override
  String get siloCodeSignInOpened =>
      'কোডটি পাওয়া গেছে। আপনার অন্য ডিভাইসে সাইন ইন অনুমোদন করুন।';

  @override
  String get siloCodeSignInDenied =>
      'এই সাইন ইন অনুরোধটি প্রত্যাখ্যান করা হয়েছে।';

  @override
  String get siloCodeSignInNewCode => 'নতুন কোড নিন';

  @override
  String get siloCodeSignInOff =>
      'এই সার্ভারে কোড দিয়ে সাইন ইন করা বন্ধ রয়েছে।';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'এই অ্যাকাউন্টে একটি অস্থায়ী পাসওয়ার্ড রয়েছে। এটি পরিবর্তন করতে একবার পাসওয়ার্ড দিয়ে সাইন ইন করুন।';

  @override
  String get siloApproveSignIn => 'সাইন ইন অনুমোদন করুন';

  @override
  String get siloApproveSignInHint => 'অন্য ডিভাইসে দেখানো কোড';

  @override
  String get siloApproveSignInApprove => 'অনুমোদন করুন';

  @override
  String get siloApproveSignInDone =>
      'অনুমোদিত হয়েছে। অন্য ডিভাইসটি সাইন ইন করছে।';

  @override
  String get siloApproveSignInNoRequest =>
      'এই কোডের জন্য কোনো সাইন ইন অপেক্ষমাণ নেই। কোডটি যাচাই করুন অথবা অন্য ডিভাইসে নতুন কোড নিন।';

  @override
  String get siloNativeOfferTitle => 'সরাসরি Silo-এর সাথে সংযুক্ত হবেন?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'এই ঠিকানাটি $serverName-এর Jellyfin-সামঞ্জস্যপূর্ণ পরিষেবা। Silo-এর নিজস্ব বৈশিষ্ট্যসহ Moonfin সরাসরি $address-এ সংযুক্ত হতে পারে।';
  }

  @override
  String get siloNativeOfferUse => 'Silo ব্যবহার করুন';

  @override
  String get siloNativeOfferKeep => 'Jellyfin রাখুন';

  @override
  String get siloAppUpdateRequired =>
      'এই Silo সার্ভারের জন্য Moonfin-এর আরও নতুন সংস্করণ প্রয়োজন। এটি ব্যবহার করতে Moonfin আপডেট করুন।';

  @override
  String get siloServerUpdateRequired =>
      'Moonfin-এর এই সংস্করণের তুলনায় এই Silo সার্ভারটি অনেক পুরোনো। এটি ব্যবহার করতে Silo আপডেট করুন।';

  @override
  String get siloTooManyAttempts =>
      'অনেকবার চেষ্টা করা হয়েছে। পরে আবার চেষ্টা করুন।';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'অনেকবার চেষ্টা করা হয়েছে। $wait পরে আবার চেষ্টা করুন।';
  }

  @override
  String get siloServerBusy =>
      'সার্ভার ব্যস্ত অথবা এখনও চালু হচ্ছে। পরে আবার চেষ্টা করুন।';

  @override
  String siloServerBusyWait(String wait) {
    return 'সার্ভার ব্যস্ত অথবা এখনও চালু হচ্ছে। $wait পরে আবার চেষ্টা করুন।';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সেকেন্ড',
      one: '$count সেকেন্ড',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মিনিট',
      one: '$count মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'এই Silo সার্ভারে প্লেব্যাক উপলব্ধ নেই।';

  @override
  String get siloPlaybackUpdateRequired =>
      'চালানোর জন্য এই Silo সার্ভারে Moonfin-এর আরও নতুন সংস্করণ প্রয়োজন।';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo সার্ভারে প্লেব্যাক বন্ধ করা হয়েছে।';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo সার্ভারে প্লেব্যাক বন্ধ করা হয়েছে।';

  @override
  String siloPinTitle(String name) {
    return '$name-এর PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'আনলক করুন';

  @override
  String get siloPinRemember => 'এই ডিভাইসে PIN মনে রাখুন';

  @override
  String get siloPinWrong => 'PIN-টি সঠিক নয়।';

  @override
  String get siloPinLocked =>
      'অনেকবার ভুল PIN দেওয়া হয়েছে। পরে আবার চেষ্টা করুন।';

  @override
  String siloPinLockedWait(String wait) {
    return 'অনেকবার ভুল PIN দেওয়া হয়েছে। $wait পরে আবার চেষ্টা করুন।';
  }

  @override
  String get siloPinFailed => 'PIN যাচাই করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ট্রেলার',
      one: '$countটি ট্রেলার',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'ট্রেলার $number';
  }

  @override
  String get subtitled => 'সাবটাইটেলযুক্ত';

  @override
  String get rommAccount => 'RomM অ্যাকাউন্ট';

  @override
  String get rommAccountIntro =>
      'আপনার নিজের RomM লাইব্রেরি থেকে খেলতে এবং সেভগুলো RomM-এ সংরক্ষণ করতে আপনার RomM অ্যাকাউন্ট লিঙ্ক করুন।';

  @override
  String get rommLinkAccount => 'RomM অ্যাকাউন্ট লিঙ্ক করুন';

  @override
  String get rommLinkInstructions =>
      'আপনার অ্যাকাউন্ট লিঙ্ক করতে RomM-এ সাইন ইন করুন এবং এই কোডটি লিখুন।';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'আপনার ফোন দিয়ে QR কোডটি স্ক্যান করুন অথবা $url-এ যান';
  }

  @override
  String get rommOpen => 'RomM খুলুন';

  @override
  String get rommWaitingForApproval =>
      'RomM-এ কোডটি অনুমোদন করার অপেক্ষা করা হচ্ছে..।';

  @override
  String rommLinkedAs(String username) {
    return '$username হিসেবে লিংক করা আছে';
  }

  @override
  String get rommLinked => 'আপনার RomM অ্যাকাউন্ট লিঙ্ক করা হয়েছে।';

  @override
  String get rommUnlinkNote =>
      'আনলিঙ্ক করলে Moonfin আপনার RomM কী ব্যবহার করা বন্ধ করবে। সেখানকার API টোকেন থেকে না সরানো পর্যন্ত কী-টি RomM-এ রয়ে যাবে।';

  @override
  String get rommUnlink => 'আনলিঙ্ক করুন';

  @override
  String get rommLinkExpired =>
      'অনুমোদিত হওয়ার আগেই কোডটির মেয়াদ শেষ হয়ে গেছে। নতুন কোড পেতে আবার লিঙ্ক করুন।';

  @override
  String get rommLinkDenied =>
      'RomM-এ লিঙ্ক করার অনুরোধটি প্রত্যাখ্যান করা হয়েছে।';

  @override
  String get rommUnreachable =>
      'Moonfin RomM-এর সাথে সংযুক্ত হতে পারেনি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get rommNotAvailable => 'এই সার্ভারে কোনো RomM লাইব্রেরি নেই।';

  @override
  String get rommAccountLoadFailed => 'আপনার RomM অ্যাকাউন্ট লোড করা যায়নি।';

  @override
  String get reviews => 'রিভিউ';

  @override
  String get detailSectionReviews => 'রিভিউ';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিভিউ',
      one: '$countটি রিভিউ',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB-তে পড়ুন';

  @override
  String get addServerButtonSubtitle =>
      'ঠিকানা দিয়ে, অথবা Plex বা Emby Connect অ্যাকাউন্টের মাধ্যমে';

  @override
  String get addServerChooseHow => 'আপনি কীভাবে সংযোগ করতে চান তা বেছে নিন।';

  @override
  String get addServerAddressChoice =>
      'আপনার নেটওয়ার্কে বা অনলাইনে থাকা Jellyfin, Emby অথবা Silo';

  @override
  String get addServerPlexChoice =>
      'সার্ভারগুলো খুঁজে পেতে আপনার Plex অ্যাকাউন্ট ব্যবহার করুন';

  @override
  String get addServerAddressHelp =>
      'পোর্টসহ ঠিক সেই ঠিকানাটি লিখুন যেটি আপনি ব্রাউজারে খোলেন।';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby এবং Silo-এর সাথে কাজ করে। কোনো Plex ঠিকানা দিলে Plex সাইন ইন খুলবে।';

  @override
  String addServerChecking(String address) {
    return '$address যাচাই করা হচ্ছে';
  }

  @override
  String get addServerUnreachableDetail =>
      'ঠিকানা ও পোর্ট যাচাই করুন এবং সার্ভার চালু আছে কিনা দেখুন।';

  @override
  String get addServerFound => 'সার্ভার পাওয়া গেছে';

  @override
  String get addServerFoundNote =>
      'কে সাইন ইন করছেন তা নির্বাচন করতে এগিয়ে যান।';

  @override
  String get addServerUseDifferentAddress => 'অন্য ঠিকানা ব্যবহার করুন';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countজন শিল্পী',
      one: '$countজন শিল্পী',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি গান',
      one: '$countটি গান',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্লেলিস্ট',
      one: '$countটি প্লেলিস্ট',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বার প্লে',
      one: '$count বার প্লে',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'সব শিল্পী';

  @override
  String get libraryZToA => 'Z থেকে A';

  @override
  String get musicSortYear => 'বছর';

  @override
  String get musicFilter => 'ফিল্টার করুন';

  @override
  String get musicGenreFilterTitle => 'জনরা অনুযায়ী ফিল্টার';

  @override
  String get openAlbum => 'অ্যালবাম খুলুন';

  @override
  String get openPlaylist => 'প্লেলিস্ট খুলুন';

  @override
  String get allSongsAToZ => 'সব গান A থেকে Z';

  @override
  String get musicMix => 'মিক্স';

  @override
  String get musicMixEverything => 'সবকিছু';

  @override
  String get musicMixEverythingSubtitle => 'যেকোনো 300 গান';

  @override
  String get mostPlayed => 'সর্বাধিক চালানো';

  @override
  String get musicMixMostPlayedSubtitle => 'আপনার সেরা 100';

  @override
  String get musicMixFreshArrivals => 'নতুন সংযোজন';

  @override
  String get musicMixFreshArrivalsSubtitle => 'সর্বশেষ 100টি গান';

  @override
  String get musicMixRediscover => 'নতুন করে আবিষ্কার';

  @override
  String get musicMixRediscoverSubtitle => 'সম্প্রতি চালাননি এমন প্রিয়গুলো';

  @override
  String get musicSortMostAlbums => 'সর্বাধিক অ্যালবাম';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$total-এর মধ্যে $index নম্বর বই';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্রিয়',
      one: '$countটি প্রিয়',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z থেকে A';

  @override
  String get bookSortMostTitles => 'সর্বাধিক শিরোনাম';

  @override
  String get bookSurpriseMe => 'আমাকে চমকে দিন';

  @override
  String get bookShuffleAudiobooks => 'অডিওবুক শাফেল করুন';

  @override
  String get bookStartReading => 'পড়া শুরু করুন';

  @override
  String get bookOtherBooks => 'অন্যান্য বই';

  @override
  String get bookDiscoverSearchBooks => 'Open Library-তে অনুসন্ধান করুন';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox-এ অনুসন্ধান করুন';

  @override
  String get bookDiscoverFeatured => 'ফিচার্ড';

  @override
  String get bookReaderControlsAutoHide =>
      'কন্ট্রোল স্বয়ংক্রিয়ভাবে লুকিয়ে যাবে';

  @override
  String get bookReaderControlsStayVisible => 'কন্ট্রোল দৃশ্যমান থাকবে';

  @override
  String get settingsLivePreview => 'লাইভ প্রিভিউ';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen প্রিভিউতে দেখানো হয়';
  }

  @override
  String get settingsPreviewNotShown => 'প্রিভিউতে দেখানো হয় না';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'অ্যালবাম, শিল্পী ও অডিও প্লেলিস্ট সবগুলোই বন্ধ রয়েছে। কোনোটি দেখাতে সারিতে যান, $disabled-এর নিচে $group খুলুন এবং সেটি চালু করুন।';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'হোমে অ্যালবাম, শিল্পী বা অডিও প্লেলিস্ট দেখতে প্রথমে $setting চালু করুন। তারপর সারিতে যান, $disabled-এর নিচে $group খুলুন এবং যেকোনো একটি চালু করুন।';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'সংগ্রহ সারিটি বন্ধ করা আছে। এটি দেখাতে সারি অংশে যান, $disabled-এর অধীনে $group খুলুন এবং সেটি চালু করুন।';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'হোমে সংগ্রহ সারিটি দেখতে প্রথমে $setting চালু করুন। এরপর সারি অংশে যান, $disabled-এর অধীনে $group খুলুন এবং সেটি চালু করুন।';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'কিডস মোড এই সারিগুলো হোমে দেখায় না, তাই এই সেটিংস পরিবর্তনে হোমে কোনো বদল হবে না।';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return '$disabled-এর অধীনে সারি থেকে একটি সারি চালু করুন';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting চালু করুন, তারপর সারি থেকে একটি সারি চালু করুন';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode => 'কিডস মোড এটি হোমে দেখায় না';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'দেখানোর মতো কোনো মিউজিক নেই, তাই হোমে এই সারিগুলো দেখানো হয় না।';

  @override
  String get settingsPreviewRowsEmpty =>
      'এই সারিগুলোতে দেখানোর মতো কিছু নেই, তাই হোম এগুলো বাদ দিয়েছে।';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'দেখানোর মতো কোনো সংগ্রহ নেই, তাই হোমে এই সারিটি দেখানো হয় না।';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'এটি শুধু সারি অংশে যোগ করা একক সংগ্রহের সারিগুলোতে পরিবর্তন আনে। সংগ্রহ সারিটি আগের মতোই দেখাবে।';

  @override
  String get settingsPreviewSaved => 'সংরক্ষিত';

  @override
  String get smartSearch => 'স্মার্ট অনুসন্ধান';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr-এ স্মার্ট অনুসন্ধান';
  }

  @override
  String get calendar => 'ক্যালেন্ডার';

  @override
  String get showCalendarButton => 'ক্যালেন্ডার বোতাম দেখান';

  @override
  String get showCalendarButtonSubtitle =>
      'নেভিগেশন বারে আসন্ন পর্ব ও মুভির ক্যালেন্ডার দেখান';

  @override
  String get calendarFullCalendar => 'সম্পূর্ণ ক্যালেন্ডার';

  @override
  String get calendarUpcoming => 'আসন্ন';

  @override
  String get calendarRecentlyAired => 'সম্প্রতি প্রচারিত';

  @override
  String get calendarRemindMe => 'মনে করিয়ে দিন';

  @override
  String get calendarReminderSet => 'রিমাইন্ডার সেট হয়েছে';

  @override
  String get calendarReminderFailed => 'রিমাইন্ডার সংরক্ষণ করা যায়নি';

  @override
  String get calendarReadyToWatch => 'দেখার জন্য প্রস্তুত';

  @override
  String get calendarComingUpThisWeek => 'এই সপ্তাহে আসছে';

  @override
  String get calendarNothingUpcoming => 'আসন্ন কিছু নেই';

  @override
  String get calendarNothingRecent => 'সম্প্রতি কিছু সম্প্রচারিত হয়নি';

  @override
  String get calendarEmptyDay => 'এই দিনে কিছু নেই';

  @override
  String get calendarStartsIn => 'শুরু হতে বাকি';

  @override
  String get calendarUnitDays => 'দিন';

  @override
  String get calendarUnitHours => 'ঘণ্টা';

  @override
  String get calendarUnitMinutes => 'মিনিট';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String get calendarAllDay => 'সারা দিন';

  @override
  String get calendarBadgeSeriesPremiere => 'সিরিজের প্রথম পর্ব';

  @override
  String get calendarBadgeSeasonPremiere => 'নতুন সিজন';

  @override
  String get calendarBadgeSeasonFinale => 'ফিনালে';

  @override
  String get calendarBadgeMidseasonFinale => 'মিডসিজন ফিনালে';

  @override
  String get calendarBadgeSeriesFinale => 'সিরিজের শেষ পর্ব';

  @override
  String get calendarBadgeNew => 'নতুন';

  @override
  String get calendarStatusInLibrary => 'লাইব্রেরিতে আছে';

  @override
  String get calendarNotMonitored => 'মনিটর হচ্ছে না';

  @override
  String get calendarMovieDetails => 'মুভির বিবরণ';

  @override
  String get calendarProblemAdminsOnly =>
      'এই সার্ভারে ক্যালেন্ডারটি শুধু অ্যাডমিনদের জন্য সীমাবদ্ধ।';

  @override
  String get calendarProblemNeedsSeerr =>
      'ক্যালেন্ডার লোড হওয়ার আগে একজন অ্যাডমিনের Moonfin-এর মাধ্যমে Seerr-এ সাইন ইন করা প্রয়োজন।';

  @override
  String get calendarProblemNotConfigured =>
      'এখনো কোনো Sonarr বা Radarr সার্ভার যুক্ত নেই।';

  @override
  String get calendarProblemFailed => 'ক্যালেন্ডার লোড করা যায়নি।';

  @override
  String get calendarSettingsSubtitle =>
      'ক্যালেন্ডারের স্টাইল, ফিল্টার ও অ্যাকশন';

  @override
  String get calendarSettingsView => 'দেখুন';

  @override
  String get calendarSettingsStyle => 'ক্যালেন্ডারের স্টাইল';

  @override
  String get calendarSettingsStyleDescription =>
      'ক্যালেন্ডার বোতামে চাপলে যা খুলবে। দুটি ক্ষেত্রেই এক চাপে পুরো মাস দেখা যাবে।';

  @override
  String get calendarSettingsStyleAgenda => 'অ্যাজেন্ডা';

  @override
  String get calendarSettingsStyleCountdown => 'কাউন্টডাউন';

  @override
  String get calendarSettingsWeekStart => 'সপ্তাহ শুরুর দিন';

  @override
  String get calendarSettingsWhatShows => 'যা দেখানো হবে';

  @override
  String get calendarSettingsScope => 'দেখান';

  @override
  String get calendarSettingsScopeDescription =>
      'আমার সিরিজ কেবল আপনার প্রিয় বা দেখা শুরু করা সিরিজগুলোই দেখায়';

  @override
  String get calendarSettingsScopeEverything => 'সবকিছু';

  @override
  String get calendarSettingsScopeMyShows => 'আমার সিরিজ';

  @override
  String get calendarSettingsUnmonitored => 'আনমনিটরড আইটেম অন্তর্ভুক্ত করুন';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr ও Radarr-এ ডাউনলোডের জন্য সেট না করা পর্ব ও মুভিও তালিকায় রাখুন';

  @override
  String get calendarSettingsSpecials => 'বিশেষ';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'সিজন 0-এর পর্ব, যেমন অতিরিক্ত কনটেন্ট ও ছুটির দিনের বিশেষ পর্ব';

  @override
  String get calendarSettingsBadges => 'প্রিমিয়ার ও ফিনালে ট্যাগ';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'প্রিমিয়ার, ফিনালে ও নতুন সিজন চিহ্নিত করুন';

  @override
  String get calendarSettingsColorBy => 'রঙের ভিত্তি';

  @override
  String get calendarSettingsColorByDescription =>
      'ধরন দেখে পর্ব ও মুভি আলাদা করা যায়। স্থিতি দেখায় আপনার লাইব্রেরিতে কী আছে, কী আসছে বা কী অনুপস্থিত।';

  @override
  String get calendarSettingsColorByType => 'টাইপ';

  @override
  String get calendarSettingsImageType => 'কার্ডের ছবি';

  @override
  String get calendarSettingsImageTypeDescription =>
      'কাউন্টডাউন সারির আর্টওয়ার্ক';

  @override
  String get calendarSettingsSpoilerSafe => 'স্পয়লারমুক্ত';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'যেসব সিরিজে আপনি পিছিয়ে আছেন, সেগুলোর পর্বের শিরোনাম ও স্থিরচিত্র লুকিয়ে রাখুন';

  @override
  String get calendarSettingsActions => 'কর্ম';

  @override
  String get calendarSettingsSelectAction => 'কোনো আইটেম নির্বাচন করলে';

  @override
  String get calendarSettingsSelectActionDescription =>
      'আপনার লাইব্রেরিতে আগে থেকেই থাকা কোনো কিছুতে OK বা ট্যাপ করলে কী হবে';

  @override
  String get calendarSettingsSelectDetails => 'বিবরণ খুলুন';

  @override
  String get calendarSettingsSelectPlay => 'লাইব্রেরিতে থাকলে চালান';

  @override
  String get calendarSettingsRequestButton => 'অনুরোধ বোতাম';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'অনুপস্থিত মুভি ও সিজনে Seerr অনুরোধ বোতাম দেখান';

  @override
  String get calendarSettingsReminders => 'রিমাইন্ডার';

  @override
  String get calendarSettingsRemindersSubtitle =>
      '\'মনে করিয়ে দিন\' দেখান, যা কোনো টাইটেল আপনার লাইব্রেরিতে এলে নোটিফিকেশন পাঠায়';

  @override
  String get calendarRowSeeAll => '‘সব দেখুন’ কার্ড';

  @override
  String get calendarRowSeeAllSubtitle =>
      'আসন্ন সারির শেষে ক্যালেন্ডার খোলার একটি কার্ড যোগ করুন';

  @override
  String get showNextAirDate => 'শেষে পরবর্তী সম্প্রচারের তারিখ';

  @override
  String get showNextAirDateSubtitle =>
      'পরবর্তী পর্ব এখনও আপনার লাইব্রেরিতে না থাকলে, পর্বের শেষের কার্ডে সেটি কবে প্রচারিত হবে তা দেখাবে';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours আনলক হয়েছে';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $count বার চাপুন',
      one: 'আর $count বার চাপুন',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $count বার ট্যাপ করুন',
      one: 'আর $count বার ট্যাপ করুন',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'প্লে করুন';

  @override
  String get afterHoursLeaderboards => 'লিডারবোর্ড';

  @override
  String get afterHoursTop3 => 'শীর্ষ 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server-এর স্কোর';
  }

  @override
  String get afterHoursScoresOnDevice => 'এই ডিভাইসের স্কোর';

  @override
  String get afterHoursGameOver => 'গেম ওভার';

  @override
  String afterHoursNewRank(int rank) {
    return 'বোর্ডে নতুন #$rank অবস্থান';
  }

  @override
  String get afterHoursPlayAgain => 'আবার খেলুন';

  @override
  String get afterHoursBackToArcade => 'আর্কেডে ফিরে যান';

  @override
  String get afterHoursArcade => 'আর্কেড';

  @override
  String get afterHoursLandscapeNote => 'খেলার সময় ল্যান্ডস্কেপ মোডে ঘুরবে';

  @override
  String get afterHoursTouch => 'টাচ';

  @override
  String get afterHoursNewTag => 'নতুন';

  @override
  String get afterHoursNoScores => 'এখনও কোনো স্কোর নেই';

  @override
  String get afterHoursPerfect => 'নিখুঁত';

  @override
  String get afterHoursBoxSet => 'বক্স সেট';

  @override
  String get afterHoursBufferRun => 'বাফার রান';

  @override
  String get afterHoursBufferRunGenre => 'গ্র্যাভিটি ফ্লিপসহ এন্ডলেস রানার';

  @override
  String get afterHoursBufferRunPitch =>
      'লোডিং স্ক্রিনের দৌড়বিদ অবশেষে যাওয়ার একটা জায়গা পেল। ডাবল জাম্প করলেই মাধ্যাকর্ষণ তাকে উল্টে ছাদে পাঠিয়ে দেয়।';

  @override
  String get afterHoursBufferRunRemote =>
      'OK-এ লাফ, শূন্যে আবার চাপলে দিক বদলায়। নিচে স্লাইড। ছাদে উপরে ও নিচে উল্টে যায়।';

  @override
  String get afterHoursBufferRunTouch =>
      'লাফাতে ট্যাপ, উল্টাতে শূন্যে আবার। স্লাইড করতে যে পাশে আছেন সেদিকে সোয়াইপ করুন।';

  @override
  String get afterHoursFastForward => 'ফাস্ট ফরোয়ার্ড';

  @override
  String get afterHoursFastForwardGenre => 'তিন-লেনের রানার';

  @override
  String get afterHoursFastForwardPitch =>
      'তিনটি লবি করিডোর ধরে এক দৌড়। নিচু বাধাগুলো লাফিয়ে পার হন, আর মনে রাখবেন পপকর্ন কার্ট কারও জন্য সরে না।';

  @override
  String get afterHoursFastForwardRemote =>
      'উপরে ও নিচে চেপে লেন বদলান। OK চাপলে লাফ দেবে।';

  @override
  String get afterHoursFastForwardTouch =>
      'লেন বদলাতে উপরে বা নিচে সোয়াইপ করুন। লাফাতে ট্যাপ করুন।';

  @override
  String get afterHoursCableCrawl => 'কেবল ক্রল';

  @override
  String get afterHoursCableCrawlGenre => 'গ্রিড ক্রলার';

  @override
  String get afterHoursCableCrawlPitch =>
      'টিভি ক্যাবিনেটের পেছন দিয়ে HDMI কেবল চালিয়ে সিগন্যালে যুক্ত করুন। প্রতিটি বারে এটি আরও লম্বা হয়।';

  @override
  String get afterHoursCableCrawlRemote =>
      'তীরচিহ্নে দিক বদলান। কেবল কখনও থামে না।';

  @override
  String get afterHoursCableCrawlTouch => 'ঘুরতে সোয়াইপ করুন।';

  @override
  String get afterHoursCaseStack => 'কেস স্ট্যাক';

  @override
  String get afterHoursCaseStackGenre => 'এক-বাটনের স্ট্যাকার';

  @override
  String get afterHoursCaseStackPitch =>
      'আপনার লাইব্রেরির একেকটি Blu-ray কেস দিয়ে তাকের সমান উঁচু টাওয়ার তৈরি করুন। কিনারা থেকে যা বেরিয়ে থাকে তা কেটে ফেলা হয়, তাই একদম নিখুঁতভাবে বসান।';

  @override
  String get afterHoursCaseStackRemote => 'OK চাপলে কেস নিচে পড়বে।';

  @override
  String get afterHoursCaseStackTouch => 'ফেলতে যেকোনো জায়গায় ট্যাপ করুন।';

  @override
  String get afterHoursPixelPurge => 'পিক্সেল পার্জ';

  @override
  String get afterHoursPixelPurgeGenre => 'প্যাডেল ব্রেকার';

  @override
  String get afterHoursPixelPurgePitch =>
      'খারাপ এনকোডের কারণে ছবিটি ব্লকি আর্টিফ্যাক্টে ভরে গেছে, যা প্রতি সেকেন্ডে একটু একটু করে নিচে নামছে। সিক বারে পৌঁছানোর আগেই প্লে বোতাম বাউন্স করিয়ে সেগুলো পরিষ্কার করুন।';

  @override
  String get afterHoursPixelPurgeRemote =>
      'বাম ও ডান বোতামে স্ক্রাবার সরান। বল নিজেই ছুটবে।';

  @override
  String get afterHoursPixelPurgeTouch => 'স্ক্রাবার সরাতে ড্র্যাগ করুন।';

  @override
  String get afterHoursHowToPlay => 'কীভাবে খেলবেন';

  @override
  String get afterHoursStart => 'শুরু';

  @override
  String get afterHoursBackToGame => 'গেমে ফিরে যান';

  @override
  String get afterHoursEnemies => 'শত্রু';

  @override
  String get afterHoursObstacles => 'বাধা';

  @override
  String get afterHoursPowerups => 'পাওয়ারআপ';

  @override
  String get afterHoursCastShieldLine => 'একটি আঘাত সামলানোর ঢাল।';

  @override
  String get afterHoursCastPointsLine => 'প্রতিটি 25 পয়েন্ট।';

  @override
  String get afterHoursCastLagBat => 'ল্যাগ বাদুড়';

  @override
  String get afterHoursCastLagBatLine =>
      'মাথার উচ্চতায় ছুটে আসে। নিচ দিয়ে স্লাইড করুন।';

  @override
  String get afterHoursCastGremlin => 'স্ট্যাটিক গ্রেমলিন';

  @override
  String get afterHoursCastGremlinLine =>
      'মেঝে বা ছাদ ধরে আপনার দিকে লাফিয়ে আসে। লাফ দিন।';

  @override
  String get afterHoursCastCable => 'কেবল কয়েল';

  @override
  String get afterHoursCastCableLine =>
      'মেঝে বা ছাদে নিচু হয়ে থাকে। লাফ দিয়ে পেরোন।';

  @override
  String get afterHoursCastBanner => 'বাফারিং ব্যানার';

  @override
  String get afterHoursCastBannerLine =>
      'সাইনের নিচ দিয়ে স্লাইড করুন। অন্য পাশে এর খুঁটিই দেয়াল।';

  @override
  String get afterHoursCastSkipIntro => 'ইন্ট্রো এড়িয়ে যান';

  @override
  String get afterHoursCastSkipIntroLine =>
      '3 সেকেন্ডের ড্যাশ, যা সামনে যা পাবে গুঁড়িয়ে দেবে।';

  @override
  String get afterHoursCastPopcorn => 'পপকর্ন';

  @override
  String get afterHoursCastRollingReel => 'আলগা রিল';

  @override
  String get afterHoursCastRollingReelLine =>
      'আপনার লেনে দৌড়ের চেয়ে দ্রুত গড়িয়ে আসে। লাফ দিন।';

  @override
  String get afterHoursCastUsher => 'হল কর্মী';

  @override
  String get afterHoursCastUsherLine =>
      'আপনার দিকে হেঁটে এসে একবার লেন বদলায়।';

  @override
  String get afterHoursCastVelvetRope => 'ভেলভেট দড়ি';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'নিচু বাধা। লাফিয়ে পার হন বা লেন বদলান।';

  @override
  String get afterHoursCastPopcornCart => 'পপকর্ন কার্ট';

  @override
  String get afterHoursCastPopcornCartLine =>
      'অনেক উঁচু, লাফানো যাবে না। লেন বদলান।';

  @override
  String get afterHoursCastFrontRowPass => 'ফ্রন্ট রো পাস';

  @override
  String get afterHoursCastMagnet => 'চুম্বক';

  @override
  String get afterHoursCastMagnetLine => '8 সেকেন্ড সব লেনের টিকিট টেনে আনে।';

  @override
  String get afterHoursCastTicket => 'টিকিট';

  @override
  String get afterHoursCastBug => 'সিগন্যাল বাগ';

  @override
  String get afterHoursCastBugLine => 'যেকোনো দিকে ঘুরে বেড়ায়।';

  @override
  String get afterHoursCastTangle => 'তারের জট';

  @override
  String get afterHoursCastTangleLine => 'ধীরে আপনার প্লাগকে তাড়া করে।';

  @override
  String get afterHoursCastStatic => 'স্থির';

  @override
  String get afterHoursCastStaticLine => 'অচল ঘর। প্রতি 3য় সিগন্যালে 1টি আসে।';

  @override
  String get afterHoursCastBrick => 'পাওয়ার ব্রিক';

  @override
  String get afterHoursCastBrickLine => 'প্রতি 5ম সিগন্যালে 2×2 আকারের ব্লক।';

  @override
  String get afterHoursCastGhost => 'ঘোস্ট';

  @override
  String get afterHoursCastGhostLine =>
      '5 সেকেন্ড সীমা বাদে সবকিছুর ভেতর দিয়ে যান।';

  @override
  String get afterHoursCastSnip => 'ছাঁট';

  @override
  String get afterHoursCastSnipLine =>
      'বোনাস পয়েন্টের জন্য তার অর্ধেক কেটে দেয়।';

  @override
  String get afterHoursCastSignal => 'সিগন্যাল';

  @override
  String get afterHoursCastSignalLine => 'পয়েন্ট ও আরও 2টি অংশ যোগ হয়।';

  @override
  String get afterHoursCastShelfCat => 'তাকের বিড়াল';

  @override
  String get afterHoursCastShelfCatLine =>
      'কেস আসার সময় থাবা মারে, তাই সেটি দ্রুত স্লাইড করে।';

  @override
  String get afterHoursCastBluCase => 'Blu-ray কেস';

  @override
  String get afterHoursCastBluCaseLine =>
      'আপনার লাইব্রেরির শিরোনাম। বাড়তি অংশ কেটে ফেলা হয়।';

  @override
  String get afterHoursCastSteelbook => 'স্টিলবুক';

  @override
  String get afterHoursCastSteelbookLine =>
      'প্রতি 10ম কেস। অনেক দ্রুত স্লাইড করে।';

  @override
  String get afterHoursCastPerfect => 'নিখুঁত ড্রপ';

  @override
  String get afterHoursCastPerfectLine =>
      'একদম ঠিকমতো বসালে স্তূপ একটু চওড়া হয়।';

  @override
  String get afterHoursCastBoxSet => 'বক্স সেট';

  @override
  String get afterHoursCastBoxSetLine =>
      'টানা 3টি নিখুঁত ড্রপে এটি অনেক চওড়া হয়।';

  @override
  String get afterHoursCastDeadPixel => 'ডেড পিক্সেল';

  @override
  String get afterHoursCastDeadPixelLine =>
      'ভাঙা ব্লক থেকে পড়ে। ধরলে স্ক্রাবার ছোট হয়ে যায়।';

  @override
  String get afterHoursCastMacroblock => 'ম্যাক্রোব্লক';

  @override
  String get afterHoursCastMacroblockLine => '1 আঘাতেই পরিষ্কার হয়।';

  @override
  String get afterHoursCastKeyframe => 'কিফ্রেম';

  @override
  String get afterHoursCastKeyframeLine => '3টি আঘাতে ভাঙে ও পাওয়ারআপ ছাড়ে।';

  @override
  String get afterHoursCastHdrLine => '8 সেকেন্ড স্ক্রাবার দ্বিগুণ চওড়া থাকে।';

  @override
  String get afterHoursCastBufferNet => 'বাফার';

  @override
  String get afterHoursCastBufferNetLine =>
      'স্ক্রাবারের নিচে জাল, যা 1টি মিস বাঁচায়।';

  @override
  String get afterHoursBufferRunCardTouch =>
      'লাফাতে ট্যাপ, পাশ উল্টাতে শূন্যে আবার। স্লাইড করতে নিজের পাশের দিকে সোয়াইপ করুন।';

  @override
  String get afterHoursPixelPurgeCardRemote => 'বাম ও ডান চেপে স্ক্রাবার সরান।';

  @override
  String get remoteMediaNotificationTitle => 'রিমোট প্লেব্যাক নোটিফিকেশন';

  @override
  String get remoteMediaNotificationSubtitle =>
      'অন্য ডিভাইসে দেখার সময় সিস্টেম মিডিয়া নিয়ন্ত্রণ দেখান';

  @override
  String get remoteActivityWatching => 'Moonfin-এ দেখছেন';

  @override
  String get remoteActivityListening => 'Moonfin-এ শুনছেন';

  @override
  String get clickpadSeeking => 'ক্লিকপ্যাড সিকিং অনুমতি দিন';

  @override
  String get clickpadSeekingDescription =>
      'বাম, ডান ও টাচপ্যাড সোয়াইপে কখন সিক করা যাবে। অন্যথায় প্রথমটিতে শুধু নিয়ন্ত্রণগুলো দেখাবে।';

  @override
  String get clickpadSeekingControlsVisible => 'নিয়ন্ত্রণ দেখানো অবস্থায়';

  @override
  String get clickpadSeekingPausedOnly => 'শুধু বিরতি অবস্থায়';

  @override
  String get topNavbarStyle => 'টপ বার স্টাইল';

  @override
  String get topNavbarStyleClassic => 'ক্লাসিক';

  @override
  String get topNavbarStyleTabline => 'ট্যাবলাইন';

  @override
  String get topNavbarStyleAtlas => 'অ্যাটলাস';

  @override
  String get topNavbarStyleClassicHint => 'স্ট্যান্ডার্ড বার';

  @override
  String get topNavbarStyleTablineHint =>
      'আন্ডারলাইনসহ টেক্সট ট্যাব, কোনো পিল নেই';

  @override
  String get topNavbarStyleAtlasHint =>
      'ট্যাবগুলোতে শর্টকাট ও আর্টওয়ার্কসহ প্যানেল খোলে';

  @override
  String get sidebarStyle => 'সাইডবার স্টাইল';

  @override
  String get sidebarStyleClassic => 'ক্লাসিক';

  @override
  String get sidebarStyleReel => 'রিল';

  @override
  String get sidebarStyleMosaic => 'মোজাইক';

  @override
  String get sidebarStyleClassicHint => 'স্ট্যান্ডার্ড সাইডবার';

  @override
  String get sidebarStyleReelHint => 'গন্তব্য বদলানোর ঘূর্ণায়মান হুইল';

  @override
  String get sidebarStyleMosaicHint =>
      'লাইব্রেরির আর্টওয়ার্কসহ টাইলসের প্যানেল';

  @override
  String navContinueIn(String section) {
    return '$section-এ চালিয়ে যান';
  }

  @override
  String navFeatured(String title) {
    return 'ফিচার্ড: $title';
  }

  @override
  String get navOpenMenu => 'মেনু খুলুন';

  @override
  String get navReelSwipeHint => 'ঘোরাতে সোয়াইপ করুন, যেতে মাঝে ট্যাপ করুন';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'যেহেতু আপনি $genres পছন্দ করেন';
  }

  @override
  String get siloSectionBecauseYouWatched => 'যেহেতু আপনি দেখেছেন';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'যেহেতু আপনি $title দেখেছেন';
  }

  @override
  String get siloSectionForYou => 'আপনার জন্য';

  @override
  String get siloSectionHiddenGems => 'লুকানো রত্ন';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'আপনার লাইব্রেরিতে উচ্চ রেটিংপ্রাপ্ত';

  @override
  String get siloSectionNextInYourSeries => 'আপনার সিরিজের পরবর্তী পর্ব';

  @override
  String get siloSectionPickedFromYourHistory => 'আপনার ইতিহাস থেকে বাছাই';

  @override
  String get siloSectionPopularOnServer => 'এই সার্ভারে জনপ্রিয়';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'আপনার মতো প্রোফাইলগুলো যা উপভোগ করেছে';

  @override
  String get siloSectionRandomPicks => 'বিবিধ বাছাই';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'সম্প্রতি যোগ করা অডিওবুক';

  @override
  String get siloSectionRecentlyAddedEbooks => 'সম্প্রতি যোগ করা ই-বুক';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library-এ সম্প্রতি যোগ করা';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'সম্প্রতি যোগ করা মাঙ্গা';

  @override
  String get siloSectionRecentlyAddedMovies => 'সম্প্রতি যোগ করা মুভি';

  @override
  String get siloSectionRecentlyAddedTv => 'সম্প্রতি যোগ করা টিভি শো';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'সম্প্রতি প্রকাশিত অডিওবুক';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'সম্প্রতি প্রকাশিত ই-বুক';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library-এ সম্প্রতি প্রকাশিত পর্ব';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library-এ সম্প্রতি প্রকাশিত';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'সম্প্রতি প্রকাশিত মাঙ্গা';

  @override
  String get siloSectionRecentlyReleasedMovies => 'সম্প্রতি মুক্তিপ্রাপ্ত মুভি';

  @override
  String get siloSectionRecommendedForYou => 'আপনার জন্য সুপারিশকৃত';

  @override
  String get siloSectionReturningShows => 'ফিরে আসা শো';

  @override
  String get siloSectionSeasonalChristmasClassics => 'বড়দিনের ক্লাসিক';

  @override
  String get siloSectionSeasonalChristmasComedies => 'বড়দিনের কমেডি';

  @override
  String get siloSectionSeasonalChristmasFamily => 'পারিবারিক বড়দিন';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'বড়দিনের প্রিয় তালিকা';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark ক্রিসমাস';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'বড়দিনের রোমান্টিক কমেডি';

  @override
  String get siloSectionSeasonalEasterFaith => 'ইস্টারের গল্প';

  @override
  String get siloSectionSeasonalEasterFamily => 'ইস্টার মুভি';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'পরিবারের প্রিয় তালিকা';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'পারিবারিক মুভি নাইট';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'অ্যানিমেটেড হ্যালোউইন';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'পারিবারিক হ্যালোইন';

  @override
  String get siloSectionSeasonalHalloweenFavorites =>
      'হ্যালোইনের প্রিয় তালিকা';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'হ্যালোইন হরর';

  @override
  String get siloSectionSeasonalHalloweenTv => 'হ্যালোইন টিভি';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'নববর্ষের মুভি';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'শনিবার সকালের কার্টুন';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'শনিবার সকালের প্রিয় তালিকা';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-এর দশকের শনিবারের সকাল';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'আইরিশ মুভি';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'আইরিশ টিভি';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'গ্রীষ্মের ব্লকবাস্টার';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'গ্রীষ্মের ক্লাসিক মুভি';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'গ্রীষ্মের নস্টালজিয়া';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'থ্যাঙ্কসগিভিং মুভি';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'মন ভালো করা প্রিয় তালিকা';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'ভ্যালেন্টাইনস ডের প্রিয় তালিকা';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'চিরায়ত প্রেমের গল্প';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'রোমান্টিক ড্রামা';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'ভ্যালেন্টাইনস ডের রোম-কম';

  @override
  String get siloSectionSeasonalPicks => 'মৌসুমি বাছাই';

  @override
  String siloSectionTopGenre(String genre) {
    return 'সেরা $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'আজকের সেরা বাছাই';

  @override
  String get siloSectionTopRated => 'সর্বোচ্চ রেটিংপ্রাপ্ত';

  @override
  String get siloSectionTopRatedMovies => 'সর্বোচ্চ রেটিংপ্রাপ্ত মুভি';

  @override
  String get siloSectionTopRatedTv => 'সর্বোচ্চ রেটিংপ্রাপ্ত টিভি';

  @override
  String get siloSectionTrendingOnServer => 'সার্ভারে ট্রেন্ডিং';

  @override
  String get siloSectionTrendingThisWeek => 'এই সপ্তাহের ট্রেন্ডিং';

  @override
  String get recordingsScopeMine => 'আমার';

  @override
  String get recordingsScopeEveryone => 'সবার';

  @override
  String get myRecordings => 'আমার রেকর্ডিং';

  @override
  String get myRecordingsEmpty =>
      'আপনার নির্ধারিত রেকর্ডিংগুলো এখানে দেখা যাবে।';

  @override
  String get addToMyRecordings => 'আমার রেকর্ডিংয়ে যোগ করুন';

  @override
  String get addedToMyRecordings => 'আমার রেকর্ডিংয়ে যোগ করা হয়েছে';

  @override
  String get addSeriesToMyRecordings => 'আমার রেকর্ডিংয়ে সিরিজটি যোগ করুন';

  @override
  String ownerRecordingOne(String name) {
    return '$name এটি রেকর্ড করছেন';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first এবং $second এটি রেকর্ড করছেন';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আরও $countজন ব্যবহারকারী এটি রেকর্ড করছেন',
      one: 'আরও $countজন ব্যবহারকারী এটি রেকর্ড করছেন',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name-ও এটির জন্য অপেক্ষা করছেন';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first এবং $second-ও এটির জন্য অপেক্ষা করছেন';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আরও $countজন ব্যবহারকারী এটির অপেক্ষায় আছেন',
      one: 'আরও $countজন ব্যবহারকারী এটির অপেক্ষায় আছেন',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name-এর \'আমার রেকর্ডিং\'-এও এটি রয়েছে। বাতিল করলে সবার জন্য এটি বন্ধ হয়ে যাবে।';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first এবং $second-এর \'আমার রেকর্ডিং\'-এও এটি রয়েছে। বাতিল করলে সবার জন্য এটি বন্ধ হয়ে যাবে।';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'আরও $countজন ব্যবহারকারীর ‘আমার রেকর্ডিং’-এও এটি আছে। বাতিল করলে সবার জন্যই এটি বন্ধ হয়ে যাবে।',
      one:
          'আরও $countজন ব্যবহারকারীর ‘আমার রেকর্ডিং’-এও এটি আছে। বাতিল করলে সবার জন্যই এটি বন্ধ হয়ে যাবে।',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name-এর ‘আমার রেকর্ডিং’-এও এটি আছে। মুছে ফেললে সবার জন্য এটি মুছে যাবে।';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first এবং $second-এর ‘আমার রেকর্ডিং’-এও এটি আছে। মুছে ফেললে সবার জন্য এটি মুছে যাবে।';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'আরও $countজন ব্যবহারকারীর ‘আমার রেকর্ডিং’-এও এটি আছে। মুছে ফেললে সবার কাছ থেকেই এটি সরে যাবে।',
      one:
          'আরও $countজন ব্যবহারকারীর ‘আমার রেকর্ডিং’-এও এটি আছে। মুছে ফেললে সবার কাছ থেকেই এটি সরে যাবে।',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'রাখা';

  @override
  String get sharedCancelForEveryone => 'সবার জন্য বাতিল করুন';

  @override
  String get sharedDeleteForEveryone => 'সবার জন্য মুছে ফেলুন';

  @override
  String get sharedSeriesChange =>
      'অন্য ব্যবহারকারীরাও এই সিরিজটি রেকর্ড করেন। পরিবর্তনগুলো সবার জন্য প্রযোজ্য হবে।';

  @override
  String get sharedKeepAsIs => 'অপরিবর্তিত রাখুন';

  @override
  String get sharedChangeForEveryone => 'সবার জন্য পরিবর্তন করুন';

  @override
  String get showOriginalTitle => 'মূল শিরোনাম দেখান';

  @override
  String get showOriginalTitleDetailsDescription =>
      'স্থানীয় শিরোনাম থেকে আলাদা হলে বিস্তারিত পেজে মূল শিরোনাম দেখান';

  @override
  String get showOriginalTitleLibraryDescription =>
      'স্থানীয় শিরোনাম থেকে আলাদা হলে লাইব্রেরির আইটেমগুলোতে মূল শিরোনাম দেখান';

  @override
  String get originalTitleModeOff => 'বন্ধ';

  @override
  String get originalTitleModeReplace => 'মূল শিরোনাম দেখান';

  @override
  String get originalTitleModeSubtitle => 'শিরোনামের নিচে দেখান';

  @override
  String get originalTitleModeParentheses => 'বন্ধনীতে দেখান';

  @override
  String get readerLayoutSingle => 'একক';

  @override
  String get readerLayoutTwoPage => 'দুই পৃষ্ঠা';

  @override
  String get readerLayoutVertical => 'উল্লম্ব';

  @override
  String get readerRightToLeft => 'ডান থেকে বামে (মাঙ্গা)';

  @override
  String get readerLeftToRight => 'বাম থেকে ডানে';

  @override
  String get readerThumbnails => 'থাম্বনেইল';

  @override
  String get readerHighlight => 'হাইলাইট করুন';

  @override
  String get readerHighlightSaved => 'হাইলাইট সংরক্ষণ করা হয়েছে';

  @override
  String get readerTextSelected => 'টেক্সট নির্বাচিত';

  @override
  String get readerSearchInDocument => 'ডকুমেন্টে অনুসন্ধান করুন';

  @override
  String get readerContents => 'বিষয়বস্তু';

  @override
  String get readerHighlights => 'হাইলাইট';

  @override
  String get readerNoHighlights => 'এখনও কোনো হাইলাইট নেই';

  @override
  String get readerSettings => 'পড়ার সেটিংস';

  @override
  String get readerThemeOriginal => 'আসল';

  @override
  String get readerThemePaper => 'কাগজ';

  @override
  String get readerThemeQuiet => 'শান্ত';

  @override
  String get readerThemeCalm => 'শান্ত';

  @override
  String get readerThemeNight => 'রাত';

  @override
  String get readerFontSystem => 'সিস্টেম';

  @override
  String get readerFontSerif => 'সেরিফ';

  @override
  String get readerFontSans => 'স্যান্স';

  @override
  String get readerFontMono => 'মোনো';

  @override
  String get readerJustify => 'জাস্টিফাই';

  @override
  String get readerBold => 'বোল্ড';

  @override
  String get readerScroll => 'স্ক্রল';

  @override
  String get readerInvertColors => 'রঙ উল্টে দিন';

  @override
  String get readerMarkRead => 'পড়া হয়েছে হিসেবে চিহ্নিত করুন';

  @override
  String get readerReload => 'রিলোড করুন';

  @override
  String get readerFontBook => 'বই';

  @override
  String get readerLinkFailed => 'এই লিংকটি খোলা যায়নি';

  @override
  String get readerFitPage => 'পৃষ্ঠায় ফিট';

  @override
  String get readerFitWidth => 'প্রস্থে ফিট';

  @override
  String get readerFitHeight => 'উচ্চতায় ফিট';

  @override
  String get readerZoom => 'জুম';

  @override
  String get readerReadNextIssue => 'পরবর্তী সংখ্যা পড়ুন';

  @override
  String get readerPdfWrongPassword => 'এই পাসওয়ার্ড দিয়ে PDF-টি খোলা যায়নি';

  @override
  String get shufflePickBadge => 'বাছাইয়ে সাহায্য করুন';

  @override
  String shufflePickProgress(int current, int total) {
    return 'প্রশ্ন $current/$total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current/$total';
  }

  @override
  String get shufflePickYourAnswers => 'আপনার উত্তরগুলো';

  @override
  String get shufflePickChange => 'বদলান';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'প্রশ্ন $number';
  }

  @override
  String get shufflePickTypeTitle => 'মুভি নাকি সিরিজ?';

  @override
  String get shufflePickTypeSub => 'একটি বেছে নিন, অথবা যেকোনোটি রাখুন।';

  @override
  String get shufflePickMovie => 'মুভি';

  @override
  String get shufflePickShow => 'সিরিজ';

  @override
  String get shufflePickEither => 'যেকোনোটি';

  @override
  String get shufflePickAnythingGoes => 'সবই চলবে';

  @override
  String get shufflePickMovieOrShow => 'মুভি বা সিরিজ';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি মুভি',
      one: '$countStringটি মুভি',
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
      other: '$countStringটি সিরিজ',
      one: '$countStringটি সিরিজ',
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
      other: '$countStringটি টাইটেল',
      one: '$countStringটি টাইটেল',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'কোন লাইব্রেরি?';

  @override
  String get shufflePickLibrarySubMovies =>
      'শুধু মুভি আছে এমন লাইব্রেরিগুলো দেখানো হচ্ছে।';

  @override
  String get shufflePickLibrarySubShows =>
      'শুধু সিরিজ আছে এমন লাইব্রেরিগুলো দেখানো হচ্ছে।';

  @override
  String get shufflePickLibrarySubBoth =>
      'শুধু মুভি বা সিরিজ আছে এমন লাইব্রেরিগুলো দেখানো হচ্ছে।';

  @override
  String get shufflePickAllLibraries => 'সব লাইব্রেরি';

  @override
  String get shufflePickGenreTitle => 'কোনো নির্দিষ্ট জনরা পছন্দ?';

  @override
  String get shufflePickGenreSub => 'একটি বেছে নিন, অথবা খোলা রাখুন।';

  @override
  String get shufflePickAnyGenre => 'যেকোনো জনরা';

  @override
  String get shufflePickTimeTitle => 'আপনার হাতে কতটা সময় আছে?';

  @override
  String get shufflePickTimeSub =>
      'শুধু এই সময়ের মধ্যেই দেখা যাবে এমন মুভি বাছাই করব।';

  @override
  String get shufflePickTimeShort => '90 মিনিটের কম';

  @override
  String get shufflePickTimeShortHint => 'ঝটপট কিছু';

  @override
  String get shufflePickTimeNormal => 'প্রায় 2 ঘণ্টা';

  @override
  String get shufflePickTimeNormalHint => 'সাধারণ একটি মুভি নাইট';

  @override
  String get shufflePickTimeLong => 'এপিক';

  @override
  String get shufflePickTimeLongHint => 'দীর্ঘ মুভিও চলবে';

  @override
  String get shufflePickDoesntMatter => 'যেকোনোটি চলবে';

  @override
  String get shufflePickAnyLength => 'যেকোনো দৈর্ঘ্যের';

  @override
  String get shufflePickSeenTitle => 'আগে দেখেছেন কি?';

  @override
  String get shufflePickSeenSub =>
      'নতুন কিছু দেখুন, অথবা পুরোনো কোনো প্রিয়তে ফিরে যান।';

  @override
  String get shufflePickSomethingNew => 'নতুন কিছু';

  @override
  String get shufflePickSomethingNewHint => 'এখনো দেখা হয়নি';

  @override
  String get shufflePickRewatch => 'আবার দেখা';

  @override
  String get shufflePickRewatchHint => 'পুরোনো কোনো প্রিয়';

  @override
  String get shufflePickSeenOrNot => 'দেখা বা অদেখা';

  @override
  String get shufflePickProgressTitle =>
      'নতুন কিছু শুরু করবেন, নাকি দেখা চালিয়ে যাবেন?';

  @override
  String get shufflePickProgressSub =>
      'নতুন কোনো সিরিজ শুরু করুন, অথবা আগেরটি চালিয়ে যান।';

  @override
  String get shufflePickStartNew => 'নতুন কিছু শুরু করুন';

  @override
  String get shufflePickStartNewHint => 'যে সিরিজগুলো এখনো শুরু করেননি';

  @override
  String get shufflePickKeepWatching => 'দেখা চালিয়ে যান';

  @override
  String get shufflePickKeepWatchingHint =>
      'যেখানে থামিয়েছিলেন সেখান থেকে শুরু করুন';

  @override
  String get shufflePickNewOrStarted => 'নতুন বা শুরু করা';

  @override
  String get shufflePickSurprise => 'চমকে দিন';

  @override
  String get shufflePickPicked => 'আপনার জন্য বাছাই করা';

  @override
  String get shufflePickClosest => 'সবচেয়ে কাছাকাছি মিল';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'সব উত্তরের সাথে কিছু মেলেনি, তাই এই বাছাইয়ে আপনার $answers উত্তরগুলো বাদ দেওয়া হয়েছে।',
      one:
          'সব উত্তরের সাথে কিছু মেলেনি, তাই এই বাছাইয়ে আপনার $answers উত্তরগুলো বাদ দেওয়া হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'আগে দেখা';

  @override
  String get shufflePickRelaxProgress => 'নতুন বা শুরু করা';

  @override
  String get shufflePickRelaxTime => 'সময়';

  @override
  String get shufflePickRelaxGenre => 'জনরা';

  @override
  String get shufflePickRelaxLibrary => 'লাইব্রেরি';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first এবং $second';
  }

  @override
  String get shufflePickMoreInfo => 'আরও তথ্য';

  @override
  String get shufflePickNotThisOne => 'এটি নয়';

  @override
  String get shufflePickShuffleAgain => 'আবার শাফেল করুন';

  @override
  String get shufflePickStartOver => 'নতুন করে শুরু করুন';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalStringটি মিলের মধ্যে পছন্দ $current',
      one: '$totalStringটি মিলের মধ্যে পছন্দ $current',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'এগুলোও মানাবে';

  @override
  String get shufflePickInProgress => 'দেখা চলছে';

  @override
  String get shufflePickNothing => 'বাছাই করার মতো কিছু নেই';

  @override
  String get shufflePickLoadFailed => 'সার্ভার থেকে লোড করা যায়নি।';

  @override
  String get subtitleSyncTitle => 'অডিওর সাথে সিঙ্ক করুন';

  @override
  String get subtitleSyncAction => 'সিঙ্ক করুন';

  @override
  String get subtitleSyncReset => 'টাইমিং রিসেট করুন';

  @override
  String get subtitleSyncOriginalTiming => 'মূল টাইমিং';

  @override
  String get subtitleSyncHint =>
      'সার্ভার অডিও শুনে সাবটাইটেল মিলিয়ে দেয়। বড় ভিডিওতে এতে কয়েক মিনিট সময় লাগতে পারে।';

  @override
  String get subtitleSyncQueued => 'সার্ভারের অপেক্ষায়';

  @override
  String get subtitleSyncAnalyzing => 'অডিও শোনা হচ্ছে';

  @override
  String get subtitleSyncMatching => 'সাবটাইটেল মেলানো হচ্ছে';

  @override
  String get subtitleSyncAlreadySynced =>
      'সাবটাইটেল আগে থেকেই অডিওর সাথে মিলে আছে।';

  @override
  String get subtitleSyncNoMatch =>
      'এই সাবটাইটেল অডিওর সাথে মিলছে না। সম্ভবত এটি অন্য কোনো রিলিজের।';

  @override
  String get subtitleSyncNoAudio => 'সার্ভার এই ভিডিওর অডিও পড়তে পারছে না।';

  @override
  String get subtitleSyncUnavailable =>
      'সার্ভার এখন সাবটাইটেল সিঙ্ক করতে পারছে না। পরে আবার চেষ্টা করুন।';

  @override
  String get subtitleSyncChanged =>
      'সিঙ্ক করার সময় সাবটাইটেল বদলে গেছে। আবার চেষ্টা করুন।';

  @override
  String get subtitleSyncFailed => 'সাবটাইটেল সিঙ্ক করা যায়নি।';

  @override
  String get subtitleSyncResetDone => 'মূল টাইমিং ফিরিয়ে আনা হয়েছে।';

  @override
  String get subtitleSyncError =>
      'সার্ভারের সাবটাইটেল সিঙ্কে সংযোগ করা যায়নি।';

  @override
  String get subtitleSyncForbidden =>
      'এই অ্যাকাউন্ট থেকে সাবটাইটেল সিঙ্ক করা যাবে না।';

  @override
  String subtitleSyncSynced(String offset) {
    return 'সিঙ্ক করা হয়েছে ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'সার্ভার এখনো সিঙ্ক করছে। পরের বার সাবটাইটেল লোড হলে নতুন সময় দেখা যাবে।';

  @override
  String get favoriteMoviesRow => 'প্রিয় মুভি';

  @override
  String get favoriteSeriesRow => 'প্রিয় সিরিজ';

  @override
  String get favoriteEpisodesRow => 'প্রিয় পর্ব';

  @override
  String get favoritePeopleRow => 'প্রিয় মানুষ';

  @override
  String get favoriteArtistsRow => 'প্রিয় শিল্পী';

  @override
  String get favoriteMusicVideosRow => 'প্রিয় মিউজিক ভিডিও';

  @override
  String get favoriteAlbumsRow => 'প্রিয় অ্যালবাম';

  @override
  String get favoriteSongsRow => 'প্রিয় গান';

  @override
  String get imdbListsTitle => 'IMDb তালিকা';

  @override
  String get imdbListsSubtitle => 'IMDb চার্টের সারিগুলো সাজান।';

  @override
  String get tmdbListsTitle => 'TMDB তালিকাসমূহ';

  @override
  String get tmdbListsSubtitle => 'TMDB চার্টের সারিগুলো সাজান।';

  @override
  String get tmdbListsNeedsKey =>
      'এই ফিচারটি ব্যবহার করতে Moonbase সেটিংসে TMDB API কী কনফিগার করতে হবে।';

  @override
  String get seerrRowsTitle => 'Seerr সারি';

  @override
  String get seerrRowsSubtitle => 'Seerr আবিষ্কারের সারি কনফিগার করুন।';

  @override
  String get customRowsTitle => 'কাস্টম সারি';

  @override
  String get customRowsSubtitle =>
      'উন্নত: বিভিন্ন উৎস থেকে কাস্টমাইজড হোম সারি কনফিগার করুন।';

  @override
  String get mediaTypeBadgesTitle => 'মিডিয়ার ধরনের ব্যাজ';

  @override
  String get mediaTypeBadgesSubtitle =>
      'বাহ্যিক হোম সারির কার্ডে মুভি / সিরিজ লেবেল দেখান';

  @override
  String get refreshCustomRowsTitle => 'কাস্টম সারি রিফ্রেশ করুন';

  @override
  String get refreshCustomRowsSubtitle =>
      'কাস্টম সারির ক্যাশে নতুন করে সম্পূর্ণ আপডেট করুন।';

  @override
  String get refreshCustomRowsProgressTitle => 'কাস্টম সারি রিফ্রেশ হচ্ছে';

  @override
  String get refreshCustomRowsProgressBody =>
      'আপনার কাস্টম সারি রিফ্রেশ ও সেগুলোর ক্যাশে আপডেট হচ্ছে..।';

  @override
  String get refreshCustomRowsDone => 'আপনার কাস্টম সারি রিফ্রেশ করা হয়েছে।';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'কাস্টম সারি রিফ্রেশ করা যায়নি: $detail';
  }

  @override
  String get rewatchRowTitle => 'আবার দেখুন';

  @override
  String get displayRewatchRow => 'আবার দেখার সারি দেখান';

  @override
  String get displayRewatchRowSubtitle => 'হোম বিভাগে আবার দেখুন সারিটি দেখান।';

  @override
  String get rewatchSortDescription =>
      'সম্পন্ন হওয়া আইটেমগুলো সাজানোর পদ্ধতি বেছে নিন';

  @override
  String get rewatchSortRecentlyWatched => 'সম্প্রতি দেখা';

  @override
  String get rewatchSortRandom => 'রেন্ডম';

  @override
  String get rewatchIncludeMovies => 'মুভি অন্তর্ভুক্ত করুন';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'আবার দেখুন সারিতে দেখা হওয়া মুভিগুলো দেখান';

  @override
  String get rewatchIncludeShows => 'সিরিজ অন্তর্ভুক্ত করুন';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'আবার দেখুন সারিতে দেখা হওয়া টিভি শোগুলো দেখান';

  @override
  String get rewatchIncludeCollections => 'সংগ্রহ অন্তর্ভুক্ত করুন';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'আবার দেখুন সারিতে দেখা হওয়া সংগ্রহগুলো দেখান';

  @override
  String get homeRowKindCollections => 'সংগ্রহের সারি';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server থেকে সংগ্রহের সারি';
  }

  @override
  String get homeRowKindGenres => 'জনরা সারি';

  @override
  String get homeRowKindPlaylists => 'প্লেলিস্ট সারি';

  @override
  String get homeRowKindAudio => 'অডিও সারি';

  @override
  String get stillWatchingPromptDescription =>
      'টানা Xটি পর্বের পর ‘দেখা চালিয়ে যান’ প্রম্পট দেখাবে।';

  @override
  String get audioRedetectTitle =>
      'আবার শনাক্ত করে প্রস্তাবিত সেটিংস প্রয়োগ করুন';

  @override
  String get audioRedetectSubtitle =>
      'অডিও শনাক্তকরণ আবার চালিয়ে প্রস্তাবিত সেটিংসে রিসেট করুন।';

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
