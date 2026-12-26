// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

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
  String get animeMarkerPending => 'పెండింగ్‌లో ఉంది';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'ఇంటర్‌ఫేస్ భాష';

  @override
  String get systemLanguageDefault => 'సిస్టమ్ డిఫాల్ట్';

  @override
  String get signIn => 'సైన్ ఇన్ చేయండి';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'ఖాళీ';

  @override
  String connectingToServer(String serverName) {
    return '$serverNameకి కనెక్ట్ అవుతోంది';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'పాస్వర్డ్';

  @override
  String get username => 'వినియోగదారు పేరు';

  @override
  String get email => 'ఇమెయిల్';

  @override
  String get quickConnectInstruction =>
      'మీ సర్వర్ వెబ్ డ్యాష్‌బోర్డ్‌లో ఈ కోడ్‌ని నమోదు చేయండి:';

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
  String get waitingForAuthorization => 'అధికారం కోసం వేచి ఉంది...';

  @override
  String get back => 'వెనుకకు';

  @override
  String get serverUnavailable => 'సర్వర్ అందుబాటులో లేదు';

  @override
  String get loginFailed => 'లాగిన్ విఫలమైంది';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect అందుబాటులో లేదు: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect అందుబాటులో లేదు ($status): $detail';
  }

  @override
  String get whosWatching => 'ఎవరు చూస్తున్నారు?';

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
  String get accountActive => 'చురుకుగా';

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
  String get avatarPickerPeople => 'ప్రజలు';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'ఇప్పుడు';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'వినియోగదారుని జోడించండి';

  @override
  String get selectServer => 'సర్వర్‌ని ఎంచుకోండి';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin వెర్షన్ $version';
  }

  @override
  String get savedServers => 'సేవ్ చేసిన సర్వర్లు';

  @override
  String get discoveredServers => 'సర్వర్‌లను కనుగొన్నారు';

  @override
  String get noneFound => 'ఏదీ కనుగొనబడలేదు';

  @override
  String get unableToConnectToServer => 'సర్వర్‌కి కనెక్ట్ చేయడం సాధ్యపడలేదు';

  @override
  String get addServer => 'సర్వర్‌ని జోడించండి';

  @override
  String get embyConnect => 'Emby కనెక్ట్ చేయండి';

  @override
  String get removeServer => 'సర్వర్‌ని తీసివేయండి';

  @override
  String removeServerConfirmation(String serverName) {
    return 'మీ సర్వర్‌ల నుండి \"$serverName\"ని తీసివేయాలా?';
  }

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get remove => 'తీసివేయండి';

  @override
  String get connectToServer => 'సర్వర్‌కి కనెక్ట్ చేయండి';

  @override
  String get serverAddress => 'సర్వర్ చిరునామా';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'కనెక్ట్ చేయండి';

  @override
  String get secureStorageUnavailable => 'సురక్షిత నిల్వ అందుబాటులో లేదు';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin మీ సిస్టమ్ కీరింగ్‌ని యాక్సెస్ చేయలేకపోయింది. లాగిన్ కొనసాగవచ్చు, కానీ కీరింగ్ అన్‌లాక్ చేయబడే వరకు సురక్షిత టోకెన్ నిల్వ అందుబాటులో ఉండకపోవచ్చు.';

  @override
  String get ok => 'సరే';

  @override
  String get settingsAppearanceTheme => 'యాప్ థీమ్';

  @override
  String get detailScreenStyle => 'వివరాల స్క్రీన్ శైలి';

  @override
  String get detailScreenStyleSubtitle =>
      'క్లాసిక్ అనేది Moonfin అసలైన మధ్యస్థ లేఅవుట్. మోడర్న్ అనేది స్క్రీన్‌కు అనుగుణంగా మారే సినిమాటిక్ లేఅవుట్.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'క్లాసిక్';

  @override
  String get detailScreenStyleModern => 'మోడర్న్';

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
  String get spotlightCollectionsCard => 'సేకరణలు';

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
  String get detailScreenStylePremiere => 'ప్రీమియర్';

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
  String get expandedTabs => 'విస్తరించిన ట్యాబ్‌లు';

  @override
  String get expandedTabsSubtitle =>
      'ట్యాబ్‌లను బ్రౌజ్ చేస్తున్నప్పుడు వాటి కంటెంట్‌ను స్వయంచాలకంగా చూపుతుంది. ప్రతి ట్యాబ్‌ను మాన్యువల్‌గా తెరవడానికి, మూసివేయడానికి దీన్ని ఆఫ్ చేయండి.';

  @override
  String get showTechnicalDetails => 'సాంకేతిక వివరాలను చూపించాలా?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'బ్యానర్ సారాంశంలో కోడెక్, రిజల్యూషన్, స్ట్రీమ్ సమాచారాన్ని చూపుతుంది';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'సిఫార్సు వ్యవస్థ';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin సిఫార్సులు అనే స్థానిక-లైబ్రరీ అల్గారిథమ్‌ను లేదా ఆన్‌లైన్ TMDb సారూప్య కొలమానాలను ఉపయోగించండి. గమనిక: ఆన్‌లైన్ సిఫార్సులకు Seerr ఇంటిగ్రేషన్ అవసరం.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin సిఫార్సులు';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb సారూప్యత';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'పేరెంటల్ రేటింగ్ పరిమితిని వర్తింపజేయాలా?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'లక్ష్య మీడియా పేరెంటల్ రేటింగ్ ఆధారంగా Moonfin సిఫార్సులను పరిమితం చేస్తుంది';

  @override
  String get interfaceStyle => 'ఇంటర్‌ఫేస్ శైలి';

  @override
  String get interfaceStyleSubtitle =>
      'ఆటోమేటిక్ మీ పరికరానికి సరిపోతుంది. ఒక రూపాన్ని బలవంతంగా అమలు చేయడానికి Apple లేదా Materialను ఎంచుకోండి.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'క్లాసిక్';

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
  String get interfaceStyleAutomatic => 'ఆటోమేటిక్';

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
  String get interfaceLayoutAutomatic => 'ఆటోమేటిక్';

  @override
  String get interfaceLayoutTv => 'టీవీ';

  @override
  String get interfaceLayoutDesktop => 'డెస్క్‌టాప్';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'గ్లాస్ నాణ్యత';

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
      'ఆటో ఈ పరికరానికి ఉత్తమ గ్లాస్ ప్రభావాన్ని ఎంచుకుంటుంది. ఫుల్ నిజమైన బ్లర్‌ను బలవంతంగా అమలు చేస్తుంది; రిడ్యూస్డ్ GPU శక్తిని ఆదా చేసే తేలికపాటి గ్లాస్‌ను ఉపయోగిస్తుంది.';

  @override
  String get glassQualityAuto => 'ఆటో';

  @override
  String get glassQualityFull => 'ఫుల్';

  @override
  String get glassQualityReduced => 'రిడ్యూస్డ్';

  @override
  String get performanceMode => 'పనితీరు';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'ఆటో';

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
  String get rendererModeAuto => 'ఆటో';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'యాప్‌ని పునఃప్రారంభించకుండానే Moonfin మరియు Neon Pulse మధ్య మారండి';

  @override
  String get customThemeTitle => 'అనుకూల థీమ్';

  @override
  String get customThemeSubtitle =>
      'అనుకూల థీమ్‌లు Moonfin అంతటా దృశ్య అంశాలను మారుస్తాయి. మీ శైలికి సరిపోయేలా వీటిలో ఒకదాన్ని ఎంచుకోండి.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'క్లాసిక్';

  @override
  String get keyboardStyleGlass => 'గ్లాస్';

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
      'ప్రస్తుత Moonfin లుక్ మీరందరూ ఇష్టపడుతున్నారు';

  @override
  String get themeNeonPulse => 'నియాన్ పల్స్';

  @override
  String get themeNeonPulseSubtitle =>
      'మెజెంటా గ్లో, సియాన్ టెక్స్ట్ మరియు బలమైన క్రోమ్ కాంట్రాస్ట్‌తో సింథ్‌వేవ్ స్టైలింగ్';

  @override
  String get themeGlass => 'గ్లాస్';

  @override
  String get themeGlassSubtitle =>
      'కదిలే గ్రేడియంట్ నేపథ్యం, మంచు లాంటి ఉపరితలాలు, Apple-నీలం యాక్సెంట్‌తో లిక్విడ్-గ్లాస్ శైలి';

  @override
  String get theme8BitHero => '8-బిట్ హీరో';

  @override
  String get theme8BitHeroSubtitle =>
      'దట్టమైన రంగుల ప్యాలెట్, చతురస్రాకార అంచులు, గట్టి నీడలు, పిక్సెల్ ఫాంట్‌తో రెట్రో పిక్సెల్-ఆర్ట్ శైలి';

  @override
  String get embyConnectSignInSubtitle =>
      'మీ Emby Connect ఖాతాతో సైన్ ఇన్ చేయండి';

  @override
  String get emailOrUsername => 'ఇమెయిల్ లేదా వినియోగదారు పేరు';

  @override
  String get selectAServer => 'సర్వర్‌ని ఎంచుకోండి';

  @override
  String get tryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get noLinkedServers =>
      'ఈ Emby Connect ఖాతాకు సర్వర్‌లు ఏవీ లింక్ చేయబడలేదు';

  @override
  String get invalidEmbyConnectCredentials => 'చెల్లని Emby Connect ఆధారాలు';

  @override
  String get invalidEmbyConnectLogin =>
      'చెల్లని Emby Connect వినియోగదారు పేరు లేదా పాస్‌వర్డ్';

  @override
  String get embyConnectExchangeNotSupported =>
      'సర్వర్ Emby Connect మార్పిడికి మద్దతు ఇవ్వదు';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect లేదా ఎంచుకున్న సర్వర్‌ని సంప్రదిస్తున్నప్పుడు నెట్‌వర్క్ లోపం';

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
  String get loadingLinkedServers => 'లింక్ చేసిన సర్వర్‌లను లోడ్ చేస్తోంది...';

  @override
  String get connectingToServerEllipsis => 'సర్వర్‌కి కనెక్ట్ చేస్తోంది...';

  @override
  String get noReachableAddress => 'చేరుకోగల చిరునామా ఏదీ అందించబడలేదు';

  @override
  String get invalidServerExchangeResponse =>
      'సర్వర్ ఎక్స్ఛేంజ్ ఎండ్ పాయింట్ నుండి చెల్లని ప్రతిస్పందన';

  @override
  String unableToConnectTo(String target) {
    return '$targetకి కనెక్ట్ చేయడం సాధ్యపడలేదు';
  }

  @override
  String get exitApp => 'Moonfin నుండి నిష్క్రమించాలా?';

  @override
  String get exitAppConfirmation =>
      'మీరు ఖచ్చితంగా నిష్క్రమించాలనుకుంటున్నారా?';

  @override
  String get exit => 'నిష్క్రమించు';

  @override
  String get gameMenu => 'మెను';

  @override
  String get gamePaused => 'పాజ్ చేయబడింది';

  @override
  String get gameSaveState => 'స్థితిని సేవ్ చేయండి';

  @override
  String get games => 'గేమ్‌లు';

  @override
  String get gameLoadState => 'స్థితిని లోడ్ చేయండి';

  @override
  String get gameFastForward => 'ఫాస్ట్-ఫార్వర్డ్';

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
  String get gameEmulatorSettings => 'ఎమ్యులేటర్ సెట్టింగ్‌లు';

  @override
  String get gameNoCoreOptions => 'ఈ కోర్‌కు సర్దుబాటు చేయగల ఎంపికలు లేవు.';

  @override
  String get gameHoldToOpenMenu => 'మెనును తెరవడానికి నొక్కి పట్టుకోండి';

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
      'ఈ పరికరంలో గేమ్‌లను ఆడటం ఇంకా మద్దతు లేదు.';

  @override
  String get noHomeRowsLoaded => 'హోమ్ వరుసలు ఏవీ లోడ్ చేయబడలేదు';

  @override
  String get noHomeRowsHint =>
      'యాక్టివ్ హోమ్ విభాగాలను రిఫ్రెష్ చేయడానికి లేదా తగ్గించడానికి ప్రయత్నించండి.';

  @override
  String get retryHomeRows => 'హోమ్ వరుసలను మళ్లీ ప్రయత్నించండి';

  @override
  String get guide => 'గైడ్';

  @override
  String get recordings => 'రికార్డింగ్‌లు';

  @override
  String get schedule => 'షెడ్యూల్';

  @override
  String get series => 'సిరీస్';

  @override
  String get noItemsFound => 'అంశాలు ఏవీ కనుగొనబడలేదు';

  @override
  String get home => 'హోమ్';

  @override
  String get browseAll => 'అన్నీ బ్రౌజ్ చేయండి';

  @override
  String get genres => 'శైలులు';

  @override
  String get collectionPlaceholder => 'సేకరణ అంశాలు ఇక్కడ కనిపిస్తాయి';

  @override
  String get browseByLetter => 'అక్షరం ద్వారా బ్రౌజ్ చేయండి';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'ఆల్ఫాబెటిక్ బ్రౌజ్ ఇక్కడ కనిపిస్తుంది';

  @override
  String get suggestions => 'సూచనలు';

  @override
  String get suggestionsPlaceholder => 'సూచించబడిన అంశాలు ఇక్కడ కనిపిస్తాయి';

  @override
  String get failedToLoadLibraries => 'లైబ్రరీలను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get noLibrariesFound => 'లైబ్రరీలు ఏవీ కనుగొనబడలేదు';

  @override
  String get library => 'లైబ్రరీ';

  @override
  String get displaySettings => 'ప్రదర్శన సెట్టింగ్‌లు';

  @override
  String get allGenres => 'అన్ని శైలులు';

  @override
  String get noGenresFound => 'జానర్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String failedToLoadFolderError(String error) {
    return 'ఫోల్డర్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get thisFolderIsEmpty => 'ఈ ఫోల్డర్ ఖాళీగా ఉంది';

  @override
  String itemCountLabel(int count) {
    return '$count అంశాలు';
  }

  @override
  String get failedToLoadFavorites => 'ఇష్టమైన వాటిని లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get retry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get noFavoritesYet => 'ఇంకా ఇష్టమైనవి లేవు';

  @override
  String get favorites => 'ఇష్టమైనవి';

  @override
  String totalCountItems(int count) {
    return '$count అంశాలు';
  }

  @override
  String get continuing => 'కొనసాగుతోంది';

  @override
  String get ended => 'ముగిసింది';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'క్రమబద్ధీకరించు & ఫిల్టర్';

  @override
  String get type => 'టైప్ చేయండి';

  @override
  String get sortBy => 'క్రమబద్ధీకరించు';

  @override
  String get display => 'ప్రదర్శించు';

  @override
  String get imageType => 'చిత్రం రకం';

  @override
  String get posterSize => 'పోస్టర్ పరిమాణం';

  @override
  String get small => 'చిన్నది';

  @override
  String get medium => 'మధ్యస్థం';

  @override
  String get large => 'పెద్దది';

  @override
  String get extraLarge => 'అదనపు పెద్దది';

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
    return '$name — శైలులు';
  }

  @override
  String get views => 'వీక్షణలు';

  @override
  String get albums => 'ఆల్బమ్‌లు';

  @override
  String get albumArtists => 'ఆల్బమ్ కళాకారులు';

  @override
  String get artists => 'కళాకారులు';

  @override
  String get bookmarks => 'బుక్‌మార్క్‌లు';

  @override
  String get noSavedBookmarks =>
      'ఈ శీర్షిక కోసం ఇంకా సేవ్ చేయబడిన బుక్‌మార్క్‌లు లేవు.';

  @override
  String get openBook => 'ఓపెన్ బుక్';

  @override
  String get chapter => 'అధ్యాయం';

  @override
  String get page => 'పేజీ';

  @override
  String get bookmark => 'బుక్మార్క్';

  @override
  String get justNow => 'ఇప్పుడే';

  @override
  String minutesAgo(int count) {
    return '$countని క్రితం';
  }

  @override
  String hoursAgo(int count) {
    return '$countగం క్రితం';
  }

  @override
  String daysAgo(int count) {
    return '$countరో క్రితం';
  }

  @override
  String get discoverySubjects => 'డిస్కవరీ సబ్జెక్ట్‌లు';

  @override
  String get apply => 'వర్తింపజేయండి';

  @override
  String get openLink => 'లింక్ తెరవండి';

  @override
  String get scanWithYourPhone => 'మీ ఫోన్‌తో స్కాన్ చేయండి';

  @override
  String get audiobookGenres => 'ఆడియోబుక్ శైలులు';

  @override
  String get scrollLeft => 'ఎడమవైపు స్క్రోల్ చేయండి';

  @override
  String get scrollRight => 'కుడివైపు స్క్రోల్ చేయండి';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'ప్రస్తుతం ఈ శైలిని లోడ్ చేయడం సాధ్యపడలేదు.';

  @override
  String get continueReading => 'చదవడం కొనసాగించు';

  @override
  String get savedHighlights => 'సేవ్ చేసిన ముఖ్యాంశాలు';

  @override
  String get continueListening => 'వినడం కొనసాగించండి';

  @override
  String get listen => 'వినండి';

  @override
  String get resume => 'కొనసాగించండి';

  @override
  String get failedToLoadLibrary => 'లైబ్రరీని లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get popularNow => 'ఇప్పుడు జనాదరణ పొందింది';

  @override
  String get savedForLater => 'తర్వాత కోసం సేవ్ చేయబడింది';

  @override
  String get topListens => 'అగ్రశ్రేణి శ్రోతలు';

  @override
  String get unreadDiscoveries => 'చదవని ఆవిష్కరణలు';

  @override
  String get pickUpAgain => 'మళ్లీ పికప్ చేయండి';

  @override
  String get bookHighlightsDescription =>
      'హైలైట్‌లు, ఇష్టమైనవి లేదా రీడింగ్ ప్రోగ్రెస్‌తో కూడిన మీ పుస్తకాలు.';

  @override
  String get handPickedFromLibrary =>
      'మీ లైబ్రరీ నుండి చేతితో ఎంపిక చేయబడింది.';

  @override
  String get handPickedFromListeningQueue =>
      'మీ శ్రవణ క్యూ నుండి చేతితో ఎంపిక చేయబడింది.';

  @override
  String get booksWithHighlights =>
      'ముఖ్యాంశాలు, ఇష్టమైనవి లేదా పఠన పురోగతితో పుస్తకాలు.';

  @override
  String get jumpBackNarration =>
      'మీ స్థలం కోసం వేటాడకుండా కథనంలోకి తిరిగి వెళ్లండి.';

  @override
  String get unreadBooksReady =>
      'తదుపరి నిశ్శబ్ద గంట కోసం చదవని పుస్తకాలు సిద్ధంగా ఉన్నాయి.';

  @override
  String get quickAccessFavorites =>
      'మీరు తిరిగి వస్తున్న పుస్తకాలకు త్వరిత ప్రాప్యత.';

  @override
  String get searchAudiobooks => 'ఆడియోబుక్‌లను శోధించండి';

  @override
  String get searchYourLibrary => 'మీ లైబ్రరీని శోధించండి';

  @override
  String get pickUpStory => 'మీరు ఆపివేసిన కథను తీయండి';

  @override
  String get savedPlacesChapters =>
      'మీరు సేవ్ చేసిన స్థలాలు మరియు అసంపూర్తిగా ఉన్న అధ్యాయాలు';

  @override
  String authorsCount(int count) {
    return '$count రచయితలు';
  }

  @override
  String genresCount(int count) {
    return '$count శైలులు';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% పూర్తయింది';
  }

  @override
  String get readyWhenYouAre => 'మీరు ఉన్నప్పుడు సిద్ధంగా ఉండండి';

  @override
  String get details => 'వివరాలు';

  @override
  String get listeningRoom => 'వినే గది';

  @override
  String get bookmarksAndProgress => 'బుక్‌మార్క్‌లు & పురోగతి';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'చదవడానికి-ప్రాధాన్యత ఇచ్చే బ్రౌజింగ్ కోసం $count శీర్షికలు అమర్చబడ్డాయి.';
  }

  @override
  String get titles => 'శీర్షికలు';

  @override
  String get allTitles => 'అన్ని శీర్షికలు';

  @override
  String get authors => 'రచయితలు';

  @override
  String get browseByAuthor => 'రచయిత ద్వారా బ్రౌజ్ చేయండి';

  @override
  String get browseByGenre => 'జానర్ ద్వారా బ్రౌజ్ చేయండి';

  @override
  String get discover => 'కనుగొనండి';

  @override
  String get noBookmarkedItems => 'ఇంకా బుక్‌మార్క్ చేయబడిన అంశాలు ఏవీ లేవు';

  @override
  String get nothingMatchesSection =>
      'ఈ విభాగానికి ఇంకా ఏదీ సరిపోలలేదు. మరొక ట్యాబ్‌ని ప్రయత్నించండి లేదా లైబ్రరీ సమకాలీకరణ పూర్తయిన తర్వాత తిరిగి రండి.';

  @override
  String get audiobooks => 'ఆడియోబుక్స్';

  @override
  String noLabelFound(String label) {
    return '$label ఏదీ కనుగొనబడలేదు';
  }

  @override
  String get folder => 'ఫోల్డర్';

  @override
  String get filters => 'ఫిల్టర్లు';

  @override
  String get readingStatus => 'పఠన స్థితి';

  @override
  String get playedStatus => 'ప్లేడ్ స్టేటస్';

  @override
  String get readStatus => 'చదవండి';

  @override
  String get watched => 'వీక్షించినవి';

  @override
  String get unread => 'చదవలేదు';

  @override
  String get unwatched => 'వీక్షించనివి';

  @override
  String get seriesStatus => 'సిరీస్ స్థితి';

  @override
  String get allLibraries => 'అన్ని లైబ్రరీలు';

  @override
  String get books => 'పుస్తకాలు';

  @override
  String get latestBooks => 'సరికొత్త పుస్తకాలు';

  @override
  String get latestAudiobooks => 'సరికొత్త ఆడియోబుక్‌లు';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పుస్తకాలు',
      one: '1 పుస్తకం',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'పుస్తకం';

  @override
  String get bookFormatAudiobook => 'ఆడియోబుక్';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'ఈ రచయిత కోసం పుస్తకాలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% చదివారు';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time మిగిలి ఉంది';
  }

  @override
  String get bookHeroRead => 'చదవండి';

  @override
  String get bookHeroListen => 'వినండి';

  @override
  String get author => 'రచయిత';

  @override
  String get unknownAuthor => 'తెలియని రచయిత';

  @override
  String get uncategorized => 'వర్గీకరించబడలేదు';

  @override
  String get overview => 'అవలోకనం';

  @override
  String get noLibrivoxDescription =>
      'ఈ శీర్షిక కోసం LibriVox ద్వారా ఇంకా ఎలాంటి వివరణ అందించబడలేదు.';

  @override
  String get readers => 'పాఠకులు';

  @override
  String get openLinks => 'లింక్‌లను తెరవండి';

  @override
  String get librivoxPage => 'LibriVox పేజీ';

  @override
  String get internetArchive => 'ఇంటర్నెట్ ఆర్కైవ్';

  @override
  String get rssFeed => 'RSS ఫీడ్';

  @override
  String get downloadZip => 'జిప్ డౌన్‌లోడ్ చేయండి';

  @override
  String sectionCountLabel(int count) {
    return '$count విభాగాలు';
  }

  @override
  String firstPublished(int year) {
    return 'మొదట ప్రచురించబడింది $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'ఈ శీర్షిక కోసం ఇంకా Open Library నుండి స్థూలదృష్టి అందుబాటులో లేదు.';

  @override
  String get subjects => 'సబ్జెక్టులు';

  @override
  String get all => 'అన్నీ';

  @override
  String booksCount(int count) {
    return '$count పుస్తకాలు';
  }

  @override
  String get couldNotLoadSubject =>
      'ప్రస్తుతం ఈ విషయాన్ని లోడ్ చేయడం సాధ్యపడలేదు.';

  @override
  String get audiobookDetails => 'ఆడియోబుక్ వివరాలు';

  @override
  String authorsCountTitle(int count) {
    return '$count రచయితలు';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆడియోబుక్‌లు',
      one: '1 ఆడియోబుక్',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ట్రాక్ జాబితా';

  @override
  String get itemListPlaceholder => 'అంశం జాబితా ఇక్కడ కనిపిస్తుంది';

  @override
  String get failedToLoad => 'లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get delete => 'తొలగించండి';

  @override
  String get save => 'సేవ్ చేయండి';

  @override
  String get moreLikeThis => 'ఇలాంటివి మరిన్ని';

  @override
  String get castAndCrew => 'తారాగణం & సిబ్బంది';

  @override
  String get collection => 'సేకరణ';

  @override
  String get episodes => 'ఎపిసోడ్‌లు';

  @override
  String get nextUp => 'తదుపరి';

  @override
  String get seasons => 'సీజన్‌లు';

  @override
  String get chapters => 'అధ్యాయాలు';

  @override
  String get features => 'ఫీచర్లు';

  @override
  String get movies => 'సినిమాలు';

  @override
  String get musicVideos => 'మ్యూజిక్ వీడియోలు';

  @override
  String get other => 'ఇతర';

  @override
  String get discography => 'డిస్కోగ్రఫీ';

  @override
  String get similarArtists => 'ఇలాంటి కళాకారులు';

  @override
  String get tableOfContents => 'విషయ సూచిక';

  @override
  String get tracklist => 'ట్రాక్‌లిస్ట్';

  @override
  String discNumber(int number) {
    return 'డిస్క్ $number';
  }

  @override
  String get biography => 'జీవిత చరిత్ర';

  @override
  String get authorDetails => 'రచయిత వివరాలు';

  @override
  String get noOverviewAvailable =>
      'ఈ శీర్షిక కోసం ఇంకా స్థూలదృష్టి అందుబాటులో లేదు.';

  @override
  String get noBiographyAvailable => 'ఈ రచయితకు జీవిత చరిత్ర అందుబాటులో లేదు.';

  @override
  String get unableToLoadAuthorDetails =>
      'ప్రస్తుతం రచయిత వివరాలను లోడ్ చేయడం సాధ్యపడలేదు.';

  @override
  String published(int year) {
    return 'ప్రచురించబడింది $year';
  }

  @override
  String get publicationDateUnknown => 'ప్రచురణ తేదీ తెలియదు';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సీజన్‌లు',
      one: '1 సీజన్',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$timeకి ముగుస్తుంది';
  }

  @override
  String get items => 'అంశాలు';

  @override
  String get extras => 'అదనపు అంశాలు';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'తెర వెనుక';

  @override
  String get deletedScenes => 'తొలగించిన సన్నివేశాలు';

  @override
  String get featurettes => 'ఫీచరెట్‌లు';

  @override
  String get interviews => 'ఇంటర్వ్యూలు';

  @override
  String get scenes => 'సన్నివేశాలు';

  @override
  String get shorts => 'షార్ట్స్';

  @override
  String get trailers => 'ట్రైలర్‌లు';

  @override
  String timeRemaining(String time) {
    return '$time మిగిలి ఉంది';
  }

  @override
  String endsIn(String time) {
    return '$timeలో ముగుస్తుంది';
  }

  @override
  String get view => 'చూడండి';

  @override
  String get resumeReading => 'పఠనం పునఃప్రారంభించండి';

  @override
  String get read => 'చదవండి';

  @override
  String resumeFrom(String position) {
    return '$position నుండి కొనసాగించండి';
  }

  @override
  String get play => 'ప్లే చేయండి';

  @override
  String get startOver => 'ప్రారంభించండి';

  @override
  String get restart => 'పునఃప్రారంభించండి';

  @override
  String get readOffline => 'ఆఫ్‌లైన్‌లో చదవండి';

  @override
  String get playOffline => 'ఆఫ్‌లైన్‌లో ప్లే చేయండి';

  @override
  String get audio => 'ఆడియో';

  @override
  String get subtitles => 'ఉపశీర్షికలు';

  @override
  String get version => 'వెర్షన్';

  @override
  String get cast => 'కాస్ట్ చేయండి';

  @override
  String get castMembers => 'కాస్ట్ చేయండి';

  @override
  String get trailer => 'ట్రైలర్';

  @override
  String get finished => 'పూర్తయింది';

  @override
  String get favorited => 'ఇష్టమైనవి';

  @override
  String get favorite => 'ఇష్టమైనది';

  @override
  String get playlist => 'ప్లేజాబితా';

  @override
  String get downloaded => 'డౌన్‌లోడ్ చేయబడింది';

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
  String get downloadAll => 'అన్నీ డౌన్‌లోడ్ చేయండి';

  @override
  String get download => 'డౌన్‌లోడ్ చేయండి';

  @override
  String get deleteDownloaded => 'డౌన్‌లోడ్ చేసిన వాటిని తొలగించండి';

  @override
  String get goToSeries => 'సిరీస్‌కి వెళ్లండి';

  @override
  String get goToAlbum => 'ఆల్బమ్‌కి వెళ్లండి';

  @override
  String get goToArtist => 'ఆర్టిస్ట్‌కి వెళ్లండి';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'మెటాడేటాను సవరించండి';

  @override
  String get less => 'తక్కువ';

  @override
  String get more => 'మరిన్ని';

  @override
  String get deleteItem => 'అంశాన్ని తొలగించండి';

  @override
  String get deletePlaylist => 'ప్లేజాబితాను తొలగించండి';

  @override
  String get deletePlaylistMessage => 'సర్వర్ నుండి ఈ ప్లేజాబితాను తొలగించాలా?';

  @override
  String get deleteItemMessage => 'సర్వర్ నుండి ఈ అంశాన్ని తొలగించాలా?';

  @override
  String get failedToDeletePlaylist => 'ప్లేజాబితాను తొలగించడంలో విఫలమైంది';

  @override
  String get failedToDeleteItem => 'అంశాన్ని తొలగించడంలో విఫలమైంది';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'ప్లేజాబితా పేరు మార్చండి';

  @override
  String get playlistName => 'ప్లేజాబితా పేరు';

  @override
  String get deleteDownloadedAlbum => 'డౌన్‌లోడ్ చేసిన ఆల్బమ్‌ను తొలగించండి';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" కోసం డౌన్‌లోడ్ చేసిన ట్రాక్‌లను తొలగించాలా?';
  }

  @override
  String get downloadedTracksDeleted =>
      'డౌన్‌లోడ్ చేసిన ట్రాక్‌లు తొలగించబడ్డాయి';

  @override
  String get downloadedTracksDeleteFailed =>
      'డౌన్‌లోడ్ చేసిన కొన్ని ట్రాక్‌లను తొలగించడం సాధ్యపడలేదు';

  @override
  String get noTracksLoaded => 'ట్రాక్‌లు ఏవీ లోడ్ చేయబడలేదు';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel ఏదీ లోడ్ కాలేదు';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title డౌన్‌లోడ్ అవుతోంది ($count అంశాలు)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'సర్వర్ నుండి \"$name\"ని ఖచ్చితంగా తొలగించాలా? ఈ చర్యను రద్దు చేయలేరు.';
  }

  @override
  String get itemDeleted => 'అంశం తొలగించబడింది';

  @override
  String get noPlayableTrailerFound => 'ప్లే చేయగల ట్రైలర్ ఏదీ కనుగొనబడలేదు.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'మద్దతు లేని పుస్తక ఫార్మాట్: .$extension';
  }

  @override
  String get audioTrack => 'ఆడియో ట్రాక్';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'ఉపశీర్షిక ట్రాక్';

  @override
  String get none => 'ఏదీ లేదు';

  @override
  String get downloadSubtitlesLabel => 'ఉపశీర్షికలను డౌన్‌లోడ్ చేయండి...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles ప్లగ్ఇన్ ఉపయోగించి శోధించండి';

  @override
  String get downloadSubtitles => 'ఉపశీర్షికలను డౌన్‌లోడ్ చేయండి';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'ఎంచుకున్న ఉపశీర్షిక చెల్లదు.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'సబ్‌టైటిల్ డౌన్‌లోడ్ చేయబడి ఎంపిక చేయబడింది: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'ఉపశీర్షిక డౌన్‌లోడ్ చేయబడింది. Jellyfin అంశాన్ని రిఫ్రెష్ చేస్తున్నప్పుడు కనిపించడానికి కొంత సమయం పట్టవచ్చు.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language కోసం రిమోట్ సబ్‌టైటిల్‌లు ఏవీ కనుగొనబడలేదు.';
  }

  @override
  String get selectVersion => 'సంస్కరణను ఎంచుకోండి';

  @override
  String versionNumber(int number) {
    return 'వెర్షన్ $number';
  }

  @override
  String get downloadAllQuality => 'అన్నీ డౌన్‌లోడ్ చేసుకోండి — నాణ్యత';

  @override
  String get downloadQuality => 'డౌన్‌లోడ్ నాణ్యత';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'మధ్యస్థం';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'మొబైల్';

  @override
  String get originalFileNoReencoding => 'అసలు ఫైల్, రీ-ఎన్‌కోడింగ్ లేదు';

  @override
  String get originalFilesNoReencoding => 'అసలు ఫైల్‌లు, రీ-ఎన్‌కోడింగ్ లేదు';

  @override
  String get noEpisodesLoaded => 'ఎపిసోడ్‌లు ఏవీ లోడ్ చేయబడలేదు';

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
    return '$name డౌన్‌లోడ్ అవుతోంది ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'డౌన్‌లోడ్ చేసిన ఫైల్‌లను తొలగించండి';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel కోసం స్థానిక ఫైల్‌లను తొలగించాలా?\n\nఇది నిల్వ స్థలాన్ని ఖాళీ చేస్తుంది. మీరు తర్వాత మళ్లీ డౌన్‌లోడ్ చేసుకోవచ్చు.';
  }

  @override
  String get downloadedFilesDeleted => 'డౌన్‌లోడ్ చేసిన ఫైల్‌లు తొలగించబడ్డాయి';

  @override
  String get failedToDeleteFiles => 'ఫైల్‌లను తొలగించడంలో విఫలమైంది';

  @override
  String get deleteFiles => 'ఫైల్‌లను తొలగించండి';

  @override
  String get director => 'దర్శకుడు';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'దర్శకులు';

  @override
  String get writer => 'రచయిత';

  @override
  String get writers => 'రచయితలు';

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
  String get studio => 'స్టూడియో';

  @override
  String studioMoreCount(int count) {
    return '+$count మరిన్ని';
  }

  @override
  String totalEpisodes(int count) {
    return '$count ఎపిసోడ్‌లు';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'ఎపిసోడ్ $number';
  }

  @override
  String chapterNumber(int number) {
    return 'అధ్యాయం $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ట్రాక్‌లు',
      one: '1 ట్రాక్',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అధ్యాయాలు',
      one: '1 అధ్యాయం',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'జననం $date';
  }

  @override
  String died(String date) {
    return 'మరణం $date';
  }

  @override
  String age(int age) {
    return 'వయస్సు $age';
  }

  @override
  String get showLess => 'తక్కువ చూపించు';

  @override
  String get readMore => 'మరింత చదవండి';

  @override
  String get shuffle => 'షఫుల్ చేయండి';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'మొత్తం సంగీతాన్ని షఫుల్ చేయండి';

  @override
  String get carSignInPrompt => 'మీ ఫోన్‌లో Moonfinకి సైన్ ఇన్ చేయండి';

  @override
  String get carServerUnreachable => 'మీ సర్వర్‌ను చేరుకోలేకపోతోంది';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count డౌన్‌లోడ్‌లు';
  }

  @override
  String get perfectMatch => 'పర్ఫెక్ట్ మ్యాచ్';

  @override
  String get aiTranslated => 'ఎఐ అనువదించబడింది';

  @override
  String get machineTranslated => 'Machine Translated';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'మోనో';

  @override
  String get stereo => 'స్టీరియో';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'రిమోట్ సబ్‌టైటిల్ $action కోసం ఈ వినియోగదారుకు Jellyfin సబ్‌టైటిల్ నిర్వహణ అనుమతి అవసరం.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'రిమోట్ సబ్‌టైటిల్ $action కోసం ఈ అంశం సర్వర్‌లో కనుగొనబడలేదు.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'రిమోట్ సబ్‌టైటిల్ $action విఫలమైంది: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'రిమోట్ సబ్‌టైటిల్ $action విఫలమైంది (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'రిమోట్ సబ్‌టైటిల్‌లను $action చేయడం విఫలమైంది.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" కోసం డౌన్‌లోడ్ చేసిన అన్ని ఎపిసోడ్‌లు';
  }

  @override
  String get deleteSeasonFiles =>
      'ఈ సీజన్‌లో డౌన్‌లోడ్ చేయబడిన అన్ని ఎపిసోడ్‌లు';

  @override
  String get stillWatching => 'ఇంకా చూస్తున్నారా?';

  @override
  String get unableToLoadTrailerStream =>
      'ట్రైలర్ స్ట్రీమ్‌ను లోడ్ చేయడం సాధ్యపడలేదు.';

  @override
  String get trailerTimedOut => 'లోడ్ అవుతున్నప్పుడు ట్రైలర్ సమయం ముగిసింది.';

  @override
  String get playbackFailedForTrailer => 'ఈ ట్రైలర్ కోసం ప్లేబ్యాక్ విఫలమైంది.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ఆఫ్‌లైన్ ప్లేబ్యాక్ సమయంలో కాస్టింగ్ అందుబాటులో ఉండదు.';

  @override
  String castActionFailed(String label, String error) {
    return '$label చర్య విఫలమైంది: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'కాస్ట్ వాల్యూమ్‌ను సెట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label నియంత్రణలు';
  }

  @override
  String get deviceVolume => 'పరికర వాల్యూమ్';

  @override
  String get unavailable => 'అందుబాటులో లేదు';

  @override
  String get pause => 'పాజ్ చేయండి';

  @override
  String get syncPosition => 'సమకాలీకరణ స్థానం';

  @override
  String stopCast(String label) {
    return '$labelని ఆపండి';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'క్యూ ఖాళీగా ఉంది';

  @override
  String trackNumber(int number) {
    return 'ట్రాక్ $number';
  }

  @override
  String get remotePlayback => 'రిమోట్ ప్లేబ్యాక్';

  @override
  String get castingToGoogleCast => 'Google Castకి ప్రసారం చేస్తోంది';

  @override
  String get castingViaAirPlay => 'AirPlay ద్వారా ప్రసారం చేయడం';

  @override
  String get castingViaDlna => 'DLNA ద్వారా ప్రసారం';

  @override
  String secondsCount(int seconds) {
    return '$seconds సెకన్లు';
  }

  @override
  String get longPressToUnlock => 'అన్‌లాక్ చేయడానికి ఎక్కువసేపు నొక్కండి';

  @override
  String get off => 'ఆఫ్';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ఆటో';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ఆడియో ఆలస్యం';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'ఉపశీర్షిక ఆలస్యం';

  @override
  String get reset => 'రీసెట్ చేయండి';

  @override
  String get unknown => 'తెలియదు';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'ప్లేబ్యాక్ సమాచారం';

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
  String get keyNameDelete => 'తొలగించండి';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'హోమ్';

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
  String get playback => 'ప్లేబ్యాక్';

  @override
  String get playMethod => 'ప్లే మెథడ్';

  @override
  String get directPlay => 'డైరెక్ట్ ప్లే';

  @override
  String get directStream => 'డైరెక్ట్ స్ట్రీమ్';

  @override
  String get transcoding => 'ట్రాన్స్‌కోడింగ్';

  @override
  String get transcodeReasons => 'ట్రాన్స్‌కోడ్ కారణాలు';

  @override
  String get player => 'ప్లేయర్';

  @override
  String get container => 'కంటైనర్';

  @override
  String get bitrate => 'బిట్రేట్';

  @override
  String get video => 'వీడియో';

  @override
  String get resolution => 'రిజల్యూషన్';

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
  String get track => 'ట్రాక్';

  @override
  String get channels => 'ఛానెల్‌లు';

  @override
  String get format => 'ఫార్మాట్';

  @override
  String get external => 'బాహ్య';

  @override
  String get embedded => 'పొందుపరిచారు';

  @override
  String castSessionError(String protocol) {
    return '$protocol సెషన్ లోపం';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'పుస్తక వివరాలను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'యాప్‌లో EPUB రెండరింగ్ ఇంకా ఈ ప్లాట్‌ఫారమ్‌లో అందుబాటులో లేదు.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'ఈ ఫార్మాట్ (.$extension)ను యాప్‌లో ఇంకా రెండర్ చేయలేరు.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'ఎంబెడెడ్ డాక్యుమెంట్ రెండరింగ్ ఈ ప్లాట్‌ఫారమ్‌లో అందుబాటులో లేదు.';

  @override
  String get couldNotOpenExternalViewer =>
      'బాహ్య వీక్షకుడిని తెరవడం సాధ్యపడలేదు.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'యాప్ రీడర్‌ను తెరవడం విఫలమైంది: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label వద్ద బుక్‌మార్క్ ఇప్పటికే సేవ్ చేయబడింది.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'బుక్‌మార్క్ జోడించబడింది: $label';
  }

  @override
  String get noBookmarksYet =>
      'ఇంకా బుక్‌మార్క్‌లు లేవు.\nమీ స్థానాన్ని సేవ్ చేయడానికి చదివేటప్పుడు బుక్‌మార్క్ చిహ్నాన్ని నొక్కండి.';

  @override
  String get noTableOfContentsAvailable => 'విషయాల పట్టిక అందుబాటులో లేదు';

  @override
  String pageLabel(int number) {
    return 'పేజీ $number';
  }

  @override
  String get position => 'స్థానం';

  @override
  String get bookReader => 'బుక్ రీడర్';

  @override
  String formatExtension(String extension) {
    return 'ఫార్మాట్: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% చదివారు';
  }

  @override
  String get updating => 'నవీకరిస్తోంది...';

  @override
  String get markUnread => 'చదవనిదిగా గుర్తించండి';

  @override
  String get markAsRead => 'చదివినట్లు గుర్తు పెట్టండి';

  @override
  String get reloadReader => 'రీడర్‌ని రీలోడ్ చేయండి';

  @override
  String get noPagesFound => 'పేజీలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get failedToDecodePageImage =>
      'పేజీ చిత్రాన్ని డీకోడ్ చేయడంలో విఫలమైంది.';

  @override
  String resetZoom(String zoom) {
    return 'జూమ్‌ను రీసెట్ చేయండి (${zoom}x)';
  }

  @override
  String get singlePage => 'ఒకే పేజీ';

  @override
  String get twoPageSpread => 'రెండు పేజీల వ్యాప్తి';

  @override
  String get addBookmark => 'బుక్‌మార్క్‌ని జోడించండి';

  @override
  String get bookmarksEllipsis => 'బుక్‌మార్క్‌లు...';

  @override
  String get markedAsRead => 'చదివినట్లు గుర్తు పెట్టబడింది';

  @override
  String get markedAsUnread => 'చదవనిదిగా గుర్తు పెట్టబడింది';

  @override
  String failedToUpdateReadState(String error) {
    return 'చదివిన స్థితిని అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get themeSystem => 'థీమ్: సిస్టమ్';

  @override
  String get themeLight => 'థీమ్: కాంతి';

  @override
  String get themeDark => 'థీమ్: చీకటి';

  @override
  String get themeSepia => 'థీమ్: సెపియా';

  @override
  String get invertColorsFixedLayout => 'విలోమ రంగులు (స్థిరమైన లేఅవుట్)';

  @override
  String get invertColorsPdf => 'విలోమ రంగులు (PDF)';

  @override
  String get preparingInAppReader => 'యాప్‌లో రీడర్‌ని సిద్ధం చేస్తోంది...';

  @override
  String get pdfDataNotAvailable => 'PDF డేటా అందుబాటులో లేదు.';

  @override
  String get readerFallbackModeActive =>
      'రీడర్ ఫాల్‌బ్యాక్ మోడ్ సక్రియంగా ఉంది';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return '$extension ఫైల్‌ల కోసం ఎంబెడెడ్ డాక్యుమెంట్ ఇంజిన్‌ను ఈ ప్లాట్‌ఫారమ్ హోస్ట్ చేయలేదు.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'మద్దతు ఉన్న ప్లాట్‌ఫారమ్ లక్ష్యానికి (Android, iOS, macOS) మారిన తర్వాత రీలోడ్ రీడర్‌ని ఉపయోగించండి.';

  @override
  String get openExternally => 'బాహ్యంగా తెరవండి';

  @override
  String get noEpubChaptersFound => 'EPUB అధ్యాయాలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get readerNotReady => 'రీడర్ సిద్ధంగా లేరు.';

  @override
  String get seriesRecordings => 'సిరీస్ రికార్డింగ్‌లు';

  @override
  String get now => 'ఇప్పుడు';

  @override
  String get sports => 'క్రీడలు';

  @override
  String get news => 'వార్తలు';

  @override
  String get kids => 'పిల్లలు';

  @override
  String get premiere => 'ప్రీమియర్';

  @override
  String get guideRepeatBadge => 'పునరావృతం చేయండి';

  @override
  String get guideTimeline => 'గైడ్ టైమ్‌లైన్';

  @override
  String failedToLoadGuide(String error) {
    return 'గైడ్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get noChannelsFound => 'ఛానెల్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'ప్రత్యక్ష ప్రసారం';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'తదుపరి: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesని మిగిలి ఉంది';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursగం మిగిలి ఉంది';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursగం $minutesని మిగిలి ఉంది';
  }

  @override
  String get movie => 'సినిమా';

  @override
  String get removedFromFavoriteChannels =>
      'ఇష్టమైన ఛానెల్‌ల నుండి తీసివేయబడింది';

  @override
  String get addedToFavoriteChannels => 'ఇష్టమైన ఛానెల్‌లకు జోడించబడింది';

  @override
  String get failedToUpdateFavoriteChannel =>
      'ఇష్టమైన ఛానెల్‌ని నవీకరించడంలో విఫలమైంది';

  @override
  String get unfavoriteChannel => 'నచ్చని ఛానెల్';

  @override
  String get favoriteChannel => 'ఇష్టమైన ఛానెల్';

  @override
  String get record => 'రికార్డ్ చేయండి';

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
  String get seriesRecordingAllEpisodes => 'అన్ని ఎపిసోడ్‌లు';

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
  String get cancelRecordingAction => 'రికార్డింగ్‌ను రద్దు చేయండి';

  @override
  String get programSetToRecord =>
      'ప్రోగ్రామ్ రికార్డ్ చేయడానికి సెట్ చేయబడింది';

  @override
  String get recordingCancelled => 'రికార్డింగ్ రద్దు చేయబడింది';

  @override
  String get unableToCreateRecording => 'రికార్డింగ్‌ను సృష్టించడం సాధ్యపడలేదు';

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
  String get watch => 'చూడండి';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'మూసివేయండి';

  @override
  String failedToPlayChannel(String name) {
    return '$nameను ప్లే చేయడం విఫలమైంది';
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
  String get failedToLoadRecordings => 'రికార్డింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get scheduledInNext24Hours => 'తదుపరి 24 గంటల్లో షెడ్యూల్ చేయబడింది';

  @override
  String get recentRecordings => 'ఇటీవలి రికార్డింగ్‌లు';

  @override
  String get tvSeries => 'TV సిరీస్';

  @override
  String get failedToLoadSchedule => 'షెడ్యూల్‌ను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get noScheduledRecordings => 'షెడ్యూల్ చేయబడిన రికార్డింగ్‌లు లేవు';

  @override
  String get cancelRecording => 'రికార్డింగ్‌ని రద్దు చేయాలా?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" షెడ్యూల్ చేసిన రికార్డింగ్‌ను రద్దు చేయాలా?';
  }

  @override
  String get no => 'కాదు';

  @override
  String get yesCancel => 'అవును, రద్దు చేయి';

  @override
  String get failedToCancelRecording =>
      'రికార్డింగ్‌ని రద్దు చేయడంలో విఫలమైంది';

  @override
  String get failedToLoadSeriesRecordings =>
      'సిరీస్ రికార్డింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get noSeriesRecordings => 'సిరీస్ రికార్డింగ్‌లు లేవు';

  @override
  String get cancelSeriesRecording => 'సిరీస్ రికార్డింగ్‌ని రద్దు చేయండి';

  @override
  String get cancelSeriesRecordingQuestion =>
      'సిరీస్ రికార్డింగ్‌ని రద్దు చేయాలా?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" రికార్డింగ్‌ను ఆపాలా?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'సిరీస్ రికార్డింగ్‌ను రద్దు చేయడంలో విఫలమైంది';

  @override
  String get searchThisLibrary => 'ఈ లైబ్రరీని వెతకండి...';

  @override
  String get searchEllipsis => 'శోధన...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" కోసం ఫలితాలు లేవు';
  }

  @override
  String searchFailedError(String error) {
    return 'శోధన విఫలమైంది: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr ఖాతా రకం';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'స్థానిక';

  @override
  String get savedMedia => 'సేవ్ చేయబడిన మీడియా';

  @override
  String get tvShows => 'టీవీ కార్యక్రమాలు';

  @override
  String get music => 'సంగీతం';

  @override
  String get musicAlbums => 'సంగీత ఆల్బమ్‌లు';

  @override
  String get noMediaInFilter => 'ఈ ఫిల్టర్‌లో మీడియా లేదు';

  @override
  String get noDownloadedMediaYet => 'ఇంకా డౌన్‌లోడ్ చేయబడిన మీడియా లేదు';

  @override
  String get browseLibrary => 'లైబ్రరీని బ్రౌజ్ చేయండి';

  @override
  String get deleteDownload => 'డౌన్‌లోడ్‌ను తొలగించండి';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\"ని, దాని ఫైల్‌లను తీసివేయాలా?';
  }

  @override
  String tracksCount(int count) {
    return '$count ట్రాక్‌లు';
  }

  @override
  String get album => 'ఆల్బమ్';

  @override
  String get playAlbum => 'ఆల్బమ్ ప్లే చేయండి';

  @override
  String failedToLoadAlbum(String error) {
    return 'ఆల్బమ్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name కోసం డౌన్‌లోడ్ చేసిన ట్రాక్‌లు ఏవీ లేవు.';
  }

  @override
  String get season => 'సీజన్';

  @override
  String get errorLoadingEpisodes => 'ఎపిసోడ్‌లను లోడ్ చేయడంలో లోపం';

  @override
  String get noDownloadedEpisodes => 'డౌన్‌లోడ్ చేయబడిన ఎపిసోడ్‌లు లేవు';

  @override
  String get deleteEpisode => 'ఎపిసోడ్‌ను తొలగించండి';

  @override
  String removeName(String name) {
    return '\"$name\"ని తీసివేయాలా?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes ని';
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
    return 'ఎపిసోడ్ $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'సిరీస్ కనుగొనబడలేదు';

  @override
  String get errorLoadingSeries => 'సిరీస్‌ను లోడ్ చేయడంలో లోపం';

  @override
  String get downloadedEpisodes => 'డౌన్‌లోడ్ చేసిన ఎపిసోడ్‌లు';

  @override
  String seasonNumber(int number) {
    return 'సీజన్ $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'ప్రత్యేకతలు';

  @override
  String get deleteSeason => 'సీజన్‌ని తొలగించండి';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$seasonలో డౌన్‌లోడ్ చేసిన అన్ని ఎపిసోడ్‌లను తొలగించాలా?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఎపిసోడ్‌లు',
      one: '1 ఎపిసోడ్',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'నిల్వ నిర్వహణ';

  @override
  String get storageBreakdown => 'నిల్వ విచ్ఛిన్నం';

  @override
  String get downloadedItems => 'డౌన్‌లోడ్ చేసిన అంశాలు';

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
  String get savedMediaRead => 'చదవండి';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'పేరు';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'నిల్వ పరిమితి';

  @override
  String get noLimit => 'పరిమితి లేదు';

  @override
  String get deleteAllDownloads => 'అన్ని డౌన్‌లోడ్‌లను తొలగించండి';

  @override
  String get deleteAllDownloadsWarning =>
      'ఇది డౌన్‌లోడ్ చేయబడిన అన్ని మీడియా ఫైల్‌లను తీసివేస్తుంది మరియు రద్దు చేయబడదు.';

  @override
  String get deleteAll => 'అన్నింటినీ తొలగించండి';

  @override
  String get deleteSelected => 'ఎంచుకున్న వాటిని తొలగించండి';

  @override
  String deleteSelectedCount(int count) {
    return 'డౌన్‌లోడ్ చేసిన $count అంశాలను తొలగించాలా?';
  }

  @override
  String get musicAndAudiobooks => 'సంగీతం & ఆడియోబుక్స్';

  @override
  String get images => 'చిత్రాలు';

  @override
  String get database => 'డేటాబేస్';

  @override
  String ofStorageLimit(String limit) {
    return '$limit పరిమితిలో';
  }

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'ప్రమాణీకరణ';

  @override
  String get autoLoginServerManagement => 'ఆటో లాగిన్, సర్వర్ నిర్వహణ';

  @override
  String get pinCode => 'పిన్ కోడ్';

  @override
  String get setUpPinCodeProtection => 'పిన్ కోడ్ రక్షణను సెటప్ చేయండి';

  @override
  String get parentalControls => 'తల్లిదండ్రుల నియంత్రణలు';

  @override
  String get contentRatingRestrictions => 'కంటెంట్ రేటింగ్ పరిమితులు';

  @override
  String get bitRateResolutionBehavior => 'బిట్రేట్, రిజల్యూషన్, ప్రవర్తన';

  @override
  String get languageSizeAppearance => 'భాష, పరిమాణం, స్వరూపం';

  @override
  String get qualityStorage => 'నాణ్యత, నిల్వ';

  @override
  String get mediaRequestIntegration => 'మీడియా అభ్యర్థన ఏకీకరణ';

  @override
  String get switchServer => 'సర్వర్ మారండి';

  @override
  String get signOut => 'సైన్ అవుట్ చేయండి';

  @override
  String get versionLicenses => 'వెర్షన్, లైసెన్సులు';

  @override
  String get account => 'ఖాతా';

  @override
  String get signInAndSecurity => 'సైన్-ఇన్ మరియు భద్రత';

  @override
  String get administration => 'పరిపాలన';

  @override
  String get serverSettingsUsersLibraries =>
      'సర్వర్ సెట్టింగ్‌లు, వినియోగదారులు, లైబ్రరీలు';

  @override
  String get customization => 'అనుకూలీకరణ';

  @override
  String get themeAndLayout => 'థీమ్ మరియు లేఅవుట్';

  @override
  String get videoAndSubtitles => 'వీడియో మరియు ఉపశీర్షికలు';

  @override
  String get pluginAndRequests => 'ప్లగిన్ మరియు అభ్యర్థనలు';

  @override
  String get customizeAccountPlaybackInterface =>
      'ఖాతా, ప్లేబ్యాక్ మరియు ఇంటర్‌ఫేస్ ప్రవర్తనను అనుకూలీకరించండి';

  @override
  String optionsCount(int count) {
    return '$count ఎంపికలు';
  }

  @override
  String get themeAndAppearance => 'థీమ్ & స్వరూపం';

  @override
  String get focusBorderColor => 'ఫోకస్ అంచు రంగు';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'సూచికలను వీక్షించారు';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'ఎల్లప్పుడూ';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'చూడనివి దాచు';

  @override
  String get episodesOnly => 'ఎపిసోడ్‌లు మాత్రమే';

  @override
  String get never => 'ఎప్పుడూ';

  @override
  String get focusExpansionAnimation => 'ఫోకస్ విస్తరణ యానిమేషన్';

  @override
  String get desktopUiScale => 'డెస్క్‌టాప్ UI స్కేల్';

  @override
  String get scaleFocusedCards =>
      'స్కేల్ ఫోకస్డ్ లేదా హోవర్డ్ కార్డ్‌లు మరియు టైల్స్';

  @override
  String get seriesThumbnails => 'సిరీస్ సూక్ష్మచిత్రాలు';

  @override
  String get seriesThumbnailsDescription =>
      'ఎపిసోడ్‌లు మాత్రమే: ప్రతి అడ్డు వరుస చిత్ర రకానికి సరిపోయే సిరీస్ ఆర్ట్‌వర్క్‌ని ఉపయోగించండి';

  @override
  String get homeRowInfoOverlay => 'హోమ్ వరుస సమాచార అతివ్యాప్తి';

  @override
  String get showTitleMetadataOnHomeRows =>
      'హోమ్ అడ్డు వరుసలను బ్రౌజ్ చేస్తున్నప్పుడు శీర్షిక మరియు మెటాడేటాను చూపండి';

  @override
  String get clockDisplay => 'గడియార ప్రదర్శన';

  @override
  String get inMenus => 'మెనూలలో';

  @override
  String get inVideo => 'వీడియోలో';

  @override
  String get seasonalEffects => 'కాలానుగుణ ప్రభావాలు';

  @override
  String get seasonalEffectsDescription =>
      'విజువల్ ఎఫెక్ట్స్ మరియు కాలానుగుణ అలంకరణలు';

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
  String get loadingAnimationSizeThumbnail => 'సూక్ష్మచిత్రం';

  @override
  String get loadingAnimationSizeSmall => 'చిన్నది';

  @override
  String get loadingAnimationSizeMedium => 'మధ్యస్థం';

  @override
  String get loadingAnimationSizeLarge => 'పెద్దది';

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
  String get loadingAnimationPositionBouncing => 'బౌన్సింగ్';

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
  String get snow => 'మంచు';

  @override
  String get fireworks => 'బాణసంచా';

  @override
  String get confetti => 'కాన్ఫెట్టి';

  @override
  String get fallingLeaves => 'ఫాలింగ్ లీవ్స్';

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
  String get seasonalDensityNormal => 'సాధారణ';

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
  String get seasonalRowCountry => 'దేశం';

  @override
  String get seasonalRowCountryAuto => 'ఆటోమేటిక్';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'ఇతర';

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
  String get themeMusic => 'థీమ్ సంగీతం';

  @override
  String get playThemeMusicOnDetailPages =>
      'వివరాల పేజీలలో థీమ్ సంగీతాన్ని ప్లే చేయండి';

  @override
  String get themeMusicVolume => 'థీమ్ మ్యూజిక్ వాల్యూమ్';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'హోమ్ వరుసలలో థీమ్ సంగీతం';

  @override
  String get playWhenBrowsingHomeScreen =>
      'హోమ్ స్క్రీన్‌ని బ్రౌజ్ చేస్తున్నప్పుడు ప్లే చేయండి';

  @override
  String get loopThemeMusic => 'థీమ్ మ్యూజిక్‌ను లూప్ చేయండి';

  @override
  String get loopThemeMusicSubtitle =>
      'ట్రాక్‌ను ఒకసారి ప్లే చేయడానికి బదులుగా పునరావృతం చేయండి';

  @override
  String get detailsBackgroundBlur => 'వివరాలు బ్యాక్‌గ్రౌండ్ బ్లర్';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'బ్రౌజింగ్ బ్యాక్‌గ్రౌండ్ బ్లర్';

  @override
  String get maxStreamingBitrate => 'గరిష్ట స్ట్రీమింగ్ బిట్రేట్';

  @override
  String get maxResolution => 'గరిష్ట రిజల్యూషన్';

  @override
  String get playerZoomMode => 'ప్లేయర్ జూమ్ మోడ్';

  @override
  String get settingsScrollWheelAction => 'మౌస్ స్క్రోల్ వీల్';

  @override
  String get settingsScrollWheelActionDescription =>
      'ప్లేబ్యాక్ సమయంలో వీడియోపై మౌస్ వీల్‌ను స్క్రోల్ చేస్తే ఏమి జరగాలో ఎంచుకోండి.';

  @override
  String get scrollWheelActionOff => 'ఆఫ్';

  @override
  String get scrollWheelActionSeek => 'సీక్ (ముందుకు / వెనుకకు)';

  @override
  String get scrollWheelActionVolume => 'వాల్యూమ్';

  @override
  String get playerTooltipVolume => 'వాల్యూమ్';

  @override
  String get fit => 'ఫిట్';

  @override
  String get autoCrop => 'ఆటో క్రాప్';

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
  String get stretch => 'సాగదీయండి';

  @override
  String get refreshRateSwitching => 'రిఫ్రెష్ రేట్ స్విచింగ్';

  @override
  String get disabled => 'నిలిపివేయబడింది';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'టీవీలో స్కేల్';

  @override
  String get scaleOnDevice => 'పరికరంలో స్కేల్';

  @override
  String get trickPlay => 'ట్రిక్ ప్లే';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'కోరుతున్నప్పుడు ప్రివ్యూ థంబ్‌నెయిల్‌లను చూపండి';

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
  String get showDescriptionOnPause => 'పాజ్‌లో వివరణను చూపు';

  @override
  String get dimVideoShowOverview =>
      'వీడియోను మసకబారండి మరియు పాజ్ చేయబడినప్పుడు స్థూలదృష్టి వచనాన్ని చూపండి';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD లాక్ బటన్';

  @override
  String get osdLockButtonDescription =>
      'ఎక్కువసేపు నొక్కినంత వరకు టచ్ ఇన్‌పుట్‌ను నిరోధించే లాక్ బటన్‌ను చూపండి';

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
  String get detailMetadataStatus => 'సిరీస్ స్థితి';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'శైలులు';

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
  String get detailSectionGroupOther => 'ఇతర';

  @override
  String get detailSectionLogo => 'లోగో';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'ట్యాగ్‌లైన్';

  @override
  String get detailSectionPoster => 'పోస్టర్';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'తదుపరి';

  @override
  String get detailSectionLyrics => 'సాహిత్యం';

  @override
  String get detailSectionCast => 'కాస్ట్ చేయండి';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'స్టూడియోలు';

  @override
  String get detailSectionChapters => 'అధ్యాయాలు';

  @override
  String get detailSectionExtras => 'అదనపు అంశాలు';

  @override
  String get detailSectionCollections => 'సేకరణలు';

  @override
  String get detailSectionMoreLikeThis => 'ఇలాంటివి మరిన్ని';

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
  String get detailSectionSeerrRecommendations => 'సిఫార్సులు';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'నటించినవి';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'జీవిత చరిత్ర';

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
  String get upcomingEpisodeToday => 'ఈరోజు';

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
  String get moveUp => 'పైకి తరలించు';

  @override
  String get moveDown => 'క్రిందికి తరలించు';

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
  String get audioBehavior => 'ఆడియో ప్రవర్తన';

  @override
  String get downmixToStereo => 'స్టీరియోకి డౌన్‌మిక్స్ చేయండి';

  @override
  String get defaultAudioLanguage => 'డిఫాల్ట్ ఆడియో భాష';

  @override
  String get fallbackAudioLanguage => 'ప్రత్యామ్నాయ ఆడియో భాష';

  @override
  String get preferDefaultAudioTrack =>
      'డిఫాల్ట్ ఆడియో ట్రాక్‌కు ప్రాధాన్యం ఇవ్వండి';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription =>
      'ఆడియో వివరణ ట్రాక్‌లకు ప్రాధాన్యం ఇవ్వండి';

  @override
  String get preferAudioDescriptionDescription =>
      'సాధారణ ట్రాక్‌ల కంటే ఆడియో వివరణ ట్రాక్‌లకు ప్రాధాన్యం ఇవ్వండి.';

  @override
  String get autoServerDefault => 'ఆటో (సర్వర్ డిఫాల్ట్)';

  @override
  String get english => 'ఇంగ్లీష్';

  @override
  String get spanish => 'స్పానిష్';

  @override
  String get french => 'ఫ్రెంచ్';

  @override
  String get german => 'జర్మన్';

  @override
  String get italian => 'ఇటాలియన్';

  @override
  String get portuguese => 'పోర్చుగీస్';

  @override
  String get japanese => 'జపనీస్';

  @override
  String get korean => 'కొరియన్';

  @override
  String get chinese => 'చైనీస్';

  @override
  String get russian => 'రష్యన్';

  @override
  String get arabic => 'అరబిక్';

  @override
  String get hindi => 'హిందీ';

  @override
  String get dutch => 'డచ్';

  @override
  String get swedish => 'స్వీడిష్';

  @override
  String get norwegian => 'నార్వేజియన్';

  @override
  String get danish => 'డానిష్';

  @override
  String get finnish => 'ఫిన్నిష్';

  @override
  String get polish => 'పోలిష్';

  @override
  String get ac3Passthrough => 'AC3 పాస్‌త్రూ';

  @override
  String get dtsPassthrough => 'DTS పాస్‌త్రూ';

  @override
  String get trueHdSupport => 'TrueHD మద్దతు';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ఆడియో AVRకి మాత్రమే; రిసీవర్ మద్దతు మరియు DTS సోర్స్ ట్రాక్ అవసరం';

  @override
  String get settingsAudioFallbackCodec => 'ఆడియో ప్రత్యామ్నాయ కోడెక్';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'మూల స్ట్రీమ్‌ను నేరుగా ప్లే చేయలేని లేదా పాస్‌త్రూ చేయలేని సందర్భంలో మల్టీ-ఛానల్ ఆడియోను ట్రాన్స్‌కోడ్ చేయడానికి లక్ష్య ఫార్మాట్‌ను ఎంచుకోండి.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'ఆటో డిటెక్ట్\n(సిఫార్సు చేయబడింది)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(డిఫాల్ట్)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(స్టీరియో మాత్రమే)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(సమర్థవంతమైన)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(నష్టం లేని)';

  @override
  String get settingsMaxAudioChannels => 'గరిష్ఠ ఆడియో ఛానెల్‌లు';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'మీ ఆడియో సెటప్ గరిష్ఠ ఛానెల్‌లను కాన్ఫిగర్ చేయండి. ఈ పరిమితిని మించిన మల్టీఛానల్ స్ట్రీమ్‌లు డౌన్‌మిక్స్ లేదా ట్రాన్స్‌కోడ్ అవుతాయి.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ఆటో డిటెక్ట్\n(హార్డ్‌వేర్ డిఫాల్ట్)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 మోనో';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 స్టీరియో';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 సరౌండ్';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 క్వాడ్రాఫోనిక్';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 సరౌండ్';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 సరౌండ్';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 సరౌండ్';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 సరౌండ్';

  @override
  String get settingsAudioPassthroughAdvanced => 'పాస్‌త్రూ (అధునాతన)';

  @override
  String get settingsAudioCodecPassthrough => 'కోడెక్ పాస్‌త్రూ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'మీ AVR లేదా HDMI సింక్ మద్దతిచ్చే ఫార్మాట్‌లను మాత్రమే ప్రారంభించండి.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 పాస్‌త్రూ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core పాస్‌త్రూ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA పాస్‌త్రూ';

  @override
  String get settingsAudioPassthroughMode => 'పాస్‌త్రూ';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD పాస్‌త్రూ';

  @override
  String get settingsDetectedAudioCapabilities =>
      'గుర్తించిన ఆడియో సామర్థ్యాలు';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'రన్‌టైమ్ సామర్థ్య స్నాప్‌షాట్ ఇంకా అందుబాటులో లేదు.';

  @override
  String get settingsAudioRouteLabel => 'మార్గం';

  @override
  String get settingsAudioDecodeLabel => 'డీకోడ్';

  @override
  String get settingsAudioPassthroughLabel => 'పాస్‌త్రూ';

  @override
  String get settingsAudioHdRoute => 'HD ఆడియో మార్గం';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'స్పీకర్';

  @override
  String get settingsAudioRouteHeadphones => 'హెడ్‌ఫోన్‌లు';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'రాత్రి మోడ్';

  @override
  String get compressDynamicRange => 'డైనమిక్ పరిధిని కుదించండి';

  @override
  String get advancedMpv => 'అధునాతన mpv';

  @override
  String get enableCustomMpvConf => 'అనుకూల mpv.confను ప్రారంభించండి';

  @override
  String get applyMpvConfBeforePlayback =>
      'ప్లేబ్యాక్ ప్రారంభం కావడానికి ముందు వినియోగదారు పేర్కొన్న mpv.confని వర్తింపజేయండి';

  @override
  String get unsafeAdvancedMpvOptions => 'అసురక్షిత అధునాతన mpv ఎంపికలు';

  @override
  String get unsafeMpvOptionsDescription =>
      'విస్తృతమైన mpv ఎంపికలను అనుమతించండి. ప్లేబ్యాక్ ప్రవర్తనను విచ్ఛిన్నం చేయవచ్చు.';

  @override
  String get hardwareDecoding => 'హార్డ్‌వేర్ డీకోడింగ్';

  @override
  String get hardwareDecodingSubtitle =>
      'పనితీరును మెరుగుపరచవచ్చు కానీ కొన్ని పరికరాలలో ప్లేబ్యాక్ సమస్యలను కలిగిస్తుంది.';

  @override
  String get nextUpAndQueuing => 'తదుపరి & క్యూయింగ్';

  @override
  String get nextUpDisplay => 'తదుపరి ప్రదర్శన';

  @override
  String get extended => 'పొడిగించబడింది';

  @override
  String get minimal => 'కనిష్టమైనది';

  @override
  String get nextUpTimeout => 'తదుపరి సమయం ముగిసింది';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'మీడియా క్యూలో ఉంది';

  @override
  String get autoQueueNextEpisodes => 'తదుపరి ఎపిసోడ్‌లను ఆటో-క్యూలో ఉంచండి';

  @override
  String get stillWatchingPrompt => 'ఇంకా ప్రాంప్ట్‌ని చూస్తున్నారు';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes ఎపిసోడ్‌లు / $hoursగం తర్వాత';
  }

  @override
  String get resumeAndSkip => 'రెజ్యూమ్ & స్కిప్';

  @override
  String get resumeRewind => 'రివైండ్‌ని పునఃప్రారంభించండి';

  @override
  String get unpauseRewind => 'రివైండ్‌ని నిలిపివేయండి';

  @override
  String get fiveSeconds => '5 సెకన్లు';

  @override
  String get tenSeconds => '10 సెకన్లు';

  @override
  String get fifteenSeconds => '15 సెకన్లు';

  @override
  String get thirtySeconds => '30 సెకన్లు';

  @override
  String get skipBackLength => 'స్కిప్ బ్యాక్ లెంగ్త్';

  @override
  String get skipForwardLength => 'ఫార్వర్డ్ లెంగ్త్ దాటవేయి';

  @override
  String get customMpvConfPath => 'అనుకూల mpv.conf మార్గం';

  @override
  String get notSetMpvConf =>
      'సెట్ కాలేదు. Moonfin యాప్/డేటా ఫోల్డర్‌లలో డిఫాల్ట్ mpv.confని ప్రయత్నిస్తుంది.';

  @override
  String get selectMpvConf => 'mpv.confని ఎంచుకోండి';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'శైలి సెట్టింగ్‌లు (పరిమాణం, రంగు, ఆఫ్‌సెట్) టెక్స్ట్-ఆధారిత ఉపశీర్షికలకు (SRT, VTT, TTML) వర్తిస్తాయి. \"ASS/SSA డైరెక్ట్ ప్లే\" ఆఫ్ చేయబడితే మినహా ASS/SSA ఉపశీర్షికలు వాటి స్వంత ఎంబెడెడ్ స్టైలింగ్‌ని ఉపయోగిస్తాయి. బిట్‌మ్యాప్ ఉపశీర్షికలను (PGS, DVB, VobSub) రీస్టైల్ చేయడం సాధ్యం కాదు.';

  @override
  String get defaultSubtitleLanguage => 'డిఫాల్ట్ ఉపశీర్షిక భాష';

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
  String get defaultToNoSubtitles => 'ఉపశీర్షికలు లేవు డిఫాల్ట్';

  @override
  String get turnOffSubtitlesByDefault => 'ఉపశీర్షికలను డిఫాల్ట్‌గా ఆఫ్ చేయండి';

  @override
  String get subtitleSize => 'ఉపశీర్షిక పరిమాణం';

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
  String get textFillColor => 'టెక్స్ట్ ఫిల్ కలర్';

  @override
  String get backgroundColor => 'నేపథ్య రంగు';

  @override
  String get textStrokeColor => 'టెక్స్ట్ స్ట్రోక్ రంగు';

  @override
  String get subtitleCustomization => 'ఉపశీర్షిక అనుకూలీకరణ';

  @override
  String get subtitleCustomizationDescription =>
      'ఉపశీర్షిక రూపాన్ని అనుకూలీకరించండి';

  @override
  String get subtitleMode => 'సబ్‌టైటిల్ మోడ్';

  @override
  String get subtitleModeFlagged => 'ఫ్లాగ్ చేయబడింది';

  @override
  String get subtitleModeAlways => 'ఎల్లప్పుడూ';

  @override
  String get subtitleModeForeign => 'విదేశీ';

  @override
  String get subtitleModeForced => 'బలవంతం';

  @override
  String get subtitleModeFlaggedDescription =>
      'మీడియా ఫైల్ మెటాడేటాలో అంతర్గతంగా \"default\" లేదా \"forced\"గా ఫ్లాగ్ చేయబడిన ట్రాక్‌లను ప్లే చేస్తుంది.';

  @override
  String get subtitleModeAlwaysDescription =>
      'వీడియో ప్రారంభమయ్యే ప్రతిసారీ సబ్‌టైటిల్‌లను స్వయంచాలకంగా లోడ్ చేసి ప్రదర్శిస్తుంది.';

  @override
  String get subtitleModeForeignDescription =>
      'డిఫాల్ట్ ఆడియో ట్రాక్ విదేశీ భాషలో ఉంటే సబ్‌టైటిల్‌లను స్వయంచాలకంగా ఆన్ చేస్తుంది.';

  @override
  String get subtitleModeForcedDescription =>
      'forced మెటాడేటా ఫ్లాగ్‌తో స్పష్టంగా ట్యాగ్ చేయబడిన సబ్‌టైటిల్‌లను మాత్రమే లోడ్ చేస్తుంది.';

  @override
  String get subtitleModeNoneDescription =>
      'స్వయంచాలక సబ్‌టైటిల్ లోడింగ్‌ను పూర్తిగా నిలిపివేస్తుంది.';

  @override
  String get fallbackSubtitleLanguage => 'ప్రత్యామ్నాయ సబ్‌టైటిల్ భాష';

  @override
  String get subtitleStream => 'సబ్‌టైటిల్ స్ట్రీమ్';

  @override
  String get subtitlePreviewText =>
      'త్వరిత గోధుమ నక్క సోమరి కుక్కపైకి దూకుతుంది';

  @override
  String get verticalOffset => 'నిలువు ఆఫ్‌సెట్';

  @override
  String get pgsDirectPlay => 'PGS డైరెక్ట్ ప్లే';

  @override
  String get directPlayPgsSubtitles => 'డైరెక్ట్ ప్లే PGS ఉపశీర్షికలు';

  @override
  String get assSsaDirectPlay => 'ASS/SSA డైరెక్ట్ ప్లే';

  @override
  String get directPlayAssSsaSubtitles =>
      'ASS/SSA ఉపశీర్షికలను నేరుగా ప్లే చేయండి';

  @override
  String get white => 'తెలుపు';

  @override
  String get black => 'నలుపు';

  @override
  String get yellow => 'పసుపు';

  @override
  String get green => 'ఆకుపచ్చ';

  @override
  String get cyan => 'నీలవర్ణం';

  @override
  String get red => 'ఎరుపు';

  @override
  String get transparent => 'పారదర్శకం';

  @override
  String get semiTransparentBlack => 'సెమీ పారదర్శక నలుపు';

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
  String get global => 'గ్లోబల్';

  @override
  String get desktop => 'డెస్క్‌టాప్';

  @override
  String get mobile => 'మొబైల్';

  @override
  String get tv => 'టీవీ';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile ప్రొఫైల్ సెట్టింగ్‌లు లోడ్ చేయబడ్డాయి.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile ప్రొఫైల్ సెట్టింగ్‌లను లోడ్ చేయడం విఫలమైంది.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'స్థానిక సెట్టింగ్‌లు $profile ప్రొఫైల్‌కు సింక్ చేయబడ్డాయి.';
  }

  @override
  String get syncing => 'సమకాలీకరిస్తోంది...';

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
  String get profileSyncHidden => 'ప్రొఫైల్ సమకాలీకరణ దాచబడింది';

  @override
  String get enablePluginSyncDescription =>
      'ప్రొఫైల్ నియంత్రణలను ఇక్కడ చూపడానికి ప్లగిన్ సెట్టింగ్‌లలో సర్వర్ ప్లగిన్ సమకాలీకరణను ప్రారంభించండి.';

  @override
  String get quality => 'నాణ్యత';

  @override
  String get defaultDownloadQuality => 'డిఫాల్ట్ డౌన్‌లోడ్ నాణ్యత';

  @override
  String get network => 'నెట్‌వర్క్';

  @override
  String get wifiOnlyDownloads => 'WiFi-మాత్రమే డౌన్‌లోడ్‌లు';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'సర్వర్‌లో డౌన్‌లోడ్‌లను చూపించండి';

  @override
  String get reportDownloadsActivitySubtitle =>
      'మీ ట్రాన్స్‌కోడ్ చేసిన డౌన్‌లోడ్‌లను డాష్‌బోర్డ్‌లో సర్వర్ అడ్మిన్ చూసేందుకు అనుమతించండి';

  @override
  String get onlyDownloadOnWifi =>
      'వైఫైకి కనెక్ట్ చేసినప్పుడు మాత్రమే డౌన్‌లోడ్ చేయండి';

  @override
  String get storage => 'నిల్వ';

  @override
  String get storageUsed => 'వాడిన నిల్వ';

  @override
  String get manage => 'నిర్వహించండి';

  @override
  String get calculating => 'లెక్కిస్తోంది...';

  @override
  String get downloadLocation => 'స్థానాన్ని డౌన్‌లోడ్ చేయండి';

  @override
  String get defaultLabel => 'డిఫాల్ట్';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'డౌన్‌లోడ్‌ల ఫోల్డర్‌లో సేవ్ చేయండి';

  @override
  String get downloadsVisibleToOtherApps =>
      'డౌన్‌లోడ్‌లు/Moonfin — ఇతర యాప్‌లకు కనిపిస్తుంది';

  @override
  String get dangerZone => 'డేంజర్ జోన్';

  @override
  String get clearAllDownloads => 'అన్ని డౌన్‌లోడ్‌లను క్లియర్ చేయండి';

  @override
  String get original => 'అసలైనది';

  @override
  String get changeDownloadLocation => 'డౌన్‌లోడ్ స్థానాన్ని మార్చండి';

  @override
  String get changeDownloadLocationDescription =>
      'కొత్త డౌన్‌లోడ్‌లు ఎంచుకున్న ఫోల్డర్‌లో సేవ్ చేయబడతాయి. ఇప్పటికే ఉన్న డౌన్‌లోడ్‌లు వాటి ప్రస్తుత స్థానంలోనే ఉంటాయి మరియు నిల్వ సెట్టింగ్‌ల నుండి నిర్వహించబడతాయి.';

  @override
  String get confirm => 'నిర్ధారించండి';

  @override
  String get cannotWriteToFolder =>
      'ఎంచుకున్న ఫోల్డర్‌కి వ్రాయలేరు. దయచేసి వేరే స్థానాన్ని ఎంచుకోండి లేదా నిల్వ అనుమతులను మంజూరు చేయండి.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'డౌన్‌లోడ్‌ల ఫోల్డర్‌లో సేవ్ చేయాలా?';

  @override
  String get saveToDownloadsFolderDescription =>
      'డౌన్‌లోడ్ చేయబడిన మీడియా మీ పరికరంలో డౌన్‌లోడ్‌లు/Moonfinకి సేవ్ చేయబడుతుంది. ఈ ఫైల్‌లు మీ గ్యాలరీ లేదా మ్యూజిక్ ప్లేయర్ వంటి ఇతర యాప్‌లకు కనిపిస్తాయి.\n\nఇప్పటికే ఉన్న డౌన్‌లోడ్‌లు వాటి ప్రస్తుత స్థానంలోనే ఉంటాయి.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'ప్రారంభించు';

  @override
  String get clearAllDownloadsWarning =>
      'ఇది డౌన్‌లోడ్ చేయబడిన అన్ని మీడియాలను తొలగిస్తుంది మరియు రద్దు చేయబడదు.';

  @override
  String get clearAll => 'అన్నీ క్లియర్ చేయండి';

  @override
  String get navigationStyle => 'నావిగేషన్ శైలి';

  @override
  String get topBar => 'టాప్ బార్';

  @override
  String get leftSidebar => 'ఎడమ సైడ్‌బార్';

  @override
  String get showShuffleButton => 'షఫుల్ బటన్‌ని చూపించు';

  @override
  String get showGenresButton => 'జనర్స్ బటన్‌ని చూపించు';

  @override
  String get showFavoritesButton => 'ఇష్టమైనవి బటన్‌ను చూపించు';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'టూల్‌బార్‌లో లైబ్రరీలను చూపండి';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded =>
      'నావ్‌బార్ లేబుల్‌లను ఎల్లప్పుడూ విస్తరించండి';

  @override
  String get showSeerrButton => 'Seerr బటన్‌ను చూపించండి';

  @override
  String get navbarOpacity => 'నవబార్ అస్పష్టత';

  @override
  String get navbarColor => 'నవబార్ రంగు';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'బూడిద రంగు';

  @override
  String get darkBlue => 'ముదురు నీలం';

  @override
  String get purple => 'ఊదా రంగు';

  @override
  String get teal => 'టీల్';

  @override
  String get navy => 'నౌకాదళం';

  @override
  String get charcoal => 'బొగ్గు';

  @override
  String get brown => 'గోధుమ రంగు';

  @override
  String get darkRed => 'ముదురు ఎరుపు';

  @override
  String get darkGreen => 'ముదురు ఆకుపచ్చ';

  @override
  String get slate => 'స్లేట్';

  @override
  String get indigo => 'నీలిమందు';

  @override
  String get libraryDisplay => 'లైబ్రరీ ప్రదర్శన';

  @override
  String get posterLabel => 'పోస్టర్';

  @override
  String get thumbnailLabel => 'సూక్ష్మచిత్రం';

  @override
  String get bannerLabel => 'బ్యానర్';

  @override
  String get overridePerLibrarySettings =>
      'ప్రతి-లైబ్రరీ సెట్టింగ్‌లను భర్తీ చేయండి';

  @override
  String get applyImageTypeToAllLibraries =>
      'అన్ని లైబ్రరీలకు చిత్ర రకాన్ని వర్తింపజేయండి';

  @override
  String get multiServerLibraries => 'బహుళ-సర్వర్ లైబ్రరీలు';

  @override
  String get showLibrariesFromAllServers =>
      'కనెక్ట్ చేయబడిన అన్ని సర్వర్‌ల నుండి లైబ్రరీలను చూపండి';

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
  String get libraryStyleClassic => 'క్లాసిక్';

  @override
  String get libraryStyleModern => 'మోడర్న్';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'క్లాసిక్';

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
  String get musicLibraryStyleClassic => 'క్లాసిక్';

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
  String get groupItemsIntoCollections => 'అంశాలను సేకరణలుగా సమూహపరచండి';

  @override
  String get hideCollectionAssociatedItems =>
      'లైబ్రరీలను బ్రౌజ్ చేస్తున్నప్పుడు సేకరణతో అనుబంధించిన లైబ్రరీ అంశాలను దాచండి';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'లైబ్రరీ సమూహపరిచే గమనిక';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'ఈ సెట్టింగ్‌ను ఉపయోగించడానికి, మీ Jellyfin లేదా Emby సర్వర్‌లో మీ లైబ్రరీ Display సెట్టింగ్‌ల కింద \"Group movies into collections\" మరియు/లేదా \"Group shows into collections\" లైబ్రరీ సెట్టింగ్‌లు ప్రారంభించబడ్డాయని నిర్ధారించుకోండి.';

  @override
  String get libraryVisibility => 'లైబ్రరీ దృశ్యమానత';

  @override
  String get libraryVisibilityDescription =>
      'లైబ్రరీకి హోమ్ పేజీ విజిబిలిటీని టోగుల్ చేయండి. మార్పులు అమలులోకి రావడానికి Moonfinని పునఃప్రారంభించండి.';

  @override
  String get showInNavigation => 'నావిగేషన్‌లో చూపించు';

  @override
  String get showInLatestMedia => 'తాజా మీడియాలో చూపించు';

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
  String get sourceLibraries => 'మూల గ్రంథాలయాలు';

  @override
  String get sourceCollections => 'మూల సేకరణలు';

  @override
  String get excludedGenres => 'మినహాయించబడిన శైలులు';

  @override
  String get selectAll => 'అన్నీ ఎంచుకోండి';

  @override
  String itemsSelected(int count) {
    return '$count ఎంపిక చేయబడ్డాయి';
  }

  @override
  String get mediaBar => 'మీడియా బార్';

  @override
  String get mediaSources => 'మీడియా మూలాలు';

  @override
  String get behavior => 'ప్రవర్తన';

  @override
  String get seconds => 'సెకన్లు';

  @override
  String get mediaBarMode => 'మీడియా బార్ శైలి';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD మధ్య ఎంచుకోండి లేదా మీడియా బార్‌ను ఆఫ్ చేయండి';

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
  String get mediaBarModeOff => 'ఆఫ్';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'బ్యానర్';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'మీడియా బార్‌ని ప్రారంభించండి';

  @override
  String get showFeaturedContentSlideshow =>
      'హోమ్‌లో ఫీచర్ చేసిన కంటెంట్ స్లైడ్‌షోను చూపించు';

  @override
  String get contentType => 'కంటెంట్ రకం';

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
  String get mediaBarSortDateAddedNewest => 'జోడించిన తేదీ (కొత్తవి ముందుగా)';

  @override
  String get mediaBarSortDateAddedOldest => 'జోడించిన తేదీ (పాతవి ముందుగా)';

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
  String get moviesAndTvShows => 'సినిమాలు & టీవీ షోలు';

  @override
  String get moviesOnly => 'సినిమాలు మాత్రమే';

  @override
  String get tvShowsOnly => 'టీవీ షోలు మాత్రమే';

  @override
  String get itemCount => 'వస్తువుల సంఖ్య';

  @override
  String get noneSelected => 'ఏదీ ఎంచుకోబడలేదు';

  @override
  String get noneExcluded => 'ఏదీ మినహాయించబడలేదు';

  @override
  String get autoAdvance => 'ఆటో అడ్వాన్స్';

  @override
  String get autoAdvanceSlides => 'స్వయంచాలకంగా తదుపరి స్లయిడ్‌కు వెళ్లండి';

  @override
  String get autoAdvanceInterval => 'ఆటో అడ్వాన్స్ ఇంటర్వెల్';

  @override
  String get trailerPreview => 'ట్రైలర్ ప్రివ్యూ';

  @override
  String get autoPlayTrailers =>
      '3 సెకన్ల తర్వాత మీడియా బార్‌లో ట్రైలర్‌లను ఆటో-ప్లే చేయండి';

  @override
  String get trailerAudio => 'ట్రైలర్ ఆడియో';

  @override
  String get enableTrailerAudio =>
      'మీడియా బార్‌లో ట్రైలర్‌ల కోసం ఆడియోను ప్రారంభించండి';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'ఎపిసోడ్ ప్రివ్యూ';

  @override
  String get mediaPreview => 'మీడియా ప్రివ్యూ';

  @override
  String get episodePreviewDescription =>
      'ఫోకస్ చేయబడిన, హోవర్ చేయబడిన లేదా ఎక్కువసేపు నొక్కిన కార్డ్‌లపై 30-సెకన్ల ఇన్‌లైన్ ప్రివ్యూని ప్లే చేయండి';

  @override
  String get mediaPreviewDescription =>
      'ఫోకస్ చేయబడిన, హోవర్ చేయబడిన లేదా ఎక్కువసేపు నొక్కిన కార్డ్‌లపై 30-సెకన్ల ఇన్‌లైన్ ప్రివ్యూని ప్లే చేయండి';

  @override
  String get previewAudio => 'ప్రివ్యూ ఆడియో';

  @override
  String get enablePreviewAudio =>
      'ట్రైలర్ మరియు ఎపిసోడ్ ప్రివ్యూల కోసం ఆడియోను ప్రారంభించండి';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'తాజా మీడియా';

  @override
  String get recentlyReleased => 'ఇటీవలే విడుదలైంది';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'నా మీడియా';

  @override
  String get myMediaSmall => 'నా మీడియా (చిన్న)';

  @override
  String get continueWatching => 'చూడటం కొనసాగించండి';

  @override
  String get resumeAudio => 'ఆడియోను పునఃప్రారంభించండి';

  @override
  String get resumeBooks => 'పుస్తకాలను పునఃప్రారంభించండి';

  @override
  String get activeRecordings => 'యాక్టివ్ రికార్డింగ్‌లు';

  @override
  String get playlists => 'ప్లేజాబితాలు';

  @override
  String get liveTV => 'ప్రత్యక్ష TV';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'డిఫాల్ట్‌లకు రీసెట్ చేయండి';

  @override
  String get homeRowPosterSize => 'హోమ్ రో పోస్టర్ పరిమాణం';

  @override
  String get configureImageTypeForEachRow =>
      'ప్రారంభించబడిన ప్రతి హోమ్ అడ్డు వరుస కోసం చిత్ర రకాన్ని కాన్ఫిగర్ చేయండి';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'చూడటం కొనసాగించు మరియు తదుపరిది విలీనం చేయండి';

  @override
  String get combineBothRows => 'రెండు అడ్డు వరుసలను ఒకే హోమ్ విభాగంలో కలపండి';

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
  String get fullScreenRows => 'విస్తరించిన హోమ్ వరుసలు';

  @override
  String get fullScreenRowsDescription =>
      'హోమ్ వరుసలను స్క్రీన్‌కు 1 వరుసకు పరిమితం చేయండి';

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
  String get homeRowsExternalLists => 'బాహ్య జాబితాలు';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'ప్రతి-వరుస సెట్టింగ్‌లు';

  @override
  String get autoLogin => 'ఆటో లాగిన్';

  @override
  String get lastUser => 'చివరి వినియోగదారు';

  @override
  String get currentUser => 'ప్రస్తుత వినియోగదారు';

  @override
  String get alwaysAuthenticate => 'ఎల్లప్పుడూ ప్రమాణీకరించండి';

  @override
  String get requirePasswordWithToken =>
      'నిల్వ చేసిన టోకెన్‌తో కూడా పాస్‌వర్డ్ అవసరం';

  @override
  String get confirmExit => 'నిష్క్రమణను నిర్ధారించండి';

  @override
  String get showConfirmationBeforeExiting =>
      'నిష్క్రమించే ముందు నిర్ధారణను చూపించు';

  @override
  String get blockContentWithRatings =>
      'కింది రేటింగ్‌లతో కంటెంట్‌ను బ్లాక్ చేయండి:';

  @override
  String get noContentRatingsFound =>
      'ఈ సర్వర్‌లో ఇంకా కంటెంట్ రేటింగ్‌లు ఏవీ కనుగొనబడలేదు.';

  @override
  String get couldNotLoadServerRatings =>
      'సర్వర్ రేటింగ్‌లను లోడ్ చేయడం సాధ్యపడలేదు. సేవ్ చేయబడిన రేటింగ్‌లను మాత్రమే చూపుతోంది.';

  @override
  String get couldNotRefreshRatings =>
      'సర్వర్ నుండి రేటింగ్‌లను రిఫ్రెష్ చేయడం సాధ్యపడలేదు. సేవ్ చేయబడిన రేటింగ్‌లను చూపుతోంది.';

  @override
  String get enablePinCode => 'పిన్ కోడ్‌ని ప్రారంభించండి';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess => 'మీ ఖాతాను యాక్సెస్ చేయడానికి పిన్ అవసరం';

  @override
  String get changePin => 'పిన్ మార్చండి';

  @override
  String get setNewPinCode => 'కొత్త PIN కోడ్‌ని సెట్ చేయండి';

  @override
  String get removePin => 'PINని తీసివేయండి';

  @override
  String get removePinProtection => 'PIN కోడ్ రక్షణను తీసివేయండి';

  @override
  String get screensaver => 'స్క్రీన్సేవర్';

  @override
  String get inAppScreensaver => 'యాప్‌లో స్క్రీన్‌సేవర్';

  @override
  String get enableBuiltInScreensaver =>
      'అంతర్నిర్మిత స్క్రీన్‌సేవర్‌ని ప్రారంభించండి';

  @override
  String get mode => 'మోడ్';

  @override
  String get libraryArt => 'లైబ్రరీ ఆర్ట్';

  @override
  String get logo => 'లోగో';

  @override
  String get clock => 'గడియారం';

  @override
  String get timeout => 'గడువు ముగిసింది';

  @override
  String minutesShort(int minutes) {
    return '$minutes ని';
  }

  @override
  String get dimmingLevel => 'మసకబారిన స్థాయి';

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
  String get maxAgeRating => 'గరిష్ట వయస్సు రేటింగ్';

  @override
  String get any => 'ఏదైనా';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'వయస్సు రేటింగ్ అవసరం';

  @override
  String get onlyShowRatedContent => 'రేట్ చేయబడిన కంటెంట్‌ను మాత్రమే చూపండి';

  @override
  String get displayClockDuringScreensaver =>
      'స్క్రీన్‌సేవర్ సమయంలో గడియారాన్ని ప్రదర్శించండి';

  @override
  String get clockModeStatic => 'స్థిరం';

  @override
  String get clockModeBouncing => 'బౌన్సింగ్';

  @override
  String get screensaverGeneralSettings => 'సాధారణ సెట్టింగులు';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'బ్యాక్‌డ్రాప్';

  @override
  String get screensaverBackdropBlack => 'నలుపు';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'నియాన్ పల్స్';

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
  String get rottenTomatoesCritics => 'రాటెన్ టొమాటోస్ (విమర్శకులు)';

  @override
  String get rottenTomatoesAudience => 'రాటెన్ టొమాటోస్ (ప్రేక్షకులు)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'మెటాక్రిటిక్';

  @override
  String get metacriticUser => 'మెటాక్రిటిక్ (వినియోగదారు)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'లెటర్‌బాక్స్డ్';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'అనిలిస్ట్';

  @override
  String get communityRating => 'కమ్యూనిటీ రేటింగ్';

  @override
  String get ratings => 'రేటింగ్‌లు';

  @override
  String get additionalRatings => 'అదనపు రేటింగ్‌లు';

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
      'MDBList మరియు TMDB రేటింగ్‌లను చూపించు';

  @override
  String get ratingLabels => 'రేటింగ్ లేబుల్స్';

  @override
  String get showLabelsNextToIcons => 'రేటింగ్ చిహ్నాల పక్కన లేబుల్‌లను చూపండి';

  @override
  String get ratingBadges => 'రేటింగ్ బ్యాడ్జ్‌లు';

  @override
  String get showDecorativeBadges =>
      'రేటింగ్‌ల వెనుక అలంకార బ్యాడ్జ్‌లను చూపండి';

  @override
  String get episodeRatings => 'ఎపిసోడ్ రేటింగ్‌లు';

  @override
  String get showRatingsOnEpisodes =>
      'వ్యక్తిగత ఎపిసోడ్‌లపై రేటింగ్‌లను చూపండి';

  @override
  String get ratingSources => 'రేటింగ్ మూలాలు';

  @override
  String get ratingSourcesDescription =>
      'యాప్ అంతటా చూపబడిన రేటింగ్ మూలాలను ప్రారంభించండి మరియు క్రమాన్ని మార్చండి';

  @override
  String get pluginDetected => 'ప్లగిన్ కనుగొనబడింది';

  @override
  String get pluginNotDetected => 'ప్లగిన్ కనుగొనబడలేదు';

  @override
  String get pluginNotDetectedDescription =>
      'సర్వర్ ప్లగిన్ ప్రస్తుతం కనుగొనబడలేదు. స్థానిక సెట్టింగ్‌లు ఇప్పటికీ వాటి సేవ్ చేసిన విలువలను లేదా అంతర్నిర్మిత డిఫాల్ట్‌లను ఉపయోగిస్తాయి.';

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
  String get recentRequests => 'ఇటీవలి అభ్యర్థనలు';

  @override
  String get recentlyAdded => 'ఇటీవల జోడించబడింది';

  @override
  String get trending => 'ట్రెండింగ్';

  @override
  String get popularMovies => 'జనాదరణ పొందిన చలనచిత్రాలు';

  @override
  String get movieGenres => 'సినిమా శైలులు';

  @override
  String get upcomingMovies => 'రాబోయే సినిమాలు';

  @override
  String get studios => 'స్టూడియోలు';

  @override
  String get popularSeries => 'జనాదరణ పొందిన సిరీస్';

  @override
  String get seriesGenres => 'సిరీస్ శైలులు';

  @override
  String get upcomingSeries => 'రాబోయే సిరీస్';

  @override
  String get networks => 'నెట్‌వర్క్‌లు';

  @override
  String get tags => 'ట్యాగ్‌లు';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr డిస్కవరీ వరుసలు';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'అడ్డు వరుసలను డిఫాల్ట్‌లకు రీసెట్ చేయండి';

  @override
  String get enableSeerr => 'Seerrని ప్రారంభించండి';

  @override
  String get showSeerrInNavigation =>
      'నావిగేషన్‌లో Seerrను చూపించండి (సర్వర్ ప్లగిన్ అవసరం)';

  @override
  String get seerrUnavailable =>
      'సర్వర్ ప్లగిన్ Seerr మద్దతు నిలిపివేయబడినందున అందుబాటులో లేదు.';

  @override
  String get nsfwFilter => 'NSFW ఫిల్టర్';

  @override
  String get hideAdultContent => 'ఫలితాల్లో పెద్దల కంటెంట్‌ను దాచండి';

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
  String get seerrNotificationsSection => 'నోటిఫికేషన్‌లు';

  @override
  String get seerrNotifyNewRequestsTitle => 'కొత్త అభ్యర్థన నోటిఫికేషన్‌లు';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'ఎవరైనా అభ్యర్థన సమర్పించినప్పుడు నాకు తెలియజేయండి';

  @override
  String get seerrNotifyLibraryAddedTitle => 'అభ్యర్థన అప్‌డేట్‌లు';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'ఆమోదించబడింది, తిరస్కరించబడింది, మీ లైబ్రరీకి జోడించబడింది';

  @override
  String get seerrNotifyIssuesTitle => 'సమస్య అప్‌డేట్‌లు';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'కొత్త సమస్యలు, ప్రత్యుత్తరాలు, పరిష్కారాలు';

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
  String get notificationsTitle => 'నోటిఫికేషన్‌లు';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'లైబ్రరీ';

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
  String get notificationsRecordings => 'రికార్డింగ్‌లు';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'ఇతర';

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
  String get notificationChannelGeneral => 'సాధారణం';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'సమస్యలు';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'రికార్డింగ్‌లు';

  @override
  String loggedInAs(String username) {
    return 'లాగిన్ అయినవారు: $username';
  }

  @override
  String get discoverRows => 'Seerr డిస్కవరీ పేజీ';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr మెయిన్‌పేజీలో చూడటానికి వరుసలను ప్రారంభించండి. క్రమాన్ని మార్చడానికి లాగండి. అనుకూల క్రమం Moonbaseతో సింక్ అవుతుంది.';

  @override
  String get discoverRowsDescription =>
      'Seerr మెయిన్‌పేజీలో చూడటానికి వరుసలను ప్రారంభించండి. క్రమాన్ని మార్చడానికి లాగండి. అనుకూల క్రమం Moonbaseతో సింక్ అవుతుంది.';

  @override
  String get enabled => 'ప్రారంభించబడింది';

  @override
  String get hidden => 'దాచబడింది';

  @override
  String get aboutTitle => 'గురించి';

  @override
  String versionValue(String version) {
    return 'వెర్షన్ $version';
  }

  @override
  String get openSourceLicenses => 'ఓపెన్ సోర్స్ లైసెన్స్‌లు';

  @override
  String get sourceCode => 'సోర్స్ కోడ్';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'ఇప్పుడే నవీకరణల కోసం తనిఖీ చేయండి';

  @override
  String get checksLatestDesktopRelease =>
      'ఈ ప్లాట్‌ఫారమ్ కోసం తాజా డెస్క్‌టాప్ విడుదలను తనిఖీ చేస్తుంది';

  @override
  String get youAreUpToDate => 'మీరు తాజాగా ఉన్నారు.';

  @override
  String get couldNotCheckForUpdates =>
      'ప్రస్తుతం అప్‌డేట్‌ల కోసం తనిఖీ చేయడం సాధ్యపడలేదు.';

  @override
  String get noCompatibleUpdate =>
      'ఈ ప్లాట్‌ఫారమ్ కోసం అనుకూలమైన నవీకరణ ప్యాకేజీ ఏదీ కనుగొనబడలేదు.';

  @override
  String get updateChecksNotSupported =>
      'ఈ ప్లాట్‌ఫారమ్‌లో అప్‌డేట్ తనిఖీలకు మద్దతు లేదు.';

  @override
  String get updateNotificationsDisabled =>
      'నవీకరణ నోటిఫికేషన్‌లు నిలిపివేయబడ్డాయి.';

  @override
  String get pleaseWaitBeforeChecking =>
      'దయచేసి మళ్లీ తనిఖీ చేయడానికి ముందు వేచి ఉండండి.';

  @override
  String get latestUpdateAlreadyShown => 'తాజా నవీకరణ ఇప్పటికే చూపబడింది.';

  @override
  String get updateAvailable => 'అప్‌డేట్ అందుబాటులో ఉంది.';

  @override
  String updateAvailableVersion(String version) {
    return 'అప్‌డేట్ అందుబాటులో ఉంది: v$version';
  }

  @override
  String get updateNotifications => 'నోటిఫికేషన్‌లను నవీకరించండి';

  @override
  String get showWhenUpdatesAvailable =>
      'నవీకరణలు అందుబాటులో ఉన్నప్పుడు చూపించు';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version అందుబాటులో ఉంది';
  }

  @override
  String get readReleaseNotes => 'విడుదల గమనికలను చదవండి';

  @override
  String get downloadingUpdate => 'నవీకరణను డౌన్‌లోడ్ చేస్తోంది...';

  @override
  String get updateDownloadFailed =>
      'అప్‌డేట్ డౌన్‌లోడ్ విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get openReleasesPage => 'విడుదలల పేజీని తెరవండి';

  @override
  String get navigation => 'నావిగేషన్';

  @override
  String get watchedIndicatorsBackdrops =>
      'సూచికలు, బ్యాక్‌డ్రాప్‌లను వీక్షించారు';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'దృష్టి రంగు, వీక్షించిన సూచికలు, బ్యాక్‌డ్రాప్‌లు';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar శైలి, టూల్‌బార్ బటన్‌లు, ప్రదర్శన';

  @override
  String get featuredContentAppearance => 'ఫీచర్ చేయబడిన కంటెంట్, ప్రదర్శన';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'ఇమేజ్ కాష్ పరిమితి';

  @override
  String get clearImageCache => 'ఇమేజ్ కాష్‌ను క్లియర్ చేయండి';

  @override
  String get imageCacheCleared => 'ఇమేజ్ కాష్ క్లియర్ చేయబడింది';

  @override
  String get clear => 'క్లియర్ చేయండి';

  @override
  String get browse => 'బ్రౌజ్ చేయండి';

  @override
  String get noResults => 'ఫలితాలు లేవు';

  @override
  String get seerrAvailableStatus => 'అందుబాటులో ఉంది';

  @override
  String get seerrRequestedStatus => 'అభ్యర్థించారు';

  @override
  String get seerrDownloading => 'డౌన్‌లోడ్ చేస్తోంది';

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
    return 'డౌన్‌లోడ్ అవుతోంది · $percent%';
  }

  @override
  String get seerrImportingStatus => 'దిగుమతి అవుతోంది';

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
    return '$count అంశాలు';
  }

  @override
  String get seerrSettings => 'Seerr సెట్టింగ్‌లు';

  @override
  String get requestMore => 'మరింత అభ్యర్థించండి';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'అభ్యర్థన';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'అభ్యర్థనను రద్దు చేయండి';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moonfinలో ఆడండి';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return '$name అభ్యర్థించారు';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'ఆమోదించండి';

  @override
  String get declineAction => 'తిరస్కరించు';

  @override
  String get similar => 'ఇలాంటి';

  @override
  String get recommendations => 'సిఫార్సులు';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" కోసం అభ్యర్థనను రద్దు చేయాలా?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" కోసం $count అభ్యర్థనలను రద్దు చేయాలా?';
  }

  @override
  String get keep => 'ఉంచండి';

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
  String get itemNotFoundInLibrary => 'మీ Moonfin లైబ్రరీలో అంశం కనుగొనబడలేదు';

  @override
  String get errorSearchingLibrary => 'లైబ్రరీని శోధించడంలో లోపం';

  @override
  String budgetAmount(String amount) {
    return 'బడ్జెట్: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'ఆదాయం: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$typeని అభ్యర్థించండి';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'అభ్యర్థనను సమర్పించండి';

  @override
  String get allSeasons => 'అన్ని సీజన్లు';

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
  String get advancedOptions => 'అధునాతన ఎంపికలు';

  @override
  String get noServiceServersConfigured =>
      'సేవా సర్వర్లు ఏవీ కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get server => 'సర్వర్';

  @override
  String get qualityProfile => 'నాణ్యమైన ప్రొఫైల్';

  @override
  String get rootFolder => 'రూట్ ఫోల్డర్';

  @override
  String get showMore => 'మరిన్ని చూపించు';

  @override
  String get appearances => 'నటించినవి';

  @override
  String get crewSection => 'సిబ్బంది';

  @override
  String get noRequests => 'అభ్యర్థనలు లేవు';

  @override
  String get pendingStatus => 'పెండింగ్‌లో ఉంది';

  @override
  String get declinedStatus => 'తిరస్కరించబడింది';

  @override
  String get partiallyAvailable => 'పాక్షికంగా అందుబాటులో ఉంది';

  @override
  String get downloadingStatus => 'డౌన్‌లోడ్ చేస్తోంది';

  @override
  String get approvedStatus => 'ఆమోదించబడింది';

  @override
  String get notRequestedStatus => 'అభ్యర్థించబడలేదు';

  @override
  String get blocklistedStatus => 'బ్లాక్ లిస్ట్ చేయబడింది';

  @override
  String get deletedStatus => 'తొలగించబడింది';

  @override
  String get failedStatus => 'విఫలమైంది';

  @override
  String get processingStatus => 'ప్రాసెస్ అవుతోంది';

  @override
  String modifiedByName(String name) {
    return '$name మార్చారు';
  }

  @override
  String get completedStatus => 'పూర్తయింది';

  @override
  String get requestErrorDuplicate => 'ఈ శీర్షిక ఇప్పటికే అభ్యర్థించబడింది';

  @override
  String get requestErrorQuota => 'అభ్యర్థన పరిమితి చేరుకుంది';

  @override
  String get requestErrorBlocklisted => 'ఈ శీర్షిక బ్లాక్‌లిస్ట్ చేయబడింది';

  @override
  String get requestErrorNoSeasons => 'అభ్యర్థించడానికి సీజన్‌లు ఏవీ మిగలలేదు';

  @override
  String get requestErrorPermission => 'ఈ అభ్యర్థన చేయడానికి మీకు అనుమతి లేదు';

  @override
  String get seerrRequestsTitle => 'అభ్యర్థనలు';

  @override
  String get seerrIssuesTitle => 'సమస్యలు';

  @override
  String get sortNewest => 'సరికొత్తవి';

  @override
  String get sortLastModified => 'చివరిగా మార్చినవి';

  @override
  String get noIssues => 'సమస్యలు లేవు';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit సినిమా అభ్యర్థనలలో $remaining మిగిలి ఉన్నాయి';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit సీజన్ అభ్యర్థనలలో $remaining మిగిలి ఉన్నాయి';
  }

  @override
  String partOfCollectionName(String name) {
    return '$nameలో భాగం';
  }

  @override
  String get viewCollection => 'సేకరణను చూడండి';

  @override
  String get requestCollection => 'సేకరణను అభ్యర్థించండి';

  @override
  String requestMoviesCount(int count) {
    return '$count సినిమాలను అభ్యర్థించండి';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$totalలో $current అభ్యర్థిస్తోంది...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count సినిమాలు అభ్యర్థించబడ్డాయి';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total సినిమాలలో $ok అభ్యర్థించబడ్డాయి';
  }

  @override
  String get reportIssue => 'సమస్యను నివేదించండి';

  @override
  String get issueTypeVideo => 'వీడియో';

  @override
  String get issueTypeAudio => 'ఆడియో';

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
  String get whatsWrong => 'ఏమి తప్పు?';

  @override
  String get allEpisodes => 'అన్ని ఎపిసోడ్‌లు';

  @override
  String get episode => 'ఎపిసోడ్';

  @override
  String get openStatus => 'తెరిచి ఉంది';

  @override
  String get resolvedStatus => 'పరిష్కరించబడింది';

  @override
  String get resolveAction => 'పరిష్కరించండి';

  @override
  String get reopenAction => 'మళ్లీ తెరవండి';

  @override
  String reportedByName(String name) {
    return '$name నివేదించారు';
  }

  @override
  String commentsCount(int count) {
    return '$count వ్యాఖ్యలు';
  }

  @override
  String get addComment => 'వ్యాఖ్యను జోడించండి';

  @override
  String get deleteIssueConfirm => 'ఈ సమస్యను తొలగించాలా?';

  @override
  String get submitReport => 'నివేదికను సమర్పించండి';

  @override
  String get tmdbScore => 'TMDB స్కోరు';

  @override
  String get releaseDateLabel => 'విడుదల తేదీ';

  @override
  String get firstAirDateLabel => 'మొదటి ప్రసార తేదీ';

  @override
  String get revenueLabel => 'రాబడి';

  @override
  String get runtimeLabel => 'రన్‌టైమ్';

  @override
  String get budgetLabel => 'బడ్జెట్';

  @override
  String get originalLanguageLabel => 'అసలు భాష';

  @override
  String get seasonsLabel => 'సీజన్‌లు';

  @override
  String get episodesLabel => 'ఎపిసోడ్‌లు';

  @override
  String get access => 'యాక్సెస్';

  @override
  String get add => 'జోడించండి';

  @override
  String get address => 'చిరునామా';

  @override
  String get analytics => 'విశ్లేషణలు';

  @override
  String get catalog => 'కేటలాగ్';

  @override
  String get content => 'కంటెంట్';

  @override
  String get copy => 'కాపీ చేయండి';

  @override
  String get create => 'సృష్టించు';

  @override
  String get disable => 'ఆపివేయి';

  @override
  String get done => 'పూర్తయింది';

  @override
  String get edit => 'సవరించండి';

  @override
  String get encoding => 'ఎన్కోడింగ్';

  @override
  String get error => 'లోపం';

  @override
  String get forward => 'ముందుకు';

  @override
  String get general => 'సాధారణం';

  @override
  String get go => 'వెళ్ళు';

  @override
  String get install => 'ఇన్‌స్టాల్ చేయండి';

  @override
  String get installed => 'ఇన్‌స్టాల్ చేయబడింది';

  @override
  String get interval => 'ఇంటర్వెల్';

  @override
  String get name => 'పేరు';

  @override
  String get networking => 'నెట్వర్కింగ్';

  @override
  String get next => 'తర్వాత';

  @override
  String get path => 'మార్గం';

  @override
  String get paused => 'పాజ్ చేయబడింది';

  @override
  String get permissions => 'అనుమతులు';

  @override
  String get processing => 'ప్రాసెసింగ్';

  @override
  String get profile => 'ప్రొఫైల్';

  @override
  String get provider => 'ప్రొవైడర్';

  @override
  String get refresh => 'రిఫ్రెష్ చేయండి';

  @override
  String get remote => 'రిమోట్';

  @override
  String get rename => 'పేరు మార్చండి';

  @override
  String get revoke => 'ఉపసంహరించుకోండి';

  @override
  String get role => 'పాత్ర';

  @override
  String get root => 'రూట్';

  @override
  String get run => 'పరుగు';

  @override
  String get search => 'శోధించండి';

  @override
  String get select => 'ఎంచుకోండి';

  @override
  String get send => 'పంపండి';

  @override
  String get sessions => 'సెషన్స్';

  @override
  String get set => 'సెట్';

  @override
  String get status => 'స్థితి';

  @override
  String get stop => 'ఆపండి';

  @override
  String get streaming => 'స్ట్రీమింగ్';

  @override
  String get time => 'సమయం';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'అన్‌ఇన్‌స్టాల్ చేయండి';

  @override
  String get up => 'పైకి';

  @override
  String get update => 'నవీకరించు';

  @override
  String get upload => 'అప్‌లోడ్ చేయండి';

  @override
  String get unmute => 'అన్‌మ్యూట్ చేయండి';

  @override
  String get mute => 'మ్యూట్ చేయండి';

  @override
  String get branding => 'బ్రాండింగ్';

  @override
  String get adminDrawerDashboard => 'డాష్‌బోర్డ్';

  @override
  String get adminDrawerAnalytics => 'విశ్లేషణలు';

  @override
  String get adminDrawerSettings => 'సెట్టింగ్‌లు';

  @override
  String get adminDrawerBranding => 'బ్రాండింగ్';

  @override
  String get adminDrawerUsers => 'వినియోగదారులు';

  @override
  String get adminDrawerLibraries => 'లైబ్రరీలు';

  @override
  String get adminDrawerDisplay => 'డిస్‌ప్లే';

  @override
  String get adminDrawerMetadata => 'మెటాడేటా';

  @override
  String get adminDrawerNfo => 'NFO సెట్టింగ్‌లు';

  @override
  String get adminDrawerTranscoding => 'ట్రాన్స్‌కోడింగ్';

  @override
  String get adminDrawerResume => 'కొనసాగింపు';

  @override
  String get adminDrawerStreaming => 'స్ట్రీమింగ్';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'పరికరాలు';

  @override
  String get adminDrawerActivity => 'కార్యాచరణ';

  @override
  String get adminDrawerNetworking => 'నెట్వర్కింగ్';

  @override
  String get adminDrawerApiKeys => 'API కీలు';

  @override
  String get adminDrawerBackups => 'బ్యాకప్‌లు';

  @override
  String get adminDrawerLogs => 'లాగ్‌లు';

  @override
  String get adminDrawerScheduledTasks => 'షెడ్యూల్డ్ పనులు';

  @override
  String get adminDrawerPlugins => 'ప్లగిన్లు';

  @override
  String get adminDrawerRepositories => 'రిపోజిటరీలు';

  @override
  String get adminDrawerLiveTv => 'ప్రత్యక్ష TV';

  @override
  String get adminExitTooltip => 'అడ్మిన్ నుండి నిష్క్రమించండి';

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
  String get adminEmbyConnect => 'Emby కనెక్ట్ చేయండి';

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
  String get adminTranscodingHwaAdvanced => 'అధునాతనమైనది';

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
  String get adminExternalIdTypeBook => 'పుస్తకం';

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
  String get adminImageTypeMenu => 'మెను';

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
  String get adminMetadataFieldArtists => 'కళాకారులు';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'ఆల్బమ్';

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
  String get adminMetadataSectionRatings => 'రేటింగ్‌లు';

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
  String get adminLiveTvTabRecordings => 'రికార్డింగ్‌లు';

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
  String get adminLogLevelNone => 'ఏదీ లేదు';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'విఫలమైంది';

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
  String get adminLogWatch => 'చూడండి';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'అవలోకనం';

  @override
  String get adminGroupLibrary => 'లైబ్రరీ';

  @override
  String get adminGroupPlayback => 'ప్లేబ్యాక్';

  @override
  String get adminGroupPeople => 'ప్రజలు';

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
  String get adminDashboardLoadFailed =>
      'డ్యాష్‌బోర్డ్‌ను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminMediaOverview => 'మీడియా అవలోకనం';

  @override
  String get adminMediaTotalsError =>
      'సర్వర్ మీడియా మొత్తాలను లోడ్ చేయడం సాధ్యపడలేదు.';

  @override
  String get adminMediaOverviewSubtitle =>
      'ఈ సర్వర్‌లో ఎంత కంటెంట్ ఉందో త్వరగా చదవండి.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'ప్లగిన్ అప్‌డేట్‌లు అందుబాటులో ఉన్నాయి: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'పునఃప్రారంభం అవసరమైన ప్లగిన్‌లు: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'విఫలమైన షెడ్యూల్డ్ టాస్క్‌లు: $count';
  }

  @override
  String get analyticsMediaDistribution => 'మీడియా పంపిణీ';

  @override
  String get analyticsVideoCodecs => 'వీడియో కోడెక్‌లు';

  @override
  String get analyticsAudioCodecs => 'ఆడియో కోడెక్స్';

  @override
  String get analyticsContainers => 'కంటైనర్లు';

  @override
  String get analyticsTopGenres => 'అగ్ర శైలులు';

  @override
  String get analyticsReleaseYears => 'విడుదల సంవత్సరాలు';

  @override
  String get analyticsContentRatings => 'కంటెంట్ రేటింగ్‌లు';

  @override
  String get analyticsRuntimeBuckets => 'రన్‌టైమ్ బకెట్‌లు';

  @override
  String get analyticsFileFormats => 'ఫైల్ ఫార్మాట్‌లు';

  @override
  String get analyticsNoData => 'డేటా అందుబాటులో లేదు.';

  @override
  String get adminServerInfo => 'సర్వర్ సమాచారం';

  @override
  String get adminRestartPending => 'పునఃప్రారంభం పెండింగ్‌లో ఉంది';

  @override
  String get adminServerPaths => 'సర్వర్ మార్గాలు';

  @override
  String get adminServerActions => 'సర్వర్ చర్యలు';

  @override
  String get adminRestartServer => 'సర్వర్ పునఃప్రారంభించండి';

  @override
  String get adminShutdownServer => 'షట్డౌన్ సర్వర్';

  @override
  String get adminLibraryScanStarted => 'లైబ్రరీ స్కాన్ ప్రారంభించబడింది';

  @override
  String errorGeneric(String error) {
    return 'లోపం: $error';
  }

  @override
  String get adminServerRebootInProgress => 'సర్వర్ రీబూట్ ప్రోగ్రెస్‌లో ఉంది';

  @override
  String get adminServerRebootMessage =>
      'సర్వర్ రీబూట్ ప్రోగ్రెస్‌లో ఉంది, దయచేసి Moonfinని పునఃప్రారంభించండి';

  @override
  String get adminActiveSessions => 'క్రియాశీల సెషన్లు';

  @override
  String get adminSessionsLoadFailed => 'సెషన్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminNoActiveSessions => 'సక్రియ సెషన్‌లు లేవు';

  @override
  String get adminRecentActivity => 'ఇటీవలి కార్యాచరణ';

  @override
  String get adminNoRecentActivity => 'ఇటీవలి కార్యాచరణ లేదు';

  @override
  String adminCommandFailed(String error) {
    return 'కమాండ్ విఫలమైంది: $error';
  }

  @override
  String get adminSendMessage => 'సందేశం పంపండి';

  @override
  String get adminMessageTextHint => 'సందేశ వచనం';

  @override
  String get adminSetVolume => 'వాల్యూమ్ సెట్ చేయండి';

  @override
  String get sessionPrev => 'మునుపటి';

  @override
  String get sessionRewind => 'రివైండ్ చేయండి';

  @override
  String get sessionForward => 'ముందుకు';

  @override
  String get sessionNext => 'తర్వాత';

  @override
  String get sessionVolumeDown => 'వాల్యూమ్ -';

  @override
  String get sessionVolumeUp => 'వాల్యూమ్ +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'ఇప్పుడు ప్లే అవుతోంది';

  @override
  String get volume => 'వాల్యూమ్';

  @override
  String get actions => 'చర్యలు';

  @override
  String get videoCodec => 'వీడియో కోడెక్';

  @override
  String get audioCodec => 'ఆడియో కోడెక్';

  @override
  String get hwAccel => 'HW యాక్సెల్';

  @override
  String get completion => 'పూర్తి';

  @override
  String get adminClearDates => 'తేదీలను క్లియర్ చేయండి';

  @override
  String get adminActivitySeverityAll => 'అన్ని తీవ్రతలు';

  @override
  String get adminActivityDateRange => 'తేదీ పరిధి';

  @override
  String adminActivityLoadFailed(String error) {
    return 'కార్యకలాప లాగ్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminNoActivityEntries => 'కార్యాచరణ నమోదులు లేవు';

  @override
  String get adminEditDeviceName => 'పరికరం పేరును సవరించండి';

  @override
  String get adminCustomName => 'అనుకూల పేరు';

  @override
  String get adminDeviceNameUpdated => 'పరికరం పేరు నవీకరించబడింది';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'పరికరాన్ని అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminDeleteDevice => 'పరికరాన్ని తొలగించండి';

  @override
  String get adminDeviceDeleted => 'పరికరం తొలగించబడింది';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'పరికరాన్ని తొలగించడం విఫలమైంది: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\"$name\" పరికరాన్ని తీసివేయాలా? ఈ పరికరంలో వినియోగదారు మళ్లీ సైన్ ఇన్ చేయాల్సి ఉంటుంది.';
  }

  @override
  String get adminDeleteAllDevices => 'అన్ని పరికరాలను తొలగించండి';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count పరికరాలను తీసివేయాలా? ప్రభావితమైన వినియోగదారులు మళ్లీ సైన్ ఇన్ చేయాల్సి ఉంటుంది. మీ ప్రస్తుత పరికరం ప్రభావితం కాదు.';
  }

  @override
  String get adminDevicesDeletedAll => 'పరికరాలు తీసివేయబడ్డాయి';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'కొన్ని పరికరాలు తీసివేయబడ్డాయి; $countని తీసివేయడం సాధ్యపడలేదు.';
  }

  @override
  String get adminDevicesLoadFailed => 'పరికరాలను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminSearchDevices => 'శోధన పరికరాలు';

  @override
  String get adminThisDevice => 'ఈ పరికరం';

  @override
  String get adminEditName => 'పేరును సవరించండి';

  @override
  String get adminLibrariesLoadFailed => 'లైబ్రరీలను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminNoLibraries => 'లైబ్రరీలు ఏవీ కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get adminScanAllLibraries => 'అన్ని లైబ్రరీలను స్కాన్ చేయండి';

  @override
  String get adminAddLibrary => 'లైబ్రరీని జోడించండి';

  @override
  String adminScanFailed(String error) {
    return 'స్కాన్‌ను ప్రారంభించడం విఫలమైంది: $error';
  }

  @override
  String get adminRenameLibrary => 'లైబ్రరీ పేరు మార్చండి';

  @override
  String get adminNewName => 'కొత్త పేరు';

  @override
  String adminLibraryRenamed(String name) {
    return 'లైబ్రరీ పేరు \"$name\"గా మార్చబడింది';
  }

  @override
  String adminRenameFailed(String error) {
    return 'పేరు మార్చడం విఫలమైంది: $error';
  }

  @override
  String get adminDeleteLibrary => 'లైబ్రరీని తొలగించండి';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" లైబ్రరీ తొలగించబడింది';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'లైబ్రరీని తొలగించడం విఫలమైంది: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'పాత్‌ను జోడించడం విఫలమైంది: $error';
  }

  @override
  String get adminRemovePath => 'మార్గాన్ని తీసివేయండి';

  @override
  String adminRemovePathConfirm(String path) {
    return 'ఈ లైబ్రరీ నుండి \"$path\"ని తీసివేయాలా?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'పాత్‌ను తీసివేయడం విఫలమైంది: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'లైబ్రరీని లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminNoMediaPaths => 'మీడియా మార్గాలు ఏవీ కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get adminAddPath => 'మార్గాన్ని జోడించండి';

  @override
  String get adminBrowseFilesystem => 'సర్వర్ ఫైల్ సిస్టమ్‌ను బ్రౌజ్ చేయండి:';

  @override
  String get adminPreferredMetadataLanguage => 'ప్రాధాన్య మెటాడేటా భాష';

  @override
  String get adminMetadataLanguageHint => 'ఉదా en, de, fr';

  @override
  String get adminMetadataCountryCode => 'మెటాడేటా దేశం కోడ్';

  @override
  String get adminMetadataCountryHint => 'ఉదా US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'పాత్‌లు';

  @override
  String get adminLibraryTabOptions => 'ఎంపికలు';

  @override
  String get adminLibraryTabDownloaders => 'డౌన్‌లోడర్‌లు';

  @override
  String get adminLibMetadataSavers => 'మెటాడేటా సేవర్‌లు';

  @override
  String get adminLibSubtitleDownloaders => 'సబ్‌టైటిల్ డౌన్‌లోడర్‌లు';

  @override
  String get adminLibLyricDownloaders => 'సాహిత్య డౌన్‌లోడర్‌లు';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'మెటాడేటా డౌన్‌లోడర్‌లు: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'ఇమేజ్ ఫెచర్‌లు: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'ఈ లైబ్రరీ రకం కోసం ఈ సర్వర్ ఏ డౌన్‌లోడర్‌లను అందించదు.';

  @override
  String get adminLibrarySectionGeneral => 'సాధారణం';

  @override
  String get adminLibrarySectionMetadata => 'మెటాడేటా';

  @override
  String get adminLibrarySectionEmbedded => 'ఎంబెడెడ్ సమాచారం';

  @override
  String get adminLibrarySectionSubtitles => 'సబ్‌టైటిల్‌లు';

  @override
  String get adminLibrarySectionImages => 'ఇమేజ్‌లు';

  @override
  String get adminLibrarySectionSeries => 'సిరీస్';

  @override
  String get adminLibrarySectionMusic => 'సంగీతం';

  @override
  String get adminLibrarySectionMovies => 'సినిమాలు';

  @override
  String get adminLibRealtimeMonitor =>
      'రియల్-టైమ్ మానిటరింగ్‌ను ప్రారంభించండి';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ఫైల్ మార్పులను గుర్తించి వాటిని స్వయంచాలకంగా ప్రాసెస్ చేస్తుంది.';

  @override
  String get adminLibEnablePhotos => 'ఫోటోలను ప్రదర్శించండి';

  @override
  String get adminLibSaveLocalMetadata =>
      'ఆర్ట్‌వర్క్‌ను మీడియా ఫోల్డర్‌లలో సేవ్ చేయండి';

  @override
  String get adminLibRefreshInterval => 'స్వయంచాలక మెటాడేటా రిఫ్రెష్';

  @override
  String get adminLibRefreshNever => 'ఎప్పటికీ కాదు';

  @override
  String get adminLibDefault => 'డిఫాల్ట్';

  @override
  String get adminLibDisplayTitle => 'డిస్‌ప్లే';

  @override
  String get adminLibDisplaySection => 'లైబ్రరీ డిస్‌ప్లే';

  @override
  String get adminLibFolderView =>
      'సాధారణ మీడియా ఫోల్డర్‌లను చూపడానికి ఫోల్డర్ వీక్షణను ప్రదర్శించండి';

  @override
  String get adminLibSpecialsInSeasons =>
      'ప్రసారమైన సీజన్‌లలోనే స్పెషల్‌లను ప్రదర్శించండి';

  @override
  String get adminLibGroupMovies => 'సినిమాలను సేకరణలుగా సమూహపరచండి';

  @override
  String get adminLibGroupShows => 'షోలను సేకరణలుగా సమూహపరచండి';

  @override
  String get adminLibExternalSuggestions =>
      'సూచనలలో బాహ్య కంటెంట్‌ను చూపించండి';

  @override
  String get adminLibDateAddedSection => 'జోడించిన తేదీ ప్రవర్తన';

  @override
  String get adminLibDateAddedLabel => 'జోడించిన తేదీని దీని నుండి ఉపయోగించండి';

  @override
  String get adminLibDateAddedImport => 'లైబ్రరీలోకి స్కాన్ చేసిన తేదీ';

  @override
  String get adminLibDateAddedFile => 'ఫైల్ సృష్టించబడిన తేదీ';

  @override
  String get adminLibMetadataTitle => 'మెటాడేటా మరియు ఇమేజ్‌లు';

  @override
  String get adminLibMetadataLangSection => 'ప్రాధాన్య మెటాడేటా భాష';

  @override
  String get adminLibChaptersSection => 'అధ్యాయాలు';

  @override
  String get adminLibDummyChapterDuration => 'డమ్మీ అధ్యాయ నిడివి (సెకన్లు)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'అధ్యాయాలు లేని మీడియా కోసం రూపొందించే అధ్యాయాల నిడివి. నిలిపివేయడానికి 0కి సెట్ చేయండి.';

  @override
  String get adminLibChapterImageResolution => 'అధ్యాయ ఇమేజ్ రిజల్యూషన్';

  @override
  String get adminLibNfoTitle => 'NFO సెట్టింగ్‌లు';

  @override
  String get adminLibNfoHelp =>
      'NFO మెటాడేటా Kodi మరియు సారూప్య క్లయింట్‌లతో అనుకూలంగా ఉంటుంది. NFO మెటాడేటాను సేవ్ చేసే అన్ని లైబ్రరీలకు సెట్టింగ్‌లు వర్తిస్తాయి.';

  @override
  String get adminLibKodiUser =>
      'NFO ఫైల్‌లలో వీక్షణ డేటాను నిల్వ చేయవలసిన వినియోగదారు';

  @override
  String get adminLibSaveImagePaths =>
      'NFO ఫైల్‌లలో ఇమేజ్ పాత్‌లను సేవ్ చేయండి';

  @override
  String get adminLibPathSubstitution =>
      'NFO ఇమేజ్ పాత్‌ల కోసం పాత్ ప్రత్యామ్నాయాన్ని ప్రారంభించండి';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart ఇమేజ్‌లను extrathumbs ఫోల్డర్‌లోకి కాపీ చేయండి';

  @override
  String get adminLibNone => 'ఏదీ లేదు';

  @override
  String adminLibRefreshDays(int days) {
    return '$days రోజులు';
  }

  @override
  String get adminLibEmbeddedTitles => 'ఎంబెడెడ్ శీర్షికలను ఉపయోగించండి';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'అదనపు అంశాల కోసం ఎంబెడెడ్ శీర్షికలను ఉపయోగించండి';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'ఎంబెడెడ్ ఎపిసోడ్ సమాచారాన్ని ఉపయోగించండి';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'ఎంబెడెడ్ సబ్‌టైటిల్‌లను అనుమతించండి';

  @override
  String get adminLibEmbeddedAllowAll => 'అన్నింటిని అనుమతించండి';

  @override
  String get adminLibEmbeddedAllowText => 'టెక్స్ట్ మాత్రమే';

  @override
  String get adminLibEmbeddedAllowImage => 'ఇమేజ్ మాత్రమే';

  @override
  String get adminLibEmbeddedAllowNone => 'ఏదీ లేదు';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'ఎంబెడెడ్ సబ్‌టైటిల్‌లు ఉంటే డౌన్‌లోడ్‌ను దాటవేయండి';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ఆడియో ట్రాక్ డౌన్‌లోడ్ భాషతో సరిపోతే డౌన్‌లోడ్‌ను దాటవేయండి';

  @override
  String get adminLibRequirePerfectMatch =>
      'పరిపూర్ణ సబ్‌టైటిల్ సరిపోలిక అవసరం';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'సబ్‌టైటిల్‌లను మీడియా ఫోల్డర్‌లలో సేవ్ చేయండి';

  @override
  String get adminLibChapterImageExtraction => 'అధ్యాయ ఇమేజ్‌లను వెలికితీయండి';

  @override
  String get adminLibChapterImagesDuringScan =>
      'లైబ్రరీ స్కాన్ సమయంలో అధ్యాయ ఇమేజ్‌లను వెలికితీయండి';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay ఇమేజ్ వెలికితీతను ప్రారంభించండి';

  @override
  String get adminLibTrickplayDuringScan =>
      'లైబ్రరీ స్కాన్ సమయంలో Trickplay ఇమేజ్‌లను వెలికితీయండి';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay ఇమేజ్‌లను మీడియా ఫోల్డర్‌లలో సేవ్ చేయండి';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'బహుళ ఫోల్డర్‌లలో విస్తరించిన సిరీస్‌ను స్వయంచాలకంగా విలీనం చేయండి';

  @override
  String get adminLibSeasonZeroName => 'సీజన్ జీరో డిస్‌ప్లే పేరు';

  @override
  String get adminLibLufsScan =>
      'ఆడియో నార్మలైజేషన్ కోసం LUFS స్కాన్‌ను ప్రారంభించండి';

  @override
  String get adminLibPreferNonstandardArtist =>
      'నాన్-స్టాండర్డ్ ఆర్టిస్ట్‌ల ట్యాగ్‌కు ప్రాధాన్యం ఇవ్వండి';

  @override
  String get adminLibAutoAddToCollection =>
      'సినిమాలను సేకరణలకు స్వయంచాలకంగా జోడించండి';

  @override
  String get adminLibraryNameRequired => 'లైబ్రరీ పేరు అవసరం';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'లైబ్రరీని సృష్టించడం విఫలమైంది: $error';
  }

  @override
  String get adminLibraryName => 'లైబ్రరీ పేరు';

  @override
  String get adminSelectedPaths => 'ఎంచుకున్న మార్గాలు:';

  @override
  String get adminCreateLibrary => 'లైబ్రరీని సృష్టించండి';

  @override
  String get paths => 'మార్గాలు:';

  @override
  String get adminDisableUser => 'వినియోగదారుని నిలిపివేయండి';

  @override
  String get adminEnableUser => 'వినియోగదారుని ప్రారంభించండి';

  @override
  String adminDisableUserConfirm(String name) {
    return '$nameని నిలిపివేయాలా? వారు సైన్ ఇన్ చేయలేరు.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$nameని ప్రారంభించాలా? వారు మళ్లీ సైన్ ఇన్ చేయగలరు.';
  }

  @override
  String adminUserDisabled(String name) {
    return '\"$name\" వినియోగదారు నిలిపివేయబడ్డారు';
  }

  @override
  String adminUserEnabled(String name) {
    return '\"$name\" వినియోగదారు ప్రారంభించబడ్డారు';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'వినియోగదారు విధానాన్ని అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminUsersLoadFailed => 'వినియోగదారులను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminSearchUsers => 'వినియోగదారులను శోధించండి';

  @override
  String get adminEditUser => 'వినియోగదారుని సవరించండి';

  @override
  String get adminAddUser => 'వినియోగదారుని జోడించండి';

  @override
  String adminUserCreateFailed(String error) {
    return 'వినియోగదారుని సృష్టించడం విఫలమైంది: $error';
  }

  @override
  String get adminCreateUser => 'వినియోగదారుని సృష్టించండి';

  @override
  String get adminPasswordOptional => 'పాస్‌వర్డ్ (ఐచ్ఛికం)';

  @override
  String get adminUsernameRequired => 'వినియోగదారు పేరు ఖాళీగా ఉండకూడదు';

  @override
  String adminSaveFailed(String error) {
    return 'సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminPasswordsMismatch => 'పాస్‌వర్డ్‌లు సరిపోలడం లేదు';

  @override
  String adminFailed(String error) {
    return 'విఫలమైంది: $error';
  }

  @override
  String get adminUserLoadFailed => 'వినియోగదారుని లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminDeleteUser => 'వినియోగదారుని తొలగించండి';

  @override
  String get admin => 'అడ్మిన్';

  @override
  String get adminFullAccessWarning =>
      'నిర్వాహకులు సర్వర్‌కు పూర్తి ప్రాప్యతను కలిగి ఉన్నారు. జాగ్రత్తగా మంజూరు చేయండి.';

  @override
  String get administrator => 'నిర్వాహకుడు';

  @override
  String get adminHiddenUser => 'దాచిన వినియోగదారు';

  @override
  String get adminAllowMediaPlayback => 'మీడియా ప్లేబ్యాక్‌ని అనుమతించండి';

  @override
  String get adminAllowAudioTranscoding =>
      'ఆడియో ట్రాన్స్‌కోడింగ్‌ని అనుమతించండి';

  @override
  String get adminAllowVideoTranscoding =>
      'వీడియో ట్రాన్స్‌కోడింగ్‌ని అనుమతించండి';

  @override
  String get adminAllowRemuxing => 'రీమక్సింగ్‌ని అనుమతించండి';

  @override
  String get adminForceRemoteTranscoding =>
      'రిమోట్ సోర్స్ ట్రాన్స్‌కోడింగ్‌ను బలవంతం చేయండి';

  @override
  String get adminAllowContentDownloading => 'కంటెంట్ డౌన్‌లోడ్‌ను అనుమతించండి';

  @override
  String get adminAllowPublicSharing => 'పబ్లిక్ షేరింగ్‌ని అనుమతించండి';

  @override
  String get adminAllowRemoteControl =>
      'ఇతర వినియోగదారుల రిమోట్ కంట్రోల్‌ని అనుమతించండి';

  @override
  String get adminAllowSharedDeviceControl =>
      'భాగస్వామ్య పరికర నియంత్రణను అనుమతించండి';

  @override
  String get adminAllowRemoteAccess => 'రిమోట్ యాక్సెస్‌ను అనుమతించండి';

  @override
  String get adminLeaveEmptyNoLimit => 'పరిమితి లేకుండా ఖాళీగా వదిలివేయండి';

  @override
  String get adminMaxActiveSessions => 'గరిష్ట క్రియాశీల సెషన్‌లు';

  @override
  String get adminAllowLiveTvAccess => 'లైవ్ టీవీ యాక్సెస్‌ని అనుమతించండి';

  @override
  String get adminAllowLiveTvManagement =>
      'ప్రత్యక్ష ప్రసార టీవీ నిర్వహణను అనుమతించండి';

  @override
  String get adminAllowCollectionManagement => 'సేకరణ నిర్వహణను అనుమతించండి';

  @override
  String get adminAllowSubtitleManagement => 'ఉపశీర్షిక నిర్వహణను అనుమతించండి';

  @override
  String get adminAllowLyricManagement => 'గీత నిర్వహణను అనుమతించండి';

  @override
  String get adminEnableAllLibraryAccess =>
      'అన్ని లైబ్రరీలకు యాక్సెస్‌ని ప్రారంభించండి';

  @override
  String get adminChangePassword => 'పాస్‌వర్డ్ మార్చండి';

  @override
  String get adminNewPassword => 'కొత్త పాస్‌వర్డ్';

  @override
  String get adminConfirmPassword => 'పాస్‌వర్డ్‌ని నిర్ధారించండి';

  @override
  String get adminSetPassword => 'పాస్‌వర్డ్‌ని సెట్ చేయండి';

  @override
  String get adminResetPassword => 'పాస్‌వర్డ్‌ని రీసెట్ చేయండి';

  @override
  String get adminPasswordReset => 'పాస్‌వర్డ్ రీసెట్';

  @override
  String get adminPasswordUpdated => 'పాస్‌వర్డ్ నవీకరించబడింది';

  @override
  String get adminUserSettings => 'వినియోగదారు సెట్టింగ్‌లు';

  @override
  String get adminLibraryAccess => 'లైబ్రరీ యాక్సెస్';

  @override
  String get adminEnableAllDevices =>
      'అన్ని పరికరాలకు ప్రాప్యతను ప్రారంభించండి';

  @override
  String get adminEnableAllChannels =>
      'అన్ని ఛానెల్‌లకు ప్రాప్యతను ప్రారంభించండి';

  @override
  String get adminParentalControl => 'పేరెంటల్ కంట్రోల్';

  @override
  String get adminMaxParentalRating => 'అనుమతించిన గరిష్ఠ పేరెంటల్ రేటింగ్';

  @override
  String get adminMaxParentalRatingHint =>
      'అధిక రేటింగ్ ఉన్న కంటెంట్ ఈ వినియోగదారు నుండి దాచబడుతుంది.';

  @override
  String get adminParentalRatingNone => 'ఏదీ లేదు';

  @override
  String get adminBlockUnratedItems =>
      'రేటింగ్ సమాచారం లేని లేదా గుర్తించని అంశాలను నిరోధించండి';

  @override
  String get adminUnratedBook => 'పుస్తకాలు';

  @override
  String get adminUnratedChannelContent => 'ఛానెల్‌లు';

  @override
  String get adminUnratedLiveTvChannel => 'లైవ్ TV';

  @override
  String get adminUnratedMovie => 'సినిమాలు';

  @override
  String get adminUnratedMusic => 'సంగీతం';

  @override
  String get adminUnratedTrailer => 'ట్రైలర్‌లు';

  @override
  String get adminUnratedSeries => 'షోలు';

  @override
  String get adminAccessSchedules => 'యాక్సెస్ షెడ్యూల్‌లు';

  @override
  String get adminAccessSchedulesHint =>
      'దిగువన ఉన్న షెడ్యూల్ చేసిన సమయాల్లో మాత్రమే యాక్సెస్‌ను అనుమతించండి. షెడ్యూల్ సెట్ చేయనప్పుడు రోజంతా యాక్సెస్ అనుమతించబడుతుంది.';

  @override
  String get adminAddSchedule => 'షెడ్యూల్‌ను జోడించండి';

  @override
  String get adminScheduleDay => 'రోజు';

  @override
  String get adminScheduleStart => 'ప్రారంభం';

  @override
  String get adminScheduleEnd => 'ముగింపు';

  @override
  String get adminDayEveryday => 'ప్రతిరోజూ';

  @override
  String get adminDayWeekday => 'వారంలో పనిదినం';

  @override
  String get adminDayWeekend => 'వారాంతం';

  @override
  String get adminDaySunday => 'ఆదివారం';

  @override
  String get adminDayMonday => 'సోమవారం';

  @override
  String get adminDayTuesday => 'మంగళవారం';

  @override
  String get adminDayWednesday => 'బుధవారం';

  @override
  String get adminDayThursday => 'గురువారం';

  @override
  String get adminDayFriday => 'శుక్రవారం';

  @override
  String get adminDaySaturday => 'శనివారం';

  @override
  String get adminAllowedTags => 'అనుమతించిన ట్యాగ్‌లు';

  @override
  String get adminAllowedTagsHint =>
      'ఈ ట్యాగ్‌లు ఉన్న కంటెంట్ మాత్రమే చూపబడుతుంది. అన్నింటిని అనుమతించడానికి ఖాళీగా ఉంచండి.';

  @override
  String get adminBlockedTags => 'నిరోధించిన ట్యాగ్‌లు';

  @override
  String get adminBlockedTagsHint =>
      'ఈ ట్యాగ్‌లు ఉన్న కంటెంట్ ఈ వినియోగదారు నుండి దాచబడుతుంది.';

  @override
  String get adminAddTag => 'ట్యాగ్‌ను జోడించండి';

  @override
  String get adminAuthProvider => 'ప్రామాణీకరణ ప్రొవైడర్';

  @override
  String get adminPasswordResetProvider => 'పాస్‌వర్డ్ రీసెట్ ప్రొవైడర్';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'లాక్‌అవుట్‌కు ముందు గరిష్ఠ విఫల లాగిన్ ప్రయత్నాలు';

  @override
  String get adminLoginAttemptsHint =>
      'డిఫాల్ట్ కోసం 0కి, లేదా లాక్‌అవుట్‌ను నిలిపివేయడానికి -1కి సెట్ చేయండి.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay యాక్సెస్';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'గ్రూప్‌లను సృష్టించడం, చేరడం అనుమతించండి';

  @override
  String get adminSyncPlayJoin => 'గ్రూప్‌లలో చేరడం అనుమతించండి';

  @override
  String get adminSyncPlayNone => 'యాక్సెస్ లేదు';

  @override
  String get adminContentDeletionFolders =>
      'దీని నుండి కంటెంట్ తొలగింపును అనుమతించండి';

  @override
  String get adminResetPasswordWarning =>
      'ఇది పాస్వర్డ్ను తొలగిస్తుంది. వినియోగదారు పాస్‌వర్డ్ లేకుండా లాగిన్ చేయగలరు.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'సర్వర్ HTTP $statusను తిరిగి ఇచ్చింది';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$nameని ఖచ్చితంగా తొలగించాలా?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" వినియోగదారు తొలగించబడ్డారు';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'వినియోగదారుని తొలగించడం విఫలమైంది: $error';
  }

  @override
  String get adminCreateApiKey => 'API కీని సృష్టించండి';

  @override
  String get adminAppName => 'యాప్ పేరు';

  @override
  String get adminApiKeyCreated => 'API కీ సృష్టించబడింది';

  @override
  String get adminApiKeyCreatedNoToken =>
      'కీ విజయవంతంగా సృష్టించబడింది. సర్వర్ టోకెన్‌ను తిరిగి ఇవ్వలేదు. సర్వర్ API కీలను తనిఖీ చేయండి.';

  @override
  String get adminKeyCopied => 'కీ క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'కీని సృష్టించడం విఫలమైంది: $error';
  }

  @override
  String get adminKeyTokenMissing => 'సర్వర్ ప్రతిస్పందన నుండి కీ టోకెన్ లేదు';

  @override
  String get adminRevokeApiKey => 'API కీని ఉపసంహరించుకోండి';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name కోసం కీని ఉపసంహరించాలా?';
  }

  @override
  String get adminApiKeyRevoked => 'API కీ ఉపసంహరించబడింది';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'కీని ఉపసంహరించడం విఫలమైంది: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API కీలను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminApiKeysTitle => 'API కీలు';

  @override
  String get adminCreateKey => 'కీని సృష్టించండి';

  @override
  String get adminNoApiKeys => 'API కీలు ఏవీ కనుగొనబడలేదు';

  @override
  String get adminUnknownApp => 'తెలియని యాప్';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'టోకెన్: $token\\nసృష్టించబడింది: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'బ్యాకప్ సృష్టించండి';

  @override
  String get adminBackupDatabase => 'డేటాబేస్';

  @override
  String get adminBackupDatabaseAlways => 'ఎల్లప్పుడూ చేర్చబడుతుంది';

  @override
  String get adminBackupMetadata => 'మెటాడేటా';

  @override
  String get adminBackupSubtitles => 'సబ్‌టైటిల్‌లు';

  @override
  String get adminBackupTrickplay => 'Trickplay ఇమేజ్‌లు';

  @override
  String get adminCreatingBackup => 'బ్యాకప్ సృష్టిస్తోంది...';

  @override
  String get adminBackupCreated => 'బ్యాకప్ విజయవంతంగా సృష్టించబడింది';

  @override
  String adminBackupCreateFailed(String error) {
    return 'బ్యాకప్‌ను సృష్టించడం విఫలమైంది: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'సర్వర్ ప్రతిస్పందనలో బ్యాకప్ మార్గం లేదు';

  @override
  String adminBackupManifest(String name) {
    return 'మేనిఫెస్ట్: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'మేనిఫెస్ట్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminConfirmRestore => 'పునరుద్ధరించడాన్ని నిర్ధారించండి';

  @override
  String get adminRestoringBackup => 'బ్యాకప్‌ని పునరుద్ధరిస్తోంది...';

  @override
  String adminRestoreFailed(String error) {
    return 'బ్యాకప్‌ను పునరుద్ధరించడం విఫలమైంది: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'బ్యాకప్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminCreateBackup => 'బ్యాకప్ సృష్టించండి';

  @override
  String get adminNoBackups => 'బ్యాకప్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String get adminViewDetails => 'వివరాలను వీక్షించండి';

  @override
  String get restore => 'పునరుద్ధరించు';

  @override
  String get adminLogsLoadFailed => 'సర్వర్ లాగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminNoLogFiles => 'లాగ్ ఫైల్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String get adminLogCopied => 'లాగ్ క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది';

  @override
  String get adminSaveLogFile => 'లాగ్ ఫైల్‌ను సేవ్ చేయండి';

  @override
  String adminSavedTo(String path) {
    return '$pathకి సేవ్ చేయబడింది';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ఫైల్‌ను సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileNameను లోడ్ చేయడం విఫలమైంది';
  }

  @override
  String get adminSearchInLog => 'లాగ్‌లో శోధించండి';

  @override
  String get adminNoMatchingLines => 'సరిపోలే పంక్తులు లేవు';

  @override
  String adminTasksLoadFailed(String error) {
    return 'టాస్క్‌లను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminNoScheduledTasks =>
      'షెడ్యూల్ చేయబడిన టాస్క్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String get adminNoTasksMatchFilter =>
      'ప్రస్తుత ఫిల్టర్‌తో టాస్క్‌లు ఏవీ సరిపోలలేదు';

  @override
  String adminTaskStartFailed(String error) {
    return 'టాస్క్‌ను ప్రారంభించడం విఫలమైంది: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'టాస్క్‌ను ఆపడం విఫలమైంది: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'టాస్క్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminRunNow => 'ఇప్పుడు అమలు చేయండి';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ట్రిగ్గర్‌ను తీసివేయడం విఫలమైంది: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ట్రిగ్గర్‌ను జోడించడం విఫలమైంది: $error';
  }

  @override
  String get adminLastExecution => 'చివరి అమలు';

  @override
  String get adminTriggers => 'ట్రిగ్గర్స్';

  @override
  String get adminAddTrigger => 'ట్రిగ్గర్‌ని జోడించండి';

  @override
  String get adminNoTriggers => 'ట్రిగ్గర్‌లు ఏవీ కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get adminTriggerType => 'ట్రిగ్గర్ రకం';

  @override
  String get adminNoLimit => 'పరిమితి లేదు';

  @override
  String adminHours(String hours) {
    return '$hours గంట(లు)';
  }

  @override
  String get adminDayOfWeek => 'వారం రోజు';

  @override
  String get adminSearchPlugins => 'ప్లగిన్‌లను శోధించండి...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'ప్లగిన్‌ను టోగుల్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminUninstallPlugin => 'ప్లగిన్‌ని అన్‌ఇన్‌స్టాల్ చేయండి';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '\"$name\"ని ఖచ్చితంగా అన్‌ఇన్‌స్టాల్ చేయాలా?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'ప్లగిన్‌ను అన్‌ఇన్‌స్టాల్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'ప్యాకేజీని ఇన్‌స్టాల్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'అప్‌డేట్‌ను ఇన్‌స్టాల్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'ప్లగిన్‌లను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'మీ శోధనకు సరిపోలే ప్లగిన్‌లు లేవు';

  @override
  String get adminNoPluginsInstalled => 'ప్లగిన్‌లు ఏవీ ఇన్‌స్టాల్ చేయబడలేదు';

  @override
  String adminInstallUpdate(String version) {
    return 'అప్‌డేట్‌ను ఇన్‌స్టాల్ చేయండి (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'క్యాటలాగ్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'మీ శోధనకు సరిపోలే ప్యాకేజీలు ఏవీ లేవు';

  @override
  String get adminNoPackagesAvailable => 'ప్యాకేజీలు అందుబాటులో లేవు';

  @override
  String get adminExperimentalIntegration => 'ప్రయోగాత్మక ఏకీకరణ';

  @override
  String get adminExperimentalWarning =>
      'ప్లగిన్ సెట్టింగ్‌ల ఏకీకరణ ఇప్పటికీ ప్రయోగాత్మకంగా ఉంది. కొన్ని సెట్టింగ్‌ల పేజీలు సరిగ్గా రెండర్ కాకపోవచ్చు.';

  @override
  String get continueAction => 'కొనసాగించు';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'సర్వర్ పునఃప్రారంభం తర్వాత \"$name\" తీసివేయబడుతుంది';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'అన్‌ఇన్‌స్టాల్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\"ని v$versionకి అప్‌డేట్ చేస్తోంది...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'ప్లగిన్‌ను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminPluginNotFound => 'ప్లగిన్ కనుగొనబడలేదు';

  @override
  String adminPluginVersion(String version) {
    return 'వెర్షన్ $version';
  }

  @override
  String get adminEnablePlugin => 'ప్లగిన్‌ని ప్రారంభించండి';

  @override
  String get adminPluginSettingsPage => 'ప్లగిన్ సెట్టింగ్‌ల పేజీ';

  @override
  String get adminRevisionHistory => 'పునర్విమర్శ చరిత్ర';

  @override
  String get adminNoChangelog => 'చేంజ్లాగ్ అందుబాటులో లేదు.';

  @override
  String get adminRemoveRepository => 'రిపోజిటరీని తీసివేయండి';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '\"$name\"ని ఖచ్చితంగా తీసివేయాలా?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'రిపోజిటరీలను సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'రిపోజిటరీలను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminRepositoryNameHint => 'ఉదా Jellyfin స్థిరంగా';

  @override
  String get adminRepositoryUrl => 'రిపోజిటరీ URL';

  @override
  String get adminAddEntry => 'ఎంట్రీని జోడించండి';

  @override
  String get adminInvalidUrl => 'చెల్లని URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'ప్లగిన్ సెట్టింగ్‌లను లోడ్ చేయడం సాధ్యపడలేదు: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uriను తెరవడం సాధ్యపడలేదు';
  }

  @override
  String get adminOpenInBrowser => 'బ్రౌజర్‌లో తెరవండి';

  @override
  String get adminOpenExternally => 'బాహ్యంగా తెరవండి';

  @override
  String get adminGeneralSettings => 'సాధారణ సెట్టింగులు';

  @override
  String get adminServerName => 'సర్వర్ పేరు';

  @override
  String get adminPreferredMetadataCountry => 'ప్రాధాన్య మెటాడేటా దేశం';

  @override
  String get adminCachePath => 'కాష్ మార్గం';

  @override
  String get adminMetadataPath => 'మెటాడేటా మార్గం';

  @override
  String get adminLibraryScanConcurrency => 'లైబ్రరీ స్కాన్ కాన్కరెన్సీ';

  @override
  String get adminParallelImageEncodingLimit =>
      'సమాంతర ఇమేజ్ ఎన్‌కోడింగ్ పరిమితి';

  @override
  String get adminSlowResponseThreshold => 'స్లో రెస్పాన్స్ థ్రెషోల్డ్ (మిసె)';

  @override
  String get adminBrandingLoadFailed =>
      'బ్రాండింగ్ సెట్టింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminLoginDisclaimer => 'లాగిన్ నిరాకరణ';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML లాగిన్ ఫారమ్ క్రింద ప్రదర్శించబడుతుంది';

  @override
  String get adminCustomCss => 'అనుకూల CSS';

  @override
  String get adminCustomCssHint =>
      'వెబ్ ఇంటర్‌ఫేస్‌కు అనుకూల CSS వర్తింపజేయబడింది';

  @override
  String get adminEnableSplashScreen => 'స్ప్లాష్ స్క్రీన్‌ని ప్రారంభించండి';

  @override
  String get adminStreamingLoadFailed =>
      'స్ట్రీమింగ్ సెట్టింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminStreamingDescription =>
      'రిమోట్ కనెక్షన్‌ల కోసం గ్లోబల్ స్ట్రీమింగ్ బిట్‌రేట్ పరిమితులను సెట్ చేయండి.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'రిమోట్ క్లయింట్ బిట్రేట్ పరిమితి (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'అపరిమిత కోసం ఖాళీగా లేదా 0ని వదిలివేయండి';

  @override
  String get adminPlaybackLoadFailed =>
      'ప్లేబ్యాక్ సెట్టింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminHardwareAcceleration => 'హార్డ్వేర్ త్వరణం';

  @override
  String get adminVaapiDevice => 'VA-API పరికరం';

  @override
  String get adminEnableHardwareEncoding =>
      'హార్డ్‌వేర్ ఎన్‌కోడింగ్‌ని ప్రారంభించండి';

  @override
  String get adminEnableHardwareDecoding =>
      'దీని కోసం హార్డ్‌వేర్ డీకోడింగ్‌ని ప్రారంభించండి:';

  @override
  String get adminEncodingThreads => 'ఎన్‌కోడింగ్ థ్రెడ్‌లు';

  @override
  String get adminAutomatic => '0 = ఆటోమేటిక్';

  @override
  String get adminTranscodingTempPath => 'ట్రాన్స్‌కోడింగ్ టెంప్ పాత్';

  @override
  String get adminEnableFallbackFont => 'ఫాల్‌బ్యాక్ ఫాంట్‌ను ప్రారంభించండి';

  @override
  String get adminFallbackFontPath => 'ఫాల్‌బ్యాక్ ఫాంట్ మార్గం';

  @override
  String get adminAllowSegmentDeletion => 'సెగ్మెంట్ తొలగింపును అనుమతించండి';

  @override
  String get adminSegmentKeepSeconds => 'సెగ్మెంట్ కీప్ (సెకన్లు)';

  @override
  String get adminThrottleBuffering => 'థొరెటల్ బఫరింగ్';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay సెట్టింగ్‌లను లోడ్ చేయడం విఫలమైంది';

  @override
  String get adminEnableHardwareAcceleration =>
      'హార్డ్‌వేర్ త్వరణాన్ని ప్రారంభించండి';

  @override
  String get adminEnableKeyFrameExtraction =>
      'కీ ఫ్రేమ్ మాత్రమే సంగ్రహణను ప్రారంభించండి';

  @override
  String get adminKeyFrameSubtitle => 'వేగంగా కానీ తక్కువ ఖచ్చితత్వం';

  @override
  String get adminScanBehavior => 'ప్రవర్తనను స్కాన్ చేయండి';

  @override
  String get adminProcessPriority => 'ప్రాసెస్ ప్రాధాన్యత';

  @override
  String get adminImageSettings => 'చిత్రం సెట్టింగ్‌లు';

  @override
  String get adminIntervalMs => 'విరామం (మిసె)';

  @override
  String get adminCaptureFrameSubtitle => 'ఫ్రేమ్‌లను ఎంత తరచుగా సంగ్రహించాలి';

  @override
  String get adminWidthResolutions => 'వెడల్పు తీర్మానాలు';

  @override
  String get adminTileWidth => 'టైల్ వెడల్పు';

  @override
  String get adminTileHeight => 'టైల్ ఎత్తు';

  @override
  String get adminQualitySubtitle =>
      'తక్కువ విలువలు = మెరుగైన నాణ్యత, పెద్ద ఫైల్‌లు';

  @override
  String get adminProcessThreads => 'థ్రెడ్లను ప్రాసెస్ చేయండి';

  @override
  String get adminResumeLoadFailed =>
      'రెజ్యూమ్ సెట్టింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminResumeDescription =>
      'కంటెంట్ పాక్షికంగా ప్లే చేయబడినట్లు లేదా పూర్తిగా ప్లే చేయబడినట్లు ఎప్పుడు గుర్తించబడాలో కాన్ఫిగర్ చేయండి.';

  @override
  String get adminMinResumePercentage => 'కనిష్ట రెజ్యూమ్ శాతం';

  @override
  String get adminMinResumeSubtitle =>
      'ప్రోగ్రెస్‌ని ఆదా చేయడానికి ఈ శాతాన్ని దాటి కంటెంట్ ప్లే చేయాలి';

  @override
  String get adminMaxResumePercentage => 'గరిష్ట రెజ్యూమ్ శాతం';

  @override
  String get adminMaxResumeSubtitle =>
      'ఈ శాతం తర్వాత కంటెంట్ పూర్తిగా ప్లే చేయబడినట్లు పరిగణించబడుతుంది';

  @override
  String get adminMinResumeDuration => 'కనీస రెజ్యూమ్ వ్యవధి (సెకన్లు)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'దీని కంటే చిన్న వస్తువులు పునఃప్రారంభించబడవు';

  @override
  String get adminMinAudiobookResume => 'కనీస ఆడియోబుక్ రెజ్యూమ్ శాతం';

  @override
  String get adminMaxAudiobookResume => 'గరిష్ట ఆడియోబుక్ రెజ్యూమ్ శాతం';

  @override
  String get adminNetworkingLoadFailed =>
      'నెట్‌వర్కింగ్ సెట్టింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminNetworkingWarning =>
      'నెట్‌వర్కింగ్ సెట్టింగ్‌లకు మార్పులకు సర్వర్ పునఃప్రారంభం అవసరం కావచ్చు.';

  @override
  String get adminEnableRemoteAccess => 'రిమోట్ యాక్సెస్‌ని ప్రారంభించండి';

  @override
  String get ports => 'ఓడరేవులు';

  @override
  String get adminHttpPort => 'HTTP పోర్ట్';

  @override
  String get adminHttpsPort => 'HTTPS పోర్ట్';

  @override
  String get adminPublicHttpsPort => 'పబ్లిక్ HTTPS పోర్ట్';

  @override
  String get adminBaseUrl => 'బేస్ URL';

  @override
  String get adminBaseUrlHint => 'ఉదా. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPSని ప్రారంభించండి';

  @override
  String get adminLocalNetwork => 'స్థానిక నెట్‌వర్క్';

  @override
  String get adminLocalNetworkAddresses => 'స్థానిక నెట్‌వర్క్ చిరునామాలు';

  @override
  String get adminKnownProxies => 'తెలిసిన ప్రాక్సీలు';

  @override
  String get adminRemoteIpFilter => 'రిమోట్ IP ఫిల్టర్';

  @override
  String get adminRemoteIpFilterEntries => 'రిమోట్ IP ఫిల్టర్';

  @override
  String get adminCertificatePath => 'సర్టిఫికేట్ మార్గం';

  @override
  String get whitelist => 'వైట్‌లిస్ట్';

  @override
  String get blacklist => 'బ్లాక్లిస్ట్';

  @override
  String get notSet => 'సెట్ కాలేదు';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'మెటాడేటాను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminRefreshMetadata => 'మెటాడేటాను రిఫ్రెష్ చేయండి';

  @override
  String get recursive => 'పునరావృతం';

  @override
  String get adminReplaceAllMetadata => 'మొత్తం మెటాడేటాను భర్తీ చేయండి';

  @override
  String get adminMetadataRefreshRequested =>
      'మెటాడేటా రిఫ్రెష్ అభ్యర్థించబడింది';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'మెటాడేటాను రిఫ్రెష్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminNoRemoteMatches => 'రిమోట్ సరిపోలికలు ఏవీ కనుగొనబడలేదు';

  @override
  String get adminRemoteResults => 'రిమోట్ ఫలితాలు';

  @override
  String get adminRemoteMetadataApplied => 'రిమోట్ మెటాడేటా వర్తింపజేయబడింది';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'రిమోట్ శోధన విఫలమైంది: $error';
  }

  @override
  String get adminUpdateContentType => 'కంటెంట్ రకాన్ని నవీకరించండి';

  @override
  String get adminContentType => 'కంటెంట్ రకం';

  @override
  String get adminContentTypeUpdated => 'కంటెంట్ రకం నవీకరించబడింది';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'కంటెంట్ రకాన్ని అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'మెటాడేటా ఎడిటర్‌ను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminNoPeopleEntries => 'వ్యక్తుల ఎంట్రీలు లేవు';

  @override
  String get adminNoExternalIds => 'బాహ్య IDలు ఏవీ అందుబాటులో లేవు';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType ఇమేజ్ అప్‌డేట్ చేయబడింది';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'ఇమేజ్‌ను డౌన్‌లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'చిత్రం ఆకృతికి మద్దతు లేదు';

  @override
  String get adminImageReadFailed => 'ఎంచుకున్న చిత్రాన్ని చదవడంలో విఫలమైంది';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType ఇమేజ్ అప్‌లోడ్ చేయబడింది';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'ఇమేజ్‌ను అప్‌లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType ఇమేజ్‌ను తొలగించండి';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType ఇమేజ్ తొలగించబడింది';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'ఇమేజ్‌ను తొలగించడం విఫలమైంది: $error';
  }

  @override
  String get adminAllProviders => 'అందరు ప్రొవైడర్లు';

  @override
  String get adminNoRemoteImages => 'రిమోట్ చిత్రాలు ఏవీ కనుగొనబడలేదు';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'ట్యూనర్ డిస్కవరీ విఫలమైంది: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U ట్యూనర్';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ఫైల్ లేదా URL';

  @override
  String get adminTunerIpAddress => 'ట్యూనర్ IP చిరునామా';

  @override
  String get adminTunerFriendlyName => 'సులభ పేరు';

  @override
  String get adminTunerUserAgent => 'యూజర్ ఏజెంట్';

  @override
  String get adminTunerCount => 'ఏకకాల కనెక్షన్ పరిమితి';

  @override
  String get adminTunerCountHelp =>
      'ట్యూనర్ ఒకేసారి అనుమతించే గరిష్ఠ స్ట్రీమ్‌ల సంఖ్య. అపరిమితం కోసం 0కి సెట్ చేయండి.';

  @override
  String get adminTunerFallbackBitrate =>
      'ప్రత్యామ్నాయ గరిష్ఠ స్ట్రీమింగ్ బిట్‌రేట్';

  @override
  String get adminTunerImportFavoritesOnly =>
      'ఇష్టమైన ఛానెల్‌లను మాత్రమే దిగుమతి చేయండి';

  @override
  String get adminTunerAllowHwTranscoding =>
      'హార్డ్‌వేర్ ట్రాన్స్‌కోడింగ్‌ను అనుమతించండి';

  @override
  String get adminTunerAllowFmp4 =>
      'fMP4 ట్రాన్స్‌కోడింగ్ కంటైనర్‌ను అనుమతించండి';

  @override
  String get adminTunerAllowStreamSharing => 'స్ట్రీమ్ షేరింగ్‌ను అనుమతించండి';

  @override
  String get adminTunerEnableStreamLooping =>
      'స్ట్రీమ్ లూపింగ్‌ను ప్రారంభించండి';

  @override
  String get adminTunerIgnoreDts => 'DTSను విస్మరించండి';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'ఇన్‌పుట్‌ను నేటివ్ ఫ్రేమ్ రేట్‌లో చదవండి';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ఫైల్ లేదా URL';

  @override
  String get adminXmltvMoviePrefix => 'సినిమా ప్రిఫిక్స్';

  @override
  String get adminXmltvMovieCategories => 'సినిమా వర్గాలు';

  @override
  String get adminXmltvCategoriesHelp =>
      'బహుళ వర్గాలను నిలువు గీతతో వేరు చేయండి.';

  @override
  String get adminXmltvKidsCategories => 'పిల్లల వర్గాలు';

  @override
  String get adminXmltvNewsCategories => 'వార్తల వర్గాలు';

  @override
  String get adminXmltvSportsCategories => 'క్రీడల వర్గాలు';

  @override
  String get adminSdUsername => 'వినియోగదారు పేరు';

  @override
  String get adminSdPassword => 'పాస్‌వర్డ్';

  @override
  String get adminSdCountry => 'దేశం';

  @override
  String get adminSdCountrySelect => 'ఒక దేశాన్ని ఎంచుకోండి';

  @override
  String get adminSdPostalCode => 'పోస్టల్ కోడ్';

  @override
  String get adminEnableAllTuners => 'అన్ని ట్యూనర్‌లను ప్రారంభించండి';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ట్యూనర్‌ను తీసివేయడం విఫలమైంది: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'ప్రొవైడర్‌ను తీసివేయడం విఫలమైంది: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'సిరీస్ రికార్డింగ్ మార్గం';

  @override
  String get adminMovieRecordingPath => 'సినిమా రికార్డింగ్ పాత్';

  @override
  String get adminGuideDaysAuto => 'ఆటోమేటిక్';

  @override
  String get adminRecordingPostProcessor =>
      'పోస్ట్-ప్రాసెసింగ్ అప్లికేషన్ పాత్';

  @override
  String get adminRecordingPostProcessorArgs =>
      'పోస్ట్-ప్రాసెసర్ ఆర్గ్యుమెంట్‌లు';

  @override
  String get adminSaveRecordingNfo => 'రికార్డింగ్ NFO మెటాడేటాను సేవ్ చేయండి';

  @override
  String get adminSaveRecordingImages => 'రికార్డింగ్ ఇమేజ్‌లను సేవ్ చేయండి';

  @override
  String get adminLiveTvSectionPaths => 'రికార్డింగ్ పాత్‌లు';

  @override
  String get adminLiveTvSectionPostProcessing => 'పోస్ట్-ప్రాసెసింగ్';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'సెట్టింగ్‌లను సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'ప్రత్యక్ష ప్రసార టీవీ నిర్వహణను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get adminTunerDevices => 'ట్యూనర్ పరికరాలు';

  @override
  String get adminNoTunerHosts => 'ట్యూనర్ హోస్ట్‌లు ఏవీ కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get adminGuideProviders => 'గైడ్ ప్రొవైడర్లు';

  @override
  String get adminGuideRefreshStarted => 'గైడ్ డేటా రిఫ్రెష్ ప్రారంభమైంది';

  @override
  String get adminGuideRefreshUnavailable =>
      'ఈ సర్వర్‌లో గైడ్ రిఫ్రెష్ టాస్క్ అందుబాటులో లేదు.';

  @override
  String get adminNoListingProviders =>
      'లిస్టింగ్ ప్రొవైడర్లు ఏవీ కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get adminSettingsSaved => 'సెట్టింగ్‌లు సేవ్ చేయబడ్డాయి';

  @override
  String get adminBackupsNotAvailable =>
      'ఈ సర్వర్ బిల్డ్‌లో బ్యాకప్‌లు అందుబాటులో లేవు.';

  @override
  String get adminRestoreWarning1 =>
      'పునరుద్ధరణ మొత్తం ప్రస్తుత సర్వర్ డేటాను బ్యాకప్ డేటాతో భర్తీ చేస్తుంది.';

  @override
  String get adminRestoreWarning2 =>
      'ప్రస్తుత సర్వర్ సెట్టింగ్‌లు, వినియోగదారులు మరియు లైబ్రరీ డేటా ఓవర్‌రైట్ చేయబడతాయి.';

  @override
  String get adminRestoreWarning3 =>
      'పునరుద్ధరణ తర్వాత సర్వర్ పునఃప్రారంభించబడుతుంది.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name బ్యాకప్‌ను ఇప్పుడు పునరుద్ధరించాలా?';
  }

  @override
  String get adminBackupsTitle => 'బ్యాకప్‌లు';

  @override
  String get adminUnknownDate => 'తెలియని తేదీ';

  @override
  String get adminUnnamedBackup => 'పేరులేని బ్యాకప్';

  @override
  String get adminApply => 'వర్తింపజేయండి';

  @override
  String get adminLogsTitle => 'సర్వర్ లాగ్‌లు';

  @override
  String get adminLogsNewestFirst => 'సరికొత్త మొదటిది';

  @override
  String get adminLogsOldestFirst => 'పురాతన మొదటి';

  @override
  String get adminLogsJustNow => 'ఇప్పుడే';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutesని క్రితం';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hoursగం క్రితం';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$daysరో క్రితం';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileNameను లోడ్ చేయడం విఫలమైంది';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count సరిపోలికలు';
  }

  @override
  String get adminLogViewerNoMatches => 'సరిపోలే పంక్తులు లేవు';

  @override
  String get adminMetadataEditorTitle => 'మెటాడేటా ఎడిటర్';

  @override
  String get adminMetadataIdentify => 'గుర్తించండి';

  @override
  String get adminMetadataType => 'టైప్ చేయండి';

  @override
  String get adminMetadataDetails => 'వివరాలు';

  @override
  String get adminMetadataExternalIds => 'బాహ్య IDలు';

  @override
  String get adminMetadataImages => 'చిత్రాలు';

  @override
  String get adminMetadataFieldTitle => 'శీర్షిక';

  @override
  String get adminMetadataFieldSortTitle => 'శీర్షికను క్రమబద్ధీకరించండి';

  @override
  String get adminMetadataFieldOriginalTitle => 'అసలు శీర్షిక';

  @override
  String get adminMetadataFieldPremiereDate => 'ప్రీమియర్ తేదీ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'ముగింపు తేదీ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'ఉత్పత్తి సంవత్సరం';

  @override
  String get adminMetadataFieldOfficialRating => 'అధికారిక రేటింగ్';

  @override
  String get adminMetadataFieldCommunityRating => 'సంఘం రేటింగ్';

  @override
  String get adminMetadataFieldCriticRating => 'విమర్శకుల రేటింగ్';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'ట్యాగ్‌లైన్';

  @override
  String get adminMetadataFieldOverview => 'అవలోకనం';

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
  String get adminMetadataDisplayOrderTv => 'టీవీ';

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
  String get adminMetadataPersonKindAuthor => 'రచయిత';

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
  String get adminMetadataLockFieldName => 'పేరు';

  @override
  String get adminMetadataLockFieldOverview => 'అవలోకనం';

  @override
  String get adminMetadataLockFieldGenres => 'శైలులు';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'ప్రజలు';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'రన్‌టైమ్';

  @override
  String get adminMetadataLockFieldStudios => 'స్టూడియోలు';

  @override
  String get adminMetadataLockFieldTags => 'ట్యాగ్‌లు';

  @override
  String get adminMetadataGenres => 'శైలులు';

  @override
  String get adminMetadataTags => 'ట్యాగ్‌లు';

  @override
  String get adminMetadataStudios => 'స్టూడియోలు';

  @override
  String get adminMetadataPeople => 'ప్రజలు';

  @override
  String get adminMetadataAddGenre => 'శైలిని జోడించండి';

  @override
  String get adminMetadataAddTag => 'ట్యాగ్ జోడించండి';

  @override
  String get adminMetadataAddStudio => 'స్టూడియోని జోడించండి';

  @override
  String get adminMetadataAddPerson => 'వ్యక్తిని జోడించండి';

  @override
  String get adminMetadataEditPerson => 'వ్యక్తిని సవరించండి';

  @override
  String get adminMetadataRole => 'పాత్ర';

  @override
  String get adminMetadataImagePrimary => 'ప్రాథమిక';

  @override
  String get adminMetadataImageBackdrop => 'బ్యాక్‌డ్రాప్';

  @override
  String get adminMetadataImageLogo => 'లోగో';

  @override
  String get adminMetadataImageBanner => 'బ్యానర్';

  @override
  String get adminMetadataImageThumb => 'బొటనవేలు';

  @override
  String get adminMetadataProvider => 'ప్రొవైడర్';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType ఇమేజ్ అప్‌డేట్ చేయబడింది';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType ఇమేజ్ అప్‌లోడ్ చేయబడింది';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType ఇమేజ్ తొలగించబడింది';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'ఇమేజ్‌ను డౌన్‌లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'ఎంచుకున్న చిత్రాన్ని చదవడంలో విఫలమైంది';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'ఇమేజ్‌ను అప్‌లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType ఇమేజ్‌ను తొలగించండి';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'ఇది అంశం నుండి ప్రస్తుత చిత్రాన్ని తీసివేస్తుంది.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'ఇమేజ్‌ను తొలగించడం విఫలమైంది: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType ఇమేజ్‌ను ఎంచుకోండి';
  }

  @override
  String get adminMetadataUpload => 'అప్‌లోడ్ చేయండి';

  @override
  String get adminMetadataUpdate => 'నవీకరించు';

  @override
  String get adminMetadataRemoteImage => 'రిమోట్ చిత్రం';

  @override
  String get adminPluginsInstalled => 'ఇన్‌స్టాల్ చేయబడింది';

  @override
  String get adminPluginsCatalog => 'కేటలాగ్';

  @override
  String get adminPluginsActive => 'చురుకుగా';

  @override
  String get adminPluginsRestart => 'పునఃప్రారంభించండి';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults => 'మీ శోధనకు సరిపోలే ప్లగిన్‌లు లేవు';

  @override
  String get adminPluginsNoneInstalled => 'ప్లగిన్‌లు ఏవీ ఇన్‌స్టాల్ చేయబడలేదు';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'అప్‌డేట్ అందుబాటులో ఉంది: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'అప్‌డేట్ అందుబాటులో ఉంది';

  @override
  String get adminPluginsPendingRemoval =>
      'పునఃప్రారంభించిన తర్వాత తొలగింపు పెండింగ్‌లో ఉంది';

  @override
  String get adminPluginsChangesPending =>
      'పెండింగ్‌లో ఉన్న మార్పులు పునఃప్రారంభించబడ్డాయి';

  @override
  String get adminPluginsEnable => 'ప్రారంభించు';

  @override
  String get adminPluginsDisable => 'ఆపివేయి';

  @override
  String get adminPluginsInstallUpdate => 'నవీకరణను ఇన్‌స్టాల్ చేయండి';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'అప్‌డేట్‌ను ఇన్‌స్టాల్ చేయండి (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'మీ శోధనకు సరిపోలే ప్యాకేజీలు ఏవీ లేవు';

  @override
  String get adminPluginsCatalogEmpty => 'ప్యాకేజీలు అందుబాటులో లేవు';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ఇన్‌స్టాల్ అవుతోంది...';
  }

  @override
  String get adminPluginDetailExperimental => 'ప్రయోగాత్మక ఏకీకరణ';

  @override
  String get adminPluginDetailExperimentalContent =>
      'ప్లగిన్ సెట్టింగ్‌ల ఏకీకరణ ఇప్పటికీ ప్రయోగాత్మకంగా ఉంది. కొన్ని ఫీల్డ్‌లు లేదా లేఅవుట్‌లు ఇంకా సరిగ్గా రెండర్ కాకపోవచ్చు.';

  @override
  String get adminPluginDetailToggle404 =>
      'ప్లగిన్‌ని టోగుల్ చేయడంలో విఫలమైంది. సర్వర్ ఈ ప్లగ్ఇన్ సంస్కరణను కనుగొనలేకపోయింది. ప్లగిన్‌లను రిఫ్రెష్ చేయడానికి ప్రయత్నించండి, ఆపై మళ్లీ ప్రయత్నించండి.';

  @override
  String get adminPluginDetailToggleDioError =>
      'ప్లగిన్‌ని టోగుల్ చేయడంలో విఫలమైంది. వివరాల కోసం దయచేసి సర్వర్ లాగ్‌లను తనిఖీ చేయండి.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name సెట్టింగ్‌లు';
  }

  @override
  String get adminPluginDetailDetails => 'వివరాలు';

  @override
  String get adminPluginDetailDeveloper => 'డెవలపర్';

  @override
  String get adminPluginDetailRepository => 'రిపోజిటరీ';

  @override
  String get adminPluginDetailBundled => 'బండిల్ చేయబడింది';

  @override
  String get adminPluginDetailEnablePlugin => 'ప్లగిన్‌ని ప్రారంభించండి';

  @override
  String get adminPluginDetailRestartRequired =>
      'మార్పులు అమలులోకి రావడానికి సర్వర్ పునఃప్రారంభం అవసరం.';

  @override
  String get adminPluginDetailRemovalPending =>
      'సర్వర్ పునఃప్రారంభించిన తర్వాత ఈ ప్లగ్ఇన్ తీసివేయబడుతుంది.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'ఈ ప్లగ్ఇన్ తప్పుగా పని చేసింది మరియు సరిగ్గా పని చేయకపోవచ్చు.';

  @override
  String get adminPluginDetailNotSupported =>
      'ఈ ప్లగ్‌ఇన్‌కు ప్రస్తుత సర్వర్ వెర్షన్ మద్దతు లేదు.';

  @override
  String get adminPluginDetailSuperseded =>
      'ఈ ప్లగ్ఇన్ కొత్త వెర్షన్ ద్వారా భర్తీ చేయబడింది.';

  @override
  String adminReposLoadFailed(String error) {
    return 'రిపోజిటరీలను లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminReposRemoveTitle => 'రిపోజిటరీని తీసివేయండి';

  @override
  String adminReposRemoveConfirm(String name) {
    return '\"$name\"ని ఖచ్చితంగా తీసివేయాలా?';
  }

  @override
  String get adminReposRemove => 'తీసివేయండి';

  @override
  String adminReposSaveFailed(String error) {
    return 'రిపోజిటరీలను సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminReposEmpty => 'రిపోజిటరీలు ఏవీ కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get adminReposEmptySubtitle =>
      'అందుబాటులో ఉన్న ప్లగిన్‌లను బ్రౌజ్ చేయడానికి రిపోజిటరీని జోడించండి';

  @override
  String get adminReposUnnamed => '(పేరు లేనిది)';

  @override
  String get adminReposEditTitle => 'రిపోజిటరీని సవరించండి';

  @override
  String get adminReposAddTitle => 'రిపోజిటరీని జోడించండి';

  @override
  String get adminReposUrl => 'రిపోజిటరీ URL';

  @override
  String get adminReposNameHint => 'ఉదా Jellyfin స్థిరంగా';

  @override
  String get adminPluginSettingsInvalidUrl => 'చెల్లని URL';

  @override
  String get adminGeneralSettingsTitle => 'సాధారణ సెట్టింగులు';

  @override
  String get adminGeneralMetadataLanguage => 'ప్రాధాన్య మెటాడేటా భాష';

  @override
  String get adminGeneralMetadataLanguageHint => 'ఉదా en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'ప్రాధాన్య మెటాడేటా దేశం';

  @override
  String get adminGeneralMetadataCountryHint => 'ఉదా US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'లైబ్రరీ స్కాన్ కాన్కరెన్సీ';

  @override
  String get adminGeneralImageEncodingLimit =>
      'సమాంతర ఇమేజ్ ఎన్‌కోడింగ్ పరిమితి';

  @override
  String get adminUnknownError => 'తెలియని లోపం';

  @override
  String get adminBrowse => 'బ్రౌజ్ చేయండి';

  @override
  String get adminCloseBrowser => 'బ్రౌజర్‌ని మూసివేయండి';

  @override
  String get adminNetworkingTitle => 'నెట్వర్కింగ్';

  @override
  String get adminNetworkingRestartWarning =>
      'నెట్‌వర్కింగ్ సెట్టింగ్‌లకు మార్పులకు సర్వర్ పునఃప్రారంభం అవసరం కావచ్చు.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPSని ప్రారంభించండి';

  @override
  String get adminNetworkingAddressHint => 'ఉదా 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'తెలిసిన ప్రాక్సీలు';

  @override
  String get adminNetworkingProxyHint => 'ఉదా 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'వైట్‌లిస్ట్';

  @override
  String get adminNetworkingBlacklist => 'బ్లాక్లిస్ట్';

  @override
  String get adminNetworkingAddEntry => 'ఎంట్రీని జోడించండి';

  @override
  String get adminBrandingTitle => 'బ్రాండింగ్';

  @override
  String get adminBrandingLoginDisclaimer => 'లాగిన్ నిరాకరణ';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML లాగిన్ ఫారమ్ క్రింద ప్రదర్శించబడుతుంది';

  @override
  String get adminBrandingCustomCss => 'అనుకూల CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'వెబ్ ఇంటర్‌ఫేస్‌కు అనుకూల CSS వర్తింపజేయబడింది';

  @override
  String get adminBrandingEnableSplash => 'స్ప్లాష్ స్క్రీన్‌ని ప్రారంభించండి';

  @override
  String get adminBrandingSplashUpload => 'ఇమేజ్‌ను అప్‌లోడ్ చేయండి';

  @override
  String get adminBrandingSplashUploaded =>
      'స్ప్లాష్‌స్క్రీన్ అప్‌డేట్ చేయబడింది';

  @override
  String get adminBrandingSplashUploadFailed =>
      'స్ప్లాష్‌స్క్రీన్‌ను అప్‌లోడ్ చేయడం విఫలమైంది';

  @override
  String get adminBrandingSplashDeleted => 'స్ప్లాష్‌స్క్రీన్ తీసివేయబడింది';

  @override
  String get adminBrandingNoSplash => 'అనుకూల స్ప్లాష్‌స్క్రీన్ లేదు';

  @override
  String get adminPlaybackHwAccel => 'హార్డ్‌వేర్ త్వరణం';

  @override
  String get adminPlaybackHwAccelLabel => 'హార్డ్వేర్ త్వరణం';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'హార్డ్‌వేర్ ఎన్‌కోడింగ్‌ని ప్రారంభించండి';

  @override
  String get adminPlaybackQsvDevice => 'QSV పరికరం';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'మెరుగైన NVDEC డీకోడర్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'సిస్టమ్ నేటివ్ హార్డ్‌వేర్ డీకోడర్‌కు ప్రాధాన్యం ఇవ్వండి';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-బిట్ HEVC డీకోడింగ్';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-బిట్ VP9 డీకోడింగ్';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-బిట్ డీకోడింగ్';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-బిట్ డీకోడింగ్';

  @override
  String get adminPlaybackHwEncodingSection => 'హార్డ్‌వేర్ ఎన్‌కోడింగ్';

  @override
  String get adminPlaybackAllowHevcEncoding =>
      'HEVC ఎన్‌కోడింగ్‌ను అనుమతించండి';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 ఎన్‌కోడింగ్‌ను అనుమతించండి';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel లో-పవర్ H.264 ఎన్‌కోడర్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel లో-పవర్ HEVC ఎన్‌కోడర్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackToneMapping => 'టోన్ మ్యాపింగ్';

  @override
  String get adminPlaybackEnableTonemapping =>
      'టోన్ మ్యాపింగ్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP టోన్ మ్యాపింగ్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox టోన్ మ్యాపింగ్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'టోన్ మ్యాపింగ్ అల్గారిథమ్';

  @override
  String get adminPlaybackTonemappingMode => 'టోన్ మ్యాపింగ్ మోడ్';

  @override
  String get adminPlaybackTonemappingRange => 'టోన్ మ్యాపింగ్ పరిధి';

  @override
  String get adminPlaybackTonemappingDesat => 'టోన్ మ్యాపింగ్ డీశాచురేషన్';

  @override
  String get adminPlaybackTonemappingPeak => 'టోన్ మ్యాపింగ్ పీక్';

  @override
  String get adminPlaybackTonemappingParam => 'టోన్ మ్యాపింగ్ పరామితి';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP టోన్ మ్యాపింగ్ ప్రకాశం';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP టోన్ మ్యాపింగ్ కాంట్రాస్ట్';

  @override
  String get adminPlaybackEncoderPreset => 'ఎన్‌కోడర్ ప్రీసెట్';

  @override
  String get adminPlaybackH264Crf => 'H.264 ఎన్‌కోడింగ్ CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) ఎన్‌కోడింగ్ CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'డీఇంటర్‌లేస్ పద్ధతి';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'డీఇంటర్‌లేస్ చేసేటప్పుడు ఫ్రేమ్ రేట్‌ను రెట్టింపు చేయండి';

  @override
  String get adminPlaybackAudioSection => 'ఆడియో';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'ఆడియో VBR ఎన్‌కోడింగ్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackDownmixBoost => 'ఆడియో డౌన్‌మిక్స్ బూస్ట్';

  @override
  String get adminPlaybackDownmixAlgorithm => 'స్టీరియో డౌన్‌మిక్స్ అల్గారిథమ్';

  @override
  String get adminPlaybackMaxMuxingQueue => 'గరిష్ఠ మక్సింగ్ క్యూ పరిమాణం';

  @override
  String get adminPlaybackAutoOption => 'ఆటో';

  @override
  String get adminPlaybackEncoding => 'ఎన్కోడింగ్';

  @override
  String get adminPlaybackEncodingThreads => 'ఎన్‌కోడింగ్ థ్రెడ్‌లు';

  @override
  String get adminPlaybackFallbackFont => 'ఫాల్‌బ్యాక్ ఫాంట్‌ను ప్రారంభించండి';

  @override
  String get adminPlaybackFallbackFontPath => 'ఫాల్‌బ్యాక్ ఫాంట్ మార్గం';

  @override
  String get adminPlaybackStreaming => 'స్ట్రీమింగ్';

  @override
  String get adminResumeVideo => 'వీడియో';

  @override
  String get adminResumeAudiobooks => 'ఆడియోబుక్స్';

  @override
  String get adminStreamingBitrateLimit =>
      'రిమోట్ క్లయింట్ బిట్రేట్ పరిమితి (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'అపరిమిత కోసం ఖాళీగా లేదా 0ని వదిలివేయండి';

  @override
  String get adminTrickplayHwAccel => 'హార్డ్‌వేర్ త్వరణాన్ని ప్రారంభించండి';

  @override
  String get adminTrickplayHwEncoding =>
      'హార్డ్‌వేర్ ఎన్‌కోడింగ్‌ని ప్రారంభించండి';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'కీ ఫ్రేమ్ మాత్రమే సంగ్రహణను ప్రారంభించండి';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'వేగంగా కానీ తక్కువ ఖచ్చితత్వం';

  @override
  String get adminTrickplayNonBlocking => 'నాన్-బ్లాకింగ్';

  @override
  String get adminTrickplayBlocking => 'నిరోధించడం';

  @override
  String get adminTrickplayPriorityHigh => 'అధిక';

  @override
  String get adminTrickplayPriorityAboveNormal => 'సాధారణం కంటే ఎక్కువ';

  @override
  String get adminTrickplayPriorityNormal => 'సాధారణ';

  @override
  String get adminTrickplayPriorityBelowNormal => 'సాధారణం క్రింద';

  @override
  String get adminTrickplayPriorityIdle => 'పనిలేకుండా';

  @override
  String get adminTrickplayImageSettings => 'చిత్రం సెట్టింగ్‌లు';

  @override
  String get adminTrickplayInterval => 'విరామం (మిసె)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'ఫ్రేమ్‌లను ఎంత తరచుగా సంగ్రహించాలి';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'కామాతో వేరు చేయబడిన పిక్సెల్ వెడల్పులు (ఉదా. 320)';

  @override
  String get adminTrickplayQuality => 'నాణ్యత';

  @override
  String get adminTrickplayQScale => 'నాణ్యత స్థాయి';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'తక్కువ విలువలు = మెరుగైన నాణ్యత, పెద్ద ఫైల్‌లు';

  @override
  String get adminTrickplayJpegQuality => 'JPEG నాణ్యత';

  @override
  String get adminTrickplayProcessing => 'ప్రాసెసింగ్';

  @override
  String get adminTasksEmpty => 'షెడ్యూల్ చేయబడిన టాస్క్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String get adminTasksNoFilterMatch =>
      'ప్రస్తుత ఫిల్టర్‌తో టాస్క్‌లు ఏవీ సరిపోలలేదు';

  @override
  String get adminTaskCancelling => 'రద్దు చేస్తోంది...';

  @override
  String get adminTaskRunning => 'నడుస్తోంది...';

  @override
  String get adminTaskNeverRun => 'ఎప్పుడూ పరుగెత్తకండి';

  @override
  String get adminTaskStop => 'ఆపండి';

  @override
  String get adminRunningTasks => 'నడుస్తున్న టాస్క్‌లు';

  @override
  String get adminTaskRun => 'పరుగు';

  @override
  String get adminTaskDetailLastExecution => 'చివరి అమలు';

  @override
  String get adminTaskDetailStarted => 'ప్రారంభించారు';

  @override
  String get adminTaskDetailEnded => 'ముగిసింది';

  @override
  String get adminTaskDetailDuration => 'వ్యవధి';

  @override
  String get adminTaskDetailErrorLabel => 'లోపం:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'ప్రతిరోజూ $timeకి';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ప్రతి $day $timeకి';
  }

  @override
  String get adminTaskTriggerStartup => 'అప్లికేషన్ ప్రారంభంలో';

  @override
  String get adminTaskTriggerTypeDaily => 'రోజువారీ';

  @override
  String get adminTaskTriggerTypeWeekly => 'వారానికోసారి';

  @override
  String get adminTaskTriggerTypeInterval => 'ఒక విరామంలో';

  @override
  String get adminTaskTriggerIntervalLabel => 'ఇంటర్వెల్';

  @override
  String get adminTaskTriggerEveryHour => 'ప్రతి గంట';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count గంటలు',
      one: '1 గంట',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'సమయం';

  @override
  String get adminActivityJustNow => 'ఇప్పుడే';

  @override
  String get adminActivityLastHour => 'చివరి గంట';

  @override
  String get adminActivityToday => 'ఈరోజు';

  @override
  String get adminActivityYesterday => 'నిన్న';

  @override
  String get adminActivityOlder => 'పాతది';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysరో క్రితం';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursగం క్రితం';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesని క్రితం';
  }

  @override
  String get adminActivityNow => 'ఇప్పుడు';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesని';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursగం';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysరో';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'సీక్ ప్రివ్యూ థంబ్‌నెయిల్‌ల కోసం Trickplay ఇమేజ్ ఉత్పత్తిని కాన్ఫిగర్ చేయండి.';

  @override
  String get adminNetworkingPublicHttpsPort => 'పబ్లిక్ HTTPS పోర్ట్';

  @override
  String get adminNetworkingBaseUrl => 'బేస్ URL';

  @override
  String get adminNetworkingBaseUrlHint => 'ఉదా. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'పబ్లిక్ HTTP పోర్ట్';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS అవసరం';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'అన్ని రిమోట్ అభ్యర్థనలను HTTPSకి రీడైరెక్ట్ చేస్తుంది. సర్వర్‌కు చెల్లుబాటు అయ్యే సర్టిఫికేట్ లేకపోతే ప్రభావం ఉండదు.';

  @override
  String get adminNetworkingCertPassword => 'సర్టిఫికేట్ పాస్‌వర్డ్';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4ను ప్రారంభించండి';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6ను ప్రారంభించండి';

  @override
  String get adminNetworkingLocalSubnets => 'LAN నెట్‌వర్క్‌లు';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'రిమోట్ IP ఫిల్టర్';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API పరికరం';

  @override
  String get adminPlaybackAutomatic => '0 = ఆటోమేటిక్';

  @override
  String get adminPlaybackTranscodeTempPath => 'ట్రాన్స్‌కోడింగ్ టెంప్ పాత్';

  @override
  String get adminPlaybackSegmentDeletion => 'సెగ్మెంట్ తొలగింపును అనుమతించండి';

  @override
  String get adminPlaybackSegmentKeep => 'సెగ్మెంట్ కీప్ (సెకన్లు)';

  @override
  String get adminPlaybackThrottleBuffering => 'థొరెటల్ బఫరింగ్';

  @override
  String get adminPlaybackThrottleDelay => 'థ్రొటిల్ ఆలస్యం (సెకన్లు)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'వెంటనే సబ్‌టైటిల్ వెలికితీతను అనుమతించండి';

  @override
  String get adminResumeMinPct => 'కనిష్ట రెజ్యూమ్ శాతం';

  @override
  String get adminResumeMinPctSubtitle =>
      'ప్రోగ్రెస్‌ని ఆదా చేయడానికి ఈ శాతాన్ని దాటి కంటెంట్ ప్లే చేయాలి';

  @override
  String get adminResumeMaxPct => 'గరిష్ట రెజ్యూమ్ శాతం';

  @override
  String get adminResumeMaxPctSubtitle =>
      'ఈ శాతం తర్వాత కంటెంట్ పూర్తిగా ప్లే చేయబడినట్లు పరిగణించబడుతుంది';

  @override
  String get adminResumeMinDuration => 'కనీస రెజ్యూమ్ వ్యవధి (సెకన్లు)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'దీని కంటే చిన్న వస్తువులు పునఃప్రారంభించబడవు';

  @override
  String get adminTrickplayScanBehavior => 'ప్రవర్తనను స్కాన్ చేయండి';

  @override
  String get adminTrickplayProcessPriority => 'ప్రాసెస్ ప్రాధాన్యత';

  @override
  String get adminTrickplayTileWidth => 'టైల్ వెడల్పు';

  @override
  String get adminTrickplayTileHeight => 'టైల్ ఎత్తు';

  @override
  String get adminTrickplayProcessThreads => 'థ్రెడ్లను ప్రాసెస్ చేయండి';

  @override
  String get adminTrickplayWidthResolutions => 'వెడల్పు తీర్మానాలు';

  @override
  String get adminMetadataDefault => 'డిఫాల్ట్';

  @override
  String get adminMetadataContentTypeUpdated => 'కంటెంట్ రకం నవీకరించబడింది';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'కంటెంట్ రకాన్ని అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'స్లో రెస్పాన్స్ థ్రెషోల్డ్ (మిసె)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'నెమ్మది ప్రతిస్పందన హెచ్చరికలను ప్రారంభించండి';

  @override
  String get adminGeneralQuickConnect => 'Quick Connectను ప్రారంభించండి';

  @override
  String get adminGeneralSectionServer => 'సర్వర్';

  @override
  String get adminGeneralSectionMetadata => 'మెటాడేటా';

  @override
  String get adminGeneralSectionPaths => 'పాత్‌లు';

  @override
  String get adminGeneralSectionPerformance => 'పనితీరు';

  @override
  String get adminGeneralCachePath => 'కాష్ మార్గం';

  @override
  String get adminGeneralMetadataPath => 'మెటాడేటా మార్గం';

  @override
  String get adminGeneralServerName => 'సర్వర్ పేరు';

  @override
  String get adminGeneralDisplayLanguage => 'ప్రాధాన్య డిస్‌ప్లే భాష';

  @override
  String get adminSettingsLoadFailed => 'సెట్టింగ్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'మ్యాపింగ్‌లను అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'సమయ పరిమితి: $duration';
  }

  @override
  String get folders => 'ఫోల్డర్లు';

  @override
  String get libraries => 'లైబ్రరీలు';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay నిలిపివేయబడింది';

  @override
  String get syncPlayDisabledMessage =>
      'సమకాలీకరించబడిన ప్లేబ్యాక్‌ని ఉపయోగించడానికి సెట్టింగ్‌లలో SyncPlayని ప్రారంభించండి.';

  @override
  String get syncPlayServerUnsupportedTitle => 'సర్వర్‌కు మద్దతు లేదు';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlayకి Jellyfin సర్వర్ అవసరం. ప్రస్తుత సర్వర్ దీనికి మద్దతు ఇవ్వదు.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay గ్రూప్';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay సమూహం';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# పాల్గొనేవారు',
      one: '# పాల్గొనేవారు',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'వేచి ఉండడాన్ని విస్మరించండి';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'ఈ పరికరం బఫర్ అవుతున్నప్పుడు సమూహాన్ని పట్టుకోవద్దు';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'నెమ్మదిగా సభ్యుల కోసం వేచి ఉండకుండా స్థానికంగా కొనసాగించండి';

  @override
  String get syncPlayRepeat => 'పునరావృతం చేయండి';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'ఒకటి';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'షఫుల్ చేయబడింది';

  @override
  String get syncPlayShuffleModeSorted => 'క్రమబద్ధీకరించబడింది';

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
      'ప్రస్తుత ప్లేబ్యాక్ క్యూను సమకాలీకరించండి';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'సమూహ క్యూను స్థానికంగా ప్లే చేస్తున్న వాటితో భర్తీ చేయండి';

  @override
  String get syncPlayLeaveGroup => 'సమూహం నుండి నిష్క్రమించండి';

  @override
  String get syncPlayGroupQueue => 'సమూహం క్యూ';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'అంశం $index';
  }

  @override
  String get syncPlayPlayNow => 'ఇప్పుడే ఆడండి';

  @override
  String get syncPlayCreateNewGroup => 'కొత్త సమూహాన్ని సృష్టించండి';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'సమూహం పేరు';

  @override
  String get syncPlayDefaultGroupName => 'నా SyncPlay సమూహం';

  @override
  String get syncPlayCreateGroup => 'సమూహాన్ని సృష్టించండి';

  @override
  String get syncPlayAvailableGroups => 'అందుబాటులో ఉన్న సమూహాలు';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'సమూహాలు అందుబాటులో లేవు';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay సమూహంలో చేరాలా?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay సమూహంలో చేరడం వలన మీ ప్రస్తుత ప్లేబ్యాక్ క్యూను భర్తీ చేయవచ్చు. కొనసాగించాలా?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'చేరండి';

  @override
  String get syncPlayStateIdle => 'పనిలేకుండా';

  @override
  String get syncPlayStateWaiting => 'వేచి ఉంది';

  @override
  String get syncPlayStatePaused => 'పాజ్ చేయబడింది';

  @override
  String get syncPlayStatePlaying => 'ఆడుతున్నారు';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay గ్రూప్‌లో చేరారు';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay గ్రూప్ నుండి నిష్క్రమించారు';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay యాక్సెస్ నిరాకరించబడింది';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ఈ SyncPlay సమూహంలోని ఒకటి లేదా అంతకంటే ఎక్కువ అంశాలకు మీకు యాక్సెస్ లేదు. లైబ్రరీ అనుమతులను ధృవీకరించమని లేదా వేరొక వరుసను ఎంచుకోమని గుంపు యజమానిని అడగండి.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupNameకి ప్లేబ్యాక్‌ను సింక్ చేస్తోంది';
  }

  @override
  String get voiceSearchUnavailable => 'వాయిస్ శోధన అందుబాటులో లేదు.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision డైరెక్ట్ ప్లే విఫలమైంది';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'ఈ Dolby Vision స్ట్రీమ్ కోసం డైరెక్ట్ ప్లే ప్రారంభించడంలో విఫలమైంది. సర్వర్ ట్రాన్స్‌కోడ్‌ని ఉపయోగించి మళ్లీ ప్రయత్నించాలా?';

  @override
  String get retryWithTranscode => 'ట్రాన్స్‌కోడ్‌తో మళ్లీ ప్రయత్నించండి';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision మద్దతు లేదు';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'ఈ పరికరం నేరుగా Dolby Vision కంటెంట్‌ని డీకోడ్ చేయలేదు. HDR10 ఫాల్‌బ్యాక్‌ని ఉపయోగించండి లేదా సర్వర్ ట్రాన్స్‌కోడింగ్‌ను అభ్యర్థించండి.';

  @override
  String get rememberMyChoice => 'నా ఎంపికను గుర్తుంచుకో';

  @override
  String get playHdr10Fallback => 'HDR10 ఫాల్‌బ్యాక్‌ని ప్లే చేయండి';

  @override
  String get requestTranscode => 'ట్రాన్స్‌కోడ్‌ని అభ్యర్థించండి';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# వరుసలు కనుగొనబడ్డాయి',
      one: '# వరుస కనుగొనబడింది',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'అన్నీ చూడండి';

  @override
  String get noItems => 'అంశాలు లేవు';

  @override
  String get switchUser => 'వినియోగదారుని మార్చండి';

  @override
  String get remoteControl => 'రిమోట్ కంట్రోల్';

  @override
  String get mediaBarLoading => 'మీడియా బార్ లోడ్ అవుతోంది...';

  @override
  String get mediaBarError => 'మీడియా బార్ లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get offlineServerUnavailable =>
      'ఇంటర్నెట్‌కి కనెక్ట్ చేయబడింది, కానీ ప్రస్తుత సర్వర్ అందుబాటులో లేదు.';

  @override
  String get offlineNoInternet =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు. డౌన్‌లోడ్ చేసిన కంటెంట్ మాత్రమే అందుబాటులో ఉంది.';

  @override
  String get offlineFileNotAvailable => 'ఫైల్ అందుబాటులో లేదు';

  @override
  String get offlineSwitchServer => 'సర్వర్ మారండి';

  @override
  String get offlineSavedMedia => 'సేవ్ చేయబడిన మీడియా';

  @override
  String get offlineBannerTitle => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get offlineBannerSubtitle => 'మీ డౌన్‌లోడ్‌లను చూపుతోంది';

  @override
  String get serverUnreachableBannerTitle => 'మీ సర్వర్‌ను చేరుకోలేకపోతోంది';

  @override
  String get serverUnreachableBannerSubtitle =>
      'అది తిరిగి వచ్చే వరకు డౌన్‌లోడ్‌ల నుండి ప్లే చేస్తోంది';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'రిమోట్ ప్లేబ్యాక్';

  @override
  String castControlFailed(String error) {
    return 'కాస్ట్ నియంత్రణ విఫలమైంది: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind నియంత్రణలు';
  }

  @override
  String get castDeviceVolume => 'పరికర వాల్యూమ్';

  @override
  String get castVolumeUnavailable => 'అందుబాటులో లేదు';

  @override
  String castStopKind(String kind) {
    return '$kindని ఆపండి';
  }

  @override
  String get audioLabel => 'ఆడియో';

  @override
  String get subtitlesLabel => 'ఉపశీర్షికలు';

  @override
  String get pinConfirmTitle => 'PINని నిర్ధారించండి';

  @override
  String get pinSetTitle => 'PINని సెట్ చేయండి';

  @override
  String get pinEnterTitle => 'PINని నమోదు చేయండి';

  @override
  String get pinReenterToConfirm =>
      'నిర్ధారించడానికి మీ PINని మళ్లీ నమోదు చేయండి';

  @override
  String pinEnterNDigit(int length) {
    return '$length-అంకెల PINను నమోదు చేయండి';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'మీ $length-అంకెల PINను నమోదు చేయండి';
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
  String get pinIncorrect => 'తప్పు పిన్';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'పిన్‌లు సరిపోలడం లేదు';

  @override
  String get pinForgot => 'పిన్ మర్చిపోయారా?';

  @override
  String get pinClear => 'క్లియర్ చేయండి';

  @override
  String get pinBackspace => 'బ్యాక్‌స్పేస్';

  @override
  String get quickConnectAuthorized =>
      'Quick Connect అభ్యర్థన అధీకృతం చేయబడింది.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect కోడ్ చెల్లదు లేదా గడువు ముగిసింది.';

  @override
  String get quickConnectNotSupported =>
      'ఈ సర్వర్‌లో Quick Connectకు మద్దతు లేదు.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect కోడ్‌ను అధీకృతం చేయడం విఫలమైంది.';

  @override
  String get quickConnectDisabled =>
      'ఈ సర్వర్‌లో Quick Connect నిలిపివేయబడింది.';

  @override
  String get quickConnectForbidden =>
      'మీ ఖాతా ఈ Quick Connect అభ్యర్థనను అధీకృతం చేయలేదు.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect కోడ్ కనుగొనబడలేదు. కొత్త కోడ్‌ను ప్రయత్నించండి.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect విఫలమైంది: $message';
  }

  @override
  String get quickConnectEnterCode => 'కోడ్‌ని నమోదు చేయండి';

  @override
  String get quickConnectAuthorize => 'అధికారం ఇవ్వండి';

  @override
  String remoteCommandFailed(String error) {
    return 'కమాండ్ విఫలమైంది: $error';
  }

  @override
  String get remoteControlTitle => 'రిమోట్ కంట్రోల్';

  @override
  String get remoteFailedToLoadSessions => 'సెషన్‌లను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get remoteNoSessions => 'నియంత్రించదగిన సెషన్‌లు లేవు';

  @override
  String get remoteStartPlayback => 'మరొక పరికరంలో ప్లేబ్యాక్ ప్రారంభించండి';

  @override
  String get unknownUser => 'తెలియదు';

  @override
  String get unknownItem => 'తెలియదు';

  @override
  String get remoteNothingPlaying => 'ఈ సెషన్‌లో ఏదీ ప్లే కావడం లేదు';

  @override
  String get castingStarted => 'ఎంచుకున్న పరికరంలో ప్రసారం ప్రారంభించబడింది';

  @override
  String castingFailed(String error) {
    return 'కాస్టింగ్‌ను ప్రారంభించడం విఫలమైంది: $error';
  }

  @override
  String get noRemoteDevices => 'రిమోట్ ప్లేబ్యాక్ పరికరాలు అందుబాటులో లేవు.';

  @override
  String get noRemoteDevicesIos =>
      'రిమోట్ ప్లేబ్యాక్ పరికరాలు అందుబాటులో లేవు.\n\niOSలో, సిమ్యులేటర్‌లో AirPlay లక్ష్యాలు అందుబాటులో ఉండకపోవచ్చు.';

  @override
  String get trackActionPlayNext => 'తదుపరి ప్లే చేయండి';

  @override
  String get trackActionViewDetails => 'వివరాలను వీక్షించండి';

  @override
  String get trackActionAddToQueue => 'క్యూకి జోడించండి';

  @override
  String get trackActionAddToPlaylist => 'ప్లేజాబితాకు జోడించండి';

  @override
  String get trackActionCancelDownload => 'డౌన్‌లోడ్ రద్దు చేయండి';

  @override
  String get trackActionDeleteFromPlaylist => 'ప్లేజాబితా నుండి తొలగించండి';

  @override
  String get trackActionMoveUp => 'పైకి తరలించు';

  @override
  String get trackActionMoveDown => 'క్రిందికి తరలించు';

  @override
  String get trackActionRemoveFromFavorites => 'ఇష్టమైన వాటి నుండి తీసివేయండి';

  @override
  String get trackActionAddToFavorites => 'ఇష్టమైన వాటికి జోడించండి';

  @override
  String get trackActionGoToAlbum => 'ఆల్బమ్‌కి వెళ్లండి';

  @override
  String get trackActionGoToArtist => 'ఆర్టిస్ట్‌కి వెళ్లండి';

  @override
  String trackActionDownloading(String name) {
    return '$name డౌన్‌లోడ్ అవుతోంది...';
  }

  @override
  String get trackActionDeletedFile => 'డౌన్‌లోడ్ చేసిన ఫైల్ తొలగించబడింది';

  @override
  String get trackActionDeleteFileFailed =>
      'డౌన్‌లోడ్ చేసిన ఫైల్‌ను తొలగించడం సాధ్యపడలేదు';

  @override
  String get shuffleBy => 'షఫుల్ ద్వారా';

  @override
  String get shuffleLibrary => 'లైబ్రరీ';

  @override
  String get shuffleGenre => 'శైలి';

  @override
  String get posterDisplayTitle => 'ప్రదర్శించు';

  @override
  String get posterImageType => 'చిత్రం రకం';

  @override
  String get imageTypePoster => 'పోస్టర్';

  @override
  String get imageTypeThumbnail => 'సూక్ష్మచిత్రం';

  @override
  String get imageTypeBanner => 'బ్యానర్';

  @override
  String get playlistAddFailed => 'ప్లేజాబితాకు జోడించడంలో విఫలమైంది';

  @override
  String get playlistCreateFailed => 'ప్లేజాబితాను సృష్టించడం విఫలమైంది';

  @override
  String get playlistNew => 'కొత్త ప్లేజాబితా';

  @override
  String get playlistCreate => 'సృష్టించు';

  @override
  String get playlistCreateNew => 'కొత్త ప్లేజాబితాని సృష్టించండి';

  @override
  String get playlistNoneFound => 'ప్లేజాబితాలు ఏవీ కనుగొనబడలేదు';

  @override
  String get addToPlaylist => 'ప్లేజాబితాకు జోడించండి';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'సాహిత్యం అందుబాటులో లేదు';

  @override
  String get upNext => 'తదుపరి';

  @override
  String get playNext => 'తదుపరి ప్లే చేయండి';

  @override
  String get stillWatchingContent =>
      'ప్లేబ్యాక్ పాజ్ చేయబడింది. మీరు ఇంకా చూస్తున్నారా?';

  @override
  String get stillWatchingStop => 'ఆపండి';

  @override
  String get stillWatchingContinue => 'కొనసాగించు';

  @override
  String skipSegment(String segment) {
    return '$segmentను దాటవేయండి';
  }

  @override
  String get liveTv => 'ప్రత్యక్ష TV';

  @override
  String get continueWatchingAndNextUp => 'చూడటం కొనసాగించు & తదుపరి';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total డౌన్‌లోడ్ అవుతోంది — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName డౌన్‌లోడ్ అవుతోంది';
  }

  @override
  String get nextEpisode => 'తదుపరి ఎపిసోడ్';

  @override
  String get moreFromThisSeason => 'ఈ సీజన్ నుండి మరిన్ని';

  @override
  String get playerTooltipPlaybackSpeed => 'ప్లేబ్యాక్ వేగం';

  @override
  String get playerTooltipCastControls => 'తారాగణం నియంత్రణలు';

  @override
  String get playerTooltipPlaybackQuality => 'బిట్రేట్';

  @override
  String get playerTooltipEnterFullscreen =>
      'పూర్తి స్క్రీన్‌లోకి ప్రవేశించండి';

  @override
  String get playerTooltipExitFullscreen =>
      'పూర్తి స్క్రీన్ నుండి నిష్క్రమించండి';

  @override
  String get playerTooltipFloatOnTop => 'పైన తేలుతుంది';

  @override
  String get playerTooltipExitFloatOnTop => 'పైన ఫ్లోట్‌ను నిలిపివేయండి';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'ప్రకృతి దృశ్యాన్ని లాక్ చేయండి';

  @override
  String get playerTooltipUnlockOrientation => 'భ్రమణాన్ని అనుమతించండి';

  @override
  String get playerTooltipPrevious => 'మునుపటి';

  @override
  String get playerTooltipSeekBack => 'వెనక్కు వెతకండి';

  @override
  String get playerTooltipSeekForward => 'ముందుకు వెతుకుము';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'వీక్షించినట్లు గుర్తు పెట్టండి';

  @override
  String get contextMenuMarkUnwatched => 'చూడనివిగా గుర్తించండి';

  @override
  String get contextMenuAddToFavorites => 'ఇష్టమైన వాటికి జోడించండి';

  @override
  String get contextMenuRemoveFromFavorites => 'ఇష్టమైన వాటి నుండి తీసివేయండి';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'సిరీస్‌కి వెళ్లండి';

  @override
  String get contextMenuHideFromContinueWatching =>
      'చూడటం కొనసాగించండి నుండి దాచండి';

  @override
  String get contextMenuHideFromNextUp => 'తదుపరి నుండి దాచండి';

  @override
  String get contextMenuAddToCollection => 'సేకరణకు జోడించండి';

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
      'సర్వర్ అడ్మినిస్ట్రేషన్ ప్యానెల్‌ను యాక్సెస్ చేయండి';

  @override
  String get settingsDynamicContent => 'డైనమిక్ కంటెంట్';

  @override
  String get settingsDynamicContentSubtitle =>
      'మీడియా బార్ మరియు విజువల్ ఓవర్‌లేలు';

  @override
  String get settingsAboutSubtitle =>
      'యాప్ వెర్షన్, చట్టపరమైన సమాచారం మరియు క్రెడిట్‌లు';

  @override
  String get settingsSortServersBy => 'సర్వర్‌లను క్రమబద్ధీకరించండి';

  @override
  String get settingsLastUsed => 'చివరిగా ఉపయోగించబడింది';

  @override
  String get settingsAlphabetical => 'అక్షరక్రమం';

  @override
  String get settingsAllowSelfSignedCerts =>
      'సెల్ఫ్-సైన్డ్ సర్టిఫికేట్‌లను అనుమతించండి';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'సెల్ఫ్-సైన్డ్ లేదా ప్రైవేట్-CA TLS సర్టిఫికేట్‌లను ఉపయోగించే సర్వర్‌లను విశ్వసించండి. మీరు నియంత్రించే సర్వర్‌లకు మాత్రమే ప్రారంభించండి. ఇది అన్ని కనెక్షన్‌లకు సర్టిఫికేట్ ధ్రువీకరణను నిలిపివేస్తుంది.';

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
  String get settingsHomePage => 'హోమ్ పేజీ';

  @override
  String get settingsTwentyFourHourClock => '24-గంటల గడియారం';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'గడియారం ఎక్కడ చూపబడుతుందో అక్కడ 24-గంటల సమయ ఫార్మాటింగ్‌ని ఉపయోగించండి';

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
      'నావిగేషన్ బార్‌లో షఫుల్ బటన్‌ను చూపండి';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'నావిగేషన్ బార్‌లో కళా ప్రక్రియల బటన్‌ను చూపండి';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'నావిగేషన్ బార్‌లో ఇష్టమైనవి బటన్‌ను చూపండి';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'నావిగేషన్ బార్‌లో లైబ్రరీల బటన్‌ను చూపండి';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'నావిగేషన్ బార్‌లో Seerr బటన్‌ను చూపించండి';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'టాప్ నావిగేషన్ బార్‌లో టెక్స్ట్ లేబుల్‌లను ఎల్లప్పుడూ చూపించండి';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'లైబ్రరీకి హోమ్ పేజీ విజిబిలిటీని టోగుల్ చేయండి. మార్పులు అమలులోకి రావడానికి Moonfinని పునఃప్రారంభించండి.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'మీడియా బార్ & స్థానిక ప్రివ్యూలు';

  @override
  String get settingsVisualOverlays => 'విజువల్ ఓవర్లేస్';

  @override
  String get settingsSeasonalSurprise => 'కాలానుగుణ ఆశ్చర్యం';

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
  String get emulatorCoreDownloading => 'డౌన్‌లోడ్ చేస్తోంది';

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
  String get settingsHigh => 'అధిక';

  @override
  String get settingsLow => 'తక్కువ';

  @override
  String get settingsCustomPath => 'అనుకూల మార్గం';

  @override
  String get settingsEnterDownloadFolderPath =>
      'డౌన్‌లోడ్ ఫోల్డర్ మార్గాన్ని నమోదు చేయండి';

  @override
  String get settingsConcurrentDownloads => 'ఏకకాల డౌన్‌లోడ్‌లు';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'ఒకేసారి డౌన్‌లోడ్ చేయడానికి గరిష్ట సంఖ్యలో ఐటెమ్‌లు.';

  @override
  String get settingsAppInfo => 'యాప్ సమాచారం';

  @override
  String get settingsReportAnIssue => 'ఒక సమస్యను నివేదించండి';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHubలో ఇష్యూ ట్రాకర్‌ని తెరవండి';

  @override
  String get settingsJoinDiscord => 'Discordలో చేరండి';

  @override
  String get settingsJoinDiscordSubtitle => 'సంఘంతో చాట్ చేయండి';

  @override
  String get settingsJoinTheDiscord => 'Discordలో చేరండి';

  @override
  String get settingsSupportMoonfin => 'మద్దతు Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'డెవలపర్‌కు ఒక కాఫీని దానం చేయండి';

  @override
  String get settingsLegal => 'చట్టపరమైన';

  @override
  String get settingsLicenses => 'లైసెన్స్‌లు';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'ఓపెన్ సోర్స్ లైసెన్స్ నోటీసులు';

  @override
  String get settingsPrivacyPolicy => 'గోప్యతా విధానం';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin మీ డేటాను ఎలా నిర్వహిస్తుంది';

  @override
  String get settingsCheckForUpdates => 'నవీకరణల కోసం తనిఖీ చేయండి';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'తాజా Moonfin విడుదల కోసం తనిఖీ చేయండి';

  @override
  String get settingsBoth => 'రెండూ';

  @override
  String get settingsShuffleContentTypeFilter => 'షఫుల్ కంటెంట్ టైప్ ఫిల్టర్';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ఆడియో ట్రాక్‌లు, ప్రాసెసింగ్ మరియు పాస్‌త్రూ ఎంపికలు';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'స్వయంచాలక ప్లేబ్యాక్ మరియు సీక్వెన్సింగ్';

  @override
  String get settingsSyncplaySubtitle =>
      'సమూహ సెషన్‌ల కోసం సింక్రొనైజేషన్ లాజిక్';

  @override
  String get settingsSkipIntrosAndOutros =>
      'పరిచయాలు మరియు అవుట్‌రోలను దాటవేయాలా?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'మీడియా సెగ్మెంట్ కౌంట్‌డౌన్';

  @override
  String get settingsProgressBar => 'ప్రోగ్రెస్ బార్';

  @override
  String get settingsTimer => 'టైమర్';

  @override
  String get settingsNone => 'ఏదీ లేదు';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'ప్రాంప్ట్ యూజర్';

  @override
  String get settingsSkip => 'దాటవేయి';

  @override
  String get settingsDoNothing => 'ఏమీ చేయవద్దు';

  @override
  String get settingsMaxBitrateDescription =>
      'స్ట్రీమింగ్ బిట్‌రేట్‌ను క్యాప్ చేయండి. ఈ థ్రెషోల్డ్ పైన ఉన్న కంటెంట్ సరిపోయేలా ట్రాన్స్‌కోడ్ చేయబడుతుంది.';

  @override
  String get settingsMaxResolutionDescription =>
      'ప్లేయర్ అభ్యర్థించే గరిష్ట రిజల్యూషన్‌ను పరిమితం చేయండి. అధిక-రిజల్యూషన్ కంటెంట్ ట్రాన్స్‌కోడ్ డౌన్ చేయబడుతుంది.';

  @override
  String get settingsPlayerZoomDescription =>
      'స్క్రీన్‌కు సరిపోయేలా వీడియోను ఎలా స్కేల్ చేయాలి.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'ప్లేబ్యాక్ ఇంజిన్ (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV పరికరాలలో డిఫాల్ట్ ప్లేబ్యాక్ ఇంజిన్‌ను ఎంచుకోండి. తదుపరి ప్లేబ్యాక్ సెషన్‌కు మార్పులు వర్తిస్తాయి.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (సిఫార్సు చేయబడింది)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (లెగసీ)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision ఫాల్‌బ్యాక్';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision డీకోడింగ్ లేకుండా పరికరాలలో Dolby Vision శీర్షికల కోసం ప్రవర్తన.';

  @override
  String get settingsAskEachTime => 'ప్రతిసారీ అడగండి';

  @override
  String get settingsPreferHdr10Fallback =>
      'HDR10 ఫాల్‌బ్యాక్‌కు ప్రాధాన్యత ఇవ్వండి';

  @override
  String get settingsPreferServerTranscode =>
      'సర్వర్ ట్రాన్స్‌కోడ్‌కు ప్రాధాన్యత ఇవ్వండి';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision ప్రొఫైల్ 7 డైరెక్ట్ ప్లే';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision ప్రొఫైల్ 7 మెరుగుదల-లేయర్ స్ట్రీమ్‌లు డైరెక్ట్ ప్లే చేయాలా వద్దా అనేది నియంత్రిస్తుంది.';

  @override
  String get settingsAutoAftkrtEnabled => 'ఆటో';

  @override
  String get settingsEnabledOnThisDevice => 'ప్రారంభించబడింది';

  @override
  String get settingsDisabledPreferTranscode => 'ఆఫ్';

  @override
  String get settingsResumeRewindDescription =>
      'ప్లేబ్యాక్‌ని పునఃప్రారంభిస్తున్నప్పుడు (చూడడం కొనసాగించు లేదా మీడియా ఐటెమ్ పేజీ నుండి), ఎన్ని సెకన్లు రీవైండ్ చేయాలి?';

  @override
  String get settingsUnpauseRewindDescription =>
      'పాజ్ బటన్‌ను నొక్కిన తర్వాత ప్లేబ్యాక్‌ని పునఃప్రారంభిస్తున్నప్పుడు, ఎన్ని సెకన్లు రీవైండ్ చేయాలి?';

  @override
  String get settingsSkipBackLengthDescription =>
      'రివైండ్ బటన్‌ను నొక్కిన తర్వాత ఎన్ని సెకన్లు వెనక్కి దూకాలి.';

  @override
  String get settingsOneSecond => '1 సెకను';

  @override
  String get settingsThreeSeconds => '3 సెకన్లు';

  @override
  String get settingsFortyFiveSeconds => '45 సెకన్లు';

  @override
  String get settingsSixtySeconds => '60 సెకన్లు';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ఫాస్ట్ ఫార్వర్డ్ బటన్‌ను నొక్కిన తర్వాత ఎన్ని సెకన్లు ముందుకు దూకాలి.';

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
      'బాహ్య డీకోడర్‌కు బిట్‌స్ట్రీమ్ AC3';

  @override
  String get settingsCinemaMode => 'సినిమా మోడ్';

  @override
  String get settingsCinemaModeSubtitle =>
      'ప్రధాన ఫీచర్‌కు ముందు ట్రైలర్‌లు/ప్రీరోల్‌లను ప్లే చేయండి';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'ఎపిసోడ్ ఆర్ట్‌వర్క్ మరియు వివరణతో కూడిన పూర్తి కార్డ్‌ని ఎక్స్‌టెండెడ్ చూపుతుంది. మినిమల్ కాంపాక్ట్ కౌంట్‌డౌన్ ఓవర్‌లేని చూపుతుంది. డిసేబుల్ ప్రాంప్ట్‌ను పూర్తిగా దాచిపెడుతుంది.';

  @override
  String get settingsShort => 'పొట్టి';

  @override
  String get settingsLong => 'పొడవు';

  @override
  String get settingsVeryLong => 'చాలా లాంగ్';

  @override
  String get settingsVideoStartDelay => 'వీడియో ప్రారంభం ఆలస్యం';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'ప్రత్యక్ష ప్రసార TV';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'ప్రత్యక్ష ప్రసార టీవీ కోసం నేరుగా ప్లే చేయడాన్ని ప్రారంభించండి';

  @override
  String get settingsOpenGroups => 'గుంపులను తెరవండి';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay సమూహాలను సృష్టించండి, చేరండి లేదా నిర్వహించండి';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay ప్రారంభించబడింది';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'సమూహ వీక్షణ లక్షణాలను ప్రారంభించండి';

  @override
  String get settingsSyncplayButton => 'SyncPlay బటన్';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'నావిగేషన్ బార్‌లో SyncPlay బటన్‌ను చూపండి';

  @override
  String get settingsSyncplayAdvancedCorrection => 'అధునాతన దిద్దుబాటు';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'ఫైన్-గ్రెయిన్డ్ సింక్ లాజిక్‌ని ఎనేబుల్ చేయండి';

  @override
  String get settingsSyncplaySyncCorrection => 'సమకాలీకరణ దిద్దుబాటు';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'సమకాలీకరణలో ఉండటానికి ప్లేబ్యాక్‌ని స్వయంచాలకంగా సర్దుబాటు చేయండి';

  @override
  String get settingsSyncplaySpeedToSync => 'సమకాలీకరణకు వేగం';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'సమకాలీకరించడానికి ప్లేబ్యాక్ వేగం సర్దుబాటుని ఉపయోగించండి';

  @override
  String get settingsSyncplaySkipToSync => 'సమకాలీకరణకు దాటవేయి';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'సమకాలీకరించడానికి సీకింగ్ ఉపయోగించండి';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'కనిష్ట వేగం ఆలస్యం';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'గరిష్ట వేగం ఆలస్యం';

  @override
  String get settingsSyncplaySpeedDuration => 'వేగం వ్యవధి';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'కనిష్ట స్కిప్ ఆలస్యం';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay అదనపు ఆఫ్‌సెట్';

  @override
  String get onNow => 'ఇప్పుడు';

  @override
  String get collections => 'సేకరణలు';

  @override
  String get lastPlayed => 'చివరిగా ఆడింది';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'తాజా $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'ఇటీవల విడుదలైన $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'తదుపరి ఎపిసోడ్‌ను ఆటోప్లే చేయండి';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'అందుబాటులో ఉన్నప్పుడు తదుపరి ఎపిసోడ్‌ని స్వయంచాలకంగా ప్లే చేయండి.';

  @override
  String get skipSilenceTitle => 'నిశ్శబ్దాన్ని దాటవేయి';

  @override
  String get skipSilenceSubtitle =>
      'స్ట్రీమ్ మద్దతు ఇచ్చినప్పుడు స్వయంచాలకంగా నిశ్శబ్ద ఆడియో విభాగాలను దాటవేయండి.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'బాహ్య ఆడియో ప్రభావాలను అనుమతించండి';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Media3 ప్లేబ్యాక్ సెషన్‌లకు జోడించడానికి ఈక్వలైజర్ మరియు ఎఫెక్ట్స్ యాప్‌లను (ఉదా. వేవ్‌లెట్) అనుమతించండి.';

  @override
  String get disableTunnelingTitle => 'టన్నెలింగ్‌ని నిలిపివేయండి';

  @override
  String get disableTunnelingSubtitle =>
      'ఫోర్స్ నాన్-టన్నల్ ప్లేబ్యాక్. టన్నెలింగ్ ఆడియో/వీడియో నిలిపివేతలు ఉన్న పరికరాలలో ఉపయోగకరంగా ఉంటుంది.';

  @override
  String get enableTunnelingTitle => 'టన్నెలింగ్‌ను ప్రారంభించండి';

  @override
  String get enableTunnelingSubtitle =>
      'అధునాతన. ఆడియో మరియు వీడియోను కపుల్డ్ హార్డ్‌వేర్ పాత్ ద్వారా పంపుతుంది. కొన్ని పరికరాల్లో ఆడియో/వీడియో డ్రాప్‌అవుట్‌లను కలిగిస్తుంది కాబట్టి డిఫాల్ట్‌గా ఆఫ్‌లో ఉంటుంది.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision ప్రొఫైల్ 7 నుండి HEVCకి మ్యాప్ చేయండి';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV యేతర పరికరాలలో Dolby Vision ప్రొఫైల్ 7 స్ట్రీమ్‌లను HDR10-అనుకూలమైన HEVCగా ప్లే చేయండి.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'పొందుపరిచిన ఉపశీర్షిక శైలులను ఉపయోగించండి';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'ఉపశీర్షిక ట్రాక్‌లో పొందుపరిచిన రంగులు, ఫాంట్‌లు మరియు స్థానాలను వర్తింపజేయండి. బదులుగా మీ శీర్షిక శైలి ప్రాధాన్యతలను ఉపయోగించడాన్ని నిలిపివేయండి.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'పొందుపరిచిన ఉపశీర్షిక ఫాంట్ పరిమాణాలను ఉపయోగించండి';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'ఉపశీర్షిక ట్రాక్‌లో పొందుపరిచిన ఫాంట్-పరిమాణ సూచనలను వర్తింపజేయండి. మీ శైలి ప్రాధాన్యతల నుండి ఉపశీర్షిక పరిమాణాన్ని ఉపయోగించడాన్ని నిలిపివేయండి.';

  @override
  String get showMediaDetailsOnLibraryPage => 'మీడియా వివరాలను చూపించండి';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'లైబ్రరీ పేజీల ఎగువన ఎంచుకున్న అంశం వివరాలను చూపుతుంది.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'వివరణాత్మక ఉపశీర్షికలను ఉపయోగించండి';

  @override
  String get useDetailedSubHeadingsDescription =>
      'లైబ్రరీ పేజీలలో వివరణాత్మక లేదా కనిష్ట సబ్‌రోను చూపండి.';

  @override
  String get savedThemesDeleteDialogTitle => 'సేవ్ చేసిన థీమ్‌ను తొలగించాలా?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'ఈ పరికర కాష్ నుండి \"$themeName\"ని తీసివేయాలా?';
  }

  @override
  String get themeStore => 'థీమ్ స్టోర్';

  @override
  String get themeStoreSubtitle => 'కమ్యూనిటీ థీమ్‌లను బ్రౌజ్ చేసి సేవ్ చేయండి';

  @override
  String get themeStoreDescription =>
      'మీ ఇతర సేవ్ చేసిన థీమ్‌ల వలె దాన్ని ఉపయోగించడానికి ఒక థీమ్‌ను సేవ్ చేయండి.';

  @override
  String get themeStoreEmpty => 'ప్రస్తుతం థీమ్‌లు ఏవీ అందుబాటులో లేవు.';

  @override
  String get themeStoreLoadFailed =>
      'థీమ్ స్టోర్‌ను లోడ్ చేయడం సాధ్యపడలేదు. మీ కనెక్షన్‌ను తనిఖీ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get themeStoreSave => 'సేవ్ చేయండి';

  @override
  String get themeStoreSaveAndApply => 'సేవ్ చేసి వర్తింపజేయండి';

  @override
  String get themeStoreSaved => 'సేవ్ చేయబడింది';

  @override
  String get themeStoreInvalidMessage => 'ఈ థీమ్‌ను లోడ్ చేయడం సాధ్యపడలేదు.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" సేవ్ చేయబడింది.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'ఈ పరికరం నుండి \"$themeName\" తొలగించబడింది.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\"ని తొలగించడం సాధ్యపడలేదు.';
  }

  @override
  String get savedThemesTitle => 'సేవ్ చేసిన థీమ్‌లు';

  @override
  String get savedThemesEmpty =>
      'ఈ సర్వర్ కోసం సేవ్ చేయబడిన థీమ్‌లు ఏవీ కనుగొనబడలేదు.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • ప్రస్తుతం సక్రియంగా ఉంది';
  }

  @override
  String get savedThemesDeleteTooltip => 'సేవ్ చేసిన థీమ్‌ను తొలగించండి';

  @override
  String get savedThemesManageSubtitle =>
      'ఈ పరికరంలో డౌన్‌లోడ్ చేయబడిన ప్లగిన్ థీమ్‌లను నిర్వహించండి';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'ఉంచండి';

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
  String get themeEditor => 'థీమ్ ఎడిటర్';

  @override
  String get themeEditorSubtitle =>
      'మీ బ్రౌజర్‌లో Moonfin థీమ్ ఎడిటర్‌ను తెరవండి';

  @override
  String get homeScreen => 'హోమ్ స్క్రీన్';

  @override
  String get bottomBar => 'దిగువ బార్';

  @override
  String get homeRowsStyleClassic => 'క్లాసిక్';

  @override
  String get homeRowsStyleModern => 'ఆధునిక';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'హోమ్ వరుసలు';

  @override
  String get rowsType => 'అడ్డు వరుసల రకం';

  @override
  String get rowsTypeDescription =>
      'క్లాసిక్ ప్రతి వరుస చిత్ర రకాన్ని మరియు సమాచార అతివ్యాప్తిని ఉంచుతుంది. ఆధునిక పోర్ట్రెయిట్-టు-బ్యాక్‌డ్రాప్ అడ్డు వరుసలను ఉపయోగిస్తుంది.';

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
  String get homeRowOptions => 'ఎంపికలు';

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
  String get displayFavoritesRows => 'ఇష్టమైన వరుసలను ప్రదర్శించు';

  @override
  String get displayFavoritesRowsSubtitle =>
      'హోమ్ విభాగాలలో ఇష్టమైన సినిమాలు, సిరీస్ మరియు ఇతర ఇష్టమైన అడ్డు వరుసలను చూపండి.';

  @override
  String get favoritesRowSorting => 'ఇష్టమైనవి వరుస క్రమబద్ధీకరణ';

  @override
  String get favoritesRowSortingDescription =>
      'జోడించిన తేదీ, విడుదల తేదీ, అక్షర క్రమంలో మరియు మరిన్నింటి ద్వారా ఇష్టమైన వరుసలను క్రమబద్ధీకరించండి.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'సేకరణల వరుసలను ప్రదర్శించు';

  @override
  String get displayCollectionsRowsSubtitle =>
      'హోమ్ విభాగాలలో సేకరణల అడ్డు వరుసలను చూపండి.';

  @override
  String get collectionsRowSorting => 'సేకరణల వరుస క్రమబద్ధీకరణ';

  @override
  String get collectionsRowSortingDescription =>
      'జోడించిన తేదీ, విడుదల తేదీ, అక్షర క్రమంలో మరియు మరిన్నింటి ఆధారంగా సేకరణల వరుసలను క్రమబద్ధీకరించండి.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'ప్రదర్శన శైలుల వరుసలు';

  @override
  String get displayGenresRowsSubtitle =>
      'హోమ్ విభాగాలలో జెనర్‌ల అడ్డు వరుసలను చూపండి.';

  @override
  String get genresRowSorting => 'శైలుల వరుస క్రమబద్ధీకరణ';

  @override
  String get genresRowSortingDescription =>
      'జోడించిన తేదీ, విడుదల తేదీ, అక్షరక్రమం మరియు మరిన్నింటి ఆధారంగా జెనర్‌ల అడ్డు వరుసలను క్రమబద్ధీకరించండి.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'జానర్స్ వరుస అంశాలు';

  @override
  String get genresRowItemsDescription =>
      'చలన చిత్రాలను, సిరీస్‌లను లేదా రెండింటినీ జెనర్‌ల వరుసలలో చూపండి.';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin సిఫార్సులు';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb సారూప్యత';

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
  String get selectAllStudios => 'అన్నీ ఎంచుకోండి';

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
  String get filtersHeader => 'ఫిల్టర్లు';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'ప్లేజాబితా వరుసలను చూపించండి';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'హోమ్ విభాగాలలో ప్లేజాబితా వరుసలను చూపుతుంది.';

  @override
  String get playlistsRowSorting => 'ప్లేజాబితా వరుస క్రమబద్ధీకరణ';

  @override
  String get playlistsRowSortingDescription =>
      'ప్లేజాబితా వరుసలను జోడించిన తేదీ, విడుదల తేదీ, అక్షర క్రమం మరియు మరిన్నింటి ప్రకారం క్రమబద్ధీకరించండి.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'ఆడియో వరుసలను చూపించండి';

  @override
  String get displayAudioRowsSubtitle =>
      'హోమ్ విభాగాలలో ఆడియో వరుసలను చూపుతుంది.';

  @override
  String get audioRowsSorting => 'ఆడియో వరుసల క్రమబద్ధీకరణ';

  @override
  String get audioRowsSortingDescription =>
      'ఆడియో వరుసలను జోడించిన తేదీ, విడుదల తేదీ, అక్షర క్రమం మరియు మరిన్నింటి ప్రకారం క్రమబద్ధీకరించండి.';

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
  String get externalRowSortName => 'పేరు';

  @override
  String get externalRowSortReleaseDate => 'విడుదల తేదీ';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'షఫుల్ చేయండి';

  @override
  String get audioPlaylists => 'ఆడియో ప్లేజాబితాలు';

  @override
  String get appearance => 'స్వరూపం';

  @override
  String get layout => 'లేఅవుట్';

  @override
  String get theme => 'థీమ్';

  @override
  String get keyboard => 'కీబోర్డ్';

  @override
  String get navButtons => 'బటన్‌లు';

  @override
  String get rendering => 'రెండరింగ్';

  @override
  String get mpvConfiguration => 'MPV కాన్ఫిగరేషన్';

  @override
  String get cardSize => 'కార్డ్ పరిమాణం';

  @override
  String get externalPlayerApp => 'బాహ్య ప్లేయర్ యాప్';

  @override
  String get externalPlayerAppDescription =>
      'లాంగ్-ప్రెస్ ప్లే ఎంపికను ప్రారంభించడానికి బాహ్య ప్లేయర్‌ను సెట్ చేయండి';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'ప్లేబ్యాక్ ప్రారంభమైనప్పుడు యాప్ ఎంపికను చూపండి.';

  @override
  String get loadingInstalledPlayers =>
      'ఇన్‌స్టాల్ చేయబడిన ప్లేయర్‌లను లోడ్ చేస్తోంది...';

  @override
  String get connection => 'కనెక్షన్';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'పాస్త్రూ';

  @override
  String get supportedOnThisDevice => 'ఈ పరికరంలో మద్దతు ఉంది';

  @override
  String get notSupportedOnThisDevice => 'ఈ పరికరంలో మద్దతు లేదు';

  @override
  String get mediaPlayerBehavior => 'మీడియా ప్లేయర్ ప్రవర్తన';

  @override
  String get playbackEnhancements => 'ప్లేబ్యాక్ మెరుగుదలలు';

  @override
  String get alwaysOn => 'ఎల్లప్పుడూ ఆన్‌లో ఉంటుంది.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'తదుపరి ప్రదర్శనతో స్కిప్ అవుట్రోను భర్తీ చేయండి';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'స్కిప్ అవుట్‌రో బటన్‌కు బదులుగా తదుపరి పైకి అతివ్యాప్తిని చూపండి.';

  @override
  String get playerRouting => 'ప్లేయర్ రూటింగ్';

  @override
  String get preferSoftwareDecoders => 'సాఫ్ట్‌వేర్ డీకోడర్‌లను ఇష్టపడండి';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'హార్డ్‌వేర్ డీకోడర్‌ల ముందు FFmpeg (ఆడియో) మరియు libgav1 (AV1) ఉపయోగించండి. HDMI ఆడియో పాస్‌త్రూ విచ్ఛిన్నమైతే నిలిపివేయండి.';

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
  String get useExternalPlayer => 'బాహ్య ప్లేయర్ ఉపయోగించండి';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TVలో మీరు ఎంచుకున్న బాహ్య యాప్‌లో వీడియో ప్లేబ్యాక్‌ని తెరవండి.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'ఆటోమేటిక్ క్యూయింగ్';

  @override
  String get preferSdhSubtitles => 'SDH ఉపశీర్షికలకు ప్రాధాన్యత ఇవ్వండి';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'స్వీయ-ఎంపిక చేసేటప్పుడు SDH/CC ఉపశీర్షిక ట్రాక్‌లకు ప్రాధాన్యత ఇవ్వండి.';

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
  String get webDiagnostics => 'వెబ్ డయాగ్నస్టిక్స్';

  @override
  String get webDiagnosticsTitle => 'Moonfin వెబ్ డయాగ్నోస్టిక్స్';

  @override
  String get webDiagnosticsIntro =>
      'బ్రౌజర్ కనెక్టివిటీ సమస్యలను (CORS, మిశ్రమ కంటెంట్ మరియు ఆవిష్కరణ సెట్టింగ్‌లు) నిర్ధారించడానికి ఈ పేజీని ఉపయోగించండి.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'మిశ్రమ-కంటెంట్ వైఫల్యం గుర్తించబడింది';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/ప్రీఫ్లైట్ వైఫల్యం గుర్తించబడింది';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin HTTP సర్వర్ URLకి కాల్ చేయడానికి ప్రయత్నిస్తున్న HTTPS పేజీని గుర్తించింది. ఈ అభ్యర్థన మీ సర్వర్‌ను చేరుకోవడానికి ముందే బ్రౌజర్‌లు బ్లాక్ చేస్తాయి.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin మీడియా సర్వర్‌లో CORS లేదా ప్రీఫ్లైట్ హెడర్‌లు మిస్ కావడం వల్ల సాధారణంగా సంభవించే బ్రౌజర్-స్థాయి అభ్యర్థన వైఫల్యాన్ని గుర్తించింది.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'లక్ష్య URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'వివరాలు: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'ప్రస్తుత రన్‌టైమ్ సందర్భం';

  @override
  String get webDiagnosticsOrigin => 'మూలం';

  @override
  String get webDiagnosticsScheme => 'పథకం';

  @override
  String get webDiagnosticsPluginMode => 'ప్లగిన్ మోడ్';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC స్కాన్';

  @override
  String get webDiagnosticsForcedServerUrl => 'నిర్బంధ సర్వర్ URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'డిఫాల్ట్ సర్వర్ URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'డిస్కవరీ ప్రాక్సీ URL';

  @override
  String get notConfigured => 'కాన్ఫిగర్ చేయబడలేదు';

  @override
  String get webDiagnosticsMixedContent => 'మిశ్రమ కంటెంట్';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'ఈ పేజీ HTTPS ద్వారా లోడ్ చేయబడింది, కానీ ఒకటి లేదా అంతకంటే ఎక్కువ కాన్ఫిగర్ చేయబడిన URLలు HTTP. HTTP APIలకు కాల్ చేయకుండా బ్రౌజర్‌లు HTTPS పేజీలను బ్లాక్ చేస్తాయి.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'పరిష్కరించండి: HTTPS ద్వారా మీ మీడియా సర్వర్ లేదా ప్రాక్సీ ఎండ్‌పాయింట్‌ను అందించండి లేదా విశ్వసనీయ స్థానిక నెట్‌వర్క్‌లలో మాత్రమే HTTP ద్వారా Moonfinని లోడ్ చేయండి.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'ప్రస్తుత రన్‌టైమ్ సెట్టింగ్‌ల నుండి స్పష్టమైన మిశ్రమ-కంటెంట్ కాన్ఫిగరేషన్ కనుగొనబడలేదు.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS చెక్‌లిస్ట్';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Originలో బ్రౌజర్ మూలాన్ని అనుమతించండి.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headersలో ఆథరైజేషన్, X-Emby-ఆథరైజేషన్ మరియు X-Emby-టోకెన్‌ని చేర్చండి.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• స్ట్రీమింగ్ కోసం కంటెంట్-రేంజ్ మరియు యాక్సెప్ట్-రేంజ్‌లను బహిర్గతం చేయండి మరియు ప్రవర్తనను కోరుకోండి.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS ప్రీఫ్లైట్ అభ్యర్థనలకు 204ని తిరిగి ఇవ్వండి.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'ఉదాహరణ హెడర్ స్నిప్పెట్ (nginx-శైలి)';

  @override
  String get note => 'గమనిక';

  @override
  String get webDiagnosticsNonWebNote =>
      'ఈ డయాగ్నస్టిక్స్ మార్గం వెబ్ బిల్డ్‌ల కోసం ఉద్దేశించబడింది. మీరు దీన్ని మరొక ప్లాట్‌ఫారమ్‌లో చూస్తున్నట్లయితే, ఈ తనిఖీలు వర్తించకపోవచ్చు.';

  @override
  String get backToServerSelect => 'సర్వర్‌కి తిరిగి వెళ్లు ఎంచుకోండి';

  @override
  String get signOutAllUsers => 'వినియోగదారులందరినీ సైన్ అవుట్ చేయండి';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'మైక్రోఫోన్ అనుమతి శాశ్వతంగా తిరస్కరించబడింది. సిస్టమ్ సెట్టింగ్‌లలో దీన్ని ప్రారంభించండి.';

  @override
  String get voiceSearchPermissionRequired =>
      'వాయిస్ శోధన కోసం మైక్రోఫోన్ అనుమతి అవసరం.';

  @override
  String get voiceSearchNoMatch => 'అది పట్టలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get voiceSearchNoSpeechDetected => 'ప్రసంగం కనుగొనబడలేదు.';

  @override
  String get voiceSearchMicrophoneError => 'మైక్రోఫోన్ లోపం.';

  @override
  String get voiceSearchNeedsInternet => 'వాయిస్ శోధనకు ఇంటర్నెట్ అవసరం.';

  @override
  String get voiceSearchServiceBusy =>
      'వాయిస్ సర్వీస్ బిజీగా ఉంది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'మైక్రోఫోన్ అనుమతి శాశ్వతంగా తిరస్కరించబడింది.';

  @override
  String get microphonePermissionDenied => 'మైక్రోఫోన్ అనుమతి నిరాకరించబడింది.';

  @override
  String get speechRecognitionUnavailable =>
      'ఈ పరికరంలో స్పీచ్ రికగ్నిషన్ అందుబాటులో లేదు.';

  @override
  String get openIosRoutePicker => 'iOS రూట్ పికర్‌ని తెరవండి';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay రూట్ పికర్ ఈ పరికరంలో అందుబాటులో లేదు.';

  @override
  String get videos => 'వీడియోలు';

  @override
  String get programs => 'కార్యక్రమాలు';

  @override
  String get songs => 'పాటలు';

  @override
  String get photoAlbums => 'ఫోటో ఆల్బమ్‌లు';

  @override
  String get photos => 'ఫోటోలు';

  @override
  String get people => 'ప్రజలు';

  @override
  String get recentlyReleasedEpisodes => 'ఇటీవల విడుదలైన ఎపిసోడ్స్';

  @override
  String get watchAgain => 'మళ్ళీ చూడండి';

  @override
  String get guestAppearances => 'అతిథి ప్రదర్శనలు';

  @override
  String get appearancesSeerr => 'కనిపించినవి (Seerr)';

  @override
  String get crewContributionsSeerr => 'సిబ్బంది సహకారాలు (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'సమూహంతో చూడండి';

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
  String get watchPartyType => 'టైప్ చేయండి';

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
  String get disk => 'డిస్క్';

  @override
  String get openInBrowser => 'బ్రౌజర్‌లో తెరవండి';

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
  String get achievementsUnlockedNotification => 'లక్ష్యాన్ని చేరుకున్నారు';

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
    return '+$count మరిన్ని';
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
  String get achievementsDailyQuests => 'రోజువారీ';

  @override
  String get achievementsWeeklyQuests => 'వారానికోసారి';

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
  String get achievementsAppearance => 'స్వరూపం';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'శీర్షికలు';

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
  String get achievementsStatsWatched => 'వీక్షించినవి';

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
  String get achievementsStatUsers => 'వినియోగదారులు';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'కార్యాచరణ';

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
  String get friendsAdd => 'స్నేహితులను జోడించండి';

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
  String get friendsAccept => 'అంగీకరించండి';

  @override
  String get friendsDecline => 'తిరస్కరించు';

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
  String get friendsSendRequest => 'స్నేహితుడిగా జోడించండి';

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
  String get chatGroupName => 'సమూహం పేరు';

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
  String get chatAdmin => 'అడ్మిన్';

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
  String get chatLeave => 'సమూహం నుండి నిష్క్రమించండి';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'సమూహాన్ని సృష్టించండి';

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
      'ఈ ప్లాట్‌ఫారమ్‌లో పొందుపరిచిన బ్రౌజర్ అందుబాటులో లేదు.';

  @override
  String get adminRestartServerConfirmation =>
      'మీరు ఖచ్చితంగా సర్వర్‌ని పునఃప్రారంభించాలనుకుంటున్నారా?';

  @override
  String get adminShutdownServerConfirmation =>
      'మీరు ఖచ్చితంగా సర్వర్‌ని షట్ డౌన్ చేయాలనుకుంటున్నారా? మీరు దీన్ని మాన్యువల్‌గా రీస్టార్ట్ చేయాలి.';

  @override
  String get internal => 'అంతర్గత';

  @override
  String get idle => 'పనిలేకుండా';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'వినియోగదారులు కనుగొనబడలేదు';

  @override
  String get adminNoUsersMatchSearch =>
      'మీ శోధనకు సరిపోలే వినియోగదారులు ఎవరూ లేరు';

  @override
  String get adminNoDevicesFound => 'పరికరాలు ఏవీ కనుగొనబడలేదు';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'ప్రస్తుత ఫిల్టర్‌లకు ఏ పరికరాలు సరిపోలడం లేదు';

  @override
  String get remoteAccess => 'రిమోట్ యాక్సెస్';

  @override
  String get localOnly => 'స్థానికంగా మాత్రమే';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'మీడియా విశ్లేషణలను లోడ్ చేయడంలో విఫలమైంది';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'అన్ని మీడియా లైబ్రరీలలో కలిపి విశ్లేషణలు.';

  @override
  String get analyticsTopArtists => 'అగ్ర కళాకారులు';

  @override
  String get analyticsTopAuthors => 'అగ్ర రచయితలు';

  @override
  String get analyticsTopContributors => 'అగ్ర సహకారులు';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లైబ్రరీలు',
      one: '1 లైబ్రరీ',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'ఈ ఎంపిక కోసం ఇంకా ఇండెక్స్ చేయబడిన మీడియా మొత్తాలు ఏవీ అందుబాటులో లేవు.';

  @override
  String get analyticsLibraryDetails => 'లైబ్రరీ వివరాలు';

  @override
  String get analyticsLibraryBreakdown => 'లైబ్రరీ విచ్ఛిన్నం';

  @override
  String get analyticsNoLibrariesAvailable => 'లైబ్రరీలు అందుబాటులో లేవు.';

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
  String get adminServerAdministrationTitle => 'సర్వర్ అడ్మినిస్ట్రేషన్';

  @override
  String get adminServerPathData => 'డేటా';

  @override
  String get adminServerPathImageCache => 'చిత్రం కాష్';

  @override
  String get adminServerPathCache => 'కాష్';

  @override
  String get adminServerPathLogs => 'లాగ్‌లు';

  @override
  String get adminServerPathMetadata => 'మెటాడేటా';

  @override
  String get adminServerPathTranscode => 'ట్రాన్స్‌కోడ్';

  @override
  String get adminServerPathWeb => 'వెబ్';

  @override
  String get adminNoServerPathsReturned =>
      'ఈ సర్వర్ ద్వారా అందించబడిన సర్వర్ మార్గాలు ఏవీ లేవు.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ఉపయోగించబడింది';
  }

  @override
  String get userActivity => 'వినియోగదారు కార్యాచరణ';

  @override
  String get systemEvents => 'సిస్టమ్ ఈవెంట్‌లు';

  @override
  String get needsAttention => 'శ్రద్ధ అవసరం';

  @override
  String get homeVideos => 'హోమ్ వీడియోలు';

  @override
  String get mixedContent => 'మిశ్రమ కంటెంట్';

  @override
  String get homeVideosAndPhotos => 'హోమ్ వీడియోలు & ఫోటోలు';

  @override
  String get mixedMoviesAndShows => 'మిశ్రమ చలనచిత్రాలు & ప్రదర్శనలు';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'రికార్డింగ్‌లు ఏవీ కనుగొనబడలేదు';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension ఆర్కైవ్ లోపల చిత్ర పేజీలు ఏవీ కనుగొనబడలేదు.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'పొందుపరిచిన రెండరర్ విఫలమైంది ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB రెండరర్ విఫలమైంది ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'రీడర్ కోసం స్థానిక ఫైల్ లేదు: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri నుండి బుక్ డేటాను తెరిచేటప్పుడు HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'చదవగలిగే పుస్తక ముగింపు స్థానం అందుబాటులో లేదు';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'మద్దతు లేని కామిక్ ఆర్కైవ్ ఫార్మాట్: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'ఈ ప్లాట్‌ఫారమ్‌లో CBR వెలికితీత ప్లగ్ఇన్ అందుబాటులో లేదు.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr ఆర్కైవ్‌ని సంగ్రహించడంలో విఫలమైంది.';

  @override
  String get cb7ExtractionUnavailable =>
      'ఈ ప్లాట్‌ఫారమ్‌లో CB7 వెలికితీత అందుబాటులో లేదు.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'ఈ ప్లాట్‌ఫారమ్‌లో CB7 వెలికితీత ప్లగ్ఇన్ అందుబాటులో లేదు.';

  @override
  String get autoHdrSwitching => 'ఆటో HDR స్విచింగ్';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR వీడియో ప్లేబ్యాక్ కోసం HDRని స్వయంచాలకంగా ప్రారంభించండి మరియు నిష్క్రమణలో ప్రదర్శన మోడ్‌ని పునరుద్ధరించండి.';

  @override
  String get whenFullscreen => 'పూర్తి స్క్రీన్‌లో ఉన్నప్పుడు';

  @override
  String get changeArtwork => 'ఆర్ట్‌వర్క్‌ను మార్చండి';

  @override
  String get missing => 'తప్పిపోయింది';

  @override
  String get clearAllArtworkButton => 'మొత్తం ఆర్ట్‌వర్క్‌ను క్లియర్ చేయాలా?';

  @override
  String get clearAllArtworkWarning =>
      'డౌన్‌లోడ్ చేసిన మొత్తం ఆర్ట్‌వర్క్‌ను ఖచ్చితంగా క్లియర్ చేయాలా?';

  @override
  String get confirmClear => 'క్లియర్‌ను నిర్ధారించండి';

  @override
  String confirmClearMessage(String itemType) {
    return 'ఈ $itemTypeను ఖచ్చితంగా క్లియర్ చేయాలా?';
  }

  @override
  String get uploadButton => 'అప్‌లోడ్ చేయాలా?';

  @override
  String get resolutionLabel => 'రిజల్యూషన్: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'ఇంటర్‌ఫేస్ భాషలో మాత్రమే ఆర్ట్‌వర్క్‌ను చూపించండి';

  @override
  String get confirmClearAll => 'అన్నింటిని క్లియర్ చేయడాన్ని నిర్ధారించండి';

  @override
  String get imageUploadSuccess => 'ఇమేజ్ విజయవంతంగా అప్‌లోడ్ చేయబడింది!';

  @override
  String imageUploadFailed(String error) {
    return 'ఇమేజ్‌ను అప్‌లోడ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'ఇమేజ్‌ను సెట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'ఇమేజ్‌ను తొలగించడం విఫలమైంది: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'మొత్తం ఆర్ట్‌వర్క్‌ను క్లియర్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get yes => 'అవును';

  @override
  String get posterCategory => 'పోస్టర్';

  @override
  String get backdropsCategory => 'బ్యాక్‌డ్రాప్‌లు';

  @override
  String get bannerCategory => 'బ్యానర్';

  @override
  String get logoCategory => 'లోగో';

  @override
  String get thumbnailCategory => 'థంబ్‌నెయిల్';

  @override
  String get artCategory => 'ఆర్ట్';

  @override
  String get discArtCategory => 'డిస్క్ ఆర్ట్';

  @override
  String get screenshotCategory => 'స్క్రీన్‌షాట్';

  @override
  String get boxCoverCategory => 'బాక్స్ కవర్';

  @override
  String get boxRearCoverCategory => 'బాక్స్ వెనుక కవర్';

  @override
  String get menuArtCategory => 'మెను ఆర్ట్';

  @override
  String get confirmItemPoster => 'పోస్టర్';

  @override
  String get confirmItemBackdrop => 'బ్యాక్‌డ్రాప్';

  @override
  String get confirmItemBanner => 'బ్యానర్';

  @override
  String get confirmItemLogo => 'లోగో';

  @override
  String get confirmItemThumbnail => 'థంబ్‌నెయిల్';

  @override
  String get confirmItemArt => 'ఆర్ట్';

  @override
  String get confirmItemDiscArt => 'డిస్క్ ఆర్ట్';

  @override
  String get confirmItemScreenshot => 'స్క్రీన్‌షాట్';

  @override
  String get confirmItemBoxCover => 'బాక్స్ కవర్';

  @override
  String get confirmItemBoxRearCover => 'బాక్స్ వెనుక కవర్';

  @override
  String get confirmItemMenuArt => 'మెను ఆర్ట్';

  @override
  String get resolutionAll => 'అన్నీ';

  @override
  String get resolutionHigh => 'అధిక (1080p+)';

  @override
  String get resolutionMedium => 'మధ్యస్థ (720p)';

  @override
  String get resolutionLow => 'తక్కువ (<720p)';

  @override
  String get sources => 'మూలాలు';

  @override
  String get audiobookChapters => 'అధ్యాయాలు';

  @override
  String get audiobookBookmarks => 'బుక్‌మార్క్‌లు';

  @override
  String get audiobookNotes => 'గమనికలు';

  @override
  String get audiobookQueue => 'క్యూ';

  @override
  String get audiobookTimeline => 'టైమ్‌లైన్';

  @override
  String get audiobookTimelineEmpty => 'టైమ్‌లైన్ ఖాళీగా ఉంది';

  @override
  String get audiobookFocusedTimeline => 'కేంద్రీకృత టైమ్‌లైన్';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'బుక్‌మార్క్‌లను ఎగుమతి చేయండి';

  @override
  String get audiobookExportNotes => 'గమనికలను ఎగుమతి చేయండి';

  @override
  String get audiobookExportAll => 'అన్నింటిని ఎగుమతి చేయండి';

  @override
  String audiobookExportSuccess(String path) {
    return '$pathకి ఎగుమతి చేయబడింది';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'ఎగుమతి విఫలమైంది: $error';
  }

  @override
  String get audiobookLyrics => 'సాహిత్యం';

  @override
  String get audiobookAddBookmark => 'బుక్‌మార్క్‌ను జోడించండి';

  @override
  String get audiobookAddNote => 'గమనికను జోడించండి';

  @override
  String get audiobookEditNote => 'గమనికను సవరించండి';

  @override
  String get audiobookNoteHint => 'ఈ క్షణం కోసం ఒక గమనిక రాయండి';

  @override
  String get audiobookSleepTimer => 'స్లీప్ టైమర్';

  @override
  String get audiobookSleepOff => 'ఆఫ్';

  @override
  String get audiobookSleepEndOfChapter => 'అధ్యాయం ముగింపు';

  @override
  String get audiobookSleepCustom => 'అనుకూలం';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining మిగిలి ఉంది';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ని',
      one: '1 ని',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'ప్లేబ్యాక్ వేగం';

  @override
  String get audiobookRemainingTime => 'మిగిలి ఉంది';

  @override
  String get audiobookElapsedTime => 'గడిచింది';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'వెనుకకు ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'ముందుకు ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'మునుపటి అధ్యాయం';

  @override
  String get audiobookNextChapter => 'తదుపరి అధ్యాయం';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'అధ్యాయం $current / $total';
  }

  @override
  String get audiobookNoChapters => 'అధ్యాయాలు లేవు';

  @override
  String get audiobookNoBookmarks => 'ఇంకా బుక్‌మార్క్‌లు లేవు';

  @override
  String get audiobookNoNotes => 'ఇంకా గమనికలు లేవు';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position వద్ద బుక్‌మార్క్ జోడించబడింది';
  }

  @override
  String get audiobookSpeedReset => '1.0xకి రీసెట్ చేయండి';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'సేవ్ చేయండి';

  @override
  String get audiobookCancel => 'రద్దు చేయండి';

  @override
  String get audiobookDelete => 'తొలగించండి';

  @override
  String get subtitlePreferencesDescription =>
      'సబ్‌టైటిల్ మోడ్‌లు, డిఫాల్ట్ భాషలు, రూపం, రెండరింగ్ ఎంపికలను మార్చండి.';

  @override
  String get subtitleRendering => 'సబ్‌టైటిల్ రెండరింగ్';

  @override
  String get displayOptions => 'డిస్‌ప్లే ఎంపికలు';

  @override
  String get releaseDateAscending => 'విడుదల తేదీ (ఆరోహణ)';

  @override
  String get releaseDateDescending => 'విడుదల తేదీ (అవరోహణ)';

  @override
  String get groupContributions => 'సహకారాలను సమూహపరచండి';

  @override
  String get groupMultipleRoles => 'బహుళ పాత్రలను సమూహపరచండి';

  @override
  String get libraryWriteAccessWarningTitle => 'లైబ్రరీ రైట్ యాక్సెస్ హెచ్చరిక';

  @override
  String get libraryWriteAccessHowToFix => 'దీన్ని ఎలా సరిచేయాలి:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. సర్వర్‌లో మీ మీడియా లైబ్రరీ ఫోల్డర్‌ల కోసం Jellyfin సర్వీస్ వినియోగదారుకు (ఉదా. jellyfin లేదా Docker PUID/PGID) రైట్ అనుమతులను మంజూరు చేయండి.\n\n2. లేదా, మీ Jellyfin Dashboard -> Librariesకి వెళ్లి, ఈ లైబ్రరీని సవరించి, ఆర్ట్‌వర్క్‌ను Jellyfin అంతర్గత డేటాబేస్‌లో నిల్వ చేయడానికి \'Save artwork into media folders\'ను నిలిపివేయండి.';

  @override
  String get dismiss => 'కొట్టివేయండి';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'మీ \"$libraryName\" లైబ్రరీ ఆర్ట్‌వర్క్‌ను నేరుగా మీడియా ఫోల్డర్‌లలో సేవ్ చేయడానికి కాన్ఫిగర్ చేయబడింది (\'Save artwork into media folders\' ప్రారంభించబడింది). అయితే, Jellyfin రైట్ యాక్సెస్‌ను పరీక్షించింది మరియు ఈ డైరెక్టరీలో ఫైల్‌లను రాయడానికి అనుమతి లేదు:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin ఆర్ట్‌వర్క్‌ను అప్‌డేట్ చేయడంలో విఫలమైనట్లు కనిపిస్తోంది. మీ లైబ్రరీ ఆర్ట్‌వర్క్‌ను నేరుగా మీడియా ఫోల్డర్‌లలో సేవ్ చేయడానికి కాన్ఫిగర్ చేయబడింది (\'Save artwork into media folders\' ప్రారంభించబడింది). Jellyfin సర్వర్ ప్రాసెస్‌కు మీ మీడియా డైరెక్టరీలలో ఫైల్‌లను రాయడానికి అనుమతి లేనప్పుడు ఈ లోపం సాధారణంగా సంభవిస్తుంది.';

  @override
  String get replay => 'మళ్లీ ప్లే చేయండి';

  @override
  String get fileInformation => 'ఫైల్ సమాచారం';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'పరిమాణం: $size  •  ఫార్మాట్: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'అన్ని ($count) ఆడియో ట్రాక్‌లను చూపించండి';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'అన్ని ($count) సబ్‌టైటిల్ ట్రాక్‌లను చూపించండి';
  }

  @override
  String get checkingDirectPlay =>
      'డైరెక్ట్ ప్లే సామర్థ్యాన్ని తనిఖీ చేస్తోంది...';

  @override
  String get directPlayCapabilityLabel => 'డైరెక్ట్ ప్లే సామర్థ్యం: ';

  @override
  String get forced => 'బలవంతం';

  @override
  String get transcodeContainerNotSupported =>
      'కంటైనర్ ఫార్మాట్‌కు ప్లేయర్ మద్దతివ్వదు.';

  @override
  String get transcodeVideoCodecNotSupported => 'వీడియో కోడెక్‌కు మద్దతు లేదు.';

  @override
  String get transcodeAudioCodecNotSupported => 'ఆడియో కోడెక్‌కు మద్దతు లేదు.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'సబ్‌టైటిల్ ఫార్మాట్‌కు మద్దతు లేదు (బర్నింగ్ అవసరం).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ఆడియో ప్రొఫైల్‌కు మద్దతు లేదు.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'వీడియో ప్రొఫైల్‌కు మద్దతు లేదు.';

  @override
  String get transcodeVideoLevelNotSupported => 'వీడియో లెవల్‌కు మద్దతు లేదు.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'ఈ పరికరం వీడియో రిజల్యూషన్‌కు మద్దతివ్వదు.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'వీడియో బిట్ డెప్త్‌కు మద్దతు లేదు.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'వీడియో ఫ్రేమ్‌రేట్‌కు మద్దతు లేదు.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ఫైల్ బిట్‌రేట్ ప్లేయర్ స్ట్రీమింగ్ పరిమితిని మించింది.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'వీడియో బిట్‌రేట్ స్ట్రీమింగ్ పరిమితిని మించింది.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ఆడియో బిట్‌రేట్ స్ట్రీమింగ్ పరిమితిని మించింది.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ఆడియో ఛానెల్‌ల సంఖ్యకు మద్దతు లేదు.';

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
  String get sortAlphabetical => 'అక్షర క్రమం';

  @override
  String get sortReleaseAscending => 'విడుదల క్రమం (ఆరోహణ)';

  @override
  String get sortReleaseDescending => 'విడుదల క్రమం (అవరోహణ)';

  @override
  String get sortCustomDragDrop => 'అనుకూలం (డ్రాగ్-అండ్-డ్రాప్)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'ప్లేజాబితా క్రమబద్ధీకరణ ఎంపికలు';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'క్రమబద్ధీకరణను రీసెట్ చేయండి';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episodeను మళ్లీ చూడండి';
  }

  @override
  String get rewatchPlaylist => 'ప్లేజాబితాను మళ్లీ చూడండి';

  @override
  String get noSubtitlesFound => 'సబ్‌టైటిల్‌లు ఏవీ కనుగొనబడలేదు.';

  @override
  String get adminControls => 'అడ్మిన్ నియంత్రణలు';

  @override
  String get impellerRendering => 'రెండరింగ్ ఇంజిన్ (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller అనేది సున్నితమైన యానిమేషన్‌లు మరియు తక్కువ స్టటర్ కోసం Flutter ఆధునిక GPU రెండరర్. కొన్ని TV బాక్స్‌లు మరియు పాత GPUలలో ఇది గ్లిచ్‌లు లేదా బ్లాక్ వీడియోను కలిగిస్తుంది; అవి కనిపిస్తే దీన్ని ఆఫ్ చేయండి. ఆటోమేటిక్ మీ పరికరానికి ఉత్తమ డిఫాల్ట్‌ను ఎంచుకుంటుంది. వర్తింపజేయడానికి Moonfinను పునఃప్రారంభించండి.';

  @override
  String get impellerAuto => 'ఆటోమేటిక్';

  @override
  String get impellerOn => 'ఆన్';

  @override
  String get impellerOff => 'ఆఫ్';

  @override
  String get impellerRestartTitle => 'పునఃప్రారంభం అవసరం';

  @override
  String get impellerRestartMessage =>
      'రెండరింగ్ ఇంజిన్‌ను మార్చడానికి Moonfin పునఃప్రారంభం కావాలి. ఇప్పుడు యాప్‌ను మూసివేసి, వర్తింపజేయడానికి మళ్లీ తెరవండి.';

  @override
  String get impellerCloseNow => 'ఇప్పుడు యాప్‌ను మూసివేయండి';

  @override
  String get adminRefreshLibrary => 'లైబ్రరీని రిఫ్రెష్ చేయండి';

  @override
  String get adminRefreshAllLibraries => 'అన్ని లైబ్రరీలను రిఫ్రెష్ చేయండి';

  @override
  String get adminRepoSortDateOldest => 'జోడించిన తేదీ (పాతవి ముందుగా)';

  @override
  String get adminRepoSortDateNewest => 'జోడించిన తేదీ (కొత్తవి ముందుగా)';

  @override
  String get adminRepoSortNameAsc => 'అక్షర క్రమం (A నుండి Z)';

  @override
  String get adminRepoSortNameDesc => 'అక్షర క్రమం (Z నుండి A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'సర్వర్ అనలిటిక్స్ లోడ్ అవుతోంది... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'మూలంతో సరిపోల్చండి';

  @override
  String get imdbTop250Movies => 'IMDb టాప్ 250 సినిమాలు';

  @override
  String get imdbTop250TvShows => 'IMDb టాప్ 250 TV షోలు';

  @override
  String get imdbMostPopularMovies => 'IMDb అత్యంత జనాదరణ పొందిన సినిమాలు';

  @override
  String get imdbMostPopularTvShows => 'IMDb అత్యంత జనాదరణ పొందిన TV షోలు';

  @override
  String get imdbLowestRatedMovies => 'IMDb అత్యల్ప రేటింగ్ సినిమాలు';

  @override
  String get imdbTopEnglishMovies => 'IMDb టాప్ రేటెడ్ ఇంగ్లీష్ సినిమాలు';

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
  String get playlistTypeVideo => 'వీడియో';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'ఆడియోబుక్';

  @override
  String get playlistTypeBook => 'పుస్తకం';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'ఆడియో ప్లేజాబితాలు';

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
  String get personalRatingStars => '5 నక్షత్రాలు';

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
  String get filterTrailers => 'ట్రైలర్‌లు';

  @override
  String get filterExtras => 'అదనపు అంశాలు';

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
  String get seerrOriginalLanguage => 'అసలు భాష';

  @override
  String get seerrRuntime => 'రన్‌టైమ్';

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
  String get setupStyleClassic => 'క్లాసిక్';

  @override
  String get setupStyleModern => 'మోడర్న్';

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
  String get setupStylePremiere => 'ప్రీమియర్';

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
  String get autoDownloadKeepAll => 'అన్నీ';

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
  String get autoDownloadDeleteNever => 'ఎప్పుడూ';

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
  String get downloadNotificationRunning => 'డౌన్‌లోడ్ చేస్తోంది';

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
  String get animationSpeedMedium => 'మధ్యస్థం';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'ఆఫ్';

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
  String get bottomNavbarTabsAutomatic => 'ఆటోమేటిక్';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'అందుబాటులో ఉంది';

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
  String get integrations => 'ఇంటిగ్రేషన్లు';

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
  String get settingsAdvancedSection => 'అధునాతనమైనది';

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
  String get playlistSortReleaseDate => 'విడుదల తేదీ';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'రన్‌టైమ్';

  @override
  String get playlistSortLastPlayed => 'చివరిగా ఆడింది';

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
  String get librarySortAlbum => 'ఆల్బమ్';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'శైలి';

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
  String get detailsBackdropFit => 'ఫిట్';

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
  String get recordPromptNow => 'ఇప్పుడు';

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
  String get siloApproveSignInApprove => 'ఆమోదించండి';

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
  String get calendarSettingsView => 'చూడండి';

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
  String get calendarSettingsSpecials => 'ప్రత్యేకతలు';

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
  String get calendarSettingsColorByType => 'టైప్ చేయండి';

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
  String get calendarSettingsActions => 'చర్యలు';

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
  String get afterHoursPlay => 'ప్లే చేయండి';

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
  String get afterHoursStart => 'ప్రారంభం';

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
  String get afterHoursCastStatic => 'స్థిరం';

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
  String get topNavbarStyleClassic => 'క్లాసిక్';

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
  String get sidebarStyleClassic => 'క్లాసిక్';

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
  String get sharedKeep => 'ఉంచండి';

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
  String get originalTitleModeOff => 'ఆఫ్';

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
  String get readerThemeOriginal => 'అసలైనది';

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
  String get readerFontMono => 'మోనో';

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
  String get readerFontBook => 'పుస్తకం';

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
