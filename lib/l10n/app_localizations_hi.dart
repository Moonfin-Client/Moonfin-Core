// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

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
  String get animeMarkerPending => 'लंबित';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'इंटरफ़ेस भाषा';

  @override
  String get systemLanguageDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get signIn => 'दाखिल करना';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'खाली';

  @override
  String connectingToServer(String serverName) {
    return '$serverName से कनेक्ट हो रहा है';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'पासवर्ड';

  @override
  String get username => 'उपयोगकर्ता नाम';

  @override
  String get email => 'ईमेल';

  @override
  String get quickConnectInstruction =>
      'इस कोड को अपने सर्वर के वेब डैशबोर्ड पर दर्ज करें:';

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
  String get waitingForAuthorization => 'प्राधिकरण के लिए इंतजार करो...';

  @override
  String get back => 'वापस';

  @override
  String get serverUnavailable => 'सर्वर अनुपलब्ध है';

  @override
  String get loginFailed => 'लॉगिन विफल';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect उपलब्ध नहीं: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect उपलब्ध नहीं ($status): $detail';
  }

  @override
  String get whosWatching => 'कौन देख रहा है?';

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
  String get accountActive => 'सक्रिय';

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
  String get avatarPickerPeople => 'लोग';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'अब';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'उपयोगकर्ता जोड़ें';

  @override
  String get selectServer => 'सर्वर का चयन करें';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin वर्शन $version';
  }

  @override
  String get savedServers => 'सहेजे गए सर्वर';

  @override
  String get discoveredServers => 'खोजे गए सर्वर';

  @override
  String get noneFound => 'कोई नहीं मिला';

  @override
  String get unableToConnectToServer => 'सर्वर से कनेक्ट करने में असमर्थ है';

  @override
  String get addServer => 'सर्वर जोड़ें';

  @override
  String get embyConnect => 'Emby कनेक्ट करें';

  @override
  String get removeServer => 'सर्वर हटाएँ';

  @override
  String removeServerConfirmation(String serverName) {
    return '\"$serverName\" को अपने सर्वर से हटाएँ?';
  }

  @override
  String get cancel => 'रद्द करना';

  @override
  String get remove => 'हटाएँ';

  @override
  String get connectToServer => 'सर्वर से कनेक्ट करें';

  @override
  String get serverAddress => 'सर्वर पता';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'जोड़ना';

  @override
  String get secureStorageUnavailable => 'सुरक्षित भंडारण अनुपलब्ध';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin आपके सिस्टम कीरिंग तक नहीं पहुंच सका। लॉगिन जारी रह सकता है, लेकिन कीरिंग अनलॉक होने तक सुरक्षित टोकन संग्रहण अनुपलब्ध हो सकता है।';

  @override
  String get ok => 'ठीक है';

  @override
  String get settingsAppearanceTheme => 'ऐप थीम';

  @override
  String get detailScreenStyle => 'विवरण स्क्रीन शैली';

  @override
  String get detailScreenStyleSubtitle =>
      'क्लासिक मूल, केंद्र में सजा moonfin लेआउट है। मॉडर्न एक रिस्पॉन्सिव सिनेमैटिक लेआउट है।';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'क्लासिक';

  @override
  String get detailScreenStyleModern => 'मॉडर्न';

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
  String get spotlightCollectionsCard => 'संग्रह';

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
  String get detailScreenStylePremiere => 'प्रीमियर';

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
  String get expandedTabs => 'विस्तृत टैब';

  @override
  String get expandedTabsSubtitle =>
      'टैब ब्राउज़ करते समय टैब की सामग्री अपने आप दिखाएँ। हर टैब को खुद खोलने और बंद करने के लिए इसे बंद करें।';

  @override
  String get showTechnicalDetails => 'तकनीकी विवरण दिखाएँ?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'बैनर सारांश में कोडेक, रिज़ॉल्यूशन और स्ट्रीम जानकारी दिखाएँ';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'अनुशंसा सिस्टम';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends का लोकल-लाइब्रेरी एल्गोरिदम या ऑनलाइन TMDb की समानता मेट्रिक्स इस्तेमाल करें। ध्यान दें: ऑनलाइन अनुशंसाओं के लिए Seerr इंटीग्रेशन ज़रूरी है।';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb समानता';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'पैरेंटल रेटिंग सीमा लागू करें?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moonfin Recommends के सुझावों को लक्षित मीडिया की पैरेंटल रेटिंग के अनुसार सीमित करें';

  @override
  String get interfaceStyle => 'इंटरफ़ेस शैली';

  @override
  String get interfaceStyleSubtitle =>
      'स्वचालित आपके डिवाइस के अनुसार चलता है। कोई खास लुक चाहिए तो Apple या Material चुनें।';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'क्लासिक';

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
  String get interfaceStyleAutomatic => 'स्वचालित';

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
  String get interfaceLayoutAutomatic => 'स्वचालित';

  @override
  String get interfaceLayoutTv => 'टीवी';

  @override
  String get interfaceLayoutDesktop => 'डेस्कटॉप';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Glass क्वालिटी';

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
      'ऑटो इस डिवाइस के लिए सबसे अच्छा Glass इफ़ेक्ट चुनता है। फ़ुल असली ब्लर लागू करता है; रिड्यूस्ड हल्का Glass इस्तेमाल करता है जो GPU पावर बचाता है।';

  @override
  String get glassQualityAuto => 'ऑटो';

  @override
  String get glassQualityFull => 'फ़ुल';

  @override
  String get glassQualityReduced => 'रिड्यूस्ड';

  @override
  String get performanceMode => 'प्रदर्शन';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'ऑटो';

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
  String get rendererModeAuto => 'ऑटो';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'ऐप को पुनरारंभ किए बिना Moonfin और Neon Pulse के बीच स्विच करें';

  @override
  String get customThemeTitle => 'कस्टम थीम';

  @override
  String get customThemeSubtitle =>
      'कस्टम थीम पूरे Moonfin में विज़ुअल एलिमेंट बदल देती हैं। अपनी पसंद के अनुसार इनमें से कोई विकल्प चुनें।';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'क्लासिक';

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
      'वर्तमान Moonfin देखो आप सभी को पसंद आ गया है';

  @override
  String get themeNeonPulse => 'नियॉन पल्स';

  @override
  String get themeNeonPulseSubtitle =>
      'मैजेंटा चमक, सियान टेक्स्ट और मजबूत क्रोम कंट्रास्ट के साथ सिंथवेव स्टाइल';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'लिक्विड-ग्लास स्टाइलिंग, बहते ग्रेडिएंट बैकड्रॉप, फ़्रॉस्टेड सतहों और Apple-ब्लू एक्सेंट के साथ';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'रेट्रो पिक्सेल-आर्ट स्टाइलिंग, चंकी पैलेट, ब्लॉकी बॉर्डर, गहरे ड्रॉप-शैडो और पिक्सेल फ़ॉन्ट के साथ';

  @override
  String get embyConnectSignInSubtitle =>
      'Emby कनेक्ट या चयनित सर्वर से संपर्क करते समय नेटवर्क त्रुटि';

  @override
  String get emailOrUsername => 'ईमेल या उपयोगकर्ता का नाम';

  @override
  String get selectAServer => 'एक सर्वर चुनें';

  @override
  String get tryAgain => 'पुनः प्रयास करें';

  @override
  String get noLinkedServers => 'इस Emby कनेक्ट खाते से कोई सर्वर लिंक नहीं है';

  @override
  String get invalidEmbyConnectCredentials =>
      'अमान्य Emby क्रेडेंशियल कनेक्ट करें';

  @override
  String get invalidEmbyConnectLogin =>
      'अमान्य Emby उपयोगकर्ता नाम या पासवर्ड कनेक्ट करें';

  @override
  String get embyConnectExchangeNotSupported =>
      'सर्वर Emby कनेक्ट एक्सचेंज का समर्थन नहीं करता है';

  @override
  String get embyConnectNetworkError =>
      'Emby कनेक्ट या चयनित सर्वर से संपर्क करते समय नेटवर्क त्रुटि';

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
  String get loadingLinkedServers => 'लिंक किए गए सर्वर लोड हो रहे हैं...';

  @override
  String get connectingToServerEllipsis => 'सर्वर से कनेक्ट हो रहा है...';

  @override
  String get noReachableAddress => 'कोई पहुंच योग्य पता नहीं दिया गया';

  @override
  String get invalidServerExchangeResponse =>
      'सर्वर एक्सचेंज एंडपॉइंट से अमान्य प्रतिक्रिया';

  @override
  String unableToConnectTo(String target) {
    return '$target से कनेक्ट नहीं हो सका';
  }

  @override
  String get exitApp => 'Moonfin से बाहर निकलें?';

  @override
  String get exitAppConfirmation =>
      'क्या आप निश्चित हैं आपकी बाहर निकलने की इच्छा है?';

  @override
  String get exit => 'बाहर निकलना';

  @override
  String get gameMenu => 'मेन्यू';

  @override
  String get gamePaused => 'पॉज़ किया गया';

  @override
  String get gameSaveState => 'स्टेट सेव करें';

  @override
  String get games => 'गेम्स';

  @override
  String get gameLoadState => 'स्टेट लोड करें';

  @override
  String get gameFastForward => 'फ़ास्ट-फ़ॉरवर्ड';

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
  String get gameEmulatorSettings => 'एमुलेटर सेटिंग्स';

  @override
  String get gameNoCoreOptions =>
      'इस कोर में कोई एडजस्ट करने लायक विकल्प नहीं है।';

  @override
  String get gameHoldToOpenMenu => 'मेन्यू खोलने के लिए दबाए रखें';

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
      'इस डिवाइस पर अभी गेम खेलना समर्थित नहीं है।';

  @override
  String get noHomeRowsLoaded => 'कोई होम रो लोड नहीं किया जा सका';

  @override
  String get noHomeRowsHint =>
      'सक्रिय होम अनुभागों को ताज़ा करने या कम करने का प्रयास करें।';

  @override
  String get retryHomeRows => 'होम पंक्तियाँ पुनः प्रयास करें';

  @override
  String get guide => 'मार्गदर्शक';

  @override
  String get recordings => 'रिकॉर्डिंग';

  @override
  String get schedule => 'अनुसूची';

  @override
  String get series => 'सीरीज़';

  @override
  String get noItemsFound => 'कोई आइटम नहीं मिला';

  @override
  String get home => 'होम';

  @override
  String get browseAll => 'सभी ब्राउज़ करें';

  @override
  String get genres => 'शैलियां';

  @override
  String get collectionPlaceholder => 'संग्रह आइटम यहां दिखाई देंगे';

  @override
  String get browseByLetter => 'पत्र द्वारा ब्राउज़ करें';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'यहां वर्णमाला क्रम में ब्राउज़ दिखाई देगा';

  @override
  String get suggestions => 'सुझाव';

  @override
  String get suggestionsPlaceholder => 'सुझाए गए आइटम यहां दिखाई देंगे';

  @override
  String get failedToLoadLibraries => 'लाइब्रेरीज़ लोड करने में विफल';

  @override
  String get noLibrariesFound => 'कोई लाइब्रेरी नहीं मिली';

  @override
  String get library => 'लाइब्रेरी';

  @override
  String get displaySettings => 'प्रदर्शन सेटिंग्स';

  @override
  String get allGenres => 'सभी शैलियाँ';

  @override
  String get noGenresFound => 'कोई शैलियाँ नहीं मिलीं';

  @override
  String failedToLoadFolderError(String error) {
    return 'फ़ोल्डर लोड नहीं हो सका: $error';
  }

  @override
  String get thisFolderIsEmpty => 'यह फ़ोल्डर खाली है';

  @override
  String itemCountLabel(int count) {
    return '$count आइटम';
  }

  @override
  String get failedToLoadFavorites => 'पसंदीदा लोड करने में विफल';

  @override
  String get retry => 'पुन: प्रयास करें';

  @override
  String get noFavoritesYet => 'अभी तक कोई पसंदीदा नहीं';

  @override
  String get favorites => 'पसंदीदा';

  @override
  String totalCountItems(int count) {
    return '$count आइटम';
  }

  @override
  String get continuing => 'सतत';

  @override
  String get ended => 'समाप्त';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'क्रमबद्ध एवं फ़िल्टर करें';

  @override
  String get type => 'प्रकार';

  @override
  String get sortBy => 'इसके अनुसार क्रमबद्ध करें';

  @override
  String get display => 'प्रदर्शन';

  @override
  String get imageType => 'छवि प्रकार';

  @override
  String get posterSize => 'पोस्टर का आकार';

  @override
  String get small => 'छोटा';

  @override
  String get medium => 'मध्यम';

  @override
  String get large => 'बड़ा';

  @override
  String get extraLarge => 'एक्स्ट्रा लार्ज';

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
    return '$name — शैलियाँ';
  }

  @override
  String get views => 'दृश्य';

  @override
  String get albums => 'एलबम';

  @override
  String get albumArtists => 'एल्बम कलाकार';

  @override
  String get artists => 'कलाकार';

  @override
  String get bookmarks => 'बुकमार्क';

  @override
  String get noSavedBookmarks =>
      'इस शीर्षक के लिए अभी तक कोई सहेजा गया बुकमार्क नहीं है.';

  @override
  String get openBook => 'किताब खोलें';

  @override
  String get chapter => 'अध्याय';

  @override
  String get page => 'पेज';

  @override
  String get bookmark => 'बुकमार्क';

  @override
  String get justNow => 'बस अब';

  @override
  String minutesAgo(int count) {
    return '$countमि पहले';
  }

  @override
  String hoursAgo(int count) {
    return '$countघं पहले';
  }

  @override
  String daysAgo(int count) {
    return '$countदि पहले';
  }

  @override
  String get discoverySubjects => 'खोज विषय';

  @override
  String get apply => 'लागू करें';

  @override
  String get openLink => 'खुला लिंक';

  @override
  String get scanWithYourPhone => 'अपने फ़ोन से स्कैन करें';

  @override
  String get audiobookGenres => 'ऑडियोबुक शैलियाँ';

  @override
  String get scrollLeft => 'बाएँ स्क्रॉल करें';

  @override
  String get scrollRight => 'दाईं ओर स्क्रॉल करें';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'अभी इस शैली को लोड नहीं किया जा सका.';

  @override
  String get continueReading => 'जारी रखें पढ़ रहे हैं';

  @override
  String get savedHighlights => 'सहेजे गए हाइलाइट्स';

  @override
  String get continueListening => 'सुनना जारी रखें';

  @override
  String get listen => 'सुनना';

  @override
  String get resume => 'जारी रखें';

  @override
  String get failedToLoadLibrary => 'लाइब्रेरी लोड करने में विफल';

  @override
  String get popularNow => 'अब लोकप्रिय';

  @override
  String get savedForLater => 'बाद के लिए सहेजा गया';

  @override
  String get topListens => 'शीर्ष श्रोता';

  @override
  String get unreadDiscoveries => 'अपठित खोजें';

  @override
  String get pickUpAgain => 'फिर से उठाओ';

  @override
  String get bookHighlightsDescription =>
      'हाइलाइट्स, पसंदीदा या पढ़ने की प्रगति वाली आपकी किताबें।';

  @override
  String get handPickedFromLibrary => 'आपकी लाइब्रेरी से हाथ से चुना गया।';

  @override
  String get handPickedFromListeningQueue =>
      'आपकी सुनने वाली कतार से हाथ से चुना गया।';

  @override
  String get booksWithHighlights =>
      'हाइलाइट्स, पसंदीदा या पढ़ने की प्रगति वाली किताबें।';

  @override
  String get jumpBackNarration => 'अपनी जगह की तलाश किए बिना कथन में वापस आएँ।';

  @override
  String get unreadBooksReady =>
      'अपठित पुस्तकें अगले शांत घंटे के लिए तैयार हैं।';

  @override
  String get quickAccessFavorites =>
      'जिन पुस्तकों पर आप बार-बार आते हैं उन तक त्वरित पहुंच।';

  @override
  String get searchAudiobooks => 'ऑडियोबुक खोजें';

  @override
  String get searchYourLibrary => 'अपनी लाइब्रेरी खोजें';

  @override
  String get pickUpStory => 'कहानी वहीं से शुरू करें जहां आपने छोड़ी थी';

  @override
  String get savedPlacesChapters => 'आपके सहेजे गए स्थान और अधूरे अध्याय';

  @override
  String authorsCount(int count) {
    return '$count लेखक';
  }

  @override
  String genresCount(int count) {
    return '$count शैलियाँ';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% पूरा';
  }

  @override
  String get readyWhenYouAre => 'तैयार जब आप हैं';

  @override
  String get details => 'विवरण';

  @override
  String get listeningRoom => 'श्रवण कक्ष';

  @override
  String get bookmarksAndProgress => 'बुकमार्क और प्रगति';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'पढ़ने को प्राथमिकता देकर सजाए गए $count टाइटल।';
  }

  @override
  String get titles => 'टाइटल';

  @override
  String get allTitles => 'सभी शीर्षक';

  @override
  String get authors => 'लेखक';

  @override
  String get browseByAuthor => 'लेखक द्वारा ब्राउज़ करें';

  @override
  String get browseByGenre => 'शैली के अनुसार ब्राउज़ करें';

  @override
  String get discover => 'खोज करना';

  @override
  String get noBookmarkedItems => 'अभी तक कोई बुकमार्क किया गया आइटम नहीं';

  @override
  String get nothingMatchesSection =>
      'अभी तक इस अनुभाग से कुछ भी मेल नहीं खाता है. कोई अन्य टैब आज़माएँ या लाइब्रेरी सिंक समाप्त होने के बाद वापस आएँ।';

  @override
  String get audiobooks => 'ऑडियो पुस्तकें';

  @override
  String noLabelFound(String label) {
    return 'कोई $label नहीं मिला';
  }

  @override
  String get folder => 'फ़ोल्डर';

  @override
  String get filters => 'फिल्टर';

  @override
  String get readingStatus => 'पढ़ने की स्थिति';

  @override
  String get playedStatus => 'खेला स्थिति';

  @override
  String get readStatus => 'पढ़ना';

  @override
  String get watched => 'देखा गया';

  @override
  String get unread => 'अपठित ग';

  @override
  String get unwatched => 'नहीं देखा गया';

  @override
  String get seriesStatus => 'शृंखला स्थिति';

  @override
  String get allLibraries => 'सभी पुस्तकालय';

  @override
  String get books => 'किताबें';

  @override
  String get latestBooks => 'नवीनतम किताबें';

  @override
  String get latestAudiobooks => 'नवीनतम ऑडियोबुक';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count किताबें',
      one: '1 किताब',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'किताब';

  @override
  String get bookFormatAudiobook => 'ऑडियोबुक';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'इस लेखक के लिए कोई पुस्तक नहीं मिली.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% पढ़ा';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time बाकी';
  }

  @override
  String get bookHeroRead => 'पढ़ें';

  @override
  String get bookHeroListen => 'सुनें';

  @override
  String get author => 'लेखक';

  @override
  String get unknownAuthor => 'अज्ञात लेखक';

  @override
  String get uncategorized => 'अवर्गीकृत';

  @override
  String get overview => 'सिंहावलोकन';

  @override
  String get noLibrivoxDescription =>
      'इस शीर्षक के लिए LibriVox द्वारा अभी तक कोई विवरण उपलब्ध नहीं कराया गया है।';

  @override
  String get readers => 'पाठकों';

  @override
  String get openLinks => 'लिंक खोलें';

  @override
  String get librivoxPage => 'LibriVox पेज';

  @override
  String get internetArchive => 'इंटरनेट पुरालेख';

  @override
  String get rssFeed => 'आरएसएस फीड';

  @override
  String get downloadZip => 'ज़िप डाउनलोड करें';

  @override
  String sectionCountLabel(int count) {
    return '$count सेक्शन';
  }

  @override
  String firstPublished(int year) {
    return 'पहली बार प्रकाशित $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'इस शीर्षक के लिए Open Library से अभी तक कोई अवलोकन उपलब्ध नहीं है।';

  @override
  String get subjects => 'विषयों';

  @override
  String get all => 'सभी';

  @override
  String booksCount(int count) {
    return '$count किताबें';
  }

  @override
  String get couldNotLoadSubject => 'इस विषय को अभी लोड नहीं किया जा सका.';

  @override
  String get audiobookDetails => 'ऑडियोबुक विवरण';

  @override
  String authorsCountTitle(int count) {
    return '$count लेखक';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऑडियोबुक',
      one: '1 ऑडियोबुक',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ट्रैक सूची';

  @override
  String get itemListPlaceholder => 'आइटम सूची यहां दिखाई देगी';

  @override
  String get failedToLoad => 'लोड करने में विफल';

  @override
  String get delete => 'मिटाएँ';

  @override
  String get save => 'सहेजें';

  @override
  String get moreLikeThis => 'इसे और भी पसंद करें';

  @override
  String get castAndCrew => 'कलाकार समूह';

  @override
  String get collection => 'संग्रह';

  @override
  String get episodes => 'एपिसोड';

  @override
  String get nextUp => 'अगला ऊपर';

  @override
  String get seasons => 'सीज़न';

  @override
  String get chapters => 'अध्याय';

  @override
  String get features => 'विशेषताएँ';

  @override
  String get movies => 'चलचित्र';

  @override
  String get musicVideos => 'म्यूज़िक वीडियो';

  @override
  String get other => 'अन्य';

  @override
  String get discography => 'डिस्कोग्राफी';

  @override
  String get similarArtists => 'समान कलाकार';

  @override
  String get tableOfContents => 'विषयसूची';

  @override
  String get tracklist => 'ट्रैकलिस्ट';

  @override
  String discNumber(int number) {
    return 'डिस्क $number';
  }

  @override
  String get biography => 'जीवनी';

  @override
  String get authorDetails => 'लेखक विवरण';

  @override
  String get noOverviewAvailable =>
      'इस शीर्षक के लिए अभी तक कोई अवलोकन उपलब्ध नहीं है.';

  @override
  String get noBiographyAvailable => 'इस लेखक की कोई जीवनी उपलब्ध नहीं है.';

  @override
  String get unableToLoadAuthorDetails => 'अभी लेखक विवरण लोड करने में असमर्थ.';

  @override
  String published(int year) {
    return 'प्रकाशित $year';
  }

  @override
  String get publicationDateUnknown => 'प्रकाशन तिथि अज्ञात';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सीज़न',
      one: '1 सीज़न',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time पर खत्म';
  }

  @override
  String get items => 'आइटम';

  @override
  String get extras => 'एक्स्ट्रा';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'बिहाइंड द सीन्स';

  @override
  String get deletedScenes => 'डिलीट किए गए सीन';

  @override
  String get featurettes => 'फ़ीचरेट';

  @override
  String get interviews => 'इंटरव्यू';

  @override
  String get scenes => 'सीन';

  @override
  String get shorts => 'शॉर्ट्स';

  @override
  String get trailers => 'ट्रेलर';

  @override
  String timeRemaining(String time) {
    return '$time बाकी';
  }

  @override
  String endsIn(String time) {
    return '$time में खत्म';
  }

  @override
  String get view => 'देखना';

  @override
  String get resumeReading => 'पढ़ना फिर से शुरू करें';

  @override
  String get read => 'पढ़ना';

  @override
  String resumeFrom(String position) {
    return '$position से जारी रखें';
  }

  @override
  String get play => 'चलाएँ';

  @override
  String get startOver => 'प्रारंभ करें';

  @override
  String get restart => 'पुनः आरंभ करें';

  @override
  String get readOffline => 'ऑफ़लाइन पढ़ें';

  @override
  String get playOffline => 'ऑफ़लाइन खेले';

  @override
  String get audio => 'ऑडियो';

  @override
  String get subtitles => 'उपशीर्षक';

  @override
  String get version => 'संस्करण';

  @override
  String get cast => 'कास्ट करें';

  @override
  String get castMembers => 'कास्ट करें';

  @override
  String get trailer => 'ट्रेलर';

  @override
  String get finished => 'खत्म';

  @override
  String get favorited => 'पसंदीदा';

  @override
  String get favorite => 'पसंदीदा';

  @override
  String get playlist => 'प्लेलिस्ट';

  @override
  String get downloaded => 'डाउनलोड';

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
  String get downloadAll => 'सभी डाउनलोड करें';

  @override
  String get download => 'डाउनलोड करना';

  @override
  String get deleteDownloaded => 'डाउनलोड हटाएँ';

  @override
  String get goToSeries => 'श्रृंखला पर जाएँ';

  @override
  String get goToAlbum => 'एल्बम पर जाएँ';

  @override
  String get goToArtist => 'कलाकार के पास जाएँ';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'मेटाडेटा संपादित करें';

  @override
  String get less => 'कम';

  @override
  String get more => 'अधिक';

  @override
  String get deleteItem => 'आइटम हटाएँ';

  @override
  String get deletePlaylist => 'प्लेलिस्ट हटाएँ';

  @override
  String get deletePlaylistMessage => 'सर्वर से यह प्लेलिस्ट हटाएं?';

  @override
  String get deleteItemMessage => 'सर्वर से यह आइटम हटाएं?';

  @override
  String get failedToDeletePlaylist => 'प्लेलिस्ट हटाने में विफल';

  @override
  String get failedToDeleteItem => 'आइटम हटाने में विफल';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'प्लेलिस्ट का नाम बदलें';

  @override
  String get playlistName => 'प्लेलिस्ट का नाम';

  @override
  String get deleteDownloadedAlbum => 'डाउनलोड किया गया एल्बम हटाएँ';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" के डाउनलोड किए गए ट्रैक हटाएँ?';
  }

  @override
  String get downloadedTracksDeleted => 'डाउनलोड किए गए ट्रैक हटा दिए गए';

  @override
  String get downloadedTracksDeleteFailed =>
      'कुछ डाउनलोड किए गए ट्रैक हटाए नहीं जा सके';

  @override
  String get noTracksLoaded => 'कोई ट्रैक लोड नहीं किया गया';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'कोई $itemLabel लोड नहीं हुआ';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title डाउनलोड हो रहा है ($count आइटम)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'क्या आप वाकई \"$name\" को सर्वर से हटाना चाहते हैं? यह क्रिया वापस नहीं ली जा सकती।';
  }

  @override
  String get itemDeleted => 'आइटम हटा दिया गया';

  @override
  String get noPlayableTrailerFound => 'कोई चलाने योग्य ट्रेलर नहीं मिला.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'असमर्थित किताब फ़ॉर्मैट: .$extension';
  }

  @override
  String get audioTrack => 'ऑडियो ट्रैक';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'उपशीर्षक ट्रैक';

  @override
  String get none => 'कोई नहीं';

  @override
  String get downloadSubtitlesLabel => 'उपशीर्षक डाउनलोड करें...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles प्लगइन का उपयोग करके खोजें';

  @override
  String get downloadSubtitles => 'उपशीर्षक डाउनलोड करें';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'चयनित उपशीर्षक अमान्य है.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'सबटाइटल डाउनलोड होकर चुना गया: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'उपशीर्षक डाउनलोड किया गया. Jellyfin आइटम को रीफ्रेश करते समय इसे प्रदर्शित होने में कुछ समय लग सकता है।';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language के लिए कोई रिमोट सबटाइटल नहीं मिला।';
  }

  @override
  String get selectVersion => 'संस्करण चुनें';

  @override
  String versionNumber(int number) {
    return 'वर्शन $number';
  }

  @override
  String get downloadAllQuality => 'सभी डाउनलोड करें - गुणवत्ता';

  @override
  String get downloadQuality => 'गुणवत्ता डाउनलोड करें';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'मध्यम';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'गतिमान';

  @override
  String get originalFileNoReencoding => 'मूल फ़ाइल, कोई पुनः एन्कोडिंग नहीं';

  @override
  String get originalFilesNoReencoding =>
      'मूल फ़ाइलें, कोई पुनः एन्कोडिंग नहीं';

  @override
  String get noEpisodesLoaded => 'कोई एपिसोड लोड नहीं किया गया';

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
    return '$name डाउनलोड हो रहा है ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'डाउनलोड की गई फ़ाइलें हटाएँ';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel की लोकल फ़ाइलें हटाएँ?\n\nइससे स्टोरेज खाली होगा। आप बाद में फिर से डाउनलोड कर सकते हैं।';
  }

  @override
  String get downloadedFilesDeleted => 'डाउनलोड की गई फ़ाइलें हटा दी गईं';

  @override
  String get failedToDeleteFiles => 'फ़ाइलें हटाने में विफल';

  @override
  String get deleteFiles => 'फाइलों को नष्ट';

  @override
  String get director => 'निदेशक';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'निर्देशक';

  @override
  String get writer => 'लेखक';

  @override
  String get writers => 'लेखक';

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
  String get studio => 'स्टूडियो';

  @override
  String studioMoreCount(int count) {
    return '+$count और';
  }

  @override
  String totalEpisodes(int count) {
    return '$count एपिसोड';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'एपिसोड $number';
  }

  @override
  String chapterNumber(int number) {
    return 'अध्याय $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ट्रैक',
      one: '1 ट्रैक',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अध्याय',
      one: '1 अध्याय',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'जन्म $date';
  }

  @override
  String died(String date) {
    return 'निधन $date';
  }

  @override
  String age(int age) {
    return 'उम्र $age';
  }

  @override
  String get showLess => 'कम दिखाएँ';

  @override
  String get readMore => 'और पढ़ें';

  @override
  String get shuffle => 'शफ़ल';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'सारा संगीत शफ़ल करें';

  @override
  String get carSignInPrompt => 'अपने फ़ोन पर Moonfin में साइन इन करें';

  @override
  String get carServerUnreachable => 'आपका सर्वर नहीं मिल रहा';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count डाउनलोड';
  }

  @override
  String get perfectMatch => 'बहतरीन मैच';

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
  String get mono => 'मोनो';

  @override
  String get stereo => 'स्टीरियो';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'रिमोट सबटाइटल $action के लिए इस उपयोगकर्ता को Jellyfin की सबटाइटल प्रबंधन अनुमति चाहिए।';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'रिमोट सबटाइटल $action के लिए यह आइटम सर्वर पर नहीं मिला।';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'रिमोट सबटाइटल $action विफल: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'रिमोट सबटाइटल $action विफल (HTTP $status)।';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'रिमोट सबटाइटल $action करने में विफल।';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" के सभी डाउनलोड किए गए एपिसोड';
  }

  @override
  String get deleteSeasonFiles => 'इस सीज़न में सभी डाउनलोड किए गए एपिसोड';

  @override
  String get stillWatching => 'अभी भी देख रहे हैं?';

  @override
  String get unableToLoadTrailerStream => 'ट्रेलर स्ट्रीम लोड करने में असमर्थ.';

  @override
  String get trailerTimedOut => 'लोड करते समय ट्रेलर का समय समाप्त हो गया।';

  @override
  String get playbackFailedForTrailer => 'इस ट्रेलर के लिए प्लेबैक विफल रहा.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ऑफ़लाइन प्लेबैक के दौरान कास्टिंग अनुपलब्ध है.';

  @override
  String castActionFailed(String label, String error) {
    return '$label क्रिया विफल: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'कास्ट वॉल्यूम सेट नहीं हो सका: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label नियंत्रण';
  }

  @override
  String get deviceVolume => 'डिवाइस वॉल्यूम';

  @override
  String get unavailable => 'अनुपलब्ध';

  @override
  String get pause => 'पॉज़ करें';

  @override
  String get syncPosition => 'सिंक स्थिति';

  @override
  String stopCast(String label) {
    return '$label रोकें';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'कतार खाली है';

  @override
  String trackNumber(int number) {
    return 'ट्रैक $number';
  }

  @override
  String get remotePlayback => 'रिमोट प्लेबैक';

  @override
  String get castingToGoogleCast => 'Google Cast पर कास्टिंग';

  @override
  String get castingViaAirPlay => 'AirPlay के माध्यम से कास्टिंग';

  @override
  String get castingViaDlna => 'DLNA के माध्यम से कास्टिंग';

  @override
  String secondsCount(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get longPressToUnlock => 'अनलॉक करने के लिए देर तक दबाएं';

  @override
  String get off => 'बंद';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ऑटो';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ऑडियो विलंब';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'उपशीर्षक विलंब';

  @override
  String get reset => 'रीसेट करें';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'प्लेबैक सूचना';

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
  String get keyNameDelete => 'मिटाएँ';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'होम';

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
  String get playback => 'प्लेबैक';

  @override
  String get playMethod => 'खेलने की विधि';

  @override
  String get directPlay => 'डायरेक्ट प्ले';

  @override
  String get directStream => 'सीधी धारा';

  @override
  String get transcoding => 'ट्रांसकोडिंग';

  @override
  String get transcodeReasons => 'ट्रांसकोड कारण';

  @override
  String get player => 'प्लेयर';

  @override
  String get container => 'पात्र';

  @override
  String get bitrate => 'बिटरेट';

  @override
  String get video => 'वीडियो';

  @override
  String get resolution => 'संकल्प';

  @override
  String get hdr => 'एचडीआर';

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
  String get track => 'ट्रैक';

  @override
  String get channels => 'चैनल';

  @override
  String get format => 'प्रारूप';

  @override
  String get external => 'बाहरी';

  @override
  String get embedded => 'अंतर्निहित';

  @override
  String castSessionError(String protocol) {
    return '$protocol सत्र त्रुटि';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'किताब का विवरण लोड नहीं हो सका: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB रेंडरिंग इन-ऐप अभी इस प्लेटफ़ॉर्म पर उपलब्ध नहीं है।';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'यह फ़ॉर्मैट (.$extension) अभी ऐप में नहीं दिखाया जा सकता।';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'इस प्लेटफ़ॉर्म पर एंबेडेड दस्तावेज़ रेंडरिंग उपलब्ध नहीं है।';

  @override
  String get couldNotOpenExternalViewer => 'बाहरी व्यूअर नहीं खुल सका.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'इन-ऐप रीडर नहीं खुल सका: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label पर बुकमार्क पहले से सहेजा है।';
  }

  @override
  String bookmarkAdded(String label) {
    return 'बुकमार्क जोड़ा गया: $label';
  }

  @override
  String get noBookmarksYet =>
      'अभी तक कोई बुकमार्क नहीं.\nअपनी स्थिति बचाने के लिए पढ़ते समय बुकमार्क आइकन पर टैप करें।';

  @override
  String get noTableOfContentsAvailable =>
      'सामग्री की कोई तालिका उपलब्ध नहीं है';

  @override
  String pageLabel(int number) {
    return 'पेज $number';
  }

  @override
  String get position => 'पद';

  @override
  String get bookReader => 'पुस्तक पाठक';

  @override
  String formatExtension(String extension) {
    return 'फ़ॉर्मैट: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% पढ़ा';
  }

  @override
  String get updating => 'अद्यतन किया जा रहा है...';

  @override
  String get markUnread => 'अपठित चिन्हित करो';

  @override
  String get markAsRead => 'पढ़े हुए का चिह्न';

  @override
  String get reloadReader => 'रीडर पुनः लोड करें';

  @override
  String get noPagesFound => 'कोई पेज नहीं मिला.';

  @override
  String get failedToDecodePageImage => 'पृष्ठ छवि को डिकोड करने में विफल.';

  @override
  String resetZoom(String zoom) {
    return 'ज़ूम रीसेट करें (${zoom}x)';
  }

  @override
  String get singlePage => 'एकल पृष्ठ';

  @override
  String get twoPageSpread => 'दो पेज का प्रसार';

  @override
  String get addBookmark => 'बुकमार्क जोड़ें';

  @override
  String get bookmarksEllipsis => 'बुकमार्क...';

  @override
  String get markedAsRead => 'पठित के रूप में चिह्नित किया गया';

  @override
  String get markedAsUnread => 'अपठित के रूप में चिह्नित किया गया';

  @override
  String failedToUpdateReadState(String error) {
    return 'पढ़ने की स्थिति अपडेट नहीं हो सकी: $error';
  }

  @override
  String get themeSystem => 'थीम: सिस्टम';

  @override
  String get themeLight => 'थीम: प्रकाश';

  @override
  String get themeDark => 'थीम: अंधेरा';

  @override
  String get themeSepia => 'थीम: सीपिया';

  @override
  String get invertColorsFixedLayout => 'रंग उलटा करें (निश्चित लेआउट)';

  @override
  String get invertColorsPdf => 'रंग उलटें (पीडीएफ)';

  @override
  String get preparingInAppReader => 'इन-ऐप रीडर तैयार किया जा रहा है...';

  @override
  String get pdfDataNotAvailable => 'पीडीएफ डेटा उपलब्ध नहीं है.';

  @override
  String get readerFallbackModeActive => 'रीडर फ़ॉलबैक मोड सक्रिय';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'यह प्लेटफ़ॉर्म $extension फ़ाइलों के लिए एम्बेडेड डॉक्यूमेंट इंजन नहीं चला सकता।';
  }

  @override
  String get reloadReaderPlatformHint =>
      'समर्थित प्लेटफ़ॉर्म लक्ष्य (एंड्रॉइड, आईओएस, मैकओएस) पर स्विच करने के बाद रीलोड रीडर का उपयोग करें।';

  @override
  String get openExternally => 'बाह्य रूप से खोलें';

  @override
  String get noEpubChaptersFound => 'कोई EPUB अध्याय नहीं मिला.';

  @override
  String get readerNotReady => 'पाठक तैयार नहीं.';

  @override
  String get seriesRecordings => 'श्रृंखला रिकॉर्डिंग';

  @override
  String get now => 'अब';

  @override
  String get sports => 'खेल';

  @override
  String get news => 'समाचार';

  @override
  String get kids => 'बच्चे';

  @override
  String get premiere => 'प्रीमियर';

  @override
  String get guideRepeatBadge => 'दोहराना';

  @override
  String get guideTimeline => 'गाइड टाइमलाइन';

  @override
  String failedToLoadGuide(String error) {
    return 'गाइड लोड नहीं हो सकी: $error';
  }

  @override
  String get noChannelsFound => 'कोई चैनल नहीं मिला';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'रहना';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'अगला: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesमि बाकी';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursघं बाकी';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursघं $minutesमि बाकी';
  }

  @override
  String get movie => 'चलचित्र';

  @override
  String get removedFromFavoriteChannels => 'पसंदीदा चैनलों से हटा दिया गया';

  @override
  String get addedToFavoriteChannels => 'पसंदीदा चैनलों में जोड़ा गया';

  @override
  String get failedToUpdateFavoriteChannel =>
      'पसंदीदा चैनल अपडेट करने में विफल';

  @override
  String get unfavoriteChannel => 'पसंदीदा चैनल';

  @override
  String get favoriteChannel => 'पसंदीदा चैनल';

  @override
  String get record => 'रिकॉर्ड करें';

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
  String get seriesRecordingAllEpisodes => 'सभी एपिसोड';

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
  String get cancelRecordingAction => 'रिकॉर्डिंग रद्द करें';

  @override
  String get programSetToRecord => 'प्रोग्राम रिकॉर्ड करने के लिए सेट किया गया';

  @override
  String get recordingCancelled => 'रिकॉर्डिंग रद्द की गई';

  @override
  String get unableToCreateRecording => 'रिकॉर्डिंग नहीं बनाई जा सकी';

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
  String get watch => 'देखें';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'बंद करें';

  @override
  String failedToPlayChannel(String name) {
    return '$name चलाया नहीं जा सका';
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
  String get failedToLoadRecordings => 'रिकॉर्डिंग लोड करने में विफल';

  @override
  String get scheduledInNext24Hours => 'अगले 24 घंटों में शेड्यूल किया गया';

  @override
  String get recentRecordings => 'हाल की रिकॉर्डिंग';

  @override
  String get tvSeries => 'टीवी श्रृंखला';

  @override
  String get failedToLoadSchedule => 'शेड्यूल लोड करने में विफल';

  @override
  String get noScheduledRecordings => 'कोई निर्धारित रिकॉर्डिंग नहीं';

  @override
  String get cancelRecording => 'रिकॉर्डिंग रद्द करें?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" की निर्धारित रिकॉर्डिंग रद्द करें?';
  }

  @override
  String get no => 'नहीं';

  @override
  String get yesCancel => 'हाँ, रद्द करें';

  @override
  String get failedToCancelRecording => 'रिकॉर्डिंग रद्द करने में विफल';

  @override
  String get failedToLoadSeriesRecordings =>
      'श्रृंखला रिकॉर्डिंग लोड करने में विफल';

  @override
  String get noSeriesRecordings => 'कोई श्रृंखला रिकॉर्डिंग नहीं';

  @override
  String get cancelSeriesRecording => 'सीरीज रिकॉर्डिंग रद्द करें';

  @override
  String get cancelSeriesRecordingQuestion => 'श्रृंखला रिकॉर्डिंग रद्द करें?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" की रिकॉर्डिंग रोकें?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'श्रृंखला रिकॉर्डिंग रद्द करने में विफल';

  @override
  String get searchThisLibrary => 'यह लाइब्रेरी खोजें...';

  @override
  String get searchEllipsis => 'खोज...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" के लिए कोई नतीजा नहीं';
  }

  @override
  String searchFailedError(String error) {
    return 'खोज विफल: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr खाता प्रकार';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'स्थानीय';

  @override
  String get savedMedia => 'सहेजा गया मीडिया';

  @override
  String get tvShows => 'टीवी शो';

  @override
  String get music => 'संगीत';

  @override
  String get musicAlbums => 'संगीत एलबम';

  @override
  String get noMediaInFilter => 'इस फ़िल्टर में कोई मीडिया नहीं';

  @override
  String get noDownloadedMediaYet => 'अभी तक कोई डाउनलोड किया गया मीडिया नहीं';

  @override
  String get browseLibrary => 'लाइब्रेरी ब्राउज़ करें';

  @override
  String get deleteDownload => 'डाउनलोड हटाएँ';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" और इसकी फ़ाइलें हटाएँ?';
  }

  @override
  String tracksCount(int count) {
    return '$count ट्रैक';
  }

  @override
  String get album => 'एल्बम';

  @override
  String get playAlbum => 'एल्बम चलायें';

  @override
  String failedToLoadAlbum(String error) {
    return 'एल्बम लोड नहीं हो सका: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name के लिए कोई डाउनलोड किया गया ट्रैक नहीं मिला।';
  }

  @override
  String get season => 'सीज़न';

  @override
  String get errorLoadingEpisodes => 'एपिसोड लोड करने में त्रुटि';

  @override
  String get noDownloadedEpisodes => 'कोई डाउनलोड किया गया एपिसोड नहीं';

  @override
  String get deleteEpisode => 'एपिसोड हटाएँ';

  @override
  String removeName(String name) {
    return '\"$name\" हटाएँ?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes मिनट';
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
    return 'एपिसोड $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'श्रृंखला नहीं मिली';

  @override
  String get errorLoadingSeries => 'श्रृंखला लोड करने में त्रुटि';

  @override
  String get downloadedEpisodes => 'डाउनलोड किए गए एपिसोड';

  @override
  String seasonNumber(int number) {
    return 'सीज़न $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'स्पेशल';

  @override
  String get deleteSeason => 'सीज़न हटाएँ';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season के सभी डाउनलोड किए गए एपिसोड हटाएँ?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एपिसोड',
      one: '1 एपिसोड',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'भंडारण प्रबंधन';

  @override
  String get storageBreakdown => 'भंडारण टूटना';

  @override
  String get downloadedItems => 'डाउनलोड किए गए आइटम';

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
  String get savedMediaRead => 'पढ़ना';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'नाम';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'भंडारण सीमा';

  @override
  String get noLimit => 'कोई सीमा नहीं';

  @override
  String get deleteAllDownloads => 'सभी डाउनलोड हटाएँ';

  @override
  String get deleteAllDownloadsWarning =>
      'यह सभी डाउनलोड की गई मीडिया फ़ाइलों को हटा देगा और इसे पूर्ववत नहीं किया जा सकेगा।';

  @override
  String get deleteAll => 'सभी हटा दो';

  @override
  String get deleteSelected => 'चयनित को हटाओ';

  @override
  String deleteSelectedCount(int count) {
    return '$count डाउनलोड किए गए आइटम हटाएँ?';
  }

  @override
  String get musicAndAudiobooks => 'संगीत और ऑडियोबुक';

  @override
  String get images => 'इमेजिस';

  @override
  String get database => 'डेटाबेस';

  @override
  String ofStorageLimit(String limit) {
    return '$limit की सीमा में से';
  }

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'प्रमाणीकरण';

  @override
  String get autoLoginServerManagement => 'ऑटो लॉगिन, सर्वर प्रबंधन';

  @override
  String get pinCode => 'पिन कोड';

  @override
  String get setUpPinCodeProtection => 'पिन कोड सुरक्षा सेट करें';

  @override
  String get parentalControls => 'माता-पिता का नियंत्रण';

  @override
  String get contentRatingRestrictions => 'सामग्री रेटिंग प्रतिबंध';

  @override
  String get bitRateResolutionBehavior => 'बिटरेट, रिज़ॉल्यूशन, व्यवहार';

  @override
  String get languageSizeAppearance => 'भाषा, आकार, रूप';

  @override
  String get qualityStorage => 'गुणवत्ता, भंडारण';

  @override
  String get mediaRequestIntegration => 'मीडिया अनुरोध एकीकरण';

  @override
  String get switchServer => 'सर्वर स्विच करें';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get versionLicenses => 'संस्करण, लाइसेंस';

  @override
  String get account => 'खाता';

  @override
  String get signInAndSecurity => 'साइन-इन और सुरक्षा';

  @override
  String get administration => 'प्रशासन';

  @override
  String get serverSettingsUsersLibraries =>
      'सर्वर सेटिंग्स, उपयोगकर्ता, लाइब्रेरीज़';

  @override
  String get customization => 'अनुकूलन';

  @override
  String get themeAndLayout => 'थीम और लेआउट';

  @override
  String get videoAndSubtitles => 'वीडियो और उपशीर्षक';

  @override
  String get pluginAndRequests => 'प्लगइन और अनुरोध';

  @override
  String get customizeAccountPlaybackInterface =>
      'खाता, प्लेबैक और इंटरफ़ेस व्यवहार अनुकूलित करें';

  @override
  String optionsCount(int count) {
    return '$count विकल्प';
  }

  @override
  String get themeAndAppearance => 'थीम और उपस्थिति';

  @override
  String get focusBorderColor => 'फोकस बॉर्डर रंग';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'संकेतक देखे';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'हमेशा';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'बिना देखे छिपाएँ';

  @override
  String get episodesOnly => 'केवल एपिसोड';

  @override
  String get never => 'कभी नहीं';

  @override
  String get focusExpansionAnimation => 'फोकस विस्तार एनीमेशन';

  @override
  String get desktopUiScale => 'डेस्कटॉप यूआई स्केल';

  @override
  String get scaleFocusedCards => 'स्केल केंद्रित या मँडरा कार्ड और टाइल्स';

  @override
  String get seriesThumbnails => 'श्रृंखला थंबनेल';

  @override
  String get seriesThumbnailsDescription =>
      'केवल एपिसोड: श्रृंखला कलाकृति का उपयोग करें जो प्रत्येक पंक्ति छवि प्रकार से मेल खाती हो';

  @override
  String get homeRowInfoOverlay => 'होम पंक्ति जानकारी ओवरले';

  @override
  String get showTitleMetadataOnHomeRows =>
      'होम पंक्तियाँ ब्राउज़ करते समय शीर्षक और मेटाडेटा दिखाएँ';

  @override
  String get clockDisplay => 'घड़ी का प्रदर्शन';

  @override
  String get inMenus => 'मेनू में';

  @override
  String get inVideo => 'वीडियो में';

  @override
  String get seasonalEffects => 'मौसमी प्रभाव';

  @override
  String get seasonalEffectsDescription => 'दृश्य प्रभाव और मौसमी सजावट';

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
  String get loadingAnimationSizeThumbnail => 'थंबनेल';

  @override
  String get loadingAnimationSizeSmall => 'छोटा';

  @override
  String get loadingAnimationSizeMedium => 'मध्यम';

  @override
  String get loadingAnimationSizeLarge => 'बड़ा';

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
  String get loadingAnimationPositionBouncing => 'उछलती हुई';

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
  String get snow => 'बर्फ';

  @override
  String get fireworks => 'आतिशबाजी';

  @override
  String get confetti => 'कंफ़ेद्दी';

  @override
  String get fallingLeaves => 'गिरते पत्ते';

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
  String get seasonalDensityNormal => 'सामान्य';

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
  String get seasonalRowCountry => 'देश';

  @override
  String get seasonalRowCountryAuto => 'स्वचालित';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'अन्य';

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
  String get themeMusic => 'थीम संगीत';

  @override
  String get playThemeMusicOnDetailPages => 'विवरण पृष्ठों पर थीम संगीत चलाएँ';

  @override
  String get themeMusicVolume => 'थीम संगीत वॉल्यूम';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'होम रो पर थीम संगीत';

  @override
  String get playWhenBrowsingHomeScreen => 'होम स्क्रीन ब्राउज़ करते समय चलाएं';

  @override
  String get loopThemeMusic => 'थीम संगीत लूप करें';

  @override
  String get loopThemeMusicSubtitle => 'ट्रैक को एक बार चलाने के बजाय दोहराएँ';

  @override
  String get detailsBackgroundBlur => 'विवरण पृष्ठभूमि धुंधला';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ब्राउज़िंग पृष्ठभूमि धुंधला';

  @override
  String get maxStreamingBitrate => 'अधिकतम स्ट्रीमिंग बिटरेट';

  @override
  String get maxResolution => 'अधिकतम रिज़ॉल्यूशन';

  @override
  String get playerZoomMode => 'प्लेयर ज़ूम मोड';

  @override
  String get settingsScrollWheelAction => 'माउस स्क्रॉल व्हील';

  @override
  String get settingsScrollWheelActionDescription =>
      'चुनें कि प्लेबैक के दौरान वीडियो पर माउस व्हील स्क्रॉल करने से क्या हो।';

  @override
  String get scrollWheelActionOff => 'बंद';

  @override
  String get scrollWheelActionSeek => 'सीक (आगे / पीछे)';

  @override
  String get scrollWheelActionVolume => 'वॉल्यूम';

  @override
  String get playerTooltipVolume => 'वॉल्यूम';

  @override
  String get fit => 'उपयुक्त';

  @override
  String get autoCrop => 'ऑटो क्रॉप';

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
  String get stretch => 'खींचना';

  @override
  String get refreshRateSwitching => 'ताज़ा दर स्विचिंग';

  @override
  String get disabled => 'अक्षम';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'टीवी पर स्केल';

  @override
  String get scaleOnDevice => 'डिवाइस पर स्केल';

  @override
  String get trickPlay => 'ट्रिक प्ले';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'मांगते समय पूर्वावलोकन थंबनेल दिखाएं';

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
  String get showDescriptionOnPause => 'विराम पर विवरण दिखाएँ';

  @override
  String get dimVideoShowOverview =>
      'वीडियो को मंद करें और रुके रहने पर अवलोकन टेक्स्ट दिखाएं';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'ओएसडी लॉक बटन';

  @override
  String get osdLockButtonDescription =>
      'एक लॉक बटन दिखाएं जो लंबे समय तक दबाए जाने तक टच इनपुट को ब्लॉक कर देता है';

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
  String get detailMetadataStatus => 'शृंखला स्थिति';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'शैलियां';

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
  String get detailSectionGroupOther => 'अन्य';

  @override
  String get detailSectionLogo => 'प्रतीक चिन्ह';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'TAGLINE';

  @override
  String get detailSectionPoster => 'पोस्टर';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'अगला ऊपर';

  @override
  String get detailSectionLyrics => 'बोल';

  @override
  String get detailSectionCast => 'कास्ट करें';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'स्टूडियो';

  @override
  String get detailSectionChapters => 'अध्याय';

  @override
  String get detailSectionExtras => 'एक्स्ट्रा';

  @override
  String get detailSectionCollections => 'संग्रह';

  @override
  String get detailSectionMoreLikeThis => 'इसे और भी पसंद करें';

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
  String get detailSectionSeerrRecommendations => 'सिफारिशों';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'भूमिकाएँ';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'जीवनी';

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
  String get upcomingEpisodeToday => 'आज';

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
  String get moveUp => 'बढ़ाना';

  @override
  String get moveDown => 'नीचे की ओर';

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
  String get audioBehavior => 'ऑडियो व्यवहार';

  @override
  String get downmixToStereo => 'स्टीरियो में डाउनमिक्स';

  @override
  String get defaultAudioLanguage => 'डिफ़ॉल्ट ऑडियो भाषा';

  @override
  String get fallbackAudioLanguage => 'फ़ॉलबैक ऑडियो भाषा';

  @override
  String get preferDefaultAudioTrack =>
      'डिफ़ॉल्ट ऑडियो ट्रैक को प्राथमिकता दें';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription =>
      'ऑडियो डिस्क्रिप्शन ट्रैक को प्राथमिकता दें';

  @override
  String get preferAudioDescriptionDescription =>
      'सामान्य ट्रैक के बजाय ऑडियो डिस्क्रिप्शन ट्रैक को प्राथमिकता दें।';

  @override
  String get autoServerDefault => 'ऑटो (सर्वर डिफ़ॉल्ट)';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get spanish => 'स्पैनिश';

  @override
  String get french => 'फ़्रेंच';

  @override
  String get german => 'जर्मन';

  @override
  String get italian => 'इतालवी';

  @override
  String get portuguese => 'पुर्तगाली';

  @override
  String get japanese => 'जापानी';

  @override
  String get korean => 'कोरियाई';

  @override
  String get chinese => 'चीनी';

  @override
  String get russian => 'रूसी';

  @override
  String get arabic => 'अरबी';

  @override
  String get hindi => 'हिंदी';

  @override
  String get dutch => 'डच';

  @override
  String get swedish => 'स्वीडिश';

  @override
  String get norwegian => 'नार्वेजियन';

  @override
  String get danish => 'डेनिश';

  @override
  String get finnish => 'फिनिश';

  @override
  String get polish => 'पोलिश';

  @override
  String get ac3Passthrough => 'AC3 पासथ्रू';

  @override
  String get dtsPassthrough => 'डीटीएस पासथ्रू';

  @override
  String get trueHdSupport => 'TrueHD समर्थन';

  @override
  String get enableDtsPassthrough =>
      'बिटस्ट्रीम डीटीएस ऑडियो केवल एवीआर के लिए; रिसीवर समर्थन और डीटीएस स्रोत ट्रैक की आवश्यकता है';

  @override
  String get settingsAudioFallbackCodec => 'ऑडियो फ़ॉलबैक कोडेक';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'जब सोर्स स्ट्रीम डायरेक्ट-प्ले या पासथ्रू न हो सके, तो मल्टी-चैनल ऑडियो को ट्रांसकोड करने का लक्ष्य फ़ॉर्मैट चुनें।';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto => 'ऑटो डिटेक्ट\n(अनुशंसित)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(डिफ़ॉल्ट)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(केवल स्टीरियो)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(कुशल)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(लॉसलेस)';

  @override
  String get settingsMaxAudioChannels => 'अधिकतम ऑडियो चैनल';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'अपने ऑडियो सेटअप के अधिकतम चैनल कॉन्फ़िगर करें। इस सीमा से ज़्यादा चैनल वाली स्ट्रीम डाउनमिक्स या ट्रांसकोड होंगी।';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ऑटो डिटेक्ट\n(हार्डवेयर डिफ़ॉल्ट)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 मोनो';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 स्टीरियो';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 सराउंड';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 क्वाड्राफ़ोनिक';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 सराउंड';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 सराउंड';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 सराउंड';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 सराउंड';

  @override
  String get settingsAudioPassthroughAdvanced => 'पासथ्रू (उन्नत)';

  @override
  String get settingsAudioCodecPassthrough => 'कोडेक पासथ्रू';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'केवल वही फ़ॉर्मैट चालू करें जो आपका AVR या HDMI सिंक सपोर्ट करता है।';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 पासथ्रू';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core पासथ्रू';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA पासथ्रू';

  @override
  String get settingsAudioPassthroughMode => 'पासथ्रू';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD पासथ्रू';

  @override
  String get settingsDetectedAudioCapabilities => 'पहचानी गई ऑडियो क्षमताएँ';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'अभी तक कोई रनटाइम क्षमता स्नैपशॉट उपलब्ध नहीं है।';

  @override
  String get settingsAudioRouteLabel => 'रूट';

  @override
  String get settingsAudioDecodeLabel => 'डिकोड';

  @override
  String get settingsAudioPassthroughLabel => 'पासथ्रू';

  @override
  String get settingsAudioHdRoute => 'HD ऑडियो रूट';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'स्पीकर';

  @override
  String get settingsAudioRouteHeadphones => 'हेडफ़ोन';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count चैनल PCM';
  }

  @override
  String get nightMode => 'रात का मोड';

  @override
  String get compressDynamicRange => 'गतिशील रेंज को संपीड़ित करें';

  @override
  String get advancedMpv => 'उन्नत mpv';

  @override
  String get enableCustomMpvConf => 'कस्टम mpv.conf सक्षम करें';

  @override
  String get applyMpvConfBeforePlayback =>
      'प्लेबैक शुरू होने से पहले उपयोगकर्ता द्वारा निर्दिष्ट mpv.conf लागू करें';

  @override
  String get unsafeAdvancedMpvOptions => 'असुरक्षित उन्नत mpv विकल्प';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv विकल्पों के व्यापक सेट की अनुमति दें। प्लेबैक व्यवहार ख़राब हो सकता है.';

  @override
  String get hardwareDecoding => 'हार्डवेयर डिकोडिंग';

  @override
  String get hardwareDecodingSubtitle =>
      'प्रदर्शन में सुधार हो सकता है लेकिन कुछ उपकरणों पर प्लेबैक समस्याएँ पैदा हो सकती हैं।';

  @override
  String get nextUpAndQueuing => 'अगला ऊपर और कतारबद्ध';

  @override
  String get nextUpDisplay => 'अगला प्रदर्शन';

  @override
  String get extended => 'विस्तारित';

  @override
  String get minimal => 'न्यूनतम';

  @override
  String get nextUpTimeout => 'अगला अप टाइमआउट';

  @override
  String secondsValue(int value) {
    return '$value सेकंड';
  }

  @override
  String get mediaQueuing => 'मीडिया कतार';

  @override
  String get autoQueueNextEpisodes => 'अगले एपिसोड स्वतः कतारबद्ध करें';

  @override
  String get stillWatchingPrompt => 'अभी भी प्रॉम्प्ट देख रहा हूँ';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes एपिसोड / $hours घंटे के बाद';
  }

  @override
  String get resumeAndSkip => 'फिर से शुरू करें और छोड़ें';

  @override
  String get resumeRewind => 'रिवाइंड फिर से शुरू करें';

  @override
  String get unpauseRewind => 'रिवाइंड को रोकें';

  @override
  String get fiveSeconds => '5 सेकंड';

  @override
  String get tenSeconds => '10 सेकंड';

  @override
  String get fifteenSeconds => '15 सेकंड';

  @override
  String get thirtySeconds => '30 सेकंड';

  @override
  String get skipBackLength => 'पीछे की लंबाई छोड़ें';

  @override
  String get skipForwardLength => 'आगे की लंबाई छोड़ें';

  @override
  String get customMpvConfPath => 'कस्टम mpv.conf पथ';

  @override
  String get notSetMpvConf =>
      'सेट नहीं। Moonfin ऐप/डेटा फ़ोल्डर में एक डिफ़ॉल्ट mpv.conf आज़माएगा।';

  @override
  String get selectMpvConf => 'mpv.conf चुनें';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'शैली सेटिंग्स (आकार, रंग, ऑफसेट) पाठ-आधारित उपशीर्षक (एसआरटी, वीटीटी, टीटीएमएल) पर लागू होती हैं। जब तक \"एएसएस/एसएसए डायरेक्ट प्ले\" बंद न हो, एएसएस/एसएसए उपशीर्षक अपनी स्वयं की एम्बेडेड स्टाइल का उपयोग करते हैं। बिटमैप उपशीर्षक (PGS, DVB, VobSub) को पुनः स्टाइल नहीं किया जा सकता।';

  @override
  String get defaultSubtitleLanguage => 'डिफ़ॉल्ट उपशीर्षक भाषा';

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
  String get defaultToNoSubtitles => 'कोई उपशीर्षक नहीं के लिए डिफ़ॉल्ट';

  @override
  String get turnOffSubtitlesByDefault =>
      'उपशीर्षक को डिफ़ॉल्ट रूप से बंद करें';

  @override
  String get subtitleSize => 'उपशीर्षक आकार';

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
  String get textFillColor => 'टेक्स्ट भरें रंग';

  @override
  String get backgroundColor => 'पृष्ठभूमि का रंग';

  @override
  String get textStrokeColor => 'टेक्स्ट स्ट्रोक रंग';

  @override
  String get subtitleCustomization => 'उपशीर्षक अनुकूलन';

  @override
  String get subtitleCustomizationDescription =>
      'उपशीर्षक उपस्थिति को अनुकूलित करें';

  @override
  String get subtitleMode => 'सबटाइटल मोड';

  @override
  String get subtitleModeFlagged => 'फ़्लैग किए गए';

  @override
  String get subtitleModeAlways => 'हमेशा';

  @override
  String get subtitleModeForeign => 'विदेशी भाषा';

  @override
  String get subtitleModeForced => 'फ़ोर्स्ड';

  @override
  String get subtitleModeFlaggedDescription =>
      'मीडिया फ़ाइल के मेटाडेटा में \"default\" या \"forced\" के रूप में फ़्लैग किए गए ट्रैक चलाता है।';

  @override
  String get subtitleModeAlwaysDescription =>
      'हर बार वीडियो शुरू होने पर सबटाइटल अपने आप लोड करके दिखाता है।';

  @override
  String get subtitleModeForeignDescription =>
      'अगर डिफ़ॉल्ट ऑडियो ट्रैक किसी विदेशी भाषा में है, तो सबटाइटल अपने आप चालू कर देता है।';

  @override
  String get subtitleModeForcedDescription =>
      'सिर्फ़ वही सबटाइटल लोड करता है जिन पर स्पष्ट रूप से forced मेटाडेटा फ़्लैग लगा हो।';

  @override
  String get subtitleModeNoneDescription =>
      'सबटाइटल की स्वचालित लोडिंग पूरी तरह बंद कर देता है।';

  @override
  String get fallbackSubtitleLanguage => 'फ़ॉलबैक सबटाइटल भाषा';

  @override
  String get subtitleStream => 'सबटाइटल स्ट्रीम';

  @override
  String get subtitlePreviewText => 'तेज, भूरी लोमडी आलसी कुत्ते के उपर कूद गई';

  @override
  String get verticalOffset => 'लंबवत ऑफसेट';

  @override
  String get pgsDirectPlay => 'पीजीएस डायरेक्ट प्ले';

  @override
  String get directPlayPgsSubtitles => 'सीधे प्ले पीजीएस उपशीर्षक';

  @override
  String get assSsaDirectPlay => 'एएसएस/एसएसए डायरेक्ट प्ले';

  @override
  String get directPlayAssSsaSubtitles => 'एएसएस/एसएसए उपशीर्षक सीधे चलाएं';

  @override
  String get white => 'सफ़ेद';

  @override
  String get black => 'काला';

  @override
  String get yellow => 'पीला';

  @override
  String get green => 'हरा';

  @override
  String get cyan => 'सियान';

  @override
  String get red => 'लाल';

  @override
  String get transparent => 'पारदर्शी';

  @override
  String get semiTransparentBlack => 'अर्ध-पारदर्शी काला';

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
  String get global => 'वैश्विक';

  @override
  String get desktop => 'डेस्कटॉप';

  @override
  String get mobile => 'गतिमान';

  @override
  String get tv => 'टीवी';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile प्रोफ़ाइल सेटिंग्स लोड हो गईं।';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile प्रोफ़ाइल सेटिंग्स लोड नहीं हो सकीं।';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'स्थानीय सेटिंग्स $profile प्रोफ़ाइल से सिंक हो गईं।';
  }

  @override
  String get syncing => 'सिंक हो रहा है...';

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
  String get profileSyncHidden => 'प्रोफ़ाइल सिंक छिपा हुआ';

  @override
  String get enablePluginSyncDescription =>
      'यहां प्रोफ़ाइल नियंत्रण दिखाने के लिए प्लगइन सेटिंग्स में सर्वर प्लगइन सिंक सक्षम करें।';

  @override
  String get quality => 'गुणवत्ता';

  @override
  String get defaultDownloadQuality => 'डिफ़ॉल्ट डाउनलोड गुणवत्ता';

  @override
  String get network => 'नेटवर्क';

  @override
  String get wifiOnlyDownloads => 'वाईफ़ाई-केवल डाउनलोड';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'सर्वर पर डाउनलोड दिखाएँ';

  @override
  String get reportDownloadsActivitySubtitle =>
      'सर्वर एडमिन को डैशबोर्ड में आपके ट्रांसकोड किए गए डाउनलोड देखने दें';

  @override
  String get onlyDownloadOnWifi => 'वाईफाई से कनेक्ट होने पर ही डाउनलोड करें';

  @override
  String get storage => 'भंडारण';

  @override
  String get storageUsed => 'उपयोग किया गया भंडारण';

  @override
  String get manage => 'प्रबंधित करना';

  @override
  String get calculating => 'हिसाब लगाया जा रहा है...';

  @override
  String get downloadLocation => 'स्थान डाउनलोड करें';

  @override
  String get defaultLabel => 'गलती करना';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'डाउनलोड फ़ोल्डर में सहेजें';

  @override
  String get downloadsVisibleToOtherApps =>
      'डाउनलोड/Moonfin — अन्य ऐप्स के लिए दृश्यमान';

  @override
  String get dangerZone => 'खतरा क्षेत्र';

  @override
  String get clearAllDownloads => 'सभी डाउनलोड साफ़ करें';

  @override
  String get original => 'मूल';

  @override
  String get changeDownloadLocation => 'डाउनलोड स्थान बदलें';

  @override
  String get changeDownloadLocationDescription =>
      'नए डाउनलोड चयनित फ़ोल्डर में सहेजे जाएंगे. मौजूदा डाउनलोड अपने वर्तमान स्थान पर बने रहेंगे और स्टोरेज सेटिंग्स से प्रबंधित किए जा सकते हैं।';

  @override
  String get confirm => 'पुष्टि करना';

  @override
  String get cannotWriteToFolder =>
      'चयनित फ़ोल्डर में नहीं लिखा जा सकता. कृपया कोई भिन्न स्थान चुनें या भंडारण की अनुमति प्रदान करें।';

  @override
  String get saveToDownloadsFolderQuestion => 'डाउनलोड फ़ोल्डर में सहेजें?';

  @override
  String get saveToDownloadsFolderDescription =>
      'डाउनलोड किया गया मीडिया आपके डिवाइस पर डाउनलोड/Moonfin में सहेजा जाएगा। ये फ़ाइलें आपकी गैलरी या म्यूज़िक प्लेयर जैसे अन्य ऐप्स पर दिखाई देंगी।\n\nमौजूदा डाउनलोड अपने वर्तमान स्थान पर बने रहेंगे.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'सक्षम';

  @override
  String get clearAllDownloadsWarning =>
      'यह सभी डाउनलोड किए गए मीडिया को हटा देगा और इसे पूर्ववत नहीं किया जा सकेगा।';

  @override
  String get clearAll => 'सभी साफ करें';

  @override
  String get navigationStyle => 'नेविगेशन शैली';

  @override
  String get topBar => 'शीर्ष बार';

  @override
  String get leftSidebar => 'बाईं साइडबार';

  @override
  String get showShuffleButton => 'शफ़ल बटन दिखाएँ';

  @override
  String get showGenresButton => 'शैलियाँ बटन दिखाएँ';

  @override
  String get showFavoritesButton => 'पसंदीदा बटन दिखाएँ';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'टूलबार में लाइब्रेरी दिखाएं';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'नेवबार लेबल हमेशा दिखाएँ';

  @override
  String get showSeerrButton => 'Seerr बटन दिखाएँ';

  @override
  String get navbarOpacity => 'नेवबार अपारदर्शिता';

  @override
  String get navbarColor => 'नेवबार रंग';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'स्लेटी';

  @override
  String get darkBlue => 'गहरा नीला';

  @override
  String get purple => 'बैंगनी';

  @override
  String get teal => 'टील';

  @override
  String get navy => 'नौसेना';

  @override
  String get charcoal => 'लकड़ी का कोयला';

  @override
  String get brown => 'भूरा';

  @override
  String get darkRed => 'गहरा लाल';

  @override
  String get darkGreen => 'गहरा हरा';

  @override
  String get slate => 'स्लेट';

  @override
  String get indigo => 'नील';

  @override
  String get libraryDisplay => 'पुस्तकालय प्रदर्शन';

  @override
  String get posterLabel => 'पोस्टर';

  @override
  String get thumbnailLabel => 'थंबनेल';

  @override
  String get bannerLabel => 'बैनर';

  @override
  String get overridePerLibrarySettings =>
      'प्रति-लाइब्रेरी सेटिंग्स को ओवरराइड करें';

  @override
  String get applyImageTypeToAllLibraries =>
      'सभी पुस्तकालयों में छवि प्रकार लागू करें';

  @override
  String get multiServerLibraries => 'मल्टी-सर्वर लाइब्रेरीज़';

  @override
  String get showLibrariesFromAllServers =>
      'सभी कनेक्टेड सर्वर से लाइब्रेरी दिखाएं';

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
  String get libraryStyleClassic => 'क्लासिक';

  @override
  String get libraryStyleModern => 'मॉडर्न';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'क्लासिक';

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
  String get musicLibraryStyleClassic => 'क्लासिक';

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
  String get groupItemsIntoCollections => 'आइटम को कलेक्शन में समूहित करें';

  @override
  String get hideCollectionAssociatedItems =>
      'लाइब्रेरी ब्राउज़ करते समय कलेक्शन से जुड़े लाइब्रेरी आइटम छिपाएँ';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'लाइब्रेरी ग्रुपिंग सूचना';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'इस सेटिंग का उपयोग करने के लिए, कृपया सुनिश्चित करें कि आपके Jellyfin या Emby सर्वर पर आपकी लाइब्रेरी की Display सेटिंग्स में \"Group movies into collections\" और/या \"Group shows into collections\" लाइब्रेरी सेटिंग्स चालू हैं।';

  @override
  String get libraryVisibility => 'पुस्तकालय दृश्यता';

  @override
  String get libraryVisibilityDescription =>
      'प्रति लाइब्रेरी होम पेज दृश्यता टॉगल करें। परिवर्तनों को प्रभावी करने के लिए Moonfin को पुनः आरंभ करें।';

  @override
  String get showInNavigation => 'नेविगेशन में दिखाएँ';

  @override
  String get showInLatestMedia => 'नवीनतम मीडिया में दिखाएँ';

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
  String get sourceLibraries => 'स्रोत पुस्तकालय';

  @override
  String get sourceCollections => 'स्रोत संग्रह';

  @override
  String get excludedGenres => 'बहिष्कृत शैलियाँ';

  @override
  String get selectAll => 'सबका चयन करें';

  @override
  String itemsSelected(int count) {
    return '$count चुने गए';
  }

  @override
  String get mediaBar => 'मीडिया बार';

  @override
  String get mediaSources => 'मीडिया स्रोत';

  @override
  String get behavior => 'व्यवहार';

  @override
  String get seconds => 'सेकंड';

  @override
  String get mediaBarMode => 'मीडिया बार शैली';

  @override
  String get mediaBarModeDescription =>
      'अलग-अलग मीडिया बार स्टाइल में से चुनें, या मीडिया बार को बंद कर दें।';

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
  String get mediaBarModeOff => 'बंद';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'बैनर';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'मीडिया बार सक्षम करें';

  @override
  String get showFeaturedContentSlideshow =>
      'होम पर विशेष सामग्री स्लाइड शो दिखाएं';

  @override
  String get contentType => 'सामग्री प्रकार';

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
  String get mediaBarSortDateAddedNewest => 'जोड़ने की तिथि (सबसे नया पहले)';

  @override
  String get mediaBarSortDateAddedOldest => 'जोड़ने की तिथि (सबसे पुराना पहले)';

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
  String get moviesAndTvShows => 'फ़िल्में और टीवी शो';

  @override
  String get moviesOnly => 'केवल फिल्में';

  @override
  String get tvShowsOnly => 'केवल टीवी शो';

  @override
  String get itemCount => 'चीज़ों की गिनती';

  @override
  String get noneSelected => 'कोई भी चयनित नहीं';

  @override
  String get noneExcluded => 'किसी को भी बहिष्कृत नहीं किया गया';

  @override
  String get autoAdvance => 'ऑटो एडवांस';

  @override
  String get autoAdvanceSlides => 'स्वचालित रूप से अगली स्लाइड पर आगे बढ़ें';

  @override
  String get autoAdvanceInterval => 'ऑटो एडवांस अंतराल';

  @override
  String get trailerPreview => 'ट्रेलर पूर्वावलोकन';

  @override
  String get autoPlayTrailers =>
      '3 सेकंड के बाद मीडिया बार में ट्रेलरों को ऑटो-प्ले करें';

  @override
  String get trailerAudio => 'ट्रेलर ऑडियो';

  @override
  String get enableTrailerAudio =>
      'मीडिया बार में ट्रेलर के लिए ऑडियो चालू करें';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'एपिसोड पूर्वावलोकन';

  @override
  String get mediaPreview => 'मीडिया पूर्वावलोकन';

  @override
  String get episodePreviewDescription =>
      'फ़ोकस किए गए, होवर किए गए या लंबे समय से दबाए गए कार्डों पर 30 सेकंड का इनलाइन पूर्वावलोकन चलाएं';

  @override
  String get mediaPreviewDescription =>
      'फ़ोकस किए गए, होवर किए गए या लंबे समय से दबाए गए कार्डों पर 30 सेकंड का इनलाइन पूर्वावलोकन चलाएं';

  @override
  String get previewAudio => 'ऑडियो का पूर्वावलोकन करें';

  @override
  String get enablePreviewAudio =>
      'ट्रेलर और एपिसोड पूर्वावलोकन के लिए ऑडियो सक्षम करें';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'नवीनतम मीडिया';

  @override
  String get recentlyReleased => 'हाल ही में जारी किया गया';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'मेरा मीडिया';

  @override
  String get myMediaSmall => 'मेरा मीडिया (छोटा)';

  @override
  String get continueWatching => 'देखना जारी रखें';

  @override
  String get resumeAudio => 'ऑडियो फिर से शुरू करें';

  @override
  String get resumeBooks => 'पुस्तकें फिर से शुरू करें';

  @override
  String get activeRecordings => 'सक्रिय रिकॉर्डिंग';

  @override
  String get playlists => 'प्लेलिस्ट';

  @override
  String get liveTV => 'लाइव टीवी';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'डिफ़ॉल्ट पर पुनः सेट करें';

  @override
  String get homeRowPosterSize => 'होम रो पोस्टर का आकार';

  @override
  String get configureImageTypeForEachRow =>
      'प्रत्येक सक्षम होम पंक्ति के लिए छवि प्रकार कॉन्फ़िगर करें';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'मर्ज करें, देखना जारी रखें और आगे बढ़ें';

  @override
  String get combineBothRows =>
      'दोनों पंक्तियों को एक ही होम सेक्शन में संयोजित करें';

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
  String get fullScreenRows => 'विस्तृत होम पंक्तियाँ';

  @override
  String get fullScreenRowsDescription =>
      'प्रति स्क्रीन होम पंक्तियाँ 1 तक सीमित करें';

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
  String get homeRowsExternalLists => 'बाहरी सूचियाँ';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'प्रति-पंक्ति सेटिंग्स';

  @override
  String get autoLogin => 'स्व - लॉगिन';

  @override
  String get lastUser => 'अंतिम उपयोगकर्ता';

  @override
  String get currentUser => 'मौजूदा उपयोगकर्ता';

  @override
  String get alwaysAuthenticate => 'हमेशा प्रमाणित करें';

  @override
  String get requirePasswordWithToken =>
      'संग्रहीत टोकन के साथ भी पासवर्ड की आवश्यकता होती है';

  @override
  String get confirmExit => 'बाहर निकलने की पुष्टि करें';

  @override
  String get showConfirmationBeforeExiting =>
      'बाहर निकलने से पहले पुष्टि दिखाएँ';

  @override
  String get blockContentWithRatings =>
      'निम्नलिखित रेटिंग वाली सामग्री को ब्लॉक करें:';

  @override
  String get noContentRatingsFound =>
      'इस सर्वर पर अभी तक कोई सामग्री रेटिंग नहीं मिली।';

  @override
  String get couldNotLoadServerRatings =>
      'सर्वर रेटिंग लोड नहीं हो सकी. केवल सहेजी गई रेटिंग दिखा रहा है।';

  @override
  String get couldNotRefreshRatings =>
      'सर्वर से रेटिंग ताज़ा नहीं की जा सकी. सहेजी गई रेटिंग दिखाई जा रही हैं.';

  @override
  String get enablePinCode => 'पिन कोड सक्षम करें';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'अपने खाते तक पहुंचने के लिए एक पिन की आवश्यकता है';

  @override
  String get changePin => 'पिन बदलें';

  @override
  String get setNewPinCode => 'एक नया पिन कोड सेट करें';

  @override
  String get removePin => 'पिन निकालें';

  @override
  String get removePinProtection => 'पिन कोड सुरक्षा हटाएँ';

  @override
  String get screensaver => 'स्क्रीन सेवर';

  @override
  String get inAppScreensaver => 'इन-ऐप स्क्रीनसेवर';

  @override
  String get enableBuiltInScreensaver => 'अंतर्निर्मित स्क्रीनसेवर सक्षम करें';

  @override
  String get mode => 'मोड';

  @override
  String get libraryArt => 'पुस्तकालय कला';

  @override
  String get logo => 'प्रतीक चिन्ह';

  @override
  String get clock => 'घड़ी';

  @override
  String get timeout => 'समयबाह्य';

  @override
  String minutesShort(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get dimmingLevel => 'डिमिंग लेवल';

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
  String get maxAgeRating => 'अधिकतम आयु रेटिंग';

  @override
  String get any => 'कोई';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'आयु रेटिंग की आवश्यकता है';

  @override
  String get onlyShowRatedContent => 'केवल रेटेड सामग्री दिखाएं';

  @override
  String get displayClockDuringScreensaver =>
      'स्क्रीनसेवर के दौरान घड़ी प्रदर्शित करें';

  @override
  String get clockModeStatic => 'स्थिर';

  @override
  String get clockModeBouncing => 'उछलती हुई';

  @override
  String get screensaverGeneralSettings => 'सामान्य सेटिंग्स';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'पृष्ठभूमि';

  @override
  String get screensaverBackdropBlack => 'काला';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'नियॉन पल्स';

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
  String get rottenTomatoesCritics => 'सड़े हुए टमाटर (आलोचक)';

  @override
  String get rottenTomatoesAudience => 'सड़े हुए टमाटर (दर्शक)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'मेटाक्रिटिक';

  @override
  String get metacriticUser => 'मेटाक्रिटिक (उपयोगकर्ता)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'एनीलिस्ट';

  @override
  String get communityRating => 'सामुदायिक रेटिंग';

  @override
  String get ratings => 'रेटिंग';

  @override
  String get additionalRatings => 'अतिरिक्त रेटिंग';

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
  String get showMdbListAndTmdbRatings => 'MDBList और TMDB रेटिंग दिखाएँ';

  @override
  String get ratingLabels => 'रेटिंग लेबल';

  @override
  String get showLabelsNextToIcons => 'रेटिंग आइकन के आगे लेबल दिखाएँ';

  @override
  String get ratingBadges => 'रेटिंग बैज';

  @override
  String get showDecorativeBadges => 'रेटिंग के पीछे सजावटी बैज दिखाएँ';

  @override
  String get episodeRatings => 'एपिसोड रेटिंग';

  @override
  String get showRatingsOnEpisodes => 'अलग-अलग एपिसोड पर रेटिंग दिखाएं';

  @override
  String get ratingSources => 'रेटिंग स्रोत';

  @override
  String get ratingSourcesDescription =>
      'पूरे ऐप में दिखाए गए रेटिंग स्रोतों को सक्षम और पुन: व्यवस्थित करें';

  @override
  String get pluginDetected => 'प्लगइन का पता चला';

  @override
  String get pluginNotDetected => 'प्लगइन का पता नहीं चला';

  @override
  String get pluginNotDetectedDescription =>
      'सर्वर प्लगइन फिलहाल पता नहीं चला है. स्थानीय सेटिंग्स अभी भी अपने सहेजे गए मानों या अंतर्निहित डिफ़ॉल्ट का उपयोग करती हैं।';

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
  String get recentRequests => 'हाल के अनुरोध';

  @override
  String get recentlyAdded => 'हाल ही में जोड़ा';

  @override
  String get trending => 'रुझान';

  @override
  String get popularMovies => 'लोकप्रिय फ़िल्में';

  @override
  String get movieGenres => 'मूवी शैलियाँ';

  @override
  String get upcomingMovies => 'आने वाली फिल्में';

  @override
  String get studios => 'स्टूडियो';

  @override
  String get popularSeries => 'लोकप्रिय श्रृंखला';

  @override
  String get seriesGenres => 'शृंखला शैलियाँ';

  @override
  String get upcomingSeries => 'आगामी शृंखला';

  @override
  String get networks => 'नेटवर्क';

  @override
  String get tags => 'टैग';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr डिस्कवरी पंक्तियाँ';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'पंक्तियों को डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get enableSeerr => 'Seerr चालू करें';

  @override
  String get showSeerrInNavigation =>
      'नेविगेशन में Seerr दिखाएँ (सर्वर प्लगइन ज़रूरी है)';

  @override
  String get seerrUnavailable =>
      'उपलब्ध नहीं, क्योंकि सर्वर प्लगइन में Seerr सपोर्ट बंद है।';

  @override
  String get nsfwFilter => 'एनएसएफडब्ल्यू फ़िल्टर';

  @override
  String get hideAdultContent => 'परिणामों में वयस्क सामग्री छिपाएँ';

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
  String get seerrNotificationsSection => 'सूचनाएँ';

  @override
  String get seerrNotifyNewRequestsTitle => 'नई अनुरोध सूचनाएँ';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'जब कोई अनुरोध भेजे तो मुझे बताएँ';

  @override
  String get seerrNotifyLibraryAddedTitle => 'अनुरोध अपडेट';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'स्वीकृत, अस्वीकृत, और आपकी लाइब्रेरी में जोड़े गए';

  @override
  String get seerrNotifyIssuesTitle => 'समस्या अपडेट';

  @override
  String get seerrNotifyIssuesSubtitle => 'नई समस्याएँ, जवाब, और समाधान';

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
  String get notificationsTitle => 'सूचनाएँ';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'लाइब्रेरी';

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
  String get notificationsRecordings => 'रिकॉर्डिंग';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'अन्य';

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
  String get notificationChannelGeneral => 'सामान्य';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'समस्याएँ';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'रिकॉर्डिंग';

  @override
  String loggedInAs(String username) {
    return 'इस रूप में लॉग इन: $username';
  }

  @override
  String get discoverRows => 'Seerr डिस्कवरी पेज';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr मुख्य पेज पर दिखाने के लिए पंक्तियाँ चालू करें। क्रम बदलने के लिए खींचें। कस्टम क्रम Moonbase के साथ सिंक होता है।';

  @override
  String get discoverRowsDescription =>
      'Seerr मुख्य पेज पर दिखाने के लिए पंक्तियाँ चालू करें। क्रम बदलने के लिए खींचें। कस्टम क्रम Moonbase के साथ सिंक होता है।';

  @override
  String get enabled => 'सक्षम';

  @override
  String get hidden => 'छिपा हुआ';

  @override
  String get aboutTitle => 'के बारे में';

  @override
  String versionValue(String version) {
    return 'संस्करण $version';
  }

  @override
  String get openSourceLicenses => 'ओपन सोर्स लाइसेंस';

  @override
  String get sourceCode => 'सोर्स कोड';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'अभी अपडेट की जाँच करें';

  @override
  String get checksLatestDesktopRelease =>
      'इस प्लेटफ़ॉर्म के लिए नवीनतम डेस्कटॉप रिलीज़ की जाँच करता है';

  @override
  String get youAreUpToDate => 'आप अद्यतन हैं।';

  @override
  String get couldNotCheckForUpdates => 'अभी अपडेट की जांच नहीं की जा सकी.';

  @override
  String get noCompatibleUpdate =>
      'इस प्लेटफ़ॉर्म के लिए कोई संगत अद्यतन पैकेज़ नहीं मिला।';

  @override
  String get updateChecksNotSupported =>
      'इस प्लेटफ़ॉर्म पर अद्यतन जाँच समर्थित नहीं हैं।';

  @override
  String get updateNotificationsDisabled => 'अद्यतन सूचनाएं अक्षम हैं.';

  @override
  String get pleaseWaitBeforeChecking =>
      'कृपया दोबारा जाँच करने से पहले प्रतीक्षा करें।';

  @override
  String get latestUpdateAlreadyShown =>
      'नवीनतम अपडेट पहले ही दिखाया जा चुका था.';

  @override
  String get updateAvailable => 'उपलब्ध अद्यतन।';

  @override
  String updateAvailableVersion(String version) {
    return 'अपडेट उपलब्ध: v$version';
  }

  @override
  String get updateNotifications => 'अद्यतन सूचनाएं';

  @override
  String get showWhenUpdatesAvailable => 'अपडेट उपलब्ध होने पर दिखाएं';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version उपलब्ध है';
  }

  @override
  String get readReleaseNotes => 'रिलीज़ नोट्स पढ़ें';

  @override
  String get downloadingUpdate => 'अद्यतन स्थिति डाउनलोड हो रही है...';

  @override
  String get updateDownloadFailed =>
      'अद्यतन डाउनलोड विफल रहा. कृपया पुन: प्रयास करें।';

  @override
  String get openReleasesPage => 'रिलीज़ पेज खोलें';

  @override
  String get navigation => 'मार्गदर्शन';

  @override
  String get watchedIndicatorsBackdrops => 'संकेतक, पृष्ठभूमियाँ देखीं';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'फोकस रंग, देखे गए संकेतक, पृष्ठभूमि';

  @override
  String get navbarStyleToolbarAppearance =>
      'नेवबार शैली, टूलबार बटन, उपस्थिति';

  @override
  String get featuredContentAppearance =>
      'विशेष रुप से प्रदर्शित सामग्री, उपस्थिति';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'इमेज कैश सीमा';

  @override
  String get clearImageCache => 'इमेज कैश साफ़ करें';

  @override
  String get imageCacheCleared => 'इमेज कैश साफ़ हो गया';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get browse => 'ब्राउज़';

  @override
  String get noResults => 'कोई परिणाम नहीं';

  @override
  String get seerrAvailableStatus => 'उपलब्ध';

  @override
  String get seerrRequestedStatus => 'अनुरोध किया';

  @override
  String get seerrDownloading => 'डाउनलोड';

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
    return 'डाउनलोड हो रहा है · $percent%';
  }

  @override
  String get seerrImportingStatus => 'इंपोर्ट हो रहा है';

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
    return '$count आइटम';
  }

  @override
  String get seerrSettings => 'Seerr सेटिंग्स';

  @override
  String get requestMore => 'अधिक अनुरोध करें';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'अनुरोध';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'अनुरोध को रद्द करें';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moonfin में खेलें';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return '$name द्वारा अनुरोधित';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'मंज़ूरी देना';

  @override
  String get declineAction => 'गिरावट';

  @override
  String get similar => 'समान';

  @override
  String get recommendations => 'सिफारिशों';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" का अनुरोध रद्द करें?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" के $count अनुरोध रद्द करें?';
  }

  @override
  String get keep => 'रखना';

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
      'आपकी Moonfin लाइब्रेरी में आइटम नहीं मिला';

  @override
  String get errorSearchingLibrary => 'लाइब्रेरी खोजने में त्रुटि';

  @override
  String budgetAmount(String amount) {
    return 'बजट: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'आय: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type का अनुरोध करें';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'अनुरोध सबमिट करें';

  @override
  String get allSeasons => 'सभी मौसम';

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
  String get advancedOptions => 'उन्नत विकल्प';

  @override
  String get noServiceServersConfigured =>
      'कोई सेवा सर्वर कॉन्फ़िगर नहीं किया गया';

  @override
  String get server => 'सर्वर';

  @override
  String get qualityProfile => 'गुणवत्ता प्रोफ़ाइल';

  @override
  String get rootFolder => 'रूट फ़ोल्डर';

  @override
  String get showMore => 'और दिखाएँ';

  @override
  String get appearances => 'भूमिकाएँ';

  @override
  String get crewSection => 'कर्मी दल';

  @override
  String get noRequests => 'कोई अनुरोध नहीं';

  @override
  String get pendingStatus => 'लंबित';

  @override
  String get declinedStatus => 'अस्वीकृत';

  @override
  String get partiallyAvailable => 'आंशिक रूप से उपलब्ध';

  @override
  String get downloadingStatus => 'डाउनलोड';

  @override
  String get approvedStatus => 'अनुमत';

  @override
  String get notRequestedStatus => 'अनुरोधित नहीं';

  @override
  String get blocklistedStatus => 'ब्लॉकलिस्टेड';

  @override
  String get deletedStatus => 'हटाए गए';

  @override
  String get failedStatus => 'विफल';

  @override
  String get processingStatus => 'प्रोसेस हो रहा है';

  @override
  String modifiedByName(String name) {
    return '$name द्वारा संशोधित';
  }

  @override
  String get completedStatus => 'पूरा हुआ';

  @override
  String get requestErrorDuplicate =>
      'इस टाइटल का अनुरोध पहले ही किया जा चुका है';

  @override
  String get requestErrorQuota => 'अनुरोध की सीमा पूरी हो गई';

  @override
  String get requestErrorBlocklisted => 'यह टाइटल ब्लॉकलिस्ट में है';

  @override
  String get requestErrorNoSeasons =>
      'अनुरोध करने के लिए कोई सीज़न बाकी नहीं है';

  @override
  String get requestErrorPermission =>
      'आपके पास यह अनुरोध करने की अनुमति नहीं है';

  @override
  String get seerrRequestsTitle => 'अनुरोध';

  @override
  String get seerrIssuesTitle => 'समस्याएँ';

  @override
  String get sortNewest => 'सबसे नए';

  @override
  String get sortLastModified => 'अंतिम बार संशोधित';

  @override
  String get noIssues => 'कोई समस्या नहीं';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit में से $remaining फ़िल्म अनुरोध बाकी';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit में से $remaining सीज़न अनुरोध बाकी';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name का हिस्सा';
  }

  @override
  String get viewCollection => 'कलेक्शन देखें';

  @override
  String get requestCollection => 'कलेक्शन का अनुरोध करें';

  @override
  String requestMoviesCount(int count) {
    return '$count फ़िल्मों का अनुरोध करें';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total में से $current का अनुरोध हो रहा है...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count फ़िल्मों का अनुरोध किया गया';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total में से $ok फ़िल्मों का अनुरोध किया गया';
  }

  @override
  String get reportIssue => 'समस्या बताएँ';

  @override
  String get issueTypeVideo => 'वीडियो';

  @override
  String get issueTypeAudio => 'ऑडियो';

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
  String get whatsWrong => 'क्या समस्या है?';

  @override
  String get allEpisodes => 'सभी एपिसोड';

  @override
  String get episode => 'एपिसोड';

  @override
  String get openStatus => 'खुला';

  @override
  String get resolvedStatus => 'हल हो गई';

  @override
  String get resolveAction => 'हल करें';

  @override
  String get reopenAction => 'फिर से खोलें';

  @override
  String reportedByName(String name) {
    return '$name द्वारा रिपोर्ट की गई';
  }

  @override
  String commentsCount(int count) {
    return '$count टिप्पणियाँ';
  }

  @override
  String get addComment => 'टिप्पणी जोड़ें';

  @override
  String get deleteIssueConfirm => 'यह समस्या हटाएँ?';

  @override
  String get submitReport => 'रिपोर्ट भेजें';

  @override
  String get tmdbScore => 'TMDB स्कोर';

  @override
  String get releaseDateLabel => 'रिलीज़ की तारीख';

  @override
  String get firstAirDateLabel => 'पहली हवाई तारीख';

  @override
  String get revenueLabel => 'आय';

  @override
  String get runtimeLabel => 'क्रम';

  @override
  String get budgetLabel => 'बजट';

  @override
  String get originalLanguageLabel => 'मूल भाषा';

  @override
  String get seasonsLabel => 'सीज़न';

  @override
  String get episodesLabel => 'एपिसोड';

  @override
  String get access => 'पहुँच';

  @override
  String get add => 'जोड़ें';

  @override
  String get address => 'पता';

  @override
  String get analytics => 'एनालिटिक्स';

  @override
  String get catalog => 'सूची';

  @override
  String get content => 'सामग्री';

  @override
  String get copy => 'प्रतिलिपि';

  @override
  String get create => 'बनाएं';

  @override
  String get disable => 'अक्षम करना';

  @override
  String get done => 'हो गया';

  @override
  String get edit => 'संपादित करें';

  @override
  String get encoding => 'एन्कोडिंग';

  @override
  String get error => 'गलती';

  @override
  String get forward => 'आगे';

  @override
  String get general => 'सामान्य';

  @override
  String get go => 'जाना';

  @override
  String get install => 'स्थापित करना';

  @override
  String get installed => 'स्थापित';

  @override
  String get interval => 'अंतराल';

  @override
  String get name => 'नाम';

  @override
  String get networking => 'नेटवर्किंग';

  @override
  String get next => 'अगला';

  @override
  String get path => 'पथ';

  @override
  String get paused => 'रुका हुआ';

  @override
  String get permissions => 'अनुमतियां';

  @override
  String get processing => 'प्रसंस्करण';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get provider => 'प्रदाता';

  @override
  String get refresh => 'ताज़ा करना';

  @override
  String get remote => 'रिमोट';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get revoke => 'रद्द करना';

  @override
  String get role => 'भूमिका';

  @override
  String get root => 'जड़';

  @override
  String get run => 'दौड़ना';

  @override
  String get search => 'खोजें';

  @override
  String get select => 'चुनना';

  @override
  String get send => 'भेजना';

  @override
  String get sessions => 'सत्र';

  @override
  String get set => 'तय करना';

  @override
  String get status => 'स्थिति';

  @override
  String get stop => 'रोकें';

  @override
  String get streaming => 'स्ट्रीमिंग';

  @override
  String get time => 'समय';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'अनइंस्टॉल करें';

  @override
  String get up => 'ऊपर';

  @override
  String get update => 'अद्यतन';

  @override
  String get upload => 'अपलोड करें';

  @override
  String get unmute => 'अनम्यूट';

  @override
  String get mute => 'म्यूट करें';

  @override
  String get branding => 'ब्रांडिंग';

  @override
  String get adminDrawerDashboard => 'डैशबोर्ड';

  @override
  String get adminDrawerAnalytics => 'एनालिटिक्स';

  @override
  String get adminDrawerSettings => 'सेटिंग्स';

  @override
  String get adminDrawerBranding => 'ब्रांडिंग';

  @override
  String get adminDrawerUsers => 'उपयोगकर्ताओं';

  @override
  String get adminDrawerLibraries => 'लाइब्रेरीज़';

  @override
  String get adminDrawerDisplay => 'डिस्प्ले';

  @override
  String get adminDrawerMetadata => 'मेटाडेटा';

  @override
  String get adminDrawerNfo => 'NFO सेटिंग्स';

  @override
  String get adminDrawerTranscoding => 'ट्रांसकोडिंग';

  @override
  String get adminDrawerResume => 'जारी रखें';

  @override
  String get adminDrawerStreaming => 'स्ट्रीमिंग';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'उपकरण';

  @override
  String get adminDrawerActivity => 'गतिविधि';

  @override
  String get adminDrawerNetworking => 'नेटवर्किंग';

  @override
  String get adminDrawerApiKeys => 'एपीआई कुंजी';

  @override
  String get adminDrawerBackups => 'बैकअप';

  @override
  String get adminDrawerLogs => 'लॉग्स';

  @override
  String get adminDrawerScheduledTasks => 'नियत कार्य';

  @override
  String get adminDrawerPlugins => 'प्लग-इन';

  @override
  String get adminDrawerRepositories => 'डेटा संग्रह स्थान';

  @override
  String get adminDrawerLiveTv => 'लाइव टीवी';

  @override
  String get adminExitTooltip => 'व्यवस्थापक से बाहर निकलें';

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
  String get adminEmbyConnect => 'Emby कनेक्ट करें';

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
  String get adminTranscodingHwaAdvanced => 'उन्नत';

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
  String get adminExternalIdTypeBook => 'किताब';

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
  String get adminImageTypeMenu => 'मेन्यू';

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
  String get adminMetadataFieldArtists => 'कलाकार';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'एल्बम';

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
  String get adminMetadataSectionRatings => 'रेटिंग';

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
  String get adminLiveTvTabRecordings => 'रिकॉर्डिंग';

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
  String get adminLogLevelNone => 'कोई नहीं';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'विफल';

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
  String get adminLogWatch => 'देखें';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'सिंहावलोकन';

  @override
  String get adminGroupLibrary => 'लाइब्रेरी';

  @override
  String get adminGroupPlayback => 'प्लेबैक';

  @override
  String get adminGroupPeople => 'लोग';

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
  String get adminDashboardLoadFailed => 'डैशबोर्ड लोड करने में विफल';

  @override
  String get adminMediaOverview => 'मीडिया अवलोकन';

  @override
  String get adminMediaTotalsError => 'सर्वर मीडिया योग लोड नहीं किया जा सका.';

  @override
  String get adminMediaOverviewSubtitle =>
      'इस सर्वर पर कितनी सामग्री है, इस पर एक त्वरित नज़र डालें।';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'प्लगइन अपडेट उपलब्ध: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'पुनः आरंभ की ज़रूरत वाले प्लगइन: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'विफल शेड्यूल्ड कार्य: $count';
  }

  @override
  String get analyticsMediaDistribution => 'मीडिया वितरण';

  @override
  String get analyticsVideoCodecs => 'वीडियो कोडेक्स';

  @override
  String get analyticsAudioCodecs => 'ऑडियो कोडेक्स';

  @override
  String get analyticsContainers => 'कंटेनरों';

  @override
  String get analyticsTopGenres => 'शीर्ष शैलियाँ';

  @override
  String get analyticsReleaseYears => 'रिलीज़ वर्ष';

  @override
  String get analyticsContentRatings => 'सामग्री रेटिंग';

  @override
  String get analyticsRuntimeBuckets => 'रनटाइम बकेट';

  @override
  String get analyticsFileFormats => 'फ़ाइल प्रारूप';

  @override
  String get analyticsNoData => 'कोई डेटा मौजूद नहीं।';

  @override
  String get adminServerInfo => 'सर्वर जानकारी';

  @override
  String get adminRestartPending => 'पुनः आरंभ लंबित';

  @override
  String get adminServerPaths => 'सर्वर पथ';

  @override
  String get adminServerActions => 'सर्वर क्रियाएँ';

  @override
  String get adminRestartServer => 'सर्वर पुनः प्रारंभ करें';

  @override
  String get adminShutdownServer => 'सर्वर बंद करें';

  @override
  String get adminLibraryScanStarted => 'लाइब्रेरी स्कैन प्रारंभ हुआ';

  @override
  String errorGeneric(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get adminServerRebootInProgress => 'सर्वर रीबूट प्रगति पर है';

  @override
  String get adminServerRebootMessage =>
      'सर्वर रीबूट प्रगति पर है, कृपया पुनः आरंभ करें Moonfin';

  @override
  String get adminActiveSessions => 'सक्रिय सत्र';

  @override
  String get adminSessionsLoadFailed => 'सत्र लोड करने में विफल';

  @override
  String get adminNoActiveSessions => 'कोई सक्रिय सत्र नहीं';

  @override
  String get adminRecentActivity => 'हाल की गतिविधि';

  @override
  String get adminNoRecentActivity => 'कोई हालिया गतिविधि नहीं';

  @override
  String adminCommandFailed(String error) {
    return 'कमांड विफल: $error';
  }

  @override
  String get adminSendMessage => 'मेसेज भेजें';

  @override
  String get adminMessageTextHint => 'संदेश पाठ';

  @override
  String get adminSetVolume => 'वॉल्यूम सेट करें';

  @override
  String get sessionPrev => 'पिछला';

  @override
  String get sessionRewind => 'रिवाइंड';

  @override
  String get sessionForward => 'आगे';

  @override
  String get sessionNext => 'अगला';

  @override
  String get sessionVolumeDown => 'वॉल्यूम -';

  @override
  String get sessionVolumeUp => 'वॉल्यूम +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'अब खेल रहे हैं';

  @override
  String get volume => 'वॉल्यूम';

  @override
  String get actions => 'कार्रवाई';

  @override
  String get videoCodec => 'वीडियो कोडेक';

  @override
  String get audioCodec => 'ऑडियो कोडेक';

  @override
  String get hwAccel => 'एचडब्ल्यू एक्सेल';

  @override
  String get completion => 'समापन';

  @override
  String get adminClearDates => 'स्पष्ट तिथियाँ';

  @override
  String get adminActivitySeverityAll => 'सभी गंभीरता स्तर';

  @override
  String get adminActivityDateRange => 'तारीख़ की सीमा';

  @override
  String adminActivityLoadFailed(String error) {
    return 'गतिविधि लॉग लोड नहीं हो सका: $error';
  }

  @override
  String get adminNoActivityEntries => 'कोई गतिविधि प्रविष्टियाँ नहीं';

  @override
  String get adminEditDeviceName => 'डिवाइस का नाम संपादित करें';

  @override
  String get adminCustomName => 'प्रचलित नाम';

  @override
  String get adminDeviceNameUpdated => 'डिवाइस का नाम अपडेट किया गया';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'डिवाइस अपडेट नहीं हो सका: $error';
  }

  @override
  String get adminDeleteDevice => 'डिवाइस हटाएँ';

  @override
  String get adminDeviceDeleted => 'डिवाइस हटा दिया गया';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'डिवाइस हटाया नहीं जा सका: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'डिवाइस \"$name\" हटाएँ? उपयोगकर्ता को इस डिवाइस पर फिर से साइन इन करना होगा।';
  }

  @override
  String get adminDeleteAllDevices => 'सभी डिवाइस हटाएँ';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count डिवाइस हटाएँ? प्रभावित उपयोगकर्ताओं को फिर से साइन इन करना होगा। आपका मौजूदा डिवाइस प्रभावित नहीं होगा।';
  }

  @override
  String get adminDevicesDeletedAll => 'डिवाइस हटा दिए गए';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'कुछ डिवाइस हटा दिए गए; $count नहीं हटाए जा सके।';
  }

  @override
  String get adminDevicesLoadFailed => 'डिवाइस लोड करने में विफल';

  @override
  String get adminSearchDevices => 'उपकरण खोजें';

  @override
  String get adminThisDevice => 'यह डिवाइस';

  @override
  String get adminEditName => 'नाम संपादित करें';

  @override
  String get adminLibrariesLoadFailed => 'लाइब्रेरीज़ लोड करने में विफल';

  @override
  String get adminNoLibraries => 'कोई लाइब्रेरी कॉन्फ़िगर नहीं की गई';

  @override
  String get adminScanAllLibraries => 'सभी पुस्तकालयों को स्कैन करें';

  @override
  String get adminAddLibrary => 'लाइब्रेरी जोड़ें';

  @override
  String adminScanFailed(String error) {
    return 'स्कैन शुरू नहीं हो सका: $error';
  }

  @override
  String get adminRenameLibrary => 'लाइब्रेरी का नाम बदलें';

  @override
  String get adminNewName => 'नया नाम';

  @override
  String adminLibraryRenamed(String name) {
    return 'लाइब्रेरी का नाम बदलकर \"$name\" किया गया';
  }

  @override
  String adminRenameFailed(String error) {
    return 'नाम नहीं बदला जा सका: $error';
  }

  @override
  String get adminDeleteLibrary => 'लाइब्रेरी हटाएँ';

  @override
  String adminLibraryDeleted(String name) {
    return 'लाइब्रेरी \"$name\" हटा दी गई';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'लाइब्रेरी हटाई नहीं जा सकी: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'पथ जोड़ा नहीं जा सका: $error';
  }

  @override
  String get adminRemovePath => 'पथ हटाएँ';

  @override
  String adminRemovePathConfirm(String path) {
    return 'इस लाइब्रेरी से \"$path\" हटाएँ?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'पथ हटाया नहीं जा सका: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'लाइब्रेरी लोड करने में विफल';

  @override
  String get adminNoMediaPaths => 'कोई मीडिया पथ कॉन्फ़िगर नहीं किया गया';

  @override
  String get adminAddPath => 'पथ जोड़ें';

  @override
  String get adminBrowseFilesystem => 'सर्वर फ़ाइल सिस्टम ब्राउज़ करें:';

  @override
  String get adminPreferredMetadataLanguage => 'पसंदीदा मेटाडेटा भाषा';

  @override
  String get adminMetadataLanguageHint => 'जैसे एन, डे, फ्र';

  @override
  String get adminMetadataCountryCode => 'मेटाडेटा देश कोड';

  @override
  String get adminMetadataCountryHint => 'जैसे यूएस, डीई, एफआर';

  @override
  String get adminLibraryTabPaths => 'पथ';

  @override
  String get adminLibraryTabOptions => 'विकल्प';

  @override
  String get adminLibraryTabDownloaders => 'डाउनलोडर';

  @override
  String get adminLibMetadataSavers => 'मेटाडेटा सेवर';

  @override
  String get adminLibSubtitleDownloaders => 'सबटाइटल डाउनलोडर';

  @override
  String get adminLibLyricDownloaders => 'लिरिक्स डाउनलोडर';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'मेटाडेटा डाउनलोडर: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'इमेज फ़ेचर: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'यह सर्वर इस लाइब्रेरी प्रकार के लिए कोई डाउनलोडर उपलब्ध नहीं कराता।';

  @override
  String get adminLibrarySectionGeneral => 'सामान्य';

  @override
  String get adminLibrarySectionMetadata => 'मेटाडेटा';

  @override
  String get adminLibrarySectionEmbedded => 'एम्बेडेड जानकारी';

  @override
  String get adminLibrarySectionSubtitles => 'सबटाइटल';

  @override
  String get adminLibrarySectionImages => 'इमेज';

  @override
  String get adminLibrarySectionSeries => 'सीरीज़';

  @override
  String get adminLibrarySectionMusic => 'संगीत';

  @override
  String get adminLibrarySectionMovies => 'फ़िल्में';

  @override
  String get adminLibRealtimeMonitor => 'रीयल-टाइम मॉनिटरिंग चालू करें';

  @override
  String get adminLibRealtimeMonitorHint =>
      'फ़ाइल बदलावों का पता लगाकर उन्हें अपने आप प्रोसेस करें।';

  @override
  String get adminLibEnablePhotos => 'फ़ोटो दिखाएँ';

  @override
  String get adminLibSaveLocalMetadata => 'आर्टवर्क मीडिया फ़ोल्डर में सहेजें';

  @override
  String get adminLibRefreshInterval => 'स्वचालित मेटाडेटा रीफ़्रेश';

  @override
  String get adminLibRefreshNever => 'कभी नहीं';

  @override
  String get adminLibDefault => 'डिफ़ॉल्ट';

  @override
  String get adminLibDisplayTitle => 'डिस्प्ले';

  @override
  String get adminLibDisplaySection => 'लाइब्रेरी डिस्प्ले';

  @override
  String get adminLibFolderView =>
      'सादे मीडिया फ़ोल्डर दिखाने के लिए फ़ोल्डर व्यू दिखाएँ';

  @override
  String get adminLibSpecialsInSeasons =>
      'स्पेशल एपिसोड उसी सीज़न में दिखाएँ जिसमें वे प्रसारित हुए थे';

  @override
  String get adminLibGroupMovies => 'फ़िल्मों को कलेक्शन में समूहित करें';

  @override
  String get adminLibGroupShows => 'शो को कलेक्शन में समूहित करें';

  @override
  String get adminLibExternalSuggestions => 'सुझावों में बाहरी सामग्री दिखाएँ';

  @override
  String get adminLibDateAddedSection => 'जोड़ने की तारीख़ का व्यवहार';

  @override
  String get adminLibDateAddedLabel => 'जोड़ने की तारीख़ यहाँ से लें';

  @override
  String get adminLibDateAddedImport => 'लाइब्रेरी में स्कैन होने की तारीख़';

  @override
  String get adminLibDateAddedFile => 'फ़ाइल बनने की तारीख़';

  @override
  String get adminLibMetadataTitle => 'मेटाडेटा और इमेज';

  @override
  String get adminLibMetadataLangSection => 'पसंदीदा मेटाडेटा भाषा';

  @override
  String get adminLibChaptersSection => 'चैप्टर';

  @override
  String get adminLibDummyChapterDuration => 'डमी चैप्टर अवधि (सेकंड)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'जिस मीडिया में चैप्टर नहीं हैं, उसके लिए बनाए गए चैप्टर की लंबाई। बंद करने के लिए 0 सेट करें।';

  @override
  String get adminLibChapterImageResolution => 'चैप्टर इमेज रिज़ॉल्यूशन';

  @override
  String get adminLibNfoTitle => 'NFO सेटिंग्स';

  @override
  String get adminLibNfoHelp =>
      'NFO मेटाडेटा Kodi और इस तरह के अन्य क्लाइंट के साथ काम करता है। ये सेटिंग्स उन सभी लाइब्रेरी पर लागू होती हैं जो NFO मेटाडेटा सहेजती हैं।';

  @override
  String get adminLibKodiUser =>
      'वह उपयोगकर्ता जिसका देखने का डेटा NFO फ़ाइलों में सहेजा जाए';

  @override
  String get adminLibSaveImagePaths => 'NFO फ़ाइलों में इमेज पथ सहेजें';

  @override
  String get adminLibPathSubstitution =>
      'NFO इमेज पथ के लिए पथ प्रतिस्थापन चालू करें';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart इमेज को extrathumbs फ़ोल्डर में कॉपी करें';

  @override
  String get adminLibNone => 'कोई नहीं';

  @override
  String adminLibRefreshDays(int days) {
    return '$days दिन';
  }

  @override
  String get adminLibEmbeddedTitles => 'एम्बेडेड टाइटल का उपयोग करें';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'एक्स्ट्रा के लिए एम्बेडेड टाइटल का उपयोग करें';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'एम्बेडेड एपिसोड जानकारी का उपयोग करें';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'एम्बेडेड सबटाइटल की अनुमति दें';

  @override
  String get adminLibEmbeddedAllowAll => 'सभी की अनुमति दें';

  @override
  String get adminLibEmbeddedAllowText => 'केवल टेक्स्ट';

  @override
  String get adminLibEmbeddedAllowImage => 'केवल इमेज';

  @override
  String get adminLibEmbeddedAllowNone => 'कोई नहीं';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'एम्बेडेड सबटाइटल मौजूद होने पर डाउनलोड छोड़ दें';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ऑडियो ट्रैक डाउनलोड भाषा से मेल खाने पर डाउनलोड छोड़ दें';

  @override
  String get adminLibRequirePerfectMatch =>
      'सबटाइटल का पूरी तरह मेल खाना ज़रूरी करें';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'सबटाइटल मीडिया फ़ोल्डर में सहेजें';

  @override
  String get adminLibChapterImageExtraction => 'चैप्टर इमेज निकालें';

  @override
  String get adminLibChapterImagesDuringScan =>
      'लाइब्रेरी स्कैन के दौरान चैप्टर इमेज निकालें';

  @override
  String get adminLibTrickplayExtraction => 'Trickplay इमेज निकालना चालू करें';

  @override
  String get adminLibTrickplayDuringScan =>
      'लाइब्रेरी स्कैन के दौरान Trickplay इमेज निकालें';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay इमेज मीडिया फ़ोल्डर में सहेजें';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'कई फ़ोल्डर में फैली सीरीज़ को अपने आप मर्ज करें';

  @override
  String get adminLibSeasonZeroName => 'सीज़न शून्य का प्रदर्शित नाम';

  @override
  String get adminLibLufsScan =>
      'ऑडियो नॉर्मलाइज़ेशन के लिए LUFS स्कैन चालू करें';

  @override
  String get adminLibPreferNonstandardArtist =>
      'गैर-मानक आर्टिस्ट टैग को प्राथमिकता दें';

  @override
  String get adminLibAutoAddToCollection =>
      'फ़िल्मों को अपने आप कलेक्शन में जोड़ें';

  @override
  String get adminLibraryNameRequired => 'लाइब्रेरी का नाम आवश्यक है';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'लाइब्रेरी बनाई नहीं जा सकी: $error';
  }

  @override
  String get adminLibraryName => 'पुस्तकालय का नाम';

  @override
  String get adminSelectedPaths => 'चयनित पथ:';

  @override
  String get adminCreateLibrary => 'लाइब्रेरी बनाएं';

  @override
  String get paths => 'पथ:';

  @override
  String get adminDisableUser => 'उपयोगकर्ता को अक्षम करें';

  @override
  String get adminEnableUser => 'उपयोगकर्ता सक्षम करें';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name को बंद करें? वे साइन इन नहीं कर पाएँगे।';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name को चालू करें? वे फिर से साइन इन कर पाएँगे।';
  }

  @override
  String adminUserDisabled(String name) {
    return 'उपयोगकर्ता \"$name\" बंद कर दिया गया';
  }

  @override
  String adminUserEnabled(String name) {
    return 'उपयोगकर्ता \"$name\" चालू कर दिया गया';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'उपयोगकर्ता नीति अपडेट नहीं हो सकी: $error';
  }

  @override
  String get adminUsersLoadFailed => 'उपयोगकर्ताओं को लोड करने में विफल';

  @override
  String get adminSearchUsers => 'उपयोगकर्ता खोजें';

  @override
  String get adminEditUser => 'यूजर को संपादित करो';

  @override
  String get adminAddUser => 'उपयोगकर्ता जोड़ें';

  @override
  String adminUserCreateFailed(String error) {
    return 'उपयोगकर्ता नहीं बनाया जा सका: $error';
  }

  @override
  String get adminCreateUser => 'उपयोगकर्ता बनाएं';

  @override
  String get adminPasswordOptional => 'पासवर्ड (वैकल्पिक)';

  @override
  String get adminUsernameRequired => 'उपयोक्तानाम खाली नहीं हो सकता';

  @override
  String adminSaveFailed(String error) {
    return 'सहेजा नहीं जा सका: $error';
  }

  @override
  String get adminPasswordsMismatch => 'सांकेतिक शब्द मेल नहीं खाते';

  @override
  String adminFailed(String error) {
    return 'विफल: $error';
  }

  @override
  String get adminUserLoadFailed => 'उपयोगकर्ता लोड करने में विफल';

  @override
  String get adminDeleteUser => 'उपयोगकर्ता हटाएँ';

  @override
  String get admin => 'व्यवस्थापक';

  @override
  String get adminFullAccessWarning =>
      'प्रशासकों के पास सर्वर तक पूरी पहुंच होती है. सावधानी से अनुदान दें.';

  @override
  String get administrator => 'प्रशासक';

  @override
  String get adminHiddenUser => 'छिपा हुआ उपयोगकर्ता';

  @override
  String get adminAllowMediaPlayback => 'मीडिया प्लेबैक की अनुमति दें';

  @override
  String get adminAllowAudioTranscoding => 'ऑडियो ट्रांसकोडिंग की अनुमति दें';

  @override
  String get adminAllowVideoTranscoding => 'वीडियो ट्रांसकोडिंग की अनुमति दें';

  @override
  String get adminAllowRemuxing => 'रीमक्सिंग की अनुमति दें';

  @override
  String get adminForceRemoteTranscoding =>
      'दूरस्थ स्रोत ट्रांसकोडिंग को बाध्य करें';

  @override
  String get adminAllowContentDownloading =>
      'सामग्री डाउनलोड करने की अनुमति दें';

  @override
  String get adminAllowPublicSharing => 'सार्वजनिक साझाकरण की अनुमति दें';

  @override
  String get adminAllowRemoteControl =>
      'अन्य उपयोगकर्ताओं को रिमोट कंट्रोल की अनुमति दें';

  @override
  String get adminAllowSharedDeviceControl =>
      'साझा डिवाइस नियंत्रण की अनुमति दें';

  @override
  String get adminAllowRemoteAccess => 'रिमोट एक्सेस की अनुमति दें';

  @override
  String get adminLeaveEmptyNoLimit => 'बिना किसी सीमा के खाली छोड़ दें';

  @override
  String get adminMaxActiveSessions => 'अधिकतम सक्रिय सत्र';

  @override
  String get adminAllowLiveTvAccess => 'लाइव टीवी एक्सेस की अनुमति दें';

  @override
  String get adminAllowLiveTvManagement => 'लाइव टीवी प्रबंधन की अनुमति दें';

  @override
  String get adminAllowCollectionManagement => 'संग्रह प्रबंधन की अनुमति दें';

  @override
  String get adminAllowSubtitleManagement => 'उपशीर्षक प्रबंधन की अनुमति दें';

  @override
  String get adminAllowLyricManagement => 'गीत प्रबंधन की अनुमति दें';

  @override
  String get adminEnableAllLibraryAccess =>
      'सभी पुस्तकालयों तक पहुंच सक्षम करें';

  @override
  String get adminChangePassword => 'पासवर्ड बदलें';

  @override
  String get adminNewPassword => 'नया पासवर्ड';

  @override
  String get adminConfirmPassword => 'पासवर्ड की पुष्टि कीजिये';

  @override
  String get adminSetPassword => 'सांकेतिक शब्द लगना';

  @override
  String get adminResetPassword => 'पासवर्ड रीसेट';

  @override
  String get adminPasswordReset => 'पासवर्ड रीसेट';

  @override
  String get adminPasswordUpdated => 'पासवर्ड अपडेट किया गया';

  @override
  String get adminUserSettings => 'उपयोगकर्ता सेटिंग्स';

  @override
  String get adminLibraryAccess => 'पुस्तकालय प्रवेश';

  @override
  String get adminEnableAllDevices => 'सभी डिवाइस तक पहुंच सक्षम करें';

  @override
  String get adminEnableAllChannels => 'सभी चैनलों तक पहुंच सक्षम करें';

  @override
  String get adminParentalControl => 'अभिभावक नियंत्रण';

  @override
  String get adminMaxParentalRating => 'अधिकतम अनुमत आयु रेटिंग';

  @override
  String get adminMaxParentalRatingHint =>
      'इससे ऊँची रेटिंग वाला कॉन्टेंट इस उपयोगकर्ता से छिपा रहेगा।';

  @override
  String get adminParentalRatingNone => 'कोई नहीं';

  @override
  String get adminBlockUnratedItems =>
      'बिना रेटिंग या अपरिचित रेटिंग वाली आइटम ब्लॉक करें';

  @override
  String get adminUnratedBook => 'किताबें';

  @override
  String get adminUnratedChannelContent => 'चैनल';

  @override
  String get adminUnratedLiveTvChannel => 'लाइव TV';

  @override
  String get adminUnratedMovie => 'फ़िल्में';

  @override
  String get adminUnratedMusic => 'संगीत';

  @override
  String get adminUnratedTrailer => 'ट्रेलर';

  @override
  String get adminUnratedSeries => 'शोज़';

  @override
  String get adminAccessSchedules => 'एक्सेस शेड्यूल';

  @override
  String get adminAccessSchedulesHint =>
      'केवल नीचे दिए गए शेड्यूल के समय पर ही एक्सेस दें। कोई शेड्यूल न होने पर पूरे दिन एक्सेस मिलता है।';

  @override
  String get adminAddSchedule => 'शेड्यूल जोड़ें';

  @override
  String get adminScheduleDay => 'दिन';

  @override
  String get adminScheduleStart => 'शुरू';

  @override
  String get adminScheduleEnd => 'समाप्त';

  @override
  String get adminDayEveryday => 'हर दिन';

  @override
  String get adminDayWeekday => 'कार्यदिवस';

  @override
  String get adminDayWeekend => 'सप्ताहांत';

  @override
  String get adminDaySunday => 'रविवार';

  @override
  String get adminDayMonday => 'सोमवार';

  @override
  String get adminDayTuesday => 'मंगलवार';

  @override
  String get adminDayWednesday => 'बुधवार';

  @override
  String get adminDayThursday => 'गुरुवार';

  @override
  String get adminDayFriday => 'शुक्रवार';

  @override
  String get adminDaySaturday => 'शनिवार';

  @override
  String get adminAllowedTags => 'अनुमत टैग';

  @override
  String get adminAllowedTagsHint =>
      'केवल इन टैग वाला कॉन्टेंट दिखेगा। सब कुछ दिखाने के लिए खाली छोड़ें।';

  @override
  String get adminBlockedTags => 'ब्लॉक किए गए टैग';

  @override
  String get adminBlockedTagsHint =>
      'इन टैग वाला कॉन्टेंट इस उपयोगकर्ता से छिपा रहेगा।';

  @override
  String get adminAddTag => 'टैग जोड़ें';

  @override
  String get adminAuthProvider => 'प्रमाणीकरण प्रदाता';

  @override
  String get adminPasswordResetProvider => 'पासवर्ड रीसेट प्रदाता';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'लॉकआउट से पहले अधिकतम विफल लॉगिन प्रयास';

  @override
  String get adminLoginAttemptsHint =>
      'डिफ़ॉल्ट के लिए 0 सेट करें, या लॉकआउट बंद करने के लिए -1।';

  @override
  String get adminSyncPlayAccess => 'SyncPlay एक्सेस';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'ग्रुप बनाने और उनमें शामिल होने की अनुमति दें';

  @override
  String get adminSyncPlayJoin => 'ग्रुप में शामिल होने की अनुमति दें';

  @override
  String get adminSyncPlayNone => 'कोई एक्सेस नहीं';

  @override
  String get adminContentDeletionFolders =>
      'यहाँ से कॉन्टेंट हटाने की अनुमति दें';

  @override
  String get adminResetPasswordWarning =>
      'इससे पासवर्ड हट जाएगा. यूजर बिना पासवर्ड के लॉग इन कर सकेगा।';

  @override
  String adminServerReturnedHttp(int status) {
    return 'सर्वर ने HTTP $status लौटाया';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'क्या आप वाकई $name को हटाना चाहते हैं?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'उपयोगकर्ता \"$name\" हटा दिया गया';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'उपयोगकर्ता हटाया नहीं जा सका: $error';
  }

  @override
  String get adminCreateApiKey => 'एपीआई कुंजी बनाएं';

  @override
  String get adminAppName => 'ऐप का नाम';

  @override
  String get adminApiKeyCreated => 'एपीआई कुंजी बनाई गई';

  @override
  String get adminApiKeyCreatedNoToken =>
      'कुंजी सफलतापूर्वक बनाई गई. सर्वर ने टोकन वापस नहीं किया. सर्वर एपीआई कुंजियाँ जाँचें।';

  @override
  String get adminKeyCopied => 'कुंजी को क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'की नहीं बनाई जा सकी: $error';
  }

  @override
  String get adminKeyTokenMissing => 'सर्वर प्रतिक्रिया से कुंजी टोकन गायब है';

  @override
  String get adminRevokeApiKey => 'एपीआई कुंजी निरस्त करें';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name की की रद्द करें?';
  }

  @override
  String get adminApiKeyRevoked => 'एपीआई कुंजी निरस्त कर दी गई';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'की रद्द नहीं की जा सकी: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'एपीआई कुंजियाँ लोड करने में विफल';

  @override
  String get adminApiKeysTitle => 'एपीआई कुंजी';

  @override
  String get adminCreateKey => 'कुंजी बनाएँ';

  @override
  String get adminNoApiKeys => 'कोई एपीआई कुंजी नहीं मिली';

  @override
  String get adminUnknownApp => 'अज्ञात ऐप';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'टोकन: $token\\nबनाया गया: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'बैकअप बनाएँ';

  @override
  String get adminBackupDatabase => 'डेटाबेस';

  @override
  String get adminBackupDatabaseAlways => 'हमेशा शामिल';

  @override
  String get adminBackupMetadata => 'मेटाडेटा';

  @override
  String get adminBackupSubtitles => 'सबटाइटल';

  @override
  String get adminBackupTrickplay => 'Trickplay इमेज';

  @override
  String get adminCreatingBackup => 'बैकअप बनाया जा रहा है...';

  @override
  String get adminBackupCreated => 'बैकअप सफलतापूर्वक बनाया गया';

  @override
  String adminBackupCreateFailed(String error) {
    return 'बैकअप नहीं बनाया जा सका: $error';
  }

  @override
  String get adminBackupPathMissing => 'सर्वर प्रतिक्रिया में बैकअप पथ गायब है';

  @override
  String adminBackupManifest(String name) {
    return 'मैनिफ़ेस्ट: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'मैनिफ़ेस्ट लोड नहीं हो सका: $error';
  }

  @override
  String get adminConfirmRestore => 'पुनर्स्थापना की पुष्टि करें';

  @override
  String get adminRestoringBackup => 'बैकअप बहाल किया जा रहा है...';

  @override
  String adminRestoreFailed(String error) {
    return 'बैकअप रीस्टोर नहीं हो सका: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'बैकअप लोड करने में विफल';

  @override
  String get adminCreateBackup => 'बैकअप बनाएं';

  @override
  String get adminNoBackups => 'कोई बैकअप नहीं मिला';

  @override
  String get adminViewDetails => 'विवरण देखें';

  @override
  String get restore => 'पुनर्स्थापित करना';

  @override
  String get adminLogsLoadFailed => 'सर्वर लॉग लोड करने में विफल';

  @override
  String get adminNoLogFiles => 'कोई लॉग फ़ाइल नहीं मिली';

  @override
  String get adminLogCopied => 'लॉग क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get adminSaveLogFile => 'लॉग फ़ाइल सहेजें';

  @override
  String adminSavedTo(String path) {
    return '$path में सहेजा गया';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'फ़ाइल सहेजी नहीं जा सकी: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName लोड नहीं हो सकी';
  }

  @override
  String get adminSearchInLog => 'लॉग में खोजें';

  @override
  String get adminNoMatchingLines => 'कोई मेल खाती पंक्तियाँ नहीं';

  @override
  String adminTasksLoadFailed(String error) {
    return 'टास्क लोड नहीं हो सके: $error';
  }

  @override
  String get adminNoScheduledTasks => 'कोई निर्धारित कार्य नहीं मिला';

  @override
  String get adminNoTasksMatchFilter =>
      'कोई भी कार्य वर्तमान फ़िल्टर से मेल नहीं खाता';

  @override
  String adminTaskStartFailed(String error) {
    return 'टास्क शुरू नहीं हो सका: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'टास्क रोका नहीं जा सका: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'टास्क लोड नहीं हो सका: $error';
  }

  @override
  String get adminRunNow => 'अब दौड़े';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ट्रिगर हटाया नहीं जा सका: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ट्रिगर जोड़ा नहीं जा सका: $error';
  }

  @override
  String get adminLastExecution => 'अंतिम निष्पादन';

  @override
  String get adminTriggers => 'चलाता है';

  @override
  String get adminAddTrigger => 'ट्रिगर जोड़ें';

  @override
  String get adminNoTriggers => 'कोई ट्रिगर कॉन्फ़िगर नहीं किया गया';

  @override
  String get adminTriggerType => 'ट्रिगर प्रकार';

  @override
  String get adminNoLimit => 'कोई सीमा नहीं';

  @override
  String adminHours(String hours) {
    return '$hours घंटे';
  }

  @override
  String get adminDayOfWeek => 'सप्ताह का दिन';

  @override
  String get adminSearchPlugins => 'प्लगइन्स खोजें...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'प्लगइन चालू/बंद नहीं हो सका: $error';
  }

  @override
  String get adminUninstallPlugin => 'प्लगइन अनइंस्टॉल करें';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'क्या आप वाकई \"$name\" अनइंस्टॉल करना चाहते हैं?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'प्लगइन अनइंस्टॉल नहीं हो सका: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'पैकेज इंस्टॉल नहीं हो सका: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'अपडेट इंस्टॉल नहीं हो सका: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'प्लगइन लोड नहीं हो सके: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'कोई भी प्लगइन आपकी खोज से मेल नहीं खाता';

  @override
  String get adminNoPluginsInstalled => 'कोई प्लगइन्स स्थापित नहीं है';

  @override
  String adminInstallUpdate(String version) {
    return 'अपडेट इंस्टॉल करें (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'कैटलॉग लोड नहीं हो सका: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'कोई भी पैकेज आपकी खोज से मेल नहीं खाता';

  @override
  String get adminNoPackagesAvailable => 'कोई पैकेज उपलब्ध नहीं है';

  @override
  String get adminExperimentalIntegration => 'प्रायोगिक एकीकरण';

  @override
  String get adminExperimentalWarning =>
      'प्लगइन सेटिंग्स एकीकरण अभी भी प्रयोगात्मक है। हो सकता है कि कुछ सेटिंग पृष्ठ ठीक से प्रस्तुत न हों.';

  @override
  String get continueAction => 'जारी रखना';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'सर्वर रीस्टार्ट होने के बाद \"$name\" हटा दिया जाएगा';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'अनइंस्टॉल नहीं हो सका: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" को v$version पर अपडेट किया जा रहा है...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'प्लगइन लोड नहीं हो सका: $error';
  }

  @override
  String get adminPluginNotFound => 'प्लगइन नहीं मिला';

  @override
  String adminPluginVersion(String version) {
    return 'वर्शन $version';
  }

  @override
  String get adminEnablePlugin => 'प्लगइन सक्षम करें';

  @override
  String get adminPluginSettingsPage => 'प्लगइन सेटिंग पृष्ठ';

  @override
  String get adminRevisionHistory => 'संशोधन इतिहास';

  @override
  String get adminNoChangelog => 'कोई चेंजलॉग उपलब्ध नहीं है.';

  @override
  String get adminRemoveRepository => 'रिपोजिटरी हटाएँ';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'क्या आप वाकई \"$name\" हटाना चाहते हैं?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'रिपॉज़िटरी सहेजी नहीं जा सकीं: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'रिपॉज़िटरी लोड नहीं हो सकीं: $error';
  }

  @override
  String get adminRepositoryNameHint => 'जैसे Jellyfin स्थिर';

  @override
  String get adminRepositoryUrl => 'रिपोजिटरी यूआरएल';

  @override
  String get adminAddEntry => 'प्रविष्टि जोड़ें';

  @override
  String get adminInvalidUrl => 'असामान्य यूआरएल';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'प्लगइन सेटिंग्स लोड नहीं हो सकीं: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri नहीं खोला जा सका';
  }

  @override
  String get adminOpenInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get adminOpenExternally => 'बाह्य रूप से खोलें';

  @override
  String get adminGeneralSettings => 'सामान्य सेटिंग्स';

  @override
  String get adminServerName => 'सर्वर का नाम';

  @override
  String get adminPreferredMetadataCountry => 'पसंदीदा मेटाडेटा देश';

  @override
  String get adminCachePath => 'कैश पथ';

  @override
  String get adminMetadataPath => 'मेटाडेटा पथ';

  @override
  String get adminLibraryScanConcurrency => 'लाइब्रेरी स्कैन समवर्ती';

  @override
  String get adminParallelImageEncodingLimit => 'समानांतर छवि एन्कोडिंग सीमा';

  @override
  String get adminSlowResponseThreshold => 'धीमी प्रतिक्रिया सीमा (एमएस)';

  @override
  String get adminBrandingLoadFailed => 'ब्रांडिंग सेटिंग लोड करने में विफल';

  @override
  String get adminLoginDisclaimer => 'लॉगिन अस्वीकरण';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML लॉगिन फॉर्म के नीचे प्रदर्शित होता है';

  @override
  String get adminCustomCss => 'कस्टम सीएसएस';

  @override
  String get adminCustomCssHint => 'कस्टम सीएसएस वेब इंटरफ़ेस पर लागू किया गया';

  @override
  String get adminEnableSplashScreen => 'स्प्लैश स्क्रीन सक्षम करें';

  @override
  String get adminStreamingLoadFailed => 'स्ट्रीमिंग सेटिंग लोड करने में विफल';

  @override
  String get adminStreamingDescription =>
      'दूरस्थ कनेक्शन के लिए वैश्विक स्ट्रीमिंग बिटरेट सीमाएँ निर्धारित करें।';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'दूरस्थ क्लाइंट बिटरेट सीमा (एमबीपीएस)';

  @override
  String get adminLeaveEmptyForUnlimited => 'असीमित के लिए खाली या 0 छोड़ें';

  @override
  String get adminPlaybackLoadFailed => 'प्लेबैक सेटिंग लोड करने में विफल';

  @override
  String get adminHardwareAcceleration => 'हार्डवेयर एक्सिलरेशन';

  @override
  String get adminVaapiDevice => 'वीए-एपीआई डिवाइस';

  @override
  String get adminEnableHardwareEncoding => 'हार्डवेयर एन्कोडिंग सक्षम करें';

  @override
  String get adminEnableHardwareDecoding =>
      'इसके लिए हार्डवेयर डिकोडिंग सक्षम करें:';

  @override
  String get adminEncodingThreads => 'एन्कोडिंग धागे';

  @override
  String get adminAutomatic => '0 = स्वचालित';

  @override
  String get adminTranscodingTempPath => 'ट्रांसकोडिंग अस्थायी पथ';

  @override
  String get adminEnableFallbackFont => 'फ़ॉलबैक फ़ॉन्ट सक्षम करें';

  @override
  String get adminFallbackFontPath => 'फ़ॉलबैक फ़ॉन्ट पथ';

  @override
  String get adminAllowSegmentDeletion => 'खंड हटाने की अनुमति दें';

  @override
  String get adminSegmentKeepSeconds => 'खंड रखें (सेकंड)';

  @override
  String get adminThrottleBuffering => 'थ्रॉटल बफ़रिंग';

  @override
  String get adminTrickplayLoadFailed => 'Trickplay सेटिंग्स लोड नहीं हो सकीं';

  @override
  String get adminEnableHardwareAcceleration => 'हार्डवेयर त्वरण सक्षम करें';

  @override
  String get adminEnableKeyFrameExtraction =>
      'केवल कुंजी फ़्रेम निष्कर्षण सक्षम करें';

  @override
  String get adminKeyFrameSubtitle => 'तेज़ लेकिन कम सटीकता';

  @override
  String get adminScanBehavior => 'व्यवहार को स्कैन करें';

  @override
  String get adminProcessPriority => 'प्रक्रिया प्राथमिकता';

  @override
  String get adminImageSettings => 'छवि सेटिंग्स';

  @override
  String get adminIntervalMs => 'अंतराल (एमएस)';

  @override
  String get adminCaptureFrameSubtitle => 'फ़्रेम को कितनी बार कैप्चर करना है';

  @override
  String get adminWidthResolutions => 'चौड़ाई संकल्प';

  @override
  String get adminTileWidth => 'टाइल की चौड़ाई';

  @override
  String get adminTileHeight => 'टाइल की ऊंचाई';

  @override
  String get adminQualitySubtitle => 'कम मान = बेहतर गुणवत्ता, बड़ी फ़ाइलें';

  @override
  String get adminProcessThreads => 'प्रक्रिया धागे';

  @override
  String get adminResumeLoadFailed => 'बायोडाटा सेटिंग लोड करने में विफल';

  @override
  String get adminResumeDescription =>
      'कॉन्फ़िगर करें जब सामग्री को आंशिक रूप से चलाया गया या पूरी तरह से चलाया गया के रूप में चिह्नित किया जाना चाहिए।';

  @override
  String get adminMinResumePercentage => 'न्यूनतम बायोडाटा प्रतिशत';

  @override
  String get adminMinResumeSubtitle =>
      'प्रगति को बचाने के लिए सामग्री को इस प्रतिशत से पहले चलाया जाना चाहिए';

  @override
  String get adminMaxResumePercentage => 'अधिकतम बायोडाटा प्रतिशत';

  @override
  String get adminMaxResumeSubtitle =>
      'इस प्रतिशत के बाद सामग्री को पूरी तरह से चलाया हुआ माना जाता है';

  @override
  String get adminMinResumeDuration => 'न्यूनतम बायोडाटा अवधि (सेकंड)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'इससे छोटे आइटम दोबारा शुरू नहीं किए जा सकते';

  @override
  String get adminMinAudiobookResume => 'न्यूनतम ऑडियोबुक बायोडाटा प्रतिशत';

  @override
  String get adminMaxAudiobookResume => 'अधिकतम ऑडियोबुक बायोडाटा प्रतिशत';

  @override
  String get adminNetworkingLoadFailed => 'नेटवर्किंग सेटिंग लोड करने में विफल';

  @override
  String get adminNetworkingWarning =>
      'नेटवर्किंग सेटिंग्स में बदलाव के लिए सर्वर को पुनरारंभ करने की आवश्यकता हो सकती है।';

  @override
  String get adminEnableRemoteAccess => 'रिमोट एक्सेस सक्षम करें';

  @override
  String get ports => 'बंदरगाहों';

  @override
  String get adminHttpPort => 'HTTP पोर्ट';

  @override
  String get adminHttpsPort => 'HTTPS पोर्ट';

  @override
  String get adminPublicHttpsPort => 'सार्वजनिक HTTPS पोर्ट';

  @override
  String get adminBaseUrl => 'आधार यूआरएल';

  @override
  String get adminBaseUrlHint => 'उदा. /jellyfin';

  @override
  String get https => 'HTTPS के';

  @override
  String get adminEnableHttps => 'HTTPS सक्षम करें';

  @override
  String get adminLocalNetwork => 'स्थानीय नेटवर्क';

  @override
  String get adminLocalNetworkAddresses => 'स्थानीय नेटवर्क पते';

  @override
  String get adminKnownProxies => 'ज्ञात प्रॉक्सी';

  @override
  String get adminRemoteIpFilter => 'रिमोट आईपी फ़िल्टर';

  @override
  String get adminRemoteIpFilterEntries => 'रिमोट आईपी फ़िल्टर';

  @override
  String get adminCertificatePath => 'प्रमाणपत्र पथ';

  @override
  String get whitelist => 'श्वेतसूची';

  @override
  String get blacklist => 'काला सूची में डालना';

  @override
  String get notSet => 'सेट नहीं';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'मेटाडेटा लोड नहीं हो सका: $error';
  }

  @override
  String get adminRefreshMetadata => 'मेटाडेटा ताज़ा करें';

  @override
  String get recursive => 'पुनरावर्ती';

  @override
  String get adminReplaceAllMetadata => 'सभी मेटाडेटा बदलें';

  @override
  String get adminMetadataRefreshRequested =>
      'मेटाडेटा ताज़ा करने का अनुरोध किया गया';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'मेटाडेटा रीफ़्रेश नहीं हो सका: $error';
  }

  @override
  String get adminNoRemoteMatches => 'कोई दूरस्थ मिलान नहीं मिला';

  @override
  String get adminRemoteResults => 'दूरस्थ परिणाम';

  @override
  String get adminRemoteMetadataApplied => 'दूरस्थ मेटाडेटा लागू किया गया';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'रिमोट खोज विफल रही: $error';
  }

  @override
  String get adminUpdateContentType => 'सामग्री प्रकार अद्यतन करें';

  @override
  String get adminContentType => 'सामग्री प्रकार';

  @override
  String get adminContentTypeUpdated => 'सामग्री प्रकार अद्यतन किया गया';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'कॉन्टेंट टाइप अपडेट नहीं हो सका: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'मेटाडेटा संपादक लोड करने में विफल';

  @override
  String get adminNoPeopleEntries => 'कोई भी व्यक्ति प्रवेश नहीं करता';

  @override
  String get adminNoExternalIds => 'कोई बाहरी आईडी उपलब्ध नहीं है';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType इमेज अपडेट हो गई';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'इमेज डाउनलोड नहीं हो सकी: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'असमर्थित छवि प्रारूप';

  @override
  String get adminImageReadFailed => 'चयनित छवि पढ़ने में विफल';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType इमेज अपलोड हो गई';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'इमेज अपलोड नहीं हो सकी: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType इमेज हटाएँ';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType इमेज हटा दी गई';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'इमेज हटाई नहीं जा सकी: $error';
  }

  @override
  String get adminAllProviders => 'सभी प्रदाता';

  @override
  String get adminNoRemoteImages => 'कोई दूरस्थ चित्र नहीं मिला';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'ट्यूनर खोज विफल रही: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U ट्यूनर';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'फ़ाइल या URL';

  @override
  String get adminTunerIpAddress => 'ट्यूनर का IP पता';

  @override
  String get adminTunerFriendlyName => 'फ़्रेंडली नाम';

  @override
  String get adminTunerUserAgent => 'यूज़र एजेंट';

  @override
  String get adminTunerCount => 'एक साथ कनेक्शन की सीमा';

  @override
  String get adminTunerCountHelp =>
      'ट्यूनर एक साथ जितनी अधिकतम स्ट्रीम की अनुमति देता है। असीमित के लिए 0 सेट करें।';

  @override
  String get adminTunerFallbackBitrate => 'फ़ॉलबैक अधिकतम स्ट्रीमिंग बिटरेट';

  @override
  String get adminTunerImportFavoritesOnly => 'केवल पसंदीदा चैनल इंपोर्ट करें';

  @override
  String get adminTunerAllowHwTranscoding =>
      'हार्डवेयर ट्रांसकोडिंग की अनुमति दें';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 ट्रांसकोडिंग कंटेनर की अनुमति दें';

  @override
  String get adminTunerAllowStreamSharing => 'स्ट्रीम शेयरिंग की अनुमति दें';

  @override
  String get adminTunerEnableStreamLooping => 'स्ट्रीम लूपिंग चालू करें';

  @override
  String get adminTunerIgnoreDts => 'DTS अनदेखा करें';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'इनपुट को नेटिव फ़्रेम रेट पर पढ़ें';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'फ़ाइल या URL';

  @override
  String get adminXmltvMoviePrefix => 'फ़िल्म प्रीफ़िक्स';

  @override
  String get adminXmltvMovieCategories => 'फ़िल्म श्रेणियाँ';

  @override
  String get adminXmltvCategoriesHelp =>
      'एक से ज़्यादा श्रेणियों को वर्टिकल बार से अलग करें।';

  @override
  String get adminXmltvKidsCategories => 'बच्चों की श्रेणियाँ';

  @override
  String get adminXmltvNewsCategories => 'समाचार श्रेणियाँ';

  @override
  String get adminXmltvSportsCategories => 'खेल श्रेणियाँ';

  @override
  String get adminSdUsername => 'उपयोगकर्ता नाम';

  @override
  String get adminSdPassword => 'पासवर्ड';

  @override
  String get adminSdCountry => 'देश';

  @override
  String get adminSdCountrySelect => 'देश चुनें';

  @override
  String get adminSdPostalCode => 'पिन कोड';

  @override
  String get adminEnableAllTuners => 'सभी ट्यूनर चालू करें';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ट्यूनर हटाया नहीं जा सका: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'प्रदाता हटाया नहीं जा सका: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'श्रृंखला रिकॉर्डिंग पथ';

  @override
  String get adminMovieRecordingPath => 'फ़िल्म रिकॉर्डिंग पथ';

  @override
  String get adminGuideDaysAuto => 'स्वचालित';

  @override
  String get adminRecordingPostProcessor => 'पोस्ट-प्रोसेसिंग एप्लिकेशन का पथ';

  @override
  String get adminRecordingPostProcessorArgs => 'पोस्ट-प्रोसेसर आर्ग्युमेंट';

  @override
  String get adminSaveRecordingNfo => 'रिकॉर्डिंग का NFO मेटाडेटा सहेजें';

  @override
  String get adminSaveRecordingImages => 'रिकॉर्डिंग की इमेज सहेजें';

  @override
  String get adminLiveTvSectionPaths => 'रिकॉर्डिंग पथ';

  @override
  String get adminLiveTvSectionPostProcessing => 'पोस्ट-प्रोसेसिंग';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'सेटिंग्स सहेजी नहीं जा सकीं: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'लाइव टीवी प्रशासन लोड करने में विफल';

  @override
  String get adminTunerDevices => 'ट्यूनर उपकरण';

  @override
  String get adminNoTunerHosts => 'कोई ट्यूनर होस्ट कॉन्फ़िगर नहीं किया गया';

  @override
  String get adminGuideProviders => 'मार्गदर्शक प्रदाता';

  @override
  String get adminGuideRefreshStarted => 'गाइड डेटा रीफ़्रेश शुरू हुआ';

  @override
  String get adminGuideRefreshUnavailable =>
      'इस सर्वर पर गाइड रीफ़्रेश टास्क उपलब्ध नहीं है।';

  @override
  String get adminNoListingProviders =>
      'कोई लिस्टिंग प्रदाता कॉन्फ़िगर नहीं किया गया';

  @override
  String get adminSettingsSaved => 'सेटिंग्स को सहेजा गया';

  @override
  String get adminBackupsNotAvailable =>
      'इस सर्वर बिल्ड पर बैकअप उपलब्ध नहीं हैं।';

  @override
  String get adminRestoreWarning1 =>
      'पुनर्स्थापित करने से सभी मौजूदा सर्वर डेटा को बैकअप डेटा से बदल दिया जाएगा।';

  @override
  String get adminRestoreWarning2 =>
      'वर्तमान सर्वर सेटिंग्स, उपयोगकर्ता और लाइब्रेरी डेटा को अधिलेखित कर दिया जाएगा।';

  @override
  String get adminRestoreWarning3 =>
      'पुनर्स्थापना के बाद सर्वर पुनः आरंभ होगा।';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'बैकअप $name अभी रीस्टोर करें?';
  }

  @override
  String get adminBackupsTitle => 'बैकअप';

  @override
  String get adminUnknownDate => 'अज्ञात तिथि';

  @override
  String get adminUnnamedBackup => 'अनाम बैकअप';

  @override
  String get adminApply => 'लागू करें';

  @override
  String get adminLogsTitle => 'सर्वर लॉग';

  @override
  String get adminLogsNewestFirst => 'नवीनतम प्रथम';

  @override
  String get adminLogsOldestFirst => 'सबसे पुराना पहले';

  @override
  String get adminLogsJustNow => 'बस अब';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes मि पहले';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours घं पहले';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days दि पहले';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName लोड नहीं हो सकी';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count मैच';
  }

  @override
  String get adminLogViewerNoMatches => 'कोई मेल खाती पंक्तियाँ नहीं';

  @override
  String get adminMetadataEditorTitle => 'मेटाडेटा संपादक';

  @override
  String get adminMetadataIdentify => 'पहचानें';

  @override
  String get adminMetadataType => 'प्रकार';

  @override
  String get adminMetadataDetails => 'विवरण';

  @override
  String get adminMetadataExternalIds => 'बाहरी आईडी';

  @override
  String get adminMetadataImages => 'इमेजिस';

  @override
  String get adminMetadataFieldTitle => 'शीर्षक';

  @override
  String get adminMetadataFieldSortTitle => 'शीर्षक क्रमबद्ध करें';

  @override
  String get adminMetadataFieldOriginalTitle => 'मूल शीर्षक';

  @override
  String get adminMetadataFieldPremiereDate => 'प्रीमियर तिथि (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'समाप्ति तिथि (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'उत्पादन वर्ष';

  @override
  String get adminMetadataFieldOfficialRating => 'आधिकारिक रेटिंग';

  @override
  String get adminMetadataFieldCommunityRating => 'सामुदायिक रेटिंग';

  @override
  String get adminMetadataFieldCriticRating => 'आलोचक रेटिंग';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'TAGLINE';

  @override
  String get adminMetadataFieldOverview => 'सिंहावलोकन';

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
  String get adminMetadataDisplayOrderTv => 'टीवी';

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
  String get adminMetadataPersonKindAuthor => 'लेखक';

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
  String get adminMetadataLockFieldName => 'नाम';

  @override
  String get adminMetadataLockFieldOverview => 'सिंहावलोकन';

  @override
  String get adminMetadataLockFieldGenres => 'शैलियां';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'लोग';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'क्रम';

  @override
  String get adminMetadataLockFieldStudios => 'स्टूडियो';

  @override
  String get adminMetadataLockFieldTags => 'टैग';

  @override
  String get adminMetadataGenres => 'शैलियां';

  @override
  String get adminMetadataTags => 'टैग';

  @override
  String get adminMetadataStudios => 'स्टूडियो';

  @override
  String get adminMetadataPeople => 'लोग';

  @override
  String get adminMetadataAddGenre => 'शैली जोड़ें';

  @override
  String get adminMetadataAddTag => 'टैग जोड़ें';

  @override
  String get adminMetadataAddStudio => 'स्टूडियो जोड़ें';

  @override
  String get adminMetadataAddPerson => 'व्यक्ति जोड़ें';

  @override
  String get adminMetadataEditPerson => 'व्यक्ति संपादित करें';

  @override
  String get adminMetadataRole => 'भूमिका';

  @override
  String get adminMetadataImagePrimary => 'प्राथमिक';

  @override
  String get adminMetadataImageBackdrop => 'पृष्ठभूमि';

  @override
  String get adminMetadataImageLogo => 'प्रतीक चिन्ह';

  @override
  String get adminMetadataImageBanner => 'बैनर';

  @override
  String get adminMetadataImageThumb => 'अँगूठा';

  @override
  String get adminMetadataProvider => 'प्रदाता';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType इमेज अपडेट हो गई';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType इमेज अपलोड हो गई';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType इमेज हटा दी गई';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'इमेज डाउनलोड नहीं हो सकी: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'चयनित छवि पढ़ने में विफल';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'इमेज अपलोड नहीं हो सकी: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType इमेज हटाएँ';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'यह आइटम से वर्तमान छवि को हटा देता है।';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'इमेज हटाई नहीं जा सकी: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType इमेज चुनें';
  }

  @override
  String get adminMetadataUpload => 'अपलोड करें';

  @override
  String get adminMetadataUpdate => 'अद्यतन';

  @override
  String get adminMetadataRemoteImage => 'दूरस्थ छवि';

  @override
  String get adminPluginsInstalled => 'स्थापित';

  @override
  String get adminPluginsCatalog => 'सूची';

  @override
  String get adminPluginsActive => 'सक्रिय';

  @override
  String get adminPluginsRestart => 'पुनः आरंभ करें';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'कोई भी प्लगइन आपकी खोज से मेल नहीं खाता';

  @override
  String get adminPluginsNoneInstalled => 'कोई प्लगइन्स स्थापित नहीं है';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'अपडेट उपलब्ध है: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'उपलब्ध अद्यतन';

  @override
  String get adminPluginsPendingRemoval => 'पुनरारंभ के बाद निष्कासन लंबित है';

  @override
  String get adminPluginsChangesPending =>
      'परिवर्तन पुनः आरंभ होने तक लंबित हैं';

  @override
  String get adminPluginsEnable => 'सक्षम';

  @override
  String get adminPluginsDisable => 'अक्षम करना';

  @override
  String get adminPluginsInstallUpdate => 'अद्यतन स्थापित करें';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'अपडेट इंस्टॉल करें (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'कोई भी पैकेज आपकी खोज से मेल नहीं खाता';

  @override
  String get adminPluginsCatalogEmpty => 'कोई पैकेज उपलब्ध नहीं है';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" इंस्टॉल हो रहा है...';
  }

  @override
  String get adminPluginDetailExperimental => 'प्रायोगिक एकीकरण';

  @override
  String get adminPluginDetailExperimentalContent =>
      'प्लगइन सेटिंग्स एकीकरण अभी भी प्रयोगात्मक है। हो सकता है कि कुछ फ़ील्ड या लेआउट अभी तक सही ढंग से प्रस्तुत न हों।';

  @override
  String get adminPluginDetailToggle404 =>
      'प्लगइन टॉगल करने में विफल. सर्वर को यह प्लगइन संस्करण नहीं मिल सका। प्लगइन्स को ताज़ा करने का प्रयास करें, फिर पुनः प्रयास करें।';

  @override
  String get adminPluginDetailToggleDioError =>
      'प्लगइन टॉगल करने में विफल. विवरण के लिए कृपया सर्वर लॉग जांचें।';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name सेटिंग्स';
  }

  @override
  String get adminPluginDetailDetails => 'विवरण';

  @override
  String get adminPluginDetailDeveloper => 'डेवलपर';

  @override
  String get adminPluginDetailRepository => 'कोष';

  @override
  String get adminPluginDetailBundled => 'बंडल';

  @override
  String get adminPluginDetailEnablePlugin => 'प्लगइन सक्षम करें';

  @override
  String get adminPluginDetailRestartRequired =>
      'परिवर्तनों को प्रभावी करने के लिए सर्वर पुनरारंभ की आवश्यकता होती है।';

  @override
  String get adminPluginDetailRemovalPending =>
      'सर्वर पुनरारंभ होने के बाद यह प्लगइन हटा दिया जाएगा.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'यह प्लगइन ख़राब हो गया है और हो सकता है कि ठीक से काम न करे।';

  @override
  String get adminPluginDetailNotSupported =>
      'यह प्लगइन वर्तमान सर्वर संस्करण द्वारा समर्थित नहीं है।';

  @override
  String get adminPluginDetailSuperseded =>
      'इस प्लगइन को एक नए संस्करण द्वारा प्रतिस्थापित कर दिया गया है।';

  @override
  String adminReposLoadFailed(String error) {
    return 'रिपॉज़िटरी लोड नहीं हो सकीं: $error';
  }

  @override
  String get adminReposRemoveTitle => 'रिपोजिटरी हटाएँ';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'क्या आप वाकई \"$name\" हटाना चाहते हैं?';
  }

  @override
  String get adminReposRemove => 'हटाएँ';

  @override
  String adminReposSaveFailed(String error) {
    return 'रिपॉज़िटरी सहेजी नहीं जा सकीं: $error';
  }

  @override
  String get adminReposEmpty => 'कोई रिपॉजिटरी कॉन्फ़िगर नहीं की गई';

  @override
  String get adminReposEmptySubtitle =>
      'उपलब्ध प्लगइन्स ब्राउज़ करने के लिए एक रिपॉजिटरी जोड़ें';

  @override
  String get adminReposUnnamed => '(अनाम)';

  @override
  String get adminReposEditTitle => 'रिपोजिटरी संपादित करें';

  @override
  String get adminReposAddTitle => 'रिपोजिटरी जोड़ें';

  @override
  String get adminReposUrl => 'रिपोजिटरी यूआरएल';

  @override
  String get adminReposNameHint => 'जैसे Jellyfin स्थिर';

  @override
  String get adminPluginSettingsInvalidUrl => 'असामान्य यूआरएल';

  @override
  String get adminGeneralSettingsTitle => 'सामान्य सेटिंग्स';

  @override
  String get adminGeneralMetadataLanguage => 'पसंदीदा मेटाडेटा भाषा';

  @override
  String get adminGeneralMetadataLanguageHint => 'जैसे एन, डे, फ्र';

  @override
  String get adminGeneralMetadataCountry => 'पसंदीदा मेटाडेटा देश';

  @override
  String get adminGeneralMetadataCountryHint => 'जैसे यूएस, डीई, एफआर';

  @override
  String get adminGeneralLibraryScanConcurrency => 'लाइब्रेरी स्कैन समवर्ती';

  @override
  String get adminGeneralImageEncodingLimit => 'समानांतर छवि एन्कोडिंग सीमा';

  @override
  String get adminUnknownError => 'अज्ञात त्रुटि';

  @override
  String get adminBrowse => 'ब्राउज़';

  @override
  String get adminCloseBrowser => 'ब्राउज़र बंद करें';

  @override
  String get adminNetworkingTitle => 'नेटवर्किंग';

  @override
  String get adminNetworkingRestartWarning =>
      'नेटवर्किंग सेटिंग्स में बदलाव के लिए सर्वर को पुनरारंभ करने की आवश्यकता हो सकती है।';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS सक्षम करें';

  @override
  String get adminNetworkingAddressHint => 'जैसे 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'ज्ञात प्रॉक्सी';

  @override
  String get adminNetworkingProxyHint => 'जैसे 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'श्वेतसूची';

  @override
  String get adminNetworkingBlacklist => 'काला सूची में डालना';

  @override
  String get adminNetworkingAddEntry => 'प्रविष्टि जोड़ें';

  @override
  String get adminBrandingTitle => 'ब्रांडिंग';

  @override
  String get adminBrandingLoginDisclaimer => 'लॉगिन अस्वीकरण';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML लॉगिन फॉर्म के नीचे प्रदर्शित होता है';

  @override
  String get adminBrandingCustomCss => 'कस्टम सीएसएस';

  @override
  String get adminBrandingCustomCssHint =>
      'कस्टम सीएसएस वेब इंटरफ़ेस पर लागू किया गया';

  @override
  String get adminBrandingEnableSplash => 'स्प्लैश स्क्रीन सक्षम करें';

  @override
  String get adminBrandingSplashUpload => 'इमेज अपलोड करें';

  @override
  String get adminBrandingSplashUploaded => 'स्प्लैशस्क्रीन अपडेट हो गई';

  @override
  String get adminBrandingSplashUploadFailed =>
      'स्प्लैशस्क्रीन अपलोड नहीं हो सकी';

  @override
  String get adminBrandingSplashDeleted => 'स्प्लैशस्क्रीन हटा दी गई';

  @override
  String get adminBrandingNoSplash => 'कोई कस्टम स्प्लैशस्क्रीन नहीं';

  @override
  String get adminPlaybackHwAccel => 'हार्डवेयर एक्सिलरेशन';

  @override
  String get adminPlaybackHwAccelLabel => 'हार्डवेयर एक्सिलरेशन';

  @override
  String get adminPlaybackEnableHwEncoding => 'हार्डवेयर एन्कोडिंग सक्षम करें';

  @override
  String get adminPlaybackQsvDevice => 'QSV डिवाइस';

  @override
  String get adminPlaybackEnhancedNvdec => 'एन्हांस्ड NVDEC डिकोडर चालू करें';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'सिस्टम के नेटिव हार्डवेयर डिकोडर को प्राथमिकता दें';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-बिट HEVC डिकोडिंग';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-बिट VP9 डिकोडिंग';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-बिट डिकोडिंग';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-बिट डिकोडिंग';

  @override
  String get adminPlaybackHwEncodingSection => 'हार्डवेयर एन्कोडिंग';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC एन्कोडिंग की अनुमति दें';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 एन्कोडिंग की अनुमति दें';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel लो-पावर H.264 एन्कोडर चालू करें';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel लो-पावर HEVC एन्कोडर चालू करें';

  @override
  String get adminPlaybackToneMapping => 'टोन मैपिंग';

  @override
  String get adminPlaybackEnableTonemapping => 'टोन मैपिंग चालू करें';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP टोन मैपिंग चालू करें';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox टोन मैपिंग चालू करें';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'टोन मैपिंग एल्गोरिदम';

  @override
  String get adminPlaybackTonemappingMode => 'टोन मैपिंग मोड';

  @override
  String get adminPlaybackTonemappingRange => 'टोन मैपिंग रेंज';

  @override
  String get adminPlaybackTonemappingDesat => 'टोन मैपिंग डीसैचुरेशन';

  @override
  String get adminPlaybackTonemappingPeak => 'टोन मैपिंग पीक';

  @override
  String get adminPlaybackTonemappingParam => 'टोन मैपिंग पैरामीटर';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP टोन मैपिंग ब्राइटनेस';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP टोन मैपिंग कंट्रास्ट';

  @override
  String get adminPlaybackEncoderPreset => 'एन्कोडर प्रीसेट';

  @override
  String get adminPlaybackH264Crf => 'H.264 एन्कोडिंग CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) एन्कोडिंग CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'डीइंटरलेस विधि';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'डीइंटरलेस करते समय फ़्रेम रेट दोगुना करें';

  @override
  String get adminPlaybackAudioSection => 'ऑडियो';

  @override
  String get adminPlaybackEnableAudioVbr => 'ऑडियो VBR एन्कोडिंग चालू करें';

  @override
  String get adminPlaybackDownmixBoost => 'ऑडियो डाउनमिक्स बूस्ट';

  @override
  String get adminPlaybackDownmixAlgorithm => 'स्टीरियो डाउनमिक्स एल्गोरिदम';

  @override
  String get adminPlaybackMaxMuxingQueue => 'अधिकतम मक्सिंग क्यू साइज़';

  @override
  String get adminPlaybackAutoOption => 'ऑटो';

  @override
  String get adminPlaybackEncoding => 'एन्कोडिंग';

  @override
  String get adminPlaybackEncodingThreads => 'एन्कोडिंग धागे';

  @override
  String get adminPlaybackFallbackFont => 'फ़ॉलबैक फ़ॉन्ट सक्षम करें';

  @override
  String get adminPlaybackFallbackFontPath => 'फ़ॉलबैक फ़ॉन्ट पथ';

  @override
  String get adminPlaybackStreaming => 'स्ट्रीमिंग';

  @override
  String get adminResumeVideo => 'वीडियो';

  @override
  String get adminResumeAudiobooks => 'ऑडियो पुस्तकें';

  @override
  String get adminStreamingBitrateLimit =>
      'दूरस्थ क्लाइंट बिटरेट सीमा (एमबीपीएस)';

  @override
  String get adminStreamingBitrateLimitHint => 'असीमित के लिए खाली या 0 छोड़ें';

  @override
  String get adminTrickplayHwAccel => 'हार्डवेयर त्वरण सक्षम करें';

  @override
  String get adminTrickplayHwEncoding => 'हार्डवेयर एन्कोडिंग सक्षम करें';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'केवल कुंजी फ़्रेम निष्कर्षण सक्षम करें';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'तेज़ लेकिन कम सटीकता';

  @override
  String get adminTrickplayNonBlocking => 'गैर अवरुद्ध';

  @override
  String get adminTrickplayBlocking => 'ब्लॉक कर रहा है';

  @override
  String get adminTrickplayPriorityHigh => 'उच्च';

  @override
  String get adminTrickplayPriorityAboveNormal => 'सामान्य से उपर';

  @override
  String get adminTrickplayPriorityNormal => 'सामान्य';

  @override
  String get adminTrickplayPriorityBelowNormal => 'सामान्य से नीचे';

  @override
  String get adminTrickplayPriorityIdle => 'निठल्ला';

  @override
  String get adminTrickplayImageSettings => 'छवि सेटिंग्स';

  @override
  String get adminTrickplayInterval => 'अंतराल (एमएस)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'फ़्रेम को कितनी बार कैप्चर करना है';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'अल्पविराम से अलग की गई पिक्सेल चौड़ाई (उदा. 320)';

  @override
  String get adminTrickplayQuality => 'गुणवत्ता';

  @override
  String get adminTrickplayQScale => 'गुणवत्ता पैमाना';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'कम मान = बेहतर गुणवत्ता, बड़ी फ़ाइलें';

  @override
  String get adminTrickplayJpegQuality => 'जेपीईजी गुणवत्ता';

  @override
  String get adminTrickplayProcessing => 'प्रसंस्करण';

  @override
  String get adminTasksEmpty => 'कोई निर्धारित कार्य नहीं मिला';

  @override
  String get adminTasksNoFilterMatch =>
      'कोई भी कार्य वर्तमान फ़िल्टर से मेल नहीं खाता';

  @override
  String get adminTaskCancelling => 'रद्द किया जा रहा है...';

  @override
  String get adminTaskRunning => 'दौड़ना...';

  @override
  String get adminTaskNeverRun => 'कभी नहीं चला';

  @override
  String get adminTaskStop => 'रोकें';

  @override
  String get adminRunningTasks => 'चल रहे टास्क';

  @override
  String get adminTaskRun => 'दौड़ना';

  @override
  String get adminTaskDetailLastExecution => 'अंतिम निष्पादन';

  @override
  String get adminTaskDetailStarted => 'शुरू कर दिया';

  @override
  String get adminTaskDetailEnded => 'समाप्त';

  @override
  String get adminTaskDetailDuration => 'अवधि';

  @override
  String get adminTaskDetailErrorLabel => 'गलती:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'रोज़ $time पर';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'हर $day को $time पर';
  }

  @override
  String get adminTaskTriggerStartup => 'एप्लिकेशन स्टार्टअप पर';

  @override
  String get adminTaskTriggerTypeDaily => 'दैनिक';

  @override
  String get adminTaskTriggerTypeWeekly => 'साप्ताहिक';

  @override
  String get adminTaskTriggerTypeInterval => 'एक अंतराल पर';

  @override
  String get adminTaskTriggerIntervalLabel => 'अंतराल';

  @override
  String get adminTaskTriggerEveryHour => 'हर घंटे';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'समय';

  @override
  String get adminActivityJustNow => 'बस अब';

  @override
  String get adminActivityLastHour => 'आखिरी घंटा';

  @override
  String get adminActivityToday => 'आज';

  @override
  String get adminActivityYesterday => 'कल';

  @override
  String get adminActivityOlder => 'पुराने';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days दि पहले';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours घं पहले';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes मि पहले';
  }

  @override
  String get adminActivityNow => 'अब';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes मि';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours घं';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days दि';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'सीक प्रीव्यू थंबनेल के लिए trickplay इमेज जनरेशन कॉन्फ़िगर करें।';

  @override
  String get adminNetworkingPublicHttpsPort => 'सार्वजनिक HTTPS पोर्ट';

  @override
  String get adminNetworkingBaseUrl => 'आधार यूआरएल';

  @override
  String get adminNetworkingBaseUrlHint => 'जैसे /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'सार्वजनिक HTTP पोर्ट';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS अनिवार्य करें';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'सभी रिमोट अनुरोधों को HTTPS पर रीडायरेक्ट करें। यदि सर्वर पर वैध प्रमाणपत्र नहीं है तो इसका कोई असर नहीं होगा।';

  @override
  String get adminNetworkingCertPassword => 'प्रमाणपत्र पासवर्ड';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 चालू करें';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 चालू करें';

  @override
  String get adminNetworkingLocalSubnets => 'LAN नेटवर्क';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'रिमोट आईपी फ़िल्टर';

  @override
  String get adminPlaybackVaapiDevice => 'वीए-एपीआई डिवाइस';

  @override
  String get adminPlaybackAutomatic => '0 = स्वचालित';

  @override
  String get adminPlaybackTranscodeTempPath => 'ट्रांसकोडिंग अस्थायी पथ';

  @override
  String get adminPlaybackSegmentDeletion => 'खंड हटाने की अनुमति दें';

  @override
  String get adminPlaybackSegmentKeep => 'खंड रखें (सेकंड)';

  @override
  String get adminPlaybackThrottleBuffering => 'थ्रॉटल बफ़रिंग';

  @override
  String get adminPlaybackThrottleDelay => 'थ्रॉटल देरी (सेकंड)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'चलते समय सबटाइटल निकालने की अनुमति दें';

  @override
  String get adminResumeMinPct => 'न्यूनतम बायोडाटा प्रतिशत';

  @override
  String get adminResumeMinPctSubtitle =>
      'प्रगति को बचाने के लिए सामग्री को इस प्रतिशत से पहले चलाया जाना चाहिए';

  @override
  String get adminResumeMaxPct => 'अधिकतम बायोडाटा प्रतिशत';

  @override
  String get adminResumeMaxPctSubtitle =>
      'इस प्रतिशत के बाद सामग्री को पूरी तरह से चलाया हुआ माना जाता है';

  @override
  String get adminResumeMinDuration => 'न्यूनतम बायोडाटा अवधि (सेकंड)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'इससे छोटे आइटम दोबारा शुरू नहीं किए जा सकते';

  @override
  String get adminTrickplayScanBehavior => 'व्यवहार को स्कैन करें';

  @override
  String get adminTrickplayProcessPriority => 'प्रक्रिया प्राथमिकता';

  @override
  String get adminTrickplayTileWidth => 'टाइल की चौड़ाई';

  @override
  String get adminTrickplayTileHeight => 'टाइल की ऊंचाई';

  @override
  String get adminTrickplayProcessThreads => 'प्रक्रिया धागे';

  @override
  String get adminTrickplayWidthResolutions => 'चौड़ाई संकल्प';

  @override
  String get adminMetadataDefault => 'गलती करना';

  @override
  String get adminMetadataContentTypeUpdated =>
      'सामग्री प्रकार अद्यतन किया गया';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'कंटेंट टाइप अपडेट नहीं हो सका: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'धीमी प्रतिक्रिया सीमा (एमएस)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'धीमी प्रतिक्रिया की चेतावनियाँ चालू करें';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect चालू करें';

  @override
  String get adminGeneralSectionServer => 'सर्वर';

  @override
  String get adminGeneralSectionMetadata => 'मेटाडेटा';

  @override
  String get adminGeneralSectionPaths => 'पाथ';

  @override
  String get adminGeneralSectionPerformance => 'प्रदर्शन';

  @override
  String get adminGeneralCachePath => 'कैश पथ';

  @override
  String get adminGeneralMetadataPath => 'मेटाडेटा पथ';

  @override
  String get adminGeneralServerName => 'सर्वर का नाम';

  @override
  String get adminGeneralDisplayLanguage => 'पसंदीदा डिस्प्ले भाषा';

  @override
  String get adminSettingsLoadFailed => 'सेटिंग्स लोड करने में विफल';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'मैपिंग अपडेट नहीं हो सकी: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'समय सीमा: $duration';
  }

  @override
  String get folders => 'फ़ोल्डर';

  @override
  String get libraries => 'लाइब्रेरीज़';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay अक्षम';

  @override
  String get syncPlayDisabledMessage =>
      'सिंक्रनाइज़ प्लेबैक का उपयोग करने के लिए सेटिंग्स में SyncPlay सक्षम करें।';

  @override
  String get syncPlayServerUnsupportedTitle => 'सर्वर असमर्थित';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay को Jellyfin सर्वर की आवश्यकता है। वर्तमान सर्वर इसका समर्थन नहीं करता.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay समूह';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay समूह';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# प्रतिभागी',
      one: '# प्रतिभागी',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'प्रतीक्षा पर ध्यान न दें';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'इस डिवाइस के बफ़र होने पर समूह को पकड़कर न रखें';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'धीमे सदस्यों की प्रतीक्षा किए बिना स्थानीय रूप से जारी रखें';

  @override
  String get syncPlayRepeat => 'दोहराना';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'एक';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'फेरबदल';

  @override
  String get syncPlayShuffleModeSorted => 'क्रमबद्ध';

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
  String get syncPlaySyncCurrentQueue => 'वर्तमान प्लेबैक कतार को सिंक करें';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'समूह कतार को स्थानीय स्तर पर जो चल रहा है उससे बदलें';

  @override
  String get syncPlayLeaveGroup => 'समूह छोड़ दें';

  @override
  String get syncPlayGroupQueue => 'समूह कतार';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'आइटम $index';
  }

  @override
  String get syncPlayPlayNow => 'अब खेलते हैं';

  @override
  String get syncPlayCreateNewGroup => 'एक नया समूह बनाएं';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'समूह नाम';

  @override
  String get syncPlayDefaultGroupName => 'मेरा SyncPlay समूह';

  @override
  String get syncPlayCreateGroup => 'समूह बनाना';

  @override
  String get syncPlayAvailableGroups => 'उपलब्ध समूह';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'कोई समूह उपलब्ध नहीं';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay समूह में शामिल हों?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay समूह में शामिल होने से आपकी वर्तमान प्लेबैक कतार प्रतिस्थापित हो सकती है। जारी रखना?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'जोड़ना';

  @override
  String get syncPlayStateIdle => 'निठल्ला';

  @override
  String get syncPlayStateWaiting => 'इंतज़ार में';

  @override
  String get syncPlayStatePaused => 'रुका हुआ';

  @override
  String get syncPlayStatePlaying => 'खेलना';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay ग्रुप में शामिल हुए';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName ने SyncPlay ग्रुप छोड़ा';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay पहुंच अस्वीकृत';

  @override
  String get syncPlayAccessDeniedMessage =>
      'आपके पास इस SyncPlay समूह में एक या अधिक आइटम तक पहुंच नहीं है। समूह स्वामी से लाइब्रेरी अनुमतियों को सत्यापित करने या एक अलग कतार चुनने के लिए कहें।';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName के साथ प्लेबैक सिंक हो रहा है';
  }

  @override
  String get voiceSearchUnavailable => 'ध्वनि खोज अनुपलब्ध है.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision डायरेक्ट प्ले विफल';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'इस Dolby Vision स्ट्रीम के लिए सीधा प्ले शुरू होने में विफल रहा। सर्वर ट्रांसकोड का उपयोग करके पुनः प्रयास करें?';

  @override
  String get retryWithTranscode => 'ट्रांसकोड के साथ पुनः प्रयास करें';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision समर्थित नहीं';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'यह डिवाइस Dolby Vision सामग्री को सीधे डीकोड नहीं कर सकता। HDR10 फ़ॉलबैक का उपयोग करें या सर्वर ट्रांसकोडिंग का अनुरोध करें।';

  @override
  String get rememberMyChoice => 'मेरी पसंद याद रखें';

  @override
  String get playHdr10Fallback => 'HDR10 फ़ॉलबैक चलाएं';

  @override
  String get requestTranscode => 'ट्रांसकोड का अनुरोध करें';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# पंक्तियाँ मिलीं',
      one: '# पंक्ति मिली',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get noItems => 'कोई आइटम नहीं';

  @override
  String get switchUser => 'उपयोगकर्ता बदलें';

  @override
  String get remoteControl => 'रिमोट कंट्रोल';

  @override
  String get mediaBarLoading => 'मीडिया बार लोड हो रहा है...';

  @override
  String get mediaBarError => 'मीडिया बार लोड होने में विफल रहा';

  @override
  String get offlineServerUnavailable =>
      'इंटरनेट से कनेक्ट है, लेकिन वर्तमान सर्वर अनुपलब्ध है।';

  @override
  String get offlineNoInternet =>
      'आप संपर्क में नहीं हैं। केवल डाउनलोड की गई सामग्री ही उपलब्ध है।';

  @override
  String get offlineFileNotAvailable => 'फ़ाइल उपलब्ध नहीं है';

  @override
  String get offlineSwitchServer => 'सर्वर स्विच करें';

  @override
  String get offlineSavedMedia => 'सहेजा गया मीडिया';

  @override
  String get offlineBannerTitle => 'आप ऑफ़लाइन हैं';

  @override
  String get offlineBannerSubtitle => 'आपके डाउनलोड दिखाए जा रहे हैं';

  @override
  String get serverUnreachableBannerTitle => 'आपके सर्वर तक नहीं पहुँच पा रहे';

  @override
  String get serverUnreachableBannerSubtitle =>
      'वापस आने तक डाउनलोड से चलाया जा रहा है';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'रिमोट प्लेबैक';

  @override
  String castControlFailed(String error) {
    return 'कास्ट नियंत्रण विफल: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind नियंत्रण';
  }

  @override
  String get castDeviceVolume => 'डिवाइस वॉल्यूम';

  @override
  String get castVolumeUnavailable => 'अनुपलब्ध';

  @override
  String castStopKind(String kind) {
    return '$kind रोकें';
  }

  @override
  String get audioLabel => 'ऑडियो';

  @override
  String get subtitlesLabel => 'उपशीर्षक';

  @override
  String get pinConfirmTitle => 'पिन की पुष्टि करें';

  @override
  String get pinSetTitle => 'पिन सेट करें';

  @override
  String get pinEnterTitle => 'पिन दर्ज करें';

  @override
  String get pinReenterToConfirm =>
      'पुष्टि करने के लिए अपना पिन पुनः दर्ज करें';

  @override
  String pinEnterNDigit(int length) {
    return '$length अंकों का PIN डालें';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'अपना $length अंकों का PIN डालें';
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
  String get pinIncorrect => 'ग़लत पिन';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'पिन मेल नहीं खाते';

  @override
  String get pinForgot => 'पिन भूल गए?';

  @override
  String get pinClear => 'साफ़ करें';

  @override
  String get pinBackspace => 'बैकस्पेस';

  @override
  String get quickConnectAuthorized => 'Quick Connect अनुरोध अधिकृत हो गया।';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect कोड अमान्य है या उसकी अवधि समाप्त हो चुकी है।';

  @override
  String get quickConnectNotSupported =>
      'इस सर्वर पर Quick Connect समर्थित नहीं है।';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect कोड अधिकृत नहीं हो सका।';

  @override
  String get quickConnectDisabled => 'इस सर्वर पर Quick Connect बंद है।';

  @override
  String get quickConnectForbidden =>
      'आपका खाता इस Quick Connect अनुरोध को अधिकृत नहीं कर सकता।';

  @override
  String get quickConnectNotFound =>
      'Quick Connect कोड नहीं मिला। नया कोड आज़माएँ।';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect विफल: $message';
  }

  @override
  String get quickConnectEnterCode => 'कोड दर्ज करें';

  @override
  String get quickConnectAuthorize => 'अधिकृत';

  @override
  String remoteCommandFailed(String error) {
    return 'कमांड विफल: $error';
  }

  @override
  String get remoteControlTitle => 'रिमोट कंट्रोल';

  @override
  String get remoteFailedToLoadSessions => 'सत्र लोड करने में विफल';

  @override
  String get remoteNoSessions => 'कोई नियंत्रणीय सत्र नहीं';

  @override
  String get remoteStartPlayback => 'किसी अन्य डिवाइस पर प्लेबैक प्रारंभ करें';

  @override
  String get unknownUser => 'अज्ञात';

  @override
  String get unknownItem => 'अज्ञात';

  @override
  String get remoteNothingPlaying => 'इस सत्र में कुछ भी नहीं चल रहा है';

  @override
  String get castingStarted => 'चयनित डिवाइस पर कास्टिंग प्रारंभ हो गई';

  @override
  String castingFailed(String error) {
    return 'कास्ट शुरू नहीं हो सका: $error';
  }

  @override
  String get noRemoteDevices => 'कोई रिमोट प्लेबैक डिवाइस उपलब्ध नहीं है.';

  @override
  String get noRemoteDevicesIos =>
      'कोई रिमोट प्लेबैक डिवाइस उपलब्ध नहीं है.\n\niOS पर, सिम्युलेटर में AirPlay लक्ष्य अनुपलब्ध हो सकते हैं।';

  @override
  String get trackActionPlayNext => 'अगला खेलें';

  @override
  String get trackActionViewDetails => 'विवरण देखें';

  @override
  String get trackActionAddToQueue => 'क़तार में जोड़ें';

  @override
  String get trackActionAddToPlaylist => 'प्लेलिस्ट में जोड़ें';

  @override
  String get trackActionCancelDownload => 'डाउनलोड रद्द करें';

  @override
  String get trackActionDeleteFromPlaylist => 'प्लेलिस्ट से हटाएँ';

  @override
  String get trackActionMoveUp => 'बढ़ाना';

  @override
  String get trackActionMoveDown => 'नीचे की ओर';

  @override
  String get trackActionRemoveFromFavorites => 'पसंदीदा से हटाएँ';

  @override
  String get trackActionAddToFavorites => 'पसंदीदा में जोड़े';

  @override
  String get trackActionGoToAlbum => 'एल्बम पर जाएँ';

  @override
  String get trackActionGoToArtist => 'कलाकार के पास जाएँ';

  @override
  String trackActionDownloading(String name) {
    return '$name डाउनलोड हो रहा है...';
  }

  @override
  String get trackActionDeletedFile => 'डाउनलोड की गई फ़ाइल हटा दी गई';

  @override
  String get trackActionDeleteFileFailed =>
      'डाउनलोड की गई फ़ाइल को हटाया नहीं जा सका';

  @override
  String get shuffleBy => 'द्वारा शफ़ल करें';

  @override
  String get shuffleLibrary => 'लाइब्रेरी';

  @override
  String get shuffleGenre => 'शैली';

  @override
  String get posterDisplayTitle => 'प्रदर्शन';

  @override
  String get posterImageType => 'छवि प्रकार';

  @override
  String get imageTypePoster => 'पोस्टर';

  @override
  String get imageTypeThumbnail => 'थंबनेल';

  @override
  String get imageTypeBanner => 'बैनर';

  @override
  String get playlistAddFailed => 'प्लेलिस्ट में जोड़ने में विफल';

  @override
  String get playlistCreateFailed => 'प्लेलिस्ट बनाने में विफल';

  @override
  String get playlistNew => 'नई प्लेलिस्ट';

  @override
  String get playlistCreate => 'बनाएं';

  @override
  String get playlistCreateNew => 'नई प्लेलिस्ट बनाएं';

  @override
  String get playlistNoneFound => 'कोई प्लेलिस्ट नहीं मिली';

  @override
  String get addToPlaylist => 'प्लेलिस्ट में जोड़ें';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'कोई गीत उपलब्ध नहीं';

  @override
  String get upNext => 'अगला';

  @override
  String get playNext => 'अगला खेलें';

  @override
  String get stillWatchingContent =>
      'प्लेबैक रोक दिया गया है. क्या आप अभी भी देख रहे हैं?';

  @override
  String get stillWatchingStop => 'रोकें';

  @override
  String get stillWatchingContinue => 'जारी रखना';

  @override
  String skipSegment(String segment) {
    return '$segment स्किप करें';
  }

  @override
  String get liveTv => 'लाइव टीवी';

  @override
  String get continueWatchingAndNextUp => 'देखना जारी रखें और आगे बढ़ें';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total डाउनलोड हो रहा है — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName डाउनलोड हो रहा है';
  }

  @override
  String get nextEpisode => 'अगला एपिसोड';

  @override
  String get moreFromThisSeason => 'इस सीज़न से अधिक';

  @override
  String get playerTooltipPlaybackSpeed => 'प्लेबैक गति';

  @override
  String get playerTooltipCastControls => 'कास्ट नियंत्रण';

  @override
  String get playerTooltipPlaybackQuality => 'बिटरेट';

  @override
  String get playerTooltipEnterFullscreen => 'फ़ुलस्क्रीन दर्ज करें';

  @override
  String get playerTooltipExitFullscreen => 'फ़ुलस्क्रीन से बाहर निकलें';

  @override
  String get playerTooltipFloatOnTop => 'शीर्ष पर तैरें';

  @override
  String get playerTooltipExitFloatOnTop => 'शीर्ष पर फ़्लोट अक्षम करें';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'परिदृश्य लॉक करें';

  @override
  String get playerTooltipUnlockOrientation => 'घूमने की अनुमति दें';

  @override
  String get playerTooltipPrevious => 'पिछला';

  @override
  String get playerTooltipSeekBack => 'वापस खोजो';

  @override
  String get playerTooltipSeekForward => 'आगे की तलाश करो';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'देखे गए के रूप में चिह्नित करें';

  @override
  String get contextMenuMarkUnwatched => 'न देखे गए के रूप में चिह्नित करें';

  @override
  String get contextMenuAddToFavorites => 'पसंदीदा में जोड़े';

  @override
  String get contextMenuRemoveFromFavorites => 'पसंदीदा से हटाएँ';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'श्रृंखला पर जाएँ';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Continue Watching से छिपाएँ';

  @override
  String get contextMenuHideFromNextUp => 'Next Up से छिपाएँ';

  @override
  String get contextMenuAddToCollection => 'कलेक्शन में जोड़ें';

  @override
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

  @override
  String get settingsAdministrationSubtitle => 'सर्वर प्रशासन पैनल तक पहुंचें';

  @override
  String get settingsDynamicContent => 'गतिशील सामग्री';

  @override
  String get settingsDynamicContentSubtitle => 'मीडिया बार और विज़ुअल ओवरले';

  @override
  String get settingsAboutSubtitle => 'ऐप संस्करण, कानूनी जानकारी और क्रेडिट';

  @override
  String get settingsSortServersBy => 'सर्वर को इसके अनुसार क्रमित करें';

  @override
  String get settingsLastUsed => 'अंतिम समय प्रयोग हुआ';

  @override
  String get settingsAlphabetical => 'वर्णमाला';

  @override
  String get settingsAllowSelfSignedCerts =>
      'सेल्फ़-साइन्ड प्रमाणपत्रों की अनुमति दें';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'सेल्फ़-साइन्ड या निजी-CA TLS प्रमाणपत्र वाले सर्वरों पर भरोसा करें। इसे केवल अपने नियंत्रण वाले सर्वरों के लिए चालू करें। इससे सभी कनेक्शनों के लिए प्रमाणपत्र सत्यापन बंद हो जाता है।';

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
  String get settingsHomePage => 'होम पेज';

  @override
  String get settingsTwentyFourHourClock => '24 घंटे की घड़ी';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'जहां भी घड़ी दिखाई दे, वहां 24-घंटे के समय स्वरूपण का उपयोग करें';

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
      'नेविगेशन बार में शफ़ल बटन दिखाएँ';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'नेविगेशन बार में शैलियाँ बटन दिखाएँ';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'नेविगेशन बार में पसंदीदा बटन दिखाएँ';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'नेविगेशन बार में लाइब्रेरीज़ बटन दिखाएँ';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'नेविगेशन बार में Seerr बटन दिखाएँ';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'ऊपरी नेविगेशन बार में टेक्स्ट लेबल हमेशा दिखाएँ';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'प्रति लाइब्रेरी होम पेज दृश्यता टॉगल करें। परिवर्तनों को प्रभावी करने के लिए Moonfin को पुनः आरंभ करें।';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'मीडिया बार एवं स्थानीय पूर्वावलोकन';

  @override
  String get settingsVisualOverlays => 'दृश्य ओवरले';

  @override
  String get settingsSeasonalSurprise => 'मौसमी आश्चर्य';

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
  String get emulatorCoreDownloading => 'डाउनलोड';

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
  String get settingsHigh => 'उच्च';

  @override
  String get settingsLow => 'कम';

  @override
  String get settingsCustomPath => 'कस्टम पथ';

  @override
  String get settingsEnterDownloadFolderPath => 'डाउनलोड फ़ोल्डर पथ दर्ज करें';

  @override
  String get settingsConcurrentDownloads => 'समवर्ती डाउनलोड';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'एक बार में डाउनलोड करने के लिए आइटम की अधिकतम संख्या.';

  @override
  String get settingsAppInfo => 'अनुप्रयोग की जानकारी';

  @override
  String get settingsReportAnIssue => 'किसी समस्या की रिपोर्ट करें';

  @override
  String get settingsReportAnIssueSubtitle => 'GitHub पर इश्यू ट्रैकर खोलें';

  @override
  String get settingsJoinDiscord => 'Discord से जुड़ें';

  @override
  String get settingsJoinDiscordSubtitle => 'समुदाय के साथ चैट करें';

  @override
  String get settingsJoinTheDiscord => 'Discord (विरासत)';

  @override
  String get settingsSupportMoonfin => 'समर्थन Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'डेवलपर को एक कॉफ़ी दान करें';

  @override
  String get settingsLegal => 'कानूनी';

  @override
  String get settingsLicenses => 'लाइसेंस';

  @override
  String get settingsOpenSourceLicenseNotices => 'ओपन-सोर्स लाइसेंस नोटिस';

  @override
  String get settingsPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin आपके डेटा को कैसे संभालता है';

  @override
  String get settingsCheckForUpdates => 'अद्यतन के लिए जाँच';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'नवीनतम Moonfin रिलीज़ की जाँच करें';

  @override
  String get settingsBoth => 'दोनों';

  @override
  String get settingsShuffleContentTypeFilter =>
      'सामग्री प्रकार फ़िल्टर को शफ़ल करें';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ऑडियो ट्रैक, प्रोसेसिंग और पासथ्रू विकल्प';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'स्वचालित प्लेबैक और अनुक्रमण';

  @override
  String get settingsSyncplaySubtitle => 'समूह सत्रों के लिए तुल्यकालन तर्क';

  @override
  String get settingsSkipIntrosAndOutros => 'परिचय और बाह्य को छोड़ें?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'मीडिया सेगमेंट काउंटडाउन';

  @override
  String get settingsProgressBar => 'प्रोग्रेस बार';

  @override
  String get settingsTimer => 'टाइमर';

  @override
  String get settingsNone => 'कोई नहीं';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'शीघ्र उपयोगकर्ता';

  @override
  String get settingsSkip => 'छोडना';

  @override
  String get settingsDoNothing => 'कुछ भी नहीं है';

  @override
  String get settingsMaxBitrateDescription =>
      'स्ट्रीमिंग बिटरेट को कैप करें. इस सीमा से ऊपर की सामग्री को फिट करने के लिए ट्रांसकोड किया जाएगा।';

  @override
  String get settingsMaxResolutionDescription =>
      'खिलाड़ी द्वारा अनुरोधित अधिकतम रिज़ॉल्यूशन को सीमित करें। उच्च-रिज़ॉल्यूशन सामग्री को नीचे ट्रांसकोड किया जाएगा।';

  @override
  String get settingsPlayerZoomDescription =>
      'स्क्रीन पर फ़िट होने के लिए वीडियो को कैसे स्केल किया जाना चाहिए.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'प्लेबैक इंजन (एंड्रॉइड टीवी)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'एंड्रॉइड टीवी उपकरणों पर डिफ़ॉल्ट प्लेबैक इंजन चुनें। परिवर्तन अगले प्लेबैक सत्र पर लागू होते हैं।';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (अनुशंसित)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (विरासत)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision फ़ॉलबैक';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision डिकोडिंग के बिना उपकरणों पर Dolby Vision शीर्षकों के लिए व्यवहार।';

  @override
  String get settingsAskEachTime => 'हर बार पूछें';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 फ़ॉलबैक को प्राथमिकता दें';

  @override
  String get settingsPreferServerTranscode =>
      'सर्वर ट्रांसकोड को प्राथमिकता दें';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision प्रोफ़ाइल 7 डायरेक्ट प्ले';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'नियंत्रित करता है कि क्या Dolby Vision प्रोफ़ाइल 7 एन्हांसमेंट-लेयर स्ट्रीम को निर्देशित करना चाहिए।';

  @override
  String get settingsAutoAftkrtEnabled => 'ऑटो';

  @override
  String get settingsEnabledOnThisDevice => 'सक्षम';

  @override
  String get settingsDisabledPreferTranscode => 'बंद';

  @override
  String get settingsResumeRewindDescription =>
      'प्लेबैक फिर से शुरू करते समय (कंटिन्यू वॉचिंग या मीडिया आइटम पेज से), कितने सेकंड रीवाइंड किया जाना चाहिए?';

  @override
  String get settingsUnpauseRewindDescription =>
      'पॉज़ बटन दबाने के बाद प्लेबैक फिर से शुरू करते समय, कितने सेकंड तक रिवाइंड किया जाना चाहिए?';

  @override
  String get settingsSkipBackLengthDescription =>
      'रिवाइंड बटन दबाने के बाद कितने सेकंड पीछे कूदना है।';

  @override
  String get settingsOneSecond => '1 सेकंड';

  @override
  String get settingsThreeSeconds => '3 सेकंड';

  @override
  String get settingsFortyFiveSeconds => '45 सेकंड';

  @override
  String get settingsSixtySeconds => '60 सेकंड';

  @override
  String get settingsSkipForwardLengthDescription =>
      'फ़ास्ट फ़ॉरवर्ड बटन दबाने के बाद कितने सेकंड आगे कूदना है।';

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
      'बाहरी डिकोडर के लिए बिटस्ट्रीम AC3';

  @override
  String get settingsCinemaMode => 'सिनेमा मोड';

  @override
  String get settingsCinemaModeSubtitle =>
      'मुख्य फीचर से पहले ट्रेलर/प्रीरोल चलाएं';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'विस्तारित एपिसोड कलाकृति और विवरण के साथ एक पूरा कार्ड दिखाता है। मिनिमल एक कॉम्पैक्ट काउंटडाउन ओवरले दिखाता है। अक्षम प्रॉम्प्ट को पूरी तरह छुपा देता है.';

  @override
  String get settingsShort => 'छोटा';

  @override
  String get settingsLong => 'लंबा';

  @override
  String get settingsVeryLong => 'बहुत लंबा';

  @override
  String get settingsVideoStartDelay => 'वीडियो प्रारंभ विलंब';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'लाइव टीवी डायरेक्ट';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'लाइव टीवी के लिए सीधा प्ले सक्षम करें';

  @override
  String get settingsOpenGroups => 'समूह खोलें';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay समूह बनाएं, शामिल हों या प्रबंधित करें';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay सक्षम';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'समूह देखने की सुविधाएँ सक्षम करें';

  @override
  String get settingsSyncplayButton => 'SyncPlay बटन';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'नेविगेशन बार पर SyncPlay बटन दिखाएँ';

  @override
  String get settingsSyncplayAdvancedCorrection => 'उन्नत सुधार';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'सुक्ष्म सिंक तर्क सक्षम करें';

  @override
  String get settingsSyncplaySyncCorrection => 'समन्वयन सुधार';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'सिंक में बने रहने के लिए प्लेबैक को स्वचालित रूप से समायोजित करें';

  @override
  String get settingsSyncplaySpeedToSync => 'सिंक करने की गति';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'सिंक करने के लिए प्लेबैक गति समायोजन का उपयोग करें';

  @override
  String get settingsSyncplaySkipToSync => 'सिंक करने के लिए आगे बढ़ें';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'सिंक करने के लिए खोज का उपयोग करें';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'न्यूनतम गति विलंब';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'अधिकतम गति विलंब';

  @override
  String get settingsSyncplaySpeedDuration => 'गति अवधि';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'न्यूनतम स्किप विलंब';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay अतिरिक्त ऑफसेट';

  @override
  String get onNow => 'अब चालू';

  @override
  String get collections => 'संग्रह';

  @override
  String get lastPlayed => 'अंतिम बार खेला गया';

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
    return 'हाल ही में रिलीज़ हुए $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'अगला एपिसोड अपने आप चलाएँ';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'उपलब्ध होने पर अगला एपिसोड अपने आप चलाएँ।';

  @override
  String get skipSilenceTitle => 'ख़ामोशी स्किप करें';

  @override
  String get skipSilenceSubtitle =>
      'स्ट्रीम में समर्थित होने पर ऑडियो के ख़ामोश हिस्से अपने आप स्किप करें।';

  @override
  String get allowExternalAudioEffectsTitle =>
      'बाहरी ऑडियो इफ़ेक्ट की अनुमति दें';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'इक्वलाइज़र और इफ़ेक्ट ऐप्स (जैसे Wavelet) को Media3 प्लेबैक सेशन से जुड़ने दें।';

  @override
  String get disableTunnelingTitle => 'टनलिंग बंद करें';

  @override
  String get disableTunnelingSubtitle =>
      'बिना टनलिंग वाला प्लेबैक ज़बरदस्ती करें। उन डिवाइस पर उपयोगी है जहाँ टनलिंग से ऑडियो/वीडियो में रुकावट आती है।';

  @override
  String get enableTunnelingTitle => 'टनलिंग चालू करें';

  @override
  String get enableTunnelingSubtitle =>
      'उन्नत। ऑडियो और वीडियो को एक जुड़े हुए हार्डवेयर पथ से भेजता है। डिफ़ॉल्ट रूप से बंद है क्योंकि कुछ डिवाइस पर इससे ऑडियो/वीडियो कट जाता है।';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision प्रोफ़ाइल 7 को HEVC पर मैप करें';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'गैर-DV डिवाइस पर Dolby Vision प्रोफ़ाइल 7 स्ट्रीम को HDR10-संगत HEVC के रूप में चलाएँ।';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'एम्बेडेड सबटाइटल स्टाइल इस्तेमाल करें';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'सबटाइटल ट्रैक में एम्बेड किए गए रंग, फ़ॉन्ट और पोज़िशनिंग लागू करें। इसके बजाय अपनी कैप्शन स्टाइल प्राथमिकताएँ इस्तेमाल करने के लिए इसे बंद करें।';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'एम्बेडेड सबटाइटल फ़ॉन्ट आकार इस्तेमाल करें';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'सबटाइटल ट्रैक में एम्बेड किए गए फ़ॉन्ट-आकार संकेत लागू करें। अपनी स्टाइल प्राथमिकताओं का सबटाइटल आकार इस्तेमाल करने के लिए इसे बंद करें।';

  @override
  String get showMediaDetailsOnLibraryPage => 'मीडिया विवरण दिखाएँ';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'लाइब्रेरी पेजों के शीर्ष पर चुने गए आइटम का विवरण दिखाएँ।';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'विस्तृत उप-शीर्षक इस्तेमाल करें';

  @override
  String get useDetailedSubHeadingsDescription =>
      'लाइब्रेरी पेजों पर विस्तृत या न्यूनतम सब-रो दिखाएँ।';

  @override
  String get savedThemesDeleteDialogTitle => 'सहेजी गई थीम हटाएँ?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '\"$themeName\" को इस डिवाइस के कैश से हटाएँ?';
  }

  @override
  String get themeStore => 'थीम स्टोर';

  @override
  String get themeStoreSubtitle => 'कम्युनिटी थीम ब्राउज़ करें और सहेजें';

  @override
  String get themeStoreDescription =>
      'थीम को अपनी दूसरी सहेजी गई थीम की तरह इस्तेमाल करने के लिए उसे सहेजें।';

  @override
  String get themeStoreEmpty => 'अभी कोई थीम उपलब्ध नहीं है।';

  @override
  String get themeStoreLoadFailed =>
      'थीम स्टोर लोड नहीं हो सका। अपना कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get themeStoreSave => 'सहेजें';

  @override
  String get themeStoreSaveAndApply => 'सहेजें और लागू करें';

  @override
  String get themeStoreSaved => 'सहेजी गई';

  @override
  String get themeStoreInvalidMessage => 'यह थीम लोड नहीं हो सकी।';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" सहेजी गई।';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" इस डिवाइस से हटा दी गई।';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" को हटाया नहीं जा सका।';
  }

  @override
  String get savedThemesTitle => 'सहेजी गई थीम';

  @override
  String get savedThemesEmpty => 'इस सर्वर के लिए कोई सहेजी गई थीम नहीं मिली।';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • अभी सक्रिय';
  }

  @override
  String get savedThemesDeleteTooltip => 'सहेजी गई थीम हटाएँ';

  @override
  String get savedThemesManageSubtitle =>
      'इस डिवाइस पर डाउनलोड की गई प्लगइन थीम प्रबंधित करें';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'रखना';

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
  String get themeEditor => 'थीम एडिटर';

  @override
  String get themeEditorSubtitle => 'अपने ब्राउज़र में Moonfin थीम एडिटर खोलें';

  @override
  String get homeScreen => 'होम स्क्रीन';

  @override
  String get bottomBar => 'नीचे का बार';

  @override
  String get homeRowsStyleClassic => 'क्लासिक';

  @override
  String get homeRowsStyleModern => 'मॉडर्न';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'होम पंक्तियाँ';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'क्लासिक में हर पंक्ति का इमेज टाइप और इन्फ़ो ओवरले बना रहता है। मॉडर्न पोर्ट्रेट-से-बैकड्रॉप पंक्तियों का उपयोग करता है।';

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
  String get homeRowOptions => 'विकल्प';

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
  String get displayFavoritesRows => 'पसंदीदा पंक्तियाँ दिखाएँ';

  @override
  String get displayFavoritesRowsSubtitle =>
      'होम सेक्शन में पसंदीदा फ़िल्में, सीरीज़ और अन्य पसंदीदा पंक्तियाँ दिखाएँ।';

  @override
  String get favoritesRowSorting => 'पसंदीदा पंक्ति क्रम';

  @override
  String get favoritesRowSortingDescription =>
      'पसंदीदा पंक्तियों को जोड़ने की तारीख़, रिलीज़ तारीख़, वर्णक्रम और अन्य आधार पर क्रमबद्ध करें।';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'कलेक्शन पंक्तियाँ दिखाएँ';

  @override
  String get displayCollectionsRowsSubtitle =>
      'होम सेक्शन में कलेक्शन पंक्तियाँ दिखाएँ।';

  @override
  String get collectionsRowSorting => 'कलेक्शन पंक्ति क्रम';

  @override
  String get collectionsRowSortingDescription =>
      'कलेक्शन पंक्तियों को जोड़ने की तारीख़, रिलीज़ तारीख़, वर्णक्रम और अन्य आधार पर क्रमबद्ध करें।';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'शैली पंक्तियाँ दिखाएँ';

  @override
  String get displayGenresRowsSubtitle =>
      'होम सेक्शन में शैली पंक्तियाँ दिखाएँ।';

  @override
  String get genresRowSorting => 'शैली पंक्ति क्रम';

  @override
  String get genresRowSortingDescription =>
      'शैली पंक्तियों को जोड़ने की तारीख़, रिलीज़ तारीख़, वर्णक्रम और अन्य आधार पर क्रमबद्ध करें।';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'शैली पंक्ति आइटम';

  @override
  String get genresRowItemsDescription =>
      'शैली पंक्तियों में फ़िल्में, सीरीज़ या दोनों दिखाएँ।';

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
  String get sinceYouWatchedSourceOnline => 'TMDb समानता';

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
  String get selectAllStudios => 'सबका चयन करें';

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
  String get filtersHeader => 'फिल्टर';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'प्लेलिस्ट पंक्तियाँ दिखाएँ';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'होम सेक्शन में प्लेलिस्ट पंक्तियाँ दिखाएँ।';

  @override
  String get playlistsRowSorting => 'प्लेलिस्ट पंक्ति क्रम';

  @override
  String get playlistsRowSortingDescription =>
      'प्लेलिस्ट पंक्तियों को जोड़ने की तारीख़, रिलीज़ तारीख़, वर्णक्रम और अन्य आधार पर क्रमबद्ध करें।';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'ऑडियो पंक्तियाँ दिखाएँ';

  @override
  String get displayAudioRowsSubtitle =>
      'होम सेक्शन में ऑडियो पंक्तियाँ दिखाएँ।';

  @override
  String get audioRowsSorting => 'ऑडियो पंक्तियों का क्रम';

  @override
  String get audioRowsSortingDescription =>
      'ऑडियो पंक्तियों को जोड़ने की तारीख़, रिलीज़ तारीख़, वर्णक्रम और अन्य आधार पर क्रमबद्ध करें।';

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
  String get externalRowSortName => 'नाम';

  @override
  String get externalRowSortReleaseDate => 'रिलीज़ की तारीख';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'शफ़ल';

  @override
  String get audioPlaylists => 'ऑडियो प्लेलिस्ट';

  @override
  String get appearance => 'दिखावट';

  @override
  String get layout => 'लेआउट';

  @override
  String get theme => 'थीम';

  @override
  String get keyboard => 'कीबोर्ड';

  @override
  String get navButtons => 'बटन';

  @override
  String get rendering => 'रेंडरिंग';

  @override
  String get mpvConfiguration => 'MPV कॉन्फ़िगरेशन';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'बाहरी प्लेयर ऐप';

  @override
  String get externalPlayerAppDescription =>
      'लंबे प्रेस पर चलाने का विकल्प पाने के लिए बाहरी प्लेयर सेट करें';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'प्लेबैक शुरू होने पर ऐप चुनने का विकल्प दिखाएँ।';

  @override
  String get loadingInstalledPlayers =>
      'इंस्टॉल किए गए प्लेयर लोड हो रहे हैं...';

  @override
  String get connection => 'कनेक्शन';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'पासथ्रू';

  @override
  String get supportedOnThisDevice => 'इस डिवाइस पर समर्थित';

  @override
  String get notSupportedOnThisDevice => 'इस डिवाइस पर समर्थित नहीं';

  @override
  String get mediaPlayerBehavior => 'मीडिया प्लेयर व्यवहार';

  @override
  String get playbackEnhancements => 'प्लेबैक सुधार';

  @override
  String get alwaysOn => 'हमेशा चालू।';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Skip Outro की जगह Next Up डिस्प्ले दिखाएँ';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Skip Outro बटन के बजाय Next Up ओवरले दिखाएँ।';

  @override
  String get playerRouting => 'प्लेयर रूटिंग';

  @override
  String get preferSoftwareDecoders => 'सॉफ़्टवेयर डिकोडर को प्राथमिकता दें';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'हार्डवेयर डिकोडर से पहले FFmpeg (ऑडियो) और libgav1 (AV1) इस्तेमाल करें। अगर HDMI ऑडियो पासथ्रू काम न करे तो इसे बंद करें।';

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
      'Android TV पर वीडियो प्लेबैक आपके चुने हुए बाहरी ऐप में खोलें।';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'स्वचालित क्यूइंग';

  @override
  String get preferSdhSubtitles => 'SDH सबटाइटल को प्राथमिकता दें';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'अपने आप चुनते समय SDH/CC सबटाइटल ट्रैक को प्राथमिकता दें।';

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
  String get webDiagnostics => 'वेब डायग्नोस्टिक्स';

  @override
  String get webDiagnosticsTitle => 'Moonfin वेब डायग्नोस्टिक्स';

  @override
  String get webDiagnosticsIntro =>
      'ब्राउज़र कनेक्टिविटी समस्याओं (CORS, मिक्स्ड कंटेंट और डिस्कवरी सेटिंग्स) की जाँच के लिए इस पेज का उपयोग करें।';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'मिक्स्ड-कंटेंट विफलता मिली';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/प्रीफ़्लाइट विफलता मिली';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin ने पाया कि कोई HTTPS पेज किसी HTTP सर्वर URL को कॉल करने की कोशिश कर रहा है। ब्राउज़र यह अनुरोध आपके सर्वर तक पहुँचने से पहले ही रोक देते हैं।';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin ने ब्राउज़र-स्तर की अनुरोध विफलता पाई, जो आमतौर पर मीडिया सर्वर पर CORS या प्रीफ़्लाइट हेडर न होने से होती है।';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'लक्ष्य URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'विवरण: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'मौजूदा रनटाइम संदर्भ';

  @override
  String get webDiagnosticsOrigin => 'ऑरिजिन';

  @override
  String get webDiagnosticsScheme => 'स्कीम';

  @override
  String get webDiagnosticsPluginMode => 'प्लगइन मोड';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC स्कैन';

  @override
  String get webDiagnosticsForcedServerUrl => 'फ़ोर्स्ड सर्वर URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'डिफ़ॉल्ट सर्वर URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'डिस्कवरी प्रॉक्सी URL';

  @override
  String get notConfigured => 'कॉन्फ़िगर नहीं है';

  @override
  String get webDiagnosticsMixedContent => 'मिक्स्ड कंटेंट';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'यह पेज HTTPS पर लोड हुआ है, लेकिन एक या अधिक कॉन्फ़िगर किए गए URL HTTP हैं। ब्राउज़र HTTPS पेजों को HTTP API कॉल करने से रोकते हैं।';

  @override
  String get webDiagnosticsMixedContentFix =>
      'समाधान: अपने मीडिया सर्वर या प्रॉक्सी एंडपॉइंट को HTTPS पर चलाएँ, या Moonfin को HTTP पर सिर्फ़ भरोसेमंद लोकल नेटवर्क पर ही लोड करें।';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'मौजूदा रनटाइम सेटिंग्स में मिक्स्ड-कंटेंट से जुड़ी कोई स्पष्ट गड़बड़ी नहीं मिली।';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS चेकलिस्ट';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin में ब्राउज़र ऑरिजिन को अनुमति दें।';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers में Authorization, X-Emby-Authorization और X-Emby-Token शामिल करें।';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• स्ट्रीमिंग और सीक व्यवहार के लिए Content-Range और Accept-Ranges को एक्सपोज़ करें।';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS प्रीफ़्लाइट अनुरोधों पर 204 लौटाएँ।';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'उदाहरण हेडर स्निपेट (nginx-शैली)';

  @override
  String get note => 'नोट';

  @override
  String get webDiagnosticsNonWebNote =>
      'यह डायग्नोस्टिक्स रूट वेब बिल्ड के लिए है। अगर आप इसे किसी दूसरे प्लेटफ़ॉर्म पर देख रहे हैं, तो ये जाँचें लागू नहीं हो सकतीं।';

  @override
  String get backToServerSelect => 'सर्वर चुनने पर वापस जाएँ';

  @override
  String get signOutAllUsers => 'सभी उपयोगकर्ताओं को साइन आउट करें';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'माइक्रोफ़ोन की अनुमति स्थायी रूप से अस्वीकृत है। इसे सिस्टम सेटिंग्स में चालू करें।';

  @override
  String get voiceSearchPermissionRequired =>
      'वॉइस सर्च के लिए माइक्रोफ़ोन की अनुमति ज़रूरी है।';

  @override
  String get voiceSearchNoMatch => 'यह समझ नहीं आया। फिर कोशिश करें।';

  @override
  String get voiceSearchNoSpeechDetected => 'कोई आवाज़ नहीं मिली।';

  @override
  String get voiceSearchMicrophoneError => 'माइक्रोफ़ोन त्रुटि।';

  @override
  String get voiceSearchNeedsInternet => 'वॉइस सर्च के लिए इंटरनेट ज़रूरी है।';

  @override
  String get voiceSearchServiceBusy => 'वॉइस सेवा व्यस्त है। फिर कोशिश करें।';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'माइक्रोफ़ोन की अनुमति स्थायी रूप से अस्वीकृत है।';

  @override
  String get microphonePermissionDenied => 'माइक्रोफ़ोन की अनुमति अस्वीकृत है।';

  @override
  String get speechRecognitionUnavailable =>
      'इस डिवाइस पर वाक् पहचान उपलब्ध नहीं है।';

  @override
  String get openIosRoutePicker => 'iOS रूट पिकर खोलें';

  @override
  String get airPlayRoutePickerUnavailable =>
      'इस डिवाइस पर AirPlay रूट पिकर उपलब्ध नहीं है।';

  @override
  String get videos => 'वीडियो';

  @override
  String get programs => 'प्रोग्राम';

  @override
  String get songs => 'गाने';

  @override
  String get photoAlbums => 'फ़ोटो एल्बम';

  @override
  String get photos => 'फ़ोटो';

  @override
  String get people => 'लोग';

  @override
  String get recentlyReleasedEpisodes => 'हाल ही में रिलीज़ हुए एपिसोड';

  @override
  String get watchAgain => 'फिर से देखें';

  @override
  String get guestAppearances => 'अतिथि भूमिकाएँ';

  @override
  String get appearancesSeerr => 'भूमिकाएँ (Seerr)';

  @override
  String get crewContributionsSeerr => 'क्रू योगदान (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'ग्रुप के साथ देखें';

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
  String get watchPartyType => 'प्रकार';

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
  String get disk => 'डिस्क';

  @override
  String get openInBrowser => 'ब्राउज़र में खोलें';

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
    return '+$count और';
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
  String get achievementsDailyQuests => 'दैनिक';

  @override
  String get achievementsWeeklyQuests => 'साप्ताहिक';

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
  String get achievementsAppearance => 'दिखावट';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'टाइटल';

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
  String get achievementsStatsWatched => 'देखा गया';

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
  String get achievementsStatUsers => 'उपयोगकर्ताओं';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'गतिविधि';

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
  String get friendsDecline => 'गिरावट';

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
  String get chatGroupName => 'समूह नाम';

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
  String get chatAdmin => 'व्यवस्थापक';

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
  String get chatLeave => 'समूह छोड़ दें';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'समूह बनाना';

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
      'इस प्लेटफ़ॉर्म पर एम्बेडेड ब्राउज़र उपलब्ध नहीं है।';

  @override
  String get adminRestartServerConfirmation =>
      'क्या आप वाकई सर्वर को रीस्टार्ट करना चाहते हैं?';

  @override
  String get adminShutdownServerConfirmation =>
      'क्या आप वाकई सर्वर को बंद करना चाहते हैं? आपको इसे मैन्युअल रूप से फिर से शुरू करना होगा।';

  @override
  String get internal => 'आंतरिक';

  @override
  String get idle => 'निष्क्रिय';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'कोई उपयोगकर्ता नहीं मिला';

  @override
  String get adminNoUsersMatchSearch =>
      'आपकी खोज से कोई उपयोगकर्ता मेल नहीं खाता';

  @override
  String get adminNoDevicesFound => 'कोई डिवाइस नहीं मिला';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'मौजूदा फ़िल्टर से कोई डिवाइस मेल नहीं खाता';

  @override
  String get remoteAccess => 'रिमोट एक्सेस';

  @override
  String get localOnly => 'केवल लोकल';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'मीडिया एनालिटिक्स लोड नहीं हो सका';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'सभी मीडिया लाइब्रेरी का संयुक्त एनालिटिक्स।';

  @override
  String get analyticsTopArtists => 'टॉप कलाकार';

  @override
  String get analyticsTopAuthors => 'टॉप लेखक';

  @override
  String get analyticsTopContributors => 'टॉप योगदानकर्ता';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइब्रेरी',
      one: '1 लाइब्रेरी',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'इस चयन के लिए अभी कोई इंडेक्स किया गया मीडिया कुल उपलब्ध नहीं है।';

  @override
  String get analyticsLibraryDetails => 'लाइब्रेरी विवरण';

  @override
  String get analyticsLibraryBreakdown => 'लाइब्रेरी ब्रेकडाउन';

  @override
  String get analyticsNoLibrariesAvailable => 'कोई लाइब्रेरी उपलब्ध नहीं है।';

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
  String get adminServerAdministrationTitle => 'सर्वर प्रशासन';

  @override
  String get adminServerPathData => 'डेटा';

  @override
  String get adminServerPathImageCache => 'इमेज कैश';

  @override
  String get adminServerPathCache => 'कैश';

  @override
  String get adminServerPathLogs => 'लॉग';

  @override
  String get adminServerPathMetadata => 'मेटाडेटा';

  @override
  String get adminServerPathTranscode => 'ट्रांसकोड';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'इस सर्वर ने कोई सर्वर पाथ नहीं लौटाया।';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% उपयोग में';
  }

  @override
  String get userActivity => 'उपयोगकर्ता गतिविधि';

  @override
  String get systemEvents => 'सिस्टम इवेंट';

  @override
  String get needsAttention => 'ध्यान देने की ज़रूरत';

  @override
  String get homeVideos => 'होम वीडियो';

  @override
  String get mixedContent => 'मिश्रित सामग्री';

  @override
  String get homeVideosAndPhotos => 'होम वीडियो और फ़ोटो';

  @override
  String get mixedMoviesAndShows => 'मिश्रित फ़िल्में और शो';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'कोई रिकॉर्डिंग नहीं मिली';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension आर्काइव में कोई इमेज पेज नहीं मिला।';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'एम्बेडेड रेंडरर विफल ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB रेंडरर विफल ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'रीडर के लिए लोकल फ़ाइल नहीं मिली: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri से बुक डेटा खोलते समय HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'कोई पठनीय बुक एंडपॉइंट उपलब्ध नहीं';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'असमर्थित कॉमिक आर्काइव फ़ॉर्मेट: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'इस प्लेटफ़ॉर्म पर CBR एक्सट्रैक्शन प्लगइन उपलब्ध नहीं है।';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr आर्काइव एक्सट्रैक्ट नहीं हो सका।';

  @override
  String get cb7ExtractionUnavailable =>
      'इस प्लेटफ़ॉर्म पर CB7 एक्सट्रैक्शन उपलब्ध नहीं है।';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'इस प्लेटफ़ॉर्म पर CB7 एक्सट्रैक्शन प्लगइन उपलब्ध नहीं है।';

  @override
  String get autoHdrSwitching => 'ऑटो HDR स्विचिंग';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR वीडियो प्लेबैक के लिए HDR अपने आप चालू करें और बाहर निकलने पर डिस्प्ले मोड बहाल करें।';

  @override
  String get whenFullscreen => 'फ़ुलस्क्रीन में';

  @override
  String get changeArtwork => 'आर्टवर्क बदलें';

  @override
  String get missing => 'अनुपलब्ध';

  @override
  String get clearAllArtworkButton => 'सारा आर्टवर्क हटाएँ?';

  @override
  String get clearAllArtworkWarning =>
      'क्या आप वाकई सारा डाउनलोड किया गया आर्टवर्क हटाना चाहते हैं?';

  @override
  String get confirmClear => 'हटाने की पुष्टि करें';

  @override
  String confirmClearMessage(String itemType) {
    return 'क्या आप वाकई यह $itemType हटाना चाहते हैं?';
  }

  @override
  String get uploadButton => 'अपलोड करें?';

  @override
  String get resolutionLabel => 'रिज़ॉल्यूशन: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'केवल इंटरफ़ेस भाषा वाला आर्टवर्क दिखाएँ';

  @override
  String get confirmClearAll => 'सब हटाने की पुष्टि करें';

  @override
  String get imageUploadSuccess => 'इमेज सफलतापूर्वक अपलोड हो गई!';

  @override
  String imageUploadFailed(String error) {
    return 'इमेज अपलोड नहीं हो सकी: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'इमेज सेट नहीं हो सकी: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'इमेज हटाई नहीं जा सकी: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'सारा आर्टवर्क हटाया नहीं जा सका: $error';
  }

  @override
  String get yes => 'हाँ';

  @override
  String get posterCategory => 'पोस्टर';

  @override
  String get backdropsCategory => 'बैकड्रॉप';

  @override
  String get bannerCategory => 'बैनर';

  @override
  String get logoCategory => 'लोगो';

  @override
  String get thumbnailCategory => 'थंबनेल';

  @override
  String get artCategory => 'आर्ट';

  @override
  String get discArtCategory => 'डिस्क आर्ट';

  @override
  String get screenshotCategory => 'स्क्रीनशॉट';

  @override
  String get boxCoverCategory => 'बॉक्स कवर';

  @override
  String get boxRearCoverCategory => 'बॉक्स रियर कवर';

  @override
  String get menuArtCategory => 'मेन्यू आर्ट';

  @override
  String get confirmItemPoster => 'पोस्टर';

  @override
  String get confirmItemBackdrop => 'बैकड्रॉप';

  @override
  String get confirmItemBanner => 'बैनर';

  @override
  String get confirmItemLogo => 'लोगो';

  @override
  String get confirmItemThumbnail => 'थंबनेल';

  @override
  String get confirmItemArt => 'आर्ट';

  @override
  String get confirmItemDiscArt => 'डिस्क आर्ट';

  @override
  String get confirmItemScreenshot => 'स्क्रीनशॉट';

  @override
  String get confirmItemBoxCover => 'बॉक्स कवर';

  @override
  String get confirmItemBoxRearCover => 'बॉक्स रियर कवर';

  @override
  String get confirmItemMenuArt => 'मेन्यू आर्ट';

  @override
  String get resolutionAll => 'सभी';

  @override
  String get resolutionHigh => 'उच्च (1080p+)';

  @override
  String get resolutionMedium => 'मध्यम (720p)';

  @override
  String get resolutionLow => 'निम्न (<720p)';

  @override
  String get sources => 'स्रोत';

  @override
  String get audiobookChapters => 'अध्याय';

  @override
  String get audiobookBookmarks => 'बुकमार्क';

  @override
  String get audiobookNotes => 'नोट्स';

  @override
  String get audiobookQueue => 'कतार';

  @override
  String get audiobookTimeline => 'टाइमलाइन';

  @override
  String get audiobookTimelineEmpty => 'टाइमलाइन खाली है';

  @override
  String get audiobookFocusedTimeline => 'केंद्रित टाइमलाइन';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'बुकमार्क एक्सपोर्ट करें';

  @override
  String get audiobookExportNotes => 'नोट्स एक्सपोर्ट करें';

  @override
  String get audiobookExportAll => 'सब एक्सपोर्ट करें';

  @override
  String audiobookExportSuccess(String path) {
    return '$path में एक्सपोर्ट हो गया';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'एक्सपोर्ट विफल: $error';
  }

  @override
  String get audiobookLyrics => 'बोल';

  @override
  String get audiobookAddBookmark => 'बुकमार्क जोड़ें';

  @override
  String get audiobookAddNote => 'नोट जोड़ें';

  @override
  String get audiobookEditNote => 'नोट संपादित करें';

  @override
  String get audiobookNoteHint => 'इस पल के लिए एक नोट लिखें';

  @override
  String get audiobookSleepTimer => 'स्लीप टाइमर';

  @override
  String get audiobookSleepOff => 'बंद';

  @override
  String get audiobookSleepEndOfChapter => 'अध्याय के अंत में';

  @override
  String get audiobookSleepCustom => 'कस्टम';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining बचे';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'प्लेबैक गति';

  @override
  String get audiobookRemainingTime => 'शेष';

  @override
  String get audiobookElapsedTime => 'बीता समय';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds से॰ पीछे';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds से॰ आगे';
  }

  @override
  String get audiobookPreviousChapter => 'पिछला अध्याय';

  @override
  String get audiobookNextChapter => 'अगला अध्याय';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'अध्याय $current / $total';
  }

  @override
  String get audiobookNoChapters => 'कोई अध्याय नहीं';

  @override
  String get audiobookNoBookmarks => 'अभी कोई बुकमार्क नहीं';

  @override
  String get audiobookNoNotes => 'अभी कोई नोट नहीं';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position पर बुकमार्क जोड़ा गया';
  }

  @override
  String get audiobookSpeedReset => '1.0x पर रीसेट करें';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'सहेजें';

  @override
  String get audiobookCancel => 'रद्द करें';

  @override
  String get audiobookDelete => 'मिटाएँ';

  @override
  String get subtitlePreferencesDescription =>
      'सबटाइटल मोड, डिफ़ॉल्ट भाषाएँ, दिखावट और रेंडरिंग विकल्प बदलें।';

  @override
  String get subtitleRendering => 'सबटाइटल रेंडरिंग';

  @override
  String get displayOptions => 'प्रदर्शन विकल्प';

  @override
  String get releaseDateAscending => 'रिलीज़ तिथि (बढ़ते क्रम में)';

  @override
  String get releaseDateDescending => 'रिलीज़ तिथि (घटते क्रम में)';

  @override
  String get groupContributions => 'योगदान समूहित करें';

  @override
  String get groupMultipleRoles => 'एकाधिक भूमिकाएँ समूहित करें';

  @override
  String get libraryWriteAccessWarningTitle => 'लाइब्रेरी राइट एक्सेस चेतावनी';

  @override
  String get libraryWriteAccessHowToFix => 'इसे कैसे ठीक करें:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. सर्वर पर अपने मीडिया लाइब्रेरी फ़ोल्डर के लिए Jellyfin सेवा उपयोगकर्ता (जैसे jellyfin या Docker PUID/PGID) को राइट अनुमतियाँ दें।\n\n2. या, अपने Jellyfin Dashboard -> Libraries पर जाएँ, इस लाइब्रेरी को संपादित करें, और आर्टवर्क को Jellyfin के आंतरिक डेटाबेस में सहेजने के लिए \'Save artwork into media folders\' बंद करें।';

  @override
  String get dismiss => 'खारिज करें';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'आपकी \"$libraryName\" लाइब्रेरी आर्टवर्क को सीधे मीडिया फ़ोल्डर में सहेजने के लिए कॉन्फ़िगर है (\'Save artwork into media folders\' चालू है)। हालाँकि, Jellyfin ने राइट एक्सेस जाँचा और उसे इस डायरेक्टरी में फ़ाइलें लिखने की अनुमति नहीं है:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'लगता है Jellyfin आर्टवर्क अपडेट नहीं कर सका। आपकी लाइब्रेरी आर्टवर्क को सीधे मीडिया फ़ोल्डर में सहेजने के लिए कॉन्फ़िगर है (\'Save artwork into media folders\' चालू है)। यह त्रुटि आम तौर पर तब होती है जब Jellyfin सर्वर प्रोसेस के पास आपकी मीडिया डायरेक्टरी में फ़ाइलें लिखने की अनुमति नहीं होती।';

  @override
  String get replay => 'फिर से चलाएँ';

  @override
  String get fileInformation => 'फ़ाइल जानकारी';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'आकार: $size  •  फ़ॉर्मेट: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'सभी ($count) ऑडियो ट्रैक दिखाएँ';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'सभी ($count) सबटाइटल ट्रैक दिखाएँ';
  }

  @override
  String get checkingDirectPlay => 'Direct Play क्षमता जाँची जा रही है...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play क्षमता: ';

  @override
  String get forced => 'फ़ोर्स्ड';

  @override
  String get transcodeContainerNotSupported =>
      'प्लेयर इस कंटेनर फ़ॉर्मेट का समर्थन नहीं करता।';

  @override
  String get transcodeVideoCodecNotSupported => 'वीडियो कोडेक समर्थित नहीं है।';

  @override
  String get transcodeAudioCodecNotSupported => 'ऑडियो कोडेक समर्थित नहीं है।';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'सबटाइटल फ़ॉर्मेट समर्थित नहीं है (बर्निंग ज़रूरी है)।';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ऑडियो प्रोफ़ाइल समर्थित नहीं है।';

  @override
  String get transcodeVideoProfileNotSupported =>
      'वीडियो प्रोफ़ाइल समर्थित नहीं है।';

  @override
  String get transcodeVideoLevelNotSupported => 'वीडियो लेवल समर्थित नहीं है।';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'यह डिवाइस इस वीडियो रिज़ॉल्यूशन का समर्थन नहीं करता।';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'वीडियो बिट डेप्थ समर्थित नहीं है।';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'वीडियो फ़्रेमरेट समर्थित नहीं है।';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'फ़ाइल बिटरेट प्लेयर की स्ट्रीमिंग सीमा से अधिक है।';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'वीडियो बिटरेट स्ट्रीमिंग सीमा से अधिक है।';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ऑडियो बिटरेट स्ट्रीमिंग सीमा से अधिक है।';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ऑडियो चैनलों की संख्या समर्थित नहीं है।';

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
  String get sortAlphabetical => 'वर्णानुक्रम';

  @override
  String get sortReleaseAscending => 'रिलीज़ क्रम (बढ़ते क्रम में)';

  @override
  String get sortReleaseDescending => 'रिलीज़ क्रम (घटते क्रम में)';

  @override
  String get sortCustomDragDrop => 'कस्टम (ड्रैग-एंड-ड्रॉप)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'प्लेलिस्ट क्रम विकल्प';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'क्रम रीसेट करें';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode फिर से देखें';
  }

  @override
  String get rewatchPlaylist => 'प्लेलिस्ट फिर से देखें';

  @override
  String get noSubtitlesFound => 'कोई सबटाइटल नहीं मिला।';

  @override
  String get adminControls => 'एडमिन नियंत्रण';

  @override
  String get impellerRendering => 'रेंडरिंग इंजन (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller, Flutter का आधुनिक GPU रेंडरर है जो एनिमेशन को स्मूद बनाता है और अटकन कम करता है। कुछ TV बॉक्स और पुराने GPU पर यह ग्लिच या ब्लैक वीडियो दे सकता है; ऐसा दिखे तो इसे बंद कर दें। स्वचालित आपके डिवाइस के लिए सबसे अच्छा डिफ़ॉल्ट चुनता है। लागू करने के लिए Moonfin को फिर से शुरू करें।';

  @override
  String get impellerAuto => 'स्वचालित';

  @override
  String get impellerOn => 'चालू';

  @override
  String get impellerOff => 'बंद';

  @override
  String get impellerRestartTitle => 'पुनः आरंभ ज़रूरी';

  @override
  String get impellerRestartMessage =>
      'रेंडरिंग इंजन बदलने के लिए Moonfin को फिर से शुरू करना होगा। ऐप अभी बंद करें, फिर लागू करने के लिए उसे दोबारा खोलें।';

  @override
  String get impellerCloseNow => 'ऐप अभी बंद करें';

  @override
  String get adminRefreshLibrary => 'लाइब्रेरी रिफ़्रेश करें';

  @override
  String get adminRefreshAllLibraries => 'सभी लाइब्रेरी रिफ़्रेश करें';

  @override
  String get adminRepoSortDateOldest => 'जोड़ने की तिथि (सबसे पुराना पहले)';

  @override
  String get adminRepoSortDateNewest => 'जोड़ने की तिथि (सबसे नया पहले)';

  @override
  String get adminRepoSortNameAsc => 'वर्णानुक्रम (A से Z)';

  @override
  String get adminRepoSortNameDesc => 'वर्णानुक्रम (Z से A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'सर्वर एनालिटिक्स लोड हो रहा है... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'स्रोत के अनुसार';

  @override
  String get imdbTop250Movies => 'IMDb टॉप 250 फ़िल्में';

  @override
  String get imdbTop250TvShows => 'IMDb टॉप 250 टीवी शो';

  @override
  String get imdbMostPopularMovies => 'IMDb सबसे लोकप्रिय फ़िल्में';

  @override
  String get imdbMostPopularTvShows => 'IMDb सबसे लोकप्रिय टीवी शो';

  @override
  String get imdbLowestRatedMovies => 'IMDb सबसे कम रेटेड फ़िल्में';

  @override
  String get imdbTopEnglishMovies => 'IMDb टॉप रेटेड अंग्रेज़ी फ़िल्में';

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
  String get playlistTypeVideo => 'वीडियो';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'ऑडियोबुक';

  @override
  String get playlistTypeBook => 'किताब';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'ऑडियो प्लेलिस्ट';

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
  String get filterTrailers => 'ट्रेलर';

  @override
  String get filterExtras => 'एक्स्ट्रा';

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
  String get seerrOriginalLanguage => 'मूल भाषा';

  @override
  String get seerrRuntime => 'क्रम';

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
  String get setupStyleClassic => 'क्लासिक';

  @override
  String get setupStyleModern => 'मॉडर्न';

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
  String get setupStylePremiere => 'प्रीमियर';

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
  String get autoDownloadKeepAll => 'सभी';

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
  String get autoDownloadDeleteNever => 'कभी नहीं';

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
  String get downloadNotificationRunning => 'डाउनलोड';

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
  String get animationSpeedMedium => 'मध्यम';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'बंद';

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
  String get bottomNavbarTabsAutomatic => 'स्वचालित';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'उपलब्ध';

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
  String get integrations => 'एकीकरण';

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
  String get settingsAdvancedSection => 'उन्नत';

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
  String get playlistSortReleaseDate => 'रिलीज़ की तारीख';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'क्रम';

  @override
  String get playlistSortLastPlayed => 'अंतिम बार खेला गया';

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
  String get librarySortAlbum => 'एल्बम';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'शैली';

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
  String get detailsBackdropFit => 'उपयुक्त';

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
  String get recordPromptNow => 'अब';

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
  String get siloApproveSignInApprove => 'मंज़ूरी देना';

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
  String get calendarSettingsView => 'देखना';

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
  String get calendarSettingsSpecials => 'स्पेशल';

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
  String get calendarSettingsColorByType => 'प्रकार';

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
  String get calendarSettingsActions => 'कार्रवाई';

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
  String get afterHoursPlay => 'चलाएँ';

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
  String get afterHoursStart => 'शुरू';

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
  String get afterHoursCastStatic => 'स्थिर';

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
  String get topNavbarStyleClassic => 'क्लासिक';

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
  String get sidebarStyleClassic => 'क्लासिक';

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
  String get sharedKeep => 'रखना';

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
  String get originalTitleModeOff => 'बंद';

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
  String get readerThemeOriginal => 'मूल';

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
  String get readerFontMono => 'मोनो';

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
  String get readerFontBook => 'किताब';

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
