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
  String get animeMarkerMixed => 'मिश्रित';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'मांगा कैनन';

  @override
  String get animeMarkerSubbed => 'सबटाइटल सहित';

  @override
  String get animeMarkerDubbed => 'डब्ड';

  @override
  String get animeMarkerSubbedAndDubbed => 'सबटाइटल/डब्ड';

  @override
  String get animeMarkerSubbedShort => 'सब';

  @override
  String get animeMarkerDubbedShort => 'डब';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'सब/डब';

  @override
  String get animeMarkerPending => 'लंबित';

  @override
  String get animeMarkerRecap => 'रीकैप';

  @override
  String get interfaceLanguage => 'इंटरफ़ेस भाषा';

  @override
  String get systemLanguageDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get signIn => 'दाखिल करना';

  @override
  String get signingIn => 'साइन इन हो रहा है..।';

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
      'या इसे उस फ़ोन से स्कैन करें जो आपके सर्वर में साइन इन है';

  @override
  String get quickConnectTapOrScanHint =>
      'अपने ब्राउज़र में मंज़ूरी देने के लिए टैप करें, या इसे किसी दूसरे डिवाइस से स्कैन करें';

  @override
  String get timesUpTitle => 'समय समाप्त';

  @override
  String get timesUpMessage => 'यह खाता अभी उपलब्ध नहीं है।';

  @override
  String timesUpMessageNamed(String name) {
    return '$name का अकाउंट अभी उपलब्ध नहीं है।';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट में वापस',
      one: '1 मिनट में वापस',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'आप इसे आज दोबारा $time पर उपयोग कर सकते हैं।';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'आप इसे कल दोबारा $time पर उपयोग कर सकते हैं।';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'आप इसे दोबारा $day को $time पर उपयोग कर सकते हैं।';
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
      'यह खाता अभी साइन इन नहीं कर सकता। हो सकता है यह अनुमत समय से बाहर हो, लॉक हो या अक्षम हो। बाद में फिर से कोशिश करें या एडमिनिस्ट्रेटर से संपर्क करें।';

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
  String get signedInOnThisDevice => 'इस डिवाइस पर साइन इन है';

  @override
  String get pinRequired => 'PIN ज़रूरी है';

  @override
  String get passwordRequired => 'पासवर्ड ज़रूरी है';

  @override
  String continueAsUser(String name) {
    return '$name के रूप में जारी रखें';
  }

  @override
  String switchToUser(String name) {
    return '$name पर स्विच करें';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server पर $user के रूप में साइन इन है';
  }

  @override
  String get accountActive => 'सक्रिय';

  @override
  String get profilePictureChange => 'फ़ोटो बदलें';

  @override
  String get profilePictureRemove => 'फ़ोटो हटाएँ';

  @override
  String get profilePictureEditHint => 'प्रोफ़ाइल फ़ोटो बदलें';

  @override
  String profilePictureUnsupported(String server) {
    return 'इस इमेज का उपयोग $server पर प्रोफ़ाइल फ़ोटो के रूप में नहीं किया जा सकता';
  }

  @override
  String get profilePictureFailed => 'प्रोफ़ाइल फ़ोटो अपडेट नहीं हो सकी';

  @override
  String get avatarPickerTitle => 'अवतार चुनें';

  @override
  String get avatarPickerSubtitle =>
      'यह इस सर्वर पर आपकी प्रोफ़ाइल फ़ोटो बन जाएगी।';

  @override
  String get avatarPickerPeople => 'लोग';

  @override
  String get avatarPickerAnimals => 'जानवर';

  @override
  String get avatarPickerUse => 'यह अवतार लगाएँ';

  @override
  String get avatarPickerUpdated => 'प्रोफ़ाइल फ़ोटो अपडेट हो गई';

  @override
  String get avatarPickerUploadPhoto => 'फ़ोटो अपलोड करें';

  @override
  String get avatarPickerNow => 'अब';

  @override
  String get avatarPickerNew => 'नया';

  @override
  String get avatarPickerYourPicture => 'आपकी मौजूदा फ़ोटो';

  @override
  String get avatarPickerKeepCurrent => 'मौजूदा फ़ोटो रखें';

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
    return '$themeName का लेआउट चालू होने पर संगीत, किताबों और प्लेलिस्ट के लिए उपयोग किया जाता है';
  }

  @override
  String get detailScreenStyleMoonfin => 'क्लासिक';

  @override
  String get detailScreenStyleModern => 'मॉडर्न';

  @override
  String get detailScreenStyleSpotlight => 'स्पॉटलाइट';

  @override
  String get spotlightMoreActions => 'अन्य विकल्प';

  @override
  String get spotlightCastCrewStudios => 'कलाकार, क्रू और स्टूडियो';

  @override
  String get spotlightChaptersExtras => 'अध्याय और एक्स्ट्रा';

  @override
  String get spotlightFileDetails => 'फ़ाइल विवरण';

  @override
  String get spotlightSimilarRecommendations => 'समान शीर्षक और सिफ़ारिशें';

  @override
  String get spotlightSeasonsEpisodes => 'सीज़न और एपिसोड';

  @override
  String get spotlightMoreEpisodes => 'और एपिसोड';

  @override
  String get spotlightFilmography => 'फ़िल्मोग्राफ़ी';

  @override
  String get spotlightCollectionsCard => 'संग्रह';

  @override
  String get spotlightPlaylistOrder => 'प्लेलिस्ट क्रम';

  @override
  String get spotlightMoviesAndShows => 'फ़िल्में और शो';

  @override
  String get spotlightSimilarSeerr => 'मिलते-जुलते (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'सुझाव (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोग',
      one: '1 व्यक्ति',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तथ्य',
      one: '1 तथ्य',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टैग',
      one: '1 टैग',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टूडियो',
      one: '1 स्टूडियो',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अध्याय',
      one: '1 अध्याय',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एक्स्ट्रा',
      one: '1 एक्स्ट्रा',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सीज़न',
      one: '1 सीज़न',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एपिसोड',
      one: '1 एपिसोड',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़िल्में',
      one: '1 फ़िल्म',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सीरीज़',
      one: '1 सीरीज़',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ट्रैक',
      one: '1 ट्रैक',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एल्बम',
      one: '1 एल्बम',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कलेक्शन',
      one: '1 कलेक्शन',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टाइटल',
      one: '1 टाइटल',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'मिनिमलिस्ट';

  @override
  String get detailScreenStyleStage => 'स्टेज';

  @override
  String get detailScreenStylePremiere => 'प्रीमियर';

  @override
  String get detailScreenStyleQuickLook => 'क्विक लुक';

  @override
  String get detailScreenStyleFrost => 'फ़्रॉस्ट';

  @override
  String get detailScreenStyleMarquee => 'मार्की';

  @override
  String get quickLookOpenFullPage => 'पूरा पेज खोलें';

  @override
  String get quickLookBackToClose => 'बंद करने के लिए वापस दबाएँ';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total में से $played';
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
  String get detailShowFullDate => 'पूरी तारीख़ दिखाएँ';

  @override
  String get detailShowFullDateSubtitle =>
      'विवरण पेज पर केवल साल के बजाय रिलीज़ या प्रसारण की पूरी तारीख़ दिखाएँ';

  @override
  String get recommendationSystem => 'अनुशंसा सिस्टम';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends का लोकल-लाइब्रेरी एल्गोरिदम या ऑनलाइन TMDb की समानता मेट्रिक्स इस्तेमाल करें। ध्यान दें: ऑनलाइन अनुशंसाओं के लिए Seerr इंटीग्रेशन ज़रूरी है।';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'सर्वर की सिफ़ारिशें';

  @override
  String get recommendationSystemTmdb => 'TMDb समानता';

  @override
  String get recommendationSystemHybrid => 'हाइब्रिड';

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
  String get appIcon => 'ऐप आइकन';

  @override
  String get appIconClassic => 'क्लासिक';

  @override
  String get appIconDeepSea => 'गहरा सागर';

  @override
  String get appIconPearl => 'मोती';

  @override
  String get appIconAurora => 'ऑरोरा';

  @override
  String get appIconDusk => 'साँझ';

  @override
  String get appIconEmber => 'अंगारा';

  @override
  String get appIconLagoon => 'लैगून';

  @override
  String get appIconGilded => 'सुनहरा';

  @override
  String get appIconNeon => 'नियॉन';

  @override
  String get appIconGraphite => 'ग्रेफ़ाइट';

  @override
  String get appIconBlossom => 'बहार';

  @override
  String get appIconStarlight => 'स्टारलाइट';

  @override
  String get appIconAndroidCloses =>
      'आइकन बदलने के लिए Moonfin बंद होगा। नए आइकन से इसे दोबारा खोलें।';

  @override
  String get interfaceStyleAutomatic => 'स्वचालित';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'इंटरफ़ेस लेआउट';

  @override
  String get interfaceLayoutSubtitle =>
      'अगर इस डिवाइस की पहचान ग़लत हो, तो डिटेक्ट किए गए लेआउट की जगह अपनी पसंद का लेआउट चुनें। बदलाव लागू करने के लिए Moonfin रीस्टार्ट करें।';

  @override
  String get interfaceLayoutAutomatic => 'स्वचालित';

  @override
  String get interfaceLayoutTv => 'टीवी';

  @override
  String get interfaceLayoutDesktop => 'डेस्कटॉप';

  @override
  String get interfaceLayoutPhone => 'फ़ोन';

  @override
  String get glassQuality => 'Glass क्वालिटी';

  @override
  String get oledMode => 'OLED मोड';

  @override
  String get oledModeSubtitle =>
      'गहरे काले रंग और अधिक जीवंत आर्टवर्क. OLED डिस्प्ले पर सर्वश्रेष्ठ।';

  @override
  String get oledModeSubtle => 'हल्का';

  @override
  String get oledModeVivid => 'विविड';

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
      'ऑटो इस डिवाइस की क्षमता मापता है और कम मेमोरी वाले डिवाइस पर सीमित संसाधन उपयोग करता है, जिससे मेमोरी में कम इमेज रहती हैं और ट्रेलर स्थिर इमेज के रूप में दिखते हैं। यह बदलाव अगली बार ऐप खोलने पर पूरी तरह लागू होगा।';

  @override
  String get performanceModeAuto => 'ऑटो';

  @override
  String get performanceModeStandard => 'मानक';

  @override
  String get performanceModeReduced => 'रिड्यूस्ड';

  @override
  String get rendererMode => 'रेंडरर';

  @override
  String get rendererModeSubtitle =>
      'ऑटो उन डिवाइस पर Impeller का उपयोग करता है जिनके ग्राफ़िक्स इसे आसानी से चला सकते हैं, और बाक़ी सभी जगह Skia का। अगर एनीमेशन या वीडियो ठीक न दिखें, तो Skia चुनें। यह बदलाव अगली बार ऐप खोलने पर लागू होगा।';

  @override
  String get rendererModeAuto => 'ऑटो';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'बंद है क्योंकि इस डिवाइस के लिए परफ़ॉर्मेंस \'कम\' पर सेट है';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'ऐप को पुनरारंभ किए बिना Moonfin और Neon Pulse के बीच स्विच करें';

  @override
  String get customThemeTitle => 'कस्टम थीम';

  @override
  String get customThemeSubtitle =>
      'कस्टम थीम पूरे Moonfin में विज़ुअल एलिमेंट बदल देती हैं। अपनी पसंद के अनुसार इनमें से कोई विकल्प चुनें।';

  @override
  String get keyboardStyle => 'कीबोर्ड स्टाइल';

  @override
  String get keyboardStyleDescription =>
      'नेटिव आपके टीवी का अपना कीबोर्ड इस्तेमाल करता है. क्लासिक ओरिजिनल Moonfin कीबोर्ड है. ग्लास बड़े बटन वाला फ़्रॉस्टेड पैनल है. डॉक्ड स्क्रीन के निचले हिस्से में रहता है और आप जो टाइप करते हैं, वह बटन के ऊपर दिखाता है।';

  @override
  String get keyboardStyleNative => 'नेटिव';

  @override
  String get keyboardStyleClassic => 'क्लासिक';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'डॉक किया गया';

  @override
  String get keyboardSpace => 'स्पेस';

  @override
  String get keyboardHoldForAccents => 'एक्सेंट के लिए दबाए रखें';

  @override
  String get keyboardClose => 'बंद करें';

  @override
  String get controller => 'कंट्रोलर';

  @override
  String get gamepadNavigation => 'गेमपैड नेविगेशन';

  @override
  String get gamepadNavigationDescription =>
      'कनेक्ट किए गए गेम कंट्रोलर से फ़ोकस बदलने और आइटम चुनने दें';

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
  String get signInWithPlex => 'Plex से साइन इन करें';

  @override
  String get plexLinkInstructions =>
      'किसी भी डिवाइस पर plex.tv/link पर जाएँ और यह कोड दर्ज करें';

  @override
  String get plexOpenLink => 'plex.tv/link खोलें';

  @override
  String get plexWaitingForApproval =>
      'कोड को आपकी मंज़ूरी मिलने की प्रतीक्षा हो रही है..।';

  @override
  String get plexSignInWithPassword => 'पासवर्ड से साइन इन करें';

  @override
  String get plexVerificationCode => 'सत्यापन कोड';

  @override
  String get plexNoServers => 'इस खाते पर कोई Plex सर्वर नहीं मिला';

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
  String get gameOrientation => 'गेम ओरिएंटेशन';

  @override
  String get gameOrientationSubtitle => 'गेम खेलते समय स्क्रीन ओरिएंटेशन';

  @override
  String get landscape => 'लैंडस्केप';

  @override
  String get portrait => 'पोर्ट्रेट';

  @override
  String get gameEmulatorSettings => 'एमुलेटर सेटिंग्स';

  @override
  String get gameNoCoreOptions =>
      'इस कोर में कोई एडजस्ट करने लायक विकल्प नहीं है।';

  @override
  String get gameHoldToOpenMenu => 'मेन्यू खोलने के लिए दबाए रखें';

  @override
  String get gameKeepPlaying => 'खेलना जारी रखें';

  @override
  String get gameSaveAndExit => 'सहेजें और बाहर निकलें';

  @override
  String get gameExitGame => 'गेम से बाहर निकलें';

  @override
  String get gameSavingBeforeExit => 'सहेजा जा रहा है…';

  @override
  String get gameSaveFailedStillPlaying =>
      'स्थिति सहेजी नहीं जा सकी। खेलना जारी है।';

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
  String get seriesStatusUnreleased => 'अभी रिलीज़ नहीं';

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
  String get uiScaleGrandparents => 'दादा-दादी';

  @override
  String get uiScaleGreatGrandparents => 'परदादा-परदादी';

  @override
  String get scrollDirection => 'स्क्रॉल दिशा';

  @override
  String get scrollDirectionVertical => 'वर्टिकल';

  @override
  String get scrollDirectionHorizontal => 'क्षैतिज';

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
  String get scrollToTop => 'सबसे ऊपर जाएँ';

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
  String get latestComics => 'नई कॉमिक्स';

  @override
  String get comics => 'कॉमिक्स';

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
  String get bookFormatComic => 'कॉमिक';

  @override
  String get noBooksFound => 'इस लेखक के लिए कोई पुस्तक नहीं मिली.';

  @override
  String get noBooksFoundDescription =>
      'इस लाइब्रेरी में अभी कोई किताब, ऑडियोबुक या कॉमिक्स नहीं है।';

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
  String get additionalParts => 'अतिरिक्त भाग';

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
  String get finalizingDownload => 'अंतिम रूप दिया जा रहा है…';

  @override
  String get queuedDownload => 'कतार में';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और कतार में',
      one: '1 और कतार में',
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
  String get goToAlbumOrArtist => 'एल्बम या कलाकार पर जाएँ';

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
    return 'हटाने की प्रक्रिया इस त्रुटि के कारण विफल रही: $error';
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
  String get noOtherAudioTracks => 'कोई अन्य ऑडियो ट्रैक नहीं';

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
  String get searchingSubtitles => 'सबटाइटल खोजे जा रहे हैं…';

  @override
  String get fetchingSubtitles => 'सबटाइटल लोड हो रहे हैं';

  @override
  String get downloadingSubtitle => 'सबटाइटल डाउनलोड हो रहा है…';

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
  String get downloadQualityHigh => 'उच्च';

  @override
  String get downloadQualityMedium => 'मध्यम';

  @override
  String get downloadQualityLow => 'कम';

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
  String get downloadScopeTitle => 'क्या डाउनलोड करें';

  @override
  String get downloadAllEpisodes => 'सभी एपिसोड';

  @override
  String get downloadUnwatchedEpisodes => 'न देखे गए सभी एपिसोड';

  @override
  String get downloadAllMovies => 'सभी फ़िल्में';

  @override
  String get downloadUnwatchedMovies => 'न देखी गई सभी फ़िल्में';

  @override
  String get downloadAllItems => 'सभी आइटम';

  @override
  String get downloadUnwatchedItems => 'न देखे गए सभी आइटम';

  @override
  String get downloadScopeLoading => 'आइटम लोड हो रहे हैं..।';

  @override
  String get downloadScopeLoadFailed => 'डाउनलोड के लिए आइटम लोड नहीं हो सके';

  @override
  String downloadEstimateTotal(String size) {
    return 'कुल ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total में से $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'कुल $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count अज्ञात';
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
  String get starring => 'मुख्य कलाकार';

  @override
  String get directors => 'निर्देशक';

  @override
  String get writer => 'लेखक';

  @override
  String get writers => 'लेखक';

  @override
  String get episodeDirector => 'एपिसोड निर्देशक';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (एपिसोड निर्देशक)';
  }

  @override
  String get episodeWriter => 'एपिसोड लेखक';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (एपिसोड लेखक)';
  }

  @override
  String get guestStar => 'अतिथि कलाकार';

  @override
  String guestStarWithRole(String role) {
    return '$role (अतिथि कलाकार)';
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
  String get shuffleAll => 'सभी शफ़ल करें';

  @override
  String get shuffleAllMusic => 'सारा संगीत शफ़ल करें';

  @override
  String get carSignInPrompt => 'अपने फ़ोन पर Moonfin में साइन इन करें';

  @override
  String get carServerUnreachable => 'आपका सर्वर नहीं मिल रहा';

  @override
  String get carListenNow => 'अभी सुनें';

  @override
  String get carRecentlyPlayed => 'हाल ही में चलाए गए';

  @override
  String get carInstantMix => 'इंस्टेंट मिक्स';

  @override
  String downloadsCount(int count) {
    return '$count डाउनलोड';
  }

  @override
  String get perfectMatch => 'बहतरीन मैच';

  @override
  String get aiTranslated => 'AI से अनुवादित';

  @override
  String get machineTranslated => 'मशीन अनुवादित';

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
  String get playerQueue => 'प्लेबैक कतार';

  @override
  String get playerPreviousQueueItem => 'कतार का पिछला आइटम';

  @override
  String get playerNextQueueItem => 'कतार का अगला आइटम';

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
  String get unknownSize => 'अज्ञात आकार';

  @override
  String get unknownCodec => 'अज्ञात कोडेक';

  @override
  String get playbackInformation => 'प्लेबैक सूचना';

  @override
  String get showMpvStats => 'mpv आँकड़े दिखाएँ (Shift+I)';

  @override
  String get hideMpvStats => 'mpv आँकड़े छिपाएँ (Shift+I)';

  @override
  String get showPlaybackStats => 'प्लेबैक आँकड़े दिखाएँ';

  @override
  String get hidePlaybackStats => 'प्लेबैक आँकड़े छिपाएँ';

  @override
  String get playbackStatsNetworkActivity => 'नेटवर्क गतिविधि';

  @override
  String get playbackStatsBufferHealth => 'बफ़र हेल्थ';

  @override
  String get playbackStatsBufferMemory => 'बफ़र मेमोरी';

  @override
  String get playbackStatsRebuffers => 'रीबफ़र';

  @override
  String get keyboardShortcutsTitle => 'कीबोर्ड शॉर्टकट';

  @override
  String get keyboardShortcutsSubtitle =>
      'ऐप, वीडियो प्लेयर और रीडर के लिए कुंजियाँ';

  @override
  String get keyboardShortcutsPlayerHint =>
      'प्लेयर छोड़े बिना यह सूची देखने के लिए वीडियो चलते समय ? या F1 दबाएँ।';

  @override
  String get keyboardShortcutsSectionApp => 'हर जगह';

  @override
  String get keyboardShortcutsSectionAppScope => 'किसी भी स्क्रीन पर';

  @override
  String get keyboardShortcutsSectionPlayer => 'वीडियो प्लेयर';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'वीडियो खुला हो, चल रहा हो या रुका हो';

  @override
  String get keyboardShortcutsSectionReader => 'किताब और कॉमिक रीडर';

  @override
  String get keyboardShortcutsSectionReaderScope => 'किताब या कॉमिक पढ़ते समय';

  @override
  String get keyNameArrowKeys => 'तीर कुंजियाँ';

  @override
  String get keyNameSpace => 'स्पेस';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'बैकस्पेस';

  @override
  String get keyNameDelete => 'मिटाएँ';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'होम';

  @override
  String get keyNameEnd => 'समाप्त';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'स्क्रॉल व्हील';

  @override
  String get shortcutMoveFocus => 'आइटम के बीच जाएँ';

  @override
  String get shortcutActivate => 'चयनित आइटम खोलें';

  @override
  String get shortcutGoBack => 'वापस जाएँ';

  @override
  String get shortcutToggleFullscreen => 'फ़ुलस्क्रीन चालू या बंद करें';

  @override
  String get shortcutQuit => 'Moonfin बंद करें';

  @override
  String get shortcutPlayPause => 'चलाएँ या रोकें';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'कंट्रोल दिखाएँ, या दिख रहे हों तो चलाएँ/रोकें';

  @override
  String get shortcutSeekBack =>
      'पीछे स्किप करें (ज़्यादा पीछे जाने के लिए दबाए रखें)';

  @override
  String get shortcutSeekForward =>
      'आगे स्किप करें (ज़्यादा आगे जाने के लिए दबाए रखें)';

  @override
  String get shortcutVolumeUp => 'आवाज़ बढ़ाएँ';

  @override
  String get shortcutVolumeDown => 'आवाज़ कम करें';

  @override
  String get shortcutMute => 'म्यूट या अनम्यूट करें';

  @override
  String get shortcutToggleSubtitles => 'सबटाइटल चालू या बंद करें';

  @override
  String get shortcutSlower => 'गति धीमी करें';

  @override
  String get shortcutFaster => 'गति तेज़ करें';

  @override
  String get shortcutPlaybackInfo => 'प्लेबैक जानकारी दिखाएँ';

  @override
  String get shortcutMpvStats => 'mpv आँकड़े चालू या बंद करें';

  @override
  String get shortcutRecropBlackBars => 'काली पट्टियाँ फिर से क्रॉप करें';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'फ़ुलस्क्रीन से बाहर आएँ, या फ़ुलस्क्रीन न होने पर बंद करें';

  @override
  String get shortcutHideControls => 'कंट्रोल छिपाएँ';

  @override
  String get shortcutStopPlayback => 'प्लेबैक बंद करें';

  @override
  String get shortcutNextItem => 'अगला आइटम';

  @override
  String get shortcutPreviousItem => 'पिछला आइटम';

  @override
  String get shortcutSkipSegment => 'दिखने पर इंट्रो या क्रेडिट्स छोड़ें';

  @override
  String get shortcutShowShortcuts => 'यह सूची दिखाएँ';

  @override
  String get shortcutNextPage => 'अगला पेज';

  @override
  String get shortcutPreviousPage => 'पिछला पेज';

  @override
  String get shortcutScrollPage => 'पेज स्क्रॉल करें (ई-बुक)';

  @override
  String get shortcutFirstPage => 'पहला पेज, या अध्याय की शुरुआत';

  @override
  String get shortcutLastPage => 'आख़िरी पेज, या अध्याय का अंत';

  @override
  String get shortcutZoom => 'ज़ूम इन या आउट करें (कॉमिक्स)';

  @override
  String get shortcutResetZoom => 'ज़ूम रीसेट करें (कॉमिक्स)';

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
  String get videoRenderer => 'वीडियो रेंडरर';

  @override
  String get videoRendererDescription =>
      'नेटिव विंडो सबसे स्मूद मोशन देती है और HDR को बिना बदले डिस्प्ले पर भेजती है. अगर वीडियो सही से न चले, तो कोई दूसरा विकल्प आज़माएँ।';

  @override
  String get videoRendererNativeWindow => 'नेटिव विंडो (सुझाया गया)';

  @override
  String get videoRendererNativeHdrOnly => 'केवल HDR के लिए नेटिव विंडो';

  @override
  String get videoRendererInApp => 'ऐप के अंदर (पुराना)';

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
  String get bookReadingUnavailableTitle =>
      'Apple TV पर किताबें नहीं पढ़ी जा सकतीं';

  @override
  String get bookReadingUnavailableMessage =>
      'इसे पढ़ने के लिए किसी फ़ोन, टैबलेट या कंप्यूटर पर Moonfin में खोलें. ऑडियोबुक यहाँ अभी भी चलती हैं।';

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
  String get noProgramData => 'कोई प्रोग्राम डेटा नहीं';

  @override
  String get liveBadge => 'रहना';

  @override
  String get liveTvJumpToLive => 'लाइव पर जाएँ';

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
    return 'अगली सीरीज़ रिकॉर्डिंग: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'सीरीज़ रिकॉर्डिंग शेड्यूल की गई है, लेकिन गाइड में कोई आगामी एपिसोड नहीं है';

  @override
  String get seriesRecordingSkipsShowing =>
      'सीरीज़ रिकॉर्डिंग इस प्रसारण को छोड़ देगी';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'कौन से एपिसोड रिकॉर्ड किए जाएँ?';

  @override
  String get seriesRecordingAllEpisodes => 'सभी एपिसोड';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'हर प्रसारण, दोहराए गए प्रसारण सहित';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'अभी तक रिकॉर्ड न हुए एपिसोड';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'आपकी लाइब्रेरी में पहले से मौजूद एपिसोड छोड़ देता है और हर एपिसोड एक बार रिकॉर्ड करता है';

  @override
  String get seriesRecordingNewEpisodesOnly => 'केवल नए एपिसोड';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'सिर्फ़ पहला प्रसारण, कोई दोहराव नहीं';

  @override
  String get seriesRecordingSettings => 'सीरीज़ सेटिंग्स';

  @override
  String get seriesRecordingUpdated => 'सीरीज़ रिकॉर्डिंग अपडेट हो गई';

  @override
  String get failedToUpdateSeriesRecording =>
      'सीरीज़ रिकॉर्डिंग अपडेट नहीं की जा सकी';

  @override
  String get recordCurrentEpisode => 'यह एपिसोड रिकॉर्ड करें';

  @override
  String get recordCurrentProgram => 'यह कार्यक्रम रिकॉर्ड करें';

  @override
  String get cancelCurrentRecording => 'यह रिकॉर्डिंग रद्द करें';

  @override
  String get cancelRecordingAction => 'रिकॉर्डिंग रद्द करें';

  @override
  String get programSetToRecord => 'प्रोग्राम रिकॉर्ड करने के लिए सेट किया गया';

  @override
  String get recordingCancelled => 'रिकॉर्डिंग रद्द की गई';

  @override
  String get unableToCreateRecording => 'रिकॉर्डिंग नहीं बनाई जा सकी';

  @override
  String get recordSeries => 'सीरीज़ रिकॉर्ड करें';

  @override
  String get seriesSetToRecord => 'सीरीज़ की रिकॉर्डिंग सेट की गई';

  @override
  String get seriesRecordingCancelled => 'सीरीज़ रिकॉर्डिंग रद्द हो गई';

  @override
  String get unableToCreateSeriesRecording =>
      'सीरीज़ रिकॉर्डिंग नहीं बनाई जा सकी';

  @override
  String get watch => 'देखें';

  @override
  String get watchChannelLive => 'चैनल लाइव देखें';

  @override
  String get liveTvWatchFromStart => 'शुरू से देखें';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'यह कार्यक्रम रिकॉर्ड हो रहा है, इसलिए आप इसे शुरुआत से देख सकते हैं।';

  @override
  String get close => 'बंद करें';

  @override
  String failedToPlayChannel(String name) {
    return '$name चलाया नहीं जा सका';
  }

  @override
  String get playbackStreamLost =>
      'प्लेबैक बंद हो गया और इसे फिर से शुरू नहीं किया जा सका।';

  @override
  String get playbackVideoUnsupported =>
      'यह डिवाइस इस वीडियो के फ़ॉर्मैट को नहीं चला सकता. कोई बाहरी प्लेयर आज़माएँ।';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'फिर से कनेक्ट हो रहा है… ($total में से $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'डिस्प्ले को $fps fps के अनुसार सेट किया जा रहा है…';
  }

  @override
  String get playerLoadingStream => 'स्ट्रीम लोड हो रही है..।';

  @override
  String get playerStoppingPrevious => 'पिछला प्लेबैक बंद किया जा रहा है..।';

  @override
  String get playerRestoringPosition => 'पिछली स्थिति बहाल की जा रही है..।';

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
    return '$sources में अभी भी खोज जारी है';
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
    return 'एपिसोड $first-$last';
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
  String get activeDownloads => 'सक्रिय डाउनलोड';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit में से $used';
  }

  @override
  String get savedMediaSelectItems => 'आइटम चुनें';

  @override
  String get savedMediaNoDownloads => 'अभी कुछ भी सहेजा नहीं गया';

  @override
  String get savedMediaNoDownloadsDetail =>
      'आपके शुरू किए गए डाउनलोड यहाँ दिखेंगे और बिना कनेक्शन के चलेंगे।';

  @override
  String get savedMediaNoActiveDownloads => 'अभी कुछ डाउनलोड नहीं हो रहा है';

  @override
  String get savedMediaNoResults => 'उस खोज से कोई डाउनलोड मेल नहीं खाता';

  @override
  String get savedMediaPlayFromStart => 'शुरुआत से चलाएँ';

  @override
  String get savedMediaGoToDetails => 'विवरण देखें';

  @override
  String get savedMediaDeleteDownload => 'डाउनलोड हटाएँ';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season हटाएँ';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एपिसोड हटाएँ',
      one: '1 एपिसोड हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'शो खोलें';

  @override
  String get savedMediaPlayNextUnwatched => 'अगला न देखा गया एपिसोड चलाएँ';

  @override
  String get savedMediaRead => 'पढ़ना';

  @override
  String get savedMediaCancelDownload => 'डाउनलोड रद्द करें';

  @override
  String get sortBySize => 'आकार';

  @override
  String get sortByName => 'नाम';

  @override
  String get sortByDateAdded => 'जोड़ने की तारीख़';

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
  String get settingsSearchHint => 'सेटिंग्स खोजें';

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
  String get focusColorThemeDefault => 'थीम डिफ़ॉल्ट';

  @override
  String get watchedIndicators => 'संकेतक देखे';

  @override
  String get showPosterLabels => 'पोस्टर लेबल';

  @override
  String get showPosterLabelsSubtitle =>
      'पोस्टर पर 4K या HDR जैसे लेबल दिखाएँ।';

  @override
  String get always => 'हमेशा';

  @override
  String get mixedRowsOnly => 'केवल मिश्रित पंक्तियाँ';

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
  String get loadingAnimation => 'लोडिंग एनिमेशन';

  @override
  String get loadingAnimationDescription =>
      'पूरे Moonfin में इस्तेमाल होने वाले लोडिंग एनिमेशन कस्टमाइज़ करें';

  @override
  String get loadingAnimationConfiguration => 'लोडिंग एनिमेशन कॉन्फ़िगरेशन';

  @override
  String get loadingAnimationImage => 'इमेज';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin लोगो';

  @override
  String get loadingAnimationImageSpinner => 'स्पिनर';

  @override
  String get loadingAnimationImageRunner => 'रनर';

  @override
  String get loadingAnimationImageMoonPhases => 'चंद्र कलाएँ';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin फ़ेज़';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin फ़ेज़';

  @override
  String get loadingAnimationSize => 'एनिमेशन का आकार';

  @override
  String get loadingAnimationSizeThumbnail => 'थंबनेल';

  @override
  String get loadingAnimationSizeSmall => 'छोटा';

  @override
  String get loadingAnimationSizeMedium => 'मध्यम';

  @override
  String get loadingAnimationSizeLarge => 'बड़ा';

  @override
  String get loadingAnimationPosition => 'एनिमेशन की स्थिति';

  @override
  String get loadingAnimationPositionTopLeft => 'ऊपर-बाएँ';

  @override
  String get loadingAnimationPositionTopCenter => 'ऊपर-मध्य';

  @override
  String get loadingAnimationPositionTopRight => 'ऊपर-दाएँ';

  @override
  String get loadingAnimationPositionMiddleLeft => 'मध्य-बाएँ';

  @override
  String get loadingAnimationPositionMiddle => 'मध्य';

  @override
  String get loadingAnimationPositionMiddleRight => 'मध्य-दाएँ';

  @override
  String get loadingAnimationPositionBottomLeft => 'नीचे-बाएँ';

  @override
  String get loadingAnimationPositionBottomCenter => 'नीचे-मध्य';

  @override
  String get loadingAnimationPositionBottomRight => 'नीचे-दाएँ';

  @override
  String get loadingAnimationPositionBouncing => 'उछलती हुई';

  @override
  String get loadingAnimationSpeed => 'एनिमेशन की गति';

  @override
  String get loadingAnimationSpeedSlow => 'धीमा';

  @override
  String get loadingAnimationSpeedModerate => 'मध्यम';

  @override
  String get loadingAnimationSpeedFast => 'तेज़';

  @override
  String get loadingAnimationSpeedUltra => 'अल्ट्रा';

  @override
  String get showLoadingAnimationText => 'टेक्स्ट दिखाएँ';

  @override
  String get loadingAnimationPreview => 'प्रीव्यू';

  @override
  String get snow => 'बर्फ';

  @override
  String get fireworks => 'आतिशबाजी';

  @override
  String get confetti => 'कंफ़ेद्दी';

  @override
  String get fallingLeaves => 'गिरते पत्ते';

  @override
  String get seasonalChristmas => 'क्रिसमस';

  @override
  String get seasonalPetals => 'वसंत की पंखुड़ियाँ';

  @override
  String get seasonalFireflies => 'जुगनू';

  @override
  String get seasonalHalloween => 'हैलोवीन';

  @override
  String get seasonalDensity => 'घनत्व';

  @override
  String get seasonalDensityLight => 'हल्का';

  @override
  String get seasonalDensityNormal => 'सामान्य';

  @override
  String get seasonalDensityHeavy => 'घना';

  @override
  String get seasonalFollower => 'फ़ोकस फ़ॉलोअर';

  @override
  String get seasonalFollowerDescription =>
      'हैलोवीन के प्लैंचेट जैसा एक त्योहारी आइकन होम पर आपके चुने हुए आइटम के साथ चलता है';

  @override
  String get seasonalFollowerPointerDescription =>
      'होम पर माउस पॉइंटर की जगह कोई त्योहार आइकन, जैसे हैलोवीन का प्लैंचेट, दिखेगा';

  @override
  String get seasonalRow => 'सीज़नल पंक्ति';

  @override
  String get seasonalRowDescription =>
      'उपलब्ध होने पर Seerr के सुझावों के साथ, अपनी लाइब्रेरी की हॉलिडे फ़िल्मों की एक पंक्ति दिखाएँ।';

  @override
  String get seasonalRowSubtitle => 'सीज़नल';

  @override
  String get seasonalRowCountry => 'देश';

  @override
  String get seasonalRowCountryAuto => 'स्वचालित';

  @override
  String get countryUnitedStates => 'संयुक्त राज्य अमेरिका';

  @override
  String get countryCanada => 'कनाडा';

  @override
  String get seasonalRowCountryOther => 'अन्य';

  @override
  String get seasonalRowHolidays => 'छुट्टियाँ';

  @override
  String get seasonalRowHolidaysHint =>
      'किसी छुट्टी की पंक्ति छिपाने के लिए उसका टिक हटाएँ।';

  @override
  String get seasonalRowAllYear => 'साल भर दिखाएँ';

  @override
  String get seasonalRowAllYearDescription =>
      'छुट्टी की तारीख़ों के बाहर भी छुट्टी वाली पंक्ति दिखाएँ, हर दिन टिक की गई एक अलग छुट्टी।';

  @override
  String get holidayNewYear => 'नया साल';

  @override
  String get holidayValentines => 'वैलेंटाइन डे';

  @override
  String get holidayEaster => 'ईस्टर';

  @override
  String get holidayPride => 'प्राइड';

  @override
  String get holidayHalloween => 'हैलोवीन';

  @override
  String get holidayThanksgiving => 'थैंक्सगिविंग';

  @override
  String get holidayChristmas => 'क्रिसमस फ़िल्में';

  @override
  String get holidayLunarNewYear => 'चंद्र नव वर्ष';

  @override
  String get holidayDiwali => 'दिवाली';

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
  String get detailsBackgroundOpacity => 'बैकग्राउंड ओपैसिटी';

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
  String get cropBlackBars => 'काली पट्टियाँ क्रॉप करें';

  @override
  String get settingsCropBlackBarsDescription =>
      'प्लेबैक शुरू होने के बाद वीडियो में शामिल काली पट्टियों (लेटरबॉक्स) का पता लगाकर उन्हें क्रॉप करें और स्क्रीन भरें. प्लेयर के ज़ूम बटन से इन्हें फिर से क्रॉप किया जा सकता है।';

  @override
  String get cropBlackBarsRecropInterval => 'फिर से क्रॉप करने का अंतराल';

  @override
  String get cropBlackBarsOnce => 'शुरुआत में एक बार';

  @override
  String get cropBlackBarsEverySecond => 'हर सेकंड';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'प्लेबैक के दौरान आस्पेक्ट रेशियो में होने वाले बदलावों को ट्रैक करें।';

  @override
  String get playerRecroppingBlackBars =>
      'काली पट्टियाँ फिर से क्रॉप की जा रही हैं';

  @override
  String get playerBlackBarsCropped => 'काली पट्टियाँ क्रॉप हो गईं';

  @override
  String get playerNoBlackBarsFound => 'कोई काली पट्टी नहीं मिली';

  @override
  String get playerBlackBarsNotDetected =>
      'काली पट्टियों का पता नहीं चल सका. किसी ज़्यादा रोशन सीन में फिर से कोशिश करें';

  @override
  String get stretch => 'खींचना';

  @override
  String get refreshRateSwitching => 'ताज़ा दर स्विचिंग';

  @override
  String get disabled => 'अक्षम';

  @override
  String get manual => 'मैनुअल';

  @override
  String get autoDetect => 'ऑटो डिटेक्ट';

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
  String get trickplayDisplayStyleSingle => 'एक थंबनेल';

  @override
  String get trickplayDisplayStyleStrip => 'फ़िल्मस्ट्रिप';

  @override
  String get trickplayModeFull => 'फ़ुल स्क्रीन';

  @override
  String get trickplaySettingsPreviewHint =>
      'स्क्रबिंग का प्रीव्यू देखने के लिए स्लाइडर खींचें';

  @override
  String get trickplayPreviewScale => 'प्रीव्यू आकार';

  @override
  String get trickplayVerticalOffset => 'सीकबार से दूरी';

  @override
  String get trickplayFollowScrubPosition => 'स्क्रब पोज़ीशन के साथ प्रीव्यू';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'बीच में टिके रहने के बजाय, स्क्रब करने पर प्रीव्यू सीकबार के साथ खिसकता है';

  @override
  String get trickplayPauseWhileScrubbing => 'स्क्रब करते समय रोकें';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'आगे-पीछे करते समय प्लेबैक रुक जाता है और चलाएँ बटन दबाने पर फिर से शुरू होता है. प्लेबैक जारी रखने और सीधे नई जगह पर जाने के लिए इसे बंद करें';

  @override
  String get showDescriptionOnPause => 'विराम पर विवरण दिखाएँ';

  @override
  String get dimVideoShowOverview =>
      'वीडियो को मंद करें और रुके रहने पर अवलोकन टेक्स्ट दिखाएं';

  @override
  String get showChapterMarkers => 'अध्याय चिह्न';

  @override
  String get showChapterMarkersDescription =>
      'सीक बार पर हर अध्याय की शुरुआत को चिह्नित करें';

  @override
  String get osdLockButton => 'ओएसडी लॉक बटन';

  @override
  String get osdLockButtonDescription =>
      'एक लॉक बटन दिखाएं जो लंबे समय तक दबाए जाने तक टच इनपुट को ब्लॉक कर देता है';

  @override
  String get playerSwipeGestures => 'आवाज़ और ब्राइटनेस स्वाइप';

  @override
  String get playerSwipeGesturesDescription =>
      'बाईं ओर ब्राइटनेस और दाईं ओर आवाज़ बदलने के लिए प्लेयर पर ऊपर या नीचे स्वाइप करें';

  @override
  String get playerSwipeSeek => 'स्वाइप करके आगे-पीछे करें';

  @override
  String get playerSwipeSeekDescription =>
      'कंट्रोल छिपे होने पर पीछे या आगे जाने के लिए प्लेयर पर बाईं या दाईं ओर स्वाइप करें';

  @override
  String get invertGestureIndicators => 'जेस्चर इंडिकेटर उलटें';

  @override
  String get invertGestureIndicatorsDescription =>
      'ब्राइटनेस और आवाज़ के इंडिकेटर स्वाइप वाली तरफ़ या विपरीत तरफ़ दिखाएँ';

  @override
  String get gestureIndicatorSame => 'उसी तरफ़';

  @override
  String get gestureIndicatorInverted => 'विपरीत तरफ़';

  @override
  String get osdButtons => 'प्लेयर बटन';

  @override
  String get osdButtonsDescription => 'चुनें कि प्लेयर में कौन-से बटन दिखें';

  @override
  String get osdButtonsSectionDescription =>
      'प्लेबैक कंट्रोल हमेशा दिखते हैं. नीचे की बाकी सभी चीज़ें आपकी पसंद पर हैं और हर तरह के डिवाइस की अपनी अलग सूची होती है।';

  @override
  String get detailButtons => 'एक्शन बटन';

  @override
  String get detailButtonsDescription =>
      'चुनें कि विवरण स्क्रीन पर कौन-से बटन दिखें';

  @override
  String get detailButtonsSectionDescription =>
      'चलाएँ बटन हमेशा सबसे पहले रहता है और लॉक किए गए बटन हमेशा दिखते हैं. बाकी सब आपकी पसंद पर है और हर तरह के डिवाइस की अपनी अलग सूची होती है।';

  @override
  String get actionButtonsOnScreen => 'स्क्रीन पर एक्शन बटन';

  @override
  String get actionButtonsOnScreenDescription =>
      'यह कस्टमाइज़ करें कि \'अधिक कार्रवाइयाँ\' मेनू में समेटे जाने से पहले कितने एक्शन बटन दिखाई दें।';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage अधिकतम 5 बटन दिखाता है, Quick Look 6, और स्क्रीन के आधार पर Frost 5 या 6. बाकी बटन \'अधिक\' में होते हैं।';

  @override
  String get actionButtonsOnScreenAuto => 'ऑटो (थीम डिफ़ॉल्ट)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (केवल चलाएँ)';

  @override
  String get actionButtonsOnScreenAll => 'सभी (हॉरिज़ॉन्टल स्क्रॉल)';

  @override
  String get detailMetadata => 'मेटाडेटा पंक्ति';

  @override
  String get detailMetadataDescription =>
      'चुनें कि विवरण स्क्रीन पर कौन-सा मेटाडेटा दिखे और उसका क्रम बदलें';

  @override
  String get detailMetadataSectionDescription =>
      'मेटाडेटा आइटम चालू या बंद करें और विवरण स्क्रीन पर उनके दिखने का क्रम तय करें. हर तरह के डिवाइस की अपनी अलग सूची होती है।';

  @override
  String get detailMetadataYear => 'रिलीज़ वर्ष';

  @override
  String get detailMetadataParentalRating => 'पैरेंटल रेटिंग';

  @override
  String get detailMetadataRuntimeAndSeasons => 'अवधि और सीज़न';

  @override
  String get detailMetadataStatus => 'शृंखला स्थिति';

  @override
  String get detailMetadataStatusSubtitle =>
      'दिखाता है कि सीरीज़ जारी है, समाप्त हो चुकी है या फिर से लौट रही है';

  @override
  String get detailMetadataGenres => 'शैलियां';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr उपलब्धता';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr से अनुरोध और मीडिया की उपलब्धता की स्थिति दिखाता है';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'आगामी एपिसोड';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'आगामी रिलीज़ तारीख़ें दिखाने के लिए Sonarr और TMDB का उपयोग करता है';

  @override
  String get detailSections => 'सेक्शन';

  @override
  String get detailSectionsDescription =>
      'चुनें कि विवरण स्क्रीन के कौन-से हिस्से दिखाए जाएँ';

  @override
  String get detailSectionsScreenDescription =>
      'यहाँ केवल वे सेक्शन दिए गए हैं जिन्हें मौजूदा विवरण स्क्रीन स्टाइल दिखा सकता है. किसी एक को छिपाने पर वह हर उस स्टाइल में छिप जाएगा जिसमें वह मौजूद है।';

  @override
  String get detailSectionGroupHeader => 'हेडर';

  @override
  String get detailSectionGroupSections => 'सेक्शन';

  @override
  String get detailSectionGroupPerson => 'व्यक्ति पेज';

  @override
  String get detailSectionGroupCollection => 'कलेक्शन पेज';

  @override
  String get detailSectionGroupOther => 'अन्य';

  @override
  String get detailSectionLogo => 'प्रतीक चिन्ह';

  @override
  String get detailSectionLogoSubtitle =>
      'बंद होने पर शीर्षक को टेक्स्ट के रूप में दिखाता है';

  @override
  String get detailSectionTagline => 'TAGLINE';

  @override
  String get detailSectionPoster => 'पोस्टर';

  @override
  String get detailSectionVersionBadge => 'वर्ज़न बैज';

  @override
  String get detailSectionUpNext => 'अगला ऊपर';

  @override
  String get detailSectionLyrics => 'बोल';

  @override
  String get detailSectionCast => 'कास्ट करें';

  @override
  String get detailSectionCastSubtitle => 'कलेक्शन पेज पर भी';

  @override
  String get detailSectionCrew => 'निर्देशक और लेखक';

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
      'मिलते-जुलते एल्बम और कलाकार भी';

  @override
  String get detailSectionMoreEpisodes => 'और एपिसोड';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'एपिसोड पेज पर';

  @override
  String get detailSectionMediaInfo => 'मीडिया जानकारी';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'फ़ाइल, स्ट्रीम और डायरेक्ट प्ले जाँच';

  @override
  String get detailSectionSeerrGenresTags => 'शैलियाँ और टैग';

  @override
  String get detailSectionSeerrStats => 'आँकड़े';

  @override
  String get detailSectionSeerrStreaming => 'स्ट्रीमिंग सेवाएँ';

  @override
  String get seerrStreamingOn => 'यहाँ स्ट्रीमिंग';

  @override
  String get detailSectionSeerrRecommendations => 'सिफारिशों';

  @override
  String get detailSectionSeerrSimilar => 'मिलते-जुलते शीर्षक';

  @override
  String get detailSectionSeerrCollection => 'कलेक्शन बैनर';

  @override
  String get detailSectionSeerrPersonAppearances => 'भूमिकाएँ';

  @override
  String get detailSectionSeerrPersonCrew => 'क्रू क्रेडिट्स';

  @override
  String get detailSectionPersonPagesSubtitle => 'व्यक्ति पेज पर';

  @override
  String get detailSectionBiography => 'जीवनी';

  @override
  String get detailSectionBirthplace => 'जन्मस्थान';

  @override
  String get detailSectionPersonLinks => 'लिंक';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB और सोशल मीडिया';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'उन पेजों पर दिखता है जिन्हें Minimalist, Spotlight को सौंपता है';

  @override
  String get detailSectionGuestAppearances => 'अतिथि भूमिकाएँ';

  @override
  String get detailSectionMusicVideos => 'म्यूज़िक वीडियो';

  @override
  String get detailSectionPlaylistOrder => 'प्लेलिस्ट क्रम';

  @override
  String get detailSectionBookGenres => 'किताब की शैलियाँ';

  @override
  String get detailSectionPhotoExif => 'फ़ोटो विवरण';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'अगला: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'आज';

  @override
  String get upcomingEpisodeTomorrow => 'कल';

  @override
  String get radarrCalendarRow => 'आने वाली फ़िल्में (Radarr)';

  @override
  String get sonarrCalendarRow => 'आने वाले टीवी शो (Sonarr)';

  @override
  String get mergedCalendarRow => 'आगामी रिलीज़';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr और Sonarr कैलेंडर';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr कैलेंडर';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr कैलेंडर';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन में',
      one: 'कल',
      zero: 'आज',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'सिनेमा';

  @override
  String get calendarReleaseDigital => 'डिजिटल';

  @override
  String get calendarReleasePhysical => 'फ़िज़िकल';

  @override
  String get upcomingCalendars => 'आगामी कैलेंडर';

  @override
  String get upcomingCalendarsDescription =>
      'चुनें कि Radarr और Sonarr पंक्तियों में क्या दिखे।';

  @override
  String get radarrCalendarShowCinema => 'आने वाली सिनेमा रिलीज़ दिखाएँ';

  @override
  String get radarrCalendarShowDigital => 'आने वाली डिजिटल रिलीज़ दिखाएँ';

  @override
  String get radarrCalendarShowPhysical => 'आने वाली फ़िज़िकल रिलीज़ दिखाएँ';

  @override
  String get calendarShowReleaseDate => 'होम स्क्रीन पर रिलीज़ तारीख़ दिखाएँ';

  @override
  String get radarrCalendarHideDownloaded =>
      'सर्वर पर पहले से मौजूद फ़िल्में छिपाएँ';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'एपिसोड की जानकारी दिखाएँ';

  @override
  String get sonarrCalendarHideDownloaded =>
      'सर्वर पर पहले से मौजूद एपिसोड छिपाएँ';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr और Radarr कैलेंडर एक साथ दिखाएँ';

  @override
  String get moveUp => 'बढ़ाना';

  @override
  String get moveDown => 'नीचे की ओर';

  @override
  String get buttonOrderHint =>
      'क्रम बदलने के लिए एरो का उपयोग करें. रिमोट पर, बाएँ और दाएँ दबाकर हाइलाइट किए गए बटन को खिसकाएँ. किसी बटन को बंद करने पर वह बाकी के नीचे चला जाता है।';

  @override
  String get buttonShownInSyncPlayGroup =>
      'केवल वॉच पार्टी में शामिल होने पर दिखता है';

  @override
  String get orientationLock => 'ओरिएंटेशन लॉक';

  @override
  String get fullscreen => 'फ़ुलस्क्रीन';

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
      'भाषा मैच करने से पहले, फ़ाइल में डिफ़ॉल्ट के रूप में चिह्नित ट्रैक चुनें।';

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
  String get transcodeAudioCodecs => 'ट्रांसकोड ऑडियो कोडेक';

  @override
  String get transcodeAudioCodecsDescription =>
      'सर्वर इन फ़ॉर्मेट के ऑडियो को ज्यों का त्यों भेजने के बजाय बदल देता है।';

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
      'कंप्रेस्ड सराउंड साउंड आपके टीवी या रिसीवर तक कैसे पहुँचता है।';

  @override
  String get settingsAudioDelayDecoded => 'ऑडियो डिले (डिकोडेड)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'जब यह डिवाइस ऑडियो डिकोड करता है, तब यह हर वीडियो पर लागू होता है. नेगेटिव मान से आवाज़ पहले सुनाई देती है।';

  @override
  String get settingsAudioDelayPassthrough => 'ऑडियो डिले (पासथ्रू)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'जब ऑडियो आपके टीवी या रिसीवर पर पासथ्रू किया जाता है, तब यह हर वीडियो पर लागू होता है. नेगेटिव मान से आवाज़ पहले सुनाई देती है।';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'अक्षम (हमेशा इस डिवाइस पर डिकोड करें)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'ऑटो (डिवाइस सपोर्ट के अनुसार)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'मैनुअल (नीचे फ़ॉर्मेट चुनें)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'आपका Apple डिवाइस अपने आप तय करता है कि कौन-सा ऑडियो बिना बदले आपके रिसीवर तक पहुँचेगा. DTS और TrueHD हमेशा पहले डिवाइस पर ही डिकोड किए जाते हैं।';

  @override
  String get settingsAudioPassthroughOutput => 'पासथ्रू आउटपुट';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI लिंक के लिए बिटस्ट्रीम कौन पैक करेगा. अगर इस डिवाइस पर पासथ्रू में आवाज़ न आए या अटकने लगे, तो ऐप पैकर आज़माएँ।';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'ऑटोमैटिक, सिस्टम पैकर (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec => 'ऐप पैकर (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'ऐप (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'केवल TrueHD के लिए ऐप पैकर';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel => 'ऐप (केवल TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'ज़्यादातर टीवी और रिसीवर के साथ काम करता है. यहाँ से शुरू करें।';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'अगर ऑटोमैटिक के साथ पासथ्रू में आवाज़ न आए या गड़बड़ी हो, तो इसे आज़माएँ।';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'अगर ऑटोमैटिक पर TrueHD बिना Atmos के चलता है, लेकिन ऐप पैकर से अन्य फ़ॉर्मेट शुरू नहीं होते, तो इसे आज़माएँ।';

  @override
  String get settingsAudioPassthroughFallback => 'साइलेंट पासथ्रू डिकोड करें';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'अगर आउटपुट कोई पासथ्रू ट्रैक नहीं चला पाता और आवाज़ नहीं आती, तो उसे इसी डिवाइस पर डिकोड करें।';

  @override
  String get settingsDownmixToStereoDescription =>
      'सभी डिकोड किए गए ऑडियो को दो चैनल में मिक्स करें।';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) सहित E-AC-3 बिटस्ट्रीम करें।';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X सहित DTS-HD बिटस्ट्रीम करें।';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos सहित TrueHD बिटस्ट्रीम करें।';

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
  String get subtitleDownloadLanguages => 'सबटाइटल डाउनलोड भाषाएँ';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'सबटाइटल डाउनलोड करते समय खोजी जाने वाली भाषाएँ, अधिकतम 5. \'ऑटो\' आपकी डिफ़ॉल्ट सबटाइटल भाषा या वीडियो के आधार पर एक भाषा खोजता है।';

  @override
  String get preferredSecondarySubtitleLanguage => 'पसंदीदा दूसरी सबटाइटल भाषा';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'एक ही समय में दूसरा सबटाइटल ट्रैक दिखाएँ. इसके बाद सबटाइटल मेनू पहले प्राइमरी या सेकेंडरी ट्रैक चुनने के लिए कहेगा';

  @override
  String get defaultToNoSubtitles => 'कोई उपशीर्षक नहीं के लिए डिफ़ॉल्ट';

  @override
  String get turnOffSubtitlesByDefault =>
      'उपशीर्षक को डिफ़ॉल्ट रूप से बंद करें';

  @override
  String get subtitleSize => 'उपशीर्षक आकार';

  @override
  String get primarySubtitleSlot => 'प्राथमिक ट्रैक';

  @override
  String get secondarySubtitleSlot => 'द्वितीयक ट्रैक';

  @override
  String get secondarySubtitleTrack => 'सेकेंडरी सबटाइटल';

  @override
  String get secondaryDelayAdjustment => 'द्वितीयक डिले समायोजन';

  @override
  String decreaseValue(String setting) {
    return '$setting कम करें';
  }

  @override
  String increaseValue(String setting) {
    return '$setting बढ़ाएँ';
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
  String get semiTransparentWhite => 'अर्ध-पारदर्शी सफ़ेद';

  @override
  String get lightGray => 'हल्का ग्रे';

  @override
  String get darkGray => 'गहरा ग्रे';

  @override
  String get blue => 'नीला';

  @override
  String get magenta => 'मैजेंटा';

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
    return '$profile को रीसेट करें?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'इससे सर्वर से $profile प्रोफ़ाइल डिलीट हो जाएगी और इस डिवाइस की सभी सिंक की गई सेटिंग्स डिफ़ॉल्ट पर वापस आ जाएँगी।';
  }

  @override
  String get resetGlobalProfileDescription =>
      'इससे सर्वर से सभी सहेजी गई प्रोफ़ाइल डिलीट हो जाएँगी और इस डिवाइस की सभी सिंक की गई सेटिंग्स डिफ़ॉल्ट पर वापस आ जाएँगी।';

  @override
  String profileReset(String profile) {
    return '$profile प्रोफ़ाइल को डिफ़ॉल्ट पर रीसेट कर दिया गया।';
  }

  @override
  String get resetRatingsTitle => 'रेटिंग रीसेट करें?';

  @override
  String get resetRatingsDescription =>
      'इससे सभी रेटिंग सेटिंग्स डिफ़ॉल्ट पर वापस आ जाएँगी, जिनमें दिखने वाले स्रोत और उनका क्रम भी शामिल है।';

  @override
  String get ratingsReset => 'रेटिंग को डिफ़ॉल्ट पर रीसेट कर दिया गया।';

  @override
  String failedToResetProfile(String profile) {
    return '$profile प्रोफ़ाइल रीसेट नहीं हो सकी।';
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
  String get tvOfflineDownloads => 'ऑफ़लाइन डाउनलोड चालू करें';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'आइटम पेजों पर डाउनलोड विकल्प दिखाएँ';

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
  String get sdCard => 'SD कार्ड';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android, Moonfin को केवल उसके अपने फ़ोल्डरों में डेटा सहेजने की अनुमति देता है, और इस डिवाइस में कोई रिमूवेबल स्टोरेज नहीं है. डाउनलोड ऐसी जगह रखने के लिए जहाँ अन्य ऐप्स पहुँच सकें, ऊपर \'डाउनलोड फ़ोल्डर में सहेजें\' चालू करें।';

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
      'ट्रांसकोडिंग: बचा हुआ समय अनुपलब्ध';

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
  String get showLiveTvButton => 'लाइव टीवी बटन दिखाएँ';

  @override
  String get showDownloadsButton => 'डाउनलोड बटन दिखाएँ';

  @override
  String get showLibrariesInButton => 'टूलबार में लाइब्रेरी दिखाएं';

  @override
  String get showLibrariesIndividually => 'लाइब्रेरी अलग-अलग दिखाएँ';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'लाइब्रेरी मेनू में रखने के बजाय हर लाइब्रेरी को नेविगेशन बार में अलग बटन के रूप में दिखाएँ';

  @override
  String get navbarAlwaysExpanded => 'नेवबार लेबल हमेशा दिखाएँ';

  @override
  String get showSeerrButton => 'Seerr बटन दिखाएँ';

  @override
  String get navbarOpacity => 'नेवबार अपारदर्शिता';

  @override
  String get navbarColor => 'नेवबार रंग';

  @override
  String get mediaBarOverlayColor => 'ओवरले रंग';

  @override
  String get mediaBarOverlayOpacity => 'ओवरले अपारदर्शिता';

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
  String get mergeLibrariesByType => 'फ़िल्म और टीवी शो लाइब्रेरी मर्ज करें';

  @override
  String get mergeLibrariesByTypeDescription =>
      'मल्टी-सर्वर लाइब्रेरी चालू होने पर सभी सर्वरों के लिए एक \'फ़िल्में\' लाइब्रेरी और एक \'टीवी शो\' लाइब्रेरी दिखाएँ. कई सर्वरों पर मौजूद टाइटल केवल एक बार दिखेगा।';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सर्वर पर',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return '$servers पर बदला नहीं गया';
  }

  @override
  String get recentlyAddedAndReleased => 'हाल ही में जोड़े गए और रिलीज़ हुए';

  @override
  String get hideWatchedInRecentRows => 'देखे गए छिपाएँ';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'होम की \'हाल ही में जोड़े गए\' और \'हाल ही में रिलीज़ हुए\' पंक्तियों से देखा गया कंटेंट छिपाएँ।';

  @override
  String get mergeRecentRowsByType =>
      'प्रकार के अनुसार हाल की पंक्तियाँ मिलाएँ';

  @override
  String get mergeRecentRowsByTypeDescription =>
      '\'हाल ही में जोड़े गए\' और \'हाल ही में रिलीज़ हुए\' होम पंक्तियों के लिए एक ही प्रकार की अलग-अलग लाइब्रेरी को मिलाएँ।';

  @override
  String get libraryView => 'लाइब्रेरी व्यू';

  @override
  String get libraryStyle => 'वीडियो लाइब्रेरी स्टाइल';

  @override
  String get libraryStyleDescription =>
      'क्लासिक, आइकन बटन वाला मूल हेडर है. मॉडर्न में खोज के साथ लेबल वाले क्रम, समूह और फ़िल्टर बटन एक ही बार में होते हैं. डॉक्ड कंट्रोल और अक्षरों को साइड पैनल में ले जाता है।';

  @override
  String get libraryStyleDescriptionPhone =>
      'क्लासिक, आइकन बटन वाला मूल हेडर है. मॉडर्न में खोज के नीचे लेबल वाले क्रम, समूह और फ़िल्टर चिप्स जुड़ते हैं. डॉक्ड कंट्रोल को स्क्रीन के निचले बार में रखता है।';

  @override
  String get libraryStyleClassic => 'क्लासिक';

  @override
  String get libraryStyleModern => 'मॉडर्न';

  @override
  String get libraryStyleDocked => 'डॉक किया गया';

  @override
  String get bookLibraryStyle => 'बुक लाइब्रेरी स्टाइल';

  @override
  String get bookLibraryStyleDescription =>
      'क्लासिक में एक प्रमुख टाइटल के नीचे मूल शेल्फ़ होते हैं. रीडिंग रूम उन किताबों को बड़े कार्ड पर सबसे ऊपर दिखाता है जिन्हें आप पढ़ रहे हैं. बुकस्टोर पूरी लाइब्रेरी को एक ग्रिड में दिखाता है।';

  @override
  String get bookLibraryStyleClassic => 'क्लासिक';

  @override
  String get bookLibraryStyleReadingRoom => 'रीडिंग रूम';

  @override
  String get bookLibraryStyleBookstore => 'बुकस्टोर';

  @override
  String get musicLibraryStyle => 'म्यूज़िक लाइब्रेरी स्टाइल';

  @override
  String get musicLibraryStyleDescription =>
      'क्लासिक में \'फिर से शुरू करें\' कार्ड के नीचे मूल पंक्तियाँ होती हैं. क्विक एक्सेस आपके हालिया एल्बम और प्लेलिस्ट के ग्रिड से शुरू होता है. इमर्सिव सबसे ऊपर उस एल्बम को दिखाता है जिसे आप सुन रहे हैं।';

  @override
  String get musicLibraryStyleClassic => 'क्लासिक';

  @override
  String get musicLibraryStyleQuickAccess => 'क्विक एक्सेस';

  @override
  String get musicLibraryStyleImmersive => 'इमर्सिव';

  @override
  String get jumpBackIn => 'फिर से सुनें';

  @override
  String get yourPlaylists => 'आपकी प्लेलिस्ट';

  @override
  String get fromThisAlbum => 'इस एल्बम से';

  @override
  String get searchMusic => 'संगीत खोजें';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सीरीज़',
      one: '1 सीरीज़',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count प्रगति पर';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count टाइटल ब्राउज़ करें',
      one: '1 टाइटल ब्राउज़ करें',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'किताबें खोजें';

  @override
  String get libraryShowLabel => 'दिखाएँ';

  @override
  String get libraryAToZ => 'A से Z';

  @override
  String get libraryJumpToLetter => 'अक्षर पर जाएँ';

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
  String get libraryOrder => 'लाइब्रेरी क्रम';

  @override
  String get libraryOrderSubtitle => 'अपनी लाइब्रेरी का क्रम चुनें';

  @override
  String get libraryOrderDescription =>
      'आपकी लाइब्रेरी \'मेरा मीडिया\', हाल ही में जोड़ी गई पंक्तियों और नेविगेशन बार में इसी क्रम में दिखती हैं. यह क्रम आपके सर्वर अकाउंट में सहेजा जाता है, इसलिए जिन अन्य ऐप्स में आप साइन इन करते हैं, उनमें भी यही क्रम लागू होता है।';

  @override
  String get libraryOrderTvHint =>
      'हाइलाइट की गई लाइब्रेरी की जगह बदलने के लिए बाएँ या दाएँ दबाएँ।';

  @override
  String get libraryOrderSaveFailed => 'लाइब्रेरी का क्रम सहेजा नहीं जा सका';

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
  String get peekHomeRows => 'होम पंक्तियों की झलक';

  @override
  String get peekHomeRowsDescription =>
      'मीडिया बार के नीचे पहली पंक्ति का ऊपरी आधा हिस्सा दिखाएँ';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'बंद';

  @override
  String get mediaBarModeBookshelf => 'बुकशेल्फ़';

  @override
  String get mediaBarModeGallery => 'गैलरी';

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
  String get mediaBarSourceType => 'स्रोत';

  @override
  String get mediaBarSourceRandom => 'रैंडम';

  @override
  String get mediaBarSortOrder => 'क्रम';

  @override
  String get mediaBarSortOrderDescription =>
      'चुनी गई मीडिया बार स्लाइड किस क्रम में दिखेंगी';

  @override
  String get mediaBarSortDefault => 'स्रोत डिफ़ॉल्ट';

  @override
  String get mediaBarSortRandom => 'रैंडम';

  @override
  String get mediaBarSortDateAddedNewest => 'जोड़ने की तिथि (सबसे नया पहले)';

  @override
  String get mediaBarSortDateAddedOldest => 'जोड़ने की तिथि (सबसे पुराना पहले)';

  @override
  String get mediaBarSortReleaseDateNewest => 'रिलीज़ की तारीख (नई से पुरानी)';

  @override
  String get mediaBarSortReleaseDateOldest => 'रिलीज़ की तारीख (पुरानी से नई)';

  @override
  String get mediaBarNewReleaseBanner => 'नया रिलीज़ बैनर';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'एपिसोड रिलीज़ होने के कितने समय बाद तक उसे नया माना जाए।';

  @override
  String get mediaBarNewSeries => 'नई सीरीज़';

  @override
  String get mediaBarNewSeason => 'नया सीज़न';

  @override
  String get mediaBarNewEpisode => 'नया एपिसोड';

  @override
  String get mediaBarNewEpisodes => 'नए एपिसोड';

  @override
  String get mediaBarNewMovie => 'नई फ़िल्म';

  @override
  String get mediaBarNewReleasesSection => 'नई रिलीज़';

  @override
  String get mediaBarSourceNewReleasesAll => 'नई रिलीज़';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'नई सीरीज़, सीज़न, एपिसोड और फ़िल्मों को चिह्नित करें।';

  @override
  String get mediaBarNewReleaseKinds => 'लेबल';

  @override
  String get mediaBarNewEpisodeDays => 'नए एपिसोड की अवधि';

  @override
  String get mediaBarNewMovieDays => 'नई फ़िल्म की अवधि';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'रिलीज़ के बाद कोई फ़िल्म कितने समय तक नई मानी जाए. सिनेमाघरों की फ़िल्में अक्सर रिलीज़ के कुछ समय बाद सर्वर पर आती हैं, इसलिए इसकी अवधि एपिसोड से ज़्यादा रखें।';

  @override
  String get mediaBarNewMovieDetail => 'टैगलाइन दिखाएँ';

  @override
  String get mediaBarNewMovieDetailDescription =>
      '\'नई फ़िल्म\' के नीचे फ़िल्म की टैगलाइन दिखाएँ. टैगलाइन न होने पर केवल लेबल दिखेगा।';

  @override
  String get mediaBarFollowedFirst => 'फ़ॉलो की गई सीरीज़ पहले';

  @override
  String get mediaBarFollowedFirstDescription =>
      'जो सीरीज़ आपने शुरू की हैं या पसंदीदा में जोड़ी हैं, वे पहले दिखाई जाती हैं।';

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
  String get trailerVolume => 'ट्रेलर वॉल्यूम';

  @override
  String get trailerVolumeDescription =>
      'मीडिया बार के ट्रेलर कितनी आवाज़ में चलें';

  @override
  String get trailerCaptions => 'ट्रेलर कैप्शन';

  @override
  String get trailerCaptionsDescription => 'YouTube ट्रेलर पर कैप्शन दिखाएँ';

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
  String get previewVolume => 'प्रीव्यू वॉल्यूम';

  @override
  String get previewVolumeDescription =>
      'कार्ड पर मीडिया प्रीव्यू की आवाज़ कितनी तेज़ हो';

  @override
  String get latestMedia => 'नवीनतम मीडिया';

  @override
  String get recentlyReleased => 'हाल ही में जारी किया गया';

  @override
  String get recentlyReleasedSeriesType =>
      'हाल ही में रिलीज़ हुई सीरीज़ का क्रम';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      '\'हाल ही में रिलीज़ हुई सीरीज़\' होम पंक्तियों को सीरीज़, नवीनतम सीज़न या नवीनतम एपिसोड के प्रसारण की तारीख के अनुसार क्रमबद्ध करें';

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
  String get favoriteChannels => 'पसंदीदा चैनल';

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
  String get continueWatchingDefaultAction => 'डिफ़ॉल्ट क्रिया';

  @override
  String get continueWatchingDefaultActionDescription =>
      '\'देखना जारी रखें\' या \'अगला देखें\' के किसी आइटम को चुनने पर क्या होता है';

  @override
  String get goToDetailsScreen => 'विवरण पर जाएँ';

  @override
  String get playImmediately => 'तुरंत चलाएँ';

  @override
  String get nextUpMaxDays => 'अगला देखें में अधिकतम दिन';

  @override
  String get nextUpMaxDaysDescription =>
      'पिछली बार देखने के बाद कोई सीरीज़ \'अगला देखें\' में कितने समय तक रहे';

  @override
  String daysValue(int days) {
    return '$days दिन';
  }

  @override
  String get fullScreenRows => 'विस्तृत होम पंक्तियाँ';

  @override
  String get fullScreenRowsDescription =>
      'प्रति स्क्रीन होम पंक्तियाँ 1 तक सीमित करें';

  @override
  String get homeRowsPadding => 'पंक्ति पैडिंग';

  @override
  String get homeRowsPaddingDescription =>
      'होम पंक्तियों के बीच की जगह कस्टमाइज़ करें';

  @override
  String get homeRowsPaddingClassic => 'क्लासिक पंक्ति पैडिंग';

  @override
  String get homeRowsPaddingModern => 'मॉडर्न पंक्ति पैडिंग';

  @override
  String get homeRowsGenresAndStudios => 'शैलियाँ और स्टूडियो';

  @override
  String get homeRowsExternalLists => 'बाहरी सूचियाँ';

  @override
  String get homeRowsStreamingServices => 'स्ट्रीमिंग सेवाएँ';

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
  String get pinSynced => 'PIN सिंक हो गया';

  @override
  String get pinResetFailed =>
      'सर्वर पर मौजूद PIN हटाया नहीं जा सका. अगर यह अभी भी सेट है, तो सर्वर एडमिनिस्ट्रेटर से इसे हटाने के लिए कहें।';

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
  String get screensaverDuringAudio => 'संगीत और ऑडियोबुक के दौरान दिखाएँ';

  @override
  String get screensaverDuringAudioDescription =>
      'ऑडियो चलते समय स्क्रीनसेवर शुरू होने दें, ताकि कवर आर्ट घंटों स्क्रीन पर न टिका रहे।';

  @override
  String get sleepAfterIdle => 'टीवी स्लीप में जाने का समय';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'कोई बटन न दबाने पर इतने समय बाद Moonfin बंद हो जाएगा, ताकि आपके टीवी का अपना स्क्रीनसेवर और स्लीप टाइमर काम कर सके. जो कुछ भी रोका गया हो, वह पहले बंद कर दिया जाता है, ताकि उसका रेज़्यूमे पॉइंट बना रहे।';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'इतनी देर तक कोई बटन न दबाने पर स्क्रीन वापस आपके Apple TV के अपने स्क्रीनसेवर और स्लीप सेटिंग पर चली जाएगी. Moonfin खुला रहेगा, इसलिए आप ठीक वहीं से जारी रख सकते हैं जहाँ आपने छोड़ा था।';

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
  String get screensaverVisualComponents => 'विज़ुअल कंपोनेंट्स';

  @override
  String get screensaverLibraryContent => 'लाइब्रेरी सामग्री';

  @override
  String get screensaverBackdrop => 'पृष्ठभूमि';

  @override
  String get screensaverBackdropBlack => 'काला';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'शांत';

  @override
  String get screensaverBackdropNeonPulse => 'नियॉन पल्स';

  @override
  String get screensaverBackdropAurora => 'ऑरोरा';

  @override
  String get screensaverAdditionalComponent => 'अतिरिक्त घटक';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin लोगो';

  @override
  String get screensaverComponentRunner => 'रनर';

  @override
  String get screensaverComponentMovement => 'कंपोनेंट की गति';

  @override
  String get screensaverComponentPosition => 'कंपोनेंट की स्थिति';

  @override
  String get screensaverComponentSize => 'कंपोनेंट का आकार';

  @override
  String get screensaverSourceLibrariesDefault => 'सभी (डिफ़ॉल्ट)';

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
  String get mdblistWatchingNow => 'MDBList पर देखा जा रहा है';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count देख रहे हैं';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users अभी देख रहे हैं · $movies फ़िल्में · $shows शो';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users ने आज देखा · $movies फ़िल्में · $shows शो';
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
  String get moonbaseAddress => 'Moonbase पता';

  @override
  String get pluginConnected => 'कनेक्टेड';

  @override
  String pluginConnectedVersion(String version) {
    return 'कनेक्टेड, वर्ज़न $version';
  }

  @override
  String get pluginSyncOn => 'सिंक चालू';

  @override
  String get pluginSyncOff => 'सिंक बंद';

  @override
  String get syncProfileDescription =>
      'जब तक आप कोई और प्रोफ़ाइल न चुनें, यह डिवाइस चुनी हुई प्रोफ़ाइल के साथ सिंक रहेगा।';

  @override
  String get profileAppliesEverywhere => 'हर जगह लागू';

  @override
  String get profileOverridesGlobal => 'ग्लोबल को ओवरराइड करता है';

  @override
  String get profileThisDevice => 'यह डिवाइस';

  @override
  String get profileLoad => 'लोड करें';

  @override
  String get profileLoadSubtitle => 'सर्वर से इस डिवाइस पर';

  @override
  String get profileSaveSubtitle => 'इस डिवाइस से सर्वर पर';

  @override
  String resetNamedProfile(String profile) {
    return '$profile प्रोफ़ाइल रीसेट करें';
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
  String get genresAndTags => 'शैलियाँ और टैग';

  @override
  String get seerrDiscoveryRows => 'Seerr डिस्कवरी पंक्तियाँ';

  @override
  String get seerrDiscoverSliders => 'Seerr डिस्कवर स्लाइडर';

  @override
  String get yourWatchlist => 'आपकी वॉचलिस्ट';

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
  String get showMissingCollectionItems => 'कलेक्शन के अनुपलब्ध आइटम दिखाएँ';

  @override
  String get showMissingCollectionItemsDesc =>
      'कलेक्शन पेज पर अनुपलब्ध आइटम शामिल करें';

  @override
  String get showSeerrAvailabilityBadges => 'Seerr उपलब्धता बैज दिखाएँ';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'पूरे ऐप में पोस्टर और सीज़न पर Seerr स्थिति दिखाएँ';

  @override
  String get seerrBadgeStyle => 'बैज स्टाइल';

  @override
  String get seerrBadgeStyleDescription =>
      'बैज में Seerr का डॉट एक कोने में दिखता है. बैनर में स्थिति पोस्टर के ऊपर पूरी चौड़ाई में दिखती है।';

  @override
  String get seerrBadgeStyleBadge => 'बैज';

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
  String get seerrNotifyNewMediaTitle => 'नया मीडिया जोड़ा गया';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'सर्वर लाइब्रेरी में जो कुछ भी नया जोड़ा जाए';

  @override
  String get seerrTestNotification => 'टेस्ट नोटिफ़िकेशन भेजें';

  @override
  String get seerrTestNotificationDesc =>
      'ऐप के अंदर और बैकग्राउंड पुश डिलीवरी जाँचें';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString डिवाइस',
      one: '1 डिवाइस',
    );
    return '$_temp0 पर भेजा गया।';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'इन-ऐप नोटिफ़िकेशन भेजा गया. सर्वर पुश चालू नहीं है।';

  @override
  String get seerrTestNotificationFailed =>
      'टेस्ट नोटिफ़िकेशन नहीं भेजा जा सका';

  @override
  String get seerrPushServerStatus => 'सर्वर पुश';

  @override
  String get seerrPushDeviceStatus => 'डिवाइस पुश';

  @override
  String get seerrPushDeviceRegistered => 'रजिस्टर्ड';

  @override
  String get seerrPushDeviceNotRegistered => 'रजिस्टर्ड नहीं';

  @override
  String get notificationsTitle => 'सूचनाएँ';

  @override
  String get notificationsSettingsSubtitle =>
      'आपके सर्वर के अलर्ट, शांत समय और इतिहास';

  @override
  String get notificationsSeerrLink =>
      'चुनें कि आपको कौन-से अनुरोध, समस्या और लाइब्रेरी अलर्ट मिलें';

  @override
  String get notificationsLibrarySection => 'लाइब्रेरी';

  @override
  String get notificationsNewEpisodes => 'नए एपिसोड';

  @override
  String get notificationsNewEpisodesDescription =>
      'फ़िल्मों के लिए नोटिफ़िकेशन हमेशा आते हैं. आप जो शो देखते हैं, वे आपके पसंदीदा या शुरू किए हुए शो हैं।';

  @override
  String get notificationsNewEpisodesAll => 'सभी शो';

  @override
  String get notificationsNewEpisodesWatching => 'केवल वे शो जो आप देखते हैं';

  @override
  String get notificationsRecordings => 'रिकॉर्डिंग';

  @override
  String get notificationsRecordingsSubtitle =>
      'जब आपकी शेड्यूल की गई रिकॉर्डिंग पूरी हो जाए या विफल हो जाए';

  @override
  String get notificationsOtherSection => 'अन्य';

  @override
  String get quietHours => 'शांत समय';

  @override
  String get quietHoursSubtitle =>
      'फ़ोन की सूचनाएँ रोकें और शांत समय समाप्त होने पर एक सारांश भेजें';

  @override
  String get quietHoursStart => 'शुरू';

  @override
  String get quietHoursEnd => 'समाप्त';

  @override
  String get notificationHistory => 'नोटिफ़िकेशन इतिहास';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString अपठित',
      one: '1 अपठित',
      zero: 'कुछ भी अपठित नहीं',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'अभी कोई नोटिफ़िकेशन नहीं है';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString डिवाइस',
      one: '1 डिवाइस',
    );
    return '$_temp0 पर भेजा गया।';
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
      other: '$countString डिवाइस अब पंजीकृत नहीं हैं और उन्हें हटा दिया गया.',
      one: '1 डिवाइस अब पंजीकृत नहीं है और उसे हटा दिया गया.',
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
      other: '$countString डिवाइस तक पहुँचा नहीं जा सका.',
      one: '1 डिवाइस तक पहुँचा नहीं जा सका.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'इन-ऐप नोटिफ़िकेशन भेजा गया. पुश के लिए कोई डिवाइस रजिस्टर्ड नहीं है।';

  @override
  String get notificationChannelGeneral => 'सामान्य';

  @override
  String get notificationChannelRequests => 'नए अनुरोध';

  @override
  String get notificationChannelRequestUpdates => 'अनुरोध अपडेट';

  @override
  String get notificationChannelIssues => 'समस्याएँ';

  @override
  String get notificationChannelNewMedia => 'नया मीडिया';

  @override
  String get notificationChannelReminders => 'रिमाइंडर';

  @override
  String get notificationChannelMessages => 'सर्वर संदेश';

  @override
  String get notificationChannelWatchParty => 'वॉच पार्टी';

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
    return 'डाउनलोड हो रहा है · $done / $total';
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
  String get seerrWaitingForImport => 'डाउनलोड पूरा, इंपोर्ट की प्रतीक्षा में';

  @override
  String get seerrDownloadStalled => 'अटका हुआ';

  @override
  String get seerrDownloadFailed => 'डाउनलोड विफल';

  @override
  String get seerrImportBlocked => 'इंपोर्ट ब्लॉक किया गया';

  @override
  String get seerrNotFoundYet => 'अभी तक नहीं मिला';

  @override
  String get seerrSearchingIndexers => 'इंडेक्सर खोजे जा रहे हैं';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'अभी तक नहीं मिला · $when खोजा गया';
  }

  @override
  String get seerrNotAvailableYet => 'अभी उपलब्ध नहीं';

  @override
  String seerrAvailableOn(String date) {
    return '$date को उपलब्ध';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'अगला एपिसोड $date को';
  }

  @override
  String get seerrGetDifferentRelease => 'दूसरी रिलीज़ लें';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service, डाउनलोड क्लाइंट से $release को हटा देगा, उसे ब्लॉक करेगा ताकि वह दोबारा डाउनलोड न हो, और दूसरी रिलीज़ खोजेगा।';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'हटा दिया गया. $service दूसरी रिलीज़ खोज रहा है।';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'डाउनलोड हटाया नहीं जा सका';

  @override
  String itemsCount(int count) {
    return '$count आइटम';
  }

  @override
  String get seerrSettings => 'Seerr सेटिंग्स';

  @override
  String get requestMore => 'अधिक अनुरोध करें';

  @override
  String get requestMore4k => '4K में और अनुरोध करें';

  @override
  String get request => 'अनुरोध';

  @override
  String get request4k => '4K अनुरोध करें';

  @override
  String get requested4k => '4K का अनुरोध किया गया';

  @override
  String get cancelRequest => 'अनुरोध को रद्द करें';

  @override
  String get cancelRequest4k => '4K अनुरोध रद्द करें';

  @override
  String get playInMoonfin => 'Moonfin में खेलें';

  @override
  String get requestedByLabel => 'अनुरोधकर्ता';

  @override
  String requestedByName(String name) {
    return '$name द्वारा अनुरोधित';
  }

  @override
  String get manageRequests => 'अनुरोध प्रबंधित करें';

  @override
  String get watchlist => 'वॉचलिस्ट';

  @override
  String get onWatchlist => 'वॉचलिस्ट में';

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
  String get removeRequest => 'अनुरोध हटाएँ';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\" के लिए आपका विफल अनुरोध हटा दिया जाएगा. आप बाद में फिर से अनुरोध कर सकते हैं।';
  }

  @override
  String get removeFailedRequestRefused =>
      'अनुरोध हटाया नहीं जा सका. इसे फिर से आज़माया गया या इसका कुछ हिस्सा आ गया है।';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name द्वारा किया गया \"$title\" का विफल अनुरोध हटा दिया जाएगा. वे बाद में फिर से अनुरोध कर सकते हैं।';
  }

  @override
  String get removeFailedRequestError =>
      'अनुरोध हटाया नहीं जा सका. फिर से कोशिश करें।';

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
    return '4K $type का अनुरोध करें';
  }

  @override
  String get submitRequest => 'अनुरोध सबमिट करें';

  @override
  String get allSeasons => 'सभी मौसम';

  @override
  String get seerrSeriesContinuing =>
      'सीरीज़ जारी है · आगामी सीज़न का अनुरोध किया जा सकता है';

  @override
  String get seerrSeriesMatchDescription =>
      'हम इस सीरीज़ का अपने आप मिलान नहीं कर सके. नीचे सही सीरीज़ चुनें।';

  @override
  String get seerrSeriesNoMatch =>
      'हमें इस सीरीज़ का कोई मैच नहीं मिला, इसलिए इसका अनुरोध नहीं किया जा सकता।';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr को इस सीरीज़ का कोई मैच नहीं मिला, या उससे संपर्क नहीं हो सका. फिर से कोशिश करें, या Seerr पर इस सीरीज़ को जाँचें।';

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
  String get issueTypeMetadata => 'विवरण या आर्टवर्क';

  @override
  String get issueTypeVersion => 'गलत वर्ज़न या एडिशन';

  @override
  String get issueDetailsOptional => 'विवरण (वैकल्पिक)';

  @override
  String get issueDetailsRequiredHint =>
      'अन्य के तहत रिपोर्ट करने के लिए समस्या के बारे में लिखें।';

  @override
  String issueDetailsTooLong(int max) {
    return '$max या उससे कम अक्षरों का उपयोग करें।';
  }

  @override
  String get issueReportPrivate =>
      'आपकी रिपोर्ट केवल आप और एडमिन देख सकते हैं।';

  @override
  String get issueReportSharedWithTracker =>
      'Silo में आपकी रिपोर्ट केवल आप और एडमिन देख सकते हैं. इसे आपके नाम के साथ उस समस्या ट्रैकर पर भी भेजा जाता है जिसका एडमिन उपयोग करते हैं।';

  @override
  String get issueReported => 'समस्या की रिपोर्ट कर दी गई';

  @override
  String get issueStatusDismissed => 'खारिज';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिपोर्टें',
      one: '1 रिपोर्ट',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name और $count अन्य ने रिपोर्ट किया';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'टिप्पणियाँ उस समस्या ट्रैकर पर भी जाती हैं जिसका आपके सर्वर के एडमिन उपयोग करते हैं।';

  @override
  String get withdrawIssueAction => 'समस्या वापस लें';

  @override
  String get withdrawIssueConfirm =>
      'यह समस्या वापस लें? आपकी रिपोर्ट और टिप्पणियाँ डिलीट हो जाएँगी।';

  @override
  String get deleteSiloIssueConfirm =>
      'यह समस्या डिलीट करें? इसकी रिपोर्ट और टाइमलाइन डिलीट हो जाएँगी. इश्यू ट्रैकर में मौजूद कोई भी कॉपी बनी रहेगी।';

  @override
  String get issueReportDisabled => 'इस सर्वर पर समस्या रिपोर्टिंग बंद है।';

  @override
  String get issueReportUnavailable => 'यह टाइटल अब आपके लिए उपलब्ध नहीं है।';

  @override
  String get issueReportQuota =>
      'आपकी बहुत सी समस्याएँ अभी खुली हैं. कुछ समस्याओं के हल होने के बाद आप और रिपोर्ट कर सकते हैं।';

  @override
  String get issueReportLater =>
      'आप अभी और समस्याओं की रिपोर्ट नहीं कर सकते. बाद में दोबारा कोशिश करें।';

  @override
  String get issueReportFailed =>
      'इस समस्या की रिपोर्ट नहीं हो सकी. दोबारा कोशिश करें।';

  @override
  String get issueActionFailed =>
      'यह समस्या अपडेट नहीं हो सकी. दोबारा कोशिश करें।';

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
      'लाइव टीवी के लिए Emby Premiere ज़रूरी है. इसके बिना सर्वर चैनल इंपोर्ट नहीं करता और न ही कुछ रिकॉर्ड करता है।';

  @override
  String get adminPremiereNoteBackups =>
      'ट्रायल समाप्त होने के बाद Backup & Restore के लिए Emby Premiere ज़रूरी है।';

  @override
  String get adminGeneralRunAtStartup => 'स्टार्टअप पर सर्वर चलाएँ';

  @override
  String get adminGeneralLaunchWebApp =>
      'सर्वर शुरू होने पर ब्राउज़र में वेब ऐप खोलें';

  @override
  String get adminGeneralBannerText => 'होम स्क्रीन बैनर टेक्स्ट';

  @override
  String get adminGeneralBannerTextHelp =>
      'हर उपयोगकर्ता को उनकी होम स्क्रीन पर दिखाया जाता है';

  @override
  String get adminGeneralSectionMaintenance => 'मेंटेनेंस मोड';

  @override
  String get adminGeneralMaintenanceMode => 'सर्वर को मेंटेनेंस मोड में डालें';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'उपयोगकर्ताओं को केवल मेंटेनेंस संदेश दिखता है।';

  @override
  String get adminGeneralMaintenanceMessage => 'मेंटेनेंस संदेश';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'हर उपयोगकर्ता की भाषा में सामान्य संदेश दिखाने के लिए इसे खाली छोड़ दें।';

  @override
  String get adminGeneralSectionUpdates => 'ऑटोमैटिक अपडेट';

  @override
  String get adminGeneralAutoUpdate => 'सर्वर को अपने आप अपडेट करें';

  @override
  String get adminGeneralAutoRestart =>
      'अपडेट लागू करने के लिए अपने आप रीस्टार्ट करें';

  @override
  String get adminGeneralAutoRestartHelp =>
      'सर्वर केवल तभी रीस्टार्ट होता है जब कोई उपयोगकर्ता सक्रिय न हो।';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'सिस्टम इवेंट के बाद ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 दिन के मुफ़्त ट्रायल के बाद Emby Premiere ज़रूरी है';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby अपने Backup & Restore प्लगइन के ज़रिए बैकअप लेता है।';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore प्लगइन इंस्टॉल नहीं है. इस सर्वर का बैकअप लेने के लिए इसे प्लगइन कैटलॉग से इंस्टॉल करें।';

  @override
  String get adminEmbyBackupNow => 'अभी बैकअप लें';

  @override
  String get adminEmbyFullBackup => 'पूरा बैकअप';

  @override
  String get adminEmbyLightBackups => 'डेटाबेस बैकअप';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name को रीस्टोर करें? इससे इस सर्वर की लाइब्रेरी, सेटिंग्स, उपयोगकर्ता और पासवर्ड बदल जाएँगे, और प्रक्रिया पूरी होने पर सर्वर बंद हो जाएगा. हो सकता है आपको इसे फिर से ख़ुद शुरू करना पड़े।';
  }

  @override
  String get adminEmbyRestoreServerId => 'सर्वर ID रीस्टोर करें';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'एक ही बैकअप को एक से ज़्यादा सर्वरों पर रीस्टोर करते समय इसे बंद रखें।';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'रीस्टोर पूरा हो गया है और सर्वर बंद हो रहा है. अगर यह अपने आप रीस्टार्ट न हो, तो इसे फिर से शुरू करें।';

  @override
  String get adminHiddenRemotely =>
      'रिमोट से कनेक्ट होने पर लॉगिन स्क्रीन से छिपाएँ';

  @override
  String get adminHiddenFromUnusedDevices =>
      'उन डिवाइसों की लॉगिन स्क्रीन से छिपाएँ जिन पर उन्होंने कभी साइन इन नहीं किया है';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'तय करता है कि यह उपयोगकर्ता एक साथ कितने वीडियो चला सकता है।';

  @override
  String get adminUnlimited => 'असीमित';

  @override
  String get adminAutoRemoteQuality => 'ऑटो रिमोट क्वालिटी (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'प्लेयर के ऑटो क्वालिटी पर सेट होने पर रिमोट से उपयोग की जाती है. अपने आप पता लगाने के लिए इसे खाली छोड़ दें।';

  @override
  String get adminAllowCameraUpload => 'कैमरा अपलोड की अनुमति दें';

  @override
  String get adminAllowSubtitleDownloading =>
      'सबटाइटल डाउनलोड करने की अनुमति दें';

  @override
  String get adminAllowMediaConversion => 'मीडिया कन्वर्ज़न की अनुमति दें';

  @override
  String get adminAllowSyncTranscoding =>
      'ट्रांसकोडिंग की ज़रूरत वाले डाउनलोड की अनुमति दें';

  @override
  String get adminAllowSharingPersonalItems =>
      'अन्य उपयोगकर्ताओं के साथ प्लेलिस्ट शेयर करने की अनुमति दें';

  @override
  String get adminAllowPreferenceAccess =>
      'अपना पासवर्ड और प्रोफ़ाइल इमेज बदलने की अनुमति दें';

  @override
  String get adminTagMode => 'टैग मोड';

  @override
  String get adminEmbyConnect => 'Emby कनेक्ट करें';

  @override
  String get adminEmbyConnectUser => 'Emby Connect यूज़रनेम या ईमेल';

  @override
  String get adminEmbyConnectHelp =>
      'इससे यह उपयोगकर्ता सर्वर पता जाने बिना किसी भी Emby ऐप से साइन इन कर सकता है।';

  @override
  String get adminEmbyConnectLink => 'लिंक करें';

  @override
  String get adminEmbyConnectUnlink => 'अनलिंक करें';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect से लिंक किया गया';

  @override
  String get adminEmbyConnectPending =>
      'निमंत्रण भेज दिया गया है. उनके स्वीकार करते ही लिंक बन जाएगा।';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect लिंक हटा दिया गया';

  @override
  String get adminEmbyConnectNotFound =>
      'इस यूज़रनेम या ईमेल वाला कोई Emby Connect खाता नहीं है।';

  @override
  String get adminLibImportPlaylists => 'प्लेलिस्ट फ़ाइलें इंपोर्ट करें';

  @override
  String get adminLibExcludeFromSearch => 'ग्लोबल खोज से बाहर रखें';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'केवल फ़ोर्स्ड सबटाइटल डाउनलोड करें';

  @override
  String get adminLibImportCollections =>
      'मेटाडेटा डाउनलोडर से कलेक्शन इंपोर्ट करें';

  @override
  String get adminLibThumbnailInterval => 'प्रीव्यू थंबनेल अंतराल';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'हर $count सेकंड में';
  }

  @override
  String get adminLibThumbnailAtChapters => 'अध्याय मार्कर पर';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'प्रीव्यू थंबनेल मीडिया फ़ोल्डरों में सहेजें';

  @override
  String get adminLibrarySectionMarkers => 'इंट्रो मार्कर';

  @override
  String get adminLibIntroDetection => 'इंट्रो का पता लगाएँ';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'लाइब्रेरी स्कैन के दौरान इंट्रो का पता लगाएँ';

  @override
  String get adminProviderEmbyGuide => 'Emby गाइड डेटा';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'लाइनअप चुनें. अगर कोई सूचीबद्ध नहीं है, तो पोस्टल कोड जाँचें. लाइनअप के लिए Emby Premiere ज़रूरी है।';

  @override
  String get adminLiveTvWakeServer => 'रिकॉर्डिंग के लिए सर्वर को जगाएँ';

  @override
  String get adminDrawerLiveTvChannels => 'लाइव टीवी चैनल';

  @override
  String get adminPageDescLiveTvChannels =>
      'चैनल चालू या बंद करें और उनका क्रम सेट करें';

  @override
  String get adminLiveTvChannelsEmpty =>
      'अभी कोई चैनल नहीं है. ट्यूनर सेट अप होने और सर्वर द्वारा चैनल इंपोर्ट कर लेने के बाद वे यहाँ दिखेंगे।';

  @override
  String get adminTranscodingHwaAdvanced => 'उन्नत';

  @override
  String get adminTranscodingHwaHelp =>
      'एडवांस्ड विकल्पों से आप हार्डवेयर कोडेक चुन सकते हैं और उनका क्रम सेट कर सकते हैं।';

  @override
  String get adminTranscodingHwDecoders => 'पसंदीदा हार्डवेयर डिकोडर';

  @override
  String get adminTranscodingHwEncoders => 'पसंदीदा हार्डवेयर एनकोडर';

  @override
  String get adminTranscodingTempPathHelp =>
      'वह जगह जहाँ ट्रांसकोडर अपनी वर्किंग फ़ाइलें रखता है. सर्वर के डेटा फ़ोल्डर का उपयोग करने के लिए इसे खाली छोड़ दें।';

  @override
  String get adminTranscodingThrottleHelp =>
      'पर्याप्त बफ़र हो जाने पर CPU उपयोग कम करने के लिए ट्रांसकोडिंग धीमी कर देता है।';

  @override
  String get adminTranscodingDownmixHelp =>
      'ऑडियो डाउनमिक्स होने पर वॉल्यूम बढ़ाता है. 1 रखने पर मूल वॉल्यूम बना रहता है।';

  @override
  String get adminTranscodingFontExtraction =>
      'प्लेबैक के दौरान फ़ॉन्ट एक्सट्रैक्ट करने की अनुमति दें';

  @override
  String get adminTranscodingMaxResolution => 'अधिकतम ट्रांसकोडिंग रेज़ोल्यूशन';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'ऐप चाहे जो भी क्वालिटी माँगे, हर ट्रांसकोड पर यह सीमा लागू होगी।';

  @override
  String get adminTranscodingToneMapSoftware =>
      'सॉफ़्टवेयर ट्रांसकोड में टोन मैपिंग';

  @override
  String get adminTranscodingToneMapHardware =>
      'हार्डवेयर ट्रांसकोड में टोन मैपिंग';

  @override
  String get adminTranscodingToneMapHelp =>
      'ट्रांसकोड होने पर HDR वीडियो को कम चमकीला और फीका दिखने से रोकता है।';

  @override
  String get adminNetworkingLocalAddress => 'लोकल IP पता';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'वह लोकल पता जो सर्वर ऐप्स को देता है. इसे अपने आप पहचानने के लिए खाली छोड़ दें।';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS को रिवर्स प्रॉक्सी संभालता है';

  @override
  String get adminNetworkingExternalDomain => 'बाहरी डोमेन';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'रिमोट कनेक्शन के लिए बिना प्रोटोकॉल या पोर्ट वाला डोमेन या डायनेमिक DNS नाम. कस्टम सर्टिफ़िकेट के लिए यह ज़रूरी है।';

  @override
  String get adminNetworkingUpnp => 'ऑटोमैटिक पोर्ट मैपिंग चालू करें';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP से पब्लिक पोर्ट को लोकल पोर्ट से मैप करने की कोशिश करता है. कुछ राउटर इसका समर्थन नहीं करते।';

  @override
  String get adminNetworkingProxyHeaders =>
      'क्लाइंट पतों के लिए प्रॉक्सी हेडर पढ़ें';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'हर क्लाइंट का पता जानने के लिए X-Forwarded-For जैसे हेडर का उपयोग करता है. इसे केवल रिवर्स प्रॉक्सी के पीछे होने पर ही चालू करें।';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'केवल तब जब उनमें रिमोट पते हों';

  @override
  String get adminNetworkingIpv4Only =>
      'आउटगोइंग अनुरोधों के लिए IPv4 का उपयोग करें';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'जब मेटाडेटा प्रोवाइडर और अन्य सेवाओं तक IPv6 के ज़रिए पहुँचा न जा सके।';

  @override
  String get adminOnePerLine => 'हर लाइन में एक';

  @override
  String get adminStreamingStreamLimit => 'एक साथ अधिकतम वीडियो स्ट्रीम';

  @override
  String get adminStreamingStreamLimitHelp =>
      'पूरे सर्वर पर एक साथ कितने वीडियो चल सकते हैं. 0 का मतलब कोई सीमा नहीं है।';

  @override
  String get adminSyncJobsConversions => 'कन्वर्ज़न कार्य';

  @override
  String get adminSyncJobsDownloads => 'डाउनलोड कार्य';

  @override
  String get adminSyncJobsEmpty => 'कोई कार्य नहीं';

  @override
  String get adminSyncJobCancel => 'कार्य रद्द करें';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name को रद्द करके सूची से हटाएँ?';
  }

  @override
  String get adminSyncJobConverting => 'कन्वर्ट हो रहा है';

  @override
  String get adminSyncJobReady => 'ट्रांसफ़र के लिए तैयार';

  @override
  String get adminSyncJobTransferring => 'ट्रांसफ़र हो रहा है';

  @override
  String get adminSyncJobCompletedWithError => 'त्रुटियों के साथ पूरा हुआ';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'डेटाबेस';

  @override
  String get adminPageDescDatabase => 'कैश साइज़ और रखरखाव';

  @override
  String get adminDatabaseWarning =>
      'ये एडवांस्ड विकल्प हैं. जब तक इन्हें बदलने का कोई कारण न हो, इन्हें डिफ़ॉल्ट पर ही रहने दें।';

  @override
  String get adminDatabaseCacheSize => 'डेटाबेस कैश साइज़ (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'सर्वर हर डेटाबेस फ़ाइल का कितना हिस्सा मेमोरी में रखता है. ज़्यादा रखने से सर्वर तेज़ हो सकता है. यह बदलाव रीस्टार्ट के बाद लागू होता है।';

  @override
  String get adminDatabaseOptimize =>
      'सर्वर बंद होते समय डेटाबेस ऑप्टिमाइज़ करें';

  @override
  String get adminDatabaseOptimizeHelp =>
      'आमतौर पर इससे कुछ नहीं होता, लेकिन कभी-कभी यह विश्लेषण करता है जिससे सर्वर की क्वेरी बेहतर होती हैं. इससे सर्वर बंद होने में ज़्यादा समय लग सकता है।';

  @override
  String get adminDatabaseAnalysisLimit => 'विश्लेषण पंक्ति सीमा';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'ऑप्टिमाइज़ चरण हर इंडेक्स की लगभग कितनी पंक्तियाँ पढ़ता है. ज़्यादा पंक्तियाँ बेहतर परिणाम देती हैं, लेकिन इससे सर्वर बंद होना धीमा हो सकता है।';

  @override
  String get adminDatabaseVacuum => 'अगले स्टार्टअप पर डेटाबेस वैक्यूम करें';

  @override
  String get adminDatabaseVacuumHelp =>
      'डेटाबेस फ़ाइल को दोबारा बनाता है ताकि वह कम से कम जगह ले, जिससे परफ़ॉर्मेंस बेहतर हो सकती है. इस दौरान सर्वर का उपयोग नहीं किया जा सकता और कोई प्रगति नहीं दिखती, इसलिए इसे ज़बरदस्ती बंद न करें. उस स्टार्टअप के बाद यह अपने आप बंद हो जाता है।';

  @override
  String get adminDrawerCinemaIntros => 'सिनेमा इंट्रो';

  @override
  String get adminPageDescCinemaIntros => 'प्लेबैक से पहले ट्रेलर और इंट्रो';

  @override
  String get adminCinemaIntrosPlayBefore => 'इनके पहले इंट्रो चलाएँ';

  @override
  String get adminCinemaIntrosUpcoming =>
      'नई और आने वाली फ़िल्मों के ट्रेलर शामिल करें';

  @override
  String get adminCinemaIntrosOlder => 'पुरानी फ़िल्मों के ट्रेलर शामिल करें';

  @override
  String get adminCinemaIntrosLibrary =>
      'मेरी लाइब्रेरी की फ़िल्मों के ट्रेलर शामिल करें';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'इसके लिए लोकल ट्रेलर सेट अप होना ज़रूरी है।';

  @override
  String get adminCinemaIntrosCount => 'चलाए जाने वाले ट्रेलर की संख्या';

  @override
  String get adminCinemaIntrosParental => 'स्मार्ट पैरेंटल कंट्रोल';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'केवल उन्हीं ट्रेलर को चुनता है जिनकी रेटिंग देखी जा रही सामग्री के बराबर या उससे कम हो।';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'केवल नहीं देखी गई सामग्री से पहले इंट्रो चलाएँ';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'केवल देखी जा रही सामग्री से मिलते-जुलते ट्रेलर चलाएँ';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'साझा शैलियों, टैग, स्टूडियो आदि के आधार पर।';

  @override
  String get adminCinemaIntrosCustom => 'कस्टम इंट्रो';

  @override
  String get adminCinemaIntrosCustomPath => 'कस्टम इंट्रो फ़ोल्डर';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'वीडियो का एक फ़ोल्डर. इनमें से कोई एक रैंडम तरीके से चुनकर ट्रेलर के बाद चलाया जाता है।';

  @override
  String get adminCinemaIntrosCodecPath => 'कोडेक इंट्रो फ़ोल्डर';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'वीडियो का एक फ़ोल्डर. जिस वीडियो फ़ाइल का नाम वीडियो कोडेक, ऑडियो कोडेक, ऑडियो प्रोफ़ाइल या किसी टैग से मेल खाता है, वह मुख्य वीडियो से पहले चलता है।';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To और DLNA सर्वर';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To चालू करें';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby आपके नेटवर्क पर मौजूद डिवाइस खोज सकता है और उन्हें दूर से नियंत्रित कर सकता है।';

  @override
  String get adminDlnaServer => 'DLNA सर्वर चालू करें';

  @override
  String get adminDlnaServerHelp =>
      'इससे सर्वर DLNA डिवाइस पर मीडिया स्ट्रीम कर सकता है।';

  @override
  String get adminDlnaDefaultUser => 'डिफ़ॉल्ट उपयोगकर्ता';

  @override
  String get adminDlnaDefaultUserHelp =>
      'कनेक्ट किए गए डिवाइस किसकी लाइब्रेरी देख पाएँगे. डिवाइस प्रोफ़ाइल इसे ओवरराइड कर सकती है।';

  @override
  String get adminDlnaDebugLog => 'DLNA डीबग लॉगिंग चालू करें';

  @override
  String get adminDlnaDebugLogHelp =>
      'इससे बड़ी लॉग फ़ाइलें बनती हैं. इसे केवल समस्या ठीक करते समय ही चालू करें।';

  @override
  String get adminDrawerCameraUpload => 'कैमरा अपलोड';

  @override
  String get adminPageDescCameraUpload =>
      'वह जगह जहाँ फ़ोन के फ़ोटो सहेजे जाते हैं';

  @override
  String get adminCameraUploadPath => 'कैमरा अपलोड फ़ोल्डर';

  @override
  String get adminCameraUploadPathHelp =>
      'डिफ़ॉल्ट फ़ोल्डर का उपयोग करने के लिए इसे खाली छोड़ दें. कस्टम फ़ोल्डर को लाइब्रेरी के रूप में भी जोड़ना ज़रूरी है।';

  @override
  String get adminCameraUploadSubfolders =>
      'हर डिवाइस के लिए एक सबफ़ोल्डर बनाएँ';

  @override
  String get adminDrawerConversions => 'कन्वर्ज़न';

  @override
  String get adminPageDescConversions => 'कन्वर्ट किया गया मीडिया और डाउनलोड';

  @override
  String get adminConversionsTempPath => 'अस्थायी फ़ाइल फ़ोल्डर';

  @override
  String get adminConversionsTempPathHelp =>
      'वह जगह जहाँ कन्वर्ट होते समय मीडिया रखा जाता है।';

  @override
  String get adminConversionsFullSpeed => 'पूरी स्पीड पर कन्वर्ट करें';

  @override
  String get adminConversionsFullSpeedHelp =>
      'लोड कम रखने के लिए कन्वर्ज़न डिफ़ॉल्ट रूप से धीमे चलते हैं।';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'लाइसेंस स्थिति और कुंजी';

  @override
  String get adminPremiereActive => 'इस सर्वर पर Premiere सक्रिय है।';

  @override
  String get adminPremiereInactive => 'इस सर्वर पर कोई Premiere कुंजी नहीं है।';

  @override
  String get adminPremiereKeyInvalid =>
      'एक कुंजी सेट है, लेकिन वह सक्रिय नहीं है. हो सकता है यह गलत टाइप की गई हो या इसकी समय-सीमा समाप्त हो गई हो।';

  @override
  String get adminPremiereCurrentKey => 'वर्तमान कुंजी';

  @override
  String get adminPremiereNewKey => 'नई कुंजी';

  @override
  String get adminPremiereNewKeyHint =>
      'अपने Emby Premiere ईमेल से कुंजी पेस्ट करें।';

  @override
  String get adminPremiereSaveKey => 'कुंजी सहेजें';

  @override
  String get adminPremiereRemoveKey => 'कुंजी हटाएँ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby ने कुंजी सहेज ली, लेकिन उसे स्वीकार नहीं किया।';

  @override
  String get adminPremiereLoadFailed => 'Premiere स्थिति लोड नहीं हो सकी';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere ज़रूरी है';

  @override
  String get embyPremiereRequiredBody =>
      'इसके लिए सर्वर पर सक्रिय Emby Premiere सब्सक्रिप्शन ज़रूरी है।';

  @override
  String get embyPremiereRequiredSaveBody =>
      'इसके लिए सक्रिय Emby Premiere सब्सक्रिप्शन ज़रूरी है. Emby इस सेटिंग को सहेजकर रखेगा, लेकिन Premiere सक्रिय होने तक इसका इस्तेमाल नहीं करेगा।';

  @override
  String get embyPremiereLearnMore => 'और जानें';

  @override
  String get embyPremiereSaveAnyway => 'फिर भी सहेजें';

  @override
  String get embyPremiereEnterKey => 'कुंजी दर्ज करें';

  @override
  String get adminPremiereNote =>
      'इसके लिए Emby Premiere ज़रूरी है. सर्वर इस सेटिंग को सहेजकर रखेगा, लेकिन Premiere सक्रिय होने तक इसका इस्तेमाल नहीं करेगा।';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'व्यक्ति';

  @override
  String get adminExternalIdTypeArtist => 'कलाकार';

  @override
  String get adminExternalIdTypeAlbumArtist => 'एल्बम कलाकार';

  @override
  String get adminExternalIdTypeOtherArtist => 'अन्य कलाकार';

  @override
  String get adminExternalIdTypeReleaseGroup => 'रिलीज़ ग्रुप';

  @override
  String get adminExternalIdTypeBook => 'किताब';

  @override
  String get adminPlaybackHwAccelWarning =>
      'हार्डवेयर एक्सेलरेशन कुछ सिस्टम पर अस्थिर हो सकता है. ऑपरेटिंग सिस्टम और वीडियो ड्राइवर अपडेट रखें, और अगर वीडियो चलना बंद हो जाए, तो इसे वापस \'कोई नहीं\' पर सेट करें।';

  @override
  String get adminLibMetadataChangeHelp =>
      'मेटाडेटा सेटिंग्स में बदलाव नए कंटेंट पर लागू होते हैं. मौजूदा कंटेंट को अपडेट करने के लिए इसे विवरण पेज से या लाइब्रेरी को रीफ़्रेश करें।';

  @override
  String get adminLibFetcherSettings => 'फ़ेचर सेटिंग्स';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type के लिए इमेज विकल्प';
  }

  @override
  String get adminLibFetchImages => 'इमेज फ़ेच करें';

  @override
  String get adminLibMaxBackdrops => 'प्रति आइटम बैकड्रॉप की अधिकतम संख्या';

  @override
  String get adminLibMinBackdropWidth => 'बैकड्रॉप डाउनलोड की न्यूनतम चौड़ाई';

  @override
  String get adminImageTypeArt => 'क्लियरआर्ट';

  @override
  String get adminImageTypeBox => 'बॉक्स';

  @override
  String get adminImageTypeBoxRear => 'बॉक्स (पीछे)';

  @override
  String get adminImageTypeDisc => 'डिस्क';

  @override
  String get adminImageTypeMenu => 'मेन्यू';

  @override
  String get adminActivityMediaDetails => 'मीडिया विवरण';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'जैसे 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'मूल भाषा';

  @override
  String get adminMetadataFieldDateAdded => 'जोड़ने की तारीख़';

  @override
  String get adminMetadataFieldArtists => 'कलाकार';

  @override
  String get adminMetadataFieldAlbumArtists => 'एल्बम कलाकार';

  @override
  String get adminMetadataFieldAlbum => 'एल्बम';

  @override
  String get adminMetadataFieldSeriesName => 'सीरीज़ का नाम';

  @override
  String get adminMetadataFieldEpisodeNumber => 'एपिसोड नंबर';

  @override
  String get adminMetadataFieldSeasonNumber => 'सीज़न नंबर';

  @override
  String get adminMetadataFieldTrackNumber => 'ट्रैक नंबर';

  @override
  String get adminMetadataFieldDiscNumber => 'डिस्क नंबर';

  @override
  String get adminMetadataFieldAirTime => 'प्रसारण समय';

  @override
  String get adminMetadataFieldRuntime => 'अवधि (मिनटों में)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'जन्म स्थान';

  @override
  String get adminMetadataFieldBirthDate => 'जन्म तिथि';

  @override
  String get adminMetadataFieldBirthYear => 'जन्म वर्ष';

  @override
  String get adminMetadataFieldDeathDate => 'निधन तिथि';

  @override
  String get adminMetadataFieldAspectRatio => 'मूल आस्पेक्ट रेशियो';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'सीज़न से पहले प्रसारण';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'सीज़न के बाद प्रसारण';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'एपिसोड से पहले प्रसारण';

  @override
  String get adminMetadataNamesHelp =>
      'एक से ज़्यादा नामों को सेमीकोलन से अलग करें।';

  @override
  String get adminMetadataSectionRatings => 'रेटिंग';

  @override
  String get adminMetadataItemLocked =>
      'इस आइटम का मेटाडेटा लॉक है. इसकी पहचान करने से पहले इसे अनलॉक करें।';

  @override
  String get adminMetadataNameOrIdRequired => 'कोई नाम या बाहरी ID दर्ज करें।';

  @override
  String get adminLibMetadataReaders => 'मेटाडेटा रीडर';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'मिलते-जुलते आइटम प्रदाता: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'मीडिया सेगमेंट प्रदाता';

  @override
  String get adminLibEnableLibrary => 'लाइब्रेरी सक्षम करें';

  @override
  String get adminLibEnableLibraryHelp =>
      'लाइब्रेरी अक्षम करने से यह सभी उपयोगकर्ता व्यू से छिप जाती है।';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'लिरिक्स को मीडिया फ़ोल्डर में सहेजें';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'कस्टम टैग डेलिमिटर इस्तेमाल करें';

  @override
  String get adminLibCustomTagDelimiters => 'कस्टम टैग डेलिमिटर';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'वे कैरेक्टर जो टैग अलग करने वाले डेलिमिटर का काम करेंगे।';

  @override
  String get adminLibDelimiterWhitelist => 'डेलिमिटर वाइटलिस्ट';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'टैग अलग करने से बाहर रखे जाने वाले आइटम, हर लाइन में एक।';

  @override
  String get adminLibDownloadLanguages => 'डाउनलोड भाषाएँ';

  @override
  String get adminLibraryFolderRequired =>
      'इस लाइब्रेरी में कम से कम एक फ़ोल्डर जोड़ें।';

  @override
  String get adminRenameLibraryWarning =>
      'लाइब्रेरी का नाम बदलने से उसका सारा मेटाडेटा खो जाएगा. सावधानी से आगे बढ़ें।';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" लाइब्रेरी को हटाएँ? डिस्क की फ़ाइलें डिलीट नहीं की जाएँगी।';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'ये मीडिया स्थान लाइब्रेरी से हटा दिए जाएँगे:';

  @override
  String get adminRefreshMode => 'रीफ़्रेश मोड';

  @override
  String get adminRefreshModeScan =>
      'नई और अपडेट की गई फ़ाइलों के लिए स्कैन करें';

  @override
  String get adminRefreshModeMissing => 'अनुपलब्ध मेटाडेटा खोजें';

  @override
  String get adminReplaceTrickplayImages => 'मौजूदा ट्रिकप्ले इमेज बदलें';

  @override
  String get adminRefreshDialogHelp =>
      'डैशबोर्ड में सक्षम की गई सेटिंग्स और इंटरनेट सेवाओं के आधार पर मेटाडेटा रीफ़्रेश किया जाता है।';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total में से $shown';
  }

  @override
  String get adminLiveTvTabSources => 'ट्यूनर और गाइड';

  @override
  String get adminLiveTvTabRecordings => 'रिकॉर्डिंग';

  @override
  String get adminLiveTvAddTuner => 'ट्यूनर डिवाइस जोड़ें';

  @override
  String get adminLiveTvEditTuner => 'ट्यूनर डिवाइस संपादित करें';

  @override
  String get adminLiveTvTunerType => 'ट्यूनर का प्रकार';

  @override
  String get adminLiveTvDetectDevices => 'मेरे डिवाइस का पता लगाएँ';

  @override
  String get adminLiveTvNoNewDevices => 'कोई नया डिवाइस नहीं मिला';

  @override
  String get adminLiveTvDrmNote => 'DRM वाले चैनल इम्पोर्ट नहीं किए जाएँगे।';

  @override
  String get adminLiveTvTunerSaved => 'ट्यूनर सहेजा गया';

  @override
  String get adminLiveTvDeleteTuner => 'ट्यूनर डिवाइस डिलीट करें';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'क्या आप वाकई इस ट्यूनर डिवाइस को डिलीट करना चाहते हैं?';

  @override
  String get adminLiveTvDeleteProvider => 'गाइड प्रदाता डिलीट करें';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'क्या आप वाकई इस गाइड प्रदाता को डिलीट करना चाहते हैं?';

  @override
  String get adminLiveTvProviderSaved => 'गाइड प्रदाता सहेजा गया';

  @override
  String get adminLiveTvAddProvider => 'प्रदाता जोड़ें';

  @override
  String get adminLiveTvRefreshGuide => 'गाइड डेटा रीफ़्रेश करें';

  @override
  String get adminLiveTvMapChannels => 'चैनल मैप करें';

  @override
  String get adminLiveTvNoTunerChannels => 'कोई ट्यूनर चैनल नहीं मिला';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'किसी XMLTV फ़ाइल का पाथ या URL. सर्वर इसे पढ़ता है और अपडेट की जाँच करता है. इस फ़ाइल को बनाने और अपडेट करने की ज़िम्मेदारी आपकी है।';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url पर खाता बनाएँ';
  }

  @override
  String get adminLiveTvSdSignIn => 'साइन इन करें';

  @override
  String get adminLiveTvSdLineup => 'लाइनअप';

  @override
  String get adminLiveTvSdSelectLineup =>
      'लाइनअप चुनें. अगर कोई सूची में नहीं है, तो अपना उपयोगकर्ता नाम, पासवर्ड और पोस्टल कोड जाँचें।';

  @override
  String get adminLiveTvGuideDays =>
      'डाउनलोड करने के लिए गाइड डेटा के दिनों की संख्या';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'ज़्यादा दिन चुनने से आप आगे तक शेड्यूल कर सकते हैं और ज़्यादा प्रोग्राम देख सकते हैं, लेकिन डाउनलोड में ज़्यादा समय लगता है. ऑटोमैटिक विकल्प चैनलों की संख्या के आधार पर एक मान चुनता है।';

  @override
  String get adminLiveTvRecordingPath => 'डिफ़ॉल्ट रिकॉर्डिंग पाथ';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'रिकॉर्डिंग कहाँ सहेजी जाती हैं. खाली छोड़ने पर सर्वर के प्रोग्राम डेटा फ़ोल्डर का उपयोग होता है।';

  @override
  String get adminLiveTvStartWhenPossible => 'संभव होने पर शुरू करें';

  @override
  String get adminLiveTvStopWhenPossible => 'संभव होने पर बंद करें';

  @override
  String get adminLiveTvMinutesBefore => 'मिनट पहले';

  @override
  String get adminLiveTvMinutesAfter => 'मिनट बाद';

  @override
  String get adminLiveTvSectionGuide => 'गाइड डेटा';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'डिफ़ॉल्ट रिकॉर्डिंग सेटिंग्स';

  @override
  String get adminLiveTvSectionMetadata => 'रिकॉर्डिंग मेटाडेटा';

  @override
  String adminUserLastActivity(String time) {
    return 'पिछली गतिविधि $time';
  }

  @override
  String get adminCurrentPassword => 'मौजूदा पासवर्ड';

  @override
  String get adminChannelAccess => 'चैनल एक्सेस';

  @override
  String get adminDeviceAccess => 'डिवाइस एक्सेस';

  @override
  String get adminDeleteFromAllLibraries => 'सभी लाइब्रेरी';

  @override
  String get adminUserDisabledBanner =>
      'यह उपयोगकर्ता अक्षम है. उन्हें फिर से साइन इन करने देने के लिए \'अनुमतियाँ\' में \'अक्षम\' बंद करें।';

  @override
  String get adminNewPasswordEmpty => 'नया पासवर्ड खाली नहीं हो सकता';

  @override
  String get adminScheduleStartBeforeEnd =>
      'शुरू होने का समय समाप्त होने के समय से पहले होना चाहिए';

  @override
  String get adminDashboardAlerts => 'अलर्ट';

  @override
  String get adminSessionGoHome => 'होम स्क्रीन पर जाएँ';

  @override
  String get adminPlayMethodRemux => 'रीमक्सिंग';

  @override
  String get adminPlayMethodDirectStream => 'डायरेक्ट स्ट्रीमिंग';

  @override
  String get adminPlayMethodDirectPlay => 'डायरेक्ट प्ले हो रहा है';

  @override
  String get adminLogLevelTrace => 'ट्रेस';

  @override
  String get adminLogLevelDebug => 'डीबग';

  @override
  String get adminLogLevelInformation => 'जानकारी';

  @override
  String get adminLogLevelWarning => 'चेतावनी';

  @override
  String get adminLogLevelError => 'गलती';

  @override
  String get adminLogLevelCritical => 'गंभीर';

  @override
  String get adminLogLevelNone => 'कोई नहीं';

  @override
  String get adminActivityAllUsers => 'सभी उपयोगकर्ता';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'पिछली बार $time चला, कुल समय $duration।';
  }

  @override
  String get adminTaskResultFailed => 'विफल';

  @override
  String get adminTaskResultCancelled => 'रद्द किया गया';

  @override
  String get adminTaskResultAborted => 'सर्वर बंद होने के कारण रोका गया';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get adminDeleteTaskTrigger => 'टास्क ट्रिगर हटाएँ';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'क्या आप वाकई इस टास्क ट्रिगर को हटाना चाहते हैं?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'हर $minutes मिनट में';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'हर $hours घंटे में';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes मिनट';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours घंटे';
  }

  @override
  String get adminTimeLimitHours => 'समय सीमा (घंटे)';

  @override
  String get adminTranscodingDecodingFor =>
      'इनके लिए हार्डवेयर डिकोडिंग चालू करें';

  @override
  String get adminTranscodingThreadCountHelp =>
      'ट्रांसकोड के लिए अधिकतम थ्रेड. कम थ्रेड से CPU का उपयोग कम होता है, लेकिन सुचारु प्लेबैक के लिए यह धीमा पड़ सकता है।';

  @override
  String get adminTranscodingThreadMax => 'अधिकतम';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg पाथ';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'वह FFmpeg जिसे सर्वर चलाता है. इसे सर्वर पर सेट किया जाता है, यहाँ नहीं।';

  @override
  String get adminTranscodingAudioSeek => 'ऑडियो सीक तरीका';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS स्ट्रीम में सीक करने पर सर्वर ऑडियो को कैसे संभालता है।';

  @override
  String get adminTranscodingTrimCopiedAudio =>
      'कॉपी किया गया ऑडियो ट्रिम करें';

  @override
  String get adminTranscodingTranscodeAudio => 'ऑडियो ट्रांसकोड करें';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ऑडियोबुक फिर से शुरू करने का न्यूनतम समय (मिनट)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'इस समय से पहले रोकी गई ऑडियोबुक नहीं सुनी गई मानी जाती हैं।';

  @override
  String get adminResumeAudiobookRemaining =>
      'ऑडियोबुक फिर से शुरू करने के लिए शेष मिनट';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'इससे कम मिनट बाकी रहते रोकी गई ऑडियोबुक सुनी गई मानी जाती हैं।';

  @override
  String get adminBrandingSplashSection => 'स्प्लैश स्क्रीन';

  @override
  String get adminBrandingSectionWebClient => 'वेब क्लाइंट';

  @override
  String get adminBrandingSplashSizeHint =>
      'कस्टम इमेज का अनुपात 16x9 और साइज़ कम से कम 1920x1080 होना चाहिए।';

  @override
  String get adminNetworkingSectionServerAddress => 'सर्वर पते की सेटिंग्स';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS सेटिंग्स';

  @override
  String get adminNetworkingSectionRemoteAccess => 'रिमोट एक्सेस सेटिंग्स';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP प्रोटोकॉल';

  @override
  String get adminNetworkingSectionDiscovery => 'नेटवर्क डिस्कवरी';

  @override
  String get adminNetworkingSectionFirewall => 'फ़ायरवॉल और प्रॉक्सी सेटिंग्स';

  @override
  String get adminNetworkingLocalHttpPort => 'स्थानीय HTTP पोर्ट नंबर';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP सर्वर के लिए TCP पोर्ट नंबर।';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS पोर्ट पर कनेक्शन स्वीकार करें. इसके लागू होने के लिए एक मान्य सर्टिफिकेट सेट होना भी ज़रूरी है।';

  @override
  String get adminNetworkingLocalHttpsPort => 'स्थानीय HTTPS पोर्ट नंबर';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS सर्वर के लिए TCP पोर्ट नंबर।';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'सर्वर URL में एक सबडायरेक्टरी जोड़ता है, जैसे https://example.com/jellyfin।';

  @override
  String get adminNetworkingBindAddress => 'स्थानीय नेटवर्क पते से बाइंड करें';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP सर्वर के स्थानीय IP पते को ओवरराइड करता है. सभी पतों से बाइंड करने के लिए इसे खाली छोड़ दें. बदलाव के लिए रीस्टार्ट ज़रूरी है।';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'बैंडविड्थ और रिमोट एक्सेस सीमाओं के लिए स्थानीय माने जाने वाले नेटवर्क के IP पते या IP/नेटमास्क एंट्री. सभी RFC1918 पतों को स्थानीय मानने के लिए इसे खाली छोड़ दें।';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'इस सर्वर के आगे मौजूद प्रॉक्सी के IP पते या होस्टनेम. X-Forwarded-For हेडर पढ़ने के लिए ज़रूरी हैं. बदलाव के लिए रीस्टार्ट ज़रूरी है।';

  @override
  String get adminNetworkingCustomCertPath => 'कस्टम SSL सर्टिफिकेट पाथ';

  @override
  String get adminNetworkingCertPathHelp =>
      'कस्टम डोमेन पर TLS के लिए सर्टिफिकेट और निजी कुंजी वाली PKCS #12 फ़ाइल का पाथ।';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'अगर आपके सर्टिफिकेट के लिए पासवर्ड ज़रूरी है, तो उसे दर्ज करें।';

  @override
  String get adminNetworkingAllowRemote =>
      'इस सर्वर पर रिमोट कनेक्शन की अनुमति दें';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'बंद होने पर सभी रिमोट कनेक्शन ब्लॉक कर दिए जाते हैं।';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'रिमोट नेटवर्क के IP पते या IP/नेटमास्क एंट्री. सभी रिमोट पतों को अनुमति देने के लिए इसे खाली छोड़ दें।';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'रिमोट IP पता फ़िल्टर मोड';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'स्थानीय HTTP पोर्ट से मैप किया गया सार्वजनिक पोर्ट।';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'स्थानीय HTTPS पोर्ट से मैप किया गया सार्वजनिक पोर्ट।';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'ऑटो डिस्कवरी चालू करें';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'इससे ऐप UDP पोर्ट 7359 पर इस सर्वर को खोज सकते हैं।';

  @override
  String get adminNetworkingSamePublishedUri =>
      'आंतरिक और बाहरी एक्सेस के लिए एक ही प्रकाशित सर्वर URI उपयोग करें';

  @override
  String get adminNetworkingPublishedUri => 'प्रकाशित सर्वर URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'इंटरफ़ेस या क्लाइंट IP पते के आधार पर सर्वर द्वारा दिए जाने वाले URI को ओवरराइड करता है।';

  @override
  String get adminNetworkingInternalUri => 'आंतरिक URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'आंतरिक एक्सेस के लिए प्रकाशित सर्वर URI।';

  @override
  String get adminNetworkingExternalUri => 'बाहरी URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'बाहरी एक्सेस के लिए प्रकाशित सर्वर URI।';

  @override
  String get adminNetworkingOtherPublishedUris => 'अन्य प्रकाशित URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'किसी एक सबनेट या इंटरफ़ेस के लिए URI, जिसे subnet=URI के रूप में लिखा जाता है।';

  @override
  String get adminBackupsHelp =>
      'अपने सर्वर के स्नैपशॉट बनाएँ और रिस्टोर करें. इनमें ट्रिकप्ले इमेज, डेटाबेस, मेटाडेटा और सबटाइटल शामिल हो सकते हैं।';

  @override
  String get adminBackupDisclaimer =>
      'आपकी लाइब्रेरी के साइज़ के आधार पर बैकअप में थोड़ा समय लग सकता है।';

  @override
  String get adminBackupTasksWarningTitle => 'शेड्यूल किए गए टास्क चल रहे हैं';

  @override
  String get adminBackupTasksWarning =>
      'बैकअप बनाने से पहले इन टास्क को रोक दें या इनके पूरा होने की प्रतीक्षा करें।';

  @override
  String get adminBackupArchiveNotFound =>
      'सर्वर को यह बैकअप आर्काइव नहीं मिला।';

  @override
  String get adminRestoreInProgress => 'रिस्टोर जारी है';

  @override
  String get adminRestoreWaitingForServer =>
      'सर्वर के फिर से चालू होने की प्रतीक्षा हो रही है।';

  @override
  String get adminRestoreSucceeded => 'रिस्टोर पूरा हुआ';

  @override
  String get adminLogWatch => 'देखें';

  @override
  String get adminLogStopWatching => 'देखना बंद करें';

  @override
  String get adminPluginInstallConfirmTitle =>
      'प्लगइन इंस्टॉलेशन की पुष्टि करें';

  @override
  String get adminPluginInstallDisclaimer =>
      'थर्ड-पार्टी प्लगइन इंस्टॉल करने में जोखिम होता है. इसमें अस्थिर या नुकसानदेह कोड हो सकता है और यह कभी भी बदल सकता है. केवल भरोसेमंद डेवलपर के प्लगइन ही इंस्टॉल करें और जानें कि वे क्या कर सकते हैं, जैसे बाहरी सेवाओं से संपर्क करना, लाइब्रेरी स्कैन धीमा करना या बैकग्राउंड में अतिरिक्त काम जोड़ना।';

  @override
  String get adminGroupOverview => 'सिंहावलोकन';

  @override
  String get adminGroupLibrary => 'लाइब्रेरी';

  @override
  String get adminGroupPlayback => 'प्लेबैक';

  @override
  String get adminGroupPeople => 'लोग';

  @override
  String get adminGroupSystem => 'सिस्टम';

  @override
  String get adminAreasLabel => 'एडमिन सेक्शन';

  @override
  String get adminPagesLabel => 'पेज';

  @override
  String get adminPageDescDashboard =>
      'सर्वर की स्थिति, सेशन और हाल की गतिविधि';

  @override
  String get adminPageDescAnalytics => 'लाइब्रेरी साइज़, कोडेक और फ़ॉर्मेट';

  @override
  String get adminPageDescActivity => 'सर्वर पर हुई हर गतिविधि';

  @override
  String get adminPageDescTasks => 'स्कैन, क्लीनअप और उनके ट्रिगर';

  @override
  String get adminPageDescLibraries => 'फ़ोल्डर, स्कैनर और मेटाडेटा फ़ेचर';

  @override
  String get adminPageDescDisplay => 'यूज़र को लाइब्रेरी कैसे दिखती हैं';

  @override
  String get adminPageDescMetadata => 'डिफ़ॉल्ट भाषा, देश और इमेज';

  @override
  String get adminPageDescNfo => 'Kodi NFO पढ़ना और सहेजना';

  @override
  String get adminPageDescLiveTv => 'ट्यूनर, गाइड डेटा और रिकॉर्डिंग';

  @override
  String get adminPageDescTranscoding =>
      'हार्डवेयर एक्सेलरेशन, एनकोडर, टोन मैपिंग';

  @override
  String get adminPageDescResume => 'कब आइटम शुरू या देखा गया माना जाए';

  @override
  String get adminPageDescStreaming => 'रिमोट बिटरेट सीमा';

  @override
  String get adminPageDescTrickplay => 'सीक प्रीव्यू थंबनेल';

  @override
  String get adminPageDescUsers => 'अकाउंट, एक्सेस और पैरेंटल कंट्रोल';

  @override
  String get adminPageDescDevices => 'साइन इन डिवाइस और उनके नाम';

  @override
  String get adminPageDescApiKeys => 'ऐप और स्क्रिप्ट के लिए कुंजियाँ';

  @override
  String get adminPageDescSettings => 'सर्वर नाम, भाषा, पाथ, प्रदर्शन';

  @override
  String get adminPageDescBranding => 'लॉगिन संदेश, कस्टम CSS, स्प्लैश स्क्रीन';

  @override
  String get adminPageDescNetworking => 'पोर्ट, HTTPS, LAN और रिमोट एक्सेस';

  @override
  String get adminPageDescPlugins => 'इंस्टॉल किए गए प्लगइन और कैटलॉग';

  @override
  String get adminPageDescRepositories => 'प्लगइन के स्रोत';

  @override
  String get adminPageDescBackups => 'सर्वर बैकअप बनाएँ और रिस्टोर करें';

  @override
  String get adminPageDescLogs => 'सर्वर लॉग फ़ाइलें';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count सेटिंग्स खोजें';
  }

  @override
  String get adminSearchNoResults => 'कोई सेटिंग मेल नहीं खाती';

  @override
  String get adminSearchClear => 'खोज साफ़ करें';

  @override
  String get adminUnsavedChanges => 'बिना सहेजे बदलाव';

  @override
  String get adminDiscard => 'छोड़ें';

  @override
  String get adminLeaveTitle => 'बिना सहेजे बदलाव छोड़ें?';

  @override
  String get adminLeaveMessage =>
      'इस पेज पर किए गए बदलाव अभी तक सहेजे नहीं गए हैं।';

  @override
  String get adminKeepEditing => 'संपादन जारी रखें';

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
  String get adminMetadataFieldCustomRating => 'कस्टम रेटिंग';

  @override
  String get adminMetadataFieldTagline => 'TAGLINE';

  @override
  String get adminMetadataFieldOverview => 'सिंहावलोकन';

  @override
  String get adminMetadataFieldDisplayOrder => 'दिखाने का क्रम';

  @override
  String get adminMetadataDisplayOrderAired => 'प्रसारित';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'मूल प्रसारण तारीख';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'एब्सोल्यूट';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'डिजिटल';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'स्टोरी आर्क';

  @override
  String get adminMetadataDisplayOrderProduction => 'प्रोडक्शन';

  @override
  String get adminMetadataDisplayOrderTv => 'टीवी';

  @override
  String get adminMetadataDisplayOrderAlternate => 'वैकल्पिक';

  @override
  String get adminMetadataDisplayOrderRegional => 'क्षेत्रीय';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'वैकल्पिक DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'बदलाव की तारीख';

  @override
  String get adminMetadataDisplayOrderSortName => 'क्रम नाम';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'रिलीज़ तारीख';

  @override
  String get adminMetadataSettings => 'मेटाडेटा सेटिंग्स';

  @override
  String get adminMetadataDownloadLanguage => 'पसंदीदा डाउनलोड भाषा';

  @override
  String get adminMetadataCountryRegion => 'देश/क्षेत्र';

  @override
  String get adminMetadataInheritHelp =>
      'इसे डिफ़ॉल्ट पर छोड़ दें ताकि सेटिंग मूल आइटम या सर्वर डिफ़ॉल्ट से ली जाए।';

  @override
  String get adminMetadataField3DFormat => '3D फ़ॉर्मेट';

  @override
  String get adminMetadataPersonKindActor => 'अभिनेता';

  @override
  String get adminMetadataPersonKindDirector => 'निर्देशक';

  @override
  String get adminMetadataPersonKindComposer => 'संगीतकार';

  @override
  String get adminMetadataPersonKindWriter => 'लेखक';

  @override
  String get adminMetadataPersonKindGuestStar => 'गेस्ट स्टार';

  @override
  String get adminMetadataPersonKindProducer => 'निर्माता';

  @override
  String get adminMetadataPersonKindConductor => 'कंडक्टर';

  @override
  String get adminMetadataPersonKindLyricist => 'गीतकार';

  @override
  String get adminMetadataPersonKindArranger => 'अरेंजर';

  @override
  String get adminMetadataPersonKindEngineer => 'इंजीनियर';

  @override
  String get adminMetadataPersonKindMixer => 'मिक्सर';

  @override
  String get adminMetadataPersonKindRemixer => 'रीमिक्सर';

  @override
  String get adminMetadataPersonKindCreator => 'क्रिएटर';

  @override
  String get adminMetadataPersonKindArtist => 'कलाकार';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'एल्बम कलाकार';

  @override
  String get adminMetadataPersonKindAuthor => 'लेखक';

  @override
  String get adminMetadataPersonKindIllustrator => 'चित्रकार';

  @override
  String get adminMetadataPersonKindPenciller => 'पेंसिलर';

  @override
  String get adminMetadataPersonKindInker => 'इंकर';

  @override
  String get adminMetadataPersonKindColorist => 'कलरिस्ट';

  @override
  String get adminMetadataPersonKindLetterer => 'लेटरर';

  @override
  String get adminMetadataPersonKindCoverArtist => 'कवर कलाकार';

  @override
  String get adminMetadataPersonKindEditor => 'संपादक';

  @override
  String get adminMetadataPersonKindTranslator => 'अनुवादक';

  @override
  String get adminMetadataPersonKindNarrator => 'नैरेटर';

  @override
  String get adminMetadataAirDays => 'प्रसारण के दिन';

  @override
  String get adminMetadataLockItem =>
      'भविष्य में मेटाडेटा बदलाव रोकने के लिए इस आइटम को लॉक करें';

  @override
  String get adminMetadataEnabledFields => 'सक्रिय फ़ील्ड';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'किसी फ़ील्ड को लॉक करने और उसका डेटा बदलने से रोकने के लिए उसे अनचेक करें।';

  @override
  String get adminMetadataLockFieldName => 'नाम';

  @override
  String get adminMetadataLockFieldOverview => 'सिंहावलोकन';

  @override
  String get adminMetadataLockFieldGenres => 'शैलियां';

  @override
  String get adminMetadataLockFieldOfficialRating => 'पैरेंटल रेटिंग';

  @override
  String get adminMetadataLockFieldCast => 'लोग';

  @override
  String get adminMetadataLockFieldProductionLocations => 'निर्माण स्थान';

  @override
  String get adminMetadataLockFieldBirthLocation => 'जन्म स्थान';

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
  String get adminPluginsRestartRequired => 'पुनः आरंभ ज़रूरी';

  @override
  String get adminPluginsNoSearchResults =>
      'कोई भी प्लगइन आपकी खोज से मेल नहीं खाता';

  @override
  String get adminPluginsNoneInstalled => 'कोई प्लगइन्स स्थापित नहीं है';

  @override
  String get adminPluginsNoneActive => 'कोई सक्रिय प्लगइन नहीं';

  @override
  String get adminPluginsNoneRequireRestart =>
      'किसी भी प्लगइन के लिए सर्वर रीस्टार्ट ज़रूरी नहीं है';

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
  String get syncPlayRepeatSubtitle => 'एक आइटम या पूरी कतार दोहराएँ';

  @override
  String get syncPlayRepeatOne => 'एक';

  @override
  String get syncPlayShuffleSubtitle => 'कतार को क्रम से या शफ़ल करके चलाएँ';

  @override
  String get syncPlayShuffleModeShuffled => 'फेरबदल';

  @override
  String get syncPlayShuffleModeSorted => 'क्रमबद्ध';

  @override
  String get syncPlayParticipantYou => 'आप';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'अभी कतार में कुछ नहीं';

  @override
  String get syncPlayOthersCanJoinHint =>
      'जब तक यह ग्रुप मौजूद है, दूसरे लोग अपनी SyncPlay स्क्रीन से जुड़ सकते हैं।';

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
      'शामिल होने वाले सभी लोगों के साथ मिलकर देखें';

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
    return 'उपलब्ध ग्रुप · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'कोई समूह उपलब्ध नहीं';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'इस सर्वर पर दूसरे लोगों के बनाए ग्रुप यहाँ दिखेंगे।';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay समूह में शामिल हों?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay समूह में शामिल होने से आपकी वर्तमान प्लेबैक कतार प्रतिस्थापित हो सकती है। जारी रखना?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'किसी ग्रुप में शामिल होने से आपकी मौजूदा प्लेबैक कतार बदल सकती है।';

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
  String get kidsMode => 'किड्स मोड';

  @override
  String get kidsModeSubtitle =>
      'ऐप को सरल बनाएँ और बाहर निकलना PIN से लॉक करें';

  @override
  String get kidsModeExit => 'किड्स मोड से बाहर निकलें';

  @override
  String get kidsModeExitSubtitle =>
      'पूरा ऐप वापस लाने के लिए अपना PIN दर्ज करें';

  @override
  String get kidsModeNoPin =>
      'इस डिवाइस पर किड्स मोड का कोई PIN नहीं है, इसलिए किड्स मोड चालू रहेगा. ऐप का डेटा साफ़ करने से यह बंद हो जाएगा।';

  @override
  String get kidsShowsTitle => 'मेरे शो';

  @override
  String get kidsShowsSayIt => 'बोलें';

  @override
  String get kidsShowsSpellIt => 'स्पेल करें';

  @override
  String get kidsShowsEmpty => 'यहाँ अभी कोई शो नहीं है';

  @override
  String get kidsSpellPickLetter => 'कोई अक्षर चुनें';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” नाम से कुछ नहीं मिला';
  }

  @override
  String get kidsSpellTryAnother =>
      'कोई दूसरा अक्षर आज़माएँ, या इनमें से कोई चुनें';

  @override
  String get kidsMoviesTitle => 'मेरी फ़िल्में';

  @override
  String get kidsMoviesEmpty => 'यहाँ अभी कोई फ़िल्म नहीं है';

  @override
  String get kidsGamesTitle => 'मेरे गेम';

  @override
  String get kidsGamesEmpty => 'यहाँ अभी कोई गेम नहीं है';

  @override
  String kidsHomeGreeting(String name) {
    return 'हाय, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names से पूछें';
  }

  @override
  String get kidsModeAskSubtitle =>
      'किड्स मोड बंद करने के लिए उन्हें संदेश भेजता है';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first या $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names के जवाब की प्रतीक्षा हो रही है';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title ने हाँ कहा';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ने कहा, अभी नहीं';
  }

  @override
  String get kidsModeAskEnded =>
      'किसी ने जवाब नहीं दिया। आप बाद में फिर पूछ सकते हैं।';

  @override
  String get kidsModeAskFailed => 'संदेश नहीं जा सका। दोबारा कोशिश करें।';

  @override
  String kidsAskTitle(String name) {
    return '$name किड्स मोड छोड़ना चाहते हैं';
  }

  @override
  String kidsAskBody(String name) {
    return 'मंज़ूरी देने पर $name के डिवाइस पर किड्स मोड बंद हो जाएगा।';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name के लिए किड्स मोड बंद हो रहा है';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name के लिए किड्स मोड चालू रहेगा';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ने पहले ही जवाब दे दिया है';
  }

  @override
  String get kidsAskGone => 'यह अनुरोध समाप्त हो गया है';

  @override
  String get kidsAskInKidsMode =>
      'यह डिवाइस किड्स मोड में है, इसलिए किसी बड़े को अपने डिवाइस से जवाब देना होगा।';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name पर स्विच करने के लिए किड्स मोड PIN डालें';
  }

  @override
  String get kidsPlayerWords => 'स्क्रीन पर शब्द';

  @override
  String get kidsPlayerAlmostDone => 'लगभग ख़त्म!';

  @override
  String get pinIncorrect => 'ग़लत पिन';

  @override
  String pinTryAgainIn(String wait) {
    return 'बहुत ज़्यादा प्रयास। $wait में फिर से कोशिश करें।';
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
  String get removeFromPlaylist => 'प्लेलिस्ट से हटाएँ';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist से $item को हटाएँ?';
  }

  @override
  String get removeFromPlaylistFailed => 'प्लेलिस्ट से हटाया नहीं जा सका';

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
  String get playerTooltipPictureInPicture => 'पिक्चर-इन-पिक्चर';

  @override
  String get playerTooltipExitPictureInPicture =>
      'पिक्चर-इन-पिक्चर से बाहर निकलें';

  @override
  String get playerPlayingInPictureInPicture =>
      'पिक्चर-इन-पिक्चर में चल रहा है';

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
  String get playerTooltipMinimize => 'प्लेयर छोटा करें';

  @override
  String get miniPlayerOpenPlayer => 'प्लेयर खोलें';

  @override
  String get contextMenuMarkWatched => 'देखे गए के रूप में चिह्नित करें';

  @override
  String get contextMenuMarkUnwatched => 'न देखे गए के रूप में चिह्नित करें';

  @override
  String get contextMenuAddToFavorites => 'पसंदीदा में जोड़े';

  @override
  String get contextMenuRemoveFromFavorites => 'पसंदीदा से हटाएँ';

  @override
  String get contextMenuGoToSeason => 'सीज़न पर जाएँ';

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
  String get contextMenuRemoveFromCollection => 'कलेक्शन से हटाएँ';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$item को $collection से हटाएँ? यह आइटम आपकी लाइब्रेरी में रहेगा।';
  }

  @override
  String get removeFromCollectionFailed => 'कलेक्शन से हटाया नहीं जा सका';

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
      'इस सर्वर का सर्टिफ़िकेट विश्वसनीय नहीं है. अगर यह आपका अपना सर्वर है और इसमें सेल्फ़-साइन्ड या निजी सर्टिफ़िकेट का इस्तेमाल होता है, तो आप यहाँ इसकी अनुमति दे सकते हैं।';

  @override
  String get clientCertTitle => 'क्लाइंट सर्टिफ़िकेट';

  @override
  String clientCertHost(String host) {
    return '$host के लिए सर्टिफ़िकेट';
  }

  @override
  String get clientCertChooseFile => 'फ़ाइल चुनें';

  @override
  String get clientCertPassword => 'प्रमाणपत्र पासवर्ड';

  @override
  String get clientCertStartUpload => 'फ़ोन से भेजें';

  @override
  String get clientCertUploadHint =>
      'अपने फ़ोन से यह कोड स्कैन करें या उसके ब्राउज़र में यह पता खोलें, फिर फ़ाइल चुनें और उसका पासवर्ड डालें।';

  @override
  String get clientCertStopUpload => 'प्रतीक्षा बंद करें';

  @override
  String get clientCertNoFileData =>
      'फ़ाइल पढ़ी नहीं जा सकी. फिर से कोशिश करें।';

  @override
  String get clientCertPickFailed => 'फ़ाइल पिकर नहीं खोला जा सका।';

  @override
  String get clientCertUploadFailed =>
      'अपलोड पेज शुरू नहीं हो सका. फिर से कोशिश करें।';

  @override
  String get clientCertNoSecureStorage =>
      'इस डिवाइस में सुरक्षित स्टोरेज नहीं है, इसलिए सर्टिफ़िकेट सहेजा नहीं जा सकता. Linux पर libsecret इंस्टॉल करें और फिर से कोशिश करें।';

  @override
  String get clientCertDecodeFailed =>
      'इस फ़ाइल को सर्टिफ़िकेट के रूप में पढ़ा नहीं जा सका. सुनिश्चित करें कि यह .p12 या .pfx फ़ाइल है।';

  @override
  String get clientCertWrongPassword =>
      'इस पासवर्ड से यह सर्टिफ़िकेट अनलॉक नहीं होता।';

  @override
  String get clientCertRequired =>
      'इस सर्वर को क्लाइंट सर्टिफ़िकेट (mTLS) की ज़रूरत है. जारी रखने के लिए इस होस्ट के लिए एक सर्टिफ़िकेट जोड़ें।';

  @override
  String clientCertExpired(String date) {
    return 'इस सर्वर का सर्टिफ़िकेट $date को समाप्त हो गया है. जारी रखने के लिए इसे बदलें।';
  }

  @override
  String get clientCertAddButton => 'क्लाइंट सर्टिफ़िकेट जोड़ें';

  @override
  String get settingsClientCertificates => 'क्लाइंट सर्टिफ़िकेट';

  @override
  String get settingsClientCertificatesSubtitle =>
      'वे सर्टिफ़िकेट जो यह ऐप ऐसे सर्वरों को देता है जिन्हें इनकी ज़रूरत होती है (mTLS)';

  @override
  String get clientCertSubject => 'विषय';

  @override
  String clientCertExpires(String date) {
    return '$date को समाप्त होगा';
  }

  @override
  String get clientCertReplace => 'बदलें';

  @override
  String get clientCertAdd => 'सर्टिफ़िकेट जोड़ें';

  @override
  String get clientCertAddHostPrompt =>
      'किस सर्वर होस्ट को सर्टिफ़िकेट की ज़रूरत है?';

  @override
  String get itemBlockedByParentalControls => 'यह उपलब्ध नहीं है';

  @override
  String get blockedRatingsCeilingHint =>
      'किसी रेटिंग को ब्लॉक करने पर उससे अधिक परिपक्व सभी रेटिंग भी ब्लॉक हो जाती हैं।';

  @override
  String get blockedRatingsUnrankedSection => 'केवल इसी को ब्लॉक करता है';

  @override
  String get settingsHomePage => 'होम पेज';

  @override
  String get settingsTwentyFourHourClock => '24 घंटे की घड़ी';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'जहां भी घड़ी दिखाई दे, वहां 24-घंटे के समय स्वरूपण का उपयोग करें';

  @override
  String get settingsDateFormat => 'तारीख़ का फ़ॉर्मेट';

  @override
  String get settingsDateFormatDescription =>
      'कैलेंडर और रिलीज़ की तारीख़ों के लिए महीना-दिन, दिन-महीना या स्थानीय डिफ़ॉल्ट चुनें';

  @override
  String get dateFormatSystem => 'स्थानीय डिफ़ॉल्ट';

  @override
  String get dateFormatMonthDay => 'महीना / दिन (नवंबर 10)';

  @override
  String get dateFormatDayMonth => 'दिन / महीना (10 नवंबर)';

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
      'जब सर्वर में लाइव टीवी लाइब्रेरी हो, तब नेविगेशन बार में लाइव टीवी बटन दिखाएँ';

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
  String get useNativeEmulator => 'नेटिव एमुलेशन';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS वेब प्लेयर के बजाय नेटिव कोर से गेम चलाएँ';

  @override
  String get emulatorCores => 'एमुलेटर कोर';

  @override
  String get emulatorCoresSubtitle =>
      'गेम को नेटिव रूप से चलाने के लिए सिस्टम डाउनलोड करें';

  @override
  String get emulatorCoresDescription =>
      'चुनें कि कौन-से सिस्टम इंस्टॉल करने हैं. कोर libretro प्रोजेक्ट द्वारा उपलब्ध कराए जाते हैं और गेम को ब्राउज़र व्यू के बजाय नेटिव रूप से चलाने देते हैं।';

  @override
  String get emulatorCoreDownloading => 'डाउनलोड';

  @override
  String get emulatorCoreUnavailable => 'इस डिवाइस के लिए उपलब्ध नहीं';

  @override
  String get emulatorCoreDownloadFailed =>
      'कोर डाउनलोड नहीं हो सका. अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system की सेटिंग्स को डिफ़ॉल्ट पर रीसेट करें';
  }

  @override
  String get emulatorCoreSettingsReset => 'सेटिंग्स डिफ़ॉल्ट पर रीसेट हो गईं।';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'सेटिंग्स रीसेट नहीं हो सकीं. अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get downloadedGames => 'डाउनलोड किए गए गेम';

  @override
  String get downloadedGamesSubtitle => 'गेम फ़ाइलों का स्पेस खाली करें';

  @override
  String get downloadedGamesDescription =>
      'गेम चलने से पहले इस डिवाइस पर कॉपी किए जाते हैं. स्पेस खाली करने के लिए पूरे हो चुके गेम हटा दें. सेव डेटा सर्वर पर सुरक्षित रहता है और हटाया नहीं जाता।';

  @override
  String get downloadedGamesEmpty =>
      'अभी तक इस डिवाइस पर कोई गेम डाउनलोड नहीं किया गया है।';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count गेम, $size';
  }

  @override
  String get removeAllDownloadedGames => 'सभी हटाएँ';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'क्या $title को इस डिवाइस से हटाएँ? अगली बार चलाने पर यह फिर से डाउनलोड होगा।';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'क्या इस डिवाइस से सभी डाउनलोड किए गए गेम हटाएँ? अगली बार चलाने पर ये फिर से डाउनलोड होंगे।';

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
    return '$segment सेगमेंट';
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
  String get settingsSkipButtonAutoHide => 'स्किप बटन अपने आप छिपाएँ';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'कुछ सेकंड बाद इंट्रो और आउट्रो छोड़ें बटन अपने आप छिप जाएगा।';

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
      'स्क्रीन पर फ़िट होने के लिए वीडियो को कैसे स्केल किया जाना चाहिए।';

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
  String get settingsRedetectDisplay => 'डिस्प्ले फिर से पहचानें';

  @override
  String get settingsRedetectDisplayDescription =>
      'टीवी से फिर से जाँचें कि वह किन HDR फ़ॉर्मेट को सपोर्ट करता है. अगर टीवी या रिसीवर देर से चालू करने पर Dolby Vision या HDR10 टाइटल ट्रांसकोड हो रहे हों, तो इसका इस्तेमाल करें।';

  @override
  String get settingsDisplayIsSdr => 'मेरा टीवी HDR नहीं है';

  @override
  String get settingsDisplayIsSdrDescription =>
      'इस डिस्प्ले के लिए HDR सपोर्ट की जानकारी भेजना बंद करें. इसका इस्तेमाल तभी करें जब डिटेक्शन में बार-बार ऐसा HDR दिखे जिसे आपका टीवी असल में दिखा नहीं सकता।';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'डिस्प्ले फिर से पहचाना गया: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'कोई HDR फ़ॉर्मेट नहीं मिला';

  @override
  String get settingsDisplayMarkedSdr => 'डिस्प्ले SDR के रूप में सहेजा गया';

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
  String get settingsHideControlsAfter => 'कंट्रोल छुपाने का समय';

  @override
  String get settingsHideControlsAfterDescription =>
      'आख़िरी बार बटन दबाने, टैप करने या माउस हिलाने के बाद प्लेयर कंट्रोल स्क्रीन पर कितनी देर दिखेंगे।';

  @override
  String get settingsHdrControlsDimming => 'HDR में कंट्रोल डिम करें';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR वीडियो के पास सफ़ेद रंग ज़्यादा तेज़ दिखता है, इसलिए प्लेबैक के दौरान प्लेयर कंट्रोल इतने डिम हो जाते हैं।';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'बाहरी डिकोडर के लिए बिटस्ट्रीम AC3';

  @override
  String get settingsCinemaMode => 'सिनेमा मोड';

  @override
  String get settingsCinemaModeSubtitle =>
      'मुख्य फीचर से पहले ट्रेलर/प्रीरोल चलाएं';

  @override
  String get settingsCinemaModeEpisodes => 'एपिसोड के लिए सिनेमा मोड';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'टीवी एपिसोड से पहले प्री-रोल भी चलाएँ';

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
      'HDR10+ के साथ Dolby Vision को HDR10+ के रूप में चलाएँ';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'जिन वीडियो में HDR10+ भी है, उनसे Dolby Vision लेयर हटा दें. अगर ऐसे वीडियो में आवाज़ आती है लेकिन स्क्रीन काली रहती है, तो इसे चालू करें।';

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
  String get libraryCardTitles => 'पोस्टर के नीचे शीर्षक';

  @override
  String get libraryCardTitlesDescription =>
      'लाइब्रेरी ग्रिड में हर आइटम के आर्टवर्क के नीचे उसका शीर्षक और विवरण दिखाएँ।';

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
      'यह थीम डाउनलोड नहीं हो सकी. अपना कनेक्शन जांचें और फिर से कोशिश करें।';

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
      'आपके सर्वर की थीम और थीम स्टोर से सहेजी गई थीम. यहाँ केवल थीम स्टोर की थीम ही हटाई जा सकती हैं।';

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
  String get themePreview => 'प्रीव्यू';

  @override
  String get themePreviewKeep => 'रखना';

  @override
  String get themePreviewRevert => 'पहले जैसा करें';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName का अपना लेआउट है';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'क्या इस डिवाइस पर भी इसका लेआउट इस्तेमाल करें? इससे ये सेटिंग्स बदलेंगी: $settings।';
  }

  @override
  String get themeLayoutUse => 'इसका लेआउट उपयोग करें';

  @override
  String get themeLayoutKeepMine => 'मेरी सेटिंग्स रखें';

  @override
  String get themeLayoutRestore => 'मेरा पिछला लेआउट वापस लाएँ';

  @override
  String get themeLayoutScreens => 'विवरण पेज लेआउट';

  @override
  String get themeLayoutMediaBar => 'मीडिया बार लेआउट';

  @override
  String get themeScreenLayouts => 'थीम का लेआउट उपयोग करें';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName ऊपर दिए गए मोड के बजाय मीडिया बार को अपने तरीके से व्यवस्थित करता है';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName ऊपर दिए गए स्टाइल के बजाय इस पेज को अपने तरीके से व्यवस्थित करता है';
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
  String get homeRowsStyleCarousel => 'कैरोसेल';

  @override
  String get homeRowsSection => 'होम पंक्तियाँ';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'क्लासिक में हर पंक्ति का इमेज टाइप और इन्फ़ो ओवरले बना रहता है। मॉडर्न पोर्ट्रेट-से-बैकड्रॉप पंक्तियों का उपयोग करता है।';

  @override
  String get modernCardsOnMyMediaRow =>
      '\'मेरा मीडिया\' पंक्ति पर आधुनिक कार्ड';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'कस्टमाइज़ करने योग्य पोस्टर दिखाएँ जो फ़ोकस होने पर बड़े हो जाते हैं. हमेशा लैंडस्केप थंबनेल दिखाने के लिए इसे बंद करें।';

  @override
  String get homeRowsAllRows => 'सभी पंक्तियाँ';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'सभी पंक्तियों के अनुसार सेट पंक्तियाँ इसका उपयोग करती हैं';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'सभी पंक्तियों के अनुसार सेट पंक्तियों के लिए कार्ड इमेज';

  @override
  String get homeRowTypeCarouselDescription => 'पंक्ति के नीचे विवरण पैनल';

  @override
  String get homeRowTypeModernDescription => 'कार्ड के नीचे संक्षिप्त जानकारी';

  @override
  String get homeRowTypeClassicDescription =>
      'इमेज का प्रकार चुनें, विवरण होम के ऊपर दिखता है';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'कार्ड अपना आकार बनाए रखते हैं, कोई विवरण नहीं';

  @override
  String get homeRowFollowAllRows => 'सभी पंक्तियों के अनुसार';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'अभी $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'सभी पंक्तियों के अनुसार ($type)';
  }

  @override
  String get homeRowDetailsOn => 'विवरण चालू';

  @override
  String get homeRowDetailsOff => 'विवरण बंद';

  @override
  String get homeRowDetailsCarouselDescription =>
      'पंक्ति के नीचे के पैनल में फ़ोकस किए गए आइटम का विवरण दिखाएँ';

  @override
  String get homeRowDetailsModernDescription =>
      'कार्ड के नीचे फ़ोकस किए गए आइटम की रेटिंग और सारांश दिखाएँ';

  @override
  String get homeRowDetailsClassicDescription =>
      'होम के ऊपर फ़ोकस किए गए आइटम का विवरण दिखाएँ';

  @override
  String get homeRowImageTypeDescription => 'इस पंक्ति के लिए कार्ड इमेज';

  @override
  String get homeRowOptions => 'विकल्प';

  @override
  String get homeRowShowOnHome => 'होम पर दिखाएँ';

  @override
  String get homeRowMusicNote =>
      'संगीत पंक्तियों में कवर चौकोर रहते हैं और विवरण नहीं दिखता, इसलिए यहाँ कैरोसेल, इमेज प्रकार और विवरण के विकल्प उपलब्ध नहीं हैं।';

  @override
  String get homeRowMyMediaNote =>
      'मेरा मीडिया अपनी लाइब्रेरी टाइल बनाए रखता है और विवरण नहीं दिखाता, इसलिए यहाँ कैरोसेल, इमेज प्रकार और विवरण के विकल्प उपलब्ध नहीं हैं।';

  @override
  String get homeRowMergedNextUpNote =>
      'देखना जारी रखें में मर्ज किया गया है, जो इस पंक्ति का लुक तय करता है।';

  @override
  String get sortOrder => 'क्रम';

  @override
  String get ascending => 'बढ़ता क्रम';

  @override
  String get descending => 'अवरोही';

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
      'पसंदीदा पंक्तियों को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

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
      'कलेक्शन पंक्तियों को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

  @override
  String get collectionsRowShowEpisodes => 'अलग-अलग एपिसोड दिखाएँ';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'हर एपिसोड को अलग-अलग दिखाने के लिए टीवी शो का विस्तार करें।';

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
      'शैली पंक्तियों को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

  @override
  String get genresRowItems => 'शैली पंक्ति आइटम';

  @override
  String get genresRowItemsDescription =>
      'शैली पंक्तियों में फ़िल्में, सीरीज़ या दोनों दिखाएँ।';

  @override
  String get displayStudiosRows => 'स्टूडियो पंक्ति दिखाएँ';

  @override
  String get displayStudiosRowsSubtitle =>
      'होम सेक्शन में \'स्टूडियो\' पंक्ति दिखाएँ।';

  @override
  String get sinceYouWatched => 'क्योंकि आपने देखा';

  @override
  String get sinceYouWatchedRowTitle => 'क्योंकि आपने देखा';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'क्योंकि आपने \"$title\" देखा';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return '\'क्योंकि आपने देखा\' पंक्ति $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      '\'क्योंकि आपने देखा\' पंक्तियाँ दिखाएँ';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'होम सेक्शन में \'क्योंकि आपने देखा\' पंक्तियाँ दिखाएँ और कस्टमाइज़ करें।';

  @override
  String get sinceYouWatchedSource => 'सुझाव स्रोत';

  @override
  String get sinceYouWatchedSourceDescription =>
      'सुझाव का स्रोत चुनें (Moonfin सुझाव का कस्टम लोकल एल्गोरिथ्म, आपके मीडिया सर्वर से सर्वर सुझाव, या TMDb के समानता मेट्रिक्स. ध्यान दें: ऑनलाइन सुझावों के लिए Seerr इंटीग्रेशन ज़रूरी है)।';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'सर्वर की सिफ़ारिशें';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb समानता';

  @override
  String get sinceYouWatchedSourceType => 'स्रोत प्रकार';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'सुझाए जाने वाले आइटम का प्रकार चुनें';

  @override
  String get sinceYouWatchedSourceItem => 'स्रोत आइटम';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'चुनें कि सुझाव किस स्रोत आइटम पर आधारित हों';

  @override
  String get sinceYouWatchedRecentlyWatched => 'हाल ही में देखा गया';

  @override
  String get sinceYouWatchedNumRows => 'जोड़ी जाने वाली पंक्तियों की संख्या';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'दिखाने के लिए \'क्योंकि आपने देखा\' पंक्तियों की संख्या चुनें (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'पहले देखे गए आइटम शामिल करें';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'सुझावों में देखे गए आइटम शामिल करें';

  @override
  String get studiosRowSorting => 'स्टूडियो पंक्ति क्रम';

  @override
  String get studiosRowSortingDescription =>
      'नाम, हाल ही में जोड़े गए और अन्य विकल्पों के अनुसार स्टूडियो पंक्ति।';

  @override
  String get studiosRowSortOrderDescription => 'बढ़ता या घटता क्रम चुनें।';

  @override
  String get selectStudiosToInclude => 'शामिल करने के लिए स्टूडियो चुनें';

  @override
  String get selectStudiosToIncludeDescription =>
      'चुनें कि होम पंक्ति में कौन-से स्टूडियो शामिल किए जाएँ।';

  @override
  String get selectAllStudios => 'सबका चयन करें';

  @override
  String get deselectAllStudios => 'सभी का चयन हटाएँ';

  @override
  String get tvStudiosFilter => 'टीवी स्टूडियो';

  @override
  String get movieStudiosFilter => 'फ़िल्म स्टूडियो';

  @override
  String get selectedStudiosFilter => 'चुने गए स्टूडियो';

  @override
  String get unselectedStudiosFilter => 'नहीं चुने गए स्टूडियो';

  @override
  String get filtersHeader => 'फिल्टर';

  @override
  String get showHeader => 'दिखाएँ';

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
      'प्लेलिस्ट पंक्तियों को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

  @override
  String get playlistsRowShowEpisodes => 'अलग-अलग एपिसोड दिखाएँ';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'हर एपिसोड को अलग-अलग दिखाने के लिए टीवी शो का विस्तार करें।';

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
      'ऑडियो पंक्तियों को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

  @override
  String get sorting => 'क्रम';

  @override
  String get imdbRowsSorting => 'IMDb रो क्रम';

  @override
  String get imdbRowsSortingDescription =>
      'IMDb रो को नाम, रिलीज़ तारीख़, रेटिंग आदि के अनुसार क्रमबद्ध करें।';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb रो को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

  @override
  String get tmdbRowsSorting => 'TMDB रो क्रम';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB रो को नाम, रिलीज़ तारीख़, रेटिंग आदि के अनुसार क्रमबद्ध करें।';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB रो को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

  @override
  String get seerrRowsSorting => 'Seerr रो क्रम';

  @override
  String get seerrRowsSortingDescription =>
      'Seerr रो को नाम, रिलीज़ तारीख़, रेटिंग आदि के अनुसार क्रमबद्ध करें।';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr रो को बढ़ते या घटते क्रम में क्रमबद्ध करें।';

  @override
  String get externalRowSortDefault => 'डिफ़ॉल्ट (लिस्ट क्रम)';

  @override
  String get externalRowSortName => 'नाम';

  @override
  String get externalRowSortReleaseDate => 'रिलीज़ की तारीख';

  @override
  String get externalRowSortRating => 'रेटिंग';

  @override
  String get externalRowSortPopularity => 'लोकप्रियता';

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
  String get locallyDecodedCodecs => 'लोकल रूप से डिकोड होने वाले कोडेक';

  @override
  String get transcodeTargetCodecs => 'ट्रांसकोड टारगेट कोडेक';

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
  String get hevcSoftwareDirectPlay => 'HEVC डायरेक्ट प्ले (सॉफ़्टवेयर डिकोड)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      '1080p तक के HEVC वीडियो को सर्वर से ट्रांसकोड कराने के बजाय मूल फ़ाइल से चलाएँ. यह Apple TV इसे सॉफ़्टवेयर में डिकोड करता है, इसलिए भारी 10-bit या ज़्यादा बिटरेट वाली फ़ाइलें रुक-रुक कर चल सकती हैं।';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 डायरेक्ट प्ले (सॉफ़्टवेयर डिकोड)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'HDR10 समेत 1080p से ऊपर के AV1 वीडियो को सर्वर से ट्रांसकोड कराने के बजाय मूल फ़ाइल से चलाएँ. यह डिवाइस AV1 को सॉफ़्टवेयर में डिकोड करता है, इसलिए भारी 4K या ज़्यादा बिटरेट वाली फ़ाइलें रुक-रुक कर चल सकती हैं।';

  @override
  String get cadenceSlowdown => '60 Hz टीवी पर स्मूद 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'फ़्रेम रेट मिलान बंद होने पर, 24 fps वीडियो को 0.1% धीमा चलाएँ ताकि बिना फ़्रेम ड्रॉप किए यह टीवी पर सहज चले. रिसीवर पर ऑडियो पासथ्रू होने पर यह लागू नहीं होता।';

  @override
  String get upscaleLowResolutionVideo => '1080p से कम वीडियो अपस्केल करें';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'आपकी स्क्रीन के अनुसार SD और 720p वीडियो को शार्प बनाता है. इसके लिए iOS, tvOS या macOS 26 ज़रूरी है और इसमें ज़्यादा पावर लगती है. HDR और Dolby Vision सामान्य रूप से चलते हैं।';

  @override
  String get upscaleFullHdVideo => '1080p वीडियो अपस्केल करें';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K टीवी जैसी 1080p से बड़ी स्क्रीन पर 1080p वीडियो को शार्प बनाता है. इसके लिए iOS, tvOS या macOS 26 ज़रूरी है और इसमें ज़्यादा पावर लगती है. Apple TV पर, Dolby Digital Plus में Dolby Atmos साधारण सराउंड साउंड की तरह चलता है।';

  @override
  String get upscaleAnimationLineArt => 'लाइन आर्ट से एनीमे अपस्केल करें';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      '1080p तक के एनिमेटेड शो और Anime शैली के सभी कंटेंट पर ड्रॉन एनिमेशन के लिए बने स्केलर का उपयोग करता है. इसके लिए iOS, tvOS या macOS 26 ज़रूरी है और इसमें ज़्यादा पावर लगती है।';

  @override
  String get hdrToneMapping => 'HDR टोन मैपिंग';

  @override
  String get hdrToneMappingDescription =>
      'इसे अपनी स्क्रीन की पीक ब्राइटनेस पर सेट करें, ताकि उससे अधिक ब्राइटनेस वाले HDR10 टाइटल स्क्रीन के बजाय Moonfin में टोन मैप हो सकें. इसके लिए tvOS या macOS 26 ज़रूरी है. Dolby Vision और HDR10+ सामान्य रूप से चलते हैं. Apple TV पर, Dolby Digital Plus में Dolby Atmos साधारण सराउंड साउंड की तरह चलता है।';

  @override
  String get binauralHeadphones => 'हेडफ़ोन के लिए बाइनॉरल ऑडियो';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 और 7.1 ऑडियो को 3D स्टीरियो के रूप में चलाता है, ताकि सराउंड साउंड आपके चारों ओर से सुनाई दे. केवल हेडफ़ोन कनेक्ट होने पर काम करता है।';

  @override
  String get atmosSpeakerLayout => 'Atmos स्पीकर लेआउट';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 जैसे वीडियो पर Dolby Atmos बनाए रखता है जिन्हें Apple TV खुद डिकोड करता है. अपने रिसीवर या साउंडबार का स्पीकर लेआउट चुनें, या Atmos न होने पर इसे बंद रखें।';

  @override
  String get loudnessTarget => 'लाउडनेस टारगेट';

  @override
  String get loudnessTargetDescription =>
      'धीमी आवाज़ वाली फ़िल्मों और शो को एक समान लाउडनेस तक बढ़ाता है. यह कभी किसी आवाज़ को कम नहीं करता. इसके चालू रहने पर Atmos साधारण सराउंड के रूप में चलता है और पासथ्रू बंद रहता है।';

  @override
  String get loudnessTargetStandard => 'स्टैंडर्ड (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'तेज़ (-16 LUFS)';

  @override
  String get bufferAhead => 'आगे का बफ़र';

  @override
  String get bufferAheadDescription =>
      'वीडियो चलने के दौरान वह कितना आगे तक लोड हो. ज़्यादा बफ़र धीमे कनेक्शन में मदद करता है लेकिन ज़्यादा स्टोरेज लेता है. लाइव टीवी और ट्रांसकोड वीडियो पर इसका असर नहीं पड़ता।';

  @override
  String get bufferAheadWholeVideo => 'पूरा वीडियो';

  @override
  String get cadenceTipTitle => 'फ़्रेम रेट मिलान चालू करें';

  @override
  String get cadenceTipMessage =>
      'यह वीडियो आपके टीवी के मौजूदा रीफ़्रेश रेट पर सहज रूप से नहीं चल सकता. अपने Apple TV पर सेटिंग्स > वीडियो और ऑडियो > कंटेंट मिलान खोलें और फ़्रेम रेट मिलान चालू करें।';

  @override
  String get cadenceTipSlowdownHint =>
      'या Moonfin में प्लेबैक > क्वालिटी और डिकोडिंग के तहत \'60 Hz टीवी पर स्मूद 24 fps\' चालू करें।';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV पर वीडियो प्लेबैक आपके चुने हुए बाहरी ऐप में खोलें।';

  @override
  String get externalPlayerLiveTvOnly => 'केवल लाइव टीवी';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'लाइव टीवी के लिए बाहरी प्लेयर का उपयोग करें और बाकी सब कुछ बिल्ट-इन प्लेयर में चलाएँ।';

  @override
  String get automaticQueuing => 'स्वचालित क्यूइंग';

  @override
  String get preferSdhSubtitles => 'SDH सबटाइटल को प्राथमिकता दें';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'अपने आप चुनते समय SDH/CC सबटाइटल ट्रैक को प्राथमिकता दें।';

  @override
  String get preferTextSubtitles => 'टेक्स्ट सबटाइटल को प्राथमिकता दें';

  @override
  String get preferTextSubtitlesSubtitle =>
      'इमेज-आधारित फ़ॉर्मैट (PGS, VobSub) के बजाय टेक्स्ट-आधारित सबटाइटल (SRT, VTT) को प्राथमिकता दें।';

  @override
  String get preferExternalSubtitles => 'बाहरी सबटाइटल को प्राथमिकता दें';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'एम्बेडेड ट्रैक के बजाय बाहरी सबटाइटल फ़ाइलों को प्राथमिकता दें।';

  @override
  String get rewindSubtitles => 'छोटे रिवाइंड पर सबटाइटल';

  @override
  String get rewindSubtitlesDescription =>
      'सबटाइटल बंद होने पर, 30 सेकंड या उससे कम पीछे जाने से प्लेबैक उसी जगह पहुँचने तक वे दिखाई देंगे।';

  @override
  String get quickSubtitleToggle => 'क्विक सबटाइटल टॉगल';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'कंट्रोल छिपे होने पर ऊपर बटन दबाएँ या सबटाइटल चालू/बंद करने के लिए रिमोट पर CC बटन को एक बार दबाएँ. ट्रैक चुनने के लिए CC बटन दबाकर रखें।';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'सबटाइटल चालू/बंद करने के लिए सबटाइटल बटन पर टैप करें. ट्रैक चुनने के लिए इसे दबाकर रखें।';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'सबटाइटल चालू/बंद करने के लिए C दबाएँ या सबटाइटल बटन पर क्लिक करें. ट्रैक चुनने के लिए बटन दबाकर रखें।';

  @override
  String get quickSubtitleToggleToast => 'सबटाइटल टॉगल नोटिफ़िकेशन';

  @override
  String get quickSubtitleToggleToastDescription =>
      'सबटाइटल को तुरंत चालू/बंद करते समय संक्षिप्त नोटिफ़िकेशन दिखाएँ।';

  @override
  String get playerSubtitlesOff => 'सबटाइटल: बंद';

  @override
  String playerSubtitlesOn(String track) {
    return 'सबटाइटल: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'कोई सबटाइटल उपलब्ध नहीं';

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
  String get personWebsite => 'आधिकारिक वेबसाइट';

  @override
  String get watchWithGroup => 'ग्रुप के साथ देखें';

  @override
  String get watchPartyGroupSubtitles => 'सभी के लिए सबटाइटल';

  @override
  String get watchPartyOwnSubtitles => 'हर किसी की अपनी पसंद';

  @override
  String get watchPartyLobby => 'लॉबी में';

  @override
  String get watchPartyUpNextLabel => 'अगला देखें';

  @override
  String get watchPartyRoomSettings => 'रूम सेटिंग्स';

  @override
  String get watchPartyCodeOrLink => 'रूम कोड या इनवाइट लिंक';

  @override
  String get watchPartyCopyInvite => 'इनवाइट लिंक कॉपी करें';

  @override
  String get watchPartyInviteCopied => 'इनवाइट लिंक कॉपी हो गया';

  @override
  String get watchPartyLetEveryoneVote => 'सभी को फ़िल्मों पर वोट देने दें';

  @override
  String get watchPartyVoteHelp =>
      'सभी के वोट करने के लिए फ़िल्में जोड़ें, फिर अपनी पसंद की फ़िल्म चलाएँ. टीवी एपिसोड अब भी आपकी ही पसंद से चलेंगे।';

  @override
  String get watchPartyGuestVoteHelp =>
      'आप जो देखना चाहते हैं, उसके लिए वोट करें. होस्ट इनमें से एक चलाएंगे।';

  @override
  String get watchPartySearchMovies => 'फ़िल्में खोजें';

  @override
  String get watchPartyNoSuggestions =>
      'अभी वोट करने के लिए कोई फ़िल्म नहीं है।';

  @override
  String get watchPartySuggested => 'वॉच पार्टी वोट में जोड़ा गया';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वोट',
      one: '$count वोट',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'वॉच पार्टी';

  @override
  String get watchPartyUnavailable =>
      'यह सर्वर वॉच पार्टी की सुविधा नहीं देता।';

  @override
  String get watchPartyRoomCode => 'रूम कोड';

  @override
  String get watchPartyStart => 'वॉच पार्टी शुरू करें';

  @override
  String get watchPartyPickTitle =>
      'सबके लिए क्या चलाना है, यह चुनने के लिए कोई टाइटल खोलें और \'ग्रुप के साथ देखें\' चुनें।';

  @override
  String get watchPartyWaitingForHost => 'होस्ट के कुछ चुनने का इंतज़ार है।';

  @override
  String get watchPartyShareCode =>
      'बाकी लोग अपनी वॉच पार्टी स्क्रीन से इस कोड के ज़रिए जुड़ सकते हैं।';

  @override
  String get watchPartyReconnecting => 'फिर से कनेक्ट हो रहा है..।';

  @override
  String get watchPartyOffline => 'ऑफ़लाइन';

  @override
  String get watchPartyStartForEveryone => 'सभी के लिए शुरू करें';

  @override
  String watchPartyResumeAt(String time) {
    return '$time से जारी रखें';
  }

  @override
  String get watchPartyStartFromBeginning => 'शुरुआत से चलाएँ';

  @override
  String watchPartyResumeWhere(String name) {
    return 'जहाँ $name ने छोड़ा था, यानी यहाँ मौजूद सभी में सबसे शुरुआती स्थान।';
  }

  @override
  String get watchPartyResumeEarliest =>
      'वह सबसे शुरुआती जगह जहाँ तक यहाँ कोई सदस्य पहुँचा है।';

  @override
  String get watchPartyResumeYours =>
      'जहाँ आपने छोड़ा था. सभी वहीं से शुरू करेंगे।';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोगों ने इसे अभी तक शुरू नहीं किया है.',
      one: '1 व्यक्ति ने इसे अभी तक शुरू नहीं किया है.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'लॉबी में वापस जाएँ';

  @override
  String get watchPartyGuestsCanPause => 'मेहमान चला और रोक सकते हैं';

  @override
  String get watchPartyEnd => 'सभी के लिए समाप्त करें';

  @override
  String get watchPartyEnded => 'वॉच पार्टी समाप्त हो गई है।';

  @override
  String get watchPartyStaged => 'वॉच पार्टी के लिए चुना गया';

  @override
  String watchPartyUpNext(String title) {
    return 'अगला: $title';
  }

  @override
  String get watchParties => 'SyncPlay सक्षम';

  @override
  String get watchPartyStartWith => 'पार्टी इसके साथ शुरू करें';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'चैट, रिएक्शन और वोटिंग. Moonbase पर चलता है।';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin का अपना फ़ीचर. अन्य Jellyfin ऐप्स के दोस्त शामिल हो सकते हैं।';

  @override
  String get watchPartyServiceNote =>
      'आप दोनों तरह के रूम में शामिल हो सकते हैं. इससे केवल यह तय होता है कि आप क्या शुरू करते हैं।';

  @override
  String get watchPartyDuringParty => 'पार्टी के दौरान';

  @override
  String get watchPartyChatOverlay => 'वीडियो के ऊपर चैट दिखाएँ';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'नए मैसेज कुछ सेकंड के लिए दिखते हैं';

  @override
  String get watchPartyAlerts => 'पार्टी अलर्ट';

  @override
  String get watchPartyAlertsSubtitle =>
      'इस सर्वर पर कोई पार्टी शुरू होने पर मुझे सूचना दें';

  @override
  String get watchPartyJoinWithCode => 'कोड से जुड़ें';

  @override
  String get watchPartyOnThisServer => 'इस सर्वर पर';

  @override
  String watchPartyCountOnServer(int count) {
    return 'इस सर्वर पर $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'शामिल होने के लिए आपके पास उस आइटम का एक्सेस होना चाहिए. आखिरी व्यक्ति के जाने पर रूम बंद हो जाता है।';

  @override
  String get watchPartyRoomsEmpty =>
      'वे पार्टियाँ यहाँ दिखती हैं जिन्हें आप देख सकते हैं. किसी से कोड मिला है? कोड से जुड़ें चुनें।';

  @override
  String get watchPartyPasteHint =>
      'यहाँ इनवाइट लिंक पेस्ट करना भी काम करेगा. फ़ोन पर यह लिंक Moonfin को सीधे पार्टी में खोलता है।';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count देख रहे हैं',
      one: '$count देख रहे हैं',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name की पार्टी';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'सभी का नियंत्रण';

  @override
  String get watchPartyVotingNow => 'क्या देखें, इस पर वोटिंग चल रही है';

  @override
  String get watchPartyNeedsMoonbase =>
      'वॉच पार्टियों के लिए इस सर्वर पर Moonbase ज़रूरी है';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'सर्वर चलाने वाले से Moonbase प्लगइन इंस्टॉल करने को कहें. Jellyfin पर इसके बिना भी SyncPlay काम करता है।';

  @override
  String get watchPartyWrongPin => 'यह PIN सही नहीं है. फिर से कोशिश करें।';

  @override
  String get watchPartyTooManyTries =>
      'बहुत ज़्यादा कोशिशें की गईं. एक मिनट प्रतीक्षा करें।';

  @override
  String get watchPartyFull => 'यह पार्टी भर चुकी है।';

  @override
  String get watchPartyNoSuchCode => 'उस कोड वाला कोई रूम नहीं है।';

  @override
  String get watchPartyNoAccess =>
      'वे जो देख रहे हैं, उसका एक्सेस आपके पास नहीं है।';

  @override
  String get watchPartyRemoved => 'होस्ट ने आपको पार्टी से हटा दिया है।';

  @override
  String get watchPartyYours => 'आपकी वॉच पार्टी';

  @override
  String get watchPartyInviteHint =>
      'इसे किसी भी चैट में पेस्ट करें. यह इस सर्वर पर एक पेज खोलता है जिसमें \'Moonfin में खोलें\' बटन होता है।';

  @override
  String get watchPartySendInvite => 'आमंत्रण भेजें';

  @override
  String get watchPartyScanInvite =>
      'आमंत्रण लिंक पाने के लिए अपने फ़ोन से स्कैन करें, फिर वहाँ से भेजें. या बस कोड साझा करें।';

  @override
  String get watchPartyStartsTogether =>
      'चलाने पर सभी के प्लेयर की अधिकतम 10 सेकंड प्रतीक्षा होती है, फिर 3, 2, 1 की उल्टी गिनती शुरू होती है।';

  @override
  String get watchPartyStatusInSync => 'सिंक में';

  @override
  String get watchPartyStatusCatchingUp => 'बराबरी पर आ रहा है';

  @override
  String get watchPartyStatusBuffering => 'बफ़र हो रहा है';

  @override
  String get watchPartyStatusNotWatching => 'नहीं देख रहे';

  @override
  String get watchPartyStatusReady => 'तैयार';

  @override
  String get watchPartyStatusJoining => 'जुड़ रहे हैं';

  @override
  String get watchPartyHost => 'होस्ट';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name के प्लेयर की प्रतीक्षा हो रही है';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्लेयर की प्रतीक्षा हो रही है',
      one: '$count प्लेयर की प्रतीक्षा हो रही है',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'फिर भी $seconds सेकंड में शुरू हो रहा है';
  }

  @override
  String get watchPartyStartingTogether => 'साथ में शुरू हो रहा है';

  @override
  String watchPartyToastPaused(String name) {
    return '$name ने रोका';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name ने फिर से चलाया';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time पर पहुँच गए';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name शामिल हुए';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name बाहर चले गए';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name ने $title पर स्विच किया';
  }

  @override
  String get watchPartyToastYouAreHost => 'अब आप होस्ट हैं';

  @override
  String watchPartyToastNewHost(String name) {
    return 'अब $name होस्ट हैं';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'अब सभी प्लेबैक नियंत्रित कर सकते हैं';

  @override
  String get watchPartyToastHostControls =>
      'अब प्लेबैक का कंट्रोल केवल होस्ट के पास है';

  @override
  String get watchPartyOnlyHostControls =>
      'केवल होस्ट ही प्लेबैक कंट्रोल कर सकते हैं।';

  @override
  String get watchPartyToastReconnecting =>
      'पार्टी से दोबारा कनेक्ट हो रहा है..।';

  @override
  String get watchPartyToastReconnected => 'पार्टी में वापस जुड़ गए';

  @override
  String watchPartyToastEnded(String name) {
    return '$name ने पार्टी समाप्त कर दी';
  }

  @override
  String get watchPartyChat => 'चैट';

  @override
  String get watchPartySendToParty => 'पार्टी में भेजें';

  @override
  String get watchPartyBackToClose => 'बंद करने के लिए वापस दबाएँ';

  @override
  String get watchPartyType => 'प्रकार';

  @override
  String get watchPartyReplyHaha => 'हाहा';

  @override
  String get watchPartyReplyNoWay => 'अरे नहीं';

  @override
  String get watchPartyReplyPausePlease => 'कृपया रोकें';

  @override
  String get watchPartyReplyBrb => 'अभी वापस';

  @override
  String get watchPartyReplyAgain => 'फिर से!';

  @override
  String get watchPartyReactionLove => 'प्यार';

  @override
  String get watchPartyReactionHaha => 'हाहा';

  @override
  String get watchPartyReactionWow => 'वाह';

  @override
  String get watchPartyReactionSad => 'उदास';

  @override
  String get watchPartyReactionFire => 'फ़ायर';

  @override
  String get watchPartyReactionPopcorn => 'पॉपकॉर्न';

  @override
  String get watchPartyMakeHost => 'होस्ट बनाएँ';

  @override
  String get watchPartyEveryoneControls => 'सभी प्लेबैक नियंत्रित कर सकते हैं';

  @override
  String get watchPartyEveryoneControlsHint =>
      'कोई भी चला, रोक और स्किप कर सकता है';

  @override
  String get watchPartyRoomPin => 'रूम PIN';

  @override
  String get watchPartyRoomPinHint => 'किसी के शामिल होने से पहले PIN माँगें';

  @override
  String get watchPartyPinDigits => '4 से 8 अंक';

  @override
  String get watchPartyLeave => 'बाहर निकलें';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'छोड़ें · $name होस्ट करेंगे';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name ने वॉच पार्टी शुरू की';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count लॉबी में',
      one: '$title · $count लॉबी में',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'यह होम पर वॉच पार्टी में सबसे ऊपर है';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'यह इनवाइट उस सर्वर के लिए है जिसे आपने अभी तक नहीं जोड़ा है, $address. शामिल होने के लिए इसे जोड़ें और साइन इन करें।';
  }

  @override
  String get disk => 'डिस्क';

  @override
  String get openInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get achievementBadges => 'उपलब्धि बैज';

  @override
  String get achievementBadgesSubtitle =>
      'जो आप देखते हैं, उससे मिले बैज, रैंक और क्वेस्ट';

  @override
  String get achievementsBadges => 'बैज';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total में से $unlocked बैज';
  }

  @override
  String get achievementsUnlockToasts => 'अनलॉक सूचनाएँ';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'बैज अनलॉक होने पर सूचना दिखाएँ';

  @override
  String get achievementsUnlockedNotification => 'उपलब्धि अनलॉक हुई';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उपलब्धियाँ अनलॉक हुईं',
      one: '$count उपलब्धि अनलॉक हुई',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count और';
  }

  @override
  String get achievementsQuests => 'क्वेस्ट';

  @override
  String achievementsQuestCount(int count) {
    return '$count पूर्ण';
  }

  @override
  String get achievementsLeaderboard => 'लीडरबोर्ड';

  @override
  String get achievementsLeaderboardSubtitle =>
      'इस सर्वर के अन्य यूज़र की तुलना में आपकी स्थिति';

  @override
  String get achievementsRecap => 'रीकैप';

  @override
  String get achievementsRecapSubtitle => 'आपने हाल ही में क्या देखा';

  @override
  String get achievementsLibraryCompletion => 'लाइब्रेरी पूर्णता';

  @override
  String achievementsLibraryCount(int count) {
    return '$count लाइब्रेरी';
  }

  @override
  String achievementsScore(int score) {
    return '$score अंक';
  }

  @override
  String get achievementsScoreLabel => 'स्कोर';

  @override
  String get achievementsTopRank => 'शीर्ष रैंक प्राप्त';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier तक पहुँचने के लिए $points अंक';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days दिन की स्ट्रीक';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'सर्वश्रेष्ठ: $days दिन';
  }

  @override
  String get achievementsShowcase => 'शोकेस';

  @override
  String get achievementsUnlocked => 'अनलॉक किए गए';

  @override
  String get achievementsLocked => 'लॉक';

  @override
  String get achievementsNothingHere => 'यहाँ अभी कुछ नहीं है।';

  @override
  String get achievementsHiddenBadge => 'छिपी हुई उपलब्धि';

  @override
  String achievementsUnlockedOn(String date) {
    return '$date को अनलॉक किया गया';
  }

  @override
  String achievementsPoints(int points) {
    return '$points अंक';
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
  String get achievementsRerollDaily => 'दैनिक क्वेस्ट रीरोल करें';

  @override
  String get achievementsRerollWeekly => 'साप्ताहिक क्वेस्ट रीरोल करें';

  @override
  String get achievementsRerollOffer => 'इस सेट को दूसरे सेट से बदलें';

  @override
  String get achievementsRerollSpentDaily =>
      'आज उपयोग हो चुका, मध्यरात्रि UTC को फिर उपलब्ध होगा';

  @override
  String get achievementsRerollSpentWeekly =>
      'इस सप्ताह उपयोग हो चुका, सोमवार UTC को फिर उपलब्ध होगा';

  @override
  String get achievementsRerollConfirm => 'क्या इन क्वेस्ट को रीरोल करें?';

  @override
  String get achievementsRerollConfirmBody =>
      'आपको हर दिन एक और हर सप्ताह एक रीरोल मिलता है, और इससे वह उपयोग हो जाएगा।';

  @override
  String get achievementsRerollFailed =>
      'उन क्वेस्ट को रीरोल नहीं किया जा सका।';

  @override
  String get achievementsSuggested => 'देखने के लिए सुझाए गए आइटम';

  @override
  String get achievementsNoSuggestions => 'इस बैज के लिए कोई सुझाव नहीं है।';

  @override
  String get achievementsProgressLabel => 'प्रगति';

  @override
  String get achievementsLoadout => 'लोडआउट';

  @override
  String get achievementsLoadoutSubtitle =>
      'खर्च करने के लिए स्कोर और आपके पास मौजूद बूस्ट';

  @override
  String get achievementsAppearance => 'दिखावट';

  @override
  String get achievementsAppearanceSubtitle =>
      'आपकी प्रोफ़ाइल का अवतार और शीर्षक';

  @override
  String get achievementsAvatars => 'अवतार';

  @override
  String get achievementsTitles => 'टाइटल';

  @override
  String get achievementsEquipped => 'उपयोग में';

  @override
  String get achievementsOwned => 'आपके पास है';

  @override
  String achievementsEarnedAt(int score) {
    return '$score लाइफ़टाइम स्कोर पर अर्जित';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'इस सर्वर पर लगाने के लिए कोई अवतार या शीर्षक नहीं है।';

  @override
  String get achievementsAppearanceFailed =>
      'प्रोफ़ाइल का लुक बदला नहीं जा सका।';

  @override
  String get achievementsPowerUps => 'पावर-अप';

  @override
  String get achievementsStats => 'आँकड़े';

  @override
  String get achievementsStatsSubtitle => 'आपके रिकॉर्ड और सर्वर की स्थिति';

  @override
  String get achievementsStatsWatched => 'देखा गया';

  @override
  String get achievementsStatsBests => 'सर्वश्रेष्ठ रिकॉर्ड';

  @override
  String get achievementsStatsHabits => 'आदतें';

  @override
  String get achievementsStatsVariety => 'विविधता';

  @override
  String get achievementsStatsServer => 'यह सर्वर';

  @override
  String get achievementsStatsClock => 'आप कब देखते हैं';

  @override
  String get achievementsStatItems => 'देखे गए आइटम';

  @override
  String get achievementsStatMovies => 'देखी गई फ़िल्में';

  @override
  String get achievementsStatSeries => 'पूरी की गई सीरीज़';

  @override
  String get achievementsStatHours => 'देखे गए घंटे';

  @override
  String get achievementsStatDays => 'देखे गए दिन';

  @override
  String get achievementsStatRewatches => 'फिर से देखे गए';

  @override
  String get achievementsStatBestWatchStreak => 'सबसे लंबी वॉच स्ट्रीक';

  @override
  String get achievementsStatBestLoginStreak => 'सबसे लंबी लॉगिन स्ट्रीक';

  @override
  String get achievementsStatMostEpisodes => 'एक दिन में सबसे ज़्यादा एपिसोड';

  @override
  String get achievementsStatMostMovies => 'एक दिन में सबसे ज़्यादा फ़िल्में';

  @override
  String get achievementsStatLongestItem => 'सबसे लंबा एकल आइटम';

  @override
  String get achievementsStatBestCombo => 'सर्वश्रेष्ठ कॉम्बो';

  @override
  String get achievementsStatLateNight => 'देर रात के सेशन';

  @override
  String get achievementsStatEarlyMorning => 'सुबह-सुबह के सेशन';

  @override
  String get achievementsStatWeekend => 'वीकेंड सेशन';

  @override
  String get achievementsStatDaysSignedIn => 'साइन इन किए गए दिन';

  @override
  String get achievementsStatLibraries => 'खोली गई लाइब्रेरी';

  @override
  String get achievementsStatGenres => 'देखी गई शैलियाँ';

  @override
  String get achievementsStatDecades => 'देखे गए दशक';

  @override
  String get achievementsStatCountries => 'देखे गए देश';

  @override
  String get achievementsStatLanguages => 'देखी गई भाषाएँ';

  @override
  String get achievementsStatUsers => 'उपयोगकर्ताओं';

  @override
  String get achievementsStatBadgesUnlocked => 'अनलॉक किए गए बैज';

  @override
  String get achievementsStatScoreEarned => 'अर्जित स्कोर';

  @override
  String get achievementsStatCommonBadge => 'सबसे आम बैज';

  @override
  String get achievementsActivity => 'गतिविधि';

  @override
  String get achievementsActivitySubtitle =>
      'सर्वर पर हाल ही में क्या अनलॉक हुआ';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user ने $badge अनलॉक किया';
  }

  @override
  String get achievementsShop => 'शॉप';

  @override
  String get achievementsShopSubtitle => 'और बूस्ट के लिए स्कोर खर्च करें';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty =>
      'फ़िलहाल बिक्री के लिए कुछ उपलब्ध नहीं है।';

  @override
  String get achievementsBuyConfirm => 'इसे खरीदें?';

  @override
  String get achievementsBuyConfirmBody => 'यह सीधे आपके स्कोर बैंक से कटेगा।';

  @override
  String get achievementsBuyFailed => 'वह खरीदा नहीं जा सका।';

  @override
  String get achievementsScoreBank => 'स्कोर बैंक';

  @override
  String get achievementsBoost => 'XP बूस्ट';

  @override
  String get achievementsBoostBody =>
      'एक घंटे के लिए स्कोर दोगुना करता है. इसे दोबारा इस्तेमाल करने पर एक घंटे का समय फिर से शुरू हो जाता है।';

  @override
  String get achievementsDoubleCredit => 'डबल क्रेडिट';

  @override
  String get achievementsDoubleCreditBody =>
      'आप जो अगला आइटम पूरा करेंगे, उसकी गिनती बैज के लिए दोगुनी होगी।';

  @override
  String get achievementsStreakFreeze => 'स्ट्रीक फ़्रीज़';

  @override
  String get achievementsStreakFreezeBody =>
      'एक छूटे हुए दिन की भरपाई करता है. सिर्फ़ एक ही जमा किया जा सकता है।';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आपके पास',
      one: '1 आपके पास',
      zero: 'कोई नहीं',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'अभी सक्रिय';

  @override
  String get achievementsUsePowerUp => 'इस पावर-अप का उपयोग करें?';

  @override
  String get achievementsUsePowerUpBody => 'पुष्टि करते ही यह खर्च हो जाएगा।';

  @override
  String get achievementsPowerUpFailed =>
      'उस पावर-अप का उपयोग नहीं किया जा सका।';

  @override
  String get achievementsHours => 'घंटे';

  @override
  String get achievementsStreak => 'स्ट्रीक';

  @override
  String get achievementsPeriodWeek => 'सप्ताह';

  @override
  String get achievementsPeriodMonth => 'महीना';

  @override
  String get achievementsPeriodYear => 'साल';

  @override
  String achievementsDaysWatched(int count) {
    return '$count दिन देखा';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count बैज मिले';
  }

  @override
  String get achievementsTopDirectors => 'शीर्ष निर्देशक';

  @override
  String get achievementsTopActors => 'शीर्ष कलाकार';

  @override
  String get achievementsLoadFailed => 'आपकी उपलब्धियाँ लोड नहीं हो सकीं।';

  @override
  String get friends => 'दोस्त';

  @override
  String get friendsSubtitle =>
      'देखें कौन ऑनलाइन है और इस सर्वर पर लोगों से चैट करें';

  @override
  String get friendsShowButton => 'दोस्त बटन दिखाएँ';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges प्लगइन से दोस्त और चैट';

  @override
  String get friendsMessages => 'संदेश';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपठित संदेश',
      one: '1 अपठित संदेश',
      zero: 'कोई अपठित संदेश नहीं',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'दोस्ती के अनुरोध';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आपकी प्रतीक्षा में',
      one: '1 आपकी प्रतीक्षा में',
      zero: 'कुछ भी लंबित नहीं',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'दोस्त जोड़ें';

  @override
  String get friendsAddSubtitle => 'इस सर्वर पर लोगों को खोजें';

  @override
  String get friendsPrivacy => 'प्राइवेसी';

  @override
  String get friendsPrivacySubtitle => 'आपके दोस्त क्या देख सकते हैं';

  @override
  String get friendsOnline => 'ऑनलाइन';

  @override
  String get friendsOffline => 'ऑफ़लाइन';

  @override
  String get friendsNone =>
      'अभी कोई दोस्त नहीं है. उन्हें यहाँ देखने के लिए इस सर्वर से लोगों को जोड़ें।';

  @override
  String friendsWatching(String title) {
    return '$title देख रहे हैं';
  }

  @override
  String friendsLastWatched(String title) {
    return 'आख़िरी बार $title देखा';
  }

  @override
  String friendsLastSeen(String time) {
    return 'आख़िरी बार $time देखा गया';
  }

  @override
  String get friendsLoadFailed =>
      'यह लोड नहीं हो सका. अपना कनेक्शन जाँचें और फिर से प्रयास करें।';

  @override
  String get friendsActionFailed =>
      'ऐसा नहीं हो सका. थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get friendsIncoming => 'आपकी प्रतीक्षा में';

  @override
  String get friendsOutgoing => 'आपके द्वारा भेजे गए';

  @override
  String get friendsNoRequests => 'कोई फ़्रेंड रिक्वेस्ट नहीं है।';

  @override
  String get friendsAccept => 'स्वीकार करें';

  @override
  String get friendsDecline => 'गिरावट';

  @override
  String get friendsCancelRequest => 'अनुरोध रद्द करें';

  @override
  String friendsRequestFrom(String name) {
    return '$name आपसे दोस्ती करना चाहते हैं';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'क्या आप $name को भेजा गया अनुरोध वापस लेना चाहते हैं?';
  }

  @override
  String get friendsSearchHint => 'लोग खोजें';

  @override
  String get friendsNoMatches => 'उस नाम से कोई नहीं मिला।';

  @override
  String friendsRequestSent(String name) {
    return '$name को अनुरोध भेजा गया';
  }

  @override
  String get friendsSendRequest => 'दोस्त के रूप में जोड़ें';

  @override
  String get friendsSendMessage => 'संदेश भेजें';

  @override
  String friendsOpenItem(String title) {
    return '$title खोलें';
  }

  @override
  String get friendsRemove => 'दोस्त हटाएँ';

  @override
  String friendsRemoveBody(String name) {
    return '$name को अपने दोस्तों की सूची से हटाएँ? आप उन्हें बाद में फिर से जोड़ सकते हैं।';
  }

  @override
  String get friendsBlock => 'ब्लॉक करें';

  @override
  String get friendsUnblock => 'अनब्लॉक करें';

  @override
  String friendsBlockBody(String name) {
    return '$name को ब्लॉक करें? आप दोनों में से कोई भी एक-दूसरे को सीधे मैसेज नहीं भेज पाएगा. आपके साझा ग्रुप चैट खुले रहेंगे।';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'क्या $name को अनब्लॉक करें?';
  }

  @override
  String get friendsBlocked => 'ब्लॉक किए गए यूज़र';

  @override
  String friendsProfileHidden(String name) {
    return '$name ने अपनी प्रोफ़ाइल निजी रखी है।';
  }

  @override
  String get friendsAppearOffline => 'ऑफ़लाइन दिखें';

  @override
  String get friendsAppearOfflineSubtitle => 'दोस्त आपको हमेशा ऑफ़लाइन देखेंगे';

  @override
  String get friendsHideNowPlaying => 'जो देख रहे हैं, उसे छिपाएँ';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'दोस्त आपको ऑनलाइन देखेंगे, लेकिन यह नहीं कि क्या चल रहा है';

  @override
  String get friendsHideLastWatched => 'आखिरी बार देखा गया आइटम छिपाएँ';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'ऑफ़लाइन रहने पर दोस्त यह नहीं देख पाएँगे कि आपने पिछली बार क्या देखा था';

  @override
  String get friendsMessageNotifications => 'मैसेज सूचनाएँ';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'जब कोई दोस्त आपको संदेश भेजे तो बैनर दिखाएँ';

  @override
  String get friendsMuteDuringPlayback => 'प्लेबैक के दौरान म्यूट करें';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'वीडियो या गेम चलते समय कोई मैसेज बैनर नहीं';

  @override
  String get friendsSaveFailed => 'आपकी सेटिंग्स सहेजी नहीं जा सकीं।';

  @override
  String get chatNew => 'नया मैसेज';

  @override
  String get chatNewSubtitle => 'किसी दोस्त के साथ चैट शुरू करें';

  @override
  String get chatNewGroup => 'नया ग्रुप';

  @override
  String get chatNewGroupSubtitle => 'एक साथ कई दोस्तों से चैट करें';

  @override
  String get chatNone => 'अभी कोई मैसेज नहीं है।';

  @override
  String get chatYou => 'आप';

  @override
  String chatYouSaid(String text) {
    return 'आप: $text';
  }

  @override
  String get chatPhoto => 'फ़ोटो';

  @override
  String get chatEmoji => 'इमोजी';

  @override
  String get chatEmojiSearch => 'इमोजी खोजें';

  @override
  String get chatNoRecentEmoji => 'कोई हालिया इमोजी नहीं';

  @override
  String get chatViewPhoto => 'फ़ोटो देखें';

  @override
  String get chatHint => 'संदेश लिखें';

  @override
  String get chatAttach => 'फ़ोटो भेजें';

  @override
  String get chatEdited => 'संपादित';

  @override
  String get chatSeen => 'देखा गया';

  @override
  String get chatSent => 'भेजा गया';

  @override
  String get chatEditing => 'संदेश संपादित हो रहा है';

  @override
  String get chatMessageOptions => 'मैसेज विकल्प';

  @override
  String get chatDeleteBody => 'क्या यह संदेश सभी के लिए हटा दें?';

  @override
  String get chatClear => 'बातचीत साफ़ करें';

  @override
  String get chatClearBody => 'क्या इस चैट का हर संदेश सभी के लिए हटा दें?';

  @override
  String get chatGroupInfo => 'ग्रुप जानकारी';

  @override
  String get chatGroupName => 'समूह नाम';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सदस्य',
      one: '1 सदस्य',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'ओनर';

  @override
  String get chatAdmin => 'व्यवस्थापक';

  @override
  String get chatMakeAdmin => 'एडमिन बनाएँ';

  @override
  String get chatRemoveAdmin => 'एडमिन पद हटाएँ';

  @override
  String get chatRemoveMember => 'ग्रुप से हटाएँ';

  @override
  String get chatAddMember => 'लोगों को जोड़ें';

  @override
  String get chatNobodyToAdd => 'जोड़ने के लिए और कोई बाकी नहीं है।';

  @override
  String get chatLeave => 'समूह छोड़ दें';

  @override
  String get chatLeaveBody =>
      'क्या इस ग्रुप से बाहर निकलना चाहते हैं? फिर से जुड़ने के लिए किसी को आपको वापस जोड़ना होगा।';

  @override
  String get chatCreate => 'समूह बनाना';

  @override
  String get chatPickMembers => 'कम से कम दो दोस्त चुनें';

  @override
  String chatNewMessageFrom(String name) {
    return '$name का नया मैसेज';
  }

  @override
  String get chatImageTooLarge => 'यह इमेज 8 MB से बड़ी है।';

  @override
  String get chatImageUnsupported =>
      'केवल PNG, JPEG, GIF और WebP इमेज ही भेजी जा सकती हैं।';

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
  String get analyticsLibraryShare => 'लाइब्रेरी के अनुसार आइटम का हिस्सा';

  @override
  String get analyticsTopRating => 'सबसे आम रेटिंग';

  @override
  String get analyticsTypicalRuntime => 'सामान्य अवधि';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% आइटम';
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
  String get audiobookFullTimeline => 'पूरी टाइमलाइन';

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
    return 'जोड़े जाने की तारीख: $date';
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
    return 'ऑडियो कोडेक ($codec) सीधे समर्थित नहीं है।';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'सुझाव: यदि आपका ऑडियो रिसीवर या साउंडबार $codec को सपोर्ट करता है, तो ऑडियो सेटिंग्स में ऑडियो पासथ्रू चालू करें।';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ऑडियो चैनल की संख्या (${channels}ch) प्लेयर की सीमा से अधिक है।';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'सुझाव: ऑडियो सेटिंग्स में \'अधिकतम ऑडियो चैनल\' या मल्टीचैनल डाउनमिक्सिंग एडजस्ट करें।';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'डायरेक्ट प्ले बंद है, इसलिए ASS/SSA सबटाइटल के लिए ट्रांसकोडिंग ज़रूरी है।';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'सुझाव: बिना ट्रांसकोड के सीधे चलाने के लिए प्लेबैक सेटिंग्स में \'ASS/SSA डायरेक्ट प्ले\' चालू करें।';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'डायरेक्ट प्ले बंद होने के कारण PGS सबटाइटल के लिए ट्रांसकोडिंग ज़रूरी है।';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'सुझाव: बिना ट्रांसकोड के सीधे चलाने के लिए प्लेबैक सेटिंग्स में \'PGS डायरेक्ट प्ले\' चालू करें।';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'सबटाइटल फ़ॉर्मेट ($codec) सीधे समर्थित नहीं है और इसे बर्न-इन करना होगा।';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'फ़ाइल बिटरेट ($fileBitrate) निर्धारित स्ट्रीमिंग सीमा ($maxBitrate) से अधिक है।';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'फ़ाइल बिटरेट ($fileBitrate) सर्वर पर सेट स्ट्रीमिंग सीमा ($maxBitrate) से अधिक है।';
  }

  @override
  String get transcodeBitrateHint =>
      'सुझाव: डायरेक्ट स्ट्रीमिंग की अनुमति देने के लिए प्लेबैक सेटिंग्स में \'अधिकतम स्ट्रीमिंग बिटरेट\' बढ़ाएँ।';

  @override
  String get transcodeResolutionHint =>
      'सुझाव: डायरेक्ट स्ट्रीमिंग की अनुमति देने के लिए प्लेबैक सेटिंग्स में \'अधिकतम रेज़ोल्यूशन\' बढ़ाएँ।';

  @override
  String get transcodeVideoRangeNotSupported =>
      'यह डिस्प्ले वीडियो डायनामिक रेंज (जैसे Dolby Vision / HDR) को सपोर्ट नहीं करता है।';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision प्रोफ़ाइल 7 एन्हांसमेंट लेयर डायरेक्ट प्ले बंद है।';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'सुझाव: यदि आपका डिस्प्ले इसे सपोर्ट करता है, तो प्लेबैक सेटिंग्स में \'Dolby Vision प्रोफ़ाइल 7 डायरेक्ट प्ले\' चालू करें।';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'यूज़र सेटिंग्स के अनुसार Dolby Vision फ़ॉलबैक के लिए ट्रांसकोड को प्राथमिकता दी गई है।';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'सुझाव: ट्रांसकोड से बचने के लिए प्लेबैक सेटिंग्स में \'Dolby Vision फ़ॉलबैक\' को \'HDR10 के रूप में चलाएँ\' पर सेट करें।';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'कनेक्टेड डिस्प्ले से HDR या Dolby Vision सपोर्ट की जानकारी नहीं मिली।';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'कनेक्टेड डिस्प्ले में Dolby Vision फ़ॉलबैक के लिए ज़रूरी HDR10 सपोर्ट नहीं है।';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ऑडियो सैंपल रेट समर्थित नहीं है।';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ऑडियो बिट डेप्थ समर्थित नहीं है।';

  @override
  String get transcodeRefFramesNotSupported =>
      'वीडियो रेफ़रेंस फ़्रेम प्लेयर की सीमा से अधिक हैं।';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'एनामॉर्फ़िक वीडियो समर्थित नहीं है।';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'इंटरलेस्ड वीडियो समर्थित नहीं है।';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'सेकेंडरी ऑडियो स्ट्रीम के लिए ट्रांसकोडिंग ज़रूरी है।';

  @override
  String get transcodeDirectPlayError =>
      'इस मीडिया फ़ॉर्मैट के लिए डायरेक्ट प्ले समर्थित नहीं है।';

  @override
  String get sortServerOrder => 'सर्वर क्रम';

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
    return 'क्रम: $option';
  }

  @override
  String get playlistSortOptions => 'प्लेलिस्ट क्रम विकल्प';

  @override
  String playlistSortPill(String sort) {
    return 'क्रम: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'फ़िल्टर: $filter';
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
  String get addToWatchlist => 'वॉचलिस्ट में जोड़ें';

  @override
  String get removeFromWatchlist => 'वॉचलिस्ट से हटाएँ';

  @override
  String get watchlistUpdateFailed => 'वॉचलिस्ट अपडेट नहीं हो सकी';

  @override
  String get adminSearchParameters => 'खोज पैरामीटर';

  @override
  String get adminCurrentMetadata => 'मौजूदा मेटाडेटा';

  @override
  String get adminLabelYear => 'साल';

  @override
  String get adminReplaceImages => 'मौजूदा इमेज बदलें';

  @override
  String get adminBackToSearch => 'खोज पैरामीटर पर वापस जाएँ';

  @override
  String get grouping => 'ग्रुपिंग';

  @override
  String get groupByType => 'प्रकार के अनुसार समूह बनाएँ';

  @override
  String get playlistTypes => 'प्लेलिस्ट के प्रकार';

  @override
  String get playlistTypeVideo => 'वीडियो';

  @override
  String get playlistTypeMusicVideo => 'म्यूज़िक वीडियो';

  @override
  String get playlistTypeAudio => 'ऑडियो (संगीत)';

  @override
  String get playlistTypeAudiobook => 'ऑडियोबुक';

  @override
  String get playlistTypeBook => 'किताब';

  @override
  String get playlistTypePhoto => 'फ़ोटो';

  @override
  String get playlistTypeMixed => 'मिश्रित';

  @override
  String get videoPlaylistsSection => 'वीडियो प्लेलिस्ट';

  @override
  String get musicVideoPlaylistsSection => 'म्यूज़िक वीडियो प्लेलिस्ट';

  @override
  String get audioPlaylistsSection => 'ऑडियो प्लेलिस्ट';

  @override
  String get audiobookPlaylistsSection => 'ऑडियोबुक प्लेलिस्ट';

  @override
  String get bookPlaylistsSection => 'बुक प्लेलिस्ट';

  @override
  String get photoPlaylistsSection => 'फ़ोटो प्लेलिस्ट';

  @override
  String get mixedPlaylistsSection => 'मिश्रित प्लेलिस्ट';

  @override
  String get currentTime => 'वर्तमान समय';

  @override
  String get playbackTimeDisplay => 'प्रोग्रेस बार समय';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'चुनें कि प्लेबैक प्रोग्रेस बार के आस-पास कौन-से समय लेबल दिखें।';

  @override
  String get playbackTimeTotal => 'कुल अवधि';

  @override
  String get playbackTimeRemaining => 'बचा हुआ समय';

  @override
  String get playbackTimeEndsAt => 'समाप्ति समय';

  @override
  String get playbackTimeElapsed => 'बीता हुआ समय';

  @override
  String get playbackTimeVideoSection => 'वीडियो प्लेयर';

  @override
  String get playbackTimeMusicSection => 'म्यूज़िक प्लेयर';

  @override
  String get playbackTimeSlotDescription =>
      'चुनें कि यहाँ क्या दिखाया जाए, या इसे छिपाएँ।';

  @override
  String get playbackTimeAboveBarLeft => 'बार के ऊपर, बाएँ';

  @override
  String get playbackTimeAboveBarCenter => 'बार के ऊपर, बीच में';

  @override
  String get playbackTimeAboveBarRight => 'बार के ऊपर, दाएँ';

  @override
  String get playbackTimeBelowBarLeft => 'बार के नीचे, बाएँ';

  @override
  String get playbackTimeBelowBarCenter => 'बार के नीचे, बीच में';

  @override
  String get playbackTimeBelowBarRight => 'बार के नीचे, दाएँ';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'चुनें कि म्यूज़िक प्रोग्रेस बार के दाईं ओर क्या दिखाया जाए।';

  @override
  String get groupByTitle => 'समूह बनाएँ';

  @override
  String get groupByDecade => 'दशक (वर्ष)';

  @override
  String get groupByParentalRating => 'पैरेंटल रेटिंग';

  @override
  String get groupByStudio => 'स्टूडियो';

  @override
  String get showAlphabeticalFilters => 'वर्णमाला दिखाएँ';

  @override
  String get libraryFolderView => 'फ़ोल्डर व्यू';

  @override
  String get personalRatingStyle => 'पर्सनल रेटिंग स्टाइल';

  @override
  String get personalRatingThumbs => 'पसंद / नापसंद';

  @override
  String get personalRatingStars => '5 स्टार';

  @override
  String get personalRatingNumeric => '10 में से संख्यात्मक स्कोर';

  @override
  String get personalRatingIntervals => 'रेटिंग अंतराल';

  @override
  String get personalRatingIntervalWhole => 'पूर्ण (1)';

  @override
  String get personalRatingIntervalHalf => 'आधा (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'चौथाई (0.25)';

  @override
  String get rate => 'रेट करें';

  @override
  String get like => 'पसंद';

  @override
  String get dislike => 'नापसंद';

  @override
  String get personalRatingClear => 'रेटिंग हटाएँ';

  @override
  String get personalRatingRated => 'रेटिंग दी गई';

  @override
  String get personalRatingMine => 'मेरी रेटिंग';

  @override
  String get personalRatingSaveFailed => 'रेटिंग सहेजी नहीं जा सकी';

  @override
  String get increase => 'बढ़ाएँ';

  @override
  String get decrease => 'घटाएँ';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'जारी';

  @override
  String get filterUnreleased => 'अभी रिलीज़ नहीं';

  @override
  String get filterTrailers => 'ट्रेलर';

  @override
  String get filterExtras => 'एक्स्ट्रा';

  @override
  String get filterThemeSongs => 'थीम गीत';

  @override
  String get filterThemeVideos => 'थीम वीडियो';

  @override
  String get source => 'स्रोत';

  @override
  String get years => 'साल';

  @override
  String get audioLanguage => 'ऑडियो भाषा';

  @override
  String get subtitleLanguage => 'सबटाइटल भाषा';

  @override
  String get clearFilters => 'फ़िल्टर साफ़ करें';

  @override
  String get seerrShortcutsRow => 'Seerr ब्राउज़';

  @override
  String get seerrReleased => 'रिलीज़';

  @override
  String get seerrMinRating => 'न्यूनतम रेटिंग';

  @override
  String get seerrMinVotes => 'न्यूनतम वोट';

  @override
  String get seerrOriginalLanguage => 'मूल भाषा';

  @override
  String get seerrRuntime => 'क्रम';

  @override
  String get seerrStatusReturning => 'जारी';

  @override
  String get seerrStatusPlanned => 'योजनाबद्ध';

  @override
  String get seerrStatusInProduction => 'निर्माणाधीन';

  @override
  String get seerrStatusCanceled => 'रद्द किया गया';

  @override
  String get seerrStatusPilot => 'पायलट';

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
  String get subtitleHdrSeparate => 'अलग HDR स्टाइल';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR में सफ़ेद रंग SDR की तुलना में कहीं ज़्यादा चमकदार होता है, इसलिए यहाँ हल्की स्टाइल आँखों की चकाचौंध से बचाती है';

  @override
  String get subtitleBold => 'बोल्ड टेक्स्ट';

  @override
  String get subtitleStrokeWidth => 'टेक्स्ट आउटलाइन की मोटाई';

  @override
  String get subtitleFont => 'फ़ॉन्ट';

  @override
  String get subtitleFontDescription =>
      'पहली बार चुनने पर फ़ॉन्ट Google Fonts से डाउनलोड होते हैं';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font डाउनलोड नहीं हो सका';
  }

  @override
  String get subtitleShadow => 'टेक्स्ट शैडो';

  @override
  String get subtitleShadowIntensity => 'शैडो की गहराई';

  @override
  String get subtitleShadowOffset => 'शैडो की दूरी';

  @override
  String get subtitleShadowBlur => 'शैडो ब्लर';

  @override
  String get scrollSensitivity => 'स्क्रॉल सेंसिटिविटी';

  @override
  String get scrollSensitivitySubtitle =>
      'माउस व्हील के एक नॉच से कितनी दूरी स्क्रॉल हो';

  @override
  String get mediaDetailsAndSpoilers => 'मीडिया विवरण और स्पॉइलर';

  @override
  String get openTrailersExternally => 'ट्रेलर बाहरी ऐप में खोलें';

  @override
  String get openTrailersExternallySubtitle =>
      'ट्रेलर बिल्ट-इन प्लेयर के बजाय YouTube ऐप या ब्राउज़र में खुलते हैं';

  @override
  String get hideDetailsMediaDescription => 'मीडिया विवरण छिपाएँ';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'फ़िल्म या एपिसोड का विवरण छिपाएँ।';

  @override
  String get toggleMediaDescriptionVisibility =>
      'मीडिया विवरण दिखाएँ या छिपाएँ';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'अलग-अलग विवरण पेज पर मीडिया विवरण छिपाएँ।';

  @override
  String get mediaDescriptionVisibilityTitle => 'मीडिया विवरण दृश्यता';

  @override
  String get hideMediaDescriptionMovie => 'फ़िल्म पेज';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'फ़िल्म विवरण पेज पर विवरण छिपाएँ';

  @override
  String get hideMediaDescriptionShow => 'शो पेज';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'टीवी शो के डिटेल पेजों पर विवरण छिपाएँ';

  @override
  String get hideMediaDescriptionSeason => 'सीज़न पेज';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'सीज़न के डिटेल पेजों पर विवरण छिपाएँ';

  @override
  String get hideMediaDescriptionEpisode => 'एपिसोड पेज';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'एपिसोड के डिटेल पेजों, सीज़न एपिसोड सूचियों और प्लेयर ड्रॉअर में विवरण छिपाएँ';

  @override
  String get hideMediaDescriptionBoxSet => 'कलेक्शन पेज';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'कलेक्शन और बॉक्स सेट पेजों पर विवरण छिपाएँ';

  @override
  String get detailUseSeriesThumbnails => 'सीरीज़ थंबनेल उपयोग करें';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'क्लासिक विवरण पेज पर सभी थंबनेल को सीरीज़ के थंबनेल से बदलें';

  @override
  String get minimalistEpisodeDetails => 'मिनिमलिस्ट एपिसोड विवरण';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'मिनिमलिस्ट के एपिसोड कार्ड पर हर एपिसोड का विवरण, अवधि और प्रगति दिखाएँ।';

  @override
  String get hideHomeMediaDescription => 'मीडिया विवरण छिपाएँ';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'फ़िल्म या एपिसोड का विवरण छिपाएँ।';

  @override
  String get hideHomeWatchProgress => 'देखने की प्रोग्रेस छुपाएँ';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'जिन पोस्टर को आपने देखना शुरू किया है, उन पर प्रोग्रेस बार छुपाएँ।';

  @override
  String get hideHomeUnwatchedCount => 'नहीं देखे गए आइटम की संख्या छिपाएँ';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'कितने एपिसोड देखने बाकी हैं, यह दिखाने वाला बैज छुपाएँ।';

  @override
  String get continueWatchingAndNextUpHeader => 'देखना जारी रखें और अगला देखें';

  @override
  String get setupSkip => 'सेटअप छोड़ें';

  @override
  String get setupNavbarQuestion => 'नेविगेशन कहाँ रखें?';

  @override
  String get setupMediaBarQuestion =>
      'आपकी होम स्क्रीन का ऊपरी हिस्सा कैसा दिखना चाहिए?';

  @override
  String get setupHomeRowsQuestion => 'आपकी पंक्तियाँ कैसी दिखनी चाहिए?';

  @override
  String get setupDetailQuestion =>
      'खोलने पर फ़िल्म या सीरीज़ कैसी दिखनी चाहिए?';

  @override
  String get setupTourQuestion => 'सब तैयार है. यहाँ और भी बहुत कुछ है।';

  @override
  String get setupPlaybackLanguages => 'प्लेबैक भाषाएँ';

  @override
  String get setupOptional => 'वैकल्पिक';

  @override
  String get setupStyleClassic => 'क्लासिक';

  @override
  String get setupStyleModern => 'मॉडर्न';

  @override
  String get setupRowsClassicHint =>
      'कॉम्पैक्ट. स्क्रीन पर एक साथ ज़्यादा पंक्तियाँ।';

  @override
  String get setupRowsModernHint => 'नीचे शीर्षक वाले बड़े कार्ड।';

  @override
  String get setupRowsCarouselHint => 'पोस्टर और उनके नीचे एक बड़ा विवरण पैनल।';

  @override
  String get setupDetailClassicHint => 'सब कुछ केंद्र में एक के नीचे एक।';

  @override
  String get setupDetailModernHint =>
      'सिनेमैटिक, कलाकारों और एक्स्ट्रा के टैब के साथ।';

  @override
  String get setupStyleSpotlight => 'स्पॉटलाइट';

  @override
  String get setupDetailSpotlightHint =>
      'मुख्य बैनर पर केंद्रित, जिसमें कलाकारों और एक्स्ट्रा के लिए पॉप-अप कार्ड हैं।';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'फ़ुल-स्क्रीन, जहाँ टैब के बजाय सेक्शन एक के नीचे एक होते हैं।';

  @override
  String get setupStyleMinimalist => 'मिनिमलिस्ट';

  @override
  String get setupDetailMinimalistHint => 'आर्टवर्क, एक प्ले बटन और एपिसोड।';

  @override
  String get setupStyleStage => 'स्टेज';

  @override
  String get setupDetailStageHint =>
      'पोस्टर आगे की ओर, उसके नीचे चलाएँ बटन और बगल में विवरण।';

  @override
  String get setupStylePremiere => 'प्रीमियर';

  @override
  String get setupDetailPremiereHint =>
      'पूरी स्क्रीन के बैकड्रॉप के बीच में शीर्षक, और बाकी सब पेज में नीचे।';

  @override
  String get setupStyleQuickLook => 'क्विक लुक';

  @override
  String get setupDetailQuickLookHint =>
      'मौजूदा स्क्रीन के ऊपर खुलने वाला ड्रॉअर, जिसमें प्ले और बुनियादी विकल्प मिलते हैं, और पूरा पेज बस एक बटन दूर है।';

  @override
  String get setupStyleFrost => 'फ़्रॉस्ट';

  @override
  String get setupDetailFrostHint =>
      'धुंधले आर्टवर्क के ऊपर ग्लास विंडो में शीर्षक, और बटनों के नीचे टैब।';

  @override
  String get setupStyleMarquee => 'मार्की';

  @override
  String get setupDetailMarqueeHint =>
      'टाइटल के ऊपर चमकते टैब, चलाने के लिए टिकट जैसा बटन, और पेज का हर हिस्सा अपने अलग टैब में।';

  @override
  String get marqueeNowShowing => 'अभी चल रहा है';

  @override
  String get marqueeDirectorsWriters => 'निर्देशक और लेखक';

  @override
  String get marqueePartOf => 'इसका हिस्सा';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'इस डिवाइस पर डायरेक्ट प्ले';

  @override
  String get marqueeEpisodeDetails => 'एपिसोड विवरण';

  @override
  String get marqueeOpenSeason => 'सीज़न खोलें';

  @override
  String get marqueeNowReading => 'अभी पढ़ा जा रहा है';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, किताब $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$count में से अध्याय $number';
  }

  @override
  String get marqueePerson => 'व्यक्ति';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टाइटल में',
      one: '1 टाइटल में',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'जल्द आ रहा है';

  @override
  String get marqueeNotInLibrary => 'आपकी लाइब्रेरी में नहीं है';

  @override
  String marqueeRequestedOn(String date) {
    return '$date को अनुरोध किया गया';
  }

  @override
  String get marqueeArtist => 'कलाकार';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़िल्में',
      one: '1 फ़िल्म',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$count में से $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'आपकी लाइब्रेरी में $count';
  }

  @override
  String get marqueeDirectPlayNo => 'इस डिवाइस पर ट्रांसकोड होता है';

  @override
  String get setupNavbarStyleQuestion => 'बॉटम बार कैसा दिखना चाहिए?';

  @override
  String get setupTopNavbarStyleQuestion => 'टॉप बार कैसा दिखना चाहिए?';

  @override
  String get setupSidebarStyleQuestion => 'साइडबार कैसा दिखना चाहिए?';

  @override
  String get setupNavbarStyleDockHint =>
      'एक फ़्लोटिंग पिल, जिसमें हर टैब के नीचे लेबल होता है।';

  @override
  String get setupNavbarStyleSplitHint =>
      'खोजें के लिए अलग बटन मिलता है, और स्क्रॉल करने पर बार छोटा हो जाता है।';

  @override
  String get setupNavbarStyleStripHint =>
      'निचले किनारे पर पूरी चौड़ाई वाला बार।';

  @override
  String get setupPickALook => 'लुक चुनें';

  @override
  String get setupTourMoreHeader => 'सेटिंग्स में और भी बहुत कुछ है';

  @override
  String get setupTourBulletRequests => 'Seerr अनुरोध';

  @override
  String get setupTourBulletThemes => 'कस्टम थीम';

  @override
  String get setupTourBulletDownloads => 'ऑफ़लाइन डाउनलोड';

  @override
  String get setupTourBulletMore => 'और भी बहुत कुछ';

  @override
  String setupStepOf(int current, int total) {
    return '$total में से चरण $current';
  }

  @override
  String get setupCurrent => 'वर्तमान';

  @override
  String get setupMoonbaseTitle => 'अपने सर्वर में Moonbase जोड़ें';

  @override
  String get setupMoonbaseHint =>
      'एक मुफ़्त सर्वर प्लगइन जो Moonfin की और सुविधाएँ अनलॉक करता है';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase मुफ़्त है और आपके सर्वर पर चलता है। इसके साथ Moonfin को ये सुविधाएँ मिलती हैं:';

  @override
  String get setupMoonbaseAskAdmin =>
      'इसे केवल सर्वर एडमिन ही इंस्टॉल कर सकते हैं. उन्हें यह लिंक भेजें।';

  @override
  String get setupMoonbaseManualSteps =>
      'इसे आपके सर्वर पर इंस्टॉल करने में कुछ चरण लगते हैं। सभी निर्देश इस लिंक पर हैं।';

  @override
  String get setupMoonbaseInstalling => 'Moonbase इंस्टॉल हो रहा है..।';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase इंस्टॉल हो गया है. यह सर्वर रीस्टार्ट होने पर चालू होगा, जिससे अभी चल रहा कोई भी प्लेबैक रुक जाएगा।';

  @override
  String get setupMoonbaseRestarting =>
      'सर्वर रीस्टार्ट हो रहा है. वापस चालू होने पर Moonbase सक्रिय हो जाएगा।';

  @override
  String get moonbaseFeatureSync => 'आपके डिवाइस पर सिंक की गई सेटिंग्स';

  @override
  String get moonbaseFeatureRatings => 'अतिरिक्त रेटिंग और TMDB समीक्षाएँ';

  @override
  String get moonbaseFeatureRows => 'आपकी पसंदीदा सूचियों से कस्टम पंक्तियाँ';

  @override
  String get moonbaseFeatureGames => 'सिंक किए गए सेव वाले रेट्रो गेम';

  @override
  String get moonbaseFeatureCalendar => 'आने वाली रिलीज़ का कैलेंडर';

  @override
  String get moonbaseFeatureCollections => 'हर कलेक्शन के लिए आपका अपना क्रम';

  @override
  String get moonbaseFeatureMessages => 'आपके सर्वर एडमिन के मैसेज';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase इंस्टॉल नहीं हो सका। $error';
  }

  @override
  String get setupTvHint =>
      'प्रीव्यू के लिए ऊपर और नीचे · चुनने के लिए OK · छोड़ने के लिए दो बार वापस';

  @override
  String get setupNavbarTopHint => 'स्क्रीन के सबसे ऊपर टैब।';

  @override
  String get setupNavbarLeftHint => 'बाईं ओर आइकन की एक पतली पट्टी।';

  @override
  String get setupNavbarBottomHint =>
      'निचले किनारे पर टैब, आपके अंगूठे की आसान पहुँच में।';

  @override
  String get setupMediaBarMoonfinHint =>
      'बड़ा आर्टवर्क, जिसके ऊपर टाइटल, विवरण और सारांश दिखाए जाते हैं।';

  @override
  String get setupMediaBarMakdHint =>
      'बड़ा आर्टवर्क, जिसके ऊपर बड़ा टाइटल लोगो प्रमुखता से दिखता है।';

  @override
  String get setupMediaBarBookshelfHint =>
      'शीर्षक शेल्फ़ में किताबों की स्पाइन की तरह सजे होते हैं, और प्रमुख शीर्षक सामने की ओर दिखता है।';

  @override
  String get setupMediaBarGalleryHint =>
      'प्रमुख शीर्षक बड़े रूप में खुलता है, और अगले कुछ शीर्षक उसके बगल में लगे होते हैं।';

  @override
  String get setupMediaBarBannerHint =>
      'आपकी पंक्तियों के ऊपर एक छोटा बैनर, ताकि स्क्रीन पर ज़्यादा पंक्तियाँ आ सकें।';

  @override
  String get setupMediaBarAyaHint =>
      'फ़्रेम वाले पैनल में सबसे पहले आर्टवर्क, और ठीक उसके नीचे आपकी पंक्तियाँ।';

  @override
  String get setupMediaBarOffHint =>
      'कोई फ़ीचर्ड सेक्शन नहीं. होम सीधे आपकी पंक्तियों पर खुलता है।';

  @override
  String get runSetupAgain => 'सेटअप फिर से चलाएँ';

  @override
  String get serverMessages => 'संदेश';

  @override
  String get serverMessagesEmpty => 'आपके सर्वर से अभी कोई संदेश नहीं है';

  @override
  String get serverMessagesMarkAllRead => 'सभी को पढ़ा हुआ चिह्नित करें';

  @override
  String get serverMessagesShowButton => 'संदेश बटन दिखाएँ';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'आपके सर्वर एडमिन द्वारा भेजे गए संदेशों के लिए मेन्यू में एक बटन जोड़ता है';

  @override
  String get showBookDiscoverTab => 'किताब लाइब्रेरी में डिस्कवर दिखाएँ';

  @override
  String get showBookDiscoverTabDescription =>
      'अपनी किताब और ऑडियोबुक लाइब्रेरी में Open Library और LibriVox के टाइटल ब्राउज़ करें';

  @override
  String get bookFoldersAsSeries => 'किताब के फ़ोल्डरों को सीरीज़ मानें';

  @override
  String get bookFoldersAsSeriesDescription =>
      'किताबों के अलग-अलग मेटाडेटा पर निर्भर रहने के बजाय उनके फ़ोल्डर को सीरीज़ मानें';

  @override
  String get autoDownloadNewEpisodes => 'नए एपिसोड ऑटो-डाउनलोड करें';

  @override
  String get autoDownloadStop => 'ऑटो-डाउनलोड बंद करें';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'नए एपिसोड डाउनलोड करता है, एक समय में अधिकतम $count बिना देखे एपिसोड',
      one: 'नए एपिसोड डाउनलोड करता है, एक समय में अधिकतम 1 बिना देखा एपिसोड',
      zero: 'हर नया एपिसोड डाउनलोड करता है',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'चालू • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'ट्रांसकोड की गई क्वालिटी सिर्फ़ Moonfin खुला रहने पर डाउनलोड होती है. ओरिजिनल क्वालिटी बैकग्राउंड में भी डाउनलोड होती है।';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'रुकावट के बाद ट्रांसकोड डाउनलोड वहीं से जारी नहीं रह सकते और दोबारा शुरू होते हैं. ओरिजिनल क्वालिटी के डाउनलोड जारी रखे जा सकते हैं।';

  @override
  String get autoDownloadForegroundOnly =>
      'सिर्फ़ Moonfin खुला रहने पर डाउनलोड होता है';

  @override
  String get autoDownloadQualityTitle => 'ऑटो-डाउनलोड क्वालिटी';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title के लिए ऑटो-डाउनलोड चालू किया गया';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title के लिए ऑटो-डाउनलोड बंद किया गया';
  }

  @override
  String get smartDownloadsSection => 'स्मार्ट डाउनलोड';

  @override
  String get smartDownloadsEnable => 'अगले एपिसोड डाउनलोड करें';

  @override
  String get smartDownloadsEnableDescription =>
      'किसी भी डिवाइस पर एपिसोड पूरा देखने के बाद, Moonfin अगले एपिसोड डाउनलोड करता है. इसके डाउनलोड किए गए एपिसोड देखे जाने के बाद हटा दिए जाते हैं।';

  @override
  String get smartDownloadsKeepReady => 'कितने एपिसोड डाउनलोड रखें';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अगले $count एपिसोड डाउनलोड करके रखता है',
      one: 'अगला एपिसोड डाउनलोड करके रखता है',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'पहले से डाउनलोड एपिसोड आपके डिवाइस पर बने रहेंगे. नई संख्या आगे के डाउनलोड पर लागू होगी।';

  @override
  String get autoDownloadSection => 'ऑटोमैटिक डाउनलोड';

  @override
  String get autoDownloadEnable => 'ऑटोमैटिक डाउनलोड चालू करें';

  @override
  String get autoDownloadEnableSubtitle =>
      'आप जिन सीरीज़ को फ़ॉलो करते हैं, उनके नए एपिसोड डाउनलोड करता है. मौजूदा एपिसोड अब भी मैन्युअल रूप से डाउनलोड किए जा सकते हैं।';

  @override
  String get autoDownloadKeepUnwatched => 'नहीं देखे गए कितने एपिसोड रखें';

  @override
  String get autoDownloadKeepAll => 'सभी';

  @override
  String get autoDownloadDelete => 'डाउनलोड एपिसोड हटाएँ';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'फ़ॉलो की गई सीरीज़ के डाउनलोड किए गए एपिसोड देखने के बाद कब हटाए जाएँ';

  @override
  String get removeWatchedDownloads => 'देखे गए डाउनलोड हटाएँ';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'आपके खुद डाउनलोड किए गए एपिसोड और फ़िल्में कब हटाई जाएँ. सिर्फ़ इसे चालू करने के बाद देखे गए आइटम ही हटाए जाएँगे';

  @override
  String get removeWatchedAsk => 'मुझसे पूछें';

  @override
  String get deleteFinishedDownloadTitle => 'यह डाउनलोड हटाएँ?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'आपने $title पूरा देख लिया है. जगह खाली करने के लिए इसका डाउनलोड हटाएँ, या इसे रखें और दोबारा न पूछें।';
  }

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get keepDownloaded => 'डाउनलोड रखें';

  @override
  String get keepDownloadedSubtitle => 'देखने के बाद इसे अपने-आप कभी न हटाएँ';

  @override
  String get autoDownloadDeleteNever => 'कभी नहीं';

  @override
  String get autoDownloadDeleteImmediately => 'देखने के तुरंत बाद';

  @override
  String get autoDownloadDeleteAfterDay => 'देखने के 1 दिन बाद';

  @override
  String get autoDownloadDeleteAfterWeek => 'देखने के 1 हफ़्ते बाद';

  @override
  String get autoDownloadBackgroundRefresh => 'बैकग्राउंड में जाँच करें';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin बंद रहने पर सिस्टम को समय-समय पर नए एपिसोड की जाँच करने दें';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin के लिए बैकग्राउंड ऐप रीफ़्रेश बंद है. इसे iOS सेटिंग्स में चालू करें।';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android सेटिंग्स में Moonfin के लिए बैकग्राउंड उपयोग सीमित है।';

  @override
  String get autoDownloadCheckNow => 'अभी जाँचें';

  @override
  String get autoDownloadChecking => 'जांच हो रही है..।';

  @override
  String get autoDownloadNeverChecked => 'अभी जाँच नहीं हुई है';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued एपिसोड कतार में',
      one: '1 एपिसोड कतार में',
      zero: 'कुछ नया नहीं',
    );
    return 'पिछली जाँच $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'पिछली जाँच ($when) विफल रही: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'फ़ॉलो की गई सीरीज़';

  @override
  String get autoDownloadNoSubscriptions =>
      'कोई सीरीज़ खोलें और उसके डाउनलोड मेनू से \"नए एपिसोड ऑटो-डाउनलोड करें\" चुनें';

  @override
  String get autoDownloadRemove => 'फ़ॉलो करना बंद करें';

  @override
  String get autoDownloadStorageFull => 'पर्याप्त स्टोरेज नहीं है';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi की प्रतीक्षा हो रही है';

  @override
  String get downloadNotificationRunning => 'डाउनलोड';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'डाउनलोड हो रहा है ($done/$total)';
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
      other: 'डाउनलोड पूरे हुए',
      one: 'डाउनलोड पूरा हुआ',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name ऑफ़लाइन के लिए सहेजा गया';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ऑफ़लाइन के लिए $count आइटम सहेजे गए',
      one: 'ऑफ़लाइन के लिए 1 आइटम सहेजा गया',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एपिसोड',
      one: '1 एपिसोड',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'डाउनलोड विफल';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'रिमोट संदेश';

  @override
  String get serverMessagesNotificationReceived => 'संदेश मिला';

  @override
  String get downloadStorageLimitReached =>
      'स्टोरेज की सीमा पूरी हो गई है. जगह खाली करें या सीमा बढ़ाएँ।';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'पर्याप्त स्टोरेज नहीं है: $needed चाहिए, $free खाली है';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'नए एपिसोड के लिए पर्याप्त स्टोरेज नहीं है';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एपिसोड जगह खाली होने की प्रतीक्षा में हैं.',
      one: '$name के लिए $size जगह चाहिए.',
    );
    return '$_temp0 जगह खाली करें या डाउनलोड सीमा बढ़ाएँ।';
  }

  @override
  String get pageTransitions => 'पेज ट्रांज़िशन';

  @override
  String get pageTransitionsSubtitle =>
      'पेजों के बीच जाते समय फ़ेड का समय तय करता है';

  @override
  String get navigationSpeed => 'नेविगेशन गति';

  @override
  String get navigationSpeedSubtitle =>
      'तय करता है कि फ़ोकस इंडिकेटर आइटम और रो के बीच कितनी तेज़ी से जाता है';

  @override
  String get modernCardsTransitionSpeed => 'मॉडर्न कार्ड ट्रांज़िशन गति';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'फ़ोकस किए गए मॉडर्न कार्ड के बड़े होने पर एनीमेशन की गति बदलता है';

  @override
  String get animationSpeedExtraSlow => 'अत्यधिक धीमा';

  @override
  String get animationSpeedSlow => 'धीमा';

  @override
  String get animationSpeedMedium => 'मध्यम';

  @override
  String get animationSpeedFast => 'तेज़';

  @override
  String get animationSpeedOff => 'बंद';

  @override
  String get pageTransitionFadeNone => 'कोई फ़ेड नहीं';

  @override
  String get pageTransitionFadeShort => 'छोटा फ़ेड';

  @override
  String get pageTransitionFadeMedium => 'मध्यम फ़ेड';

  @override
  String get pageTransitionFadeLong => 'लंबा फ़ेड';

  @override
  String get siriRemoteSwipeSensitivity => 'टचपैड स्वाइप संवेदनशीलता';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote टचपैड पर हर स्वाइप से फ़ोकस कितनी दूर जाता है';

  @override
  String get appleTvHomeScreen => 'Apple TV होम स्क्रीन';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'जब Moonfin आइकन चुना जाता है, तो Apple TV होम स्क्रीन उसके ऊपर क्या दिखाती है. यह सेटिंग सिर्फ़ इसी डिवाइस पर रहती है।';

  @override
  String get topShelfLatestMedia => 'नवीनतम मीडिया';

  @override
  String get topShelfAppBanner => 'Moonfin बैनर';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'वीडियो को Dynamic Island से दूर रखें';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'लैंडस्केप मोड में कैमरा स्क्रीन के एक किनारे को ढकता है. यह सेटिंग तस्वीर को उससे दूर रखती है; इसका असर सिर्फ़ उन वीडियो पर पड़ता है जो इतने चौड़े हों कि वहाँ तक पहुँचें।';

  @override
  String get bottomNavbarStyle => 'बॉटम बार स्टाइल';

  @override
  String get bottomNavbarStyleDock => 'डॉक';

  @override
  String get bottomNavbarStyleSplit => 'स्प्लिट';

  @override
  String get bottomNavbarStyleStrip => 'स्ट्रिप';

  @override
  String get bottomNavbarTabs => 'बॉटम बार टैब';

  @override
  String get bottomNavbarTabsDescription =>
      'होम और आप के बीच अधिकतम 3 टैब पिन करें. बाकी सब बॉटम नेवबार हब में रहता है।';

  @override
  String get bottomNavbarTabsAutomatic => 'स्वचालित';

  @override
  String get bottomNavbarTabsPinned => 'पिन किए गए';

  @override
  String get bottomNavbarTabsAvailable => 'उपलब्ध';

  @override
  String get bottomNavbarTabsReset => 'ऑटोमैटिक पर रीसेट करें';

  @override
  String get bottomNavbarTabsLimit =>
      'आप अधिकतम 3 टैब पिन कर सकते हैं. दूसरा पिन करने के लिए पहले किसी एक को हटाएँ।';

  @override
  String get bottomNavbarTabTurnedOff => 'बटन के तहत बंद है';

  @override
  String get bottomNavbarSplitSearchNote =>
      'स्प्लिट स्टाइल में, खोजें के लिए हमेशा अलग बटन होता है।';

  @override
  String get bottomNavbarButtonsNote =>
      'इनसे तय होता है कि बॉटम नेवबार हब में क्या दिखेगा और आप बॉटम बार पर कौन-से टैब पिन कर सकते हैं. जो टैब पहले से बार पर हैं, वे यहाँ नहीं दिखाए जाते।';

  @override
  String get navYou => 'आप';

  @override
  String get cinemaSkipPrerolls => 'सिनेमा मोड स्किप बटन';

  @override
  String get cinemaSkipPrerollsDescription =>
      'सिनेमा मोड के ट्रेलर, विज्ञापन और दूसरे प्री-रोल के दौरान \'छोड़ें\' बटन दिखाएँ।';

  @override
  String get detailsPage => 'विवरण पेज';

  @override
  String get storageAndDownloads => 'स्टोरेज और डाउनलोड';

  @override
  String get integrations => 'एकीकरण';

  @override
  String get settingsSync => 'सेटिंग्स सिंक';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase प्लगइन सिंक और कस्टमाइज़ेशन प्रोफ़ाइल';

  @override
  String get navigationBar => 'नेविगेशन बार';

  @override
  String get homeRows => 'पंक्तियाँ';

  @override
  String get arrangeRows => 'रो व्यवस्थित करें';

  @override
  String get arrangeRowsSubtitle =>
      'रो चालू/बंद करें और बाएँ या दाएँ से उनकी जगह बदलें';

  @override
  String get homeRowsSubtitle => 'रो चालू या बंद करें और उनका क्रम बदलें';

  @override
  String get rowOptions => 'पंक्ति विकल्प';

  @override
  String get rowOptionsSubtitle => 'हर पंक्ति का क्रम और सामग्री';

  @override
  String get imageTypePerRow => 'हर रो के लिए इमेज टाइप';

  @override
  String get externalSources => 'बाहरी स्रोत';

  @override
  String get qualityAndDecoding => 'गुणवत्ता और डिकोडिंग';

  @override
  String get qualityAndDecodingSubtitle =>
      'बिटरेट, रेज़ोल्यूशन, डिकोडिंग, HDR और Dolby Vision';

  @override
  String get skippingAndAutoplay => 'स्किपिंग और ऑटोप्ले';

  @override
  String get advancedPlayback => 'उन्नत प्लेबैक';

  @override
  String get advancedPlaybackSubtitle => 'प्लेयर रूटिंग, बाहरी प्लेयर और mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'बाहरी प्लेयर में खोलें';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'ट्रांसकोड स्ट्रीम: उच्च क्वालिटी (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'ट्रांसकोड स्ट्रीम: मध्यम क्वालिटी (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'ट्रांसकोड स्ट्रीम: कम क्वालिटी (480p)';

  @override
  String get settingsAccountSubtitle =>
      'साइन इन, PIN कोड, किड्स मोड, पैरेंटल कंट्रोल और सेटिंग्स सिंक';

  @override
  String get settingsGeneralSubtitle => 'भाषा, घड़ी, इनपुट और परफ़ॉर्मेंस';

  @override
  String get settingsAppearanceSubtitle =>
      'नेविगेशन, होम स्क्रीन, लाइब्रेरी, विवरण पेज और थीम';

  @override
  String get settingsHomeScreenSubtitle =>
      'पंक्तियाँ, मीडिया बार, लुक और बाहरी स्रोत';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'लाइब्रेरी की दृश्यता, क्रम और पेज';

  @override
  String get settingsDetailsPageSubtitle =>
      'लेआउट, बटन, सेक्शन, रेटिंग और थीम म्यूज़िक';

  @override
  String get settingsPlaybackSubtitle =>
      'प्लेयर, क्वालिटी, ऑडियो, सबटाइटल, स्किपिंग और वॉच पार्टी';

  @override
  String get settingsStorageSubtitle => 'डाउनलोड, स्टोरेज लोकेशन और इमेज कैश';

  @override
  String get settingsServicesSubtitle => 'Seerr और उपलब्धि बैज';

  @override
  String get settingsSignInSection => 'साइन इन';

  @override
  String get settingsFamilySection => 'परिवार';

  @override
  String get settingsServersSection => 'सर्वर';

  @override
  String get settingsLanguageSection => 'भाषा';

  @override
  String get settingsInputSection => 'इनपुट';

  @override
  String get settingsMotionSection => 'मोशन';

  @override
  String get settingsContentsSection => 'सामग्री';

  @override
  String get settingsLooksSection => 'लुक';

  @override
  String get settingsAudioAndSubtitlesSection => 'ऑडियो और सबटाइटल';

  @override
  String get settingsSkippingAndQueueSection => 'स्किपिंग और कतार';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay सक्षम';

  @override
  String get settingsAdvancedSection => 'उन्नत';

  @override
  String get settingsDecodingAndRenderingSection => 'डिकोडिंग और रेंडरिंग';

  @override
  String get settingsAudioStreamSection => 'ऑडियो स्ट्रीम';

  @override
  String get settingsAudioOutputSection => 'ऑडियो आउटपुट';

  @override
  String get settingsPassthroughSettingsSection => 'पासथ्रू सेटिंग्स';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr होम पेज रो';

  @override
  String get settingsSavedCustomHomeRowsSection => 'सहेजी गई कस्टम होम रो';

  @override
  String get settingsRewatchSection => 'फिर से देखें';

  @override
  String get favoritesSwitchViewSection => 'व्यू बदलें';

  @override
  String get playerSettingsSubtitle =>
      'कंट्रोल, सीकिंग, प्लेयर बटन और ट्रिक प्ले';

  @override
  String get siloPasswordChangeTitle => 'नया पासवर्ड चुनें';

  @override
  String get siloPasswordChangeMessage =>
      'इस खाते का पासवर्ड अस्थायी है. साइन इन पूरा करने के लिए नया पासवर्ड चुनें।';

  @override
  String get siloPasswordChangeNew => 'नया पासवर्ड';

  @override
  String get siloPasswordChangeConfirm => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get siloPasswordChangeSubmit => 'पासवर्ड बदलें';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कम से कम $count कैरेक्टर का उपयोग करें',
      one: 'कम से कम 1 कैरेक्टर का उपयोग करें',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'यह पासवर्ड बहुत लंबा है';

  @override
  String get siloPasswordChangeMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'अस्थायी पासवर्ड से अलग कोई नया पासवर्ड चुनें';

  @override
  String get siloPasswordChangeFailed =>
      'पासवर्ड बदला नहीं जा सका. फिर से कोशिश करें।';

  @override
  String get siloPasswordChangeUnavailable =>
      'इस खाते का पासवर्ड अस्थायी है और यह सर्वर इसे यहाँ बदलने की अनुमति नहीं देता. इसे Silo के वेब ऐप में बदलें और फिर से साइन इन करें।';

  @override
  String get siloPasswordChangedSignInAgain =>
      'आपका पासवर्ड बदल दिया गया है. नए पासवर्ड से साइन इन करें।';

  @override
  String get siloServerRowSubtitle => 'आपके सर्वर से';

  @override
  String get playlistSortReleaseDate => 'रिलीज़ की तारीख';

  @override
  String get playlistSortCriticRating => 'समीक्षक रेटिंग';

  @override
  String get playlistSortRuntime => 'क्रम';

  @override
  String get playlistSortLastPlayed => 'अंतिम बार खेला गया';

  @override
  String get playlistSortPlayCount => 'चलाने की संख्या';

  @override
  String get playlistSortRandom => 'रैंडम';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सक्रिय',
      one: '1 सक्रिय',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'सक्रिय फ़िल्टर से कोई ट्रैक मेल नहीं खाता';

  @override
  String get librarySortPlaylistOrder => 'प्लेलिस्ट क्रम';

  @override
  String get librarySortDateAdded => 'जोड़ने की तारीख़';

  @override
  String get librarySortDateEpisodeAdded => 'एपिसोड जोड़ने की तारीख़';

  @override
  String get librarySortParentalRating => 'पैरेंटल रेटिंग';

  @override
  String get librarySortMyRating => 'मेरी रेटिंग';

  @override
  String get librarySortAlbumArtist => 'एल्बम कलाकार';

  @override
  String get librarySortAlbum => 'एल्बम';

  @override
  String get librarySortArtist => 'कलाकार';

  @override
  String get librarySortTrackNumber => 'ट्रैक नंबर';

  @override
  String get librarySortGenre => 'शैली';

  @override
  String get librarySortFoldersFirst => 'पहले फ़ोल्डर';

  @override
  String get librarySortLength => 'अवधि';

  @override
  String get homeScreenBackdrop => 'होम स्क्रीन बैकड्रॉप';

  @override
  String get homeScreenBackdropFullScreen => 'फ़ुल स्क्रीन';

  @override
  String get homeScreenBackdropCorner => 'कोना';

  @override
  String get homeScreenBackdropTop => 'ऊपर';

  @override
  String get detailsScreenBackdrop => 'विवरण स्क्रीन का बैकड्रॉप';

  @override
  String get shuffleBackdrops => 'बैकड्रॉप शफ़ल करें';

  @override
  String get shuffleBackdropsDescription =>
      'बैकड्रॉप को सर्वर के या रैंडम क्रम में दिखाएँ';

  @override
  String get backdropDuration => 'बैकड्रॉप अवधि';

  @override
  String get detailsBackdropSize => 'बैकड्रॉप का आकार';

  @override
  String get detailsBackdropFullScreen => 'फ़ुल स्क्रीन';

  @override
  String get detailsBackdropFit => 'उपयुक्त';

  @override
  String get libraryBackdrops => 'लाइब्रेरी बैकड्रॉप';

  @override
  String get playbackInfoChannel => 'चैनल';

  @override
  String get playbackInfoProgram => 'प्रोग्राम';

  @override
  String get playbackInfoWhy => 'कारण';

  @override
  String get playbackInfoServerCompatibilityCheck => 'सर्वर संगतता जाँच';

  @override
  String get playbackInfoBitrateUnavailable => 'बिटरेट उपलब्ध नहीं';

  @override
  String get playbackInfoQualityLimit => 'गुणवत्ता सीमा';

  @override
  String get playbackInfoFrameRate => 'फ़्रेम रेट';

  @override
  String get playbackInfoDelivery => 'डिलीवरी';

  @override
  String get playbackInfoFile => 'फ़ाइल';

  @override
  String get playbackInfoTechnical => 'तकनीकी';

  @override
  String get playbackInfoDevice => 'डिवाइस';

  @override
  String get playbackInfoAudioRoute => 'ऑडियो रूट';

  @override
  String get playbackInfoSurround51 => '5.1 सराउंड';

  @override
  String get playbackInfoSurround71 => '7.1 सराउंड';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count चैनल';
  }

  @override
  String get playbackInfoBurnedIn => 'सर्वर द्वारा वीडियो में जोड़े गए';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (मूल $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source से कन्वर्ट किया गया)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source से कन्वर्ट किया गया)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'ओरिजिनल फ़ाइल बिना बदलाव के चलाई जा रही है।';

  @override
  String get playbackInfoNoteDirectStream =>
      'सर्वर फ़ाइल को बिना कन्वर्ट किए दोबारा पैक कर रहा है।';

  @override
  String get playbackInfoNoteLiveRelay =>
      'सर्वर इस चैनल को बिना बदले आगे भेज रहा है।';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'स्ट्रीम हेडर';

  @override
  String get playbackInfoRateSourceMeasured => 'मापा गया';

  @override
  String get playbackInfoRateSourceServer => 'सर्वर';

  @override
  String get playbackInfoServerFrameRate => 'सर्वर फ़्रेम रेट';

  @override
  String get playbackInfoScan => 'स्कैन';

  @override
  String get playbackInfoProgressive => 'प्रोग्रेसिव';

  @override
  String get playbackInfoInterlaced => 'इंटरलेस्ड';

  @override
  String get playbackInfoRepeatedFields => 'टेलीसिने (दोहराए गए फ़ील्ड)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI आउटपुट';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'रेट सुधार';

  @override
  String get playbackInfoAudioOutput => 'आउटपुट';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'पासथ्रू ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'डिकोड किया गया ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'सर्वर वीडियो को कन्वर्ट कर रहा है ताकि यह डिवाइस इसे चला सके।';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'सर्वर ऑडियो को कन्वर्ट कर रहा है ताकि यह डिवाइस इसे चला सके।';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'सर्वर वीडियो और ऑडियो को कन्वर्ट कर रहा है ताकि यह डिवाइस इन्हें चला सके।';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'सर्वर इस फ़ाइल को कन्वर्ट कर रहा है ताकि यह डिवाइस इसे चला सके।';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'स्ट्रीमिंग सीमा के अंदर रहने के लिए सर्वर वीडियो कन्वर्ट कर रहा है।';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'स्ट्रीमिंग सीमा के अंदर रहने के लिए सर्वर ऑडियो कन्वर्ट कर रहा है।';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'स्ट्रीमिंग सीमा के अंदर रहने के लिए सर्वर वीडियो और ऑडियो कन्वर्ट कर रहा है।';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'स्ट्रीमिंग सीमा के अंदर रहने के लिए सर्वर इस फ़ाइल को कन्वर्ट कर रहा है।';

  @override
  String get playbackInfoNoteOffline => 'डाउनलोड की गई कॉपी चल रही है।';

  @override
  String get playbackInfoWhyForced =>
      'सेटिंग्स में ट्रांसकोडिंग अनिवार्य की गई है';

  @override
  String get playbackInfoWhyBitrate => 'बिटरेट स्ट्रीमिंग सीमा से ज़्यादा है';

  @override
  String get playbackInfoWhyContainer =>
      'यह डिवाइस यह फ़ाइल प्रकार नहीं चला सकता';

  @override
  String get playbackInfoWhyVideo =>
      'यह डिवाइस यह वीडियो फ़ॉर्मेट नहीं चला सकता';

  @override
  String get playbackInfoWhyHdr => 'यह डिवाइस यह HDR फ़ॉर्मेट नहीं दिखा सकता';

  @override
  String get playbackInfoWhyAudio =>
      'यह डिवाइस यह ऑडियो फ़ॉर्मेट नहीं चला सकता';

  @override
  String get playbackInfoWhySubtitles =>
      'सबटाइटल वीडियो में बर्न किए जा रहे हैं';

  @override
  String get playbackInfoWhyOther => 'फ़ाइल सीधे नहीं चलाई जा सकी';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate, $limit की स्ट्रीमिंग सीमा से अधिक है';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'यह डिवाइस $container फ़ाइलें नहीं खोल सकता';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'यह डिवाइस $codec वीडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'सर्वर इस स्ट्रीम की $codec प्रोफ़ाइल सत्यापित नहीं कर सका।';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'यह डिवाइस $codec $profile वीडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'यह डिवाइस $codec लेवल $level वीडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'यह डिवाइस $bits-बिट वीडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'यह डिवाइस $resolution वीडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'यह डिवाइस $fps fps वीडियो नहीं चला सकता';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'यह डिवाइस इंटरलेस्ड वीडियो नहीं चला सकता';

  @override
  String get playbackInfoWhyAnamorphic =>
      'यह डिवाइस एनामॉर्फ़िक वीडियो नहीं चला सकता';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'यह डिवाइस $range नहीं दिखा सकता';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'यह डिवाइस $format ऑडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'यह डिवाइस $fullFormat नहीं चला सकता';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'यह डिवाइस $channels ऑडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'यह डिवाइस $rate kHz ऑडियो नहीं चला सकता';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'यह डिवाइस $bits-बिट ऑडियो नहीं चला सकता';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'ऑडियो ट्रैक एक अलग फ़ाइल में है';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'यह डिवाइस सिर्फ़ पहला ऑडियो ट्रैक चला सकता है';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format सबटाइटल वीडियो में बर्न किए जा रहे हैं';
  }

  @override
  String get playbackInfoDroppedFrames => 'छूटे हुए फ़्रेम';

  @override
  String get playFromServer => 'सर्वर से चलाएँ';

  @override
  String get settingsApplePlayerUi => 'वीडियो प्लेयर';

  @override
  String get settingsApplePlayerUiStandard => 'मानक';

  @override
  String get settingsApplePlayerUiNative => 'नेटिव Apple स्टाइल';

  @override
  String get playerTransportPosition => 'प्ले बटन';

  @override
  String get playerTransportPositionDescription =>
      'प्ले, स्किप और सीक बटन वीडियो के बीच में या निचले बार में दिखाएँ';

  @override
  String get playerTransportOnScreen => 'स्क्रीन पर';

  @override
  String get playerTransportDocked => 'डॉक किया गया';

  @override
  String get incompleteRecording => 'अधूरी';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expected में से $recorded मिनट';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'पूरा प्रसारण $dateTime के लिए शेड्यूल किया गया';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'पूरी कॉपी $dateTime को रिकॉर्ड की गई';
  }

  @override
  String get noCompleteShowingFound => 'कोई पूर्ण प्रसारण नहीं मिला';

  @override
  String get keepAsComplete => 'पूर्ण के रूप में रखें';

  @override
  String get keptAsComplete => 'पूरा चिह्नित किया गया';

  @override
  String get unableToKeepAsComplete => 'पूर्ण चिह्नित नहीं किया जा सका';

  @override
  String recordPromptTitle(String name) {
    return '$name रिकॉर्ड करें';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'यह प्रसारण $minutes मिनट पहले शुरू हुआ था, इसलिए रिकॉर्डिंग में इसकी शुरुआत छूट जाएगी.',
      one: 'यह प्रसारण 1 मिनट पहले शुरू हुआ था, इसलिए रिकॉर्डिंग में इसकी शुरुआत छूट जाएगी.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'पूरी रिकॉर्डिंग के लिए अगले प्रसारण को भी रिकॉर्ड करें?';

  @override
  String get recordPromptSearchLater =>
      'पूरी रिकॉर्डिंग के लिए, कोई अगला प्रसारण मिलने पर उसे भी अपने-आप रिकॉर्ड करें?';

  @override
  String get recordPromptNow => 'अब';

  @override
  String get recordPromptLater => 'आगामी प्रसारण';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट प्रसारित हो चुके',
      one: '1 मिनट प्रसारित हो चुका',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'केवल शीर्षक और विवरण के आधार पर मैच किया गया। जाँच लें कि यह वही कार्यक्रम है।';

  @override
  String get recordPromptDescriptionsDiffer =>
      'विवरण अलग-अलग हैं, इसलिए यह कोई अलग कार्यक्रम हो सकता है।';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'वही एपिसोड (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'पहले से रिकॉर्डिंग के लिए सेट है';

  @override
  String get recordPromptTomorrow => 'कल';

  @override
  String get recordNowOnly => 'सिर्फ़ अभी का प्रसारण रिकॉर्ड करें';

  @override
  String recordNowAnd(String when) {
    return 'अभी और $when का प्रसारण रिकॉर्ड करें';
  }

  @override
  String get recordNowAndLater => 'अभी और आगामी प्रसारण रिकॉर्ड करें';

  @override
  String recordOnlyLater(String when) {
    return 'सिर्फ़ $when का प्रसारण रिकॉर्ड करें';
  }

  @override
  String get recordLaterShowingOnly => 'सिर्फ़ आगामी प्रसारण रिकॉर्ड करें';

  @override
  String get laterShowingOnlyRequested =>
      'आने वाला प्रसारण रिकॉर्ड किया जाएगा।';

  @override
  String get unableToRequestLaterShowingOnly =>
      'आने वाले प्रसारण का अनुरोध नहीं हो सका, इसलिए कुछ भी रिकॉर्ड नहीं होगा।';

  @override
  String get laterShowingRequested =>
      'रिकॉर्डिंग शुरू हो गई. आगामी प्रसारण भी रिकॉर्ड किया जाएगा।';

  @override
  String get unableToRequestLaterShowing =>
      'रिकॉर्डिंग शुरू हो गई, लेकिन आगामी प्रसारण का अनुरोध नहीं किया जा सका।';

  @override
  String get siloCodeSignIn => 'कोड से साइन इन करें';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'अपने फ़ोन से QR कोड स्कैन करें या किसी भी साइन-इन डिवाइस पर $address खोलें और यह कोड दर्ज करें:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'जिस डिवाइस पर आप साइन इन हैं, वहाँ Silo में यह कोड दर्ज करें:';

  @override
  String get siloCodeSignInOpened =>
      'कोड मिल गया. अपने दूसरे डिवाइस पर साइन-इन को मंज़ूरी दें।';

  @override
  String get siloCodeSignInDenied => 'यह साइन-इन अस्वीकार कर दिया गया।';

  @override
  String get siloCodeSignInNewCode => 'नया कोड पाएँ';

  @override
  String get siloCodeSignInOff => 'इस सर्वर पर कोड से साइन इन करना बंद है।';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'इस खाते का पासवर्ड अस्थायी है. इसे बदलने के लिए एक बार पासवर्ड से साइन इन करें।';

  @override
  String get siloApproveSignIn => 'साइन-इन को मंज़ूरी दें';

  @override
  String get siloApproveSignInHint => 'दूसरे डिवाइस पर दिख रहा कोड';

  @override
  String get siloApproveSignInApprove => 'मंज़ूरी देना';

  @override
  String get siloApproveSignInDone =>
      'मंज़ूरी मिल गई. दूसरा डिवाइस साइन इन हो रहा है।';

  @override
  String get siloApproveSignInNoRequest =>
      'इस कोड के साथ कोई साइन-इन प्रतीक्षा में नहीं है. कोड जाँचें या दूसरे डिवाइस पर नया कोड पाएँ।';

  @override
  String get siloNativeOfferTitle => 'Silo से सीधे कनेक्ट करें?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'यह पता $serverName की Jellyfin-संगत सेवा का है. Moonfin सीधे $address पर Silo से कनेक्ट हो सकता है, जिससे आपको Silo की अपनी सुविधाएँ मिलेंगी।';
  }

  @override
  String get siloNativeOfferUse => 'Silo इस्तेमाल करें';

  @override
  String get siloNativeOfferKeep => 'Jellyfin ही रखें';

  @override
  String get siloAppUpdateRequired =>
      'इस Silo सर्वर के लिए Moonfin का नया वर्ज़न ज़रूरी है. इसे इस्तेमाल करने के लिए Moonfin अपडेट करें।';

  @override
  String get siloServerUpdateRequired =>
      'यह Silo सर्वर Moonfin के इस वर्ज़न के लिए बहुत पुराना है. इसे इस्तेमाल करने के लिए Silo अपडेट करें।';

  @override
  String get siloTooManyAttempts =>
      'बहुत ज़्यादा प्रयास हो गए. बाद में फिर से कोशिश करें।';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'बहुत ज़्यादा प्रयास। $wait में फिर से कोशिश करें।';
  }

  @override
  String get siloServerBusy =>
      'सर्वर व्यस्त है या अभी शुरू हो रहा है. बाद में फिर से कोशिश करें।';

  @override
  String siloServerBusyWait(String wait) {
    return 'सर्वर व्यस्त है या अभी शुरू हो रहा है. $wait में फिर से कोशिश करें।';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड',
      one: '1 सेकंड',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'इस Silo सर्वर पर प्लेबैक उपलब्ध नहीं है।';

  @override
  String get siloPlaybackUpdateRequired =>
      'चलाने के लिए इस Silo सर्वर को Moonfin के नए वर्ज़न की ज़रूरत है।';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo सर्वर पर प्लेबैक बंद कर दिया गया।';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo सर्वर पर प्लेबैक रोक दिया गया था।';

  @override
  String siloPinTitle(String name) {
    return '$name के लिए PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'अनलॉक करें';

  @override
  String get siloPinRemember => 'इस डिवाइस पर PIN याद रखें';

  @override
  String get siloPinWrong => 'वह PIN सही नहीं है।';

  @override
  String get siloPinLocked =>
      'कई बार गलत PIN दर्ज किया गया. बाद में फिर से कोशिश करें।';

  @override
  String siloPinLockedWait(String wait) {
    return 'कई बार गलत PIN दर्ज किया गया. $wait में फिर से कोशिश करें।';
  }

  @override
  String get siloPinFailed => 'PIN की जाँच नहीं हो सकी. फिर से कोशिश करें।';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ट्रेलर',
      one: '1 ट्रेलर',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'ट्रेलर $number';
  }

  @override
  String get subtitled => 'सबटाइटल सहित';

  @override
  String get rommAccount => 'RomM खाता';

  @override
  String get rommAccountIntro =>
      'अपनी RomM लाइब्रेरी से गेम खेलने और सेव फ़ाइलें RomM में रखने के लिए अपना RomM खाता लिंक करें।';

  @override
  String get rommLinkAccount => 'RomM खाता लिंक करें';

  @override
  String get rommLinkInstructions =>
      'अपना खाता लिंक करने के लिए RomM में साइन इन करें और यह कोड दर्ज करें।';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'अपने फ़ोन से QR कोड स्कैन करें या $url पर जाएँ';
  }

  @override
  String get rommOpen => 'RomM खोलें';

  @override
  String get rommWaitingForApproval =>
      'RomM में कोड को मंज़ूरी मिलने की प्रतीक्षा हो रही है..।';

  @override
  String rommLinkedAs(String username) {
    return '$username के रूप में लिंक किया गया';
  }

  @override
  String get rommLinked => 'आपका RomM खाता लिंक हो गया है।';

  @override
  String get rommUnlinkNote =>
      'अनलिंक करने पर Moonfin आपकी RomM कुंजी का इस्तेमाल बंद कर देगा. जब तक आप इसे RomM के API टोकन से नहीं हटाते, यह वहीं बनी रहेगी।';

  @override
  String get rommUnlink => 'अनलिंक करें';

  @override
  String get rommLinkExpired =>
      'मंज़ूरी मिलने से पहले कोड की समय-सीमा समाप्त हो गई. नया कोड पाने के लिए फिर से लिंक करें।';

  @override
  String get rommLinkDenied => 'RomM में लिंक अस्वीकार कर दिया गया।';

  @override
  String get rommUnreachable =>
      'Moonfin, RomM से कनेक्ट नहीं हो सका. थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get rommNotAvailable => 'इस सर्वर पर कोई RomM लाइब्रेरी नहीं है।';

  @override
  String get rommAccountLoadFailed => 'आपका RomM खाता लोड नहीं हो सका।';

  @override
  String get reviews => 'समीक्षाएँ';

  @override
  String get detailSectionReviews => 'समीक्षाएँ';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाएँ',
      one: '1 समीक्षा',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB पर पढ़ें';

  @override
  String get addServerButtonSubtitle =>
      'पते से, या Plex या Emby Connect खाते से';

  @override
  String get addServerChooseHow => 'चुनें कि आप कैसे कनेक्ट करना चाहते हैं।';

  @override
  String get addServerAddressChoice =>
      'आपके नेटवर्क पर या ऑनलाइन Jellyfin, Emby या Silo';

  @override
  String get addServerPlexChoice =>
      'इसके सर्वर खोजने के लिए अपने Plex अकाउंट का उपयोग करें';

  @override
  String get addServerAddressHelp =>
      'पोर्ट सहित वही पता जो आप ब्राउज़र में खोलते हैं।';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby और Silo के साथ काम करता है. Plex पता डालने पर Plex साइन इन खुलता है।';

  @override
  String addServerChecking(String address) {
    return '$address जांचा जा रहा है';
  }

  @override
  String get addServerUnreachableDetail =>
      'पता और पोर्ट जांचें, और सुनिश्चित करें कि सर्वर चल रहा है।';

  @override
  String get addServerFound => 'सर्वर मिल गया';

  @override
  String get addServerFoundNote =>
      'साइन इन करने वाले व्यक्ति को चुनने के लिए आगे बढ़ें।';

  @override
  String get addServerUseDifferentAddress => 'कोई दूसरा पता उपयोग करें';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कलाकार',
      one: '1 कलाकार',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गाने',
      one: '1 गाना',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्लेलिस्ट',
      one: '1 प्लेलिस्ट',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार चलाया गया',
      one: '1 बार चलाया गया',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'सभी कलाकार';

  @override
  String get libraryZToA => 'Z से A';

  @override
  String get musicSortYear => 'साल';

  @override
  String get musicFilter => 'फ़िल्टर';

  @override
  String get musicGenreFilterTitle => 'शैली के अनुसार फ़िल्टर करें';

  @override
  String get openAlbum => 'एल्बम खोलें';

  @override
  String get openPlaylist => 'प्लेलिस्ट खोलें';

  @override
  String get allSongsAToZ => 'सभी गाने A से Z';

  @override
  String get musicMix => 'मिक्स';

  @override
  String get musicMixEverything => 'सब कुछ';

  @override
  String get musicMixEverythingSubtitle => '300 रैंडम गाने';

  @override
  String get mostPlayed => 'सबसे ज़्यादा चलाए गए';

  @override
  String get musicMixMostPlayedSubtitle => 'आपके टॉप 100';

  @override
  String get musicMixFreshArrivals => 'ताज़ा गाने';

  @override
  String get musicMixFreshArrivalsSubtitle => 'सबसे नए 100 गाने';

  @override
  String get musicMixRediscover => 'फिर से सुनें';

  @override
  String get musicMixRediscoverSubtitle =>
      'पसंदीदा जो आपने हाल ही में नहीं चलाए हैं';

  @override
  String get musicSortMostAlbums => 'सबसे ज़्यादा एल्बम';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$total में से किताब $index';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पसंदीदा',
      one: '1 पसंदीदा',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z से A';

  @override
  String get bookSortMostTitles => 'सबसे ज़्यादा टाइटल';

  @override
  String get bookSurpriseMe => 'सरप्राइज़ दें';

  @override
  String get bookShuffleAudiobooks => 'ऑडियोबुक शफ़ल करें';

  @override
  String get bookStartReading => 'पढ़ना शुरू करें';

  @override
  String get bookOtherBooks => 'अन्य किताबें';

  @override
  String get bookDiscoverSearchBooks => 'Open Library में खोजें';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox में खोजें';

  @override
  String get bookDiscoverFeatured => 'चुनिंदा';

  @override
  String get bookReaderControlsAutoHide => 'कंट्रोल अपने-आप छिप जाते हैं';

  @override
  String get bookReaderControlsStayVisible => 'कंट्रोल दिखाई देते रहते हैं';

  @override
  String get settingsLivePreview => 'लाइव प्रीव्यू';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen प्रीव्यू में दिखता है';
  }

  @override
  String get settingsPreviewNotShown => 'प्रीव्यू में नहीं दिखता';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'एल्बम, कलाकार और ऑडियो प्लेलिस्ट सभी बंद हैं. इनमें से किसी को दिखाने के लिए पंक्तियाँ में जाएँ, $disabled के अंतर्गत $group खोलें और उसे चालू करें।';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'होम पर एल्बम, कलाकार या ऑडियो प्लेलिस्ट देखने के लिए पहले $setting चालू करें. फिर पंक्तियाँ में जाएँ, $disabled के अंतर्गत $group खोलें और किसी एक को चालू करें।';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'कलेक्शन पंक्ति बंद है. इसे दिखाने के लिए, \"पंक्तियाँ\" में जाएँ, $disabled के अंतर्गत $group खोलें और इसे चालू करें।';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'होम पर कलेक्शन पंक्ति देखने के लिए, पहले $setting चालू करें. फिर \"पंक्तियाँ\" में जाएँ, $disabled के अंतर्गत $group खोलें और इसे चालू करें।';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'किड्स मोड इन पंक्तियों को होम से बाहर रखता है, इसलिए इन सेटिंग्स से होम नहीं बदलता।';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return '$disabled के अंतर्गत पंक्तियाँ में कोई पंक्ति चालू करें';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting चालू करें, फिर पंक्तियाँ में किसी पंक्ति को चालू करें';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'किड्स मोड इसे होम पर नहीं दिखाता';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'दिखाने के लिए कोई संगीत नहीं है, इसलिए होम पर ये पंक्तियाँ नहीं दिखाई जातीं।';

  @override
  String get settingsPreviewRowsEmpty =>
      'इन पंक्तियों में दिखाने के लिए कुछ नहीं है, इसलिए होम इन्हें छोड़ देता है।';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'दिखाने के लिए कोई कलेक्शन नहीं है, इसलिए होम पर यह पंक्ति नहीं दिखाई जाती।';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'यह केवल \"पंक्तियाँ\" में जोड़े गए किसी एक कलेक्शन की पंक्तियों को बदलता है. कलेक्शन पंक्ति वैसी ही रहेगी।';

  @override
  String get settingsPreviewSaved => 'सहेजी गई';

  @override
  String get smartSearch => 'स्मार्ट खोज';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr पर स्मार्ट सर्च';
  }

  @override
  String get calendar => 'कैलेंडर';

  @override
  String get showCalendarButton => 'कैलेंडर बटन दिखाएँ';

  @override
  String get showCalendarButtonSubtitle =>
      'नेविगेशन बार में आने वाले एपिसोड और फ़िल्मों का कैलेंडर दिखाएँ';

  @override
  String get calendarFullCalendar => 'पूरा कैलेंडर';

  @override
  String get calendarUpcoming => 'आने वाले';

  @override
  String get calendarRecentlyAired => 'हाल ही में प्रसारित';

  @override
  String get calendarRemindMe => 'मुझे याद दिलाएँ';

  @override
  String get calendarReminderSet => 'रिमाइंडर सेट है';

  @override
  String get calendarReminderFailed => 'रिमाइंडर सहेजा नहीं जा सका';

  @override
  String get calendarReadyToWatch => 'देखने के लिए तैयार';

  @override
  String get calendarComingUpThisWeek => 'इस हफ़्ते आने वाले';

  @override
  String get calendarNothingUpcoming => 'आगे कुछ नहीं है';

  @override
  String get calendarNothingRecent => 'हाल ही में कुछ प्रसारित नहीं हुआ';

  @override
  String get calendarEmptyDay => 'इस दिन कुछ नहीं है';

  @override
  String get calendarStartsIn => 'शुरू होने में';

  @override
  String get calendarUnitDays => 'दिन';

  @override
  String get calendarUnitHours => 'घंटे';

  @override
  String get calendarUnitMinutes => 'मिनट';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day को $time पर';
  }

  @override
  String get calendarAllDay => 'पूरे दिन';

  @override
  String get calendarBadgeSeriesPremiere => 'सीरीज़ प्रीमियर';

  @override
  String get calendarBadgeSeasonPremiere => 'नया सीज़न';

  @override
  String get calendarBadgeSeasonFinale => 'फ़िनाले';

  @override
  String get calendarBadgeMidseasonFinale => 'मिड-सीज़न फ़िनाले';

  @override
  String get calendarBadgeSeriesFinale => 'सीरीज़ फ़िनाले';

  @override
  String get calendarBadgeNew => 'नया';

  @override
  String get calendarStatusInLibrary => 'लाइब्रेरी में';

  @override
  String get calendarNotMonitored => 'मॉनिटर नहीं है';

  @override
  String get calendarMovieDetails => 'फ़िल्म विवरण';

  @override
  String get calendarProblemAdminsOnly =>
      'इस सर्वर पर कैलेंडर केवल एडमिन के लिए उपलब्ध है।';

  @override
  String get calendarProblemNeedsSeerr =>
      'कैलेंडर लोड होने से पहले किसी एडमिन को Moonfin में Seerr पर साइन इन करना होगा।';

  @override
  String get calendarProblemNotConfigured =>
      'अभी कोई Sonarr या Radarr सर्वर लिंक नहीं है।';

  @override
  String get calendarProblemFailed => 'कैलेंडर लोड नहीं हो सका।';

  @override
  String get calendarSettingsSubtitle =>
      'कैलेंडर का स्टाइल, फ़िल्टर और कार्रवाइयाँ';

  @override
  String get calendarSettingsView => 'देखना';

  @override
  String get calendarSettingsStyle => 'कैलेंडर स्टाइल';

  @override
  String get calendarSettingsStyleDescription =>
      'कैलेंडर बटन से क्या खुलता है. दोनों में पूरा महीना बस एक बटन की दूरी पर है।';

  @override
  String get calendarSettingsStyleAgenda => 'एजेंडा';

  @override
  String get calendarSettingsStyleCountdown => 'काउंटडाउन';

  @override
  String get calendarSettingsWeekStart => 'सप्ताह की शुरुआत';

  @override
  String get calendarSettingsWhatShows => 'क्या दिखाया जाए';

  @override
  String get calendarSettingsScope => 'दिखाएँ';

  @override
  String get calendarSettingsScopeDescription =>
      'मेरे शो में वे सीरीज़ रहती हैं जिन्हें आपने पसंदीदा बनाया है या देखना शुरू किया है';

  @override
  String get calendarSettingsScopeEverything => 'सब कुछ';

  @override
  String get calendarSettingsScopeMyShows => 'मेरे शो';

  @override
  String get calendarSettingsUnmonitored => 'अनमॉनिटर्ड शामिल करें';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'ऐसे एपिसोड और फ़िल्में भी दिखाएँ जो Sonarr और Radarr में डाउनलोड के लिए सेट नहीं हैं';

  @override
  String get calendarSettingsSpecials => 'स्पेशल';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'सीज़न 0 के एपिसोड, जैसे एक्स्ट्रा और हॉलिडे स्पेशल';

  @override
  String get calendarSettingsBadges => 'प्रीमियर और फ़िनाले टैग';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'प्रीमियर, फ़िनाले और नए सीज़न चिह्नित करें';

  @override
  String get calendarSettingsColorBy => 'रंग का आधार';

  @override
  String get calendarSettingsColorByDescription =>
      'प्रकार से एपिसोड और फ़िल्मों में अंतर पता चलता है. स्थिति दिखाती है कि आपकी लाइब्रेरी में क्या है, क्या आने वाला है या क्या उपलब्ध नहीं है।';

  @override
  String get calendarSettingsColorByType => 'प्रकार';

  @override
  String get calendarSettingsImageType => 'कार्ड इमेज';

  @override
  String get calendarSettingsImageTypeDescription =>
      'काउंटडाउन पंक्तियों पर दिखने वाला आर्टवर्क';

  @override
  String get calendarSettingsSpoilerSafe => 'स्पॉइलर से सुरक्षित';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'जिन शो में आप पीछे हैं, उनके एपिसोड के शीर्षक और तस्वीरें छिपाएँ';

  @override
  String get calendarSettingsActions => 'कार्रवाई';

  @override
  String get calendarSettingsSelectAction => 'आइटम चुनने पर';

  @override
  String get calendarSettingsSelectActionDescription =>
      'जो आइटम आपकी लाइब्रेरी में पहले से है, उस पर OK या टैप करने से क्या होगा';

  @override
  String get calendarSettingsSelectDetails => 'विवरण खोलें';

  @override
  String get calendarSettingsSelectPlay => 'लाइब्रेरी में होने पर चलाएँ';

  @override
  String get calendarSettingsRequestButton => 'अनुरोध बटन';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'अनुपलब्ध फ़िल्मों और सीज़न पर Seerr अनुरोध बटन दिखाएँ';

  @override
  String get calendarSettingsReminders => 'रिमाइंडर';

  @override
  String get calendarSettingsRemindersSubtitle =>
      '\'मुझे याद दिलाएँ\' दिखाएँ, जो आपकी लाइब्रेरी में कोई टाइटल आने पर सूचना भेजता है';

  @override
  String get calendarRowSeeAll => '\'सभी देखें\' कार्ड';

  @override
  String get calendarRowSeeAllSubtitle =>
      'आगामी पंक्तियों के अंत में एक कार्ड जोड़ें जो कैलेंडर खोलता है';

  @override
  String get showNextAirDate => 'अंत में अगले प्रसारण की तारीख़';

  @override
  String get showNextAirDateSubtitle =>
      'जब अगला एपिसोड अभी आपकी लाइब्रेरी में न हो, तो एपिसोड के अंत वाले कार्ड पर उसके प्रसारण का समय दिखता है';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours अनलॉक हो गया';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार और दबाएँ',
      one: '1 बार और दबाएँ',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार और टैप करें',
      one: '1 बार और टैप करें',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'चलाएँ';

  @override
  String get afterHoursLeaderboards => 'लीडरबोर्ड';

  @override
  String get afterHoursTop3 => 'टॉप 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server के स्कोर';
  }

  @override
  String get afterHoursScoresOnDevice => 'इस डिवाइस के स्कोर';

  @override
  String get afterHoursGameOver => 'गेम ओवर';

  @override
  String afterHoursNewRank(int rank) {
    return 'बोर्ड पर नया #$rank स्थान';
  }

  @override
  String get afterHoursPlayAgain => 'फिर से खेलें';

  @override
  String get afterHoursBackToArcade => 'आर्केड पर वापस जाएँ';

  @override
  String get afterHoursArcade => 'आर्केड';

  @override
  String get afterHoursLandscapeNote =>
      'खेलते समय स्क्रीन लैंडस्केप हो जाती है';

  @override
  String get afterHoursTouch => 'टच';

  @override
  String get afterHoursNewTag => 'नया';

  @override
  String get afterHoursNoScores => 'अभी कोई स्कोर नहीं';

  @override
  String get afterHoursPerfect => 'परफ़ेक्ट';

  @override
  String get afterHoursBoxSet => 'बॉक्स सेट';

  @override
  String get afterHoursBufferRun => 'बफ़र रन';

  @override
  String get afterHoursBufferRunGenre => 'ग्रैविटी फ़्लिप वाला एंडलेस रनर';

  @override
  String get afterHoursBufferRunPitch =>
      'लोडिंग स्क्रीन के रनर को आख़िरकार जाने के लिए एक जगह मिल गई. डबल जंप और ग्रेविटी से यह छत पर उल्टा दौड़ने लगता है।';

  @override
  String get afterHoursBufferRunRemote =>
      'OK से कूदें, हवा में फिर दबाकर साइड बदलें. नीचे से स्लाइड. छत पर ऊपर-नीचे पलट जाते हैं।';

  @override
  String get afterHoursBufferRunTouch =>
      'कूदने के लिए टैप करें, हवा में फिर टैप से पलटें. स्लाइड के लिए अपनी ओर स्वाइप करें।';

  @override
  String get afterHoursFastForward => 'फ़ास्ट फ़ॉरवर्ड';

  @override
  String get afterHoursFastForwardGenre => 'तीन-लेन रनर';

  @override
  String get afterHoursFastForwardPitch =>
      'लॉबी की तीन गलियों में तेज़ दौड़. छोटी चीज़ों पर से कूदें, और याद रखें कि पॉपकॉर्न कार्ट किसी के लिए नहीं रुकते।';

  @override
  String get afterHoursFastForwardRemote =>
      'ऊपर और नीचे बटन से लेन बदलें. OK से कूदें।';

  @override
  String get afterHoursFastForwardTouch =>
      'लेन बदलने के लिए ऊपर या नीचे स्वाइप करें. कूदने के लिए टैप करें।';

  @override
  String get afterHoursCableCrawl => 'केबल क्रॉल';

  @override
  String get afterHoursCableCrawlGenre => 'ग्रिड क्रॉलर';

  @override
  String get afterHoursCableCrawlPitch =>
      'टीवी कैबिनेट के पीछे HDMI केबल चलाएँ और सिग्नल से जोड़ें. हर सिग्नल बार इसे और लंबा कर देता है।';

  @override
  String get afterHoursCableCrawlRemote =>
      'तीर बटन से मोड़ें. केबल कभी नहीं रुकती।';

  @override
  String get afterHoursCableCrawlTouch => 'मुड़ने के लिए स्वाइप करें।';

  @override
  String get afterHoursCaseStack => 'केस स्टैक';

  @override
  String get afterHoursCaseStackGenre => 'एक-बटन स्टैकर';

  @override
  String get afterHoursCaseStackPitch =>
      'अपनी लाइब्रेरी के टाइटल वाले Blu-ray केस का शेल्फ़ जितना ऊँचा टावर बनाएँ. किनारे से बाहर निकला हिस्सा कट जाता है, इसलिए उन्हें बिल्कुल सटीक रखें।';

  @override
  String get afterHoursCaseStackRemote => 'OK से केस गिराएँ।';

  @override
  String get afterHoursCaseStackTouch => 'गिराने के लिए कहीं भी टैप करें।';

  @override
  String get afterHoursPixelPurge => 'पिक्सेल पर्ज';

  @override
  String get afterHoursPixelPurgeGenre => 'पैडल ब्रेकर';

  @override
  String get afterHoursPixelPurgePitch =>
      'ख़राब एनकोड से तस्वीर में चौकोर ब्लॉक भर गए हैं, जो हर सेकंड थोड़ा नीचे खिसकते हैं. इनके नीचे पहुँचने से पहले सीक बार से प्ले बटन उछालकर इन्हें साफ़ करें।';

  @override
  String get afterHoursPixelPurgeRemote =>
      'बाएँ और दाएँ से स्क्रबर खिसकाएँ. बॉल अपने आप लॉन्च होती है।';

  @override
  String get afterHoursPixelPurgeTouch => 'स्क्रबर खिसकाने के लिए ड्रैग करें।';

  @override
  String get afterHoursHowToPlay => 'कैसे खेलें';

  @override
  String get afterHoursStart => 'शुरू';

  @override
  String get afterHoursBackToGame => 'गेम पर वापस जाएँ';

  @override
  String get afterHoursEnemies => 'दुश्मन';

  @override
  String get afterHoursObstacles => 'बाधाएँ';

  @override
  String get afterHoursPowerups => 'पावरअप';

  @override
  String get afterHoursCastShieldLine => 'एक वार झेलने वाली शील्ड।';

  @override
  String get afterHoursCastPointsLine => 'हर एक के 25 पॉइंट।';

  @override
  String get afterHoursCastLagBat => 'लैग बैट';

  @override
  String get afterHoursCastLagBatLine =>
      'सिर की ऊँचाई से झपटता है. नीचे से स्लाइड करें।';

  @override
  String get afterHoursCastGremlin => 'स्टैटिक ग्रेमलिन';

  @override
  String get afterHoursCastGremlinLine =>
      'फ़र्श या छत पर उछलकर आता है. इस पर से कूदें।';

  @override
  String get afterHoursCastCable => 'केबल कॉइल';

  @override
  String get afterHoursCastCableLine =>
      'फ़र्श या छत पर नीचे रहता है. इसे कूदकर पार करें।';

  @override
  String get afterHoursCastBanner => 'बफ़रिंग बैनर';

  @override
  String get afterHoursCastBannerLine =>
      'साइन के नीचे स्लाइड करें. दूसरी ओर इसका खंभा दीवार है।';

  @override
  String get afterHoursCastSkipIntro => 'इंट्रो छोड़ें';

  @override
  String get afterHoursCastSkipIntroLine =>
      'तीन सेकंड का डैश जो सब कुछ तोड़ देता है।';

  @override
  String get afterHoursCastPopcorn => 'पॉपकॉर्न';

  @override
  String get afterHoursCastRollingReel => 'लूज़ रील';

  @override
  String get afterHoursCastRollingReelLine =>
      'आपसे तेज़ आपकी लेन में लुढ़कती है. इस पर से कूदें।';

  @override
  String get afterHoursCastUsher => 'अशर';

  @override
  String get afterHoursCastUsherLine =>
      'आपकी ओर आता है और एक बार लेन बदलता है।';

  @override
  String get afterHoursCastVelvetRope => 'वेलवेट रोप';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'नीची है. कूदकर पार करें या लेन बदलें।';

  @override
  String get afterHoursCastPopcornCart => 'पॉपकॉर्न कार्ट';

  @override
  String get afterHoursCastPopcornCartLine =>
      'कूदने के लिए बहुत ऊँची है. लेन बदलें।';

  @override
  String get afterHoursCastFrontRowPass => 'फ्रंट रो पास';

  @override
  String get afterHoursCastMagnet => 'चुंबक';

  @override
  String get afterHoursCastMagnetLine => '8 सेकंड तक हर लेन से टिकट खींचता है।';

  @override
  String get afterHoursCastTicket => 'टिकट';

  @override
  String get afterHoursCastBug => 'इंटरफ़ेरेंस बग';

  @override
  String get afterHoursCastBugLine => 'इधर-उधर बेतरतीब घूमता है।';

  @override
  String get afterHoursCastTangle => 'उलझा केबल';

  @override
  String get afterHoursCastTangleLine => 'धीरे-धीरे आपके प्लग का पीछा करता है।';

  @override
  String get afterHoursCastStatic => 'स्थिर';

  @override
  String get afterHoursCastStaticLine =>
      'एक डेड सेल. हर तीसरे सिग्नल पर एक आता है।';

  @override
  String get afterHoursCastBrick => 'पावर ब्रिक';

  @override
  String get afterHoursCastBrickLine => 'हर पाँचवें सिग्नल पर 2×2 का एक ब्लॉक।';

  @override
  String get afterHoursCastGhost => 'घोस्ट';

  @override
  String get afterHoursCastGhostLine =>
      '5 सेकंड तक किनारे छोड़कर सबके आर-पार जाएँ।';

  @override
  String get afterHoursCastSnip => 'स्निप';

  @override
  String get afterHoursCastSnipLine =>
      'बोनस अंकों के लिए केबल को आधा काटता है।';

  @override
  String get afterHoursCastSignal => 'सिग्नल';

  @override
  String get afterHoursCastSignalLine => 'अंक, और 2 अतिरिक्त सेगमेंट।';

  @override
  String get afterHoursCastShelfCat => 'शेल्फ़ बिल्ली';

  @override
  String get afterHoursCastShelfCatLine =>
      'आते केस को पंजा मारती है, जिससे वह तेज़ फिसलता है।';

  @override
  String get afterHoursCastBluCase => 'Blu-ray केस';

  @override
  String get afterHoursCastBluCaseLine =>
      'आपकी लाइब्रेरी का टाइटल. बाहर निकला हिस्सा कट जाता है।';

  @override
  String get afterHoursCastSteelbook => 'स्टीलबुक';

  @override
  String get afterHoursCastSteelbookLine =>
      'हर दसवाँ केस. बहुत तेज़ फिसलता है।';

  @override
  String get afterHoursCastPerfect => 'परफ़ेक्ट ड्रॉप';

  @override
  String get afterHoursCastPerfectLine =>
      'बिल्कुल सटीक गिराएँ, तो स्टैक थोड़ा चौड़ा होगा।';

  @override
  String get afterHoursCastBoxSet => 'बॉक्स सेट';

  @override
  String get afterHoursCastBoxSetLine =>
      'लगातार 3 परफ़ेक्ट ड्रॉप से यह काफ़ी चौड़ा हो जाता है।';

  @override
  String get afterHoursCastDeadPixel => 'डेड पिक्सेल';

  @override
  String get afterHoursCastDeadPixelLine =>
      'हटे ब्लॉक से गिरता है. पकड़ने पर स्क्रबर छोटा हो जाता है।';

  @override
  String get afterHoursCastMacroblock => 'मैक्रोब्लॉक';

  @override
  String get afterHoursCastMacroblockLine => 'एक हिट में हट जाता है।';

  @override
  String get afterHoursCastKeyframe => 'कीफ़्रेम';

  @override
  String get afterHoursCastKeyframeLine =>
      '3 हिट लेता है और एक पावरअप गिराता है।';

  @override
  String get afterHoursCastHdrLine =>
      '8 सेकंड के लिए स्क्रबर दोगुना चौड़ा हो जाता है।';

  @override
  String get afterHoursCastBufferNet => 'बफ़र';

  @override
  String get afterHoursCastBufferNetLine =>
      'स्क्रबर के नीचे एक जाल जो एक चूक बचाता है।';

  @override
  String get afterHoursBufferRunCardTouch =>
      'कूदने को टैप, हवा में फिर टैप से साइड पलटें. स्लाइड को अपनी ओर स्वाइप करें।';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'बाएँ और दाएँ से स्क्रबर खिसकाएँ।';

  @override
  String get remoteMediaNotificationTitle => 'रिमोट प्लेबैक सूचना';

  @override
  String get remoteMediaNotificationSubtitle =>
      'दूसरे डिवाइस पर देखते समय सिस्टम मीडिया कंट्रोल दिखाएँ';

  @override
  String get remoteActivityWatching => 'Moonfin पर देख रहे हैं';

  @override
  String get remoteActivityListening => 'Moonfin पर सुन रहे हैं';

  @override
  String get clickpadSeeking => 'क्लिकपैड सीकिंग की अनुमति दें';

  @override
  String get clickpadSeekingDescription =>
      'तय करें कि बाएँ, दाएँ और टचपैड स्वाइप कब सीक कर सकें. अन्यथा पहली बार सिर्फ़ कंट्रोल दिखते हैं।';

  @override
  String get clickpadSeekingControlsVisible => 'जब कंट्रोल दिख रहे हों';

  @override
  String get clickpadSeekingPausedOnly => 'केवल जब प्लेबैक रुका हो';

  @override
  String get topNavbarStyle => 'टॉप बार स्टाइल';

  @override
  String get topNavbarStyleClassic => 'क्लासिक';

  @override
  String get topNavbarStyleTabline => 'टैबलाइन';

  @override
  String get topNavbarStyleAtlas => 'एटलस';

  @override
  String get topNavbarStyleClassicHint => 'स्टैंडर्ड बार';

  @override
  String get topNavbarStyleTablineHint =>
      'अंडरलाइन वाले टेक्स्ट टैब, बिना पिल के';

  @override
  String get topNavbarStyleAtlasHint =>
      'टैब से शॉर्टकट और आर्टवर्क वाला पैनल खुलता है';

  @override
  String get sidebarStyle => 'साइडबार स्टाइल';

  @override
  String get sidebarStyleClassic => 'क्लासिक';

  @override
  String get sidebarStyleReel => 'रील';

  @override
  String get sidebarStyleMosaic => 'मोज़ेक';

  @override
  String get sidebarStyleClassicHint => 'स्टैंडर्ड साइडबार';

  @override
  String get sidebarStyleReelHint => 'सभी सेक्शन के बीच घूमने वाला व्हील';

  @override
  String get sidebarStyleMosaicHint => 'लाइब्रेरी आर्टवर्क वाली टाइल्स का पैनल';

  @override
  String navContinueIn(String section) {
    return '$section में जारी रखें';
  }

  @override
  String navFeatured(String title) {
    return 'फ़ीचर्ड: $title';
  }

  @override
  String get navOpenMenu => 'मेनू खोलें';

  @override
  String get navReelSwipeHint =>
      'घुमाने के लिए स्वाइप करें, जाने के लिए बीच में टैप करें';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'क्योंकि आपको $genres पसंद है';
  }

  @override
  String get siloSectionBecauseYouWatched => 'क्योंकि आपने देखा';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'क्योंकि आपने $title देखा';
  }

  @override
  String get siloSectionForYou => 'आपके लिए';

  @override
  String get siloSectionHiddenGems => 'छिपे हुए रत्न';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'आपकी लाइब्रेरी में उच्च रेटिंग';

  @override
  String get siloSectionNextInYourSeries => 'आपकी सीरीज़ में अगला';

  @override
  String get siloSectionPickedFromYourHistory => 'आपकी हिस्ट्री से चुना गया';

  @override
  String get siloSectionPopularOnServer => 'इस सर्वर पर लोकप्रिय';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'आप जैसी प्रोफ़ाइल की पसंद';

  @override
  String get siloSectionRandomPicks => 'रैंडम पसंद';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'हाल ही में जोड़ी गई ऑडियोबुक';

  @override
  String get siloSectionRecentlyAddedEbooks => 'हाल ही में जोड़ी गई ईबुक';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library में हाल ही में जोड़े गए';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'हाल ही में जोड़ी गई मंगा';

  @override
  String get siloSectionRecentlyAddedMovies => 'हाल ही में जोड़ी गई फ़िल्में';

  @override
  String get siloSectionRecentlyAddedTv => 'हाल ही में जोड़े गए टीवी शो';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'हाल ही में रिलीज़ हुई ऑडियोबुक';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'हाल ही में रिलीज़ हुई ईबुक';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library में हाल ही में रिलीज़ हुए एपिसोड';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library में हाल ही में रिलीज़ हुए';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'हाल ही में रिलीज़ हुई मंगा';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'हाल ही में रिलीज़ हुई फ़िल्में';

  @override
  String get siloSectionRecommendedForYou => 'आपके लिए सुझाव';

  @override
  String get siloSectionReturningShows => 'वापस आने वाले शो';

  @override
  String get siloSectionSeasonalChristmasClassics => 'क्रिसमस क्लासिक्स';

  @override
  String get siloSectionSeasonalChristmasComedies => 'क्रिसमस कॉमेडी';

  @override
  String get siloSectionSeasonalChristmasFamily => 'परिवारिक नहीं';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'क्रिसमस के पसंदीदा';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'हॉलमार्क क्रिसमस';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'क्रिसमस रॉम-कॉम';

  @override
  String get siloSectionSeasonalEasterFaith => 'ईस्टर कहानियाँ';

  @override
  String get siloSectionSeasonalEasterFamily => 'ईस्टर फ़िल्में';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'परिवार के पसंदीदा';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'पारिवारिक फ़िल्म नाइट';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'एनिमेटेड हैलोवीन';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'पारिवारिक हैलोवीन';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'हैलोवीन पसंदीदा';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'हैलोवीन हॉरर';

  @override
  String get siloSectionSeasonalHalloweenTv => 'हैलोवीन टीवी';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'नए साल की फ़िल्में';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'शनिवार सुबह के कार्टून';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'शनिवार सुबह के पसंदीदा';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90 के दशक की शनिवार सुबह';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'आयरिश फ़िल्में';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'आयरिश टीवी';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'समर ब्लॉकबस्टर';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'गर्मियों की क्लासिक फ़िल्में';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'गर्मियों की यादें';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'थैंक्सगिविंग फ़िल्में';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'फ़ील-गुड पसंदीदा';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'वैलेंटाइन पसंदीदा';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'क्लासिक प्रेम कहानियाँ';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'रोमांटिक ड्रामा';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'वैलेंटाइन रोम-कॉम';

  @override
  String get siloSectionSeasonalPicks => 'सीज़नल पसंद';

  @override
  String siloSectionTopGenre(String genre) {
    return 'टॉप $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'आज की शीर्ष पसंद';

  @override
  String get siloSectionTopRated => 'टॉप रेटेड';

  @override
  String get siloSectionTopRatedMovies => 'टॉप रेटेड फ़िल्में';

  @override
  String get siloSectionTopRatedTv => 'टॉप रेटेड टीवी शो';

  @override
  String get siloSectionTrendingOnServer => 'सर्वर पर ट्रेंडिंग';

  @override
  String get siloSectionTrendingThisWeek => 'इस सप्ताह ट्रेंडिंग';

  @override
  String get recordingsScopeMine => 'मेरी';

  @override
  String get recordingsScopeEveryone => 'सभी';

  @override
  String get myRecordings => 'मेरी रिकॉर्डिंग';

  @override
  String get myRecordingsEmpty =>
      'आप जो रिकॉर्डिंग शेड्यूल करेंगे, वे यहाँ दिखेंगी।';

  @override
  String get addToMyRecordings => 'मेरी रिकॉर्डिंग में जोड़ें';

  @override
  String get addedToMyRecordings => 'मेरी रिकॉर्डिंग में जोड़ा गया';

  @override
  String get addSeriesToMyRecordings => 'सीरीज़ को मेरी रिकॉर्डिंग में जोड़ें';

  @override
  String ownerRecordingOne(String name) {
    return '$name इसे रिकॉर्ड कर रहे हैं';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first और $second इसे रिकॉर्ड कर रहे हैं';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अन्य उपयोगकर्ता इसे रिकॉर्ड कर रहे हैं',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name भी इसका इंतज़ार कर रहे हैं';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first और $second भी इसका इंतज़ार कर रहे हैं';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अन्य उपयोगकर्ता भी इसकी प्रतीक्षा कर रहे हैं',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name की \'मेरी रिकॉर्डिंग\' में भी यह है. इसे रद्द करने पर यह सभी के लिए बंद हो जाएगी।';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first और $second की \'मेरी रिकॉर्डिंग\' में भी यह है. इसे रद्द करने पर यह सभी के लिए बंद हो जाएगी।';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count अन्य उपयोगकर्ताओं के पास भी यह मेरी रिकॉर्डिंग में है. रद्द करने पर यह सभी के लिए बंद हो जाएगी.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name की \'मेरी रिकॉर्डिंग\' में भी यह है. हटाने से यह सभी के लिए हट जाएगी।';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first और $second की \'मेरी रिकॉर्डिंग\' में भी यह है. हटाने से यह सभी के लिए हट जाएगी।';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count अन्य उपयोगकर्ताओं के पास भी यह मेरी रिकॉर्डिंग में है. हटाने पर यह सभी के पास से हट जाएगी.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'रखना';

  @override
  String get sharedCancelForEveryone => 'सभी के लिए रद्द करें';

  @override
  String get sharedDeleteForEveryone => 'सभी के लिए हटाएँ';

  @override
  String get sharedSeriesChange =>
      'अन्य उपयोगकर्ता भी यह सीरीज़ रिकॉर्ड करते हैं. बदलाव सभी पर लागू होंगे।';

  @override
  String get sharedKeepAsIs => 'जैसा है वैसा रखें';

  @override
  String get sharedChangeForEveryone => 'सभी के लिए बदलें';

  @override
  String get showOriginalTitle => 'मूल टाइटल दिखाएँ';

  @override
  String get showOriginalTitleDetailsDescription =>
      'जब मूल टाइटल स्थानीयकृत टाइटल से अलग हो, तो विवरण पेज पर उसे दिखाएँ';

  @override
  String get showOriginalTitleLibraryDescription =>
      'जब मूल टाइटल स्थानीयकृत टाइटल से अलग हो, तो लाइब्रेरी आइटम पर उसे दिखाएँ';

  @override
  String get originalTitleModeOff => 'बंद';

  @override
  String get originalTitleModeReplace => 'मूल टाइटल दिखाएँ';

  @override
  String get originalTitleModeSubtitle => 'उप-शीर्षक के रूप में दिखाएँ';

  @override
  String get originalTitleModeParentheses => 'कोष्ठक में दिखाएँ';

  @override
  String get readerLayoutSingle => 'एक पेज';

  @override
  String get readerLayoutTwoPage => 'दो पेज';

  @override
  String get readerLayoutVertical => 'वर्टिकल';

  @override
  String get readerRightToLeft => 'दाएँ से बाएँ (मंगा)';

  @override
  String get readerLeftToRight => 'बाएँ से दाएँ';

  @override
  String get readerThumbnails => 'थंबनेल';

  @override
  String get readerHighlight => 'हाइलाइट करें';

  @override
  String get readerHighlightSaved => 'हाइलाइट सहेजा गया';

  @override
  String get readerTextSelected => 'टेक्स्ट चुना गया';

  @override
  String get readerSearchInDocument => 'दस्तावेज़ में खोजें';

  @override
  String get readerContents => 'सामग्री';

  @override
  String get readerHighlights => 'हाइलाइट्स';

  @override
  String get readerNoHighlights => 'अभी तक कोई हाइलाइट नहीं';

  @override
  String get readerSettings => 'पढ़ने की सेटिंग्स';

  @override
  String get readerThemeOriginal => 'मूल';

  @override
  String get readerThemePaper => 'पेपर';

  @override
  String get readerThemeQuiet => 'शांत';

  @override
  String get readerThemeCalm => 'शांत';

  @override
  String get readerThemeNight => 'नाइट';

  @override
  String get readerFontSystem => 'सिस्टम';

  @override
  String get readerFontSerif => 'सेरिफ़';

  @override
  String get readerFontSans => 'सैंस';

  @override
  String get readerFontMono => 'मोनो';

  @override
  String get readerJustify => 'जस्टिफ़ाई';

  @override
  String get readerBold => 'बोल्ड';

  @override
  String get readerScroll => 'स्क्रॉल';

  @override
  String get readerInvertColors => 'रंग उलटें';

  @override
  String get readerMarkRead => 'पढ़ा हुआ चिह्नित करें';

  @override
  String get readerReload => 'फिर से लोड करें';

  @override
  String get readerFontBook => 'किताब';

  @override
  String get readerLinkFailed => 'यह लिंक नहीं खुल सका';

  @override
  String get readerFitPage => 'पेज फ़िट करें';

  @override
  String get readerFitWidth => 'चौड़ाई में फ़िट करें';

  @override
  String get readerFitHeight => 'ऊँचाई में फ़िट करें';

  @override
  String get readerZoom => 'ज़ूम';

  @override
  String get readerReadNextIssue => 'अगला अंक पढ़ें';

  @override
  String get readerPdfWrongPassword => 'इस पासवर्ड से यह PDF नहीं खुला';

  @override
  String get shufflePickBadge => 'चुनने में मदद करें';

  @override
  String shufflePickProgress(int current, int total) {
    return '$total में से प्रश्न $current';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$total में से $current';
  }

  @override
  String get shufflePickYourAnswers => 'आपके जवाब';

  @override
  String get shufflePickChange => 'बदलें';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'प्रश्न $number';
  }

  @override
  String get shufflePickTypeTitle => 'फ़िल्म या शो?';

  @override
  String get shufflePickTypeSub =>
      'कोई एक चुनें, या दोनों का विकल्प खुला रखें।';

  @override
  String get shufflePickMovie => 'फ़िल्म';

  @override
  String get shufflePickShow => 'शो';

  @override
  String get shufflePickEither => 'कोई भी';

  @override
  String get shufflePickAnythingGoes => 'कुछ भी चलेगा';

  @override
  String get shufflePickMovieOrShow => 'फ़िल्म या शो';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString फ़िल्में',
      one: '1 फ़िल्म',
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
      other: '$countString सीरीज़',
      one: '1 सीरीज़',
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
      other: '$countString टाइटल',
      one: '1 टाइटल',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'कौन-सी लाइब्रेरी?';

  @override
  String get shufflePickLibrarySubMovies =>
      'केवल फ़िल्मों वाली लाइब्रेरी दिखाई गई हैं।';

  @override
  String get shufflePickLibrarySubShows =>
      'केवल शो वाली लाइब्रेरी दिखाई गई हैं।';

  @override
  String get shufflePickLibrarySubBoth =>
      'केवल फ़िल्मों या शो वाली लाइब्रेरी दिखाई गई हैं।';

  @override
  String get shufflePickAllLibraries => 'सभी लाइब्रेरी';

  @override
  String get shufflePickGenreTitle => 'कोई खास शैली है?';

  @override
  String get shufflePickGenreSub => 'कोई एक चुनें, या खुला रखें।';

  @override
  String get shufflePickAnyGenre => 'कोई भी शैली';

  @override
  String get shufflePickTimeTitle => 'आपके पास कितना समय है?';

  @override
  String get shufflePickTimeSub =>
      'हम केवल वही फ़िल्में चुनेंगे जो इस समय में आ जाएँ।';

  @override
  String get shufflePickTimeShort => '90 मिनट से कम';

  @override
  String get shufflePickTimeShortHint => 'कुछ छोटा';

  @override
  String get shufflePickTimeNormal => 'लगभग 2 घंटे';

  @override
  String get shufflePickTimeNormalHint => 'एक सामान्य फ़िल्म वाली शाम';

  @override
  String get shufflePickTimeLong => 'भव्य लंबी फ़िल्म';

  @override
  String get shufflePickTimeLongHint => 'लंबी फ़िल्में भी चलेंगी';

  @override
  String get shufflePickDoesntMatter => 'कोई फ़र्क नहीं पड़ता';

  @override
  String get shufflePickAnyLength => 'कोई भी अवधि';

  @override
  String get shufflePickSeenTitle => 'पहले देख चुके हैं?';

  @override
  String get shufflePickSeenSub =>
      'कुछ नया देखें, या फिर किसी पुराने पसंदीदा को चुनें।';

  @override
  String get shufflePickSomethingNew => 'कुछ नया';

  @override
  String get shufflePickSomethingNewHint => 'अभी नहीं देखा';

  @override
  String get shufflePickRewatch => 'दोबारा देखना';

  @override
  String get shufflePickRewatchHint => 'पुराना पसंदीदा';

  @override
  String get shufflePickSeenOrNot => 'देखा हो या नहीं';

  @override
  String get shufflePickProgressTitle => 'कुछ नया देखें या देखना जारी रखें?';

  @override
  String get shufflePickProgressSub =>
      'कोई नया शो शुरू करें या अधूरा छोड़ा शो आगे देखें।';

  @override
  String get shufflePickStartNew => 'कुछ नया शुरू करें';

  @override
  String get shufflePickStartNewHint => 'वे शो जो आपने शुरू नहीं किए';

  @override
  String get shufflePickKeepWatching => 'देखना जारी रखें';

  @override
  String get shufflePickKeepWatchingHint => 'जहाँ छोड़ा था, वहीं से देखें';

  @override
  String get shufflePickNewOrStarted => 'नया या शुरू किया हुआ';

  @override
  String get shufflePickSurprise => 'सरप्राइज़ दें';

  @override
  String get shufflePickPicked => 'आपके लिए चुना गया';

  @override
  String get shufflePickClosest => 'सबसे करीबी सुझाव';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'सभी उत्तरों से कुछ भी मेल नहीं खाया, इसलिए इसमें आपके $answers उत्तर शामिल नहीं हैं.',
      one:
          'सभी उत्तरों से कुछ भी मेल नहीं खाया, इसलिए इसमें आपका $answers उत्तर शामिल नहीं है.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'पहले देखा है';

  @override
  String get shufflePickRelaxProgress => 'नया या शुरू किया हुआ';

  @override
  String get shufflePickRelaxTime => 'समय';

  @override
  String get shufflePickRelaxGenre => 'शैली';

  @override
  String get shufflePickRelaxLibrary => 'लाइब्रेरी';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first और $second';
  }

  @override
  String get shufflePickMoreInfo => 'अधिक जानकारी';

  @override
  String get shufflePickNotThisOne => 'यह नहीं';

  @override
  String get shufflePickShuffleAgain => 'फिर से शफ़ल करें';

  @override
  String get shufflePickStartOver => 'फिर से शुरू करें';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString मैच में से सुझाव $current',
      one: '1 मैच में से सुझाव $current',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ये भी सही रहेंगे';

  @override
  String get shufflePickInProgress => 'जारी';

  @override
  String get shufflePickNothing => 'चुनने के लिए कुछ नहीं है';

  @override
  String get shufflePickLoadFailed => 'सर्वर से लोड नहीं हो सका।';

  @override
  String get subtitleSyncTitle => 'ऑडियो के साथ सिंक करें';

  @override
  String get subtitleSyncAction => 'सिंक करें';

  @override
  String get subtitleSyncReset => 'टाइमिंग रीसेट करें';

  @override
  String get subtitleSyncOriginalTiming => 'ओरिजिनल टाइमिंग';

  @override
  String get subtitleSyncHint =>
      'सर्वर ऑडियो सुनकर सबटाइटल को उससे मिलाने के लिए आगे-पीछे करता है. लंबे वीडियो में इसमें कुछ मिनट लग सकते हैं।';

  @override
  String get subtitleSyncQueued => 'सर्वर की प्रतीक्षा हो रही है';

  @override
  String get subtitleSyncAnalyzing => 'ऑडियो सुना जा रहा है';

  @override
  String get subtitleSyncMatching => 'सबटाइटल का मिलान किया जा रहा है';

  @override
  String get subtitleSyncAlreadySynced =>
      'सबटाइटल पहले से ही ऑडियो से मेल खाते हैं।';

  @override
  String get subtitleSyncNoMatch =>
      'ये सबटाइटल ऑडियो से मेल नहीं खाते. शायद ये किसी दूसरी रिलीज़ के लिए हैं।';

  @override
  String get subtitleSyncNoAudio => 'सर्वर इस वीडियो का ऑडियो नहीं पढ़ सकता।';

  @override
  String get subtitleSyncUnavailable =>
      'सर्वर अभी सबटाइटल सिंक नहीं कर सकता. बाद में फिर से कोशिश करें।';

  @override
  String get subtitleSyncChanged =>
      'सिंक करते समय सबटाइटल बदल गए. फिर से कोशिश करें।';

  @override
  String get subtitleSyncFailed => 'सबटाइटल सिंक नहीं हो सके।';

  @override
  String get subtitleSyncResetDone => 'ओरिजिनल टाइमिंग रीस्टोर हो गई।';

  @override
  String get subtitleSyncError =>
      'सर्वर के सबटाइटल सिंक से संपर्क नहीं हो सका।';

  @override
  String get subtitleSyncForbidden =>
      'इस खाते से सबटाइटल सिंक नहीं किए जा सकते।';

  @override
  String subtitleSyncSynced(String offset) {
    return 'सिंक किया गया ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'सर्वर अभी भी सिंक कर रहा है. अगली बार सबटाइटल लोड होने पर नया समय दिखेगा।';

  @override
  String get favoriteMoviesRow => 'पसंदीदा फ़िल्में';

  @override
  String get favoriteSeriesRow => 'पसंदीदा सीरीज़';

  @override
  String get favoriteEpisodesRow => 'पसंदीदा एपिसोड';

  @override
  String get favoritePeopleRow => 'पसंदीदा लोग';

  @override
  String get favoriteArtistsRow => 'पसंदीदा कलाकार';

  @override
  String get favoriteMusicVideosRow => 'पसंदीदा म्यूज़िक वीडियो';

  @override
  String get favoriteAlbumsRow => 'पसंदीदा एल्बम';

  @override
  String get favoriteSongsRow => 'पसंदीदा गाने';

  @override
  String get imdbListsTitle => 'IMDb सूचियाँ';

  @override
  String get imdbListsSubtitle => 'IMDb चार्ट पंक्तियों को क्रमबद्ध करें।';

  @override
  String get tmdbListsTitle => 'TMDB सूचियाँ';

  @override
  String get tmdbListsSubtitle => 'TMDB चार्ट पंक्तियों को क्रमबद्ध करें।';

  @override
  String get tmdbListsNeedsKey =>
      'इस सुविधा का उपयोग करने के लिए Moonbase सेटिंग्स में TMDB API कुंजी कॉन्फ़िगर होनी चाहिए।';

  @override
  String get seerrRowsTitle => 'Seerr पंक्तियाँ';

  @override
  String get seerrRowsSubtitle => 'Seerr डिस्कवरी पंक्तियाँ कॉन्फ़िगर करें।';

  @override
  String get customRowsTitle => 'कस्टम पंक्तियाँ';

  @override
  String get customRowsSubtitle =>
      'उन्नत: विभिन्न स्रोतों से कस्टमाइज़ की गई होम पंक्तियाँ कॉन्फ़िगर करें।';

  @override
  String get mediaTypeBadgesTitle => 'मीडिया प्रकार बैज';

  @override
  String get mediaTypeBadgesSubtitle =>
      'बाहरी होम पंक्ति के कार्ड पर फ़िल्म / सीरीज़ लेबल दिखाएँ';

  @override
  String get refreshCustomRowsTitle => 'कस्टम पंक्तियाँ रीफ़्रेश करें';

  @override
  String get refreshCustomRowsSubtitle =>
      'कस्टम पंक्तियों के कैश को फिर से पूरी तरह अपडेट करें।';

  @override
  String get refreshCustomRowsProgressTitle =>
      'कस्टम पंक्तियाँ रीफ़्रेश हो रही हैं';

  @override
  String get refreshCustomRowsProgressBody =>
      'आपकी कस्टम पंक्तियाँ रीफ़्रेश हो रही हैं और उनके कैश अपडेट हो रहे हैं..।';

  @override
  String get refreshCustomRowsDone => 'आपकी कस्टम पंक्तियाँ रीफ़्रेश हो गईं।';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'कस्टम पंक्तियाँ रीफ़्रेश नहीं हो सकीं: $detail';
  }

  @override
  String get rewatchRowTitle => 'फिर से देखें';

  @override
  String get displayRewatchRow => 'दोबारा देखने की पंक्ति दिखाएँ';

  @override
  String get displayRewatchRowSubtitle =>
      'होम सेक्शन में \'फिर से देखें\' पंक्ति दिखाएँ।';

  @override
  String get rewatchSortDescription =>
      'पूरे किए गए आइटम को क्रमबद्ध करने का तरीका चुनें';

  @override
  String get rewatchSortRecentlyWatched => 'हाल ही में देखा गया';

  @override
  String get rewatchSortRandom => 'रैंडम';

  @override
  String get rewatchIncludeMovies => 'फ़िल्में शामिल करें';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      '\'फिर से देखें\' पंक्ति में देखी जा चुकी फ़िल्में दिखाएँ';

  @override
  String get rewatchIncludeShows => 'सीरीज़ शामिल करें';

  @override
  String get rewatchIncludeShowsSubtitle =>
      '\'फिर से देखें\' पंक्ति में देखे जा चुके टीवी शो दिखाएँ';

  @override
  String get rewatchIncludeCollections => 'कलेक्शन शामिल करें';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      '\'फिर से देखें\' पंक्ति में देखे जा चुके कलेक्शन दिखाएँ';

  @override
  String get homeRowKindCollections => 'कलेक्शन पंक्ति';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server से कलेक्शन पंक्ति';
  }

  @override
  String get homeRowKindGenres => 'शैलियों की पंक्ति';

  @override
  String get homeRowKindPlaylists => 'प्लेलिस्ट पंक्ति';

  @override
  String get homeRowKindAudio => 'ऑडियो पंक्ति';

  @override
  String get stillWatchingPromptDescription =>
      'लगातार X एपिसोड के बाद \'देखना जारी रखें\' प्रॉम्प्ट दिखाएँ।';

  @override
  String get audioRedetectTitle =>
      'फिर से पहचानें और अनुशंसित सेटिंग्स लागू करें';

  @override
  String get audioRedetectSubtitle =>
      'ऑडियो की पहचान फिर से करें और अनुशंसित सेटिंग्स पर रीसेट करें।';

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
