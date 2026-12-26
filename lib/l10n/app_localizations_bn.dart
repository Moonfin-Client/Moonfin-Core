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
  String get animeMarkerPending => 'মুলতুবি';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'ইন্টারফেসের ভাষা';

  @override
  String get systemLanguageDefault => 'সিস্টেম ডিফল্ট';

  @override
  String get signIn => 'সাইন ইন করুন';

  @override
  String get signingIn => 'Signing in...';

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
  String get waitingForAuthorization => 'অনুমোদনের জন্য অপেক্ষা করা হচ্ছে...';

  @override
  String get back => 'ফিরে যান';

  @override
  String get serverUnavailable => 'সার্ভার অনুপলব্ধ';

  @override
  String get loginFailed => 'লগইন ব্যর্থ হয়েছে';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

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
  String get accountActive => 'সক্রিয়';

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
  String get avatarPickerPeople => 'মানুষ';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'এখন';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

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
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'ক্লাসিক';

  @override
  String get detailScreenStyleModern => 'মডার্ন';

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
  String get spotlightCollectionsCard => 'সংগ্রহ';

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
  String get detailScreenStylePremiere => 'প্রিমিয়ার';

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
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'সুপারিশ সিস্টেম';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends-এর লোকাল-লাইব্রেরি অ্যালগরিদম অথবা অনলাইন TMDb-এর সাদৃশ্য মেট্রিক ব্যবহার করুন। দ্রষ্টব্য: অনলাইন সুপারিশের জন্য Seerr ইন্টিগ্রেশন প্রয়োজন।';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb সাদৃশ্য';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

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
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'ক্লাসিক';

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
  String get interfaceStyleAutomatic => 'স্বয়ংক্রিয়';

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
  String get interfaceLayoutAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get interfaceLayoutTv => 'টিভি';

  @override
  String get interfaceLayoutDesktop => 'ডেস্কটপ';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Glass কোয়ালিটি';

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
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'অটো';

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
  String get rendererModeAuto => 'অটো';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'অ্যাপ রিস্টার্ট না করে Moonfin এবং Neon Pulse এর মধ্যে পাল্টান';

  @override
  String get customThemeTitle => 'কাস্টম থিম';

  @override
  String get customThemeSubtitle =>
      'কাস্টম থিম Moonfin জুড়ে ভিজ্যুয়াল উপাদান বদলে দেয়। আপনার পছন্দ অনুযায়ী একটি বেছে নিন।';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'ক্লাসিক';

  @override
  String get keyboardStyleGlass => 'Glass';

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
  String get gameOrientation => 'Game orientation';

  @override
  String get gameOrientationSubtitle =>
      'Screen orientation while playing games';

  @override
  String get landscape => 'Landscape';

  @override
  String get portrait => 'Portrait';

  @override
  String get gameEmulatorSettings => 'এমুলেটর সেটিংস';

  @override
  String get gameNoCoreOptions => 'এই কোরে পরিবর্তনযোগ্য কোনো অপশন নেই।';

  @override
  String get gameHoldToOpenMenu => 'মেনু খুলতে চেপে ধরে রাখুন';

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
  String get seriesStatusUnreleased => 'Unreleased';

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
  String get scrollToTop => 'Scroll to top';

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
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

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
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'এই লেখকের জন্য কোন বই পাওয়া যায়নি।';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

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
  String get additionalParts => 'Additional Parts';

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
  String get goToAlbumOrArtist => 'Go to Album or Artist';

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
    return 'Deletion operation failed with the following error: $error';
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
  String get noOtherAudioTracks => 'No other audio tracks';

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
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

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
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'মাঝারি';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'মোবাইল';

  @override
  String get originalFileNoReencoding => 'আসল ফাইল, কোন রি-এনকোডিং নেই';

  @override
  String get originalFilesNoReencoding => 'আসল ফাইল, কোন রি-এনকোডিং নেই';

  @override
  String get noEpisodesLoaded => 'কোনো পর্ব লোড করা হয়নি';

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
  String get starring => 'STARRING';

  @override
  String get directors => 'পরিচালক';

  @override
  String get writer => 'লেখক';

  @override
  String get writers => 'লেখক';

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
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'সব মিউজিক শাফল করুন';

  @override
  String get carSignInPrompt => 'আপনার ফোনে Moonfin-এ সাইন ইন করুন';

  @override
  String get carServerUnreachable => 'আপনার সার্ভারে পৌঁছানো যাচ্ছে না';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count ডাউনলোড';
  }

  @override
  String get perfectMatch => 'নিখুঁত ম্যাচ';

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
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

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
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'প্লেব্যাক তথ্য';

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
  String get keyNameDelete => 'মুছুন';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'হোম';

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
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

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
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'লাইভ';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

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
  String get seriesRecordingAllEpisodes => 'সব পর্ব';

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
  String get cancelRecordingAction => 'রেকর্ডিং বাতিল করুন';

  @override
  String get programSetToRecord => 'প্রোগ্রাম রেকর্ড সেট';

  @override
  String get recordingCancelled => 'রেকর্ডিং বাতিল করা হয়েছে';

  @override
  String get unableToCreateRecording => 'রেকর্ডিং তৈরি করতে অক্ষম৷';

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
  String get watch => 'দেখুন';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String failedToPlayChannel(String name) {
    return '$name খেলতে ব্যর্থ হয়েছে';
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
    return 'Still searching $sources';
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
    return 'Episode $first-$last';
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
  String get savedMediaRead => 'পড়ুন';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'নাম';

  @override
  String get sortByDateAdded => 'Date added';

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
  String get settingsSearchHint => 'Search settings';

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
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'প্রেক্ষিত সূচক';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'সর্বদা';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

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
  String get loadingAnimationSizeThumbnail => 'থাম্বনেইল';

  @override
  String get loadingAnimationSizeSmall => 'ছোট';

  @override
  String get loadingAnimationSizeMedium => 'মাঝারি';

  @override
  String get loadingAnimationSizeLarge => 'বড়';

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
  String get loadingAnimationPositionBouncing => 'বাউন্সিং';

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
  String get snow => 'তুষার';

  @override
  String get fireworks => 'আতশবাজি';

  @override
  String get confetti => 'কনফেটি';

  @override
  String get fallingLeaves => 'ঝরে পড়া পাতা';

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
  String get seasonalDensityNormal => 'স্বাভাবিক';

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
  String get seasonalRowCountry => 'দেশ';

  @override
  String get seasonalRowCountryAuto => 'স্বয়ংক্রিয়';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'অন্যান্য';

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
  String get detailsBackgroundOpacity => 'Background Opacity';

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
  String get stretch => 'প্রসারিত';

  @override
  String get refreshRateSwitching => 'রিফ্রেশ হার সুইচিং';

  @override
  String get disabled => 'নিষ্ক্রিয়';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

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
  String get showDescriptionOnPause => 'পজ এ বর্ণনা দেখান';

  @override
  String get dimVideoShowOverview =>
      'পজ করার সময় ভিডিও ম্লান করুন এবং ওভারভিউ টেক্সট দেখান';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'ওএসডি লক বোতাম';

  @override
  String get osdLockButtonDescription =>
      'একটি লক বোতাম দেখান যা দীর্ঘক্ষণ চাপ না হওয়া পর্যন্ত স্পর্শ ইনপুটকে অবরুদ্ধ করে';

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
  String get detailMetadataStatus => 'সিরিজ স্ট্যাটাস';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'জেনারস';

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
  String get detailSectionGroupOther => 'অন্যান্য';

  @override
  String get detailSectionLogo => 'লোগো';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'ট্যাগলাইন';

  @override
  String get detailSectionPoster => 'পোস্টার';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'পরবর্তী আপ';

  @override
  String get detailSectionLyrics => 'লিরিক্স';

  @override
  String get detailSectionCast => 'কাস্ট করুন';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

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
  String get detailSectionSeerrRecommendations => 'সুপারিশ';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'উপস্থিতি';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'জীবনী';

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
  String get upcomingEpisodeToday => 'আজ';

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
  String get moveUp => 'উপরে সরান';

  @override
  String get moveDown => 'নিচে সরান';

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
      'Pick the track the file marks as default before matching languages.';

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
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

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
  String get defaultToNoSubtitles => 'কোন সাবটাইটেল না ডিফল্ট';

  @override
  String get turnOffSubtitlesByDefault => 'ডিফল্টরূপে সাবটাইটেল বন্ধ করুন';

  @override
  String get subtitleSize => 'সাবটাইটেল সাইজ';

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
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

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
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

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
      'Transcoding: Time Remaining Unavailable';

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
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'টুলবারে লাইব্রেরি দেখান';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'নেভিগেশন বারের লেবেল সবসময় দেখান';

  @override
  String get showSeerrButton => 'Seerr বোতাম দেখান';

  @override
  String get navbarOpacity => 'নববার অস্বচ্ছতা';

  @override
  String get navbarColor => 'নববার রঙ';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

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
  String get libraryStyleClassic => 'ক্লাসিক';

  @override
  String get libraryStyleModern => 'মডার্ন';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'ক্লাসিক';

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
  String get musicLibraryStyleClassic => 'ক্লাসিক';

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
  String get peekHomeRows => 'Peek Home Rows';

  @override
  String get peekHomeRowsDescription =>
      'Show the top half of the first row along the bottom of the media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'ম্যাকডি';

  @override
  String get mediaBarModeOff => 'বন্ধ';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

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
  String get mediaBarSortDateAddedNewest => 'যোগ করার তারিখ (নতুন আগে)';

  @override
  String get mediaBarSortDateAddedOldest => 'যোগ করার তারিখ (পুরোনো আগে)';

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
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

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
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'সর্বশেষ মিডিয়া';

  @override
  String get recentlyReleased => 'সম্প্রতি মুক্তি পেয়েছে';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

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
  String get favoriteChannels => 'Favorite Channels';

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
  String get fullScreenRows => 'বিস্তৃত হোম সারি';

  @override
  String get fullScreenRowsDescription =>
      'প্রতি স্ক্রিনে হোম সারি ১টিতে সীমাবদ্ধ করুন';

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
  String get homeRowsExternalLists => 'বাহ্যিক তালিকা';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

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
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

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
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'ব্যাকড্রপ';

  @override
  String get screensaverBackdropBlack => 'কালো';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'নিয়ন পালস';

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
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr ডিসকভারি সারি';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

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
  String get notificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'লাইব্রেরি';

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
  String get notificationsRecordings => 'রেকর্ডিং';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'অন্যান্য';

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
  String get notificationChannelGeneral => 'সাধারণ';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'ইস্যু';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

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
    return 'ডাউনলোড হচ্ছে · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ইমপোর্ট হচ্ছে';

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
    return '$count আইটেম';
  }

  @override
  String get seerrSettings => 'Seerr সেটিংস';

  @override
  String get requestMore => 'আরো অনুরোধ';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'অনুরোধ';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'অনুরোধ বাতিল করুন';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moonfin এ খেলুন';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return '$name দ্বারা অনুরোধ করা হয়েছে';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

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
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'অনুরোধ জমা দিন';

  @override
  String get allSeasons => 'সব ঋতু';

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
  String get adminEmbyConnect => 'Emby সংযোগ করুন';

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
  String get adminTranscodingHwaAdvanced => 'উন্নত';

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
  String get adminExternalIdTypeBook => 'বই';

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
  String get adminImageTypeMenu => 'মেনু';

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
  String get adminMetadataFieldArtists => 'শিল্পী';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'অ্যালবাম';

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
  String get adminMetadataSectionRatings => 'রেটিং';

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
  String get adminLiveTvTabRecordings => 'রেকর্ডিং';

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
  String get adminLogLevelNone => 'কোনোটিই নয়';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'ব্যর্থ';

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
  String get adminLogWatch => 'দেখুন';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'ওভারভিউ';

  @override
  String get adminGroupLibrary => 'লাইব্রেরি';

  @override
  String get adminGroupPlayback => 'প্লেব্যাক';

  @override
  String get adminGroupPeople => 'মানুষ';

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
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'ট্যাগলাইন';

  @override
  String get adminMetadataFieldOverview => 'ওভারভিউ';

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
  String get adminMetadataDisplayOrderTv => 'টিভি';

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
  String get adminMetadataPersonKindAuthor => 'লেখক';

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
  String get adminMetadataLockFieldName => 'নাম';

  @override
  String get adminMetadataLockFieldOverview => 'ওভারভিউ';

  @override
  String get adminMetadataLockFieldGenres => 'জেনারস';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'মানুষ';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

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
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'কোনো প্লাগইন আপনার অনুসন্ধানের সাথে মেলে না';

  @override
  String get adminPluginsNoneInstalled => 'কোন প্লাগইন ইনস্টল করা নেই';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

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
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'এক';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'এলোমেলো';

  @override
  String get syncPlayShuffleModeSorted => 'সাজানো';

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
      'Watch together with everyone who joins';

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
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'কোন গ্রুপ উপলব্ধ নেই';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay গ্রুপে যোগ দেবেন?';

  @override
  String get syncPlayJoinGroupWarning =>
      'একটি SyncPlay গোষ্ঠীতে যোগদান আপনার বর্তমান প্লেব্যাক সারি প্রতিস্থাপন করতে পারে৷ চালিয়ে যান?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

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
  String get pinIncorrect => 'ভুল পিন';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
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
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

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
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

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
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'দেখা হয়েছে হিসেবে চিহ্নিত করুন';

  @override
  String get contextMenuMarkUnwatched => 'অপরিবর্তিত হিসাবে চিহ্নিত করুন';

  @override
  String get contextMenuAddToFavorites => 'ফেভারিটে যোগ করুন';

  @override
  String get contextMenuRemoveFromFavorites => 'প্রিয় থেকে সরান';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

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
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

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
  String get settingsHomePage => 'হোম পেজ';

  @override
  String get settingsTwentyFourHourClock => '24 ঘন্টা ঘড়ি';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'যেখানে ঘড়ি দেখানো হয় সেখানে 24-ঘন্টা সময় বিন্যাস ব্যবহার করুন';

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
      'নেভিগেশন বারে শাফেল বোতামটি দেখান';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'নেভিগেশন বারে জেনার বোতামটি দেখান';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'নেভিগেশন বারে পছন্দের বোতামটি দেখান';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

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
  String get emulatorCoreDownloading => 'ডাউনলোড হচ্ছে';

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
    return '$segment Segments';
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
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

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
      'বিটস্ট্রিম AC3 থেকে বাহ্যিক ডিকোডার';

  @override
  String get settingsCinemaMode => 'সিনেমা মোড';

  @override
  String get settingsCinemaModeSubtitle =>
      'একটি প্রধান বৈশিষ্ট্যের আগে ট্রেলার/প্রিরোল চালান';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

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
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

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
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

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
      'Couldn\'t download this theme. Check your connection and try again.';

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
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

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
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'রাখা';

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
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'বাড়ির সারি';

  @override
  String get rowsType => 'সারি টাইপ';

  @override
  String get rowsTypeDescription =>
      'ক্লাসিক প্রতি-সারি ছবির ধরন এবং তথ্য ওভারলে রাখে। আধুনিক পোর্ট্রেট-টু-ব্যাকড্রপ সারি ব্যবহার করে।';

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
  String get homeRowOptions => 'অপশন';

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
      'Sort Favorites rows in ascending or descending order.';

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
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'জেনারস সারি আইটেম';

  @override
  String get genresRowItemsDescription =>
      'সিনেমা, সিরিজ বা উভয় প্রকারের সারিতে দেখান।';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb সাদৃশ্য';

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
  String get selectAllStudios => 'সব নির্বাচন করুন';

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
  String get filtersHeader => 'ফিল্টার';

  @override
  String get showHeader => 'Show';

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
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
  String get externalRowSortName => 'নাম';

  @override
  String get externalRowSortReleaseDate => 'মুক্তির তারিখ';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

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
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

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
  String get useExternalPlayer => 'বাহ্যিক প্লেয়ার ব্যবহার করুন';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV-তে আপনার নির্বাচিত বাহ্যিক অ্যাপে ভিডিও প্লেব্যাক খুলুন।';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'স্বয়ংক্রিয় সারিবদ্ধ';

  @override
  String get preferSdhSubtitles => 'SDH সাবটাইটেল পছন্দ করুন';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'স্বয়ংক্রিয়ভাবে নির্বাচন করার সময় SDH/CC সাবটাইটেল ট্র্যাকগুলিকে অগ্রাধিকার দিন৷';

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
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'গ্রুপের সাথে দেখুন';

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
  String get watchPartyType => 'টাইপ';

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
  String get disk => 'ডিস্ক';

  @override
  String get openInBrowser => 'ব্রাউজারে খুলুন';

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
    return '+$count আরও';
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
  String get achievementsDailyQuests => 'দৈনিক';

  @override
  String get achievementsWeeklyQuests => 'সাপ্তাহিক';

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
  String get achievementsAppearance => 'চেহারা';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'শিরোনাম';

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
  String get achievementsStatsWatched => 'দেখা হয়েছে';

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
  String get achievementsStatUsers => 'ব্যবহারকারীদের';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'কার্যকলাপ';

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
  String get friendsDecline => 'প্রত্যাখ্যান';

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
  String get chatGroupName => 'গ্রুপের নাম';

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
  String get chatAdmin => 'অ্যাডমিন';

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
  String get chatLeave => 'গ্রুপ ত্যাগ করুন';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'গ্রুপ তৈরি করুন';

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
  String get audiobookFullTimeline => 'Full Timeline';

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
    return 'Date Added: $date';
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
  String get sortAlphabetical => 'বর্ণানুক্রমিক';

  @override
  String get sortReleaseAscending => 'মুক্তির ক্রম (ঊর্ধ্বক্রম)';

  @override
  String get sortReleaseDescending => 'মুক্তির ক্রম (নিম্নক্রম)';

  @override
  String get sortCustomDragDrop => 'কাস্টম (ড্র্যাগ-অ্যান্ড-ড্রপ)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'প্লেলিস্ট সাজানোর অপশন';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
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
  String get playlistTypeVideo => 'ভিডিও';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'অডিওবুক';

  @override
  String get playlistTypeBook => 'বই';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'অডিও প্লেলিস্ট';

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
  String get filterTrailers => 'ট্রেলার';

  @override
  String get filterExtras => 'এক্সট্রা';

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
  String get seerrOriginalLanguage => 'মূল ভাষা';

  @override
  String get seerrRuntime => 'রানটাইম';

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
  String get setupStyleClassic => 'ক্লাসিক';

  @override
  String get setupStyleModern => 'মডার্ন';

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
  String get setupStylePremiere => 'প্রিমিয়ার';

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
  String get autoDownloadKeepAll => 'সব';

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
  String get autoDownloadDeleteNever => 'কখনই না';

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
  String get downloadNotificationRunning => 'ডাউনলোড হচ্ছে';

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
  String get animationSpeedMedium => 'মাঝারি';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'বন্ধ';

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
  String get bottomNavbarTabsAutomatic => 'স্বয়ংক্রিয়';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'পাওয়া যায়';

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
  String get integrations => 'ইন্টিগ্রেশন';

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
  String get settingsAdvancedSection => 'উন্নত';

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
  String get playlistSortReleaseDate => 'মুক্তির তারিখ';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'রানটাইম';

  @override
  String get playlistSortLastPlayed => 'শেষ খেলা';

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
  String get librarySortAlbum => 'অ্যালবাম';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'ধারা';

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
  String get detailsBackdropFit => 'ফিট';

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
  String get recordPromptNow => 'এখন';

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
  String get siloApproveSignInApprove => 'অনুমোদন করুন';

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
  String get calendarSettingsView => 'দেখুন';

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
  String get calendarSettingsSpecials => 'বিশেষ';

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
  String get calendarSettingsColorByType => 'টাইপ';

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
  String get calendarSettingsActions => 'কর্ম';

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
  String get afterHoursPlay => 'প্লে করুন';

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
  String get afterHoursStart => 'শুরু';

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
  String get afterHoursCastStatic => 'স্থির';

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
  String get topNavbarStyleClassic => 'ক্লাসিক';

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
  String get sidebarStyleClassic => 'ক্লাসিক';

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
  String get sharedKeep => 'রাখা';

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
  String get originalTitleModeOff => 'বন্ধ';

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
  String get readerThemeOriginal => 'আসল';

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
  String get readerFontMono => 'মোনো';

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
  String get readerFontBook => 'বই';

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
