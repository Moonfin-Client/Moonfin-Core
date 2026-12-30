// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'ஃபில்லர்';

  @override
  String get animeMarkerMixed => 'கலப்பு';

  @override
  String get animeMarkerAnimeCanon => 'அனிமே கேனான்';

  @override
  String get animeMarkerMangaCanon => 'மாங்கா கேனான்';

  @override
  String get animeMarkerSubbed => 'வசனங்களுடன்';

  @override
  String get animeMarkerDubbed => 'டப்பிங்';

  @override
  String get animeMarkerSubbedAndDubbed => 'வசனம்/டப்பிங்';

  @override
  String get animeMarkerSubbedShort => 'சப்';

  @override
  String get animeMarkerDubbedShort => 'டப்';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'சப்/டப்';

  @override
  String get animeMarkerPending => 'நிலுவையில் உள்ளது';

  @override
  String get animeMarkerRecap => 'சுருக்கம்';

  @override
  String get interfaceLanguage => 'இடைமுக மொழி';

  @override
  String get systemLanguageDefault => 'சிஸ்டம் இயல்புநிலை';

  @override
  String get signIn => 'உள்நுழையவும்';

  @override
  String get signingIn => 'உள்நுழைகிறது...';

  @override
  String get empty => 'காலி';

  @override
  String connectingToServer(String serverName) {
    return '$serverName உடன் இணைக்கிறது';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'கடவுச்சொல்';

  @override
  String get username => 'பயனர் பெயர்';

  @override
  String get email => 'மின்னஞ்சல்';

  @override
  String get quickConnectInstruction =>
      'உங்கள் சர்வரின் இணைய டாஷ்போர்டில் இந்தக் குறியீட்டை உள்ளிடவும்:';

  @override
  String get quickConnectScanHint =>
      'அல்லது உங்கள் சேவையகத்தில் உள்நுழைந்துள்ள கைபேசி மூலம் இதை ஸ்கேன் செய்யவும்';

  @override
  String get quickConnectTapOrScanHint =>
      'உங்கள் உலாவியில் ஒப்புதல் அளிக்கத் தட்டவும், அல்லது வேறொரு சாதனத்தில் இதை ஸ்கேன் செய்யவும்';

  @override
  String get timesUpTitle => 'நேரம் முடிந்தது';

  @override
  String get timesUpMessage => 'இந்தக் கணக்கு இப்போது கிடைக்கவில்லை.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name-இன் கணக்கை இப்போது பயன்படுத்த முடியாது.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes நிமிடங்களில் மீண்டும் அணுகலாம்',
      one: '1 நிமிடத்தில் மீண்டும் அணுகலாம்',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'இன்று $time முதல் மீண்டும் பயன்படுத்தலாம்.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'நாளை $time முதல் மீண்டும் பயன்படுத்தலாம்.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return '$day அன்று $time முதல் மீண்டும் பயன்படுத்தலாம்.';
  }

  @override
  String get waitingForAuthorization => 'அங்கீகாரத்திற்காக காத்திருக்கிறது...';

  @override
  String get back => 'பின்செல்';

  @override
  String get serverUnavailable => 'சேவையகம் கிடைக்கவில்லை';

  @override
  String get loginFailed => 'உள்நுழைவு தோல்வியடைந்தது';

  @override
  String get loginForbidden =>
      'இந்தக் கணக்கால் இப்போது உள்நுழைய முடியாது. இது அனுமதிக்கப்பட்ட நேரத்திற்கு வெளியே இருக்கலாம், பூட்டப்பட்டிருக்கலாம் அல்லது முடக்கப்பட்டிருக்கலாம். பின்னர் மீண்டும் முயற்சிக்கவும் அல்லது நிர்வாகியைத் தொடர்பு கொள்ளவும்.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect கிடைக்கவில்லை: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect கிடைக்கவில்லை ($status): $detail';
  }

  @override
  String get whosWatching => 'யார் பார்க்கிறார்கள்?';

  @override
  String get signedInOnThisDevice => 'இந்தச் சாதனத்தில் உள்நுழைந்துள்ளது';

  @override
  String get pinRequired => 'PIN தேவை';

  @override
  String get passwordRequired => 'கடவுச்சொல் தேவை';

  @override
  String continueAsUser(String name) {
    return '$name ஆகத் தொடரவும்';
  }

  @override
  String switchToUser(String name) {
    return '$name-க்கு மாறவும்';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server சேவையகத்தில் $user ஆக உள்நுழைந்துள்ளீர்கள்';
  }

  @override
  String get accountActive => 'செயலில்';

  @override
  String get profilePictureChange => 'படத்தை மாற்றவும்';

  @override
  String get profilePictureRemove => 'படத்தை அகற்றவும்';

  @override
  String get profilePictureEditHint => 'சுயவிவரப் படத்தை மாற்றவும்';

  @override
  String profilePictureUnsupported(String server) {
    return '$server-இல் இந்தப் படத்தைச் சுயவிவரப் படமாகப் பயன்படுத்த முடியாது';
  }

  @override
  String get profilePictureFailed =>
      'சுயவிவரப் படத்தைப் புதுப்பிக்க முடியவில்லை';

  @override
  String get avatarPickerTitle => 'அவதாரைத் தேர்ந்தெடுக்கவும்';

  @override
  String get avatarPickerSubtitle =>
      'இது இந்தச் சேவையகத்தில் உங்கள் சுயவிவரப் படமாக அமையும்.';

  @override
  String get avatarPickerPeople => 'மக்கள்';

  @override
  String get avatarPickerAnimals => 'விலங்குகள்';

  @override
  String get avatarPickerUse => 'இந்த அவதாரைப் பயன்படுத்து';

  @override
  String get avatarPickerUpdated => 'சுயவிவரப் படம் புதுப்பிக்கப்பட்டது';

  @override
  String get avatarPickerUploadPhoto => 'புகைப்படத்தைப் பதிவேற்றவும்';

  @override
  String get avatarPickerNow => 'இப்போது';

  @override
  String get avatarPickerNew => 'புதியது';

  @override
  String get avatarPickerYourPicture => 'இப்போதுள்ள உங்கள் படம்';

  @override
  String get avatarPickerKeepCurrent => 'தற்போதைய படத்தையே வைத்திரு';

  @override
  String get addUser => 'பயனரைச் சேர்க்கவும்';

  @override
  String get selectServer => 'சேவையகத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin பதிப்பு $version';
  }

  @override
  String get savedServers => 'சேமிக்கப்பட்ட சேவையகங்கள்';

  @override
  String get discoveredServers => 'கண்டுபிடிக்கப்பட்ட சேவையகங்கள்';

  @override
  String get noneFound => 'எதுவும் கிடைக்கவில்லை';

  @override
  String get unableToConnectToServer => 'சேவையகத்துடன் இணைக்க முடியவில்லை';

  @override
  String get addServer => 'சேவையகத்தைச் சேர்க்கவும்';

  @override
  String get embyConnect => 'Emby இணைக்கவும்';

  @override
  String get removeServer => 'சேவையகத்தை அகற்று';

  @override
  String removeServerConfirmation(String serverName) {
    return 'உங்கள் சர்வர்களிலிருந்து \"$serverName\" ஐ அகற்றவா?';
  }

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get remove => 'அகற்று';

  @override
  String get connectToServer => 'சேவையகத்துடன் இணைக்கவும்';

  @override
  String get serverAddress => 'சேவையக முகவரி';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'இணைக்கவும்';

  @override
  String get secureStorageUnavailable => 'பாதுகாப்பான சேமிப்பு கிடைக்கவில்லை';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin உங்கள் கணினி கீரிங்கை அணுக முடியவில்லை. உள்நுழைவு தொடரலாம், ஆனால் கீரிங் திறக்கப்படும் வரை பாதுகாப்பான டோக்கன் சேமிப்பிடம் கிடைக்காமல் போகலாம்.';

  @override
  String get ok => 'சரி';

  @override
  String get settingsAppearanceTheme => 'பயன்பாட்டு தீம்';

  @override
  String get detailScreenStyle => 'விவரத் திரை பாணி';

  @override
  String get detailScreenStyleSubtitle =>
      'கிளாசிக் என்பது Moonfin இன் அசல் மையப்படுத்தப்பட்ட அமைப்பு. மாடர்ன் என்பது திரைக்கேற்ப மாறும் சினிமா பாணி அமைப்பு.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName தளவமைப்பு இயக்கத்தில் இருக்கும்போது இசை, புத்தகங்கள் மற்றும் பிளேலிஸ்ட்களுக்குப் பயன்படுத்தப்படும்';
  }

  @override
  String get detailScreenStyleMoonfin => 'கிளாசிக்';

  @override
  String get detailScreenStyleModern => 'மாடர்ன்';

  @override
  String get detailScreenStyleSpotlight => 'ஸ்பாட்லைட்';

  @override
  String get spotlightMoreActions => 'மேலும் செயல்கள்';

  @override
  String get spotlightCastCrewStudios =>
      'நடிகர்கள், குழுவினர் மற்றும் ஸ்டுடியோக்கள்';

  @override
  String get spotlightChaptersExtras => 'பகுதிகள் மற்றும் கூடுதல் அம்சங்கள்';

  @override
  String get spotlightFileDetails => 'கோப்பு விவரங்கள்';

  @override
  String get spotlightSimilarRecommendations =>
      'இதே போன்றவை மற்றும் பரிந்துரைகள்';

  @override
  String get spotlightSeasonsEpisodes => 'பருவங்கள் மற்றும் அத்தியாயங்கள்';

  @override
  String get spotlightMoreEpisodes => 'மேலும் அத்தியாயங்கள்';

  @override
  String get spotlightFilmography => 'திரைப்படப் பட்டியல்';

  @override
  String get spotlightCollectionsCard => 'தொகுப்புகள்';

  @override
  String get spotlightPlaylistOrder => 'பிளேலிஸ்ட் வரிசை';

  @override
  String get spotlightMoviesAndShows => 'திரைப்படங்கள் & தொடர்கள்';

  @override
  String get spotlightSimilarSeerr => 'இதே போன்றவை (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'பரிந்துரைகள் (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நபர்கள்',
      one: '1 நபர்',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தகவல்கள்',
      one: '1 தகவல்',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count குறிச்சொற்கள்',
      one: '1 குறிச்சொல்',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஸ்டுடியோக்கள்',
      one: '1 ஸ்டுடியோ',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பகுதிகள்',
      one: '1 பகுதி',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சிறப்பு அம்சங்கள்',
      one: '1 சிறப்பு அம்சம்',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பருவங்கள்',
      one: '1 பருவம்',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்கள்',
      one: '1 அத்தியாயம்',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count திரைப்படங்கள்',
      one: '1 திரைப்படம்',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தொடர்கள்',
      one: '1 தொடர்',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஒலித்தடங்கள்',
      one: '1 ஒலித்தடம்',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உருப்படிகள்',
      one: '1 உருப்படி',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஆல்பங்கள்',
      one: '1 ஆல்பம்',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தொகுப்புகள்',
      one: '1 தொகுப்பு',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தலைப்புகள்',
      one: '1 தலைப்பு',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'எளிய நடை';

  @override
  String get detailScreenStyleStage => 'மேடை';

  @override
  String get detailScreenStylePremiere => 'பிரீமியர்';

  @override
  String get detailScreenStyleQuickLook => 'விரைவுப் பார்வை';

  @override
  String get detailScreenStyleFrost => 'பனிப்படலம்';

  @override
  String get detailScreenStyleMarquee => 'மார்க்கி';

  @override
  String get quickLookOpenFullPage => 'முழுப் பக்கத்தைத் திற';

  @override
  String get quickLookBackToClose => 'மூடப் பின்செல்';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total-இல் $played';
  }

  @override
  String get expandedTabs => 'விரிவாக்கப்பட்ட தாவல்கள்';

  @override
  String get expandedTabsSubtitle =>
      'தாவல்களை உலாவும்போது அவற்றின் உள்ளடக்கத்தைத் தானாகக் காட்டும். ஒவ்வொரு தாவலையும் கைமுறையாகத் திறந்து மூட இதை அணைக்கவும்.';

  @override
  String get showTechnicalDetails => 'தொழில்நுட்ப விவரங்களைக் காட்டவா?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'பேனர் சுருக்கத்தில் கோடெக், தெளிவுத்திறன் மற்றும் ஸ்ட்ரீம் தகவலைக் காட்டும்';

  @override
  String get detailShowFullDate => 'முழுத் தேதியைக் காட்டு';

  @override
  String get detailShowFullDateSubtitle =>
      'விவரப் பக்கங்களில் ஆண்டை மட்டும் அல்லாமல் முழு வெளியீட்டு அல்லது ஒளிபரப்புத் தேதியைக் காட்டும்';

  @override
  String get recommendationSystem => 'பரிந்துரை அமைப்பு';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin பரிந்துரைகள் என்ற உள்ளூர் நூலக அல்காரிதத்தையோ அல்லது ஆன்லைன் TMDb இன் ஒற்றுமை அளவீடுகளையோ பயன்படுத்தும். குறிப்பு: ஆன்லைன் பரிந்துரைகளுக்கு Seerr ஒருங்கிணைப்பு தேவை.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin பரிந்துரைகள்';

  @override
  String get recommendationSystemJellyfin => 'சேவையகப் பரிந்துரைகள்';

  @override
  String get recommendationSystemTmdb => 'TMDb ஒற்றுமை';

  @override
  String get recommendationSystemHybrid => 'கலப்பு';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'பெற்றோர் மதிப்பீட்டு வரம்பைப் பயன்படுத்தவா?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'இலக்கு மீடியாவின் பெற்றோர் மதிப்பீட்டின்படி Moonfin பரிந்துரைகளை வரம்பிடும்';

  @override
  String get interfaceStyle => 'இடைமுக பாணி';

  @override
  String get interfaceStyleSubtitle =>
      'தானியங்கி உங்கள் சாதனத்திற்கு ஏற்ப அமையும். ஒரு தோற்றத்தைக் கட்டாயப்படுத்த Apple அல்லது Material ஐத் தேர்வுசெய்யவும்.';

  @override
  String get appIcon => 'செயலி ஐகான்';

  @override
  String get appIconClassic => 'கிளாசிக்';

  @override
  String get appIconDeepSea => 'ஆழ்கடல்';

  @override
  String get appIconPearl => 'முத்து';

  @override
  String get appIconAurora => 'அரோரா';

  @override
  String get appIconDusk => 'அந்திவானம்';

  @override
  String get appIconEmber => 'தணல்';

  @override
  String get appIconLagoon => 'காயல்';

  @override
  String get appIconGilded => 'பொன்முலாம்';

  @override
  String get appIconNeon => 'நியான்';

  @override
  String get appIconGraphite => 'கிராஃபைட்';

  @override
  String get appIconBlossom => 'மலரிதழ்';

  @override
  String get appIconStarlight => 'விண்மீன் ஒளி';

  @override
  String get appIconAndroidCloses =>
      'ஐகானை மாற்ற Moonfin மூடப்படும். புதிய ஐகானில் இருந்து மீண்டும் திறக்கவும்.';

  @override
  String get interfaceStyleAutomatic => 'தானியங்கி';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'இடைமுகத் தளவமைப்பு';

  @override
  String get interfaceLayoutSubtitle =>
      'இந்தச் சாதனம் தவறாக அடையாளம் காணப்பட்டால், கண்டறியப்பட்ட தளவமைப்பை மாற்றவும். மாற்றங்கள் செயல்பட Moonfin-ஐ மறுதொடக்கம் செய்யவும்.';

  @override
  String get interfaceLayoutAutomatic => 'தானியங்கி';

  @override
  String get interfaceLayoutTv => 'டி.வி';

  @override
  String get interfaceLayoutDesktop => 'டெஸ்க்டாப்';

  @override
  String get interfaceLayoutPhone => 'தொலைபேசி';

  @override
  String get glassQuality => 'கிளாஸ் தரம்';

  @override
  String get oledMode => 'OLED பயன்முறை';

  @override
  String get oledModeSubtitle =>
      'கருமை நிறத்தை ஆழப்படுத்திப் படங்களைச் செழுமையாக்கும். OLED திரைகளுக்கு மிகவும் ஏற்றது.';

  @override
  String get oledModeSubtle => 'மென்மையானது';

  @override
  String get oledModeVivid => 'துடிப்பானது';

  @override
  String get glassQualitySubtitle =>
      'தானியங்கி இந்தச் சாதனத்திற்கு ஏற்ற சிறந்த கிளாஸ் விளைவைத் தேர்வுசெய்யும். முழுமை உண்மையான மங்கலைக் கட்டாயப்படுத்தும்; குறைவு GPU ஆற்றலைச் சேமிக்கும் இலகுவான கிளாஸைப் பயன்படுத்தும்.';

  @override
  String get glassQualityAuto => 'தானியங்கி';

  @override
  String get glassQualityFull => 'முழுமை';

  @override
  String get glassQualityReduced => 'குறைவு';

  @override
  String get performanceMode => 'செயல்திறன்';

  @override
  String get performanceModeSubtitle =>
      '‘தானியங்கி’ இந்தச் சாதனத்தை மதிப்பிட்டு, நினைவகம் குறைவாக உள்ளவற்றில் சுமையைக் குறைக்கும்; இதனால் நினைவகத்தில் குறைவான படங்களே வைக்கப்படும், டிரெய்லர்களும் நிலையான படங்களாக இருக்கும். அடுத்த முறை திறக்கும்போது முழுமையாகச் செயல்படும்.';

  @override
  String get performanceModeAuto => 'தானியங்கி';

  @override
  String get performanceModeStandard => 'நிலையானது';

  @override
  String get performanceModeReduced => 'குறைவு';

  @override
  String get rendererMode => 'ரெண்டரர்';

  @override
  String get rendererModeSubtitle =>
      'Impeller-ஐச் சீராக இயக்கும் கிராபிக்ஸ் கொண்ட சாதனங்களில் ‘தானியங்கி’ அதைப் பயன்படுத்தும்; மற்ற சாதனங்களில் Skia-வைப் பயன்படுத்தும். அனிமேஷன்களோ வீடியோவோ சரியாகத் தெரியாவிட்டால் Skia-வைத் தேர்ந்தெடுக்கவும். அடுத்த முறை திறக்கும்போது இது செயல்படும்.';

  @override
  String get rendererModeAuto => 'தானியங்கி';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'இந்தச் சாதனத்தில் செயல்திறன் ‘குறைவு’ என அமைக்கப்பட்டுள்ளதால் முடக்கப்பட்டுள்ளது';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'பயன்பாட்டை மறுதொடக்கம் செய்யாமல் Moonfin மற்றும் Neon Pulse இடையே மாறவும்';

  @override
  String get customThemeTitle => 'தனிப்பயன் தீம்';

  @override
  String get customThemeSubtitle =>
      'தனிப்பயன் தீம்கள் Moonfin முழுவதும் காட்சிக் கூறுகளை மாற்றும். உங்கள் பாணிக்கு ஏற்ற ஒன்றைத் தேர்வுசெய்யவும்.';

  @override
  String get keyboardStyle => 'விசைப்பலகை நடை';

  @override
  String get keyboardStyleDescription =>
      'நேட்டிவ் என்பது உங்கள் தொலைக்காட்சியின் சொந்த விசைப்பலகையைப் பயன்படுத்தும். கிளாசிக் என்பது அசல் Moonfin விசைப்பலகை. கண்ணாடி என்பது பெரிய விசைகளுடன் கூடிய மங்கிய பலகம். கீழ்நிலை என்பது திரையின் கீழ்ப்பகுதியை நிரப்பி, நீங்கள் தட்டச்சு செய்வதை விசைகளுக்கு மேலே காட்டும்.';

  @override
  String get keyboardStyleNative => 'நேட்டிவ்';

  @override
  String get keyboardStyleClassic => 'கிளாசிக்';

  @override
  String get keyboardStyleGlass => 'கிளாஸ்';

  @override
  String get keyboardStyleDocked => 'கீழே பொருத்தப்பட்டது';

  @override
  String get keyboardSpace => 'இடைவெளி';

  @override
  String get keyboardHoldForAccents => 'சிறப்பு எழுத்துகளுக்கு அழுத்திப் பிடி';

  @override
  String get keyboardClose => 'மூடு';

  @override
  String get controller => 'கன்ட்ரோலர்';

  @override
  String get gamepadNavigation => 'கேம்பேட் வழிசெலுத்தல்';

  @override
  String get gamepadNavigationDescription =>
      'இணைக்கப்பட்ட கேம் கன்ட்ரோலர் மூலம் நகர்ந்து உருப்படிகளைத் தேர்ந்தெடுக்க அனுமதிக்கவும்';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'தற்போதைய Moonfin நீங்கள் அனைவரும் விரும்பி இருக்கிறீர்கள்';

  @override
  String get themeNeonPulse => 'நியான் பல்ஸ்';

  @override
  String get themeNeonPulseSubtitle =>
      'மெஜந்தா பளபளப்பு, சியான் உரை மற்றும் வலுவான குரோம் மாறுபாடு கொண்ட சின்த்வேவ் ஸ்டைலிங்';

  @override
  String get themeGlass => 'கிளாஸ்';

  @override
  String get themeGlassSubtitle =>
      'நகரும் சாய்வுப் பின்னணி, பனிபடர்ந்த மேற்பரப்புகள் மற்றும் Apple-நீல நிற தனித்துவத்துடன் கூடிய திரவ-கிளாஸ் பாணி';

  @override
  String get theme8BitHero => '8-பிட் ஹீரோ';

  @override
  String get theme8BitHeroSubtitle =>
      'தடிமனான வண்ணத்தட்டு, சதுரமான ஓரங்கள், கூர்மையான நிழல்கள் மற்றும் பிக்சல் எழுத்துருவுடன் கூடிய ரெட்ரோ பிக்சல்-கலை பாணி';

  @override
  String get embyConnectSignInSubtitle =>
      'உங்கள் Emby Connect கணக்கில் உள்நுழையவும்';

  @override
  String get emailOrUsername => 'மின்னஞ்சல் அல்லது பயனர் பெயர்';

  @override
  String get selectAServer => 'ஒரு சேவையகத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get tryAgain => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get noLinkedServers =>
      'இந்த Emby Connect கணக்குடன் எந்த சேவையகமும் இணைக்கப்படவில்லை';

  @override
  String get invalidEmbyConnectCredentials => 'தவறான Emby இணைப்புச் சான்றுகள்';

  @override
  String get invalidEmbyConnectLogin =>
      'தவறான Emby Connect பயனர்பெயர் அல்லது கடவுச்சொல்';

  @override
  String get embyConnectExchangeNotSupported =>
      'சேவையகம் Emby இணைப்பு பரிமாற்றத்தை ஆதரிக்காது';

  @override
  String get embyConnectNetworkError =>
      'Emby இணைப்பு அல்லது தேர்ந்தெடுக்கப்பட்ட சேவையகத்தைத் தொடர்பு கொள்ளும்போது நெட்வொர்க் பிழை';

  @override
  String get signInWithPlex => 'Plex மூலம் உள்நுழையவும்';

  @override
  String get plexLinkInstructions =>
      'எந்தச் சாதனத்திலும் plex.tv/link என்ற முகவரிக்குச் சென்று, இந்தக் குறியீட்டை உள்ளிடவும்';

  @override
  String get plexOpenLink => 'plex.tv/link-ஐத் திறக்கவும்';

  @override
  String get plexWaitingForApproval =>
      'நீங்கள் குறியீட்டுக்கு ஒப்புதல் அளிக்கக் காத்திருக்கிறது...';

  @override
  String get plexSignInWithPassword => 'கடவுச்சொல் மூலம் உள்நுழையவும்';

  @override
  String get plexVerificationCode => 'சரிபார்ப்புக் குறியீடு';

  @override
  String get plexNoServers =>
      'இந்தக் கணக்கில் Plex சேவையகங்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get loadingLinkedServers => 'இணைக்கப்பட்ட சேவையகங்களை ஏற்றுகிறது...';

  @override
  String get connectingToServerEllipsis => 'சேவையகத்துடன் இணைக்கிறது...';

  @override
  String get noReachableAddress => 'அணுகக்கூடிய முகவரி எதுவும் வழங்கப்படவில்லை';

  @override
  String get invalidServerExchangeResponse =>
      'சர்வர் எக்ஸ்சேஞ்ச் எண்ட்பாயிண்டிலிருந்து தவறான பதில்';

  @override
  String unableToConnectTo(String target) {
    return '$target உடன் இணைக்க முடியவில்லை';
  }

  @override
  String get exitApp => 'Moonfin இலிருந்து வெளியேறவா?';

  @override
  String get exitAppConfirmation => 'நிச்சயமாக வெளியேற விரும்புகிறீர்களா?';

  @override
  String get exit => 'வெளியேறு';

  @override
  String get gameMenu => 'மெனு';

  @override
  String get gamePaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get gameSaveState => 'நிலையைச் சேமி';

  @override
  String get games => 'விளையாட்டுகள்';

  @override
  String get gameLoadState => 'நிலையை ஏற்று';

  @override
  String get gameFastForward => 'வேகமாக முன்னோக்கி';

  @override
  String get gameOrientation => 'விளையாட்டுத் திரைத்திசை';

  @override
  String get gameOrientationSubtitle => 'விளையாடும்போது திரையின் திசை';

  @override
  String get landscape => 'கிடைமட்டம்';

  @override
  String get portrait => 'செங்குத்து';

  @override
  String get gameEmulatorSettings => 'எமுலேட்டர் அமைப்புகள்';

  @override
  String get gameNoCoreOptions =>
      'இந்தக் கோரில் மாற்றக்கூடிய விருப்பங்கள் எதுவும் இல்லை.';

  @override
  String get gameHoldToOpenMenu => 'மெனுவைத் திறக்க அழுத்திப் பிடிக்கவும்';

  @override
  String get gameKeepPlaying => 'தொடர்ந்து விளையாடு';

  @override
  String get gameSaveAndExit => 'சேமித்து வெளியேறு';

  @override
  String get gameExitGame => 'விளையாட்டிலிருந்து வெளியேறு';

  @override
  String get gameSavingBeforeExit => 'சேமிக்கிறது…';

  @override
  String get gameSaveFailedStillPlaying =>
      'நிலையைச் சேமிக்க முடியவில்லை. விளையாட்டு தொடர்கிறது.';

  @override
  String get gamePlaybackUnsupported =>
      'இந்தச் சாதனத்தில் விளையாட்டுகளை விளையாட இன்னும் ஆதரவு இல்லை.';

  @override
  String get noHomeRowsLoaded => 'முகப்பு வரிசைகளை ஏற்ற முடியவில்லை';

  @override
  String get noHomeRowsHint =>
      'செயலில் உள்ள வீட்டுப் பிரிவுகளைப் புதுப்பிக்க அல்லது குறைக்க முயற்சிக்கவும்.';

  @override
  String get retryHomeRows => 'முகப்பு வரிசைகளை மீண்டும் முயற்சிக்கவும்';

  @override
  String get guide => 'வழிகாட்டி';

  @override
  String get recordings => 'பதிவுகள்';

  @override
  String get schedule => 'அட்டவணை';

  @override
  String get series => 'தொடர்கள்';

  @override
  String get noItemsFound => 'பொருட்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get home => 'முகப்பு';

  @override
  String get browseAll => 'அனைத்தையும் உலாவவும்';

  @override
  String get genres => 'வகைகள்';

  @override
  String get collectionPlaceholder => 'சேகரிப்பு உருப்படிகள் இங்கே தோன்றும்';

  @override
  String get browseByLetter => 'கடிதம் மூலம் உலாவவும்';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'அகரவரிசையில் உலாவுதல் இங்கே தோன்றும்';

  @override
  String get suggestions => 'பரிந்துரைகள்';

  @override
  String get suggestionsPlaceholder =>
      'பரிந்துரைக்கப்பட்ட உருப்படிகள் இங்கே தோன்றும்';

  @override
  String get failedToLoadLibraries => 'நூலகங்களை ஏற்றுவதில் தோல்வி';

  @override
  String get noLibrariesFound => 'நூலகங்கள் இல்லை';

  @override
  String get library => 'நூலகம்';

  @override
  String get displaySettings => 'காட்சி அமைப்புகள்';

  @override
  String get allGenres => 'அனைத்து வகைகள்';

  @override
  String get noGenresFound => 'வகைகள் எதுவும் இல்லை';

  @override
  String failedToLoadFolderError(String error) {
    return 'கோப்புறையை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get thisFolderIsEmpty => 'இந்தக் கோப்புறை காலியாக உள்ளது';

  @override
  String itemCountLabel(int count) {
    return '$count உருப்படிகள்';
  }

  @override
  String get failedToLoadFavorites => 'பிடித்தவைகளை ஏற்ற முடியவில்லை';

  @override
  String get retry => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get noFavoritesYet => 'இன்னும் பிடித்தவை இல்லை';

  @override
  String get favorites => 'பிடித்தவை';

  @override
  String totalCountItems(int count) {
    return '$count உருப்படிகள்';
  }

  @override
  String get continuing => 'தொடர்கிறது';

  @override
  String get ended => 'முடிந்தது';

  @override
  String get seriesStatusUnreleased => 'வெளியிடப்படாதது';

  @override
  String get sortAndFilter => 'வரிசைப்படுத்தி வடிகட்டவும்';

  @override
  String get type => 'வகை';

  @override
  String get sortBy => 'வரிசைப்படுத்து';

  @override
  String get display => 'காட்சி';

  @override
  String get imageType => 'பட வகை';

  @override
  String get posterSize => 'போஸ்டர் அளவு';

  @override
  String get small => 'சிறியது';

  @override
  String get medium => 'நடுத்தர';

  @override
  String get large => 'பெரியது';

  @override
  String get extraLarge => 'கூடுதல் பெரியது';

  @override
  String get uiScaleGrandparents => 'தாத்தா பாட்டி';

  @override
  String get uiScaleGreatGrandparents => 'கொள்ளுத்தாத்தா-பாட்டி';

  @override
  String get scrollDirection => 'உருட்டும் திசை';

  @override
  String get scrollDirectionVertical => 'செங்குத்து';

  @override
  String get scrollDirectionHorizontal => 'கிடைமட்டம்';

  @override
  String libraryGenresTitle(String name) {
    return '$name — வகைகள்';
  }

  @override
  String get views => 'காட்சிகள்';

  @override
  String get albums => 'ஆல்பங்கள்';

  @override
  String get albumArtists => 'ஆல்பம் கலைஞர்கள்';

  @override
  String get artists => 'கலைஞர்கள்';

  @override
  String get bookmarks => 'புக்மார்க்குகள்';

  @override
  String get noSavedBookmarks =>
      'இந்தத் தலைப்புக்கான புக்மார்க்குகள் இதுவரை சேமிக்கப்படவில்லை.';

  @override
  String get openBook => 'புத்தகத்தைத் திற';

  @override
  String get chapter => 'அத்தியாயம்';

  @override
  String get page => 'பக்கம்';

  @override
  String get bookmark => 'புக்மார்க்';

  @override
  String get justNow => 'இப்போதுதான்';

  @override
  String minutesAgo(int count) {
    return '$count நிமி முன்';
  }

  @override
  String hoursAgo(int count) {
    return '$count மணி முன்';
  }

  @override
  String daysAgo(int count) {
    return '$count நாள் முன்';
  }

  @override
  String get discoverySubjects => 'கண்டுபிடிப்பு பாடங்கள்';

  @override
  String get apply => 'பயன்படுத்து';

  @override
  String get openLink => 'இணைப்பைத் திற';

  @override
  String get scanWithYourPhone => 'உங்கள் தொலைபேசி மூலம் ஸ்கேன் செய்யவும்';

  @override
  String get audiobookGenres => 'ஆடியோபுக் வகைகள்';

  @override
  String get scrollLeft => 'இடதுபுறமாக உருட்டவும்';

  @override
  String get scrollRight => 'வலதுபுறமாக உருட்டவும்';

  @override
  String get scrollToTop => 'மேலே செல்லவும்';

  @override
  String get couldNotLoadGenre => 'இந்த வகையை இப்போது ஏற்ற முடியவில்லை.';

  @override
  String get continueReading => 'தொடர்ந்து படிக்கவும்';

  @override
  String get savedHighlights => 'சேமிக்கப்பட்ட சிறப்பம்சங்கள்';

  @override
  String get continueListening => 'தொடர்ந்து கேளுங்கள்';

  @override
  String get listen => 'கேளுங்கள்';

  @override
  String get resume => 'தொடர்க';

  @override
  String get failedToLoadLibrary => 'நூலகத்தை ஏற்றுவதில் தோல்வி';

  @override
  String get popularNow => 'இப்போது பிரபலமானது';

  @override
  String get savedForLater => 'பின்னர் சேமிக்கப்பட்டது';

  @override
  String get topListens => 'அதிகம் கேட்பவர்கள்';

  @override
  String get unreadDiscoveries => 'படிக்காத கண்டுபிடிப்புகள்';

  @override
  String get pickUpAgain => 'மீண்டும் எடுக்கவும்';

  @override
  String get bookHighlightsDescription =>
      'சிறப்பம்சங்கள், பிடித்தவை அல்லது வாசிப்பு முன்னேற்றம் கொண்ட உங்கள் புத்தகங்கள்.';

  @override
  String get handPickedFromLibrary =>
      'உங்கள் நூலகத்திலிருந்து தேர்ந்தெடுக்கப்பட்டது.';

  @override
  String get handPickedFromListeningQueue =>
      'நீங்கள் கேட்கும் வரிசையில் இருந்து தேர்ந்தெடுக்கப்பட்டது.';

  @override
  String get booksWithHighlights =>
      'சிறப்பம்சங்கள், பிடித்தவை அல்லது வாசிப்பு முன்னேற்றம் கொண்ட புத்தகங்கள்.';

  @override
  String get jumpBackNarration =>
      'உங்கள் இடத்தை வேட்டையாடாமல் மீண்டும் கதைக்கு செல்லுங்கள்.';

  @override
  String get unreadBooksReady =>
      'அடுத்த அமைதியான நேரத்தில் படிக்காத புத்தகங்கள் தயார்.';

  @override
  String get quickAccessFavorites =>
      'நீங்கள் தொடர்ந்து வரும் புத்தகங்களுக்கு விரைவான அணுகல்.';

  @override
  String get searchAudiobooks => 'ஆடியோ புத்தகங்களைத் தேடுங்கள்';

  @override
  String get searchYourLibrary => 'உங்கள் நூலகத்தில் தேடவும்';

  @override
  String get pickUpStory => 'நீங்கள் விட்ட கதையை எடுங்கள்';

  @override
  String get savedPlacesChapters =>
      'நீங்கள் சேமித்த இடங்கள் மற்றும் முடிக்கப்படாத அத்தியாயங்கள்';

  @override
  String authorsCount(int count) {
    return '$count ஆசிரியர்கள்';
  }

  @override
  String genresCount(int count) {
    return '$count வகைகள்';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% முடிந்தது';
  }

  @override
  String get readyWhenYouAre => 'நீங்கள் இருக்கும் போது தயார்';

  @override
  String get details => 'விவரங்கள்';

  @override
  String get listeningRoom => 'கேட்கும் அறை';

  @override
  String get bookmarksAndProgress => 'புக்மார்க்குகள் & முன்னேற்றம்';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'வாசிப்பை முதன்மைப்படுத்தி உலாவ $count தலைப்புகள் வரிசைப்படுத்தப்பட்டுள்ளன.';
  }

  @override
  String get titles => 'தலைப்புகள்';

  @override
  String get allTitles => 'அனைத்து தலைப்புகள்';

  @override
  String get authors => 'ஆசிரியர்கள்';

  @override
  String get browseByAuthor => 'ஆசிரியர் மூலம் உலாவவும்';

  @override
  String get browseByGenre => 'வகையின்படி உலாவவும்';

  @override
  String get discover => 'கண்டறியவும்';

  @override
  String get noBookmarkedItems =>
      'இதுவரை புக்மார்க் செய்யப்பட்ட உருப்படிகள் எதுவும் இல்லை';

  @override
  String get nothingMatchesSection =>
      'இந்தப் பகுதிக்கு இன்னும் எதுவும் பொருந்தவில்லை. மற்றொரு தாவலை முயற்சிக்கவும் அல்லது நூலக ஒத்திசைவு முடிந்ததும் திரும்பி வரவும்.';

  @override
  String get audiobooks => 'ஆடியோ புத்தகங்கள்';

  @override
  String noLabelFound(String label) {
    return '$label எதுவும் இல்லை';
  }

  @override
  String get folder => 'கோப்புறை';

  @override
  String get filters => 'வடிப்பான்கள்';

  @override
  String get readingStatus => 'படிக்கும் நிலை';

  @override
  String get playedStatus => 'விளையாடிய நிலை';

  @override
  String get readStatus => 'படிக்கவும்';

  @override
  String get watched => 'பார்த்தவை';

  @override
  String get unread => 'படிக்காதது';

  @override
  String get unwatched => 'பார்க்காதவை';

  @override
  String get seriesStatus => 'தொடர் நிலை';

  @override
  String get allLibraries => 'அனைத்து நூலகங்கள்';

  @override
  String get books => 'புத்தகங்கள்';

  @override
  String get latestBooks => 'சமீபத்திய புத்தகங்கள்';

  @override
  String get latestAudiobooks => 'சமீபத்திய ஆடியோ புத்தகங்கள்';

  @override
  String get latestComics => 'சமீபத்திய காமிக்ஸ்';

  @override
  String get comics => 'காமிக்ஸ்';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count புத்தகங்கள்',
      one: '1 புத்தகம்',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'புத்தகம்';

  @override
  String get bookFormatAudiobook => 'ஆடியோ புத்தகம்';

  @override
  String get bookFormatComic => 'காமிக்';

  @override
  String get noBooksFound =>
      'இந்த ஆசிரியருக்கு புத்தகங்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get noBooksFoundDescription =>
      'இந்த நூலகத்தில் இன்னும் புத்தகங்கள், ஒலிப்புத்தகங்கள் அல்லது காமிக்ஸ் எதுவும் இல்லை.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% படித்தது';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time மீதம்';
  }

  @override
  String get bookHeroRead => 'படிக்க';

  @override
  String get bookHeroListen => 'கேட்க';

  @override
  String get author => 'ஆசிரியர்';

  @override
  String get unknownAuthor => 'அறியப்படாத ஆசிரியர்';

  @override
  String get uncategorized => 'வகைப்படுத்தப்படாத';

  @override
  String get overview => 'கண்ணோட்டம்';

  @override
  String get noLibrivoxDescription =>
      'இந்த தலைப்புக்கு இதுவரை LibriVox மூலம் எந்த விளக்கமும் வழங்கப்படவில்லை.';

  @override
  String get readers => 'வாசகர்கள்';

  @override
  String get openLinks => 'இணைப்புகளைத் திற';

  @override
  String get librivoxPage => 'LibriVox பக்கம்';

  @override
  String get internetArchive => 'இணைய காப்பகம்';

  @override
  String get rssFeed => 'ஆர்எஸ்எஸ் ஊட்டம்';

  @override
  String get downloadZip => 'ஜிப்பைப் பதிவிறக்கவும்';

  @override
  String sectionCountLabel(int count) {
    return '$count பிரிவுகள்';
  }

  @override
  String firstPublished(int year) {
    return 'முதல் வெளியீடு $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'இந்த தலைப்புக்கான மேலோட்டம் Open Library இலிருந்து இன்னும் கிடைக்கவில்லை.';

  @override
  String get subjects => 'பாடங்கள்';

  @override
  String get all => 'அனைத்து';

  @override
  String booksCount(int count) {
    return '$count புத்தகங்கள்';
  }

  @override
  String get couldNotLoadSubject => 'இந்த தலைப்பை இப்போது ஏற்ற முடியவில்லை.';

  @override
  String get audiobookDetails => 'ஆடியோ புத்தக விவரங்கள்';

  @override
  String authorsCountTitle(int count) {
    return '$count ஆசிரியர்கள்';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஆடியோ புத்தகங்கள்',
      one: '1 ஆடியோ புத்தகம்',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ட்ராக் பட்டியல்';

  @override
  String get itemListPlaceholder => 'உருப்படி பட்டியல் இங்கே தோன்றும்';

  @override
  String get failedToLoad => 'ஏற்றுவதில் தோல்வி';

  @override
  String get delete => 'நீக்கு';

  @override
  String get save => 'சேமி';

  @override
  String get moreLikeThis => 'இது போன்ற மேலும்';

  @override
  String get castAndCrew => 'நடிகர்கள் & குழுவினர்';

  @override
  String get collection => 'சேகரிப்பு';

  @override
  String get episodes => 'அத்தியாயங்கள்';

  @override
  String get nextUp => 'அடுத்தது';

  @override
  String get seasons => 'சீசன்கள்';

  @override
  String get chapters => 'அத்தியாயங்கள்';

  @override
  String get features => 'அம்சங்கள்';

  @override
  String get movies => 'திரைப்படங்கள்';

  @override
  String get musicVideos => 'இசை வீடியோக்கள்';

  @override
  String get other => 'மற்றவை';

  @override
  String get discography => 'டிஸ்கோகிராபி';

  @override
  String get similarArtists => 'ஒத்த கலைஞர்கள்';

  @override
  String get tableOfContents => 'பொருளடக்கம்';

  @override
  String get tracklist => 'ட்ராக்லிஸ்ட்';

  @override
  String discNumber(int number) {
    return 'வட்டு $number';
  }

  @override
  String get biography => 'சுயசரிதை';

  @override
  String get authorDetails => 'ஆசிரியர் விவரங்கள்';

  @override
  String get noOverviewAvailable =>
      'இந்த தலைப்புக்கான மேலோட்டம் இன்னும் கிடைக்கவில்லை.';

  @override
  String get noBiographyAvailable =>
      'இந்த ஆசிரியரின் சுயசரிதை எதுவும் கிடைக்கவில்லை.';

  @override
  String get unableToLoadAuthorDetails =>
      'இப்போது ஆசிரியர் விவரங்களை ஏற்ற முடியவில்லை.';

  @override
  String published(int year) {
    return 'வெளியீடு $year';
  }

  @override
  String get publicationDateUnknown => 'வெளியீட்டு தேதி தெரியவில்லை';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சீசன்கள்',
      one: '1 சீசன்',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time க்கு முடியும்';
  }

  @override
  String get items => 'உருப்படிகள்';

  @override
  String get extras => 'கூடுதல் அம்சங்கள்';

  @override
  String get additionalParts => 'கூடுதல் பகுதிகள்';

  @override
  String get behindTheScenes => 'திரைக்குப் பின்னால்';

  @override
  String get deletedScenes => 'நீக்கப்பட்ட காட்சிகள்';

  @override
  String get featurettes => 'சிறப்புத் தொகுப்புகள்';

  @override
  String get interviews => 'நேர்காணல்கள்';

  @override
  String get scenes => 'காட்சிகள்';

  @override
  String get shorts => 'குறும்படங்கள்';

  @override
  String get trailers => 'டிரெய்லர்கள்';

  @override
  String timeRemaining(String time) {
    return '$time மீதம்';
  }

  @override
  String endsIn(String time) {
    return '$time இல் முடியும்';
  }

  @override
  String get view => 'காண்க';

  @override
  String get resumeReading => 'மீண்டும் படிக்கவும்';

  @override
  String get read => 'படிக்கவும்';

  @override
  String resumeFrom(String position) {
    return '$position இலிருந்து தொடரவும்';
  }

  @override
  String get play => 'இயக்கு';

  @override
  String get startOver => 'மீண்டும் தொடங்குங்கள்';

  @override
  String get restart => 'மறுதொடக்கம்';

  @override
  String get readOffline => 'ஆஃப்லைனில் படிக்கவும்';

  @override
  String get playOffline => 'ஆஃப்லைனில் விளையாடு';

  @override
  String get audio => 'ஆடியோ';

  @override
  String get subtitles => 'வசன வரிகள்';

  @override
  String get version => 'பதிப்பு';

  @override
  String get cast => 'அலைபரப்பு';

  @override
  String get castMembers => 'அலைபரப்பு';

  @override
  String get trailer => 'டிரெய்லர்';

  @override
  String get finished => 'முடிந்தது';

  @override
  String get favorited => 'பிடித்தது';

  @override
  String get favorite => 'பிடித்தது';

  @override
  String get playlist => 'பிளேலிஸ்ட்';

  @override
  String get downloaded => 'பதிவிறக்கம் செய்யப்பட்டது';

  @override
  String get finalizingDownload => 'இறுதி செய்கிறது…';

  @override
  String get queuedDownload => 'வரிசையில் உள்ளது';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'மேலும் $count வரிசையில் உள்ளன',
      one: 'மேலும் 1 வரிசையில் உள்ளது',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'அனைத்தையும் பதிவிறக்கவும்';

  @override
  String get download => 'பதிவிறக்கவும்';

  @override
  String get deleteDownloaded => 'பதிவிறக்கியதை நீக்கு';

  @override
  String get goToSeries => 'தொடருக்குச் செல்லவும்';

  @override
  String get goToAlbum => 'ஆல்பத்திற்கு செல்க';

  @override
  String get goToArtist => 'கலைஞரிடம் செல்லுங்கள்';

  @override
  String get goToAlbumOrArtist => 'ஆல்பம் அல்லது கலைஞருக்குச் செல்';

  @override
  String get editMetadata => 'மெட்டாடேட்டாவைத் திருத்தவும்';

  @override
  String get less => 'குறைவாக';

  @override
  String get more => 'மேலும்';

  @override
  String get deleteItem => 'உருப்படியை நீக்கு';

  @override
  String get deletePlaylist => 'பிளேலிஸ்ட்டை நீக்கு';

  @override
  String get deletePlaylistMessage =>
      'இந்த பிளேலிஸ்ட்டை சர்வரில் இருந்து நீக்கவா?';

  @override
  String get deleteItemMessage => 'சேவையகத்திலிருந்து இந்த உருப்படியை நீக்கவா?';

  @override
  String get failedToDeletePlaylist => 'பிளேலிஸ்ட்டை நீக்க முடியவில்லை';

  @override
  String get failedToDeleteItem => 'உருப்படியை நீக்க முடியவில்லை';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'நீக்கும் செயல் பின்வரும் பிழையால் தோல்வியடைந்தது: $error';
  }

  @override
  String get renamePlaylist => 'பிளேலிஸ்ட்டை மறுபெயரிடவும்';

  @override
  String get playlistName => 'பிளேலிஸ்ட் பெயர்';

  @override
  String get deleteDownloadedAlbum => 'பதிவிறக்கம் செய்யப்பட்ட ஆல்பத்தை நீக்கு';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" க்காகப் பதிவிறக்கிய தடங்களை நீக்கவா?';
  }

  @override
  String get downloadedTracksDeleted =>
      'பதிவிறக்கம் செய்யப்பட்ட தடங்கள் நீக்கப்பட்டன';

  @override
  String get downloadedTracksDeleteFailed =>
      'பதிவிறக்கம் செய்யப்பட்ட சில டிராக்குகளை நீக்க முடியவில்லை';

  @override
  String get noTracksLoaded => 'தடங்கள் ஏற்றப்படவில்லை';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel எதுவும் ஏற்றப்படவில்லை';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title பதிவிறக்குகிறது ($count உருப்படிகள்)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'சர்வரிலிருந்து \"$name\" ஐ நிச்சயமாக நீக்க வேண்டுமா? இந்தச் செயலைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get itemDeleted => 'உருப்படி நீக்கப்பட்டது';

  @override
  String get noPlayableTrailerFound => 'இயக்கக்கூடிய டிரெய்லர் எதுவும் இல்லை.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'ஆதரிக்கப்படாத புத்தக வடிவம்: .$extension';
  }

  @override
  String get audioTrack => 'ஆடியோ டிராக்';

  @override
  String get noOtherAudioTracks => 'வேறு ஒலித்தடங்கள் இல்லை';

  @override
  String get subtitleTrack => 'வசன வரி';

  @override
  String get none => 'எதுவுமில்லை';

  @override
  String get downloadSubtitlesLabel => 'வசனங்களைப் பதிவிறக்கவும்...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles செருகுநிரலைப் பயன்படுத்தி தேடவும்';

  @override
  String get downloadSubtitles => 'வசனங்களைப் பதிவிறக்கவும்';

  @override
  String get searchingSubtitles => 'வசனங்களைத் தேடுகிறது…';

  @override
  String get fetchingSubtitles => 'வசனங்களைப் பெறுகிறது';

  @override
  String get downloadingSubtitle => 'வசனம் பதிவிறக்கப்படுகிறது…';

  @override
  String get selectedSubtitleInvalid => 'தேர்ந்தெடுக்கப்பட்ட வசனம் தவறானது.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'வசன வரிகள் பதிவிறக்கப்பட்டு தேர்ந்தெடுக்கப்பட்டன: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'வசனம் பதிவிறக்கப்பட்டது. Jellyfin உருப்படியைப் புதுப்பிக்கும் போது தோன்றுவதற்கு சிறிது நேரம் ஆகலாம்.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language க்கான தொலைநிலை வசன வரிகள் எதுவும் இல்லை.';
  }

  @override
  String get selectVersion => 'பதிப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String versionNumber(int number) {
    return 'பதிப்பு $number';
  }

  @override
  String get downloadAllQuality => 'அனைத்தையும் பதிவிறக்கவும் - தரம்';

  @override
  String get downloadQuality => 'தரவிறக்கம்';

  @override
  String get downloadQualityHigh => 'உயர்';

  @override
  String get downloadQualityMedium => 'நடுத்தர';

  @override
  String get downloadQualityLow => 'குறைந்த';

  @override
  String get downloadQualityMobile => 'மொபைல்';

  @override
  String get originalFileNoReencoding => 'அசல் கோப்பு, மறு-குறியீடு இல்லை';

  @override
  String get originalFilesNoReencoding => 'அசல் கோப்புகள், மறு-குறியீடு இல்லை';

  @override
  String get noEpisodesLoaded => 'எபிசோடுகள் ஏற்றப்படவில்லை';

  @override
  String get downloadScopeTitle => 'எவற்றைப் பதிவிறக்க வேண்டும்';

  @override
  String get downloadAllEpisodes => 'அனைத்து அத்தியாயங்கள்';

  @override
  String get downloadUnwatchedEpisodes => 'பார்க்கப்படாத அனைத்து அத்தியாயங்கள்';

  @override
  String get downloadAllMovies => 'அனைத்துத் திரைப்படங்கள்';

  @override
  String get downloadUnwatchedMovies => 'பார்க்கப்படாத அனைத்துத் திரைப்படங்கள்';

  @override
  String get downloadAllItems => 'அனைத்து உருப்படிகள்';

  @override
  String get downloadUnwatchedItems => 'பார்க்கப்படாத அனைத்து உருப்படிகள்';

  @override
  String get downloadScopeLoading => 'உருப்படிகள் ஏற்றப்படுகின்றன...';

  @override
  String get downloadScopeLoadFailed =>
      'பதிவிறக்குவதற்கான உருப்படிகளை ஏற்ற முடியவில்லை';

  @override
  String downloadEstimateTotal(String size) {
    return 'மொத்தம் ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total-இல் $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'மொத்தம் $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count தெரியவில்லை';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name பதிவிறக்குகிறது ($quality)...';
  }

  @override
  String get deleteDownloadedFiles =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்புகளை நீக்கவும்';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel க்கான உள்ளூர் கோப்புகளை நீக்கவா?\n\nஇது சேமிப்பிட இடத்தைக் காலி செய்யும். பின்னர் மீண்டும் பதிவிறக்கலாம்.';
  }

  @override
  String get downloadedFilesDeleted =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்புகள் நீக்கப்பட்டன';

  @override
  String get failedToDeleteFiles => 'கோப்புகளை நீக்க முடியவில்லை';

  @override
  String get deleteFiles => 'கோப்புகளை நீக்கு';

  @override
  String get director => 'இயக்குனர்';

  @override
  String get starring => 'நடிப்பு';

  @override
  String get directors => 'இயக்குநர்கள்';

  @override
  String get writer => 'எழுத்தாளர்';

  @override
  String get writers => 'திரைக்கதை ஆசிரியர்கள்';

  @override
  String get episodeDirector => 'அத்தியாய இயக்குநர்';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (அத்தியாய இயக்குநர்)';
  }

  @override
  String get episodeWriter => 'அத்தியாய எழுத்தாளர்';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (அத்தியாய எழுத்தாளர்)';
  }

  @override
  String get guestStar => 'கௌரவ நடிகர்';

  @override
  String guestStarWithRole(String role) {
    return '$role (கௌரவ நடிகர்)';
  }

  @override
  String get studio => 'ஸ்டுடியோ';

  @override
  String studioMoreCount(int count) {
    return '+$count மேலும்';
  }

  @override
  String totalEpisodes(int count) {
    return '$count அத்தியாயங்கள்';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'அத்தியாயம் $number';
  }

  @override
  String chapterNumber(int number) {
    return 'அத்தியாயம் $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தடங்கள்',
      one: '1 தடம்',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்கள்',
      one: '1 அத்தியாயம்',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'பிறப்பு $date';
  }

  @override
  String died(String date) {
    return 'இறப்பு $date';
  }

  @override
  String age(int age) {
    return 'வயது $age';
  }

  @override
  String get showLess => 'குறைவாகக் காட்டு';

  @override
  String get readMore => 'மேலும் படிக்க';

  @override
  String get shuffle => 'ஷஃபிள்';

  @override
  String get shuffleAll => 'அனைத்தையும் கலைத்து இயக்கு';

  @override
  String get shuffleAllMusic => 'எல்லா இசையையும் கலைத்து இயக்கு';

  @override
  String get carSignInPrompt => 'உங்கள் ஃபோனில் Moonfin இல் உள்நுழையவும்';

  @override
  String get carServerUnreachable => 'உங்கள் சர்வரை அணுக முடியவில்லை';

  @override
  String get carListenNow => 'இப்போது கேட்க';

  @override
  String get carRecentlyPlayed => 'சமீபத்தில் கேட்டவை';

  @override
  String get carInstantMix => 'உடனடி மிக்ஸ்';

  @override
  String downloadsCount(int count) {
    return '$count பதிவிறக்கங்கள்';
  }

  @override
  String get perfectMatch => 'சரியான போட்டி';

  @override
  String get aiTranslated => 'AI மொழிபெயர்ப்பு';

  @override
  String get machineTranslated => 'இயந்திர மொழிபெயர்ப்பு';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'மோனோ';

  @override
  String get stereo => 'ஸ்டீரியோ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'தொலைநிலை வசன வரி $action செய்ய இந்தப் பயனருக்கு Jellyfin வசன வரி மேலாண்மை அனுமதி தேவை.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'தொலைநிலை வசன வரி $action செய்ய இந்த உருப்படி சர்வரில் கிடைக்கவில்லை.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'தொலைநிலை வசன வரி $action தோல்வியடைந்தது: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'தொலைநிலை வசன வரி $action தோல்வியடைந்தது (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'தொலைநிலை வசன வரிகளை $action செய்ய முடியவில்லை.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" க்காகப் பதிவிறக்கிய எல்லா அத்தியாயங்களும்';
  }

  @override
  String get deleteSeasonFiles =>
      'இந்த சீசனில் பதிவிறக்கம் செய்யப்பட்ட அனைத்து அத்தியாயங்களும்';

  @override
  String get stillWatching => 'இன்னும் பார்க்கிறதா?';

  @override
  String get unableToLoadTrailerStream =>
      'டிரெய்லர் ஸ்ட்ரீமை ஏற்ற முடியவில்லை.';

  @override
  String get trailerTimedOut => 'டிரெய்லர் ஏற்றும் போது நேரம் முடிந்தது.';

  @override
  String get playbackFailedForTrailer => 'இந்த டிரெய்லரை இயக்க முடியவில்லை.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ஆஃப்லைன் பிளேபேக்கின் போது அனுப்புதல் கிடைக்காது.';

  @override
  String castActionFailed(String label, String error) {
    return '$label செயல் தோல்வியடைந்தது: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'காஸ்ட் ஒலி அளவை அமைக்க முடியவில்லை: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label கட்டுப்பாடுகள்';
  }

  @override
  String get deviceVolume => 'சாதனத்தின் அளவு';

  @override
  String get unavailable => 'கிடைக்கவில்லை';

  @override
  String get pause => 'இடைநிறுத்து';

  @override
  String get syncPosition => 'ஒத்திசைவு நிலை';

  @override
  String stopCast(String label) {
    return '$label ஐ நிறுத்து';
  }

  @override
  String get playerQueue => 'இயக்க வரிசை';

  @override
  String get playerPreviousQueueItem => 'வரிசையில் முந்தைய உருப்படி';

  @override
  String get playerNextQueueItem => 'வரிசையில் அடுத்த உருப்படி';

  @override
  String get queueIsEmpty => 'வரிசை காலியாக உள்ளது';

  @override
  String trackNumber(int number) {
    return 'தடம் $number';
  }

  @override
  String get remotePlayback => 'ரிமோட் பிளேபேக்';

  @override
  String get castingToGoogleCast => 'Google Castக்கு அனுப்புதல்';

  @override
  String get castingViaAirPlay => 'AirPlay வழியாக அனுப்புதல்';

  @override
  String get castingViaDlna => 'DLNA வழியாக அனுப்புதல்';

  @override
  String secondsCount(int seconds) {
    return '$seconds வினாடிகள்';
  }

  @override
  String get longPressToUnlock => 'திறக்க நீண்ட நேரம் அழுத்தவும்';

  @override
  String get off => 'ஆஃப்';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ஆட்டோ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ஆடியோ தாமதம்';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'வசனம் தாமதம்';

  @override
  String get reset => 'மீட்டமை';

  @override
  String get unknown => 'தெரியவில்லை';

  @override
  String get unknownSize => 'தெரியாத அளவு';

  @override
  String get unknownCodec => 'அறியப்படாத கோடெக்';

  @override
  String get playbackInformation => 'பின்னணி தகவல்';

  @override
  String get showMpvStats => 'mpv புள்ளிவிவரங்களைக் காட்டு (Shift+I)';

  @override
  String get hideMpvStats => 'mpv புள்ளிவிவரங்களை மறை (Shift+I)';

  @override
  String get showPlaybackStats => 'இயக்கப் புள்ளிவிவரங்களைக் காட்டு';

  @override
  String get hidePlaybackStats => 'இயக்கப் புள்ளிவிவரங்களை மறை';

  @override
  String get playbackStatsNetworkActivity => 'நெட்வொர்க் செயல்பாடு';

  @override
  String get playbackStatsBufferHealth => 'பஃபர் நிலை';

  @override
  String get playbackStatsBufferMemory => 'பஃபர் நினைவகம்';

  @override
  String get playbackStatsRebuffers => 'மறு பஃபரிங்';

  @override
  String get keyboardShortcutsTitle => 'விசைப்பலகைக் குறுக்குவழிகள்';

  @override
  String get keyboardShortcutsSubtitle =>
      'செயலி, வீடியோ இயக்கி மற்றும் வாசிப்பானுக்கான விசைகள்';

  @override
  String get keyboardShortcutsPlayerHint =>
      'வீடியோ இயங்கும்போது இயக்கியை விட்டு வெளியேறாமல் இந்தப் பட்டியலைப் பார்க்க, ? அல்லது F1 விசையை அழுத்தவும்.';

  @override
  String get keyboardShortcutsSectionApp => 'எங்கும்';

  @override
  String get keyboardShortcutsSectionAppScope => 'எந்தத் திரையிலும்';

  @override
  String get keyboardShortcutsSectionPlayer => 'வீடியோ இயக்கி';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'வீடியோ திறந்திருக்கும், இயங்கும் அல்லது இடைநிறுத்தப்பட்ட நிலையில்';

  @override
  String get keyboardShortcutsSectionReader =>
      'புத்தகம் மற்றும் காமிக் வாசிப்பான்';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'புத்தகம் அல்லது காமிக் படிக்கும்போது';

  @override
  String get keyNameArrowKeys => 'அம்புக்குறி விசைகள்';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'பேக்ஸ்பேஸ்';

  @override
  String get keyNameDelete => 'நீக்கு';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'முகப்பு';

  @override
  String get keyNameEnd => 'முடிவு';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'ஸ்க்ரோல் வீல்';

  @override
  String get shortcutMoveFocus => 'உருப்படிகளுக்கு இடையே நகர்';

  @override
  String get shortcutActivate => 'தேர்ந்தெடுத்த உருப்படியைத் திற';

  @override
  String get shortcutGoBack => 'பின்செல்';

  @override
  String get shortcutToggleFullscreen => 'முழுத்திரையை இயக்கு அல்லது முடக்கு';

  @override
  String get shortcutQuit => 'Moonfin-இலிருந்து வெளியேறு';

  @override
  String get shortcutPlayPause => 'இயக்கு அல்லது இடைநிறுத்து';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'கட்டுப்பாடுகளைக் காட்டு, காட்டப்பட்டிருந்தால் இயக்கு/இடைநிறுத்து';

  @override
  String get shortcutSeekBack =>
      'பின்னோக்கிச் செல் (அதிகம் நகர அழுத்திப் பிடி)';

  @override
  String get shortcutSeekForward =>
      'முன்னோக்கிச் செல் (அதிகம் நகர அழுத்திப் பிடி)';

  @override
  String get shortcutVolumeUp => 'ஒலியை அதிகரி';

  @override
  String get shortcutVolumeDown => 'ஒலியைக் குறை';

  @override
  String get shortcutMute => 'ஒலியை முடக்கு அல்லது இயக்கு';

  @override
  String get shortcutToggleSubtitles => 'வசனங்களை இயக்கு அல்லது முடக்கு';

  @override
  String get shortcutSlower => 'வேகத்தைக் குறை';

  @override
  String get shortcutFaster => 'வேகத்தை அதிகரி';

  @override
  String get shortcutPlaybackInfo => 'இயக்கத் தகவலைக் காட்டு';

  @override
  String get shortcutMpvStats => 'mpv புள்ளிவிவரங்களை இயக்கு அல்லது முடக்கு';

  @override
  String get shortcutRecropBlackBars =>
      'கருப்புப் பட்டைகளை மீண்டும் கிராப் செய்';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'முழுத்திரையிலிருந்து வெளியேறு, முழுத்திரையில் இல்லையென்றால் நிறுத்து';

  @override
  String get shortcutHideControls => 'கட்டுப்பாடுகளை மறை';

  @override
  String get shortcutStopPlayback => 'இயக்கத்தை நிறுத்து';

  @override
  String get shortcutNextItem => 'அடுத்த உருப்படி';

  @override
  String get shortcutPreviousItem => 'முந்தைய உருப்படி';

  @override
  String get shortcutSkipSegment =>
      'காட்டப்படும்போது அறிமுகம் அல்லது நன்றியுரையைத் தவிர்';

  @override
  String get shortcutShowShortcuts => 'இந்தப் பட்டியலைக் காட்டு';

  @override
  String get shortcutNextPage => 'அடுத்த பக்கம்';

  @override
  String get shortcutPreviousPage => 'முந்தைய பக்கம்';

  @override
  String get shortcutScrollPage => 'பக்கத்தை ஸ்க்ரோல் செய் (மின்புத்தகங்கள்)';

  @override
  String get shortcutFirstPage => 'முதல் பக்கம், அல்லது பகுதியின் தொடக்கம்';

  @override
  String get shortcutLastPage => 'கடைசிப் பக்கம், அல்லது பகுதியின் முடிவு';

  @override
  String get shortcutZoom => 'பெரிதாக்கு அல்லது சிறிதாக்கு (காமிக்ஸ்)';

  @override
  String get shortcutResetZoom => 'ஜூம் அளவை மீட்டமை (காமிக்ஸ்)';

  @override
  String get playback => 'பின்னணி';

  @override
  String get playMethod => 'விளையாடும் முறை';

  @override
  String get directPlay => 'நேரடி விளையாட்டு';

  @override
  String get directStream => 'நேரடி ஸ்ட்ரீம்';

  @override
  String get transcoding => 'டிரான்ஸ்கோடிங்';

  @override
  String get transcodeReasons => 'டிரான்ஸ்கோட் காரணங்கள்';

  @override
  String get player => 'பிளேயர்';

  @override
  String get container => 'கொள்கலன்';

  @override
  String get bitrate => 'பிட்ரேட்';

  @override
  String get video => 'வீடியோ';

  @override
  String get resolution => 'தீர்மானம்';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'வீடியோ ரெண்டரர்';

  @override
  String get videoRendererDescription =>
      'நேட்டிவ் சாளரம் மிகவும் சீரான இயக்கத்தைத் தரும், HDR-ஐ மாற்றமின்றித் திரைக்கு அனுப்பும். வீடியோ சரியாக இயங்கவில்லை என்றால் வேறொரு விருப்பத்தை முயற்சிக்கவும்.';

  @override
  String get videoRendererNativeWindow =>
      'நேட்டிவ் சாளரம் (பரிந்துரைக்கப்படுகிறது)';

  @override
  String get videoRendererNativeHdrOnly => 'HDR-க்கு மட்டும் நேட்டிவ் சாளரம்';

  @override
  String get videoRendererInApp => 'செயலிக்குள் (பழையது)';

  @override
  String get track => 'ட்ராக்';

  @override
  String get channels => 'சேனல்கள்';

  @override
  String get format => 'வடிவம்';

  @override
  String get external => 'வெளி';

  @override
  String get embedded => 'உட்பொதிக்கப்பட்டது';

  @override
  String castSessionError(String protocol) {
    return '$protocol அமர்வுப் பிழை';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'புத்தக விவரங்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'பயன்பாட்டில் EPUB ரெண்டரிங் இன்னும் இந்த பிளாட்ஃபார்மில் கிடைக்கவில்லை.';

  @override
  String get bookReadingUnavailableTitle =>
      'Apple TV-இல் புத்தகங்களைப் படிக்க முடியாது';

  @override
  String get bookReadingUnavailableMessage =>
      'இதைப் படிக்க தொலைபேசி, டேப்லெட் அல்லது கணினியில் Moonfin-இல் திறக்கவும். ஆடியோ புத்தகங்கள் இங்கும் இயங்கும்.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'இந்த வடிவத்தை (.$extension) இன்னும் ஆப்ஸில் காட்ட முடியாது.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'உட்பொதிக்கப்பட்ட ஆவண ரெண்டரிங் இந்த மேடையில் இல்லை.';

  @override
  String get couldNotOpenExternalViewer =>
      'வெளிப்புற பார்வையாளரைத் திறக்க முடியவில்லை.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ஆப்ஸ் ரீடரைத் திறக்க முடியவில்லை: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label இல் புக்மார்க் ஏற்கனவே சேமிக்கப்பட்டுள்ளது.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'புக்மார்க் சேர்க்கப்பட்டது: $label';
  }

  @override
  String get noBookmarksYet =>
      'இதுவரை புக்மார்க்குகள் இல்லை.\nஉங்கள் நிலையைச் சேமிக்க, படிக்கும் போது புக்மார்க் ஐகானைத் தட்டவும்.';

  @override
  String get noTableOfContentsAvailable => 'உள்ளடக்க அட்டவணை இல்லை';

  @override
  String pageLabel(int number) {
    return 'பக்கம் $number';
  }

  @override
  String get position => 'பதவி';

  @override
  String get bookReader => 'புத்தக வாசிப்பாளர்';

  @override
  String formatExtension(String extension) {
    return 'வடிவம்: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% படித்தது';
  }

  @override
  String get updating => 'புதுப்பிக்கிறது...';

  @override
  String get markUnread => 'படிக்காததைக் குறிக்கவும்';

  @override
  String get markAsRead => 'படித்ததாகக் குறி';

  @override
  String get reloadReader => 'ரீடரை மீண்டும் ஏற்றவும்';

  @override
  String get noPagesFound => 'பக்கங்கள் எதுவும் இல்லை.';

  @override
  String get failedToDecodePageImage =>
      'பக்கப் படத்தை டிகோட் செய்வதில் தோல்வி.';

  @override
  String resetZoom(String zoom) {
    return 'ஜூமை மீட்டமை (${zoom}x)';
  }

  @override
  String get singlePage => 'ஒற்றை பக்கம்';

  @override
  String get twoPageSpread => 'இரண்டு பக்க பரவல்';

  @override
  String get addBookmark => 'புக்மார்க்கைச் சேர்க்கவும்';

  @override
  String get bookmarksEllipsis => 'புக்மார்க்குகள்...';

  @override
  String get markedAsRead => 'படித்ததாகக் குறிக்கப்பட்டது';

  @override
  String get markedAsUnread => 'படிக்காததாகக் குறிக்கப்பட்டது';

  @override
  String failedToUpdateReadState(String error) {
    return 'படித்த நிலையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get themeSystem => 'தீம்: அமைப்பு';

  @override
  String get themeLight => 'தீம்: ஒளி';

  @override
  String get themeDark => 'தீம்: இருள்';

  @override
  String get themeSepia => 'தீம்: செபியா';

  @override
  String get invertColorsFixedLayout => 'தலைகீழ் நிறங்கள் (நிலையான தளவமைப்பு)';

  @override
  String get invertColorsPdf => 'தலைகீழ் நிறங்கள் (PDF)';

  @override
  String get preparingInAppReader => 'ஆப்ஸ் ரீடரை தயார் செய்கிறது...';

  @override
  String get pdfDataNotAvailable => 'PDF தரவு கிடைக்கவில்லை.';

  @override
  String get readerFallbackModeActive =>
      'ரீடர் ஃபால்பேக் பயன்முறை செயலில் உள்ளது';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return '$extension கோப்புகளுக்கான உள்ளமைந்த ஆவண எஞ்சினை இந்தத் தளத்தால் இயக்க முடியாது.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'ஆதரிக்கப்படும் இயங்குதள இலக்குக்கு (Android, iOS, macOS) மாறிய பிறகு ரீலோட் ரீடரைப் பயன்படுத்தவும்.';

  @override
  String get openExternally => 'வெளிப்புறமாக திறக்கவும்';

  @override
  String get noEpubChaptersFound => 'EPUB அத்தியாயங்கள் எதுவும் இல்லை.';

  @override
  String get readerNotReady => 'வாசகர் தயாராக இல்லை.';

  @override
  String get seriesRecordings => 'தொடர் பதிவுகள்';

  @override
  String get now => 'இப்போது';

  @override
  String get sports => 'விளையாட்டு';

  @override
  String get news => 'செய்தி';

  @override
  String get kids => 'குழந்தைகள்';

  @override
  String get premiere => 'பிரீமியர்';

  @override
  String get guideRepeatBadge => 'மீண்டும் செய்யவும்';

  @override
  String get guideTimeline => 'வழிகாட்டி காலவரிசை';

  @override
  String failedToLoadGuide(String error) {
    return 'வழிகாட்டியை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get noChannelsFound => 'சேனல்கள் எதுவும் இல்லை';

  @override
  String get noProgramData => 'நிகழ்ச்சித் தகவல் இல்லை';

  @override
  String get liveBadge => 'நேரலை';

  @override
  String get liveTvJumpToLive => 'நேரலைக்குச் செல்';

  @override
  String guideNextProgram(String time, String title) {
    return 'அடுத்து: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes நிமி மீதம்';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours மணி மீதம்';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours மணி $minutes நிமி மீதம்';
  }

  @override
  String get movie => 'திரைப்படம்';

  @override
  String get removedFromFavoriteChannels =>
      'பிடித்த சேனல்களில் இருந்து அகற்றப்பட்டது';

  @override
  String get addedToFavoriteChannels => 'பிடித்த சேனல்களில் சேர்க்கப்பட்டது';

  @override
  String get failedToUpdateFavoriteChannel =>
      'பிடித்த சேனலைப் புதுப்பிக்க முடியவில்லை';

  @override
  String get unfavoriteChannel => 'பிடிக்காத சேனல்';

  @override
  String get favoriteChannel => 'பிடித்த சேனல்';

  @override
  String get record => 'பதிவு செய்';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'அடுத்த தொடர் பதிவு: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'தொடர் பதிவு திட்டமிடப்பட்டுள்ளது, ஆனால் நிகழ்ச்சி வழிகாட்டியில் வரவிருக்கும் அத்தியாயங்கள் இல்லை';

  @override
  String get seriesRecordingSkipsShowing =>
      'தொடர் பதிவு இந்த ஒளிபரப்பைத் தவிர்க்கும்';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'எந்த அத்தியாயங்களைப் பதிவு செய்ய வேண்டும்?';

  @override
  String get seriesRecordingAllEpisodes => 'எல்லா அத்தியாயங்களும்';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'மறுஒளிபரப்புகள் உட்பட அனைத்து ஒளிபரப்புகளும்';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'இதுவரை பதிவு செய்யப்படாத அத்தியாயங்கள்';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'உங்கள் நூலகத்தில் ஏற்கெனவே உள்ள அத்தியாயங்களைத் தவிர்த்து, ஒவ்வொரு அத்தியாயத்தையும் ஒருமுறை மட்டுமே பதிவு செய்யும்';

  @override
  String get seriesRecordingNewEpisodesOnly => 'புதிய அத்தியாயங்கள் மட்டும்';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'முதல் ஒளிபரப்புகள் மட்டும், மறுஒளிபரப்புகள் இல்லை';

  @override
  String get seriesRecordingSettings => 'தொடர் அமைப்புகள்';

  @override
  String get seriesRecordingUpdated => 'தொடர் பதிவு புதுப்பிக்கப்பட்டது';

  @override
  String get failedToUpdateSeriesRecording =>
      'தொடர் பதிவைப் புதுப்பிக்க முடியவில்லை';

  @override
  String get recordCurrentEpisode => 'இந்த அத்தியாயத்தைப் பதிவு செய்';

  @override
  String get recordCurrentProgram => 'இந்த நிகழ்ச்சியைப் பதிவு செய்';

  @override
  String get cancelCurrentRecording => 'இந்தப் பதிவை ரத்து செய்';

  @override
  String get cancelRecordingAction => 'பதிவை ரத்துசெய்';

  @override
  String get programSetToRecord => 'நிகழ்ச்சி பதிவு செய்ய அமைக்கப்பட்டது';

  @override
  String get recordingCancelled => 'பதிவு ரத்துசெய்யப்பட்டது';

  @override
  String get unableToCreateRecording => 'பதிவை உருவாக்க முடியவில்லை';

  @override
  String get recordSeries => 'தொடரைப் பதிவு செய்';

  @override
  String get seriesSetToRecord => 'தொடர் பதிவு திட்டமிடப்பட்டது';

  @override
  String get seriesRecordingCancelled => 'தொடர் பதிவு ரத்து செய்யப்பட்டது';

  @override
  String get unableToCreateSeriesRecording =>
      'தொடர் பதிவை உருவாக்க முடியவில்லை';

  @override
  String get watch => 'பார்';

  @override
  String get watchChannelLive => 'சேனலை நேரலையில் பார்';

  @override
  String get liveTvWatchFromStart => 'தொடக்கத்திலிருந்து பார்';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'இந்த நிகழ்ச்சி பதிவு செய்யப்படுகிறது, எனவே இதைத் தொடக்கத்திலிருந்து பார்க்கலாம்.';

  @override
  String get close => 'மூடு';

  @override
  String failedToPlayChannel(String name) {
    return '$name ஐ இயக்க முடியவில்லை';
  }

  @override
  String get playbackStreamLost =>
      'இயக்கம் நின்றுவிட்டது, அதை மீட்டெடுக்க முடியவில்லை.';

  @override
  String get playbackVideoUnsupported =>
      'இந்த வீடியோ வடிவத்தை இந்தச் சாதனத்தால் இயக்க முடியாது. வெளிப்புற பிளேயரை முயற்சிக்கவும்.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'மீண்டும் இணைக்கிறது… ($total-இல் $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'திரையை $fps fps-க்குப் பொருத்துகிறது…';
  }

  @override
  String get playerLoadingStream => 'ஸ்ட்ரீம் ஏற்றப்படுகிறது...';

  @override
  String get playerStoppingPrevious => 'முந்தைய இயக்கத்தை நிறுத்துகிறது...';

  @override
  String get playerRestoringPosition => 'நிறுத்திய இடத்திற்குச் செல்கிறது...';

  @override
  String get failedToLoadRecordings => 'பதிவுகளை ஏற்ற முடியவில்லை';

  @override
  String get scheduledInNext24Hours =>
      'அடுத்த 24 மணிநேரத்தில் திட்டமிடப்பட்டது';

  @override
  String get recentRecordings => 'சமீபத்திய பதிவுகள்';

  @override
  String get tvSeries => 'டிவி தொடர்';

  @override
  String get failedToLoadSchedule => 'அட்டவணையை ஏற்ற முடியவில்லை';

  @override
  String get noScheduledRecordings => 'திட்டமிடப்பட்ட பதிவுகள் இல்லை';

  @override
  String get cancelRecording => 'பதிவை ரத்துசெய்யவா?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" இன் திட்டமிட்ட பதிவை ரத்துசெய்யவா?';
  }

  @override
  String get no => 'இல்லை';

  @override
  String get yesCancel => 'ஆம், ரத்துசெய்';

  @override
  String get failedToCancelRecording => 'பதிவை ரத்துசெய்ய முடியவில்லை';

  @override
  String get failedToLoadSeriesRecordings => 'தொடர் பதிவுகளை ஏற்ற முடியவில்லை';

  @override
  String get noSeriesRecordings => 'தொடர் பதிவுகள் இல்லை';

  @override
  String get cancelSeriesRecording => 'தொடர் பதிவை ரத்துசெய்';

  @override
  String get cancelSeriesRecordingQuestion => 'தொடர் பதிவை ரத்துசெய்யவா?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" பதிவை நிறுத்தவா?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'தொடர் பதிவை ரத்து செய்ய முடியவில்லை';

  @override
  String get searchThisLibrary => 'இந்த நூலகத்தில் தேடவும்...';

  @override
  String get searchEllipsis => 'தேடு...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" க்கு முடிவுகள் எதுவும் இல்லை';
  }

  @override
  String searchFailedError(String error) {
    return 'தேடல் தோல்வியடைந்தது: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return '$sources இன்னும் தேடப்படுகிறது';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr கணக்கு வகை';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'உள்ளூர்';

  @override
  String get savedMedia => 'சேமிக்கப்பட்ட மீடியா';

  @override
  String get tvShows => 'தொலைக்காட்சி நிகழ்ச்சிகள்';

  @override
  String get music => 'இசை';

  @override
  String get musicAlbums => 'இசை ஆல்பங்கள்';

  @override
  String get noMediaInFilter => 'இந்த வடிப்பானில் மீடியா இல்லை';

  @override
  String get noDownloadedMediaYet =>
      'இதுவரை பதிவிறக்கம் செய்யப்பட்ட மீடியா எதுவும் இல்லை';

  @override
  String get browseLibrary => 'நூலகத்தை உலாவவும்';

  @override
  String get deleteDownload => 'பதிவிறக்கத்தை நீக்கு';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" ஐயும் அதன் கோப்புகளையும் அகற்றவா?';
  }

  @override
  String tracksCount(int count) {
    return '$count தடங்கள்';
  }

  @override
  String get album => 'ஆல்பம்';

  @override
  String get playAlbum => 'ஆல்பத்தை இயக்கவும்';

  @override
  String failedToLoadAlbum(String error) {
    return 'ஆல்பத்தை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name க்குப் பதிவிறக்கிய தடங்கள் எதுவும் இல்லை.';
  }

  @override
  String get season => 'சீசன்';

  @override
  String get errorLoadingEpisodes => 'அத்தியாயங்களை ஏற்றுவதில் பிழை';

  @override
  String get noDownloadedEpisodes => 'பதிவிறக்கம் செய்யப்பட்ட எபிசோடுகள் இல்லை';

  @override
  String get deleteEpisode => 'அத்தியாயத்தை நீக்கு';

  @override
  String removeName(String name) {
    return '\"$name\" ஐ அகற்றவா?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes நிமி';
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
    return 'அத்தியாயம் $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'அத்தியாயம் $first-$last';
  }

  @override
  String get seriesNotFound => 'தொடர் கிடைக்கவில்லை';

  @override
  String get errorLoadingSeries => 'தொடரை ஏற்றுவதில் பிழை';

  @override
  String get downloadedEpisodes => 'பதிவிறக்கம் செய்யப்பட்ட அத்தியாயங்கள்';

  @override
  String seasonNumber(int number) {
    return 'சீசன் $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'சிறப்புகள்';

  @override
  String get deleteSeason => 'சீசனை நீக்கு';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season இல் பதிவிறக்கிய எல்லா அத்தியாயங்களையும் நீக்கவா?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்கள்',
      one: '1 அத்தியாயம்',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'சேமிப்பு மேலாண்மை';

  @override
  String get storageBreakdown => 'சேமிப்பக முறிவு';

  @override
  String get downloadedItems => 'பதிவிறக்கம் செய்யப்பட்ட பொருட்கள்';

  @override
  String get activeDownloads => 'செயலில் உள்ள பதிவிறக்கங்கள்';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உருப்படிகள்',
      one: '1 உருப்படி',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit-இல் $used';
  }

  @override
  String get savedMediaSelectItems => 'உருப்படிகளைத் தேர்ந்தெடுக்கவும்';

  @override
  String get savedMediaNoDownloads => 'இன்னும் எதுவும் சேமிக்கப்படவில்லை';

  @override
  String get savedMediaNoDownloadsDetail =>
      'நீங்கள் தொடங்கும் பதிவிறக்கங்கள் இங்கே தோன்றும், இணைய இணைப்பின்றி இயங்கும்.';

  @override
  String get savedMediaNoActiveDownloads =>
      'இப்போது எதுவும் பதிவிறக்கப்படவில்லை';

  @override
  String get savedMediaNoResults =>
      'இந்தத் தேடலுக்குப் பொருந்தும் பதிவிறக்கங்கள் இல்லை';

  @override
  String get savedMediaPlayFromStart => 'தொடக்கத்திலிருந்து இயக்கவும்';

  @override
  String get savedMediaGoToDetails => 'விவரங்களுக்குச் செல்லவும்';

  @override
  String get savedMediaDeleteDownload => 'பதிவிறக்கத்தை நீக்கவும்';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season-ஐ நீக்கவும்';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்களை நீக்கவும்',
      one: '1 அத்தியாயத்தை நீக்கவும்',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'தொடரைத் திறக்கவும்';

  @override
  String get savedMediaPlayNextUnwatched =>
      'பார்க்கப்படாத அடுத்த அத்தியாயத்தை இயக்கவும்';

  @override
  String get savedMediaRead => 'படிக்கவும்';

  @override
  String get savedMediaCancelDownload => 'பதிவிறக்கத்தை ரத்து செய்யவும்';

  @override
  String get sortBySize => 'அளவு';

  @override
  String get sortByName => 'பெயர்';

  @override
  String get sortByDateAdded => 'சேர்க்கப்பட்ட தேதி';

  @override
  String get storageLimit => 'சேமிப்பு வரம்பு';

  @override
  String get noLimit => 'வரம்பு இல்லை';

  @override
  String get deleteAllDownloads => 'அனைத்து பதிவிறக்கங்களையும் நீக்கு';

  @override
  String get deleteAllDownloadsWarning =>
      'இது பதிவிறக்கம் செய்யப்பட்ட அனைத்து மீடியா கோப்புகளையும் அகற்றும் மற்றும் செயல்தவிர்க்க முடியாது.';

  @override
  String get deleteAll => 'அனைத்தையும் நீக்கு';

  @override
  String get deleteSelected => 'தேர்ந்தெடுக்கப்பட்டதை நீக்கு';

  @override
  String deleteSelectedCount(int count) {
    return 'பதிவிறக்கிய $count உருப்படிகளை நீக்கவா?';
  }

  @override
  String get musicAndAudiobooks => 'இசை & ஆடியோ புத்தகங்கள்';

  @override
  String get images => 'படங்கள்';

  @override
  String get database => 'தரவுத்தளம்';

  @override
  String ofStorageLimit(String limit) {
    return '$limit வரம்பில்';
  }

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get settingsSearchHint => 'அமைப்புகளில் தேடவும்';

  @override
  String get authentication => 'அங்கீகாரம்';

  @override
  String get autoLoginServerManagement =>
      'தானியங்கு உள்நுழைவு, சேவையக மேலாண்மை';

  @override
  String get pinCode => 'பின் குறியீடு';

  @override
  String get setUpPinCodeProtection => 'பின் குறியீடு பாதுகாப்பை அமைக்கவும்';

  @override
  String get parentalControls => 'பெற்றோர் கட்டுப்பாடுகள்';

  @override
  String get contentRatingRestrictions => 'உள்ளடக்க மதிப்பீடு கட்டுப்பாடுகள்';

  @override
  String get bitRateResolutionBehavior => 'பிட்ரேட், தீர்மானம், நடத்தை';

  @override
  String get languageSizeAppearance => 'மொழி, அளவு, தோற்றம்';

  @override
  String get qualityStorage => 'தரம், சேமிப்பு';

  @override
  String get mediaRequestIntegration => 'மீடியா கோரிக்கை ஒருங்கிணைப்பு';

  @override
  String get switchServer => 'சேவையகத்தை மாற்றவும்';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get versionLicenses => 'பதிப்பு, உரிமங்கள்';

  @override
  String get account => 'கணக்கு';

  @override
  String get signInAndSecurity => 'உள்நுழைவு மற்றும் பாதுகாப்பு';

  @override
  String get administration => 'நிர்வாகம்';

  @override
  String get serverSettingsUsersLibraries =>
      'சேவையக அமைப்புகள், பயனர்கள், நூலகங்கள்';

  @override
  String get customization => 'தனிப்பயனாக்கம்';

  @override
  String get themeAndLayout => 'தீம் மற்றும் தளவமைப்பு';

  @override
  String get videoAndSubtitles => 'வீடியோ மற்றும் வசன வரிகள்';

  @override
  String get pluginAndRequests => 'செருகுநிரல் மற்றும் கோரிக்கைகள்';

  @override
  String get customizeAccountPlaybackInterface =>
      'கணக்கு, பின்னணி மற்றும் இடைமுக நடத்தை ஆகியவற்றைத் தனிப்பயனாக்குங்கள்';

  @override
  String optionsCount(int count) {
    return '$count விருப்பங்கள்';
  }

  @override
  String get themeAndAppearance => 'தீம் & தோற்றம்';

  @override
  String get focusBorderColor => 'ஃபோகஸ் பார்டர் கலர்';

  @override
  String get focusColorThemeDefault => 'தீம் இயல்புநிலை';

  @override
  String get watchedIndicators => 'குறிகாட்டிகளைப் பார்த்தேன்';

  @override
  String get showPosterLabels => 'சுவரொட்டி லேபிள்கள்';

  @override
  String get showPosterLabelsSubtitle =>
      '4K அல்லது HDR போன்ற லேபிள்களைச் சுவரொட்டிகளில் காட்டும்.';

  @override
  String get always => 'எப்போதும்';

  @override
  String get mixedRowsOnly => 'கலந்த வரிசைகளில் மட்டும்';

  @override
  String get hideUnwatched => 'பார்க்கப்படாததை மறை';

  @override
  String get episodesOnly => 'அத்தியாயங்கள் மட்டும்';

  @override
  String get never => 'ஒருபோதும் இல்லை';

  @override
  String get focusExpansionAnimation => 'ஃபோகஸ் விரிவாக்க அனிமேஷன்';

  @override
  String get desktopUiScale => 'டெஸ்க்டாப் UI அளவுகோல்';

  @override
  String get scaleFocusedCards =>
      'கவனம் செலுத்திய அல்லது வட்டமிடப்பட்ட அட்டைகள் மற்றும் ஓடுகளை அளவிடவும்';

  @override
  String get seriesThumbnails => 'தொடர் சிறுபடங்கள்';

  @override
  String get seriesThumbnailsDescription =>
      'எபிசோடுகள் மட்டும்: ஒவ்வொரு வரிசை பட வகைக்கும் பொருந்தும் தொடர் கலைப்படைப்புகளைப் பயன்படுத்தவும்';

  @override
  String get homeRowInfoOverlay => 'முகப்பு வரிசை தகவல் மேலடுக்கு';

  @override
  String get showTitleMetadataOnHomeRows =>
      'முகப்பு வரிசைகளை உலாவும்போது தலைப்பு மற்றும் மெட்டாடேட்டாவைக் காட்டு';

  @override
  String get clockDisplay => 'கடிகார காட்சி';

  @override
  String get inMenus => 'மெனுக்களில்';

  @override
  String get inVideo => 'வீடியோவில்';

  @override
  String get seasonalEffects => 'பருவகால விளைவுகள்';

  @override
  String get seasonalEffectsDescription =>
      'காட்சி விளைவுகள் மற்றும் பருவகால அலங்காரங்கள்';

  @override
  String get loadingAnimation => 'ஏற்றும் அனிமேஷன்';

  @override
  String get loadingAnimationDescription =>
      'Moonfin முழுவதும் பயன்படுத்தப்படும் ஏற்றுதல் அனிமேஷன்களைத் தனிப்பயனாக்கவும்';

  @override
  String get loadingAnimationConfiguration => 'ஏற்றும் அனிமேஷன் அமைப்புகள்';

  @override
  String get loadingAnimationImage => 'படம்';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin லோகோ';

  @override
  String get loadingAnimationImageSpinner => 'சுழலி';

  @override
  String get loadingAnimationImageRunner => 'ஓடுபவர்';

  @override
  String get loadingAnimationImageMoonPhases => 'நிலவு நிலைகள்';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin பிறைகள்';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin பிறைகள்';

  @override
  String get loadingAnimationSize => 'அனிமேஷன் அளவு';

  @override
  String get loadingAnimationSizeThumbnail => 'சிறுபடம்';

  @override
  String get loadingAnimationSizeSmall => 'சிறியது';

  @override
  String get loadingAnimationSizeMedium => 'நடுத்தர';

  @override
  String get loadingAnimationSizeLarge => 'பெரியது';

  @override
  String get loadingAnimationPosition => 'அனிமேஷன் இடம்';

  @override
  String get loadingAnimationPositionTopLeft => 'மேல்-இடது';

  @override
  String get loadingAnimationPositionTopCenter => 'மேல்-மையம்';

  @override
  String get loadingAnimationPositionTopRight => 'மேல்-வலது';

  @override
  String get loadingAnimationPositionMiddleLeft => 'நடு-இடது';

  @override
  String get loadingAnimationPositionMiddle => 'நடு';

  @override
  String get loadingAnimationPositionMiddleRight => 'நடு-வலது';

  @override
  String get loadingAnimationPositionBottomLeft => 'கீழ்-இடது';

  @override
  String get loadingAnimationPositionBottomCenter => 'கீழ்-மையம்';

  @override
  String get loadingAnimationPositionBottomRight => 'கீழ்-வலது';

  @override
  String get loadingAnimationPositionBouncing => 'துள்ளுவது';

  @override
  String get loadingAnimationSpeed => 'அனிமேஷன் வேகம்';

  @override
  String get loadingAnimationSpeedSlow => 'மெதுவானது';

  @override
  String get loadingAnimationSpeedModerate => 'மிதம்';

  @override
  String get loadingAnimationSpeedFast => 'வேகம்';

  @override
  String get loadingAnimationSpeedUltra => 'அதிவேகம்';

  @override
  String get showLoadingAnimationText => 'உரையைக் காட்டு';

  @override
  String get loadingAnimationPreview => 'முன்னோட்டம்';

  @override
  String get snow => 'பனி';

  @override
  String get fireworks => 'பட்டாசு';

  @override
  String get confetti => 'கான்ஃபெட்டி';

  @override
  String get fallingLeaves => 'விழும் இலைகள்';

  @override
  String get seasonalChristmas => 'கிறிஸ்துமஸ்';

  @override
  String get seasonalPetals => 'வசந்த இதழ்கள்';

  @override
  String get seasonalFireflies => 'மின்மினிப் பூச்சிகள்';

  @override
  String get seasonalHalloween => 'ஹாலோவீன்';

  @override
  String get seasonalDensity => 'அடர்த்தி';

  @override
  String get seasonalDensityLight => 'குறைவு';

  @override
  String get seasonalDensityNormal => 'இயல்பானது';

  @override
  String get seasonalDensityHeavy => 'அதிகம்';

  @override
  String get seasonalFollower => 'தேர்வுப் பின்தொடரி';

  @override
  String get seasonalFollowerDescription =>
      'முகப்பில் நீங்கள் தேர்ந்தெடுப்பதை, ஹாலோவீனின் பிளான்செட் போன்ற பண்டிகைச் சின்னம் பின்தொடரும்';

  @override
  String get seasonalFollowerPointerDescription =>
      'முகப்புத் திரையில் மவுஸ் சுட்டிக்குப் பதிலாக, ஹாலோவீன் பிளான்செட் போன்ற பண்டிகைச் சின்னம் தோன்றும்';

  @override
  String get seasonalRow => 'பருவகால வரிசை';

  @override
  String get seasonalRowDescription =>
      'உங்கள் நூலகத்திலிருந்து விடுமுறைக்காலத் திரைப்பட வரிசையைக் காட்டவும்; கிடைக்கும்போது Seerr பரிந்துரைகளும் இடம்பெறும்.';

  @override
  String get seasonalRowSubtitle => 'பருவகாலம்';

  @override
  String get seasonalRowCountry => 'நாடு';

  @override
  String get seasonalRowCountryAuto => 'தானியங்கி';

  @override
  String get countryUnitedStates => 'அமெரிக்க ஐக்கிய நாடுகள்';

  @override
  String get countryCanada => 'கனடா';

  @override
  String get seasonalRowCountryOther => 'மற்றவை';

  @override
  String get seasonalRowHolidays => 'விடுமுறை நாட்கள்';

  @override
  String get seasonalRowHolidaysHint =>
      'விடுமுறை நாளின் வரிசையை மறைக்க, அதன் தேர்வை நீக்கவும்.';

  @override
  String get seasonalRowAllYear => 'ஆண்டு முழுவதும் காட்டு';

  @override
  String get seasonalRowAllYearDescription =>
      'விடுமுறை நாட்கள் அல்லாத நாட்களிலும் ஒரு விடுமுறை வரிசையைக் காட்டும்; தினமும் தேர்ந்தெடுக்கப்பட்ட வெவ்வேறு விடுமுறை இடம்பெறும்.';

  @override
  String get holidayNewYear => 'புத்தாண்டு';

  @override
  String get holidayValentines => 'காதலர் தினம்';

  @override
  String get holidayEaster => 'ஈஸ்டர்';

  @override
  String get holidayPride => 'பிரைட்';

  @override
  String get holidayHalloween => 'ஹாலோவீன்';

  @override
  String get holidayThanksgiving => 'நன்றி தெரிவிக்கும் நாள்';

  @override
  String get holidayChristmas => 'கிறிஸ்துமஸ் திரைப்படங்கள்';

  @override
  String get holidayLunarNewYear => 'சந்திரப் புத்தாண்டு';

  @override
  String get holidayDiwali => 'தீபாவளி';

  @override
  String get themeMusic => 'தீம் இசை';

  @override
  String get playThemeMusicOnDetailPages =>
      'விவரம் பக்கங்களில் தீம் இசையை இயக்கவும்';

  @override
  String get themeMusicVolume => 'தீம் இசை தொகுதி';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'முகப்பு வரிசைகளில் தீம் மியூசிக்';

  @override
  String get playWhenBrowsingHomeScreen =>
      'முகப்புத் திரையில் உலாவும்போது விளையாடு';

  @override
  String get loopThemeMusic => 'தீம் இசையை லூப் செய்';

  @override
  String get loopThemeMusicSubtitle =>
      'தடத்தை ஒருமுறை இயக்குவதற்குப் பதிலாக மீண்டும் மீண்டும் இயக்கும்';

  @override
  String get detailsBackgroundBlur => 'விவரங்கள் பின்னணி தெளிவின்மை';

  @override
  String get detailsBackgroundOpacity => 'பின்னணி ஒளிபுகாநிலை';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'உலாவல் பின்னணி மங்கல்';

  @override
  String get maxStreamingBitrate => 'அதிகபட்ச ஸ்ட்ரீமிங் பிட்ரேட்';

  @override
  String get maxResolution => 'அதிகபட்ச தெளிவுத்திறன்';

  @override
  String get playerZoomMode => 'பிளேயர் ஜூம் பயன்முறை';

  @override
  String get settingsScrollWheelAction => 'மவுஸ் ஸ்க்ரோல் சக்கரம்';

  @override
  String get settingsScrollWheelActionDescription =>
      'இயக்கத்தின்போது வீடியோ மீது மவுஸ் சக்கரத்தை உருட்டினால் என்ன நடக்க வேண்டும் என்பதைத் தேர்வுசெய்யவும்.';

  @override
  String get scrollWheelActionOff => 'ஆஃப்';

  @override
  String get scrollWheelActionSeek => 'நகர்த்தல் (முன் / பின்)';

  @override
  String get scrollWheelActionVolume => 'ஒலியளவு';

  @override
  String get playerTooltipVolume => 'ஒலியளவு';

  @override
  String get fit => 'பொருத்தம்';

  @override
  String get autoCrop => 'தானியங்கு பயிர்';

  @override
  String get cropBlackBars => 'கருப்புப் பட்டைகளைக் கிராப் செய்';

  @override
  String get settingsCropBlackBarsDescription =>
      'இயக்கம் தொடங்கிய பிறகு வீடியோவிலுள்ள கருப்புப் பட்டைகளைக் கண்டறிந்து, அவற்றைக் கிராப் செய்து திரையை நிரப்பும். பிளேயரின் ஜூம் பொத்தானிலிருந்து மீண்டும் கிராப் செய்யலாம்.';

  @override
  String get cropBlackBarsRecropInterval => 'மீண்டும் கிராப் செய்யும் இடைவெளி';

  @override
  String get cropBlackBarsOnce => 'தொடக்கத்தில் ஒருமுறை';

  @override
  String get cropBlackBarsEverySecond => 'ஒவ்வொரு வினாடியும்';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'இயக்கத்தின்போது திரை விகித மாற்றங்களைப் பின்தொடரும்.';

  @override
  String get playerRecroppingBlackBars =>
      'கருப்புப் பட்டைகள் மீண்டும் கிராப் செய்யப்படுகின்றன';

  @override
  String get playerBlackBarsCropped => 'கருப்புப் பட்டைகள் கிராப் செய்யப்பட்டன';

  @override
  String get playerNoBlackBarsFound => 'கருப்புப் பட்டைகள் கண்டறியப்படவில்லை';

  @override
  String get playerBlackBarsNotDetected =>
      'கருப்புப் பட்டைகளைக் கண்டறிய முடியவில்லை. வெளிச்சமான காட்சியில் மீண்டும் முயற்சிக்கவும்';

  @override
  String get stretch => 'நீட்டவும்';

  @override
  String get refreshRateSwitching => 'புதுப்பிப்பு விகிதம் மாறுதல்';

  @override
  String get disabled => 'முடக்கப்பட்டது';

  @override
  String get manual => 'கைமுறை';

  @override
  String get autoDetect => 'தானாகக் கண்டறி';

  @override
  String get scaleOnTv => 'தொலைக்காட்சியில் அளவிடவும்';

  @override
  String get scaleOnDevice => 'சாதனத்தில் அளவிடவும்';

  @override
  String get trickPlay => 'ட்ரிக் ப்ளே';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'தேடும் போது முன்னோட்ட சிறுபடங்களைக் காட்டு';

  @override
  String get trickplayDisplayStyleSingle => 'ஒற்றைச் சிறுபடம்';

  @override
  String get trickplayDisplayStyleStrip => 'சிறுபட வரிசை';

  @override
  String get trickplayModeFull => 'முழுத் திரை';

  @override
  String get trickplaySettingsPreviewHint =>
      'காட்சி நகர்வு முன்னோட்டத்தைப் பார்க்க ஸ்லைடரை இழுக்கவும்';

  @override
  String get trickplayPreviewScale => 'முன்னோட்ட அளவு';

  @override
  String get trickplayVerticalOffset => 'நேரப் பட்டையிலிருந்து இடைவெளி';

  @override
  String get trickplayFollowScrubPosition => 'நகர்த்தும் இடத்தைப் பின்தொடர்';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'முன்னோட்டம் மையத்தில் நிற்காமல், நீங்கள் நகர்த்தும்போது நேரப் பட்டையோடு சேர்ந்து நகரும்';

  @override
  String get trickplayPauseWhileScrubbing => 'நகர்த்தும்போது இடைநிறுத்து';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'நேரத்தை நகர்த்தும்போது இயக்கம் இடைநிறுத்தப்படும்; மீண்டும் இயக்கு என்பதை அழுத்தியதும் தொடரும். இயக்கம் நிற்காமல் நேரடியாகப் புதிய இடத்திற்குச் செல்ல இதை முடக்கவும்';

  @override
  String get showDescriptionOnPause => 'இடைநிறுத்தத்தில் விளக்கத்தைக் காட்டு';

  @override
  String get dimVideoShowOverview =>
      'வீடியோவை மங்கலாக்கி, இடைநிறுத்தப்பட்டிருக்கும் போது மேலோட்ட உரையைக் காட்டு';

  @override
  String get showChapterMarkers => 'பகுதிக் குறியீடுகள்';

  @override
  String get showChapterMarkersDescription =>
      'நேரப் பட்டியில் ஒவ்வொரு பகுதியும் தொடங்கும் இடத்தைக் குறிக்கும்';

  @override
  String get osdLockButton => 'OSD பூட்டு பொத்தான்';

  @override
  String get osdLockButtonDescription =>
      'நீண்ட நேரம் அழுத்தும் வரை தொடு உள்ளீட்டைத் தடுக்கும் பூட்டு பொத்தானைக் காட்டு';

  @override
  String get playerSwipeGestures => 'ஒலி மற்றும் ஒளிர்வு ஸ்வைப்புகள்';

  @override
  String get playerSwipeGesturesDescription =>
      'இடப்பக்கம் ஒளிர்வையும் வலப்பக்கம் ஒலியையும் மாற்ற, பிளேயரில் மேலும் கீழும் ஸ்வைப் செய்யவும்';

  @override
  String get playerSwipeSeek => 'ஸ்வைப் செய்து நகர்த்து';

  @override
  String get playerSwipeSeekDescription =>
      'கட்டுப்பாடுகள் மறைந்திருக்கும்போது பின்னோக்கி அல்லது முன்னோக்கிச் செல்ல, பிளேயரில் இடது அல்லது வலதுபுறம் ஸ்வைப் செய்யவும்';

  @override
  String get invertGestureIndicators => 'சைகைக் காட்டிகளை மாற்றி அமை';

  @override
  String get invertGestureIndicatorsDescription =>
      'ஒளிர்வு மற்றும் ஒலிக் காட்டிகளை, ஸ்வைப் செய்யும் அதே பக்கத்திலோ எதிர்ப்பக்கத்திலோ காட்டும்';

  @override
  String get gestureIndicatorSame => 'அதே பக்கம்';

  @override
  String get gestureIndicatorInverted => 'எதிர்ப்பக்கம்';

  @override
  String get osdButtons => 'பிளேயர் பொத்தான்கள்';

  @override
  String get osdButtonsDescription =>
      'இயக்கியில் எந்தப் பொத்தான்கள் காட்டப்பட வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்';

  @override
  String get osdButtonsSectionDescription =>
      'இயக்கக் கட்டுப்பாடுகள் எப்போதும் காட்டப்படும். கீழேயுள்ள அனைத்தும் உங்கள் விருப்பமே; ஒவ்வொரு வகைச் சாதனமும் தனக்கெனத் தனிப் பட்டியலை வைத்திருக்கும்.';

  @override
  String get detailButtons => 'செயல் பொத்தான்கள்';

  @override
  String get detailButtonsDescription =>
      'விவரத் திரையில் எந்தப் பொத்தான்கள் காட்டப்பட வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்';

  @override
  String get detailButtonsSectionDescription =>
      'இயக்கு பொத்தான் எப்போதும் முதலில் இருக்கும், பூட்டப்பட்ட பொத்தான்கள் எப்போதும் காட்டப்படும். மற்ற அனைத்தும் உங்கள் விருப்பமே; ஒவ்வொரு வகைச் சாதனமும் தனக்கெனத் தனிப் பட்டியலை வைத்திருக்கும்.';

  @override
  String get actionButtonsOnScreen => 'திரையில் செயல் பொத்தான்கள்';

  @override
  String get actionButtonsOnScreenDescription =>
      '\'மேலும் செயல்கள்\' மெனுவில் சேர்வதற்கு முன் எத்தனை செயல் பொத்தான்கள் தோன்ற வேண்டும் என்பதைத் தனிப்பயனாக்கவும்.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage அதிகபட்சம் 5 பொத்தான்களையும், Quick Look 6 பொத்தான்களையும், Frost திரையைப் பொறுத்து 5 அல்லது 6 பொத்தான்களையும் காட்டும். மீதமுள்ளவை மேலும் என்பதன் கீழ் இருக்கும்.';

  @override
  String get actionButtonsOnScreenAuto => 'தானியங்கி (தீம் இயல்புநிலை)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (இயக்கு மட்டும்)';

  @override
  String get actionButtonsOnScreenAll => 'அனைத்தும் (கிடைமட்ட நகர்வு)';

  @override
  String get detailMetadata => 'மெட்டாடேட்டா வரிசை';

  @override
  String get detailMetadataDescription =>
      'விவரத் திரையில் காட்டப்படும் மெட்டாடேட்டாவைத் தேர்ந்தெடுத்து வரிசைப்படுத்தவும்';

  @override
  String get detailMetadataSectionDescription =>
      'மெட்டாடேட்டா உருப்படிகளை இயக்கவும் அல்லது முடக்கவும், விவரங்கள் திரையில் அவை தோன்றும் வரிசையை அமைக்கவும். ஒவ்வொரு வகைச் சாதனமும் தனக்கெனத் தனிப் பட்டியலை வைத்திருக்கும்.';

  @override
  String get detailMetadataYear => 'வெளியீட்டு ஆண்டு';

  @override
  String get detailMetadataParentalRating => 'வயது மதிப்பீடு';

  @override
  String get detailMetadataRuntimeAndSeasons => 'இயக்க நேரம் & பருவங்கள்';

  @override
  String get detailMetadataStatus => 'தொடர் நிலை';

  @override
  String get detailMetadataStatusSubtitle =>
      'தொடர் நடப்பில் உள்ளதா, முடிந்துவிட்டதா அல்லது மீண்டும் வருகிறதா என்பதைக் காட்டும்';

  @override
  String get detailMetadataGenres => 'வகைகள்';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr கிடைக்கும் நிலை';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr-இலிருந்து கோரிக்கை மற்றும் ஊடகக் கிடைப்பு நிலையைக் காட்டும்';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'வரவிருக்கும் அத்தியாயங்கள்';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'வரவிருக்கும் வெளியீட்டுத் தேதிகளைக் காட்ட Sonarr மற்றும் TMDB-ஐப் பயன்படுத்துகிறது';

  @override
  String get detailSections => 'பிரிவுகள்';

  @override
  String get detailSectionsDescription =>
      'விவரத் திரையின் எந்தப் பகுதிகளைக் காட்ட வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்';

  @override
  String get detailSectionsScreenDescription =>
      'தற்போதைய விவரத் திரைப் பாணி காட்டக்கூடிய பிரிவுகள் மட்டுமே பட்டியலிடப்பட்டுள்ளன. ஒன்றை மறைத்தால், அப்பிரிவு உள்ள அனைத்துப் பாணிகளிலும் மறைந்துவிடும்.';

  @override
  String get detailSectionGroupHeader => 'தலைப்புப் பகுதி';

  @override
  String get detailSectionGroupSections => 'பிரிவுகள்';

  @override
  String get detailSectionGroupPerson => 'நபர் பக்கங்கள்';

  @override
  String get detailSectionGroupCollection => 'தொகுப்புப் பக்கங்கள்';

  @override
  String get detailSectionGroupOther => 'மற்றவை';

  @override
  String get detailSectionLogo => 'சின்னம்';

  @override
  String get detailSectionLogoSubtitle =>
      'முடக்கத்தில் இருக்கும்போது தலைப்பை உரையாகக் காட்டும்';

  @override
  String get detailSectionTagline => 'கோஷம்';

  @override
  String get detailSectionPoster => 'சுவரொட்டி';

  @override
  String get detailSectionVersionBadge => 'பதிப்புக் குறியீடு';

  @override
  String get detailSectionUpNext => 'அடுத்தது';

  @override
  String get detailSectionLyrics => 'பாடல் வரிகள்';

  @override
  String get detailSectionCast => 'அலைபரப்பு';

  @override
  String get detailSectionCastSubtitle => 'தொகுப்புப் பக்கங்களிலும்';

  @override
  String get detailSectionCrew => 'இயக்குநர்கள் & எழுத்தாளர்கள்';

  @override
  String get detailSectionStudios => 'ஸ்டுடியோக்கள்';

  @override
  String get detailSectionChapters => 'அத்தியாயங்கள்';

  @override
  String get detailSectionExtras => 'கூடுதல் அம்சங்கள்';

  @override
  String get detailSectionCollections => 'தொகுப்புகள்';

  @override
  String get detailSectionMoreLikeThis => 'இது போன்ற மேலும்';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'ஒத்த ஆல்பங்கள் மற்றும் கலைஞர்களும்';

  @override
  String get detailSectionMoreEpisodes => 'மேலும் அத்தியாயங்கள்';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'அத்தியாயப் பக்கங்களில்';

  @override
  String get detailSectionMediaInfo => 'ஊடகத் தகவல்';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'கோப்பு, ஸ்ட்ரீம்கள் மற்றும் நேரடி இயக்கச் சரிபார்ப்பு';

  @override
  String get detailSectionSeerrGenresTags => 'வகைகள் & குறிச்சொற்கள்';

  @override
  String get detailSectionSeerrStats => 'புள்ளிவிவரங்கள்';

  @override
  String get detailSectionSeerrStreaming => 'ஸ்ட்ரீமிங் சேவைகள்';

  @override
  String get seerrStreamingOn => 'இங்கு பார்க்கலாம்';

  @override
  String get detailSectionSeerrRecommendations => 'பரிந்துரைகள்';

  @override
  String get detailSectionSeerrSimilar => 'ஒத்த தலைப்புகள்';

  @override
  String get detailSectionSeerrCollection => 'தொகுப்பு பேனர்';

  @override
  String get detailSectionSeerrPersonAppearances => 'தோற்றங்கள்';

  @override
  String get detailSectionSeerrPersonCrew => 'குழுவினர் பங்களிப்புகள்';

  @override
  String get detailSectionPersonPagesSubtitle => 'நபர் பக்கங்களில்';

  @override
  String get detailSectionBiography => 'சுயசரிதை';

  @override
  String get detailSectionBirthplace => 'பிறந்த இடம்';

  @override
  String get detailSectionPersonLinks => 'இணைப்புகள்';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB மற்றும் சமூக ஊடகங்கள்';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist பாணி Spotlight-க்கு விடும் பக்கங்களில் காட்டப்படும்';

  @override
  String get detailSectionGuestAppearances => 'சிறப்புத் தோற்றங்கள்';

  @override
  String get detailSectionMusicVideos => 'இசை வீடியோக்கள்';

  @override
  String get detailSectionPlaylistOrder => 'பிளேலிஸ்ட் வரிசை';

  @override
  String get detailSectionBookGenres => 'புத்தக வகைகள்';

  @override
  String get detailSectionPhotoExif => 'புகைப்பட விவரங்கள்';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'அடுத்து: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'இன்று';

  @override
  String get upcomingEpisodeTomorrow => 'நாளை';

  @override
  String get radarrCalendarRow => 'வரவிருக்கும் திரைப்படங்கள் (Radarr)';

  @override
  String get sonarrCalendarRow =>
      'வரவிருக்கும் தொலைக்காட்சித் தொடர்கள் (Sonarr)';

  @override
  String get mergedCalendarRow => 'வரவிருக்கும் வெளியீடுகள்';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr மற்றும் Sonarr நாட்காட்டிகள்';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr நாட்காட்டி';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr நாட்காட்டி';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களில்',
      one: 'நாளை',
      zero: 'இன்று',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'திரையரங்கம்';

  @override
  String get calendarReleaseDigital => 'டிஜிட்டல்';

  @override
  String get calendarReleasePhysical => 'வட்டு வெளியீடு';

  @override
  String get upcomingCalendars => 'வரவிருக்கும் நாட்காட்டிகள்';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr மற்றும் Sonarr வரிசைகள் என்ன காட்டும் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get radarrCalendarShowCinema =>
      'வரவிருக்கும் திரையரங்க வெளியீடுகளைக் காட்டு';

  @override
  String get radarrCalendarShowDigital =>
      'வரவிருக்கும் டிஜிட்டல் வெளியீடுகளைக் காட்டு';

  @override
  String get radarrCalendarShowPhysical =>
      'வரவிருக்கும் வட்டு வெளியீடுகளைக் காட்டு';

  @override
  String get calendarShowReleaseDate =>
      'முகப்புத் திரையில் வெளியீட்டுத் தேதியைக் காட்டு';

  @override
  String get radarrCalendarHideDownloaded =>
      'சேவையகத்தில் ஏற்கெனவே உள்ள திரைப்படங்களை மறை';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'அத்தியாயத் தகவலைக் காட்டு';

  @override
  String get sonarrCalendarHideDownloaded =>
      'சேவையகத்தில் ஏற்கெனவே உள்ள அத்தியாயங்களை மறை';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr மற்றும் Radarr நாட்காட்டிகளை இணை';

  @override
  String get moveUp => 'மேலே நகர்த்தவும்';

  @override
  String get moveDown => 'கீழே நகர்த்தவும்';

  @override
  String get buttonOrderHint =>
      'வரிசையை மாற்ற அம்புக்குறிகளைப் பயன்படுத்தவும். ரிமோட்டில் இடது, வலது பொத்தான்கள் தனிப்படுத்தப்பட்ட பொத்தானை நகர்த்தும். ஒன்றை முடக்கினால் அது மற்றவற்றிற்குக் கீழே செல்லும்.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'நீங்கள் ஒன்றாகப் பார்க்கும் குழுவில் இருக்கும்போது மட்டுமே காட்டப்படும்';

  @override
  String get orientationLock => 'திரைச் சுழற்சிப் பூட்டு';

  @override
  String get fullscreen => 'முழுத்திரை';

  @override
  String get audioBehavior => 'ஆடியோ நடத்தை';

  @override
  String get downmixToStereo => 'ஸ்டீரியோவில் கலக்கவும்';

  @override
  String get defaultAudioLanguage => 'இயல்புநிலை ஆடியோ மொழி';

  @override
  String get fallbackAudioLanguage => 'மாற்று ஆடியோ மொழி';

  @override
  String get preferDefaultAudioTrack => 'இயல்பு ஆடியோ தடத்தை விரும்பு';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'மொழிகளைப் பொருத்துவதற்கு முன், கோப்பில் இயல்புநிலையாகக் குறிக்கப்பட்ட ஒலித்தடத்தைத் தேர்ந்தெடுக்கும்.';

  @override
  String get preferAudioDescription => 'ஆடியோ விளக்கத் தடங்களை விரும்பு';

  @override
  String get preferAudioDescriptionDescription =>
      'சாதாரண தடங்களை விட ஆடியோ விளக்கத் தடங்களை விரும்பும்.';

  @override
  String get autoServerDefault => 'தானியங்கு (சர்வர் இயல்புநிலை)';

  @override
  String get english => 'ஆங்கிலம்';

  @override
  String get spanish => 'ஸ்பானிஷ்';

  @override
  String get french => 'பிரெஞ்சு';

  @override
  String get german => 'ஜெர்மன்';

  @override
  String get italian => 'இத்தாலியன்';

  @override
  String get portuguese => 'போர்த்துகீசியம்';

  @override
  String get japanese => 'ஜப்பானியர்';

  @override
  String get korean => 'கொரியன்';

  @override
  String get chinese => 'சீன';

  @override
  String get russian => 'ரஷ்யன்';

  @override
  String get arabic => 'அரபு';

  @override
  String get hindi => 'ஹிந்தி';

  @override
  String get dutch => 'டச்சு';

  @override
  String get swedish => 'ஸ்வீடிஷ்';

  @override
  String get norwegian => 'நார்வேஜியன்';

  @override
  String get danish => 'டேனிஷ்';

  @override
  String get finnish => 'ஃபின்னிஷ்';

  @override
  String get polish => 'போலிஷ்';

  @override
  String get ac3Passthrough => 'AC3 பாஸ்த்ரூ';

  @override
  String get dtsPassthrough => 'டிடிஎஸ் பாஸ்த்ரூ';

  @override
  String get trueHdSupport => 'TrueHD ஆதரவு';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ஆடியோ AVRக்கு மட்டும்; பெறுநர் ஆதரவு மற்றும் DTS மூலப் பாதை தேவை';

  @override
  String get settingsAudioFallbackCodec => 'மாற்று ஆடியோ கோடெக்';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'மூல ஸ்ட்ரீமை நேரடியாக இயக்கவோ பாஸ்த்ரூ செய்யவோ முடியாதபோது, பல-சேனல் ஆடியோவை டிரான்ஸ்கோட் செய்ய வேண்டிய இலக்கு வடிவத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get transcodeAudioCodecs => 'மாற்றுக்குறியாக்க ஒலி கோடெக்குகள்';

  @override
  String get transcodeAudioCodecsDescription =>
      'இந்த வடிவங்களில் உள்ள ஒலியைச் சேவையகம் அப்படியே அனுப்பாமல் மாற்றுகிறது.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'தானாகக் கண்டறி\n(பரிந்துரைக்கப்படுகிறது)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(இயல்பு)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ஸ்டீரியோ மட்டும்)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(திறமையானது)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(இழப்பற்றது)';

  @override
  String get settingsMaxAudioChannels => 'அதிகபட்ச ஆடியோ சேனல்கள்';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'உங்கள் ஆடியோ அமைப்பின் அதிகபட்ச சேனல்களை உள்ளமைக்கவும். இந்த வரம்பைத் தாண்டும் பல-சேனல் ஸ்ட்ரீம்கள் டவுன்மிக்ஸ் அல்லது டிரான்ஸ்கோட் செய்யப்படும்.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'தானாகக் கண்டறி\n(வன்பொருள் இயல்பு)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 மோனோ';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ஸ்டீரியோ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 குவாட்ரஃபோனிக்';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 சரவுண்ட்';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 சரவுண்ட்';

  @override
  String get settingsAudioPassthroughAdvanced => 'பாஸ்த்ரூ (மேம்பட்டது)';

  @override
  String get settingsAudioCodecPassthrough => 'கோடெக் பாஸ்த்ரூ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'உங்கள் AVR அல்லது HDMI சாதனம் ஆதரிக்கும் வடிவங்களை மட்டும் இயக்கவும்.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 பாஸ்த்ரூ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core பாஸ்த்ரூ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA பாஸ்த்ரூ';

  @override
  String get settingsAudioPassthroughMode => 'பாஸ்த்ரூ';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'சுருக்கப்பட்ட சரவுண்ட் ஒலி உங்கள் தொலைக்காட்சி அல்லது ரிசீவரை எவ்வாறு சென்றடைகிறது.';

  @override
  String get settingsAudioDelayDecoded => 'ஒலித் தாமதம் (டிகோட் செய்யப்பட்டது)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'இந்தச் சாதனம் ஒலியை டிகோட் செய்யும்போது எல்லா வீடியோக்களுக்கும் பொருந்தும். எதிர்மறை மதிப்பு ஒலியை முன்கூட்டியே இயக்கும்.';

  @override
  String get settingsAudioDelayPassthrough => 'ஒலித் தாமதம் (பாஸ்த்ரூ)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'உங்கள் டிவி அல்லது ரிசீவருக்கு ஒலி பாஸ்த்ரூ செய்யப்படும்போது எல்லா வீடியோக்களுக்கும் பொருந்தும். எதிர்மறை மதிப்பு ஒலியை முன்கூட்டியே இயக்கும்.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'முடக்கப்பட்டது (எப்போதும் இந்தச் சாதனத்தில் டிகோட் செய்)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'தானியங்கி (கண்டறியப்பட்ட சாதன ஆதரவுக்கு ஏற்ப)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'கைமுறை (கீழே உள்ள வடிவங்களைத் தேர்ந்தெடுக்கவும்)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'எந்த ஒலி மாற்றமின்றி உங்கள் ரிசீவரைச் சென்றடையும் என்பதை உங்கள் Apple சாதனம் தானாகவே தீர்மானிக்கும். DTS மற்றும் TrueHD எப்போதும் முதலில் சாதனத்திலேயே டிகோட் செய்யப்படும்.';

  @override
  String get settingsAudioPassthroughOutput => 'பாஸ்த்ரூ வெளியீடு';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI இணைப்புக்கான பிட்ஸ்ட்ரீம்களை எது தொகுக்கிறது என்பதைத் தேர்ந்தெடுக்கவும். இந்தச் சாதனத்தில் பாஸ்த்ரூ ஒலி இல்லாமலோ தடங்கலுடனோ இயங்கினால், செயலித் தொகுப்பானை முயற்சிக்கவும்.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'தானியங்கி, சிஸ்டம் தொகுப்பான் (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'செயலித் தொகுப்பான் (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'செயலி (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'TrueHD-க்கு மட்டும் செயலித் தொகுப்பான்';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'செயலி (TrueHD மட்டும்)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'பெரும்பாலான டிவிகளிலும் ரிசீவர்களிலும் வேலை செய்யும். முதலில் இதிலிருந்து தொடங்கவும்.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'தானியங்கி முறையில் பாஸ்த்ரூ ஒலி இல்லாமலோ தடங்கலுடனோ இயங்கினால் இதை முயற்சிக்கவும்.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'தானியங்கி முறையில் TrueHD ஒலி Atmos இல்லாமல் இயங்கினாலும், பிற வடிவங்கள் செயலித் தொகுப்பானில் தொடங்கவில்லை என்றாலும் இதை முயற்சிக்கவும்.';

  @override
  String get settingsAudioPassthroughFallback =>
      'ஒலியற்ற பாஸ்த்ரூவை டிகோட் செய்';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'வெளியீட்டால் பாஸ்த்ரூ ஒலித்தடத்தை இயக்க முடியாமல் ஒலியற்றுப் போனால், அதற்குப் பதிலாக அதை இந்தச் சாதனத்திலேயே டிகோட் செய்யவும்.';

  @override
  String get settingsDownmixToStereoDescription =>
      'குறிநீக்கப்பட்ட அனைத்து ஒலியையும் இரண்டு சேனல்களாக இணைக்கும்.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) உட்பட E-AC-3 ஒலியைப் பிட்ஸ்ட்ரீம் செய்யவும்.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X உட்பட DTS-HD ஒலியைப் பிட்ஸ்ட்ரீம் செய்யவும்.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos உட்பட TrueHD ஒலியைப் பிட்ஸ்ட்ரீம் செய்யவும்.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD பாஸ்த்ரூ';

  @override
  String get settingsDetectedAudioCapabilities =>
      'கண்டறியப்பட்ட ஆடியோ திறன்கள்';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'இயக்க நேரத் திறன் தகவல் இன்னும் கிடைக்கவில்லை.';

  @override
  String get settingsAudioRouteLabel => 'வழி';

  @override
  String get settingsAudioDecodeLabel => 'டிகோட்';

  @override
  String get settingsAudioPassthroughLabel => 'பாஸ்த்ரூ';

  @override
  String get settingsAudioHdRoute => 'HD ஆடியோ வழி';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ஸ்பீக்கர்';

  @override
  String get settingsAudioRouteHeadphones => 'ஹெட்ஃபோன்கள்';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'இரவு முறை';

  @override
  String get compressDynamicRange => 'டைனமிக் வரம்பை சுருக்கவும்';

  @override
  String get advancedMpv => 'மேம்பட்ட mpv';

  @override
  String get enableCustomMpvConf => 'தனிப்பயன் mpv.conf ஐ இயக்கு';

  @override
  String get applyMpvConfBeforePlayback =>
      'பிளேபேக் தொடங்கும் முன் பயனர் குறிப்பிட்ட mpv.conf ஐப் பயன்படுத்தவும்';

  @override
  String get unsafeAdvancedMpvOptions =>
      'பாதுகாப்பற்ற மேம்பட்ட mpv விருப்பங்கள்';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv விருப்பங்களின் பரந்த தொகுப்பை அனுமதிக்கவும். பின்னணி நடத்தையை உடைக்கலாம்.';

  @override
  String get hardwareDecoding => 'வன்பொருள் டிகோடிங்';

  @override
  String get hardwareDecodingSubtitle =>
      'செயல்திறனை மேம்படுத்தலாம் ஆனால் சில சாதனங்களில் பிளேபேக் சிக்கல்களை ஏற்படுத்தலாம்.';

  @override
  String get nextUpAndQueuing => 'அடுத்து & வரிசை';

  @override
  String get nextUpDisplay => 'அடுத்த காட்சி';

  @override
  String get extended => 'நீட்டிக்கப்பட்டது';

  @override
  String get minimal => 'குறைந்தபட்சம்';

  @override
  String get nextUpTimeout => 'அடுத்தது காலக்கெடு';

  @override
  String secondsValue(int value) {
    return '$valueவி';
  }

  @override
  String get mediaQueuing => 'மீடியா வரிசை';

  @override
  String get autoQueueNextEpisodes =>
      'அடுத்த எபிசோட்களை தானாக வரிசைப்படுத்துங்கள்';

  @override
  String get stillWatchingPrompt => 'ஸ்டில் வாட்சிங் ப்ராம்ட்';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes அத்தியாயங்கள் / $hours மணி நேரத்திற்குப் பிறகு';
  }

  @override
  String get resumeAndSkip => 'ரெஸ்யூம் & ஸ்கிப்';

  @override
  String get resumeRewind => 'ரெஸ்யூம் ரிவைண்ட்';

  @override
  String get unpauseRewind => 'ரீவைண்டை நிறுத்து';

  @override
  String get fiveSeconds => '5 வினாடிகள்';

  @override
  String get tenSeconds => '10 வினாடிகள்';

  @override
  String get fifteenSeconds => '15 வினாடிகள்';

  @override
  String get thirtySeconds => '30 வினாடிகள்';

  @override
  String get skipBackLength => 'பின்னோக்கித் தாவும் நீளம்';

  @override
  String get skipForwardLength => 'முன்னோக்கி நீளத்தைத் தவிர்க்கவும்';

  @override
  String get customMpvConfPath => 'தனிப்பயன் mpv.conf பாதை';

  @override
  String get notSetMpvConf =>
      'அமைக்கப்படவில்லை. Moonfin பயன்பாடு/தரவு கோப்புறைகளில் இயல்புநிலை mpv.conf ஐ முயற்சிக்கும்.';

  @override
  String get selectMpvConf => 'mpv.conf ஐத் தேர்ந்தெடுக்கவும்';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'நடை அமைப்புகள் (அளவு, நிறம், ஆஃப்செட்) உரை அடிப்படையிலான வசனங்களுக்கு (SRT, VTT, TTML) பொருந்தும். ASS/SSA வசனங்கள் \"ASS/SSA டைரக்ட் ப்ளே\" முடக்கப்பட்டிருந்தால் தவிர, அவற்றின் சொந்த உட்பொதிக்கப்பட்ட ஸ்டைலிங்கைப் பயன்படுத்துகின்றன. பிட்மேப் வசனங்களை (PGS, DVB, VobSub) மறுசீரமைக்க முடியாது.';

  @override
  String get defaultSubtitleLanguage => 'இயல்புநிலை வசன மொழி';

  @override
  String get subtitleDownloadLanguages => 'வசனப் பதிவிறக்க மொழிகள்';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'வசனங்களைப் பதிவிறக்கும்போது தேட வேண்டிய மொழிகள் (அதிகபட்சம் 5). தானியங்கி முறை, உங்கள் இயல்புநிலை வசன மொழி அல்லது வீடியோவிலிருந்து தேர்ந்தெடுக்கப்படும் ஒரு மொழியைத் தேடும்.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'விரும்பிய இரண்டாம் நிலை வசன மொழி';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'ஒரே நேரத்தில் இரண்டாம் நிலை வசனத் தடத்தையும் காட்டவும். அதன் பிறகு முதன்மை அல்லது இரண்டாம் நிலைத் தடத்தைத் தேர்ந்தெடுக்க வசன மெனு முதலில் கேட்கும்';

  @override
  String get defaultToNoSubtitles => 'வசனங்கள் இல்லை என்பதற்கு இயல்புநிலை';

  @override
  String get turnOffSubtitlesByDefault => 'இயல்பாக வசன வரிகளை முடக்கவும்';

  @override
  String get subtitleSize => 'வசன அளவு';

  @override
  String get primarySubtitleSlot => 'முதன்மைத் தடம்';

  @override
  String get secondarySubtitleSlot => 'இரண்டாம் நிலைத் தடம்';

  @override
  String get secondarySubtitleTrack => 'இரண்டாம் நிலை வசனங்கள்';

  @override
  String get secondaryDelayAdjustment => 'இரண்டாம் நிலைத் தாமதச் சரிசெய்தல்';

  @override
  String decreaseValue(String setting) {
    return '$setting மதிப்பைக் குறைக்கவும்';
  }

  @override
  String increaseValue(String setting) {
    return '$setting மதிப்பை அதிகரிக்கவும்';
  }

  @override
  String get textFillColor => 'உரை நிரப்பு வண்ணம்';

  @override
  String get backgroundColor => 'பின்னணி நிறம்';

  @override
  String get textStrokeColor => 'உரை பக்கவாதம் நிறம்';

  @override
  String get subtitleCustomization => 'வசனத் தனிப்பயனாக்கம்';

  @override
  String get subtitleCustomizationDescription =>
      'வசனத் தோற்றத்தைத் தனிப்பயனாக்கு';

  @override
  String get subtitleMode => 'வசன வரி முறை';

  @override
  String get subtitleModeFlagged => 'குறியிடப்பட்டது';

  @override
  String get subtitleModeAlways => 'எப்போதும்';

  @override
  String get subtitleModeForeign => 'வெளிமொழி';

  @override
  String get subtitleModeForced => 'கட்டாயம்';

  @override
  String get subtitleModeFlaggedDescription =>
      'மீடியா கோப்பின் மெட்டாடேட்டாவில் \"default\" அல்லது \"forced\" எனக் குறியிடப்பட்ட தடங்களை இயக்கும்.';

  @override
  String get subtitleModeAlwaysDescription =>
      'வீடியோ தொடங்கும் ஒவ்வொரு முறையும் வசன வரிகளைத் தானாக ஏற்றிக் காட்டும்.';

  @override
  String get subtitleModeForeignDescription =>
      'இயல்பு ஆடியோ தடம் வெளிமொழியில் இருந்தால் வசன வரிகளைத் தானாக இயக்கும்.';

  @override
  String get subtitleModeForcedDescription =>
      'forced மெட்டாடேட்டா குறியுடன் வெளிப்படையாகக் குறிக்கப்பட்ட வசன வரிகளை மட்டும் ஏற்றும்.';

  @override
  String get subtitleModeNoneDescription =>
      'தானியங்கி வசன வரி ஏற்றலை முழுவதுமாக முடக்கும்.';

  @override
  String get fallbackSubtitleLanguage => 'மாற்று வசன வரி மொழி';

  @override
  String get subtitleStream => 'வசன வரி ஸ்ட்ரீம்';

  @override
  String get subtitlePreviewText =>
      'விரைவான பழுப்பு நரி சோம்பேறி நாய் மீது குதிக்கிறது';

  @override
  String get verticalOffset => 'செங்குத்து ஆஃப்செட்';

  @override
  String get pgsDirectPlay => 'PGS நேரடி விளையாட்டு';

  @override
  String get directPlayPgsSubtitles => 'நேரடி விளையாட்டு PGS வசன வரிகள்';

  @override
  String get assSsaDirectPlay => 'ASS/SSA நேரடி விளையாட்டு';

  @override
  String get directPlayAssSsaSubtitles => 'ASS/SSA வசனங்களை நேரடியாக இயக்கவும்';

  @override
  String get white => 'வெள்ளை';

  @override
  String get black => 'கருப்பு';

  @override
  String get yellow => 'மஞ்சள்';

  @override
  String get green => 'பச்சை';

  @override
  String get cyan => 'சியான்';

  @override
  String get red => 'சிவப்பு';

  @override
  String get transparent => 'வெளிப்படையானது';

  @override
  String get semiTransparentBlack => 'அரை-வெளிப்படையான கருப்பு';

  @override
  String get semiTransparentWhite => 'அரை ஒளிபுகும் வெள்ளை';

  @override
  String get lightGray => 'வெளிர் சாம்பல்';

  @override
  String get darkGray => 'அடர் சாம்பல்';

  @override
  String get blue => 'நீலம்';

  @override
  String get magenta => 'மெஜந்தா';

  @override
  String get global => 'உலகளாவிய';

  @override
  String get desktop => 'டெஸ்க்டாப்';

  @override
  String get mobile => 'மொபைல்';

  @override
  String get tv => 'டி.வி';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile சுயவிவர அமைப்புகள் ஏற்றப்பட்டன.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile சுயவிவர அமைப்புகளை ஏற்ற முடியவில்லை.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'உள்ளூர் அமைப்புகள் $profile சுயவிவரத்துடன் ஒத்திசைக்கப்பட்டன.';
  }

  @override
  String get syncing => 'ஒத்திசைக்கிறது...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile சுயவிவரத்தை மீட்டமைக்கவா?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'இது சேவையகத்திலிருந்து $profile சுயவிவரத்தை நீக்கி, இந்தச் சாதனத்தில் ஒத்திசைக்கப்பட்ட அனைத்து அமைப்புகளையும் அவற்றின் இயல்புநிலைக்கு மீட்டமைக்கும்.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'இது சேவையகத்திலிருந்து சேமிக்கப்பட்ட அனைத்துச் சுயவிவரங்களையும் நீக்கி, இந்தச் சாதனத்தில் ஒத்திசைக்கப்பட்ட அனைத்து அமைப்புகளையும் அவற்றின் இயல்புநிலைக்கு மீட்டமைக்கும்.';

  @override
  String profileReset(String profile) {
    return '$profile சுயவிவரம் இயல்புநிலைக்கு மீட்டமைக்கப்பட்டது.';
  }

  @override
  String get resetRatingsTitle => 'மதிப்பீடுகளை மீட்டமைக்கவா?';

  @override
  String get resetRatingsDescription =>
      'எந்த ஆதாரங்கள் காட்டப்படும், அவை எந்த வரிசையில் தோன்றும் என்பவை உட்பட அனைத்து மதிப்பீட்டு அமைப்புகளையும் இது இயல்புநிலைக்கு மீட்டமைக்கும்.';

  @override
  String get ratingsReset =>
      'மதிப்பீட்டு அமைப்புகள் இயல்புநிலைக்கு மீட்டமைக்கப்பட்டன.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile சுயவிவரத்தை மீட்டமைக்க முடியவில்லை.';
  }

  @override
  String get profileSyncHidden => 'சுயவிவர ஒத்திசைவு மறைக்கப்பட்டது';

  @override
  String get enablePluginSyncDescription =>
      'சுயவிவரக் கட்டுப்பாடுகளை இங்கே காட்ட, செருகுநிரல் அமைப்புகளில் சர்வர் செருகுநிரல் ஒத்திசைவை இயக்கவும்.';

  @override
  String get quality => 'தரம்';

  @override
  String get defaultDownloadQuality => 'இயல்புநிலை பதிவிறக்க தரம்';

  @override
  String get network => 'நெட்வொர்க்';

  @override
  String get wifiOnlyDownloads => 'WiFi-மட்டும் பதிவிறக்கங்கள்';

  @override
  String get tvOfflineDownloads => 'ஆஃப்லைன் பதிவிறக்கங்களை இயக்கு';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'உருப்படிப் பக்கங்களில் பதிவிறக்கச் செயல்களைக் காட்டும்';

  @override
  String get reportDownloadsActivity => 'சர்வரில் பதிவிறக்கங்களைக் காட்டு';

  @override
  String get reportDownloadsActivitySubtitle =>
      'உங்கள் டிரான்ஸ்கோட் செய்யப்பட்ட பதிவிறக்கங்களை டாஷ்போர்டில் சர்வர் நிர்வாகி பார்க்க அனுமதிக்கும்';

  @override
  String get onlyDownloadOnWifi =>
      'வைஃபையுடன் இணைக்கப்பட்டால் மட்டுமே பதிவிறக்கவும்';

  @override
  String get storage => 'சேமிப்பு';

  @override
  String get storageUsed => 'பயன்படுத்திய சேமிப்பு';

  @override
  String get manage => 'நிர்வகிக்கவும்';

  @override
  String get calculating => 'கணக்கிடுகிறது...';

  @override
  String get downloadLocation => 'இருப்பிடத்தைப் பதிவிறக்கவும்';

  @override
  String get defaultLabel => 'இயல்புநிலை';

  @override
  String get sdCard => 'SD கார்டு';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Moonfin தனக்குச் சொந்தமான கோப்புறைகளில் மட்டுமே எழுத Android அனுமதிக்கிறது; மேலும் இந்தச் சாதனத்தில் அகற்றக்கூடிய சேமிப்பகம் இல்லை. பிற செயலிகள் அணுகக்கூடிய இடத்தில் பதிவிறக்கங்களைச் சேமிக்க, மேலே உள்ள \'பதிவிறக்கங்கள் கோப்புறையில் சேமி\' என்பதை இயக்கவும்.';

  @override
  String get saveToDownloadsFolder => 'பதிவிறக்கங்கள் கோப்புறையில் சேமிக்கவும்';

  @override
  String get downloadsVisibleToOtherApps =>
      'பதிவிறக்கங்கள்/Moonfin — பிற பயன்பாடுகளுக்குத் தெரியும்';

  @override
  String get dangerZone => 'ஆபத்து மண்டலம்';

  @override
  String get clearAllDownloads => 'அனைத்து பதிவிறக்கங்களையும் அழிக்கவும்';

  @override
  String get original => 'அசல்';

  @override
  String get changeDownloadLocation => 'பதிவிறக்க இடத்தை மாற்றவும்';

  @override
  String get changeDownloadLocationDescription =>
      'புதிய பதிவிறக்கங்கள் தேர்ந்தெடுக்கப்பட்ட கோப்புறையில் சேமிக்கப்படும். ஏற்கனவே உள்ள பதிவிறக்கங்கள் அவற்றின் தற்போதைய இருப்பிடத்திலேயே இருக்கும் மற்றும் சேமிப்பக அமைப்புகளில் இருந்து நிர்வகிக்கலாம்.';

  @override
  String get confirm => 'உறுதிப்படுத்தவும்';

  @override
  String get cannotWriteToFolder =>
      'தேர்ந்தெடுக்கப்பட்ட கோப்புறையில் எழுத முடியாது. வேறொரு இடத்தைத் தேர்வு செய்யவும் அல்லது சேமிப்பக அனுமதிகளை வழங்கவும்.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'பதிவிறக்கங்கள் கோப்புறையில் சேமிக்கவா?';

  @override
  String get saveToDownloadsFolderDescription =>
      'பதிவிறக்கம் செய்யப்பட்ட மீடியா உங்கள் சாதனத்தில் பதிவிறக்கங்கள்/Moonfin இல் சேமிக்கப்படும். இந்தக் கோப்புகள் உங்கள் கேலரி அல்லது மியூசிக் பிளேயர் போன்ற பிற பயன்பாடுகளுக்குத் தெரியும்.\n\nஏற்கனவே உள்ள பதிவிறக்கங்கள் அவற்றின் தற்போதைய இருப்பிடத்திலேயே இருக்கும்.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'மாற்றுக்குறியாக்கம்: மீதமுள்ள நேரம் கிடைக்கவில்லை';

  @override
  String get enable => 'இயக்கு';

  @override
  String get clearAllDownloadsWarning =>
      'இது பதிவிறக்கம் செய்யப்பட்ட அனைத்து மீடியாவையும் நீக்கும் மற்றும் செயல்தவிர்க்க முடியாது.';

  @override
  String get clearAll => 'அனைத்தையும் அழி';

  @override
  String get navigationStyle => 'வழிசெலுத்தல் நடை';

  @override
  String get topBar => 'மேல் பட்டை';

  @override
  String get leftSidebar => 'இடது பக்கப்பட்டி';

  @override
  String get showShuffleButton => 'ஷஃபிள் பட்டனைக் காட்டு';

  @override
  String get showGenresButton => 'வகை பட்டனைக் காட்டு';

  @override
  String get showFavoritesButton => 'பிடித்தவை பட்டனைக் காட்டு';

  @override
  String get showLiveTvButton => 'நேரலைத் தொலைக்காட்சிப் பொத்தானைக் காட்டு';

  @override
  String get showDownloadsButton => 'பதிவிறக்கப் பொத்தானைக் காட்டு';

  @override
  String get showLibrariesInButton => 'கருவிப்பட்டியில் நூலகங்களைக் காட்டு';

  @override
  String get showLibrariesIndividually => 'நூலகங்களைத் தனித்தனியாகக் காட்டு';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'நூலகங்கள் மெனுவில் வைப்பதற்குப் பதிலாக, ஒவ்வொரு நூலகத்தையும் வழிசெலுத்தல் பட்டியில் தனிப் பொத்தானாகக் காட்டும்';

  @override
  String get navbarAlwaysExpanded => 'நேவ்பார் லேபிள்களை எப்போதும் விரிவாக்கு';

  @override
  String get showSeerrButton => 'Seerr பட்டனைக் காட்டு';

  @override
  String get navbarOpacity => 'நவ்பார் ஒளிபுகா';

  @override
  String get navbarColor => 'நவ்பார் நிறம்';

  @override
  String get mediaBarOverlayColor => 'மேலடுக்கு நிறம்';

  @override
  String get mediaBarOverlayOpacity => 'மேலடுக்கு ஒளிபுகாநிலை';

  @override
  String get gray => 'சாம்பல்';

  @override
  String get darkBlue => 'அடர் நீலம்';

  @override
  String get purple => 'ஊதா';

  @override
  String get teal => 'டீல்';

  @override
  String get navy => 'கடற்படை';

  @override
  String get charcoal => 'கரி';

  @override
  String get brown => 'பழுப்பு';

  @override
  String get darkRed => 'அடர் சிவப்பு';

  @override
  String get darkGreen => 'அடர் பச்சை';

  @override
  String get slate => 'ஸ்லேட்';

  @override
  String get indigo => 'இண்டிகோ';

  @override
  String get libraryDisplay => 'நூலகக் காட்சி';

  @override
  String get posterLabel => 'சுவரொட்டி';

  @override
  String get thumbnailLabel => 'சிறுபடம்';

  @override
  String get bannerLabel => 'பேனர்';

  @override
  String get overridePerLibrarySettings =>
      'ஒவ்வொரு நூலக அமைப்புகளையும் மேலெழுதவும்';

  @override
  String get applyImageTypeToAllLibraries =>
      'அனைத்து நூலகங்களுக்கும் பட வகையைப் பயன்படுத்தவும்';

  @override
  String get multiServerLibraries => 'பல சேவையக நூலகங்கள்';

  @override
  String get showLibrariesFromAllServers =>
      'இணைக்கப்பட்ட அனைத்து சேவையகங்களிலிருந்தும் நூலகங்களைக் காட்டு';

  @override
  String get mergeLibrariesByType =>
      'திரைப்பட மற்றும் தொலைக்காட்சித் தொடர் நூலகங்களை ஒன்றிணை';

  @override
  String get mergeLibrariesByTypeDescription =>
      'பல சேவையக நூலகங்கள் இயக்கத்தில் இருக்கும்போது, அனைத்துச் சேவையகங்களுக்கும் ஒரு திரைப்படங்கள் நூலகமும் ஒரு தொலைக்காட்சித் தொடர்கள் நூலகமும் காட்டப்படும். பல சேவையகங்களில் உள்ள ஒரு தலைப்பு ஒருமுறை மட்டுமே பட்டியலிடப்படும்.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சேவையகங்களில் உள்ளது',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'மாற்றப்படவில்லை: $servers';
  }

  @override
  String get recentlyAddedAndReleased =>
      'சமீபத்தில் சேர்க்கப்பட்டவையும் வெளியானவையும்';

  @override
  String get hideWatchedInRecentRows => 'பார்த்தவற்றை மறை';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'முகப்பின் சமீபத்தில் சேர்க்கப்பட்டவை, சமீபத்தில் வெளியானவை வரிசைகளிலிருந்து பார்த்தவற்றை மறைக்கவும்.';

  @override
  String get mergeRecentRowsByType => 'வகைப்படி சமீபத்திய வரிசைகளை இணை';

  @override
  String get mergeRecentRowsByTypeDescription =>
      '\'சமீபத்தில் சேர்க்கப்பட்டவை\' மற்றும் \'சமீபத்தில் வெளியானவை\' முகப்பு வரிசைகளுக்காக, ஒரே வகையான தனித்தனி நூலகங்களை ஒன்றிணைக்கவும்.';

  @override
  String get libraryView => 'நூலகக் காட்சி';

  @override
  String get libraryStyle => 'வீடியோ நூலகப் பாணி';

  @override
  String get libraryStyleDescription =>
      'கிளாசிக் என்பது ஐகான் பொத்தான்களைக் கொண்ட அசல் தலைப்புப் பகுதியாகும். நவீனம் என்பது தேடலுடன் வரிசைப்படுத்து, குழுவாக்கு, வடிகட்டி ஆகிய பெயரிடப்பட்ட பொத்தான்களை ஒரே பட்டையில் வைக்கும். டாக்டு என்பது கட்டுப்பாடுகளையும் எழுத்துகளையும் பக்கவாட்டுப் பலகத்திற்கு மாற்றும்.';

  @override
  String get libraryStyleDescriptionPhone =>
      'கிளாசிக் என்பது ஐகான் பொத்தான்களைக் கொண்ட அசல் தலைப்புப் பகுதியாகும். நவீனம் என்பது தேடலுக்குக் கீழே வரிசைப்படுத்து, குழுவாக்கு, வடிகட்டி ஆகிய பெயரிடப்பட்ட சிறு பொத்தான்களைச் சேர்க்கும். டாக்டு என்பது கட்டுப்பாடுகளைத் திரையின் கீழே உள்ள பட்டையில் வைத்திருக்கும்.';

  @override
  String get libraryStyleClassic => 'கிளாசிக்';

  @override
  String get libraryStyleModern => 'மாடர்ன்';

  @override
  String get libraryStyleDocked => 'கீழே பொருத்தப்பட்டது';

  @override
  String get bookLibraryStyle => 'புத்தக நூலகப் பாணி';

  @override
  String get bookLibraryStyleDescription =>
      'கிளாசிக் என்பது சிறப்பிக்கப்பட்ட தலைப்பிற்குக் கீழே உள்ள அசல் அடுக்குகள். வாசிப்பு அறை நீங்கள் படிப்பதைப் பெரிய அட்டைகளில் முதலில் காட்டும். புத்தகக் கடை முழு நூலகத்தையும் கட்ட வடிவில் உலாவ உதவும்.';

  @override
  String get bookLibraryStyleClassic => 'கிளாசிக்';

  @override
  String get bookLibraryStyleReadingRoom => 'வாசிப்பறை';

  @override
  String get bookLibraryStyleBookstore => 'புத்தகக் கடை';

  @override
  String get musicLibraryStyle => 'இசை நூலகப் பாணி';

  @override
  String get musicLibraryStyleDescription =>
      'கிளாசிக் என்பது \'மீண்டும் தொடர்\' அட்டைக்குக் கீழே உள்ள அசல் வரிசைகள். விரைவு அணுகல் உங்கள் சமீபத்திய ஆல்பங்கள் மற்றும் பிளேலிஸ்ட்களின் கட்டத்துடன் தொடங்கும். ஆழ்ந்த அனுபவம் நீங்கள் கேட்கும் ஆல்பத்தை முதன்மைப்படுத்தும்.';

  @override
  String get musicLibraryStyleClassic => 'கிளாசிக்';

  @override
  String get musicLibraryStyleQuickAccess => 'விரைவு அணுகல்';

  @override
  String get musicLibraryStyleImmersive => 'ஆழ்ந்த காட்சி';

  @override
  String get jumpBackIn => 'மீண்டும் கேட்க';

  @override
  String get yourPlaylists => 'உங்கள் பிளேலிஸ்ட்கள்';

  @override
  String get fromThisAlbum => 'இந்த ஆல்பத்திலிருந்து';

  @override
  String get searchMusic => 'இசையைத் தேடவும்';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தொடர்கள்',
      one: '1 தொடர்',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count செயல்பாட்டில் உள்ளன';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'அனைத்து $count தலைப்புகளையும் பார்க்கவும்',
      one: '1 தலைப்பைப் பார்க்கவும்',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'புத்தகங்களைத் தேடு';

  @override
  String get libraryShowLabel => 'காட்டு';

  @override
  String get libraryAToZ => 'A முதல் Z வரை';

  @override
  String get libraryJumpToLetter => 'எழுத்திற்குச் செல்';

  @override
  String get groupItemsIntoCollections =>
      'உருப்படிகளைத் தொகுப்புகளாகக் குழுவாக்கு';

  @override
  String get hideCollectionAssociatedItems =>
      'நூலகங்களை உலாவும்போது தொகுப்புடன் தொடர்புடைய நூலக உருப்படிகளை மறை';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'நூலகக் குழுவாக்கல் அறிவிப்பு';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'இந்த அமைப்பைப் பயன்படுத்த, உங்கள் Jellyfin அல்லது Emby சர்வரில் உங்கள் நூலகத்தின் Display அமைப்புகளின் கீழ் \"Group movies into collections\" மற்றும்/அல்லது \"Group shows into collections\" நூலக அமைப்புகள் இயக்கப்பட்டுள்ளதா என்பதை உறுதிசெய்யவும்.';

  @override
  String get libraryVisibility => 'நூலகத் தெரிவுநிலை';

  @override
  String get libraryVisibilityDescription =>
      'ஒரு நூலகத்திற்கு முகப்புப் பக்கத் தெரிவுநிலையை நிலைமாற்று. மாற்றங்கள் நடைமுறைக்கு வர Moonfin ஐ மீண்டும் தொடங்கவும்.';

  @override
  String get showInNavigation => 'வழிசெலுத்தலில் காட்டு';

  @override
  String get showInLatestMedia => 'சமீபத்திய மீடியாவில் காட்டு';

  @override
  String get libraryOrder => 'நூலக வரிசை';

  @override
  String get libraryOrderSubtitle =>
      'உங்கள் நூலகங்களின் வரிசையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get libraryOrderDescription =>
      '\'எனது மீடியா\', சமீபத்தில் சேர்க்கப்பட்ட வரிசைகள் மற்றும் வழிசெலுத்தல் பட்டியில் உங்கள் நூலகங்கள் இந்த வரிசையில் தோன்றும். இந்த வரிசை உங்கள் சேவையகக் கணக்கில் சேமிக்கப்படும், எனவே நீங்கள் உள்நுழையும் பிற செயலிகளும் இதையே பயன்படுத்தும்.';

  @override
  String get libraryOrderTvHint =>
      'தேர்ந்தெடுக்கப்பட்ட நூலகத்தை நகர்த்த இடது அல்லது வலது அழுத்தவும்.';

  @override
  String get libraryOrderSaveFailed => 'நூலக வரிசையைச் சேமிக்க முடியவில்லை';

  @override
  String get sourceLibraries => 'மூல நூலகங்கள்';

  @override
  String get sourceCollections => 'மூலத் தொகுப்புகள்';

  @override
  String get excludedGenres => 'விலக்கப்பட்ட வகைகள்';

  @override
  String get selectAll => 'அனைத்தையும் தேர்ந்தெடுக்கவும்';

  @override
  String itemsSelected(int count) {
    return '$count தேர்ந்தெடுக்கப்பட்டது';
  }

  @override
  String get mediaBar => 'மீடியா பார்';

  @override
  String get mediaSources => 'ஊடக ஆதாரங்கள்';

  @override
  String get behavior => 'நடத்தை';

  @override
  String get seconds => 'வினாடிகள்';

  @override
  String get mediaBarMode => 'மீடியா பார் ஸ்டைல்';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD ஆகியவற்றிற்கு இடையே தேர்வு செய்யவும் அல்லது மீடியா பட்டியை அணைக்கவும்';

  @override
  String get peekHomeRows => 'முகப்பு வரிசை முன்தோற்றம்';

  @override
  String get peekHomeRowsDescription =>
      'மீடியா பட்டியின் கீழ்ப்பகுதியில் முதல் வரிசையின் மேல் பாதியைக் காட்டு';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'ஆஃப்';

  @override
  String get mediaBarModeBookshelf => 'புத்தக அலமாரி';

  @override
  String get mediaBarModeGallery => 'கேலரி';

  @override
  String get mediaBarModeBanner => 'பேனர்';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'மீடியா பட்டியை இயக்கு';

  @override
  String get showFeaturedContentSlideshow =>
      'சிறப்பு உள்ளடக்க ஸ்லைடுஷோவை வீட்டில் காட்டு';

  @override
  String get contentType => 'உள்ளடக்க வகை';

  @override
  String get mediaBarSourceType => 'மூலம்';

  @override
  String get mediaBarSourceRandom => 'சீரற்றது';

  @override
  String get mediaBarSortOrder => 'வரிசை முறை';

  @override
  String get mediaBarSortOrderDescription =>
      'தேர்ந்தெடுக்கப்பட்ட மீடியா பட்டியின் ஸ்லைடுகள் காட்டப்படும் வரிசை';

  @override
  String get mediaBarSortDefault => 'மூல இயல்புநிலை';

  @override
  String get mediaBarSortRandom => 'சீரற்றது';

  @override
  String get mediaBarSortDateAddedNewest => 'சேர்த்த தேதி (புதியது முதலில்)';

  @override
  String get mediaBarSortDateAddedOldest => 'சேர்த்த தேதி (பழையது முதலில்)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'வெளியீட்டுத் தேதி (புதியவை முதலில்)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'வெளியீட்டுத் தேதி (பழையவை முதலில்)';

  @override
  String get mediaBarNewReleaseBanner => 'புதிய வெளியீட்டு பேனர்';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'ஓர் அத்தியாயம் ஒளிபரப்பான பிறகு எவ்வளவு காலம் புதியதாகக் கருதப்படும்.';

  @override
  String get mediaBarNewSeries => 'புதிய தொடர்';

  @override
  String get mediaBarNewSeason => 'புதிய பருவம்';

  @override
  String get mediaBarNewEpisode => 'புதிய அத்தியாயம்';

  @override
  String get mediaBarNewEpisodes => 'புதிய அத்தியாயங்கள்';

  @override
  String get mediaBarNewMovie => 'புதிய திரைப்படம்';

  @override
  String get mediaBarNewReleasesSection => 'புதிய வெளியீடுகள்';

  @override
  String get mediaBarSourceNewReleasesAll => 'புதிய வெளியீடுகள்';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'புதிய தொடர்கள், பருவங்கள், அத்தியாயங்கள் மற்றும் திரைப்படங்களைக் குறிக்கும்.';

  @override
  String get mediaBarNewReleaseKinds => 'லேபிள்கள்';

  @override
  String get mediaBarNewEpisodeDays => 'புதிய அத்தியாயக் கால அளவு';

  @override
  String get mediaBarNewMovieDays => 'புதிய திரைப்படக் கால அளவு';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'ஒரு திரைப்படம் வெளியான பிறகு எவ்வளவு காலம் \'புதியது\' எனக் காட்டப்படும். திரையரங்கத் திரைப்படங்கள் வெளியான சிறிது காலத்திற்குப் பிறகே சேவையகங்களுக்கு வருவதால், அத்தியாயங்களை விட இதற்கு அதிகக் காலம் அமைக்கவும்.';

  @override
  String get mediaBarNewMovieDetail => 'சிறப்பு வாசகத்தைக் காட்டு';

  @override
  String get mediaBarNewMovieDetailDescription =>
      '\'புதிய திரைப்படம்\' என்பதன் கீழ், திரைப்படத்தின் சிறப்பு வாசகத்தைக் காட்டும். சிறப்பு வாசகம் இல்லையெனில், லேபிள் மட்டுமே தனியாகத் தோன்றும்.';

  @override
  String get mediaBarFollowedFirst => 'பின்தொடரும் தொடர்கள் முதலில்';

  @override
  String get mediaBarFollowedFirstDescription =>
      'நீங்கள் தொடங்கிய அல்லது பிடித்தவையாகக் குறித்த தொடர்கள் முதலில் வரும்.';

  @override
  String get moviesAndTvShows => 'திரைப்படங்கள் & டிவி நிகழ்ச்சிகள்';

  @override
  String get moviesOnly => 'திரைப்படங்கள் மட்டும்';

  @override
  String get tvShowsOnly => 'டிவி நிகழ்ச்சிகள் மட்டும்';

  @override
  String get itemCount => 'பொருள் எண்ணிக்கை';

  @override
  String get noneSelected => 'எதுவும் தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get noneExcluded => 'எதுவும் விலக்கப்படவில்லை';

  @override
  String get autoAdvance => 'ஆட்டோ அட்வான்ஸ்';

  @override
  String get autoAdvanceSlides => 'அடுத்த ஸ்லைடிற்கு தானாக முன்னேறவும்';

  @override
  String get autoAdvanceInterval => 'ஆட்டோ அட்வான்ஸ் இடைவெளி';

  @override
  String get trailerPreview => 'டிரெய்லர் முன்னோட்டம்';

  @override
  String get autoPlayTrailers =>
      '3 வினாடிகளுக்குப் பிறகு மீடியா பட்டியில் டிரெய்லர்களைத் தானாக இயக்கவும்';

  @override
  String get trailerAudio => 'டிரெய்லர் ஆடியோ';

  @override
  String get enableTrailerAudio =>
      'மீடியா பட்டியில் டிரெய்லர்களுக்கு ஆடியோவை இயக்கும்';

  @override
  String get trailerVolume => 'டிரெய்லர் ஒலி அளவு';

  @override
  String get trailerVolumeDescription =>
      'மீடியா பார் டிரெய்லர்கள் ஒலிக்கும் அளவு';

  @override
  String get trailerCaptions => 'டிரெய்லர் வசனங்கள்';

  @override
  String get trailerCaptionsDescription =>
      'YouTube டிரெய்லர்களில் வசனங்களைக் காட்டு';

  @override
  String get episodePreview => 'எபிசோட் முன்னோட்டம்';

  @override
  String get mediaPreview => 'மீடியா முன்னோட்டம்';

  @override
  String get episodePreviewDescription =>
      'ஃபோகஸ் செய்யப்பட்ட, நகர்த்தப்பட்ட அல்லது நீண்ட நேரம் அழுத்தப்பட்ட கார்டுகளில் 30-வினாடி இன்லைன் மாதிரிக்காட்சியை இயக்கவும்';

  @override
  String get mediaPreviewDescription =>
      'ஃபோகஸ் செய்யப்பட்ட, நகர்த்தப்பட்ட அல்லது நீண்ட நேரம் அழுத்தப்பட்ட கார்டுகளில் 30-வினாடி இன்லைன் மாதிரிக்காட்சியை இயக்கவும்';

  @override
  String get previewAudio => 'முன்னோட்ட ஆடியோ';

  @override
  String get enablePreviewAudio =>
      'டிரெய்லர் மற்றும் எபிசோட் மாதிரிக்காட்சிகளுக்கு ஆடியோவை இயக்கவும்';

  @override
  String get previewVolume => 'முன்னோட்ட ஒலியளவு';

  @override
  String get previewVolumeDescription =>
      'கார்டுகளில் உள்ள ஊடக முன்னோட்டங்களின் ஒலியளவு';

  @override
  String get latestMedia => 'சமீபத்திய மீடியா';

  @override
  String get recentlyReleased => 'சமீபத்தில் வெளியானது';

  @override
  String get recentlyReleasedSeriesType =>
      'சமீபத்தில் வெளியான தொடர்கள் வரிசைப்படுத்தும் முறை';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'முகப்பில் உள்ள சமீபத்தில் வெளியான தொடர்கள் வரிசைகளைத் தொடர், சமீபத்திய பருவம் அல்லது சமீபத்திய அத்தியாய ஒளிபரப்புத் தேதியின்படி வரிசைப்படுத்தவும்';

  @override
  String get myMedia => 'என் மீடியா';

  @override
  String get myMediaSmall => 'எனது ஊடகம் (சிறியது)';

  @override
  String get continueWatching => 'தொடர்ந்து பார்க்கவும்';

  @override
  String get resumeAudio => 'ஆடியோவை மீண்டும் தொடங்கவும்';

  @override
  String get resumeBooks => 'ரெஸ்யூம் புத்தகங்கள்';

  @override
  String get activeRecordings => 'செயலில் உள்ள பதிவுகள்';

  @override
  String get playlists => 'பிளேலிஸ்ட்கள்';

  @override
  String get liveTV => 'நேரலை டிவி';

  @override
  String get favoriteChannels => 'பிடித்த சேனல்கள்';

  @override
  String get resetToDefaults => 'இயல்புநிலைக்கு மீட்டமைக்கவும்';

  @override
  String get homeRowPosterSize => 'முகப்பு வரிசை போஸ்டர் அளவு';

  @override
  String get configureImageTypeForEachRow =>
      'ஒவ்வொரு இயக்கப்பட்ட முகப்பு வரிசைக்கும் பட வகையை உள்ளமைக்கவும்';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'தொடர்ந்து பார்த்தல் மற்றும் அடுத்ததை ஒன்றிணைக்கவும்';

  @override
  String get combineBothRows =>
      'இரண்டு வரிசைகளையும் ஒரு முகப்புப் பிரிவில் இணைக்கவும்';

  @override
  String get continueWatchingDefaultAction => 'இயல்புநிலைச் செயல்';

  @override
  String get continueWatchingDefaultActionDescription =>
      'தொடர்ந்து பார்க்க அல்லது அடுத்து வருவது பிரிவிலுள்ள ஒன்றைத் தேர்ந்தெடுக்கும்போது என்ன நடக்கும்';

  @override
  String get goToDetailsScreen => 'விவரங்களுக்குச் செல்';

  @override
  String get playImmediately => 'உடனடியாக இயக்கு';

  @override
  String get nextUpMaxDays => 'அடுத்து வருவது வரிசையில் அதிகபட்ச நாட்கள்';

  @override
  String get nextUpMaxDaysDescription =>
      'கடைசியாகப் பார்த்த பிறகு, ஒரு தொடர் எவ்வளவு காலம் \'அடுத்து வருவது\' பிரிவில் இருக்கும்';

  @override
  String daysValue(int days) {
    return '$days நாட்கள்';
  }

  @override
  String get fullScreenRows => 'விரிவாக்கப்பட்ட முகப்பு வரிசைகள்';

  @override
  String get fullScreenRowsDescription =>
      'ஒரு திரைக்கு 1 முகப்பு வரிசை என வரம்பிடும்';

  @override
  String get homeRowsPadding => 'வரிசை இடைவெளி';

  @override
  String get homeRowsPaddingDescription =>
      'முகப்பு வரிசைகளுக்கு இடையேயான இடைவெளியைத் தனிப்பயனாக்கவும்';

  @override
  String get homeRowsPaddingClassic => 'கிளாசிக் வரிசை இடைவெளி';

  @override
  String get homeRowsPaddingModern => 'மாடர்ன் வரிசை இடைவெளி';

  @override
  String get homeRowsGenresAndStudios => 'வகைகள் மற்றும் ஸ்டுடியோக்கள்';

  @override
  String get homeRowsExternalLists => 'வெளிப்புறப் பட்டியல்கள்';

  @override
  String get homeRowsStreamingServices => 'ஸ்ட்ரீமிங் சேவைகள்';

  @override
  String get perRowSettings => 'ஒரு வரிசை அமைப்புகள்';

  @override
  String get autoLogin => 'தானியங்கு உள்நுழைவு';

  @override
  String get lastUser => 'கடைசி பயனர்';

  @override
  String get currentUser => 'தற்போதைய பயனர்';

  @override
  String get alwaysAuthenticate => 'எப்போதும் அங்கீகரிக்கவும்';

  @override
  String get requirePasswordWithToken =>
      'சேமிக்கப்பட்ட டோக்கனுடன் கூட கடவுச்சொல் தேவை';

  @override
  String get confirmExit => 'வெளியேறுவதை உறுதிப்படுத்தவும்';

  @override
  String get showConfirmationBeforeExiting =>
      'வெளியேறும் முன் உறுதிப்படுத்தலைக் காட்டு';

  @override
  String get blockContentWithRatings =>
      'பின்வரும் மதிப்பீடுகளுடன் உள்ளடக்கத்தைத் தடு:';

  @override
  String get noContentRatingsFound =>
      'இந்த சர்வரில் இதுவரை உள்ளடக்க மதிப்பீடுகள் எதுவும் கண்டறியப்படவில்லை.';

  @override
  String get couldNotLoadServerRatings =>
      'சேவையக மதிப்பீடுகளை ஏற்ற முடியவில்லை. சேமிக்கப்பட்ட மதிப்பீடுகளை மட்டுமே காட்டுகிறது.';

  @override
  String get couldNotRefreshRatings =>
      'சேவையகத்திலிருந்து மதிப்பீடுகளைப் புதுப்பிக்க முடியவில்லை. சேமித்த மதிப்பீடுகளைக் காட்டுகிறது.';

  @override
  String get enablePinCode => 'பின் குறியீட்டை இயக்கவும்';

  @override
  String get pinSynced => 'PIN ஒத்திசைக்கப்பட்டது';

  @override
  String get pinResetFailed =>
      'சேவையகத்தில் உள்ள PIN-ஐ அழிக்க முடியவில்லை. அது இன்னும் அமைக்கப்பட்டிருந்தால், அதை நீக்குமாறு சேவையக நிர்வாகியிடம் கேட்கவும்.';

  @override
  String get requirePinToAccess => 'உங்கள் கணக்கை அணுக பின் தேவை';

  @override
  String get changePin => 'பின்னை மாற்றவும்';

  @override
  String get setNewPinCode => 'புதிய பின் குறியீட்டை அமைக்கவும்';

  @override
  String get removePin => 'பின்னை அகற்று';

  @override
  String get removePinProtection => 'பின் குறியீடு பாதுகாப்பை அகற்று';

  @override
  String get screensaver => 'ஸ்கிரீன்சேவர்';

  @override
  String get inAppScreensaver => 'இன்-ஆப் ஸ்கிரீன்சேவர்';

  @override
  String get enableBuiltInScreensaver =>
      'உள்ளமைக்கப்பட்ட ஸ்கிரீன்சேவரை இயக்கவும்';

  @override
  String get mode => 'பயன்முறை';

  @override
  String get libraryArt => 'நூலக கலை';

  @override
  String get logo => 'சின்னம்';

  @override
  String get clock => 'கடிகாரம்';

  @override
  String get timeout => 'நேரம் முடிந்தது';

  @override
  String minutesShort(int minutes) {
    return '$minutes நிமி';
  }

  @override
  String get dimmingLevel => 'மங்கலான நிலை';

  @override
  String get screensaverDuringAudio =>
      'இசை மற்றும் ஒலிப்புத்தகங்களின்போது காட்டவும்';

  @override
  String get screensaverDuringAudioDescription =>
      'ஒலி இயங்கும்போது ஸ்கிரீன்சேவர் தொடங்க அனுமதிக்கவும்; இதனால் அட்டைப்படம் மணிக்கணக்கில் திரையில் தேங்காது.';

  @override
  String get sleepAfterIdle => 'தொலைக்காட்சி உறங்கும் நேரம்';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'எந்தப் பொத்தானையும் அழுத்தாமல் இவ்வளவு நேரம் கடந்தால், உங்கள் தொலைக்காட்சியின் ஸ்கிரீன்சேவரும் ஸ்லீப் டைமரும் செயல்படத் தொடங்கும் வகையில் Moonfin மூடப்படும். இடைநிறுத்தியவை முதலில் நிறுத்தப்படும்; எனவே தொடரும் இடம் பாதுகாக்கப்படும்.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'இவ்வளவு நேரம் எந்தப் பொத்தானையும் அழுத்தாமல் இருந்தால், திரை உங்கள் Apple TV-யின் சொந்த ஸ்கிரீன்சேவர் மற்றும் உறக்க அமைப்புக்கு மாற்றப்படும். Moonfin திறந்தே இருக்கும்; எனவே நீங்கள் விட்ட இடத்திலிருந்தே மீண்டும் தொடரலாம்.';

  @override
  String get maxAgeRating => 'அதிகபட்ச வயது மதிப்பீடு';

  @override
  String get any => 'ஏதேனும்';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'வயது மதிப்பீடு தேவை';

  @override
  String get onlyShowRatedContent =>
      'மதிப்பிடப்பட்ட உள்ளடக்கத்தை மட்டும் காட்டு';

  @override
  String get displayClockDuringScreensaver =>
      'ஸ்கிரீன்சேவரின் போது காட்சி கடிகாரம்';

  @override
  String get clockModeStatic => 'நிலையானது';

  @override
  String get clockModeBouncing => 'துள்ளுவது';

  @override
  String get screensaverGeneralSettings => 'பொது அமைப்புகள்';

  @override
  String get screensaverVisualComponents => 'காட்சிக் கூறுகள்';

  @override
  String get screensaverLibraryContent => 'நூலக உள்ளடக்கம்';

  @override
  String get screensaverBackdrop => 'பின்னணி';

  @override
  String get screensaverBackdropBlack => 'கருப்பு';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'அமைதி';

  @override
  String get screensaverBackdropNeonPulse => 'நியான் பல்ஸ்';

  @override
  String get screensaverBackdropAurora => 'அரோரா';

  @override
  String get screensaverAdditionalComponent => 'கூடுதல் கூறு';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin லோகோ';

  @override
  String get screensaverComponentRunner => 'ஓடுபவர்';

  @override
  String get screensaverComponentMovement => 'கூறு நகர்வு';

  @override
  String get screensaverComponentPosition => 'கூறு இடம்';

  @override
  String get screensaverComponentSize => 'கூறு அளவு';

  @override
  String get screensaverSourceLibrariesDefault => 'அனைத்தும் (இயல்புநிலை)';

  @override
  String get rottenTomatoesCritics => 'அழுகிய தக்காளி (விமர்சகர்கள்)';

  @override
  String get rottenTomatoesAudience => 'அழுகிய தக்காளி (பார்வையாளர்கள்)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'மெட்டாக்ரிடிக்';

  @override
  String get metacriticUser => 'மெட்டாக்ரிடிக் (பயனர்)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'கடிதப்பெட்டி';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'அனிலிஸ்ட்';

  @override
  String get communityRating => 'சமூக மதிப்பீடு';

  @override
  String get ratings => 'மதிப்பீடுகள்';

  @override
  String get additionalRatings => 'கூடுதல் மதிப்பீடுகள்';

  @override
  String get mdblistWatchingNow => 'MDBList-இல் பார்க்கப்படுபவை';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count பேர் பார்க்கின்றனர்';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'இப்போது $users பேர் பார்க்கின்றனர் · $movies திரைப்படங்கள் · $shows தொடர்கள்';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'இன்று $users பேர் பார்த்தனர் · $movies திரைப்படங்கள் · $shows தொடர்கள்';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList மற்றும் TMDB மதிப்பீடுகளைக் காட்டு';

  @override
  String get ratingLabels => 'மதிப்பீடு லேபிள்கள்';

  @override
  String get showLabelsNextToIcons =>
      'ரேட்டிங் ஐகான்களுக்கு அடுத்துள்ள லேபிள்களைக் காட்டு';

  @override
  String get ratingBadges => 'ரேட்டிங் பேட்ஜ்கள்';

  @override
  String get showDecorativeBadges =>
      'மதிப்பீடுகளுக்குப் பின்னால் அலங்கார பேட்ஜ்களைக் காட்டு';

  @override
  String get episodeRatings => 'அத்தியாய மதிப்பீடுகள்';

  @override
  String get showRatingsOnEpisodes =>
      'தனிப்பட்ட அத்தியாயங்களில் மதிப்பீடுகளைக் காட்டு';

  @override
  String get ratingSources => 'மதிப்பீட்டு ஆதாரங்கள்';

  @override
  String get ratingSourcesDescription =>
      'ஆப்ஸ் முழுவதும் காட்டப்படும் மதிப்பீட்டு ஆதாரங்களை இயக்கி மறுவரிசைப்படுத்தவும்';

  @override
  String get pluginDetected => 'செருகுநிரல் கண்டறியப்பட்டது';

  @override
  String get pluginNotDetected => 'செருகுநிரல் கண்டறியப்படவில்லை';

  @override
  String get pluginNotDetectedDescription =>
      'சர்வர் செருகுநிரல் தற்போது கண்டறியப்படவில்லை. உள்ளூர் அமைப்புகள் இன்னும் சேமித்த மதிப்புகள் அல்லது உள்ளமைக்கப்பட்ட இயல்புநிலைகளைப் பயன்படுத்துகின்றன.';

  @override
  String get moonbaseAddress => 'Moonbase முகவரி';

  @override
  String get pluginConnected => 'இணைக்கப்பட்டது';

  @override
  String pluginConnectedVersion(String version) {
    return 'இணைக்கப்பட்டது, பதிப்பு $version';
  }

  @override
  String get pluginSyncOn => 'ஒத்திசைவு இயக்கத்தில்';

  @override
  String get pluginSyncOff => 'ஒத்திசைவு முடக்கத்தில்';

  @override
  String get syncProfileDescription =>
      'மற்றொரு சுயவிவரத்தைத் தேர்ந்தெடுக்கும் வரை, இந்தச் சாதனம் நீங்கள் தேர்ந்தெடுத்த சுயவிவரத்துடன் ஒத்திசைக்கும்.';

  @override
  String get profileAppliesEverywhere => 'எல்லா இடங்களிலும் பொருந்தும்';

  @override
  String get profileOverridesGlobal => 'பொது அமைப்பை மாற்றியமைக்கும்';

  @override
  String get profileThisDevice => 'இந்தச் சாதனம்';

  @override
  String get profileLoad => 'ஏற்று';

  @override
  String get profileLoadSubtitle => 'சேவையகத்திலிருந்து இந்தச் சாதனத்திற்கு';

  @override
  String get profileSaveSubtitle => 'இந்தச் சாதனத்திலிருந்து சேவையகத்திற்கு';

  @override
  String resetNamedProfile(String profile) {
    return '$profile சுயவிவரத்தை மீட்டமைக்கவும்';
  }

  @override
  String get recentRequests => 'சமீபத்திய கோரிக்கைகள்';

  @override
  String get recentlyAdded => 'சமீபத்தில் சேர்க்கப்பட்டது';

  @override
  String get trending => 'டிரெண்டிங்';

  @override
  String get popularMovies => 'பிரபலமான திரைப்படங்கள்';

  @override
  String get movieGenres => 'திரைப்பட வகைகள்';

  @override
  String get upcomingMovies => 'வரவிருக்கும் திரைப்படங்கள்';

  @override
  String get studios => 'ஸ்டுடியோக்கள்';

  @override
  String get popularSeries => 'பிரபலமான தொடர்';

  @override
  String get seriesGenres => 'தொடர் வகைகள்';

  @override
  String get upcomingSeries => 'வரவிருக்கும் தொடர்';

  @override
  String get networks => 'நெட்வொர்க்குகள்';

  @override
  String get tags => 'குறிச்சொற்கள்';

  @override
  String get genresAndTags => 'வகைகள் மற்றும் குறிச்சொற்கள்';

  @override
  String get seerrDiscoveryRows => 'Seerr கண்டுபிடிப்பு வரிசைகள்';

  @override
  String get seerrDiscoverSliders => 'Seerr கண்டறி ஸ்லைடர்கள்';

  @override
  String get yourWatchlist => 'உங்கள் பார்க்கும் பட்டியல்';

  @override
  String get resetRowsToDefaults => 'வரிசைகளை இயல்புநிலைக்கு மீட்டமைக்கவும்';

  @override
  String get enableSeerr => 'Seerr ஐ இயக்கு';

  @override
  String get showSeerrInNavigation =>
      'வழிசெலுத்தலில் Seerrஐக் காட்டு (சர்வர் செருகுநிரல் தேவை)';

  @override
  String get seerrUnavailable =>
      'சர்வர் சொருகி Seerr ஆதரவு முடக்கப்பட்டுள்ளதால் கிடைக்கவில்லை.';

  @override
  String get nsfwFilter => 'NSFW வடிகட்டி';

  @override
  String get hideAdultContent =>
      'முடிவுகளில் வயது வந்தோருக்கான உள்ளடக்கத்தை மறை';

  @override
  String get showMissingCollectionItems =>
      'தொகுப்பில் விடுபட்ட உருப்படிகளைக் காட்டு';

  @override
  String get showMissingCollectionItemsDesc =>
      'தொகுப்புப் பக்கங்களில் விடுபட்ட உருப்படிகளைச் சேர்';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr கிடைக்கும் நிலைக் குறியீடுகளைக் காட்டு';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'செயலி முழுவதும் சுவரொட்டிகள் மற்றும் பருவங்களில் Seerr நிலையைக் காட்டும்';

  @override
  String get seerrBadgeStyle => 'பேட்ஜ் பாணி';

  @override
  String get seerrBadgeStyleDescription =>
      'பேட்ஜ், Seerr புள்ளியை மூலையில் காட்டும். பேனர், நிலையைச் சுவரொட்டியின் மேற்பகுதி முழுவதும் காட்டும்.';

  @override
  String get seerrBadgeStyleBadge => 'பேட்ஜ்';

  @override
  String get seerrNotificationsSection => 'அறிவிப்புகள்';

  @override
  String get seerrNotifyNewRequestsTitle => 'புதிய கோரிக்கை அறிவிப்புகள்';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'யாராவது கோரிக்கை சமர்ப்பிக்கும்போது எனக்கு அறிவிக்கவும்';

  @override
  String get seerrNotifyLibraryAddedTitle => 'கோரிக்கை புதுப்பிப்புகள்';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'அங்கீகரிக்கப்பட்டது, நிராகரிக்கப்பட்டது மற்றும் உங்கள் நூலகத்தில் சேர்க்கப்பட்டது';

  @override
  String get seerrNotifyIssuesTitle => 'சிக்கல் புதுப்பிப்புகள்';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'புதிய சிக்கல்கள், பதில்கள் மற்றும் தீர்வுகள்';

  @override
  String get seerrNotifyNewMediaTitle => 'புதிய மீடியா சேர்க்கப்பட்டது';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'சேவையக நூலகத்தில் புதிதாகச் சேர்க்கப்படும் அனைத்தும்';

  @override
  String get seerrTestNotification => 'சோதனை அறிவிப்பை அனுப்பவும்';

  @override
  String get seerrTestNotificationDesc =>
      'செயலிக்குள்ளும் பின்னணியிலும் புஷ் அறிவிப்புகள் வந்து சேர்வதைச் சரிபார்க்கவும்';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString சாதனங்களுக்கு',
      one: '1 சாதனத்திற்கு',
    );
    return '$_temp0 அனுப்பப்பட்டது.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'செயலிக்குள் அறிவிப்பு அனுப்பப்பட்டது. சேவையக புஷ் அறிவிப்பு இயக்கப்படவில்லை.';

  @override
  String get seerrTestNotificationFailed =>
      'சோதனை அறிவிப்பை அனுப்ப முடியவில்லை';

  @override
  String get seerrPushServerStatus => 'சேவையக புஷ்';

  @override
  String get seerrPushDeviceStatus => 'சாதன புஷ்';

  @override
  String get seerrPushDeviceRegistered => 'பதிவு செய்யப்பட்டது';

  @override
  String get seerrPushDeviceNotRegistered => 'பதிவு செய்யப்படவில்லை';

  @override
  String get notificationsTitle => 'அறிவிப்புகள்';

  @override
  String get notificationsSettingsSubtitle =>
      'உங்கள் சேவையக அறிவிப்புகள், அமைதி நேரம் மற்றும் வரலாறு';

  @override
  String get notificationsSeerrLink =>
      'எந்தக் கோரிக்கை, சிக்கல் மற்றும் நூலக அறிவிப்புகளைப் பெற வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்';

  @override
  String get notificationsLibrarySection => 'நூலகம்';

  @override
  String get notificationsNewEpisodes => 'புதிய அத்தியாயங்கள்';

  @override
  String get notificationsNewEpisodesDescription =>
      'திரைப்படங்களுக்கு எப்போதும் அறிவிப்பு வரும். பிடித்தவையில் சேர்த்த அல்லது பார்க்கத் தொடங்கிய தொடர்களே நீங்கள் பார்க்கும் தொடர்களாகக் கருதப்படும்.';

  @override
  String get notificationsNewEpisodesAll => 'அனைத்துத் தொடர்கள்';

  @override
  String get notificationsNewEpisodesWatching =>
      'நான் பார்க்கும் தொடர்கள் மட்டும்';

  @override
  String get notificationsRecordings => 'பதிவுகள்';

  @override
  String get notificationsRecordingsSubtitle =>
      'நீங்கள் திட்டமிட்ட பதிவு முடிவடையும்போது அல்லது தோல்வியடையும்போது';

  @override
  String get notificationsOtherSection => 'மற்றவை';

  @override
  String get quietHours => 'அமைதி நேரம்';

  @override
  String get quietHoursSubtitle =>
      'தொலைபேசி அறிவிப்புகளை நிறுத்தி வைத்து, அமைதி நேரம் முடிந்ததும் ஒரே சுருக்கமாக அனுப்பும்';

  @override
  String get quietHoursStart => 'தொடக்கம்';

  @override
  String get quietHoursEnd => 'முடிவு';

  @override
  String get notificationHistory => 'அறிவிப்பு வரலாறு';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString படிக்காதவை',
      one: '1 படிக்காதது',
      zero: 'படிக்காதவை இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'இன்னும் அறிவிப்புகள் இல்லை';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString சாதனங்களுக்கு',
      one: '1 சாதனத்திற்கு',
    );
    return '$_temp0 அனுப்பப்பட்டது.';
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
      other: '$countString சாதனங்கள் இனி பதிவில் இல்லாததால் நீக்கப்பட்டன.',
      one: '1 சாதனம் இனி பதிவில் இல்லாததால் நீக்கப்பட்டது.',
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
      other: '$countString சாதனங்களைத் தொடர்புகொள்ள முடியவில்லை.',
      one: '1 சாதனத்தைத் தொடர்புகொள்ள முடியவில்லை.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'செயலிக்குள் அறிவிப்பு அனுப்பப்பட்டது. புஷ் அறிவிப்புகளுக்கு எந்தச் சாதனமும் பதிவு செய்யப்படவில்லை.';

  @override
  String get notificationChannelGeneral => 'பொது';

  @override
  String get notificationChannelRequests => 'புதிய கோரிக்கைகள்';

  @override
  String get notificationChannelRequestUpdates => 'கோரிக்கைப் புதுப்பிப்புகள்';

  @override
  String get notificationChannelIssues => 'சிக்கல்கள்';

  @override
  String get notificationChannelNewMedia => 'புதிய உள்ளடக்கம்';

  @override
  String get notificationChannelReminders => 'நினைவூட்டல்கள்';

  @override
  String get notificationChannelMessages => 'சேவையகச் செய்திகள்';

  @override
  String get notificationChannelWatchParty => 'ஒன்றாகப் பார்க்கும் அமர்வுகள்';

  @override
  String get notificationChannelRecordings => 'பதிவுகள்';

  @override
  String loggedInAs(String username) {
    return 'உள்நுழைந்துள்ளவர்: $username';
  }

  @override
  String get discoverRows => 'Seerr கண்டுபிடிப்புப் பக்கம்';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr முகப்புப் பக்கத்தில் காண வேண்டிய வரிசைகளை இயக்கவும். வரிசையை மாற்ற இழுக்கவும். தனிப்பயன் வரிசை Moonbase உடன் ஒத்திசைக்கப்படும்.';

  @override
  String get discoverRowsDescription =>
      'Seerr முகப்புப் பக்கத்தில் காண வேண்டிய வரிசைகளை இயக்கவும். வரிசையை மாற்ற இழுக்கவும். தனிப்பயன் வரிசை Moonbase உடன் ஒத்திசைக்கப்படும்.';

  @override
  String get enabled => 'இயக்கப்பட்டது';

  @override
  String get hidden => 'மறைக்கப்பட்டது';

  @override
  String get aboutTitle => 'பற்றி';

  @override
  String versionValue(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get openSourceLicenses => 'திறந்த மூல உரிமங்கள்';

  @override
  String get sourceCode => 'மூல குறியீடு';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'இப்போது புதுப்பிப்புகளைச் சரிபார்க்கவும்';

  @override
  String get checksLatestDesktopRelease =>
      'இந்த தளத்திற்கான சமீபத்திய டெஸ்க்டாப் வெளியீட்டை சரிபார்க்கிறது';

  @override
  String get youAreUpToDate => 'நீங்கள் புதுப்பித்த நிலையில் உள்ளீர்கள்.';

  @override
  String get couldNotCheckForUpdates =>
      'இப்போது புதுப்பிப்புகளைச் சரிபார்க்க முடியவில்லை.';

  @override
  String get noCompatibleUpdate =>
      'இந்த இயங்குதளத்திற்கு இணக்கமான புதுப்பிப்பு தொகுப்பு எதுவும் இல்லை.';

  @override
  String get updateChecksNotSupported =>
      'இந்த பிளாட்ஃபார்மில் புதுப்பிப்பு சரிபார்ப்புகள் ஆதரிக்கப்படவில்லை.';

  @override
  String get updateNotificationsDisabled =>
      'புதுப்பிப்பு அறிவிப்புகள் முடக்கப்பட்டுள்ளன.';

  @override
  String get pleaseWaitBeforeChecking =>
      'மீண்டும் சரிபார்க்கும் முன் காத்திருக்கவும்.';

  @override
  String get latestUpdateAlreadyShown =>
      'சமீபத்திய புதுப்பிப்பு ஏற்கனவே காட்டப்பட்டது.';

  @override
  String get updateAvailable => 'புதுப்பிப்பு கிடைக்கிறது.';

  @override
  String updateAvailableVersion(String version) {
    return 'புதுப்பிப்பு கிடைக்கிறது: v$version';
  }

  @override
  String get updateNotifications => 'அறிவிப்புகளைப் புதுப்பிக்கவும்';

  @override
  String get showWhenUpdatesAvailable =>
      'புதுப்பிப்புகள் எப்போது கிடைக்கும் என்பதைக் காட்டு';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version கிடைக்கிறது';
  }

  @override
  String get readReleaseNotes => 'வெளியீட்டு குறிப்புகளைப் படிக்கவும்';

  @override
  String get downloadingUpdate => 'புதுப்பிப்பைப் பதிவிறக்குகிறது...';

  @override
  String get updateDownloadFailed =>
      'புதுப்பித்தல் பதிவிறக்கம் தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get openReleasesPage => 'வெளியீடுகள் பக்கத்தைத் திறக்கவும்';

  @override
  String get navigation => 'வழிசெலுத்தல்';

  @override
  String get watchedIndicatorsBackdrops =>
      'குறிகாட்டிகள், பின்புலங்களைப் பார்த்தேன்';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'கவனம் செலுத்தும் வண்ணம், பார்த்த குறிகாட்டிகள், பின்புலங்கள்';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar பாணி, கருவிப்பட்டி பொத்தான்கள், தோற்றம்';

  @override
  String get featuredContentAppearance => 'சிறப்பு உள்ளடக்கம், தோற்றம்';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'படக் கேச் வரம்பு';

  @override
  String get clearImageCache => 'படக் கேசை அழி';

  @override
  String get imageCacheCleared => 'படக் கேச் அழிக்கப்பட்டது';

  @override
  String get clear => 'அழி';

  @override
  String get browse => 'உலாவவும்';

  @override
  String get noResults => 'முடிவுகள் இல்லை';

  @override
  String get seerrAvailableStatus => 'கிடைக்கும்';

  @override
  String get seerrRequestedStatus => 'கோரப்பட்டது';

  @override
  String get seerrDownloading => 'பதிவிறக்குகிறது';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'பதிவிறக்குகிறது · $done / $total';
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
    return 'பதிவிறக்குகிறது · $percent%';
  }

  @override
  String get seerrImportingStatus => 'இறக்குமதி செய்கிறது';

  @override
  String get seerrWaitingForImport =>
      'பதிவிறக்கப்பட்டது, இறக்குமதிக்காகக் காத்திருக்கிறது';

  @override
  String get seerrDownloadStalled => 'தேங்கியுள்ளது';

  @override
  String get seerrDownloadFailed => 'பதிவிறக்கம் தோல்வியடைந்தது';

  @override
  String get seerrImportBlocked => 'இறக்குமதி தடுக்கப்பட்டது';

  @override
  String get seerrNotFoundYet => 'இன்னும் கிடைக்கவில்லை';

  @override
  String get seerrSearchingIndexers => 'இன்டெக்ஸர்களைத் தேடுகிறது';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'இன்னும் கண்டறியப்படவில்லை · $when தேடப்பட்டது';
  }

  @override
  String get seerrNotAvailableYet => 'இன்னும் கிடைக்கவில்லை';

  @override
  String seerrAvailableOn(String date) {
    return '$date அன்று கிடைக்கும்';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'அடுத்த அத்தியாயம் $date';
  }

  @override
  String get seerrGetDifferentRelease => 'வேறு வெளியீட்டைப் பெறவும்';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service, பதிவிறக்கச் செயலியிலிருந்து $release-ஐ அகற்றி, மீண்டும் எடுக்கப்படாதவாறு தடுத்து, வேறு வெளியீட்டைத் தேடும்.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'அகற்றப்பட்டது. $service வேறு வெளியீட்டைத் தேடுகிறது.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'பதிவிறக்கத்தை அகற்ற முடியவில்லை';

  @override
  String itemsCount(int count) {
    return '$count உருப்படிகள்';
  }

  @override
  String get seerrSettings => 'Seerr அமைப்புகள்';

  @override
  String get requestMore => 'மேலும் கோரிக்கை';

  @override
  String get requestMore4k => '4K-இல் மேலும் கோரவும்';

  @override
  String get request => 'கோரிக்கை';

  @override
  String get request4k => '4K கோரிக்கை அனுப்பவும்';

  @override
  String get requested4k => '4K கோரப்பட்டது';

  @override
  String get cancelRequest => 'கோரிக்கையை ரத்துசெய்';

  @override
  String get cancelRequest4k => '4K கோரிக்கையை ரத்து செய்';

  @override
  String get playInMoonfin => 'Moonfin இல் விளையாடு';

  @override
  String get requestedByLabel => 'கோரியவர்';

  @override
  String requestedByName(String name) {
    return '$name கோரியுள்ளார்';
  }

  @override
  String get manageRequests => 'கோரிக்கைகளை நிர்வகிக்கவும்';

  @override
  String get watchlist => 'பார்க்கும் பட்டியல்';

  @override
  String get onWatchlist => 'பார்க்கும் பட்டியலில் உள்ளது';

  @override
  String get approve => 'ஒப்புதல்';

  @override
  String get declineAction => 'நிராகரி';

  @override
  String get similar => 'ஒத்த';

  @override
  String get recommendations => 'பரிந்துரைகள்';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" க்கான கோரிக்கையை ரத்துசெய்யவா?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" க்கான $count கோரிக்கைகளை ரத்துசெய்யவா?';
  }

  @override
  String get keep => 'வைத்துக்கொள்';

  @override
  String get removeRequest => 'கோரிக்கையை நீக்கு';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\" தொடர்பான உங்கள் தோல்வியடைந்த கோரிக்கை நீக்கப்படும். பின்னர் மீண்டும் கோரிக்கை அனுப்பலாம்.';
  }

  @override
  String get removeFailedRequestRefused =>
      'கோரிக்கை நீக்கப்படவில்லை. அது மீண்டும் முயற்சிக்கப்பட்டது அல்லது அதன் ஒரு பகுதி வந்துவிட்டது.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name அனுப்பிய \"$title\" தொடர்பான தோல்வியடைந்த கோரிக்கை நீக்கப்படும். அவர்கள் பின்னர் மீண்டும் கோரிக்கை அனுப்பலாம்.';
  }

  @override
  String get removeFailedRequestError =>
      'கோரிக்கையை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get itemNotFoundInLibrary =>
      'உங்கள் Moonfin நூலகத்தில் உருப்படி இல்லை';

  @override
  String get errorSearchingLibrary => 'நூலகத்தைத் தேடுவதில் பிழை';

  @override
  String budgetAmount(String amount) {
    return 'பட்ஜெட்: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'வருவாய்: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type கோரவும்';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type கோரிக்கை';
  }

  @override
  String get submitRequest => 'கோரிக்கையை சமர்ப்பிக்கவும்';

  @override
  String get allSeasons => 'அனைத்து பருவங்களும்';

  @override
  String get seerrSeriesContinuing =>
      'தொடர் நடைபெறுகிறது · வருங்காலப் பருவங்களுக்குக் கோரிக்கை அனுப்பலாம்';

  @override
  String get seerrSeriesMatchDescription =>
      'இந்தத் தொடரைத் தானாகப் பொருத்த முடியவில்லை. கீழே சரியானதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get seerrSeriesNoMatch =>
      'இந்தத் தொடருக்குப் பொருத்தம் கிடைக்கவில்லை; எனவே கோரிக்கை அனுப்ப முடியாது.';

  @override
  String get seerrSeriesMatchFailed =>
      'இந்தத் தொடருக்கான பொருத்தத்தை Sonarr-ஆல் கண்டறிய முடியவில்லை, அல்லது அதைத் தொடர்புகொள்ள முடியவில்லை. மீண்டும் முயலவும், அல்லது Seerr-இல் தொடரைச் சரிபார்க்கவும்.';

  @override
  String get advancedOptions => 'மேம்பட்ட விருப்பங்கள்';

  @override
  String get noServiceServersConfigured =>
      'சேவை சேவையகங்கள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get server => 'சேவையகம்';

  @override
  String get qualityProfile => 'தரமான சுயவிவரம்';

  @override
  String get rootFolder => 'ரூட் கோப்புறை';

  @override
  String get showMore => 'மேலும் காட்டு';

  @override
  String get appearances => 'தோற்றங்கள்';

  @override
  String get crewSection => 'குழுவினர்';

  @override
  String get noRequests => 'கோரிக்கைகள் இல்லை';

  @override
  String get pendingStatus => 'நிலுவையில் உள்ளது';

  @override
  String get declinedStatus => 'நிராகரிக்கப்பட்டது';

  @override
  String get partiallyAvailable => 'ஓரளவு கிடைக்கும்';

  @override
  String get downloadingStatus => 'பதிவிறக்குகிறது';

  @override
  String get approvedStatus => 'அங்கீகரிக்கப்பட்டது';

  @override
  String get notRequestedStatus => 'கோரப்படவில்லை';

  @override
  String get blocklistedStatus => 'தடைப்பட்டியலில்';

  @override
  String get deletedStatus => 'நீக்கப்பட்டது';

  @override
  String get failedStatus => 'தோல்வி';

  @override
  String get processingStatus => 'செயலாக்கத்தில்';

  @override
  String modifiedByName(String name) {
    return '$name மாற்றியுள்ளார்';
  }

  @override
  String get completedStatus => 'முடிந்தது';

  @override
  String get requestErrorDuplicate => 'இந்தத் தலைப்பு ஏற்கனவே கோரப்பட்டுள்ளது';

  @override
  String get requestErrorQuota => 'கோரிக்கை வரம்பை எட்டிவிட்டது';

  @override
  String get requestErrorBlocklisted =>
      'இந்தத் தலைப்பு தடுப்புப்பட்டியலில் உள்ளது';

  @override
  String get requestErrorNoSeasons => 'கோர எந்த சீசனும் மீதமில்லை';

  @override
  String get requestErrorPermission =>
      'இந்தக் கோரிக்கையை வைக்க உங்களுக்கு அனுமதி இல்லை';

  @override
  String get seerrRequestsTitle => 'கோரிக்கைகள்';

  @override
  String get seerrIssuesTitle => 'சிக்கல்கள்';

  @override
  String get sortNewest => 'புதியவை முதலில்';

  @override
  String get sortLastModified => 'கடைசியாக மாற்றியவை';

  @override
  String get noIssues => 'சிக்கல்கள் எதுவும் இல்லை';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit திரைப்படக் கோரிக்கைகளில் $remaining மீதம்';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit சீசன் கோரிக்கைகளில் $remaining மீதம்';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name இன் ஒரு பகுதி';
  }

  @override
  String get viewCollection => 'தொகுப்பைப் பார்';

  @override
  String get requestCollection => 'தொகுப்பைக் கோரவும்';

  @override
  String requestMoviesCount(int count) {
    return '$count திரைப்படங்களைக் கோரவும்';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total இல் $current கோரப்படுகிறது...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count திரைப்படங்கள் கோரப்பட்டன';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total திரைப்படங்களில் $ok கோரப்பட்டன';
  }

  @override
  String get reportIssue => 'சிக்கலைப் புகாரளி';

  @override
  String get issueTypeVideo => 'வீடியோ';

  @override
  String get issueTypeAudio => 'ஆடியோ';

  @override
  String get issueTypeMetadata => 'விவரங்கள் அல்லது படங்கள்';

  @override
  String get issueTypeVersion => 'தவறான பதிப்பு அல்லது வெளியீடு';

  @override
  String get issueDetailsOptional => 'விவரங்கள் (விருப்பத்திற்குரியது)';

  @override
  String get issueDetailsRequiredHint =>
      '‘மற்றவை’ பிரிவின் கீழ் தெரிவிக்கச் சிக்கலை விவரிக்கவும்.';

  @override
  String issueDetailsTooLong(int max) {
    return '$max எழுத்துகள் அல்லது அதற்கும் குறைவாகப் பயன்படுத்தவும்.';
  }

  @override
  String get issueReportPrivate =>
      'உங்கள் அறிக்கையை நீங்களும் நிர்வாகிகளும் மட்டுமே பார்க்க முடியும்.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo-இல் உங்கள் அறிக்கையை நீங்களும் நிர்வாகிகளும் மட்டுமே பார்க்க முடியும். நிர்வாகிகள் பயன்படுத்தும் சிக்கல் கண்காணிப்புக் கருவிக்கும் இது உங்கள் பெயருடன் அனுப்பப்படும்.';

  @override
  String get issueReported => 'சிக்கல் தெரிவிக்கப்பட்டது';

  @override
  String get issueStatusDismissed => 'தள்ளுபடி செய்யப்பட்டது';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count புகார்கள்',
      one: '1 புகார்',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name மற்றும் மேலும் $count பேர் தெரிவித்தது';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'உங்கள் சேவையக நிர்வாகிகள் பயன்படுத்தும் சிக்கல் கண்காணிப்புக் கருவிக்கும் கருத்துகள் அனுப்பப்படும்.';

  @override
  String get withdrawIssueAction => 'சிக்கலைத் திரும்பப் பெறு';

  @override
  String get withdrawIssueConfirm =>
      'இந்தச் சிக்கலைத் திரும்பப் பெறவா? உங்கள் புகாரும் கருத்துகளும் நீக்கப்படும்.';

  @override
  String get deleteSiloIssueConfirm =>
      'இந்தச் சிக்கலை நீக்கவா? அதன் புகார்களும் காலவரிசையும் நீக்கப்படும். சிக்கல் கண்காணிப்பியில் உள்ள எந்த நகலும் அப்படியே இருக்கும்.';

  @override
  String get issueReportDisabled =>
      'இந்தச் சேவையகத்தில் சிக்கல் அறிக்கைகள் முடக்கப்பட்டுள்ளன.';

  @override
  String get issueReportUnavailable =>
      'இந்த உள்ளடக்கம் இனி உங்களுக்குக் கிடைக்காது.';

  @override
  String get issueReportQuota =>
      'தீர்க்கப்படாத சிக்கல்கள் அதிகமாக உள்ளன. அவற்றில் சில தீர்க்கப்பட்ட பிறகு மேலும் தெரிவிக்கலாம்.';

  @override
  String get issueReportLater =>
      'இப்போது மேலும் சிக்கல்களைத் தெரிவிக்க முடியாது. சிறிது நேரம் கழித்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get issueReportFailed =>
      'இந்தச் சிக்கலைத் தெரிவிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get issueActionFailed =>
      'இந்தச் சிக்கலைப் புதுப்பிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get whatsWrong => 'என்ன பிரச்சினை?';

  @override
  String get allEpisodes => 'எல்லா அத்தியாயங்களும்';

  @override
  String get episode => 'அத்தியாயம்';

  @override
  String get openStatus => 'திறந்துள்ளது';

  @override
  String get resolvedStatus => 'தீர்க்கப்பட்டது';

  @override
  String get resolveAction => 'தீர்';

  @override
  String get reopenAction => 'மீண்டும் திற';

  @override
  String reportedByName(String name) {
    return '$name புகாரளித்துள்ளார்';
  }

  @override
  String commentsCount(int count) {
    return '$count கருத்துகள்';
  }

  @override
  String get addComment => 'கருத்தைச் சேர்க்கவும்';

  @override
  String get deleteIssueConfirm => 'இந்தச் சிக்கலை நீக்கவா?';

  @override
  String get submitReport => 'புகாரைச் சமர்ப்பி';

  @override
  String get tmdbScore => 'TMDB மதிப்பெண்';

  @override
  String get releaseDateLabel => 'வெளியீட்டு தேதி';

  @override
  String get firstAirDateLabel => 'முதல் ஒளிபரப்பு தேதி';

  @override
  String get revenueLabel => 'வருவாய்';

  @override
  String get runtimeLabel => 'இயக்க நேரம்';

  @override
  String get budgetLabel => 'பட்ஜெட்';

  @override
  String get originalLanguageLabel => 'அசல் மொழி';

  @override
  String get seasonsLabel => 'சீசன்கள்';

  @override
  String get episodesLabel => 'அத்தியாயங்கள்';

  @override
  String get access => 'அணுகல்';

  @override
  String get add => 'சேர்';

  @override
  String get address => 'முகவரி';

  @override
  String get analytics => 'பகுப்பாய்வு';

  @override
  String get catalog => 'பட்டியல்';

  @override
  String get content => 'உள்ளடக்கம்';

  @override
  String get copy => 'நகலெடுக்கவும்';

  @override
  String get create => 'உருவாக்கு';

  @override
  String get disable => 'முடக்கு';

  @override
  String get done => 'முடிந்தது';

  @override
  String get edit => 'திருத்து';

  @override
  String get encoding => 'குறியாக்கம்';

  @override
  String get error => 'பிழை';

  @override
  String get forward => 'முன்னோக்கி';

  @override
  String get general => 'பொது';

  @override
  String get go => 'போ';

  @override
  String get install => 'நிறுவவும்';

  @override
  String get installed => 'நிறுவப்பட்டது';

  @override
  String get interval => 'இடைவெளி';

  @override
  String get name => 'பெயர்';

  @override
  String get networking => 'நெட்வொர்க்கிங்';

  @override
  String get next => 'அடுத்து';

  @override
  String get path => 'பாதை';

  @override
  String get paused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get permissions => 'அனுமதிகள்';

  @override
  String get processing => 'செயலாக்கம்';

  @override
  String get profile => 'சுயவிவரம்';

  @override
  String get provider => 'வழங்குபவர்';

  @override
  String get refresh => 'புதுப்பிக்கவும்';

  @override
  String get remote => 'ரிமோட்';

  @override
  String get rename => 'மறுபெயரிடவும்';

  @override
  String get revoke => 'திரும்பப் பெறு';

  @override
  String get role => 'பங்கு';

  @override
  String get root => 'வேர்';

  @override
  String get run => 'ஓடவும்';

  @override
  String get search => 'தேடு';

  @override
  String get select => 'தேர்ந்தெடு';

  @override
  String get send => 'அனுப்பு';

  @override
  String get sessions => 'அமர்வுகள்';

  @override
  String get set => 'அமைக்கவும்';

  @override
  String get status => 'நிலை';

  @override
  String get stop => 'நிறுத்து';

  @override
  String get streaming => 'ஸ்ட்ரீமிங்';

  @override
  String get time => 'நேரம்';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'நிறுவல் நீக்கவும்';

  @override
  String get up => 'மேலே';

  @override
  String get update => 'புதுப்பிக்கவும்';

  @override
  String get upload => 'பதிவேற்றவும்';

  @override
  String get unmute => 'ஒலியடக்கவும்';

  @override
  String get mute => 'ஒலியடக்கு';

  @override
  String get branding => 'பிராண்டிங்';

  @override
  String get adminDrawerDashboard => 'டாஷ்போர்டு';

  @override
  String get adminDrawerAnalytics => 'பகுப்பாய்வு';

  @override
  String get adminDrawerSettings => 'அமைப்புகள்';

  @override
  String get adminDrawerBranding => 'பிராண்டிங்';

  @override
  String get adminDrawerUsers => 'பயனர்கள்';

  @override
  String get adminDrawerLibraries => 'நூலகங்கள்';

  @override
  String get adminDrawerDisplay => 'காட்சி';

  @override
  String get adminDrawerMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminDrawerNfo => 'NFO அமைப்புகள்';

  @override
  String get adminDrawerTranscoding => 'டிரான்ஸ்கோடிங்';

  @override
  String get adminDrawerResume => 'தொடர்க';

  @override
  String get adminDrawerStreaming => 'ஸ்ட்ரீமிங்';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'சாதனங்கள்';

  @override
  String get adminDrawerActivity => 'செயல்பாடு';

  @override
  String get adminDrawerNetworking => 'நெட்வொர்க்கிங்';

  @override
  String get adminDrawerApiKeys => 'API விசைகள்';

  @override
  String get adminDrawerBackups => 'காப்புப்பிரதிகள்';

  @override
  String get adminDrawerLogs => 'பதிவுகள்';

  @override
  String get adminDrawerScheduledTasks => 'திட்டமிடப்பட்ட பணிகள்';

  @override
  String get adminDrawerPlugins => 'செருகுநிரல்கள்';

  @override
  String get adminDrawerRepositories => 'களஞ்சியங்கள்';

  @override
  String get adminDrawerLiveTv => 'நேரலை டிவி';

  @override
  String get adminExitTooltip => 'நிர்வாகி வெளியேறு';

  @override
  String get adminPremiereNoteLiveTv =>
      'நேரலைத் தொலைக்காட்சிக்கு Emby Premiere தேவை. அது இல்லாமல் சேவையகம் சேனல்களை இறக்குமதி செய்யாது, எதையும் பதிவு செய்யாது.';

  @override
  String get adminPremiereNoteBackups =>
      'சோதனைக் காலம் முடிந்ததும் Backup & Restore-க்கு Emby Premiere தேவை.';

  @override
  String get adminGeneralRunAtStartup => 'தொடக்கத்தில் சேவையகத்தை இயக்கவும்';

  @override
  String get adminGeneralLaunchWebApp =>
      'சேவையகம் தொடங்கும்போது உலாவியில் இணையச் செயலியைத் திறக்கவும்';

  @override
  String get adminGeneralBannerText => 'முகப்புத் திரை பேனர் உரை';

  @override
  String get adminGeneralBannerTextHelp =>
      'ஒவ்வொரு பயனரின் முகப்புத் திரையிலும் காட்டப்படும்';

  @override
  String get adminGeneralSectionMaintenance => 'பராமரிப்புப் பயன்முறை';

  @override
  String get adminGeneralMaintenanceMode =>
      'சேவையகத்தைப் பராமரிப்புப் பயன்முறையில் வைக்கவும்';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'பயனர்களுக்குப் பராமரிப்புச் செய்தி மட்டுமே தெரியும்.';

  @override
  String get adminGeneralMaintenanceMessage => 'பராமரிப்புச் செய்தி';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'ஒவ்வொரு பயனரின் மொழியிலும் பொதுவான செய்தி காட்டப்பட, இதைக் காலியாக விடவும்.';

  @override
  String get adminGeneralSectionUpdates => 'தானியங்கிப் புதுப்பிப்புகள்';

  @override
  String get adminGeneralAutoUpdate => 'சேவையகத்தைத் தானாகப் புதுப்பிக்கவும்';

  @override
  String get adminGeneralAutoRestart =>
      'புதுப்பிப்புகளைப் பயன்படுத்தத் தானாக மறுதொடக்கம் செய்யவும்';

  @override
  String get adminGeneralAutoRestartHelp =>
      'எந்தப் பயனரும் செயலில் இல்லாதபோது மட்டுமே சேவையகம் மறுதொடக்கம் செய்யப்படும்.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'சிஸ்டம் நிகழ்வுக்குப் பிறகு ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 நாள் இலவசச் சோதனைக்குப் பிறகு Emby Premiere தேவை';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby தனது Backup & Restore பிளகின் மூலம் காப்புப் பிரதி எடுக்கிறது.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore பிளகின் நிறுவப்படவில்லை. இந்தச் சேவையகத்தைக் காப்புப் பிரதி எடுக்க, பிளகின் பட்டியலிலிருந்து அதை நிறுவவும்.';

  @override
  String get adminEmbyBackupNow => 'இப்போது காப்புப் பிரதி எடுக்கவும்';

  @override
  String get adminEmbyFullBackup => 'முழுக் காப்புப் பிரதி';

  @override
  String get adminEmbyLightBackups => 'தரவுத்தளக் காப்புப் பிரதிகள்';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name காப்புப் பிரதியை மீட்டெடுக்கவா? இது இந்தச் சேவையகத்தின் நூலகங்கள், அமைப்புகள், பயனர்கள் மற்றும் கடவுச்சொற்களை மாற்றீடு செய்யும்; முடிந்ததும் சேவையகம் நிறுத்தப்படும். இதை நீங்களே மீண்டும் தொடங்க வேண்டியிருக்கலாம்.';
  }

  @override
  String get adminEmbyRestoreServerId => 'சேவையக ID-ஐ மீட்டெடுக்கவும்';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'ஒரே காப்புப் பிரதியை ஒன்றுக்கும் மேற்பட்ட சேவையகங்களில் மீட்டெடுக்கும்போது இதை முடக்கவும்.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'மீட்டெடுப்பு முடிந்தது, சேவையகம் நிறுத்தப்படுகிறது. அது தானாக மறுதொடக்கம் ஆகவில்லை என்றால் மீண்டும் தொடங்கவும்.';

  @override
  String get adminHiddenRemotely =>
      'தொலைவிலிருந்து இணையும்போது உள்நுழைவுத் திரைகளில் மறைக்கவும்';

  @override
  String get adminHiddenFromUnusedDevices =>
      'இதுவரை உள்நுழையாத சாதனங்களின் உள்நுழைவுத் திரைகளில் மறைக்கவும்';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'இந்தப் பயனர் ஒரே நேரத்தில் எத்தனை வீடியோக்களை இயக்கலாம் என்பதைக் கட்டுப்படுத்தும்.';

  @override
  String get adminUnlimited => 'வரம்பற்றது';

  @override
  String get adminAutoRemoteQuality => 'தானியங்கித் தொலைநிலைத் தரம் (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'பிளேயர் தானியங்கித் தரத்தில் இருக்கும்போது தொலைவிலிருந்து பயன்படுத்தப்படும். கண்டறியக் காலியாக விடவும்.';

  @override
  String get adminAllowCameraUpload => 'கேமராப் பதிவேற்றத்தை அனுமதி';

  @override
  String get adminAllowSubtitleDownloading => 'வசனப் பதிவிறக்கத்தை அனுமதி';

  @override
  String get adminAllowMediaConversion => 'ஊடக வடிவமாற்றத்தை அனுமதி';

  @override
  String get adminAllowSyncTranscoding =>
      'மாற்றுக்குறியாக்கம் தேவைப்படும் பதிவிறக்கங்களை அனுமதி';

  @override
  String get adminAllowSharingPersonalItems =>
      'பிற பயனர்களுடன் பிளேலிஸ்ட்களைப் பகிர்வதை அனுமதி';

  @override
  String get adminAllowPreferenceAccess =>
      'சொந்தக் கடவுச்சொல்லையும் சுயவிவரப் படத்தையும் மாற்றுவதை அனுமதி';

  @override
  String get adminTagMode => 'குறிச்சொல் முறை';

  @override
  String get adminEmbyConnect => 'Emby இணைக்கவும்';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect பயனர்பெயர் அல்லது மின்னஞ்சல்';

  @override
  String get adminEmbyConnectHelp =>
      'சேவையக முகவரி தெரியாமலேயே எந்த Emby செயலியிலிருந்தும் இந்தப் பயனர் உள்நுழைய அனுமதிக்கிறது.';

  @override
  String get adminEmbyConnectLink => 'இணைக்கவும்';

  @override
  String get adminEmbyConnectUnlink => 'இணைப்பை நீக்கு';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect உடன் இணைக்கப்பட்டது';

  @override
  String get adminEmbyConnectPending =>
      'அழைப்பு அனுப்பப்பட்டது. அவர்கள் ஏற்றதும் இணைப்பு உருவாகும்.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect இணைப்பு அகற்றப்பட்டது';

  @override
  String get adminEmbyConnectNotFound =>
      'அந்தப் பயனர்பெயர் அல்லது மின்னஞ்சலில் Emby Connect கணக்கு இல்லை.';

  @override
  String get adminLibImportPlaylists => 'பிளேலிஸ்ட் கோப்புகளை இறக்குமதி செய்';

  @override
  String get adminLibExcludeFromSearch => 'பொதுத் தேடலிலிருந்து விலக்கு';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'கட்டாய வசனங்களை மட்டும் பதிவிறக்கு';

  @override
  String get adminLibImportCollections =>
      'மெட்டாடேட்டா பதிவிறக்கிகளிலிருந்து தொகுப்புகளை இறக்குமதி செய்';

  @override
  String get adminLibThumbnailInterval => 'முன்னோட்டச் சிறுபட இடைவெளி';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'ஒவ்வொரு $count வினாடிகளுக்கும்';
  }

  @override
  String get adminLibThumbnailAtChapters => 'பகுதிக் குறியீடுகளில்';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'முன்னோட்டச் சிறுபடங்களை ஊடகக் கோப்புறைகளில் சேமி';

  @override
  String get adminLibrarySectionMarkers => 'அறிமுகக் குறியீடுகள்';

  @override
  String get adminLibIntroDetection => 'அறிமுகங்களைக் கண்டறி';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'நூலக ஸ்கேனின்போது அறிமுகங்களைக் கண்டறி';

  @override
  String get adminProviderEmbyGuide => 'Emby நிகழ்ச்சி வழிகாட்டித் தரவு';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'ஒரு சேனல் வரிசையைத் தேர்ந்தெடுக்கவும். எதுவும் பட்டியலிடப்படவில்லை எனில், அஞ்சல் குறியீட்டைச் சரிபார்க்கவும். சேனல் வரிசைகளுக்கு Emby Premiere தேவை.';

  @override
  String get adminLiveTvWakeServer => 'பதிவுகளுக்காகச் சேவையகத்தை எழுப்பு';

  @override
  String get adminDrawerLiveTvChannels => 'நேரலைத் தொலைக்காட்சிச் சேனல்கள்';

  @override
  String get adminPageDescLiveTvChannels =>
      'சேனல்களை இயக்கியும் முடக்கியும் அவற்றின் வரிசையை அமைக்கவும்';

  @override
  String get adminLiveTvChannelsEmpty =>
      'இன்னும் சேனல்கள் இல்லை. டியூனர் அமைக்கப்பட்டு சேவையகம் அதன் சேனல்களை இறக்குமதி செய்தவுடன் அவை இங்கே தோன்றும்.';

  @override
  String get adminTranscodingHwaAdvanced => 'மேம்பட்டது';

  @override
  String get adminTranscodingHwaHelp =>
      'மேம்பட்ட முறை வன்பொருள் கோடெக்குகளைத் தேர்ந்தெடுத்து வரிசைப்படுத்த அனுமதிக்கிறது.';

  @override
  String get adminTranscodingHwDecoders => 'விருப்பமான வன்பொருள் டிகோடர்கள்';

  @override
  String get adminTranscodingHwEncoders => 'விருப்பமான வன்பொருள் என்கோடர்கள்';

  @override
  String get adminTranscodingTempPathHelp =>
      'மாற்றுக்குறியாக்கி தன் செயல்பாட்டுக் கோப்புகளைச் சேமிக்கும் இடம். சேவையகத்தின் தரவுக் கோப்புறையைப் பயன்படுத்தக் காலியாக விடவும்.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU பயன்பாட்டைக் குறைக்க, போதிய அளவு பஃபர் செய்யப்பட்டதும் மாற்றுக்குறியாக்கத்தை மெதுவாக்கும்.';

  @override
  String get adminTranscodingDownmixHelp =>
      'ஒலி டவுன்மிக்ஸ் செய்யப்படும்போது ஒலியளவை உயர்த்தும். 1 என்றால் அசல் ஒலியளவு மாறாது.';

  @override
  String get adminTranscodingFontExtraction =>
      'இயக்கத்தின்போது எழுத்துருப் பிரித்தெடுப்பை அனுமதி';

  @override
  String get adminTranscodingMaxResolution =>
      'அதிகபட்ச மாற்றுக்குறியாக்கத் தெளிவுத்திறன்';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'செயலி எந்தத் தரத்தைக் கேட்டாலும், ஒவ்வொரு மாற்றுக்குறியாக்கத்திற்கும் இது வரம்பாகும்.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'மென்பொருள் மாற்றுக்குறியாக்கங்களில் டோன் மேப்பிங்';

  @override
  String get adminTranscodingToneMapHardware =>
      'வன்பொருள் மாற்றுக்குறியாக்கங்களில் டோன் மேப்பிங்';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR காணொளி மாற்றுக்குறியாக்கம் செய்யப்படும்போது மந்தமாகவும் நிறம் வெளிறியதாகவும் தெரிவதைத் தடுக்கும்.';

  @override
  String get adminNetworkingLocalAddress => 'உள்ளூர் IP முகவரி';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'செயலிகளுக்குச் சேவையகம் வழங்கும் உள்ளூர் முகவரி. தானாகக் கண்டறியக் காலியாக விடவும்.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS-ஐ ரிவர்ஸ் ப்ராக்ஸி கையாளுகிறது';

  @override
  String get adminNetworkingExternalDomain => 'வெளிப்புற டொமைன்';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'நெறிமுறை அல்லது போர்ட் இல்லாமல், தொலைநிலை இணைப்புகளுக்கான டொமைன் அல்லது டைனமிக் DNS பெயர். தனிப்பயன் சான்றிதழுக்கு இது தேவை.';

  @override
  String get adminNetworkingUpnp => 'தானியங்கிப் போர்ட் மேப்பிங்கை இயக்கு';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP மூலம் பொதுப் போர்ட்டை உள்ளூர் போர்ட்டுடன் இணைக்க முயற்சிக்கிறது. சில ரவுட்டர்கள் இதை ஆதரிக்காது.';

  @override
  String get adminNetworkingProxyHeaders =>
      'கிளையன்ட் முகவரிகளுக்கு ப்ராக்ஸி தலைப்புகளைப் படி';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'ஒவ்வொரு கிளையன்ட்டின் முகவரியையும் கண்டறிய X-Forwarded-For போன்ற தலைப்புகளைப் பயன்படுத்துகிறது. ரிவர்ஸ் ப்ராக்ஸிக்குப் பின்னால் மட்டுமே இதை இயக்கவும்.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'தொலைநிலை முகவரிகள் இருக்கும்போது மட்டுமே';

  @override
  String get adminNetworkingIpv4Only =>
      'வெளிச்செல்லும் கோரிக்கைகளுக்கு IPv4-ஐப் பயன்படுத்து';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'மெட்டாடேட்டா வழங்குநர்கள் மற்றும் பிற சேவைகளை IPv6 வழியாக அணுக முடியாதபோது உதவும்.';

  @override
  String get adminOnePerLine => 'வரிக்கு ஒன்று';

  @override
  String get adminStreamingStreamLimit =>
      'அதிகபட்ச ஒரே நேரக் காணொளி ஸ்ட்ரீம்கள்';

  @override
  String get adminStreamingStreamLimitHelp =>
      'சேவையகம் முழுவதும் ஒரே நேரத்தில் எத்தனை காணொளிகள் இயங்கலாம். 0 என்றால் வரம்பு இல்லை.';

  @override
  String get adminSyncJobsConversions => 'வடிவமாற்றப் பணிகள்';

  @override
  String get adminSyncJobsDownloads => 'பதிவிறக்கப் பணிகள்';

  @override
  String get adminSyncJobsEmpty => 'பணிகள் இல்லை';

  @override
  String get adminSyncJobCancel => 'பணியை ரத்துசெய்யவும்';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name பணியை ரத்துசெய்து பட்டியலிலிருந்து அகற்றவா?';
  }

  @override
  String get adminSyncJobConverting => 'வடிவமாற்றப்படுகிறது';

  @override
  String get adminSyncJobReady => 'இடமாற்றத்திற்குத் தயார்';

  @override
  String get adminSyncJobTransferring => 'இடமாற்றப்படுகிறது';

  @override
  String get adminSyncJobCompletedWithError => 'பிழைகளுடன் முடிந்தது';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உருப்படிகள்',
      one: '1 உருப்படி',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'தரவுத்தளம்';

  @override
  String get adminPageDescDatabase => 'கேச் அளவு மற்றும் பராமரிப்பு';

  @override
  String get adminDatabaseWarning =>
      'இவை மேம்பட்ட விருப்பங்கள். மாற்ற வேண்டிய காரணம் இல்லையெனில் இவற்றை இயல்புநிலையிலேயே விடவும்.';

  @override
  String get adminDatabaseCacheSize => 'தரவுத்தளக் கேச் அளவு (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'ஒவ்வொரு தரவுத்தளக் கோப்பிலிருந்தும் சேவையகம் நினைவகத்தில் வைத்திருக்கும் அளவு. அதிக அளவு சேவையகத்தை வேகமாக்கலாம். மறுதொடக்கத்திற்குப் பின் செயல்பாட்டிற்கு வரும்.';

  @override
  String get adminDatabaseOptimize =>
      'சேவையகம் நிறுத்தப்படும்போது தரவுத்தளத்தை மேம்படுத்து';

  @override
  String get adminDatabaseOptimizeHelp =>
      'வழக்கமாக இது எதுவும் செய்யாது; அவ்வப்போது சேவையகத்தின் வினவல்களுக்கு உதவும் பகுப்பாய்வை இயக்கும். நிறுத்த நேரத்தை இது அதிகரிக்கலாம்.';

  @override
  String get adminDatabaseAnalysisLimit => 'பகுப்பாய்வு வரிசை வரம்பு';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'மேம்படுத்தும் கட்டம் ஒவ்வொரு இன்டெக்ஸிலும் ஏறத்தாழப் படிக்கும் வரிசைகளின் எண்ணிக்கை. அதிக வரிசைகள் சிறந்த பலனைத் தரும், ஆனால் நிறுத்தம் தாமதமாகலாம்.';

  @override
  String get adminDatabaseVacuum =>
      'அடுத்த தொடக்கத்தில் தரவுத்தளத்தை Vacuum செய்';

  @override
  String get adminDatabaseVacuumHelp =>
      'குறைந்தபட்ச இடத்தை எடுத்துக்கொள்ளும் வகையில் தரவுத்தளக் கோப்பை மீண்டும் உருவாக்கும்; இது செயல்திறனை மேம்படுத்தலாம். இது இயங்கும்போது சேவையகத்தைப் பயன்படுத்த முடியாது, முன்னேற்றமும் காட்டப்படாது; எனவே கட்டாயப்படுத்தி மூட வேண்டாம். அந்தத் தொடக்கத்திற்குப் பின் இது தானாகவே முடங்கிவிடும்.';

  @override
  String get adminDrawerCinemaIntros => 'சினிமா அறிமுகங்கள்';

  @override
  String get adminPageDescCinemaIntros =>
      'இயக்கத்திற்கு முன் டிரெய்லர்களும் அறிமுகங்களும்';

  @override
  String get adminCinemaIntrosPlayBefore => 'அறிமுகங்களை இதற்கு முன் இயக்கு';

  @override
  String get adminCinemaIntrosUpcoming =>
      'புதிய மற்றும் வரவிருக்கும் திரைப்படங்களின் டிரெய்லர்களைச் சேர்';

  @override
  String get adminCinemaIntrosOlder =>
      'பழைய திரைப்படங்களின் டிரெய்லர்களைச் சேர்';

  @override
  String get adminCinemaIntrosLibrary =>
      'எனது நூலகங்களில் உள்ள திரைப்படங்களின் டிரெய்லர்களைச் சேர்';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'உள்ளூர் டிரெய்லர்கள் அமைக்கப்பட்டிருக்க வேண்டும்.';

  @override
  String get adminCinemaIntrosCount => 'இயக்க வேண்டிய டிரெய்லர்களின் எண்ணிக்கை';

  @override
  String get adminCinemaIntrosParental => 'ஸ்மார்ட் பெற்றோர் கட்டுப்பாடு';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'பார்க்கப்படும் உள்ளடக்கத்திற்குச் சமமான அல்லது அதற்கும் குறைவான வயது மதிப்பீடு கொண்ட டிரெய்லர்களை மட்டுமே தேர்ந்தெடுக்கும்.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'பார்க்கப்படாத உள்ளடக்கத்திற்கு முன் மட்டுமே அறிமுகங்களை இயக்கு';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'பார்க்கப்படும் உள்ளடக்கத்தை ஒத்த டிரெய்லர்களை மட்டுமே இயக்கு';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'பொதுவான வகைகள், குறிச்சொற்கள், ஸ்டுடியோக்கள் போன்றவற்றின் அடிப்படையில்.';

  @override
  String get adminCinemaIntrosCustom => 'தனிப்பயன் அறிமுகங்கள்';

  @override
  String get adminCinemaIntrosCustomPath => 'தனிப்பயன் அறிமுகக் கோப்புறை';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'காணொளிகள் உள்ள கோப்புறை. இதில் ஒன்று சீரற்ற முறையில் தேர்ந்தெடுக்கப்பட்டு டிரெய்லர்களுக்குப் பின் இயக்கப்படும்.';

  @override
  String get adminCinemaIntrosCodecPath => 'கோடெக் அறிமுகக் கோப்புறை';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'காணொளிகள் உள்ள கோப்புறை. காணொளிக் கோடெக், ஒலிக் கோடெக், ஒலிச் சுயவிவரம் அல்லது குறிச்சொல்லுடன் கோப்புப் பெயர் பொருந்தும் காணொளி முதன்மைப் படத்திற்கு முன் இயக்கப்படும்.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To மற்றும் DLNA சேவையகம்';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To-வை இயக்கு';

  @override
  String get adminDlnaPlayToHelp =>
      'உங்கள் நெட்வொர்க்கில் உள்ள சாதனங்களை Emby கண்டறிந்து தொலைவிலிருந்து கட்டுப்படுத்த முடியும்.';

  @override
  String get adminDlnaServer => 'DLNA சேவையகத்தை இயக்கு';

  @override
  String get adminDlnaServerHelp =>
      'DLNA சாதனங்களுக்குச் சேவையகம் ஊடகங்களை ஸ்ட்ரீம் செய்ய அனுமதிக்கிறது.';

  @override
  String get adminDlnaDefaultUser => 'இயல்புநிலைப் பயனர்';

  @override
  String get adminDlnaDefaultUserHelp =>
      'இணைக்கப்பட்ட சாதனங்களுக்குத் தெரியும் நூலகங்கள் யாருடையவை. சாதனச் சுயவிவரம் இதை மாற்றியமைக்கலாம்.';

  @override
  String get adminDlnaDebugLog => 'DLNA பிழைதிருத்தப் பதிவை இயக்கு';

  @override
  String get adminDlnaDebugLogHelp =>
      'பெரிய பதிவுக் கோப்புகளை உருவாக்கும். சிக்கல்களைத் தீர்க்கும்போது மட்டுமே இதை இயக்கவும்.';

  @override
  String get adminDrawerCameraUpload => 'கேமராப் பதிவேற்றம்';

  @override
  String get adminPageDescCameraUpload =>
      'தொலைபேசிகளிலிருந்து வரும் புகைப்படங்கள் சேமிக்கப்படும் இடம்';

  @override
  String get adminCameraUploadPath => 'கேமராப் பதிவேற்றக் கோப்புறை';

  @override
  String get adminCameraUploadPathHelp =>
      'இயல்புநிலைக் கோப்புறையைப் பயன்படுத்தக் காலியாக விடவும். தனிப்பயன் கோப்புறையை ஒரு நூலகமாகவும் சேர்க்க வேண்டும்.';

  @override
  String get adminCameraUploadSubfolders =>
      'ஒவ்வொரு சாதனத்திற்கும் துணைக்கோப்புறையை உருவாக்கு';

  @override
  String get adminDrawerConversions => 'வடிவமாற்றங்கள்';

  @override
  String get adminPageDescConversions =>
      'வடிவமாற்றப்பட்ட ஊடகங்களும் பதிவிறக்கங்களும்';

  @override
  String get adminConversionsTempPath => 'தற்காலிகக் கோப்புறை';

  @override
  String get adminConversionsTempPathHelp =>
      'ஊடகம் வடிவமாற்றப்படும்போது சேமிக்கப்படும் இடம்.';

  @override
  String get adminConversionsFullSpeed => 'முழு வேகத்தில் வடிவமாற்று';

  @override
  String get adminConversionsFullSpeedHelp =>
      'சுமையைக் குறைக்க, இயல்பாக வடிவமாற்றங்கள் மெதுவாக நடைபெறும்.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'உரிம நிலையும் விசையும்';

  @override
  String get adminPremiereActive =>
      'இந்தச் சேவையகத்தில் Premiere செயலில் உள்ளது.';

  @override
  String get adminPremiereInactive =>
      'இந்தச் சேவையகத்தில் Premiere விசை இல்லை.';

  @override
  String get adminPremiereKeyInvalid =>
      'ஒரு விசை அமைக்கப்பட்டுள்ளது, ஆனால் அது செயலில் இல்லை. தவறாகத் தட்டச்சு செய்யப்பட்டிருக்கலாம் அல்லது காலாவதியாகி இருக்கலாம்.';

  @override
  String get adminPremiereCurrentKey => 'தற்போதைய விசை';

  @override
  String get adminPremiereNewKey => 'புதிய விசை';

  @override
  String get adminPremiereNewKeyHint =>
      'உங்கள் Emby Premiere மின்னஞ்சலில் உள்ள விசையை ஒட்டவும்.';

  @override
  String get adminPremiereSaveKey => 'விசையைச் சேமிக்கவும்';

  @override
  String get adminPremiereRemoveKey => 'விசையை அகற்றவும்';

  @override
  String get adminPremiereKeyRejected =>
      'Emby விசையைச் சேமித்தது, ஆனால் அதை ஏற்கவில்லை.';

  @override
  String get adminPremiereLoadFailed => 'Premiere நிலையை ஏற்ற முடியவில்லை';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere தேவை';

  @override
  String get embyPremiereRequiredBody =>
      'இதற்குச் சேவையகத்தில் செயலில் உள்ள Emby Premiere சந்தா தேவை.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'இதற்குச் செயலில் உள்ள Emby Premiere சந்தா தேவை. Emby இந்த அமைப்பை வைத்திருக்கும், ஆனால் Premiere செயலில் வரும் வரை அதைப் பயன்படுத்தாது.';

  @override
  String get embyPremiereLearnMore => 'மேலும் அறிக';

  @override
  String get embyPremiereSaveAnyway => 'எப்படியும் சேமிக்கவும்';

  @override
  String get embyPremiereEnterKey => 'விசையை உள்ளிடவும்';

  @override
  String get adminPremiereNote =>
      'Emby Premiere தேவை. சேவையகம் இந்த அமைப்பை வைத்திருக்கும், ஆனால் Premiere செயலில் வரும் வரை அதைப் பயன்படுத்தாது.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'நபர்';

  @override
  String get adminExternalIdTypeArtist => 'கலைஞர்';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ஆல்பம் கலைஞர்';

  @override
  String get adminExternalIdTypeOtherArtist => 'பிற கலைஞர்';

  @override
  String get adminExternalIdTypeReleaseGroup => 'வெளியீட்டுக் குழு';

  @override
  String get adminExternalIdTypeBook => 'புத்தகம்';

  @override
  String get adminPlaybackHwAccelWarning =>
      'சில சிஸ்டங்களில் வன்பொருள் முடுக்கம் நிலையற்றதாக இருக்கலாம். இயக்க முறைமை மற்றும் வீடியோ இயக்கிகளைப் புதுப்பித்த நிலையில் வைத்திருக்கவும், மேலும் வீடியோ இயங்குவது நின்றால் இதை மீண்டும் எதுவுமில்லை என மாற்றவும்.';

  @override
  String get adminLibMetadataChangeHelp =>
      'மெட்டாடேட்டா அமைப்புகளில் செய்யும் மாற்றங்கள் புதிய உள்ளடக்கத்திற்குப் பொருந்தும். ஏற்கெனவே உள்ள உள்ளடக்கத்தைப் புதுப்பிக்க, அதன் விவரப் பக்கத்திலிருந்து புதுப்பிக்கவும் அல்லது நூலகத்தைப் புதுப்பிக்கவும்.';

  @override
  String get adminLibFetcherSettings => 'சேகரிப்பான் அமைப்புகள்';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type வகைக்கான பட விருப்பங்கள்';
  }

  @override
  String get adminLibFetchImages => 'படங்களைப் பெறவும்';

  @override
  String get adminLibMaxBackdrops =>
      'ஓர் உருப்படிக்கு அதிகபட்சப் பின்னணிப் படங்கள்';

  @override
  String get adminLibMinBackdropWidth =>
      'குறைந்தபட்சப் பின்னணிப் படப் பதிவிறக்க அகலம்';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'பெட்டி';

  @override
  String get adminImageTypeBoxRear => 'பெட்டி (பின்புறம்)';

  @override
  String get adminImageTypeDisc => 'வட்டு';

  @override
  String get adminImageTypeMenu => 'மெனு';

  @override
  String get adminActivityMediaDetails => 'மீடியா விவரங்கள்';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'எ.கா. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'அசல் மொழி';

  @override
  String get adminMetadataFieldDateAdded => 'சேர்க்கப்பட்ட தேதி';

  @override
  String get adminMetadataFieldArtists => 'கலைஞர்கள்';

  @override
  String get adminMetadataFieldAlbumArtists => 'ஆல்பம் கலைஞர்கள்';

  @override
  String get adminMetadataFieldAlbum => 'ஆல்பம்';

  @override
  String get adminMetadataFieldSeriesName => 'தொடரின் பெயர்';

  @override
  String get adminMetadataFieldEpisodeNumber => 'அத்தியாய எண்';

  @override
  String get adminMetadataFieldSeasonNumber => 'பருவ எண்';

  @override
  String get adminMetadataFieldTrackNumber => 'தட எண்';

  @override
  String get adminMetadataFieldDiscNumber => 'வட்டு எண்';

  @override
  String get adminMetadataFieldAirTime => 'ஒளிபரப்பு நேரம்';

  @override
  String get adminMetadataFieldRuntime => 'இயக்க நேரம் (நிமிடங்களில்)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'பிறந்த இடம்';

  @override
  String get adminMetadataFieldBirthDate => 'பிறந்த தேதி';

  @override
  String get adminMetadataFieldBirthYear => 'பிறந்த ஆண்டு';

  @override
  String get adminMetadataFieldDeathDate => 'இறந்த தேதி';

  @override
  String get adminMetadataFieldAspectRatio => 'அசல் காட்சி விகிதம்';

  @override
  String get adminMetadataFieldAirsBeforeSeason =>
      'பருவத்திற்கு முன் ஒளிபரப்பு';

  @override
  String get adminMetadataFieldAirsAfterSeason =>
      'பருவத்திற்குப் பின் ஒளிபரப்பு';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'அத்தியாயத்திற்கு முன் ஒளிபரப்பு';

  @override
  String get adminMetadataNamesHelp =>
      'பல பெயர்களை அரைப்புள்ளியால் (;) பிரிக்கவும்.';

  @override
  String get adminMetadataSectionRatings => 'மதிப்பீடுகள்';

  @override
  String get adminMetadataItemLocked =>
      'இந்த உருப்படியின் மெட்டாடேட்டா பூட்டப்பட்டுள்ளது. இதை அடையாளம் காணும் முன் பூட்டைத் திறக்கவும்.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'ஒரு பெயர் அல்லது வெளிப்புற ID-ஐ உள்ளிடவும்.';

  @override
  String get adminLibMetadataReaders => 'மெட்டாடேட்டா படிப்பான்கள்';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ஒத்த உள்ளடக்க வழங்குநர்கள்: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'மீடியா பிரிவு வழங்குநர்கள்';

  @override
  String get adminLibEnableLibrary => 'நூலகத்தை இயக்கவும்';

  @override
  String get adminLibEnableLibraryHelp =>
      'நூலகத்தை முடக்கினால் அனைத்துப் பயனர் பார்வைகளிலும் இது மறையும்.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'பாடல் வரிகளை மீடியா கோப்புறைகளில் சேமிக்கவும்';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'தனிப்பயன் குறிச்சொல் பிரிப்பானைப் பயன்படுத்தவும்';

  @override
  String get adminLibCustomTagDelimiters => 'தனிப்பயன் குறிச்சொல் பிரிப்பான்';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'குறிச்சொற்களைப் பிரிக்கும் பிரிப்பான்களாகக் கருதப்பட வேண்டிய எழுத்துகள்.';

  @override
  String get adminLibDelimiterWhitelist => 'பிரிப்பான் அனுமதிப் பட்டியல்';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'குறிச்சொல் பிரிப்பிலிருந்து விலக்க வேண்டியவை, ஒரு வரிக்கு ஒன்று.';

  @override
  String get adminLibDownloadLanguages => 'பதிவிறக்க மொழிகள்';

  @override
  String get adminLibraryFolderRequired =>
      'இந்த நூலகத்தில் குறைந்தது ஒரு கோப்புறையையாவது சேர்க்கவும்.';

  @override
  String get adminRenameLibraryWarning =>
      'நூலகத்தின் பெயரை மாற்றினால் அதன் அனைத்து மெட்டாடேட்டாவும் இழக்கப்படும். கவனத்துடன் தொடரவும்.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" நூலகத்தை அகற்றவா? வட்டில் உள்ள கோப்புகள் நீக்கப்படாது.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'இந்த மீடியா இருப்பிடங்கள் நூலகத்திலிருந்து அகற்றப்படும்:';

  @override
  String get adminRefreshMode => 'புதுப்பிப்பு முறை';

  @override
  String get adminRefreshModeScan =>
      'புதிய மற்றும் புதுப்பிக்கப்பட்ட கோப்புகளை ஸ்கேன் செய்யவும்';

  @override
  String get adminRefreshModeMissing => 'விடுபட்ட மெட்டாடேட்டாவைத் தேடவும்';

  @override
  String get adminReplaceTrickplayImages =>
      'ஏற்கெனவே உள்ள trickplay படங்களை மாற்றவும்';

  @override
  String get adminRefreshDialogHelp =>
      'டாஷ்போர்டில் இயக்கப்பட்டுள்ள அமைப்புகள் மற்றும் இணையச் சேவைகளின் அடிப்படையில் மெட்டாடேட்டா புதுப்பிக்கப்படும்.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total-இல் $shown';
  }

  @override
  String get adminLiveTvTabSources => 'டியூனர்கள் மற்றும் நிகழ்ச்சி வழிகாட்டி';

  @override
  String get adminLiveTvTabRecordings => 'பதிவுகள்';

  @override
  String get adminLiveTvAddTuner => 'டியூனர் சாதனத்தைச் சேர்க்கவும்';

  @override
  String get adminLiveTvEditTuner => 'டியூனர் சாதனத்தைத் திருத்தவும்';

  @override
  String get adminLiveTvTunerType => 'டியூனர் வகை';

  @override
  String get adminLiveTvDetectDevices => 'என் சாதனங்களைக் கண்டறியவும்';

  @override
  String get adminLiveTvNoNewDevices => 'புதிய சாதனங்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get adminLiveTvDrmNote => 'DRM உள்ள சேனல்கள் இறக்குமதி செய்யப்படாது.';

  @override
  String get adminLiveTvTunerSaved => 'டியூனர் சேமிக்கப்பட்டது';

  @override
  String get adminLiveTvDeleteTuner => 'டியூனர் சாதனத்தை நீக்கவும்';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'இந்த டியூனர் சாதனத்தை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get adminLiveTvDeleteProvider =>
      'நிகழ்ச்சி வழிகாட்டி வழங்குநரை நீக்கவும்';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'இந்த நிகழ்ச்சி வழிகாட்டி வழங்குநரை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String get adminLiveTvProviderSaved =>
      'நிகழ்ச்சி வழிகாட்டி வழங்குநர் சேமிக்கப்பட்டது';

  @override
  String get adminLiveTvAddProvider => 'வழங்குநரைச் சேர்க்கவும்';

  @override
  String get adminLiveTvRefreshGuide =>
      'நிகழ்ச்சி வழிகாட்டித் தரவைப் புதுப்பிக்கவும்';

  @override
  String get adminLiveTvMapChannels => 'சேனல்களைப் பொருத்தவும்';

  @override
  String get adminLiveTvNoTunerChannels =>
      'டியூனர் சேனல்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV கோப்பின் பாதை அல்லது URL. சேவையகம் அதைப் படித்துப் புதுப்பிப்புகளைச் சரிபார்க்கும். இந்தக் கோப்பை உருவாக்குவதும் புதுப்பிப்பதும் உங்கள் பொறுப்பு.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url தளத்தில் கணக்கை உருவாக்கவும்';
  }

  @override
  String get adminLiveTvSdSignIn => 'உள்நுழையவும்';

  @override
  String get adminLiveTvSdLineup => 'சேனல் வரிசை';

  @override
  String get adminLiveTvSdSelectLineup =>
      'ஒரு சேனல் வரிசையைத் தேர்ந்தெடுக்கவும். எதுவும் பட்டியலிடப்படவில்லை என்றால், உங்கள் பயனர் பெயர், கடவுச்சொல் மற்றும் அஞ்சல் குறியீட்டைச் சரிபார்க்கவும்.';

  @override
  String get adminLiveTvGuideDays =>
      'பதிவிறக்க வேண்டிய நிகழ்ச்சி வழிகாட்டித் தரவு நாட்கள்';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'அதிக நாட்களைத் தேர்வு செய்தால் முன்கூட்டியே திட்டமிடவும் அதிக நிகழ்ச்சிப் பட்டியல்களைப் பார்க்கவும் முடியும், ஆனால் பதிவிறக்கத்திற்கு அதிக நேரம் ஆகும். தானியங்கி முறை சேனல்களின் எண்ணிக்கையைப் பொறுத்து ஒரு மதிப்பைத் தேர்ந்தெடுக்கும்.';

  @override
  String get adminLiveTvRecordingPath => 'இயல்புநிலைப் பதிவுப் பாதை';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'பதிவுகள் சேமிக்கப்படும் இடம். காலியாக இருந்தால், சேவையகத்தின் நிரல் தரவுக் கோப்புறை பயன்படுத்தப்படும்.';

  @override
  String get adminLiveTvStartWhenPossible => 'சாத்தியமானால் தொடங்கவும்';

  @override
  String get adminLiveTvStopWhenPossible => 'சாத்தியமானால் நிறுத்தவும்';

  @override
  String get adminLiveTvMinutesBefore => 'நிமிடங்கள் முன்';

  @override
  String get adminLiveTvMinutesAfter => 'நிமிடங்கள் பின்';

  @override
  String get adminLiveTvSectionGuide => 'நிகழ்ச்சி வழிகாட்டித் தரவு';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'இயல்புநிலைப் பதிவு அமைப்புகள்';

  @override
  String get adminLiveTvSectionMetadata => 'பதிவு மெட்டாடேட்டா';

  @override
  String adminUserLastActivity(String time) {
    return 'கடைசிச் செயல்பாடு $time';
  }

  @override
  String get adminCurrentPassword => 'தற்போதைய கடவுச்சொல்';

  @override
  String get adminChannelAccess => 'சேனல் அணுகல்';

  @override
  String get adminDeviceAccess => 'சாதன அணுகல்';

  @override
  String get adminDeleteFromAllLibraries => 'அனைத்து நூலகங்களும்';

  @override
  String get adminUserDisabledBanner =>
      'இந்தப் பயனர் முடக்கப்பட்டுள்ளார். இவர் மீண்டும் உள்நுழைய, அனுமதிகள் பிரிவின் கீழ் உள்ள \'முடக்கப்பட்டது\' விருப்பத்தை நிறுத்தவும்.';

  @override
  String get adminNewPasswordEmpty =>
      'புதிய கடவுச்சொல் காலியாக இருக்கக் கூடாது';

  @override
  String get adminScheduleStartBeforeEnd =>
      'தொடக்க நேரம் முடிவு நேரத்திற்கு முன் இருக்க வேண்டும்';

  @override
  String get adminDashboardAlerts => 'எச்சரிக்கைகள்';

  @override
  String get adminSessionGoHome => 'முகப்புத் திரைக்குச் செல்';

  @override
  String get adminPlayMethodRemux => 'ரீமக்ஸிங்';

  @override
  String get adminPlayMethodDirectStream => 'நேரடி ஸ்ட்ரீமிங்';

  @override
  String get adminPlayMethodDirectPlay => 'நேரடி இயக்கம்';

  @override
  String get adminLogLevelTrace => 'டிரேஸ்';

  @override
  String get adminLogLevelDebug => 'டீபக்';

  @override
  String get adminLogLevelInformation => 'தகவல்';

  @override
  String get adminLogLevelWarning => 'எச்சரிக்கை';

  @override
  String get adminLogLevelError => 'பிழை';

  @override
  String get adminLogLevelCritical => 'தீவிரம்';

  @override
  String get adminLogLevelNone => 'எதுவுமில்லை';

  @override
  String get adminActivityAllUsers => 'அனைத்துப் பயனர்கள்';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'கடைசியாக இயங்கியது: $time, எடுத்த நேரம் $duration.';
  }

  @override
  String get adminTaskResultFailed => 'தோல்வி';

  @override
  String get adminTaskResultCancelled => 'ரத்து செய்யப்பட்டது';

  @override
  String get adminTaskResultAborted =>
      'சேவையகம் நிறுத்தப்பட்டதால் கைவிடப்பட்டது';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds வி';
  }

  @override
  String get adminDeleteTaskTrigger => 'பணித் தூண்டியை நீக்கவும்';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'இந்தப் பணித் தூண்டியை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'ஒவ்வொரு $minutes நிமிடங்களுக்கும்';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'ஒவ்வொரு $hours மணி நேரத்திற்கும்';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes நிமிடங்கள்';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours மணி நேரம்';
  }

  @override
  String get adminTimeLimitHours => 'நேர வரம்பு (மணி நேரம்)';

  @override
  String get adminTranscodingDecodingFor =>
      'வன்பொருள் குறிநீக்கத்தை இயக்க வேண்டியவை';

  @override
  String get adminTranscodingThreadCountHelp =>
      'மாற்றுக்குறியாக்கத்திற்குப் பயன்படுத்தக்கூடிய அதிகபட்ச இழைகள். குறைந்த இழைகள் CPU பயன்பாட்டைக் குறைக்கும், ஆனால் சீரான இயக்கத்திற்கு மெதுவாக இருக்கலாம்.';

  @override
  String get adminTranscodingThreadMax => 'அதிகபட்சம்';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg பாதை';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'சேவையகம் இயக்கும் FFmpeg இது. இது சேவையகத்தில் அமைக்கப்படுகிறது, இங்கே அல்ல.';

  @override
  String get adminTranscodingAudioSeek => 'ஒலி நகர்வு முறை';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS ஸ்ட்ரீமில் நீங்கள் நேரத்தை நகர்த்தும்போது ஒலியைச் சேவையகம் எவ்வாறு கையாளும்.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'நகலெடுக்கப்பட்ட ஒலியை வெட்டு';

  @override
  String get adminTranscodingTranscodeAudio => 'ஒலியை மாற்றுக்குறியாக்கம் செய்';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ஒலிப்புத்தகம் தொடர குறைந்தபட்ச நேரம் (நிமிடங்கள்)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'இந்த நேரத்திற்கு முன் நிறுத்தப்பட்ட ஒலிப்புத்தகங்கள் இயக்கப்படாதவையாகக் கருதப்படும்.';

  @override
  String get adminResumeAudiobookRemaining =>
      'ஒலிப்புத்தகம் தொடர மீதமுள்ள நிமிடங்கள்';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'இதைவிடக் குறைவான நிமிடங்கள் மீதமிருக்கும்போது நிறுத்தப்பட்ட ஒலிப்புத்தகங்கள் இயக்கப்பட்டவையாகக் கருதப்படும்.';

  @override
  String get adminBrandingSplashSection => 'தொடக்கத் திரை';

  @override
  String get adminBrandingSectionWebClient => 'இணையக் கிளையன்ட்';

  @override
  String get adminBrandingSplashSizeHint =>
      'தனிப்பயன் படங்கள் 16x9 விகிதத்தில், குறைந்தது 1920x1080 அளவில் இருக்க வேண்டும்.';

  @override
  String get adminNetworkingSectionServerAddress => 'சேவையக முகவரி அமைப்புகள்';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS அமைப்புகள்';

  @override
  String get adminNetworkingSectionRemoteAccess => 'தொலைநிலை அணுகல் அமைப்புகள்';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP நெறிமுறைகள்';

  @override
  String get adminNetworkingSectionDiscovery => 'வலையமைப்புக் கண்டறிதல்';

  @override
  String get adminNetworkingSectionFirewall =>
      'ஃபயர்வால் மற்றும் ப்ராக்ஸி அமைப்புகள்';

  @override
  String get adminNetworkingLocalHttpPort => 'உள்ளூர் HTTP போர்ட் எண்';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP சேவையகத்திற்கான TCP போர்ட் எண்.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS போர்ட்டில் இணைப்புகளை ஏற்கும். இது செயல்படச் செல்லுபடியாகும் சான்றிதழும் அமைக்கப்பட வேண்டும்.';

  @override
  String get adminNetworkingLocalHttpsPort => 'உள்ளூர் HTTPS போர்ட் எண்';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS சேவையகத்திற்கான TCP போர்ட் எண்.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'சேவையக URL-இல் துணை அடைவைச் சேர்க்கும், எடுத்துக்காட்டாக https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'உள்ளூர் வலையமைப்பு முகவரியுடன் இணை';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP சேவையகத்தின் உள்ளூர் IP முகவரியை மாற்றியமைக்கும். அனைத்து முகவரிகளுடனும் இணைக்கக் காலியாக விடவும். மாற்றத்திற்கு மறுதொடக்கம் தேவை.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'அலைவரிசை மற்றும் தொலைநிலை அணுகல் வரம்புகளுக்காக உள்ளூராகக் கருதப்படும் வலையமைப்புகளின் IP முகவரிகள் அல்லது IP/netmask உள்ளீடுகள். அனைத்து RFC1918 முகவரிகளையும் உள்ளூராகக் கருதக் காலியாக விடவும்.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'இந்தச் சேவையகத்திற்கு முன் உள்ள ப்ராக்ஸிகளின் IP முகவரிகள் அல்லது ஹோஸ்ட் பெயர்கள். X-Forwarded-For தலைப்புகளைப் படிக்க இது தேவை. மாற்றத்திற்கு மறுதொடக்கம் தேவை.';

  @override
  String get adminNetworkingCustomCertPath => 'தனிப்பயன் SSL சான்றிதழ் பாதை';

  @override
  String get adminNetworkingCertPathHelp =>
      'தனிப்பயன் டொமைனில் TLS பயன்படுத்த, சான்றிதழ் மற்றும் தனிப்பட்ட விசையைக் கொண்ட PKCS #12 கோப்பின் பாதை.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'உங்கள் சான்றிதழுக்குக் கடவுச்சொல் தேவைப்பட்டால் உள்ளிடவும்.';

  @override
  String get adminNetworkingAllowRemote =>
      'இந்தச் சேவையகத்தில் தொலைநிலை இணைப்புகளை அனுமதி';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'முடக்கத்தில் இருக்கும்போது, அனைத்துத் தொலைநிலை இணைப்புகளும் தடுக்கப்படும்.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'தொலைநிலை வலையமைப்புகளின் IP முகவரிகள் அல்லது IP/netmask உள்ளீடுகள். அனைத்துத் தொலைநிலை முகவரிகளையும் அனுமதிக்கக் காலியாக விடவும்.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'தொலைநிலை IP முகவரி வடிகட்டி முறை';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'உள்ளூர் HTTP போர்ட்டுடன் இணைக்கப்பட்ட பொது போர்ட்.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'உள்ளூர் HTTPS போர்ட்டுடன் இணைக்கப்பட்ட பொது போர்ட்.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'தானியங்கிக் கண்டறிதலை இயக்கு';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'UDP போர்ட் 7359-இல் இந்தச் சேவையகத்தைச் செயலிகள் கண்டறிய அனுமதிக்கும்.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'உள்ளக மற்றும் வெளிப்புற அணுகலுக்கு ஒரே வெளியிடப்பட்ட சேவையக URI-ஐப் பயன்படுத்து';

  @override
  String get adminNetworkingPublishedUri => 'வெளியிடப்பட்ட சேவையக URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'இடைமுகம் அல்லது கிளையன்ட் IP முகவரியின் அடிப்படையில் சேவையகம் வழங்கும் URI-ஐ மாற்றியமைக்கும்.';

  @override
  String get adminNetworkingInternalUri => 'உள்ளக URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'உள்ளக அணுகலுக்கான வெளியிடப்பட்ட சேவையக URI.';

  @override
  String get adminNetworkingExternalUri => 'வெளிப்புற URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'வெளிப்புற அணுகலுக்கான வெளியிடப்பட்ட சேவையக URI.';

  @override
  String get adminNetworkingOtherPublishedUris => 'பிற வெளியிடப்பட்ட URI-கள்';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'ஒரு சப்நெட் அல்லது இடைமுகத்திற்கான URI-கள்; subnet=URI என்ற வடிவத்தில் எழுத வேண்டும்.';

  @override
  String get adminBackupsHelp =>
      'உங்கள் சேவையகத்தின் ஸ்னாப்ஷாட்களை உருவாக்கி மீட்டெடுக்கலாம். இவற்றில் தரவுத்தளம், மெட்டாடேட்டா, வசனங்கள் மற்றும் trickplay படங்கள் அடங்கும்.';

  @override
  String get adminBackupDisclaimer =>
      'உங்கள் நூலகத்தின் அளவைப் பொறுத்து, காப்புப்பிரதி எடுக்கச் சிறிது நேரம் ஆகலாம்.';

  @override
  String get adminBackupTasksWarningTitle =>
      'திட்டமிடப்பட்ட பணிகள் இயங்குகின்றன';

  @override
  String get adminBackupTasksWarning =>
      'காப்புப்பிரதி உருவாக்கும் முன் இந்தப் பணிகளை நிறுத்தவும் அல்லது அவை முடியும் வரை காத்திருக்கவும்.';

  @override
  String get adminBackupArchiveNotFound =>
      'சேவையகத்தால் இந்தக் காப்புப்பிரதிக் காப்பகத்தைக் கண்டறிய முடியவில்லை.';

  @override
  String get adminRestoreInProgress => 'மீட்டெடுப்பு நடைபெறுகிறது';

  @override
  String get adminRestoreWaitingForServer =>
      'சேவையகம் மீண்டும் இயங்குவதற்காகக் காத்திருக்கிறது.';

  @override
  String get adminRestoreSucceeded => 'மீட்டெடுப்பு முடிந்தது';

  @override
  String get adminLogWatch => 'பார்';

  @override
  String get adminLogStopWatching => 'பார்ப்பதை நிறுத்து';

  @override
  String get adminPluginInstallConfirmTitle =>
      'செருகுநிரல் நிறுவலை உறுதிப்படுத்தவும்';

  @override
  String get adminPluginInstallDisclaimer =>
      'மூன்றாம் தரப்புச் செருகுநிரலை நிறுவுவதில் ஆபத்துகள் உள்ளன. அதில் நிலையற்ற அல்லது தீங்கிழைக்கும் குறியீடு இருக்கலாம், மேலும் அது எப்போது வேண்டுமானாலும் மாறலாம். நீங்கள் நம்பும் உருவாக்குநர்களின் செருகுநிரல்களை மட்டுமே நிறுவவும்; அவை வெளிப்புறச் சேவைகளுடன் தொடர்புகொள்வது, நூலக ஸ்கேன்களை மெதுவாக்குவது அல்லது பின்னணிப் பணிகளைச் சேர்ப்பது போன்றவற்றைச் செய்யக்கூடும் என்பதை அறிந்துகொள்ளவும்.';

  @override
  String get adminGroupOverview => 'கண்ணோட்டம்';

  @override
  String get adminGroupLibrary => 'நூலகம்';

  @override
  String get adminGroupPlayback => 'பின்னணி';

  @override
  String get adminGroupPeople => 'மக்கள்';

  @override
  String get adminGroupSystem => 'சிஸ்டம்';

  @override
  String get adminAreasLabel => 'நிர்வாகப் பகுதிகள்';

  @override
  String get adminPagesLabel => 'பக்கங்கள்';

  @override
  String get adminPageDescDashboard =>
      'சேவையக நிலை, அமர்வுகள் மற்றும் சமீபத்திய செயல்பாடுகள்';

  @override
  String get adminPageDescAnalytics =>
      'நூலக அளவுகள், கோடெக்குகள் மற்றும் வடிவங்கள்';

  @override
  String get adminPageDescActivity => 'சேவையகத்தில் நடந்த அனைத்தும்';

  @override
  String get adminPageDescTasks =>
      'ஸ்கேன்கள், சுத்திகரிப்புகள் மற்றும் அவற்றின் தூண்டிகள்';

  @override
  String get adminPageDescLibraries =>
      'கோப்புறைகள், ஸ்கேனர்கள் மற்றும் மெட்டாடேட்டா பெறுநர்கள்';

  @override
  String get adminPageDescDisplay => 'பயனர்களுக்கு நூலகங்கள் தோன்றும் விதம்';

  @override
  String get adminPageDescMetadata => 'இயல்புநிலை மொழி, நாடு மற்றும் படங்கள்';

  @override
  String get adminPageDescNfo => 'Kodi NFO படித்தல் மற்றும் சேமித்தல்';

  @override
  String get adminPageDescLiveTv =>
      'டியூனர்கள், நிகழ்ச்சி வழிகாட்டித் தரவு மற்றும் பதிவுகள்';

  @override
  String get adminPageDescTranscoding =>
      'வன்பொருள் முடுக்கம், குறியாக்கிகள், டோன் மேப்பிங்';

  @override
  String get adminPageDescResume =>
      'உள்ளடக்கம் தொடங்கியதாக அல்லது இயக்கப்பட்டதாகக் கருதப்படும் நேரம்';

  @override
  String get adminPageDescStreaming => 'தொலைநிலை பிட்ரேட் வரம்பு';

  @override
  String get adminPageDescTrickplay => 'நகர்வு முன்னோட்டச் சிறுபடங்கள்';

  @override
  String get adminPageDescUsers =>
      'கணக்குகள், அணுகல் மற்றும் பெற்றோர் கட்டுப்பாடுகள்';

  @override
  String get adminPageDescDevices =>
      'உள்நுழைந்த சாதனங்களும் அவற்றின் பெயர்களும்';

  @override
  String get adminPageDescApiKeys =>
      'செயலிகள் மற்றும் ஸ்கிரிப்டுகளுக்கான விசைகள்';

  @override
  String get adminPageDescSettings =>
      'சேவையகப் பெயர், மொழி, பாதைகள், செயல்திறன்';

  @override
  String get adminPageDescBranding =>
      'உள்நுழைவுச் செய்தி, தனிப்பயன் CSS, தொடக்கத் திரை';

  @override
  String get adminPageDescNetworking =>
      'போர்ட்கள், HTTPS, LAN மற்றும் தொலைநிலை அணுகல்';

  @override
  String get adminPageDescPlugins =>
      'நிறுவப்பட்ட செருகுநிரல்கள் மற்றும் பட்டியல்';

  @override
  String get adminPageDescRepositories => 'செருகுநிரல்கள் பெறப்படும் இடங்கள்';

  @override
  String get adminPageDescBackups =>
      'சேவையகக் காப்புப்பிரதிகளை உருவாக்குதல் மற்றும் மீட்டெடுத்தல்';

  @override
  String get adminPageDescLogs => 'சேவையகப் பதிவுக் கோப்புகள்';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count அமைப்புகளில் தேடு';
  }

  @override
  String get adminSearchNoResults => 'பொருந்தும் அமைப்புகள் இல்லை';

  @override
  String get adminSearchClear => 'தேடலை அழி';

  @override
  String get adminUnsavedChanges => 'சேமிக்கப்படாத மாற்றங்கள்';

  @override
  String get adminDiscard => 'கைவிடு';

  @override
  String get adminLeaveTitle => 'சேமிக்கப்படாத மாற்றங்களைக் கைவிடவா?';

  @override
  String get adminLeaveMessage =>
      'இந்தப் பக்கத்தில் உள்ள மாற்றங்கள் இன்னும் சேமிக்கப்படவில்லை.';

  @override
  String get adminKeepEditing => 'தொடர்ந்து திருத்து';

  @override
  String get adminDashboardLoadFailed => 'டாஷ்போர்டை ஏற்ற முடியவில்லை';

  @override
  String get adminMediaOverview => 'ஊடக கண்ணோட்டம்';

  @override
  String get adminMediaTotalsError =>
      'சர்வர் மீடியா மொத்தத்தை ஏற்ற முடியவில்லை.';

  @override
  String get adminMediaOverviewSubtitle =>
      'இந்த சர்வரில் எவ்வளவு உள்ளடக்கம் உள்ளது என்பதை விரைவாகப் படிக்கவும்.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'செருகுநிரல் புதுப்பிப்புகள் கிடைக்கின்றன: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'மறுதொடக்கம் தேவைப்படும் செருகுநிரல்கள்: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'தோல்வியடைந்த திட்டமிட்ட பணிகள்: $count';
  }

  @override
  String get analyticsMediaDistribution => 'ஊடக விநியோகம்';

  @override
  String get analyticsVideoCodecs => 'வீடியோ கோடெக்குகள்';

  @override
  String get analyticsAudioCodecs => 'ஆடியோ கோடெக்குகள்';

  @override
  String get analyticsContainers => 'கொள்கலன்கள்';

  @override
  String get analyticsTopGenres => 'சிறந்த வகைகள்';

  @override
  String get analyticsReleaseYears => 'வெளியீட்டு ஆண்டுகள்';

  @override
  String get analyticsContentRatings => 'உள்ளடக்க மதிப்பீடுகள்';

  @override
  String get analyticsRuntimeBuckets => 'இயக்க நேர வாளிகள்';

  @override
  String get analyticsFileFormats => 'கோப்பு வடிவங்கள்';

  @override
  String get analyticsNoData => 'தரவு எதுவும் கிடைக்கவில்லை.';

  @override
  String get adminServerInfo => 'சர்வர் தகவல்';

  @override
  String get adminRestartPending => 'மறுதொடக்கம் நிலுவையில் உள்ளது';

  @override
  String get adminServerPaths => 'சேவையக பாதைகள்';

  @override
  String get adminServerActions => 'சேவையக நடவடிக்கைகள்';

  @override
  String get adminRestartServer => 'சேவையகத்தை மறுதொடக்கம் செய்யுங்கள்';

  @override
  String get adminShutdownServer => 'பணிநிறுத்தம் சர்வர்';

  @override
  String get adminLibraryScanStarted => 'லைப்ரரி ஸ்கேன் தொடங்கியது';

  @override
  String errorGeneric(String error) {
    return 'பிழை: $error';
  }

  @override
  String get adminServerRebootInProgress => 'சேவையக மறுதொடக்கம் செயலில் உள்ளது';

  @override
  String get adminServerRebootMessage =>
      'சேவையக மறுதொடக்கம் செயலில் உள்ளது, Moonfin ஐ மீண்டும் தொடங்கவும்';

  @override
  String get adminActiveSessions => 'செயலில் உள்ள அமர்வுகள்';

  @override
  String get adminSessionsLoadFailed => 'அமர்வுகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoActiveSessions => 'செயலில் அமர்வுகள் இல்லை';

  @override
  String get adminRecentActivity => 'சமீபத்திய செயல்பாடு';

  @override
  String get adminNoRecentActivity => 'சமீபத்திய செயல்பாடு இல்லை';

  @override
  String adminCommandFailed(String error) {
    return 'கட்டளை தோல்வியடைந்தது: $error';
  }

  @override
  String get adminSendMessage => 'செய்தி அனுப்பு';

  @override
  String get adminMessageTextHint => 'செய்தி உரை';

  @override
  String get adminSetVolume => 'தொகுதி அமைக்கவும்';

  @override
  String get sessionPrev => 'முந்தைய';

  @override
  String get sessionRewind => 'ரீவைண்ட்';

  @override
  String get sessionForward => 'முன்னோக்கி';

  @override
  String get sessionNext => 'அடுத்து';

  @override
  String get sessionVolumeDown => 'தொகுதி –';

  @override
  String get sessionVolumeUp => 'தொகுதி +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'இப்போது விளையாடுகிறது';

  @override
  String get volume => 'ஒலியளவு';

  @override
  String get actions => 'செயல்கள்';

  @override
  String get videoCodec => 'வீடியோ கோடெக்';

  @override
  String get audioCodec => 'ஆடியோ கோடெக்';

  @override
  String get hwAccel => 'HW முடுக்கம்';

  @override
  String get completion => 'நிறைவு';

  @override
  String get adminClearDates => 'தெளிவான தேதிகள்';

  @override
  String get adminActivitySeverityAll => 'எல்லா தீவிரநிலைகளும்';

  @override
  String get adminActivityDateRange => 'தேதி வரம்பு';

  @override
  String adminActivityLoadFailed(String error) {
    return 'செயல்பாட்டுப் பதிவை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoActivityEntries => 'செயல்பாடு உள்ளீடுகள் இல்லை';

  @override
  String get adminEditDeviceName => 'சாதனத்தின் பெயரைத் திருத்தவும்';

  @override
  String get adminCustomName => 'விருப்ப பெயர்';

  @override
  String get adminDeviceNameUpdated => 'சாதனத்தின் பெயர் புதுப்பிக்கப்பட்டது';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'சாதனத்தைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminDeleteDevice => 'சாதனத்தை நீக்கு';

  @override
  String get adminDeviceDeleted => 'சாதனம் நீக்கப்பட்டது';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'சாதனத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\"$name\" சாதனத்தை அகற்றவா? இந்தச் சாதனத்தில் பயனர் மீண்டும் உள்நுழைய வேண்டியிருக்கும்.';
  }

  @override
  String get adminDeleteAllDevices => 'எல்லா சாதனங்களையும் நீக்கு';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count சாதனங்களை அகற்றவா? பாதிக்கப்படும் பயனர்கள் மீண்டும் உள்நுழைய வேண்டியிருக்கும். உங்கள் தற்போதைய சாதனம் பாதிக்கப்படாது.';
  }

  @override
  String get adminDevicesDeletedAll => 'சாதனங்கள் அகற்றப்பட்டன';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'சில சாதனங்கள் அகற்றப்பட்டன; $count அகற்ற முடியவில்லை.';
  }

  @override
  String get adminDevicesLoadFailed => 'சாதனங்களை ஏற்ற முடியவில்லை';

  @override
  String get adminSearchDevices => 'தேடல் சாதனங்கள்';

  @override
  String get adminThisDevice => 'இந்த சாதனம்';

  @override
  String get adminEditName => 'பெயரைத் திருத்தவும்';

  @override
  String get adminLibrariesLoadFailed => 'நூலகங்களை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoLibraries => 'நூலகங்கள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get adminScanAllLibraries => 'அனைத்து நூலகங்களையும் ஸ்கேன் செய்யவும்';

  @override
  String get adminAddLibrary => 'நூலகத்தைச் சேர்';

  @override
  String adminScanFailed(String error) {
    return 'ஸ்கேனைத் தொடங்க முடியவில்லை: $error';
  }

  @override
  String get adminRenameLibrary => 'நூலகத்திற்கு மறுபெயரிடவும்';

  @override
  String get adminNewName => 'புதிய பெயர்';

  @override
  String adminLibraryRenamed(String name) {
    return 'நூலகம் \"$name\" எனப் பெயர்மாற்றப்பட்டது';
  }

  @override
  String adminRenameFailed(String error) {
    return 'பெயர்மாற்ற முடியவில்லை: $error';
  }

  @override
  String get adminDeleteLibrary => 'நூலகத்தை நீக்கு';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" நூலகம் நீக்கப்பட்டது';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'நூலகத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'பாதையைச் சேர்க்க முடியவில்லை: $error';
  }

  @override
  String get adminRemovePath => 'பாதையை அகற்று';

  @override
  String adminRemovePathConfirm(String path) {
    return 'இந்த நூலகத்திலிருந்து \"$path\" ஐ அகற்றவா?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'பாதையை அகற்ற முடியவில்லை: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'நூலகத்தை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoMediaPaths => 'மீடியா பாதைகள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get adminAddPath => 'பாதையைச் சேர்க்கவும்';

  @override
  String get adminBrowseFilesystem => 'சர்வர் கோப்பு முறைமையை உலாவுக:';

  @override
  String get adminPreferredMetadataLanguage => 'விருப்பமான மெட்டாடேட்டா மொழி';

  @override
  String get adminMetadataLanguageHint => 'எ.கா. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'மெட்டாடேட்டா நாட்டின் குறியீடு';

  @override
  String get adminMetadataCountryHint => 'எ.கா. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'பாதைகள்';

  @override
  String get adminLibraryTabOptions => 'விருப்பங்கள்';

  @override
  String get adminLibraryTabDownloaders => 'பதிவிறக்கிகள்';

  @override
  String get adminLibMetadataSavers => 'மெட்டாடேட்டா சேமிப்பான்கள்';

  @override
  String get adminLibSubtitleDownloaders => 'வசன வரி பதிவிறக்கிகள்';

  @override
  String get adminLibLyricDownloaders => 'பாடல் வரி பதிவிறக்கிகள்';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'மெட்டாடேட்டா பதிவிறக்கிகள்: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'படம் பெறுவான்கள்: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'இந்த நூலக வகைக்கு இந்த சர்வர் எந்தப் பதிவிறக்கியையும் வழங்கவில்லை.';

  @override
  String get adminLibrarySectionGeneral => 'பொது';

  @override
  String get adminLibrarySectionMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminLibrarySectionEmbedded => 'உள்ளமைந்த தகவல்';

  @override
  String get adminLibrarySectionSubtitles => 'வசன வரிகள்';

  @override
  String get adminLibrarySectionImages => 'படங்கள்';

  @override
  String get adminLibrarySectionSeries => 'தொடர்கள்';

  @override
  String get adminLibrarySectionMusic => 'இசை';

  @override
  String get adminLibrarySectionMovies => 'திரைப்படங்கள்';

  @override
  String get adminLibRealtimeMonitor => 'நிகழ்நேரக் கண்காணிப்பை இயக்கு';

  @override
  String get adminLibRealtimeMonitorHint =>
      'கோப்பு மாற்றங்களைக் கண்டறிந்து தானாகச் செயலாக்கும்.';

  @override
  String get adminLibEnablePhotos => 'புகைப்படங்களைக் காட்டு';

  @override
  String get adminLibSaveLocalMetadata =>
      'கலைப்படைப்புகளை மீடியா கோப்புறைகளில் சேமி';

  @override
  String get adminLibRefreshInterval => 'தானியங்கி மெட்டாடேட்டா புதுப்பிப்பு';

  @override
  String get adminLibRefreshNever => 'ஒருபோதும் இல்லை';

  @override
  String get adminLibDefault => 'இயல்பு';

  @override
  String get adminLibDisplayTitle => 'காட்சி';

  @override
  String get adminLibDisplaySection => 'நூலகக் காட்சி';

  @override
  String get adminLibFolderView =>
      'எளிய மீடியா கோப்புறைகளைக் காட்ட கோப்புறைக் காட்சியைக் காட்டு';

  @override
  String get adminLibSpecialsInSeasons =>
      'சிறப்பு அத்தியாயங்களை அவை ஒளிபரப்பான சீசன்களுக்குள் காட்டு';

  @override
  String get adminLibGroupMovies => 'திரைப்படங்களைத் தொகுப்புகளாகக் குழுவாக்கு';

  @override
  String get adminLibGroupShows => 'நிகழ்ச்சிகளைத் தொகுப்புகளாகக் குழுவாக்கு';

  @override
  String get adminLibExternalSuggestions =>
      'பரிந்துரைகளில் வெளிப்புற உள்ளடக்கத்தைக் காட்டு';

  @override
  String get adminLibDateAddedSection => 'சேர்க்கப்பட்ட தேதி நடத்தை';

  @override
  String get adminLibDateAddedLabel =>
      'சேர்க்கப்பட்ட தேதியை இதிலிருந்து பயன்படுத்து';

  @override
  String get adminLibDateAddedImport => 'நூலகத்தில் ஸ்கேன் செய்யப்பட்ட தேதி';

  @override
  String get adminLibDateAddedFile => 'கோப்பு உருவாக்கப்பட்ட தேதி';

  @override
  String get adminLibMetadataTitle => 'மெட்டாடேட்டா மற்றும் படங்கள்';

  @override
  String get adminLibMetadataLangSection => 'விருப்பமான மெட்டாடேட்டா மொழி';

  @override
  String get adminLibChaptersSection => 'அத்தியாயங்கள்';

  @override
  String get adminLibDummyChapterDuration =>
      'போலி அத்தியாய கால அளவு (வினாடிகள்)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'அத்தியாயங்கள் இல்லாத மீடியாவுக்கு உருவாக்கப்படும் அத்தியாயங்களின் நீளம். முடக்க 0 என அமைக்கவும்.';

  @override
  String get adminLibChapterImageResolution => 'அத்தியாயப் படத் தெளிவுத்திறன்';

  @override
  String get adminLibNfoTitle => 'NFO அமைப்புகள்';

  @override
  String get adminLibNfoHelp =>
      'NFO மெட்டாடேட்டா Kodi மற்றும் அது போன்ற கிளையண்டுகளுடன் இணக்கமானது. NFO மெட்டாடேட்டாவைச் சேமிக்கும் எல்லா நூலகங்களுக்கும் இந்த அமைப்புகள் பொருந்தும்.';

  @override
  String get adminLibKodiUser =>
      'NFO கோப்புகளில் பார்த்த தரவைச் சேமிக்க வேண்டிய பயனர்';

  @override
  String get adminLibSaveImagePaths =>
      'NFO கோப்புகளுக்குள் படப் பாதைகளைச் சேமி';

  @override
  String get adminLibPathSubstitution =>
      'NFO படப் பாதைகளுக்கு பாதை மாற்றீட்டை இயக்கு';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart படங்களை extrathumbs கோப்புறைக்கு நகலெடு';

  @override
  String get adminLibNone => 'எதுவுமில்லை';

  @override
  String adminLibRefreshDays(int days) {
    return '$days நாட்கள்';
  }

  @override
  String get adminLibEmbeddedTitles => 'உள்ளமைந்த தலைப்புகளைப் பயன்படுத்து';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'கூடுதல் அம்சங்களுக்கு உள்ளமைந்த தலைப்புகளைப் பயன்படுத்து';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'உள்ளமைந்த அத்தியாயத் தகவலைப் பயன்படுத்து';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'உள்ளமைந்த வசன வரிகளை அனுமதி';

  @override
  String get adminLibEmbeddedAllowAll => 'அனைத்தையும் அனுமதி';

  @override
  String get adminLibEmbeddedAllowText => 'உரை மட்டும்';

  @override
  String get adminLibEmbeddedAllowImage => 'படம் மட்டும்';

  @override
  String get adminLibEmbeddedAllowNone => 'எதுவுமில்லை';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'உள்ளமைந்த வசன வரிகள் இருந்தால் பதிவிறக்கத்தைத் தவிர்';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ஆடியோ தடம் பதிவிறக்க மொழியுடன் பொருந்தினால் பதிவிறக்கத்தைத் தவிர்';

  @override
  String get adminLibRequirePerfectMatch =>
      'வசன வரி முழுமையாகப் பொருந்த வேண்டும்';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'வசன வரிகளை மீடியா கோப்புறைகளில் சேமி';

  @override
  String get adminLibChapterImageExtraction =>
      'அத்தியாயப் படங்களைப் பிரித்தெடு';

  @override
  String get adminLibChapterImagesDuringScan =>
      'நூலக ஸ்கேனின்போது அத்தியாயப் படங்களைப் பிரித்தெடு';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay படப் பிரித்தெடுத்தலை இயக்கு';

  @override
  String get adminLibTrickplayDuringScan =>
      'நூலக ஸ்கேனின்போது Trickplay படங்களைப் பிரித்தெடு';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay படங்களை மீடியா கோப்புறைகளில் சேமி';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'பல கோப்புறைகளில் பரவியுள்ள தொடர்களைத் தானாக இணை';

  @override
  String get adminLibSeasonZeroName => 'பூஜ்ஜிய சீசன் காட்சிப் பெயர்';

  @override
  String get adminLibLufsScan => 'ஆடியோ சீரமைப்புக்கான LUFS ஸ்கேனை இயக்கு';

  @override
  String get adminLibPreferNonstandardArtist =>
      'தரமற்ற கலைஞர்கள் குறிச்சொல்லை விரும்பு';

  @override
  String get adminLibAutoAddToCollection =>
      'திரைப்படங்களைத் தொகுப்புகளில் தானாகச் சேர்';

  @override
  String get adminLibraryNameRequired => 'நூலகத்தின் பெயர் தேவை';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'நூலகத்தை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminLibraryName => 'நூலகத்தின் பெயர்';

  @override
  String get adminSelectedPaths => 'தேர்ந்தெடுக்கப்பட்ட பாதைகள்:';

  @override
  String get adminCreateLibrary => 'நூலகத்தை உருவாக்கவும்';

  @override
  String get paths => 'பாதைகள்:';

  @override
  String get adminDisableUser => 'பயனரை முடக்கு';

  @override
  String get adminEnableUser => 'பயனரை இயக்கு';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name ஐ முடக்கவா? அவரால் உள்நுழைய முடியாது.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name ஐ இயக்கவா? அவர் மீண்டும் உள்நுழைய முடியும்.';
  }

  @override
  String adminUserDisabled(String name) {
    return '\"$name\" பயனர் முடக்கப்பட்டார்';
  }

  @override
  String adminUserEnabled(String name) {
    return '\"$name\" பயனர் இயக்கப்பட்டார்';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'பயனர் கொள்கையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminUsersLoadFailed => 'பயனர்களை ஏற்றுவதில் தோல்வி';

  @override
  String get adminSearchUsers => 'பயனர்களைத் தேடுங்கள்';

  @override
  String get adminEditUser => 'பயனரைத் திருத்து';

  @override
  String get adminAddUser => 'பயனரைச் சேர்க்கவும்';

  @override
  String adminUserCreateFailed(String error) {
    return 'பயனரை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminCreateUser => 'பயனரை உருவாக்கவும்';

  @override
  String get adminPasswordOptional => 'கடவுச்சொல் (விரும்பினால்)';

  @override
  String get adminUsernameRequired => 'பயனர் பெயர் காலியாக இருக்கக்கூடாது';

  @override
  String adminSaveFailed(String error) {
    return 'சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminPasswordsMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String adminFailed(String error) {
    return 'தோல்வி: $error';
  }

  @override
  String get adminUserLoadFailed => 'பயனரை ஏற்ற முடியவில்லை';

  @override
  String get adminDeleteUser => 'பயனரை நீக்கு';

  @override
  String get admin => 'நிர்வாகி';

  @override
  String get adminFullAccessWarning =>
      'நிர்வாகிகளுக்கு சேவையகத்திற்கான முழுமையான அணுகல் உள்ளது. எச்சரிக்கையுடன் வழங்கவும்.';

  @override
  String get administrator => 'நிர்வாகி';

  @override
  String get adminHiddenUser => 'மறைக்கப்பட்ட பயனர்';

  @override
  String get adminAllowMediaPlayback => 'மீடியா பிளேபேக்கை அனுமதிக்கவும்';

  @override
  String get adminAllowAudioTranscoding =>
      'ஆடியோ டிரான்ஸ்கோடிங்கை அனுமதிக்கவும்';

  @override
  String get adminAllowVideoTranscoding =>
      'வீடியோ டிரான்ஸ்கோடிங்கை அனுமதிக்கவும்';

  @override
  String get adminAllowRemuxing => 'ரீமக்ஸ் செய்வதை அனுமதிக்கவும்';

  @override
  String get adminForceRemoteTranscoding =>
      'ரிமோட் சோர்ஸ் டிரான்ஸ்கோடிங்கை கட்டாயப்படுத்தவும்';

  @override
  String get adminAllowContentDownloading =>
      'உள்ளடக்கத்தைப் பதிவிறக்க அனுமதிக்கவும்';

  @override
  String get adminAllowPublicSharing => 'பொதுப் பகிர்வை அனுமதிக்கவும்';

  @override
  String get adminAllowRemoteControl =>
      'பிற பயனர்களின் ரிமோட் கண்ட்ரோலை அனுமதிக்கவும்';

  @override
  String get adminAllowSharedDeviceControl =>
      'பகிரப்பட்ட சாதனக் கட்டுப்பாட்டை அனுமதிக்கவும்';

  @override
  String get adminAllowRemoteAccess => 'தொலைநிலை அணுகலை அனுமதிக்கவும்';

  @override
  String get adminLeaveEmptyNoLimit => 'வரம்பு இல்லாமல் காலியாக விடவும்';

  @override
  String get adminMaxActiveSessions => 'அதிகபட்ச செயலில் அமர்வுகள்';

  @override
  String get adminAllowLiveTvAccess => 'நேரடி டிவி அணுகலை அனுமதிக்கவும்';

  @override
  String get adminAllowLiveTvManagement =>
      'நேரலை டிவி நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminAllowCollectionManagement =>
      'சேகரிப்பு நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminAllowSubtitleManagement => 'வசன நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminAllowLyricManagement => 'பாடல் நிர்வாகத்தை அனுமதிக்கவும்';

  @override
  String get adminEnableAllLibraryAccess =>
      'அனைத்து நூலகங்களுக்கும் அணுகலை இயக்கவும்';

  @override
  String get adminChangePassword => 'கடவுச்சொல்லை மாற்றவும்';

  @override
  String get adminNewPassword => 'புதிய கடவுச்சொல்';

  @override
  String get adminConfirmPassword => 'கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get adminSetPassword => 'கடவுச்சொல்லை அமைக்கவும்';

  @override
  String get adminResetPassword => 'கடவுச்சொல்லை மீட்டமைக்கவும்';

  @override
  String get adminPasswordReset => 'கடவுச்சொல் மீட்டமைப்பு';

  @override
  String get adminPasswordUpdated => 'கடவுச்சொல் புதுப்பிக்கப்பட்டது';

  @override
  String get adminUserSettings => 'பயனர் அமைப்புகள்';

  @override
  String get adminLibraryAccess => 'நூலக அணுகல்';

  @override
  String get adminEnableAllDevices => 'எல்லா சாதனங்களுக்கும் அணுகலை இயக்கவும்';

  @override
  String get adminEnableAllChannels => 'எல்லா சேனல்களுக்கும் அணுகலை இயக்கவும்';

  @override
  String get adminParentalControl => 'பெற்றோர் கட்டுப்பாடு';

  @override
  String get adminMaxParentalRating =>
      'அனுமதிக்கப்பட்ட அதிகபட்ச பெற்றோர் மதிப்பீடு';

  @override
  String get adminMaxParentalRatingHint =>
      'அதிக மதிப்பீடு கொண்ட உள்ளடக்கம் இந்தப் பயனரிடமிருந்து மறைக்கப்படும்.';

  @override
  String get adminParentalRatingNone => 'எதுவுமில்லை';

  @override
  String get adminBlockUnratedItems =>
      'மதிப்பீட்டுத் தகவல் இல்லாத அல்லது அடையாளம் காணப்படாத உருப்படிகளைத் தடு';

  @override
  String get adminUnratedBook => 'புத்தகங்கள்';

  @override
  String get adminUnratedChannelContent => 'சேனல்கள்';

  @override
  String get adminUnratedLiveTvChannel => 'நேரலை டிவி';

  @override
  String get adminUnratedMovie => 'திரைப்படங்கள்';

  @override
  String get adminUnratedMusic => 'இசை';

  @override
  String get adminUnratedTrailer => 'டிரெய்லர்கள்';

  @override
  String get adminUnratedSeries => 'நிகழ்ச்சிகள்';

  @override
  String get adminAccessSchedules => 'அணுகல் அட்டவணைகள்';

  @override
  String get adminAccessSchedulesHint =>
      'கீழே உள்ள திட்டமிட்ட நேரங்களில் மட்டும் அணுகலை அனுமதிக்கும். அட்டவணை எதுவும் அமைக்கப்படாதபோது நாள் முழுவதும் அணுகல் அனுமதிக்கப்படும்.';

  @override
  String get adminAddSchedule => 'அட்டவணையைச் சேர்';

  @override
  String get adminScheduleDay => 'நாள்';

  @override
  String get adminScheduleStart => 'தொடக்கம்';

  @override
  String get adminScheduleEnd => 'முடிவு';

  @override
  String get adminDayEveryday => 'தினமும்';

  @override
  String get adminDayWeekday => 'வார நாள்';

  @override
  String get adminDayWeekend => 'வார இறுதி';

  @override
  String get adminDaySunday => 'ஞாயிறு';

  @override
  String get adminDayMonday => 'திங்கள்';

  @override
  String get adminDayTuesday => 'செவ்வாய்';

  @override
  String get adminDayWednesday => 'புதன்';

  @override
  String get adminDayThursday => 'வியாழன்';

  @override
  String get adminDayFriday => 'வெள்ளி';

  @override
  String get adminDaySaturday => 'சனி';

  @override
  String get adminAllowedTags => 'அனுமதிக்கப்பட்ட குறிச்சொற்கள்';

  @override
  String get adminAllowedTagsHint =>
      'இந்தக் குறிச்சொற்கள் கொண்ட உள்ளடக்கம் மட்டுமே காட்டப்படும். அனைத்தையும் அனுமதிக்க காலியாக விடவும்.';

  @override
  String get adminBlockedTags => 'தடுக்கப்பட்ட குறிச்சொற்கள்';

  @override
  String get adminBlockedTagsHint =>
      'இந்தக் குறிச்சொற்கள் கொண்ட உள்ளடக்கம் இந்தப் பயனரிடமிருந்து மறைக்கப்படும்.';

  @override
  String get adminAddTag => 'குறிச்சொல்லைச் சேர்';

  @override
  String get adminAuthProvider => 'அங்கீகார வழங்குநர்';

  @override
  String get adminPasswordResetProvider => 'கடவுச்சொல் மீட்டமைப்பு வழங்குநர்';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'பூட்டுவதற்கு முன் அதிகபட்ச தோல்வியுற்ற உள்நுழைவு முயற்சிகள்';

  @override
  String get adminLoginAttemptsHint =>
      'இயல்புநிலைக்கு 0 எனவும், பூட்டுதலை முடக்க -1 எனவும் அமைக்கவும்.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay அணுகல்';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'குழுக்களை உருவாக்கவும் சேரவும் அனுமதி';

  @override
  String get adminSyncPlayJoin => 'குழுக்களில் சேர அனுமதி';

  @override
  String get adminSyncPlayNone => 'அணுகல் இல்லை';

  @override
  String get adminContentDeletionFolders =>
      'இதிலிருந்து உள்ளடக்க நீக்கத்தை அனுமதி';

  @override
  String get adminResetPasswordWarning =>
      'இது கடவுச்சொல்லை நீக்கிவிடும். கடவுச்சொல் இல்லாமல் பயனர் உள்நுழைய முடியும்.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'சர்வர் HTTP $status ஐத் திருப்பியது';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name ஐ நிச்சயமாக நீக்க வேண்டுமா?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" பயனர் நீக்கப்பட்டார்';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'பயனரை நீக்க முடியவில்லை: $error';
  }

  @override
  String get adminCreateApiKey => 'API விசையை உருவாக்கவும்';

  @override
  String get adminAppName => 'பயன்பாட்டின் பெயர்';

  @override
  String get adminApiKeyCreated => 'API விசை உருவாக்கப்பட்டது';

  @override
  String get adminApiKeyCreatedNoToken =>
      'விசை வெற்றிகரமாக உருவாக்கப்பட்டது. சர்வர் டோக்கனை திருப்பி தரவில்லை. சேவையக API விசைகளைச் சரிபார்க்கவும்.';

  @override
  String get adminKeyCopied => 'கிளிப்போர்டுக்கு விசை நகலெடுக்கப்பட்டது';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'விசையை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminKeyTokenMissing => 'சர்வர் பதிலில் முக்கிய டோக்கன் இல்லை';

  @override
  String get adminRevokeApiKey => 'API விசையை ரத்துசெய்';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name க்கான விசையைத் திரும்பப் பெறவா?';
  }

  @override
  String get adminApiKeyRevoked => 'API விசை திரும்பப் பெறப்பட்டது';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'விசையைத் திரும்பப் பெற முடியவில்லை: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API விசைகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminApiKeysTitle => 'API விசைகள்';

  @override
  String get adminCreateKey => 'விசையை உருவாக்கவும்';

  @override
  String get adminNoApiKeys => 'API விசைகள் எதுவும் இல்லை';

  @override
  String get adminUnknownApp => 'தெரியாத ஆப்';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'டோக்கன்: $token\\nஉருவாக்கப்பட்டது: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'காப்புப்பிரதி உருவாக்கு';

  @override
  String get adminBackupDatabase => 'தரவுத்தளம்';

  @override
  String get adminBackupDatabaseAlways => 'எப்போதும் சேர்க்கப்படும்';

  @override
  String get adminBackupMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminBackupSubtitles => 'வசன வரிகள்';

  @override
  String get adminBackupTrickplay => 'Trickplay படங்கள்';

  @override
  String get adminCreatingBackup => 'காப்புப்பிரதியை உருவாக்குகிறது...';

  @override
  String get adminBackupCreated => 'காப்புப்பிரதி வெற்றிகரமாக உருவாக்கப்பட்டது';

  @override
  String adminBackupCreateFailed(String error) {
    return 'காப்புப்பிரதியை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get adminBackupPathMissing => 'சேவையக பதிலில் காப்புப் பாதை இல்லை';

  @override
  String adminBackupManifest(String name) {
    return 'மேனிஃபெஸ்ட்: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'மேனிஃபெஸ்டை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminConfirmRestore => 'மீட்டமைப்பை உறுதிப்படுத்தவும்';

  @override
  String get adminRestoringBackup => 'காப்புப்பிரதியை மீட்டெடுக்கிறது...';

  @override
  String adminRestoreFailed(String error) {
    return 'காப்புப்பிரதியை மீட்டெடுக்க முடியவில்லை: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'காப்புப்பிரதிகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminCreateBackup => 'காப்புப்பிரதியை உருவாக்கவும்';

  @override
  String get adminNoBackups => 'காப்புப்பிரதிகள் எதுவும் இல்லை';

  @override
  String get adminViewDetails => 'விவரங்களைக் காண்க';

  @override
  String get restore => 'மீட்டமை';

  @override
  String get adminLogsLoadFailed => 'சர்வர் பதிவுகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoLogFiles => 'பதிவு கோப்புகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get adminLogCopied => 'பதிவு கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது';

  @override
  String get adminSaveLogFile => 'பதிவு கோப்பை சேமிக்கவும்';

  @override
  String adminSavedTo(String path) {
    return '$path இல் சேமிக்கப்பட்டது';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'கோப்பைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName ஐ ஏற்ற முடியவில்லை';
  }

  @override
  String get adminSearchInLog => 'பதிவில் தேடவும்';

  @override
  String get adminNoMatchingLines => 'பொருந்தக்கூடிய கோடுகள் இல்லை';

  @override
  String adminTasksLoadFailed(String error) {
    return 'பணிகளை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoScheduledTasks => 'திட்டமிடப்பட்ட பணிகள் எதுவும் இல்லை';

  @override
  String get adminNoTasksMatchFilter =>
      'தற்போதைய வடிப்பானுடன் எந்தப் பணியும் பொருந்தவில்லை';

  @override
  String adminTaskStartFailed(String error) {
    return 'பணியைத் தொடங்க முடியவில்லை: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'பணியை நிறுத்த முடியவில்லை: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'பணியை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminRunNow => 'இப்போது இயக்கவும்';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'தூண்டியை அகற்ற முடியவில்லை: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'தூண்டியைச் சேர்க்க முடியவில்லை: $error';
  }

  @override
  String get adminLastExecution => 'கடைசி மரணதண்டனை';

  @override
  String get adminTriggers => 'தூண்டுகிறது';

  @override
  String get adminAddTrigger => 'தூண்டுதலைச் சேர்க்கவும்';

  @override
  String get adminNoTriggers => 'தூண்டுதல்கள் எதுவும் உள்ளமைக்கப்படவில்லை';

  @override
  String get adminTriggerType => 'தூண்டுதல் வகை';

  @override
  String get adminNoLimit => 'வரம்பு இல்லை';

  @override
  String adminHours(String hours) {
    return '$hours மணி நேரம்';
  }

  @override
  String get adminDayOfWeek => 'வாரத்தின் நாள்';

  @override
  String get adminSearchPlugins => 'செருகுநிரல்களைத் தேடு...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'செருகுநிரலை மாற்ற முடியவில்லை: $error';
  }

  @override
  String get adminUninstallPlugin => 'செருகுநிரலை நிறுவல் நீக்கவும்';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '\"$name\" ஐ நிச்சயமாக நிறுவல் நீக்க வேண்டுமா?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'செருகுநிரலை நிறுவல் நீக்க முடியவில்லை: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'தொகுப்பை நிறுவ முடியவில்லை: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'புதுப்பிப்பை நிறுவ முடியவில்லை: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'செருகுநிரல்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'உங்கள் தேடலுடன் எந்த செருகுநிரல்களும் பொருந்தவில்லை';

  @override
  String get adminNoPluginsInstalled =>
      'செருகுநிரல்கள் எதுவும் நிறுவப்படவில்லை';

  @override
  String adminInstallUpdate(String version) {
    return 'புதுப்பிப்பை நிறுவு (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'பட்டியலை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'உங்கள் தேடலுக்குப் பொருத்தமான தொகுப்புகள் எதுவும் இல்லை';

  @override
  String get adminNoPackagesAvailable => 'தொகுப்புகள் இல்லை';

  @override
  String get adminExperimentalIntegration => 'பரிசோதனை ஒருங்கிணைப்பு';

  @override
  String get adminExperimentalWarning =>
      'செருகுநிரல் அமைப்புகளின் ஒருங்கிணைப்பு இன்னும் சோதனை நிலையில் உள்ளது. சில அமைப்புகளின் பக்கங்கள் சரியாக வழங்கப்படாமல் இருக்கலாம்.';

  @override
  String get continueAction => 'தொடரவும்';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'சர்வர் மறுதொடக்கத்திற்குப் பிறகு \"$name\" அகற்றப்படும்';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'நிறுவல் நீக்க முடியவில்லை: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" ஐ v$version க்குப் புதுப்பிக்கிறது...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'செருகுநிரலை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminPluginNotFound => 'செருகுநிரல் கிடைக்கவில்லை';

  @override
  String adminPluginVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get adminEnablePlugin => 'செருகுநிரலை இயக்கு';

  @override
  String get adminPluginSettingsPage => 'செருகுநிரல் அமைப்புகள் பக்கம்';

  @override
  String get adminRevisionHistory => 'மீள்பார்வை வரலாறு';

  @override
  String get adminNoChangelog => 'சேஞ்ச்லாக் கிடைக்கவில்லை.';

  @override
  String get adminRemoveRepository => 'களஞ்சியத்தை அகற்று';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '\"$name\" ஐ நிச்சயமாக அகற்ற வேண்டுமா?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'களஞ்சியங்களைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'களஞ்சியங்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminRepositoryNameHint => 'எ.கா. Jellyfin நிலையானது';

  @override
  String get adminRepositoryUrl => 'களஞ்சிய URL';

  @override
  String get adminAddEntry => 'உள்ளீட்டைச் சேர்க்கவும்';

  @override
  String get adminInvalidUrl => 'தவறான URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'செருகுநிரல் அமைப்புகளை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ஐத் திறக்க முடியவில்லை';
  }

  @override
  String get adminOpenInBrowser => 'உலாவியில் திறக்கவும்';

  @override
  String get adminOpenExternally => 'வெளிப்புறமாக திறக்கவும்';

  @override
  String get adminGeneralSettings => 'பொது அமைப்புகள்';

  @override
  String get adminServerName => 'சர்வர் பெயர்';

  @override
  String get adminPreferredMetadataCountry => 'விருப்பமான மெட்டாடேட்டா நாடு';

  @override
  String get adminCachePath => 'கேச் பாதை';

  @override
  String get adminMetadataPath => 'மெட்டாடேட்டா பாதை';

  @override
  String get adminLibraryScanConcurrency => 'லைப்ரரி ஸ்கேன் ஒத்திசைவு';

  @override
  String get adminParallelImageEncodingLimit => 'இணையான பட குறியாக்க வரம்பு';

  @override
  String get adminSlowResponseThreshold => 'மெதுவான மறுமொழி வரம்பு (மிவி)';

  @override
  String get adminBrandingLoadFailed =>
      'பிராண்டிங் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminLoginDisclaimer => 'உள்நுழைவு மறுப்பு';

  @override
  String get adminLoginDisclaimerHint =>
      'உள்நுழைவு படிவத்தின் கீழே HTML காட்டப்படும்';

  @override
  String get adminCustomCss => 'தனிப்பயன் CSS';

  @override
  String get adminCustomCssHint =>
      'தனிப்பயன் CSS இணைய இடைமுகத்தில் பயன்படுத்தப்பட்டது';

  @override
  String get adminEnableSplashScreen => 'ஸ்பிளாஸ் திரையை இயக்கவும்';

  @override
  String get adminStreamingLoadFailed =>
      'ஸ்ட்ரீமிங் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminStreamingDescription =>
      'தொலைநிலை இணைப்புகளுக்கு உலகளாவிய ஸ்ட்ரீமிங் பிட்ரேட் வரம்புகளை அமைக்கவும்.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'ரிமோட் கிளையன்ட் பிட்ரேட் வரம்பு (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'வரம்பற்றதாக காலியாக அல்லது 0 ஐ விடவும்';

  @override
  String get adminPlaybackLoadFailed => 'பின்னணி அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminHardwareAcceleration => 'வன்பொருள் முடுக்கம்';

  @override
  String get adminVaapiDevice => 'VA-API சாதனம்';

  @override
  String get adminEnableHardwareEncoding => 'வன்பொருள் குறியாக்கத்தை இயக்கு';

  @override
  String get adminEnableHardwareDecoding => 'வன்பொருள் டிகோடிங்கை இயக்கு:';

  @override
  String get adminEncodingThreads => 'என்கோடிங் நூல்கள்';

  @override
  String get adminAutomatic => '0 = தானியங்கி';

  @override
  String get adminTranscodingTempPath => 'டிரான்ஸ்கோடிங் டெம்ப் பாதை';

  @override
  String get adminEnableFallbackFont => 'ஃபால்பேக் எழுத்துருவை இயக்கு';

  @override
  String get adminFallbackFontPath => 'ஃபால்பேக் எழுத்துரு பாதை';

  @override
  String get adminAllowSegmentDeletion => 'பிரிவை நீக்க அனுமதி';

  @override
  String get adminSegmentKeepSeconds => 'பிரிவு வைத்திருத்தல் (வினாடிகள்)';

  @override
  String get adminThrottleBuffering => 'த்ரோட்டில் பஃபரிங்';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay அமைப்புகளை ஏற்ற முடியவில்லை';

  @override
  String get adminEnableHardwareAcceleration => 'வன்பொருள் முடுக்கத்தை இயக்கு';

  @override
  String get adminEnableKeyFrameExtraction =>
      'விசை சட்டத்தை மட்டும் பிரித்தெடுப்பதை இயக்கு';

  @override
  String get adminKeyFrameSubtitle => 'வேகமான ஆனால் குறைவான துல்லியம்';

  @override
  String get adminScanBehavior => 'ஸ்கேன் நடத்தை';

  @override
  String get adminProcessPriority => 'செயல்முறை முன்னுரிமை';

  @override
  String get adminImageSettings => 'பட அமைப்புகள்';

  @override
  String get adminIntervalMs => 'இடைவெளி (மிவி)';

  @override
  String get adminCaptureFrameSubtitle =>
      'பிரேம்களை எவ்வளவு அடிக்கடி பிடிக்க வேண்டும்';

  @override
  String get adminWidthResolutions => 'அகலத் தீர்மானங்கள்';

  @override
  String get adminTileWidth => 'ஓடு அகலம்';

  @override
  String get adminTileHeight => 'ஓடு உயரம்';

  @override
  String get adminQualitySubtitle =>
      'குறைந்த மதிப்புகள் = சிறந்த தரம், பெரிய கோப்புகள்';

  @override
  String get adminProcessThreads => 'செயல்முறை நூல்கள்';

  @override
  String get adminResumeLoadFailed => 'ரெஸ்யூம் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminResumeDescription =>
      'உள்ளடக்கம் பகுதியளவு விளையாடியதாக அல்லது முழுமையாக இயக்கப்பட்டதாக எப்போது குறிக்கப்பட வேண்டும் என்பதை உள்ளமைக்கவும்.';

  @override
  String get adminMinResumePercentage => 'குறைந்தபட்ச விண்ணப்பம் சதவீதம்';

  @override
  String get adminMinResumeSubtitle =>
      'முன்னேற்றத்தைச் சேமிக்க, உள்ளடக்கம் இந்த சதவீதத்தைத் தாண்டி விளையாட வேண்டும்';

  @override
  String get adminMaxResumePercentage => 'அதிகபட்ச ரெஸ்யூம் சதவீதம்';

  @override
  String get adminMaxResumeSubtitle =>
      'இந்த சதவீதத்திற்குப் பிறகு உள்ளடக்கம் முழுமையாக விளையாடியதாகக் கருதப்படுகிறது';

  @override
  String get adminMinResumeDuration => 'குறைந்தபட்ச விண்ணப்ப காலம் (வினாடிகள்)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'இதை விடக் குறைவான பொருட்களை மீண்டும் தொடங்க முடியாது';

  @override
  String get adminMinAudiobookResume =>
      'குறைந்தபட்ச ஆடியோபுக் ரெஸ்யூம் சதவீதம்';

  @override
  String get adminMaxAudiobookResume => 'அதிகபட்ச ஆடியோபுக் ரெஸ்யூம் சதவீதம்';

  @override
  String get adminNetworkingLoadFailed =>
      'நெட்வொர்க்கிங் அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNetworkingWarning =>
      'நெட்வொர்க்கிங் அமைப்புகளில் மாற்றங்களுக்கு சர்வர் மறுதொடக்கம் தேவைப்படலாம்.';

  @override
  String get adminEnableRemoteAccess => 'தொலைநிலை அணுகலை இயக்கு';

  @override
  String get ports => 'துறைமுகங்கள்';

  @override
  String get adminHttpPort => 'HTTP போர்ட்';

  @override
  String get adminHttpsPort => 'HTTPS போர்ட்';

  @override
  String get adminPublicHttpsPort => 'பொது HTTPS போர்ட்';

  @override
  String get adminBaseUrl => 'அடிப்படை URL';

  @override
  String get adminBaseUrlHint => 'எ.கா. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS ஐ இயக்கவும்';

  @override
  String get adminLocalNetwork => 'உள்ளூர் நெட்வொர்க்';

  @override
  String get adminLocalNetworkAddresses => 'உள்ளூர் நெட்வொர்க் முகவரிகள்';

  @override
  String get adminKnownProxies => 'அறியப்பட்ட பிரதிநிதிகள்';

  @override
  String get adminRemoteIpFilter => 'ரிமோட் ஐபி வடிகட்டி';

  @override
  String get adminRemoteIpFilterEntries => 'ரிமோட் ஐபி வடிகட்டி';

  @override
  String get adminCertificatePath => 'சான்றிதழ் பாதை';

  @override
  String get whitelist => 'ஏற்புப்பட்டியல்';

  @override
  String get blacklist => 'தடுப்புப்பட்டியல்';

  @override
  String get notSet => 'அமைக்கப்படவில்லை';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'மெட்டாடேட்டாவை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminRefreshMetadata => 'மெட்டாடேட்டாவைப் புதுப்பிக்கவும்';

  @override
  String get recursive => 'சுழல்நிலை';

  @override
  String get adminReplaceAllMetadata => 'அனைத்து மெட்டாடேட்டாவையும் மாற்றவும்';

  @override
  String get adminMetadataRefreshRequested =>
      'மெட்டாடேட்டா புதுப்பித்தல் கோரப்பட்டது';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'மெட்டாடேட்டாவைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminNoRemoteMatches => 'ரிமோட் பொருத்தங்கள் எதுவும் இல்லை';

  @override
  String get adminRemoteResults => 'தொலைநிலை முடிவுகள்';

  @override
  String get adminRemoteMetadataApplied =>
      'தொலைநிலை மெட்டாடேட்டா பயன்படுத்தப்பட்டது';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'தொலைநிலைத் தேடல் தோல்வியடைந்தது: $error';
  }

  @override
  String get adminUpdateContentType => 'உள்ளடக்க வகையைப் புதுப்பிக்கவும்';

  @override
  String get adminContentType => 'உள்ளடக்க வகை';

  @override
  String get adminContentTypeUpdated => 'உள்ளடக்க வகை புதுப்பிக்கப்பட்டது';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'உள்ளடக்க வகையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'மெட்டாடேட்டா எடிட்டரை ஏற்றுவதில் தோல்வி';

  @override
  String get adminNoPeopleEntries => 'மக்கள் உள்ளீடுகள் இல்லை';

  @override
  String get adminNoExternalIds => 'வெளிப்புற அடையாளங்கள் எதுவும் இல்லை';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType படம் புதுப்பிக்கப்பட்டது';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'படத்தைப் பதிவிறக்க முடியவில்லை: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'ஆதரிக்கப்படாத பட வடிவம்';

  @override
  String get adminImageReadFailed =>
      'தேர்ந்தெடுக்கப்பட்ட படத்தைப் படிக்க முடியவில்லை';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType படம் பதிவேற்றப்பட்டது';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'படத்தைப் பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType படத்தை நீக்கு';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType படம் நீக்கப்பட்டது';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'படத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String get adminAllProviders => 'அனைத்து வழங்குநர்கள்';

  @override
  String get adminNoRemoteImages => 'தொலை படங்கள் எதுவும் இல்லை';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'டியூனர் கண்டுபிடிப்பு தோல்வியடைந்தது: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U டியூனர்';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'கோப்பு அல்லது URL';

  @override
  String get adminTunerIpAddress => 'டியூனர் IP முகவரி';

  @override
  String get adminTunerFriendlyName => 'எளிய பெயர்';

  @override
  String get adminTunerUserAgent => 'பயனர் ஏஜென்ட்';

  @override
  String get adminTunerCount => 'ஒரே நேரத்தில் இணைப்பு வரம்பு';

  @override
  String get adminTunerCountHelp =>
      'டியூனர் ஒரே நேரத்தில் அனுமதிக்கும் அதிகபட்ச ஸ்ட்ரீம்களின் எண்ணிக்கை. வரம்பின்றி இருக்க 0 என அமைக்கவும்.';

  @override
  String get adminTunerFallbackBitrate => 'மாற்று அதிகபட்ச ஸ்ட்ரீமிங் பிட்ரேட்';

  @override
  String get adminTunerImportFavoritesOnly =>
      'பிடித்த சேனல்களை மட்டும் இறக்குமதி செய்';

  @override
  String get adminTunerAllowHwTranscoding =>
      'வன்பொருள் டிரான்ஸ்கோடிங்கை அனுமதி';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 டிரான்ஸ்கோடிங் கண்டெய்னரை அனுமதி';

  @override
  String get adminTunerAllowStreamSharing => 'ஸ்ட்ரீம் பகிர்வை அனுமதி';

  @override
  String get adminTunerEnableStreamLooping => 'ஸ்ட்ரீம் லூப்பிங்கை இயக்கு';

  @override
  String get adminTunerIgnoreDts => 'DTS ஐப் புறக்கணி';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'உள்ளீட்டை நேட்டிவ் ஃபிரேம் ரேட்டில் படி';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'கோப்பு அல்லது URL';

  @override
  String get adminXmltvMoviePrefix => 'திரைப்பட முன்னொட்டு';

  @override
  String get adminXmltvMovieCategories => 'திரைப்பட வகைகள்';

  @override
  String get adminXmltvCategoriesHelp =>
      'பல வகைகளைச் செங்குத்துக் கோட்டால் பிரிக்கவும்.';

  @override
  String get adminXmltvKidsCategories => 'குழந்தைகள் வகைகள்';

  @override
  String get adminXmltvNewsCategories => 'செய்தி வகைகள்';

  @override
  String get adminXmltvSportsCategories => 'விளையாட்டு வகைகள்';

  @override
  String get adminSdUsername => 'பயனர் பெயர்';

  @override
  String get adminSdPassword => 'கடவுச்சொல்';

  @override
  String get adminSdCountry => 'நாடு';

  @override
  String get adminSdCountrySelect => 'ஒரு நாட்டைத் தேர்ந்தெடுக்கவும்';

  @override
  String get adminSdPostalCode => 'அஞ்சல் குறியீடு';

  @override
  String get adminEnableAllTuners => 'எல்லா டியூனர்களையும் இயக்கு';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'டியூனரை அகற்ற முடியவில்லை: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'வழங்குநரை அகற்ற முடியவில்லை: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'தொடர் பதிவு பாதை';

  @override
  String get adminMovieRecordingPath => 'திரைப்படப் பதிவுப் பாதை';

  @override
  String get adminGuideDaysAuto => 'தானியங்கி';

  @override
  String get adminRecordingPostProcessor =>
      'பிந்தைய செயலாக்கப் பயன்பாட்டுப் பாதை';

  @override
  String get adminRecordingPostProcessorArgs => 'பிந்தைய செயலாக்கி அளபுருக்கள்';

  @override
  String get adminSaveRecordingNfo => 'பதிவின் NFO மெட்டாடேட்டாவைச் சேமி';

  @override
  String get adminSaveRecordingImages => 'பதிவின் படங்களைச் சேமி';

  @override
  String get adminLiveTvSectionPaths => 'பதிவுப் பாதைகள்';

  @override
  String get adminLiveTvSectionPostProcessing => 'பிந்தைய செயலாக்கம்';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'அமைப்புகளைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'நேரலை டிவி நிர்வாகத்தை ஏற்றுவதில் தோல்வி';

  @override
  String get adminTunerDevices => 'ட்யூனர் சாதனங்கள்';

  @override
  String get adminNoTunerHosts =>
      'ட்யூனர் ஹோஸ்ட்கள் எதுவும் உள்ளமைக்கப்படவில்லை';

  @override
  String get adminGuideProviders => 'வழிகாட்டி வழங்குநர்கள்';

  @override
  String get adminGuideRefreshStarted =>
      'வழிகாட்டி தரவுப் புதுப்பிப்பு தொடங்கியது';

  @override
  String get adminGuideRefreshUnavailable =>
      'இந்த சர்வரில் வழிகாட்டி புதுப்பிப்புப் பணி கிடைக்கவில்லை.';

  @override
  String get adminNoListingProviders =>
      'பட்டியல் வழங்குநர்கள் எதுவும் உள்ளமைக்கப்படவில்லை';

  @override
  String get adminSettingsSaved => 'அமைப்புகள் சேமிக்கப்பட்டன';

  @override
  String get adminBackupsNotAvailable =>
      'இந்த சர்வர் கட்டமைப்பில் காப்புப்பிரதிகள் கிடைக்காது.';

  @override
  String get adminRestoreWarning1 =>
      'மீட்டெடுப்பது அனைத்து தற்போதைய சேவையகத் தரவையும் காப்புப் பிரதி தரவுடன் மாற்றும்.';

  @override
  String get adminRestoreWarning2 =>
      'தற்போதைய சேவையக அமைப்புகள், பயனர்கள் மற்றும் நூலகத் தரவு மேலெழுதப்படும்.';

  @override
  String get adminRestoreWarning3 =>
      'மறுசீரமைக்கப்பட்ட பிறகு சேவையகம் மறுதொடக்கம் செய்யப்படும்.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name காப்புப்பிரதியை இப்போது மீட்டெடுக்கவா?';
  }

  @override
  String get adminBackupsTitle => 'காப்புப்பிரதிகள்';

  @override
  String get adminUnknownDate => 'தெரியாத தேதி';

  @override
  String get adminUnnamedBackup => 'பெயரிடப்படாத காப்புப்பிரதி';

  @override
  String get adminApply => 'பயன்படுத்து';

  @override
  String get adminLogsTitle => 'சேவையக பதிவுகள்';

  @override
  String get adminLogsNewestFirst => 'புதியது முதலில்';

  @override
  String get adminLogsOldestFirst => 'பழமையான முதல்';

  @override
  String get adminLogsJustNow => 'இப்போதுதான்';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes நிமி முன்';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours மணி முன்';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days நாள் முன்';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName ஐ ஏற்ற முடியவில்லை';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count பொருத்தங்கள்';
  }

  @override
  String get adminLogViewerNoMatches => 'பொருந்தக்கூடிய கோடுகள் இல்லை';

  @override
  String get adminMetadataEditorTitle => 'மெட்டாடேட்டா எடிட்டர்';

  @override
  String get adminMetadataIdentify => 'அடையாளம் காண்';

  @override
  String get adminMetadataType => 'வகை';

  @override
  String get adminMetadataDetails => 'விவரங்கள்';

  @override
  String get adminMetadataExternalIds => 'வெளிப்புற அடையாளங்கள்';

  @override
  String get adminMetadataImages => 'படங்கள்';

  @override
  String get adminMetadataFieldTitle => 'தலைப்பு';

  @override
  String get adminMetadataFieldSortTitle => 'தலைப்பை வரிசைப்படுத்து';

  @override
  String get adminMetadataFieldOriginalTitle => 'அசல் தலைப்பு';

  @override
  String get adminMetadataFieldPremiereDate => 'பிரீமியர் தேதி (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'முடிவுத் தேதி (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'உற்பத்தி ஆண்டு';

  @override
  String get adminMetadataFieldOfficialRating => 'அதிகாரப்பூர்வ மதிப்பீடு';

  @override
  String get adminMetadataFieldCommunityRating => 'சமூக மதிப்பீடு';

  @override
  String get adminMetadataFieldCriticRating => 'விமர்சகர் மதிப்பீடு';

  @override
  String get adminMetadataFieldCustomRating => 'தனிப்பயன் மதிப்பீடு';

  @override
  String get adminMetadataFieldTagline => 'கோஷம்';

  @override
  String get adminMetadataFieldOverview => 'கண்ணோட்டம்';

  @override
  String get adminMetadataFieldDisplayOrder => 'காட்சி வரிசை';

  @override
  String get adminMetadataDisplayOrderAired => 'ஒளிபரப்பு வரிசை';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'அசல் ஒளிபரப்புத் தேதி';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'தனிநிலை';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'டிஜிட்டல்';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'கதை வரிசை';

  @override
  String get adminMetadataDisplayOrderProduction => 'தயாரிப்பு வரிசை';

  @override
  String get adminMetadataDisplayOrderTv => 'டி.வி';

  @override
  String get adminMetadataDisplayOrderAlternate => 'மாற்று வரிசை';

  @override
  String get adminMetadataDisplayOrderRegional => 'பிராந்திய வரிசை';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'மாற்று DVD வரிசை';

  @override
  String get adminMetadataDisplayOrderDateModified => 'மாற்றப்பட்ட தேதி';

  @override
  String get adminMetadataDisplayOrderSortName => 'வரிசைப் பெயர்';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'வெளியீட்டுத் தேதி';

  @override
  String get adminMetadataSettings => 'மெட்டாடேட்டா அமைப்புகள்';

  @override
  String get adminMetadataDownloadLanguage => 'விருப்பப் பதிவிறக்க மொழி';

  @override
  String get adminMetadataCountryRegion => 'நாடு/பிராந்தியம்';

  @override
  String get adminMetadataInheritHelp =>
      'மேல்நிலை உருப்படி அல்லது சேவையக இயல்புநிலையிலிருந்து இந்த அமைப்பைப் பெற, இதை இயல்புநிலையில் விடவும்.';

  @override
  String get adminMetadataField3DFormat => '3D வடிவம்';

  @override
  String get adminMetadataPersonKindActor => 'நடிகர்';

  @override
  String get adminMetadataPersonKindDirector => 'இயக்குநர்';

  @override
  String get adminMetadataPersonKindComposer => 'இசையமைப்பாளர்';

  @override
  String get adminMetadataPersonKindWriter => 'எழுத்தாளர்';

  @override
  String get adminMetadataPersonKindGuestStar => 'விருந்தினர் நடிகர்';

  @override
  String get adminMetadataPersonKindProducer => 'தயாரிப்பாளர்';

  @override
  String get adminMetadataPersonKindConductor => 'இசை நடத்துநர்';

  @override
  String get adminMetadataPersonKindLyricist => 'பாடலாசிரியர்';

  @override
  String get adminMetadataPersonKindArranger => 'இசை ஏற்பாட்டாளர்';

  @override
  String get adminMetadataPersonKindEngineer => 'பொறியாளர்';

  @override
  String get adminMetadataPersonKindMixer => 'ஒலிக்கலவையாளர்';

  @override
  String get adminMetadataPersonKindRemixer => 'ரீமிக்சர்';

  @override
  String get adminMetadataPersonKindCreator => 'உருவாக்குநர்';

  @override
  String get adminMetadataPersonKindArtist => 'கலைஞர்';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ஆல்பம் கலைஞர்';

  @override
  String get adminMetadataPersonKindAuthor => 'ஆசிரியர்';

  @override
  String get adminMetadataPersonKindIllustrator => 'விளக்கப்பட ஓவியர்';

  @override
  String get adminMetadataPersonKindPenciller => 'பென்சில் ஓவியர்';

  @override
  String get adminMetadataPersonKindInker => 'மை ஓவியர்';

  @override
  String get adminMetadataPersonKindColorist => 'வண்ண ஓவியர்';

  @override
  String get adminMetadataPersonKindLetterer => 'எழுத்துக் கலைஞர்';

  @override
  String get adminMetadataPersonKindCoverArtist => 'அட்டைப் பட ஓவியர்';

  @override
  String get adminMetadataPersonKindEditor => 'தொகுப்பாளர்';

  @override
  String get adminMetadataPersonKindTranslator => 'மொழிபெயர்ப்பாளர்';

  @override
  String get adminMetadataPersonKindNarrator => 'விவரிப்பாளர்';

  @override
  String get adminMetadataAirDays => 'ஒளிபரப்பு நாட்கள்';

  @override
  String get adminMetadataLockItem =>
      'எதிர்கால மெட்டாடேட்டா மாற்றங்களைத் தடுக்க இந்த உருப்படியைப் பூட்டவும்';

  @override
  String get adminMetadataEnabledFields => 'இயக்கப்பட்ட புலங்கள்';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ஒரு புலத்தைப் பூட்டி அதன் தரவு மாறாமல் தடுக்க, அந்தத் தேர்வை நீக்கவும்.';

  @override
  String get adminMetadataLockFieldName => 'பெயர்';

  @override
  String get adminMetadataLockFieldOverview => 'கண்ணோட்டம்';

  @override
  String get adminMetadataLockFieldGenres => 'வகைகள்';

  @override
  String get adminMetadataLockFieldOfficialRating => 'வயது மதிப்பீடு';

  @override
  String get adminMetadataLockFieldCast => 'மக்கள்';

  @override
  String get adminMetadataLockFieldProductionLocations => 'தயாரிப்பு இடங்கள்';

  @override
  String get adminMetadataLockFieldBirthLocation => 'பிறந்த இடம்';

  @override
  String get adminMetadataLockFieldRuntime => 'இயக்க நேரம்';

  @override
  String get adminMetadataLockFieldStudios => 'ஸ்டுடியோக்கள்';

  @override
  String get adminMetadataLockFieldTags => 'குறிச்சொற்கள்';

  @override
  String get adminMetadataGenres => 'வகைகள்';

  @override
  String get adminMetadataTags => 'குறிச்சொற்கள்';

  @override
  String get adminMetadataStudios => 'ஸ்டுடியோக்கள்';

  @override
  String get adminMetadataPeople => 'மக்கள்';

  @override
  String get adminMetadataAddGenre => 'வகையைச் சேர்க்கவும்';

  @override
  String get adminMetadataAddTag => 'குறிச்சொல்லைச் சேர்க்கவும்';

  @override
  String get adminMetadataAddStudio => 'ஸ்டுடியோவைச் சேர்க்கவும்';

  @override
  String get adminMetadataAddPerson => 'நபரைச் சேர்க்கவும்';

  @override
  String get adminMetadataEditPerson => 'நபரைத் திருத்து';

  @override
  String get adminMetadataRole => 'பங்கு';

  @override
  String get adminMetadataImagePrimary => 'முதன்மை';

  @override
  String get adminMetadataImageBackdrop => 'பின்னணி';

  @override
  String get adminMetadataImageLogo => 'சின்னம்';

  @override
  String get adminMetadataImageBanner => 'பேனர்';

  @override
  String get adminMetadataImageThumb => 'கட்டைவிரல்';

  @override
  String get adminMetadataProvider => 'வழங்குபவர்';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType படம் புதுப்பிக்கப்பட்டது';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType படம் பதிவேற்றப்பட்டது';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType படம் நீக்கப்பட்டது';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'படத்தைப் பதிவிறக்க முடியவில்லை: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'தேர்ந்தெடுக்கப்பட்ட படத்தைப் படிக்க முடியவில்லை';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'படத்தைப் பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType படத்தை நீக்கு';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'இது உருப்படியிலிருந்து தற்போதைய படத்தை நீக்குகிறது.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'படத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType படத்தைத் தேர்வுசெய்';
  }

  @override
  String get adminMetadataUpload => 'பதிவேற்றவும்';

  @override
  String get adminMetadataUpdate => 'புதுப்பிக்கவும்';

  @override
  String get adminMetadataRemoteImage => 'தொலை படம்';

  @override
  String get adminPluginsInstalled => 'நிறுவப்பட்டது';

  @override
  String get adminPluginsCatalog => 'பட்டியல்';

  @override
  String get adminPluginsActive => 'செயலில்';

  @override
  String get adminPluginsRestart => 'மறுதொடக்கம்';

  @override
  String get adminPluginsRestartRequired => 'மறுதொடக்கம் தேவை';

  @override
  String get adminPluginsNoSearchResults =>
      'உங்கள் தேடலுடன் எந்த செருகுநிரல்களும் பொருந்தவில்லை';

  @override
  String get adminPluginsNoneInstalled =>
      'செருகுநிரல்கள் எதுவும் நிறுவப்படவில்லை';

  @override
  String get adminPluginsNoneActive => 'செயலில் உள்ள பிளகின்கள் இல்லை';

  @override
  String get adminPluginsNoneRequireRestart =>
      'சேவையக மறுதொடக்கம் தேவைப்படும் பிளகின்கள் இல்லை';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'புதுப்பிப்பு கிடைக்கிறது: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'புதுப்பிப்பு கிடைக்கிறது';

  @override
  String get adminPluginsPendingRemoval =>
      'மறுதொடக்கம் செய்யப்பட்ட பிறகு அகற்றுதல் நிலுவையில் உள்ளது';

  @override
  String get adminPluginsChangesPending =>
      'மறுதொடக்கம் நிலுவையில் உள்ள மாற்றங்கள்';

  @override
  String get adminPluginsEnable => 'இயக்கு';

  @override
  String get adminPluginsDisable => 'முடக்கு';

  @override
  String get adminPluginsInstallUpdate => 'புதுப்பிப்பை நிறுவவும்';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'புதுப்பிப்பை நிறுவு (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'உங்கள் தேடலுக்குப் பொருத்தமான தொகுப்புகள் எதுவும் இல்லை';

  @override
  String get adminPluginsCatalogEmpty => 'தொகுப்புகள் இல்லை';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" நிறுவப்படுகிறது...';
  }

  @override
  String get adminPluginDetailExperimental => 'பரிசோதனை ஒருங்கிணைப்பு';

  @override
  String get adminPluginDetailExperimentalContent =>
      'செருகுநிரல் அமைப்புகளின் ஒருங்கிணைப்பு இன்னும் சோதனை நிலையில் உள்ளது. சில புலங்கள் அல்லது தளவமைப்புகள் இன்னும் சரியாக வழங்கப்படாமல் இருக்கலாம்.';

  @override
  String get adminPluginDetailToggle404 =>
      'செருகுநிரலை மாற்றுவதில் தோல்வி. இந்த செருகுநிரல் பதிப்பை சர்வரால் கண்டுபிடிக்க முடியவில்லை. செருகுநிரல்களைப் புதுப்பித்து, மீண்டும் முயற்சிக்கவும்.';

  @override
  String get adminPluginDetailToggleDioError =>
      'செருகுநிரலை மாற்றுவதில் தோல்வி. விவரங்களுக்கு சர்வர் பதிவுகளைப் பார்க்கவும்.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name அமைப்புகள்';
  }

  @override
  String get adminPluginDetailDetails => 'விவரங்கள்';

  @override
  String get adminPluginDetailDeveloper => 'டெவலப்பர்';

  @override
  String get adminPluginDetailRepository => 'களஞ்சியம்';

  @override
  String get adminPluginDetailBundled => 'தொகுக்கப்பட்டது';

  @override
  String get adminPluginDetailEnablePlugin => 'செருகுநிரலை இயக்கு';

  @override
  String get adminPluginDetailRestartRequired =>
      'மாற்றங்கள் நடைமுறைக்கு வர, சேவையகத்தை மறுதொடக்கம் செய்ய வேண்டும்.';

  @override
  String get adminPluginDetailRemovalPending =>
      'சேவையகத்தை மறுதொடக்கம் செய்த பிறகு இந்த செருகுநிரல் அகற்றப்படும்.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'இந்தச் செருகுநிரல் செயலிழந்து, சரியாக வேலை செய்யாமல் போகலாம்.';

  @override
  String get adminPluginDetailNotSupported =>
      'இந்த செருகுநிரலை தற்போதைய சர்வர் பதிப்பு ஆதரிக்கவில்லை.';

  @override
  String get adminPluginDetailSuperseded =>
      'இந்த செருகுநிரல் புதிய பதிப்பால் மாற்றப்பட்டது.';

  @override
  String adminReposLoadFailed(String error) {
    return 'களஞ்சியங்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get adminReposRemoveTitle => 'களஞ்சியத்தை அகற்று';

  @override
  String adminReposRemoveConfirm(String name) {
    return '\"$name\" ஐ நிச்சயமாக அகற்ற வேண்டுமா?';
  }

  @override
  String get adminReposRemove => 'அகற்று';

  @override
  String adminReposSaveFailed(String error) {
    return 'களஞ்சியங்களைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get adminReposEmpty => 'களஞ்சியங்கள் எதுவும் கட்டமைக்கப்படவில்லை';

  @override
  String get adminReposEmptySubtitle =>
      'கிடைக்கக்கூடிய செருகுநிரல்களை உலவ ஒரு களஞ்சியத்தைச் சேர்க்கவும்';

  @override
  String get adminReposUnnamed => '(பெயரிடப்படாத)';

  @override
  String get adminReposEditTitle => 'களஞ்சியத்தைத் திருத்து';

  @override
  String get adminReposAddTitle => 'களஞ்சியத்தைச் சேர்க்கவும்';

  @override
  String get adminReposUrl => 'களஞ்சிய URL';

  @override
  String get adminReposNameHint => 'எ.கா. Jellyfin நிலையானது';

  @override
  String get adminPluginSettingsInvalidUrl => 'தவறான URL';

  @override
  String get adminGeneralSettingsTitle => 'பொது அமைப்புகள்';

  @override
  String get adminGeneralMetadataLanguage => 'விருப்பமான மெட்டாடேட்டா மொழி';

  @override
  String get adminGeneralMetadataLanguageHint => 'எ.கா. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'விருப்பமான மெட்டாடேட்டா நாடு';

  @override
  String get adminGeneralMetadataCountryHint => 'எ.கா. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'லைப்ரரி ஸ்கேன் ஒத்திசைவு';

  @override
  String get adminGeneralImageEncodingLimit => 'இணையான பட குறியாக்க வரம்பு';

  @override
  String get adminUnknownError => 'அறியப்படாத பிழை';

  @override
  String get adminBrowse => 'உலாவவும்';

  @override
  String get adminCloseBrowser => 'உலாவியை மூடு';

  @override
  String get adminNetworkingTitle => 'நெட்வொர்க்கிங்';

  @override
  String get adminNetworkingRestartWarning =>
      'நெட்வொர்க்கிங் அமைப்புகளில் மாற்றங்களுக்கு சர்வர் மறுதொடக்கம் தேவைப்படலாம்.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS ஐ இயக்கவும்';

  @override
  String get adminNetworkingAddressHint => 'எ.கா. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'அறியப்பட்ட பிரதிநிதிகள்';

  @override
  String get adminNetworkingProxyHint => 'எ.கா. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ஏற்புப்பட்டியல்';

  @override
  String get adminNetworkingBlacklist => 'தடுப்புப்பட்டியல்';

  @override
  String get adminNetworkingAddEntry => 'உள்ளீட்டைச் சேர்க்கவும்';

  @override
  String get adminBrandingTitle => 'பிராண்டிங்';

  @override
  String get adminBrandingLoginDisclaimer => 'உள்நுழைவு மறுப்பு';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'உள்நுழைவு படிவத்தின் கீழே HTML காட்டப்படும்';

  @override
  String get adminBrandingCustomCss => 'தனிப்பயன் CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'தனிப்பயன் CSS இணைய இடைமுகத்தில் பயன்படுத்தப்பட்டது';

  @override
  String get adminBrandingEnableSplash => 'ஸ்பிளாஸ் திரையை இயக்கவும்';

  @override
  String get adminBrandingSplashUpload => 'படத்தைப் பதிவேற்று';

  @override
  String get adminBrandingSplashUploaded => 'ஸ்பிளாஸ் திரை புதுப்பிக்கப்பட்டது';

  @override
  String get adminBrandingSplashUploadFailed =>
      'ஸ்பிளாஸ் திரையைப் பதிவேற்ற முடியவில்லை';

  @override
  String get adminBrandingSplashDeleted => 'ஸ்பிளாஸ் திரை அகற்றப்பட்டது';

  @override
  String get adminBrandingNoSplash => 'தனிப்பயன் ஸ்பிளாஸ் திரை இல்லை';

  @override
  String get adminPlaybackHwAccel => 'வன்பொருள் முடுக்கம்';

  @override
  String get adminPlaybackHwAccelLabel => 'வன்பொருள் முடுக்கம்';

  @override
  String get adminPlaybackEnableHwEncoding => 'வன்பொருள் குறியாக்கத்தை இயக்கு';

  @override
  String get adminPlaybackQsvDevice => 'QSV சாதனம்';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'மேம்படுத்தப்பட்ட NVDEC டிகோடரை இயக்கு';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'சிஸ்டத்தின் நேட்டிவ் வன்பொருள் டிகோடரை விரும்பு';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-பிட் HEVC டிகோடிங்';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-பிட் VP9 டிகோடிங்';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-பிட் டிகோடிங்';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-பிட் டிகோடிங்';

  @override
  String get adminPlaybackHwEncodingSection => 'வன்பொருள் என்கோடிங்';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC என்கோடிங்கை அனுமதி';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 என்கோடிங்கை அனுமதி';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel குறைந்த-ஆற்றல் H.264 என்கோடரை இயக்கு';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel குறைந்த-ஆற்றல் HEVC என்கோடரை இயக்கு';

  @override
  String get adminPlaybackToneMapping => 'டோன் மேப்பிங்';

  @override
  String get adminPlaybackEnableTonemapping => 'டோன் மேப்பிங்கை இயக்கு';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP டோன் மேப்பிங்கை இயக்கு';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox டோன் மேப்பிங்கை இயக்கு';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'டோன் மேப்பிங் அல்காரிதம்';

  @override
  String get adminPlaybackTonemappingMode => 'டோன் மேப்பிங் முறை';

  @override
  String get adminPlaybackTonemappingRange => 'டோன் மேப்பிங் வரம்பு';

  @override
  String get adminPlaybackTonemappingDesat => 'டோன் மேப்பிங் நிறமிழப்பு';

  @override
  String get adminPlaybackTonemappingPeak => 'டோன் மேப்பிங் உச்சம்';

  @override
  String get adminPlaybackTonemappingParam => 'டோன் மேப்பிங் அளபுரு';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP டோன் மேப்பிங் பிரகாசம்';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP டோன் மேப்பிங் மாறுபாடு';

  @override
  String get adminPlaybackEncoderPreset => 'என்கோடர் முன்னமைவு';

  @override
  String get adminPlaybackH264Crf => 'H.264 என்கோடிங் CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) என்கோடிங் CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'டீஇன்டர்லேஸ் முறை';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'டீஇன்டர்லேஸ் செய்யும்போது ஃபிரேம் ரேட்டை இரட்டிப்பாக்கு';

  @override
  String get adminPlaybackAudioSection => 'ஆடியோ';

  @override
  String get adminPlaybackEnableAudioVbr => 'ஆடியோ VBR என்கோடிங்கை இயக்கு';

  @override
  String get adminPlaybackDownmixBoost => 'ஆடியோ டவுன்மிக்ஸ் அதிகரிப்பு';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ஸ்டீரியோ டவுன்மிக்ஸ் அல்காரிதம்';

  @override
  String get adminPlaybackMaxMuxingQueue => 'அதிகபட்ச மக்ஸிங் வரிசை அளவு';

  @override
  String get adminPlaybackAutoOption => 'தானியங்கி';

  @override
  String get adminPlaybackEncoding => 'குறியாக்கம்';

  @override
  String get adminPlaybackEncodingThreads => 'என்கோடிங் நூல்கள்';

  @override
  String get adminPlaybackFallbackFont => 'ஃபால்பேக் எழுத்துருவை இயக்கு';

  @override
  String get adminPlaybackFallbackFontPath => 'ஃபால்பேக் எழுத்துரு பாதை';

  @override
  String get adminPlaybackStreaming => 'ஸ்ட்ரீமிங்';

  @override
  String get adminResumeVideo => 'வீடியோ';

  @override
  String get adminResumeAudiobooks => 'ஆடியோ புத்தகங்கள்';

  @override
  String get adminStreamingBitrateLimit =>
      'ரிமோட் கிளையன்ட் பிட்ரேட் வரம்பு (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'வரம்பற்றதாக காலியாக அல்லது 0 ஐ விடவும்';

  @override
  String get adminTrickplayHwAccel => 'வன்பொருள் முடுக்கத்தை இயக்கு';

  @override
  String get adminTrickplayHwEncoding => 'வன்பொருள் குறியாக்கத்தை இயக்கு';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'விசை சட்டத்தை மட்டும் பிரித்தெடுப்பதை இயக்கு';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'வேகமான ஆனால் குறைவான துல்லியம்';

  @override
  String get adminTrickplayNonBlocking => 'தடுக்காதது';

  @override
  String get adminTrickplayBlocking => 'தடுப்பது';

  @override
  String get adminTrickplayPriorityHigh => 'உயர்';

  @override
  String get adminTrickplayPriorityAboveNormal => 'இயல்பிற்கு மேல்';

  @override
  String get adminTrickplayPriorityNormal => 'இயல்பானது';

  @override
  String get adminTrickplayPriorityBelowNormal => 'இயல்பிற்கு கீழே';

  @override
  String get adminTrickplayPriorityIdle => 'சும்மா';

  @override
  String get adminTrickplayImageSettings => 'பட அமைப்புகள்';

  @override
  String get adminTrickplayInterval => 'இடைவெளி (மிவி)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'பிரேம்களை எவ்வளவு அடிக்கடி பிடிக்க வேண்டும்';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'கமாவால் பிரிக்கப்பட்ட பிக்சல் அகலங்கள் (எ.கா. 320)';

  @override
  String get adminTrickplayQuality => 'தரம்';

  @override
  String get adminTrickplayQScale => 'தர அளவுகோல்';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'குறைந்த மதிப்புகள் = சிறந்த தரம், பெரிய கோப்புகள்';

  @override
  String get adminTrickplayJpegQuality => 'JPEG தரம்';

  @override
  String get adminTrickplayProcessing => 'செயலாக்கம்';

  @override
  String get adminTasksEmpty => 'திட்டமிடப்பட்ட பணிகள் எதுவும் இல்லை';

  @override
  String get adminTasksNoFilterMatch =>
      'தற்போதைய வடிப்பானுடன் எந்தப் பணியும் பொருந்தவில்லை';

  @override
  String get adminTaskCancelling => 'ரத்துசெய்கிறது...';

  @override
  String get adminTaskRunning => 'இயங்குகிறது...';

  @override
  String get adminTaskNeverRun => 'ஒருபோதும் ஓடாதே';

  @override
  String get adminTaskStop => 'நிறுத்து';

  @override
  String get adminRunningTasks => 'இயங்கும் பணிகள்';

  @override
  String get adminTaskRun => 'ஓடவும்';

  @override
  String get adminTaskDetailLastExecution => 'கடைசி மரணதண்டனை';

  @override
  String get adminTaskDetailStarted => 'தொடங்கப்பட்டது';

  @override
  String get adminTaskDetailEnded => 'முடிந்தது';

  @override
  String get adminTaskDetailDuration => 'கால அளவு';

  @override
  String get adminTaskDetailErrorLabel => 'பிழை:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'தினமும் $time க்கு';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ஒவ்வொரு $day அன்று $time க்கு';
  }

  @override
  String get adminTaskTriggerStartup => 'பயன்பாடு தொடங்கும் போது';

  @override
  String get adminTaskTriggerTypeDaily => 'தினசரி';

  @override
  String get adminTaskTriggerTypeWeekly => 'வாரந்தோறும்';

  @override
  String get adminTaskTriggerTypeInterval => 'ஒரு இடைவெளியில்';

  @override
  String get adminTaskTriggerIntervalLabel => 'இடைவெளி';

  @override
  String get adminTaskTriggerEveryHour => 'ஒவ்வொரு மணி நேரமும்';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மணி நேரம்',
      one: '1 மணி நேரம்',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'நேரம்';

  @override
  String get adminActivityJustNow => 'இப்போதுதான்';

  @override
  String get adminActivityLastHour => 'கடைசி மணிநேரம்';

  @override
  String get adminActivityToday => 'இன்று';

  @override
  String get adminActivityYesterday => 'நேற்று';

  @override
  String get adminActivityOlder => 'பழையது';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days நாள் முன்';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours மணி முன்';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes நிமி முன்';
  }

  @override
  String get adminActivityNow => 'இப்போது';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesநி';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursம';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysநா';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'தேடல் முன்னோட்டச் சிறுபடங்களுக்கான Trickplay படம் உருவாக்கத்தை உள்ளமைக்கவும்.';

  @override
  String get adminNetworkingPublicHttpsPort => 'பொது HTTPS போர்ட்';

  @override
  String get adminNetworkingBaseUrl => 'அடிப்படை URL';

  @override
  String get adminNetworkingBaseUrlHint => 'எ.கா. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'பொது HTTP போர்ட்';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS தேவை';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'எல்லா தொலைநிலைக் கோரிக்கைகளையும் HTTPS க்குத் திருப்பிவிடும். சர்வரில் செல்லுபடியாகும் சான்றிதழ் இல்லாவிட்டால் இதற்கு விளைவு இல்லை.';

  @override
  String get adminNetworkingCertPassword => 'சான்றிதழ் கடவுச்சொல்';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 ஐ இயக்கு';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 ஐ இயக்கு';

  @override
  String get adminNetworkingLocalSubnets => 'LAN நெட்வொர்க்குகள்';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'ரிமோட் ஐபி வடிகட்டி';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API சாதனம்';

  @override
  String get adminPlaybackAutomatic => '0 = தானியங்கி';

  @override
  String get adminPlaybackTranscodeTempPath => 'டிரான்ஸ்கோடிங் டெம்ப் பாதை';

  @override
  String get adminPlaybackSegmentDeletion => 'பிரிவை நீக்க அனுமதி';

  @override
  String get adminPlaybackSegmentKeep => 'பிரிவு வைத்திருத்தல் (வினாடிகள்)';

  @override
  String get adminPlaybackThrottleBuffering => 'த்ரோட்டில் பஃபரிங்';

  @override
  String get adminPlaybackThrottleDelay => 'த்ராட்டில் தாமதம் (வினாடிகள்)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'உடனுக்குடன் வசன வரி பிரித்தெடுத்தலை அனுமதி';

  @override
  String get adminResumeMinPct => 'குறைந்தபட்ச விண்ணப்பம் சதவீதம்';

  @override
  String get adminResumeMinPctSubtitle =>
      'முன்னேற்றத்தைச் சேமிக்க, உள்ளடக்கம் இந்த சதவீதத்தைத் தாண்டி விளையாட வேண்டும்';

  @override
  String get adminResumeMaxPct => 'அதிகபட்ச ரெஸ்யூம் சதவீதம்';

  @override
  String get adminResumeMaxPctSubtitle =>
      'இந்த சதவீதத்திற்குப் பிறகு உள்ளடக்கம் முழுமையாக விளையாடியதாகக் கருதப்படுகிறது';

  @override
  String get adminResumeMinDuration => 'குறைந்தபட்ச விண்ணப்ப காலம் (வினாடிகள்)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'இதை விடக் குறைவான பொருட்களை மீண்டும் தொடங்க முடியாது';

  @override
  String get adminTrickplayScanBehavior => 'ஸ்கேன் நடத்தை';

  @override
  String get adminTrickplayProcessPriority => 'செயல்முறை முன்னுரிமை';

  @override
  String get adminTrickplayTileWidth => 'ஓடு அகலம்';

  @override
  String get adminTrickplayTileHeight => 'ஓடு உயரம்';

  @override
  String get adminTrickplayProcessThreads => 'செயல்முறை நூல்கள்';

  @override
  String get adminTrickplayWidthResolutions => 'அகலத் தீர்மானங்கள்';

  @override
  String get adminMetadataDefault => 'இயல்புநிலை';

  @override
  String get adminMetadataContentTypeUpdated =>
      'உள்ளடக்க வகை புதுப்பிக்கப்பட்டது';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'உள்ளடக்க வகையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'மெதுவான மறுமொழி வரம்பு (மிவி)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'மெதுவான பதில் எச்சரிக்கைகளை இயக்கு';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect ஐ இயக்கு';

  @override
  String get adminGeneralSectionServer => 'சர்வர்';

  @override
  String get adminGeneralSectionMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminGeneralSectionPaths => 'பாதைகள்';

  @override
  String get adminGeneralSectionPerformance => 'செயல்திறன்';

  @override
  String get adminGeneralCachePath => 'கேச் பாதை';

  @override
  String get adminGeneralMetadataPath => 'மெட்டாடேட்டா பாதை';

  @override
  String get adminGeneralServerName => 'சர்வர் பெயர்';

  @override
  String get adminGeneralDisplayLanguage => 'விருப்பமான காட்சி மொழி';

  @override
  String get adminSettingsLoadFailed => 'அமைப்புகளை ஏற்றுவதில் தோல்வி';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'மேப்பிங்குகளைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'நேர வரம்பு: $duration';
  }

  @override
  String get folders => 'கோப்புறைகள்';

  @override
  String get libraries => 'நூலகங்கள்';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay முடக்கப்பட்டது';

  @override
  String get syncPlayDisabledMessage =>
      'ஒத்திசைக்கப்பட்ட பிளேபேக்கைப் பயன்படுத்த, SyncPlayஐ அமைப்புகளில் இயக்கவும்.';

  @override
  String get syncPlayServerUnsupportedTitle => 'சேவையகம் ஆதரிக்கப்படவில்லை';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlayக்கு Jellyfin சர்வர் தேவை. தற்போதைய சர்வர் அதை ஆதரிக்கவில்லை.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay குழு';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay குழு';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# பங்கேற்பாளர்கள்',
      one: '# பங்கேற்பாளர்',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'காத்திருப்பதை புறக்கணிக்கவும்';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'இந்தச் சாதனம் இடையகமாக இருக்கும்போது குழுவை நிறுத்த வேண்டாம்';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'மெதுவான உறுப்பினர்களுக்காக காத்திருக்காமல் உள்ளூரில் தொடரவும்';

  @override
  String get syncPlayRepeat => 'மீண்டும் செய்யவும்';

  @override
  String get syncPlayRepeatSubtitle =>
      'ஒரு உருப்படியை அல்லது முழு வரிசையையும் மீண்டும் இயக்கவும்';

  @override
  String get syncPlayRepeatOne => 'ஒன்று';

  @override
  String get syncPlayShuffleSubtitle => 'வரிசையை முறையாகவோ கலைத்தோ இயக்கவும்';

  @override
  String get syncPlayShuffleModeShuffled => 'கலக்கப்பட்டது';

  @override
  String get syncPlayShuffleModeSorted => 'வரிசைப்படுத்தப்பட்டது';

  @override
  String get syncPlayParticipantYou => 'நீங்கள்';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'வரிசையில் இன்னும் எதுவுமில்லை';

  @override
  String get syncPlayOthersCanJoinHint =>
      'இந்தக் குழு இருக்கும் வரை மற்றவர்கள் தங்கள் SyncPlay திரையிலிருந்து சேரலாம்.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'தற்போதைய பின்னணி வரிசையை ஒத்திசைக்கவும்';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'குழு வரிசையை உள்ளூரில் விளையாடுவதைக் கொண்டு மாற்றவும்';

  @override
  String get syncPlayLeaveGroup => 'குழுவிலிருந்து வெளியேறு';

  @override
  String get syncPlayGroupQueue => 'குழு வரிசை';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'உருப்படி $index';
  }

  @override
  String get syncPlayPlayNow => 'இப்போது விளையாடு';

  @override
  String get syncPlayCreateNewGroup => 'புதிய குழுவை உருவாக்கவும்';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'இணையும் அனைவருடனும் ஒன்றாகப் பார்க்கவும்';

  @override
  String get syncPlayGroupName => 'குழுவின் பெயர்';

  @override
  String get syncPlayDefaultGroupName => 'எனது SyncPlay குழு';

  @override
  String get syncPlayCreateGroup => 'குழுவை உருவாக்கவும்';

  @override
  String get syncPlayAvailableGroups => 'கிடைக்கும் குழுக்கள்';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'கிடைக்கும் குழுக்கள் · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'குழுக்கள் இல்லை';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'இந்தச் சேவையகத்தில் மற்றவர்கள் உருவாக்கும் குழுக்கள் இங்கே தோன்றும்.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay குழுவில் சேரவா?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay குழுவில் சேர்வது உங்கள் தற்போதைய பிளேபேக் வரிசையை மாற்றலாம். தொடரவா?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'குழுவில் இணைந்தால் உங்கள் தற்போதைய இயக்க வரிசை மாற்றப்படலாம்.';

  @override
  String get syncPlayJoin => 'சேருங்கள்';

  @override
  String get syncPlayStateIdle => 'சும்மா';

  @override
  String get syncPlayStateWaiting => 'காத்திருக்கிறது';

  @override
  String get syncPlayStatePaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get syncPlayStatePlaying => 'விளையாடுகிறது';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay குழுவில் சேர்ந்தார்';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay குழுவிலிருந்து வெளியேறினார்';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay அணுகல் மறுக்கப்பட்டது';

  @override
  String get syncPlayAccessDeniedMessage =>
      'இந்த SyncPlay குழுவில் ஒன்று அல்லது அதற்கு மேற்பட்ட உருப்படிகளுக்கான அணுகல் உங்களிடம் இல்லை. நூலக அனுமதிகளைச் சரிபார்க்க அல்லது வேறு வரிசையைத் தேர்வுசெய்ய குழு உரிமையாளரிடம் கேளுங்கள்.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName உடன் இயக்கத்தை ஒத்திசைக்கிறது';
  }

  @override
  String get voiceSearchUnavailable => 'குரல் தேடல் கிடைக்கவில்லை.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision நேரடியாக விளையாடுவது தோல்வியடைந்தது';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'இந்த Dolby Vision ஸ்ட்ரீமில் நேரடி விளையாட்டு தொடங்கவில்லை. சர்வர் டிரான்ஸ்கோடைப் பயன்படுத்தி மீண்டும் முயற்சிக்கவா?';

  @override
  String get retryWithTranscode => 'டிரான்ஸ்கோடு மூலம் மீண்டும் முயற்சிக்கவும்';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision ஆதரிக்கப்படவில்லை';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'இந்தச் சாதனம் Dolby Vision உள்ளடக்கத்தை நேரடியாக டிகோட் செய்ய முடியாது. HDR10 ஃபால்பேக்கைப் பயன்படுத்தவும் அல்லது சர்வர் டிரான்ஸ்கோடிங்கைக் கோரவும்.';

  @override
  String get rememberMyChoice => 'என் விருப்பத்தை நினைவில் வையுங்கள்';

  @override
  String get playHdr10Fallback => 'HDR10 ஃபால்பேக்கை இயக்கவும்';

  @override
  String get requestTranscode => 'டிரான்ஸ்கோடு கோரிக்கை';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# வரிசைகள் கண்டறியப்பட்டன',
      one: '# வரிசை கண்டறியப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'அனைத்தையும் பார்க்கவும்';

  @override
  String get noItems => 'பொருட்கள் இல்லை';

  @override
  String get switchUser => 'பயனரை மாற்றவும்';

  @override
  String get remoteControl => 'ரிமோட் கண்ட்ரோல்';

  @override
  String get mediaBarLoading => 'மீடியா பட்டியை ஏற்றுகிறது...';

  @override
  String get mediaBarError => 'மீடியா பட்டியை ஏற்ற முடியவில்லை';

  @override
  String get offlineServerUnavailable =>
      'இணையத்துடன் இணைக்கப்பட்டுள்ளது, ஆனால் தற்போதைய சர்வர் கிடைக்கவில்லை.';

  @override
  String get offlineNoInternet =>
      'ஆஃப்லைனில் உள்ளீர்கள். பதிவிறக்கம் செய்யப்பட்ட உள்ளடக்கம் மட்டுமே உள்ளது.';

  @override
  String get offlineFileNotAvailable => 'கோப்பு கிடைக்கவில்லை';

  @override
  String get offlineSwitchServer => 'சேவையகத்தை மாற்றவும்';

  @override
  String get offlineSavedMedia => 'சேமிக்கப்பட்ட மீடியா';

  @override
  String get offlineBannerTitle => 'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள்';

  @override
  String get offlineBannerSubtitle => 'உங்கள் பதிவிறக்கங்களைக் காட்டுகிறது';

  @override
  String get serverUnreachableBannerTitle => 'உங்கள் சர்வரை அணுக முடியவில்லை';

  @override
  String get serverUnreachableBannerSubtitle =>
      'அது திரும்பும் வரை பதிவிறக்கங்களிலிருந்து இயக்குகிறது';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'ரிமோட் பிளேபேக்';

  @override
  String castControlFailed(String error) {
    return 'காஸ்ட் கட்டுப்பாடு தோல்வியடைந்தது: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind கட்டுப்பாடுகள்';
  }

  @override
  String get castDeviceVolume => 'சாதனத்தின் அளவு';

  @override
  String get castVolumeUnavailable => 'கிடைக்கவில்லை';

  @override
  String castStopKind(String kind) {
    return '$kind ஐ நிறுத்து';
  }

  @override
  String get audioLabel => 'ஆடியோ';

  @override
  String get subtitlesLabel => 'வசன வரிகள்';

  @override
  String get pinConfirmTitle => 'பின்னை உறுதிப்படுத்தவும்';

  @override
  String get pinSetTitle => 'பின்னை அமைக்கவும்';

  @override
  String get pinEnterTitle => 'பின்னை உள்ளிடவும்';

  @override
  String get pinReenterToConfirm =>
      'உறுதிப்படுத்த உங்கள் பின்னை மீண்டும் உள்ளிடவும்';

  @override
  String pinEnterNDigit(int length) {
    return '$length-இலக்க PIN ஐ உள்ளிடவும்';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'உங்கள் $length-இலக்க PIN ஐ உள்ளிடவும்';
  }

  @override
  String get kidsMode => 'குழந்தைகள் பயன்முறை';

  @override
  String get kidsModeSubtitle =>
      'செயலியை எளிமையாக்கி, வெளியேறும் வழியை PIN மூலம் பூட்டுகிறது';

  @override
  String get kidsModeExit => 'குழந்தைகள் பயன்முறையிலிருந்து வெளியேறவும்';

  @override
  String get kidsModeExitSubtitle =>
      'முழுச் செயலியையும் மீட்டெடுக்க உங்கள் PIN-ஐ உள்ளிடவும்';

  @override
  String get kidsModeNoPin =>
      'இந்தச் சாதனத்தில் குழந்தைகள் பயன்முறைக்கான PIN இல்லை, எனவே குழந்தைகள் பயன்முறை இயக்கத்திலேயே இருக்கும். செயலியின் தரவை அழித்தால் அது முடக்கப்படும்.';

  @override
  String get kidsShowsTitle => 'என் தொடர்கள்';

  @override
  String get kidsShowsSayIt => 'சொல்லு';

  @override
  String get kidsShowsSpellIt => 'எழுத்துக்கூட்டு';

  @override
  String get kidsShowsEmpty => 'இங்கே இன்னும் தொடர்கள் இல்லை';

  @override
  String get kidsSpellPickLetter => 'ஓர் எழுத்தைத் தேர்ந்தெடு';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” என்ற பெயரில் எதுவும் இல்லை';
  }

  @override
  String get kidsSpellTryAnother =>
      'வேறு எழுத்தை முயற்சி செய், அல்லது இவற்றில் ஒன்றைத் தேர்ந்தெடு';

  @override
  String get kidsMoviesTitle => 'என் திரைப்படங்கள்';

  @override
  String get kidsMoviesEmpty => 'இங்கே இன்னும் திரைப்படங்கள் இல்லை';

  @override
  String get kidsGamesTitle => 'என் விளையாட்டுகள்';

  @override
  String get kidsGamesEmpty => 'இங்கே இன்னும் விளையாட்டுகள் இல்லை';

  @override
  String kidsHomeGreeting(String name) {
    return 'வணக்கம், $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names-இடம் கேள்';
  }

  @override
  String get kidsModeAskSubtitle =>
      'குழந்தைகள் பயன்முறையை முடக்க அவர்களுக்குச் செய்தி அனுப்பும்';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first அல்லது $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names பதில் சொல்லக் காத்திருக்கிறோம்';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title சரி என்று சொன்னார்கள்';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title இப்போது வேண்டாம் என்று சொன்னார்கள்';
  }

  @override
  String get kidsModeAskEnded =>
      'யாரும் பதிலளிக்கவில்லை. பிறகு மீண்டும் கேட்கலாம்.';

  @override
  String get kidsModeAskFailed => 'செய்தி செல்லவில்லை. மீண்டும் முயற்சி செய்.';

  @override
  String kidsAskTitle(String name) {
    return '$name குழந்தைகள் பயன்முறையிலிருந்து வெளியேற விரும்புகிறார்';
  }

  @override
  String kidsAskBody(String name) {
    return 'ஒப்புதல் அளித்தால், $name பயன்படுத்தும் சாதனத்தில் குழந்தைகள் பயன்முறை முடக்கப்படும்.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name-க்கு குழந்தைகள் பயன்முறை முடக்கப்படுகிறது';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name-க்கு குழந்தைகள் பயன்முறை தொடர்ந்து செயலில் இருக்கும்';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ஏற்கனவே பதிலளித்துவிட்டார்';
  }

  @override
  String get kidsAskGone => 'இந்தக் கோரிக்கை முடிந்துவிட்டது';

  @override
  String get kidsAskInKidsMode =>
      'இந்தச் சாதனம் குழந்தைகள் பயன்முறையில் உள்ளதால், பெரியவர் ஒருவர் தனது சொந்தச் சாதனத்திலிருந்து பதிலளிக்க வேண்டும்.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name-க்கு மாற, குழந்தைகள் பயன்முறை PIN-ஐ உள்ளிடவும்';
  }

  @override
  String get kidsPlayerWords => 'திரையில் எழுத்துகள்';

  @override
  String get kidsPlayerAlmostDone => 'கிட்டத்தட்ட முடிந்தது!';

  @override
  String get pinIncorrect => 'தவறான பின்';

  @override
  String pinTryAgainIn(String wait) {
    return 'அதிகப்படியான முயற்சிகள். $wait-இல் மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String get pinMismatch => 'பின்கள் பொருந்தவில்லை';

  @override
  String get pinForgot => 'பின்னை மறந்துவிட்டீர்களா?';

  @override
  String get pinClear => 'அழி';

  @override
  String get pinBackspace => 'பேக்ஸ்பேஸ்';

  @override
  String get quickConnectAuthorized =>
      'Quick Connect கோரிக்கை அங்கீகரிக்கப்பட்டது.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect குறியீடு தவறானது அல்லது காலாவதியானது.';

  @override
  String get quickConnectNotSupported =>
      'இந்த சர்வரில் Quick Connect ஆதரிக்கப்படவில்லை.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect குறியீட்டை அங்கீகரிக்க முடியவில்லை.';

  @override
  String get quickConnectDisabled =>
      'இந்த சர்வரில் Quick Connect முடக்கப்பட்டுள்ளது.';

  @override
  String get quickConnectForbidden =>
      'உங்கள் கணக்கால் இந்த Quick Connect கோரிக்கையை அங்கீகரிக்க முடியாது.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect குறியீடு கிடைக்கவில்லை. புதிய குறியீட்டை முயற்சிக்கவும்.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect தோல்வியடைந்தது: $message';
  }

  @override
  String get quickConnectEnterCode => 'குறியீட்டை உள்ளிடவும்';

  @override
  String get quickConnectAuthorize => 'அங்கீகரிக்கவும்';

  @override
  String remoteCommandFailed(String error) {
    return 'கட்டளை தோல்வியடைந்தது: $error';
  }

  @override
  String get remoteControlTitle => 'ரிமோட் கண்ட்ரோல்';

  @override
  String get remoteFailedToLoadSessions => 'அமர்வுகளை ஏற்றுவதில் தோல்வி';

  @override
  String get remoteNoSessions => 'கட்டுப்படுத்தக்கூடிய அமர்வுகள் இல்லை';

  @override
  String get remoteStartPlayback =>
      'மற்றொரு சாதனத்தில் பிளேபேக்கைத் தொடங்கவும்';

  @override
  String get unknownUser => 'தெரியவில்லை';

  @override
  String get unknownItem => 'தெரியவில்லை';

  @override
  String get remoteNothingPlaying => 'இந்த அமர்வில் எதுவும் விளையாடவில்லை';

  @override
  String get castingStarted => 'தேர்ந்தெடுத்த சாதனத்தில் அனுப்புதல் தொடங்கியது';

  @override
  String castingFailed(String error) {
    return 'காஸ்ட்டிங்கைத் தொடங்க முடியவில்லை: $error';
  }

  @override
  String get noRemoteDevices => 'ரிமோட் பிளேபேக் சாதனங்கள் இல்லை.';

  @override
  String get noRemoteDevicesIos =>
      'ரிமோட் பிளேபேக் சாதனங்கள் இல்லை.\n\niOS இல், சிமுலேட்டரில் AirPlay இலக்குகள் கிடைக்காமல் போகலாம்.';

  @override
  String get trackActionPlayNext => 'அடுத்து விளையாடு';

  @override
  String get trackActionViewDetails => 'விவரங்களைக் காண்க';

  @override
  String get trackActionAddToQueue => 'வரிசையில் சேர்க்கவும்';

  @override
  String get trackActionAddToPlaylist => 'பிளேலிஸ்ட்டில் சேர்க்கவும்';

  @override
  String get trackActionCancelDownload => 'பதிவிறக்கத்தை ரத்துசெய்';

  @override
  String get trackActionDeleteFromPlaylist => 'பிளேலிஸ்ட்டில் இருந்து நீக்கு';

  @override
  String get trackActionMoveUp => 'மேலே நகர்த்தவும்';

  @override
  String get trackActionMoveDown => 'கீழே நகர்த்தவும்';

  @override
  String get trackActionRemoveFromFavorites => 'பிடித்தவையிலிருந்து அகற்று';

  @override
  String get trackActionAddToFavorites => 'பிடித்தவைகளில் சேர்க்கவும்';

  @override
  String get trackActionGoToAlbum => 'ஆல்பத்திற்கு செல்க';

  @override
  String get trackActionGoToArtist => 'கலைஞரிடம் செல்லுங்கள்';

  @override
  String trackActionDownloading(String name) {
    return '$name பதிவிறக்குகிறது...';
  }

  @override
  String get trackActionDeletedFile =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்பு நீக்கப்பட்டது';

  @override
  String get trackActionDeleteFileFailed =>
      'பதிவிறக்கம் செய்யப்பட்ட கோப்பை நீக்க முடியவில்லை';

  @override
  String get shuffleBy => 'மூலம் கலக்கவும்';

  @override
  String get shuffleLibrary => 'நூலகம்';

  @override
  String get shuffleGenre => 'வகை';

  @override
  String get posterDisplayTitle => 'காட்சி';

  @override
  String get posterImageType => 'பட வகை';

  @override
  String get imageTypePoster => 'சுவரொட்டி';

  @override
  String get imageTypeThumbnail => 'சிறுபடம்';

  @override
  String get imageTypeBanner => 'பேனர்';

  @override
  String get playlistAddFailed => 'பிளேலிஸ்ட்டில் சேர்க்க முடியவில்லை';

  @override
  String get playlistCreateFailed => 'பிளேலிஸ்ட்டை உருவாக்க முடியவில்லை';

  @override
  String get playlistNew => 'புதிய பிளேலிஸ்ட்';

  @override
  String get playlistCreate => 'உருவாக்கு';

  @override
  String get playlistCreateNew => 'புதிய பிளேலிஸ்ட்டை உருவாக்கவும்';

  @override
  String get playlistNoneFound => 'பிளேலிஸ்ட்கள் எதுவும் இல்லை';

  @override
  String get addToPlaylist => 'பிளேலிஸ்ட்டில் சேர்க்கவும்';

  @override
  String get removeFromPlaylist => 'பிளேலிஸ்ட்டிலிருந்து நீக்கவும்';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist பிளேலிஸ்ட்டிலிருந்து $item-ஐ அகற்றவா?';
  }

  @override
  String get removeFromPlaylistFailed => 'பிளேலிஸ்டிலிருந்து நீக்க முடியவில்லை';

  @override
  String get lyricsNotAvailable => 'பாடல் வரிகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get upNext => 'அடுத்து';

  @override
  String get playNext => 'அடுத்து விளையாடு';

  @override
  String get stillWatchingContent =>
      'பிளேபேக் இடைநிறுத்தப்பட்டது. நீங்கள் இன்னும் பார்க்கிறீர்களா?';

  @override
  String get stillWatchingStop => 'நிறுத்து';

  @override
  String get stillWatchingContinue => 'தொடரவும்';

  @override
  String skipSegment(String segment) {
    return '$segment ஐத் தவிர்';
  }

  @override
  String get liveTv => 'நேரலை டிவி';

  @override
  String get continueWatchingAndNextUp => 'தொடர்ந்து பார்த்து & அடுத்தது';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total பதிவிறக்குகிறது — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName பதிவிறக்குகிறது';
  }

  @override
  String get nextEpisode => 'அடுத்த எபிசோட்';

  @override
  String get moreFromThisSeason => 'இந்த சீசனில் இருந்து மேலும்';

  @override
  String get playerTooltipPlaybackSpeed => 'பின்னணி வேகம்';

  @override
  String get playerTooltipCastControls => 'காஸ்ட் கட்டுப்பாடுகள்';

  @override
  String get playerTooltipPlaybackQuality => 'பிட்ரேட்';

  @override
  String get playerTooltipEnterFullscreen => 'முழுத்திரையில் உள்ளிடவும்';

  @override
  String get playerTooltipExitFullscreen => 'முழுத்திரையிலிருந்து வெளியேறு';

  @override
  String get playerTooltipFloatOnTop => 'மேலே மிதக்க';

  @override
  String get playerTooltipExitFloatOnTop => 'மேலே மிதவை முடக்கு';

  @override
  String get playerTooltipPictureInPicture => 'படத்திற்குள் படம்';

  @override
  String get playerTooltipExitPictureInPicture =>
      'படத்திற்குள் படத்திலிருந்து வெளியேறு';

  @override
  String get playerPlayingInPictureInPicture =>
      'படத்திற்குள் படத்தில் இயங்குகிறது';

  @override
  String get playerTooltipLockLandscape => 'பூட்டு நிலப்பரப்பு';

  @override
  String get playerTooltipUnlockOrientation => 'சுழற்சியை அனுமதிக்கவும்';

  @override
  String get playerTooltipPrevious => 'முந்தையது';

  @override
  String get playerTooltipSeekBack => 'திரும்பி தேடுங்கள்';

  @override
  String get playerTooltipSeekForward => 'முன்னோக்கி தேடுங்கள்';

  @override
  String get playerTooltipMinimize => 'பிளேயரைச் சிறிதாக்கு';

  @override
  String get miniPlayerOpenPlayer => 'பிளேயரைத் திற';

  @override
  String get contextMenuMarkWatched => 'பார்த்ததாகக் குறி';

  @override
  String get contextMenuMarkUnwatched => 'பார்க்கப்படாததாகக் குறிக்கவும்';

  @override
  String get contextMenuAddToFavorites => 'பிடித்தவைகளில் சேர்க்கவும்';

  @override
  String get contextMenuRemoveFromFavorites => 'பிடித்தவையிலிருந்து அகற்று';

  @override
  String get contextMenuGoToSeason => 'பருவத்திற்குச் செல்லவும்';

  @override
  String get contextMenuGoToSeries => 'தொடருக்குச் செல்லவும்';

  @override
  String get contextMenuHideFromContinueWatching =>
      'தொடர்ந்து பார்க்கவும் பிரிவிலிருந்து மறை';

  @override
  String get contextMenuHideFromNextUp => 'அடுத்தது பிரிவிலிருந்து மறை';

  @override
  String get contextMenuAddToCollection => 'தொகுப்பில் சேர்';

  @override
  String get contextMenuRemoveFromCollection => 'தொகுப்பிலிருந்து நீக்கவும்';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$collection தொகுப்பிலிருந்து $item-ஐ நீக்கவா? இது உங்கள் நூலகத்தில் அப்படியே இருக்கும்.';
  }

  @override
  String get removeFromCollectionFailed => 'தொகுப்பிலிருந்து நீக்க முடியவில்லை';

  @override
  String get settingsAdministrationSubtitle => 'சேவையக நிர்வாக குழுவை அணுகவும்';

  @override
  String get settingsDynamicContent => 'டைனமிக் உள்ளடக்கம்';

  @override
  String get settingsDynamicContentSubtitle =>
      'மீடியா பார் மற்றும் காட்சி மேலடுக்குகள்';

  @override
  String get settingsAboutSubtitle =>
      'பயன்பாட்டின் பதிப்பு, சட்டத் தகவல் மற்றும் வரவுகள்';

  @override
  String get settingsSortServersBy => 'சேவையகங்களை வரிசைப்படுத்தவும்';

  @override
  String get settingsLastUsed => 'கடைசியாக பயன்படுத்தப்பட்டது';

  @override
  String get settingsAlphabetical => 'அகரவரிசைப்படி';

  @override
  String get settingsAllowSelfSignedCerts =>
      'சுய-கையொப்பமிட்ட சான்றிதழ்களை அனுமதி';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'சுய-கையொப்பமிட்ட அல்லது தனிப்பட்ட-CA TLS சான்றிதழ்களைப் பயன்படுத்தும் சர்வர்களை நம்பும். நீங்கள் கட்டுப்படுத்தும் சர்வர்களுக்கு மட்டும் இயக்கவும். இது எல்லா இணைப்புகளுக்கும் சான்றிதழ் சரிபார்ப்பை முடக்கும்.';

  @override
  String get untrustedServerCertificate =>
      'இந்தச் சேவையகத்தின் சான்றிதழ் நம்பகமானது அல்ல. இது உங்கள் சொந்தச் சேவையகமாக இருந்து, சுய கையொப்பமிட்ட அல்லது தனிப்பட்ட சான்றிதழைப் பயன்படுத்தினால், இங்கே அனுமதிக்கலாம்.';

  @override
  String get clientCertTitle => 'கிளையன்ட் சான்றிதழ்';

  @override
  String clientCertHost(String host) {
    return '$host-க்கான சான்றிதழ்';
  }

  @override
  String get clientCertChooseFile => 'கோப்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String get clientCertPassword => 'சான்றிதழ் கடவுச்சொல்';

  @override
  String get clientCertStartUpload => 'மொபைலிலிருந்து அனுப்பு';

  @override
  String get clientCertUploadHint =>
      'உங்கள் மொபைலில் இந்தக் குறியீட்டை ஸ்கேன் செய்யவும் அல்லது அதன் உலாவியில் முகவரியைத் திறந்து, கோப்பைத் தேர்ந்தெடுத்து அதன் கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String get clientCertStopUpload => 'காத்திருப்பதை நிறுத்து';

  @override
  String get clientCertNoFileData =>
      'கோப்பைப் படிக்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get clientCertPickFailed => 'கோப்புத் தேர்வியைத் திறக்க முடியவில்லை.';

  @override
  String get clientCertUploadFailed =>
      'பதிவேற்றப் பக்கத்தைத் தொடங்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get clientCertNoSecureStorage =>
      'இந்தச் சாதனத்தில் பாதுகாப்பான சேமிப்பகம் இல்லாததால், சான்றிதழைச் சேமிக்க முடியாது. Linux-இல் libsecret-ஐ நிறுவி மீண்டும் முயலவும்.';

  @override
  String get clientCertDecodeFailed =>
      'அந்தக் கோப்பைச் சான்றிதழாகப் படிக்க முடியவில்லை. அது .p12 அல்லது .pfx கோப்பு என்பதை உறுதிப்படுத்தவும்.';

  @override
  String get clientCertWrongPassword =>
      'அந்தக் கடவுச்சொல் இந்தச் சான்றிதழைத் திறக்கவில்லை.';

  @override
  String get clientCertRequired =>
      'இந்தச் சேவையகத்திற்குக் கிளையன்ட் சான்றிதழ் (mTLS) தேவை. தொடர, இந்த ஹோஸ்டுக்கு ஒன்றைச் சேர்க்கவும்.';

  @override
  String clientCertExpired(String date) {
    return 'இந்தச் சேவையகத்தின் சான்றிதழ் $date அன்று காலாவதியானது. தொடர, அதை மாற்றவும்.';
  }

  @override
  String get clientCertAddButton => 'கிளையன்ட் சான்றிதழைச் சேர்க்கவும்';

  @override
  String get settingsClientCertificates => 'கிளையன்ட் சான்றிதழ்கள்';

  @override
  String get settingsClientCertificatesSubtitle =>
      'சான்றிதழ் தேவைப்படும் சேவையகங்களுக்கு (mTLS) இந்தச் செயலி வழங்கும் சான்றிதழ்கள்';

  @override
  String get clientCertSubject => 'உரிமையாளர்';

  @override
  String clientCertExpires(String date) {
    return '$date அன்று காலாவதியாகும்';
  }

  @override
  String get clientCertReplace => 'மாற்றவும்';

  @override
  String get clientCertAdd => 'சான்றிதழைச் சேர்க்கவும்';

  @override
  String get clientCertAddHostPrompt =>
      'எந்தச் சேவையக ஹோஸ்டுக்குச் சான்றிதழ் தேவை?';

  @override
  String get itemBlockedByParentalControls => 'இது கிடைக்கவில்லை';

  @override
  String get blockedRatingsCeilingHint =>
      'ஒரு வயது மதிப்பீட்டைத் தடுத்தால், அதைவிட உயர்ந்த அனைத்தும் தடுக்கப்படும்.';

  @override
  String get blockedRatingsUnrankedSection => 'தன்னை மட்டுமே தடுக்கும்';

  @override
  String get settingsHomePage => 'முகப்பு பக்கம்';

  @override
  String get settingsTwentyFourHourClock => '24 மணி நேர கடிகாரம்';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'கடிகாரம் எங்கு காட்டப்பட்டாலும் 24-மணி நேர வடிவமைப்பைப் பயன்படுத்தவும்';

  @override
  String get settingsDateFormat => 'தேதி வடிவம்';

  @override
  String get settingsDateFormatDescription =>
      'நாட்காட்டி மற்றும் வெளியீட்டுத் தேதிகளுக்கு மாதம்-நாள், நாள்-மாதம் அல்லது பிராந்திய இயல்புநிலையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get dateFormatSystem => 'பிராந்திய இயல்புநிலை';

  @override
  String get dateFormatMonthDay => 'மாதம் / நாள் (நவ 10)';

  @override
  String get dateFormatDayMonth => 'நாள் / மாதம் (10 நவ)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் ஷஃபிள் பட்டனைக் காட்டு';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் வகைகள் பொத்தானைக் காட்டு';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் பிடித்தவை பொத்தானைக் காட்டு';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'சேவையகத்தில் நேரலைத் தொலைக்காட்சி நூலகம் இருக்கும்போது, வழிசெலுத்தல் பட்டியில் நேரலைத் தொலைக்காட்சிப் பொத்தானைக் காட்டும்';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் நூலகங்கள் பொத்தானைக் காட்டு';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் Seerr பட்டனைக் காட்டு';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'மேல் வழிசெலுத்தல் பட்டியில் உரை லேபிள்களை எப்போதும் காட்டு';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ஒரு நூலகத்திற்கு முகப்புப் பக்கத் தெரிவுநிலையை நிலைமாற்று. மாற்றங்கள் நடைமுறைக்கு வர Moonfin ஐ மீண்டும் தொடங்கவும்.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'மீடியா பார் & உள்ளூர் மாதிரிக்காட்சிகள்';

  @override
  String get settingsVisualOverlays => 'காட்சி மேலடுக்குகள்';

  @override
  String get settingsSeasonalSurprise => 'பருவகால ஆச்சரியம்';

  @override
  String get useNativeEmulator => 'நேரடி எமுலேஷன்';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS இணைய பிளேயருக்குப் பதிலாக நேரடிக் கோர்களுடன் கேம்களை விளையாடவும்';

  @override
  String get emulatorCores => 'எமுலேட்டர் கோர்கள்';

  @override
  String get emulatorCoresSubtitle =>
      'கேம்களை நேரடியாக விளையாடச் சிஸ்டம்களைப் பதிவிறக்கவும்';

  @override
  String get emulatorCoresDescription =>
      'எந்தச் சிஸ்டம்களை நிறுவ வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும். இந்தக் கோர்கள் libretro திட்டத்தால் வழங்கப்படுகின்றன; இவை கேம்களை உலாவிக்குப் பதிலாக நேரடியாகச் செயல்படுத்த உதவுகின்றன.';

  @override
  String get emulatorCoreDownloading => 'பதிவிறக்குகிறது';

  @override
  String get emulatorCoreUnavailable => 'இந்தச் சாதனத்திற்குக் கிடைக்காது';

  @override
  String get emulatorCoreDownloadFailed =>
      'கோரைப் பதிவிறக்க முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system அமைப்புகளை இயல்புநிலைக்கு மீட்டமைக்கவும்';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'அமைப்புகள் இயல்புநிலைக்கு மீட்டமைக்கப்பட்டன.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'அமைப்புகளை மீட்டமைக்க முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String get downloadedGames => 'பதிவிறக்கிய கேம்கள்';

  @override
  String get downloadedGamesSubtitle =>
      'கேம் கோப்புகள் பயன்படுத்தும் இடத்தைக் காலியாக்கவும்';

  @override
  String get downloadedGamesDescription =>
      'கேம்கள் இயங்குவதற்கு முன் இந்தச் சாதனத்திற்கு நகலெடுக்கப்படும். இடத்தைக் காலியாக்க, முடித்த கேம்களை அகற்றவும். சேமிப்புத் தரவுகள் சேவையகத்தில் பாதுகாக்கப்படும்; அவை நீக்கப்படாது.';

  @override
  String get downloadedGamesEmpty =>
      'இந்தச் சாதனத்தில் இன்னும் எந்தக் கேமும் பதிவிறக்கப்படவில்லை.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count கேம்கள், $size';
  }

  @override
  String get removeAllDownloadedGames => 'அனைத்தையும் அகற்று';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'இந்தச் சாதனத்திலிருந்து $title-ஐ அகற்றவா? அடுத்த முறை விளையாடும்போது இது மீண்டும் பதிவிறக்கப்படும்.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'பதிவிறக்கிய அனைத்துக் கேம்களையும் இந்தச் சாதனத்திலிருந்து அகற்றவா? அடுத்த முறை விளையாடும்போது அவை மீண்டும் பதிவிறக்கப்படும்.';

  @override
  String get settingsHigh => 'உயர்';

  @override
  String get settingsLow => 'குறைந்த';

  @override
  String get settingsCustomPath => 'தனிப்பயன் பாதை';

  @override
  String get settingsEnterDownloadFolderPath =>
      'பதிவிறக்க கோப்புறை பாதையை உள்ளிடவும்';

  @override
  String get settingsConcurrentDownloads => 'ஒரே நேரத்தில் பதிவிறக்கங்கள்';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'ஒரே நேரத்தில் பதிவிறக்குவதற்கான அதிகபட்ச உருப்படிகள்.';

  @override
  String get settingsAppInfo => 'பயன்பாட்டுத் தகவல்';

  @override
  String get settingsReportAnIssue => 'ஒரு சிக்கலைப் புகாரளிக்கவும்';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHub இல் சிக்கல் டிராக்கரைத் திறக்கவும்';

  @override
  String get settingsJoinDiscord => 'Discord இல் சேரவும்';

  @override
  String get settingsJoinDiscordSubtitle => 'சமூகத்துடன் அரட்டையடிக்கவும்';

  @override
  String get settingsJoinTheDiscord => 'Discord இல் சேரவும்';

  @override
  String get settingsSupportMoonfin => 'ஆதரவு Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'டெவலப்பருக்கு ஒரு காபி வழங்குங்கள்';

  @override
  String get settingsLegal => 'சட்டபூர்வமானது';

  @override
  String get settingsLicenses => 'உரிமங்கள்';

  @override
  String get settingsOpenSourceLicenseNotices => 'திறந்த மூல உரிம அறிவிப்புகள்';

  @override
  String get settingsPrivacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin உங்கள் தரவை எவ்வாறு கையாள்கிறது';

  @override
  String get settingsCheckForUpdates => 'புதுப்பிப்புகளைச் சரிபார்க்கவும்';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'சமீபத்திய Moonfin வெளியீட்டைப் பார்க்கவும்';

  @override
  String get settingsBoth => 'இரண்டும்';

  @override
  String get settingsShuffleContentTypeFilter =>
      'உள்ளடக்க வகை வடிகட்டியை கலக்கவும்';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ஆடியோ டிராக்குகள், செயலாக்கம் மற்றும் பாஸ்த்ரூ விருப்பங்கள்';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'தானியங்கு பின்னணி மற்றும் வரிசைமுறை';

  @override
  String get settingsSyncplaySubtitle =>
      'குழு அமர்வுகளுக்கான ஒத்திசைவு தர்க்கம்';

  @override
  String get settingsSkipIntrosAndOutros =>
      'அறிமுகங்கள் மற்றும் அவுட்ரோக்களை தவிர்க்கவா?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment பகுதிகள்';
  }

  @override
  String get settingsMediaSegmentCountdown => 'மீடியா பிரிவு கவுண்ட்டவுன்';

  @override
  String get settingsProgressBar => 'முன்னேற்றப் பட்டி';

  @override
  String get settingsTimer => 'டைமர்';

  @override
  String get settingsNone => 'எதுவுமில்லை';

  @override
  String get settingsSkipButtonAutoHide => 'தவிர் பொத்தானைத் தானாக மறை';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'சில வினாடிகளுக்குப் பிறகு அறிமுகத்தையும் நன்றியுரையையும் தவிர்க்கும் பொத்தான் தானாக மறையும்.';

  @override
  String get settingsPromptUser => 'உடனடி பயனர்';

  @override
  String get settingsSkip => 'தவிர்க்கவும்';

  @override
  String get settingsDoNothing => 'எதுவும் செய்யாதே';

  @override
  String get settingsMaxBitrateDescription =>
      'ஸ்ட்ரீமிங் பிட்ரேட்டை மூடவும். இந்த வரம்புக்கு மேலே உள்ள உள்ளடக்கம் பொருத்தமாக மாற்றியமைக்கப்படும்.';

  @override
  String get settingsMaxResolutionDescription =>
      'பிளேயர் கோரும் அதிகபட்ச தெளிவுத்திறனை வரம்பிடவும். உயர் தெளிவுத்திறன் உள்ளடக்கம் குறியிடப்படும்.';

  @override
  String get settingsPlayerZoomDescription =>
      'திரைக்கு ஏற்றவாறு வீடியோ எவ்வாறு அளவிடப்பட வேண்டும்.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'பிளேபேக் என்ஜின் (ஆண்ட்ராய்டு டிவி)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV சாதனங்களில் இயல்புநிலை பின்னணி இயந்திரத்தைத் தேர்வுசெய்யவும். மாற்றங்கள் அடுத்த பின்னணி அமர்வுக்கு பொருந்தும்.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (பரிந்துரைக்கப்பட்டது)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (மரபு)';

  @override
  String get settingsRedetectDisplay => 'திரையை மீண்டும் கண்டறியவும்';

  @override
  String get settingsRedetectDisplayDescription =>
      'தொலைக்காட்சி ஆதரிக்கும் HDR வடிவங்களை மீண்டும் கண்டறியவும். தொலைக்காட்சி அல்லது ரிசீவர் தாமதமாக இயக்கப்பட்டதால் Dolby Vision அல்லது HDR10 உள்ளடக்கங்கள் மாற்றுக்குறியாக்கம் செய்யப்பட்டால் இதைப் பயன்படுத்தவும்.';

  @override
  String get settingsDisplayIsSdr => 'எனது தொலைக்காட்சி HDR அல்ல';

  @override
  String get settingsDisplayIsSdrDescription =>
      'இந்தத் திரைக்கு HDR ஆதரவை அறிவிப்பதை நிறுத்தவும். உங்கள் தொலைக்காட்சியால் காட்ட முடியாத HDR வடிவத்தைத் தொடர்ந்து கண்டறிந்தால் மட்டுமே இதைப் பயன்படுத்தவும்.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'திரை மீண்டும் கண்டறியப்பட்டது: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'HDR வடிவங்கள் எதுவும் கண்டறியப்படவில்லை';

  @override
  String get settingsDisplayMarkedSdr => 'திரை SDR ஆகச் சேமிக்கப்பட்டது';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision ஃபால்பேக்';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision டிகோடிங் இல்லாத சாதனங்களில் Dolby Vision தலைப்புகளுக்கான நடத்தை.';

  @override
  String get settingsAskEachTime => 'ஒவ்வொரு முறையும் கேளுங்கள்';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 ஃபால்பேக்கை விரும்பு';

  @override
  String get settingsPreferServerTranscode => 'சர்வர் டிரான்ஸ்கோடை விரும்பு';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision சுயவிவரம் 7 நேரடி விளையாட்டு';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision சுயவிவரம் 7 மேம்படுத்தல்-அடுக்கு ஸ்ட்ரீம்கள் இயக்கப்பட வேண்டுமா என்பதைக் கட்டுப்படுத்துகிறது.';

  @override
  String get settingsAutoAftkrtEnabled => 'தானியங்கி';

  @override
  String get settingsEnabledOnThisDevice => 'இயக்கப்பட்டது';

  @override
  String get settingsDisabledPreferTranscode => 'ஆஃப்';

  @override
  String get settingsResumeRewindDescription =>
      'பிளேபேக்கை மீண்டும் தொடங்கும் போது (தொடர்ந்து பார்ப்பது அல்லது மீடியா உருப்படி பக்கத்திலிருந்து), எத்தனை வினாடிகள் திரும்பப் பெற வேண்டும்?';

  @override
  String get settingsUnpauseRewindDescription =>
      'இடைநிறுத்தம் பட்டனை அழுத்திய பின் பிளேபேக்கை மீண்டும் தொடங்கும் போது, ​​எத்தனை வினாடிகள் திரும்ப திரும்ப வேண்டும்?';

  @override
  String get settingsSkipBackLengthDescription =>
      'ரிவைண்ட் பட்டனை அழுத்திய பிறகு எத்தனை வினாடிகள் பின்வாங்க வேண்டும்.';

  @override
  String get settingsOneSecond => '1 வினாடி';

  @override
  String get settingsThreeSeconds => '3 வினாடிகள்';

  @override
  String get settingsFortyFiveSeconds => '45 வினாடிகள்';

  @override
  String get settingsSixtySeconds => '60 வினாடிகள்';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ஃபாஸ்ட் ஃபார்வர்ட் பட்டனை அழுத்திய பிறகு எத்தனை வினாடிகள் முன்னோக்கி குதிக்க வேண்டும்.';

  @override
  String get settingsHideControlsAfter => 'கட்டுப்பாடுகளை மறைக்கும் நேரம்';

  @override
  String get settingsHideControlsAfterDescription =>
      'கடைசியாகப் பொத்தானை அழுத்திய, தட்டிய அல்லது மவுஸை நகர்த்திய பிறகு பிளேயர் கட்டுப்பாடுகள் எவ்வளவு நேரம் திரையில் இருக்கும்.';

  @override
  String get settingsHdrControlsDimming => 'HDR-இல் கட்டுப்பாட்டு மங்கல்';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR வீடியோவின் அருகே வெள்ளை நிறம் மிகவும் பிரகாசமாகத் தெரியும்; எனவே இயக்கத்தின்போது கட்டுப்பாடுகள் இந்த அளவுக்கு மங்கும்.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'வெளிப்புற குறிவிலக்கிக்கு பிட்ஸ்ட்ரீம் ஏசி3';

  @override
  String get settingsCinemaMode => 'சினிமா பயன்முறை';

  @override
  String get settingsCinemaModeSubtitle =>
      'முக்கிய அம்சத்திற்கு முன் டிரெய்லர்கள்/ப்ரீரோல்களை இயக்கவும்';

  @override
  String get settingsCinemaModeEpisodes => 'அத்தியாயங்களுக்கான Cinema Mode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'தொடர் அத்தியாயங்களுக்கு முன்பும் முன்னோட்ட வீடியோக்களை இயக்கு';

  @override
  String get settingsNextUpDisplayDescription =>
      'எபிசோட் கலைப்படைப்பு மற்றும் விளக்கத்துடன் கூடிய முழு அட்டையையும் நீட்டிக்கப்பட்டுள்ளது. மினிமல் ஒரு சிறிய கவுண்டவுன் மேலடுக்கைக் காட்டுகிறது. செயலிழந்தவர் ப்ராம்ட்டை முழுவதுமாக மறைக்கிறது.';

  @override
  String get settingsShort => 'குறுகிய';

  @override
  String get settingsLong => 'நீளமானது';

  @override
  String get settingsVeryLong => 'மிக நீளமானது';

  @override
  String get settingsVideoStartDelay => 'வீடியோ தொடங்குவதில் தாமதம்';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'நேரடி தொலைக்காட்சி நேரடி';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'நேரலை டிவியில் நேரடியாக விளையாடுவதை இயக்கு';

  @override
  String get settingsOpenGroups => 'குழுக்களைத் திற';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay குழுக்களை உருவாக்கவும், சேரவும் அல்லது நிர்வகிக்கவும்';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay இயக்கப்பட்டது';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'குழு பார்க்கும் அம்சங்களை இயக்கவும்';

  @override
  String get settingsSyncplayButton => 'SyncPlay பட்டன்';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'வழிசெலுத்தல் பட்டியில் SyncPlay பொத்தானைக் காட்டு';

  @override
  String get settingsSyncplayAdvancedCorrection => 'மேம்பட்ட திருத்தம்';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'நேர்த்தியான ஒத்திசைவு தர்க்கத்தை இயக்கு';

  @override
  String get settingsSyncplaySyncCorrection => 'ஒத்திசைவு திருத்தம்';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ஒத்திசைவில் இருக்க, பிளேபேக்கைத் தானாகச் சரிசெய்யவும்';

  @override
  String get settingsSyncplaySpeedToSync => 'ஒத்திசைவுக்கான வேகம்';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'ஒத்திசைக்க, பின்னணி வேக சரிசெய்தலைப் பயன்படுத்தவும்';

  @override
  String get settingsSyncplaySkipToSync => 'ஒத்திசைவுக்குச் செல்லவும்';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'ஒத்திசைக்க தேடுவதைப் பயன்படுத்தவும்';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'குறைந்தபட்ச வேக தாமதம்';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'அதிகபட்ச வேக தாமதம்';

  @override
  String get settingsSyncplaySpeedDuration => 'வேக காலம்';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'குறைந்தபட்ச ஸ்கிப் தாமதம்';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay கூடுதல் ஆஃப்செட்';

  @override
  String get onNow => 'இப்போது';

  @override
  String get collections => 'தொகுப்புகள்';

  @override
  String get lastPlayed => 'கடைசியாக விளையாடியது';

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
    return 'சமீபத்தில் வெளியான $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'அடுத்த அத்தியாயத்தைத் தானாக இயக்கு';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'கிடைக்கும்போது அடுத்த அத்தியாயத்தைத் தானாக இயக்கும்.';

  @override
  String get skipSilenceTitle => 'அமைதியைத் தவிர்';

  @override
  String get skipSilenceSubtitle =>
      'ஸ்ட்ரீம் ஆதரிக்கும்போது அமைதியான ஆடியோ பிரிவுகளைத் தானாகத் தவிர்க்கும்.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'வெளிப்புற ஆடியோ விளைவுகளை அனுமதி';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'ஈக்வலைசர் மற்றும் விளைவு ஆப்ஸ் (எ.கா. Wavelet) Media3 இயக்க அமர்வுகளுடன் இணைய அனுமதிக்கும்.';

  @override
  String get disableTunnelingTitle => 'டன்னலிங்கை முடக்கு';

  @override
  String get disableTunnelingSubtitle =>
      'டன்னல் இல்லாத இயக்கத்தைக் கட்டாயப்படுத்தும். டன்னலிங் ஆடியோ/வீடியோ தடைகள் உள்ள சாதனங்களில் பயனுள்ளது.';

  @override
  String get enableTunnelingTitle => 'டன்னலிங்கை இயக்கு';

  @override
  String get enableTunnelingSubtitle =>
      'மேம்பட்டது. ஆடியோ மற்றும் வீடியோவை இணைந்த வன்பொருள் பாதை வழியாக அனுப்பும். சில சாதனங்களில் ஆடியோ/வீடியோ தடைகளை ஏற்படுத்துவதால் இயல்பாக அணைக்கப்பட்டுள்ளது.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision சுயவிவரம் 7 ஐ HEVC உடன் மேப் செய்';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV அல்லாத சாதனங்களில் Dolby Vision சுயவிவரம் 7 ஸ்ட்ரீம்களை HDR10-இணக்கமான HEVC ஆக இயக்கும்.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'HDR10+ கொண்ட Dolby Vision வீடியோக்களை HDR10+ ஆக இயக்கவும்';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ உடன் வரும் வீடியோக்களிலிருந்து Dolby Vision அடுக்கை நீக்கவும். அத்தகைய வீடியோக்கள் ஒலியுடன் கறுப்புத் திரையை மட்டும் காட்டினால் இதை இயக்கவும்.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'உள்ளமைந்த வசன வரி பாணிகளைப் பயன்படுத்து';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'வசன வரி தடத்தில் உள்ளமைந்த வண்ணங்கள், எழுத்துருக்கள் மற்றும் இருப்பிடத்தைப் பயன்படுத்தும். உங்கள் வசன வரி பாணி விருப்பங்களைப் பயன்படுத்த இதை முடக்கவும்.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'உள்ளமைந்த வசன வரி எழுத்துரு அளவுகளைப் பயன்படுத்து';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'வசன வரி தடத்தில் உள்ளமைந்த எழுத்துரு-அளவு குறிப்புகளைப் பயன்படுத்தும். உங்கள் பாணி விருப்பங்களில் உள்ள வசன வரி அளவைப் பயன்படுத்த இதை முடக்கவும்.';

  @override
  String get showMediaDetailsOnLibraryPage => 'மீடியா விவரங்களைக் காட்டு';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'நூலகப் பக்கங்களின் மேலே தேர்ந்தெடுக்கப்பட்ட உருப்படியின் விவரங்களைக் காட்டும்.';

  @override
  String get libraryCardTitles => 'சுவரொட்டிகளின் கீழ் தலைப்புகள்';

  @override
  String get libraryCardTitlesDescription =>
      'நூலகக் கட்டங்களில் ஒவ்வொரு உருப்படியின் தலைப்பையும் விவரங்களையும் அதன் படத்தின் கீழ் காட்டு.';

  @override
  String get useDetailedSubHeadings =>
      'விரிவான துணைத் தலைப்புகளைப் பயன்படுத்து';

  @override
  String get useDetailedSubHeadingsDescription =>
      'நூலகப் பக்கங்களில் விரிவான அல்லது எளிய துணை வரிசையைக் காட்டும்.';

  @override
  String get savedThemesDeleteDialogTitle => 'சேமித்த தீமை நீக்கவா?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'இந்தச் சாதனத்தின் கேசிலிருந்து \"$themeName\" ஐ அகற்றவா?';
  }

  @override
  String get themeStore => 'தீம் ஸ்டோர்';

  @override
  String get themeStoreSubtitle => 'சமூகத் தீம்களை உலாவிச் சேமிக்கவும்';

  @override
  String get themeStoreDescription =>
      'மற்ற சேமித்த தீம்களைப் போலப் பயன்படுத்த ஒரு தீமைச் சேமிக்கவும்.';

  @override
  String get themeStoreEmpty => 'இப்போது தீம்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get themeStoreLoadFailed =>
      'தீம் ஸ்டோரை ஏற்ற முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get themeStoreSave => 'சேமி';

  @override
  String get themeStoreSaveAndApply => 'சேமித்துப் பயன்படுத்து';

  @override
  String get themeStoreSaved => 'சேமிக்கப்பட்டது';

  @override
  String get themeStoreInvalidMessage => 'இந்தத் தீமை ஏற்ற முடியவில்லை.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'இந்தத் தீமைப் பதிவிறக்க முடியவில்லை. உங்கள் இணைய இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" சேமிக்கப்பட்டது.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'இந்தச் சாதனத்திலிருந்து \"$themeName\" நீக்கப்பட்டது.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" ஐ நீக்க முடியவில்லை.';
  }

  @override
  String get savedThemesTitle => 'சேமித்த தீம்கள்';

  @override
  String get savedThemesEmpty =>
      'இந்த சர்வருக்கான சேமித்த தீம்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get savedThemesListDescription =>
      'உங்கள் சேவையகத்தில் உள்ள தீம்களும் Theme Store-இலிருந்து நீங்கள் சேமித்த தீம்களும் இங்கே இருக்கும். Theme Store தீம்களை மட்டுமே இங்கே நீக்க முடியும்.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • தற்போது செயலில்';
  }

  @override
  String get savedThemesDeleteTooltip => 'சேமித்த தீமை நீக்கு';

  @override
  String get savedThemesManageSubtitle =>
      'இந்தச் சாதனத்தில் பதிவிறக்கிய செருகுநிரல் தீம்களை நிர்வகிக்கவும்';

  @override
  String get themePreview => 'முன்னோட்டம்';

  @override
  String get themePreviewKeep => 'வைத்துக்கொள்';

  @override
  String get themePreviewRevert => 'திரும்பப் பெறு';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName தனித் தளவமைப்பைக் கொண்டுள்ளது';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'இந்தச் சாதனத்திலும் இதன் தளவமைப்பைப் பயன்படுத்தவா? இது மாற்றும் அமைப்புகள்: $settings.';
  }

  @override
  String get themeLayoutUse => 'இதன் தளவமைப்பைப் பயன்படுத்து';

  @override
  String get themeLayoutKeepMine => 'என்னுடையதை வைத்திரு';

  @override
  String get themeLayoutRestore => 'எனது முந்தைய தளவமைப்பை மீட்டெடுக்கவும்';

  @override
  String get themeLayoutScreens => 'விவரப் பக்கத் தளவமைப்பு';

  @override
  String get themeLayoutMediaBar => 'மீடியா பார் தளவமைப்பு';

  @override
  String get themeScreenLayouts => 'தீமின் தளவமைப்பைப் பயன்படுத்து';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'மேலே உள்ள பயன்முறைக்குப் பதிலாக, $themeName மீடியா பட்டியைத் தனது பாணியில் அமைக்கும்';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'மேலே உள்ள பாணிக்குப் பதிலாக, $themeName இந்தப் பக்கத்தைத் தனக்குரிய வகையில் அமைக்கும்';
  }

  @override
  String get themeEditor => 'தீம் எடிட்டர்';

  @override
  String get themeEditorSubtitle =>
      'உங்கள் உலாவியில் Moonfin தீம் எடிட்டரைத் திறக்கும்';

  @override
  String get homeScreen => 'முகப்புத் திரை';

  @override
  String get bottomBar => 'கீழ்ப் பட்டி';

  @override
  String get homeRowsStyleClassic => 'கிளாசிக்';

  @override
  String get homeRowsStyleModern => 'மாடர்ன்';

  @override
  String get homeRowsStyleCarousel => 'கரோசல்';

  @override
  String get homeRowsSection => 'முகப்பு வரிசைகள்';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'கிளாசிக் ஒவ்வொரு வரிசைக்கும் படவகை மற்றும் தகவல் மேலடுக்கைத் தக்கவைக்கும். மாடர்ன் போர்ட்ரெய்ட்-டு-பேக்டிராப் வரிசைகளைப் பயன்படுத்தும்.';

  @override
  String get modernCardsOnMyMediaRow =>
      '\'எனது மீடியா\' வரிசையில் நவீன அட்டைகள்';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'முன்னிலைப்படும்போது விரிவடையும் தனிப்பயனாக்கக்கூடிய சுவரொட்டிகளைக் காட்டவும். எப்போதும் கிடைமட்டச் சிறுபடத்தைக் காட்ட இதை முடக்கவும்.';

  @override
  String get homeRowsAllRows => 'அனைத்து வரிசைகளும்';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '‘அனைத்து வரிசைகளையும் பின்பற்று’ என அமைக்கப்பட்ட வரிசைகள் இதைப் பயன்படுத்தும்';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '‘அனைத்து வரிசைகளையும் பின்பற்று’ என அமைக்கப்பட்ட வரிசைகளுக்கான அட்டைப் படம்';

  @override
  String get homeRowTypeCarouselDescription => 'வரிசைக்குக் கீழே விவரப் பேனல்';

  @override
  String get homeRowTypeModernDescription =>
      'அட்டைக்குக் கீழே சுருக்கமான தகவல் வரி';

  @override
  String get homeRowTypeClassicDescription =>
      'பட வகையைத் தேர்ந்தெடுக்கலாம், விவரங்கள் முகப்பின் மேலே காட்டப்படும்';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'அட்டைகளின் வடிவம் மாறாது, விவரங்கள் இருக்காது';

  @override
  String get homeRowFollowAllRows => 'அனைத்து வரிசைகளையும் பின்பற்று';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'தற்போது $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'அனைத்து வரிசைகளையும் பின்பற்று ($type)';
  }

  @override
  String get homeRowDetailsOn => 'விவரங்கள் இயக்கத்தில்';

  @override
  String get homeRowDetailsOff => 'விவரங்கள் முடக்கத்தில்';

  @override
  String get homeRowDetailsCarouselDescription =>
      'தேர்ந்தெடுக்கப்பட்ட உருப்படியின் விவரங்களை வரிசைக்குக் கீழுள்ள பேனலில் காட்டும்';

  @override
  String get homeRowDetailsModernDescription =>
      'தேர்ந்தெடுக்கப்பட்ட உருப்படியின் மதிப்பீடுகளையும் சுருக்கத்தையும் அதன் அட்டைக்குக் கீழே காட்டும்';

  @override
  String get homeRowDetailsClassicDescription =>
      'தேர்ந்தெடுக்கப்பட்ட உருப்படியின் விவரங்களை முகப்பின் மேலே காட்டும்';

  @override
  String get homeRowImageTypeDescription => 'இந்த வரிசைக்கான அட்டைப் படம்';

  @override
  String get homeRowOptions => 'விருப்பங்கள்';

  @override
  String get homeRowShowOnHome => 'முகப்பில் காட்டு';

  @override
  String get homeRowMusicNote =>
      'இசை வரிசைகளில் சதுரப் படங்கள் மட்டுமே இருக்கும், விவரங்கள் காட்டப்படாது; எனவே கரோசல், பட வகை மற்றும் விவரங்கள் இங்கு இல்லை.';

  @override
  String get homeRowMyMediaNote =>
      '‘எனது மீடியா’ அதன் நூலகக் கட்டங்களை மட்டுமே காட்டும், விவரங்களைக் காட்டாது; எனவே கரோசல், பட வகை மற்றும் விவரங்கள் இங்கு இல்லை.';

  @override
  String get homeRowMergedNextUpNote =>
      '‘தொடர்ந்து பார்க்க’ வரிசையுடன் இணைக்கப்பட்டுள்ளது; இந்த வரிசையின் தோற்றத்தை அதுவே தீர்மானிக்கும்.';

  @override
  String get sortOrder => 'வரிசை முறை';

  @override
  String get ascending => 'ஏறுவரிசை';

  @override
  String get descending => 'இறங்கு வரிசை';

  @override
  String get displayFavoritesRows => 'பிடித்தவை வரிசைகளைக் காட்டு';

  @override
  String get displayFavoritesRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் பிடித்த திரைப்படங்கள், தொடர்கள் மற்றும் பிற பிடித்தவை வரிசைகளைக் காட்டும்.';

  @override
  String get favoritesRowSorting => 'பிடித்தவை வரிசை வரிசையாக்கம்';

  @override
  String get favoritesRowSortingDescription =>
      'பிடித்தவை வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get favoritesRowSortOrderDescription =>
      'பிடித்தவை வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get displayCollectionsRows => 'தொகுப்பு வரிசைகளைக் காட்டு';

  @override
  String get displayCollectionsRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் தொகுப்பு வரிசைகளைக் காட்டும்.';

  @override
  String get collectionsRowSorting => 'தொகுப்பு வரிசை வரிசையாக்கம்';

  @override
  String get collectionsRowSortingDescription =>
      'தொகுப்பு வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get collectionsRowSortOrderDescription =>
      'தொகுப்புகள் வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get collectionsRowShowEpisodes => 'தனித்தனி அத்தியாயங்களைக் காட்டு';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'ஒவ்வொரு அத்தியாயத்தையும் தனித்தனியாகக் காட்டத் தொடர்களை விரிவாக்கவும்.';

  @override
  String get displayGenresRows => 'வகை வரிசைகளைக் காட்டு';

  @override
  String get displayGenresRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் வகை வரிசைகளைக் காட்டும்.';

  @override
  String get genresRowSorting => 'வகை வரிசை வரிசையாக்கம்';

  @override
  String get genresRowSortingDescription =>
      'வகை வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get genresRowSortOrderDescription =>
      'வகைகள் வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get genresRowItems => 'வகை வரிசை உருப்படிகள்';

  @override
  String get genresRowItemsDescription =>
      'வகை வரிசைகளில் திரைப்படங்கள், தொடர்கள் அல்லது இரண்டையும் காட்டும்.';

  @override
  String get displayStudiosRows => 'ஸ்டுடியோ வரிசையைக் காட்டு';

  @override
  String get displayStudiosRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் ஸ்டுடியோ வரிசையைக் காட்டும்.';

  @override
  String get sinceYouWatched => 'நீங்கள் பார்த்ததைத் தொடர்ந்து';

  @override
  String get sinceYouWatchedRowTitle => 'நீங்கள் பார்த்ததால்';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'நீங்கள் \"$title\" பார்த்ததைத் தொடர்ந்து';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'நீங்கள் பார்த்ததைத் தொடர்ந்து வரிசை $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      '\'நீங்கள் பார்த்ததைத் தொடர்ந்து\' வரிசைகளைக் காட்டு';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் \'நீங்கள் பார்த்ததைத் தொடர்ந்து\' வரிசைகளைக் காட்டித் தனிப்பயனாக்கவும்.';

  @override
  String get sinceYouWatchedSource => 'பரிந்துரை மூலம்';

  @override
  String get sinceYouWatchedSourceDescription =>
      'பரிந்துரை மூலத்தைத் தேர்ந்தெடுக்கவும் (Moonfin Recommends தனிப்பயன் உள்ளூர் வழிமுறை, உங்கள் ஊடகச் சேவையகத்தின் Server Recommends அல்லது TMDb ஒற்றுமை அளவீடுகள். குறிப்பு: ஆன்லைன் பரிந்துரைகளுக்கு Seerr ஒருங்கிணைப்பு தேவை).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin பரிந்துரைகள்';

  @override
  String get sinceYouWatchedSourceServer => 'சேவையகப் பரிந்துரைகள்';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb ஒற்றுமை';

  @override
  String get sinceYouWatchedSourceType => 'மூல வகை';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'பரிந்துரைக்க வேண்டிய உருப்படிகளின் வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get sinceYouWatchedSourceItem => 'மூல உருப்படி';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'பரிந்துரைகளுக்கு அடிப்படையாக எந்த மூல உருப்படியைப் பயன்படுத்த வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்';

  @override
  String get sinceYouWatchedRecentlyWatched => 'சமீபத்தில் பார்த்தவை';

  @override
  String get sinceYouWatchedNumRows => 'சேர்க்க வேண்டிய வரிசைகளின் எண்ணிக்கை';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'எத்தனை \'நீங்கள் பார்த்ததைத் தொடர்ந்து\' வரிசைகளைக் காட்ட வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும் (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'முன்பு பார்த்தவற்றைச் சேர்';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'பரிந்துரைகளில் பார்த்த உருப்படிகளைச் சேர்';

  @override
  String get studiosRowSorting => 'ஸ்டுடியோ வரிசை முறை';

  @override
  String get studiosRowSortingDescription =>
      'பெயர், சமீபத்தில் சேர்க்கப்பட்டவை மற்றும் பலவற்றின் அடிப்படையில் ஸ்டுடியோ வரிசை.';

  @override
  String get studiosRowSortOrderDescription =>
      'ஏறுவரிசை அல்லது இறங்குவரிசை வரிசையாக்கத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get selectStudiosToInclude =>
      'சேர்க்க வேண்டிய ஸ்டுடியோக்களைத் தேர்ந்தெடுக்கவும்';

  @override
  String get selectStudiosToIncludeDescription =>
      'முகப்பு வரிசையில் சேர்க்க வேண்டிய ஸ்டுடியோக்களைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get selectAllStudios => 'அனைத்தையும் தேர்ந்தெடுக்கவும்';

  @override
  String get deselectAllStudios => 'அனைத்துத் தேர்வுகளையும் நீக்கு';

  @override
  String get tvStudiosFilter => 'தொலைக்காட்சி ஸ்டுடியோக்கள்';

  @override
  String get movieStudiosFilter => 'திரைப்பட ஸ்டுடியோக்கள்';

  @override
  String get selectedStudiosFilter => 'தேர்ந்தெடுக்கப்பட்ட ஸ்டுடியோக்கள்';

  @override
  String get unselectedStudiosFilter => 'தேர்ந்தெடுக்கப்படாத ஸ்டுடியோக்கள்';

  @override
  String get filtersHeader => 'வடிப்பான்கள்';

  @override
  String get showHeader => 'காட்டு';

  @override
  String get displayPlaylistsRows => 'பிளேலிஸ்ட் வரிசைகளைக் காட்டு';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் பிளேலிஸ்ட் வரிசைகளைக் காட்டும்.';

  @override
  String get playlistsRowSorting => 'பிளேலிஸ்ட் வரிசை வரிசையாக்கம்';

  @override
  String get playlistsRowSortingDescription =>
      'பிளேலிஸ்ட் வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get playlistsRowSortOrderDescription =>
      'பிளேலிஸ்ட் வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get playlistsRowShowEpisodes => 'தனித்தனி அத்தியாயங்களைக் காட்டு';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'ஒவ்வொரு அத்தியாயத்தையும் தனித்தனியாகக் காட்டத் தொடர்களை விரிவாக்கவும்.';

  @override
  String get displayAudioRows => 'ஆடியோ வரிசைகளைக் காட்டு';

  @override
  String get displayAudioRowsSubtitle =>
      'முகப்புப் பிரிவுகளில் ஆடியோ வரிசைகளைக் காட்டும்.';

  @override
  String get audioRowsSorting => 'ஆடியோ வரிசைகள் வரிசையாக்கம்';

  @override
  String get audioRowsSortingDescription =>
      'ஆடியோ வரிசைகளைச் சேர்த்த தேதி, வெளியீட்டுத் தேதி, அகர வரிசை மற்றும் பலவற்றின்படி வரிசைப்படுத்தும்.';

  @override
  String get audioRowsSortOrderDescription =>
      'ஒலி வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get sorting => 'வரிசைப்படுத்தல்';

  @override
  String get imdbRowsSorting => 'IMDb வரிசைகளின் வரிசையாக்கம்';

  @override
  String get imdbRowsSortingDescription =>
      'பெயர், வெளியீட்டுத் தேதி, மதிப்பீடு மற்றும் பலவற்றின் அடிப்படையில் IMDb வரிசைகளை வரிசைப்படுத்தவும்.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get tmdbRowsSorting => 'TMDB வரிசை ஒழுங்கமைப்பு';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB வரிசைகளைப் பெயர், வெளியீட்டுத் தேதி, மதிப்பீடு மற்றும் பிறவற்றின்படி வரிசைப்படுத்தவும்.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get seerrRowsSorting => 'Seerr வரிசைகளின் வரிசையாக்கம்';

  @override
  String get seerrRowsSortingDescription =>
      'பெயர், வெளியீட்டுத் தேதி, மதிப்பீடு மற்றும் பலவற்றின் அடிப்படையில் Seerr வரிசைகளை வரிசைப்படுத்தவும்.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr வரிசைகளை ஏறுவரிசை அல்லது இறங்குவரிசையில் வரிசைப்படுத்தவும்.';

  @override
  String get externalRowSortDefault => 'இயல்புநிலை (பட்டியல் வரிசை)';

  @override
  String get externalRowSortName => 'பெயர்';

  @override
  String get externalRowSortReleaseDate => 'வெளியீட்டு தேதி';

  @override
  String get externalRowSortRating => 'மதிப்பீடு';

  @override
  String get externalRowSortPopularity => 'பிரபலம்';

  @override
  String get externalRowSortShuffle => 'ஷஃபிள்';

  @override
  String get audioPlaylists => 'ஆடியோ பிளேலிஸ்ட்கள்';

  @override
  String get appearance => 'தோற்றம்';

  @override
  String get layout => 'அமைப்பு';

  @override
  String get theme => 'தீம்';

  @override
  String get keyboard => 'விசைப்பலகை';

  @override
  String get navButtons => 'பட்டன்கள்';

  @override
  String get rendering => 'ரெண்டரிங்';

  @override
  String get mpvConfiguration => 'MPV உள்ளமைவு';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'வெளிப்புற பிளேயர் ஆப்';

  @override
  String get externalPlayerAppDescription =>
      'நீண்ட-அழுத்த இயக்க விருப்பத்தை இயக்க வெளிப்புற பிளேயரை அமைக்கவும்';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'இயக்கம் தொடங்கும்போது ஆப் தேர்வியைக் காட்டும்.';

  @override
  String get loadingInstalledPlayers =>
      'நிறுவப்பட்ட பிளேயர்கள் ஏற்றப்படுகின்றன...';

  @override
  String get connection => 'இணைப்பு';

  @override
  String get locallyDecodedCodecs =>
      'சாதனத்தில் டிகோட் செய்யப்படும் கோடெக்குகள்';

  @override
  String get transcodeTargetCodecs => 'மாற்றுக்குறியாக்க இலக்குக் கோடெக்குகள்';

  @override
  String get passthrough => 'பாஸ்த்ரூ';

  @override
  String get supportedOnThisDevice => 'இந்தச் சாதனத்தில் ஆதரிக்கப்படுகிறது';

  @override
  String get notSupportedOnThisDevice => 'இந்தச் சாதனத்தில் ஆதரிக்கப்படவில்லை';

  @override
  String get mediaPlayerBehavior => 'மீடியா பிளேயர் நடத்தை';

  @override
  String get playbackEnhancements => 'இயக்க மேம்பாடுகள்';

  @override
  String get alwaysOn => 'எப்போதும் இயக்கத்தில்.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'தவிர் அவுட்ரோவை அடுத்தது காட்சியால் மாற்று';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'தவிர் அவுட்ரோ பட்டனுக்குப் பதிலாக அடுத்தது மேலடுக்கைக் காட்டும்.';

  @override
  String get playerRouting => 'பிளேயர் ரூட்டிங்';

  @override
  String get preferSoftwareDecoders => 'மென்பொருள் டிகோடர்களை விரும்பு';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'வன்பொருள் டிகோடர்களுக்கு முன் FFmpeg (ஆடியோ) மற்றும் libgav1 (AV1) ஐப் பயன்படுத்தும். HDMI ஆடியோ பாஸ்த்ரூ செயலிழந்தால் முடக்கவும்.';

  @override
  String get hevcSoftwareDirectPlay => 'HEVC நேரடி இயக்கம் (மென்பொருள் டிகோட்)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'சேவையகத்திடம் மாற்றுக்குறியாக்கம் செய்யக் கேட்பதற்குப் பதிலாக, 1080p வரையிலான HEVC வீடியோவை அசல் கோப்பிலிருந்தே இயக்கவும். இந்த Apple TV இதை மென்பொருள் மூலம் டிகோட் செய்வதால், கனமான 10-bit அல்லது அதிக பிட்ரேட் கோப்புகள் விட்டு விட்டு இயங்கலாம்.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 நேரடி இயக்கம் (மென்பொருள் டிகோட்)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'சேவையகத்திடம் மாற்றுக்குறியாக்கம் செய்யக் கேட்பதற்குப் பதிலாக, HDR10 உள்ளிட்ட 1080p-க்கு மேற்பட்ட AV1 வீடியோவை அசல் கோப்பிலிருந்தே இயக்கவும். இந்தச் சாதனம் AV1-ஐ மென்பொருள் மூலம் டிகோட் செய்வதால், கனமான 4K அல்லது அதிக பிட்ரேட் கோப்புகள் விட்டு விட்டு இயங்கலாம்.';

  @override
  String get cadenceSlowdown => '60 Hz டிவியில் சீரான 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'ஃபிரேம் வீதப் பொருத்தம் (Match Frame Rate) முடக்கத்தில் இருக்கும்போது, ஃபிரேம்கள் விடுபடாமல் டிவிக்குப் பொருந்தும் வகையில் 24 fps வீடியோவை 0.1% மெதுவாக இயக்கவும். ரிசீவருக்கு ஒலி பாஸ்த்ரூ செய்யப்படும்போது இது பயன்படாது.';

  @override
  String get upscaleLowResolutionVideo =>
      '1080p-க்குக் குறைவான வீடியோவை மேம்படுத்து';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'உங்கள் திரைக்குப் பொருந்தும்படி SD மற்றும் 720p வீடியோவைக் கூர்மைப்படுத்தும். இதற்கு iOS, tvOS அல்லது macOS 26 தேவை; மேலும் அதிக மின்சாரத்தைப் பயன்படுத்தும். HDR மற்றும் Dolby Vision வழக்கம்போலவே இயங்கும்.';

  @override
  String get upscaleFullHdVideo => '1080p வீடியோவை மேம்படுத்து';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K டிவி போன்ற 1080p-க்கு மேற்பட்ட திரைகளில் 1080p வீடியோவைக் கூர்மைப்படுத்தும். இதற்கு iOS, tvOS அல்லது macOS 26 தேவை; மேலும் அதிக மின்சாரத்தைப் பயன்படுத்தும். Apple TV-இல், Dolby Digital Plus-இல் உள்ள Dolby Atmos சாதாரண சரவுண்ட் ஒலியாக இயங்கும்.';

  @override
  String get upscaleAnimationLineArt => 'அனிமேவுக்குக் கோட்டு ஓவிய மேம்பாடு';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'அனிமேஷன் நிகழ்ச்சிகளுக்கும், Anime வகையைச் சேர்ந்த 1080p வரையிலான அனைத்து உள்ளடக்கங்களுக்கும், வரைந்த அனிமேஷனுக்காக உருவாக்கப்பட்ட மேம்படுத்தியைப் பயன்படுத்தும். இதற்கு iOS, tvOS அல்லது macOS 26 தேவை; மேலும் அதிக மின்சாரத்தைப் பயன்படுத்தும்.';

  @override
  String get hdrToneMapping => 'HDR டோன் மேப்பிங்';

  @override
  String get hdrToneMappingDescription =>
      'இதை உங்கள் திரையின் உச்சப் பிரகாசத்திற்கு அமைத்தால், அதைவிட அதிகப் பிரகாசமாக உருவாக்கப்பட்ட HDR10 உள்ளடக்கங்களைத் திரைக்குப் பதிலாக Moonfin டோன் மேப் செய்யும். இதற்கு tvOS அல்லது macOS 26 தேவை. Dolby Vision மற்றும் HDR10+ வழக்கம்போலவே இயங்கும். Apple TV-இல், Dolby Digital Plus-இல் உள்ள Dolby Atmos சாதாரண சரவுண்ட் ஒலியாக இயங்கும்.';

  @override
  String get binauralHeadphones => 'ஹெட்ஃபோன்களுக்கான பைனாரல் ஒலி';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 மற்றும் 7.1 ஒலியை 3D ஸ்டீரியோவாக இயக்கும்; இதனால் சரவுண்ட் ஒலி உங்களைச் சுற்றிக் கேட்பது போல் இருக்கும். ஹெட்ஃபோன்கள் இணைக்கப்பட்டிருக்கும்போது மட்டுமே இது பயன்படும்.';

  @override
  String get atmosSpeakerLayout => 'Atmos ஸ்பீக்கர் அமைப்பு';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 போன்ற, Apple TV தானாக டிகோட் செய்யும் வீடியோக்களில் Dolby Atmos ஒலியைத் தக்கவைக்கும். உங்கள் ரிசீவர் அல்லது சவுண்ட்பாரின் ஸ்பீக்கர் அமைப்பைத் தேர்ந்தெடுக்கவும்; அவற்றில் Atmos இல்லையென்றால் முடக்கத்தில் விடவும்.';

  @override
  String get loudnessTarget => 'ஒலியளவு இலக்கு';

  @override
  String get loudnessTargetDescription =>
      'குறைந்த ஒலியளவில் கலக்கப்பட்ட திரைப்படங்களையும் தொடர்களையும் சீரான ஒலியளவுக்கு உயர்த்தும். இது எந்த ஒலியையும் குறைக்காது. இது இயக்கப்பட்டிருக்கும்போது, Atmos சாதாரண சரவுண்ட் ஒலியாக இயங்கும்; பாஸ்த்ரூ முடக்கப்பட்டிருக்கும்.';

  @override
  String get loudnessTargetStandard => 'தரநிலை (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'உரத்த ஒலி (-16 LUFS)';

  @override
  String get bufferAhead => 'முன்கூட்டிய பஃபர்';

  @override
  String get bufferAheadDescription =>
      'வீடியோ இயங்கும்போது எவ்வளவு முன்கூட்டியே ஏற்றப்பட வேண்டும் என்பதைத் தீர்மானிக்கும். அதிகமாக வைத்தால் பலவீனமான இணையத்தில் உதவும், ஆனால் அதிகச் சேமிப்பகத்தைப் பயன்படுத்தும். நேரலைத் தொலைக்காட்சி மற்றும் மாற்றுக்குறியாக்கம் செய்யப்பட்ட வீடியோக்களுக்கு இது பொருந்தாது.';

  @override
  String get bufferAheadWholeVideo => 'முழு வீடியோ';

  @override
  String get cadenceTipTitle =>
      'ஃபிரேம் வீதப் பொருத்தத்தை (Match Frame Rate) இயக்கவும்';

  @override
  String get cadenceTipMessage =>
      'உங்கள் டிவியின் தற்போதைய புதுப்பிப்பு வீதத்தில் (refresh rate) இந்த வீடியோ சீராக இயங்காது. உங்கள் Apple TV-இல், Settings > Video and Audio > Match Content என்பதற்குச் சென்று Match Frame Rate-ஐ இயக்கவும்.';

  @override
  String get cadenceTipSlowdownHint =>
      'அல்லது Moonfin-இல் இயக்கம் > தரம் மற்றும் டிகோடிங் என்பதன் கீழ் \'60 Hz டிவியில் சீரான 24 fps\' என்பதை இயக்கவும்.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV இல் தேர்ந்தெடுத்த வெளிப்புற ஆப்பில் வீடியோ இயக்கத்தைத் திறக்கும்.';

  @override
  String get externalPlayerLiveTvOnly => 'நேரலைத் தொலைக்காட்சி மட்டும்';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'நேரலைத் தொலைக்காட்சிக்கு வெளிப்புற பிளேயரையும், மற்ற அனைத்திற்கும் உள்ளமைந்த பிளேயரையும் பயன்படுத்தவும்.';

  @override
  String get automaticQueuing => 'தானியங்கி வரிசைப்படுத்தல்';

  @override
  String get preferSdhSubtitles => 'SDH வசன வரிகளை விரும்பு';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'தானாகத் தேர்ந்தெடுக்கும்போது SDH/CC வசன வரி தடங்களுக்கு முன்னுரிமை அளிக்கும்.';

  @override
  String get preferTextSubtitles => 'உரை வசனங்களுக்கு முன்னுரிமை';

  @override
  String get preferTextSubtitlesSubtitle =>
      'பட அடிப்படையிலான வடிவங்களைவிட (PGS, VobSub), உரை அடிப்படையிலான வசனங்களுக்கு (SRT, VTT) முன்னுரிமை அளிக்கவும்.';

  @override
  String get preferExternalSubtitles => 'வெளிப்புற வசனங்களுக்கு முன்னுரிமை';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'உட்பொதிக்கப்பட்ட தடங்களைவிட வெளிப்புற வசனக் கோப்புகளுக்கு முன்னுரிமை அளிக்கவும்.';

  @override
  String get rewindSubtitles => 'சிறிது பின்சென்றால் வசனங்கள்';

  @override
  String get rewindSubtitlesDescription =>
      'வசனங்கள் முடக்கத்தில் இருக்கும்போது, 30 வினாடிகள் அல்லது அதற்கும் குறைவாகப் பின்னால் சென்றால், இயக்கம் மீண்டும் அதே இடத்தை அடையும் வரை அவை காட்டப்படும்.';

  @override
  String get quickSubtitleToggle => 'விரைவு வசன மாற்றி';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'கட்டுப்பாடுகள் மறைந்திருக்கும்போது மேல் பட்டனை அழுத்தவும் அல்லது ரிமோட்டின் CC பட்டனைச் சுருக்கமாக அழுத்தி வசனங்களை இயக்கவும் முடக்கவும். வசனத் தடத்தைத் தேர்ந்தெடுக்க CC பட்டனை நீண்ட நேரம் அழுத்தவும்.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'வசனங்களை இயக்கவும் முடக்கவும் வசனப் பட்டனைத் தட்டவும். வசனத் தடத்தைத் தேர்ந்தெடுக்க அதை நீண்ட நேரம் அழுத்தவும்.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'வசனங்களை இயக்கவும் முடக்கவும் C விசையை அழுத்தவும் அல்லது வசனப் பட்டனைக் கிளிக் செய்யவும். வசனத் தடத்தைத் தேர்ந்தெடுக்க அந்தப் பட்டனை நீண்ட நேரம் அழுத்தவும்.';

  @override
  String get quickSubtitleToggleToast => 'வசன மாற்ற அறிவிப்பு';

  @override
  String get quickSubtitleToggleToastDescription =>
      'வசனங்களை விரைவாக மாற்றும்போது சுருக்கமான அறிவிப்பைக் காட்டும்.';

  @override
  String get playerSubtitlesOff => 'வசனங்கள்: முடக்கம்';

  @override
  String playerSubtitlesOn(String track) {
    return 'வசனங்கள்: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'வசனங்கள் எதுவும் இல்லை';

  @override
  String get webDiagnostics => 'வலை கண்டறிதல்கள்';

  @override
  String get webDiagnosticsTitle => 'Moonfin வலை கண்டறிதல்கள்';

  @override
  String get webDiagnosticsIntro =>
      'உலாவி இணைப்புச் சிக்கல்களை (CORS, கலப்பு உள்ளடக்கம் மற்றும் கண்டுபிடிப்பு அமைப்புகள்) கண்டறிய இந்தப் பக்கத்தைப் பயன்படுத்தவும்.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'கலப்பு-உள்ளடக்கத் தோல்வி கண்டறியப்பட்டது';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight தோல்வி கண்டறியப்பட்டது';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'ஒரு HTTPS பக்கம் HTTP சர்வர் URL ஐ அழைக்க முயல்வதை Moonfin கண்டறிந்தது. உங்கள் சர்வரை அடையும் முன்பே உலாவிகள் இந்தக் கோரிக்கையைத் தடுக்கின்றன.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'மீடியா சர்வரில் CORS அல்லது preflight தலைப்புகள் இல்லாததால் பொதுவாக ஏற்படும் உலாவி-நிலைக் கோரிக்கைத் தோல்வியை Moonfin கண்டறிந்தது.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'இலக்கு URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'விவரம்: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'தற்போதைய இயக்க நேரச் சூழல்';

  @override
  String get webDiagnosticsOrigin => 'மூலம்';

  @override
  String get webDiagnosticsScheme => 'திட்டம்';

  @override
  String get webDiagnosticsPluginMode => 'செருகுநிரல் முறை';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC ஸ்கேன்';

  @override
  String get webDiagnosticsForcedServerUrl => 'கட்டாய சர்வர் URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'இயல்பு சர்வர் URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'கண்டுபிடிப்பு ப்ராக்ஸி URL';

  @override
  String get notConfigured => 'உள்ளமைக்கப்படவில்லை';

  @override
  String get webDiagnosticsMixedContent => 'கலப்பு உள்ளடக்கம்';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'இந்தப் பக்கம் HTTPS வழியாக ஏற்றப்படுகிறது, ஆனால் உள்ளமைக்கப்பட்ட ஒன்று அல்லது அதற்கு மேற்பட்ட URL கள் HTTP ஆக உள்ளன. HTTPS பக்கங்கள் HTTP API களை அழைப்பதை உலாவிகள் தடுக்கின்றன.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'தீர்வு: உங்கள் மீடியா சர்வர் அல்லது ப்ராக்ஸி எண்ட்பாயின்ட்டை HTTPS வழியாக வழங்கவும், அல்லது நம்பகமான உள்ளூர் நெட்வொர்க்குகளில் மட்டும் Moonfin ஐ HTTP வழியாக ஏற்றவும்.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'தற்போதைய இயக்க நேர அமைப்புகளிலிருந்து வெளிப்படையான கலப்பு-உள்ளடக்க உள்ளமைவு எதுவும் கண்டறியப்படவில்லை.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS சரிபார்ப்புப் பட்டியல்';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin இல் உலாவி மூலத்தை அனுமதிக்கவும்.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers இல் Authorization, X-Emby-Authorization மற்றும் X-Emby-Token ஐச் சேர்க்கவும்.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ஸ்ட்ரீமிங் மற்றும் தேடல் நடத்தைக்காக Content-Range மற்றும் Accept-Ranges ஐ வெளிப்படுத்தவும்.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight கோரிக்கைகளுக்கு 204 ஐத் திருப்பவும்.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'எடுத்துக்காட்டு தலைப்புத் துணுக்கு (nginx-பாணி)';

  @override
  String get note => 'குறிப்பு';

  @override
  String get webDiagnosticsNonWebNote =>
      'இந்தக் கண்டறிதல் வழி வலை பதிப்புகளுக்காக உருவாக்கப்பட்டது. வேறு தளத்தில் இதைப் பார்த்தால், இந்தச் சரிபார்ப்புகள் பொருந்தாமல் போகலாம்.';

  @override
  String get backToServerSelect => 'சர்வர் தேர்வுக்குத் திரும்பு';

  @override
  String get signOutAllUsers => 'எல்லா பயனர்களையும் வெளியேற்று';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'மைக்ரோஃபோன் அனுமதி நிரந்தரமாக மறுக்கப்பட்டது. சிஸ்டம் அமைப்புகளில் அதை இயக்கவும்.';

  @override
  String get voiceSearchPermissionRequired =>
      'குரல் தேடலுக்கு மைக்ரோஃபோன் அனுமதி தேவை.';

  @override
  String get voiceSearchNoMatch => 'அது புரியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get voiceSearchNoSpeechDetected => 'பேச்சு எதுவும் கண்டறியப்படவில்லை.';

  @override
  String get voiceSearchMicrophoneError => 'மைக்ரோஃபோன் பிழை.';

  @override
  String get voiceSearchNeedsInternet => 'குரல் தேடலுக்கு இணையம் தேவை.';

  @override
  String get voiceSearchServiceBusy =>
      'குரல் சேவை பயன்பாட்டில் உள்ளது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'மைக்ரோஃபோன் அனுமதி நிரந்தரமாக மறுக்கப்பட்டது.';

  @override
  String get microphonePermissionDenied => 'மைக்ரோஃபோன் அனுமதி மறுக்கப்பட்டது.';

  @override
  String get speechRecognitionUnavailable =>
      'இந்தச் சாதனத்தில் பேச்சு அறிதல் கிடைக்கவில்லை.';

  @override
  String get openIosRoutePicker => 'iOS வழி தேர்வியைத் திற';

  @override
  String get airPlayRoutePickerUnavailable =>
      'இந்தச் சாதனத்தில் AirPlay வழி தேர்வி கிடைக்கவில்லை.';

  @override
  String get videos => 'வீடியோக்கள்';

  @override
  String get programs => 'நிகழ்ச்சிகள்';

  @override
  String get songs => 'பாடல்கள்';

  @override
  String get photoAlbums => 'புகைப்பட ஆல்பங்கள்';

  @override
  String get photos => 'புகைப்படங்கள்';

  @override
  String get people => 'நபர்கள்';

  @override
  String get recentlyReleasedEpisodes => 'சமீபத்தில் வெளியான அத்தியாயங்கள்';

  @override
  String get watchAgain => 'மீண்டும் பார்';

  @override
  String get guestAppearances => 'விருந்தினர் தோற்றங்கள்';

  @override
  String get appearancesSeerr => 'தோற்றங்கள் (Seerr)';

  @override
  String get crewContributionsSeerr => 'குழுப் பங்களிப்புகள் (Seerr)';

  @override
  String get personWebsite => 'அதிகாரப்பூர்வ இணையதளம்';

  @override
  String get watchWithGroup => 'குழுவுடன் பார்';

  @override
  String get watchPartyGroupSubtitles => 'அனைவருக்குமான வசனங்கள்';

  @override
  String get watchPartyOwnSubtitles => 'ஒவ்வொருவரின் விருப்பம்';

  @override
  String get watchPartyLobby => 'காத்திருப்பு அறையில்';

  @override
  String get watchPartyUpNextLabel => 'அடுத்து வருவது';

  @override
  String get watchPartyRoomSettings => 'அறை அமைப்புகள்';

  @override
  String get watchPartyCodeOrLink => 'அறைக் குறியீடு அல்லது அழைப்பு இணைப்பு';

  @override
  String get watchPartyCopyInvite => 'அழைப்பு இணைப்பை நகலெடுக்கவும்';

  @override
  String get watchPartyInviteCopied => 'அழைப்பு இணைப்பு நகலெடுக்கப்பட்டது';

  @override
  String get watchPartyLetEveryoneVote =>
      'திரைப்படங்களுக்கு அனைவரும் வாக்களிக்க அனுமதி';

  @override
  String get watchPartyVoteHelp =>
      'அனைவரும் வாக்களிக்கத் திரைப்படங்களைச் சேர்த்து, பின்னர் விரும்புவதை இயக்கவும். தொலைக்காட்சி அத்தியாயங்கள் எப்போதும் உங்கள் தேர்வே.';

  @override
  String get watchPartyGuestVoteHelp =>
      'பார்க்க விரும்புவதற்கு வாக்களிக்கவும். ஹோஸ்ட் ஒன்றை இயக்குவார்.';

  @override
  String get watchPartySearchMovies => 'திரைப்படங்களைத் தேடவும்';

  @override
  String get watchPartyNoSuggestions =>
      'வாக்களிக்க இன்னும் திரைப்படங்கள் இல்லை.';

  @override
  String get watchPartySuggested =>
      'வாட்ச் பார்ட்டி வாக்கெடுப்பில் சேர்க்கப்பட்டது';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வாக்குகள்',
      one: '$count வாக்கு',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'வாட்ச் பார்ட்டி';

  @override
  String get watchPartyUnavailable =>
      'இந்தச் சேவையகத்தில் வாட்ச் பார்ட்டி வசதி இல்லை.';

  @override
  String get watchPartyRoomCode => 'அறைக் குறியீடு';

  @override
  String get watchPartyStart => 'வாட்ச் பார்ட்டியைத் தொடங்கவும்';

  @override
  String get watchPartyPickTitle =>
      'அனைவரும் பார்ப்பதைத் தேர்ந்தெடுக்க, ஒரு திரைப்படம் அல்லது தொடரைத் திறந்து \"குழுவுடன் பார்க்க\" என்பதைத் தேர்வுசெய்யவும்.';

  @override
  String get watchPartyWaitingForHost =>
      'ஹோஸ்ட் ஏதேனும் தேர்ந்தெடுக்கக் காத்திருக்கிறது.';

  @override
  String get watchPartyShareCode =>
      'மற்றவர்கள் தங்கள் வாட்ச் பார்ட்டி திரையிலிருந்து இந்தக் குறியீட்டைப் பயன்படுத்தி இணையலாம்.';

  @override
  String get watchPartyReconnecting => 'மீண்டும் இணைகிறது...';

  @override
  String get watchPartyOffline => 'ஆஃப்லைன்';

  @override
  String get watchPartyStartForEveryone => 'அனைவருக்கும் தொடங்கு';

  @override
  String watchPartyResumeAt(String time) {
    return '$time-இல் தொடர்';
  }

  @override
  String get watchPartyStartFromBeginning => 'தொடக்கத்திலிருந்து இயக்கு';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name நிறுத்திய இடம், இங்குள்ளவர்களில் மிகக் குறைவாகப் பார்த்த இடம்.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'இங்குள்ள எவரும் எட்டிய மிக முந்தைய இடம்.';

  @override
  String get watchPartyResumeYours =>
      'நீங்கள் நிறுத்திய இடத்திலிருந்து. அனைவரும் அங்கிருந்தே தொடங்குவார்கள்.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நபர்கள் இன்னும் இதைத் தொடங்கவில்லை.',
      one: '1 நபர் இன்னும் இதைத் தொடங்கவில்லை.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'காத்திருப்பு அறைக்குத் திரும்பு';

  @override
  String get watchPartyGuestsCanPause =>
      'விருந்தினர்கள் இயக்கவும் இடைநிறுத்தவும் முடியும்';

  @override
  String get watchPartyEnd => 'அனைவருக்கும் முடி';

  @override
  String get watchPartyEnded => 'வாட்ச் பார்ட்டி முடிந்துவிட்டது.';

  @override
  String get watchPartyStaged => 'வாட்ச் பார்ட்டிக்காகத் தேர்ந்தெடுக்கப்பட்டது';

  @override
  String watchPartyUpNext(String title) {
    return 'அடுத்து வருவது: $title';
  }

  @override
  String get watchParties => 'SyncPlay இயக்கப்பட்டது';

  @override
  String get watchPartyStartWith => 'பார்ட்டிகளைத் தொடங்கும் முறை';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'அரட்டை, எதிர்வினைகள் மற்றும் வாக்களிப்பு. Moonbase-இல் இயங்குகிறது.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin-இன் சொந்த வசதி. பிற Jellyfin செயலிகளைப் பயன்படுத்தும் நண்பர்களும் இணையலாம்.';

  @override
  String get watchPartyServiceNote =>
      'இரண்டு வகையான அறைகளிலும் நீங்கள் இணையலாம். இது நீங்கள் தொடங்கும் அறை வகையை மட்டுமே தேர்ந்தெடுக்கிறது.';

  @override
  String get watchPartyDuringParty => 'பார்ட்டியின்போது';

  @override
  String get watchPartyChatOverlay => 'வீடியோவின் மீது அரட்டையைக் காட்டு';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'புதிய செய்திகள் சில வினாடிகளுக்குக் காட்டப்படும்';

  @override
  String get watchPartyAlerts => 'கூட்டுப் பார்வை அறிவிப்புகள்';

  @override
  String get watchPartyAlertsSubtitle =>
      'இந்தச் சேவையகத்தில் யாராவது பார்ட்டியைத் தொடங்கினால் தெரிவிக்கவும்';

  @override
  String get watchPartyJoinWithCode => 'குறியீட்டுடன் சேர்';

  @override
  String get watchPartyOnThisServer => 'இந்தச் சேவையகத்தில்';

  @override
  String watchPartyCountOnServer(int count) {
    return 'இந்தச் சேவையகத்தில் $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'இணைய அந்த உள்ளடக்கத்திற்கான அணுகல் உங்களுக்குத் தேவை. கடைசி நபரும் வெளியேறும்போது அறை மூடப்படும்.';

  @override
  String get watchPartyRoomsEmpty =>
      'நீங்கள் பார்க்கக்கூடிய கூட்டுப் பார்வைகள் இங்கே தோன்றும். யாரிடமாவது குறியீடு கிடைத்ததா? \"குறியீட்டுடன் சேர்\" என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get watchPartyPasteHint =>
      'அழைப்பு இணைப்பை இங்கே ஒட்டினாலும் வேலை செய்யும். ஃபோனில், அந்த இணைப்பு Moonfin-இல் நேரடியாகப் பார்ட்டியைத் திறக்கும்.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நபர்கள் பார்க்கிறார்கள்',
      one: '$count நபர் பார்க்கிறார்',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name நடத்தும் பார்ட்டி';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'அனைவரும் கட்டுப்படுத்தலாம்';

  @override
  String get watchPartyVotingNow => 'என்ன பார்ப்பது என வாக்களிப்பு';

  @override
  String get watchPartyNeedsMoonbase =>
      'வாட்ச் பார்ட்டிகளுக்கு இந்தச் சேவையகத்தில் Moonbase தேவை';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Moonbase பிளகினை நிறுவுமாறு சேவையகத்தை நிர்வகிப்பவரிடம் கேளுங்கள். Jellyfin-இல் இது இல்லாமலும் SyncPlay இயங்கும்.';

  @override
  String get watchPartyWrongPin =>
      'அந்த PIN சரியில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get watchPartyTooManyTries =>
      'அதிக முயற்சிகள். ஒரு நிமிடம் காத்திருக்கவும்.';

  @override
  String get watchPartyFull => 'இந்த வாட்ச் பார்ட்டி நிரம்பிவிட்டது.';

  @override
  String get watchPartyNoSuchCode => 'அந்தக் குறியீட்டில் எந்த அறையும் இல்லை.';

  @override
  String get watchPartyNoAccess =>
      'அவர்கள் பார்ப்பதை அணுக உங்களுக்கு அனுமதி இல்லை.';

  @override
  String get watchPartyRemoved =>
      'ஒருங்கிணைப்பாளர் உங்களை வாட்ச் பார்ட்டியிலிருந்து நீக்கிவிட்டார்.';

  @override
  String get watchPartyYours => 'உங்கள் வாட்ச் பார்ட்டி';

  @override
  String get watchPartyInviteHint =>
      'இதை எந்த அரட்டையிலும் ஒட்டவும். இது இந்தச் சேவையகத்தில் \'Moonfin-இல் திற\' பட்டனுடன் ஒரு பக்கத்தைத் திறக்கும்.';

  @override
  String get watchPartySendInvite => 'அழைப்பை அனுப்பவும்';

  @override
  String get watchPartyScanInvite =>
      'அழைப்பு இணைப்பைப் பெற உங்கள் தொலைபேசியால் ஸ்கேன் செய்து, அங்கிருந்து அனுப்பவும். அல்லது குறியீட்டை மட்டும் பகிரவும்.';

  @override
  String get watchPartyStartsTogether =>
      'அனைவரின் பிளேயரும் தயாராகும் வரை அதிகபட்சம் 10 வினாடிகள் காத்திருந்து, பிறகு 3, 2, 1 என எண்ணி இயக்கம் தொடங்கும்.';

  @override
  String get watchPartyStatusInSync => 'ஒத்திசைவில் உள்ளது';

  @override
  String get watchPartyStatusCatchingUp => 'இணையாக வருகிறது';

  @override
  String get watchPartyStatusBuffering => 'பஃபர் ஆகிறது';

  @override
  String get watchPartyStatusNotWatching => 'பார்க்கவில்லை';

  @override
  String get watchPartyStatusReady => 'தயார்';

  @override
  String get watchPartyStatusJoining => 'இணைகிறது';

  @override
  String get watchPartyHost => 'நடத்துபவர்';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name-இன் பிளேயருக்காகக் காத்திருக்கிறது';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பிளேயர்களுக்காகக் காத்திருக்கிறது',
      one: '$count பிளேயருக்காகக் காத்திருக்கிறது',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return '$seconds வினாடிகளில் எப்படியும் தொடங்குகிறது';
  }

  @override
  String get watchPartyStartingTogether => 'ஒன்றாகத் தொடங்குகிறது';

  @override
  String watchPartyToastPaused(String name) {
    return '$name இடைநிறுத்தினார்';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name மீண்டும் தொடர்ந்தார்';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time-க்குத் தாவினார்';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name இணைந்தார்';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name வெளியேறினார்';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name $title என்பதற்கு மாற்றினார்';
  }

  @override
  String get watchPartyToastYouAreHost => 'இப்போது நீங்கள் ஹோஸ்ட்';

  @override
  String watchPartyToastNewHost(String name) {
    return 'இப்போது $name ஹோஸ்ட்';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'இப்போது அனைவரும் இயக்கத்தைக் கட்டுப்படுத்தலாம்';

  @override
  String get watchPartyToastHostControls =>
      'இப்போது ஒருங்கிணைப்பாளர் மட்டுமே இயக்கத்தைக் கட்டுப்படுத்துகிறார்';

  @override
  String get watchPartyOnlyHostControls =>
      'ஒருங்கிணைப்பாளர் மட்டுமே இயக்கத்தைக் கட்டுப்படுத்த முடியும்.';

  @override
  String get watchPartyToastReconnecting =>
      'வாட்ச் பார்ட்டியில் மீண்டும் இணைக்கிறது...';

  @override
  String get watchPartyToastReconnected => 'குழுவில் மீண்டும் இணைந்தீர்கள்';

  @override
  String watchPartyToastEnded(String name) {
    return '$name பார்ட்டியை முடித்துவிட்டார்';
  }

  @override
  String get watchPartyChat => 'அரட்டை';

  @override
  String get watchPartySendToParty => 'வாட்ச் பார்ட்டிக்கு அனுப்பவும்';

  @override
  String get watchPartyBackToClose => 'மூடப் பின்செல்';

  @override
  String get watchPartyType => 'வகை';

  @override
  String get watchPartyReplyHaha => 'ஹாஹா';

  @override
  String get watchPartyReplyNoWay => 'வாய்ப்பே இல்லை';

  @override
  String get watchPartyReplyPausePlease => 'தயவுசெய்து இடைநிறுத்துங்கள்';

  @override
  String get watchPartyReplyBrb => 'இதோ வருகிறேன்';

  @override
  String get watchPartyReplyAgain => 'மீண்டும்!';

  @override
  String get watchPartyReactionLove => 'அன்பு';

  @override
  String get watchPartyReactionHaha => 'ஹாஹா';

  @override
  String get watchPartyReactionWow => 'வாவ்';

  @override
  String get watchPartyReactionSad => 'சோகம்';

  @override
  String get watchPartyReactionFire => 'நெருப்பு';

  @override
  String get watchPartyReactionPopcorn => 'பாப்கார்ன்';

  @override
  String get watchPartyMakeHost => 'நடத்துநராக்கவும்';

  @override
  String get watchPartyEveryoneControls =>
      'அனைவரும் இயக்கத்தைக் கட்டுப்படுத்தலாம்';

  @override
  String get watchPartyEveryoneControlsHint =>
      'யார் வேண்டுமானாலும் இயக்கலாம், இடைநிறுத்தலாம் மற்றும் தவிர்க்கலாம்';

  @override
  String get watchPartyRoomPin => 'அறை PIN';

  @override
  String get watchPartyRoomPinHint => 'யாரும் இணையும் முன் PIN கேட்கவும்';

  @override
  String get watchPartyPinDigits => '4 முதல் 8 இலக்கங்கள்';

  @override
  String get watchPartyLeave => 'வெளியேறு';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'வெளியேறு · $name நடத்துவார்';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name வாட்ச் பார்ட்டியைத் தொடங்கியுள்ளார்';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count நபர்கள் காத்திருப்பு அறையில்',
      one: '$title · $count நபர் காத்திருப்பு அறையில்',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'முகப்பில் உள்ள ஒன்றாகப் பார்க்கும் பிரிவில் இது முதலில் உள்ளது';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'இந்த அழைப்பு நீங்கள் இன்னும் சேர்க்காத சேவையகத்திற்கானது ($address). இணைய அதைச் சேர்த்து உள்நுழையவும்.';
  }

  @override
  String get disk => 'வட்டு';

  @override
  String get openInBrowser => 'உலாவியில் திற';

  @override
  String get achievementBadges => 'சாதனைப் பதக்கங்கள்';

  @override
  String get achievementBadgesSubtitle =>
      'நீங்கள் பார்ப்பதிலிருந்து பெறும் பதக்கங்கள், தரவரிசைகள் மற்றும் இலக்குகள்';

  @override
  String get achievementsBadges => 'பதக்கங்கள்';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total பதக்கங்களில் $unlocked';
  }

  @override
  String get achievementsUnlockToasts => 'பதக்கத் திறப்பு அறிவிப்புகள்';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'பதக்கத்தைப் பெறும்போது அறிவிப்பைக் காட்டவும்';

  @override
  String get achievementsUnlockedNotification => 'சாதனை திறக்கப்பட்டது';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சாதனைகள் திறக்கப்பட்டன',
      one: '$count சாதனை திறக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count மேலும்';
  }

  @override
  String get achievementsQuests => 'இலக்குகள்';

  @override
  String achievementsQuestCount(int count) {
    return '$count நிறைவடைந்தன';
  }

  @override
  String get achievementsLeaderboard => 'தரவரிசைப் பட்டியல்';

  @override
  String get achievementsLeaderboardSubtitle =>
      'இந்தச் சேவையகத்தில் உள்ள பிற பயனர்களுடன் உங்கள் ஒப்பீடு';

  @override
  String get achievementsRecap => 'சுருக்கம்';

  @override
  String get achievementsRecapSubtitle => 'நீங்கள் சமீபத்தில் பார்த்தவை';

  @override
  String get achievementsLibraryCompletion => 'நூலக நிறைவு';

  @override
  String achievementsLibraryCount(int count) {
    return '$count நூலகங்கள்';
  }

  @override
  String achievementsScore(int score) {
    return '$score புள்ளிகள்';
  }

  @override
  String get achievementsScoreLabel => 'மதிப்பெண்';

  @override
  String get achievementsTopRank => 'உச்சத் தரவரிசை எட்டப்பட்டது';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier நிலையை அடைய $points புள்ளிகள்';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days நாள் தொடர் சாதனை';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'சிறந்தது: $days நாட்கள்';
  }

  @override
  String get achievementsShowcase => 'சிறப்புக் காட்சி';

  @override
  String get achievementsUnlocked => 'திறக்கப்பட்டவை';

  @override
  String get achievementsLocked => 'பூட்டப்பட்டவை';

  @override
  String get achievementsNothingHere => 'இங்கே இன்னும் எதுவும் இல்லை.';

  @override
  String get achievementsHiddenBadge => 'மறைக்கப்பட்ட சாதனை';

  @override
  String achievementsUnlockedOn(String date) {
    return '$date அன்று திறக்கப்பட்டது';
  }

  @override
  String achievementsPoints(int points) {
    return '$points புள்ளிகள்';
  }

  @override
  String get achievementsDailyQuests => 'தினசரி';

  @override
  String get achievementsWeeklyQuests => 'வாரந்தோறும்';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'தினசரி இலக்குகளை மாற்றவும்';

  @override
  String get achievementsRerollWeekly => 'வாராந்திர இலக்குகளை மாற்றவும்';

  @override
  String get achievementsRerollOffer => 'இந்தத் தொகுப்பை வேறொன்றுடன் மாற்றவும்';

  @override
  String get achievementsRerollSpentDaily =>
      'இன்று பயன்படுத்தப்பட்டது; நள்ளிரவில் (UTC) மீண்டும் கிடைக்கும்';

  @override
  String get achievementsRerollSpentWeekly =>
      'இந்த வாரம் பயன்படுத்தப்பட்டது; திங்கட்கிழமை (UTC) மீண்டும் கிடைக்கும்';

  @override
  String get achievementsRerollConfirm => 'இந்த இலக்குகளை மாற்றவா?';

  @override
  String get achievementsRerollConfirmBody =>
      'உங்களுக்குத் தினமும் ஒரு முறையும் வாரம் ஒரு முறையும் மாற்றும் வாய்ப்பு கிடைக்கும்; இது அந்த வாய்ப்பைப் பயன்படுத்தும்.';

  @override
  String get achievementsRerollFailed =>
      'அந்த இலக்குகளை மாற்றிப் பெற முடியவில்லை.';

  @override
  String get achievementsSuggested => 'பார்க்கப் பரிந்துரைக்கப்படுபவை';

  @override
  String get achievementsNoSuggestions =>
      'இந்தப் பதக்கத்திற்குப் பரிந்துரைக்க எதுவும் இல்லை.';

  @override
  String get achievementsProgressLabel => 'முன்னேற்றம்';

  @override
  String get achievementsLoadout => 'ஆயத்தத் தொகுப்பு';

  @override
  String get achievementsLoadoutSubtitle =>
      'செலவிட உள்ள மதிப்பெண்களும் உங்களிடம் உள்ள ஊக்கிகளும்';

  @override
  String get achievementsAppearance => 'தோற்றம்';

  @override
  String get achievementsAppearanceSubtitle =>
      'உங்கள் சுயவிவரத்தின் அவதார் மற்றும் பட்டம்';

  @override
  String get achievementsAvatars => 'அவதார்கள்';

  @override
  String get achievementsTitles => 'தலைப்புகள்';

  @override
  String get achievementsEquipped => 'பயன்பாட்டில்';

  @override
  String get achievementsOwned => 'சொந்தமானது';

  @override
  String achievementsEarnedAt(int score) {
    return 'மொத்த மதிப்பெண் $score எட்டும்போது கிடைக்கும்';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'இந்தச் சேவையகத்தில் பயன்படுத்த அவதார்கள் அல்லது பட்டங்கள் எதுவும் இல்லை.';

  @override
  String get achievementsAppearanceFailed =>
      'சுயவிவரத் தோற்றத்தை மாற்ற முடியவில்லை.';

  @override
  String get achievementsPowerUps => 'பவர்-அப்கள்';

  @override
  String get achievementsStats => 'புள்ளிவிவரங்கள்';

  @override
  String get achievementsStatsSubtitle =>
      'உங்கள் சாதனைகளும் சேவையகத்தின் செயல்பாடும்';

  @override
  String get achievementsStatsWatched => 'பார்த்தவை';

  @override
  String get achievementsStatsBests => 'சிறந்தவை';

  @override
  String get achievementsStatsHabits => 'பழக்கங்கள்';

  @override
  String get achievementsStatsVariety => 'பன்முகத்தன்மை';

  @override
  String get achievementsStatsServer => 'இந்தச் சேவையகம்';

  @override
  String get achievementsStatsClock => 'நீங்கள் பார்க்கும் நேரம்';

  @override
  String get achievementsStatItems => 'பார்த்த உருப்படிகள்';

  @override
  String get achievementsStatMovies => 'பார்த்த திரைப்படங்கள்';

  @override
  String get achievementsStatSeries => 'முடிந்த தொடர்கள்';

  @override
  String get achievementsStatHours => 'பார்த்த மணிநேரம்';

  @override
  String get achievementsStatDays => 'பார்த்த நாட்கள்';

  @override
  String get achievementsStatRewatches => 'மீண்டும் பார்த்தவை';

  @override
  String get achievementsStatBestWatchStreak => 'சிறந்த பார்வைத் தொடர் சாதனை';

  @override
  String get achievementsStatBestLoginStreak =>
      'சிறந்த உள்நுழைவுத் தொடர் சாதனை';

  @override
  String get achievementsStatMostEpisodes => 'ஒரு நாளில் அதிக அத்தியாயங்கள்';

  @override
  String get achievementsStatMostMovies => 'ஒரு நாளில் அதிக திரைப்படங்கள்';

  @override
  String get achievementsStatLongestItem => 'மிக நீளமான ஒற்றை உருப்படி';

  @override
  String get achievementsStatBestCombo => 'சிறந்த காம்போ';

  @override
  String get achievementsStatLateNight => 'நள்ளிரவுப் பார்வைகள்';

  @override
  String get achievementsStatEarlyMorning => 'அதிகாலைப் பார்வைகள்';

  @override
  String get achievementsStatWeekend => 'வார இறுதி அமர்வுகள்';

  @override
  String get achievementsStatDaysSignedIn => 'உள்நுழைந்த நாட்கள்';

  @override
  String get achievementsStatLibraries => 'பார்வையிட்ட நூலகங்கள்';

  @override
  String get achievementsStatGenres => 'பார்த்த வகைகள்';

  @override
  String get achievementsStatDecades => 'பார்த்த தசாப்தங்கள்';

  @override
  String get achievementsStatCountries => 'பார்த்த நாடுகள்';

  @override
  String get achievementsStatLanguages => 'பார்த்த மொழிகள்';

  @override
  String get achievementsStatUsers => 'பயனர்கள்';

  @override
  String get achievementsStatBadgesUnlocked => 'திறக்கப்பட்ட பதக்கங்கள்';

  @override
  String get achievementsStatScoreEarned => 'ஈட்டிய மதிப்பெண்';

  @override
  String get achievementsStatCommonBadge => 'அதிகம் பெற்ற பதக்கம்';

  @override
  String get achievementsActivity => 'செயல்பாடு';

  @override
  String get achievementsActivitySubtitle =>
      'சேவையகத்தில் சமீபத்தில் திறக்கப்பட்டவை';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user, $badge பதக்கத்தைத் திறந்தார்';
  }

  @override
  String get achievementsShop => 'கடை';

  @override
  String get achievementsShopSubtitle =>
      'மேலும் பூஸ்டர்களைப் பெற மதிப்பெண்களைச் செலவிடவும்';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'தற்போது விற்பனைக்கு எதுவும் இல்லை.';

  @override
  String get achievementsBuyConfirm => 'இதை வாங்கவா?';

  @override
  String get achievementsBuyConfirmBody =>
      'இது உங்கள் மதிப்பெண் சேமிப்பிலிருந்து நேரடியாகக் கழிக்கப்படும்.';

  @override
  String get achievementsBuyFailed => 'அதை வாங்க முடியவில்லை.';

  @override
  String get achievementsScoreBank => 'மதிப்பெண் இருப்பு';

  @override
  String get achievementsBoost => 'XP ஊக்கி';

  @override
  String get achievementsBoostBody =>
      'ஒரு மணி நேரத்திற்கு மதிப்பெண்ணை இரட்டிப்பாக்கும். மீண்டும் பயன்படுத்தினால் ஒரு மணி நேரம் புதிதாகத் தொடங்கும்.';

  @override
  String get achievementsDoubleCredit => 'இரட்டை மதிப்பு';

  @override
  String get achievementsDoubleCreditBody =>
      'அடுத்து நீங்கள் முடிப்பது பதக்கங்களுக்கு இருமடங்காகக் கணக்கிடப்படும்.';

  @override
  String get achievementsStreakFreeze => 'தொடர் சாதனைக் காப்பு';

  @override
  String get achievementsStreakFreezeBody =>
      'தவறவிட்ட ஒரு நாளை ஈடுகட்டும். ஒன்றை மட்டுமே சேமிக்க முடியும்.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உள்ளன',
      one: '1 உள்ளது',
      zero: 'எதுவும் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'தற்போது செயலில்';

  @override
  String get achievementsUsePowerUp => 'இந்தப் பவர்-அப்பைப் பயன்படுத்தவா?';

  @override
  String get achievementsUsePowerUpBody =>
      'நீங்கள் உறுதிப்படுத்தியவுடன் இது செலவிடப்படும்.';

  @override
  String get achievementsPowerUpFailed =>
      'அந்த பவர்-அப்பைப் பயன்படுத்த முடியவில்லை.';

  @override
  String get achievementsHours => 'மணிநேரம்';

  @override
  String get achievementsStreak => 'தொடர் சாதனை';

  @override
  String get achievementsPeriodWeek => 'வாரம்';

  @override
  String get achievementsPeriodMonth => 'மாதம்';

  @override
  String get achievementsPeriodYear => 'ஆண்டு';

  @override
  String achievementsDaysWatched(int count) {
    return '$count நாட்கள் பார்த்தது';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count பதக்கங்கள் பெறப்பட்டன';
  }

  @override
  String get achievementsTopDirectors => 'அதிகம் பார்த்த இயக்குநர்கள்';

  @override
  String get achievementsTopActors => 'அதிகம் பார்த்த நடிகர்கள்';

  @override
  String get achievementsLoadFailed => 'உங்கள் சாதனைகளை ஏற்ற முடியவில்லை.';

  @override
  String get friends => 'நண்பர்கள்';

  @override
  String get friendsSubtitle =>
      'இந்தச் சேவையகத்தில் யார் ஆன்லைனில் உள்ளனர் எனப் பார்த்து அவர்களுடன் அரட்டையடிக்கவும்';

  @override
  String get friendsShowButton => 'நண்பர்கள் பொத்தானைக் காட்டு';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges பிளகினின் நண்பர்கள் மற்றும் உரையாடல்';

  @override
  String get friendsMessages => 'செய்திகள்';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count படிக்காத செய்திகள்',
      one: '1 படிக்காத செய்தி',
      zero: 'படிக்காத செய்திகள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'நட்புக் கோரிக்கைகள்';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கோரிக்கைகள் உங்களுக்காகக் காத்திருக்கின்றன',
      one: '1 கோரிக்கை உங்களுக்காகக் காத்திருக்கிறது',
      zero: 'எதுவும் காத்திருக்கவில்லை',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'நண்பர்களைச் சேர்க்கவும்';

  @override
  String get friendsAddSubtitle =>
      'இந்தச் சேவையகத்தில் உள்ளவர்களைக் கண்டறியவும்';

  @override
  String get friendsPrivacy => 'தனியுரிமை';

  @override
  String get friendsPrivacySubtitle => 'உங்கள் நண்பர்கள் பார்க்கக்கூடியவை';

  @override
  String get friendsOnline => 'ஆன்லைன்';

  @override
  String get friendsOffline => 'ஆஃப்லைன்';

  @override
  String get friendsNone =>
      'இன்னும் நண்பர்கள் இல்லை. இங்கே காண, இந்தச் சேவையகத்தில் உள்ளவர்களைச் சேர்க்கவும்.';

  @override
  String friendsWatching(String title) {
    return '$title பார்க்கிறார்';
  }

  @override
  String friendsLastWatched(String title) {
    return 'கடைசியாகப் பார்த்தது $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'கடைசியாகக் காணப்பட்டது $time';
  }

  @override
  String get friendsLoadFailed =>
      'இதை ஏற்ற முடியவில்லை. உங்கள் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get friendsActionFailed =>
      'அது செயல்படவில்லை. சிறிது நேரம் கழித்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get friendsIncoming => 'உங்களுக்காகக் காத்திருப்பவை';

  @override
  String get friendsOutgoing => 'நீங்கள் அனுப்பியவை';

  @override
  String get friendsNoRequests => 'நட்புக் கோரிக்கைகள் இல்லை.';

  @override
  String get friendsAccept => 'ஏற்கவும்';

  @override
  String get friendsDecline => 'நிராகரி';

  @override
  String get friendsCancelRequest => 'கோரிக்கையை ரத்து செய்';

  @override
  String friendsRequestFrom(String name) {
    return '$name நண்பராக விரும்புகிறார்';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name அவர்களுக்கு அனுப்பிய கோரிக்கையைத் திரும்பப் பெறவா?';
  }

  @override
  String get friendsSearchHint => 'மக்களைத் தேடவும்';

  @override
  String get friendsNoMatches =>
      'அந்தப் பெயருக்குப் பொருந்துபவர் யாரும் இல்லை.';

  @override
  String friendsRequestSent(String name) {
    return '$name-க்குக் கோரிக்கை அனுப்பப்பட்டது';
  }

  @override
  String get friendsSendRequest => 'நண்பராகச் சேர்க்கவும்';

  @override
  String get friendsSendMessage => 'செய்தி அனுப்பவும்';

  @override
  String friendsOpenItem(String title) {
    return '$title-ஐத் திற';
  }

  @override
  String get friendsRemove => 'நண்பரை நீக்கவும்';

  @override
  String friendsRemoveBody(String name) {
    return '$name-ஐ உங்கள் நண்பர்கள் பட்டியலிலிருந்து நீக்கவா? அவர்களைப் பிறகு மீண்டும் சேர்க்கலாம்.';
  }

  @override
  String get friendsBlock => 'தடு';

  @override
  String get friendsUnblock => 'தடை நீக்கு';

  @override
  String friendsBlockBody(String name) {
    return '$name என்பவரைத் தடுக்கவா? உங்கள் இருவராலும் ஒருவருக்கொருவர் நேரடியாகச் செய்தி அனுப்ப முடியாது. நீங்கள் பகிரும் குழு அரட்டைகள் தொடர்ந்து திறந்திருக்கும்.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name-ஐத் தடை நீக்கவா?';
  }

  @override
  String get friendsBlocked => 'தடுக்கப்பட்ட பயனர்கள்';

  @override
  String friendsProfileHidden(String name) {
    return '$name தனது சுயவிவரத்தைத் தனிப்பட்டதாக வைத்துள்ளார்.';
  }

  @override
  String get friendsAppearOffline => 'ஆஃப்லைனாகக் காட்டு';

  @override
  String get friendsAppearOfflineSubtitle =>
      'நீங்கள் எப்போதும் இணைப்பில் இல்லாதது போல் நண்பர்களுக்குத் தெரியும்';

  @override
  String get friendsHideNowPlaying => 'நான் பார்ப்பதை மறை';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'நீங்கள் இணைப்பில் இருப்பது நண்பர்களுக்குத் தெரியும், ஆனால் என்ன இயங்குகிறது என்பது தெரியாது';

  @override
  String get friendsHideLastWatched => 'கடைசியாகப் பார்த்ததை மறை';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'நீங்கள் இணைப்பில் இல்லாதபோது கடைசியாகப் பார்த்ததை நண்பர்கள் பார்க்க முடியாது';

  @override
  String get friendsMessageNotifications => 'செய்தி அறிவிப்புகள்';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'நண்பர் செய்தி அனுப்பும்போது பேனரைக் காட்டவும்';

  @override
  String get friendsMuteDuringPlayback => 'இயக்கத்தின்போது அறிவிப்புகளை மறை';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'வீடியோ அல்லது விளையாட்டு இயங்கும்போது செய்தி பேனர்கள் காட்டப்படாது';

  @override
  String get friendsSaveFailed => 'உங்கள் அமைப்புகளைச் சேமிக்க முடியவில்லை.';

  @override
  String get chatNew => 'புதிய செய்தி';

  @override
  String get chatNewSubtitle => 'நண்பருடன் அரட்டையைத் தொடங்கவும்';

  @override
  String get chatNewGroup => 'புதிய குழு';

  @override
  String get chatNewGroupSubtitle =>
      'ஒரே நேரத்தில் பல நண்பர்களுடன் அரட்டையடிக்கவும்';

  @override
  String get chatNone => 'இன்னும் செய்திகள் இல்லை.';

  @override
  String get chatYou => 'நீங்கள்';

  @override
  String chatYouSaid(String text) {
    return 'நீங்கள்: $text';
  }

  @override
  String get chatPhoto => 'புகைப்படம்';

  @override
  String get chatEmoji => 'ஈமோஜி';

  @override
  String get chatEmojiSearch => 'ஈமோஜியைத் தேடு';

  @override
  String get chatNoRecentEmoji => 'சமீபத்திய ஈமோஜிகள் இல்லை';

  @override
  String get chatViewPhoto => 'புகைப்படத்தைப் பார்';

  @override
  String get chatHint => 'செய்தியை எழுதவும்';

  @override
  String get chatAttach => 'புகைப்படம் அனுப்பு';

  @override
  String get chatEdited => 'திருத்தப்பட்டது';

  @override
  String get chatSeen => 'பார்க்கப்பட்டது';

  @override
  String get chatSent => 'அனுப்பப்பட்டது';

  @override
  String get chatEditing => 'செய்தி திருத்தப்படுகிறது';

  @override
  String get chatMessageOptions => 'செய்தி விருப்பங்கள்';

  @override
  String get chatDeleteBody => 'இந்தச் செய்தியை அனைவருக்கும் நீக்கவா?';

  @override
  String get chatClear => 'உரையாடலை அழிக்கவும்';

  @override
  String get chatClearBody =>
      'இந்த அரட்டையில் இருக்கும் அனைவருக்கும் எல்லாச் செய்திகளையும் நீக்கவா?';

  @override
  String get chatGroupInfo => 'குழுத் தகவல்';

  @override
  String get chatGroupName => 'குழுவின் பெயர்';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உறுப்பினர்கள்',
      one: '1 உறுப்பினர்',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'உரிமையாளர்';

  @override
  String get chatAdmin => 'நிர்வாகி';

  @override
  String get chatMakeAdmin => 'நிர்வாகியாக்கவும்';

  @override
  String get chatRemoveAdmin => 'நிர்வாகப் பொறுப்பை நீக்கவும்';

  @override
  String get chatRemoveMember => 'குழுவிலிருந்து நீக்கவும்';

  @override
  String get chatAddMember => 'நபர்களைச் சேர்க்கவும்';

  @override
  String get chatNobodyToAdd => 'சேர்ப்பதற்கு வேறு யாரும் இல்லை.';

  @override
  String get chatLeave => 'குழுவிலிருந்து வெளியேறு';

  @override
  String get chatLeaveBody =>
      'இந்தக் குழுவிலிருந்து வெளியேறவா? மீண்டும் சேர வேறு யாராவது உங்களைச் சேர்க்க வேண்டும்.';

  @override
  String get chatCreate => 'குழுவை உருவாக்கவும்';

  @override
  String get chatPickMembers =>
      'குறைந்தது இரண்டு நண்பர்களைத் தேர்ந்தெடுக்கவும்';

  @override
  String chatNewMessageFrom(String name) {
    return '$name அனுப்பிய புதிய செய்தி';
  }

  @override
  String get chatImageTooLarge => 'அந்தப் படம் 8 MB-ஐ விடப் பெரியது.';

  @override
  String get chatImageUnsupported =>
      'PNG, JPEG, GIF மற்றும் WebP படங்களை மட்டுமே அனுப்ப முடியும்.';

  @override
  String get embeddedBrowserNotAvailable =>
      'இந்தத் தளத்தில் உள்ளமைந்த உலாவி கிடைக்கவில்லை.';

  @override
  String get adminRestartServerConfirmation =>
      'சர்வரை நிச்சயமாக மறுதொடக்கம் செய்ய வேண்டுமா?';

  @override
  String get adminShutdownServerConfirmation =>
      'சர்வரை நிச்சயமாக அணைக்க வேண்டுமா? அதை நீங்கள் கைமுறையாக மறுதொடக்கம் செய்ய வேண்டியிருக்கும்.';

  @override
  String get internal => 'உள்ளகம்';

  @override
  String get idle => 'செயலற்று';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'பயனர்கள் எவரும் இல்லை';

  @override
  String get adminNoUsersMatchSearch =>
      'உங்கள் தேடலுக்குப் பொருந்தும் பயனர்கள் இல்லை';

  @override
  String get adminNoDevicesFound => 'சாதனங்கள் எதுவும் இல்லை';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'தற்போதைய வடிகட்டிகளுக்குப் பொருந்தும் சாதனங்கள் இல்லை';

  @override
  String get remoteAccess => 'தொலைநிலை அணுகல்';

  @override
  String get localOnly => 'உள்ளூர் மட்டும்';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'மீடியா அனலிட்டிக்ஸை ஏற்ற முடியவில்லை';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'எல்லா மீடியா நூலகங்களிலும் இணைந்த அனலிட்டிக்ஸ்.';

  @override
  String get analyticsTopArtists => 'சிறந்த கலைஞர்கள்';

  @override
  String get analyticsTopAuthors => 'சிறந்த ஆசிரியர்கள்';

  @override
  String get analyticsTopContributors => 'சிறந்த பங்களிப்பாளர்கள்';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நூலகங்கள்',
      one: '1 நூலகம்',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'இந்தத் தேர்வுக்கான அட்டவணைப்படுத்தப்பட்ட மீடியா மொத்தங்கள் இன்னும் கிடைக்கவில்லை.';

  @override
  String get analyticsLibraryDetails => 'நூலக விவரங்கள்';

  @override
  String get analyticsLibraryBreakdown => 'நூலக விவரப்பகுப்பு';

  @override
  String get analyticsNoLibrariesAvailable =>
      'நூலகங்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get analyticsLibraryShare => 'நூலகத்தின்படி உள்ளடக்கப் பங்கு';

  @override
  String get analyticsTopRating => 'மிகவும் பொதுவான மதிப்பீடு';

  @override
  String get analyticsTypicalRuntime => 'வழக்கமான கால அளவு';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% உள்ளடக்கங்கள்';
  }

  @override
  String get adminServerAdministrationTitle => 'சர்வர் நிர்வாகம்';

  @override
  String get adminServerPathData => 'தரவு';

  @override
  String get adminServerPathImageCache => 'படக் கேச்';

  @override
  String get adminServerPathCache => 'கேச்';

  @override
  String get adminServerPathLogs => 'பதிவுகள்';

  @override
  String get adminServerPathMetadata => 'மெட்டாடேட்டா';

  @override
  String get adminServerPathTranscode => 'டிரான்ஸ்கோட்';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'இந்த சர்வர் எந்த சர்வர் பாதைகளையும் திருப்பவில்லை.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% பயன்படுத்தப்பட்டது';
  }

  @override
  String get userActivity => 'பயனர் செயல்பாடு';

  @override
  String get systemEvents => 'சிஸ்டம் நிகழ்வுகள்';

  @override
  String get needsAttention => 'கவனம் தேவை';

  @override
  String get homeVideos => 'வீட்டு வீடியோக்கள்';

  @override
  String get mixedContent => 'கலப்பு உள்ளடக்கம்';

  @override
  String get homeVideosAndPhotos => 'வீட்டு வீடியோக்கள் & புகைப்படங்கள்';

  @override
  String get mixedMoviesAndShows => 'கலப்பு திரைப்படங்கள் & நிகழ்ச்சிகள்';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'பதிவுகள் எதுவும் இல்லை';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension காப்பகத்தில் படப் பக்கங்கள் எதுவும் இல்லை.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'உள்ளமைந்த ரெண்டரர் தோல்வியடைந்தது ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB ரெண்டரர் தோல்வியடைந்தது ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'ரீடருக்கான உள்ளூர் கோப்பு காணவில்லை: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri இலிருந்து புத்தகத் தரவைத் திறக்கும்போது HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'படிக்கக்கூடிய புத்தக எண்ட்பாயின்ட் எதுவும் கிடைக்கவில்லை';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'ஆதரிக்கப்படாத காமிக் காப்பக வடிவம்: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'இந்தத் தளத்தில் CBR பிரித்தெடுத்தல் செருகுநிரல் கிடைக்கவில்லை.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr காப்பகத்தைப் பிரித்தெடுக்க முடியவில்லை.';

  @override
  String get cb7ExtractionUnavailable =>
      'இந்தத் தளத்தில் CB7 பிரித்தெடுத்தல் கிடைக்கவில்லை.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'இந்தத் தளத்தில் CB7 பிரித்தெடுத்தல் செருகுநிரல் கிடைக்கவில்லை.';

  @override
  String get autoHdrSwitching => 'தானியங்கி HDR மாற்றம்';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR வீடியோ இயக்கத்திற்கு HDR ஐத் தானாக இயக்கி, வெளியேறும்போது காட்சி முறையை மீட்டமைக்கும்.';

  @override
  String get whenFullscreen => 'முழுத்திரையில் இருக்கும்போது';

  @override
  String get changeArtwork => 'கலைப்படைப்பை மாற்று';

  @override
  String get missing => 'காணவில்லை';

  @override
  String get clearAllArtworkButton => 'எல்லா கலைப்படைப்புகளையும் அழிக்கவா?';

  @override
  String get clearAllArtworkWarning =>
      'பதிவிறக்கிய எல்லா கலைப்படைப்புகளையும் நிச்சயமாக அழிக்க வேண்டுமா?';

  @override
  String get confirmClear => 'அழித்தலை உறுதிசெய்';

  @override
  String confirmClearMessage(String itemType) {
    return 'இந்த $itemType ஐ நிச்சயமாக அழிக்க வேண்டுமா?';
  }

  @override
  String get uploadButton => 'பதிவேற்றவா?';

  @override
  String get resolutionLabel => 'தெளிவுத்திறன்: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'இடைமுக மொழியில் மட்டும் கலைப்படைப்பைக் காட்டு';

  @override
  String get confirmClearAll => 'அனைத்தையும் அழித்தலை உறுதிசெய்';

  @override
  String get imageUploadSuccess => 'படம் வெற்றிகரமாகப் பதிவேற்றப்பட்டது!';

  @override
  String imageUploadFailed(String error) {
    return 'படத்தைப் பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'படத்தை அமைக்க முடியவில்லை: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'படத்தை நீக்க முடியவில்லை: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'எல்லா கலைப்படைப்புகளையும் அழிக்க முடியவில்லை: $error';
  }

  @override
  String get yes => 'ஆம்';

  @override
  String get posterCategory => 'போஸ்டர்';

  @override
  String get backdropsCategory => 'பின்னணிப் படங்கள்';

  @override
  String get bannerCategory => 'பேனர்';

  @override
  String get logoCategory => 'லோகோ';

  @override
  String get thumbnailCategory => 'சிறுபடம்';

  @override
  String get artCategory => 'கலை';

  @override
  String get discArtCategory => 'வட்டுக் கலை';

  @override
  String get screenshotCategory => 'ஸ்கிரீன்ஷாட்';

  @override
  String get boxCoverCategory => 'பெட்டி அட்டை';

  @override
  String get boxRearCoverCategory => 'பெட்டி பின் அட்டை';

  @override
  String get menuArtCategory => 'மெனு கலை';

  @override
  String get confirmItemPoster => 'போஸ்டர்';

  @override
  String get confirmItemBackdrop => 'பின்னணிப் படம்';

  @override
  String get confirmItemBanner => 'பேனர்';

  @override
  String get confirmItemLogo => 'லோகோ';

  @override
  String get confirmItemThumbnail => 'சிறுபடம்';

  @override
  String get confirmItemArt => 'கலை';

  @override
  String get confirmItemDiscArt => 'வட்டுக் கலை';

  @override
  String get confirmItemScreenshot => 'ஸ்கிரீன்ஷாட்';

  @override
  String get confirmItemBoxCover => 'பெட்டி அட்டை';

  @override
  String get confirmItemBoxRearCover => 'பெட்டி பின் அட்டை';

  @override
  String get confirmItemMenuArt => 'மெனு கலை';

  @override
  String get resolutionAll => 'அனைத்தும்';

  @override
  String get resolutionHigh => 'உயர் (1080p+)';

  @override
  String get resolutionMedium => 'நடுத்தரம் (720p)';

  @override
  String get resolutionLow => 'குறைவு (<720p)';

  @override
  String get sources => 'ஆதாரங்கள்';

  @override
  String get audiobookChapters => 'அத்தியாயங்கள்';

  @override
  String get audiobookBookmarks => 'புக்மார்க்குகள்';

  @override
  String get audiobookNotes => 'குறிப்புகள்';

  @override
  String get audiobookQueue => 'வரிசை';

  @override
  String get audiobookTimeline => 'காலவரிசை';

  @override
  String get audiobookTimelineEmpty => 'காலவரிசை காலியாக உள்ளது';

  @override
  String get audiobookFocusedTimeline => 'மையப்படுத்திய காலவரிசை';

  @override
  String get audiobookFullTimeline => 'முழுக் காலவரிசை';

  @override
  String get audiobookExportBookmarks => 'புக்மார்க்குகளை ஏற்றுமதி செய்';

  @override
  String get audiobookExportNotes => 'குறிப்புகளை ஏற்றுமதி செய்';

  @override
  String get audiobookExportAll => 'அனைத்தையும் ஏற்றுமதி செய்';

  @override
  String audiobookExportSuccess(String path) {
    return '$path இற்கு ஏற்றுமதி செய்யப்பட்டது';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'ஏற்றுமதி தோல்வியடைந்தது: $error';
  }

  @override
  String get audiobookLyrics => 'பாடல் வரிகள்';

  @override
  String get audiobookAddBookmark => 'புக்மார்க்கைச் சேர்';

  @override
  String get audiobookAddNote => 'குறிப்பைச் சேர்';

  @override
  String get audiobookEditNote => 'குறிப்பைத் திருத்து';

  @override
  String get audiobookNoteHint => 'இந்தத் தருணத்திற்கு ஒரு குறிப்பை எழுதவும்';

  @override
  String get audiobookSleepTimer => 'தூக்க டைமர்';

  @override
  String get audiobookSleepOff => 'ஆஃப்';

  @override
  String get audiobookSleepEndOfChapter => 'அத்தியாயத்தின் முடிவில்';

  @override
  String get audiobookSleepCustom => 'தனிப்பயன்';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining மீதம்';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிமி',
      one: '1 நிமி',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'இயக்க வேகம்';

  @override
  String get audiobookRemainingTime => 'மீதம்';

  @override
  String get audiobookElapsedTime => 'கடந்தது';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'பின் $secondsவி';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'முன் $secondsவி';
  }

  @override
  String get audiobookPreviousChapter => 'முந்தைய அத்தியாயம்';

  @override
  String get audiobookNextChapter => 'அடுத்த அத்தியாயம்';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'அத்தியாயம் $current / $total';
  }

  @override
  String get audiobookNoChapters => 'அத்தியாயங்கள் இல்லை';

  @override
  String get audiobookNoBookmarks => 'இன்னும் புக்மார்க்குகள் இல்லை';

  @override
  String get audiobookNoNotes => 'இன்னும் குறிப்புகள் இல்லை';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position இல் புக்மார்க் சேர்க்கப்பட்டது';
  }

  @override
  String get audiobookSpeedReset => '1.0x க்கு மீட்டமை';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'சேமி';

  @override
  String get audiobookCancel => 'ரத்துசெய்';

  @override
  String get audiobookDelete => 'நீக்கு';

  @override
  String get subtitlePreferencesDescription =>
      'வசன வரி முறைகள், இயல்பு மொழிகள், தோற்றம் மற்றும் ரெண்டரிங் விருப்பங்களை மாற்றவும்.';

  @override
  String get subtitleRendering => 'வசன வரி ரெண்டரிங்';

  @override
  String get displayOptions => 'காட்சி விருப்பங்கள்';

  @override
  String get releaseDateAscending => 'வெளியீட்டுத் தேதி (ஏறுவரிசை)';

  @override
  String get releaseDateDescending => 'வெளியீட்டுத் தேதி (இறங்குவரிசை)';

  @override
  String get groupContributions => 'பங்களிப்புகளைக் குழுவாக்கு';

  @override
  String get groupMultipleRoles => 'பல பங்குகளைக் குழுவாக்கு';

  @override
  String get libraryWriteAccessWarningTitle => 'நூலக எழுத்து அணுகல் எச்சரிக்கை';

  @override
  String get libraryWriteAccessHowToFix => 'இதை எப்படிச் சரிசெய்வது:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. சர்வரில் உங்கள் மீடியா நூலகக் கோப்புறைகளுக்கு Jellyfin சேவை பயனருக்கு (எ.கா. jellyfin அல்லது Docker PUID/PGID) எழுது அனுமதிகளை வழங்கவும்.\n\n2. அல்லது, உங்கள் Jellyfin டாஷ்போர்டு -> Libraries க்குச் சென்று, இந்த நூலகத்தைத் திருத்தி, கலைப்படைப்பை Jellyfin இன் உள்ளக தரவுத்தளத்தில் சேமிக்க \'Save artwork into media folders\' ஐ முடக்கவும்.';

  @override
  String get dismiss => 'நிராகரி';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'உங்கள் \"$libraryName\" நூலகம் கலைப்படைப்பை நேரடியாக மீடியா கோப்புறைகளில் சேமிக்க உள்ளமைக்கப்பட்டுள்ளது (\'Save artwork into media folders\' இயக்கப்பட்டுள்ளது). இருப்பினும், Jellyfin எழுது அணுகலைச் சோதித்தபோது இந்த அடைவில் கோப்புகளை எழுத அனுமதி இல்லை:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'கலைப்படைப்பைப் புதுப்பிக்க Jellyfin தோல்வியடைந்தது போல் தெரிகிறது. உங்கள் நூலகம் கலைப்படைப்பை நேரடியாக மீடியா கோப்புறைகளில் சேமிக்க உள்ளமைக்கப்பட்டுள்ளது (\'Save artwork into media folders\' இயக்கப்பட்டுள்ளது). உங்கள் மீடியா அடைவுகளில் கோப்புகளை எழுத Jellyfin சர்வர் செயலுக்கு அனுமதி இல்லாதபோது இந்தப் பிழை பொதுவாக ஏற்படுகிறது.';

  @override
  String get replay => 'மீண்டும் இயக்கு';

  @override
  String get fileInformation => 'கோப்புத் தகவல்';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'அளவு: $size  •  வடிவம்: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'சேர்க்கப்பட்ட தேதி: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'எல்லா ($count) ஆடியோ தடங்களையும் காட்டு';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'எல்லா ($count) வசன வரி தடங்களையும் காட்டு';
  }

  @override
  String get checkingDirectPlay => 'நேரடி இயக்கத் திறனைச் சரிபார்க்கிறது...';

  @override
  String get directPlayCapabilityLabel => 'நேரடி இயக்கத் திறன்: ';

  @override
  String get forced => 'கட்டாயம்';

  @override
  String get transcodeContainerNotSupported =>
      'கண்டெய்னர் வடிவத்தை பிளேயர் ஆதரிக்கவில்லை.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'வீடியோ கோடெக் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'ஆடியோ கோடெக் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'வசன வரி வடிவம் ஆதரிக்கப்படவில்லை (பதிவு தேவை).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ஆடியோ சுயவிவரம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'வீடியோ சுயவிவரம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'வீடியோ லெவல் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'இந்தச் சாதனத்தில் வீடியோ தெளிவுத்திறன் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'வீடியோ பிட் ஆழம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'வீடியோ ஃபிரேம் ரேட் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'கோப்பு பிட்ரேட் பிளேயர் ஸ்ட்ரீமிங் வரம்பை மீறுகிறது.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'வீடியோ பிட்ரேட் ஸ்ட்ரீமிங் வரம்பை மீறுகிறது.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ஆடியோ பிட்ரேட் ஸ்ட்ரீமிங் வரம்பை மீறுகிறது.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ஆடியோ சேனல்களின் எண்ணிக்கை ஆதரிக்கப்படவில்லை.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'ஒலி கோடெக் ($codec) நேரடியாக ஆதரிக்கப்படவில்லை.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'குறிப்பு: உங்கள் ஒலி ரிசீவர் அல்லது சவுண்ட்பார் $codec-ஐ ஆதரித்தால், ஒலி அமைப்புகளில் ஒலி பாஸ்த்ரூவை இயக்கவும்.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ஒலி சேனல் எண்ணிக்கை (${channels}ch) பிளேயரின் வரம்பை மீறுகிறது.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'குறிப்பு: ஒலி அமைப்புகளில் \'அதிகபட்ச ஒலிச் சேனல்கள்\' அல்லது பல சேனல் டவுன்மிக்ஸிங்கைச் சரிசெய்யவும்.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'நேரடி இயக்கம் முடக்கப்பட்டுள்ளதால் ASS/SSA வசனங்களுக்கு மாற்றுக்குறியாக்கம் தேவை.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'குறிப்பு: மாற்றுக்குறியாக்கம் இல்லாமல் நேரடியாக இயக்க, இயக்க அமைப்புகளில் \'ASS/SSA நேரடி இயக்கம்\' என்பதை இயக்கவும்.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'நேரடி இயக்கம் முடக்கப்பட்டுள்ளதால் PGS வசனங்களுக்கு மாற்றுக்குறியாக்கம் தேவை.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'குறிப்பு: மாற்றுக்குறியாக்கம் இல்லாமல் நேரடியாக இயக்க, இயக்க அமைப்புகளில் \'PGS நேரடி இயக்கம்\' என்பதை இயக்கவும்.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'வசன வடிவம் ($codec) நேரடியாக ஆதரிக்கப்படவில்லை; இது வீடியோவில் இணைக்கப்பட வேண்டும்.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'கோப்பின் பிட்ரேட் ($fileBitrate) அமைக்கப்பட்ட ஸ்ட்ரீமிங் வரம்பை ($maxBitrate) மீறுகிறது.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'கோப்பின் பிட்ரேட் ($fileBitrate) சேவையகத்தில் அமைக்கப்பட்டுள்ள ஸ்ட்ரீமிங் வரம்பை ($maxBitrate) விட அதிகமாக உள்ளது.';
  }

  @override
  String get transcodeBitrateHint =>
      'குறிப்பு: நேரடி ஸ்ட்ரீமிங்கை அனுமதிக்க, இயக்க அமைப்புகளில் \'அதிகபட்ச ஸ்ட்ரீமிங் பிட்ரேட்\' அளவை அதிகரிக்கவும்.';

  @override
  String get transcodeResolutionHint =>
      'குறிப்பு: நேரடி ஸ்ட்ரீமிங்கை அனுமதிக்க, இயக்க அமைப்புகளில் \'அதிகபட்சத் தெளிவுத்திறன்\' அளவை அதிகரிக்கவும்.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'இந்தத் திரையில் வீடியோ டைனமிக் ரேஞ்ச் (எ.கா. Dolby Vision / HDR) ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 மேம்பாட்டு அடுக்கு நேரடி இயக்கம் முடக்கப்பட்டுள்ளது.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'குறிப்பு: உங்கள் திரை ஆதரித்தால், இயக்க அமைப்புகளில் \'Dolby Vision Profile 7 நேரடி இயக்கம்\' என்பதை இயக்கவும்.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'பயனர் அமைப்புகளின்படி, Dolby Vision மாற்று முறையில் மாற்றுக்குறியாக்கத்திற்கே முன்னுரிமை அளிக்கப்பட்டுள்ளது.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'குறிப்பு: மாற்றுக்குறியாக்கத்தைத் தவிர்க்க, இயக்க அமைப்புகளில் \'Dolby Vision மாற்று முறை\' என்பதை \'HDR10 ஆக இயக்கு\' என அமைக்கவும்.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'இணைக்கப்பட்ட திரை HDR அல்லது Dolby Vision ஆதரவைத் தெரிவிக்கவில்லை.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Dolby Vision மாற்று முறைக்குத் தேவையான HDR10 ஆதரவு இணைக்கப்பட்ட திரையில் இல்லை.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ஒலி சாம்பிள் வீதம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ஒலி பிட் ஆழம் ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeRefFramesNotSupported =>
      'வீடியோ ரெஃபரன்ஸ் ஃபிரேம்கள் பிளேயரின் வரம்பை மீறுகின்றன.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'அனமார்பிக் வீடியோ ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'இன்டர்லேஸ்டு வீடியோ ஆதரிக்கப்படவில்லை.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'இரண்டாம் நிலை ஒலித்தடத்திற்கு மாற்றுக்குறியாக்கம் தேவை.';

  @override
  String get transcodeDirectPlayError =>
      'இந்த ஊடக வடிவத்திற்கு நேரடி இயக்கம் ஆதரிக்கப்படவில்லை.';

  @override
  String get sortServerOrder => 'சேவையக வரிசை';

  @override
  String get sortAlphabetical => 'அகர வரிசை';

  @override
  String get sortReleaseAscending => 'வெளியீட்டு வரிசை (ஏறுவரிசை)';

  @override
  String get sortReleaseDescending => 'வெளியீட்டு வரிசை (இறங்குவரிசை)';

  @override
  String get sortCustomDragDrop => 'தனிப்பயன் (இழுத்து விடு)';

  @override
  String sortCurrent(String option) {
    return 'வரிசைப்படுத்து: $option';
  }

  @override
  String get playlistSortOptions => 'பிளேலிஸ்ட் வரிசை விருப்பங்கள்';

  @override
  String playlistSortPill(String sort) {
    return 'வரிசைப்படுத்து: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'வடிகட்டி: $filter';
  }

  @override
  String get resetSort => 'வரிசையை மீட்டமை';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode ஐ மீண்டும் பார்';
  }

  @override
  String get rewatchPlaylist => 'பிளேலிஸ்ட்டை மீண்டும் பார்';

  @override
  String get noSubtitlesFound => 'வசன வரிகள் எதுவும் இல்லை.';

  @override
  String get adminControls => 'நிர்வாகக் கட்டுப்பாடுகள்';

  @override
  String get impellerRendering => 'ரெண்டரிங் எஞ்சின் (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller என்பது மென்மையான அனிமேஷன்கள் மற்றும் குறைவான தடங்கலுக்கான Flutter இன் நவீன GPU ரெண்டரர். சில TV பாக்ஸ்கள் மற்றும் பழைய GPU களில் இது கோளாறுகள் அல்லது கருப்பு வீடியோவை ஏற்படுத்தலாம்; அவற்றைக் கண்டால் இதை அணைக்கவும். தானியங்கி உங்கள் சாதனத்திற்கு ஏற்ற சிறந்த இயல்பைத் தேர்வுசெய்யும். பயன்படுத்த Moonfin ஐ மறுதொடக்கம் செய்யவும்.';

  @override
  String get impellerAuto => 'தானியங்கி';

  @override
  String get impellerOn => 'ஆன்';

  @override
  String get impellerOff => 'ஆஃப்';

  @override
  String get impellerRestartTitle => 'மறுதொடக்கம் தேவை';

  @override
  String get impellerRestartMessage =>
      'ரெண்டரிங் எஞ்சினை மாற்ற Moonfin மறுதொடக்கம் செய்ய வேண்டும். இப்போது ஆப்பை மூடி, பயன்படுத்த மீண்டும் திறக்கவும்.';

  @override
  String get impellerCloseNow => 'இப்போது ஆப்பை மூடு';

  @override
  String get adminRefreshLibrary => 'நூலகத்தைப் புதுப்பி';

  @override
  String get adminRefreshAllLibraries => 'எல்லா நூலகங்களையும் புதுப்பி';

  @override
  String get adminRepoSortDateOldest => 'சேர்த்த தேதி (பழையது முதலில்)';

  @override
  String get adminRepoSortDateNewest => 'சேர்த்த தேதி (புதியது முதலில்)';

  @override
  String get adminRepoSortNameAsc => 'அகர வரிசை (A முதல் Z)';

  @override
  String get adminRepoSortNameDesc => 'அகர வரிசை (Z முதல் A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'சர்வர் அனலிட்டிக்ஸ் ஏற்றப்படுகிறது... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'மூலத்துடன் பொருந்து';

  @override
  String get imdbTop250Movies => 'IMDb சிறந்த 250 திரைப்படங்கள்';

  @override
  String get imdbTop250TvShows => 'IMDb சிறந்த 250 டிவி நிகழ்ச்சிகள்';

  @override
  String get imdbMostPopularMovies => 'IMDb மிகவும் பிரபலமான திரைப்படங்கள்';

  @override
  String get imdbMostPopularTvShows =>
      'IMDb மிகவும் பிரபலமான டிவி நிகழ்ச்சிகள்';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb குறைந்த மதிப்பிடப்பட்ட திரைப்படங்கள்';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb சிறந்த மதிப்பிடப்பட்ட ஆங்கிலத் திரைப்படங்கள்';

  @override
  String get addToWatchlist => 'பார்க்கும் பட்டியலில் சேர்';

  @override
  String get removeFromWatchlist => 'பார்க்கும் பட்டியலிலிருந்து நீக்கு';

  @override
  String get watchlistUpdateFailed =>
      'பார்க்கும் பட்டியலைப் புதுப்பிக்க முடியவில்லை';

  @override
  String get adminSearchParameters => 'தேடல் அளவுருக்கள்';

  @override
  String get adminCurrentMetadata => 'தற்போதைய மெட்டாடேட்டா';

  @override
  String get adminLabelYear => 'ஆண்டு';

  @override
  String get adminReplaceImages => 'தற்போதுள்ள படங்களை மாற்று';

  @override
  String get adminBackToSearch => 'தேடல் நிபந்தனைகளுக்குத் திரும்பு';

  @override
  String get grouping => 'குழுவாக்கம்';

  @override
  String get groupByType => 'வகையின்படி குழுவாக்கு';

  @override
  String get playlistTypes => 'பிளேலிஸ்ட் வகைகள்';

  @override
  String get playlistTypeVideo => 'வீடியோ';

  @override
  String get playlistTypeMusicVideo => 'இசை வீடியோ';

  @override
  String get playlistTypeAudio => 'ஒலி (இசை)';

  @override
  String get playlistTypeAudiobook => 'ஆடியோ புத்தகம்';

  @override
  String get playlistTypeBook => 'புத்தகம்';

  @override
  String get playlistTypePhoto => 'புகைப்படம்';

  @override
  String get playlistTypeMixed => 'கலப்பு';

  @override
  String get videoPlaylistsSection => 'வீடியோ பிளேலிஸ்ட்கள்';

  @override
  String get musicVideoPlaylistsSection => 'இசை வீடியோ பிளேலிஸ்ட்கள்';

  @override
  String get audioPlaylistsSection => 'ஆடியோ பிளேலிஸ்ட்கள்';

  @override
  String get audiobookPlaylistsSection => 'ஒலிப்புத்தகப் பிளேலிஸ்ட்கள்';

  @override
  String get bookPlaylistsSection => 'புத்தகப் பிளேலிஸ்ட்கள்';

  @override
  String get photoPlaylistsSection => 'புகைப்படப் பிளேலிஸ்ட்கள்';

  @override
  String get mixedPlaylistsSection => 'கலப்பு பிளேலிஸ்ட்கள்';

  @override
  String get currentTime => 'தற்போதைய நேரம்';

  @override
  String get playbackTimeDisplay => 'முன்னேற்றப் பட்டை நேரம்';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'இயக்க முன்னேற்றப் பட்டையைச் சுற்றி எந்த நேரக் குறியீடுகள் தோன்ற வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get playbackTimeTotal => 'மொத்தக் கால அளவு';

  @override
  String get playbackTimeRemaining => 'மீதமுள்ள நேரம்';

  @override
  String get playbackTimeEndsAt => 'முடியும் நேரம்';

  @override
  String get playbackTimeElapsed => 'கடந்த நேரம்';

  @override
  String get playbackTimeVideoSection => 'வீடியோ பிளேயர்';

  @override
  String get playbackTimeMusicSection => 'இசை இயக்கி';

  @override
  String get playbackTimeSlotDescription =>
      'இங்கு என்ன காட்டப்பட வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும் அல்லது மறைக்கவும்.';

  @override
  String get playbackTimeAboveBarLeft => 'பட்டைக்கு மேல், இடதுபுறம்';

  @override
  String get playbackTimeAboveBarCenter => 'பட்டைக்கு மேல், நடுவில்';

  @override
  String get playbackTimeAboveBarRight => 'பட்டைக்கு மேல், வலதுபுறம்';

  @override
  String get playbackTimeBelowBarLeft => 'பட்டைக்குக் கீழ், இடதுபுறம்';

  @override
  String get playbackTimeBelowBarCenter => 'பட்டைக்குக் கீழ், நடுவில்';

  @override
  String get playbackTimeBelowBarRight => 'பட்டைக்குக் கீழ், வலதுபுறம்';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'இசை முன்னேற்றப் பட்டையின் வலது பக்கத்தில் என்ன காட்டப்பட வேண்டும் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get groupByTitle => 'இதன்படி குழுவாக்கு';

  @override
  String get groupByDecade => 'தசாப்தம் (ஆண்டு)';

  @override
  String get groupByParentalRating => 'வயது மதிப்பீடு';

  @override
  String get groupByStudio => 'ஸ்டுடியோ';

  @override
  String get showAlphabeticalFilters => 'அகரவரிசையைக் காட்டு';

  @override
  String get libraryFolderView => 'கோப்புறைக் காட்சி';

  @override
  String get personalRatingStyle => 'தனிப்பட்ட மதிப்பீட்டுப் பாணி';

  @override
  String get personalRatingThumbs => 'விருப்பம் / விருப்பமின்மை';

  @override
  String get personalRatingStars => '5 நட்சத்திரங்கள்';

  @override
  String get personalRatingNumeric => '10-க்கு எண் மதிப்பெண்';

  @override
  String get personalRatingIntervals => 'மதிப்பீட்டு இடைவெளிகள்';

  @override
  String get personalRatingIntervalWhole => 'முழு எண் (1)';

  @override
  String get personalRatingIntervalHalf => 'அரை (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'கால் (0.25)';

  @override
  String get rate => 'மதிப்பிடு';

  @override
  String get like => 'விரும்பு';

  @override
  String get dislike => 'பிடிக்கவில்லை';

  @override
  String get personalRatingClear => 'மதிப்பீட்டை நீக்கவும்';

  @override
  String get personalRatingRated => 'மதிப்பிடப்பட்டது';

  @override
  String get personalRatingMine => 'எனது மதிப்பீடு';

  @override
  String get personalRatingSaveFailed => 'மதிப்பீட்டைச் சேமிக்க முடியவில்லை';

  @override
  String get increase => 'அதிகரி';

  @override
  String get decrease => 'குறை';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'பாதியில் உள்ளவை';

  @override
  String get filterUnreleased => 'வெளியிடப்படாதது';

  @override
  String get filterTrailers => 'டிரெய்லர்கள்';

  @override
  String get filterExtras => 'கூடுதல் அம்சங்கள்';

  @override
  String get filterThemeSongs => 'தீம் பாடல்கள்';

  @override
  String get filterThemeVideos => 'தீம் வீடியோக்கள்';

  @override
  String get source => 'மூலம்';

  @override
  String get years => 'ஆண்டுகள்';

  @override
  String get audioLanguage => 'ஒலி மொழி';

  @override
  String get subtitleLanguage => 'வசன மொழி';

  @override
  String get clearFilters => 'வடிகட்டிகளை நீக்கு';

  @override
  String get seerrShortcutsRow => 'Seerr உலாவு';

  @override
  String get seerrReleased => 'வெளியானது';

  @override
  String get seerrMinRating => 'குறைந்தபட்ச மதிப்பீடு';

  @override
  String get seerrMinVotes => 'குறைந்தபட்ச வாக்குகள்';

  @override
  String get seerrOriginalLanguage => 'அசல் மொழி';

  @override
  String get seerrRuntime => 'இயக்க நேரம்';

  @override
  String get seerrStatusReturning => 'மீண்டும் வருகிறது';

  @override
  String get seerrStatusPlanned => 'திட்டமிடப்பட்டது';

  @override
  String get seerrStatusInProduction => 'தயாரிப்பில் உள்ளது';

  @override
  String get seerrStatusCanceled => 'ரத்து செய்யப்பட்டது';

  @override
  String get seerrStatusPilot => 'அறிமுக அத்தியாயம்';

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
  String get subtitleHdrSeparate => 'தனி HDR தோற்றம்';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'SDR-ஐ விட HDR-இல் வெள்ளை நிறம் மிகவும் பிரகாசமாக இருக்கும், எனவே மங்கலான பாணி கண் கூசுவதைத் தவிர்க்கும்';

  @override
  String get subtitleBold => 'தடித்த எழுத்து';

  @override
  String get subtitleStrokeWidth => 'எழுத்து விளிம்புத் தடிமன்';

  @override
  String get subtitleFont => 'எழுத்துரு';

  @override
  String get subtitleFontDescription =>
      'நீங்கள் முதல்முறை தேர்ந்தெடுக்கும்போது Google Fonts-இலிருந்து எழுத்துருக்கள் பதிவிறக்கப்படும்';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font எழுத்துருவைப் பதிவிறக்க முடியவில்லை';
  }

  @override
  String get subtitleShadow => 'எழுத்து நிழல்';

  @override
  String get subtitleShadowIntensity => 'நிழல் அடர்த்தி';

  @override
  String get subtitleShadowOffset => 'நிழல் விலகல்';

  @override
  String get subtitleShadowBlur => 'நிழல் மங்கல்';

  @override
  String get scrollSensitivity => 'உருட்டல் உணர்திறன்';

  @override
  String get scrollSensitivitySubtitle =>
      'ஒரு மவுஸ் வீல் நகர்வுக்கு எவ்வளவு தூரம் உருளும்';

  @override
  String get mediaDetailsAndSpoilers => 'மீடியா விவரங்கள் மற்றும் ஸ்பாய்லர்கள்';

  @override
  String get openTrailersExternally => 'டிரெய்லர்களை வெளிச் செயலியில் திற';

  @override
  String get openTrailersExternallySubtitle =>
      'உள்ளமைக்கப்பட்ட பிளேயருக்குப் பதிலாக YouTube செயலி அல்லது உலாவியில் டிரெய்லர்கள் திறக்கும்';

  @override
  String get hideDetailsMediaDescription => 'ஊடக விளக்கத்தை மறை';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'திரைப்படம் அல்லது அத்தியாயத்தின் விளக்க உரையை மறைக்கவும்.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'ஊடக விளக்கங்களைக் காட்டு / மறை';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'பல்வேறு விவரப் பக்கங்களிலிருந்து ஊடக விளக்கங்களை மறைக்கவும்.';

  @override
  String get mediaDescriptionVisibilityTitle => 'ஊடக விளக்கக் காட்சி';

  @override
  String get hideMediaDescriptionMovie => 'திரைப்படப் பக்கங்கள்';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'திரைப்பட விவரப் பக்கங்களில் விவரிப்புகளை மறைக்கும்';

  @override
  String get hideMediaDescriptionShow => 'தொடர் பக்கங்கள்';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'தொலைக்காட்சித் தொடர் விவரப் பக்கங்களில் விவரிப்புகளை மறைக்கும்';

  @override
  String get hideMediaDescriptionSeason => 'பருவப் பக்கங்கள்';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'பருவ விவரப் பக்கங்களில் விவரிப்புகளை மறைக்கும்';

  @override
  String get hideMediaDescriptionEpisode => 'அத்தியாயப் பக்கங்கள்';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'அத்தியாய விவரப் பக்கங்கள், பருவ அத்தியாயப் பட்டியல்கள் மற்றும் பிளேயர் பேனலில் விவரிப்புகளை மறைக்கும்';

  @override
  String get hideMediaDescriptionBoxSet => 'தொகுப்புப் பக்கங்கள்';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'தொகுப்பு மற்றும் பாக்ஸ் செட் பக்கங்களில் விவரிப்புகளை மறைக்கும்';

  @override
  String get detailUseSeriesThumbnails => 'தொடர் சிறுபடங்களைப் பயன்படுத்து';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'கிளாசிக் விவரப் பக்கத்தில் உள்ள அனைத்துச் சிறுபடங்களையும் தொடரின் சிறுபடமாக மாற்று';

  @override
  String get minimalistEpisodeDetails => 'எளிய நடை அத்தியாய விவரங்கள்';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'எளிய நடையின் அத்தியாயக் கார்டுகளில் ஒவ்வொரு அத்தியாயத்தின் விளக்கம், கால அளவு மற்றும் முன்னேற்றத்தைக் காட்டும்.';

  @override
  String get hideHomeMediaDescription => 'ஊடக விளக்கத்தை மறை';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'திரைப்படம் அல்லது அத்தியாயத்தின் விளக்க உரையை மறைக்கவும்.';

  @override
  String get hideHomeWatchProgress => 'பார்க்கும் முன்னேற்றத்தை மறைக்கவும்';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'நீங்கள் பார்க்கத் தொடங்கிய சுவரொட்டிகளில் முன்னேற்றப் பட்டையை மறைக்கவும்.';

  @override
  String get hideHomeUnwatchedCount => 'பார்க்கப்படாதவற்றின் எண்ணிக்கையை மறை';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'பார்க்க வேண்டிய அத்தியாயங்களின் எண்ணிக்கையைக் காட்டும் பதக்கத்தை மறைக்கவும்.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'தொடர்ந்து பார்க்க மற்றும் அடுத்து வருவது';

  @override
  String get setupSkip => 'அமைப்பைத் தவிர்';

  @override
  String get setupNavbarQuestion => 'வழிசெலுத்தல் பட்டி எங்கே இருக்க வேண்டும்?';

  @override
  String get setupMediaBarQuestion =>
      'உங்கள் முகப்புத் திரையின் மேற்பகுதி எப்படித் தோன்ற வேண்டும்?';

  @override
  String get setupHomeRowsQuestion =>
      'உங்கள் வரிசைகள் எப்படித் தோன்ற வேண்டும்?';

  @override
  String get setupDetailQuestion =>
      'திரைப்படம் அல்லது தொடரைத் திறக்கும்போது அது எப்படித் தோன்ற வேண்டும்?';

  @override
  String get setupTourQuestion =>
      'எல்லாம் தயார். இதில் வேறு என்னென்ன உள்ளன என்பதைப் பாருங்கள்.';

  @override
  String get setupPlaybackLanguages => 'இயக்க மொழிகள்';

  @override
  String get setupOptional => 'விருப்பத்தேர்வு';

  @override
  String get setupStyleClassic => 'கிளாசிக்';

  @override
  String get setupStyleModern => 'மாடர்ன்';

  @override
  String get setupRowsClassicHint =>
      'கச்சிதம். திரையில் ஒரே நேரத்தில் கூடுதல் வரிசைகள் தெரியும்.';

  @override
  String get setupRowsModernHint => 'கீழே தலைப்புகளுடன் கூடிய பெரிய அட்டைகள்.';

  @override
  String get setupRowsCarouselHint =>
      'சுவரொட்டிகளும் கீழே பெரிய விவரப் பலகையும்.';

  @override
  String get setupDetailClassicHint =>
      'அனைத்தும் ஒரே அடுக்கில் மையமாக அமைந்திருக்கும்.';

  @override
  String get setupDetailModernHint =>
      'நடிகர்கள் மற்றும் கூடுதல் அம்சங்களுக்கான தாவல்களுடன் கூடிய சினிமாத் தோற்றம்.';

  @override
  String get setupStyleSpotlight => 'ஸ்பாட்லைட்';

  @override
  String get setupDetailSpotlightHint =>
      'முதன்மைப் படத்திற்கு முன்னுரிமை, நடிகர்கள் மற்றும் கூடுதல் உள்ளடக்கத்திற்குப் பாப்-அப் கார்டுகள்.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'முழுத் திரையில், தாவல்களுக்குப் பதிலாகப் பிரிவுகள் ஒன்றன் கீழ் ஒன்றாக அமைந்திருக்கும்.';

  @override
  String get setupStyleMinimalist => 'எளிய நடை';

  @override
  String get setupDetailMinimalistHint =>
      'காட்சிப் படம், ஓர் இயக்கு பொத்தான் மற்றும் அத்தியாயங்கள்.';

  @override
  String get setupStyleStage => 'மேடை';

  @override
  String get setupDetailStageHint =>
      'முன்பக்கத்தில் சுவரொட்டியும், அதன் கீழ் இயக்கு பொத்தானும், அருகில் விவரங்களும் இருக்கும்.';

  @override
  String get setupStylePremiere => 'பிரீமியர்';

  @override
  String get setupDetailPremiereHint =>
      'முழுத் திரைப் பின்னணிப் படத்தின் மையத்தில் தலைப்பும், மற்ற விவரங்கள் கீழேயும் இருக்கும்.';

  @override
  String get setupStyleQuickLook => 'விரைவுப் பார்வை';

  @override
  String get setupDetailQuickLookHint =>
      'நீங்கள் இருந்த திரையின் மேல் திறக்கும் பலகம்; இயக்கு வசதியும் அடிப்படை விவரங்களும் இதில் இருக்கும், ஒரே அழுத்தத்தில் முழுப் பக்கத்தைக் காணலாம்.';

  @override
  String get setupStyleFrost => 'பனிப்படலம்';

  @override
  String get setupDetailFrostHint =>
      'மங்கலான படத்தின் மேல் கண்ணாடிச் சாளரத்தில் தலைப்பும், பொத்தான்களின் கீழ் தாவல்களும் இருக்கும்.';

  @override
  String get setupStyleMarquee => 'மார்க்கி';

  @override
  String get setupDetailMarqueeHint =>
      'தலைப்புக்கு மேல் ஒளிரும் தாவல்கள், இயக்க டிக்கெட், பக்கத்தின் ஒவ்வொரு பகுதியும் தனித் தாவலில்.';

  @override
  String get marqueeNowShowing => 'இப்போது திரையில்';

  @override
  String get marqueeDirectorsWriters => 'இயக்குநர்களும் எழுத்தாளர்களும்';

  @override
  String get marqueePartOf => 'இடம்பெறும் தொகுப்புகள்';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'இந்தச் சாதனத்தில் நேரடி இயக்கம்';

  @override
  String get marqueeEpisodeDetails => 'அத்தியாய விவரங்கள்';

  @override
  String get marqueeOpenSeason => 'பருவத்தைத் திற';

  @override
  String get marqueeNowReading => 'இப்போது வாசிப்பில்';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, புத்தகம் $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'பகுதி $number / $count';
  }

  @override
  String get marqueePerson => 'நபர்';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தலைப்புகளில்',
      one: '1 தலைப்பில்',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'விரைவில்';

  @override
  String get marqueeNotInLibrary => 'உங்கள் நூலகத்தில் இல்லை';

  @override
  String marqueeRequestedOn(String date) {
    return '$date அன்று கோரப்பட்டது';
  }

  @override
  String get marqueeArtist => 'கலைஞர்';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உருப்படிகள்',
      one: '1 உருப்படி',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count திரைப்படங்கள்',
      one: '1 திரைப்படம்',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$count-இல் $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'உங்கள் நூலகத்தில் $count';
  }

  @override
  String get marqueeDirectPlayNo => 'இந்தச் சாதனத்தில் மாற்றுக்குறியாக்கம்';

  @override
  String get setupNavbarStyleQuestion => 'கீழ்ப் பட்டை எப்படி இருக்க வேண்டும்?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'மேல் பட்டி எப்படித் தோன்ற வேண்டும்?';

  @override
  String get setupSidebarStyleQuestion =>
      'பக்கப் பட்டி எப்படித் தோன்ற வேண்டும்?';

  @override
  String get setupNavbarStyleDockHint =>
      'ஒவ்வொரு தாவலின் கீழும் பெயர்களுடன் கூடிய மிதக்கும் வளைவுப் பட்டை.';

  @override
  String get setupNavbarStyleSplitHint =>
      'தேடலுக்குத் தனிப் பொத்தான் இருக்கும்; உருட்டும்போது பட்டை சுருங்கும்.';

  @override
  String get setupNavbarStyleStripHint => 'கீழ் விளிம்பில் முழு அகலப் பட்டை.';

  @override
  String get setupPickALook => 'தோற்றத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get setupTourMoreHeader => 'அமைப்புகளில் இன்னும் பல உள்ளன';

  @override
  String get setupTourBulletRequests => 'Seerr கோரிக்கைகள்';

  @override
  String get setupTourBulletThemes => 'தனிப்பயன் தீம்கள்';

  @override
  String get setupTourBulletDownloads => 'ஆஃப்லைன் பதிவிறக்கங்கள்';

  @override
  String get setupTourBulletMore => 'இன்னும் பல';

  @override
  String setupStepOf(int current, int total) {
    return 'படி $current / $total';
  }

  @override
  String get setupCurrent => 'தற்போதையது';

  @override
  String get setupMoonbaseTitle =>
      'உங்கள் சேவையகத்தில் Moonbase-ஐச் சேர்க்கவும்';

  @override
  String get setupMoonbaseHint =>
      'Moonfin-இன் கூடுதல் அம்சங்களைத் திறக்கும் இலவசச் சேவையகப் பிளகின்';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase இலவசமானது; உங்கள் சேவையகத்தில் இயங்கும். இதன் மூலம் Moonfin-க்குக் கிடைப்பவை:';

  @override
  String get setupMoonbaseAskAdmin =>
      'சேவையக நிர்வாகி மட்டுமே இதை நிறுவ முடியும். இந்த இணைப்பை அவர்களுக்கு அனுப்பவும்.';

  @override
  String get setupMoonbaseManualSteps =>
      'உங்கள் சேவையகத்தில் நிறுவச் சில படிகள் உள்ளன. அவை அனைத்தும் இந்த இணைப்பில் உள்ளன.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase நிறுவப்படுகிறது...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase நிறுவப்பட்டது. சேவையகத்தை மறுதொடக்கம் செய்யும்போது இது செயலுக்கு வரும்; அப்போது தற்போது இயங்கிக்கொண்டிருக்கும் எதுவும் நின்றுவிடும்.';

  @override
  String get setupMoonbaseRestarting =>
      'சேவையகம் மறுதொடக்கம் செய்கிறது. அது மீண்டும் இயங்கியதும் Moonbase இயக்கப்படும்.';

  @override
  String get moonbaseFeatureSync =>
      'உங்கள் சாதனங்களில் ஒத்திசைக்கப்படும் அமைப்புகள்';

  @override
  String get moonbaseFeatureRatings =>
      'கூடுதல் மதிப்பீடுகள் மற்றும் TMDB விமர்சனங்கள்';

  @override
  String get moonbaseFeatureRows =>
      'உங்களுக்குப் பிடித்த பட்டியல்களிலிருந்து தனிப்பயன் வரிசைகள்';

  @override
  String get moonbaseFeatureGames =>
      'ஒத்திசைக்கப்பட்ட சேமிப்புகளுடன் ரெட்ரோ விளையாட்டுகள்';

  @override
  String get moonbaseFeatureCalendar => 'வரவிருக்கும் வெளியீடுகளின் நாட்காட்டி';

  @override
  String get moonbaseFeatureCollections =>
      'ஒவ்வொரு தொகுப்புக்கும் உங்கள் சொந்த வரிசை';

  @override
  String get moonbaseFeatureMessages => 'உங்கள் சேவையக நிர்வாகியின் செய்திகள்';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase-ஐ நிறுவ முடியவில்லை. $error';
  }

  @override
  String get setupTvHint =>
      'முன்னோட்டம் பார்க்க மேலும் கீழும் · தேர்வு செய்ய OK · தவிர்க்க இருமுறை பின்செல்';

  @override
  String get setupNavbarTopHint =>
      'திரையின் மேற்பகுதியில் தாவல்கள் காட்டப்படும்.';

  @override
  String get setupNavbarLeftHint =>
      'இடது பக்கத்தில் ஐகான்கள் கொண்ட மெல்லிய பட்டை.';

  @override
  String get setupNavbarBottomHint =>
      'உங்கள் கட்டைவிரலுக்கு எளிதாக எட்டும் வகையில் கீழ் விளிம்பில் தாவல்கள்.';

  @override
  String get setupMediaBarMoonfinHint =>
      'பிரம்மாண்டப் படத்தின் மீது தலைப்பு, விவரங்கள் மற்றும் சுருக்கம் அமைந்திருக்கும்.';

  @override
  String get setupMediaBarMakdHint =>
      'பெரிய தலைப்பு லோகோவை முதன்மையாகக் கொண்ட பிரம்மாண்டப் படம்.';

  @override
  String get setupMediaBarBookshelfHint =>
      'அலமாரியில் அடுக்கிய புத்தகங்களின் ஓரங்களைப் போலத் தலைப்புகள் தோன்றும்; முக்கியத் தலைப்பின் அட்டை நேராகத் தெரியும்.';

  @override
  String get setupMediaBarGalleryHint =>
      'முக்கியத் தலைப்பு விரிவாகவும், அடுத்த சில தலைப்புகள் அதன் அருகே வரிசையாகவும் தோன்றும்.';

  @override
  String get setupMediaBarBannerHint =>
      'உங்கள் வரிசைகளுக்கு மேலே உயரம் குறைந்த பேனர் தோன்றும்; இதனால் திரையில் மேலும் பல வரிசைகள் இடம்பிடிக்கும்.';

  @override
  String get setupMediaBarAyaHint =>
      'சட்டகமிட்ட பலகையில் முதலில் காட்சிப் படம், அதற்குக் கீழேயே உங்கள் வரிசைகள்.';

  @override
  String get setupMediaBarOffHint =>
      'சிறப்புப் பகுதி இருக்காது. முகப்பு நேரடியாக உங்கள் வரிசைகளுடன் திறக்கும்.';

  @override
  String get runSetupAgain => 'அமைவை மீண்டும் இயக்கவும்';

  @override
  String get serverMessages => 'செய்திகள்';

  @override
  String get serverMessagesEmpty =>
      'உங்கள் சேவையகத்திலிருந்து இன்னும் செய்திகள் எதுவும் இல்லை';

  @override
  String get serverMessagesMarkAllRead => 'அனைத்தையும் படித்ததாகக் குறிக்கவும்';

  @override
  String get serverMessagesShowButton => 'செய்திகள் பொத்தானைக் காட்டு';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'உங்கள் சேவையக நிர்வாகி அனுப்பும் செய்திகளுக்கான பொத்தானை மெனுவில் சேர்க்கும்';

  @override
  String get showBookDiscoverTab => 'புத்தக நூலகக் கண்டறிதலைக் காட்டவும்';

  @override
  String get showBookDiscoverTabDescription =>
      'உங்கள் புத்தக மற்றும் ஆடியோபுக் நூலகங்களில் Open Library, LibriVox தலைப்புகளை உலாவுங்கள்';

  @override
  String get bookFoldersAsSeries => 'புத்தகக் கோப்புறைகளைத் தொடர்களாகக் கருது';

  @override
  String get bookFoldersAsSeriesDescription =>
      'தனித்தனிப் புத்தகங்களின் மெட்டாடேட்டாவைச் சார்ந்திருக்காமல், புத்தகங்கள் உள்ள கோப்புறைகளைத் தொடர்களாகக் கருதவும்';

  @override
  String get autoDownloadNewEpisodes =>
      'புதிய அத்தியாயங்களைத் தானாகப் பதிவிறக்கு';

  @override
  String get autoDownloadStop => 'தானியங்கிப் பதிவிறக்கத்தை நிறுத்து';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ஒரு நேரத்தில் அதிகபட்சம் $count பார்க்கப்படாத புதிய அத்தியாயங்களைப் பதிவிறக்கும்',
      one: 'ஒரு நேரத்தில் அதிகபட்சம் 1 பார்க்கப்படாத புதிய அத்தியாயத்தைப் பதிவிறக்கும்',
      zero: 'ஒவ்வொரு புதிய அத்தியாயத்தையும் பதிவிறக்கும்',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'இயக்கத்தில் • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'மாற்றுக்குறியாக்கம் செய்யப்பட்ட தரங்கள் Moonfin திறந்திருக்கும்போது மட்டுமே பதிவிறக்கப்படும். அசல் தரம் பின்னணியிலும் பதிவிறக்கப்படும்.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'தடைப்பட்டால் மாற்றுக்குறியாக்கப் பதிவிறக்கங்களைத் தொடர முடியாது; அவை முதலிலிருந்து மீண்டும் தொடங்கும். அசல் தரத்தைத் தொடர முடியும்.';

  @override
  String get autoDownloadForegroundOnly =>
      'Moonfin திறந்திருக்கும்போது மட்டுமே பதிவிறக்கப்படும்';

  @override
  String get autoDownloadQualityTitle => 'தானியங்கிப் பதிவிறக்கத் தரம்';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title தொடருக்குத் தானியங்கிப் பதிவிறக்கம் இயக்கப்பட்டது';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title தொடருக்குத் தானியங்கிப் பதிவிறக்கம் நிறுத்தப்பட்டது';
  }

  @override
  String get smartDownloadsSection => 'ஸ்மார்ட் பதிவிறக்கங்கள்';

  @override
  String get smartDownloadsEnable => 'அடுத்த அத்தியாயங்களைப் பதிவிறக்கு';

  @override
  String get smartDownloadsEnableDescription =>
      'எந்தச் சாதனத்தில் ஓர் அத்தியாயத்தைப் பார்த்து முடித்தாலும், அடுத்தவற்றை Moonfin பதிவிறக்கும். இவ்வாறு பதிவிறக்கிய அத்தியாயங்கள் பார்க்கப்பட்டதும் நீக்கப்படும்.';

  @override
  String get smartDownloadsKeepReady =>
      'பதிவிறக்கி வைத்திருக்க வேண்டிய அத்தியாயங்கள்';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'அடுத்த $count அத்தியாயங்களைப் பதிவிறக்கி வைத்திருக்கும்',
      one: 'அடுத்த அத்தியாயத்தைப் பதிவிறக்கி வைத்திருக்கும்',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'ஏற்கெனவே பதிவிறக்கிய அத்தியாயங்கள் உங்கள் சாதனத்திலேயே இருக்கும். புதிய எண்ணிக்கை இனிமேல் பதிவிறக்கும் அத்தியாயங்களுக்குப் பொருந்தும்.';

  @override
  String get autoDownloadSection => 'தானியங்கிப் பதிவிறக்கங்கள்';

  @override
  String get autoDownloadEnable => 'தானியங்கிப் பதிவிறக்கங்களை இயக்கு';

  @override
  String get autoDownloadEnableSubtitle =>
      'நீங்கள் பின்தொடரும் தொடர்களின் புதிய அத்தியாயங்களைப் பதிவிறக்கும். ஏற்கெனவே உள்ள அத்தியாயங்களை நீங்களே பதிவிறக்கலாம்.';

  @override
  String get autoDownloadKeepUnwatched =>
      'பார்க்கப்படாத அத்தியாயங்களை வைத்திரு';

  @override
  String get autoDownloadKeepAll => 'அனைத்து';

  @override
  String get autoDownloadDelete => 'பதிவிறக்கிய அத்தியாயங்களை நீக்கு';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'நீங்கள் பின்தொடரும் தொடர்களுக்காகப் பதிவிறக்கிய அத்தியாயங்களைப் பார்த்த பிறகு எப்போது நீக்க வேண்டும்';

  @override
  String get removeWatchedDownloads => 'பார்த்த பதிவிறக்கங்களை நீக்கு';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'நீங்களே பதிவிறக்கிய அத்தியாயங்களையும் திரைப்படங்களையும் எப்போது நீக்க வேண்டும். இதை இயக்கிய பிறகு பார்க்கப்படுபவை மட்டுமே நீக்கப்படும்';

  @override
  String get removeWatchedAsk => 'என்னிடம் கேள்';

  @override
  String get deleteFinishedDownloadTitle => 'இந்தப் பதிவிறக்கத்தை நீக்கவா?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return '$title பார்த்து முடித்துவிட்டீர்கள். இடத்தைக் காலி செய்ய அதன் பதிவிறக்கத்தை நீக்கலாம், அல்லது வைத்திருந்து இனிக் கேட்பதை நிறுத்தலாம்.';
  }

  @override
  String get notNow => 'இப்போது வேண்டாம்';

  @override
  String get keepDownloaded => 'பதிவிறக்கியதை வைத்திரு';

  @override
  String get keepDownloadedSubtitle =>
      'பார்த்த பிறகு இதைத் தானாக ஒருபோதும் நீக்க வேண்டாம்';

  @override
  String get autoDownloadDeleteNever => 'ஒருபோதும் இல்லை';

  @override
  String get autoDownloadDeleteImmediately => 'பார்த்த உடனேயே';

  @override
  String get autoDownloadDeleteAfterDay => 'பார்த்த 1 நாள் கழித்து';

  @override
  String get autoDownloadDeleteAfterWeek => 'பார்த்த 1 வாரம் கழித்து';

  @override
  String get autoDownloadBackgroundRefresh => 'பின்னணியில் சரிபார்';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin மூடியிருக்கும்போது புதிய அத்தியாயங்களைச் சிஸ்டம் அவ்வப்போது சரிபார்க்க அனுமதி';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin-க்குப் பின்னணிச் செயலிப் புதுப்பிப்பு முடக்கப்பட்டுள்ளது. iOS அமைப்புகளில் இதை இயக்கவும்.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android அமைப்புகளில் Moonfin-இன் பின்னணிப் பயன்பாடு கட்டுப்படுத்தப்பட்டுள்ளது.';

  @override
  String get autoDownloadCheckNow => 'இப்போது சரிபார்';

  @override
  String get autoDownloadChecking => 'சரிபார்க்கப்படுகிறது...';

  @override
  String get autoDownloadNeverChecked => 'இன்னும் சரிபார்க்கப்படவில்லை';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued அத்தியாயங்கள் வரிசையில் உள்ளன',
      one: '1 அத்தியாயம் வரிசையில் உள்ளது',
      zero: 'புதியவை எதுவும் இல்லை',
    );
    return 'கடைசிச் சோதனை $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'கடைசிச் சரிபார்ப்பு ($when) தோல்வி: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'பின்தொடரும் தொடர்கள்';

  @override
  String get autoDownloadNoSubscriptions =>
      'ஒரு தொடரைத் திறந்து, அதன் பதிவிறக்க மெனுவில் \"புதிய அத்தியாயங்களைத் தானாகப் பதிவிறக்கு\" என்பதைத் தேர்ந்தெடுக்கவும்';

  @override
  String get autoDownloadRemove => 'பின்தொடர்வதை நிறுத்து';

  @override
  String get autoDownloadStorageFull => 'போதுமான சேமிப்பகம் இல்லை';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi-க்காகக் காத்திருக்கிறது';

  @override
  String get downloadNotificationRunning => 'பதிவிறக்குகிறது';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'பதிவிறக்குகிறது ($done/$total)';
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
      other: 'பதிவிறக்கங்கள் முடிந்தன',
      one: 'பதிவிறக்கம் முடிந்தது',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name ஆஃப்லைனுக்காகச் சேமிக்கப்பட்டது';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஆஃப்லைனுக்காக $count உருப்படிகள் சேமிக்கப்பட்டன',
      one: 'ஆஃப்லைனுக்காக 1 உருப்படி சேமிக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்கள்',
      one: '1 அத்தியாயம்',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'பதிவிறக்கம் தோல்வியடைந்தது';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'தொலைநிலைச் செய்தி';

  @override
  String get serverMessagesNotificationReceived => 'செய்தி பெறப்பட்டது';

  @override
  String get downloadStorageLimitReached =>
      'சேமிப்பக வரம்பை எட்டிவிட்டது. இடத்தைக் காலி செய்யவும் அல்லது வரம்பை அதிகரிக்கவும்.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'போதுமான சேமிப்பகம் இல்லை: $needed தேவை, $free காலியாக உள்ளது';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'புதிய அத்தியாயங்களுக்குப் போதுமான சேமிப்பகம் இல்லை';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அத்தியாயங்கள் இடத்திற்காகக் காத்திருக்கின்றன.',
      one: '$name பதிவிறக்க $size இடம் தேவை.',
    );
    return '$_temp0 இடத்தைக் காலியாக்கவும் அல்லது பதிவிறக்க வரம்பை உயர்த்தவும்.';
  }

  @override
  String get pageTransitions => 'பக்க மாற்றங்கள்';

  @override
  String get pageTransitionsSubtitle =>
      'பக்கங்களுக்கு இடையே மாறும்போது மங்கும் நேரத்தைச் சரிசெய்யும்';

  @override
  String get navigationSpeed => 'வழிசெலுத்தல் வேகம்';

  @override
  String get navigationSpeedSubtitle =>
      'உருப்படிகள் மற்றும் வரிசைகளுக்கு இடையே தேர்வுக் குறி எவ்வளவு வேகமாக நகரும் என்பதைச் சரிசெய்யும்';

  @override
  String get modernCardsTransitionSpeed => 'நவீன கார்டுகளின் மாற்ற வேகம்';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'கவனத்திலுள்ள நவீன அட்டைகள் விரியும்போது அனிமேஷன் வேகத்தைச் சரிசெய்கிறது';

  @override
  String get animationSpeedExtraSlow => 'மிக மெதுவானது';

  @override
  String get animationSpeedSlow => 'மெதுவானது';

  @override
  String get animationSpeedMedium => 'நடுத்தர';

  @override
  String get animationSpeedFast => 'வேகம்';

  @override
  String get animationSpeedOff => 'ஆஃப்';

  @override
  String get pageTransitionFadeNone => 'மங்கல் இல்லை';

  @override
  String get pageTransitionFadeShort => 'குறுகிய மங்கல்';

  @override
  String get pageTransitionFadeMedium => 'நடுத்தர மங்கல்';

  @override
  String get pageTransitionFadeLong => 'நீண்ட மங்கல்';

  @override
  String get siriRemoteSwipeSensitivity => 'டச்பேட் ஸ்வைப் உணர்திறன்';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote டச்பேடில் ஒவ்வொரு ஸ்வைப்பிற்கும் தேர்வுக் குறி எவ்வளவு தூரம் நகரும்';

  @override
  String get appleTvHomeScreen => 'Apple TV முகப்புத் திரை';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Apple TV முகப்புத் திரையில் Moonfin ஐகானைத் தேர்ந்தெடுக்கும்போது அதன் மேலே காட்டப்படுபவை. இந்த அமைப்பு இந்தச் சாதனத்தில் மட்டுமே இருக்கும்.';

  @override
  String get topShelfLatestMedia => 'சமீபத்திய உள்ளடக்கங்கள்';

  @override
  String get topShelfAppBanner => 'Moonfin பேனர்';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'வீடியோ Dynamic Island-இல் மறையாமல் வை';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'கிடைமட்டத் தோற்றத்தில் கேமரா பகுதி திரையின் ஒரு விளிம்பை மறைக்கும். படம் அதில் படாமல் இது தள்ளி வைக்கும்; அந்த அளவுக்கு அகலமான வீடியோக்களில் மட்டுமே இதன் மாற்றம் தெரியும்.';

  @override
  String get bottomNavbarStyle => 'கீழ்ப் பட்டைப் பாணி';

  @override
  String get bottomNavbarStyleDock => 'டாக்';

  @override
  String get bottomNavbarStyleSplit => 'ஸ்பிளிட்';

  @override
  String get bottomNavbarStyleStrip => 'ஸ்ட்ரிப்';

  @override
  String get bottomNavbarTabs => 'கீழ்ப் பட்டைத் தாவல்கள்';

  @override
  String get bottomNavbarTabsDescription =>
      'முகப்பு மற்றும் நீங்கள் ஆகியவற்றுக்கு இடையே அதிகபட்சம் 3 தாவல்களைப் பொருத்தலாம். மற்றவை அனைத்தும் கீழ்ப் பட்டை மையத்தில் இருக்கும்.';

  @override
  String get bottomNavbarTabsAutomatic => 'தானியங்கி';

  @override
  String get bottomNavbarTabsPinned => 'பொருத்தப்பட்டவை';

  @override
  String get bottomNavbarTabsAvailable => 'கிடைக்கும்';

  @override
  String get bottomNavbarTabsReset => 'தானியங்கிக்கு மீட்டமை';

  @override
  String get bottomNavbarTabsLimit =>
      'அதிகபட்சம் 3 தாவல்களை மட்டுமே பொருத்த முடியும். வேறொன்றைப் பொருத்த ஒன்றை நீக்கவும்.';

  @override
  String get bottomNavbarTabTurnedOff =>
      'பொத்தான்கள் பிரிவில் முடக்கப்பட்டுள்ளது';

  @override
  String get bottomNavbarSplitSearchNote =>
      'ஸ்பிளிட் பாணியில் தேடலுக்கு எப்போதும் தனிப் பொத்தான் இருக்கும்.';

  @override
  String get bottomNavbarButtonsNote =>
      'கீழ்ப் பட்டை மையத்தில் என்னென்ன காட்டப்படும், கீழ்ப் பட்டையில் எந்தெந்தத் தாவல்களைப் பொருத்தலாம் என்பதை இவை தீர்மானிக்கின்றன. ஏற்கெனவே பட்டையில் உள்ள தாவல்கள் இங்கே பட்டியலிடப்படாது.';

  @override
  String get navYou => 'நீங்கள்';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode தவிர் பொத்தான்';

  @override
  String get cinemaSkipPrerollsDescription =>
      'சினிமா பயன்முறை டிரெய்லர்கள், விளம்பரங்கள் மற்றும் பிற முன்காட்சிகளின்போது \'தவிர்\' பொத்தானைக் காட்டவும்.';

  @override
  String get detailsPage => 'விவரப் பக்கம்';

  @override
  String get storageAndDownloads => 'சேமிப்பகம் & பதிவிறக்கங்கள்';

  @override
  String get integrations => 'ஒருங்கிணைப்புகள்';

  @override
  String get settingsSync => 'அமைப்புகள் ஒத்திசைவு';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase பிளகின் ஒத்திசைவு மற்றும் தனிப்பயனாக்கச் சுயவிவரங்கள்';

  @override
  String get navigationBar => 'வழிசெலுத்தல் பட்டி';

  @override
  String get homeRows => 'வரிசைகள்';

  @override
  String get arrangeRows => 'வரிசைகளை ஒழுங்குபடுத்து';

  @override
  String get arrangeRowsSubtitle =>
      'வரிசைகளை இயக்கவும், முடக்கவும் மற்றும் இடது, வலது மூலம் நகர்த்தவும்';

  @override
  String get homeRowsSubtitle =>
      'வரிசைகளை இயக்கவும் அல்லது முடக்கவும்; அவற்றின் வரிசைமுறையை மாற்றவும்';

  @override
  String get rowOptions => 'வரிசை விருப்பங்கள்';

  @override
  String get rowOptionsSubtitle =>
      'ஒவ்வொரு வரிசைக்குமான வரிசைப்படுத்தல் மற்றும் உள்ளடக்கம்';

  @override
  String get imageTypePerRow => 'வரிசைக்கான பட வகை';

  @override
  String get externalSources => 'வெளிப்புற மூலங்கள்';

  @override
  String get qualityAndDecoding => 'தரம் & டிகோடிங்';

  @override
  String get qualityAndDecodingSubtitle =>
      'பிட்ரேட், தெளிவுத்திறன், டிகோடிங், HDR மற்றும் Dolby Vision';

  @override
  String get skippingAndAutoplay => 'தவிர்த்தல் & தானியங்கி இயக்கம்';

  @override
  String get advancedPlayback => 'மேம்பட்ட இயக்கம்';

  @override
  String get advancedPlaybackSubtitle =>
      'பிளேயர் வழிப்படுத்தல், வெளிப் பிளேயர்கள் மற்றும் mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'வெளிப் பிளேயரில் திற';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'மாற்றுக்குறியாக்க ஸ்ட்ரீம்: உயர் தரம் (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'மாற்றுக்குறியாக்க ஸ்ட்ரீம்: நடுத்தரத் தரம் (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'மாற்றுக்குறியாக்க ஸ்ட்ரீம்: குறைந்த தரம் (480p)';

  @override
  String get settingsAccountSubtitle =>
      'உள்நுழைவு, PIN குறியீடு, சிறுவர் பயன்முறை, பெற்றோர் கட்டுப்பாடுகள் மற்றும் அமைப்பு ஒத்திசைவு';

  @override
  String get settingsGeneralSubtitle =>
      'மொழி, கடிகாரம், உள்ளீடு மற்றும் செயல்திறன்';

  @override
  String get settingsAppearanceSubtitle =>
      'வழிசெலுத்தல், முகப்புத் திரை, நூலகங்கள், விவரப் பக்கம் மற்றும் தீம்கள்';

  @override
  String get settingsHomeScreenSubtitle =>
      'வரிசைகள், மீடியா பட்டி, தோற்றம் மற்றும் வெளிப்புற மூலங்கள்';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'நூலகத் தெரிவுநிலை, வரிசை மற்றும் நூலகப் பக்கங்கள்';

  @override
  String get settingsDetailsPageSubtitle =>
      'தளவமைப்பு, பொத்தான்கள், பிரிவுகள், மதிப்பீடுகள் மற்றும் தீம் இசை';

  @override
  String get settingsPlaybackSubtitle =>
      'பிளேயர், தரம், ஒலி, வசனங்கள், தவிர்த்தல் மற்றும் ஒன்றாகப் பார்த்தல்';

  @override
  String get settingsStorageSubtitle =>
      'பதிவிறக்கங்கள், சேமிப்பக இடம் மற்றும் படக் கேச்';

  @override
  String get settingsServicesSubtitle => 'Seerr மற்றும் சாதனைப் பதக்கங்கள்';

  @override
  String get settingsSignInSection => 'உள்நுழைவு';

  @override
  String get settingsFamilySection => 'குடும்பம்';

  @override
  String get settingsServersSection => 'சேவையகங்கள்';

  @override
  String get settingsLanguageSection => 'மொழி';

  @override
  String get settingsInputSection => 'உள்ளீடு';

  @override
  String get settingsMotionSection => 'அசைவு';

  @override
  String get settingsContentsSection => 'உள்ளடக்கங்கள்';

  @override
  String get settingsLooksSection => 'தோற்றம்';

  @override
  String get settingsAudioAndSubtitlesSection => 'ஒலி & வசனங்கள்';

  @override
  String get settingsSkippingAndQueueSection => 'தவிர்த்தல் & வரிசை';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay இயக்கப்பட்டது';

  @override
  String get settingsAdvancedSection => 'மேம்பட்டது';

  @override
  String get settingsDecodingAndRenderingSection => 'டிகோடிங் & ரெண்டரிங்';

  @override
  String get settingsAudioStreamSection => 'ஒலித்தடம்';

  @override
  String get settingsAudioOutputSection => 'ஒலி வெளியீடு';

  @override
  String get settingsPassthroughSettingsSection => 'பாஸ்த்ரூ அமைப்புகள்';

  @override
  String get settingsSeerrHomePageRowsSection =>
      'Seerr முகப்புப் பக்க வரிசைகள்';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'சேமித்த தனிப்பயன் முகப்பு வரிசைகள்';

  @override
  String get settingsRewatchSection => 'மீண்டும் பார்க்க';

  @override
  String get favoritesSwitchViewSection => 'காட்சி மாற்றம்';

  @override
  String get playerSettingsSubtitle =>
      'கட்டுப்பாடுகள், நேரம் நகர்த்தல், இயக்கிப் பொத்தான்கள் மற்றும் முன்னோட்ட இயக்கம்';

  @override
  String get siloPasswordChangeTitle =>
      'புதிய கடவுச்சொல்லைத் தேர்ந்தெடுக்கவும்';

  @override
  String get siloPasswordChangeMessage =>
      'இந்தக் கணக்கில் தற்காலிக கடவுச்சொல் உள்ளது. உள்நுழைவை முடிக்க புதிய கடவுச்சொல்லைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get siloPasswordChangeNew => 'புதிய கடவுச்சொல்';

  @override
  String get siloPasswordChangeConfirm =>
      'புதிய கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get siloPasswordChangeSubmit => 'கடவுச்சொல்லை மாற்றவும்';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'குறைந்தது $count எழுத்துகளைப் பயன்படுத்தவும்',
      one: 'குறைந்தது 1 எழுத்தைப் பயன்படுத்தவும்',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong =>
      'இந்தக் கடவுச்சொல் மிகவும் நீளமாக உள்ளது';

  @override
  String get siloPasswordChangeMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'தற்காலிகக் கடவுச்சொல்லிலிருந்து மாறுபட்ட கடவுச்சொல்லைத் தேர்ந்தெடுக்கவும்';

  @override
  String get siloPasswordChangeFailed =>
      'கடவுச்சொல்லை மாற்ற முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get siloPasswordChangeUnavailable =>
      'இந்தக் கணக்கில் தற்காலிக கடவுச்சொல் உள்ளது, மேலும் இந்தச் சேவையகம் அதை இங்கே மாற்ற அனுமதிக்கவில்லை. Silo வலைச் செயலியில் இதை மாற்றிய பின் மீண்டும் உள்நுழையவும்.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'உங்கள் கடவுச்சொல் மாற்றப்பட்டது. புதிய கடவுச்சொல்லுடன் உள்நுழையவும்.';

  @override
  String get siloServerRowSubtitle => 'உங்கள் சேவையகத்திலிருந்து';

  @override
  String get playlistSortReleaseDate => 'வெளியீட்டு தேதி';

  @override
  String get playlistSortCriticRating => 'விமர்சகர் மதிப்பீடு';

  @override
  String get playlistSortRuntime => 'இயக்க நேரம்';

  @override
  String get playlistSortLastPlayed => 'கடைசியாக விளையாடியது';

  @override
  String get playlistSortPlayCount => 'இயக்கிய எண்ணிக்கை';

  @override
  String get playlistSortRandom => 'சீரற்றது';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count செயலில்',
      one: '1 செயலில்',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'செயலில் உள்ள வடிகட்டிகளுடன் எந்தத் தடங்களும் பொருந்தவில்லை';

  @override
  String get librarySortPlaylistOrder => 'பிளேலிஸ்ட் வரிசை';

  @override
  String get librarySortDateAdded => 'சேர்க்கப்பட்ட தேதி';

  @override
  String get librarySortDateEpisodeAdded => 'அத்தியாயம் சேர்க்கப்பட்ட தேதி';

  @override
  String get librarySortParentalRating => 'வயது மதிப்பீடு';

  @override
  String get librarySortMyRating => 'எனது மதிப்பீடு';

  @override
  String get librarySortAlbumArtist => 'ஆல்பம் கலைஞர்';

  @override
  String get librarySortAlbum => 'ஆல்பம்';

  @override
  String get librarySortArtist => 'கலைஞர்';

  @override
  String get librarySortTrackNumber => 'பாடல் எண்';

  @override
  String get librarySortGenre => 'வகை';

  @override
  String get librarySortFoldersFirst => 'கோப்புறைகள் முதலில்';

  @override
  String get librarySortLength => 'கால அளவு';

  @override
  String get homeScreenBackdrop => 'முகப்புத் திரைப் பின்னணிப் படம்';

  @override
  String get homeScreenBackdropFullScreen => 'முழுத் திரை';

  @override
  String get homeScreenBackdropCorner => 'மூலை';

  @override
  String get homeScreenBackdropTop => 'மேற்பகுதி';

  @override
  String get detailsScreenBackdrop => 'விவரத் திரையின் பின்னணிப் படம்';

  @override
  String get shuffleBackdrops => 'பின்னணிப் படங்களைக் கலைத்துக் காட்டு';

  @override
  String get shuffleBackdropsDescription =>
      'பின்னணிப் படங்களைச் சேவையக வரிசையிலோ சீரற்ற வரிசையிலோ காட்டும்';

  @override
  String get backdropDuration => 'பின்னணிப் படக் கால அளவு';

  @override
  String get detailsBackdropSize => 'பின்னணிப் பட அளவு';

  @override
  String get detailsBackdropFullScreen => 'முழுத் திரை';

  @override
  String get detailsBackdropFit => 'பொருத்தம்';

  @override
  String get libraryBackdrops => 'நூலகப் பின்னணிப் படங்கள்';

  @override
  String get playbackInfoChannel => 'சேனல்';

  @override
  String get playbackInfoProgram => 'நிகழ்ச்சி';

  @override
  String get playbackInfoWhy => 'காரணம்';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'சேவையக இணக்கத்தன்மைச் சரிபார்ப்பு';

  @override
  String get playbackInfoBitrateUnavailable => 'பிட்ரேட் கிடைக்கவில்லை';

  @override
  String get playbackInfoQualityLimit => 'தர வரம்பு';

  @override
  String get playbackInfoFrameRate => 'ஃப்ரேம் விகிதம்';

  @override
  String get playbackInfoDelivery => 'வழங்கும் முறை';

  @override
  String get playbackInfoFile => 'கோப்பு';

  @override
  String get playbackInfoTechnical => 'தொழில்நுட்ப விவரங்கள்';

  @override
  String get playbackInfoDevice => 'சாதனம்';

  @override
  String get playbackInfoAudioRoute => 'ஒலி வெளியீட்டு வழி';

  @override
  String get playbackInfoSurround51 => '5.1 சரவுண்ட்';

  @override
  String get playbackInfoSurround71 => '7.1 சரவுண்ட்';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count சேனல்கள்';
  }

  @override
  String get playbackInfoBurnedIn => 'சேவையகத்தால் காணொளியில் பதிக்கப்பட்டது';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (அசல் $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source-இலிருந்து மாற்றப்பட்டது)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source-இலிருந்து மாற்றப்பட்டது)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'அசல் கோப்பு மாற்றமின்றி இயக்கப்படுகிறது.';

  @override
  String get playbackInfoNoteDirectStream =>
      'கோப்பை மாற்றாமல் சேவையகம் மீண்டும் தொகுக்கிறது.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'சேவையகம் சேனலை மாற்றாமல் நேரடியாக அனுப்புகிறது.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ஸ்ட்ரீம் தலைப்பு';

  @override
  String get playbackInfoRateSourceMeasured => 'அளவிடப்பட்டது';

  @override
  String get playbackInfoRateSourceServer => 'சேவையகம்';

  @override
  String get playbackInfoServerFrameRate => 'சேவையக பிரேம் வீதம்';

  @override
  String get playbackInfoScan => 'ஸ்கேன்';

  @override
  String get playbackInfoProgressive => 'புரோகிரசிவ்';

  @override
  String get playbackInfoInterlaced => 'இன்டர்லேஸ்டு';

  @override
  String get playbackInfoRepeatedFields => 'டெலிசின் (மீண்டும் வரும் புலங்கள்)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI வெளியீடு';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'வீதத் திருத்தங்கள்';

  @override
  String get playbackInfoAudioOutput => 'வெளியீடு';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'பாஸ்த்ரூ ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'குறிநீக்கம் செய்யப்பட்டது ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'இந்தச் சாதனத்தில் இயங்குவதற்காகச் சேவையகம் வீடியோவை மாற்றுகிறது.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'இந்தச் சாதனத்தில் இயங்குவதற்காகச் சேவையகம் ஒலியை மாற்றுகிறது.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'இந்தச் சாதனத்தில் இயங்குவதற்காகச் சேவையகம் வீடியோவையும் ஒலியையும் மாற்றுகிறது.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'இந்தச் சாதனத்தில் இயங்குவதற்காகச் சேவையகம் இந்தக் கோப்பை மாற்றுகிறது.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'ஸ்ட்ரீமிங் வரம்பிற்குள் வைத்திருக்க, சேவையகம் வீடியோவை மாற்றுகிறது.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'ஸ்ட்ரீமிங் வரம்பிற்குள் வைத்திருக்க, சேவையகம் ஒலியை மாற்றுகிறது.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'ஸ்ட்ரீமிங் வரம்பிற்குள் வைத்திருக்க, சேவையகம் வீடியோவையும் ஒலியையும் மாற்றுகிறது.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'ஸ்ட்ரீமிங் வரம்பிற்குள் வைத்திருக்க, சேவையகம் இந்தக் கோப்பை மாற்றுகிறது.';

  @override
  String get playbackInfoNoteOffline => 'பதிவிறக்கிய நகல் இயக்கப்படுகிறது.';

  @override
  String get playbackInfoWhyForced =>
      'அமைப்புகளில் மாற்றுக்குறியாக்கம் கட்டாயமாக்கப்பட்டுள்ளது';

  @override
  String get playbackInfoWhyBitrate =>
      'பிட்ரேட் ஸ்ட்ரீமிங் வரம்பை விட அதிகமாக உள்ளது';

  @override
  String get playbackInfoWhyContainer =>
      'இந்தச் சாதனத்தில் இந்தக் கோப்பு வகையை இயக்க முடியாது';

  @override
  String get playbackInfoWhyVideo =>
      'இந்தச் சாதனத்தில் இந்த வீடியோ வடிவத்தை இயக்க முடியாது';

  @override
  String get playbackInfoWhyHdr =>
      'இந்தச் சாதனத்தில் இந்த HDR வடிவத்தைக் காட்ட முடியாது';

  @override
  String get playbackInfoWhyAudio =>
      'இந்தச் சாதனத்தில் இந்த ஒலி வடிவத்தை இயக்க முடியாது';

  @override
  String get playbackInfoWhySubtitles =>
      'வசனங்கள் வீடியோவில் நேரடியாகப் பதிக்கப்படுகின்றன';

  @override
  String get playbackInfoWhyOther => 'கோப்பை நேரடியாக இயக்க முடியவில்லை';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate என்பது $limit ஸ்ட்ரீமிங் வரம்பை விட அதிகமாக உள்ளது';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'இந்தச் சாதனத்தில் $container கோப்புகளைத் திறக்க முடியாது';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'இந்தச் சாதனத்தில் $codec வீடியோவை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'இந்த ஸ்ட்ரீமின் $codec புரொஃபைலைச் சேவையகத்தால் சரிபார்க்க முடியவில்லை.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'இந்தச் சாதனத்தில் $codec $profile வீடியோவை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'இந்தச் சாதனத்தில் $codec நிலை $level வீடியோவை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'இந்தச் சாதனத்தில் $bits-பிட் வீடியோவை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'இந்தச் சாதனத்தில் $resolution வீடியோவை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'இந்தச் சாதனத்தில் $fps fps வீடியோவை இயக்க முடியாது';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'இந்தச் சாதனத்தில் இன்டர்லேஸ்டு வீடியோவை இயக்க முடியாது';

  @override
  String get playbackInfoWhyAnamorphic =>
      'இந்தச் சாதனத்தில் அனமார்பிக் வீடியோவை இயக்க முடியாது';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'இந்தச் சாதனத்தில் $range வடிவத்தைக் காட்ட முடியாது';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'இந்தச் சாதனத்தில் $format ஒலியை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'இந்தச் சாதனத்தில் $fullFormat வடிவத்தை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'இந்தச் சாதனத்தில் $channels ஒலியை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'இந்தச் சாதனத்தில் $rate kHz ஒலியை இயக்க முடியாது';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'இந்தச் சாதனத்தில் $bits-பிட் ஒலியை இயக்க முடியாது';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'ஒலித்தடம் தனிக் கோப்பில் உள்ளது';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'இந்தச் சாதனத்தில் முதல் ஒலித்தடத்தை மட்டுமே இயக்க முடியும்';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format வசனங்கள் வீடியோவில் பதியப்படுகின்றன';
  }

  @override
  String get playbackInfoDroppedFrames => 'விடுபட்ட ஃப்ரேம்கள்';

  @override
  String get playFromServer => 'சேவையகத்திலிருந்து இயக்கு';

  @override
  String get settingsApplePlayerUi => 'வீடியோ இயக்கி';

  @override
  String get settingsApplePlayerUiStandard => 'நிலையானது';

  @override
  String get settingsApplePlayerUiNative => 'நேட்டிவ் Apple பாணி';

  @override
  String get playerTransportPosition => 'இயக்கப் பொத்தான்கள்';

  @override
  String get playerTransportPositionDescription =>
      'இயக்கு, தவிர் மற்றும் நகர்த்துப் பொத்தான்களை வீடியோவின் நடுவிலோ கீழ்ப்பட்டியிலோ காட்டவும்';

  @override
  String get playerTransportOnScreen => 'திரையில்';

  @override
  String get playerTransportDocked => 'கீழே பொருத்தப்பட்டது';

  @override
  String get incompleteRecording => 'முழுமையடையாதது';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expected-இல் $recorded நிமிடம்';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'முழு ஒளிபரப்பு திட்டமிடப்பட்டுள்ளது — $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'முழு நகல் பதிவு செய்யப்பட்டது — $dateTime';
  }

  @override
  String get noCompleteShowingFound =>
      'முழுமையான ஒளிபரப்பு எதுவும் கிடைக்கவில்லை';

  @override
  String get keepAsComplete => 'முழுமையானதாக வைத்திருக்கவும்';

  @override
  String get keptAsComplete => 'முடிந்ததாகக் குறிக்கப்பட்டது';

  @override
  String get unableToKeepAsComplete => 'முடிந்ததாகக் குறிக்க முடியவில்லை';

  @override
  String recordPromptTitle(String name) {
    return '$name-ஐப் பதிவு செய்';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'இந்த நிகழ்ச்சி $minutes நிமிடங்களுக்கு முன்பு தொடங்கியது, எனவே பதிவில் தொடக்கம் விடுபடும்.',
      one: 'இந்த நிகழ்ச்சி 1 நிமிடத்திற்கு முன்பு தொடங்கியது, எனவே பதிவில் தொடக்கம் விடுபடும்.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'முழுமையான பதிவைப் பெற வரவிருக்கும் ஒளிபரப்பையும் பதிவு செய்யவா?';

  @override
  String get recordPromptSearchLater =>
      'முழுமையான பதிவைப் பெற, எதிர்கால ஒளிபரப்பு கண்டறியப்பட்டதும் அதையும் தானாகப் பதிவு செய்யலாமா?';

  @override
  String get recordPromptNow => 'இப்போது';

  @override
  String get recordPromptLater => 'வரவிருக்கும் ஒளிபரப்பு';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes நிமிடங்கள் ஏற்கனவே ஒளிபரப்பாயின',
      one: '1 நிமிடம் ஏற்கனவே ஒளிபரப்பானது',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'தலைப்பு மற்றும் விளக்கத்தின் அடிப்படையில் மட்டுமே பொருத்தப்பட்டது. இது அதே நிகழ்ச்சியா என்பதைச் சரிபார்க்கவும்.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'விவரங்கள் வேறுபடுகின்றன, எனவே இது வேறொரு நிகழ்ச்சியாக இருக்கலாம்.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'அதே அத்தியாயம் (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled =>
      'ஏற்கெனவே பதிவு செய்ய அமைக்கப்பட்டுள்ளது';

  @override
  String get recordPromptTomorrow => 'நாளை';

  @override
  String get recordNowOnly => 'இப்போது மட்டும் பதிவு செய்';

  @override
  String recordNowAnd(String when) {
    return 'இப்போது மற்றும் $when பதிவு செய்';
  }

  @override
  String get recordNowAndLater => 'இப்போதும் வருங்கால ஒளிபரப்பையும் பதிவு செய்';

  @override
  String recordOnlyLater(String when) {
    return '$when மட்டும் பதிவு செய்';
  }

  @override
  String get recordLaterShowingOnly => 'வருங்கால ஒளிபரப்பை மட்டும் பதிவு செய்';

  @override
  String get laterShowingOnlyRequested =>
      'வரவிருக்கும் ஒளிபரப்பு பதிவு செய்யப்படும்.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'வருங்கால ஒளிபரப்பைக் கோர முடியவில்லை, எனவே எதுவும் பதிவு செய்யப்படாது.';

  @override
  String get laterShowingRequested =>
      'பதிவு தொடங்கியது. வருங்கால ஒளிபரப்பும் பதிவு செய்யப்படும்.';

  @override
  String get unableToRequestLaterShowing =>
      'பதிவு தொடங்கியது, ஆனால் வருங்கால ஒளிபரப்பிற்குக் கோரிக்கை அனுப்ப முடியவில்லை.';

  @override
  String get siloCodeSignIn => 'குறியீடு மூலம் உள்நுழையவும்';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'உங்கள் தொலைபேசியில் QR குறியீட்டை ஸ்கேன் செய்யவும் அல்லது உள்நுழைந்துள்ள ஏதேனும் சாதனத்தில் $address என்பதற்குச் சென்று இந்தக் குறியீட்டை உள்ளிடவும்:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'நீங்கள் உள்நுழைந்துள்ள சாதனத்தில் Silo-இல் இந்தக் குறியீட்டை உள்ளிடவும்:';

  @override
  String get siloCodeSignInOpened =>
      'குறியீடு கண்டறியப்பட்டது. உங்கள் மற்ற சாதனத்தில் உள்நுழைவுக்கு ஒப்புதல் அளிக்கவும்.';

  @override
  String get siloCodeSignInDenied => 'இந்த உள்நுழைவு நிராகரிக்கப்பட்டது.';

  @override
  String get siloCodeSignInNewCode => 'புதிய குறியீட்டைப் பெறவும்';

  @override
  String get siloCodeSignInOff =>
      'இந்தச் சேவையகத்தில் குறியீடு மூலம் உள்நுழையும் வசதி முடக்கப்பட்டுள்ளது.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'இந்தக் கணக்கில் தற்காலிக கடவுச்சொல் உள்ளது. அதை மாற்ற ஒருமுறை கடவுச்சொல்லுடன் உள்நுழையவும்.';

  @override
  String get siloApproveSignIn => 'உள்நுழைவுக்கு ஒப்புதல் அளிக்கவும்';

  @override
  String get siloApproveSignInHint => 'மற்ற சாதனத்தில் காட்டப்படும் குறியீடு';

  @override
  String get siloApproveSignInApprove => 'ஒப்புதல்';

  @override
  String get siloApproveSignInDone =>
      'ஒப்புதல் அளிக்கப்பட்டது. மற்ற சாதனம் உள்நுழைகிறது.';

  @override
  String get siloApproveSignInNoRequest =>
      'அந்தக் குறியீட்டில் எந்த உள்நுழைவும் காத்திருக்கவில்லை. அதைச் சரிபார்க்கவும் அல்லது மற்ற சாதனத்தில் புதிய குறியீட்டைப் பெறவும்.';

  @override
  String get siloNativeOfferTitle => 'Silo-உடன் நேரடியாக இணைக்கவா?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'இந்த முகவரி $serverName சேவையகத்தின் Jellyfin-இணக்கமான சேவையாகும். Silo-இன் சொந்த அம்சங்களுடன் Moonfin நேரடியாக $address முகவரியில் Silo-உடன் இணைய முடியும்.';
  }

  @override
  String get siloNativeOfferUse => 'Silo-வைப் பயன்படுத்தவும்';

  @override
  String get siloNativeOfferKeep => 'Jellyfin-இலேயே தொடரவும்';

  @override
  String get siloAppUpdateRequired =>
      'இந்த Silo சேவையகத்திற்கு Moonfin-இன் புதிய பதிப்பு தேவை. இதைப் பயன்படுத்த Moonfin-ஐப் புதுப்பிக்கவும்.';

  @override
  String get siloServerUpdateRequired =>
      'இந்த Silo சேவையகம் இந்த Moonfin பதிப்பிற்கு மிகவும் பழையது. இதைப் பயன்படுத்த Silo-வைப் புதுப்பிக்கவும்.';

  @override
  String get siloTooManyAttempts =>
      'அதிக முயற்சிகள். பிறகு மீண்டும் முயற்சிக்கவும்.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'அதிகப்படியான முயற்சிகள். $wait-இல் மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String get siloServerBusy =>
      'சேவையகம் பிஸியாக உள்ளது அல்லது இன்னும் தொடங்குகிறது. பிறகு மீண்டும் முயற்சிக்கவும்.';

  @override
  String siloServerBusyWait(String wait) {
    return 'சேவையகம் பிஸியாக உள்ளது அல்லது இன்னும் தொடங்குகிறது. $wait கழித்து மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வினாடிகள்',
      one: '1 வினாடி',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிமிடங்கள்',
      one: '1 நிமிடம்',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'இந்த Silo சேவையகத்தில் இயக்க வசதி கிடைக்கவில்லை.';

  @override
  String get siloPlaybackUpdateRequired =>
      'இதை இயக்க இந்த Silo சேவையகத்திற்கு Moonfin-இன் புதிய பதிப்பு தேவை.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo சேவையகத்தில் இயக்கம் நிறுத்தப்பட்டது.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo சேவையகத்தில் இயக்கம் நிறுத்தப்பட்டது.';

  @override
  String siloPinTitle(String name) {
    return '$name சுயவிவரத்திற்கான PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'பூட்டைத் திற';

  @override
  String get siloPinRemember => 'இந்தச் சாதனத்தில் PIN-ஐ நினைவில் வைக்கவும்';

  @override
  String get siloPinWrong => 'அந்த PIN தவறானது.';

  @override
  String get siloPinLocked =>
      'அதிக தவறான PIN உள்ளீடுகள். பிறகு மீண்டும் முயற்சிக்கவும்.';

  @override
  String siloPinLockedWait(String wait) {
    return 'அதிக தவறான PIN உள்ளீடுகள். $wait கழித்து மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String get siloPinFailed =>
      'PIN-ஐச் சரிபார்க்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count டிரெய்லர்கள்',
      one: '1 டிரெய்லர்',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'டிரெய்லர் $number';
  }

  @override
  String get subtitled => 'வசனங்களுடன்';

  @override
  String get rommAccount => 'RomM கணக்கு';

  @override
  String get rommAccountIntro =>
      'உங்கள் சொந்த RomM நூலகத்திலிருந்து விளையாடவும், விளையாட்டு சேமிப்புகளை RomM-இல் பாதுகாக்கவும் உங்கள் கணக்கை இணைக்கவும்.';

  @override
  String get rommLinkAccount => 'RomM கணக்கை இணைக்கவும்';

  @override
  String get rommLinkInstructions =>
      'உங்கள் கணக்கை இணைக்க RomM-இல் உள்நுழைந்து இந்தக் குறியீட்டை உள்ளிடவும்.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'உங்கள் தொலைபேசியில் QR குறியீட்டை ஸ்கேன் செய்யவும் அல்லது $url என்பதற்குச் செல்லவும்';
  }

  @override
  String get rommOpen => 'RomM-ஐத் திறக்கவும்';

  @override
  String get rommWaitingForApproval =>
      'RomM-இல் குறியீட்டிற்கு நீங்கள் ஒப்புதல் அளிக்கக் காத்திருக்கிறது...';

  @override
  String rommLinkedAs(String username) {
    return '$username ஆக இணைக்கப்பட்டுள்ளது';
  }

  @override
  String get rommLinked => 'உங்கள் RomM கணக்கு இணைக்கப்பட்டுள்ளது.';

  @override
  String get rommUnlinkNote =>
      'இணைப்பை நீக்கினால் Moonfin உங்கள் RomM விசையைப் பயன்படுத்துவதை நிறுத்தும். RomM-இன் API டோக்கன்களிலிருந்து நீங்கள் அதை நீக்கும் வரை அந்த விசை அங்கேயே இருக்கும்.';

  @override
  String get rommUnlink => 'இணைப்பை நீக்கு';

  @override
  String get rommLinkExpired =>
      'ஒப்புதல் அளிக்கப்படுவதற்கு முன்பே குறியீடு காலாவதியாகிவிட்டது. புதிய குறியீட்டைப் பெற மீண்டும் இணைக்கவும்.';

  @override
  String get rommLinkDenied => 'RomM-இல் இணைப்பு நிராகரிக்கப்பட்டது.';

  @override
  String get rommUnreachable =>
      'Moonfin-ஆல் RomM-ஐத் தொடர்புகொள்ள முடியவில்லை. சிறிது நேரத்தில் மீண்டும் முயற்சிக்கவும்.';

  @override
  String get rommNotAvailable => 'இந்தச் சேவையகத்தில் RomM நூலகம் இல்லை.';

  @override
  String get rommAccountLoadFailed => 'உங்கள் RomM கணக்கை ஏற்ற முடியவில்லை.';

  @override
  String get reviews => 'விமர்சனங்கள்';

  @override
  String get detailSectionReviews => 'விமர்சனங்கள்';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count விமர்சனங்கள்',
      one: '1 விமர்சனம்',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB-இல் படிக்கவும்';

  @override
  String get addServerButtonSubtitle =>
      'முகவரி மூலமாகவோ, Plex அல்லது Emby Connect கணக்கு மூலமாகவோ';

  @override
  String get addServerChooseHow =>
      'எவ்வாறு இணைக்க விரும்புகிறீர்கள் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get addServerAddressChoice =>
      'உங்கள் நெட்வொர்க் அல்லது இணையத்தில் உள்ள Jellyfin, Emby அல்லது Silo';

  @override
  String get addServerPlexChoice =>
      'சேவையகங்களைக் கண்டறிய உங்கள் Plex கணக்கைப் பயன்படுத்தவும்';

  @override
  String get addServerAddressHelp =>
      'உலாவியில் திறக்கும் அதே முகவரி, போர்ட் உட்பட.';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby மற்றும் Silo ஆகியவற்றுடன் செயல்படும். Plex முகவரி Plex உள்நுழைவைத் திறக்கும்.';

  @override
  String addServerChecking(String address) {
    return '$address சரிபார்க்கப்படுகிறது';
  }

  @override
  String get addServerUnreachableDetail =>
      'முகவரி மற்றும் போர்ட்டைச் சரிபார்த்து, சேவையகம் இயங்குகிறதா என உறுதிசெய்யவும்.';

  @override
  String get addServerFound => 'சேவையகம் கண்டறியப்பட்டது';

  @override
  String get addServerFoundNote =>
      'யார் உள்நுழைகிறார்கள் என்பதைத் தேர்ந்தெடுக்கத் தொடரவும்.';

  @override
  String get addServerUseDifferentAddress => 'வேறு முகவரியைப் பயன்படுத்து';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கலைஞர்கள்',
      one: '1 கலைஞர்',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பாடல்கள்',
      one: '1 பாடல்',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பிளேலிஸ்ட்கள்',
      one: '1 பிளேலிஸ்ட்',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முறை இயக்கப்பட்டது',
      one: '1 முறை இயக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'அனைத்துக் கலைஞர்கள்';

  @override
  String get libraryZToA => 'Z முதல் A வரை';

  @override
  String get musicSortYear => 'ஆண்டு';

  @override
  String get musicFilter => 'வடிகட்டி';

  @override
  String get musicGenreFilterTitle => 'வகையின்படி வடிகட்டவும்';

  @override
  String get openAlbum => 'ஆல்பத்தைத் திற';

  @override
  String get openPlaylist => 'பிளேலிஸ்ட்டைத் திற';

  @override
  String get allSongsAToZ => 'அனைத்துப் பாடல்கள் A முதல் Z வரை';

  @override
  String get musicMix => 'மிக்ஸ்';

  @override
  String get musicMixEverything => 'அனைத்தும்';

  @override
  String get musicMixEverythingSubtitle => 'சீரற்ற முறையில் 300 பாடல்கள்';

  @override
  String get mostPlayed => 'அதிகம் இயக்கப்பட்டவை';

  @override
  String get musicMixMostPlayedSubtitle => 'உங்கள் சிறந்த 100';

  @override
  String get musicMixFreshArrivals => 'புதிய வரவுகள்';

  @override
  String get musicMixFreshArrivalsSubtitle => 'சமீபத்திய 100 பாடல்கள்';

  @override
  String get musicMixRediscover => 'மீண்டும் கண்டறி';

  @override
  String get musicMixRediscoverSubtitle =>
      'சமீபத்தில் நீங்கள் இயக்காத பிடித்தவை';

  @override
  String get musicSortMostAlbums => 'அதிக ஆல்பங்கள்';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'புத்தகம் $index / $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பிடித்தவை',
      one: '1 பிடித்தது',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z முதல் A வரை';

  @override
  String get bookSortMostTitles => 'அதிகப் புத்தகங்கள்';

  @override
  String get bookSurpriseMe => 'ஆச்சரியப்படுத்து';

  @override
  String get bookShuffleAudiobooks => 'ஒலிப்புத்தகங்களைக் கலைத்து இயக்கு';

  @override
  String get bookStartReading => 'படிக்கத் தொடங்கு';

  @override
  String get bookOtherBooks => 'பிற புத்தகங்கள்';

  @override
  String get bookDiscoverSearchBooks => 'Open Library-இல் தேடவும்';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox-இல் தேடவும்';

  @override
  String get bookDiscoverFeatured => 'சிறப்புத் தேர்வு';

  @override
  String get bookReaderControlsAutoHide => 'கட்டுப்பாடுகள் தானாகவே மறையும்';

  @override
  String get bookReaderControlsStayVisible =>
      'கட்டுப்பாடுகள் தொடர்ந்து தெரியும்';

  @override
  String get settingsLivePreview => 'நேரலை முன்னோட்டம்';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen முன்னோட்டத்தில் காட்டப்படும்';
  }

  @override
  String get settingsPreviewNotShown => 'முன்னோட்டத்தில் காட்டப்படாது';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'ஆல்பங்கள், கலைஞர்கள் மற்றும் ஒலி பிளேலிஸ்ட்கள் அனைத்தும் முடக்கப்பட்டுள்ளன. ஒன்றைக் காட்ட, வரிசைகளுக்குச் சென்று, $disabled என்பதன் கீழ் உள்ள $group பிரிவைத் திறந்து அதை இயக்கவும்.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'முகப்பில் ஆல்பங்கள், கலைஞர்கள் அல்லது ஒலி பிளேலிஸ்ட்களைப் பார்க்க, முதலில் $setting அமைப்பை இயக்கவும். பின்னர் வரிசைகளுக்குச் சென்று, $disabled என்பதன் கீழ் உள்ள $group பிரிவைத் திறந்து ஒன்றை இயக்கவும்.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'தொகுப்புகள் வரிசை முடக்கப்பட்டுள்ளது. இதைக் காட்ட, வரிசைகள் பகுதிக்குச் சென்று, $disabled கீழ் உள்ள $group என்பதைத் திறந்து இயக்கவும்.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'முகப்பில் தொகுப்புகள் வரிசையைக் காண, முதலில் $setting என்பதை இயக்கவும். பிறகு வரிசைகள் பகுதிக்குச் சென்று, $disabled கீழ் உள்ள $group என்பதைத் திறந்து இயக்கவும்.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'குழந்தைகள் பயன்முறை இந்த வரிசைகளை முகப்பில் காட்டுவதில்லை, எனவே இந்த அமைப்புகள் அதை மாற்றாது.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return '$disabled என்பதன் கீழ், வரிசைகள் பிரிவில் ஒரு வரிசையை இயக்கவும்';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting அமைப்பை இயக்கி, பின்னர் வரிசைகள் பிரிவில் ஒரு வரிசையை இயக்கவும்';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'குழந்தைகள் பயன்முறை இதை முகப்பில் காட்டாது';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'காட்ட இசை இல்லை, எனவே முகப்பு இந்த வரிசைகளைக் காட்டாது.';

  @override
  String get settingsPreviewRowsEmpty =>
      'இந்த வரிசைகளில் காட்ட எதுவும் இல்லை, எனவே முகப்பு அவற்றைத் தவிர்க்கிறது.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'காட்டத் தொகுப்புகள் இல்லை, எனவே முகப்பு இந்த வரிசையைக் காட்டாது.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'இது வரிசைகள் பகுதியில் சேர்க்கப்பட்ட தனிப்பட்ட தொகுப்பு வரிசைகளை மட்டுமே மாற்றும். தொகுப்புகள் வரிசை முன்பு போலவே இருக்கும்.';

  @override
  String get settingsPreviewSaved => 'சேமிக்கப்பட்டது';

  @override
  String get smartSearch => 'ஸ்மார்ட் தேடல்';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr-இல் ஸ்மார்ட் தேடல்';
  }

  @override
  String get calendar => 'நாட்காட்டி';

  @override
  String get showCalendarButton => 'நாட்காட்டிப் பொத்தானைக் காட்டு';

  @override
  String get showCalendarButtonSubtitle =>
      'வழிசெலுத்தல் பட்டியில் வரவிருக்கும் அத்தியாயங்கள் மற்றும் திரைப்படங்களின் நாட்காட்டியைக் காட்டு';

  @override
  String get calendarFullCalendar => 'முழு நாட்காட்டி';

  @override
  String get calendarUpcoming => 'வரவிருப்பவை';

  @override
  String get calendarRecentlyAired => 'சமீபத்தில் ஒளிபரப்பானவை';

  @override
  String get calendarRemindMe => 'நினைவூட்டு';

  @override
  String get calendarReminderSet => 'நினைவூட்டல் அமைக்கப்பட்டது';

  @override
  String get calendarReminderFailed => 'நினைவூட்டலைச் சேமிக்க முடியவில்லை';

  @override
  String get calendarReadyToWatch => 'பார்க்கத் தயார்';

  @override
  String get calendarComingUpThisWeek => 'இந்த வாரம் வரவிருப்பவை';

  @override
  String get calendarNothingUpcoming => 'அடுத்து எதுவும் வரவில்லை';

  @override
  String get calendarNothingRecent => 'சமீபத்தில் எதுவும் ஒளிபரப்பாகவில்லை';

  @override
  String get calendarEmptyDay => 'இந்த நாளில் எதுவும் இல்லை';

  @override
  String get calendarStartsIn => 'தொடங்க இன்னும்';

  @override
  String get calendarUnitDays => 'நாட்கள்';

  @override
  String get calendarUnitHours => 'மணி';

  @override
  String get calendarUnitMinutes => 'நிமிடம்';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String get calendarAllDay => 'நாள் முழுவதும்';

  @override
  String get calendarBadgeSeriesPremiere => 'தொடரின் முதல் அத்தியாயம்';

  @override
  String get calendarBadgeSeasonPremiere => 'புதிய பருவம்';

  @override
  String get calendarBadgeSeasonFinale => 'இறுதி அத்தியாயம்';

  @override
  String get calendarBadgeMidseasonFinale => 'நடுப் பருவ இறுதி';

  @override
  String get calendarBadgeSeriesFinale => 'தொடரின் இறுதி அத்தியாயம்';

  @override
  String get calendarBadgeNew => 'புதியது';

  @override
  String get calendarStatusInLibrary => 'நூலகத்தில் உள்ளது';

  @override
  String get calendarNotMonitored => 'கண்காணிக்கப்படவில்லை';

  @override
  String get calendarMovieDetails => 'திரைப்பட விவரங்கள்';

  @override
  String get calendarProblemAdminsOnly =>
      'இந்தச் சேவையகத்தில் நாட்காட்டி நிர்வாகிகளுக்கு மட்டுமே கிடைக்கும்.';

  @override
  String get calendarProblemNeedsSeerr =>
      'நாள்காட்டி ஏற்றப்படுவதற்கு முன், நிர்வாகி ஒருவர் Moonfin-இல் Seerr கணக்கில் உள்நுழைய வேண்டும்.';

  @override
  String get calendarProblemNotConfigured =>
      'இன்னும் Sonarr அல்லது Radarr சேவையகம் இணைக்கப்படவில்லை.';

  @override
  String get calendarProblemFailed => 'நாள்காட்டியை ஏற்ற முடியவில்லை.';

  @override
  String get calendarSettingsSubtitle =>
      'நாட்காட்டிக்கான பாணி, வடிகட்டிகள் மற்றும் செயல்கள்';

  @override
  String get calendarSettingsView => 'காண்க';

  @override
  String get calendarSettingsStyle => 'நாட்காட்டிப் பாணி';

  @override
  String get calendarSettingsStyleDescription =>
      'நாள்காட்டிப் பொத்தான் எதைத் திறக்கும். இரண்டிலும் முழு மாதமும் ஒரே பொத்தான் தொலைவில் உள்ளது.';

  @override
  String get calendarSettingsStyleAgenda => 'நிகழ்ச்சி நிரல்';

  @override
  String get calendarSettingsStyleCountdown => 'கவுண்டவுன்';

  @override
  String get calendarSettingsWeekStart => 'வாரம் தொடங்கும் நாள்';

  @override
  String get calendarSettingsWhatShows => 'காட்டப்படுபவை';

  @override
  String get calendarSettingsScope => 'காட்டு';

  @override
  String get calendarSettingsScopeDescription =>
      '\"எனது தொடர்கள்\" நீங்கள் பிடித்தவையில் சேர்த்த அல்லது பார்க்கத் தொடங்கிய தொடர்களைக் காட்டும்';

  @override
  String get calendarSettingsScopeEverything => 'அனைத்தும்';

  @override
  String get calendarSettingsScopeMyShows => 'எனது தொடர்கள்';

  @override
  String get calendarSettingsUnmonitored => 'கண்காணிக்கப்படாதவற்றையும் சேர்';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr மற்றும் Radarr பதிவிறக்க அமைக்காத அத்தியாயங்களையும் திரைப்படங்களையும் கூடுதலாகப் பட்டியலிடும்';

  @override
  String get calendarSettingsSpecials => 'சிறப்புகள்';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'கூடுதல் காட்சிகள், விடுமுறைச் சிறப்பு நிகழ்ச்சிகள் போன்ற பருவம் 0 அத்தியாயங்கள்';

  @override
  String get calendarSettingsBadges => 'தொடக்க மற்றும் இறுதிக் குறியீடுகள்';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'தொடக்க அத்தியாயங்கள், இறுதி அத்தியாயங்கள் மற்றும் புதிய பருவங்களைக் குறிக்கும்';

  @override
  String get calendarSettingsColorBy => 'நிற அடிப்படை';

  @override
  String get calendarSettingsColorByDescription =>
      'வகை என்பது அத்தியாயங்களையும் திரைப்படங்களையும் வேறுபடுத்திக் காட்டும். எது உங்கள் நூலகத்தில் உள்ளது, வரவிருக்கிறது அல்லது இல்லை என்பதை நிலை காட்டும்.';

  @override
  String get calendarSettingsColorByType => 'வகை';

  @override
  String get calendarSettingsImageType => 'அட்டைப் படம்';

  @override
  String get calendarSettingsImageTypeDescription =>
      'கவுண்டவுன் வரிசைகளில் காட்டப்படும் படம்';

  @override
  String get calendarSettingsSpoilerSafe => 'ஸ்பாய்லர் பாதுகாப்பு';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'நீங்கள் இன்னும் பார்த்து முடிக்காத தொடர்களின் அத்தியாயத் தலைப்புகளையும் காட்சிப் படங்களையும் மறைக்கும்';

  @override
  String get calendarSettingsActions => 'செயல்கள்';

  @override
  String get calendarSettingsSelectAction =>
      'உருப்படியைத் தேர்ந்தெடுக்கும்போது';

  @override
  String get calendarSettingsSelectActionDescription =>
      'ஏற்கனவே உங்கள் நூலகத்தில் உள்ள ஒன்றை OK அழுத்தினால் அல்லது தட்டினால் என்ன நடக்கும்';

  @override
  String get calendarSettingsSelectDetails => 'விவரங்களைத் திற';

  @override
  String get calendarSettingsSelectPlay => 'நூலகத்தில் இருந்தால் இயக்கு';

  @override
  String get calendarSettingsRequestButton => 'கோரிக்கை பொத்தான்';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'கிடைக்காத திரைப்படங்கள் மற்றும் பருவங்களில் Seerr கோரிக்கைப் பொத்தானைக் காட்டவும்';

  @override
  String get calendarSettingsReminders => 'நினைவூட்டல்கள்';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'உங்கள் நூலகத்தில் ஒரு தலைப்பு சேர்க்கப்படும்போது அறிவிப்பை அனுப்பும் \"நினைவூட்டு\" பொத்தானைக் காட்டவும்';

  @override
  String get calendarRowSeeAll => '\'அனைத்தையும் பார்\' அட்டை';

  @override
  String get calendarRowSeeAllSubtitle =>
      'வரவிருக்கும் வரிசைகளின் இறுதியில் நாள்காட்டியைத் திறக்கும் அட்டையைச் சேர்க்கவும்';

  @override
  String get showNextAirDate => 'முடிவில் அடுத்த ஒளிபரப்புத் தேதி';

  @override
  String get showNextAirDateSubtitle =>
      'அடுத்த அத்தியாயம் இன்னும் உங்கள் நூலகத்தில் இல்லையெனில், அது எப்போது ஒளிபரப்பாகும் என்பதை அத்தியாய முடிவு அட்டை காட்டும்';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours திறக்கப்பட்டது';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count முறை அழுத்தவும்',
      one: 'இன்னும் 1 முறை அழுத்தவும்',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count முறை தட்டவும்',
      one: 'இன்னும் 1 முறை தட்டவும்',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'இயக்கு';

  @override
  String get afterHoursLeaderboards => 'தரவரிசைப் பலகைகள்';

  @override
  String get afterHoursTop3 => 'முதல் 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server சேவையகத்தின் மதிப்பெண்கள்';
  }

  @override
  String get afterHoursScoresOnDevice => 'இந்தச் சாதனத்தில் உள்ள மதிப்பெண்கள்';

  @override
  String get afterHoursGameOver => 'ஆட்டம் முடிந்தது';

  @override
  String afterHoursNewRank(int rank) {
    return 'பலகையில் புதிய #$rank இடம்';
  }

  @override
  String get afterHoursPlayAgain => 'மீண்டும் விளையாடு';

  @override
  String get afterHoursBackToArcade => 'ஆர்கேடுக்குத் திரும்பு';

  @override
  String get afterHoursArcade => 'ஆர்கேட்';

  @override
  String get afterHoursLandscapeNote =>
      'விளையாடும்போது திரை அகலவாக்கில் திரும்பும்';

  @override
  String get afterHoursTouch => 'தொடுதிரை';

  @override
  String get afterHoursNewTag => 'புதியது';

  @override
  String get afterHoursNoScores => 'இன்னும் மதிப்பெண்கள் இல்லை';

  @override
  String get afterHoursPerfect => 'துல்லியம்';

  @override
  String get afterHoursBoxSet => 'பாக்ஸ் செட்';

  @override
  String get afterHoursBufferRun => 'பஃபர் ஓட்டம்';

  @override
  String get afterHoursBufferRunGenre =>
      'புவியீர்ப்பு மாறும் முடிவற்ற ஓட்ட விளையாட்டு';

  @override
  String get afterHoursBufferRunPitch =>
      'ஏற்றத் திரையில் ஓடும் உருவத்திற்குக் கடைசியாகச் செல்ல ஓரிடம் கிடைத்துவிட்டது. இரட்டைத் தாவலும் ஈர்ப்பு விசையும் அதைக் கூரைக்குத் திருப்பிவிடும்.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK குதிக்கும்; வானில் மீண்டும் பக்கம் மாறும். கீழ் சறுக்கும். கூரையில் மேல்-கீழ் மாறும்.';

  @override
  String get afterHoursBufferRunTouch =>
      'தாவத் தட்டவும், காற்றில் புரள மீண்டும் தட்டவும். சறுக்க ஓடும் பக்கம் இழுக்கவும்.';

  @override
  String get afterHoursFastForward => 'வேக முன்னோட்டம்';

  @override
  String get afterHoursFastForwardGenre => 'மூன்று பாதை ஓட்ட விளையாட்டு';

  @override
  String get afterHoursFastForwardPitch =>
      'திரையரங்க வரவேற்பறையின் மூன்று பாதைகளில் அதிவேக ஓட்டம். தாழ்வான தடைகளைத் தாண்டுங்கள்; ஆனால் பாப்கார்ன் வண்டிகள் யாருக்காகவும் நகராது என்பதை மறக்காதீர்கள்.';

  @override
  String get afterHoursFastForwardRemote =>
      'மேல், கீழ் பொத்தான்கள் பாதையை மாற்றும். OK தாவும்.';

  @override
  String get afterHoursFastForwardTouch =>
      'பாதை மாற மேலோ கீழோ இழுக்கவும். தாவத் தட்டவும்.';

  @override
  String get afterHoursCableCrawl => 'கேபிள் ஊர்தல்';

  @override
  String get afterHoursCableCrawlGenre => 'கட்ட ஊர்தல் விளையாட்டு';

  @override
  String get afterHoursCableCrawlPitch =>
      'டிவி அலமாரியின் பின்புறம் HDMI கேபிளை வழிநடத்திச் சிக்னலில் இணைக்கவும். ஒவ்வொரு சிக்னல் கட்டமும் அதை நீளமாக்கும்.';

  @override
  String get afterHoursCableCrawlRemote =>
      'அம்புக்குறிகள் திருப்பும். கேபிள் ஒருபோதும் நிற்காது.';

  @override
  String get afterHoursCableCrawlTouch => 'திரும்ப இழுக்கவும்.';

  @override
  String get afterHoursCaseStack => 'பெட்டி அடுக்கு';

  @override
  String get afterHoursCaseStackGenre => 'ஒற்றைப் பொத்தான் அடுக்கு விளையாட்டு';

  @override
  String get afterHoursCaseStackPitch =>
      'உங்கள் நூலகத் தலைப்புகளாலான Blu-ray உறைகளை அலமாரி உயரத்திற்கு அடுக்குங்கள். விளிம்புக்கு வெளியே நீட்டிக்கொண்டிருப்பவை வெட்டப்படும், எனவே அவற்றைத் துல்லியமாக இறக்குங்கள்.';

  @override
  String get afterHoursCaseStackRemote => 'OK உறையை இறக்கும்.';

  @override
  String get afterHoursCaseStackTouch => 'கீழே விட எங்கும் தட்டவும்.';

  @override
  String get afterHoursPixelPurge => 'பிக்சல் அழிப்பு';

  @override
  String get afterHoursPixelPurgeGenre => 'துடுப்பால் உடைக்கும் விளையாட்டு';

  @override
  String get afterHoursPixelPurgePitch =>
      'தவறான என்கோடிங்கால் படம் முழுவதும் கட்டக் கட்டமான பிழைகள் நிறைந்துள்ளன; அவை ஒவ்வொரு வினாடியும் கொஞ்சம் கொஞ்சமாகக் கீழே இறங்குகின்றன. அவை சீக் பாரை அடைவதற்குள், அதன் மீது இயக்குப் பொத்தானை மோதவிட்டு அவற்றை அழிக்கவும்.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'இடது, வலது பொத்தான்கள் சீக் பாரை நகர்த்தும். பந்து தானாகப் புறப்படும்.';

  @override
  String get afterHoursPixelPurgeTouch => 'சீக் பாரை நகர்த்த இழுக்கவும்.';

  @override
  String get afterHoursHowToPlay => 'விளையாடும் முறை';

  @override
  String get afterHoursStart => 'தொடக்கம்';

  @override
  String get afterHoursBackToGame => 'விளையாட்டுக்குத் திரும்பு';

  @override
  String get afterHoursEnemies => 'எதிரிகள்';

  @override
  String get afterHoursObstacles => 'தடைகள்';

  @override
  String get afterHoursPowerups => 'பவர்-அப்கள்';

  @override
  String get afterHoursCastShieldLine => 'ஓர் அடியைத் தாங்கும் கவசம்.';

  @override
  String get afterHoursCastPointsLine => 'ஒன்றுக்கு 25 புள்ளிகள்.';

  @override
  String get afterHoursCastLagBat => 'தாமத வௌவால்';

  @override
  String get afterHoursCastLagBatLine =>
      'தலை உயரத்தில் பாயும். அதன் கீழே சறுக்கு.';

  @override
  String get afterHoursCastGremlin => 'ஸ்டாட்டிக் பூதம்';

  @override
  String get afterHoursCastGremlinLine =>
      'தரையிலோ கூரையிலோ துள்ளி வரும். அதைத் தாண்டு.';

  @override
  String get afterHoursCastCable => 'கேபிள் சுருள்';

  @override
  String get afterHoursCastCableLine =>
      'தரையிலோ கூரையிலோ தாழ்வாக இருக்கும். அதைத் தாண்டு.';

  @override
  String get afterHoursCastBanner => 'பஃபரிங் பேனர்';

  @override
  String get afterHoursCastBannerLine =>
      'பலகைக்குக் கீழ் சறுக்கு. அதன் கம்பம் மறுபுறச் சுவர்.';

  @override
  String get afterHoursCastSkipIntro => 'அறிமுகத்தைத் தவிர்';

  @override
  String get afterHoursCastSkipIntroLine =>
      'எதையும் உடைக்கும் 3 வினாடி வேகப் பாய்ச்சல்.';

  @override
  String get afterHoursCastPopcorn => 'பாப்கார்ன்';

  @override
  String get afterHoursCastRollingReel => 'உருளும் ரீல்';

  @override
  String get afterHoursCastRollingReelLine =>
      'நீங்கள் ஓடுவதைவிட வேகமாக உருளும். தாண்டிக் குதி.';

  @override
  String get afterHoursCastUsher => 'அரங்க உதவியாளர்';

  @override
  String get afterHoursCastUsherLine =>
      'உங்களை நோக்கி நடந்து, ஒருமுறை பாதை மாறும்.';

  @override
  String get afterHoursCastVelvetRope => 'வெல்வெட் கயிறு';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'தாழ்வானது. தாண்டிக் குதி அல்லது பாதை மாறு.';

  @override
  String get afterHoursCastPopcornCart => 'பாப்கார்ன் வண்டி';

  @override
  String get afterHoursCastPopcornCartLine => 'தாண்ட முடியாத உயரம். பாதை மாறு.';

  @override
  String get afterHoursCastFrontRowPass => 'முன்வரிசைப் பாஸ்';

  @override
  String get afterHoursCastMagnet => 'காந்தம்';

  @override
  String get afterHoursCastMagnetLine =>
      '8 வினாடிகளுக்கு எல்லாப் பாதை டிக்கெட்டுகளையும் ஈர்க்கும்.';

  @override
  String get afterHoursCastTicket => 'டிக்கெட்';

  @override
  String get afterHoursCastBug => 'இடையூறுப் பூச்சி';

  @override
  String get afterHoursCastBugLine => 'திசையின்றிச் சுற்றித் திரியும்.';

  @override
  String get afterHoursCastTangle => 'கேபிள் சிக்கல்';

  @override
  String get afterHoursCastTangleLine => 'உங்கள் பிளக்கை மெதுவாகத் துரத்தும்.';

  @override
  String get afterHoursCastStatic => 'நிலையானது';

  @override
  String get afterHoursCastStaticLine =>
      'செயலிழந்த கட்டம். 3 சிக்னல்களுக்கு ஒன்று தோன்றும்.';

  @override
  String get afterHoursCastBrick => 'பவர் அடாப்டர்';

  @override
  String get afterHoursCastBrickLine =>
      '5 சிக்னல்களுக்கு ஒரு 2×2 கட்டம் தோன்றும்.';

  @override
  String get afterHoursCastGhost => 'ஆவி';

  @override
  String get afterHoursCastGhostLine =>
      '5 வினாடிகளுக்கு விளிம்பைத் தவிர அனைத்தையும் ஊடுருவலாம்.';

  @override
  String get afterHoursCastSnip => 'கத்தரி';

  @override
  String get afterHoursCastSnipLine =>
      'போனஸ் புள்ளிகளுக்குக் கேபிளைப் பாதியாக வெட்டும்.';

  @override
  String get afterHoursCastSignal => 'சிக்னல்';

  @override
  String get afterHoursCastSignalLine => 'புள்ளிகளும் மேலும் 2 துண்டுகளும்.';

  @override
  String get afterHoursCastShelfCat => 'அலமாரிப் பூனை';

  @override
  String get afterHoursCastShelfCatLine =>
      'வரும் உறையைத் தட்டிவிடும்; அது வேகமாகச் சறுக்கும்.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray உறை';

  @override
  String get afterHoursCastBluCaseLine =>
      'உங்கள் நூலகத் தலைப்பு. வெளியில் நீண்ட பகுதி வெட்டப்படும்.';

  @override
  String get afterHoursCastSteelbook => 'ஸ்டீல்புக்';

  @override
  String get afterHoursCastSteelbookLine =>
      '10 உறைகளுக்கு ஒன்று. மிக வேகமாகச் சறுக்கும்.';

  @override
  String get afterHoursCastPerfect => 'துல்லிய இறக்கம்';

  @override
  String get afterHoursCastPerfectLine =>
      'துல்லியமாக வைத்தால் அடுக்கு சற்று அகலமாகும்.';

  @override
  String get afterHoursCastBoxSet => 'தொகுப்புப் பெட்டி';

  @override
  String get afterHoursCastBoxSetLine =>
      'தொடர்ந்து 3 துல்லிய இறக்கங்கள் அடுக்கை நன்கு அகலமாக்கும்.';

  @override
  String get afterHoursCastDeadPixel => 'இறந்த பிக்சல்';

  @override
  String get afterHoursCastDeadPixelLine =>
      'நீங்கிய கட்டம் உதிர்க்கும்; பிடித்தால் ஸ்க்ரப்பர் சுருங்கும்.';

  @override
  String get afterHoursCastMacroblock => 'மேக்ரோபிளாக்';

  @override
  String get afterHoursCastMacroblockLine => 'ஒரே அடியில் நீங்கும்.';

  @override
  String get afterHoursCastKeyframe => 'கீஃபிரேம்';

  @override
  String get afterHoursCastKeyframeLine =>
      '3 அடிகளில் உடைந்து, பவர்-அப் தரும்.';

  @override
  String get afterHoursCastHdrLine =>
      '8 வினாடிகளுக்கு இருமடங்கு அகலமான ஸ்க்ரப்பர்.';

  @override
  String get afterHoursCastBufferNet => 'பஃபர்';

  @override
  String get afterHoursCastBufferNetLine =>
      'ஸ்க்ரப்பருக்குக் கீழே ஒரு தவறைக் காக்கும் வலை.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'தாவத் தட்டவும், காற்றில் மீண்டும் தட்டிப் புரளவும். சறுக்க உங்கள் பக்கம் இழுக்கவும்.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'இடதும் வலதும் ஸ்க்ரப்பரை நகர்த்தும்.';

  @override
  String get remoteMediaNotificationTitle => 'தொலைநிலை இயக்க அறிவிப்பு';

  @override
  String get remoteMediaNotificationSubtitle =>
      'மற்றொரு சாதனத்தில் பார்க்கும்போது சிஸ்டம் மீடியா கட்டுப்பாடுகளைக் காட்டவும்';

  @override
  String get remoteActivityWatching => 'Moonfin-இல் பார்க்கிறீர்கள்';

  @override
  String get remoteActivityListening => 'Moonfin-இல் கேட்கிறீர்கள்';

  @override
  String get clickpadSeeking => 'கிளிக்பேட் நகர்த்தலை அனுமதி';

  @override
  String get clickpadSeekingDescription =>
      'இடது, வலது மற்றும் டச்பேட் இழுப்புகளால் எப்போது நகர்த்தலாம் என்பதைத் தேர்வுசெய்யவும். இல்லையெனில் முதல் அழுத்தம் கட்டுப்பாடுகளை மட்டும் காட்டும்.';

  @override
  String get clickpadSeekingControlsVisible => 'கட்டுப்பாடுகள் தெரியும்போது';

  @override
  String get clickpadSeekingPausedOnly => 'இடைநிறுத்தியபோது மட்டும்';

  @override
  String get topNavbarStyle => 'மேல் பட்டைப் பாணி';

  @override
  String get topNavbarStyleClassic => 'கிளாசிக்';

  @override
  String get topNavbarStyleTabline => 'டேப்லைன்';

  @override
  String get topNavbarStyleAtlas => 'அட்லஸ்';

  @override
  String get topNavbarStyleClassicHint => 'வழக்கமான மேல் பட்டை';

  @override
  String get topNavbarStyleTablineHint =>
      'பின்புலக் கட்டமின்றி அடிக்கோடிட்ட உரைத் தாவல்கள்';

  @override
  String get topNavbarStyleAtlasHint =>
      'தாவல்கள் குறுக்குவழிகளும் படங்களும் கொண்ட பலகையைத் திறக்கும்';

  @override
  String get sidebarStyle => 'பக்கப்பட்டைப் பாணி';

  @override
  String get sidebarStyleClassic => 'கிளாசிக்';

  @override
  String get sidebarStyleReel => 'ரீல்';

  @override
  String get sidebarStyleMosaic => 'மொசைக்';

  @override
  String get sidebarStyleClassicHint => 'வழக்கமான பக்கப்பட்டை';

  @override
  String get sidebarStyleReelHint => 'பிரிவுகள் வழியாகச் சுழலும் சக்கரம்';

  @override
  String get sidebarStyleMosaicHint => 'நூலகப் படங்கள் கொண்ட கட்டப் பலகை';

  @override
  String navContinueIn(String section) {
    return '$section பிரிவில் தொடர்ந்து பார்க்க';
  }

  @override
  String navFeatured(String title) {
    return 'சிறப்புத் தேர்வு: $title';
  }

  @override
  String get navOpenMenu => 'மெனுவைத் திறக்கவும்';

  @override
  String get navReelSwipeHint => 'சுழற்ற இழுக்கவும், செல்ல நடுவில் தட்டவும்';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return '$genres உங்களுக்குப் பிடிப்பதால்';
  }

  @override
  String get siloSectionBecauseYouWatched => 'நீங்கள் பார்த்ததால்';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'நீங்கள் $title பார்த்ததால்';
  }

  @override
  String get siloSectionForYou => 'உங்களுக்காக';

  @override
  String get siloSectionHiddenGems => 'மறைந்த பொக்கிஷங்கள்';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'உங்கள் நூலகத்தில் அதிக மதிப்பீடு பெற்றவை';

  @override
  String get siloSectionNextInYourSeries => 'உங்கள் தொடர்களில் அடுத்து';

  @override
  String get siloSectionPickedFromYourHistory =>
      'உங்கள் வரலாற்றிலிருந்து தேர்ந்தெடுக்கப்பட்டவை';

  @override
  String get siloSectionPopularOnServer => 'இந்தச் சேவையகத்தில் பிரபலமானவை';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'உங்களைப் போன்ற சுயவிவரங்கள் விரும்பியவை';

  @override
  String get siloSectionRandomPicks => 'சீரற்ற தேர்வுகள்';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'சமீபத்தில் சேர்க்கப்பட்ட ஒலிப்புத்தகங்கள்';

  @override
  String get siloSectionRecentlyAddedEbooks =>
      'சமீபத்தில் சேர்க்கப்பட்ட மின்புத்தகங்கள்';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library-இல் சமீபத்தில் சேர்க்கப்பட்டவை';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'சமீபத்தில் சேர்க்கப்பட்ட மாங்கா';

  @override
  String get siloSectionRecentlyAddedMovies =>
      'சமீபத்தில் சேர்க்கப்பட்ட திரைப்படங்கள்';

  @override
  String get siloSectionRecentlyAddedTv =>
      'சமீபத்தில் சேர்க்கப்பட்ட தொலைக்காட்சித் தொடர்கள்';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'சமீபத்தில் வெளியான ஒலிப்புத்தகங்கள்';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'சமீபத்தில் வெளியான மின்புத்தகங்கள்';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library-இல் சமீபத்தில் வெளியான அத்தியாயங்கள்';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library-இல் சமீபத்தில் வெளியானவை';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'சமீபத்தில் வெளியான மாங்கா';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'சமீபத்தில் வெளியான திரைப்படங்கள்';

  @override
  String get siloSectionRecommendedForYou => 'உங்களுக்கான பரிந்துரைகள்';

  @override
  String get siloSectionReturningShows => 'மீண்டும் வரும் தொடர்கள்';

  @override
  String get siloSectionSeasonalChristmasClassics => 'கிறிஸ்துமஸ் கிளாசிக்ஸ்';

  @override
  String get siloSectionSeasonalChristmasComedies =>
      'கிறிஸ்துமஸ் நகைச்சுவைத் திரைப்படங்கள்';

  @override
  String get siloSectionSeasonalChristmasFamily => 'குடும்பக் கிறிஸ்துமஸ்';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'கிறிஸ்துமஸ் பிடித்தவை';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark கிறிஸ்துமஸ்';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'கிறிஸ்துமஸ் காதல் நகைச்சுவைப் படங்கள்';

  @override
  String get siloSectionSeasonalEasterFaith => 'ஈஸ்டர் கதைகள்';

  @override
  String get siloSectionSeasonalEasterFamily => 'ஈஸ்டர் திரைப்படங்கள்';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'குடும்பப் பிடித்தவை';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'குடும்பத் திரைப்பட இரவு';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'அனிமேஷன் ஹாலோவீன்';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'குடும்ப ஹாலோவீன்';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'ஹாலோவீன் பிடித்தவை';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'ஹாலோவீன் திகில்';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ஹாலோவீன் டிவி';

  @override
  String get siloSectionSeasonalNewYearFavorites =>
      'புத்தாண்டுத் திரைப்படங்கள்';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'சனிக்கிழமை காலை கார்ட்டூன்கள்';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'சனிக்கிழமை காலை பிடித்தவை';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90களின் சனிக்கிழமை காலை';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'ஐரிஷ் திரைப்படம்';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'ஐரிஷ் தொலைக்காட்சி';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'கோடைக்கால வெற்றிப் படங்கள்';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'கிளாசிக் கோடைக்காலத் திரைப்படங்கள்';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'கோடைக்கால நினைவலைகள்';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'நன்றி தெரிவிக்கும் நாள் திரைப்படங்கள்';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'மனம் கவரும் பிடித்தவை';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'காதலர் தினப் பிடித்தவை';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'கிளாசிக் காதல் கதைகள்';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'காதல் நாடகங்கள்';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'காதலர் தினக் காதல் நகைச்சுவைப் படங்கள்';

  @override
  String get siloSectionSeasonalPicks => 'பருவகாலத் தேர்வுகள்';

  @override
  String siloSectionTopGenre(String genre) {
    return 'சிறந்த $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'இன்றைய சிறந்த தேர்வுகள்';

  @override
  String get siloSectionTopRated => 'அதிக மதிப்பீடு பெற்றவை';

  @override
  String get siloSectionTopRatedMovies =>
      'சிறந்த மதிப்பீடு பெற்ற திரைப்படங்கள்';

  @override
  String get siloSectionTopRatedTv => 'சிறந்த மதிப்பீடு பெற்ற டிவி தொடர்கள்';

  @override
  String get siloSectionTrendingOnServer => 'சேவையகத்தில் பிரபலமானவை';

  @override
  String get siloSectionTrendingThisWeek => 'இந்த வாரம் பிரபலமானவை';

  @override
  String get recordingsScopeMine => 'என்னுடையவை';

  @override
  String get recordingsScopeEveryone => 'அனைவரும்';

  @override
  String get myRecordings => 'எனது பதிவுகள்';

  @override
  String get myRecordingsEmpty =>
      'நீங்கள் திட்டமிடும் பதிவுகள் இங்கே தோன்றும்.';

  @override
  String get addToMyRecordings => 'எனது பதிவுகளில் சேர்க்கவும்';

  @override
  String get addedToMyRecordings => 'எனது பதிவுகளில் சேர்க்கப்பட்டது';

  @override
  String get addSeriesToMyRecordings => 'எனது பதிவுகளில் தொடரைச் சேர்க்கவும்';

  @override
  String ownerRecordingOne(String name) {
    return '$name இதைப் பதிவு செய்கிறார்';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first மற்றும் $second இதைப் பதிவு செய்கிறார்கள்';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'வேறு $count பயனர்கள் இதைப் பதிவு செய்கிறார்கள்',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name என்பவரும் இதற்காகக் காத்திருக்கிறார்';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first மற்றும் $second ஆகியோரும் இதற்காகக் காத்திருக்கின்றனர்';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'வேறு $count பயனர்களும் இதற்காகக் காத்திருக்கிறார்கள்',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name என்பவரது \"எனது பதிவுகள்\" பட்டியலிலும் இது உள்ளது. ரத்து செய்தால் அனைவருக்கும் இது நின்றுவிடும்.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first மற்றும் $second ஆகியோரது \"எனது பதிவுகள்\" பட்டியலிலும் இது உள்ளது. ரத்து செய்தால் அனைவருக்கும் இது நின்றுவிடும்.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'வேறு $count பயனர்களின் எனது பதிவுகளிலும் இது உள்ளது. ரத்து செய்தால் அனைவருக்கும் நின்றுவிடும்.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name அவர்களின் \'எனது பதிவுகள்\' பட்டியலிலும் இது உள்ளது. நீக்கினால் அனைவருக்கும் நீக்கப்படும்.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first மற்றும் $second ஆகியோரின் \'எனது பதிவுகள்\' பட்டியலிலும் இது உள்ளது. நீக்கினால் அனைவருக்கும் நீக்கப்படும்.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'வேறு $count பயனர்களின் எனது பதிவுகளிலும் இது உள்ளது. நீக்கினால் அனைவரிடமிருந்தும் அகற்றப்படும்.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'வைத்துக்கொள்';

  @override
  String get sharedCancelForEveryone => 'அனைவருக்கும் ரத்து செய்';

  @override
  String get sharedDeleteForEveryone => 'அனைவருக்கும் நீக்கு';

  @override
  String get sharedSeriesChange =>
      'மற்ற பயனர்களும் இந்தத் தொடரைப் பதிவு செய்கிறார்கள். மாற்றங்கள் அனைவருக்கும் பொருந்தும்.';

  @override
  String get sharedKeepAsIs => 'அப்படியே வைத்திரு';

  @override
  String get sharedChangeForEveryone => 'அனைவருக்கும் மாற்று';

  @override
  String get showOriginalTitle => 'மூலத் தலைப்பைக் காட்டு';

  @override
  String get showOriginalTitleDetailsDescription =>
      'மொழிபெயர்க்கப்பட்ட தலைப்பிலிருந்து வேறுபடும்போது விவரப் பக்கங்களில் மூலத் தலைப்பைக் காட்டும்';

  @override
  String get showOriginalTitleLibraryDescription =>
      'மொழிபெயர்க்கப்பட்ட தலைப்பிலிருந்து வேறுபடும்போது நூலக உருப்படிகளில் மூலத் தலைப்பைக் காட்டும்';

  @override
  String get originalTitleModeOff => 'ஆஃப்';

  @override
  String get originalTitleModeReplace => 'மூலத் தலைப்பைக் காட்டு';

  @override
  String get originalTitleModeSubtitle => 'துணைத் தலைப்பாகக் காட்டு';

  @override
  String get originalTitleModeParentheses => 'அடைப்புக்குறிக்குள் காட்டு';

  @override
  String get readerLayoutSingle => 'ஒற்றைப் பக்கம்';

  @override
  String get readerLayoutTwoPage => 'இரட்டைப் பக்கம்';

  @override
  String get readerLayoutVertical => 'செங்குத்து';

  @override
  String get readerRightToLeft => 'வலமிருந்து இடம் (மங்கா)';

  @override
  String get readerLeftToRight => 'இடமிருந்து வலம்';

  @override
  String get readerThumbnails => 'சிறுபடங்கள்';

  @override
  String get readerHighlight => 'முன்னிலைப்படுத்து';

  @override
  String get readerHighlightSaved => 'முன்னிலைப்படுத்தல் சேமிக்கப்பட்டது';

  @override
  String get readerTextSelected => 'உரை தேர்ந்தெடுக்கப்பட்டது';

  @override
  String get readerSearchInDocument => 'ஆவணத்தில் தேடவும்';

  @override
  String get readerContents => 'உள்ளடக்கங்கள்';

  @override
  String get readerHighlights => 'முன்னிலைப்படுத்தியவை';

  @override
  String get readerNoHighlights => 'இதுவரை எதுவும் முன்னிலைப்படுத்தப்படவில்லை';

  @override
  String get readerSettings => 'வாசிப்பு அமைப்புகள்';

  @override
  String get readerThemeOriginal => 'அசல்';

  @override
  String get readerThemePaper => 'காகிதம்';

  @override
  String get readerThemeQuiet => 'அமைதி';

  @override
  String get readerThemeCalm => 'அமைதி';

  @override
  String get readerThemeNight => 'இரவு';

  @override
  String get readerFontSystem => 'சிஸ்டம்';

  @override
  String get readerFontSerif => 'செரிஃப்';

  @override
  String get readerFontSans => 'சான்ஸ்';

  @override
  String get readerFontMono => 'மோனோ';

  @override
  String get readerJustify => 'இருபுறச் சீரமைப்பு';

  @override
  String get readerBold => 'தடித்த எழுத்து';

  @override
  String get readerScroll => 'உருட்டல்';

  @override
  String get readerInvertColors => 'நிறங்களைத் தலைகீழாக்கு';

  @override
  String get readerMarkRead => 'படித்ததாகக் குறிக்கவும்';

  @override
  String get readerReload => 'மீண்டும் ஏற்றவும்';

  @override
  String get readerFontBook => 'புத்தகம்';

  @override
  String get readerLinkFailed => 'இந்த இணைப்பைத் திறக்க முடியவில்லை';

  @override
  String get readerFitPage => 'முழுப் பக்கம்';

  @override
  String get readerFitWidth => 'முழு அகலம்';

  @override
  String get readerFitHeight => 'முழு உயரம்';

  @override
  String get readerZoom => 'பெரிதாக்கு';

  @override
  String get readerReadNextIssue => 'அடுத்த இதழைப் படி';

  @override
  String get readerPdfWrongPassword =>
      'அந்தக் கடவுச்சொல்லால் இந்த PDF-ஐத் திறக்க முடியவில்லை';

  @override
  String get shufflePickBadge => 'தேர்வு செய்ய உதவு';

  @override
  String shufflePickProgress(int current, int total) {
    return 'கேள்வி $current / $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current / $total';
  }

  @override
  String get shufflePickYourAnswers => 'உங்கள் பதில்கள்';

  @override
  String get shufflePickChange => 'மாற்று';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'கேள்வி $number';
  }

  @override
  String get shufflePickTypeTitle => 'திரைப்படமா, தொடரா?';

  @override
  String get shufflePickTypeSub =>
      'ஒன்றைத் தேர்ந்தெடுக்கவும், அல்லது எதுவாக வேண்டுமானாலும் இருக்கட்டும்.';

  @override
  String get shufflePickMovie => 'திரைப்படம்';

  @override
  String get shufflePickShow => 'தொடர்';

  @override
  String get shufflePickEither => 'எதுவானாலும்';

  @override
  String get shufflePickAnythingGoes => 'எதுவாக இருந்தாலும் சரி';

  @override
  String get shufflePickMovieOrShow => 'திரைப்படம் அல்லது தொடர்';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString திரைப்படங்கள்',
      one: '1 திரைப்படம்',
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
      other: '$countString தொடர்கள்',
      one: '1 தொடர்',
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
      other: '$countString தலைப்புகள்',
      one: '1 தலைப்பு',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'எந்த நூலகம்?';

  @override
  String get shufflePickLibrarySubMovies =>
      'திரைப்படங்கள் உள்ள நூலகங்கள் மட்டுமே பட்டியலிடப்பட்டுள்ளன.';

  @override
  String get shufflePickLibrarySubShows =>
      'தொடர்கள் உள்ள நூலகங்கள் மட்டுமே பட்டியலிடப்பட்டுள்ளன.';

  @override
  String get shufflePickLibrarySubBoth =>
      'திரைப்படங்கள் அல்லது தொடர்கள் உள்ள நூலகங்கள் மட்டுமே பட்டியலிடப்பட்டுள்ளன.';

  @override
  String get shufflePickAllLibraries => 'அனைத்து நூலகங்களும்';

  @override
  String get shufflePickGenreTitle => 'ஏதேனும் வகை மனதில் உள்ளதா?';

  @override
  String get shufflePickGenreSub =>
      'ஒன்றைத் தேர்ந்தெடுக்கவும், அல்லது எதுவானாலும் பரவாயில்லை.';

  @override
  String get shufflePickAnyGenre => 'எந்த வகையும்';

  @override
  String get shufflePickTimeTitle => 'உங்களிடம் எவ்வளவு நேரம் உள்ளது?';

  @override
  String get shufflePickTimeSub =>
      'அந்த நேரத்திற்குப் பொருந்தும் திரைப்படங்களை மட்டுமே தேர்ந்தெடுப்போம்.';

  @override
  String get shufflePickTimeShort => '90 நிமிடங்களுக்குள்';

  @override
  String get shufflePickTimeShortHint => 'விரைவாக முடிவது';

  @override
  String get shufflePickTimeNormal => 'சுமார் 2 மணி நேரம்';

  @override
  String get shufflePickTimeNormalHint => 'வழக்கமான திரைப்பட இரவு';

  @override
  String get shufflePickTimeLong => 'நீண்ட காவியம்';

  @override
  String get shufflePickTimeLongHint => 'நீண்ட படங்களும் சரி';

  @override
  String get shufflePickDoesntMatter => 'பரவாயில்லை';

  @override
  String get shufflePickAnyLength => 'எந்த நேர அளவும்';

  @override
  String get shufflePickSeenTitle => 'முன்பு பார்த்ததா?';

  @override
  String get shufflePickSeenSub =>
      'புதியவற்றைப் பார்க்கலாம், அல்லது பழைய விருப்பத்திற்கே திரும்பலாம்.';

  @override
  String get shufflePickSomethingNew => 'புதியது';

  @override
  String get shufflePickSomethingNewHint => 'இன்னும் பார்க்கவில்லை';

  @override
  String get shufflePickRewatch => 'மீண்டும் பார்ப்பது';

  @override
  String get shufflePickRewatchHint => 'பழைய விருப்பம்';

  @override
  String get shufflePickSeenOrNot => 'பார்த்ததா, இல்லையா';

  @override
  String get shufflePickProgressTitle => 'புதிய தொடரா, தொடர்ந்து பார்க்கவா?';

  @override
  String get shufflePickProgressSub =>
      'புதிய தொடரைத் தொடங்கவும் அல்லது பாதியில் நிறுத்தியதைத் தொடரவும்.';

  @override
  String get shufflePickStartNew => 'புதியதைத் தொடங்கு';

  @override
  String get shufflePickStartNewHint => 'நீங்கள் தொடங்காத தொடர்கள்';

  @override
  String get shufflePickKeepWatching => 'தொடர்ந்து பார்க்க';

  @override
  String get shufflePickKeepWatchingHint => 'நிறுத்திய இடத்திலிருந்து தொடர்';

  @override
  String get shufflePickNewOrStarted => 'புதியது அல்லது தொடங்கியது';

  @override
  String get shufflePickSurprise => 'ஆச்சரியத் தேர்வு';

  @override
  String get shufflePickPicked => 'உங்களுக்கான தேர்வு';

  @override
  String get shufflePickClosest => 'நெருக்கமான பொருத்தம்';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'அனைத்துப் பதில்களுக்கும் எதுவும் பொருந்தவில்லை, எனவே இந்தத் தேர்வு உங்கள் $answers பதில்களைப் புறக்கணிக்கிறது.',
      one:
          'அனைத்துப் பதில்களுக்கும் எதுவும் பொருந்தவில்லை, எனவே இந்தத் தேர்வு உங்கள் $answers பதிலைப் புறக்கணிக்கிறது.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'பார்த்த நிலை';

  @override
  String get shufflePickRelaxProgress => 'புதியது அல்லது தொடங்கியது';

  @override
  String get shufflePickRelaxTime => 'நேரம்';

  @override
  String get shufflePickRelaxGenre => 'வகை';

  @override
  String get shufflePickRelaxLibrary => 'நூலகம்';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first மற்றும் $second';
  }

  @override
  String get shufflePickMoreInfo => 'மேலும் தகவல்';

  @override
  String get shufflePickNotThisOne => 'இது வேண்டாம்';

  @override
  String get shufflePickShuffleAgain => 'மீண்டும் தேர்வு செய்';

  @override
  String get shufflePickStartOver => 'மீண்டும் தொடங்கு';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString பொருத்தங்களில் தேர்வு $current',
      one: '1 பொருத்தத்தில் தேர்வு $current',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'இவையும் பொருந்தும்';

  @override
  String get shufflePickInProgress => 'தொடங்கியது';

  @override
  String get shufflePickNothing => 'தேர்ந்தெடுக்க எதுவும் இல்லை';

  @override
  String get shufflePickLoadFailed => 'சேவையகத்திலிருந்து ஏற்ற முடியவில்லை.';

  @override
  String get subtitleSyncTitle => 'ஒலியுடன் ஒத்திசை';

  @override
  String get subtitleSyncAction => 'ஒத்திசை';

  @override
  String get subtitleSyncReset => 'நேரத்தை மீட்டமை';

  @override
  String get subtitleSyncOriginalTiming => 'அசல் நேரம்';

  @override
  String get subtitleSyncHint =>
      'சேவையகம் ஒலியைக் கேட்டு, அதற்கேற்ப வசனங்களின் நேரத்தைச் சரிசெய்யும். நீளமான வீடியோவுக்கு இது சில நிமிடங்கள் ஆகலாம்.';

  @override
  String get subtitleSyncQueued => 'சேவையகத்திற்காகக் காத்திருக்கிறது';

  @override
  String get subtitleSyncAnalyzing => 'ஒலியைக் கேட்கிறது';

  @override
  String get subtitleSyncMatching => 'வசனங்களைப் பொருத்துகிறது';

  @override
  String get subtitleSyncAlreadySynced =>
      'வசனங்கள் ஏற்கெனவே ஒலியுடன் பொருந்துகின்றன.';

  @override
  String get subtitleSyncNoMatch =>
      'இந்த வசனங்கள் ஒலியுடன் பொருந்தவில்லை. இவை வேறு வெளியீட்டுக்கானவையாக இருக்கலாம்.';

  @override
  String get subtitleSyncNoAudio =>
      'இந்த வீடியோவின் ஒலியைச் சேவையகத்தால் படிக்க முடியவில்லை.';

  @override
  String get subtitleSyncUnavailable =>
      'சேவையகத்தால் இப்போது வசனங்களை ஒத்திசைக்க முடியவில்லை. பின்னர் மீண்டும் முயற்சிக்கவும்.';

  @override
  String get subtitleSyncChanged =>
      'ஒத்திசைக்கப்படும்போது வசனங்கள் மாறிவிட்டன. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get subtitleSyncFailed => 'வசனங்களை ஒத்திசைக்க முடியவில்லை.';

  @override
  String get subtitleSyncResetDone => 'அசல் நேரம் மீட்டமைக்கப்பட்டது.';

  @override
  String get subtitleSyncError =>
      'சேவையகத்தின் வசன ஒத்திசைவைத் தொடர்புகொள்ள முடியவில்லை.';

  @override
  String get subtitleSyncForbidden =>
      'இந்தக் கணக்கால் வசனங்களை ஒத்திசைக்க முடியாது.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'ஒத்திசைக்கப்பட்டது ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'சேவையகம் இன்னும் ஒத்திசைத்துக் கொண்டிருக்கிறது. அடுத்த முறை வசனங்கள் ஏற்றப்படும்போது புதிய நேரம் தோன்றும்.';

  @override
  String get favoriteMoviesRow => 'பிடித்த திரைப்படங்கள்';

  @override
  String get favoriteSeriesRow => 'பிடித்த தொடர்கள்';

  @override
  String get favoriteEpisodesRow => 'பிடித்த அத்தியாயங்கள்';

  @override
  String get favoritePeopleRow => 'பிடித்த நபர்கள்';

  @override
  String get favoriteArtistsRow => 'பிடித்த கலைஞர்கள்';

  @override
  String get favoriteMusicVideosRow => 'பிடித்த இசை வீடியோக்கள்';

  @override
  String get favoriteAlbumsRow => 'பிடித்த ஆல்பங்கள்';

  @override
  String get favoriteSongsRow => 'பிடித்த பாடல்கள்';

  @override
  String get imdbListsTitle => 'IMDb பட்டியல்கள்';

  @override
  String get imdbListsSubtitle =>
      'IMDb தரவரிசைப் பட்டியல்களை வரிசைப்படுத்தவும்.';

  @override
  String get tmdbListsTitle => 'TMDB பட்டியல்கள்';

  @override
  String get tmdbListsSubtitle =>
      'TMDB தரவரிசைப் பட்டியல்களை வரிசைப்படுத்தவும்.';

  @override
  String get tmdbListsNeedsKey =>
      'இந்த அம்சத்தைப் பயன்படுத்த, Moonbase அமைப்புகளில் TMDB API விசையை உள்ளமைக்க வேண்டும்.';

  @override
  String get seerrRowsTitle => 'Seerr வரிசைகள்';

  @override
  String get seerrRowsSubtitle => 'Seerr கண்டறிதல் வரிசைகளை அமைக்கவும்.';

  @override
  String get customRowsTitle => 'தனிப்பயன் வரிசைகள்';

  @override
  String get customRowsSubtitle =>
      'மேம்பட்டது: பல்வேறு மூலங்களிலிருந்து தனிப்பயன் முகப்பு வரிசைகளை உள்ளமைக்கவும்.';

  @override
  String get mediaTypeBadgesTitle => 'ஊடக வகை முத்திரைகள்';

  @override
  String get mediaTypeBadgesSubtitle =>
      'வெளிப்புற முகப்பு வரிசை அட்டைகளில் திரைப்படம் / தொடர் குறியீடுகளைக் காண்பிக்கும்';

  @override
  String get refreshCustomRowsTitle => 'தனிப்பயன் வரிசைகளைப் புதுப்பிக்கவும்';

  @override
  String get refreshCustomRowsSubtitle =>
      'தனிப்பயன் வரிசைகளின் கேச் தரவை முழுமையாக மீண்டும் புதுப்பிக்கவும்.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'தனிப்பயன் வரிசைகள் புதுப்பிக்கப்படுகின்றன';

  @override
  String get refreshCustomRowsProgressBody =>
      'உங்கள் தனிப்பயன் வரிசைகளும் அவற்றின் கேச் தரவும் புதுப்பிக்கப்படுகின்றன...';

  @override
  String get refreshCustomRowsDone =>
      'உங்கள் தனிப்பயன் வரிசைகள் புதுப்பிக்கப்பட்டன.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'தனிப்பயன் வரிசைகளைப் புதுப்பிக்க முடியவில்லை: $detail';
  }

  @override
  String get rewatchRowTitle => 'மீண்டும் பார்க்க';

  @override
  String get displayRewatchRow => 'மீண்டும் பார்க்கும் வரிசையைக் காட்டு';

  @override
  String get displayRewatchRowSubtitle =>
      'முகப்புப் பிரிவுகளில் மீண்டும் பார்க்கும் வரிசையைக் காட்டும்.';

  @override
  String get rewatchSortDescription =>
      'முடிக்கப்பட்ட உருப்படிகளுக்கான வரிசையாக்க முறையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get rewatchSortRecentlyWatched => 'சமீபத்தில் பார்த்தவை';

  @override
  String get rewatchSortRandom => 'சீரற்றது';

  @override
  String get rewatchIncludeMovies => 'திரைப்படங்களைச் சேர்';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'மீண்டும் பார்க்கும் வரிசையில் பார்த்த திரைப்படங்களைக் காட்டும்';

  @override
  String get rewatchIncludeShows => 'தொடர்களைச் சேர்';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'மீண்டும் பார்க்கும் வரிசையில் பார்த்த தொடர்களைக் காட்டும்';

  @override
  String get rewatchIncludeCollections => 'தொகுப்புகளைச் சேர்';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'மீண்டும் பார்க்கும் வரிசையில் பார்த்த தொகுப்புகளைக் காட்டும்';

  @override
  String get homeRowKindCollections => 'தொகுப்புகள் வரிசை';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server இலிருந்து தொகுப்புகள் வரிசை';
  }

  @override
  String get homeRowKindGenres => 'வகைகள் வரிசை';

  @override
  String get homeRowKindPlaylists => 'பிளேலிஸ்ட்கள் வரிசை';

  @override
  String get homeRowKindAudio => 'ஒலி வரிசை';

  @override
  String get stillWatchingPromptDescription =>
      'தொடர்ச்சியாக X அத்தியாயங்களுக்குப் பிறகு \'தொடர்ந்து பார்க்க\' எனக் கேட்கவும்.';

  @override
  String get audioRedetectTitle =>
      'மீண்டும் கண்டறிந்து பரிந்துரையைப் பயன்படுத்தவும்';

  @override
  String get audioRedetectSubtitle =>
      'ஒலி அமைப்பை மீண்டும் கண்டறிந்து, பரிந்துரைக்கப்பட்ட அமைப்புகளுக்கு மீட்டமைக்கவும்.';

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
