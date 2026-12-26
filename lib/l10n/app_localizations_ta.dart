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
  String get animeMarkerPending => 'நிலுவையில் உள்ளது';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'இடைமுக மொழி';

  @override
  String get systemLanguageDefault => 'சிஸ்டம் இயல்புநிலை';

  @override
  String get signIn => 'உள்நுழையவும்';

  @override
  String get signingIn => 'Signing in...';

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
  String get waitingForAuthorization => 'அங்கீகாரத்திற்காக காத்திருக்கிறது...';

  @override
  String get back => 'பின்செல்';

  @override
  String get serverUnavailable => 'சேவையகம் கிடைக்கவில்லை';

  @override
  String get loginFailed => 'உள்நுழைவு தோல்வியடைந்தது';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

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
  String get accountActive => 'செயலில்';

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
  String get avatarPickerPeople => 'மக்கள்';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'இப்போது';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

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
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'கிளாசிக்';

  @override
  String get detailScreenStyleModern => 'மாடர்ன்';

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
  String get spotlightCollectionsCard => 'தொகுப்புகள்';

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
  String get detailScreenStylePremiere => 'பிரீமியர்';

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
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'பரிந்துரை அமைப்பு';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin பரிந்துரைகள் என்ற உள்ளூர் நூலக அல்காரிதத்தையோ அல்லது ஆன்லைன் TMDb இன் ஒற்றுமை அளவீடுகளையோ பயன்படுத்தும். குறிப்பு: ஆன்லைன் பரிந்துரைகளுக்கு Seerr ஒருங்கிணைப்பு தேவை.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin பரிந்துரைகள்';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb ஒற்றுமை';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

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
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'கிளாசிக்';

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
  String get interfaceStyleAutomatic => 'தானியங்கி';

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
  String get interfaceLayoutAutomatic => 'தானியங்கி';

  @override
  String get interfaceLayoutTv => 'டி.வி';

  @override
  String get interfaceLayoutDesktop => 'டெஸ்க்டாப்';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'கிளாஸ் தரம்';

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
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'தானியங்கி';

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
  String get rendererModeAuto => 'தானியங்கி';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'பயன்பாட்டை மறுதொடக்கம் செய்யாமல் Moonfin மற்றும் Neon Pulse இடையே மாறவும்';

  @override
  String get customThemeTitle => 'தனிப்பயன் தீம்';

  @override
  String get customThemeSubtitle =>
      'தனிப்பயன் தீம்கள் Moonfin முழுவதும் காட்சிக் கூறுகளை மாற்றும். உங்கள் பாணிக்கு ஏற்ற ஒன்றைத் தேர்வுசெய்யவும்.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'கிளாசிக்';

  @override
  String get keyboardStyleGlass => 'கிளாஸ்';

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
  String get gameOrientation => 'Game orientation';

  @override
  String get gameOrientationSubtitle =>
      'Screen orientation while playing games';

  @override
  String get landscape => 'Landscape';

  @override
  String get portrait => 'Portrait';

  @override
  String get gameEmulatorSettings => 'எமுலேட்டர் அமைப்புகள்';

  @override
  String get gameNoCoreOptions =>
      'இந்தக் கோரில் மாற்றக்கூடிய விருப்பங்கள் எதுவும் இல்லை.';

  @override
  String get gameHoldToOpenMenu => 'மெனுவைத் திறக்க அழுத்திப் பிடிக்கவும்';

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
  String get seriesStatusUnreleased => 'Unreleased';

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
  String get scrollToTop => 'Scroll to top';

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
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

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
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound =>
      'இந்த ஆசிரியருக்கு புத்தகங்கள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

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
  String get additionalParts => 'Additional Parts';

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
  String get goToAlbumOrArtist => 'Go to Album or Artist';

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
    return 'Deletion operation failed with the following error: $error';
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
  String get noOtherAudioTracks => 'No other audio tracks';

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
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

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
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'நடுத்தர';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'மொபைல்';

  @override
  String get originalFileNoReencoding => 'அசல் கோப்பு, மறு-குறியீடு இல்லை';

  @override
  String get originalFilesNoReencoding => 'அசல் கோப்புகள், மறு-குறியீடு இல்லை';

  @override
  String get noEpisodesLoaded => 'எபிசோடுகள் ஏற்றப்படவில்லை';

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
  String get starring => 'STARRING';

  @override
  String get directors => 'இயக்குநர்கள்';

  @override
  String get writer => 'எழுத்தாளர்';

  @override
  String get writers => 'திரைக்கதை ஆசிரியர்கள்';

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
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'எல்லா இசையையும் கலைத்து இயக்கு';

  @override
  String get carSignInPrompt => 'உங்கள் ஃபோனில் Moonfin இல் உள்நுழையவும்';

  @override
  String get carServerUnreachable => 'உங்கள் சர்வரை அணுக முடியவில்லை';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count பதிவிறக்கங்கள்';
  }

  @override
  String get perfectMatch => 'சரியான போட்டி';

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
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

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
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'பின்னணி தகவல்';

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
  String get keyNameDelete => 'நீக்கு';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'முகப்பு';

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
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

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
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'நேரலை';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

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
  String get seriesRecordingAllEpisodes => 'எல்லா அத்தியாயங்களும்';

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
  String get cancelRecordingAction => 'பதிவை ரத்துசெய்';

  @override
  String get programSetToRecord => 'நிகழ்ச்சி பதிவு செய்ய அமைக்கப்பட்டது';

  @override
  String get recordingCancelled => 'பதிவு ரத்துசெய்யப்பட்டது';

  @override
  String get unableToCreateRecording => 'பதிவை உருவாக்க முடியவில்லை';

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
  String get watch => 'பார்';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'மூடு';

  @override
  String failedToPlayChannel(String name) {
    return '$name ஐ இயக்க முடியவில்லை';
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
    return 'Still searching $sources';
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
    return 'Episode $first-$last';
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
  String get savedMediaRead => 'படிக்கவும்';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'பெயர்';

  @override
  String get sortByDateAdded => 'Date added';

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
  String get settingsSearchHint => 'Search settings';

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
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'குறிகாட்டிகளைப் பார்த்தேன்';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'எப்போதும்';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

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
  String get loadingAnimationSizeThumbnail => 'சிறுபடம்';

  @override
  String get loadingAnimationSizeSmall => 'சிறியது';

  @override
  String get loadingAnimationSizeMedium => 'நடுத்தர';

  @override
  String get loadingAnimationSizeLarge => 'பெரியது';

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
  String get loadingAnimationPositionBouncing => 'துள்ளுவது';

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
  String get snow => 'பனி';

  @override
  String get fireworks => 'பட்டாசு';

  @override
  String get confetti => 'கான்ஃபெட்டி';

  @override
  String get fallingLeaves => 'விழும் இலைகள்';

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
  String get seasonalDensityNormal => 'இயல்பானது';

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
  String get seasonalRowCountry => 'நாடு';

  @override
  String get seasonalRowCountryAuto => 'தானியங்கி';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'மற்றவை';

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
  String get detailsBackgroundOpacity => 'Background Opacity';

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
  String get stretch => 'நீட்டவும்';

  @override
  String get refreshRateSwitching => 'புதுப்பிப்பு விகிதம் மாறுதல்';

  @override
  String get disabled => 'முடக்கப்பட்டது';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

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
  String get showDescriptionOnPause => 'இடைநிறுத்தத்தில் விளக்கத்தைக் காட்டு';

  @override
  String get dimVideoShowOverview =>
      'வீடியோவை மங்கலாக்கி, இடைநிறுத்தப்பட்டிருக்கும் போது மேலோட்ட உரையைக் காட்டு';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD பூட்டு பொத்தான்';

  @override
  String get osdLockButtonDescription =>
      'நீண்ட நேரம் அழுத்தும் வரை தொடு உள்ளீட்டைத் தடுக்கும் பூட்டு பொத்தானைக் காட்டு';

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
  String get detailMetadataStatus => 'தொடர் நிலை';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'வகைகள்';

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
  String get detailSectionGroupOther => 'மற்றவை';

  @override
  String get detailSectionLogo => 'சின்னம்';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'கோஷம்';

  @override
  String get detailSectionPoster => 'சுவரொட்டி';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'அடுத்தது';

  @override
  String get detailSectionLyrics => 'பாடல் வரிகள்';

  @override
  String get detailSectionCast => 'அலைபரப்பு';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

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
  String get detailSectionSeerrRecommendations => 'பரிந்துரைகள்';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'தோற்றங்கள்';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'சுயசரிதை';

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
  String get upcomingEpisodeToday => 'இன்று';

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
  String get moveUp => 'மேலே நகர்த்தவும்';

  @override
  String get moveDown => 'கீழே நகர்த்தவும்';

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
      'Pick the track the file marks as default before matching languages.';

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
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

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
  String get defaultToNoSubtitles => 'வசனங்கள் இல்லை என்பதற்கு இயல்புநிலை';

  @override
  String get turnOffSubtitlesByDefault => 'இயல்பாக வசன வரிகளை முடக்கவும்';

  @override
  String get subtitleSize => 'வசன அளவு';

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
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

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
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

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
      'Transcoding: Time Remaining Unavailable';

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
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'கருவிப்பட்டியில் நூலகங்களைக் காட்டு';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'நேவ்பார் லேபிள்களை எப்போதும் விரிவாக்கு';

  @override
  String get showSeerrButton => 'Seerr பட்டனைக் காட்டு';

  @override
  String get navbarOpacity => 'நவ்பார் ஒளிபுகா';

  @override
  String get navbarColor => 'நவ்பார் நிறம்';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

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
  String get libraryStyleClassic => 'கிளாசிக்';

  @override
  String get libraryStyleModern => 'மாடர்ன்';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'கிளாசிக்';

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
  String get musicLibraryStyleClassic => 'கிளாசிக்';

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
  String get peekHomeRows => 'Peek Home Rows';

  @override
  String get peekHomeRowsDescription =>
      'Show the top half of the first row along the bottom of the media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'ஆஃப்';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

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
  String get mediaBarSortDateAddedNewest => 'சேர்த்த தேதி (புதியது முதலில்)';

  @override
  String get mediaBarSortDateAddedOldest => 'சேர்த்த தேதி (பழையது முதலில்)';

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
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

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
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'சமீபத்திய மீடியா';

  @override
  String get recentlyReleased => 'சமீபத்தில் வெளியானது';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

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
  String get favoriteChannels => 'Favorite Channels';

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
  String get fullScreenRows => 'விரிவாக்கப்பட்ட முகப்பு வரிசைகள்';

  @override
  String get fullScreenRowsDescription =>
      'ஒரு திரைக்கு 1 முகப்பு வரிசை என வரம்பிடும்';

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
  String get homeRowsExternalLists => 'வெளிப்புறப் பட்டியல்கள்';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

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
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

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
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'பின்னணி';

  @override
  String get screensaverBackdropBlack => 'கருப்பு';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'நியான் பல்ஸ்';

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
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr கண்டுபிடிப்பு வரிசைகள்';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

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
  String get notificationsTitle => 'அறிவிப்புகள்';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'நூலகம்';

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
  String get notificationsRecordings => 'பதிவுகள்';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'மற்றவை';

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
  String get notificationChannelGeneral => 'பொது';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'சிக்கல்கள்';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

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
    return 'பதிவிறக்குகிறது · $percent%';
  }

  @override
  String get seerrImportingStatus => 'இறக்குமதி செய்கிறது';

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
    return '$count உருப்படிகள்';
  }

  @override
  String get seerrSettings => 'Seerr அமைப்புகள்';

  @override
  String get requestMore => 'மேலும் கோரிக்கை';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'கோரிக்கை';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'கோரிக்கையை ரத்துசெய்';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moonfin இல் விளையாடு';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return '$name கோரியுள்ளார்';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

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
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'கோரிக்கையை சமர்ப்பிக்கவும்';

  @override
  String get allSeasons => 'அனைத்து பருவங்களும்';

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
  String get adminEmbyConnect => 'Emby இணைக்கவும்';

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
  String get adminTranscodingHwaAdvanced => 'மேம்பட்டது';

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
  String get adminExternalIdTypeBook => 'புத்தகம்';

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
  String get adminImageTypeMenu => 'மெனு';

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
  String get adminMetadataFieldArtists => 'கலைஞர்கள்';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'ஆல்பம்';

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
  String get adminMetadataSectionRatings => 'மதிப்பீடுகள்';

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
  String get adminLiveTvTabRecordings => 'பதிவுகள்';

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
  String get adminLogLevelNone => 'எதுவுமில்லை';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'தோல்வி';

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
  String get adminLogWatch => 'பார்';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'கண்ணோட்டம்';

  @override
  String get adminGroupLibrary => 'நூலகம்';

  @override
  String get adminGroupPlayback => 'பின்னணி';

  @override
  String get adminGroupPeople => 'மக்கள்';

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
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'கோஷம்';

  @override
  String get adminMetadataFieldOverview => 'கண்ணோட்டம்';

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
  String get adminMetadataDisplayOrderTv => 'டி.வி';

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
  String get adminMetadataPersonKindAuthor => 'ஆசிரியர்';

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
  String get adminMetadataLockFieldName => 'பெயர்';

  @override
  String get adminMetadataLockFieldOverview => 'கண்ணோட்டம்';

  @override
  String get adminMetadataLockFieldGenres => 'வகைகள்';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'மக்கள்';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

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
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'உங்கள் தேடலுடன் எந்த செருகுநிரல்களும் பொருந்தவில்லை';

  @override
  String get adminPluginsNoneInstalled =>
      'செருகுநிரல்கள் எதுவும் நிறுவப்படவில்லை';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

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
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'ஒன்று';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'கலக்கப்பட்டது';

  @override
  String get syncPlayShuffleModeSorted => 'வரிசைப்படுத்தப்பட்டது';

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
      'Watch together with everyone who joins';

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
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'குழுக்கள் இல்லை';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay குழுவில் சேரவா?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay குழுவில் சேர்வது உங்கள் தற்போதைய பிளேபேக் வரிசையை மாற்றலாம். தொடரவா?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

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
  String get pinIncorrect => 'தவறான பின்';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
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
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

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
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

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
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'பார்த்ததாகக் குறி';

  @override
  String get contextMenuMarkUnwatched => 'பார்க்கப்படாததாகக் குறிக்கவும்';

  @override
  String get contextMenuAddToFavorites => 'பிடித்தவைகளில் சேர்க்கவும்';

  @override
  String get contextMenuRemoveFromFavorites => 'பிடித்தவையிலிருந்து அகற்று';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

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
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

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
  String get settingsHomePage => 'முகப்பு பக்கம்';

  @override
  String get settingsTwentyFourHourClock => '24 மணி நேர கடிகாரம்';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'கடிகாரம் எங்கு காட்டப்பட்டாலும் 24-மணி நேர வடிவமைப்பைப் பயன்படுத்தவும்';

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
      'வழிசெலுத்தல் பட்டியில் ஷஃபிள் பட்டனைக் காட்டு';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் வகைகள் பொத்தானைக் காட்டு';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'வழிசெலுத்தல் பட்டியில் பிடித்தவை பொத்தானைக் காட்டு';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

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
  String get emulatorCoreDownloading => 'பதிவிறக்குகிறது';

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
    return '$segment Segments';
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
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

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
      'வெளிப்புற குறிவிலக்கிக்கு பிட்ஸ்ட்ரீம் ஏசி3';

  @override
  String get settingsCinemaMode => 'சினிமா பயன்முறை';

  @override
  String get settingsCinemaModeSubtitle =>
      'முக்கிய அம்சத்திற்கு முன் டிரெய்லர்கள்/ப்ரீரோல்களை இயக்கவும்';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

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
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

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
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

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
      'Couldn\'t download this theme. Check your connection and try again.';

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
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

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
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'வைத்துக்கொள்';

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
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'முகப்பு வரிசைகள்';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'கிளாசிக் ஒவ்வொரு வரிசைக்கும் படவகை மற்றும் தகவல் மேலடுக்கைத் தக்கவைக்கும். மாடர்ன் போர்ட்ரெய்ட்-டு-பேக்டிராப் வரிசைகளைப் பயன்படுத்தும்.';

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
  String get homeRowOptions => 'விருப்பங்கள்';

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
      'Sort Favorites rows in ascending or descending order.';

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
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'வகை வரிசை உருப்படிகள்';

  @override
  String get genresRowItemsDescription =>
      'வகை வரிசைகளில் திரைப்படங்கள், தொடர்கள் அல்லது இரண்டையும் காட்டும்.';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin பரிந்துரைகள்';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb ஒற்றுமை';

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
  String get selectAllStudios => 'அனைத்தையும் தேர்ந்தெடுக்கவும்';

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
  String get filtersHeader => 'வடிப்பான்கள்';

  @override
  String get showHeader => 'Show';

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
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
  String get externalRowSortName => 'பெயர்';

  @override
  String get externalRowSortReleaseDate => 'வெளியீட்டு தேதி';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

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
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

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
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV இல் தேர்ந்தெடுத்த வெளிப்புற ஆப்பில் வீடியோ இயக்கத்தைத் திறக்கும்.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'தானியங்கி வரிசைப்படுத்தல்';

  @override
  String get preferSdhSubtitles => 'SDH வசன வரிகளை விரும்பு';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'தானாகத் தேர்ந்தெடுக்கும்போது SDH/CC வசன வரி தடங்களுக்கு முன்னுரிமை அளிக்கும்.';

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
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'குழுவுடன் பார்';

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
  String get watchPartyType => 'வகை';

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
  String get disk => 'வட்டு';

  @override
  String get openInBrowser => 'உலாவியில் திற';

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
    return '+$count மேலும்';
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
  String get achievementsDailyQuests => 'தினசரி';

  @override
  String get achievementsWeeklyQuests => 'வாரந்தோறும்';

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
  String get achievementsAppearance => 'தோற்றம்';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'தலைப்புகள்';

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
  String get achievementsStatsWatched => 'பார்த்தவை';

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
  String get achievementsStatUsers => 'பயனர்கள்';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'செயல்பாடு';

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
  String get friendsDecline => 'நிராகரி';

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
  String get chatGroupName => 'குழுவின் பெயர்';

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
  String get chatAdmin => 'நிர்வாகி';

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
  String get chatLeave => 'குழுவிலிருந்து வெளியேறு';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'குழுவை உருவாக்கவும்';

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
  String get audiobookFullTimeline => 'Full Timeline';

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
    return 'Date Added: $date';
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
  String get sortAlphabetical => 'அகர வரிசை';

  @override
  String get sortReleaseAscending => 'வெளியீட்டு வரிசை (ஏறுவரிசை)';

  @override
  String get sortReleaseDescending => 'வெளியீட்டு வரிசை (இறங்குவரிசை)';

  @override
  String get sortCustomDragDrop => 'தனிப்பயன் (இழுத்து விடு)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'பிளேலிஸ்ட் வரிசை விருப்பங்கள்';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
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
  String get playlistTypeVideo => 'வீடியோ';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'ஆடியோ புத்தகம்';

  @override
  String get playlistTypeBook => 'புத்தகம்';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'ஆடியோ பிளேலிஸ்ட்கள்';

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
  String get filterTrailers => 'டிரெய்லர்கள்';

  @override
  String get filterExtras => 'கூடுதல் அம்சங்கள்';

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
  String get seerrOriginalLanguage => 'அசல் மொழி';

  @override
  String get seerrRuntime => 'இயக்க நேரம்';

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
  String get setupStyleClassic => 'கிளாசிக்';

  @override
  String get setupStyleModern => 'மாடர்ன்';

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
  String get setupStylePremiere => 'பிரீமியர்';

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
  String get autoDownloadKeepAll => 'அனைத்து';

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
  String get autoDownloadDeleteNever => 'ஒருபோதும் இல்லை';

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
  String get downloadNotificationRunning => 'பதிவிறக்குகிறது';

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
  String get animationSpeedMedium => 'நடுத்தர';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'ஆஃப்';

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
  String get bottomNavbarTabsAutomatic => 'தானியங்கி';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'கிடைக்கும்';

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
  String get integrations => 'ஒருங்கிணைப்புகள்';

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
  String get settingsAdvancedSection => 'மேம்பட்டது';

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
  String get playlistSortReleaseDate => 'வெளியீட்டு தேதி';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'இயக்க நேரம்';

  @override
  String get playlistSortLastPlayed => 'கடைசியாக விளையாடியது';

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
  String get librarySortAlbum => 'ஆல்பம்';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'வகை';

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
  String get detailsBackdropFit => 'பொருத்தம்';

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
  String get recordPromptNow => 'இப்போது';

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
  String get siloApproveSignInApprove => 'ஒப்புதல்';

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
  String get calendarSettingsView => 'காண்க';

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
  String get calendarSettingsSpecials => 'சிறப்புகள்';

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
  String get calendarSettingsColorByType => 'வகை';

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
  String get calendarSettingsActions => 'செயல்கள்';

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
  String get afterHoursPlay => 'இயக்கு';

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
  String get afterHoursStart => 'தொடக்கம்';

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
  String get afterHoursCastStatic => 'நிலையானது';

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
  String get topNavbarStyleClassic => 'கிளாசிக்';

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
  String get sidebarStyleClassic => 'கிளாசிக்';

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
  String get sharedKeep => 'வைத்துக்கொள்';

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
  String get originalTitleModeOff => 'ஆஃப்';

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
  String get readerThemeOriginal => 'அசல்';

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
  String get readerFontMono => 'மோனோ';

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
  String get readerFontBook => 'புத்தகம்';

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
