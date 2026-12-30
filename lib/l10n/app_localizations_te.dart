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
  String get animeMarkerFiller => 'ఫిల్లర్';

  @override
  String get animeMarkerMixed => 'మిశ్రమం';

  @override
  String get animeMarkerAnimeCanon => 'యానిమే కానన్';

  @override
  String get animeMarkerMangaCanon => 'మాంగా కానన్';

  @override
  String get animeMarkerSubbed => 'సబ్‌డ్';

  @override
  String get animeMarkerDubbed => 'డబ్‌డ్';

  @override
  String get animeMarkerSubbedAndDubbed => 'సబ్‌డ్/డబ్‌డ్';

  @override
  String get animeMarkerSubbedShort => 'సబ్';

  @override
  String get animeMarkerDubbedShort => 'డబ్';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'సబ్/డబ్';

  @override
  String get animeMarkerPending => 'పెండింగ్‌లో ఉంది';

  @override
  String get animeMarkerRecap => 'రీక్యాప్';

  @override
  String get interfaceLanguage => 'ఇంటర్‌ఫేస్ భాష';

  @override
  String get systemLanguageDefault => 'సిస్టమ్ డిఫాల్ట్';

  @override
  String get signIn => 'సైన్ ఇన్ చేయండి';

  @override
  String get signingIn => 'సైన్ ఇన్ అవుతోంది...';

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
      'లేదా మీ సర్వర్‌లో సైన్ ఇన్ చేసిన ఫోన్‌తో దీన్ని స్కాన్ చేయండి';

  @override
  String get quickConnectTapOrScanHint =>
      'మీ బ్రౌజర్‌లో ఆమోదించడానికి ట్యాప్ చేయండి లేదా మరో పరికరంతో దీన్ని స్కాన్ చేయండి';

  @override
  String get timesUpTitle => 'సమయం ముగిసింది';

  @override
  String get timesUpMessage => 'ఈ ఖాతా ప్రస్తుతం అందుబాటులో లేదు.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name ఖాతా ప్రస్తుతం అందుబాటులో లేదు.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes నిమిషాల్లో మళ్లీ అందుబాటులో ఉంటుంది',
      one: '1 నిమిషంలో మళ్లీ అందుబాటులో ఉంటుంది',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'మీరు దీన్ని ఈరోజు $timeకి మళ్లీ ఉపయోగించవచ్చు.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'మీరు దీన్ని రేపు $timeకి మళ్లీ ఉపయోగించవచ్చు.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'మీరు దీన్ని $day $timeకి మళ్లీ ఉపయోగించవచ్చు.';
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
      'ఈ ఖాతాతో ప్రస్తుతం సైన్ ఇన్ చేయలేరు. అనుమతించిన సమయాల్లో కాకపోవడం, ఖాతా లాక్ అవ్వడం లేదా డిసేబుల్ అవ్వడం దీనికి కారణం కావచ్చు. తర్వాత మళ్లీ ప్రయత్నించండి లేదా అడ్మినిస్ట్రేటర్‌ను సంప్రదించండి.';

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
  String get signedInOnThisDevice => 'ఈ పరికరంలో సైన్ ఇన్ అయ్యారు';

  @override
  String get pinRequired => 'PIN అవసరం';

  @override
  String get passwordRequired => 'పాస్‌వర్డ్ అవసరం';

  @override
  String continueAsUser(String name) {
    return '$nameగా కొనసాగండి';
  }

  @override
  String switchToUser(String name) {
    return '$nameకి మారండి';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$serverలో $userగా సైన్ ఇన్ అయ్యారు';
  }

  @override
  String get accountActive => 'చురుకుగా';

  @override
  String get profilePictureChange => 'ఫోటో మార్చండి';

  @override
  String get profilePictureRemove => 'ఫోటో తీసివేయండి';

  @override
  String get profilePictureEditHint => 'ప్రొఫైల్ ఫోటో మార్చండి';

  @override
  String profilePictureUnsupported(String server) {
    return '$serverలో ఈ చిత్రాన్ని ప్రొఫైల్ ఫోటోగా ఉపయోగించడం సాధ్యం కాదు';
  }

  @override
  String get profilePictureFailed => 'ప్రొఫైల్ చిత్రాన్ని అప్‌డేట్ చేయలేకపోయాం';

  @override
  String get avatarPickerTitle => 'అవతార్‌ను ఎంచుకోండి';

  @override
  String get avatarPickerSubtitle =>
      'ఇది ఈ సర్వర్‌లో మీ ప్రొఫైల్ ఫోటోగా మారుతుంది.';

  @override
  String get avatarPickerPeople => 'ప్రజలు';

  @override
  String get avatarPickerAnimals => 'జంతువులు';

  @override
  String get avatarPickerUse => 'ఈ అవతార్‌ను ఉపయోగించండి';

  @override
  String get avatarPickerUpdated => 'ప్రొఫైల్ చిత్రం అప్‌డేట్ చేయబడింది';

  @override
  String get avatarPickerUploadPhoto => 'ఫోటో అప్‌లోడ్ చేయండి';

  @override
  String get avatarPickerNow => 'ఇప్పుడు';

  @override
  String get avatarPickerNew => 'కొత్తది';

  @override
  String get avatarPickerYourPicture => 'మీ ప్రస్తుత చిత్రం';

  @override
  String get avatarPickerKeepCurrent => 'ప్రస్తుత చిత్రాన్ని అలాగే ఉంచండి';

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
    return '$themeName లేఅవుట్ ఆన్‌లో ఉన్నప్పుడు సంగీతం, పుస్తకాలు మరియు ప్లేలిస్ట్‌ల కోసం ఉపయోగించబడుతుంది';
  }

  @override
  String get detailScreenStyleMoonfin => 'క్లాసిక్';

  @override
  String get detailScreenStyleModern => 'మోడర్న్';

  @override
  String get detailScreenStyleSpotlight => 'స్పాట్‌లైట్';

  @override
  String get spotlightMoreActions => 'మరిన్ని చర్యలు';

  @override
  String get spotlightCastCrewStudios =>
      'తారాగణం, సాంకేతిక బృందం మరియు స్టూడియోలు';

  @override
  String get spotlightChaptersExtras => 'అధ్యాయాలు మరియు అదనపు విశేషాలు';

  @override
  String get spotlightFileDetails => 'ఫైల్ వివరాలు';

  @override
  String get spotlightSimilarRecommendations => 'ఇలాంటివి మరియు సిఫార్సులు';

  @override
  String get spotlightSeasonsEpisodes => 'సీజన్లు మరియు ఎపిసోడ్లు';

  @override
  String get spotlightMoreEpisodes => 'మరిన్ని ఎపిసోడ్లు';

  @override
  String get spotlightFilmography => 'ఫిల్మోగ్రఫీ';

  @override
  String get spotlightCollectionsCard => 'సేకరణలు';

  @override
  String get spotlightPlaylistOrder => 'ప్లేలిస్ట్ క్రమం';

  @override
  String get spotlightMoviesAndShows => 'సినిమాలు & షోలు';

  @override
  String get spotlightSimilarSeerr => 'ఇలాంటివి (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'సిఫార్సులు (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మంది',
      one: '1 వ్యక్తి',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వివరాలు',
      one: '1 వివరం',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ట్యాగ్‌లు',
      one: '1 ట్యాగ్',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count స్టూడియోలు',
      one: '1 స్టూడియో',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అధ్యాయాలు',
      one: '1 అధ్యాయం',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అదనపు అంశాలు',
      one: '1 అదనపు అంశం',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సీజన్లు',
      one: '1 సీజన్',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఎపిసోడ్లు',
      one: '1 ఎపిసోడ్',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సినిమాలు',
      one: '1 సినిమా',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count షోలు',
      one: '1 షో',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ట్రాక్‌లు',
      one: '1 ట్రాక్',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలు',
      one: '1 అంశం',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆల్బమ్‌లు',
      one: '1 ఆల్బమ్',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count కలెక్షన్లు',
      one: '1 కలెక్షన్',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count టైటిల్‌లు',
      one: '1 టైటిల్',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'నూవో';

  @override
  String get detailScreenStyleMinimalist => 'మినిమలిస్ట్';

  @override
  String get detailScreenStyleStage => 'స్టేజ్';

  @override
  String get detailScreenStylePremiere => 'ప్రీమియర్';

  @override
  String get detailScreenStyleQuickLook => 'త్వరిత వీక్షణ';

  @override
  String get detailScreenStyleFrost => 'ఫ్రాస్ట్';

  @override
  String get detailScreenStyleMarquee => 'మార్కీ';

  @override
  String get quickLookOpenFullPage => 'పూర్తి పేజీని తెరవండి';

  @override
  String get quickLookBackToClose => 'మూయడానికి వెనుకకు నొక్కండి';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$totalలో $played';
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
  String get detailShowFullDate => 'పూర్తి తేదీని చూపండి';

  @override
  String get detailShowFullDateSubtitle =>
      'వివరాల పేజీలలో కేవలం సంవత్సరం మాత్రమే కాకుండా పూర్తి విడుదల లేదా ప్రసార తేదీని చూపండి';

  @override
  String get recommendationSystem => 'సిఫార్సు వ్యవస్థ';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin సిఫార్సులు అనే స్థానిక-లైబ్రరీ అల్గారిథమ్‌ను లేదా ఆన్‌లైన్ TMDb సారూప్య కొలమానాలను ఉపయోగించండి. గమనిక: ఆన్‌లైన్ సిఫార్సులకు Seerr ఇంటిగ్రేషన్ అవసరం.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin సిఫార్సులు';

  @override
  String get recommendationSystemJellyfin => 'సర్వర్ సిఫార్సులు';

  @override
  String get recommendationSystemTmdb => 'TMDb సారూప్యత';

  @override
  String get recommendationSystemHybrid => 'హైబ్రిడ్';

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
  String get appIcon => 'యాప్ ఐకాన్';

  @override
  String get appIconClassic => 'క్లాసిక్';

  @override
  String get appIconDeepSea => 'లోతైన సముద్రం';

  @override
  String get appIconPearl => 'ముత్యం';

  @override
  String get appIconAurora => 'అరోరా';

  @override
  String get appIconDusk => 'సంధ్య';

  @override
  String get appIconEmber => 'నిప్పుకణం';

  @override
  String get appIconLagoon => 'లగూన్';

  @override
  String get appIconGilded => 'స్వర్ణం';

  @override
  String get appIconNeon => 'నియాన్';

  @override
  String get appIconGraphite => 'గ్రాఫైట్';

  @override
  String get appIconBlossom => 'కుసుమం';

  @override
  String get appIconStarlight => 'తారల కాంతి';

  @override
  String get appIconAndroidCloses =>
      'ఐకాన్ మార్చడానికి Moonfin మూసివేయబడుతుంది. కొత్త ఐకాన్ నుండి మళ్లీ తెరవండి.';

  @override
  String get interfaceStyleAutomatic => 'ఆటోమేటిక్';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'ఇంటర్‌ఫేస్ లేఅవుట్';

  @override
  String get interfaceLayoutSubtitle =>
      'ఈ పరికరాన్ని తప్పుగా గుర్తించినట్లయితే లేఅవుట్‌ను మార్చండి. మార్పులు అమలు కావడానికి Moonfinని రీస్టార్ట్ చేయండి.';

  @override
  String get interfaceLayoutAutomatic => 'ఆటోమేటిక్';

  @override
  String get interfaceLayoutTv => 'టీవీ';

  @override
  String get interfaceLayoutDesktop => 'డెస్క్‌టాప్';

  @override
  String get interfaceLayoutPhone => 'ఫోన్';

  @override
  String get glassQuality => 'గ్లాస్ నాణ్యత';

  @override
  String get oledMode => 'OLED మోడ్';

  @override
  String get oledModeSubtitle =>
      'నలుపు రంగును మరింత లోతుగా, ఆర్ట్‌వర్క్‌ను మరింత ఆకర్షణీయంగా చూపుతుంది. OLED డిస్‌ప్లేలలో అత్యుత్తమంగా ఉంటుంది.';

  @override
  String get oledModeSubtle => 'సున్నితమైన';

  @override
  String get oledModeVivid => 'వివిడ్';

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
      'ఆటో ఎంపిక ఈ పరికరాన్ని పరీక్షించి, మెమరీ తక్కువగా ఉన్నవాటిలో పనితీరు భారాన్ని తగ్గిస్తుంది; దీనివల్ల మెమరీలో తక్కువ చిత్రాలు నిల్వ ఉండి, ట్రైలర్‌లు స్థిర చిత్రాలుగా కనిపిస్తాయి. తదుపరిసారి యాప్ తెరిచినప్పుడు ఇది పూర్తిగా అమలవుతుంది.';

  @override
  String get performanceModeAuto => 'ఆటో';

  @override
  String get performanceModeStandard => 'సాధారణం';

  @override
  String get performanceModeReduced => 'రిడ్యూస్డ్';

  @override
  String get rendererMode => 'రెండరర్';

  @override
  String get rendererModeSubtitle =>
      'ఆటో ఎంపిక గ్రాఫిక్స్ సజావుగా నడిచే పరికరాలలో Impellerను, మిగిలిన అన్నిచోట్ల Skiaను ఉపయోగిస్తుంది. యానిమేషన్లు లేదా వీడియో సరిగ్గా కనిపించకపోతే Skiaను ఎంచుకోండి. తదుపరిసారి యాప్ తెరిచినప్పుడు ఇది అమలవుతుంది.';

  @override
  String get rendererModeAuto => 'ఆటో';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'ఈ పరికరానికి పనితీరు \'తగ్గించబడింది\'గా సెట్ చేసినందున ఆఫ్‌లో ఉంది';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'యాప్‌ని పునఃప్రారంభించకుండానే Moonfin మరియు Neon Pulse మధ్య మారండి';

  @override
  String get customThemeTitle => 'అనుకూల థీమ్';

  @override
  String get customThemeSubtitle =>
      'అనుకూల థీమ్‌లు Moonfin అంతటా దృశ్య అంశాలను మారుస్తాయి. మీ శైలికి సరిపోయేలా వీటిలో ఒకదాన్ని ఎంచుకోండి.';

  @override
  String get keyboardStyle => 'కీబోర్డ్ శైలి';

  @override
  String get keyboardStyleDescription =>
      'నేటివ్ మీ టీవీ సొంత కీబోర్డ్‌ను ఉపయోగిస్తుంది. క్లాసిక్ అనేది అసలు Moonfin కీబోర్డ్. గ్లాస్ అనేది పెద్ద కీలతో కూడిన ఫ్రాస్టెడ్ ప్యానెల్. డాక్డ్ స్క్రీన్ అడుగు భాగాన్ని నింపి, మీరు టైప్ చేసేది కీల పైన చూపిస్తుంది.';

  @override
  String get keyboardStyleNative => 'నేటివ్';

  @override
  String get keyboardStyleClassic => 'క్లాసిక్';

  @override
  String get keyboardStyleGlass => 'గ్లాస్';

  @override
  String get keyboardStyleDocked => 'దిగువన అమర్చినది';

  @override
  String get keyboardSpace => 'స్పేస్';

  @override
  String get keyboardHoldForAccents => 'యాక్సెంట్ల కోసం నొక్కి ఉంచండి';

  @override
  String get keyboardClose => 'మూసివేయండి';

  @override
  String get controller => 'కంట్రోలర్';

  @override
  String get gamepadNavigation => 'గేమ్‌ప్యాడ్ నావిగేషన్';

  @override
  String get gamepadNavigationDescription =>
      'కనెక్ట్ చేసిన గేమ్‌ప్యాడ్‌ను ఉపయోగించి ఫోకస్ మార్చడానికి మరియు అంశాలను ఎంచుకోవడానికి అనుమతించండి';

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
  String get signInWithPlex => 'Plexతో సైన్ ఇన్ చేయండి';

  @override
  String get plexLinkInstructions =>
      'ఏదైనా పరికరంలో plex.tv/link వెబ్‌సైట్‌కు వెళ్లి ఈ కోడ్‌ను నమోదు చేయండి';

  @override
  String get plexOpenLink => 'plex.tv/link తెరవండి';

  @override
  String get plexWaitingForApproval =>
      'మీరు కోడ్‌ను ఆమోదించే వరకు వేచి ఉంది...';

  @override
  String get plexSignInWithPassword => 'పాస్‌వర్డ్‌తో సైన్ ఇన్ చేయండి';

  @override
  String get plexVerificationCode => 'ధృవీకరణ కోడ్';

  @override
  String get plexNoServers => 'ఈ ఖాతాలో Plex సర్వర్లు ఏవీ కనిపించలేదు';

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
  String get gameOrientation => 'గేమ్ ఓరియంటేషన్';

  @override
  String get gameOrientationSubtitle =>
      'గేమ్స్ ఆడుతున్నప్పుడు స్క్రీన్ ఓరియంటేషన్';

  @override
  String get landscape => 'ల్యాండ్‌స్కేప్';

  @override
  String get portrait => 'పోర్ట్రెయిట్';

  @override
  String get gameEmulatorSettings => 'ఎమ్యులేటర్ సెట్టింగ్‌లు';

  @override
  String get gameNoCoreOptions => 'ఈ కోర్‌కు సర్దుబాటు చేయగల ఎంపికలు లేవు.';

  @override
  String get gameHoldToOpenMenu => 'మెనును తెరవడానికి నొక్కి పట్టుకోండి';

  @override
  String get gameKeepPlaying => 'ఆడటం కొనసాగించండి';

  @override
  String get gameSaveAndExit => 'సేవ్ చేసి నిష్క్రమించండి';

  @override
  String get gameExitGame => 'గేమ్ నుండి నిష్క్రమించండి';

  @override
  String get gameSavingBeforeExit => 'సేవ్ అవుతోంది…';

  @override
  String get gameSaveFailedStillPlaying =>
      'గేమ్ స్థితిని సేవ్ చేయడం సాధ్యం కాలేదు. ఆట కొనసాగుతోంది.';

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
  String get seriesStatusUnreleased => 'విడుదల కాలేదు';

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
  String get uiScaleGrandparents => 'తాతమామలు';

  @override
  String get uiScaleGreatGrandparents => 'ముత్తాతలు';

  @override
  String get scrollDirection => 'స్క్రోల్ దిశ';

  @override
  String get scrollDirectionVertical => 'నిలువు';

  @override
  String get scrollDirectionHorizontal => 'అడ్డంగా';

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
  String get scrollToTop => 'పైకి స్క్రోల్ చేయండి';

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
  String get latestComics => 'తాజా కామిక్స్';

  @override
  String get comics => 'కామిక్స్';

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
  String get bookFormatComic => 'కామిక్';

  @override
  String get noBooksFound => 'ఈ రచయిత కోసం పుస్తకాలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get noBooksFoundDescription =>
      'ఈ లైబ్రరీలో ఇంకా పుస్తకాలు, ఆడియోబుక్స్ లేదా కామిక్స్ ఏవీ లేవు.';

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
  String get additionalParts => 'అదనపు భాగాలు';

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
  String get finalizingDownload => 'తుది దశలో ఉంది…';

  @override
  String get queuedDownload => 'క్యూలో ఉంది';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మరో $count క్యూలో ఉన్నాయి',
      one: 'మరో 1 క్యూలో ఉంది',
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
  String get goToAlbumOrArtist => 'ఆల్బమ్ లేదా కళాకారుడికి వెళ్లండి';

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
    return 'కింది లోపం కారణంగా తొలగించడం విఫలమైంది: $error';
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
  String get noOtherAudioTracks => 'వేరే ఆడియో ట్రాక్‌లు లేవు';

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
  String get searchingSubtitles => 'సబ్‌టైటిల్స్ కోసం వెతుకుతోంది…';

  @override
  String get fetchingSubtitles => 'సబ్‌టైటిల్స్ లోడ్ అవుతున్నాయి';

  @override
  String get downloadingSubtitle => 'సబ్‌టైటిల్ డౌన్‌లోడ్ అవుతోంది…';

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
  String get downloadQualityHigh => 'అధిక';

  @override
  String get downloadQualityMedium => 'మధ్యస్థం';

  @override
  String get downloadQualityLow => 'తక్కువ';

  @override
  String get downloadQualityMobile => 'మొబైల్';

  @override
  String get originalFileNoReencoding => 'అసలు ఫైల్, రీ-ఎన్‌కోడింగ్ లేదు';

  @override
  String get originalFilesNoReencoding => 'అసలు ఫైల్‌లు, రీ-ఎన్‌కోడింగ్ లేదు';

  @override
  String get noEpisodesLoaded => 'ఎపిసోడ్‌లు ఏవీ లోడ్ చేయబడలేదు';

  @override
  String get downloadScopeTitle => 'ఏమి డౌన్‌లోడ్ చేయాలి';

  @override
  String get downloadAllEpisodes => 'అన్ని ఎపిసోడ్లు';

  @override
  String get downloadUnwatchedEpisodes => 'చూడని అన్ని ఎపిసోడ్లు';

  @override
  String get downloadAllMovies => 'అన్ని సినిమాలు';

  @override
  String get downloadUnwatchedMovies => 'చూడని అన్ని సినిమాలు';

  @override
  String get downloadAllItems => 'అన్ని అంశాలు';

  @override
  String get downloadUnwatchedItems => 'చూడని అన్ని అంశాలు';

  @override
  String get downloadScopeLoading => 'అంశాలు లోడ్ అవుతున్నాయి...';

  @override
  String get downloadScopeLoadFailed =>
      'డౌన్‌లోడ్ చేయాల్సిన అంశాలను లోడ్ చేయడం సాధ్యం కాలేదు';

  @override
  String downloadEstimateTotal(String size) {
    return 'మొత్తం ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$totalలో $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'మొత్తం $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count తెలియనివి';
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
  String get starring => 'ప్రధాన తారాగణం';

  @override
  String get directors => 'దర్శకులు';

  @override
  String get writer => 'రచయిత';

  @override
  String get writers => 'రచయితలు';

  @override
  String get episodeDirector => 'ఎపిసోడ్ దర్శకుడు';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (ఎపిసోడ్ దర్శకుడు)';
  }

  @override
  String get episodeWriter => 'ఎపిసోడ్ రచయిత';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (ఎపిసోడ్ రచయిత)';
  }

  @override
  String get guestStar => 'గెస్ట్ స్టార్';

  @override
  String guestStarWithRole(String role) {
    return '$role (గెస్ట్ స్టార్)';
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
  String get shuffleAll => 'అన్నీ షఫుల్ చేయండి';

  @override
  String get shuffleAllMusic => 'మొత్తం సంగీతాన్ని షఫుల్ చేయండి';

  @override
  String get carSignInPrompt => 'మీ ఫోన్‌లో Moonfinకి సైన్ ఇన్ చేయండి';

  @override
  String get carServerUnreachable => 'మీ సర్వర్‌ను చేరుకోలేకపోతోంది';

  @override
  String get carListenNow => 'ఇప్పుడే వినండి';

  @override
  String get carRecentlyPlayed => 'ఇటీవల ప్లే చేసినవి';

  @override
  String get carInstantMix => 'ఇన్‌స్టంట్ మిక్స్';

  @override
  String downloadsCount(int count) {
    return '$count డౌన్‌లోడ్‌లు';
  }

  @override
  String get perfectMatch => 'పర్ఫెక్ట్ మ్యాచ్';

  @override
  String get aiTranslated => 'ఎఐ అనువదించబడింది';

  @override
  String get machineTranslated => 'యంత్ర అనువాదం';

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
  String get playerQueue => 'ప్లేబ్యాక్ క్యూ';

  @override
  String get playerPreviousQueueItem => 'క్యూలోని మునుపటి అంశం';

  @override
  String get playerNextQueueItem => 'క్యూలోని తదుపరి అంశం';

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
  String get unknownSize => 'తెలియని పరిమాణం';

  @override
  String get unknownCodec => 'తెలియని కోడెక్';

  @override
  String get playbackInformation => 'ప్లేబ్యాక్ సమాచారం';

  @override
  String get showMpvStats => 'mpv గణాంకాలను చూపండి (Shift+I)';

  @override
  String get hideMpvStats => 'mpv గణాంకాలను దాచండి (Shift+I)';

  @override
  String get showPlaybackStats => 'ప్లేబ్యాక్ గణాంకాలను చూపండి';

  @override
  String get hidePlaybackStats => 'ప్లేబ్యాక్ గణాంకాలను దాచండి';

  @override
  String get playbackStatsNetworkActivity => 'నెట్‌వర్క్ యాక్టివిటీ';

  @override
  String get playbackStatsBufferHealth => 'బఫర్ స్థితి';

  @override
  String get playbackStatsBufferMemory => 'బఫర్ మెమరీ';

  @override
  String get playbackStatsRebuffers => 'రీబఫర్‌లు';

  @override
  String get keyboardShortcutsTitle => 'కీబోర్డ్ షార్ట్‌కట్‌లు';

  @override
  String get keyboardShortcutsSubtitle =>
      'యాప్, వీడియో ప్లేయర్ మరియు రీడర్ కోసం కీలు';

  @override
  String get keyboardShortcutsPlayerHint =>
      'వీడియో ప్లే అవుతున్నప్పుడు ప్లేయర్‌ను వదిలి వెళ్లకుండానే ఈ జాబితాను చూడటానికి ? లేదా F1 నొక్కండి.';

  @override
  String get keyboardShortcutsSectionApp => 'అన్నిచోట్లా';

  @override
  String get keyboardShortcutsSectionAppScope => 'ఏ స్క్రీన్‌లోనైనా';

  @override
  String get keyboardShortcutsSectionPlayer => 'వీడియో ప్లేయర్';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'వీడియో తెరిచి ఉన్నప్పుడు, ప్లే అవుతున్నప్పుడు లేదా పాజ్ చేసినప్పుడు';

  @override
  String get keyboardShortcutsSectionReader => 'పుస్తకం మరియు కామిక్ రీడర్';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'పుస్తకం లేదా కామిక్ చదువుతున్నప్పుడు';

  @override
  String get keyNameArrowKeys => 'బాణం కీలు';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'బ్యాక్‌స్పేస్';

  @override
  String get keyNameDelete => 'తొలగించండి';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'హోమ్';

  @override
  String get keyNameEnd => 'ముగింపు';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'స్క్రోల్ వీల్';

  @override
  String get shortcutMoveFocus => 'అంశాల మధ్య కదలండి';

  @override
  String get shortcutActivate => 'ఎంచుకున్న అంశాన్ని తెరవండి';

  @override
  String get shortcutGoBack => 'వెనుకకు వెళ్లండి';

  @override
  String get shortcutToggleFullscreen => 'ఫుల్‌స్క్రీన్ ఆన్ లేదా ఆఫ్ చేయండి';

  @override
  String get shortcutQuit => 'Moonfin నుండి నిష్క్రమించండి';

  @override
  String get shortcutPlayPause => 'ప్లే లేదా పాజ్ చేయండి';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'నియంత్రణలను చూపండి, లేదా ఇప్పటికే కనిపిస్తుంటే ప్లే/పాజ్ చేయండి';

  @override
  String get shortcutSeekBack =>
      'వెనుకకు స్కిప్ చేయండి (ఎక్కువ దూరం కోసం నొక్కి పట్టుకోండి)';

  @override
  String get shortcutSeekForward =>
      'ముందుకు స్కిప్ చేయండి (ఎక్కువ దూరం కోసం నొక్కి పట్టుకోండి)';

  @override
  String get shortcutVolumeUp => 'వాల్యూమ్ పెంచండి';

  @override
  String get shortcutVolumeDown => 'వాల్యూమ్ తగ్గించండి';

  @override
  String get shortcutMute => 'మ్యూట్ లేదా అన్‌మ్యూట్ చేయండి';

  @override
  String get shortcutToggleSubtitles => 'సబ్‌టైటిల్స్ ఆన్ లేదా ఆఫ్ చేయండి';

  @override
  String get shortcutSlower => 'వేగం తగ్గించండి';

  @override
  String get shortcutFaster => 'వేగం పెంచండి';

  @override
  String get shortcutPlaybackInfo => 'ప్లేబ్యాక్ సమాచారాన్ని చూపండి';

  @override
  String get shortcutMpvStats => 'mpv గణాంకాలను ఆన్ లేదా ఆఫ్ చేయండి';

  @override
  String get shortcutRecropBlackBars => 'నల్లని అంచులను మళ్లీ క్రాప్ చేయండి';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'ఫుల్‌స్క్రీన్ నుండి నిష్క్రమించండి, లేదా ఫుల్‌స్క్రీన్‌లో లేకపోతే ఆపండి';

  @override
  String get shortcutHideControls => 'నియంత్రణలను దాచండి';

  @override
  String get shortcutStopPlayback => 'ప్లేబ్యాక్ ఆపండి';

  @override
  String get shortcutNextItem => 'తదుపరి అంశం';

  @override
  String get shortcutPreviousItem => 'మునుపటి అంశం';

  @override
  String get shortcutSkipSegment =>
      'కనిపించినప్పుడు ఇంట్రో లేదా క్రెడిట్స్‌ను దాటవేయండి';

  @override
  String get shortcutShowShortcuts => 'ఈ జాబితాను చూపండి';

  @override
  String get shortcutNextPage => 'తదుపరి పేజీ';

  @override
  String get shortcutPreviousPage => 'మునుపటి పేజీ';

  @override
  String get shortcutScrollPage => 'పేజీని స్క్రోల్ చేయండి (ఈ-బుక్స్)';

  @override
  String get shortcutFirstPage => 'మొదటి పేజీ, లేదా అధ్యాయం ప్రారంభం';

  @override
  String get shortcutLastPage => 'చివరి పేజీ, లేదా అధ్యాయం ముగింపు';

  @override
  String get shortcutZoom => 'జూమ్ ఇన్ లేదా అవుట్ చేయండి (కామిక్స్)';

  @override
  String get shortcutResetZoom => 'జూమ్ రీసెట్ చేయండి (కామిక్స్)';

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
  String get videoRenderer => 'వీడియో రెండరర్';

  @override
  String get videoRendererDescription =>
      'నేటివ్ విండో వీడియోను అత్యంత సాఫీగా ప్లే చేస్తుంది మరియు HDRని మార్పు లేకుండా డిస్‌ప్లేకు పంపుతుంది. వీడియో సరిగ్గా కనిపించకపోతే మరొక ఎంపికను ప్రయత్నించండి.';

  @override
  String get videoRendererNativeWindow => 'నేటివ్ విండో (సిఫార్సు చేయబడింది)';

  @override
  String get videoRendererNativeHdrOnly => 'HDR కోసం మాత్రమే నేటివ్ విండో';

  @override
  String get videoRendererInApp => 'యాప్‌లోనే (లెగసీ)';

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
  String get bookReadingUnavailableTitle =>
      'Apple TVలో పుస్తకాలు చదవడం సాధ్యం కాదు';

  @override
  String get bookReadingUnavailableMessage =>
      'చదవడానికి ఫోన్, టాబ్లెట్ లేదా కంప్యూటర్‌లోని Moonfinలో దీనిని తెరవండి. ఆడియోబుక్‌లు ఇక్కడే ప్లే అవుతాయి.';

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
  String get noProgramData => 'ప్రోగ్రామ్ వివరాలు లేవు';

  @override
  String get liveBadge => 'ప్రత్యక్ష ప్రసారం';

  @override
  String get liveTvJumpToLive => 'లైవ్‌కు వెళ్లండి';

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
    return 'తదుపరి సిరీస్ రికార్డింగ్: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'సిరీస్ రికార్డింగ్ షెడ్యూల్ అయింది, కానీ గైడ్‌లో రాబోయే ఎపిసోడ్లు లేవు';

  @override
  String get seriesRecordingSkipsShowing =>
      'సిరీస్ రికార్డింగ్ ఈ ప్రసారాన్ని దాటవేస్తుంది';

  @override
  String get seriesRecordingEpisodesQuestion => 'ఏ ఎపిసోడ్లు రికార్డ్ చేయాలి?';

  @override
  String get seriesRecordingAllEpisodes => 'అన్ని ఎపిసోడ్‌లు';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'పునఃప్రసారాలతో సహా అన్ని ప్రసారాలు';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'ఇంకా రికార్డ్ కాని ఎపిసోడ్లు';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'మీ లైబ్రరీలో ఇప్పటికే ఉన్న ఎపిసోడ్లను దాటవేసి, ప్రతి ఎపిసోడ్‌ను ఒకసారి మాత్రమే రికార్డ్ చేస్తుంది';

  @override
  String get seriesRecordingNewEpisodesOnly => 'కొత్త ఎపిసోడ్లు మాత్రమే';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'మొదటి ప్రసారాలు మాత్రమే, పునఃప్రసారాలు లేవు';

  @override
  String get seriesRecordingSettings => 'సిరీస్ సెట్టింగ్‌లు';

  @override
  String get seriesRecordingUpdated => 'సిరీస్ రికార్డింగ్ అప్‌డేట్ అయింది';

  @override
  String get failedToUpdateSeriesRecording =>
      'సిరీస్ రికార్డింగ్‌ను అప్‌డేట్ చేయడం సాధ్యం కాలేదు';

  @override
  String get recordCurrentEpisode => 'ఈ ఎపిసోడ్‌ను రికార్డ్ చేయండి';

  @override
  String get recordCurrentProgram => 'ఈ కార్యక్రమాన్ని రికార్డ్ చేయండి';

  @override
  String get cancelCurrentRecording => 'ఈ రికార్డింగ్‌ను రద్దు చేయండి';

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
  String get recordSeries => 'సిరీస్ రికార్డ్ చేయండి';

  @override
  String get seriesSetToRecord => 'సిరీస్ రికార్డింగ్ కోసం సెట్ చేయబడింది';

  @override
  String get seriesRecordingCancelled => 'సిరీస్ రికార్డింగ్ రద్దు చేయబడింది';

  @override
  String get unableToCreateSeriesRecording =>
      'సిరీస్ రికార్డింగ్‌ను క్రియేట్ చేయడం సాధ్యం కాలేదు';

  @override
  String get watch => 'చూడండి';

  @override
  String get watchChannelLive => 'ఛానెల్‌ను లైవ్‌లో చూడండి';

  @override
  String get liveTvWatchFromStart => 'మొదటి నుండి చూడండి';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'ఈ కార్యక్రమం రికార్డ్ అవుతోంది, కాబట్టి మీరు దీన్ని మొదటి నుండి చూడవచ్చు.';

  @override
  String get close => 'మూసివేయండి';

  @override
  String failedToPlayChannel(String name) {
    return '$nameను ప్లే చేయడం విఫలమైంది';
  }

  @override
  String get playbackStreamLost =>
      'ప్లేబ్యాక్ ఆగిపోయింది, పునరుద్ధరించడం సాధ్యం కాలేదు.';

  @override
  String get playbackVideoUnsupported =>
      'ఈ పరికరం ఈ వీడియో ఫార్మాట్‌ను ప్లే చేయలేదు. ఎక్స్‌టర్నల్ ప్లేయర్‌ను ప్రయత్నించండి.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'మళ్లీ కనెక్ట్ అవుతోంది… ($totalలో $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'డిస్‌ప్లేను $fps fpsకి మ్యాచ్ చేస్తోంది…';
  }

  @override
  String get playerLoadingStream => 'స్ట్రీమ్ లోడ్ అవుతోంది...';

  @override
  String get playerStoppingPrevious => 'మునుపటి ప్లేబ్యాక్ ఆపుతోంది...';

  @override
  String get playerRestoringPosition => 'ఆపిన చోటుకు వెళ్తోంది...';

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
    return '$sourcesలో ఇంకా వెతుకుతోంది';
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
    return 'ఎపిసోడ్ $first-$last';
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
  String get activeDownloads => 'యాక్టివ్ డౌన్‌లోడ్‌లు';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలు',
      one: '1 అంశం',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limitలో $used';
  }

  @override
  String get savedMediaSelectItems => 'అంశాలను ఎంచుకోండి';

  @override
  String get savedMediaNoDownloads => 'ఇంకా ఏదీ సేవ్ చేయలేదు';

  @override
  String get savedMediaNoDownloadsDetail =>
      'మీరు ప్రారంభించే డౌన్‌లోడ్‌లు ఇక్కడ కనిపిస్తాయి, ఇంటర్నెట్ లేకపోయినా ప్లే అవుతాయి.';

  @override
  String get savedMediaNoActiveDownloads =>
      'ప్రస్తుతం ఏదీ డౌన్‌లోడ్ కావడం లేదు';

  @override
  String get savedMediaNoResults => 'ఆ శోధనకు సరిపోయే డౌన్‌లోడ్‌లు ఏవీ లేవు';

  @override
  String get savedMediaPlayFromStart => 'మొదటి నుండి ప్లే చేయండి';

  @override
  String get savedMediaGoToDetails => 'వివరాలకు వెళ్ళండి';

  @override
  String get savedMediaDeleteDownload => 'డౌన్‌లోడ్‌ను తొలగించండి';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$seasonని తొలగించండి';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఎపిసోడ్లను తొలగించండి',
      one: '1 ఎపిసోడ్‌ను తొలగించండి',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'సిరీస్‌ను తెరవండి';

  @override
  String get savedMediaPlayNextUnwatched => 'తదుపరి చూడని ఎపిసోడ్ ప్లే చేయండి';

  @override
  String get savedMediaRead => 'చదవండి';

  @override
  String get savedMediaCancelDownload => 'డౌన్‌లోడ్‌ను రద్దు చేయండి';

  @override
  String get sortBySize => 'పరిమాణం';

  @override
  String get sortByName => 'పేరు';

  @override
  String get sortByDateAdded => 'జోడించిన తేదీ';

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
  String get settingsSearchHint => 'సెట్టింగ్‌లలో వెతకండి';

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
  String get focusColorThemeDefault => 'థీమ్ డిఫాల్ట్';

  @override
  String get watchedIndicators => 'సూచికలను వీక్షించారు';

  @override
  String get showPosterLabels => 'పోస్టర్ లేబుల్స్';

  @override
  String get showPosterLabelsSubtitle =>
      'పోస్టర్‌లపై 4K లేదా HDR వంటి లేబుల్‌లను చూపండి.';

  @override
  String get always => 'ఎల్లప్పుడూ';

  @override
  String get mixedRowsOnly => 'మిశ్రమ వరుసలలో మాత్రమే';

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
  String get loadingAnimation => 'లోడింగ్ యానిమేషన్';

  @override
  String get loadingAnimationDescription =>
      'Moonfin అంతటా ఉపయోగించే లోడింగ్ యానిమేషన్‌లను అనుకూలీకరించండి';

  @override
  String get loadingAnimationConfiguration => 'లోడింగ్ యానిమేషన్ కాన్ఫిగరేషన్';

  @override
  String get loadingAnimationImage => 'చిత్రం';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin లోగో';

  @override
  String get loadingAnimationImageSpinner => 'స్పిన్నర్';

  @override
  String get loadingAnimationImageRunner => 'రన్నర్';

  @override
  String get loadingAnimationImageMoonPhases => 'చంద్ర దశలు';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin దశలు';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin దశలు';

  @override
  String get loadingAnimationSize => 'యానిమేషన్ పరిమాణం';

  @override
  String get loadingAnimationSizeThumbnail => 'సూక్ష్మచిత్రం';

  @override
  String get loadingAnimationSizeSmall => 'చిన్నది';

  @override
  String get loadingAnimationSizeMedium => 'మధ్యస్థం';

  @override
  String get loadingAnimationSizeLarge => 'పెద్దది';

  @override
  String get loadingAnimationPosition => 'యానిమేషన్ స్థానం';

  @override
  String get loadingAnimationPositionTopLeft => 'పైన-ఎడమవైపు';

  @override
  String get loadingAnimationPositionTopCenter => 'పైన-మధ్యలో';

  @override
  String get loadingAnimationPositionTopRight => 'పైన-కుడివైపు';

  @override
  String get loadingAnimationPositionMiddleLeft => 'మధ్య-ఎడమ';

  @override
  String get loadingAnimationPositionMiddle => 'మధ్య';

  @override
  String get loadingAnimationPositionMiddleRight => 'మధ్య-కుడి';

  @override
  String get loadingAnimationPositionBottomLeft => 'కింద-ఎడమవైపు';

  @override
  String get loadingAnimationPositionBottomCenter => 'కింద-మధ్యలో';

  @override
  String get loadingAnimationPositionBottomRight => 'కింద-కుడివైపు';

  @override
  String get loadingAnimationPositionBouncing => 'బౌన్సింగ్';

  @override
  String get loadingAnimationSpeed => 'యానిమేషన్ వేగం';

  @override
  String get loadingAnimationSpeedSlow => 'నెమ్మదిగా';

  @override
  String get loadingAnimationSpeedModerate => 'మధ్యస్థం';

  @override
  String get loadingAnimationSpeedFast => 'వేగంగా';

  @override
  String get loadingAnimationSpeedUltra => 'అల్ట్రా';

  @override
  String get showLoadingAnimationText => 'టెక్స్ట్ చూపండి';

  @override
  String get loadingAnimationPreview => 'ప్రివ్యూ';

  @override
  String get snow => 'మంచు';

  @override
  String get fireworks => 'బాణసంచా';

  @override
  String get confetti => 'కాన్ఫెట్టి';

  @override
  String get fallingLeaves => 'ఫాలింగ్ లీవ్స్';

  @override
  String get seasonalChristmas => 'క్రిస్మస్';

  @override
  String get seasonalPetals => 'వసంత పూల రేకులు';

  @override
  String get seasonalFireflies => 'మిణుగురు పురుగులు';

  @override
  String get seasonalHalloween => 'హాలోవీన్';

  @override
  String get seasonalDensity => 'సాంద్రత';

  @override
  String get seasonalDensityLight => 'తేలికపాటి';

  @override
  String get seasonalDensityNormal => 'సాధారణ';

  @override
  String get seasonalDensityHeavy => 'దట్టంగా';

  @override
  String get seasonalFollower => 'ఫోకస్ ఫాలోయర్';

  @override
  String get seasonalFollowerDescription =>
      'హోమ్‌లో మీరు ఎంచుకున్నదాని వెంట, హాలోవీన్ ప్లాన్‌చెట్ వంటి పండుగ చిహ్నం కదులుతుంది';

  @override
  String get seasonalFollowerPointerDescription =>
      'హోమ్‌లో మౌస్ పాయింటర్ స్థానంలో హాలోవీన్ ప్లాంచెట్ వంటి పండుగ చిహ్నం కనిపిస్తుంది';

  @override
  String get seasonalRow => 'సీజనల్ వరుస';

  @override
  String get seasonalRowDescription =>
      'అందుబాటులో ఉన్నప్పుడు Seerr సూచనలతో పాటు, మీ లైబ్రరీలోని హాలిడే సినిమాల వరుసను చూపండి.';

  @override
  String get seasonalRowSubtitle => 'సీజనల్';

  @override
  String get seasonalRowCountry => 'దేశం';

  @override
  String get seasonalRowCountryAuto => 'ఆటోమేటిక్';

  @override
  String get countryUnitedStates => 'యునైటెడ్ స్టేట్స్';

  @override
  String get countryCanada => 'కెనడా';

  @override
  String get seasonalRowCountryOther => 'ఇతర';

  @override
  String get seasonalRowHolidays => 'సెలవులు';

  @override
  String get seasonalRowHolidaysHint =>
      'సెలవుదినం వరుసను దాచడానికి దాని టిక్ తీసివేయండి.';

  @override
  String get seasonalRowAllYear => 'ఏడాది పొడవునా చూపండి';

  @override
  String get seasonalRowAllYearDescription =>
      'సెలవు తేదీలు కాని రోజుల్లోనూ సెలవుదిన వరుసను చూపండి, ప్రతి రోజు టిక్ చేసిన వేరే సెలవుదినం కనిపిస్తుంది.';

  @override
  String get holidayNewYear => 'నూతన సంవత్సరం';

  @override
  String get holidayValentines => 'వాలెంటైన్స్ డే';

  @override
  String get holidayEaster => 'ఈస్టర్';

  @override
  String get holidayPride => 'ప్రైడ్';

  @override
  String get holidayHalloween => 'హాలోవీన్';

  @override
  String get holidayThanksgiving => 'థాంక్స్‌గివింగ్';

  @override
  String get holidayChristmas => 'క్రిస్మస్ సినిమాలు';

  @override
  String get holidayLunarNewYear => 'చాంద్రమాన నూతన సంవత్సరం';

  @override
  String get holidayDiwali => 'దీపావళి';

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
  String get detailsBackgroundOpacity => 'బ్యాక్‌గ్రౌండ్ ఒపాసిటీ';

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
  String get cropBlackBars => 'నల్లటి అంచులను క్రాప్ చేయండి';

  @override
  String get settingsCropBlackBarsDescription =>
      'ప్లేబ్యాక్ మొదలైన తర్వాత ఎన్‌కోడ్ చేసిన లెటర్‌బాక్స్ అంచులను గుర్తించి, వాటిని క్రాప్ చేసి స్క్రీన్ నిండా చూపిస్తుంది. ప్లేయర్ జూమ్ బటన్ నుండి మళ్లీ క్రాప్ చేయండి.';

  @override
  String get cropBlackBarsRecropInterval => 'మళ్లీ క్రాప్ చేసే విరామం';

  @override
  String get cropBlackBarsOnce => 'ప్రారంభంలో ఒకసారి';

  @override
  String get cropBlackBarsEverySecond => 'ప్రతి సెకనుకు';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'ప్లేబ్యాక్ సమయంలో యాస్పెక్ట్ రేషియో మార్పులను అనుసరిస్తుంది.';

  @override
  String get playerRecroppingBlackBars =>
      'నల్లటి అంచులను మళ్లీ క్రాప్ చేస్తోంది';

  @override
  String get playerBlackBarsCropped => 'నల్లటి అంచులు క్రాప్ అయ్యాయి';

  @override
  String get playerNoBlackBarsFound => 'నల్లటి అంచులు ఏవీ కనిపించలేదు';

  @override
  String get playerBlackBarsNotDetected =>
      'నల్లటి అంచులను గుర్తించలేకపోయాము. కాస్త వెలుతురు ఉన్న సన్నివేశంలో మళ్లీ ప్రయత్నించండి';

  @override
  String get stretch => 'సాగదీయండి';

  @override
  String get refreshRateSwitching => 'రిఫ్రెష్ రేట్ స్విచింగ్';

  @override
  String get disabled => 'నిలిపివేయబడింది';

  @override
  String get manual => 'మాన్యువల్';

  @override
  String get autoDetect => 'ఆటో డిటెక్ట్';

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
  String get trickplayDisplayStyleSingle => 'ఒకే థంబ్‌నెయిల్';

  @override
  String get trickplayDisplayStyleStrip => 'ఫిల్మ్‌స్ట్రిప్';

  @override
  String get trickplayModeFull => 'పూర్తి స్క్రీన్';

  @override
  String get trickplaySettingsPreviewHint =>
      'స్క్రబ్బింగ్ ప్రివ్యూ చూడటానికి స్లైడర్‌ను లాగండి';

  @override
  String get trickplayPreviewScale => 'ప్రివ్యూ పరిమాణం';

  @override
  String get trickplayVerticalOffset => 'సీక్‌బార్ నుండి దూరం';

  @override
  String get trickplayFollowScrubPosition => 'స్క్రబ్ స్థానాన్ని అనుసరించండి';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'మధ్యలో ఉండిపోకుండా, మీరు స్క్రబ్ చేస్తున్నప్పుడు ప్రివ్యూ సీక్‌బార్ వెంట కదులుతుంది';

  @override
  String get trickplayPauseWhileScrubbing => 'స్క్రబ్ చేసేటప్పుడు పాజ్';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'మీరు సీక్ చేస్తున్నప్పుడు ప్లేబ్యాక్ పాజ్ అవుతుంది, ప్లే నొక్కినప్పుడు కొనసాగుతుంది. ఆపకుండా ప్లే చేస్తూ నేరుగా కొత్త సమయానికి వెళ్లడానికి దీన్ని ఆఫ్ చేయండి';

  @override
  String get showDescriptionOnPause => 'పాజ్‌లో వివరణను చూపు';

  @override
  String get dimVideoShowOverview =>
      'వీడియోను మసకబారండి మరియు పాజ్ చేయబడినప్పుడు స్థూలదృష్టి వచనాన్ని చూపండి';

  @override
  String get showChapterMarkers => 'అధ్యాయ గుర్తులు';

  @override
  String get showChapterMarkersDescription =>
      'సీక్ బార్‌పై ప్రతి అధ్యాయం మొదలయ్యే చోటును గుర్తించండి';

  @override
  String get osdLockButton => 'OSD లాక్ బటన్';

  @override
  String get osdLockButtonDescription =>
      'ఎక్కువసేపు నొక్కినంత వరకు టచ్ ఇన్‌పుట్‌ను నిరోధించే లాక్ బటన్‌ను చూపండి';

  @override
  String get playerSwipeGestures => 'వాల్యూమ్, బ్రైట్‌నెస్ స్వైప్‌లు';

  @override
  String get playerSwipeGesturesDescription =>
      'ఎడమ వైపు బ్రైట్‌నెస్, కుడి వైపు వాల్యూమ్ మార్చడానికి ప్లేయర్‌పై పైకి లేదా కిందికి స్లైడ్ చేయండి';

  @override
  String get playerSwipeSeek => 'సీక్ చేయడానికి స్వైప్ చేయండి';

  @override
  String get playerSwipeSeekDescription =>
      'కంట్రోల్స్ దాచి ఉన్నప్పుడు వెనుకకు లేదా ముందుకు వెళ్ళడానికి ప్లేయర్‌పై ఎడమ లేదా కుడి వైపుకు స్లైడ్ చేయండి';

  @override
  String get invertGestureIndicators =>
      'జెస్చర్ ఇండికేటర్‌లను వ్యతిరేక వైపు చూపండి';

  @override
  String get invertGestureIndicatorsDescription =>
      'బ్రైట్‌నెస్, వాల్యూమ్ ఇండికేటర్‌లను స్వైప్ చేసిన వైపునే లేదా వ్యతిరేక వైపు స్క్రీన్‌పై చూపండి';

  @override
  String get gestureIndicatorSame => 'అదే వైపు';

  @override
  String get gestureIndicatorInverted => 'వ్యతిరేక వైపు';

  @override
  String get osdButtons => 'ప్లేయర్ బటన్లు';

  @override
  String get osdButtonsDescription =>
      'ప్లేయర్‌లో ఏ బటన్‌లు కనిపించాలో ఎంచుకోండి';

  @override
  String get osdButtonsSectionDescription =>
      'ప్లేబ్యాక్ కంట్రోల్స్ ఎల్లప్పుడూ కనిపిస్తాయి. కింద ఉన్నవన్నీ మీ ఇష్టం, ప్రతి రకమైన పరికరానికి దాని సొంత జాబితా ఉంటుంది.';

  @override
  String get detailButtons => 'యాక్షన్ బటన్లు';

  @override
  String get detailButtonsDescription =>
      'వివరాల స్క్రీన్‌లో ఏ బటన్‌లు కనిపించాలో ఎంచుకోండి';

  @override
  String get detailButtonsSectionDescription =>
      'ప్లే ఎల్లప్పుడూ మొదట ఉంటుంది, లాక్ చేసిన బటన్‌లు ఎల్లప్పుడూ కనిపిస్తాయి. మిగిలినవన్నీ మీ ఇష్టం, ప్రతి రకమైన పరికరానికి దాని సొంత జాబితా ఉంటుంది.';

  @override
  String get actionButtonsOnScreen => 'స్క్రీన్‌పై యాక్షన్ బటన్లు';

  @override
  String get actionButtonsOnScreenDescription =>
      '\'మరిన్ని చర్యలు\' మెనూలోకి చేరే ముందు ఎన్ని యాక్షన్ బటన్లు కనిపించాలో అనుకూలీకరించండి.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage గరిష్ఠంగా 5 బటన్‌లను, Quick Look 6 బటన్‌లను, Frost స్క్రీన్‌ను బట్టి 5 లేదా 6 బటన్‌లను చూపిస్తుంది. మిగిలినవి \'మరిన్ని\' కింద ఉంటాయి.';

  @override
  String get actionButtonsOnScreenAuto => 'ఆటో (థీమ్ డిఫాల్ట్)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (ప్లే మాత్రమే)';

  @override
  String get actionButtonsOnScreenAll => 'అన్నీ (అడ్డంగా స్క్రోల్)';

  @override
  String get detailMetadata => 'మెటాడేటా రో';

  @override
  String get detailMetadataDescription =>
      'వివరాల స్క్రీన్‌లో కనిపించే మెటాడేటాను ఎంచుకుని, క్రమబద్ధీకరించండి';

  @override
  String get detailMetadataSectionDescription =>
      'మెటాడేటా అంశాలను ఆన్ లేదా ఆఫ్ చేసి, వివరాల స్క్రీన్‌పై అవి కనిపించే క్రమాన్ని సెట్ చేసుకోండి. ప్రతి రకమైన పరికరానికి దాని సొంత జాబితా ఉంటుంది.';

  @override
  String get detailMetadataYear => 'విడుదల సంవత్సరం';

  @override
  String get detailMetadataParentalRating => 'వయోపరిమితి రేటింగ్';

  @override
  String get detailMetadataRuntimeAndSeasons => 'నిడివి & సీజన్లు';

  @override
  String get detailMetadataStatus => 'సిరీస్ స్థితి';

  @override
  String get detailMetadataStatusSubtitle =>
      'సిరీస్ కొనసాగుతోందా, ముగిసిందా లేదా మళ్లీ వస్తోందా అనేది చూపిస్తుంది';

  @override
  String get detailMetadataGenres => 'శైలులు';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr లభ్యత';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr నుండి అభ్యర్థన, మీడియా అందుబాటు స్థితిని చూపిస్తుంది';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'రాబోయే ఎపిసోడ్లు';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'రాబోయే విడుదల తేదీలను చూపించడానికి Sonarr మరియు TMDBలను ఉపయోగిస్తుంది';

  @override
  String get detailSections => 'విభాగాలు';

  @override
  String get detailSectionsDescription =>
      'వివరాల స్క్రీన్‌లోని ఏ విభాగాలు కనిపించాలో ఎంచుకోండి';

  @override
  String get detailSectionsScreenDescription =>
      'ప్రస్తుత వివరాల స్క్రీన్ స్టైల్ చూపగల విభాగాలు మాత్రమే ఇక్కడ కనిపిస్తాయి. ఒక విభాగాన్ని దాస్తే, అది ఉన్న ప్రతి స్టైల్‌లోనూ దాచబడుతుంది.';

  @override
  String get detailSectionGroupHeader => 'హెడర్';

  @override
  String get detailSectionGroupSections => 'విభాగాలు';

  @override
  String get detailSectionGroupPerson => 'వ్యక్తి పేజీలు';

  @override
  String get detailSectionGroupCollection => 'కలెక్షన్ పేజీలు';

  @override
  String get detailSectionGroupOther => 'ఇతర';

  @override
  String get detailSectionLogo => 'లోగో';

  @override
  String get detailSectionLogoSubtitle =>
      'ఆఫ్‌లో ఉన్నప్పుడు టైటిల్‌ను టెక్స్ట్‌గా చూపుతుంది';

  @override
  String get detailSectionTagline => 'ట్యాగ్‌లైన్';

  @override
  String get detailSectionPoster => 'పోస్టర్';

  @override
  String get detailSectionVersionBadge => 'వెర్షన్ బ్యాడ్జ్';

  @override
  String get detailSectionUpNext => 'తదుపరి';

  @override
  String get detailSectionLyrics => 'సాహిత్యం';

  @override
  String get detailSectionCast => 'కాస్ట్ చేయండి';

  @override
  String get detailSectionCastSubtitle => 'కలెక్షన్ పేజీలలో కూడా';

  @override
  String get detailSectionCrew => 'దర్శకులు & రచయితలు';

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
      'ఇలాంటి ఆల్బమ్‌లు మరియు ఆర్టిస్టులు కూడా';

  @override
  String get detailSectionMoreEpisodes => 'మరిన్ని ఎపిసోడ్లు';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'ఎపిసోడ్ పేజీల్లో';

  @override
  String get detailSectionMediaInfo => 'మీడియా సమాచారం';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ఫైల్, స్ట్రీమ్‌లు మరియు డైరెక్ట్ ప్లే తనిఖీ';

  @override
  String get detailSectionSeerrGenresTags => 'శైలులు & ట్యాగ్‌లు';

  @override
  String get detailSectionSeerrStats => 'గణాంకాలు';

  @override
  String get detailSectionSeerrStreaming => 'స్ట్రీమింగ్ సేవలు';

  @override
  String get seerrStreamingOn => 'ఇక్కడ స్ట్రీమింగ్ అవుతోంది';

  @override
  String get detailSectionSeerrRecommendations => 'సిఫార్సులు';

  @override
  String get detailSectionSeerrSimilar => 'ఇలాంటి టైటిళ్లు';

  @override
  String get detailSectionSeerrCollection => 'కలెక్షన్ బ్యానర్';

  @override
  String get detailSectionSeerrPersonAppearances => 'నటించినవి';

  @override
  String get detailSectionSeerrPersonCrew => 'సాంకేతిక బృందం క్రెడిట్స్';

  @override
  String get detailSectionPersonPagesSubtitle => 'వ్యక్తి పేజీల్లో';

  @override
  String get detailSectionBiography => 'జీవిత చరిత్ర';

  @override
  String get detailSectionBirthplace => 'జన్మస్థలం';

  @override
  String get detailSectionPersonLinks => 'లింక్‌లు';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB, సోషల్ మీడియా';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist స్టైల్ Spotlightకు వదిలేసే పేజీలలో కనిపిస్తుంది';

  @override
  String get detailSectionGuestAppearances => 'అతిథి పాత్రలు';

  @override
  String get detailSectionMusicVideos => 'మ్యూజిక్ వీడియోలు';

  @override
  String get detailSectionPlaylistOrder => 'ప్లేలిస్ట్ క్రమం';

  @override
  String get detailSectionBookGenres => 'పుస్తక శైలులు';

  @override
  String get detailSectionPhotoExif => 'ఫోటో వివరాలు';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'తదుపరి: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'ఈరోజు';

  @override
  String get upcomingEpisodeTomorrow => 'రేపు';

  @override
  String get radarrCalendarRow => 'రాబోయే సినిమాలు (Radarr)';

  @override
  String get sonarrCalendarRow => 'రాబోయే టీవీ షోలు (Sonarr)';

  @override
  String get mergedCalendarRow => 'రాబోయే విడుదలలు';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr మరియు Sonarr క్యాలెండర్లు';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr క్యాలెండర్';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr క్యాలెండర్';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days రోజుల్లో',
      one: 'రేపు',
      zero: 'ఈరోజు',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'థియేటర్';

  @override
  String get calendarReleaseDigital => 'డిజిటల్';

  @override
  String get calendarReleasePhysical => 'ఫిజికల్';

  @override
  String get upcomingCalendars => 'రాబోయే క్యాలెండర్‌లు';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr మరియు Sonarr వరుసలలో ఏమి చూపాలో ఎంచుకోండి.';

  @override
  String get radarrCalendarShowCinema => 'రాబోయే థియేటర్ విడుదలలను చూపండి';

  @override
  String get radarrCalendarShowDigital => 'రాబోయే డిజిటల్ విడుదలలను చూపండి';

  @override
  String get radarrCalendarShowPhysical => 'రాబోయే ఫిజికల్ విడుదలలను చూపండి';

  @override
  String get calendarShowReleaseDate => 'హోమ్ స్క్రీన్‌పై విడుదల తేదీని చూపండి';

  @override
  String get radarrCalendarHideDownloaded =>
      'సర్వర్‌లో ఇప్పటికే ఉన్న సినిమాలను దాచండి';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'ఎపిసోడ్ సమాచారాన్ని చూపండి';

  @override
  String get sonarrCalendarHideDownloaded =>
      'సర్వర్‌లో ఇప్పటికే ఉన్న ఎపిసోడ్లను దాచండి';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr, Radarr క్యాలెండర్‌లను కలపండి';

  @override
  String get moveUp => 'పైకి తరలించు';

  @override
  String get moveDown => 'క్రిందికి తరలించు';

  @override
  String get buttonOrderHint =>
      'క్రమాన్ని మార్చడానికి బాణం గుర్తులను ఉపయోగించండి. రిమోట్‌లో ఎడమ, కుడి బటన్లు హైలైట్ చేసిన బటన్‌ను కదుపుతాయి. ఒకదాన్ని ఆఫ్ చేస్తే అది మిగిలిన వాటి కిందికి వెళ్తుంది.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'మీరు వాచ్ పార్టీలో ఉన్నప్పుడు మాత్రమే కనిపిస్తుంది';

  @override
  String get orientationLock => 'ఓరియంటేషన్ లాక్';

  @override
  String get fullscreen => 'ఫుల్‌స్క్రీన్';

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
      'భాషలను సరిపోల్చే ముందు ఫైల్‌లో డిఫాల్ట్‌గా గుర్తించిన ట్రాక్‌ను ఎంచుకోండి.';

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
  String get transcodeAudioCodecs => 'ట్రాన్స్‌కోడ్ ఆడియో కోడెక్‌లు';

  @override
  String get transcodeAudioCodecsDescription =>
      'ఈ ఫార్మాట్‌లలోని ఆడియోను సర్వర్ ఉన్నది ఉన్నట్లుగా పంపకుండా మారుస్తుంది.';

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
      'కంప్రెస్ చేసిన సరౌండ్ సౌండ్ మీ టీవీ లేదా రిసీవర్‌కు ఎలా చేరుతుందో నిర్ణయిస్తుంది.';

  @override
  String get settingsAudioDelayDecoded => 'ఆడియో ఆలస్యం (డీకోడ్ చేసినది)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'ఈ పరికరం ఆడియోను డీకోడ్ చేసినప్పుడు ప్రతి వీడియోకు వర్తిస్తుంది. మైనస్ విలువ ఇస్తే శబ్దం ముందుగా వినిపిస్తుంది.';

  @override
  String get settingsAudioDelayPassthrough => 'ఆడియో ఆలస్యం (పాస్‌త్రూ)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'ఆడియో మీ టీవీ లేదా రిసీవర్‌కు పాస్‌త్రూ అయినప్పుడు ప్రతి వీడియోకు వర్తిస్తుంది. మైనస్ విలువ ఇస్తే శబ్దం ముందుగా వినిపిస్తుంది.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'నిలిపివేయబడింది (ఎల్లప్పుడూ ఈ పరికరంలోనే డీకోడ్ అవుతుంది)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'ఆటో (గుర్తించిన పరికర మద్దతుకు అనుగుణంగా)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'మాన్యువల్ (కింది ఫార్మాట్‌లను ఎంచుకోండి)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'ఏ ఆడియో మీ రిసీవర్‌కు ఎలాంటి మార్పు లేకుండా చేరాలో మీ Apple పరికరం స్వయంగా నిర్ణయిస్తుంది. DTS, TrueHD ఎల్లప్పుడూ ముందుగా పరికరంలోనే డీకోడ్ అవుతాయి.';

  @override
  String get settingsAudioPassthroughOutput => 'పాస్‌త్రూ అవుట్‌పుట్';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI లింక్ కోసం బిట్‌స్ట్రీమ్‌లను ప్యాక్ చేసేది. ఈ పరికరంలో పాస్‌త్రూలో శబ్దం రాకపోయినా లేదా అవాంతరాలు ఉన్నా యాప్ ప్యాకర్‌ను ప్రయత్నించండి.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'ఆటోమేటిక్, సిస్టమ్ ప్యాకర్ (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'యాప్ ప్యాకర్ (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'యాప్ (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'TrueHDకు మాత్రమే యాప్ ప్యాకర్';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'యాప్ (TrueHD మాత్రమే)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'చాలా వరకు టీవీలు, రిసీవర్‌లతో పని చేస్తుంది. ఇక్కడి నుండి మొదలుపెట్టండి.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'ఆటోమేటిక్‌లో పాస్‌త్రూ శబ్దం రాకపోయినా లేదా అవాంతరాలు ఉన్నా దీన్ని ప్రయత్నించండి.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'ఆటోమేటిక్‌లో TrueHD ఆడియో Atmos లేకుండా ప్లే అవుతూ, యాప్ ప్యాకర్‌తో ఇతర ఫార్మాట్‌లు మొదలవ్వకపోతే దీన్ని ప్రయత్నించండి.';

  @override
  String get settingsAudioPassthroughFallback =>
      'శబ్దం లేని పాస్‌త్రూను డీకోడ్ చేయండి';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'అవుట్‌పుట్ పాస్‌త్రూ ట్రాక్‌ను ప్లే చేయలేక శబ్దం లేకుండా ఉంటే, దాన్ని ఈ పరికరంలోనే డీకోడ్ చేయండి.';

  @override
  String get settingsDownmixToStereoDescription =>
      'డీకోడ్ చేసిన ఆడియో మొత్తాన్ని రెండు ఛానెల్‌లుగా మిక్స్ చేయండి.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC)తో సహా E-AC-3 బిట్‌స్ట్రీమ్.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:Xతో సహా DTS-HD బిట్‌స్ట్రీమ్.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmosతో సహా TrueHD బిట్‌స్ట్రీమ్.';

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
  String get subtitleDownloadLanguages => 'సబ్‌టైటిల్ డౌన్‌లోడ్ భాషలు';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'సబ్‌టైటిల్స్ డౌన్‌లోడ్ చేసేటప్పుడు వెతకాల్సిన భాషలు (గరిష్ఠంగా 5). ఆటో అనేది మీ డిఫాల్ట్ సబ్‌టైటిల్ భాష లేదా వీడియో నుండి ఒక భాషను ఎంచుకుని వెతుకుతుంది.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'ప్రాధాన్య రెండవ సబ్‌టైటిల్ భాష';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'ఒకేసారి రెండవ సబ్‌టైటిల్ ట్రాక్‌ను కూడా చూపండి. ఆపై సబ్‌టైటిల్ మెను ముందుగా ప్రైమరీ లేదా సెకండరీ ట్రాక్ ఏదో అడుగుతుంది';

  @override
  String get defaultToNoSubtitles => 'ఉపశీర్షికలు లేవు డిఫాల్ట్';

  @override
  String get turnOffSubtitlesByDefault => 'ఉపశీర్షికలను డిఫాల్ట్‌గా ఆఫ్ చేయండి';

  @override
  String get subtitleSize => 'ఉపశీర్షిక పరిమాణం';

  @override
  String get primarySubtitleSlot => 'ప్రధాన ట్రాక్';

  @override
  String get secondarySubtitleSlot => 'రెండవ ట్రాక్';

  @override
  String get secondarySubtitleTrack => 'సెకండరీ సబ్‌టైటిల్స్';

  @override
  String get secondaryDelayAdjustment => 'రెండవ ఆలస్య సర్దుబాటు';

  @override
  String decreaseValue(String setting) {
    return '$setting తగ్గించండి';
  }

  @override
  String increaseValue(String setting) {
    return '$setting పెంచండి';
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
  String get semiTransparentWhite => 'అర్ధ-పారదర్శక తెలుపు';

  @override
  String get lightGray => 'లేత బూడిద రంగు';

  @override
  String get darkGray => 'ముదురు బూడిద రంగు';

  @override
  String get blue => 'నీలం';

  @override
  String get magenta => 'మెజెంటా';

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
    return '$profile రీసెట్ చేయాలా?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'ఇది సర్వర్ నుండి $profile ప్రొఫైల్‌ను తొలగిస్తుంది, ఈ పరికరంలో సింక్ చేసిన ప్రతి సెట్టింగ్‌ను దాని డిఫాల్ట్ విలువకు మారుస్తుంది.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'ఇది సర్వర్ నుండి సేవ్ చేసిన ప్రతి ప్రొఫైల్‌ను తొలగిస్తుంది, ఈ పరికరంలో సింక్ చేసిన ప్రతి సెట్టింగ్‌ను దాని డిఫాల్ట్ విలువకు మారుస్తుంది.';

  @override
  String profileReset(String profile) {
    return '$profile ప్రొఫైల్ డిఫాల్ట్‌లకు రీసెట్ అయింది.';
  }

  @override
  String get resetRatingsTitle => 'రేటింగ్‌లను రీసెట్ చేయాలా?';

  @override
  String get resetRatingsDescription =>
      'ఏ సోర్స్‌లు కనిపించాలి, అవి ఏ క్రమంలో ఉండాలి అనే వాటితో సహా ప్రతి రేటింగ్ సెట్టింగ్ దాని డిఫాల్ట్ విలువకు మారుతుంది.';

  @override
  String get ratingsReset => 'రేటింగ్‌లు డిఫాల్ట్‌లకు రీసెట్ అయ్యాయి.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile ప్రొఫైల్‌ను రీసెట్ చేయడం విఫలమైంది.';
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
  String get tvOfflineDownloads => 'ఆఫ్‌లైన్ డౌన్‌లోడ్‌లను ఎనేబుల్ చేయండి';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'అంశం పేజీలలో డౌన్‌లోడ్ ఎంపికలను చూపండి';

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
  String get sdCard => 'SD కార్డ్';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android కేవలం Moonfin సొంత ఫోల్డర్‌లలోనే సేవ్ చేయడానికి అనుమతిస్తుంది, ఈ పరికరంలో రిమూవబుల్ స్టోరేజ్ లేదు. డౌన్‌లోడ్‌లను ఇతర యాప్‌లు యాక్సెస్ చేయగల చోట ఉంచడానికి పైన ఉన్న \'డౌన్‌లోడ్స్ ఫోల్డర్‌లో సేవ్ చేయండి\' ఆప్షన్‌ను ఆన్ చేయండి.';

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
      'ట్రాన్స్‌కోడింగ్: మిగిలిన సమయం అందుబాటులో లేదు';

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
  String get showLiveTvButton => 'లైవ్ టీవీ బటన్‌ను చూపించండి';

  @override
  String get showDownloadsButton => 'డౌన్‌లోడ్‌ల బటన్‌ను చూపండి';

  @override
  String get showLibrariesInButton => 'టూల్‌బార్‌లో లైబ్రరీలను చూపండి';

  @override
  String get showLibrariesIndividually => 'లైబ్రరీలను విడిగా చూపించండి';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'లైబ్రరీల మెనూలో కాకుండా, ప్రతి లైబ్రరీని నావిగేషన్ బార్‌లో విడి బటన్‌గా చూపించండి';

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
  String get mediaBarOverlayColor => 'ఓవర్‌లే రంగు';

  @override
  String get mediaBarOverlayOpacity => 'ఓవర్‌లే ఒపాసిటీ';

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
  String get mergeLibrariesByType => 'సినిమా, టీవీ షో లైబ్రరీలను కలపండి';

  @override
  String get mergeLibrariesByTypeDescription =>
      'మల్టీ-సర్వర్ లైబ్రరీలు ఆన్‌లో ఉన్నప్పుడు, అన్ని సర్వర్‌లకు కలిపి ఒకే \'సినిమాలు\' లైబ్రరీ, ఒకే \'టీవీ షోలు\' లైబ్రరీ చూపండి. పలు సర్వర్‌లలో ఉన్న టైటిల్ ఒక్కసారే జాబితాలో కనిపిస్తుంది.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సర్వర్లలో',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return '$servers లో మార్పు జరగలేదు';
  }

  @override
  String get recentlyAddedAndReleased => 'ఇటీవల జోడించినవి, విడుదలైనవి';

  @override
  String get hideWatchedInRecentRows => 'చూసినవి దాచండి';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'ఇటీవల జోడించినవి, ఇటీవల విడుదలైనవి అనే హోమ్ వరుసల నుంచి చూసిన కంటెంట్‌ను దాచండి.';

  @override
  String get mergeRecentRowsByType =>
      'రకాన్ని బట్టి ఇటీవలి రోలను విలీనం చేయండి';

  @override
  String get mergeRecentRowsByTypeDescription =>
      '\'ఇటీవల జోడించినవి\' మరియు \'ఇటీవల విడుదలైనవి\' హోమ్ వరుసల కోసం ఒకే రకమైన వేర్వేరు లైబ్రరీలను కలపండి.';

  @override
  String get libraryView => 'లైబ్రరీ వీక్షణ';

  @override
  String get libraryStyle => 'వీడియో లైబ్రరీ స్టైల్';

  @override
  String get libraryStyleDescription =>
      'Classic అనేది ఐకాన్ బటన్‌లతో ఉండే అసలు హెడర్. Modernలో శోధన, లేబుల్ ఉన్న సార్ట్, గ్రూప్, ఫిల్టర్ బటన్‌లు ఒకే బార్‌లో ఉంటాయి. Dockedలో కంట్రోల్స్, అక్షరాలు పక్క ప్యానెల్‌లో ఉంటాయి.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Classic అనేది ఐకాన్ బటన్‌లతో ఉండే అసలు హెడర్. Modernలో శోధన కింద లేబుల్ ఉన్న సార్ట్, గ్రూప్, ఫిల్టర్ చిప్‌లు ఉంటాయి. Dockedలో కంట్రోల్స్ స్క్రీన్ కింది భాగంలో ఉండే బార్‌లో ఉంటాయి.';

  @override
  String get libraryStyleClassic => 'క్లాసిక్';

  @override
  String get libraryStyleModern => 'మోడర్న్';

  @override
  String get libraryStyleDocked => 'దిగువన అమర్చినది';

  @override
  String get bookLibraryStyle => 'పుస్తక లైబ్రరీ స్టైల్';

  @override
  String get bookLibraryStyleDescription =>
      'క్లాసిక్ అనేది ఫీచర్డ్ టైటిల్ కింద ఉన్న అసలు షెల్ఫ్‌లు. రీడింగ్ రూమ్ మీరు చదువుతున్న పుస్తకాలను పెద్ద కార్డులపై ముందుగా చూపుతుంది. బుక్‌స్టోర్ మొత్తం లైబ్రరీని గ్రిడ్‌లో బ్రౌజ్ చేసేలా చూపుతుంది.';

  @override
  String get bookLibraryStyleClassic => 'క్లాసిక్';

  @override
  String get bookLibraryStyleReadingRoom => 'రీడింగ్ రూమ్';

  @override
  String get bookLibraryStyleBookstore => 'బుక్‌స్టోర్';

  @override
  String get musicLibraryStyle => 'మ్యూజిక్ లైబ్రరీ శైలి';

  @override
  String get musicLibraryStyleDescription =>
      'క్లాసిక్ అనేది \'జంప్ బ్యాక్ ఇన్\' కార్డ్ కింద ఉన్న అసలు వరుసలు. క్విక్ యాక్సెస్ మీ ఇటీవలి ఆల్బమ్‌లు మరియు ప్లేలిస్ట్‌ల గ్రిడ్‌తో మొదలవుతుంది. ఇమ్మర్సివ్ మీరు ప్రస్తుతం వింటున్న ఆల్బమ్‌తో ప్రారంభమవుతుంది.';

  @override
  String get musicLibraryStyleClassic => 'క్లాసిక్';

  @override
  String get musicLibraryStyleQuickAccess => 'త్వరిత యాక్సెస్';

  @override
  String get musicLibraryStyleImmersive => 'ఇమ్మర్సివ్';

  @override
  String get jumpBackIn => 'మళ్లీ వినండి';

  @override
  String get yourPlaylists => 'మీ ప్లేలిస్ట్‌లు';

  @override
  String get fromThisAlbum => 'ఈ ఆల్బమ్ నుండి';

  @override
  String get searchMusic => 'మ్యూజిక్ వెతకండి';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సిరీస్‌లు',
      one: '1 సిరీస్',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count పురోగతిలో ఉన్నాయి';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మొత్తం $count టైటిల్‌లను చూడండి',
      one: '1 టైటిల్‌ను చూడండి',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'పుస్తకాలు వెతకండి';

  @override
  String get libraryShowLabel => 'చూపించేవి';

  @override
  String get libraryAToZ => 'A నుండి Z';

  @override
  String get libraryJumpToLetter => 'అక్షరానికి వెళ్లండి';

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
  String get libraryOrder => 'లైబ్రరీ క్రమం';

  @override
  String get libraryOrderSubtitle => 'మీ లైబ్రరీల క్రమాన్ని ఎంచుకోండి';

  @override
  String get libraryOrderDescription =>
      'నా మీడియా, ఇటీవల జోడించిన వరుసలు మరియు నావిగేషన్ బార్‌లో మీ లైబ్రరీలు ఇదే క్రమంలో కనిపిస్తాయి. ఈ క్రమం మీ సర్వర్ ఖాతాలో సేవ్ చేయబడుతుంది, కాబట్టి మీరు సైన్ ఇన్ చేసిన ఇతర యాప్‌లలోనూ ఇదే వర్తిస్తుంది.';

  @override
  String get libraryOrderTvHint =>
      'హైలైట్ చేసిన లైబ్రరీని జరపడానికి ఎడమ లేదా కుడి నొక్కండి.';

  @override
  String get libraryOrderSaveFailed =>
      'లైబ్రరీ క్రమాన్ని సేవ్ చేయడం సాధ్యం కాలేదు';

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
  String get peekHomeRows => 'హోమ్ వరుసలను కొద్దిగా చూపండి';

  @override
  String get peekHomeRowsDescription =>
      'మీడియా బార్ అడుగున మొదటి వరుస పై సగం భాగాన్ని చూపండి';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'ఆఫ్';

  @override
  String get mediaBarModeBookshelf => 'బుక్‌షెల్ఫ్';

  @override
  String get mediaBarModeGallery => 'గ్యాలరీ';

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
  String get mediaBarSourceType => 'మూలం';

  @override
  String get mediaBarSourceRandom => 'యాదృచ్ఛికం';

  @override
  String get mediaBarSortOrder => 'సార్ట్ క్రమం';

  @override
  String get mediaBarSortOrderDescription =>
      'ఎంచుకున్న మీడియా బార్ స్లైడ్‌లు కనిపించే క్రమం';

  @override
  String get mediaBarSortDefault => 'సోర్స్ డిఫాల్ట్';

  @override
  String get mediaBarSortRandom => 'యాదృచ్ఛికం';

  @override
  String get mediaBarSortDateAddedNewest => 'జోడించిన తేదీ (కొత్తవి ముందుగా)';

  @override
  String get mediaBarSortDateAddedOldest => 'జోడించిన తేదీ (పాతవి ముందుగా)';

  @override
  String get mediaBarSortReleaseDateNewest => 'విడుదల తేదీ (కొత్తవి ముందు)';

  @override
  String get mediaBarSortReleaseDateOldest => 'విడుదల తేదీ (పాతవి ముందు)';

  @override
  String get mediaBarNewReleaseBanner => 'కొత్త విడుదల బ్యానర్';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'ఎపిసోడ్ ప్రసారమైన తర్వాత అది ఎంతకాలం పాటు కొత్తదిగా ఉంటుంది.';

  @override
  String get mediaBarNewSeries => 'కొత్త సిరీస్';

  @override
  String get mediaBarNewSeason => 'కొత్త సీజన్';

  @override
  String get mediaBarNewEpisode => 'కొత్త ఎపిసోడ్';

  @override
  String get mediaBarNewEpisodes => 'కొత్త ఎపిసోడ్లు';

  @override
  String get mediaBarNewMovie => 'కొత్త సినిమా';

  @override
  String get mediaBarNewReleasesSection => 'కొత్త విడుదలలు';

  @override
  String get mediaBarSourceNewReleasesAll => 'కొత్త విడుదలలు';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'కొత్త సిరీస్, సీజన్లు, ఎపిసోడ్లు, సినిమాలను గుర్తించండి.';

  @override
  String get mediaBarNewReleaseKinds => 'లేబుల్‌లు';

  @override
  String get mediaBarNewEpisodeDays => 'కొత్త ఎపిసోడ్ వ్యవధి';

  @override
  String get mediaBarNewMovieDays => 'కొత్త సినిమా వ్యవధి';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'సినిమా విడుదలైన తర్వాత అది ఎంతకాలం కొత్తదిగా కనిపించాలో నిర్ణయిస్తుంది. థియేటర్ సినిమాలు విడుదలైన కొంతకాలం తర్వాతే సర్వర్‌లకు వస్తుంటాయి, కాబట్టి ఎపిసోడ్ల కంటే ఎక్కువ వ్యవధి ఇవ్వండి.';

  @override
  String get mediaBarNewMovieDetail => 'ట్యాగ్‌లైన్ చూపండి';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'కొత్త సినిమా లేబుల్ కింద సినిమా ట్యాగ్‌లైన్‌ను చూపండి. ట్యాగ్‌లైన్ లేకపోతే, ఆ లేబుల్ మాత్రమే కనిపిస్తుంది.';

  @override
  String get mediaBarFollowedFirst => 'అనుసరిస్తున్న సిరీస్ ముందుగా';

  @override
  String get mediaBarFollowedFirstDescription =>
      'మీరు ప్రారంభించిన లేదా ఇష్టమైనవిగా గుర్తించిన సిరీస్ ముందుగా కనిపిస్తాయి.';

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
  String get trailerVolume => 'ట్రైలర్ వాల్యూమ్';

  @override
  String get trailerVolumeDescription =>
      'మీడియా బార్ ట్రైలర్‌లు ఎంత శబ్దంతో ప్లే అవుతాయి';

  @override
  String get trailerCaptions => 'ట్రైలర్ క్యాప్షన్‌లు';

  @override
  String get trailerCaptionsDescription =>
      'YouTube ట్రైలర్లలో క్యాప్షన్‌లను చూపండి';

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
  String get previewVolume => 'ప్రివ్యూ వాల్యూమ్';

  @override
  String get previewVolumeDescription => 'కార్డులపై మీడియా ప్రివ్యూల వాల్యూమ్';

  @override
  String get latestMedia => 'తాజా మీడియా';

  @override
  String get recentlyReleased => 'ఇటీవలే విడుదలైంది';

  @override
  String get recentlyReleasedSeriesType => 'ఇటీవల విడుదలైన సిరీస్ సార్ట్ క్రమం';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'ఇటీవల విడుదలైన సిరీస్ హోమ్ వరుసలను సిరీస్, తాజా సీజన్ లేదా తాజా ఎపిసోడ్ ప్రసార తేదీ ఆధారంగా సార్ట్ చేయండి';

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
  String get favoriteChannels => 'ఇష్టమైన ఛానెళ్లు';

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
  String get continueWatchingDefaultAction => 'డిఫాల్ట్ చర్య';

  @override
  String get continueWatchingDefaultActionDescription =>
      'చూడటం కొనసాగించండి లేదా తదుపరి ఐటమ్‌ను ఎంచుకున్నప్పుడు ఏం జరుగుతుంది';

  @override
  String get goToDetailsScreen => 'వివరాలకు వెళ్లండి';

  @override
  String get playImmediately => 'వెంటనే ప్లే చేయండి';

  @override
  String get nextUpMaxDays => 'తదుపరి వరుసలో గరిష్ట రోజులు';

  @override
  String get nextUpMaxDaysDescription =>
      'మీరు చివరిసారి చూసిన తర్వాత షో ఎంతకాలం తదుపరి వరుసలో ఉండాలి';

  @override
  String daysValue(int days) {
    return '$days రోజులు';
  }

  @override
  String get fullScreenRows => 'విస్తరించిన హోమ్ వరుసలు';

  @override
  String get fullScreenRowsDescription =>
      'హోమ్ వరుసలను స్క్రీన్‌కు 1 వరుసకు పరిమితం చేయండి';

  @override
  String get homeRowsPadding => 'వరుస ప్యాడింగ్';

  @override
  String get homeRowsPaddingDescription =>
      'హోమ్ వరుసల మధ్య ఖాళీని అనుకూలీకరించండి';

  @override
  String get homeRowsPaddingClassic => 'క్లాసిక్ వరుస ప్యాడింగ్';

  @override
  String get homeRowsPaddingModern => 'మోడరన్ వరుస ప్యాడింగ్';

  @override
  String get homeRowsGenresAndStudios => 'శైలులు మరియు స్టూడియోలు';

  @override
  String get homeRowsExternalLists => 'బాహ్య జాబితాలు';

  @override
  String get homeRowsStreamingServices => 'స్ట్రీమింగ్ సేవలు';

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
  String get pinSynced => 'PIN సింక్ అయింది';

  @override
  String get pinResetFailed =>
      'సర్వర్‌లోని PINని క్లియర్ చేయడం సాధ్యం కాలేదు. అది ఇంకా సెట్ చేసి ఉంటే, దాన్ని తొలగించమని సర్వర్ అడ్మినిస్ట్రేటర్‌ను అడగండి.';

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
  String get screensaverDuringAudio => 'సంగీతం, ఆడియోబుక్‌ల సమయంలో చూపండి';

  @override
  String get screensaverDuringAudioDescription =>
      'కవర్ ఆర్ట్ గంటల తరబడి స్క్రీన్‌పై ఉండిపోకుండా, ఆడియో ప్లే అవుతున్నప్పుడు స్క్రీన్‌సేవర్ ప్రారంభమయ్యేలా చేయండి.';

  @override
  String get sleepAfterIdle => 'టీవీ స్లీప్‌కు అనుమతించే సమయం';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'ఏ బటన్ నొక్కకుండా ఇంతసేపు గడిచాక, మీ టీవీ సొంత స్క్రీన్‌సేవర్, స్లీప్ టైమర్ పనిచేసేలా Moonfin మూసివేయబడుతుంది. పాజ్‌లో ఉన్నవి ముందుగా ఆపివేయబడతాయి, కాబట్టి అక్కడి నుంచే మళ్లీ కొనసాగించవచ్చు.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'ఎలాంటి బటన్ నొక్కకుండా ఇంత సమయం గడిచిన తర్వాత, స్క్రీన్‌ను మీ Apple TV సొంత స్క్రీన్‌సేవర్ మరియు స్లీప్ సెట్టింగ్‌కు అప్పగిస్తుంది. Moonfin తెరిచే ఉంటుంది కాబట్టి, మీరు ఎక్కడ ఆపారో అక్కడి నుంచే కొనసాగించవచ్చు.';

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
  String get screensaverVisualComponents => 'విజువల్ అంశాలు';

  @override
  String get screensaverLibraryContent => 'లైబ్రరీ కంటెంట్';

  @override
  String get screensaverBackdrop => 'బ్యాక్‌డ్రాప్';

  @override
  String get screensaverBackdropBlack => 'నలుపు';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'ప్రశాంతం';

  @override
  String get screensaverBackdropNeonPulse => 'నియాన్ పల్స్';

  @override
  String get screensaverBackdropAurora => 'అరోరా';

  @override
  String get screensaverAdditionalComponent => 'అదనపు భాగం';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin లోగో';

  @override
  String get screensaverComponentRunner => 'రన్నర్';

  @override
  String get screensaverComponentMovement => 'కాంపోనెంట్ కదలిక';

  @override
  String get screensaverComponentPosition => 'కాంపోనెంట్ స్థానం';

  @override
  String get screensaverComponentSize => 'కాంపోనెంట్ పరిమాణం';

  @override
  String get screensaverSourceLibrariesDefault => 'అన్నీ (డిఫాల్ట్)';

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
  String get mdblistWatchingNow => 'MDBListలో చూస్తున్నారు';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count మంది చూస్తున్నారు';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users మంది ఇప్పుడు చూస్తున్నారు · $movies సినిమాలు · $shows షోలు';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users మంది ఈరోజు చూశారు · $movies సినిమాలు · $shows షోలు';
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
  String get moonbaseAddress => 'Moonbase చిరునామా';

  @override
  String get pluginConnected => 'కనెక్ట్ అయింది';

  @override
  String pluginConnectedVersion(String version) {
    return 'కనెక్ట్ అయింది, వెర్షన్ $version';
  }

  @override
  String get pluginSyncOn => 'సింక్ ఆన్‌లో ఉంది';

  @override
  String get pluginSyncOff => 'సింక్ ఆఫ్‌లో ఉంది';

  @override
  String get syncProfileDescription =>
      'మీరు వేరే ప్రొఫైల్‌ను ఎంచుకునే వరకు, ఈ పరికరం మీరు ఎంచుకున్న ప్రొఫైల్‌తో సింక్ అవుతుంది.';

  @override
  String get profileAppliesEverywhere => 'అన్ని చోట్లా వర్తిస్తుంది';

  @override
  String get profileOverridesGlobal => 'గ్లోబల్‌ను ఓవర్‌రైడ్ చేస్తుంది';

  @override
  String get profileThisDevice => 'ఈ పరికరం';

  @override
  String get profileLoad => 'లోడ్ చేయండి';

  @override
  String get profileLoadSubtitle => 'సర్వర్ నుండి ఈ పరికరానికి';

  @override
  String get profileSaveSubtitle => 'ఈ పరికరం నుండి సర్వర్‌కు';

  @override
  String resetNamedProfile(String profile) {
    return '$profile ప్రొఫైల్‌ను రీసెట్ చేయండి';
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
  String get genresAndTags => 'శైలులు మరియు ట్యాగ్‌లు';

  @override
  String get seerrDiscoveryRows => 'Seerr డిస్కవరీ వరుసలు';

  @override
  String get seerrDiscoverSliders => 'Seerr డిస్కవర్ స్లైడర్లు';

  @override
  String get yourWatchlist => 'మీ వాచ్‌లిస్ట్';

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
  String get showMissingCollectionItems => 'కలెక్షన్‌లో లేని అంశాలను చూపించండి';

  @override
  String get showMissingCollectionItemsDesc =>
      'కలెక్షన్ పేజీలలో అందుబాటులో లేని అంశాలను చేర్చండి';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr లభ్యత బ్యాడ్జ్‌లను చూపించండి';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'యాప్ అంతటా పోస్టర్లు, సీజన్లపై Seerr స్థితిని చూపించండి';

  @override
  String get seerrBadgeStyle => 'బ్యాడ్జ్ స్టైల్';

  @override
  String get seerrBadgeStyleDescription =>
      'బ్యాడ్జ్ Seerr చుక్కను ఒక మూలలో చూపిస్తుంది. బ్యానర్ స్టేటస్‌ను పోస్టర్ పైభాగంలో అడ్డంగా చూపిస్తుంది.';

  @override
  String get seerrBadgeStyleBadge => 'బ్యాడ్జ్';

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
  String get seerrNotifyNewMediaTitle => 'కొత్త మీడియా జోడించబడింది';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'సర్వర్ లైబ్రరీలో కొత్తగా జోడించినవన్నీ';

  @override
  String get seerrTestNotification => 'టెస్ట్ నోటిఫికేషన్ పంపండి';

  @override
  String get seerrTestNotificationDesc =>
      'యాప్‌లో, బ్యాక్‌గ్రౌండ్‌లో పుష్ డెలివరీని నిర్ధారించండి';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString పరికరాలకు',
      one: '1 పరికరానికి',
    );
    return '$_temp0 పంపబడింది.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'యాప్‌లో నోటిఫికేషన్ పంపబడింది. సర్వర్ పుష్ ఎనేబుల్ చేయబడలేదు.';

  @override
  String get seerrTestNotificationFailed =>
      'టెస్ట్ నోటిఫికేషన్ పంపడం విఫలమైంది';

  @override
  String get seerrPushServerStatus => 'సర్వర్ పుష్';

  @override
  String get seerrPushDeviceStatus => 'పరికర పుష్';

  @override
  String get seerrPushDeviceRegistered => 'నమోదైంది';

  @override
  String get seerrPushDeviceNotRegistered => 'నమోదు కాలేదు';

  @override
  String get notificationsTitle => 'నోటిఫికేషన్‌లు';

  @override
  String get notificationsSettingsSubtitle =>
      'మీ సర్వర్ నుండి అలర్ట్‌లు, నిశ్శబ్ద సమయం, చరిత్ర';

  @override
  String get notificationsSeerrLink =>
      'మీకు ఏ అభ్యర్థన, సమస్య మరియు లైబ్రరీ అలర్ట్‌లు రావాలో ఎంచుకోండి';

  @override
  String get notificationsLibrarySection => 'లైబ్రరీ';

  @override
  String get notificationsNewEpisodes => 'కొత్త ఎపిసోడ్లు';

  @override
  String get notificationsNewEpisodesDescription =>
      'సినిమాలకు ఎప్పుడూ నోటిఫికేషన్లు వస్తాయి. మీరు చూసే సిరీస్‌లు అంటే ఇష్టమైనవిగా గుర్తించినవి లేదా ఇప్పటికే ప్రారంభించినవి.';

  @override
  String get notificationsNewEpisodesAll => 'అన్ని సిరీస్‌లు';

  @override
  String get notificationsNewEpisodesWatching => 'నేను చూసే సిరీస్‌లు మాత్రమే';

  @override
  String get notificationsRecordings => 'రికార్డింగ్‌లు';

  @override
  String get notificationsRecordingsSubtitle =>
      'మీరు షెడ్యూల్ చేసిన రికార్డింగ్ పూర్తయినప్పుడు లేదా విఫలమైనప్పుడు';

  @override
  String get notificationsOtherSection => 'ఇతర';

  @override
  String get quietHours => 'నిశ్శబ్ద సమయం';

  @override
  String get quietHoursSubtitle =>
      'ఫోన్ నోటిఫికేషన్లను ఆపి ఉంచి, నిశ్శబ్ద సమయం ముగిసిన తర్వాత ఒకే సారాంశంగా పంపండి';

  @override
  String get quietHoursStart => 'ప్రారంభం';

  @override
  String get quietHoursEnd => 'ముగింపు';

  @override
  String get notificationHistory => 'నోటిఫికేషన్ చరిత్ర';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString చదవనివి',
      one: '1 చదవనిది',
      zero: 'చదవనివి ఏవీ లేవు',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'ఇంకా నోటిఫికేషన్‌లు లేవు';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString పరికరాలకు',
      one: '1 పరికరానికి',
    );
    return '$_temp0 పంపబడింది.';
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
      other: '$countString పరికరాలు ఇకపై నమోదై లేవు, కాబట్టి తొలగించబడ్డాయి.',
      one: '1 పరికరం ఇకపై నమోదై లేదు, కాబట్టి తొలగించబడింది.',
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
      other: '$countString పరికరాలను చేరుకోలేకపోయాం.',
      one: '1 పరికరాన్ని చేరుకోలేకపోయాం.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'యాప్‌లో నోటిఫికేషన్ పంపబడింది. పుష్ కోసం ఏ పరికరాలూ నమోదు కాలేదు.';

  @override
  String get notificationChannelGeneral => 'సాధారణం';

  @override
  String get notificationChannelRequests => 'కొత్త అభ్యర్థనలు';

  @override
  String get notificationChannelRequestUpdates => 'అభ్యర్థన అప్‌డేట్‌లు';

  @override
  String get notificationChannelIssues => 'సమస్యలు';

  @override
  String get notificationChannelNewMedia => 'కొత్త మీడియా';

  @override
  String get notificationChannelReminders => 'రిమైండర్‌లు';

  @override
  String get notificationChannelMessages => 'సర్వర్ సందేశాలు';

  @override
  String get notificationChannelWatchParty => 'వాచ్ పార్టీలు';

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
    return 'డౌన్‌లోడ్ అవుతోంది · $done / $total';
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
  String get seerrWaitingForImport =>
      'డౌన్‌లోడ్ పూర్తయింది, ఇంపోర్ట్ కోసం వేచి ఉంది';

  @override
  String get seerrDownloadStalled => 'నిలిచిపోయింది';

  @override
  String get seerrDownloadFailed => 'డౌన్‌లోడ్ విఫలమైంది';

  @override
  String get seerrImportBlocked => 'ఇంపోర్ట్ బ్లాక్ చేయబడింది';

  @override
  String get seerrNotFoundYet => 'ఇంకా దొరకలేదు';

  @override
  String get seerrSearchingIndexers => 'ఇండెక్సర్‌లలో వెతుకుతోంది';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'ఇంకా దొరకలేదు · $when వెతికింది';
  }

  @override
  String get seerrNotAvailableYet => 'ఇంకా అందుబాటులో లేదు';

  @override
  String seerrAvailableOn(String date) {
    return '$dateన అందుబాటులో ఉంటుంది';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'తదుపరి ఎపిసోడ్ $dateన';
  }

  @override
  String get seerrGetDifferentRelease => 'వేరే రిలీజ్ పొందండి';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service డౌన్‌లోడ్ క్లయింట్ నుంచి $release ను తొలగించి, అది మళ్లీ డౌన్‌లోడ్ కాకుండా బ్లాక్ చేసి, వేరే రిలీజ్ కోసం వెతుకుతుంది.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'తొలగించబడింది. $service వేరే రిలీజ్ కోసం వెతుకుతోంది.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'డౌన్‌లోడ్‌ను తొలగించలేకపోయాం';

  @override
  String itemsCount(int count) {
    return '$count అంశాలు';
  }

  @override
  String get seerrSettings => 'Seerr సెట్టింగ్‌లు';

  @override
  String get requestMore => 'మరింత అభ్యర్థించండి';

  @override
  String get requestMore4k => '4Kలో మరిన్ని అభ్యర్థించండి';

  @override
  String get request => 'అభ్యర్థన';

  @override
  String get request4k => '4K అభ్యర్థించండి';

  @override
  String get requested4k => '4K అభ్యర్థించబడింది';

  @override
  String get cancelRequest => 'అభ్యర్థనను రద్దు చేయండి';

  @override
  String get cancelRequest4k => '4K అభ్యర్థనను రద్దు చేయండి';

  @override
  String get playInMoonfin => 'Moonfinలో ఆడండి';

  @override
  String get requestedByLabel => 'అభ్యర్థించినవారు';

  @override
  String requestedByName(String name) {
    return '$name అభ్యర్థించారు';
  }

  @override
  String get manageRequests => 'అభ్యర్థనలను నిర్వహించండి';

  @override
  String get watchlist => 'వాచ్‌లిస్ట్';

  @override
  String get onWatchlist => 'వాచ్‌లిస్ట్‌లో ఉంది';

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
  String get removeRequest => 'అభ్యర్థనను తొలగించండి';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\" కోసం మీరు చేసిన విఫలమైన అభ్యర్థన తొలగించబడుతుంది. మీరు తర్వాత దీన్ని మళ్లీ అభ్యర్థించవచ్చు.';
  }

  @override
  String get removeFailedRequestRefused =>
      'అభ్యర్థన తొలగించబడలేదు. దీన్ని మళ్లీ ప్రయత్నించారు లేదా అందులో కొంత భాగం అందింది.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name చేసిన \"$title\" విఫలమైన అభ్యర్థన తొలగించబడుతుంది. వారు తర్వాత దీన్ని మళ్లీ అభ్యర్థించవచ్చు.';
  }

  @override
  String get removeFailedRequestError =>
      'అభ్యర్థనను తొలగించడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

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
    return '4K $type అభ్యర్థించండి';
  }

  @override
  String get submitRequest => 'అభ్యర్థనను సమర్పించండి';

  @override
  String get allSeasons => 'అన్ని సీజన్లు';

  @override
  String get seerrSeriesContinuing =>
      'సిరీస్ కొనసాగుతోంది · రాబోయే సీజన్లను అభ్యర్థించవచ్చు';

  @override
  String get seerrSeriesMatchDescription =>
      'ఈ సిరీస్‌ను ఆటోమేటిక్‌గా సరిపోల్చలేకపోయాం. కింద ఉన్న వాటిలో సరైనదాన్ని ఎంచుకోండి.';

  @override
  String get seerrSeriesNoMatch =>
      'ఈ సిరీస్‌కు సరిపోయే ఫలితం దొరకలేదు, కాబట్టి దీన్ని అభ్యర్థించలేము.';

  @override
  String get seerrSeriesMatchFailed =>
      'ఈ సిరీస్‌కు Sonarr సరిపోయే ఫలితాన్ని కనుగొనలేకపోయింది, లేదా Sonarr అందుబాటులో లేదు. మళ్లీ ప్రయత్నించండి, లేదా Seerr లో సిరీస్‌ను తనిఖీ చేయండి.';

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
  String get issueTypeMetadata => 'వివరాలు లేదా ఆర్ట్‌వర్క్';

  @override
  String get issueTypeVersion => 'తప్పు వెర్షన్ లేదా ఎడిషన్';

  @override
  String get issueDetailsOptional => 'వివరాలు (ఐచ్ఛికం)';

  @override
  String get issueDetailsRequiredHint =>
      'ఇతర విభాగంలో సమస్యను నివేదించడానికి దాని గురించి వివరించండి.';

  @override
  String issueDetailsTooLong(int max) {
    return '$max లేదా అంతకంటే తక్కువ అక్షరాలను ఉపయోగించండి.';
  }

  @override
  String get issueReportPrivate =>
      'మీ నివేదికను మీరు మరియు అడ్మిన్‌లు మాత్రమే చూడగలరు.';

  @override
  String get issueReportSharedWithTracker =>
      'Siloలో మీ నివేదికను మీరు మరియు అడ్మిన్‌లు మాత్రమే చూడగలరు. ఇది మీ పేరుతో పాటు అడ్మిన్‌లు ఉపయోగించే ఇష్యూ ట్రాకర్‌కు కూడా పంపబడుతుంది.';

  @override
  String get issueReported => 'సమస్య నివేదించబడింది';

  @override
  String get issueStatusDismissed => 'తిరస్కరించబడింది';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రిపోర్ట్‌లు',
      one: '1 రిపోర్ట్',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name మరియు మరో $count మంది నివేదించారు';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'వ్యాఖ్యలు మీ సర్వర్ అడ్మిన్‌లు ఉపయోగించే ఇష్యూ ట్రాకర్‌కు కూడా వెళ్తాయి.';

  @override
  String get withdrawIssueAction => 'సమస్యను ఉపసంహరించండి';

  @override
  String get withdrawIssueConfirm =>
      'ఈ సమస్యను ఉపసంహరించాలా? మీ నివేదిక మరియు వ్యాఖ్యలు తొలగించబడతాయి.';

  @override
  String get deleteSiloIssueConfirm =>
      'ఈ సమస్యను తొలగించాలా? దీని నివేదికలు మరియు టైమ్‌లైన్ తొలగించబడతాయి. ఇష్యూ ట్రాకర్‌లో ఉన్న ఏ కాపీ అయినా అలాగే ఉంటుంది.';

  @override
  String get issueReportDisabled => 'ఈ సర్వర్‌లో సమస్యల నివేదన ఆఫ్ చేయబడింది.';

  @override
  String get issueReportUnavailable => 'ఈ శీర్షిక ఇకపై మీకు అందుబాటులో లేదు.';

  @override
  String get issueReportQuota =>
      'మీకు పరిష్కారం కాని సమస్యలు చాలా ఎక్కువగా ఉన్నాయి. వాటిలో కొన్ని పరిష్కారమయ్యాక మీరు మరిన్ని నివేదించవచ్చు.';

  @override
  String get issueReportLater =>
      'మీరు ప్రస్తుతం మరిన్ని సమస్యలను నివేదించలేరు. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get issueReportFailed =>
      'ఈ సమస్యను నివేదించడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get issueActionFailed =>
      'ఈ సమస్యను అప్‌డేట్ చేయడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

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
      'లైవ్ టీవీకి Emby Premiere అవసరం. అది లేకపోతే సర్వర్ ఛానెళ్లను దిగుమతి చేయదు లేదా ఏదీ రికార్డ్ చేయదు.';

  @override
  String get adminPremiereNoteBackups =>
      'ట్రయల్ ముగిసిన తర్వాత Backup & Restoreకి Emby Premiere అవసరం.';

  @override
  String get adminGeneralRunAtStartup => 'స్టార్టప్‌లో సర్వర్‌ను రన్ చేయండి';

  @override
  String get adminGeneralLaunchWebApp =>
      'సర్వర్ ప్రారంభమైనప్పుడు బ్రౌజర్‌లో వెబ్ యాప్‌ను తెరవండి';

  @override
  String get adminGeneralBannerText => 'హోమ్ స్క్రీన్ బ్యానర్ టెక్స్ట్';

  @override
  String get adminGeneralBannerTextHelp =>
      'ప్రతి వినియోగదారుకు వారి హోమ్ స్క్రీన్‌పై కనిపిస్తుంది';

  @override
  String get adminGeneralSectionMaintenance => 'నిర్వహణ మోడ్';

  @override
  String get adminGeneralMaintenanceMode => 'సర్వర్‌ను నిర్వహణ మోడ్‌లో ఉంచండి';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'వినియోగదారులకు నిర్వహణ సందేశం మాత్రమే కనిపిస్తుంది.';

  @override
  String get adminGeneralMaintenanceMessage => 'నిర్వహణ సందేశం';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'ప్రతి వినియోగదారు భాషలో సాధారణ సందేశం కనిపించాలంటే దీన్ని ఖాళీగా ఉంచండి.';

  @override
  String get adminGeneralSectionUpdates => 'ఆటోమేటిక్ అప్‌డేట్‌లు';

  @override
  String get adminGeneralAutoUpdate => 'సర్వర్‌ను ఆటోమేటిక్‌గా అప్‌డేట్ చేయండి';

  @override
  String get adminGeneralAutoRestart =>
      'అప్‌డేట్‌లను వర్తింపజేయడానికి ఆటోమేటిక్‌గా రీస్టార్ట్ చేయండి';

  @override
  String get adminGeneralAutoRestartHelp =>
      'ఏ వినియోగదారులూ చురుకుగా లేనప్పుడు మాత్రమే సర్వర్ రీస్టార్ట్ అవుతుంది.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'సిస్టమ్ ఈవెంట్ తర్వాత ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 రోజుల ఉచిత ట్రయల్ తర్వాత Emby Premiere అవసరం';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby తన Backup & Restore ప్లగిన్ ద్వారా బ్యాకప్ చేస్తుంది.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore ప్లగిన్ ఇన్‌స్టాల్ చేయబడలేదు. ఈ సర్వర్‌ను బ్యాకప్ చేయడానికి ప్లగిన్ కేటలాగ్ నుండి దాన్ని ఇన్‌స్టాల్ చేయండి.';

  @override
  String get adminEmbyBackupNow => 'ఇప్పుడే బ్యాకప్ చేయండి';

  @override
  String get adminEmbyFullBackup => 'పూర్తి బ్యాకప్';

  @override
  String get adminEmbyLightBackups => 'డేటాబేస్ బ్యాకప్‌లు';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$nameని రీస్టోర్ చేయాలా? ఇది ఈ సర్వర్ లైబ్రరీలు, సెట్టింగ్‌లు, వినియోగదారులు మరియు పాస్‌వర్డ్‌లను భర్తీ చేస్తుంది, ఆపై పూర్తయ్యాక సర్వర్ షట్‌డౌన్ అవుతుంది. దీన్ని మీరే మళ్లీ ప్రారంభించాల్సి రావచ్చు.';
  }

  @override
  String get adminEmbyRestoreServerId => 'సర్వర్ IDని రీస్టోర్ చేయండి';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'అదే బ్యాకప్‌ను ఒకటి కంటే ఎక్కువ సర్వర్లలో రీస్టోర్ చేస్తున్నప్పుడు దీన్ని ఆఫ్ చేయండి.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'రీస్టోర్ పూర్తయింది, సర్వర్ షట్‌డౌన్ అవుతోంది. అది దానంతట అదే రీస్టార్ట్ కాకపోతే, మీరే మళ్లీ ప్రారంభించండి.';

  @override
  String get adminHiddenRemotely =>
      'రిమోట్‌గా కనెక్ట్ అయినప్పుడు లాగిన్ స్క్రీన్‌ల నుండి దాచండి';

  @override
  String get adminHiddenFromUnusedDevices =>
      'ఇంతకుముందు సైన్ ఇన్ చేయని పరికరాల లాగిన్ స్క్రీన్‌ల నుండి దాచండి';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'ఈ వినియోగదారు ఒకేసారి ఎన్ని వీడియోలు ప్లే చేయవచ్చో పరిమితి విధిస్తుంది.';

  @override
  String get adminUnlimited => 'అపరిమితం';

  @override
  String get adminAutoRemoteQuality => 'ఆటో రిమోట్ నాణ్యత (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'ప్లేయర్ ఆటో నాణ్యతకు సెట్ చేసినప్పుడు రిమోట్‌గా ఉపయోగించబడుతుంది. గుర్తించడానికి ఖాళీగా ఉంచండి.';

  @override
  String get adminAllowCameraUpload => 'కెమెరా అప్‌లోడ్‌ను అనుమతించండి';

  @override
  String get adminAllowSubtitleDownloading =>
      'సబ్‌టైటిల్ డౌన్‌లోడ్‌ను అనుమతించండి';

  @override
  String get adminAllowMediaConversion => 'మీడియా కన్వర్షన్‌ను అనుమతించండి';

  @override
  String get adminAllowSyncTranscoding =>
      'ట్రాన్స్‌కోడింగ్ అవసరమయ్యే డౌన్‌లోడ్‌లను అనుమతించండి';

  @override
  String get adminAllowSharingPersonalItems =>
      'ఇతర వినియోగదారులతో ప్లేలిస్ట్‌లను షేర్ చేయడాన్ని అనుమతించండి';

  @override
  String get adminAllowPreferenceAccess =>
      'వారి సొంత పాస్‌వర్డ్ మరియు ప్రొఫైల్ చిత్రాన్ని మార్చుకోవడానికి అనుమతించండి';

  @override
  String get adminTagMode => 'ట్యాగ్ మోడ్';

  @override
  String get adminEmbyConnect => 'Emby కనెక్ట్ చేయండి';

  @override
  String get adminEmbyConnectUser => 'Emby Connect యూజర్‌నేమ్ లేదా ఇమెయిల్';

  @override
  String get adminEmbyConnectHelp =>
      'సర్వర్ చిరునామా తెలియకుండానే ఏ Emby యాప్ నుండైనా ఈ వినియోగదారు సైన్ ఇన్ చేయడానికి వీలు కల్పిస్తుంది.';

  @override
  String get adminEmbyConnectLink => 'లింక్ చేయండి';

  @override
  String get adminEmbyConnectUnlink => 'అన్‌లింక్ చేయండి';

  @override
  String get adminEmbyConnectLinked => 'Emby Connectకి లింక్ చేయబడింది';

  @override
  String get adminEmbyConnectPending =>
      'ఆహ్వానం పంపబడింది. వారు దాన్ని అంగీకరించిన తర్వాత లింక్ ఏర్పడుతుంది.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect లింక్ తొలగించబడింది';

  @override
  String get adminEmbyConnectNotFound =>
      'ఆ యూజర్‌నేమ్ లేదా ఇమెయిల్‌తో ఏ Emby Connect ఖాతా లేదు.';

  @override
  String get adminLibImportPlaylists => 'ప్లేలిస్ట్ ఫైళ్లను దిగుమతి చేయండి';

  @override
  String get adminLibExcludeFromSearch => 'గ్లోబల్ శోధన నుండి మినహాయించండి';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'ఫోర్స్డ్ సబ్‌టైటిల్స్ మాత్రమే డౌన్‌లోడ్ చేయండి';

  @override
  String get adminLibImportCollections =>
      'మెటాడేటా డౌన్‌లోడర్‌ల నుండి కలెక్షన్లను దిగుమతి చేయండి';

  @override
  String get adminLibThumbnailInterval => 'ప్రివ్యూ థంబ్‌నెయిల్ విరామం';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'ప్రతి $count సెకన్లకు';
  }

  @override
  String get adminLibThumbnailAtChapters => 'అధ్యాయ మార్కర్ల వద్ద';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'ప్రివ్యూ థంబ్‌నెయిల్‌లను మీడియా ఫోల్డర్‌లలో సేవ్ చేయండి';

  @override
  String get adminLibrarySectionMarkers => 'ఇంట్రో మార్కర్లు';

  @override
  String get adminLibIntroDetection => 'ఇంట్రోలను గుర్తించండి';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'లైబ్రరీ స్కాన్ సమయంలో ఇంట్రోలను గుర్తించండి';

  @override
  String get adminProviderEmbyGuide => 'Emby గైడ్ డేటా';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'లైనప్‌ను ఎంచుకోండి. ఏవీ జాబితాలో లేకపోతే, పోస్టల్ కోడ్‌ను తనిఖీ చేయండి. లైనప్‌లకు Emby Premiere అవసరం.';

  @override
  String get adminLiveTvWakeServer =>
      'రికార్డింగ్‌ల కోసం సర్వర్‌ను మేల్కొలపండి';

  @override
  String get adminDrawerLiveTvChannels => 'లైవ్ టీవీ ఛానెళ్లు';

  @override
  String get adminPageDescLiveTvChannels =>
      'ఛానెళ్లను ఆన్ మరియు ఆఫ్ చేసి, వాటి క్రమాన్ని సెట్ చేయండి';

  @override
  String get adminLiveTvChannelsEmpty =>
      'ఇంకా ఛానెళ్లు లేవు. ట్యూనర్‌ను సెట్ చేసి, సర్వర్ దాని ఛానెళ్లను దిగుమతి చేసిన తర్వాత అవి ఇక్కడ కనిపిస్తాయి.';

  @override
  String get adminTranscodingHwaAdvanced => 'అధునాతనమైనది';

  @override
  String get adminTranscodingHwaHelp =>
      'అడ్వాన్స్‌డ్ ద్వారా మీరు హార్డ్‌వేర్ కోడెక్‌లను ఎంచుకుని, వాటి క్రమాన్ని సెట్ చేయవచ్చు.';

  @override
  String get adminTranscodingHwDecoders => 'ప్రాధాన్య హార్డ్‌వేర్ డీకోడర్‌లు';

  @override
  String get adminTranscodingHwEncoders => 'ప్రాధాన్య హార్డ్‌వేర్ ఎన్‌కోడర్‌లు';

  @override
  String get adminTranscodingTempPathHelp =>
      'ట్రాన్స్‌కోడర్ తన వర్కింగ్ ఫైళ్లను ఉంచే స్థలం. సర్వర్ డేటా ఫోల్డర్‌ను ఉపయోగించడానికి దీన్ని ఖాళీగా ఉంచండి.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU వినియోగాన్ని తగ్గించడానికి, తగినంత బఫర్ అయిన తర్వాత ట్రాన్స్‌కోడింగ్‌ను నెమ్మదిస్తుంది.';

  @override
  String get adminTranscodingDownmixHelp =>
      'ఆడియో డౌన్‌మిక్స్ అయినప్పుడు వాల్యూమ్‌ను పెంచుతుంది. 1 ఉంచితే అసలు వాల్యూమ్ అలాగే ఉంటుంది.';

  @override
  String get adminTranscodingFontExtraction =>
      'తక్షణమే ఫాంట్ ఎక్స్‌ట్రాక్షన్‌ను అనుమతించండి';

  @override
  String get adminTranscodingMaxResolution =>
      'గరిష్ట ట్రాన్స్‌కోడింగ్ రిజల్యూషన్';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'యాప్ ఏ నాణ్యతను అడిగినా, ప్రతి ట్రాన్స్‌కోడ్‌కు ఉండే పరిమితి.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'సాఫ్ట్‌వేర్ ట్రాన్స్‌కోడ్‌లలో టోన్ మ్యాపింగ్';

  @override
  String get adminTranscodingToneMapHardware =>
      'హార్డ్‌వేర్ ట్రాన్స్‌కోడ్‌లలో టోన్ మ్యాపింగ్';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR వీడియో ట్రాన్స్‌కోడ్ చేసినప్పుడు మసకగా మరియు రంగులు వెలిసిపోయినట్లు కనిపించకుండా చేస్తుంది.';

  @override
  String get adminNetworkingLocalAddress => 'లోకల్ IP చిరునామా';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'సర్వర్ యాప్‌లకు ఇచ్చే లోకల్ చిరునామా. దీన్ని ఆటోమేటిక్‌గా గుర్తించడానికి ఖాళీగా ఉంచండి.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPSని రివర్స్ ప్రాక్సీ నిర్వహిస్తుంది';

  @override
  String get adminNetworkingExternalDomain => 'బాహ్య డొమైన్';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'రిమోట్ కనెక్షన్‌ల కోసం ప్రోటోకాల్ లేదా పోర్ట్ లేని డొమైన్ లేదా డైనమిక్ DNS పేరు. కస్టమ్ సర్టిఫికేట్‌కు ఇది అవసరం.';

  @override
  String get adminNetworkingUpnp =>
      'ఆటోమేటిక్ పోర్ట్ మ్యాపింగ్‌ను ప్రారంభించండి';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP ద్వారా పబ్లిక్ పోర్ట్‌ను లోకల్ పోర్ట్‌కు మ్యాప్ చేయడానికి ప్రయత్నిస్తుంది. కొన్ని రౌటర్‌లు దీనికి మద్దతు ఇవ్వవు.';

  @override
  String get adminNetworkingProxyHeaders =>
      'క్లయింట్ చిరునామాల కోసం ప్రాక్సీ హెడర్‌లను చదవండి';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'ప్రతి క్లయింట్ చిరునామాను గుర్తించడానికి X-Forwarded-For వంటి హెడర్‌లను ఉపయోగిస్తుంది. రివర్స్ ప్రాక్సీ వెనుక ఉన్నప్పుడు మాత్రమే దీన్ని ఆన్ చేయండి.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'వాటిలో రిమోట్ చిరునామాలు ఉన్నప్పుడు మాత్రమే';

  @override
  String get adminNetworkingIpv4Only =>
      'బయటకు వెళ్లే అభ్యర్థనల కోసం IPv4ని ఉపయోగించండి';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'మెటాడేటా ప్రొవైడర్‌లు మరియు ఇతర సర్వీసులను IPv6 ద్వారా చేరుకోలేనప్పుడు ఉపయోగపడుతుంది.';

  @override
  String get adminOnePerLine => 'ఒక లైన్‌కు ఒకటి';

  @override
  String get adminStreamingStreamLimit => 'గరిష్ట ఏకకాల వీడియో స్ట్రీమ్‌లు';

  @override
  String get adminStreamingStreamLimitHelp =>
      'సర్వర్ అంతటా ఒకేసారి ఎన్ని వీడియోలు ప్లే కావచ్చో నిర్దేశిస్తుంది. 0 అంటే పరిమితి లేదు.';

  @override
  String get adminSyncJobsConversions => 'కన్వర్షన్ పనులు';

  @override
  String get adminSyncJobsDownloads => 'డౌన్‌లోడ్ పనులు';

  @override
  String get adminSyncJobsEmpty => 'పనులు ఏవీ లేవు';

  @override
  String get adminSyncJobCancel => 'పనిని రద్దు చేయండి';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$nameని రద్దు చేసి, జాబితా నుండి తొలగించాలా?';
  }

  @override
  String get adminSyncJobConverting => 'కన్వర్ట్ అవుతోంది';

  @override
  String get adminSyncJobReady => 'బదిలీకి సిద్ధంగా ఉంది';

  @override
  String get adminSyncJobTransferring => 'బదిలీ అవుతోంది';

  @override
  String get adminSyncJobCompletedWithError => 'లోపాలతో పూర్తయింది';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలు',
      one: '1 అంశం',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'డేటాబేస్';

  @override
  String get adminPageDescDatabase => 'కాష్ పరిమాణం మరియు నిర్వహణ';

  @override
  String get adminDatabaseWarning =>
      'ఇవి అధునాతన ఆప్షన్‌లు. మార్చడానికి ప్రత్యేక కారణం లేకపోతే వీటిని డిఫాల్ట్‌గానే ఉంచండి.';

  @override
  String get adminDatabaseCacheSize => 'డేటాబేస్ కాష్ పరిమాణం (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'ప్రతి డేటాబేస్ ఫైల్‌లో ఎంత భాగాన్ని సర్వర్ మెమరీలో ఉంచుతుందో నిర్దేశిస్తుంది. ఎక్కువ పెడితే సర్వర్ వేగంగా పనిచేయవచ్చు. రీస్టార్ట్ చేసిన తర్వాత ఇది అమలులోకి వస్తుంది.';

  @override
  String get adminDatabaseOptimize =>
      'సర్వర్ షట్ డౌన్ అయినప్పుడు డేటాబేస్‌ను ఆప్టిమైజ్ చేయండి';

  @override
  String get adminDatabaseOptimizeHelp =>
      'సాధారణంగా ఇది ఏమీ చేయదు, కానీ అప్పుడప్పుడు సర్వర్ క్వెరీలకు సహాయపడే విశ్లేషణను నిర్వహిస్తుంది. దీనివల్ల షట్ డౌన్‌లకు ఎక్కువ సమయం పట్టవచ్చు.';

  @override
  String get adminDatabaseAnalysisLimit => 'విశ్లేషణ అడ్డు వరుసల పరిమితి';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'ఆప్టిమైజ్ దశ ప్రతి ఇండెక్స్‌లోని దాదాపు ఎన్ని అడ్డు వరుసలను చదువుతుందో నిర్దేశిస్తుంది. ఎక్కువ వరుసలు ఉంటే మెరుగ్గా పనిచేస్తుంది, కానీ షట్ డౌన్‌లు నెమ్మదించవచ్చు.';

  @override
  String get adminDatabaseVacuum =>
      'తదుపరి స్టార్టప్‌లో డేటాబేస్‌ను వాక్యూమ్ చేయండి';

  @override
  String get adminDatabaseVacuumHelp =>
      'డేటాబేస్ ఫైల్ తక్కువ స్థలాన్ని ఆక్రమించేలా దాన్ని పునర్నిర్మిస్తుంది, దీనివల్ల పనితీరు మెరుగుపడవచ్చు. ఇది నడుస్తున్నప్పుడు సర్వర్‌ను ఉపయోగించలేరు మరియు పురోగతి ఏదీ కనిపించదు, కాబట్టి బలవంతంగా మూసివేయకండి. ఆ స్టార్టప్ తర్వాత ఇది దానంతట అదే ఆఫ్ అవుతుంది.';

  @override
  String get adminDrawerCinemaIntros => 'సినిమా ఇంట్రోలు';

  @override
  String get adminPageDescCinemaIntros =>
      'ప్లేబ్యాక్‌కు ముందు ట్రైలర్లు మరియు ఇంట్రోలు';

  @override
  String get adminCinemaIntrosPlayBefore =>
      'వీటికి ముందు ఇంట్రోలను ప్లే చేయండి';

  @override
  String get adminCinemaIntrosUpcoming =>
      'కొత్త మరియు రాబోయే సినిమాల ట్రైలర్లను చేర్చండి';

  @override
  String get adminCinemaIntrosOlder => 'పాత సినిమాల ట్రైలర్లను చేర్చండి';

  @override
  String get adminCinemaIntrosLibrary =>
      'నా లైబ్రరీలలోని సినిమాల ట్రైలర్లను చేర్చండి';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'లోకల్ ట్రైలర్లు సెట్ అప్ చేసి ఉండాలి.';

  @override
  String get adminCinemaIntrosCount => 'ప్లే చేయాల్సిన ట్రైలర్ల సంఖ్య';

  @override
  String get adminCinemaIntrosParental => 'స్మార్ట్ తల్లిదండ్రుల నియంత్రణ';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'చూస్తున్న కంటెంట్ రేటింగ్‌కు సమానమైన లేదా అంతకంటే తక్కువ రేటింగ్ ఉన్న ట్రైలర్లను మాత్రమే ఎంచుకుంటుంది.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'చూడని కంటెంట్‌కు ముందు మాత్రమే ఇంట్రోలను ప్లే చేయండి';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'చూస్తున్న కంటెంట్‌ను పోలిన ట్రైలర్లను మాత్రమే ప్లే చేయండి';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'ఉమ్మడి శైలులు, ట్యాగ్‌లు, స్టూడియోలు మొదలైన వాటి ఆధారంగా.';

  @override
  String get adminCinemaIntrosCustom => 'కస్టమ్ ఇంట్రోలు';

  @override
  String get adminCinemaIntrosCustomPath => 'కస్టమ్ ఇంట్రోల ఫోల్డర్';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'వీడియోలు ఉన్న ఫోల్డర్. ట్రైలర్ల తర్వాత వాటిలో ఒకటి యాదృచ్ఛికంగా ప్లే అవుతుంది.';

  @override
  String get adminCinemaIntrosCodecPath => 'కోడెక్ ఇంట్రోల ఫోల్డర్';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'వీడియోలు ఉన్న ఫోల్డర్. వీడియో కోడెక్, ఆడియో కోడెక్, ఆడియో ప్రొఫైల్ లేదా ట్యాగ్‌తో ఫైల్ పేరు సరిపోలే వీడియో ప్రధాన కంటెంట్‌కు ముందు ప్లే అవుతుంది.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To మరియు DLNA సర్వర్';

  @override
  String get adminDlnaPlayTo => 'DLNA Play Toని ప్రారంభించండి';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby మీ నెట్‌వర్క్‌లోని పరికరాలను కనుగొని, వాటిని రిమోట్‌గా నియంత్రించగలదు.';

  @override
  String get adminDlnaServer => 'DLNA సర్వర్‌ను ప్రారంభించండి';

  @override
  String get adminDlnaServerHelp =>
      'DLNA పరికరాలకు మీడియాను స్ట్రీమ్ చేయడానికి సర్వర్‌ను అనుమతిస్తుంది.';

  @override
  String get adminDlnaDefaultUser => 'డిఫాల్ట్ వినియోగదారు';

  @override
  String get adminDlnaDefaultUserHelp =>
      'కనెక్ట్ అయిన పరికరాలకు ఎవరి లైబ్రరీలు కనిపిస్తాయో నిర్దేశిస్తుంది. పరికర ప్రొఫైల్ దీన్ని మార్చవచ్చు.';

  @override
  String get adminDlnaDebugLog => 'DLNA డీబగ్ లాగింగ్‌ను ప్రారంభించండి';

  @override
  String get adminDlnaDebugLogHelp =>
      'పెద్ద లాగ్ ఫైల్‌లను రూపొందిస్తుంది. సమస్యలను పరిష్కరించేటప్పుడు మాత్రమే దీన్ని ఆన్ చేయండి.';

  @override
  String get adminDrawerCameraUpload => 'కెమెరా అప్‌లోడ్';

  @override
  String get adminPageDescCameraUpload => 'ఫోన్‌లలోని ఫోటోలు సేవ్ అయ్యే స్థలం';

  @override
  String get adminCameraUploadPath => 'కెమెరా అప్‌లోడ్ ఫోల్డర్';

  @override
  String get adminCameraUploadPathHelp =>
      'డిఫాల్ట్ ఫోల్డర్‌ను ఉపయోగించడానికి దీన్ని ఖాళీగా ఉంచండి. కస్టమ్ ఫోల్డర్‌ను లైబ్రరీగా కూడా జోడించాలి.';

  @override
  String get adminCameraUploadSubfolders =>
      'ప్రతి పరికరానికి ఒక సబ్‌ఫోల్డర్ రూపొందించండి';

  @override
  String get adminDrawerConversions => 'కన్వర్షన్‌లు';

  @override
  String get adminPageDescConversions =>
      'కన్వర్ట్ చేసిన మీడియా మరియు డౌన్‌లోడ్‌లు';

  @override
  String get adminConversionsTempPath => 'తాత్కాలిక ఫైల్ ఫోల్డర్';

  @override
  String get adminConversionsTempPathHelp =>
      'మీడియా కన్వర్ట్ అవుతున్నప్పుడు దాన్ని ఉంచే స్థలం.';

  @override
  String get adminConversionsFullSpeed => 'పూర్తి వేగంతో కన్వర్ట్ చేయండి';

  @override
  String get adminConversionsFullSpeedHelp =>
      'లోడ్‌ను తక్కువగా ఉంచడానికి డిఫాల్ట్‌గా కన్వర్షన్‌లు నెమ్మదిగా నడుస్తాయి.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'లైసెన్స్ స్థితి మరియు కీ';

  @override
  String get adminPremiereActive => 'ఈ సర్వర్‌లో Premiere చురుకుగా ఉంది.';

  @override
  String get adminPremiereInactive => 'ఈ సర్వర్‌లో Premiere కీ లేదు.';

  @override
  String get adminPremiereKeyInvalid =>
      'కీ సెట్ చేసి ఉంది కానీ చురుకుగా లేదు. దాన్ని తప్పుగా టైప్ చేసి ఉండవచ్చు లేదా గడువు ముగిసి ఉండవచ్చు.';

  @override
  String get adminPremiereCurrentKey => 'ప్రస్తుత కీ';

  @override
  String get adminPremiereNewKey => 'కొత్త కీ';

  @override
  String get adminPremiereNewKeyHint =>
      'మీ Emby Premiere ఇమెయిల్‌లోని కీని పేస్ట్ చేయండి.';

  @override
  String get adminPremiereSaveKey => 'కీని సేవ్ చేయండి';

  @override
  String get adminPremiereRemoveKey => 'కీని తొలగించండి';

  @override
  String get adminPremiereKeyRejected =>
      'Emby కీని సేవ్ చేసింది కానీ దాన్ని ఆమోదించలేదు.';

  @override
  String get adminPremiereLoadFailed => 'Premiere స్థితిని లోడ్ చేయలేకపోయాము';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere అవసరం';

  @override
  String get embyPremiereRequiredBody =>
      'దీనికి సర్వర్‌లో యాక్టివ్ Emby Premiere సబ్‌స్క్రిప్షన్ అవసరం.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'దీనికి యాక్టివ్ Emby Premiere సబ్‌స్క్రిప్షన్ అవసరం. Emby ఈ సెట్టింగ్‌ను ఉంచుతుంది, కానీ Premiere చురుకుగా మారే వరకు దాన్ని ఉపయోగించదు.';

  @override
  String get embyPremiereLearnMore => 'మరింత తెలుసుకోండి';

  @override
  String get embyPremiereSaveAnyway => 'అయినప్పటికీ సేవ్ చేయండి';

  @override
  String get embyPremiereEnterKey => 'కీని నమోదు చేయండి';

  @override
  String get adminPremiereNote =>
      'Emby Premiere అవసరం. సర్వర్ ఈ సెట్టింగ్‌ను ఉంచుతుంది, కానీ Premiere చురుకుగా మారే వరకు దాన్ని ఉపయోగించదు.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'వ్యక్తి';

  @override
  String get adminExternalIdTypeArtist => 'ఆర్టిస్ట్';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ఆల్బమ్ ఆర్టిస్ట్';

  @override
  String get adminExternalIdTypeOtherArtist => 'ఇతర కళాకారుడు';

  @override
  String get adminExternalIdTypeReleaseGroup => 'రిలీజ్ గ్రూప్';

  @override
  String get adminExternalIdTypeBook => 'పుస్తకం';

  @override
  String get adminPlaybackHwAccelWarning =>
      'కొన్ని సిస్టమ్‌లలో హార్డ్‌వేర్ యాక్సిలరేషన్ అస్థిరంగా ఉండవచ్చు. ఆపరేటింగ్ సిస్టమ్ మరియు వీడియో డ్రైవర్‌లను తాజాగా ఉంచండి, వీడియో ప్లే అవ్వడం ఆగిపోతే దీన్ని మళ్లీ \'ఏదీ కాదు\'కు సెట్ చేయండి.';

  @override
  String get adminLibMetadataChangeHelp =>
      'మెటాడేటా సెట్టింగ్‌లలో చేసే మార్పులు కొత్త కంటెంట్‌కు వర్తిస్తాయి. ఇప్పటికే ఉన్న కంటెంట్‌ను అప్‌డేట్ చేయడానికి, దాని వివరాల పేజీ నుండి రిఫ్రెష్ చేయండి లేదా లైబ్రరీని రిఫ్రెష్ చేయండి.';

  @override
  String get adminLibFetcherSettings => 'ఫెచర్ సెట్టింగ్‌లు';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type కోసం చిత్రాల ఆప్షన్‌లు';
  }

  @override
  String get adminLibFetchImages => 'చిత్రాలను పొందండి';

  @override
  String get adminLibMaxBackdrops =>
      'ఒక్కో ఐటెమ్‌కు గరిష్ట బ్యాక్‌డ్రాప్‌ల సంఖ్య';

  @override
  String get adminLibMinBackdropWidth =>
      'కనిష్ట బ్యాక్‌డ్రాప్ డౌన్‌లోడ్ వెడల్పు';

  @override
  String get adminImageTypeArt => 'క్లియర్‌ఆర్ట్';

  @override
  String get adminImageTypeBox => 'బాక్స్';

  @override
  String get adminImageTypeBoxRear => 'బాక్స్ (వెనుక)';

  @override
  String get adminImageTypeDisc => 'డిస్క్';

  @override
  String get adminImageTypeMenu => 'మెను';

  @override
  String get adminActivityMediaDetails => 'మీడియా వివరాలు';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'ఉదా. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'మూల భాష';

  @override
  String get adminMetadataFieldDateAdded => 'జోడించిన తేదీ';

  @override
  String get adminMetadataFieldArtists => 'కళాకారులు';

  @override
  String get adminMetadataFieldAlbumArtists => 'ఆల్బమ్ కళాకారులు';

  @override
  String get adminMetadataFieldAlbum => 'ఆల్బమ్';

  @override
  String get adminMetadataFieldSeriesName => 'సిరీస్ పేరు';

  @override
  String get adminMetadataFieldEpisodeNumber => 'ఎపిసోడ్ సంఖ్య';

  @override
  String get adminMetadataFieldSeasonNumber => 'సీజన్ సంఖ్య';

  @override
  String get adminMetadataFieldTrackNumber => 'ట్రాక్ సంఖ్య';

  @override
  String get adminMetadataFieldDiscNumber => 'డిస్క్ సంఖ్య';

  @override
  String get adminMetadataFieldAirTime => 'ప్రసార సమయం';

  @override
  String get adminMetadataFieldRuntime => 'నిమిషాల్లో వ్యవధి';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'జన్మస్థలం';

  @override
  String get adminMetadataFieldBirthDate => 'పుట్టిన తేదీ';

  @override
  String get adminMetadataFieldBirthYear => 'పుట్టిన సంవత్సరం';

  @override
  String get adminMetadataFieldDeathDate => 'మరణించిన తేదీ';

  @override
  String get adminMetadataFieldAspectRatio => 'అసలు యాస్పెక్ట్ రేషియో';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'ఈ సీజన్‌కు ముందు ప్రసారం';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'ఈ సీజన్ తర్వాత ప్రసారం';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'ఎపిసోడ్‌కు ముందు ప్రసారం';

  @override
  String get adminMetadataNamesHelp =>
      'ఒకటి కంటే ఎక్కువ పేర్లను సెమీకోలన్‌తో వేరు చేయండి.';

  @override
  String get adminMetadataSectionRatings => 'రేటింగ్‌లు';

  @override
  String get adminMetadataItemLocked =>
      'ఈ అంశం మెటాడేటా లాక్ చేసి ఉంది. దీన్ని గుర్తించే ముందు అన్‌లాక్ చేయండి.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'పేరు లేదా బాహ్య IDని నమోదు చేయండి.';

  @override
  String get adminLibMetadataReaders => 'మెటాడేటా రీడర్లు';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ఇలాంటి అంశాల ప్రొవైడర్లు: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'మీడియా సెగ్మెంట్ ప్రొవైడర్లు';

  @override
  String get adminLibEnableLibrary => 'లైబ్రరీని ప్రారంభించండి';

  @override
  String get adminLibEnableLibraryHelp =>
      'లైబ్రరీని నిలిపివేస్తే, అది అన్ని వినియోగదారు వ్యూలలో కనిపించదు.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'మీడియా ఫోల్డర్‌లలో లిరిక్స్‌ను సేవ్ చేయండి';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'కస్టమ్ ట్యాగ్ డిలిమిటర్‌ను ఉపయోగించండి';

  @override
  String get adminLibCustomTagDelimiters => 'కస్టమ్ ట్యాగ్ డిలిమిటర్';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'ట్యాగ్‌లను వేరు చేసే డిలిమిటర్‌లుగా పరిగణించాల్సిన అక్షరాలు.';

  @override
  String get adminLibDelimiterWhitelist => 'డిలిమిటర్ వైట్‌లిస్ట్';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'ట్యాగ్ విభజన నుండి మినహాయించాల్సిన అంశాలు, ప్రతి లైన్‌కు ఒకటి.';

  @override
  String get adminLibDownloadLanguages => 'డౌన్‌లోడ్ భాషలు';

  @override
  String get adminLibraryFolderRequired =>
      'ఈ లైబ్రరీకి కనీసం ఒక ఫోల్డర్‌ను జోడించండి.';

  @override
  String get adminRenameLibraryWarning =>
      'లైబ్రరీ పేరు మారిస్తే దాని మెటాడేటా అంతా పోతుంది. జాగ్రత్తగా కొనసాగండి.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" లైబ్రరీని తీసివేయాలా? డిస్క్‌లోని ఫైల్‌లు తొలగించబడవు.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'ఈ మీడియా స్థానాలు లైబ్రరీ నుండి తీసివేయబడతాయి:';

  @override
  String get adminRefreshMode => 'రిఫ్రెష్ మోడ్';

  @override
  String get adminRefreshModeScan =>
      'కొత్త, అప్‌డేట్ చేసిన ఫైల్‌ల కోసం స్కాన్ చేయండి';

  @override
  String get adminRefreshModeMissing => 'లేని మెటాడేటా కోసం వెతకండి';

  @override
  String get adminReplaceTrickplayImages =>
      'ఇప్పటికే ఉన్న ట్రిక్‌ప్లే చిత్రాలను భర్తీ చేయండి';

  @override
  String get adminRefreshDialogHelp =>
      'డ్యాష్‌బోర్డ్‌లో ప్రారంభించిన సెట్టింగ్‌లు, ఇంటర్నెట్ సేవల ఆధారంగా మెటాడేటా రిఫ్రెష్ చేయబడుతుంది.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$totalలో $shown';
  }

  @override
  String get adminLiveTvTabSources => 'ట్యూనర్లు, గైడ్';

  @override
  String get adminLiveTvTabRecordings => 'రికార్డింగ్‌లు';

  @override
  String get adminLiveTvAddTuner => 'ట్యూనర్ పరికరాన్ని జోడించండి';

  @override
  String get adminLiveTvEditTuner => 'ట్యూనర్ పరికరాన్ని సవరించండి';

  @override
  String get adminLiveTvTunerType => 'ట్యూనర్ రకం';

  @override
  String get adminLiveTvDetectDevices => 'నా పరికరాలను గుర్తించండి';

  @override
  String get adminLiveTvNoNewDevices => 'కొత్త పరికరాలేవీ కనిపించలేదు';

  @override
  String get adminLiveTvDrmNote => 'DRM ఉన్న ఛానెల్‌లు దిగుమతి చేయబడవు.';

  @override
  String get adminLiveTvTunerSaved => 'ట్యూనర్ సేవ్ చేయబడింది';

  @override
  String get adminLiveTvDeleteTuner => 'ట్యూనర్ పరికరాన్ని తొలగించండి';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'ఈ ట్యూనర్ పరికరాన్ని ఖచ్చితంగా తొలగించాలనుకుంటున్నారా?';

  @override
  String get adminLiveTvDeleteProvider => 'గైడ్ ప్రొవైడర్‌ను తొలగించండి';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'ఈ గైడ్ ప్రొవైడర్‌ను ఖచ్చితంగా తొలగించాలనుకుంటున్నారా?';

  @override
  String get adminLiveTvProviderSaved => 'గైడ్ ప్రొవైడర్ సేవ్ చేయబడింది';

  @override
  String get adminLiveTvAddProvider => 'ప్రొవైడర్‌ను జోడించండి';

  @override
  String get adminLiveTvRefreshGuide => 'గైడ్ డేటాను రిఫ్రెష్ చేయండి';

  @override
  String get adminLiveTvMapChannels => 'ఛానెల్‌లను మ్యాప్ చేయండి';

  @override
  String get adminLiveTvNoTunerChannels => 'ట్యూనర్ ఛానెల్‌లేవీ కనిపించలేదు';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV ఫైల్ పాత్ లేదా URL. సర్వర్ దాన్ని చదివి, అప్‌డేట్‌ల కోసం తనిఖీ చేస్తుంది. ఆ ఫైల్‌ను రూపొందించడం, అప్‌డేట్ చేయడం మీ బాధ్యత.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$urlలో ఖాతాను సృష్టించండి';
  }

  @override
  String get adminLiveTvSdSignIn => 'సైన్ ఇన్ చేయండి';

  @override
  String get adminLiveTvSdLineup => 'లైనప్';

  @override
  String get adminLiveTvSdSelectLineup =>
      'లైనప్‌ను ఎంచుకోండి. జాబితాలో ఏవీ లేకపోతే, మీ వినియోగదారు పేరు, పాస్‌వర్డ్, పోస్టల్ కోడ్‌ను తనిఖీ చేయండి.';

  @override
  String get adminLiveTvGuideDays =>
      'డౌన్‌లోడ్ చేయాల్సిన గైడ్ డేటా రోజుల సంఖ్య';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'ఎక్కువ రోజులు ఎంచుకుంటే ముందుగానే షెడ్యూల్ చేయవచ్చు, మరిన్ని జాబితాలను చూడవచ్చు, కానీ డౌన్‌లోడ్‌కు ఎక్కువ సమయం పడుతుంది. ఛానెల్‌ల సంఖ్య ఆధారంగా ఆటోమేటిక్ ఒక విలువను ఎంచుకుంటుంది.';

  @override
  String get adminLiveTvRecordingPath => 'డిఫాల్ట్ రికార్డింగ్ పాత్';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'రికార్డింగ్‌లు సేవ్ చేయబడే స్థలం. ఖాళీగా ఉంచితే, సర్వర్ ప్రోగ్రామ్ డేటా ఫోల్డర్ ఉపయోగించబడుతుంది.';

  @override
  String get adminLiveTvStartWhenPossible => 'వీలైనప్పుడు ప్రారంభించండి';

  @override
  String get adminLiveTvStopWhenPossible => 'వీలైనప్పుడు ఆపండి';

  @override
  String get adminLiveTvMinutesBefore => 'నిమిషాల ముందు';

  @override
  String get adminLiveTvMinutesAfter => 'నిమిషాల తర్వాత';

  @override
  String get adminLiveTvSectionGuide => 'గైడ్ డేటా';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'డిఫాల్ట్ రికార్డింగ్ సెట్టింగ్‌లు';

  @override
  String get adminLiveTvSectionMetadata => 'రికార్డింగ్ మెటాడేటా';

  @override
  String adminUserLastActivity(String time) {
    return 'చివరి యాక్టివిటీ $time';
  }

  @override
  String get adminCurrentPassword => 'ప్రస్తుత పాస్‌వర్డ్';

  @override
  String get adminChannelAccess => 'ఛానెల్ యాక్సెస్';

  @override
  String get adminDeviceAccess => 'పరికర యాక్సెస్';

  @override
  String get adminDeleteFromAllLibraries => 'అన్ని లైబ్రరీలు';

  @override
  String get adminUserDisabledBanner =>
      'ఈ వినియోగదారు నిలిపివేయబడ్డారు. వారు మళ్లీ సైన్ ఇన్ చేయడానికి అనుమతులలో \'నిలిపివేయబడింది\' ఆప్షన్‌ను ఆఫ్ చేయండి.';

  @override
  String get adminNewPasswordEmpty => 'కొత్త పాస్‌వర్డ్ ఖాళీగా ఉండకూడదు';

  @override
  String get adminScheduleStartBeforeEnd =>
      'ప్రారంభ సమయం ముగింపు సమయం కంటే ముందు ఉండాలి';

  @override
  String get adminDashboardAlerts => 'అలర్ట్‌లు';

  @override
  String get adminSessionGoHome => 'హోమ్ స్క్రీన్‌కు వెళ్లండి';

  @override
  String get adminPlayMethodRemux => 'రీమక్సింగ్';

  @override
  String get adminPlayMethodDirectStream => 'డైరెక్ట్ స్ట్రీమింగ్';

  @override
  String get adminPlayMethodDirectPlay => 'డైరెక్ట్ ప్లే అవుతోంది';

  @override
  String get adminLogLevelTrace => 'ట్రేస్';

  @override
  String get adminLogLevelDebug => 'డీబగ్';

  @override
  String get adminLogLevelInformation => 'సమాచారం';

  @override
  String get adminLogLevelWarning => 'హెచ్చరిక';

  @override
  String get adminLogLevelError => 'లోపం';

  @override
  String get adminLogLevelCritical => 'క్రిటికల్';

  @override
  String get adminLogLevelNone => 'ఏదీ లేదు';

  @override
  String get adminActivityAllUsers => 'అందరు వినియోగదారులు';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'చివరిసారి రన్: $time, పట్టిన సమయం: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'విఫలమైంది';

  @override
  String get adminTaskResultCancelled => 'రద్దు చేయబడింది';

  @override
  String get adminTaskResultAborted =>
      'సర్వర్ షట్‌డౌన్ వల్ల మధ్యలోనే ఆగిపోయింది';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds సె';
  }

  @override
  String get adminDeleteTaskTrigger => 'టాస్క్ ట్రిగ్గర్‌ను తొలగించండి';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'ఈ టాస్క్ ట్రిగ్గర్‌ను ఖచ్చితంగా తొలగించాలనుకుంటున్నారా?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'ప్రతి $minutes నిమిషాలకు';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'ప్రతి $hours గంటలకు';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes నిమిషాలు';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours గంటలు';
  }

  @override
  String get adminTimeLimitHours => 'సమయ పరిమితి (గంటలు)';

  @override
  String get adminTranscodingDecodingFor =>
      'వీటికి హార్డ్‌వేర్ డీకోడింగ్‌ను ప్రారంభించండి';

  @override
  String get adminTranscodingThreadCountHelp =>
      'ఒక ట్రాన్స్‌కోడ్ ఉపయోగించగల గరిష్ఠ థ్రెడ్‌లు. తక్కువ థ్రెడ్‌లు CPU వినియోగాన్ని తగ్గిస్తాయి, కానీ సజావుగా ప్లేబ్యాక్ జరగడానికి వేగం సరిపోకపోవచ్చు.';

  @override
  String get adminTranscodingThreadMax => 'గరిష్ఠం';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg పాత్';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'సర్వర్ ఉపయోగించే FFmpeg. ఇది సర్వర్‌లో సెట్ చేయబడి ఉంటుంది, ఇక్కడ కాదు.';

  @override
  String get adminTranscodingAudioSeek => 'ఆడియో సీక్ విధానం';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS స్ట్రీమ్‌లో మీరు సీక్ చేసినప్పుడు సర్వర్ ఆడియోను ఎలా నిర్వహిస్తుంది.';

  @override
  String get adminTranscodingTrimCopiedAudio =>
      'కాపీ చేసిన ఆడియోను ట్రిమ్ చేయండి';

  @override
  String get adminTranscodingTranscodeAudio => 'ఆడియోను ట్రాన్స్‌కోడ్ చేయండి';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ఆడియోబుక్ కొనసాగింపు కనీస సమయం (నిమిషాలు)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'ఈ సమయం కంటే ముందు ఆపిన ఆడియోబుక్‌లను ప్లే చేయనివిగా పరిగణిస్తారు.';

  @override
  String get adminResumeAudiobookRemaining =>
      'కొనసాగించడానికి ఆడియోబుక్‌లో మిగిలి ఉండాల్సిన నిమిషాలు';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'దీనికంటే తక్కువ నిమిషాలు మిగిలి ఉండగా ఆపిన ఆడియోబుక్‌లను ప్లే చేసినవిగా పరిగణిస్తారు.';

  @override
  String get adminBrandingSplashSection => 'స్ప్లాష్ స్క్రీన్';

  @override
  String get adminBrandingSectionWebClient => 'వెబ్ క్లయింట్';

  @override
  String get adminBrandingSplashSizeHint =>
      'కస్టమ్ చిత్రాలు 16x9 యాస్పెక్ట్ రేషియోలో, కనీసం 1920x1080 పరిమాణంలో ఉండాలి.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'సర్వర్ చిరునామా సెట్టింగ్‌లు';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS సెట్టింగ్‌లు';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'రిమోట్ యాక్సెస్ సెట్టింగ్‌లు';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP ప్రోటోకాల్‌లు';

  @override
  String get adminNetworkingSectionDiscovery => 'నెట్‌వర్క్ డిస్కవరీ';

  @override
  String get adminNetworkingSectionFirewall =>
      'ఫైర్‌వాల్, ప్రాక్సీ సెట్టింగ్‌లు';

  @override
  String get adminNetworkingLocalHttpPort => 'స్థానిక HTTP పోర్ట్ నంబర్';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP సర్వర్ కోసం TCP పోర్ట్ నంబర్.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS పోర్ట్‌లో కనెక్షన్‌లను స్వీకరించండి. ఇది పనిచేయడానికి చెల్లుబాటు అయ్యే సర్టిఫికెట్‌ను కూడా సెట్ చేయాలి.';

  @override
  String get adminNetworkingLocalHttpsPort => 'స్థానిక HTTPS పోర్ట్ నంబర్';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS సర్వర్ కోసం TCP పోర్ట్ నంబర్.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'సర్వర్ URLకి ఒక సబ్‌డైరెక్టరీని జోడిస్తుంది, ఉదాహరణకు https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'స్థానిక నెట్‌వర్క్ చిరునామాకు బైండ్ చేయండి';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP సర్వర్ స్థానిక IP చిరునామాను ఓవర్‌రైడ్ చేస్తుంది. అన్ని చిరునామాలకు బైండ్ చేయడానికి ఖాళీగా ఉంచండి. మార్పు వర్తించాలంటే రీస్టార్ట్ చేయాలి.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'బ్యాండ్‌విడ్త్, రిమోట్ యాక్సెస్ పరిమితుల కోసం స్థానికంగా పరిగణించాల్సిన నెట్‌వర్క్‌ల IP చిరునామాలు లేదా IP/netmask ఎంట్రీలు. అన్ని RFC1918 చిరునామాలను స్థానికంగా పరిగణించడానికి దీన్ని ఖాళీగా ఉంచండి.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'ఈ సర్వర్ ముందు ఉండే ప్రాక్సీల IP చిరునామాలు లేదా హోస్ట్ పేర్లు. X-Forwarded-For హెడర్‌లను చదవడానికి ఇది అవసరం. మార్పు వర్తించాలంటే రీస్టార్ట్ చేయాలి.';

  @override
  String get adminNetworkingCustomCertPath => 'కస్టమ్ SSL సర్టిఫికేట్ పాత్';

  @override
  String get adminNetworkingCertPathHelp =>
      'కస్టమ్ డొమైన్‌లో TLS కోసం సర్టిఫికేట్ మరియు ప్రైవేట్ కీ ఉన్న PKCS #12 ఫైల్ పాత్.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'మీ సర్టిఫికేట్‌కు పాస్‌వర్డ్ అవసరమైతే దాన్ని నమోదు చేయండి.';

  @override
  String get adminNetworkingAllowRemote =>
      'ఈ సర్వర్‌కు రిమోట్ కనెక్షన్‌లను అనుమతించండి';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'ఆఫ్‌లో ఉన్నప్పుడు, అన్ని రిమోట్ కనెక్షన్‌లు బ్లాక్ అవుతాయి.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'రిమోట్ నెట్‌వర్క్‌ల IP చిరునామాలు లేదా IP/నెట్‌మాస్క్ ఎంట్రీలు. అన్ని రిమోట్ చిరునామాలను అనుమతించడానికి దీన్ని ఖాళీగా ఉంచండి.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'రిమోట్ IP చిరునామా ఫిల్టర్ మోడ్';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'స్థానిక HTTP పోర్ట్‌కు మ్యాప్ చేసిన పబ్లిక్ పోర్ట్.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'స్థానిక HTTPS పోర్ట్‌కు మ్యాప్ చేసిన పబ్లిక్ పోర్ట్.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'ఆటో డిస్కవరీని ప్రారంభించండి';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'UDP పోర్ట్ 7359లో యాప్‌లు ఈ సర్వర్‌ని కనుగొనేలా చేస్తుంది.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'అంతర్గత మరియు బాహ్య యాక్సెస్ కోసం ఒకే పబ్లిష్ చేసిన సర్వర్ URIని ఉపయోగించండి';

  @override
  String get adminNetworkingPublishedUri => 'పబ్లిష్ చేసిన సర్వర్ URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'ఇంటర్‌ఫేస్ లేదా క్లయింట్ IP చిరునామా ఆధారంగా సర్వర్ అందించే URIని భర్తీ చేస్తుంది.';

  @override
  String get adminNetworkingInternalUri => 'అంతర్గత URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'అంతర్గత యాక్సెస్ కోసం పబ్లిష్ చేసిన సర్వర్ URI.';

  @override
  String get adminNetworkingExternalUri => 'బాహ్య URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'బాహ్య యాక్సెస్ కోసం పబ్లిష్ చేసిన సర్వర్ URI.';

  @override
  String get adminNetworkingOtherPublishedUris => 'ఇతర పబ్లిష్ చేసిన URIలు';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'ఒక సబ్‌నెట్ లేదా ఇంటర్‌ఫేస్ కోసం URIలు, subnet=URI రూపంలో రాయాలి.';

  @override
  String get adminBackupsHelp =>
      'మీ సర్వర్ స్నాప్‌షాట్‌లను రూపొందించి, రీస్టోర్ చేయండి. వీటిలో డేటాబేస్, మెటాడేటా, సబ్‌టైటిల్స్ మరియు ట్రిక్‌ప్లే చిత్రాలు ఉండవచ్చు.';

  @override
  String get adminBackupDisclaimer =>
      'మీ లైబ్రరీ పరిమాణాన్ని బట్టి, బ్యాకప్‌కు కొంత సమయం పట్టవచ్చు.';

  @override
  String get adminBackupTasksWarningTitle =>
      'షెడ్యూల్ చేసిన టాస్క్‌లు నడుస్తున్నాయి';

  @override
  String get adminBackupTasksWarning =>
      'బ్యాకప్ రూపొందించే ముందు ఈ టాస్క్‌లను ఆపండి లేదా అవి పూర్తయ్యే వరకు వేచి ఉండండి.';

  @override
  String get adminBackupArchiveNotFound =>
      'సర్వర్ ఈ బ్యాకప్ ఆర్కైవ్‌ను కనుగొనలేకపోయింది.';

  @override
  String get adminRestoreInProgress => 'రీస్టోర్ జరుగుతోంది';

  @override
  String get adminRestoreWaitingForServer =>
      'సర్వర్ తిరిగి అందుబాటులోకి రావడం కోసం వేచి ఉంది.';

  @override
  String get adminRestoreSucceeded => 'రీస్టోర్ పూర్తయింది';

  @override
  String get adminLogWatch => 'చూడండి';

  @override
  String get adminLogStopWatching => 'చూడటం ఆపండి';

  @override
  String get adminPluginInstallConfirmTitle =>
      'ప్లగిన్ ఇన్‌స్టాలేషన్‌ను నిర్ధారించండి';

  @override
  String get adminPluginInstallDisclaimer =>
      'థర్డ్-పార్టీ ప్లగిన్‌ను ఇన్‌స్టాల్ చేయడంలో రిస్క్‌లు ఉంటాయి. ఇందులో అస్థిరమైన లేదా హానికరమైన కోడ్ ఉండవచ్చు మరియు ఇది ఎప్పుడైనా మారవచ్చు. మీరు విశ్వసించే డెవలపర్ల ప్లగిన్‌లను మాత్రమే ఇన్‌స్టాల్ చేయండి. అవి బాహ్య సర్వీసులకు అభ్యర్థనలు పంపడం, లైబ్రరీ స్కాన్‌లను నెమ్మదింపజేయడం లేదా బ్యాక్‌గ్రౌండ్ పనులను జోడించడం వంటివి చేయగలవని గుర్తుంచుకోండి.';

  @override
  String get adminGroupOverview => 'అవలోకనం';

  @override
  String get adminGroupLibrary => 'లైబ్రరీ';

  @override
  String get adminGroupPlayback => 'ప్లేబ్యాక్';

  @override
  String get adminGroupPeople => 'ప్రజలు';

  @override
  String get adminGroupSystem => 'సిస్టమ్';

  @override
  String get adminAreasLabel => 'అడ్మిన్ విభాగాలు';

  @override
  String get adminPagesLabel => 'పేజీలు';

  @override
  String get adminPageDescDashboard =>
      'సర్వర్ స్థితి, సెషన్‌లు మరియు ఇటీవలి కార్యకలాపాలు';

  @override
  String get adminPageDescAnalytics =>
      'లైబ్రరీ పరిమాణాలు, కోడెక్‌లు మరియు ఫార్మాట్‌లు';

  @override
  String get adminPageDescActivity => 'సర్వర్‌లో జరిగినవన్నీ';

  @override
  String get adminPageDescTasks =>
      'స్కాన్‌లు, క్లీనప్‌లు మరియు వాటి ట్రిగ్గర్‌లు';

  @override
  String get adminPageDescLibraries =>
      'ఫోల్డర్‌లు, స్కానర్‌లు మరియు మెటాడేటా ఫెచ్చర్‌లు';

  @override
  String get adminPageDescDisplay => 'వినియోగదారులకు లైబ్రరీలు ఎలా కనిపిస్తాయి';

  @override
  String get adminPageDescMetadata => 'డిఫాల్ట్ భాష, దేశం మరియు చిత్రాలు';

  @override
  String get adminPageDescNfo => 'Kodi NFO చదవడం మరియు సేవ్ చేయడం';

  @override
  String get adminPageDescLiveTv =>
      'ట్యూనర్‌లు, గైడ్ డేటా మరియు రికార్డింగ్‌లు';

  @override
  String get adminPageDescTranscoding =>
      'హార్డ్‌వేర్ యాక్సిలరేషన్, ఎన్‌కోడర్‌లు, టోన్ మ్యాపింగ్';

  @override
  String get adminPageDescResume =>
      'అంశాలు ఎప్పుడు ప్రారంభమైనవిగా లేదా ప్లే చేసినవిగా లెక్కించబడతాయి';

  @override
  String get adminPageDescStreaming => 'రిమోట్ బిట్‌రేట్ పరిమితి';

  @override
  String get adminPageDescTrickplay => 'సీక్ ప్రివ్యూ థంబ్‌నెయిల్స్';

  @override
  String get adminPageDescUsers =>
      'ఖాతాలు, యాక్సెస్ మరియు తల్లిదండ్రుల నియంత్రణ';

  @override
  String get adminPageDescDevices =>
      'సైన్ ఇన్ చేసిన పరికరాలు మరియు వాటి పేర్లు';

  @override
  String get adminPageDescApiKeys => 'యాప్‌లు మరియు స్క్రిప్ట్‌ల కోసం కీలు';

  @override
  String get adminPageDescSettings => 'సర్వర్ పేరు, భాష, పాత్‌లు, పనితీరు';

  @override
  String get adminPageDescBranding =>
      'లాగిన్ సందేశం, కస్టమ్ CSS, స్ప్లాష్ స్క్రీన్';

  @override
  String get adminPageDescNetworking =>
      'పోర్ట్‌లు, HTTPS, LAN మరియు రిమోట్ యాక్సెస్';

  @override
  String get adminPageDescPlugins =>
      'ఇన్‌స్టాల్ చేసిన ప్లగిన్‌లు మరియు క్యాటలాగ్';

  @override
  String get adminPageDescRepositories => 'ప్లగిన్‌లు ఎక్కడి నుండి వస్తాయి';

  @override
  String get adminPageDescBackups =>
      'సర్వర్ బ్యాకప్‌లను రూపొందించి, రీస్టోర్ చేయండి';

  @override
  String get adminPageDescLogs => 'సర్వర్ లాగ్ ఫైళ్లు';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count సెట్టింగ్‌లలో వెతకండి';
  }

  @override
  String get adminSearchNoResults => 'సరిపోయే సెట్టింగ్‌లు లేవు';

  @override
  String get adminSearchClear => 'శోధనను క్లియర్ చేయండి';

  @override
  String get adminUnsavedChanges => 'సేవ్ చేయని మార్పులు';

  @override
  String get adminDiscard => 'విస్మరించండి';

  @override
  String get adminLeaveTitle => 'సేవ్ చేయని మార్పులను విస్మరించాలా?';

  @override
  String get adminLeaveMessage => 'ఈ పేజీలో చేసిన మార్పులు ఇంకా సేవ్ కాలేదు.';

  @override
  String get adminKeepEditing => 'ఎడిటింగ్ కొనసాగించండి';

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
  String get adminMetadataFieldCustomRating => 'కస్టమ్ రేటింగ్';

  @override
  String get adminMetadataFieldTagline => 'ట్యాగ్‌లైన్';

  @override
  String get adminMetadataFieldOverview => 'అవలోకనం';

  @override
  String get adminMetadataFieldDisplayOrder => 'ప్రదర్శన క్రమం';

  @override
  String get adminMetadataDisplayOrderAired => 'ప్రసార క్రమం';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'మొదటి ప్రసార తేదీ';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'అబ్సల్యూట్';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'డిజిటల్';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'స్టోరీ ఆర్క్';

  @override
  String get adminMetadataDisplayOrderProduction => 'నిర్మాణం';

  @override
  String get adminMetadataDisplayOrderTv => 'టీవీ';

  @override
  String get adminMetadataDisplayOrderAlternate => 'ప్రత్యామ్నాయం';

  @override
  String get adminMetadataDisplayOrderRegional => 'ప్రాంతీయం';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'ప్రత్యామ్నాయ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'సవరించిన తేదీ';

  @override
  String get adminMetadataDisplayOrderSortName => 'సార్ట్ పేరు';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'విడుదల తేదీ';

  @override
  String get adminMetadataSettings => 'మెటాడేటా సెట్టింగ్‌లు';

  @override
  String get adminMetadataDownloadLanguage => 'ప్రాధాన్య డౌన్‌లోడ్ భాష';

  @override
  String get adminMetadataCountryRegion => 'దేశం/ప్రాంతం';

  @override
  String get adminMetadataInheritHelp =>
      'పేరెంట్ అంశం నుండి లేదా సర్వర్ డిఫాల్ట్ నుండి సెట్టింగ్‌ను పొందడానికి దీన్ని డిఫాల్ట్‌లోనే ఉంచండి.';

  @override
  String get adminMetadataField3DFormat => '3D ఫార్మాట్';

  @override
  String get adminMetadataPersonKindActor => 'నటుడు';

  @override
  String get adminMetadataPersonKindDirector => 'దర్శకుడు';

  @override
  String get adminMetadataPersonKindComposer => 'స్వరకర్త';

  @override
  String get adminMetadataPersonKindWriter => 'రచయిత';

  @override
  String get adminMetadataPersonKindGuestStar => 'అతిథి నటుడు';

  @override
  String get adminMetadataPersonKindProducer => 'నిర్మాత';

  @override
  String get adminMetadataPersonKindConductor => 'ఆర్కెస్ట్రా కండక్టర్';

  @override
  String get adminMetadataPersonKindLyricist => 'గీత రచయిత';

  @override
  String get adminMetadataPersonKindArranger => 'అరేంజర్';

  @override
  String get adminMetadataPersonKindEngineer => 'ఇంజనీర్';

  @override
  String get adminMetadataPersonKindMixer => 'మిక్సర్';

  @override
  String get adminMetadataPersonKindRemixer => 'రీమిక్సర్';

  @override
  String get adminMetadataPersonKindCreator => 'సృష్టికర్త';

  @override
  String get adminMetadataPersonKindArtist => 'ఆర్టిస్ట్';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ఆల్బమ్ ఆర్టిస్ట్';

  @override
  String get adminMetadataPersonKindAuthor => 'రచయిత';

  @override
  String get adminMetadataPersonKindIllustrator => 'చిత్రకారుడు';

  @override
  String get adminMetadataPersonKindPenciller => 'పెన్సిలర్';

  @override
  String get adminMetadataPersonKindInker => 'ఇంకర్';

  @override
  String get adminMetadataPersonKindColorist => 'కలరిస్ట్';

  @override
  String get adminMetadataPersonKindLetterer => 'లెటరర్';

  @override
  String get adminMetadataPersonKindCoverArtist => 'కవర్ ఆర్టిస్ట్';

  @override
  String get adminMetadataPersonKindEditor => 'ఎడిటర్';

  @override
  String get adminMetadataPersonKindTranslator => 'అనువాదకుడు';

  @override
  String get adminMetadataPersonKindNarrator => 'వ్యాఖ్యాత';

  @override
  String get adminMetadataAirDays => 'ప్రసార రోజులు';

  @override
  String get adminMetadataLockItem =>
      'భవిష్యత్తులో మెటాడేటా మార్పులను నివారించడానికి ఈ అంశాన్ని లాక్ చేయండి';

  @override
  String get adminMetadataEnabledFields => 'ఎనేబుల్ చేసిన ఫీల్డ్‌లు';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ఒక ఫీల్డ్‌ను లాక్ చేసి, దాని డేటా మారకుండా నిరోధించడానికి ఎంపికను తీసివేయండి.';

  @override
  String get adminMetadataLockFieldName => 'పేరు';

  @override
  String get adminMetadataLockFieldOverview => 'అవలోకనం';

  @override
  String get adminMetadataLockFieldGenres => 'శైలులు';

  @override
  String get adminMetadataLockFieldOfficialRating => 'పేరెంటల్ రేటింగ్';

  @override
  String get adminMetadataLockFieldCast => 'ప్రజలు';

  @override
  String get adminMetadataLockFieldProductionLocations => 'నిర్మాణ ప్రదేశాలు';

  @override
  String get adminMetadataLockFieldBirthLocation => 'జన్మస్థలం';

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
  String get adminPluginsRestartRequired => 'పునఃప్రారంభం అవసరం';

  @override
  String get adminPluginsNoSearchResults => 'మీ శోధనకు సరిపోలే ప్లగిన్‌లు లేవు';

  @override
  String get adminPluginsNoneInstalled => 'ప్లగిన్‌లు ఏవీ ఇన్‌స్టాల్ చేయబడలేదు';

  @override
  String get adminPluginsNoneActive => 'యాక్టివ్ ప్లగిన్‌లు ఏవీ లేవు';

  @override
  String get adminPluginsNoneRequireRestart =>
      'సర్వర్ రీస్టార్ట్ అవసరమైన ప్లగిన్‌లు ఏవీ లేవు';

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
  String get syncPlayRepeatSubtitle =>
      'ఒక అంశాన్ని లేదా మొత్తం క్యూను మళ్లీ ప్లే చేయండి';

  @override
  String get syncPlayRepeatOne => 'ఒకటి';

  @override
  String get syncPlayShuffleSubtitle =>
      'క్యూను వరుస క్రమంలో లేదా షఫుల్ చేసి ప్లే చేయండి';

  @override
  String get syncPlayShuffleModeShuffled => 'షఫుల్ చేయబడింది';

  @override
  String get syncPlayShuffleModeSorted => 'క్రమబద్ధీకరించబడింది';

  @override
  String get syncPlayParticipantYou => 'మీరు';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'క్యూలో ఇంకా ఏదీ లేదు';

  @override
  String get syncPlayOthersCanJoinHint =>
      'ఈ గ్రూప్ ఉన్నంత వరకు ఇతరులు తమ SyncPlay స్క్రీన్ నుండి చేరవచ్చు.';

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
  String get syncPlayCreateGroupSubtitle => 'చేరిన వారందరితో కలిసి చూడండి';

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
    return 'అందుబాటులో ఉన్న గ్రూప్‌లు · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'సమూహాలు అందుబాటులో లేవు';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'ఈ సర్వర్‌లో ఇతరులు సృష్టించే గ్రూప్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay సమూహంలో చేరాలా?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay సమూహంలో చేరడం వలన మీ ప్రస్తుత ప్లేబ్యాక్ క్యూను భర్తీ చేయవచ్చు. కొనసాగించాలా?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'గ్రూప్‌లో చేరితే మీ ప్రస్తుత ప్లేబ్యాక్ క్యూ మారిపోవచ్చు.';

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
  String get kidsMode => 'పిల్లల మోడ్';

  @override
  String get kidsModeSubtitle =>
      'యాప్‌ను సులభతరం చేసి, బయటకు వెళ్లే మార్గాన్ని PINతో లాక్ చేయండి';

  @override
  String get kidsModeExit => 'పిల్లల మోడ్ నుండి నిష్క్రమించండి';

  @override
  String get kidsModeExitSubtitle =>
      'పూర్తి యాప్‌ను తిరిగి పొందడానికి మీ PINను నమోదు చేయండి';

  @override
  String get kidsModeNoPin =>
      'ఈ పరికరంలో కిడ్స్ మోడ్ PIN లేదు, కాబట్టి కిడ్స్ మోడ్ ఆన్‌లోనే ఉంటుంది. యాప్ డేటాను క్లియర్ చేస్తే ఇది ఆఫ్ అవుతుంది.';

  @override
  String get kidsShowsTitle => 'నా షోలు';

  @override
  String get kidsShowsSayIt => 'చెప్పు';

  @override
  String get kidsShowsSpellIt => 'స్పెల్ చేయి';

  @override
  String get kidsShowsEmpty => 'ఇక్కడ ఇంకా షోలు ఏవీ లేవు';

  @override
  String get kidsSpellPickLetter => 'ఒక అక్షరం ఎంచుకో';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” అనే పేరుతో ఏదీ లేదు';
  }

  @override
  String get kidsSpellTryAnother =>
      'వేరే అక్షరం ప్రయత్నించు, లేదా వీటిలో ఒకదాన్ని ఎంచుకో';

  @override
  String get kidsMoviesTitle => 'నా సినిమాలు';

  @override
  String get kidsMoviesEmpty => 'ఇక్కడ ఇంకా సినిమాలు ఏవీ లేవు';

  @override
  String get kidsGamesTitle => 'నా గేమ్‌లు';

  @override
  String get kidsGamesEmpty => 'ఇక్కడ ఇంకా గేమ్‌లు ఏవీ లేవు';

  @override
  String kidsHomeGreeting(String name) {
    return 'హాయ్, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$namesని అడుగు';
  }

  @override
  String get kidsModeAskSubtitle =>
      'కిడ్స్ మోడ్ ఆఫ్ చేయమని వారికి మెసేజ్ పంపుతుంది';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first లేదా $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names జవాబు కోసం వేచి చూస్తున్నాం';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title సరే అన్నారు';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ఇప్పుడు వద్దు అన్నారు';
  }

  @override
  String get kidsModeAskEnded =>
      'ఎవరూ జవాబు ఇవ్వలేదు. నువ్వు తర్వాత మళ్లీ అడగవచ్చు.';

  @override
  String get kidsModeAskFailed => 'మెసేజ్ వెళ్లలేదు. మళ్లీ ప్రయత్నించు.';

  @override
  String kidsAskTitle(String name) {
    return '$name కిడ్స్ మోడ్ నుండి బయటకు రావాలనుకుంటున్నారు';
  }

  @override
  String kidsAskBody(String name) {
    return 'ఆమోదిస్తే $name ఉపయోగిస్తున్న పరికరంలో కిడ్స్ మోడ్ ఆఫ్ అవుతుంది.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name కోసం కిడ్స్ మోడ్ ఆఫ్ అవుతోంది';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name కోసం కిడ్స్ మోడ్ ఆన్‌లోనే ఉంటుంది';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ఇప్పటికే సమాధానం ఇచ్చారు';
  }

  @override
  String get kidsAskGone => 'ఈ అభ్యర్థన ముగిసింది';

  @override
  String get kidsAskInKidsMode =>
      'ఈ పరికరం కిడ్స్ మోడ్‌లో ఉంది, కాబట్టి పెద్దలు తమ సొంత పరికరంలో స్పందించాలి.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$nameకి మారడానికి కిడ్స్ మోడ్ PIN నమోదు చేయండి';
  }

  @override
  String get kidsPlayerWords => 'స్క్రీన్‌పై మాటలు';

  @override
  String get kidsPlayerAlmostDone => 'దాదాపు అయిపోయింది!';

  @override
  String get pinIncorrect => 'తప్పు పిన్';

  @override
  String pinTryAgainIn(String wait) {
    return 'చాలా ఎక్కువ ప్రయత్నాలు జరిగాయి. $wait తర్వాత మళ్లీ ప్రయత్నించండి.';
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
  String get removeFromPlaylist => 'ప్లేలిస్ట్ నుండి తొలగించండి';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist నుండి $itemను తొలగించాలా?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'ప్లేలిస్ట్ నుండి తీసివేయడం సాధ్యం కాలేదు';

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
  String get playerTooltipPictureInPicture => 'పిక్చర్-ఇన్-పిక్చర్';

  @override
  String get playerTooltipExitPictureInPicture =>
      'పిక్చర్-ఇన్-పిక్చర్ నుండి నిష్క్రమించండి';

  @override
  String get playerPlayingInPictureInPicture =>
      'పిక్చర్-ఇన్-పిక్చర్‌లో ప్లే అవుతోంది';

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
  String get playerTooltipMinimize => 'ప్లేయర్‌ను చిన్నది చేయండి';

  @override
  String get miniPlayerOpenPlayer => 'ప్లేయర్‌ను తెరవండి';

  @override
  String get contextMenuMarkWatched => 'వీక్షించినట్లు గుర్తు పెట్టండి';

  @override
  String get contextMenuMarkUnwatched => 'చూడనివిగా గుర్తించండి';

  @override
  String get contextMenuAddToFavorites => 'ఇష్టమైన వాటికి జోడించండి';

  @override
  String get contextMenuRemoveFromFavorites => 'ఇష్టమైన వాటి నుండి తీసివేయండి';

  @override
  String get contextMenuGoToSeason => 'సీజన్‌కు వెళ్లండి';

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
  String get contextMenuRemoveFromCollection => 'కలెక్షన్ నుండి తొలగించండి';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$collection నుండి $itemను తొలగించాలా? ఇది మీ లైబ్రరీలోనే ఉంటుంది.';
  }

  @override
  String get removeFromCollectionFailed =>
      'కలెక్షన్ నుండి తీసివేయడం సాధ్యం కాలేదు';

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
      'ఈ సర్వర్ సర్టిఫికెట్ విశ్వసనీయమైనది కాదు. ఇది మీ సొంత సర్వర్ అయి, సెల్ఫ్-సైన్డ్ లేదా ప్రైవేట్ సర్టిఫికెట్‌ను ఉపయోగిస్తుంటే, మీరు దాన్ని ఇక్కడ అనుమతించవచ్చు.';

  @override
  String get clientCertTitle => 'క్లయింట్ సర్టిఫికెట్';

  @override
  String clientCertHost(String host) {
    return '$host కోసం సర్టిఫికెట్';
  }

  @override
  String get clientCertChooseFile => 'ఫైల్‌ను ఎంచుకోండి';

  @override
  String get clientCertPassword => 'సర్టిఫికేట్ పాస్‌వర్డ్';

  @override
  String get clientCertStartUpload => 'ఫోన్ నుండి పంపండి';

  @override
  String get clientCertUploadHint =>
      'మీ ఫోన్‌తో ఈ కోడ్‌ను స్కాన్ చేయండి లేదా దాని బ్రౌజర్‌లో చిరునామాను తెరిచి, ఆపై ఫైల్‌ను ఎంచుకుని దాని పాస్‌వర్డ్‌ను నమోదు చేయండి.';

  @override
  String get clientCertStopUpload => 'వేచి ఉండటం ఆపండి';

  @override
  String get clientCertNoFileData =>
      'ఫైల్‌ను చదవడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get clientCertPickFailed => 'ఫైల్ పికర్‌ను తెరవడం సాధ్యం కాలేదు.';

  @override
  String get clientCertUploadFailed =>
      'అప్‌లోడ్ పేజీని ప్రారంభించడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get clientCertNoSecureStorage =>
      'ఈ పరికరంలో సురక్షిత నిల్వ లేదు, కాబట్టి సర్టిఫికెట్‌ను సేవ్ చేయడం సాధ్యం కాదు. Linuxలో, libsecretను ఇన్‌స్టాల్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get clientCertDecodeFailed =>
      'ఆ ఫైల్‌ను సర్టిఫికెట్‌గా చదవడం సాధ్యం కాలేదు. అది .p12 లేదా .pfx ఫైల్ అని నిర్ధారించుకోండి.';

  @override
  String get clientCertWrongPassword =>
      'ఆ పాస్‌వర్డ్ ఈ సర్టిఫికెట్‌ను అన్‌లాక్ చేయదు.';

  @override
  String get clientCertRequired =>
      'ఈ సర్వర్‌కు క్లయింట్ సర్టిఫికెట్ (mTLS) అవసరం. కొనసాగడానికి ఈ హోస్ట్ కోసం ఒకదాన్ని జోడించండి.';

  @override
  String clientCertExpired(String date) {
    return 'ఈ సర్వర్ సర్టిఫికెట్ గడువు $dateన ముగిసింది. కొనసాగడానికి దాన్ని భర్తీ చేయండి.';
  }

  @override
  String get clientCertAddButton => 'క్లయింట్ సర్టిఫికెట్‌ను జోడించండి';

  @override
  String get settingsClientCertificates => 'క్లయింట్ సర్టిఫికెట్‌లు';

  @override
  String get settingsClientCertificatesSubtitle =>
      'సర్టిఫికెట్ అవసరమైన సర్వర్‌లకు (mTLS) ఈ యాప్ అందించే సర్టిఫికెట్‌లు';

  @override
  String get clientCertSubject => 'సబ్జెక్ట్';

  @override
  String clientCertExpires(String date) {
    return '$dateన గడువు ముగుస్తుంది';
  }

  @override
  String get clientCertReplace => 'భర్తీ చేయండి';

  @override
  String get clientCertAdd => 'సర్టిఫికెట్‌ను జోడించండి';

  @override
  String get clientCertAddHostPrompt => 'ఏ సర్వర్ హోస్ట్‌కు సర్టిఫికెట్ అవసరం?';

  @override
  String get itemBlockedByParentalControls => 'ఇది అందుబాటులో లేదు';

  @override
  String get blockedRatingsCeilingHint =>
      'ఒక రేటింగ్‌ను బ్లాక్ చేస్తే, దానికంటే తీవ్రమైన అన్ని రేటింగ్‌లు కూడా బ్లాక్ అవుతాయి.';

  @override
  String get blockedRatingsUnrankedSection =>
      'అదే రేటింగ్‌ను మాత్రమే బ్లాక్ చేస్తుంది';

  @override
  String get settingsHomePage => 'హోమ్ పేజీ';

  @override
  String get settingsTwentyFourHourClock => '24-గంటల గడియారం';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'గడియారం ఎక్కడ చూపబడుతుందో అక్కడ 24-గంటల సమయ ఫార్మాటింగ్‌ని ఉపయోగించండి';

  @override
  String get settingsDateFormat => 'తేదీ ఫార్మాట్';

  @override
  String get settingsDateFormatDescription =>
      'క్యాలెండర్ మరియు విడుదల తేదీల కోసం నెల-రోజు, రోజు-నెల లేదా స్థానిక డిఫాల్ట్ మధ్య ఎంచుకోండి';

  @override
  String get dateFormatSystem => 'స్థానిక డిఫాల్ట్';

  @override
  String get dateFormatMonthDay => 'నెల / రోజు (నవం 10)';

  @override
  String get dateFormatDayMonth => 'రోజు / నెల (10 నవం)';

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
      'సర్వర్‌లో లైవ్ టీవీ లైబ్రరీ ఉన్నప్పుడు నావిగేషన్ బార్‌లో లైవ్ టీవీ బటన్‌ను చూపించండి';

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
  String get useNativeEmulator => 'నేటివ్ ఎమ్యులేషన్';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS వెబ్ ప్లేయర్‌కు బదులుగా నేటివ్ కోర్‌లతో గేమ్‌లను ఆడండి';

  @override
  String get emulatorCores => 'ఎమ్యులేటర్ కోర్‌లు';

  @override
  String get emulatorCoresSubtitle =>
      'గేమ్‌లను నేటివ్‌గా ఆడటానికి సిస్టమ్‌లను డౌన్‌లోడ్ చేయండి';

  @override
  String get emulatorCoresDescription =>
      'ఏ సిస్టమ్‌లను ఇన్‌స్టాల్ చేయాలో ఎంచుకోండి. కోర్‌లను libretro ప్రాజెక్ట్ అందిస్తుంది మరియు ఇవి గేమ్‌లను బ్రౌజర్ వ్యూలో కాకుండా నేటివ్‌గా రన్ చేయడానికి వీలు కల్పిస్తాయి.';

  @override
  String get emulatorCoreDownloading => 'డౌన్‌లోడ్ చేస్తోంది';

  @override
  String get emulatorCoreUnavailable => 'ఈ పరికరానికి అందుబాటులో లేదు';

  @override
  String get emulatorCoreDownloadFailed =>
      'కోర్‌ను డౌన్‌లోడ్ చేయడం సాధ్యం కాలేదు. మీ కనెక్షన్‌ను తనిఖీ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system సెట్టింగ్‌లను డిఫాల్ట్‌లకు రీసెట్ చేయండి';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'సెట్టింగ్‌లు డిఫాల్ట్‌లకు రీసెట్ అయ్యాయి.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'సెట్టింగ్‌లను రీసెట్ చేయడం సాధ్యం కాలేదు. మీ కనెక్షన్‌ను తనిఖీ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get downloadedGames => 'డౌన్‌లోడ్ చేసిన గేమ్‌లు';

  @override
  String get downloadedGamesSubtitle =>
      'గేమ్ ఫైల్‌లు ఉపయోగించే స్థలాన్ని ఖాళీ చేయండి';

  @override
  String get downloadedGamesDescription =>
      'గేమ్‌లు ఆడటానికి ముందు ఈ పరికరానికి కాపీ అవుతాయి. స్థలాన్ని ఖాళీ చేయడానికి మీరు పూర్తి చేసిన వాటిని తొలగించండి. సేవ్‌లు సర్వర్‌లో భద్రంగా ఉంటాయి, తొలగించబడవు.';

  @override
  String get downloadedGamesEmpty =>
      'ఈ పరికరానికి ఇంకా ఏ గేమ్‌లూ డౌన్‌లోడ్ కాలేదు.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count గేమ్‌లు, $size';
  }

  @override
  String get removeAllDownloadedGames => 'అన్నీ తొలగించండి';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'ఈ పరికరం నుండి $titleను తొలగించాలా? మీరు తదుపరి సారి ఆడినప్పుడు ఇది మళ్లీ డౌన్‌లోడ్ అవుతుంది.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'ఈ పరికరం నుండి డౌన్‌లోడ్ చేసిన అన్ని గేమ్‌లను తొలగించాలా? మీరు తదుపరి సారి ఆడినప్పుడు అవి మళ్లీ డౌన్‌లోడ్ అవుతాయి.';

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
    return '$segment విభాగాలు';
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
  String get settingsSkipButtonAutoHide =>
      'దాటవేసే బటన్‌ను ఆటోమేటిక్‌గా దాచండి';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'కొన్ని సెకన్ల తర్వాత ఇంట్రో మరియు ఔట్రోను దాటవేసే బటన్‌ను ఆటోమేటిక్‌గా తీసివేస్తుంది.';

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
  String get settingsRedetectDisplay => 'డిస్‌ప్లేను మళ్లీ గుర్తించండి';

  @override
  String get settingsRedetectDisplayDescription =>
      'టీవీ ఏ HDR ఫార్మాట్‌లకు సపోర్ట్ చేస్తుందో మళ్లీ తనిఖీ చేయండి. టీవీ లేదా రిసీవర్ ఆలస్యంగా ఆన్ చేసిన తర్వాత Dolby Vision లేదా HDR10 టైటిల్స్ ట్రాన్స్‌కోడ్ అవుతుంటే దీన్ని ఉపయోగించండి.';

  @override
  String get settingsDisplayIsSdr => 'నా టీవీ HDR కాదు';

  @override
  String get settingsDisplayIsSdrDescription =>
      'ఈ డిస్‌ప్లేకు HDR సపోర్ట్ ఉందని తెలియజేయడం ఆపండి. మీ టీవీ వాస్తవానికి చూపలేని HDR ఉన్నట్లు పదే పదే గుర్తిస్తుంటే మాత్రమే దీన్ని ఉపయోగించండి.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'డిస్‌ప్లే మళ్లీ గుర్తించబడింది: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'HDR ఫార్మాట్‌లు ఏవీ గుర్తించబడలేదు';

  @override
  String get settingsDisplayMarkedSdr => 'డిస్‌ప్లే SDRగా సేవ్ చేయబడింది';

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
  String get settingsHideControlsAfter => 'కంట్రోల్స్ దాచే సమయం';

  @override
  String get settingsHideControlsAfterDescription =>
      'మీరు చివరిసారి బటన్ నొక్కిన, ట్యాప్ చేసిన లేదా మౌస్ కదిలించిన తర్వాత ప్లేయర్ కంట్రోల్స్ స్క్రీన్‌పై కనిపించే సమయం.';

  @override
  String get settingsHdrControlsDimming => 'HDR లో కంట్రోల్స్ డిమ్ చేయండి';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR వీడియో పక్కన తెలుపు రంగు చాలా ప్రకాశవంతంగా కనిపిస్తుంది, కాబట్టి అది ప్లే అవుతున్నప్పుడు ప్లేయర్ కంట్రోల్స్ ఈ స్థాయిలో డిమ్ అవుతాయి.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'బాహ్య డీకోడర్‌కు బిట్‌స్ట్రీమ్ AC3';

  @override
  String get settingsCinemaMode => 'సినిమా మోడ్';

  @override
  String get settingsCinemaModeSubtitle =>
      'ప్రధాన ఫీచర్‌కు ముందు ట్రైలర్‌లు/ప్రీరోల్‌లను ప్లే చేయండి';

  @override
  String get settingsCinemaModeEpisodes => 'ఎపిసోడ్ల కోసం సినిమా మోడ్';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'టీవీ ఎపిసోడ్ల ముందు ప్రీరోల్స్‌ను కూడా ప్లే చేయండి';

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
      'Dolby Vision మరియు HDR10+ ఉన్న వీడియోలను HDR10+గా ప్లే చేయండి';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ కూడా ఉన్న వీడియోల నుండి Dolby Vision లేయర్‌ను తొలగించండి. ఆ వీడియోలలో ఆడియో వస్తూ స్క్రీన్ నల్లగా కనిపిస్తుంటే దీన్ని ఆన్ చేయండి.';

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
  String get libraryCardTitles => 'పోస్టర్ల కింద టైటిళ్లు';

  @override
  String get libraryCardTitlesDescription =>
      'లైబ్రరీ గ్రిడ్‌లలో ప్రతి అంశం ఆర్ట్‌వర్క్ కింద దాని పేరు, వివరాలను చూపండి.';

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
      'ఈ థీమ్‌ను డౌన్‌లోడ్ చేయడం సాధ్యం కాలేదు. మీ కనెక్షన్‌ను తనిఖీ చేసి, మళ్లీ ప్రయత్నించండి.';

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
      'మీ సర్వర్ నుండి వచ్చిన థీమ్‌లు మరియు థీమ్ స్టోర్ నుండి మీరు సేవ్ చేసిన థీమ్‌లు. ఇక్కడ థీమ్ స్టోర్ థీమ్‌లను మాత్రమే తొలగించవచ్చు.';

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
  String get themePreview => 'ప్రివ్యూ';

  @override
  String get themePreviewKeep => 'ఉంచండి';

  @override
  String get themePreviewRevert => 'మునుపటికి మార్చండి';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeNameకు సొంత లేఅవుట్ ఉంది';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'ఈ పరికరంలో కూడా దీని లేఅవుట్‌ను ఉపయోగించాలా? ఇది వీటిని మారుస్తుంది: $settings.';
  }

  @override
  String get themeLayoutUse => 'దీని లేఅవుట్‌ను ఉపయోగించండి';

  @override
  String get themeLayoutKeepMine => 'నావి అలాగే ఉంచండి';

  @override
  String get themeLayoutRestore => 'నా మునుపటి లేఅవుట్‌ను పునరుద్ధరించండి';

  @override
  String get themeLayoutScreens => 'వివరాల పేజీ లేఅవుట్';

  @override
  String get themeLayoutMediaBar => 'మీడియా బార్ లేఅవుట్';

  @override
  String get themeScreenLayouts => 'థీమ్ లేఅవుట్‌ను ఉపయోగించండి';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'పైన ఉన్న మోడ్‌కు బదులుగా $themeName తన సొంత లేఅవుట్‌లో మీడియా బార్‌ను చూపిస్తుంది';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'పైన ఉన్న స్టైల్‌కు బదులుగా $themeName తన సొంత లేఅవుట్‌లో ఈ పేజీని చూపిస్తుంది';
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
  String get homeRowsStyleCarousel => 'కరోసెల్';

  @override
  String get homeRowsSection => 'హోమ్ వరుసలు';

  @override
  String get rowsType => 'అడ్డు వరుసల రకం';

  @override
  String get rowsTypeDescription =>
      'క్లాసిక్ ప్రతి వరుస చిత్ర రకాన్ని మరియు సమాచార అతివ్యాప్తిని ఉంచుతుంది. ఆధునిక పోర్ట్రెయిట్-టు-బ్యాక్‌డ్రాప్ అడ్డు వరుసలను ఉపయోగిస్తుంది.';

  @override
  String get modernCardsOnMyMediaRow => 'నా మీడియా వరుసలో మోడర్న్ కార్డ్‌లు';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'ఫోకస్ చేసినప్పుడు విస్తరించే అనుకూలీకరించగల పోస్టర్‌లను చూపించండి. ఎప్పుడూ ల్యాండ్‌స్కేప్ థంబ్‌నెయిల్‌ను చూపించడానికి దీన్ని ఆఫ్ చేయండి.';

  @override
  String get homeRowsAllRows => 'అన్ని వరుసలు';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'అన్ని వరుసలను అనుసరించేలా సెట్ చేసిన వరుసలు దీన్ని ఉపయోగిస్తాయి';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'అన్ని వరుసలను అనుసరించేలా సెట్ చేసిన వరుసల కార్డ్ చిత్రం';

  @override
  String get homeRowTypeCarouselDescription => 'వరుస కింద వివరాల ప్యానెల్';

  @override
  String get homeRowTypeModernDescription => 'కార్డ్ కింద చిన్న సమాచార వరుస';

  @override
  String get homeRowTypeClassicDescription =>
      'చిత్ర రకాన్ని ఎంచుకోండి, హోమ్ పైన వివరాలు కనిపిస్తాయి';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'కార్డ్‌లు వాటి ఆకారాన్ని నిలుపుకుంటాయి, వివరాలు కనిపించవు';

  @override
  String get homeRowFollowAllRows => 'అన్ని వరుసలను అనుసరించండి';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'ప్రస్తుతం $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'అన్ని వరుసలను అనుసరించండి ($type)';
  }

  @override
  String get homeRowDetailsOn => 'వివరాలు ఆన్';

  @override
  String get homeRowDetailsOff => 'వివరాలు ఆఫ్';

  @override
  String get homeRowDetailsCarouselDescription =>
      'ఫోకస్‌లో ఉన్న అంశం వివరాలను వరుస కింద ఉన్న ప్యానెల్‌లో చూపండి';

  @override
  String get homeRowDetailsModernDescription =>
      'ఫోకస్‌లో ఉన్న అంశం రేటింగ్‌లు మరియు సారాంశాన్ని దాని కార్డ్ కింద చూపండి';

  @override
  String get homeRowDetailsClassicDescription =>
      'ఫోకస్‌లో ఉన్న అంశం వివరాలను హోమ్ పైన చూపండి';

  @override
  String get homeRowImageTypeDescription => 'ఈ వరుస కార్డ్ చిత్రం';

  @override
  String get homeRowOptions => 'ఎంపికలు';

  @override
  String get homeRowShowOnHome => 'హోమ్‌లో చూపండి';

  @override
  String get homeRowMusicNote =>
      'సంగీత వరుసలు చతురస్రాకార కవర్‌లను ఉంచుతాయి మరియు వివరాలను ఎప్పుడూ చూపవు, కాబట్టి కారౌసెల్, చిత్ర రకం మరియు వివరాలు ఇక్కడ అందుబాటులో లేవు.';

  @override
  String get homeRowMyMediaNote =>
      'నా మీడియా దాని లైబ్రరీ టైల్స్‌ను ఉంచుకుంటుంది మరియు వివరాలను ఎప్పుడూ చూపదు, కాబట్టి కారౌసెల్, చిత్ర రకం మరియు వివరాలు ఇక్కడ అందుబాటులో లేవు.';

  @override
  String get homeRowMergedNextUpNote =>
      'చూడటం కొనసాగించండి వరుసతో కలపబడింది, కాబట్టి ఈ వరుస రూపాన్ని అదే నిర్ణయిస్తుంది.';

  @override
  String get sortOrder => 'సార్ట్ క్రమం';

  @override
  String get ascending => 'ఆరోహణ క్రమం';

  @override
  String get descending => 'అవరోహణ';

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
      '\'ఇష్టమైనవి\' వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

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
      'కలెక్షన్ల వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

  @override
  String get collectionsRowShowEpisodes => 'ప్రతి ఎపిసోడ్‌ను విడిగా చూపించండి';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'ప్రతి ఎపిసోడ్‌ను విడిగా చూపించడానికి టీవీ షోలను విస్తరించండి.';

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
      'శైలుల వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

  @override
  String get genresRowItems => 'జానర్స్ వరుస అంశాలు';

  @override
  String get genresRowItemsDescription =>
      'చలన చిత్రాలను, సిరీస్‌లను లేదా రెండింటినీ జెనర్‌ల వరుసలలో చూపండి.';

  @override
  String get displayStudiosRows => 'స్టూడియో వరుసను చూపించండి';

  @override
  String get displayStudiosRowsSubtitle =>
      'హోమ్ విభాగాలలో స్టూడియో వరుసను చూపించండి.';

  @override
  String get sinceYouWatched => 'మీరు చూసిన దాని ఆధారంగా';

  @override
  String get sinceYouWatchedRowTitle => 'మీరు చూసినందున';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'మీరు \"$title\" చూసినందున';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'మీరు చూసిన దాని ఆధారంగా వరుస $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'మీరు చూసిన దాని ఆధారంగా వరుసలను చూపించండి';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'హోమ్ విభాగాలలో \'మీరు చూసిన దాని ఆధారంగా\' వరుసలను చూపించండి మరియు అనుకూలీకరించండి.';

  @override
  String get sinceYouWatchedSource => 'సిఫార్సుల మూలం';

  @override
  String get sinceYouWatchedSourceDescription =>
      'సిఫార్సు మూలాన్ని ఎంచుకోండి (Moonfin Recommends కస్టమ్ లోకల్ అల్గారిథమ్, మీ మీడియా సర్వర్ నుండి Server Recommends లేదా TMDb సారూప్యత ఆధారిత సిఫార్సులు. గమనిక: ఆన్‌లైన్ సిఫార్సులకు Seerr ఇంటిగ్రేషన్ అవసరం).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin సిఫార్సులు';

  @override
  String get sinceYouWatchedSourceServer => 'సర్వర్ సిఫార్సులు';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb సారూప్యత';

  @override
  String get sinceYouWatchedSourceType => 'మూల రకం';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'సిఫార్సు చేయాల్సిన అంశాల రకాన్ని ఎంచుకోండి';

  @override
  String get sinceYouWatchedSourceItem => 'మూల అంశం';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'సిఫార్సులకు ఆధారంగా ఏ మూల అంశాన్ని ఉపయోగించాలో ఎంచుకోండి';

  @override
  String get sinceYouWatchedRecentlyWatched => 'ఇటీవల చూసినవి';

  @override
  String get sinceYouWatchedNumRows => 'జోడించాల్సిన వరుసల సంఖ్య';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'ఎన్ని \'మీరు చూసిన దాని ఆధారంగా\' వరుసలను చూపించాలో ఎంచుకోండి (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'ఇంతకుముందు చూసిన వాటిని చేర్చండి';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'సిఫార్సులలో చూసిన అంశాలను చేర్చండి';

  @override
  String get studiosRowSorting => 'స్టూడియో వరుస సార్టింగ్';

  @override
  String get studiosRowSortingDescription =>
      'పేరు, ఇటీవల జోడించినవి మరియు మరిన్ని ఆధారంగా స్టూడియో వరుస.';

  @override
  String get studiosRowSortOrderDescription =>
      'ఆరోహణ లేదా అవరోహణ సార్ట్ క్రమాన్ని ఎంచుకోండి.';

  @override
  String get selectStudiosToInclude => 'చేర్చాల్సిన స్టూడియోలను ఎంచుకోండి';

  @override
  String get selectStudiosToIncludeDescription =>
      'హోమ్ వరుసలో ఏ స్టూడియోలను చేర్చాలో ఎంచుకోండి.';

  @override
  String get selectAllStudios => 'అన్నీ ఎంచుకోండి';

  @override
  String get deselectAllStudios => 'అన్నింటి ఎంపికను రద్దు చేయండి';

  @override
  String get tvStudiosFilter => 'టీవీ స్టూడియోలు';

  @override
  String get movieStudiosFilter => 'సినిమా స్టూడియోలు';

  @override
  String get selectedStudiosFilter => 'ఎంచుకున్న స్టూడియోలు';

  @override
  String get unselectedStudiosFilter => 'ఎంచుకోని స్టూడియోలు';

  @override
  String get filtersHeader => 'ఫిల్టర్లు';

  @override
  String get showHeader => 'చూపించేవి';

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
      'ప్లేలిస్ట్ వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

  @override
  String get playlistsRowShowEpisodes => 'ప్రతి ఎపిసోడ్‌ను విడిగా చూపించండి';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'ప్రతి ఎపిసోడ్‌ను విడిగా చూపించడానికి టీవీ షోలను విస్తరించండి.';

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
      'ఆడియో వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

  @override
  String get sorting => 'సార్టింగ్';

  @override
  String get imdbRowsSorting => 'IMDb వరుస సార్టింగ్';

  @override
  String get imdbRowsSortingDescription =>
      'పేరు, విడుదల తేదీ, రేటింగ్ మరియు మరిన్నింటి ఆధారంగా IMDb వరుసలను సార్ట్ చేయండి.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

  @override
  String get tmdbRowsSorting => 'TMDB వరుస సార్టింగ్';

  @override
  String get tmdbRowsSortingDescription =>
      'పేరు, విడుదల తేదీ, రేటింగ్ మరియు మరిన్నింటి ఆధారంగా TMDB వరుసలను సార్ట్ చేయండి.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

  @override
  String get seerrRowsSorting => 'Seerr వరుస సార్టింగ్';

  @override
  String get seerrRowsSortingDescription =>
      'పేరు, విడుదల తేదీ, రేటింగ్ మరియు మరిన్నింటి ఆధారంగా Seerr వరుసలను సార్ట్ చేయండి.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr వరుసలను ఆరోహణ లేదా అవరోహణ క్రమంలో సార్ట్ చేయండి.';

  @override
  String get externalRowSortDefault => 'డిఫాల్ట్ (జాబితా క్రమం)';

  @override
  String get externalRowSortName => 'పేరు';

  @override
  String get externalRowSortReleaseDate => 'విడుదల తేదీ';

  @override
  String get externalRowSortRating => 'రేటింగ్';

  @override
  String get externalRowSortPopularity => 'జనాదరణ';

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
  String get locallyDecodedCodecs => 'లోకల్‌గా డీకోడ్ చేసే కోడెక్‌లు';

  @override
  String get transcodeTargetCodecs => 'ట్రాన్స్‌కోడ్ టార్గెట్ కోడెక్‌లు';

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
  String get hevcSoftwareDirectPlay =>
      'డైరెక్ట్ ప్లే HEVC (సాఫ్ట్‌వేర్ డీకోడ్)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'సర్వర్‌ను ట్రాన్స్‌కోడ్ చేయమని అడగడానికి బదులుగా, 1080p వరకు ఉన్న HEVC వీడియోలను అసలు ఫైల్ నుండే ప్లే చేయండి. ఈ Apple TV దీన్ని సాఫ్ట్‌వేర్ ద్వారా డీకోడ్ చేస్తుంది, కాబట్టి భారీ 10-bit లేదా అధిక బిట్‌రేట్ ఫైల్‌లు ఆగి ఆగి ప్లే కావచ్చు.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'డైరెక్ట్ ప్లే 4K AV1 (సాఫ్ట్‌వేర్ డీకోడ్)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'సర్వర్‌ను ట్రాన్స్‌కోడ్ చేయమని అడగడానికి బదులుగా, HDR10తో సహా 1080p కంటే ఎక్కువ ఉన్న AV1 వీడియోలను అసలు ఫైల్ నుండే ప్లే చేయండి. ఈ పరికరం AV1ని సాఫ్ట్‌వేర్ ద్వారా డీకోడ్ చేస్తుంది, కాబట్టి భారీ 4K లేదా అధిక బిట్‌రేట్ ఫైల్‌లు ఆగి ఆగి ప్లే కావచ్చు.';

  @override
  String get cadenceSlowdown => '60 Hz టీవీలో స్మూత్ 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'మ్యాచ్ ఫ్రేమ్ రేట్ ఆఫ్‌లో ఉన్నప్పుడు, ఫ్రేమ్‌లు మిస్ కాకుండా టీవీకి సరిపోయేలా 24 fps వీడియోను 0.1% నెమ్మదిగా ప్లే చేయండి. ఆడియో రిసీవర్‌కు పాస్‌త్రూ అవుతున్నప్పుడు ఇది పనిచేయదు.';

  @override
  String get upscaleLowResolutionVideo =>
      '1080p కంటే తక్కువ రిజల్యూషన్ వీడియోను అప్‌స్కేల్ చేయండి';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'మీ స్క్రీన్‌కు సరిపోయేలా SD మరియు 720p వీడియోను మరింత షార్ప్ చేస్తుంది. దీనికి iOS, tvOS లేదా macOS 26 అవసరం మరియు ఎక్కువ పవర్ వినియోగిస్తుంది. HDR మరియు Dolby Vision ఎప్పటిలాగే ప్లే అవుతాయి.';

  @override
  String get upscaleFullHdVideo => '1080p వీడియోను అప్‌స్కేల్ చేయండి';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K టీవీ వంటి 1080p కంటే ఎక్కువ రిజల్యూషన్ ఉన్న స్క్రీన్‌లపై 1080p వీడియోను మరింత షార్ప్ చేస్తుంది. దీనికి iOS, tvOS లేదా macOS 26 అవసరం మరియు ఎక్కువ పవర్ వినియోగిస్తుంది. Apple TVలో, Dolby Digital Plusలోని Dolby Atmos సాధారణ సరౌండ్ సౌండ్‌గా ప్లే అవుతుంది.';

  @override
  String get upscaleAnimationLineArt =>
      'లైన్ ఆర్ట్‌తో యానిమేను అప్‌స్కేల్ చేయండి';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'యానిమేటెడ్ షోలు మరియు Anime శైలిలోని కంటెంట్‌పై, 1080p వరకు, గీసిన యానిమేషన్ కోసం రూపొందించిన స్కేలర్‌ను ఉపయోగిస్తుంది. దీనికి iOS, tvOS లేదా macOS 26 అవసరం మరియు ఎక్కువ పవర్ వినియోగిస్తుంది.';

  @override
  String get hdrToneMapping => 'HDR టోన్ మ్యాపింగ్';

  @override
  String get hdrToneMappingDescription =>
      'దీన్ని మీ స్క్రీన్ అత్యధిక బ్రైట్‌నెస్‌కు సెట్ చేస్తే, అంతకంటే ఎక్కువ బ్రైట్‌నెస్‌తో మాస్టర్ చేసిన HDR10 టైటిల్స్ స్క్రీన్ ద్వారా కాకుండా Moonfinలో టోన్ మ్యాప్ అవుతాయి. దీనికి tvOS లేదా macOS 26 అవసరం. Dolby Vision మరియు HDR10+ ఎప్పటిలాగే ప్లే అవుతాయి. Apple TVలో, Dolby Digital Plusలోని Dolby Atmos సాధారణ సరౌండ్ సౌండ్‌గా ప్లే అవుతుంది.';

  @override
  String get binauralHeadphones => 'హెడ్‌ఫోన్‌ల కోసం బైనారల్ ఆడియో';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 మరియు 7.1 ఆడియోను 3D స్టీరియోగా ప్లే చేస్తుంది, దీనివల్ల సరౌండ్ సౌండ్ మీ చుట్టూ నుండి వినిపిస్తుంది. హెడ్‌ఫోన్‌లు కనెక్ట్ చేసి ఉన్నప్పుడు మాత్రమే ఇది పనిచేస్తుంది.';

  @override
  String get atmosSpeakerLayout => 'Atmos స్పీకర్ లేఅవుట్';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 వంటి Apple TV స్వయంగా డీకోడ్ చేసే వీడియోలలో Dolby Atmosను అలాగే ఉంచుతుంది. మీ రిసీవర్ లేదా సౌండ్‌బార్ స్పీకర్ లేఅవుట్‌ను ఎంచుకోండి లేదా దానికి Atmos లేకపోతే దీన్ని ఆఫ్‌లో ఉంచండి.';

  @override
  String get loudnessTarget => 'లౌడ్‌నెస్ టార్గెట్';

  @override
  String get loudnessTargetDescription =>
      'తక్కువ సౌండ్‌తో మిక్స్ చేసిన సినిమాలు మరియు షోల వాల్యూమ్‌ను సమాన స్థాయికి పెంచుతుంది. ఇది దేని వాల్యూమ్‌నూ తగ్గించదు. ఇది ఆన్‌లో ఉన్నప్పుడు, Atmos సాధారణ సరౌండ్ సౌండ్‌గా ప్లే అవుతుంది మరియు పాస్‌త్రూ ఆఫ్ అవుతుంది.';

  @override
  String get loudnessTargetStandard => 'సాధారణం (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'అధికం (-16 LUFS)';

  @override
  String get bufferAhead => 'ముందస్తు బఫర్';

  @override
  String get bufferAheadDescription =>
      'వీడియో ప్లే అవుతున్నప్పుడు ఎంత ముందుగా లోడ్ అవ్వాలి. ఎక్కువ బఫర్ బలహీనమైన కనెక్షన్‌లో సహాయపడుతుంది కానీ ఎక్కువ స్టోరేజ్ తీసుకుంటుంది. లైవ్ టీవీ మరియు ట్రాన్స్‌కోడ్ చేసిన వీడియోలపై దీని ప్రభావం ఉండదు.';

  @override
  String get bufferAheadWholeVideo => 'మొత్తం వీడియో';

  @override
  String get cadenceTipTitle => 'మ్యాచ్ ఫ్రేమ్ రేట్ ఆన్ చేయండి';

  @override
  String get cadenceTipMessage =>
      'మీ టీవీ ప్రస్తుత రిఫ్రెష్ రేట్‌లో ఈ వీడియో స్మూత్‌గా ప్లే అవ్వదు. మీ Apple TVలో, సెట్టింగ్‌లు > వీడియో మరియు ఆడియో > మ్యాచ్ కంటెంట్ తెరిచి, మ్యాచ్ ఫ్రేమ్ రేట్‌ను ఆన్ చేయండి.';

  @override
  String get cadenceTipSlowdownHint =>
      'లేదా Moonfinలో ప్లేబ్యాక్ > క్వాలిటీ & డీకోడింగ్ కింద \'60 Hz టీవీలో స్మూత్ 24 fps\'ను ఆన్ చేయండి.';

  @override
  String get useExternalPlayer => 'బాహ్య ప్లేయర్ ఉపయోగించండి';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TVలో మీరు ఎంచుకున్న బాహ్య యాప్‌లో వీడియో ప్లేబ్యాక్‌ని తెరవండి.';

  @override
  String get externalPlayerLiveTvOnly => 'లైవ్ టీవీ మాత్రమే';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'లైవ్ టీవీ కోసం ఎక్స్‌టర్నల్ ప్లేయర్‌ను ఉపయోగించి, మిగిలినవన్నీ బిల్ట్-ఇన్ ప్లేయర్‌లో ఉంచండి.';

  @override
  String get automaticQueuing => 'ఆటోమేటిక్ క్యూయింగ్';

  @override
  String get preferSdhSubtitles => 'SDH ఉపశీర్షికలకు ప్రాధాన్యత ఇవ్వండి';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'స్వీయ-ఎంపిక చేసేటప్పుడు SDH/CC ఉపశీర్షిక ట్రాక్‌లకు ప్రాధాన్యత ఇవ్వండి.';

  @override
  String get preferTextSubtitles => 'టెక్స్ట్ సబ్‌టైటిల్స్‌కు ప్రాధాన్యత';

  @override
  String get preferTextSubtitlesSubtitle =>
      'ఇమేజ్ ఆధారిత ఫార్మాట్‌ల (PGS, VobSub) కంటే టెక్స్ట్ ఆధారిత సబ్‌టైటిల్స్‌కు (SRT, VTT) ప్రాధాన్యత ఇవ్వండి.';

  @override
  String get preferExternalSubtitles =>
      'ఎక్స్‌టర్నల్ సబ్‌టైటిల్స్‌కు ప్రాధాన్యత';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'ఎంబెడెడ్ ట్రాక్‌ల కంటే ఎక్స్‌టర్నల్ సబ్‌టైటిల్ ఫైల్‌లకు ప్రాధాన్యత ఇవ్వండి.';

  @override
  String get rewindSubtitles => 'చిన్న రివైండ్ సమయంలో సబ్‌టైటిల్స్';

  @override
  String get rewindSubtitlesDescription =>
      'సబ్‌టైటిల్స్ ఆఫ్‌లో ఉన్నప్పుడు, 30 సెకన్లు లేదా అంతకంటే తక్కువ వెనక్కి వెళితే, ప్లేబ్యాక్ మళ్లీ ఆ సమయానికి చేరే వరకు అవి కనిపిస్తాయి.';

  @override
  String get quickSubtitleToggle => 'త్వరిత సబ్‌టైటిల్ టోగుల్';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'కంట్రోల్స్ దాగి ఉన్నప్పుడు పైకి నొక్కండి లేదా సబ్‌టైటిల్స్ ఆన్/ఆఫ్ చేయడానికి రిమోట్‌లోని CC బటన్‌ను ఒకసారి నొక్కండి. ట్రాక్ ఎంచుకోవడానికి CCని ఎక్కువసేపు నొక్కి పట్టుకోండి.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'సబ్‌టైటిల్స్ ఆన్/ఆఫ్ చేయడానికి సబ్‌టైటిల్ బటన్‌ను ట్యాప్ చేయండి. ట్రాక్ ఎంచుకోవడానికి దాన్ని ఎక్కువసేపు నొక్కి పట్టుకోండి.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'సబ్‌టైటిల్స్ ఆన్/ఆఫ్ చేయడానికి C నొక్కండి లేదా సబ్‌టైటిల్ బటన్‌ను క్లిక్ చేయండి. ట్రాక్ ఎంచుకోవడానికి ఆ బటన్‌ను ఎక్కువసేపు నొక్కి పట్టుకోండి.';

  @override
  String get quickSubtitleToggleToast => 'సబ్‌టైటిల్ టోగుల్ నోటిఫికేషన్';

  @override
  String get quickSubtitleToggleToastDescription =>
      'సబ్‌టైటిల్స్‌ను త్వరగా టోగుల్ చేసినప్పుడు చిన్న నోటిఫికేషన్ చూపించండి.';

  @override
  String get playerSubtitlesOff => 'సబ్‌టైటిల్స్: ఆఫ్';

  @override
  String playerSubtitlesOn(String track) {
    return 'సబ్‌టైటిల్స్: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'సబ్‌టైటిల్స్ అందుబాటులో లేవు';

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
  String get personWebsite => 'అధికారిక వెబ్‌సైట్';

  @override
  String get watchWithGroup => 'సమూహంతో చూడండి';

  @override
  String get watchPartyGroupSubtitles => 'అందరికీ సబ్‌టైటిల్స్';

  @override
  String get watchPartyOwnSubtitles => 'ప్రతి ఒక్కరి ఎంపిక';

  @override
  String get watchPartyLobby => 'లాబీలో ఉంది';

  @override
  String get watchPartyUpNextLabel => 'తదుపరి';

  @override
  String get watchPartyRoomSettings => 'రూమ్ సెట్టింగ్‌లు';

  @override
  String get watchPartyCodeOrLink => 'రూమ్ కోడ్ లేదా ఆహ్వాన లింక్';

  @override
  String get watchPartyCopyInvite => 'ఆహ్వాన లింక్‌ను కాపీ చేయండి';

  @override
  String get watchPartyInviteCopied => 'ఆహ్వాన లింక్ కాపీ అయింది';

  @override
  String get watchPartyLetEveryoneVote => 'సినిమాలపై అందరినీ ఓటు వేయనివ్వండి';

  @override
  String get watchPartyVoteHelp =>
      'అందరూ ఓటు వేయడానికి సినిమాలను జోడించండి, తర్వాత మీకు నచ్చినదాన్ని ప్లే చేయండి. టీవీ ఎపిసోడ్లు ఇప్పటికీ మీ ఎంపికే.';

  @override
  String get watchPartyGuestVoteHelp =>
      'మీరు చూడాలనుకుంటున్న దానికి ఓటు వేయండి. హోస్ట్ ఒకదాన్ని ప్లే చేస్తారు.';

  @override
  String get watchPartySearchMovies => 'సినిమాలను వెతకండి';

  @override
  String get watchPartyNoSuggestions => 'ఓటు వేయడానికి ఇంకా సినిమాలు లేవు.';

  @override
  String get watchPartySuggested => 'వాచ్ పార్టీ ఓటింగ్‌లో జోడించబడింది';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఓట్లు',
      one: '$count ఓటు',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'వాచ్ పార్టీ';

  @override
  String get watchPartyUnavailable =>
      'ఈ సర్వర్‌లో వాచ్ పార్టీ అందుబాటులో లేదు.';

  @override
  String get watchPartyRoomCode => 'రూమ్ కోడ్';

  @override
  String get watchPartyStart => 'వాచ్ పార్టీని ప్రారంభించండి';

  @override
  String get watchPartyPickTitle =>
      'అందరూ ఏమి చూడాలో ఎంచుకోవడానికి ఏదైనా టైటిల్‌ను తెరిచి \'గ్రూప్‌తో చూడండి\' ఎంచుకోండి.';

  @override
  String get watchPartyWaitingForHost =>
      'హోస్ట్ ఏదైనా ఎంచుకునే వరకు వేచి ఉంది.';

  @override
  String get watchPartyShareCode =>
      'ఇతరులు తమ వాచ్ పార్టీ స్క్రీన్ నుండి ఈ కోడ్‌తో చేరవచ్చు.';

  @override
  String get watchPartyReconnecting => 'మళ్లీ కనెక్ట్ అవుతోంది...';

  @override
  String get watchPartyOffline => 'ఆఫ్‌లైన్';

  @override
  String get watchPartyStartForEveryone => 'అందరికీ ప్రారంభించండి';

  @override
  String watchPartyResumeAt(String time) {
    return '$time వద్ద కొనసాగించండి';
  }

  @override
  String get watchPartyStartFromBeginning => 'మొదటి నుండి ప్రారంభించండి';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name ఆపిన చోటు, ఇక్కడ ఉన్నవారిలో ఎవరైనా చేరుకున్న తొలి సమయం.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'ఇక్కడ ఉన్నవారిలో ఎవరైనా చేరుకున్న తొలి సమయం.';

  @override
  String get watchPartyResumeYours =>
      'మీరు ఆపిన చోటు నుండి. అందరూ అక్కడి నుండే ప్రారంభిస్తారు.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మంది దీన్ని ఇంకా ప్రారంభించలేదు.',
      one: '1 వ్యక్తి దీన్ని ఇంకా ప్రారంభించలేదు.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'తిరిగి లాబీకి';

  @override
  String get watchPartyGuestsCanPause => 'అతిథులు ప్లే, పాజ్ చేయగలరు';

  @override
  String get watchPartyEnd => 'అందరికీ ముగించండి';

  @override
  String get watchPartyEnded => 'వాచ్ పార్టీ ముగిసింది.';

  @override
  String get watchPartyStaged => 'వాచ్ పార్టీ కోసం ఎంచుకోబడింది';

  @override
  String watchPartyUpNext(String title) {
    return 'తదుపరి: $title';
  }

  @override
  String get watchParties => 'SyncPlay ప్రారంభించబడింది';

  @override
  String get watchPartyStartWith => 'పార్టీలను దీనితో ప్రారంభించండి';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'చాట్, రియాక్షన్‌లు, ఓటింగ్. Moonbaseపై పనిచేస్తుంది.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin సొంత ఫీచర్. ఇతర Jellyfin యాప్‌లలోని స్నేహితులు కూడా చేరవచ్చు.';

  @override
  String get watchPartyServiceNote =>
      'మీరు రెండు రకాల రూమ్‌లలోనూ చేరవచ్చు. ఇది మీరు ప్రారంభించే దాన్ని మాత్రమే నిర్ణయిస్తుంది.';

  @override
  String get watchPartyDuringParty => 'పార్టీ సమయంలో';

  @override
  String get watchPartyChatOverlay => 'వీడియోపై చాట్ చూపండి';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'కొత్త సందేశాలు కొన్ని సెకన్ల పాటు కనిపిస్తాయి';

  @override
  String get watchPartyAlerts => 'పార్టీ అలర్ట్‌లు';

  @override
  String get watchPartyAlertsSubtitle =>
      'ఈ సర్వర్‌లో ఎవరైనా పార్టీ ప్రారంభిస్తే నాకు తెలియజేయండి';

  @override
  String get watchPartyJoinWithCode => 'కోడ్‌తో చేరండి';

  @override
  String get watchPartyOnThisServer => 'ఈ సర్వర్‌లో';

  @override
  String watchPartyCountOnServer(int count) {
    return 'ఈ సర్వర్‌లో $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'చేరడానికి మీకు ఆ ఐటెమ్‌కు యాక్సెస్ ఉండాలి. చివరి వ్యక్తి వెళ్లిపోగానే రూమ్ మూసివేయబడుతుంది.';

  @override
  String get watchPartyRoomsEmpty =>
      'మీరు చూడగల పార్టీలు ఇక్కడ కనిపిస్తాయి. ఎవరైనా కోడ్ ఇచ్చారా? \'కోడ్‌తో చేరండి\' ఎంచుకోండి.';

  @override
  String get watchPartyPasteHint =>
      'ఇక్కడ ఆహ్వాన లింక్‌ను పేస్ట్ చేసినా సరిపోతుంది. ఫోన్‌లో ఆ లింక్‌తో Moonfin నేరుగా పార్టీలోనే ఓపెన్ అవుతుంది.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మంది చూస్తున్నారు',
      one: '$count వ్యక్తి చూస్తున్నారు',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name పార్టీ';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'అందరి నియంత్రణ';

  @override
  String get watchPartyVotingNow => 'ఏం చూడాలనే దానిపై ఓటింగ్ జరుగుతోంది';

  @override
  String get watchPartyNeedsMoonbase =>
      'వాచ్ పార్టీలకు ఈ సర్వర్‌లో Moonbase అవసరం';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Moonbase ప్లగిన్‌ను ఇన్‌స్టాల్ చేయమని సర్వర్ నిర్వాహకుడిని అడగండి. Jellyfinలో అది లేకపోయినా SyncPlay పనిచేస్తుంది.';

  @override
  String get watchPartyWrongPin => 'ఆ PIN పని చేయలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get watchPartyTooManyTries =>
      'చాలాసార్లు ప్రయత్నించారు. ఒక్క నిమిషం ఆగండి.';

  @override
  String get watchPartyFull => 'ఈ పార్టీ నిండిపోయింది.';

  @override
  String get watchPartyNoSuchCode => 'ఆ కోడ్‌తో ఏ రూమ్ లేదు.';

  @override
  String get watchPartyNoAccess => 'వారు చూస్తున్న దానికి మీకు యాక్సెస్ లేదు.';

  @override
  String get watchPartyRemoved => 'హోస్ట్ మిమ్మల్ని పార్టీ నుండి తొలగించారు.';

  @override
  String get watchPartyYours => 'మీ వాచ్ పార్టీ';

  @override
  String get watchPartyInviteHint =>
      'దీన్ని ఏ చాట్‌లోనైనా పేస్ట్ చేయండి. అది ఈ సర్వర్‌లో \'Moonfinలో తెరవండి\' బటన్ ఉన్న పేజీని ఓపెన్ చేస్తుంది.';

  @override
  String get watchPartySendInvite => 'ఆహ్వానం పంపండి';

  @override
  String get watchPartyScanInvite =>
      'ఆహ్వాన లింక్ పొందడానికి మీ ఫోన్‌తో స్కాన్ చేసి, అక్కడి నుండి పంపండి. లేదా కోడ్‌ను నేరుగా షేర్ చేయండి.';

  @override
  String get watchPartyStartsTogether =>
      'ప్లే అందరి ప్లేయర్లు సిద్ధమయ్యే వరకు గరిష్టంగా 10 సెకన్లు వేచి ఉండి, ఆపై 3, 2, 1 అని కౌంట్‌డౌన్ చేస్తుంది.';

  @override
  String get watchPartyStatusInSync => 'సింక్‌లో ఉన్నారు';

  @override
  String get watchPartyStatusCatchingUp => 'క్యాచ్ అప్ అవుతోంది';

  @override
  String get watchPartyStatusBuffering => 'బఫర్ అవుతోంది';

  @override
  String get watchPartyStatusNotWatching => 'చూడటం లేదు';

  @override
  String get watchPartyStatusReady => 'సిద్ధం';

  @override
  String get watchPartyStatusJoining => 'చేరుతున్నారు';

  @override
  String get watchPartyHost => 'హోస్ట్';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name ప్లేయర్ కోసం వేచి ఉంది';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ప్లేయర్ల కోసం వేచి ఉంది',
      one: '$count ప్లేయర్ కోసం వేచి ఉంది',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'ఏదేమైనా $seconds సెకన్లలో ప్రారంభమవుతోంది';
  }

  @override
  String get watchPartyStartingTogether => 'అందరం కలిసి ప్రారంభిస్తున్నాం';

  @override
  String watchPartyToastPaused(String name) {
    return '$name పాజ్ చేశారు';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name కొనసాగించారు';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $timeకి దాటవేశారు';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name చేరారు';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name వెళ్లిపోయారు';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name $titleకి మారారు';
  }

  @override
  String get watchPartyToastYouAreHost => 'ఇప్పుడు మీరే హోస్ట్';

  @override
  String watchPartyToastNewHost(String name) {
    return 'ఇప్పుడు $name హోస్ట్';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'ఇప్పుడు అందరూ ప్లేబ్యాక్‌ను నియంత్రించవచ్చు';

  @override
  String get watchPartyToastHostControls =>
      'ఇప్పుడు ప్లేబ్యాక్‌ను హోస్ట్ మాత్రమే నియంత్రిస్తారు';

  @override
  String get watchPartyOnlyHostControls =>
      'ప్లేబ్యాక్‌ను హోస్ట్ మాత్రమే నియంత్రించగలరు.';

  @override
  String get watchPartyToastReconnecting =>
      'పార్టీకి మళ్లీ కనెక్ట్ అవుతోంది...';

  @override
  String get watchPartyToastReconnected => 'మళ్లీ పార్టీలోకి వచ్చారు';

  @override
  String watchPartyToastEnded(String name) {
    return '$name పార్టీని ముగించారు';
  }

  @override
  String get watchPartyChat => 'చాట్';

  @override
  String get watchPartySendToParty => 'పార్టీకి పంపండి';

  @override
  String get watchPartyBackToClose => 'మూయడానికి వెనుకకు నొక్కండి';

  @override
  String get watchPartyType => 'టైప్ చేయండి';

  @override
  String get watchPartyReplyHaha => 'హాహా';

  @override
  String get watchPartyReplyNoWay => 'అస్సలు కాదు';

  @override
  String get watchPartyReplyPausePlease => 'దయచేసి పాజ్ చేయండి';

  @override
  String get watchPartyReplyBrb => 'ఇప్పుడే వస్తాను';

  @override
  String get watchPartyReplyAgain => 'మళ్లీ!';

  @override
  String get watchPartyReactionLove => 'ప్రేమ';

  @override
  String get watchPartyReactionHaha => 'హాహా';

  @override
  String get watchPartyReactionWow => 'వావ్';

  @override
  String get watchPartyReactionSad => 'బాధ';

  @override
  String get watchPartyReactionFire => 'ఫైర్';

  @override
  String get watchPartyReactionPopcorn => 'పాప్‌కార్న్';

  @override
  String get watchPartyMakeHost => 'హోస్ట్‌గా చేయండి';

  @override
  String get watchPartyEveryoneControls =>
      'అందరూ ప్లేబ్యాక్‌ను నియంత్రించవచ్చు';

  @override
  String get watchPartyEveryoneControlsHint =>
      'ఎవరైనా ప్లే, పాజ్, స్కిప్ చేయవచ్చు';

  @override
  String get watchPartyRoomPin => 'రూమ్ PIN';

  @override
  String get watchPartyRoomPinHint => 'ఎవరైనా చేరే ముందు PIN అడగండి';

  @override
  String get watchPartyPinDigits => '4 నుండి 8 అంకెలు';

  @override
  String get watchPartyLeave => 'నిష్క్రమించండి';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'నిష్క్రమించండి · $name హోస్ట్ అవుతారు';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name వాచ్ పార్టీని ప్రారంభించారు';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · లాబీలో $count మంది',
      one: '$title · లాబీలో $count వ్యక్తి',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'హోమ్‌లోని వాచ్ పార్టీలలో ఇది మొదటి స్థానంలో ఉంది';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'ఈ ఆహ్వానం మీరు ఇంకా జోడించని $address సర్వర్ కోసం. చేరడానికి దాన్ని జోడించి సైన్ ఇన్ చేయండి.';
  }

  @override
  String get disk => 'డిస్క్';

  @override
  String get openInBrowser => 'బ్రౌజర్‌లో తెరవండి';

  @override
  String get achievementBadges => 'సాధనల బ్యాడ్జ్‌లు';

  @override
  String get achievementBadgesSubtitle =>
      'మీరు చూసే వాటి ద్వారా సంపాదించిన బ్యాడ్జ్‌లు, ర్యాంకులు, లక్ష్యాలు';

  @override
  String get achievementsBadges => 'బ్యాడ్జ్‌లు';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$totalలో $unlocked బ్యాడ్జ్‌లు';
  }

  @override
  String get achievementsUnlockToasts => 'అన్‌లాక్ నోటిఫికేషన్‌లు';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'మీరు బ్యాడ్జ్‌ను అన్‌లాక్ చేసినప్పుడు నోటిఫికేషన్ చూపండి';

  @override
  String get achievementsUnlockedNotification => 'లక్ష్యాన్ని చేరుకున్నారు';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count విజయాలు అన్‌లాక్ అయ్యాయి',
      one: '$count విజయం అన్‌లాక్ అయింది',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count మరిన్ని';
  }

  @override
  String get achievementsQuests => 'లక్ష్యాలు';

  @override
  String achievementsQuestCount(int count) {
    return '$count పూర్తయ్యాయి';
  }

  @override
  String get achievementsLeaderboard => 'లీడర్‌బోర్డ్';

  @override
  String get achievementsLeaderboardSubtitle =>
      'ఈ సర్వర్‌లోని ఇతర వినియోగదారులతో మీ పోలిక';

  @override
  String get achievementsRecap => 'రీక్యాప్';

  @override
  String get achievementsRecapSubtitle => 'మీరు ఇటీవల చూసినవి';

  @override
  String get achievementsLibraryCompletion => 'లైబ్రరీ పూర్తి స్థితి';

  @override
  String achievementsLibraryCount(int count) {
    return '$count లైబ్రరీలు';
  }

  @override
  String achievementsScore(int score) {
    return '$score పాయింట్లు';
  }

  @override
  String get achievementsScoreLabel => 'స్కోర్';

  @override
  String get achievementsTopRank => 'అత్యున్నత ర్యాంక్ చేరుకున్నారు';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier చేరుకోవడానికి $points పాయింట్లు';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days రోజుల స్ట్రీక్';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'ఉత్తమం: $days రోజులు';
  }

  @override
  String get achievementsShowcase => 'షోకేస్';

  @override
  String get achievementsUnlocked => 'అన్‌లాక్ చేసినవి';

  @override
  String get achievementsLocked => 'లాక్‌లో ఉన్నవి';

  @override
  String get achievementsNothingHere => 'ఇక్కడ ఇంకా ఏమీ లేదు.';

  @override
  String get achievementsHiddenBadge => 'దాగి ఉన్న సాధన';

  @override
  String achievementsUnlockedOn(String date) {
    return 'అన్‌లాక్ అయింది: $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points పాయింట్లు';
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
  String get achievementsRerollDaily => 'రోజువారీ లక్ష్యాలను మార్చండి';

  @override
  String get achievementsRerollWeekly => 'వారపు లక్ష్యాలను మార్చండి';

  @override
  String get achievementsRerollOffer => 'ఈ సెట్‌ను వేరే దానితో మార్చండి';

  @override
  String get achievementsRerollSpentDaily =>
      'ఈరోజు ఉపయోగించారు, అర్ధరాత్రి UTCకి మళ్లీ వస్తుంది';

  @override
  String get achievementsRerollSpentWeekly =>
      'ఈ వారం ఉపయోగించారు, సోమవారం UTCకి మళ్లీ వస్తుంది';

  @override
  String get achievementsRerollConfirm => 'ఈ లక్ష్యాలను మార్చాలా?';

  @override
  String get achievementsRerollConfirmBody =>
      'మీకు రోజుకు ఒకటి, వారానికి ఒక రీరోల్ అవకాశం ఉంటుంది, దీనితో అది ఖర్చవుతుంది.';

  @override
  String get achievementsRerollFailed =>
      'ఆ లక్ష్యాలను కొత్తవిగా మార్చడం సాధ్యం కాలేదు.';

  @override
  String get achievementsSuggested => 'చూడటానికి సూచించిన అంశాలు';

  @override
  String get achievementsNoSuggestions =>
      'ఈ బ్యాడ్జ్ కోసం సూచించడానికి ఏమీ లేదు.';

  @override
  String get achievementsProgressLabel => 'పురోగతి';

  @override
  String get achievementsLoadout => 'లోడౌట్';

  @override
  String get achievementsLoadoutSubtitle =>
      'ఖర్చు చేయడానికి ఉన్న స్కోర్ మరియు మీ దగ్గర ఉన్న బూస్ట్‌లు';

  @override
  String get achievementsAppearance => 'స్వరూపం';

  @override
  String get achievementsAppearanceSubtitle =>
      'మీ ప్రొఫైల్‌లోని అవతార్, శీర్షిక';

  @override
  String get achievementsAvatars => 'అవతార్‌లు';

  @override
  String get achievementsTitles => 'శీర్షికలు';

  @override
  String get achievementsEquipped => 'ఉపయోగంలో ఉంది';

  @override
  String get achievementsOwned => 'మీ సొంతం';

  @override
  String achievementsEarnedAt(int score) {
    return '$score జీవితకాల స్కోర్ వద్ద లభిస్తుంది';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'ఈ సర్వర్‌లో ఉపయోగించడానికి అవతార్లు లేదా శీర్షికలు లేవు.';

  @override
  String get achievementsAppearanceFailed =>
      'ప్రొఫైల్ రూపాన్ని మార్చడం సాధ్యం కాలేదు.';

  @override
  String get achievementsPowerUps => 'పవర్-అప్‌లు';

  @override
  String get achievementsStats => 'గణాంకాలు';

  @override
  String get achievementsStatsSubtitle => 'మీ రికార్డులు మరియు సర్వర్ పనితీరు';

  @override
  String get achievementsStatsWatched => 'వీక్షించినవి';

  @override
  String get achievementsStatsBests => 'ఉత్తమ రికార్డులు';

  @override
  String get achievementsStatsHabits => 'అలవాట్లు';

  @override
  String get achievementsStatsVariety => 'వైవిధ్యం';

  @override
  String get achievementsStatsServer => 'ఈ సర్వర్';

  @override
  String get achievementsStatsClock => 'మీరు చూసే సమయాలు';

  @override
  String get achievementsStatItems => 'చూసిన అంశాలు';

  @override
  String get achievementsStatMovies => 'చూసిన సినిమాలు';

  @override
  String get achievementsStatSeries => 'పూర్తయిన సిరీస్';

  @override
  String get achievementsStatHours => 'చూసిన గంటలు';

  @override
  String get achievementsStatDays => 'చూసిన రోజులు';

  @override
  String get achievementsStatRewatches => 'మళ్లీ చూసినవి';

  @override
  String get achievementsStatBestWatchStreak => 'ఉత్తమ వాచ్ స్ట్రీక్';

  @override
  String get achievementsStatBestLoginStreak => 'ఉత్తమ లాగిన్ స్ట్రీక్';

  @override
  String get achievementsStatMostEpisodes => 'ఒకే రోజులో అత్యధిక ఎపిసోడ్లు';

  @override
  String get achievementsStatMostMovies => 'ఒకే రోజులో అత్యధిక సినిమాలు';

  @override
  String get achievementsStatLongestItem => 'అత్యధిక నిడివి గల అంశం';

  @override
  String get achievementsStatBestCombo => 'ఉత్తమ కాంబో';

  @override
  String get achievementsStatLateNight => 'అర్ధరాత్రి సెషన్లు';

  @override
  String get achievementsStatEarlyMorning => 'తెల్లవారుజాము సెషన్లు';

  @override
  String get achievementsStatWeekend => 'వీకెండ్ సెషన్‌లు';

  @override
  String get achievementsStatDaysSignedIn => 'సైన్ ఇన్ చేసిన రోజులు';

  @override
  String get achievementsStatLibraries => 'సందర్శించిన లైబ్రరీలు';

  @override
  String get achievementsStatGenres => 'చూసిన శైలులు';

  @override
  String get achievementsStatDecades => 'చూసిన దశాబ్దాలు';

  @override
  String get achievementsStatCountries => 'చూసిన దేశాలు';

  @override
  String get achievementsStatLanguages => 'చూసిన భాషలు';

  @override
  String get achievementsStatUsers => 'వినియోగదారులు';

  @override
  String get achievementsStatBadgesUnlocked => 'అన్‌లాక్ చేసిన బ్యాడ్జ్‌లు';

  @override
  String get achievementsStatScoreEarned => 'సంపాదించిన స్కోర్';

  @override
  String get achievementsStatCommonBadge => 'ఎక్కువ మంది వద్ద ఉన్న బ్యాడ్జ్';

  @override
  String get achievementsActivity => 'కార్యాచరణ';

  @override
  String get achievementsActivitySubtitle => 'ఇటీవల సర్వర్‌లో అన్‌లాక్ చేసినవి';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user $badgeను అన్‌లాక్ చేశారు';
  }

  @override
  String get achievementsShop => 'షాప్';

  @override
  String get achievementsShopSubtitle =>
      'మరిన్ని బూస్ట్‌ల కోసం స్కోర్ ఖర్చు చేయండి';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'ప్రస్తుతం అమ్మకానికి ఏమీ లేదు.';

  @override
  String get achievementsBuyConfirm => 'దీన్ని కొనాలా?';

  @override
  String get achievementsBuyConfirmBody =>
      'ఇది నేరుగా మీ స్కోర్ బ్యాంక్ నుండి తీసివేయబడుతుంది.';

  @override
  String get achievementsBuyFailed => 'దాన్ని కొనుగోలు చేయడం సాధ్యం కాలేదు.';

  @override
  String get achievementsScoreBank => 'స్కోర్ బ్యాంక్';

  @override
  String get achievementsBoost => 'XP బూస్ట్';

  @override
  String get achievementsBoostBody =>
      'ఒక గంట పాటు స్కోర్‌ను రెట్టింపు చేస్తుంది. మళ్లీ ఉపయోగిస్తే గంట సమయం మొదటి నుంచి ప్రారంభమవుతుంది.';

  @override
  String get achievementsDoubleCredit => 'డబుల్ క్రెడిట్';

  @override
  String get achievementsDoubleCreditBody =>
      'మీరు తదుపరి పూర్తి చేసేది బ్యాడ్జ్‌లకు రెట్టింపుగా లెక్కించబడుతుంది.';

  @override
  String get achievementsStreakFreeze => 'స్ట్రీక్ ఫ్రీజ్';

  @override
  String get achievementsStreakFreezeBody =>
      'తప్పిన ఒక రోజును భర్తీ చేస్తుంది. ఒకసారికి ఒకదాన్నే నిల్వ చేసుకోవచ్చు.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఉన్నాయి',
      one: '1 ఉంది',
      zero: 'ఏవీ లేవు',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'ప్రస్తుతం చురుకుగా ఉంది';

  @override
  String get achievementsUsePowerUp => 'ఈ పవర్-అప్‌ను ఉపయోగించాలా?';

  @override
  String get achievementsUsePowerUpBody =>
      'మీరు నిర్ధారించిన వెంటనే ఇది ఖర్చవుతుంది.';

  @override
  String get achievementsPowerUpFailed =>
      'ఆ పవర్-అప్‌ను ఉపయోగించడం సాధ్యం కాలేదు.';

  @override
  String get achievementsHours => 'గంటలు';

  @override
  String get achievementsStreak => 'స్ట్రీక్';

  @override
  String get achievementsPeriodWeek => 'వారం';

  @override
  String get achievementsPeriodMonth => 'నెల';

  @override
  String get achievementsPeriodYear => 'సంవత్సరం';

  @override
  String achievementsDaysWatched(int count) {
    return '$count రోజులు చూశారు';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count బ్యాడ్జ్‌లు పొందారు';
  }

  @override
  String get achievementsTopDirectors => 'టాప్ దర్శకులు';

  @override
  String get achievementsTopActors => 'టాప్ నటులు';

  @override
  String get achievementsLoadFailed => 'మీ విజయాలను లోడ్ చేయడం సాధ్యం కాలేదు.';

  @override
  String get friends => 'స్నేహితులు';

  @override
  String get friendsSubtitle =>
      'ఈ సర్వర్‌లో ఎవరు ఆన్‌లైన్‌లో ఉన్నారో చూసి, వారితో చాట్ చేయండి';

  @override
  String get friendsShowButton => 'స్నేహితుల బటన్‌ను చూపండి';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges ప్లగిన్ నుండి స్నేహితులు మరియు చాట్';

  @override
  String get friendsMessages => 'సందేశాలు';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చదవని సందేశాలు',
      one: '1 చదవని సందేశం',
      zero: 'చదవని సందేశాలు లేవు',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'స్నేహితుల అభ్యర్థనలు';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మీ కోసం $count వేచి ఉన్నాయి',
      one: 'మీ కోసం 1 వేచి ఉంది',
      zero: 'వేచి ఉన్నవి ఏవీ లేవు',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'స్నేహితులను జోడించండి';

  @override
  String get friendsAddSubtitle => 'ఈ సర్వర్‌లో వ్యక్తులను కనుగొనండి';

  @override
  String get friendsPrivacy => 'గోప్యత';

  @override
  String get friendsPrivacySubtitle => 'మీ స్నేహితులు చూడగలవి';

  @override
  String get friendsOnline => 'ఆన్‌లైన్';

  @override
  String get friendsOffline => 'ఆఫ్‌లైన్';

  @override
  String get friendsNone =>
      'ఇంకా స్నేహితులు లేరు. వారిని ఇక్కడ చూడటానికి ఈ సర్వర్ నుండి వ్యక్తులను జోడించండి.';

  @override
  String friendsWatching(String title) {
    return '$title చూస్తున్నారు';
  }

  @override
  String friendsLastWatched(String title) {
    return 'చివరిసారి చూసింది $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'చివరిసారి కనిపించింది $time';
  }

  @override
  String get friendsLoadFailed =>
      'దీన్ని లోడ్ చేయడం సాధ్యం కాలేదు. మీ కనెక్షన్‌ను తనిఖీ చేసి, మళ్లీ ప్రయత్నించండి.';

  @override
  String get friendsActionFailed =>
      'అది పని చేయలేదు. కాసేపట్లో మళ్లీ ప్రయత్నించండి.';

  @override
  String get friendsIncoming => 'మీ కోసం వేచి ఉన్నవి';

  @override
  String get friendsOutgoing => 'మీరు పంపినవి';

  @override
  String get friendsNoRequests => 'స్నేహ అభ్యర్థనలు లేవు.';

  @override
  String get friendsAccept => 'అంగీకరించండి';

  @override
  String get friendsDecline => 'తిరస్కరించు';

  @override
  String get friendsCancelRequest => 'అభ్యర్థనను రద్దు చేయండి';

  @override
  String friendsRequestFrom(String name) {
    return '$name మీతో స్నేహం చేయాలనుకుంటున్నారు';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$nameకి మీరు పంపిన అభ్యర్థనను వెనక్కి తీసుకోవాలా?';
  }

  @override
  String get friendsSearchHint => 'వ్యక్తులను వెతకండి';

  @override
  String get friendsNoMatches => 'ఆ పేరుతో ఎవరూ కనిపించలేదు.';

  @override
  String friendsRequestSent(String name) {
    return '$nameకి అభ్యర్థన పంపబడింది';
  }

  @override
  String get friendsSendRequest => 'స్నేహితుడిగా జోడించండి';

  @override
  String get friendsSendMessage => 'సందేశం పంపండి';

  @override
  String friendsOpenItem(String title) {
    return '$title తెరవండి';
  }

  @override
  String get friendsRemove => 'స్నేహితుల నుండి తొలగించండి';

  @override
  String friendsRemoveBody(String name) {
    return '$nameను మీ స్నేహితుల జాబితా నుండి తొలగించాలా? మీరు వారిని తర్వాత మళ్లీ జోడించవచ్చు.';
  }

  @override
  String get friendsBlock => 'బ్లాక్ చేయండి';

  @override
  String get friendsUnblock => 'అన్‌బ్లాక్ చేయండి';

  @override
  String friendsBlockBody(String name) {
    return '$nameని బ్లాక్ చేయాలా? మీరిద్దరూ ఒకరికొకరు నేరుగా సందేశం పంపలేరు. మీరిద్దరూ ఉన్న గ్రూప్ చాట్‌లు తెరిచే ఉంటాయి.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$nameని అన్‌బ్లాక్ చేయాలా?';
  }

  @override
  String get friendsBlocked => 'బ్లాక్ చేసిన యూజర్లు';

  @override
  String friendsProfileHidden(String name) {
    return '$name తమ ప్రొఫైల్‌ను ప్రైవేట్‌గా ఉంచారు.';
  }

  @override
  String get friendsAppearOffline => 'ఆఫ్‌లైన్‌లో ఉన్నట్లు చూపించండి';

  @override
  String get friendsAppearOfflineSubtitle =>
      'స్నేహితులకు మీరు ఎప్పుడూ ఆఫ్‌లైన్‌లో ఉన్నట్లు కనిపిస్తారు';

  @override
  String get friendsHideNowPlaying => 'నేను చూస్తున్నది దాచండి';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'స్నేహితులకు మీరు ఆన్‌లైన్‌లో ఉన్నట్లు కనిపిస్తారు, కానీ ఏం ప్లే అవుతోందో కనిపించదు';

  @override
  String get friendsHideLastWatched => 'చివరిగా చూసినది దాచండి';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నప్పుడు మీరు చివరిగా చూసినది స్నేహితులకు కనిపించదు';

  @override
  String get friendsMessageNotifications => 'మెసేజ్ నోటిఫికేషన్‌లు';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'స్నేహితుడు మీకు సందేశం పంపినప్పుడు బ్యానర్ చూపండి';

  @override
  String get friendsMuteDuringPlayback => 'ప్లేబ్యాక్ సమయంలో మ్యూట్ చేయండి';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'వీడియో లేదా గేమ్ ప్లే అవుతున్నప్పుడు సందేశ బ్యానర్‌లు కనిపించవు';

  @override
  String get friendsSaveFailed => 'మీ సెట్టింగ్‌లను సేవ్ చేయడం సాధ్యం కాలేదు.';

  @override
  String get chatNew => 'కొత్త సందేశం';

  @override
  String get chatNewSubtitle => 'స్నేహితుడితో చాట్ ప్రారంభించండి';

  @override
  String get chatNewGroup => 'కొత్త గ్రూప్';

  @override
  String get chatNewGroupSubtitle => 'ఒకేసారి పలువురు స్నేహితులతో చాట్ చేయండి';

  @override
  String get chatNone => 'ఇంకా సందేశాలు లేవు.';

  @override
  String get chatYou => 'మీరు';

  @override
  String chatYouSaid(String text) {
    return 'మీరు: $text';
  }

  @override
  String get chatPhoto => 'ఫోటో';

  @override
  String get chatEmoji => 'ఎమోజీ';

  @override
  String get chatEmojiSearch => 'ఎమోజీలను వెతకండి';

  @override
  String get chatNoRecentEmoji => 'ఇటీవల ఉపయోగించిన ఎమోజీలు లేవు';

  @override
  String get chatViewPhoto => 'ఫోటో చూడండి';

  @override
  String get chatHint => 'సందేశం రాయండి';

  @override
  String get chatAttach => 'ఫోటో పంపండి';

  @override
  String get chatEdited => 'సవరించబడింది';

  @override
  String get chatSeen => 'చూశారు';

  @override
  String get chatSent => 'పంపబడింది';

  @override
  String get chatEditing => 'సందేశాన్ని ఎడిట్ చేస్తున్నారు';

  @override
  String get chatMessageOptions => 'మెసేజ్ ఎంపికలు';

  @override
  String get chatDeleteBody => 'ఈ సందేశాన్ని అందరి కోసం తొలగించాలా?';

  @override
  String get chatClear => 'సంభాషణను క్లియర్ చేయండి';

  @override
  String get chatClearBody =>
      'ఈ చాట్‌లోని అన్ని సందేశాలను అందరి కోసం తొలగించాలా?';

  @override
  String get chatGroupInfo => 'గ్రూప్ సమాచారం';

  @override
  String get chatGroupName => 'సమూహం పేరు';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సభ్యులు',
      one: '1 సభ్యుడు',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'ఓనర్';

  @override
  String get chatAdmin => 'అడ్మిన్';

  @override
  String get chatMakeAdmin => 'అడ్మిన్‌గా చేయండి';

  @override
  String get chatRemoveAdmin => 'అడ్మిన్ హోదాను తొలగించండి';

  @override
  String get chatRemoveMember => 'గ్రూప్ నుండి తొలగించండి';

  @override
  String get chatAddMember => 'వ్యక్తులను జోడించండి';

  @override
  String get chatNobodyToAdd => 'జోడించడానికి ఎవరూ మిగలలేదు.';

  @override
  String get chatLeave => 'సమూహం నుండి నిష్క్రమించండి';

  @override
  String get chatLeaveBody =>
      'ఈ గ్రూప్ నుండి నిష్క్రమించాలా? మళ్లీ చేరాలంటే ఎవరైనా మిమ్మల్ని తిరిగి జోడించాలి.';

  @override
  String get chatCreate => 'సమూహాన్ని సృష్టించండి';

  @override
  String get chatPickMembers => 'కనీసం ఇద్దరు స్నేహితులను ఎంచుకోండి';

  @override
  String chatNewMessageFrom(String name) {
    return '$name నుండి కొత్త సందేశం';
  }

  @override
  String get chatImageTooLarge => 'ఆ ఇమేజ్ 8 MB కంటే పెద్దదిగా ఉంది.';

  @override
  String get chatImageUnsupported =>
      'కేవలం PNG, JPEG, GIF, WebP ఇమేజ్‌లను మాత్రమే పంపవచ్చు.';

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
  String get analyticsLibraryShare => 'లైబ్రరీ వారీగా ఐటెమ్‌ల వాటా';

  @override
  String get analyticsTopRating => 'అత్యధికంగా ఉన్న రేటింగ్';

  @override
  String get analyticsTypicalRuntime => 'సాధారణ నిడివి';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ఐటెమ్‌లు';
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
  String get audiobookFullTimeline => 'పూర్తి టైమ్‌లైన్';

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
    return 'జోడించిన తేదీ: $date';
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
    return 'ఆడియో కోడెక్ ($codec)కు నేరుగా మద్దతు లేదు.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'చిట్కా: మీ ఆడియో రిసీవర్ లేదా సౌండ్‌బార్ $codecకు మద్దతు ఇస్తే, ఆడియో సెట్టింగ్‌లలో ఆడియో పాస్‌త్రూను ఆన్ చేయండి.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ఆడియో ఛానెల్‌ల సంఖ్య (${channels}ch) ప్లేయర్ పరిమితిని మించిపోయింది.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'చిట్కా: ఆడియో సెట్టింగ్‌లలో \'గరిష్ట ఆడియో ఛానెల్‌లు\' లేదా మల్టీఛానెల్ డౌన్‌మిక్సింగ్‌ను సరిచేయండి.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'డైరెక్ట్ ప్లే ఆఫ్‌లో ఉన్నందున ASS/SSA సబ్‌టైటిల్స్‌కు ట్రాన్స్‌కోడింగ్ అవసరం.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'చిట్కా: ట్రాన్స్‌కోడింగ్ లేకుండా నేరుగా ప్లే చేయడానికి ప్లేబ్యాక్ సెట్టింగ్‌లలో \'ASS/SSA డైరెక్ట్ ప్లే\'ను ఆన్ చేయండి.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'డైరెక్ట్ ప్లే ఆఫ్‌లో ఉన్నందున PGS సబ్‌టైటిల్స్‌కు ట్రాన్స్‌కోడింగ్ అవసరం.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'చిట్కా: ట్రాన్స్‌కోడింగ్ లేకుండా నేరుగా ప్లే చేయడానికి ప్లేబ్యాక్ సెట్టింగ్‌లలో \'PGS డైరెక్ట్ ప్లే\'ను ఆన్ చేయండి.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return '$codec సబ్‌టైటిల్ ఫార్మాట్‌కు నేరుగా సపోర్ట్ లేదు, కాబట్టి దీన్ని వీడియోలో పొందుపరచాలి.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ఫైల్ బిట్‌రేట్ ($fileBitrate) సెట్ చేసిన స్ట్రీమింగ్ పరిమితి ($maxBitrate) కంటే ఎక్కువగా ఉంది.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ఫైల్ బిట్‌రేట్ ($fileBitrate) సర్వర్‌లో సెట్ చేసిన స్ట్రీమింగ్ పరిమితి ($maxBitrate) కంటే ఎక్కువగా ఉంది.';
  }

  @override
  String get transcodeBitrateHint =>
      'చిట్కా: డైరెక్ట్ స్ట్రీమింగ్ అనుమతించడానికి ప్లేబ్యాక్ సెట్టింగ్‌లలో \'గరిష్ట స్ట్రీమింగ్ బిట్‌రేట్\'ను పెంచండి.';

  @override
  String get transcodeResolutionHint =>
      'చిట్కా: డైరెక్ట్ స్ట్రీమింగ్ అనుమతించడానికి ప్లేబ్యాక్ సెట్టింగ్‌లలో \'గరిష్ట రిజల్యూషన్\'ను పెంచండి.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'ఈ డిస్‌ప్లే వీడియో డైనమిక్ రేంజ్‌కు (ఉదా. Dolby Vision / HDR) సపోర్ట్ చేయదు.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision ప్రొఫైల్ 7 ఎన్‌హాన్స్‌మెంట్ లేయర్ డైరెక్ట్ ప్లే ఆఫ్‌లో ఉంది.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'చిట్కా: మీ డిస్‌ప్లే దానికి మద్దతు ఇస్తే, ప్లేబ్యాక్ సెట్టింగ్‌లలో \'Dolby Vision ప్రొఫైల్ 7 డైరెక్ట్ ప్లే\'ను ఆన్ చేయండి.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'వినియోగదారు సెట్టింగ్‌ల ప్రకారం Dolby Vision ఫాల్‌బ్యాక్ కోసం ట్రాన్స్‌కోడింగ్‌కు ప్రాధాన్యత ఇవ్వబడింది.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'చిట్కా: ట్రాన్స్‌కోడింగ్‌ను నివారించడానికి ప్లేబ్యాక్ సెట్టింగ్‌లలో \'Dolby Vision ఫాల్‌బ్యాక్\'ను \'HDR10గా ప్లే చేయండి\' అని సెట్ చేయండి.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'కనెక్ట్ చేసిన డిస్‌ప్లే HDR లేదా Dolby Visionకు మద్దతు ఉన్నట్లు తెలియజేయడం లేదు.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Dolby Vision ఫాల్‌బ్యాక్‌కు అవసరమైన HDR10 మద్దతు కనెక్ట్ చేసిన డిస్‌ప్లేకు లేదు.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ఆడియో శాంపిల్ రేట్‌కు మద్దతు లేదు.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ఆడియో బిట్ డెప్త్‌కు మద్దతు లేదు.';

  @override
  String get transcodeRefFramesNotSupported =>
      'వీడియో రిఫరెన్స్ ఫ్రేమ్‌లు ప్లేయర్ పరిమితిని మించిపోయాయి.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'అనమోర్ఫిక్ వీడియోకు మద్దతు లేదు.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'ఇంటర్‌లేస్డ్ వీడియోకు మద్దతు లేదు.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'సెకండరీ ఆడియో స్ట్రీమ్‌కు ట్రాన్స్‌కోడింగ్ అవసరం.';

  @override
  String get transcodeDirectPlayError =>
      'ఈ మీడియా ఫార్మాట్‌కు డైరెక్ట్ ప్లే సపోర్ట్ లేదు.';

  @override
  String get sortServerOrder => 'సర్వర్ క్రమం';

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
    return 'సార్ట్: $option';
  }

  @override
  String get playlistSortOptions => 'ప్లేజాబితా క్రమబద్ధీకరణ ఎంపికలు';

  @override
  String playlistSortPill(String sort) {
    return 'సార్ట్: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'ఫిల్టర్: $filter';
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
  String get addToWatchlist => 'వాచ్‌లిస్ట్‌లో జోడించండి';

  @override
  String get removeFromWatchlist => 'వాచ్‌లిస్ట్ నుండి తీసివేయండి';

  @override
  String get watchlistUpdateFailed =>
      'వాచ్‌లిస్ట్‌ను అప్‌డేట్ చేయడం సాధ్యం కాలేదు';

  @override
  String get adminSearchParameters => 'శోధన పారామీటర్లు';

  @override
  String get adminCurrentMetadata => 'ప్రస్తుత మెటాడేటా';

  @override
  String get adminLabelYear => 'సంవత్సరం';

  @override
  String get adminReplaceImages => 'ఇప్పటికే ఉన్న ఇమేజ్‌లను భర్తీ చేయండి';

  @override
  String get adminBackToSearch => 'శోధన ప్రమాణాలకు వెనుకకు';

  @override
  String get grouping => 'గ్రూపింగ్';

  @override
  String get groupByType => 'రకం ప్రకారం గ్రూప్ చేయండి';

  @override
  String get playlistTypes => 'ప్లేలిస్ట్ రకాలు';

  @override
  String get playlistTypeVideo => 'వీడియో';

  @override
  String get playlistTypeMusicVideo => 'మ్యూజిక్ వీడియో';

  @override
  String get playlistTypeAudio => 'ఆడియో (సంగీతం)';

  @override
  String get playlistTypeAudiobook => 'ఆడియోబుక్';

  @override
  String get playlistTypeBook => 'పుస్తకం';

  @override
  String get playlistTypePhoto => 'ఫోటో';

  @override
  String get playlistTypeMixed => 'మిశ్రమం';

  @override
  String get videoPlaylistsSection => 'వీడియో ప్లేలిస్ట్‌లు';

  @override
  String get musicVideoPlaylistsSection => 'మ్యూజిక్ వీడియో ప్లేలిస్ట్‌లు';

  @override
  String get audioPlaylistsSection => 'ఆడియో ప్లేజాబితాలు';

  @override
  String get audiobookPlaylistsSection => 'ఆడియోబుక్ ప్లేలిస్ట్‌లు';

  @override
  String get bookPlaylistsSection => 'పుస్తక ప్లేలిస్ట్‌లు';

  @override
  String get photoPlaylistsSection => 'ఫోటో ప్లేలిస్ట్‌లు';

  @override
  String get mixedPlaylistsSection => 'మిశ్రమ ప్లేలిస్ట్‌లు';

  @override
  String get currentTime => 'ప్రస్తుత సమయం';

  @override
  String get playbackTimeDisplay => 'ప్రోగ్రెస్ బార్ సమయం';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'ప్లేబ్యాక్ ప్రోగ్రెస్ బార్ చుట్టూ ఏ సమయ లేబుల్‌లు కనిపించాలో ఎంచుకోండి.';

  @override
  String get playbackTimeTotal => 'మొత్తం నిడివి';

  @override
  String get playbackTimeRemaining => 'మిగిలిన సమయం';

  @override
  String get playbackTimeEndsAt => 'ముగిసే సమయం';

  @override
  String get playbackTimeElapsed => 'గడిచిన సమయం';

  @override
  String get playbackTimeVideoSection => 'వీడియో ప్లేయర్';

  @override
  String get playbackTimeMusicSection => 'మ్యూజిక్ ప్లేయర్';

  @override
  String get playbackTimeSlotDescription =>
      'ఇక్కడ ఏమి కనిపించాలో ఎంచుకోండి లేదా దాచండి.';

  @override
  String get playbackTimeAboveBarLeft => 'బార్ పైన, ఎడమవైపు';

  @override
  String get playbackTimeAboveBarCenter => 'బార్ పైన, మధ్యలో';

  @override
  String get playbackTimeAboveBarRight => 'బార్ పైన, కుడివైపు';

  @override
  String get playbackTimeBelowBarLeft => 'బార్ కింద, ఎడమవైపు';

  @override
  String get playbackTimeBelowBarCenter => 'బార్ కింద, మధ్యలో';

  @override
  String get playbackTimeBelowBarRight => 'బార్ కింద, కుడివైపు';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'మ్యూజిక్ ప్రోగ్రెస్ బార్ కుడి వైపున ఏమి కనిపించాలో ఎంచుకోండి.';

  @override
  String get groupByTitle => 'దీని ప్రకారం గ్రూప్ చేయండి';

  @override
  String get groupByDecade => 'దశాబ్దం (సంవత్సరం)';

  @override
  String get groupByParentalRating => 'వయోపరిమితి రేటింగ్';

  @override
  String get groupByStudio => 'స్టూడియో';

  @override
  String get showAlphabeticalFilters => 'అక్షరమాల చూపండి';

  @override
  String get libraryFolderView => 'ఫోల్డర్ వీక్షణ';

  @override
  String get personalRatingStyle => 'వ్యక్తిగత రేటింగ్ స్టైల్';

  @override
  String get personalRatingThumbs => 'లైక్ / డిస్‌లైక్';

  @override
  String get personalRatingStars => '5 నక్షత్రాలు';

  @override
  String get personalRatingNumeric => '10కి సంఖ్యా స్కోర్';

  @override
  String get personalRatingIntervals => 'రేటింగ్ విరామాలు';

  @override
  String get personalRatingIntervalWhole => 'పూర్ణ సంఖ్య (1)';

  @override
  String get personalRatingIntervalHalf => 'సగం (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'పావు (0.25)';

  @override
  String get rate => 'రేటింగ్ ఇవ్వండి';

  @override
  String get like => 'లైక్';

  @override
  String get dislike => 'నచ్చలేదు';

  @override
  String get personalRatingClear => 'రేటింగ్‌ను క్లియర్ చేయండి';

  @override
  String get personalRatingRated => 'రేటింగ్ ఇవ్వబడింది';

  @override
  String get personalRatingMine => 'నా రేటింగ్';

  @override
  String get personalRatingSaveFailed => 'రేటింగ్‌ను సేవ్ చేయడం సాధ్యం కాలేదు';

  @override
  String get increase => 'పెంచండి';

  @override
  String get decrease => 'తగ్గించండి';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'చూస్తున్నవి';

  @override
  String get filterUnreleased => 'విడుదల కాలేదు';

  @override
  String get filterTrailers => 'ట్రైలర్‌లు';

  @override
  String get filterExtras => 'అదనపు అంశాలు';

  @override
  String get filterThemeSongs => 'థీమ్ పాటలు';

  @override
  String get filterThemeVideos => 'థీమ్ వీడియోలు';

  @override
  String get source => 'మూలం';

  @override
  String get years => 'సంవత్సరాలు';

  @override
  String get audioLanguage => 'ఆడియో భాష';

  @override
  String get subtitleLanguage => 'సబ్‌టైటిల్ భాష';

  @override
  String get clearFilters => 'ఫిల్టర్‌లను క్లియర్ చేయండి';

  @override
  String get seerrShortcutsRow => 'Seerr బ్రౌజ్';

  @override
  String get seerrReleased => 'విడుదల';

  @override
  String get seerrMinRating => 'కనీస రేటింగ్';

  @override
  String get seerrMinVotes => 'కనీస ఓట్లు';

  @override
  String get seerrOriginalLanguage => 'అసలు భాష';

  @override
  String get seerrRuntime => 'రన్‌టైమ్';

  @override
  String get seerrStatusReturning => 'మళ్లీ వస్తోంది';

  @override
  String get seerrStatusPlanned => 'ప్రణాళికలో ఉంది';

  @override
  String get seerrStatusInProduction => 'నిర్మాణంలో ఉంది';

  @override
  String get seerrStatusCanceled => 'రద్దు చేయబడింది';

  @override
  String get seerrStatusPilot => 'పైలట్';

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
  String get subtitleHdrSeparate => 'ప్రత్యేక HDR శైలి';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'SDR కంటే HDRలో తెలుపు రంగు చాలా ప్రకాశవంతంగా ఉంటుంది, కాబట్టి ఇక్కడ తక్కువ ప్రకాశవంతమైన స్టైల్ ఎంచుకుంటే కళ్లు మిరుమిట్లు గొలపవు';

  @override
  String get subtitleBold => 'బోల్డ్ టెక్స్ట్';

  @override
  String get subtitleStrokeWidth => 'టెక్స్ట్ స్ట్రోక్ వెడల్పు';

  @override
  String get subtitleFont => 'ఫాంట్';

  @override
  String get subtitleFontDescription =>
      'మీరు మొదటిసారి ఎంచుకున్నప్పుడు ఫాంట్‌లు Google Fonts నుంచి డౌన్‌లోడ్ అవుతాయి';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font డౌన్‌లోడ్ చేయలేకపోయాం';
  }

  @override
  String get subtitleShadow => 'టెక్స్ట్ షాడో';

  @override
  String get subtitleShadowIntensity => 'షాడో తీవ్రత';

  @override
  String get subtitleShadowOffset => 'షాడో ఆఫ్‌సెట్';

  @override
  String get subtitleShadowBlur => 'షాడో బ్లర్';

  @override
  String get scrollSensitivity => 'స్క్రోల్ సెన్సిటివిటీ';

  @override
  String get scrollSensitivitySubtitle =>
      'మౌస్ వీల్ ఒక్కసారి తిప్పితే ఎంత దూరం స్క్రోల్ అవుతుంది';

  @override
  String get mediaDetailsAndSpoilers => 'మీడియా వివరాలు మరియు స్పాయిలర్లు';

  @override
  String get openTrailersExternally =>
      'ట్రైలర్లను ఎక్స్‌టర్నల్ యాప్‌లో తెరవండి';

  @override
  String get openTrailersExternallySubtitle =>
      'బిల్ట్-ఇన్ ప్లేయర్‌కు బదులుగా ట్రైలర్లు YouTube యాప్ లేదా బ్రౌజర్‌లో తెరుచుకుంటాయి';

  @override
  String get hideDetailsMediaDescription => 'మీడియా వివరణను దాచండి';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'సినిమా లేదా ఎపిసోడ్ వివరణను దాచండి.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'మీడియా వివరణల ప్రదర్శనను మార్చండి';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'వివిధ వివరాల పేజీలలో మీడియా వివరణలను దాచండి.';

  @override
  String get mediaDescriptionVisibilityTitle => 'మీడియా వివరణల ప్రదర్శన';

  @override
  String get hideMediaDescriptionMovie => 'సినిమా పేజీలు';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'సినిమా వివరాల పేజీలలో వివరణలను దాచండి';

  @override
  String get hideMediaDescriptionShow => 'సిరీస్ పేజీలు';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'టీవీ సిరీస్ వివరాల పేజీలలో వివరణలను దాచండి';

  @override
  String get hideMediaDescriptionSeason => 'సీజన్ పేజీలు';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'సీజన్ వివరాల పేజీలలో వివరణలను దాచండి';

  @override
  String get hideMediaDescriptionEpisode => 'ఎపిసోడ్ పేజీలు';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'ఎపిసోడ్ వివరాల పేజీలు, సీజన్ ఎపిసోడ్ జాబితాలు మరియు ప్లేయర్ డ్రాయర్‌లో వివరణలను దాచండి';

  @override
  String get hideMediaDescriptionBoxSet => 'కలెక్షన్ పేజీలు';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'కలెక్షన్ మరియు బాక్స్ సెట్ పేజీలలో వివరణలను దాచండి';

  @override
  String get detailUseSeriesThumbnails => 'సిరీస్ థంబ్‌నెయిల్స్ ఉపయోగించండి';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'క్లాసిక్ వివరాల పేజీలోని అన్ని థంబ్‌నెయిల్‌లను సిరీస్ థంబ్‌నెయిల్‌తో భర్తీ చేయండి';

  @override
  String get minimalistEpisodeDetails => 'మినిమలిస్ట్ ఎపిసోడ్ వివరాలు';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'మినిమలిస్ట్ ఎపిసోడ్ కార్డ్‌లపై ప్రతి ఎపిసోడ్ వివరణ, నిడివి మరియు పురోగతిని చూపించండి.';

  @override
  String get hideHomeMediaDescription => 'మీడియా వివరణను దాచండి';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'సినిమా లేదా ఎపిసోడ్ వివరణను దాచండి.';

  @override
  String get hideHomeWatchProgress => 'చూసిన పురోగతిని దాచండి';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'మీరు చూడటం మొదలుపెట్టిన పోస్టర్‌లపై ప్రోగ్రెస్ బార్‌ను దాచండి.';

  @override
  String get hideHomeUnwatchedCount => 'చూడని వాటి సంఖ్యను దాచండి';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'చూడాల్సిన ఎపిసోడ్లు ఎన్ని మిగిలి ఉన్నాయో చూపే బ్యాడ్జ్‌ను దాచండి.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'చూడటం కొనసాగించండి మరియు తదుపరి';

  @override
  String get setupSkip => 'సెటప్ దాటవేయండి';

  @override
  String get setupNavbarQuestion => 'నావిగేషన్ ఎక్కడ ఉండాలి?';

  @override
  String get setupMediaBarQuestion => 'మీ హోమ్ స్క్రీన్ పైభాగం ఎలా కనిపించాలి?';

  @override
  String get setupHomeRowsQuestion => 'మీ వరుసలు ఎలా కనిపించాలి?';

  @override
  String get setupDetailQuestion =>
      'సినిమా లేదా షోను తెరిచినప్పుడు అది ఎలా కనిపించాలి?';

  @override
  String get setupTourQuestion =>
      'అంతా సిద్ధమైంది. ఇందులో ఇంకా ఏమున్నాయో చూడండి.';

  @override
  String get setupPlaybackLanguages => 'ప్లేబ్యాక్ భాషలు';

  @override
  String get setupOptional => 'ఐచ్ఛికం';

  @override
  String get setupStyleClassic => 'క్లాసిక్';

  @override
  String get setupStyleModern => 'మోడర్న్';

  @override
  String get setupRowsClassicHint =>
      'కాంపాక్ట్. స్క్రీన్‌పై ఒకేసారి మరిన్ని వరుసలు కనిపిస్తాయి.';

  @override
  String get setupRowsModernHint => 'కింద శీర్షికలతో పెద్ద కార్డులు.';

  @override
  String get setupRowsCarouselHint =>
      'కింద పెద్ద వివరాల ప్యానెల్ ఉన్న పోస్టర్లు.';

  @override
  String get setupDetailClassicHint => 'అన్నీ మధ్యలో ఒకదాని కింద ఒకటి ఉంటాయి.';

  @override
  String get setupDetailModernHint =>
      'తారాగణం, అదనపు విశేషాల ట్యాబ్‌లతో సినిమాటిక్ లుక్.';

  @override
  String get setupStyleSpotlight => 'స్పాట్‌లైట్';

  @override
  String get setupDetailSpotlightHint =>
      'హీరో బ్యానర్‌కు ప్రాధాన్యత, తారాగణం మరియు ఎక్స్‌ట్రాల కోసం పాప్-అప్ కార్డ్‌లు.';

  @override
  String get setupStyleNouveau => 'నూవో';

  @override
  String get setupDetailNouveauHint =>
      'ట్యాబ్‌లకు బదులుగా విభాగాలు ఒకదాని కింద ఒకటి ఉండే పూర్తి-తెర వీక్షణ.';

  @override
  String get setupStyleMinimalist => 'మినిమలిస్ట్';

  @override
  String get setupDetailMinimalistHint =>
      'ఆర్ట్‌వర్క్, ఒక ప్లే బటన్ మరియు ఎపిసోడ్లు.';

  @override
  String get setupStyleStage => 'స్టేజ్';

  @override
  String get setupDetailStageHint =>
      'ముందుభాగంలో పోస్టర్, దాని కింద ప్లే బటన్, పక్కన వివరాలు కనిపిస్తాయి.';

  @override
  String get setupStylePremiere => 'ప్రీమియర్';

  @override
  String get setupDetailPremiereHint =>
      'ఫుల్ స్క్రీన్ బ్యాక్‌డ్రాప్ మధ్యలో టైటిల్, కింద పేజీలో మిగిలిన వివరాలన్నీ కనిపిస్తాయి.';

  @override
  String get setupStyleQuickLook => 'త్వరిత వీక్షణ';

  @override
  String get setupDetailQuickLookHint =>
      'మీరు ఉన్న స్క్రీన్‌పై ప్లే మరియు ప్రాథమిక వివరాలతో ఒక డ్రాయర్ తెరుచుకుంటుంది; ఒక్క ప్రెస్‌తో పూర్తి పేజీకి వెళ్లవచ్చు.';

  @override
  String get setupStyleFrost => 'ఫ్రాస్ట్';

  @override
  String get setupDetailFrostHint =>
      'బ్లర్ చేసిన ఆర్ట్‌వర్క్‌పై గ్లాస్ విండోలో టైటిల్, బటన్ల కింద ట్యాబ్‌లు కనిపిస్తాయి.';

  @override
  String get setupStyleMarquee => 'మార్కీ';

  @override
  String get setupDetailMarqueeHint =>
      'టైటిల్ పైన వెలిగే ట్యాబ్‌లు, ప్లే చేయడానికి టికెట్, పేజీలోని ప్రతి భాగం దాని ప్రత్యేక ట్యాబ్‌లో.';

  @override
  String get marqueeNowShowing => 'ప్రస్తుతం ప్రదర్శనలో';

  @override
  String get marqueeDirectorsWriters => 'దర్శకులు మరియు రచయితలు';

  @override
  String get marqueePartOf => 'ఇందులో భాగం';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'ఈ పరికరంలో డైరెక్ట్ ప్లే';

  @override
  String get marqueeEpisodeDetails => 'ఎపిసోడ్ వివరాలు';

  @override
  String get marqueeOpenSeason => 'సీజన్ తెరవండి';

  @override
  String get marqueeNowReading => 'ప్రస్తుతం చదువుతున్నది';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, పుస్తకం $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$countలో అధ్యాయం $number';
  }

  @override
  String get marqueePerson => 'వ్యక్తి';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count టైటిల్‌లలో',
      one: '1 టైటిల్‌లో',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'త్వరలో వస్తోంది';

  @override
  String get marqueeNotInLibrary => 'మీ లైబ్రరీలో లేదు';

  @override
  String marqueeRequestedOn(String date) {
    return '$dateన అభ్యర్థించబడింది';
  }

  @override
  String get marqueeArtist => 'ఆర్టిస్ట్';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలు',
      one: '1 అంశం',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సినిమాలు',
      one: '1 సినిమా',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$countలో $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'మీ లైబ్రరీలో $count';
  }

  @override
  String get marqueeDirectPlayNo => 'ఈ పరికరంలో ట్రాన్స్‌కోడ్ అవుతుంది';

  @override
  String get setupNavbarStyleQuestion => 'దిగువ బార్ ఎలా కనిపించాలి?';

  @override
  String get setupTopNavbarStyleQuestion => 'టాప్ బార్ ఎలా కనిపించాలి?';

  @override
  String get setupSidebarStyleQuestion => 'సైడ్‌బార్ ఎలా కనిపించాలి?';

  @override
  String get setupNavbarStyleDockHint =>
      'ప్రతి ట్యాబ్ కింద లేబుళ్లతో కూడిన ఫ్లోటింగ్ పిల్.';

  @override
  String get setupNavbarStyleSplitHint =>
      'శోధనకు ప్రత్యేక బటన్ ఉంటుంది, మీరు స్క్రోల్ చేస్తున్నప్పుడు బార్ చిన్నదిగా మారుతుంది.';

  @override
  String get setupNavbarStyleStripHint =>
      'దిగువ అంచు వెంబడి పూర్తి వెడల్పు బార్.';

  @override
  String get setupPickALook => 'లుక్‌ను ఎంచుకోండి';

  @override
  String get setupTourMoreHeader => 'సెట్టింగ్‌లలో ఇంకా ఎన్నో ఉన్నాయి';

  @override
  String get setupTourBulletRequests => 'Seerr అభ్యర్థనలు';

  @override
  String get setupTourBulletThemes => 'కస్టమ్ థీమ్‌లు';

  @override
  String get setupTourBulletDownloads => 'ఆఫ్‌లైన్ డౌన్‌లోడ్‌లు';

  @override
  String get setupTourBulletMore => 'ఇంకా మరెన్నో';

  @override
  String setupStepOf(int current, int total) {
    return '$totalలో దశ $current';
  }

  @override
  String get setupCurrent => 'ప్రస్తుతం';

  @override
  String get setupMoonbaseTitle => 'మీ సర్వర్‌కు Moonbaseను జోడించండి';

  @override
  String get setupMoonbaseHint =>
      'Moonfinలో మరిన్ని ఫీచర్లను అన్‌లాక్ చేసే ఉచిత సర్వర్ ప్లగిన్';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase ఉచితం మరియు మీ సర్వర్‌లో రన్ అవుతుంది. దీనితో, Moonfinలో ఇవి లభిస్తాయి:';

  @override
  String get setupMoonbaseAskAdmin =>
      'దీన్ని సర్వర్ అడ్మిన్ మాత్రమే ఇన్‌స్టాల్ చేయగలరు. వారికి ఈ లింక్‌ను పంపండి.';

  @override
  String get setupMoonbaseManualSteps =>
      'ఇన్‌స్టాల్ చేయడానికి మీ సర్వర్‌లో కొన్ని దశలు పూర్తి చేయాలి. అవన్నీ ఈ లింక్‌లో ఉన్నాయి.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase ఇన్‌స్టాల్ అవుతోంది...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase ఇన్‌స్టాల్ అయింది. సర్వర్ రీస్టార్ట్ అయినప్పుడు ఇది ఆన్ అవుతుంది, దీనివల్ల ప్రస్తుతం ప్లే అవుతున్నవన్నీ ఆగిపోతాయి.';

  @override
  String get setupMoonbaseRestarting =>
      'సర్వర్ రీస్టార్ట్ అవుతోంది. అది మళ్లీ ప్రారంభమవగానే Moonbase ఆన్ అవుతుంది.';

  @override
  String get moonbaseFeatureSync =>
      'మీ పరికరాలన్నింటిలో సింక్ అయ్యే సెట్టింగ్‌లు';

  @override
  String get moonbaseFeatureRatings => 'అదనపు రేటింగ్‌లు మరియు TMDB సమీక్షలు';

  @override
  String get moonbaseFeatureRows => 'మీకు ఇష్టమైన జాబితాల నుండి కస్టమ్ వరుసలు';

  @override
  String get moonbaseFeatureGames => 'సింక్ చేసిన సేవ్‌లతో రెట్రో గేమ్‌లు';

  @override
  String get moonbaseFeatureCalendar => 'రాబోయే వాటి క్యాలెండర్';

  @override
  String get moonbaseFeatureCollections => 'ప్రతి కలెక్షన్‌కు మీ స్వంత క్రమం';

  @override
  String get moonbaseFeatureMessages => 'మీ సర్వర్ అడ్మిన్ నుండి సందేశాలు';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase ఇన్‌స్టాల్ కాలేదు. $error';
  }

  @override
  String get setupTvHint =>
      'ప్రివ్యూ చూడటానికి పైకి, కిందకు · ఎంచుకోవడానికి OK · దాటవేయడానికి రెండుసార్లు వెనుకకు';

  @override
  String get setupNavbarTopHint =>
      'స్క్రీన్ పైభాగంలో అడ్డంగా ట్యాబ్‌లు కనిపిస్తాయి.';

  @override
  String get setupNavbarLeftHint => 'ఎడమ వైపున ఐకాన్లతో కూడిన సన్నని పట్టీ.';

  @override
  String get setupNavbarBottomHint =>
      'బొటనవేలికి సులభంగా అందేలా, దిగువ అంచున ఉండే ట్యాబ్‌లు.';

  @override
  String get setupMediaBarMoonfinHint =>
      'టైటిల్, వివరాలు మరియు సారాంశం పైన కనిపించే విశాలమైన ఆర్ట్‌వర్క్.';

  @override
  String get setupMediaBarMakdHint =>
      'పెద్ద టైటిల్ లోగోతో కూడిన విశాలమైన ఆర్ట్‌వర్క్.';

  @override
  String get setupMediaBarBookshelfHint =>
      'పుస్తకాల అరలో వరుసగా పేర్చినట్లు ఉండే టైటిళ్లు, ప్రధాన టైటిల్ ముఖభాగం కనిపిస్తుంది.';

  @override
  String get setupMediaBarGalleryHint =>
      'ప్రధాన టైటిల్ పెద్దగా తెరిచి ఉంటుంది, పక్కనే తదుపరి కొన్ని టైటిళ్లు వరుసగా కనిపిస్తాయి.';

  @override
  String get setupMediaBarBannerHint =>
      'మీ వరుసల పైన చిన్న బ్యానర్ కనిపిస్తుంది, దీనివల్ల స్క్రీన్‌పై ఎక్కువ వరుసలు పడతాయి.';

  @override
  String get setupMediaBarAyaHint =>
      'ఫ్రేమ్ చేసిన ప్యానెల్‌లో ముందుగా ఆర్ట్‌వర్క్ కనిపిస్తుంది, దాని కిందే మీ వరుసలు ఉంటాయి.';

  @override
  String get setupMediaBarOffHint =>
      'ఫీచర్ చేసిన విభాగం ఉండదు. హోమ్ నేరుగా మీ వరుసలతో తెరుచుకుంటుంది.';

  @override
  String get runSetupAgain => 'సెటప్‌ను మళ్లీ ప్రారంభించండి';

  @override
  String get serverMessages => 'సందేశాలు';

  @override
  String get serverMessagesEmpty => 'మీ సర్వర్ నుండి ఇంకా సందేశాలేవీ లేవు';

  @override
  String get serverMessagesMarkAllRead => 'అన్నీ చదివినట్లు గుర్తించండి';

  @override
  String get serverMessagesShowButton => 'సందేశాల బటన్‌ను చూపండి';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'మీ సర్వర్ అడ్మిన్ పంపే సందేశాల కోసం మెనూలో ఒక బటన్‌ను జోడిస్తుంది';

  @override
  String get showBookDiscoverTab => 'పుస్తకాల లైబ్రరీ డిస్కవరీని చూపండి';

  @override
  String get showBookDiscoverTabDescription =>
      'మీ పుస్తక, ఆడియోబుక్ లైబ్రరీలలో Open Library, LibriVox నుండి టైటిళ్లను బ్రౌజ్ చేయండి';

  @override
  String get bookFoldersAsSeries =>
      'పుస్తకాల ఫోల్డర్‌లను సిరీస్‌లుగా పరిగణించండి';

  @override
  String get bookFoldersAsSeriesDescription =>
      'ఒక్కో పుస్తకం మెటాడేటాపై ఆధారపడకుండా, పుస్తకాలు ఉన్న ఫోల్డర్‌లను సిరీస్‌గా పరిగణించండి';

  @override
  String get autoDownloadNewEpisodes => 'కొత్త ఎపిసోడ్లను ఆటో-డౌన్‌లోడ్ చేయండి';

  @override
  String get autoDownloadStop => 'ఆటో-డౌన్‌లోడ్ ఆపండి';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ఒకేసారి గరిష్టంగా $count చూడని ఎపిసోడ్ల వరకు కొత్త ఎపిసోడ్లను డౌన్‌లోడ్ చేస్తుంది',
      one: 'ఒకేసారి గరిష్టంగా 1 చూడని ఎపిసోడ్ వరకు కొత్త ఎపిసోడ్లను డౌన్‌లోడ్ చేస్తుంది',
      zero: 'ప్రతి కొత్త ఎపిసోడ్‌ను డౌన్‌లోడ్ చేస్తుంది',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'ఆన్ • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'ట్రాన్స్‌కోడ్ చేసిన క్వాలిటీలు Moonfin తెరిచి ఉన్నప్పుడు మాత్రమే డౌన్‌లోడ్ అవుతాయి. అసలు క్వాలిటీ బ్యాక్‌గ్రౌండ్‌లో కూడా డౌన్‌లోడ్ అవుతుంది.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'ట్రాన్స్‌కోడ్ చేసిన డౌన్‌లోడ్‌లు మధ్యలో ఆగిపోతే తిరిగి కొనసాగవు, మొదటి నుండి మళ్లీ ప్రారంభమవుతాయి. అసలు క్వాలిటీ డౌన్‌లోడ్‌లు తిరిగి కొనసాగుతాయి.';

  @override
  String get autoDownloadForegroundOnly =>
      'Moonfin తెరిచి ఉన్నప్పుడు మాత్రమే డౌన్‌లోడ్ అవుతుంది';

  @override
  String get autoDownloadQualityTitle => 'ఆటో-డౌన్‌లోడ్ క్వాలిటీ';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title కోసం ఆటో-డౌన్‌లోడ్ ఆన్ చేయబడింది';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title కోసం ఆటో-డౌన్‌లోడ్ ఆపివేయబడింది';
  }

  @override
  String get smartDownloadsSection => 'స్మార్ట్ డౌన్‌లోడ్‌లు';

  @override
  String get smartDownloadsEnable => 'తదుపరి ఎపిసోడ్లను డౌన్‌లోడ్ చేయండి';

  @override
  String get smartDownloadsEnableDescription =>
      'మీరు ఏ పరికరంలోనైనా ఒక ఎపిసోడ్ పూర్తి చేసినప్పుడు, Moonfin తదుపరి ఎపిసోడ్లను డౌన్‌లోడ్ చేస్తుంది. అలా డౌన్‌లోడ్ చేసిన ఎపిసోడ్లు చూసిన తర్వాత తొలగించబడతాయి.';

  @override
  String get smartDownloadsKeepReady => 'డౌన్‌లోడ్ చేసి ఉంచాల్సిన ఎపిసోడ్లు';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'తదుపరి $count ఎపిసోడ్లను డౌన్‌లోడ్ చేసి ఉంచుతుంది',
      one: 'తదుపరి ఎపిసోడ్‌ను డౌన్‌లోడ్ చేసి ఉంచుతుంది',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'ఇప్పటికే డౌన్‌లోడ్ చేసిన ఎపిసోడ్లు మీ పరికరంలోనే ఉంటాయి. కొత్త సంఖ్య భవిష్యత్తు డౌన్‌లోడ్‌లకు వర్తిస్తుంది.';

  @override
  String get autoDownloadSection => 'ఆటోమేటిక్ డౌన్‌లోడ్‌లు';

  @override
  String get autoDownloadEnable => 'ఆటోమేటిక్ డౌన్‌లోడ్‌లను ఆన్ చేయండి';

  @override
  String get autoDownloadEnableSubtitle =>
      'మీరు ఫాలో అయ్యే సిరీస్ కొత్త ఎపిసోడ్లను డౌన్‌లోడ్ చేస్తుంది. ఇప్పటికే ఉన్న ఎపిసోడ్లను మాన్యువల్‌గా కూడా డౌన్‌లోడ్ చేసుకోవచ్చు.';

  @override
  String get autoDownloadKeepUnwatched => 'చూడని ఎపిసోడ్లను ఉంచండి';

  @override
  String get autoDownloadKeepAll => 'అన్నీ';

  @override
  String get autoDownloadDelete => 'డౌన్‌లోడ్ చేసిన ఎపిసోడ్లను తొలగించండి';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'మీరు ఫాలో అయ్యే సిరీస్ కోసం డౌన్‌లోడ్ చేసిన ఎపిసోడ్లను, చూసిన తర్వాత ఎప్పుడు తొలగించాలి';

  @override
  String get removeWatchedDownloads => 'చూసిన డౌన్‌లోడ్‌లను తీసివేయండి';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'మీరు స్వయంగా డౌన్‌లోడ్ చేసుకున్న ఎపిసోడ్లు, సినిమాలను ఎప్పుడు తీసివేయాలి. దీన్ని ఆన్ చేసిన తర్వాత చూసే వాటిని మాత్రమే తీసివేస్తుంది';

  @override
  String get removeWatchedAsk => 'నన్ను అడగండి';

  @override
  String get deleteFinishedDownloadTitle => 'ఈ డౌన్‌లోడ్‌ను తొలగించాలా?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'మీరు $title పూర్తిగా చూశారు. స్టోరేజ్ ఖాళీ చేయడానికి దీని డౌన్‌లోడ్‌ను తొలగించండి లేదా అలాగే ఉంచి, మళ్లీ అడగకుండా చేయండి.';
  }

  @override
  String get notNow => 'ఇప్పుడు కాదు';

  @override
  String get keepDownloaded => 'డౌన్‌లోడ్‌ను అలాగే ఉంచండి';

  @override
  String get keepDownloadedSubtitle =>
      'చూసిన తర్వాత దీన్ని ఎప్పటికీ ఆటోమేటిక్‌గా తొలగించవద్దు';

  @override
  String get autoDownloadDeleteNever => 'ఎప్పుడూ';

  @override
  String get autoDownloadDeleteImmediately => 'చూసిన వెంటనే';

  @override
  String get autoDownloadDeleteAfterDay => 'చూసిన 1 రోజు తర్వాత';

  @override
  String get autoDownloadDeleteAfterWeek => 'చూసిన 1 వారం తర్వాత';

  @override
  String get autoDownloadBackgroundRefresh => 'బ్యాక్‌గ్రౌండ్‌లో చెక్ చేయండి';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin మూసి ఉన్నప్పుడు కొత్త ఎపిసోడ్ల కోసం సిస్టమ్ అప్పుడప్పుడు చెక్ చేయడానికి అనుమతించండి';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin కోసం బ్యాక్‌గ్రౌండ్ యాప్ రిఫ్రెష్ ఆఫ్‌లో ఉంది. iOS సెట్టింగ్‌లలో దీన్ని ఆన్ చేయండి.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android సెట్టింగ్‌లలో Moonfin బ్యాక్‌గ్రౌండ్ వినియోగం పరిమితం చేయబడింది.';

  @override
  String get autoDownloadCheckNow => 'ఇప్పుడే చెక్ చేయండి';

  @override
  String get autoDownloadChecking => 'తనిఖీ చేస్తోంది...';

  @override
  String get autoDownloadNeverChecked => 'ఇంకా చెక్ చేయలేదు';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued ఎపిసోడ్లు క్యూలో చేర్చబడ్డాయి',
      one: '1 ఎపిసోడ్ క్యూలో చేర్చబడింది',
      zero: 'కొత్తవి ఏవీ లేవు',
    );
    return 'చివరి తనిఖీ $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'చివరి చెక్ ($when) విఫలమైంది: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'ఫాలో అవుతున్న సిరీస్‌లు';

  @override
  String get autoDownloadNoSubscriptions =>
      'ఏదైనా సిరీస్‌ని తెరిచి, దాని డౌన్‌లోడ్ మెనూ నుండి \"కొత్త ఎపిసోడ్లను ఆటో-డౌన్‌లోడ్ చేయండి\" ఎంచుకోండి';

  @override
  String get autoDownloadRemove => 'ఫాలో చేయడం ఆపండి';

  @override
  String get autoDownloadStorageFull => 'తగినంత స్టోరేజ్ లేదు';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi కోసం వేచి ఉంది';

  @override
  String get downloadNotificationRunning => 'డౌన్‌లోడ్ చేస్తోంది';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'డౌన్‌లోడ్ అవుతోంది ($done/$total)';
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
      other: 'డౌన్‌లోడ్‌లు పూర్తయ్యాయి',
      one: 'డౌన్‌లోడ్ పూర్తయింది',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return 'ఆఫ్‌లైన్ కోసం $name సేవ్ అయింది';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఆఫ్‌లైన్ కోసం $count అంశాలు సేవ్ చేయబడ్డాయి',
      one: 'ఆఫ్‌లైన్ కోసం 1 అంశం సేవ్ చేయబడింది',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఎపిసోడ్లు',
      one: '1 ఎపిసోడ్',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'డౌన్‌లోడ్ విఫలమైంది';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'రిమోట్ సందేశం';

  @override
  String get serverMessagesNotificationReceived => 'సందేశం అందింది';

  @override
  String get downloadStorageLimitReached =>
      'స్టోరేజ్ పరిమితికి చేరుకుంది. స్థలం ఖాళీ చేయండి లేదా పరిమితిని పెంచండి.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'తగినంత స్టోరేజ్ లేదు: $needed అవసరం, $free ఖాళీగా ఉంది';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'కొత్త ఎపిసోడ్లకు తగినంత స్టోరేజ్ లేదు';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఎపిసోడ్లు స్థలం కోసం వేచి ఉన్నాయి.',
      one: '$nameకి $size అవసరం.',
    );
    return '$_temp0 స్థలాన్ని ఖాళీ చేయండి లేదా డౌన్‌లోడ్ పరిమితిని పెంచండి.';
  }

  @override
  String get pageTransitions => 'పేజీ ట్రాన్సిషన్లు';

  @override
  String get pageTransitionsSubtitle =>
      'పేజీల మధ్య మారేటప్పుడు ఫేడ్ సమయాన్ని సర్దుబాటు చేస్తుంది';

  @override
  String get navigationSpeed => 'నేవిగేషన్ వేగం';

  @override
  String get navigationSpeedSubtitle =>
      'అంశాలు మరియు వరుసల మధ్య ఫోకస్ ఇండికేటర్ ఎంత వేగంగా కదులుతుందో సర్దుబాటు చేస్తుంది';

  @override
  String get modernCardsTransitionSpeed => 'మోడ్రన్ కార్డ్‌ల ట్రాన్సిషన్ వేగం';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'ఫోకస్ చేసిన మోడరన్ కార్డులను విస్తరించేటప్పుడు యానిమేషన్ వేగాన్ని సర్దుబాటు చేస్తుంది';

  @override
  String get animationSpeedExtraSlow => 'మరింత నెమ్మదిగా';

  @override
  String get animationSpeedSlow => 'నెమ్మదిగా';

  @override
  String get animationSpeedMedium => 'మధ్యస్థం';

  @override
  String get animationSpeedFast => 'వేగంగా';

  @override
  String get animationSpeedOff => 'ఆఫ్';

  @override
  String get pageTransitionFadeNone => 'ఫేడ్ లేదు';

  @override
  String get pageTransitionFadeShort => 'తక్కువ ఫేడ్';

  @override
  String get pageTransitionFadeMedium => 'మధ్యస్థ ఫేడ్';

  @override
  String get pageTransitionFadeLong => 'ఎక్కువ ఫేడ్';

  @override
  String get siriRemoteSwipeSensitivity => 'టచ్‌ప్యాడ్ స్వైప్ సెన్సిటివిటీ';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote టచ్‌ప్యాడ్‌పై ప్రతి స్వైప్‌కు ఫోకస్ కదిలే దూరం';

  @override
  String get appleTvHomeScreen => 'Apple TV హోమ్ స్క్రీన్';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Apple TV హోమ్ స్క్రీన్‌లో Moonfin ఐకాన్‌ను ఎంచుకున్నప్పుడు దాని పైన ఏం కనిపించాలో నిర్ణయిస్తుంది. ఈ సెట్టింగ్ ఈ డివైజ్‌లో మాత్రమే ఉంటుంది.';

  @override
  String get topShelfLatestMedia => 'తాజా మీడియా';

  @override
  String get topShelfAppBanner => 'Moonfin బ్యానర్';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Dynamic Island అడ్డురాకుండా వీడియో చూపించండి';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'ల్యాండ్‌స్కేప్‌లో కెమెరా భాగం స్క్రీన్ ఒక అంచును కవర్ చేస్తుంది. ఈ సెట్టింగ్ వీడియోను దానికి అడ్డురాకుండా పక్కన ఉంచుతుంది; అక్కడి వరకు విస్తరించే వైడ్ వీడియోలకు మాత్రమే ఇది వర్తిస్తుంది.';

  @override
  String get bottomNavbarStyle => 'దిగువ బార్ స్టైల్';

  @override
  String get bottomNavbarStyleDock => 'డాక్';

  @override
  String get bottomNavbarStyleSplit => 'స్ప్లిట్';

  @override
  String get bottomNavbarStyleStrip => 'స్ట్రిప్';

  @override
  String get bottomNavbarTabs => 'దిగువ బార్ ట్యాబ్‌లు';

  @override
  String get bottomNavbarTabsDescription =>
      'హోమ్ మరియు మీరు మధ్య గరిష్టంగా 3 ట్యాబ్‌లను పిన్ చేయండి. మిగిలినవన్నీ దిగువ నేవిగేషన్ బార్ హబ్‌లో ఉంటాయి.';

  @override
  String get bottomNavbarTabsAutomatic => 'ఆటోమేటిక్';

  @override
  String get bottomNavbarTabsPinned => 'పిన్ చేసినవి';

  @override
  String get bottomNavbarTabsAvailable => 'అందుబాటులో ఉంది';

  @override
  String get bottomNavbarTabsReset => 'ఆటోమేటిక్‌కు రీసెట్ చేయండి';

  @override
  String get bottomNavbarTabsLimit =>
      'మీరు గరిష్టంగా 3 ట్యాబ్‌లను పిన్ చేయవచ్చు. మరొకటి పిన్ చేయడానికి ముందు ఒకదాన్ని తీసివేయండి.';

  @override
  String get bottomNavbarTabTurnedOff => 'బటన్‌ల విభాగంలో ఆఫ్‌లో ఉంది';

  @override
  String get bottomNavbarSplitSearchNote =>
      'స్ప్లిట్ స్టైల్‌లో శోధనకు ఎప్పుడూ ప్రత్యేక బటన్ ఉంటుంది.';

  @override
  String get bottomNavbarButtonsNote =>
      'దిగువ నేవిగేషన్ బార్ హబ్‌లో ఏం కనిపించాలో మరియు దిగువ బార్‌లో ఏ ట్యాబ్‌లను పిన్ చేయవచ్చో ఇవి నిర్ణయిస్తాయి. ఇప్పటికే బార్‌లో ఉన్న ట్యాబ్‌లు ఇక్కడ చూపబడవు.';

  @override
  String get navYou => 'మీరు';

  @override
  String get cinemaSkipPrerolls => 'సినిమా మోడ్ స్కిప్ బటన్';

  @override
  String get cinemaSkipPrerollsDescription =>
      'సినిమా మోడ్ ట్రైలర్లు, ప్రకటనలు, ఇతర ప్రీ-రోల్స్ సమయంలో \'దాటవేయండి\' బటన్‌ను చూపండి.';

  @override
  String get detailsPage => 'వివరాల పేజీ';

  @override
  String get storageAndDownloads => 'స్టోరేజ్ & డౌన్‌లోడ్‌లు';

  @override
  String get integrations => 'ఇంటిగ్రేషన్లు';

  @override
  String get settingsSync => 'సెట్టింగ్‌ల సింక్';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase ప్లగిన్ సింక్ మరియు కస్టమైజేషన్ ప్రొఫైల్స్';

  @override
  String get navigationBar => 'నావిగేషన్ బార్';

  @override
  String get homeRows => 'వరుసలు';

  @override
  String get arrangeRows => 'వరుసలను అమర్చండి';

  @override
  String get arrangeRowsSubtitle =>
      'వరుసలను ఆన్ లేదా ఆఫ్ చేయండి మరియు ఎడమ, కుడి బటన్‌లతో జరపండి';

  @override
  String get homeRowsSubtitle =>
      'వరుసలను ఆన్ లేదా ఆఫ్ చేసి, వాటి క్రమాన్ని మార్చండి';

  @override
  String get rowOptions => 'వరుస ఎంపికలు';

  @override
  String get rowOptionsSubtitle => 'ప్రతి వరుసకు సార్టింగ్ మరియు కంటెంట్';

  @override
  String get imageTypePerRow => 'ప్రతి వరుసకు ఇమేజ్ రకం';

  @override
  String get externalSources => 'బాహ్య మూలాలు';

  @override
  String get qualityAndDecoding => 'నాణ్యత & డీకోడింగ్';

  @override
  String get qualityAndDecodingSubtitle =>
      'బిట్‌రేట్, రిజల్యూషన్, డీకోడింగ్, HDR మరియు Dolby Vision';

  @override
  String get skippingAndAutoplay => 'దాటవేయడం & ఆటోప్లే';

  @override
  String get advancedPlayback => 'అధునాతన ప్లేబ్యాక్';

  @override
  String get advancedPlaybackSubtitle =>
      'ప్లేయర్ రూటింగ్, ఎక్స్‌టర్నల్ ప్లేయర్లు మరియు mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'ఎక్స్‌టర్నల్ ప్లేయర్‌లో తెరవండి';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'ట్రాన్స్‌కోడ్ స్ట్రీమ్: అధిక నాణ్యత (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'ట్రాన్స్‌కోడ్ స్ట్రీమ్: మధ్యస్థ నాణ్యత (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'ట్రాన్స్‌కోడ్ స్ట్రీమ్: తక్కువ నాణ్యత (480p)';

  @override
  String get settingsAccountSubtitle =>
      'సైన్ ఇన్, PIN కోడ్, కిడ్స్ మోడ్, తల్లిదండ్రుల నియంత్రణలు మరియు సెట్టింగ్‌ల సింక్';

  @override
  String get settingsGeneralSubtitle => 'భాష, గడియారం, ఇన్‌పుట్ మరియు పనితీరు';

  @override
  String get settingsAppearanceSubtitle =>
      'నావిగేషన్, హోమ్ స్క్రీన్, లైబ్రరీలు, వివరాల పేజీ మరియు థీమ్‌లు';

  @override
  String get settingsHomeScreenSubtitle =>
      'వరుసలు, మీడియా బార్, లుక్ మరియు బాహ్య మూలాలు';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'లైబ్రరీ కనిపించే విధానం, క్రమం మరియు లైబ్రరీ పేజీలు';

  @override
  String get settingsDetailsPageSubtitle =>
      'లేఅవుట్, బటన్లు, విభాగాలు, రేటింగ్‌లు మరియు థీమ్ మ్యూజిక్';

  @override
  String get settingsPlaybackSubtitle =>
      'ప్లేయర్, నాణ్యత, ఆడియో, సబ్‌టైటిల్స్, స్కిప్పింగ్ మరియు వాచ్ పార్టీలు';

  @override
  String get settingsStorageSubtitle =>
      'డౌన్‌లోడ్‌లు, స్టోరేజ్ స్థానం మరియు ఇమేజ్ కాష్';

  @override
  String get settingsServicesSubtitle => 'Seerr మరియు అచీవ్‌మెంట్ బ్యాడ్జ్‌లు';

  @override
  String get settingsSignInSection => 'సైన్ ఇన్';

  @override
  String get settingsFamilySection => 'కుటుంబం';

  @override
  String get settingsServersSection => 'సర్వర్లు';

  @override
  String get settingsLanguageSection => 'భాష';

  @override
  String get settingsInputSection => 'ఇన్‌పుట్';

  @override
  String get settingsMotionSection => 'మోషన్';

  @override
  String get settingsContentsSection => 'కంటెంట్';

  @override
  String get settingsLooksSection => 'రూపం';

  @override
  String get settingsAudioAndSubtitlesSection => 'ఆడియో & సబ్‌టైటిల్స్';

  @override
  String get settingsSkippingAndQueueSection => 'దాటవేయడం & క్యూ';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay ప్రారంభించబడింది';

  @override
  String get settingsAdvancedSection => 'అధునాతనమైనది';

  @override
  String get settingsDecodingAndRenderingSection => 'డీకోడింగ్ & రెండరింగ్';

  @override
  String get settingsAudioStreamSection => 'ఆడియో స్ట్రీమ్';

  @override
  String get settingsAudioOutputSection => 'ఆడియో అవుట్‌పుట్';

  @override
  String get settingsPassthroughSettingsSection => 'పాస్‌త్రూ సెట్టింగ్‌లు';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr హోమ్ పేజీ వరుసలు';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'సేవ్ చేసిన కస్టమ్ హోమ్ వరుసలు';

  @override
  String get settingsRewatchSection => 'మళ్లీ చూడండి';

  @override
  String get favoritesSwitchViewSection => 'వ్యూ మార్చండి';

  @override
  String get playerSettingsSubtitle =>
      'కంట్రోల్స్, సీకింగ్, ప్లేయర్ బటన్లు మరియు ట్రిక్ ప్లే';

  @override
  String get siloPasswordChangeTitle => 'కొత్త పాస్‌వర్డ్‌ను ఎంచుకోండి';

  @override
  String get siloPasswordChangeMessage =>
      'ఈ ఖాతాకు తాత్కాలిక పాస్‌వర్డ్ ఉంది. సైన్ ఇన్ పూర్తి చేయడానికి కొత్త పాస్‌వర్డ్‌ను ఎంచుకోండి.';

  @override
  String get siloPasswordChangeNew => 'కొత్త పాస్‌వర్డ్';

  @override
  String get siloPasswordChangeConfirm => 'కొత్త పాస్‌వర్డ్‌ను నిర్ధారించండి';

  @override
  String get siloPasswordChangeSubmit => 'పాస్‌వర్డ్ మార్చండి';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'కనీసం $count అక్షరాలను ఉపయోగించండి',
      one: 'కనీసం 1 అక్షరాన్ని ఉపయోగించండి',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'ఆ పాస్‌వర్డ్ చాలా పొడవుగా ఉంది';

  @override
  String get siloPasswordChangeMismatch => 'పాస్‌వర్డ్‌లు సరిపోలడం లేదు';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'తాత్కాలిక పాస్‌వర్డ్ కంటే భిన్నమైన పాస్‌వర్డ్‌ను ఎంచుకోండి';

  @override
  String get siloPasswordChangeFailed =>
      'పాస్‌వర్డ్ మార్చడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get siloPasswordChangeUnavailable =>
      'ఈ ఖాతాకు తాత్కాలిక పాస్‌వర్డ్ ఉంది, కానీ దాన్ని ఇక్కడ మార్చడానికి ఈ సర్వర్ అనుమతించదు. Silo వెబ్ యాప్‌లో దాన్ని మార్చి, ఆపై మళ్లీ సైన్ ఇన్ చేయండి.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'మీ పాస్‌వర్డ్ మార్చబడింది. కొత్త పాస్‌వర్డ్‌తో సైన్ ఇన్ చేయండి.';

  @override
  String get siloServerRowSubtitle => 'మీ సర్వర్ నుండి';

  @override
  String get playlistSortReleaseDate => 'విడుదల తేదీ';

  @override
  String get playlistSortCriticRating => 'విమర్శకుల రేటింగ్';

  @override
  String get playlistSortRuntime => 'రన్‌టైమ్';

  @override
  String get playlistSortLastPlayed => 'చివరిగా ఆడింది';

  @override
  String get playlistSortPlayCount => 'ప్లే చేసిన సంఖ్య';

  @override
  String get playlistSortRandom => 'యాదృచ్ఛికం';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చురుకుగా ఉన్నాయి',
      one: '1 చురుకుగా ఉంది',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'యాక్టివ్ ఫిల్టర్‌లకు ఏ ట్రాక్‌లూ సరిపోలడం లేదు';

  @override
  String get librarySortPlaylistOrder => 'ప్లేలిస్ట్ క్రమం';

  @override
  String get librarySortDateAdded => 'జోడించిన తేదీ';

  @override
  String get librarySortDateEpisodeAdded => 'ఎపిసోడ్ జోడించిన తేదీ';

  @override
  String get librarySortParentalRating => 'వయోపరిమితి రేటింగ్';

  @override
  String get librarySortMyRating => 'నా రేటింగ్';

  @override
  String get librarySortAlbumArtist => 'ఆల్బమ్ ఆర్టిస్ట్';

  @override
  String get librarySortAlbum => 'ఆల్బమ్';

  @override
  String get librarySortArtist => 'ఆర్టిస్ట్';

  @override
  String get librarySortTrackNumber => 'ట్రాక్ సంఖ్య';

  @override
  String get librarySortGenre => 'శైలి';

  @override
  String get librarySortFoldersFirst => 'మొదట ఫోల్డర్లు';

  @override
  String get librarySortLength => 'నిడివి';

  @override
  String get homeScreenBackdrop => 'హోమ్ స్క్రీన్ బ్యాక్‌డ్రాప్';

  @override
  String get homeScreenBackdropFullScreen => 'పూర్తి స్క్రీన్';

  @override
  String get homeScreenBackdropCorner => 'మూల';

  @override
  String get homeScreenBackdropTop => 'పైభాగం';

  @override
  String get detailsScreenBackdrop => 'వివరాల స్క్రీన్ బ్యాక్‌డ్రాప్';

  @override
  String get shuffleBackdrops => 'బ్యాక్‌డ్రాప్‌లను షఫుల్ చేయండి';

  @override
  String get shuffleBackdropsDescription =>
      'సర్వర్ లేదా యాదృచ్ఛిక క్రమంలో బ్యాక్‌డ్రాప్‌లను చూపండి';

  @override
  String get backdropDuration => 'బ్యాక్‌డ్రాప్ వ్యవధి';

  @override
  String get detailsBackdropSize => 'బ్యాక్‌డ్రాప్ పరిమాణం';

  @override
  String get detailsBackdropFullScreen => 'పూర్తి స్క్రీన్';

  @override
  String get detailsBackdropFit => 'ఫిట్';

  @override
  String get libraryBackdrops => 'లైబ్రరీ బ్యాక్‌డ్రాప్‌లు';

  @override
  String get playbackInfoChannel => 'ఛానెల్';

  @override
  String get playbackInfoProgram => 'కార్యక్రమం';

  @override
  String get playbackInfoWhy => 'కారణం';

  @override
  String get playbackInfoServerCompatibilityCheck => 'సర్వర్ అనుకూలత తనిఖీ';

  @override
  String get playbackInfoBitrateUnavailable => 'బిట్‌రేట్ అందుబాటులో లేదు';

  @override
  String get playbackInfoQualityLimit => 'నాణ్యత పరిమితి';

  @override
  String get playbackInfoFrameRate => 'ఫ్రేమ్ రేట్';

  @override
  String get playbackInfoDelivery => 'డెలివరీ';

  @override
  String get playbackInfoFile => 'ఫైల్';

  @override
  String get playbackInfoTechnical => 'సాంకేతికం';

  @override
  String get playbackInfoDevice => 'పరికరం';

  @override
  String get playbackInfoAudioRoute => 'ఆడియో రూట్';

  @override
  String get playbackInfoSurround51 => '5.1 సరౌండ్';

  @override
  String get playbackInfoSurround71 => '7.1 సరౌండ్';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count ఛానెల్‌లు';
  }

  @override
  String get playbackInfoBurnedIn => 'సర్వర్ ద్వారా బర్న్-ఇన్ చేయబడింది';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (అసలుది $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source నుండి మార్చబడింది)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source నుండి మార్చబడింది)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'అసలు ఫైల్ ఉన్నది ఉన్నట్లుగా ప్లే అవుతోంది.';

  @override
  String get playbackInfoNoteDirectStream =>
      'సర్వర్ ఈ ఫైల్‌ను మార్చకుండానే రీప్యాకేజీ చేస్తోంది.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'సర్వర్ ఈ ఛానెల్‌ను మార్చకుండానే నేరుగా పంపుతోంది.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'స్ట్రీమ్ హెడర్';

  @override
  String get playbackInfoRateSourceMeasured => 'కొలిచినది';

  @override
  String get playbackInfoRateSourceServer => 'సర్వర్';

  @override
  String get playbackInfoServerFrameRate => 'సర్వర్ ఫ్రేమ్ రేట్';

  @override
  String get playbackInfoScan => 'స్కాన్';

  @override
  String get playbackInfoProgressive => 'ప్రోగ్రెసివ్';

  @override
  String get playbackInfoInterlaced => 'ఇంటర్‌లేస్డ్';

  @override
  String get playbackInfoRepeatedFields => 'టెలిసైన్డ్ (పునరావృత ఫీల్డ్‌లు)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI అవుట్‌పుట్';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'రేట్ సవరణలు';

  @override
  String get playbackInfoAudioOutput => 'అవుట్‌పుట్';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'పాస్‌త్రూ ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'డీకోడ్ చేయబడింది ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'ఈ పరికరంలో ప్లే అయ్యేలా సర్వర్ వీడియోను మారుస్తోంది.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'ఈ పరికరంలో ప్లే అయ్యేలా సర్వర్ ఆడియోను మారుస్తోంది.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'ఈ పరికరంలో ప్లే అయ్యేలా సర్వర్ వీడియో, ఆడియో రెండింటినీ మారుస్తోంది.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'ఈ పరికరంలో ప్లే అయ్యేలా సర్వర్ ఈ ఫైల్‌ను మారుస్తోంది.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'స్ట్రీమింగ్ పరిమితిలోపు ఉండేందుకు సర్వర్ వీడియోను మారుస్తోంది.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'స్ట్రీమింగ్ పరిమితిలోపు ఉండేందుకు సర్వర్ ఆడియోను మారుస్తోంది.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'స్ట్రీమింగ్ పరిమితిలోపు ఉండేందుకు సర్వర్ వీడియో మరియు ఆడియోను మారుస్తోంది.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'స్ట్రీమింగ్ పరిమితిలోపు ఉండేందుకు సర్వర్ ఈ ఫైల్‌ను మారుస్తోంది.';

  @override
  String get playbackInfoNoteOffline => 'డౌన్‌లోడ్ చేసిన కాపీ ప్లే అవుతోంది.';

  @override
  String get playbackInfoWhyForced =>
      'సెట్టింగ్‌లలో ట్రాన్స్‌కోడింగ్ తప్పనిసరిగా ఉంది';

  @override
  String get playbackInfoWhyBitrate =>
      'బిట్‌రేట్ స్ట్రీమింగ్ పరిమితి కంటే ఎక్కువగా ఉంది';

  @override
  String get playbackInfoWhyContainer => 'ఈ పరికరంలో ఈ ఫైల్ రకం ప్లే కాదు';

  @override
  String get playbackInfoWhyVideo => 'ఈ పరికరంలో ఈ వీడియో ఫార్మాట్ ప్లే కాదు';

  @override
  String get playbackInfoWhyHdr => 'ఈ పరికరంలో ఈ HDR ఫార్మాట్ ప్రదర్శించబడదు';

  @override
  String get playbackInfoWhyAudio => 'ఈ పరికరంలో ఈ ఆడియో ఫార్మాట్ ప్లే కాదు';

  @override
  String get playbackInfoWhySubtitles =>
      'సబ్‌టైటిల్స్ నేరుగా వీడియోలో జోడించబడుతున్నాయి';

  @override
  String get playbackInfoWhyOther =>
      'ఈ ఫైల్‌ను నేరుగా ప్లే చేయడం సాధ్యం కాలేదు';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate, $limit స్ట్రీమింగ్ పరిమితి కంటే ఎక్కువగా ఉంది';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'ఈ పరికరంలో $container ఫైళ్లు తెరుచుకోవు';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'ఈ పరికరంలో $codec వీడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'ఈ స్ట్రీమ్ $codec ప్రొఫైల్‌ను సర్వర్ ధృవీకరించలేకపోయింది.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'ఈ పరికరంలో $codec $profile వీడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'ఈ పరికరంలో $codec లెవెల్ $level వీడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'ఈ పరికరంలో $bits-బిట్ వీడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'ఈ పరికరంలో $resolution వీడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'ఈ పరికరంలో $fps FPS వీడియో ప్లే కాదు';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'ఈ పరికరంలో ఇంటర్‌లేస్డ్ వీడియో ప్లే కాదు';

  @override
  String get playbackInfoWhyAnamorphic =>
      'ఈ పరికరంలో అనామార్ఫిక్ వీడియో ప్లే కాదు';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'ఈ పరికరంలో $range ప్రదర్శించబడదు';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'ఈ పరికరంలో $format ఆడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'ఈ పరికరంలో $fullFormat ప్లే కాదు';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'ఈ పరికరంలో $channels ఆడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'ఈ పరికరంలో $rate kHz ఆడియో ప్లే కాదు';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'ఈ పరికరంలో $bits-బిట్ ఆడియో ప్లే కాదు';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'ఆడియో ట్రాక్ వేరే ఫైల్‌లో ఉంది';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'ఈ పరికరం మొదటి ఆడియో ట్రాక్‌ను మాత్రమే ప్లే చేయగలదు';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format సబ్‌టైటిల్స్ వీడియోలో బర్న్ చేయబడుతున్నాయి';
  }

  @override
  String get playbackInfoDroppedFrames => 'వదిలివేసిన ఫ్రేమ్‌లు';

  @override
  String get playFromServer => 'సర్వర్ నుండి ప్లే చేయండి';

  @override
  String get settingsApplePlayerUi => 'వీడియో ప్లేయర్';

  @override
  String get settingsApplePlayerUiStandard => 'సాధారణం';

  @override
  String get settingsApplePlayerUiNative => 'నేటివ్ Apple స్టైల్';

  @override
  String get playerTransportPosition => 'ప్లే బటన్‌లు';

  @override
  String get playerTransportPositionDescription =>
      'ప్లే, స్కిప్ మరియు సీక్ బటన్‌లను వీడియో మధ్యలో లేదా దిగువ బార్‌లో చూపించండి';

  @override
  String get playerTransportOnScreen => 'స్క్రీన్‌పై';

  @override
  String get playerTransportDocked => 'దిగువన అమర్చినది';

  @override
  String get incompleteRecording => 'అసంపూర్ణం';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expectedలో $recorded నిమి';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'పూర్తి ప్రసారం షెడ్యూల్ అయింది ($dateTime)';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'పూర్తి కాపీ రికార్డ్ అయింది ($dateTime)';
  }

  @override
  String get noCompleteShowingFound => 'పూర్తి ప్రసారం ఏదీ కనుగొనబడలేదు';

  @override
  String get keepAsComplete => 'పూర్తయినట్లుగా ఉంచండి';

  @override
  String get keptAsComplete => 'పూర్తయినట్లు గుర్తించబడింది';

  @override
  String get unableToKeepAsComplete => 'పూర్తయినట్లు గుర్తించడం కుదరలేదు';

  @override
  String recordPromptTitle(String name) {
    return '$name రికార్డ్ చేయండి';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'ఈ ప్రసారం $minutes నిమిషాల క్రితం ప్రారంభమైంది, కాబట్టి రికార్డింగ్‌లో ప్రారంభ భాగం రాదు.',
      one: 'ఈ ప్రసారం 1 నిమిషం క్రితం ప్రారంభమైంది, కాబట్టి రికార్డింగ్‌లో ప్రారంభ భాగం రాదు.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'పూర్తి రికార్డింగ్ కోసం తర్వాతి ప్రసారాన్ని కూడా రికార్డ్ చేయాలా?';

  @override
  String get recordPromptSearchLater =>
      'పూర్తి రికార్డింగ్ కోసం తర్వాతి ప్రసారం కనిపించిన వెంటనే దాన్ని కూడా ఆటోమేటిక్‌గా రికార్డ్ చేయాలా?';

  @override
  String get recordPromptNow => 'ఇప్పుడు';

  @override
  String get recordPromptLater => 'రాబోయే ప్రసారం';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes నిమి. ఇప్పటికే ప్రసారమయ్యాయి',
      one: '1 నిమి. ఇప్పటికే ప్రసారమైంది',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'టైటిల్ మరియు వివరణ ఆధారంగా మాత్రమే సరిపోలింది. ఇది అదే కార్యక్రమమా అని నిర్ధారించుకోండి.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'వివరణలు భిన్నంగా ఉన్నాయి, కాబట్టి ఇది వేరే కార్యక్రమం కావచ్చు.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'అదే ఎపిసోడ్ (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled =>
      'ఇప్పటికే రికార్డింగ్ సెట్ చేయబడింది';

  @override
  String get recordPromptTomorrow => 'రేపు';

  @override
  String get recordNowOnly => 'ఇప్పుడు మాత్రమే రికార్డ్ చేయండి';

  @override
  String recordNowAnd(String when) {
    return 'ఇప్పుడు మరియు $when రికార్డ్ చేయండి';
  }

  @override
  String get recordNowAndLater =>
      'ఇప్పుడు మరియు తదుపరి ప్రసారాన్ని రికార్డ్ చేయండి';

  @override
  String recordOnlyLater(String when) {
    return '$when మాత్రమే రికార్డ్ చేయండి';
  }

  @override
  String get recordLaterShowingOnly =>
      'తదుపరి ప్రసారాన్ని మాత్రమే రికార్డ్ చేయండి';

  @override
  String get laterShowingOnlyRequested => 'రాబోయే ప్రసారం రికార్డ్ అవుతుంది.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'రాబోయే ప్రసారాన్ని అభ్యర్థించడం సాధ్యం కాలేదు, కాబట్టి ఏదీ రికార్డ్ కాదు.';

  @override
  String get laterShowingRequested =>
      'రికార్డింగ్ మొదలైంది. తదుపరి ప్రసారం కూడా రికార్డ్ అవుతుంది.';

  @override
  String get unableToRequestLaterShowing =>
      'రికార్డింగ్ మొదలైంది, కానీ తదుపరి ప్రసారాన్ని అభ్యర్థించడం సాధ్యం కాలేదు.';

  @override
  String get siloCodeSignIn => 'కోడ్‌తో సైన్ ఇన్ చేయండి';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'మీ ఫోన్‌తో QR కోడ్‌ను స్కాన్ చేయండి లేదా సైన్ ఇన్ చేసిన ఏదైనా డివైజ్‌లో $addressకి వెళ్లి ఈ కోడ్‌ను నమోదు చేయండి:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'మీరు సైన్ ఇన్ చేసి ఉన్న డివైజ్‌లో Siloలో ఈ కోడ్‌ను నమోదు చేయండి:';

  @override
  String get siloCodeSignInOpened =>
      'కోడ్ గుర్తించబడింది. మీ మరో డివైజ్‌లో సైన్ ఇన్‌ను ఆమోదించండి.';

  @override
  String get siloCodeSignInDenied => 'ఈ సైన్ ఇన్ తిరస్కరించబడింది.';

  @override
  String get siloCodeSignInNewCode => 'కొత్త కోడ్ పొందండి';

  @override
  String get siloCodeSignInOff =>
      'ఈ సర్వర్‌లో కోడ్‌తో సైన్ ఇన్ చేయడం ఆఫ్‌లో ఉంది.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'ఈ ఖాతాకు తాత్కాలిక పాస్‌వర్డ్ ఉంది. దాన్ని మార్చడానికి ఒకసారి పాస్‌వర్డ్‌తో సైన్ ఇన్ చేయండి.';

  @override
  String get siloApproveSignIn => 'సైన్ ఇన్‌ను ఆమోదించండి';

  @override
  String get siloApproveSignInHint => 'మరో డివైజ్‌లో కనిపిస్తున్న కోడ్';

  @override
  String get siloApproveSignInApprove => 'ఆమోదించండి';

  @override
  String get siloApproveSignInDone =>
      'ఆమోదించబడింది. మరో డివైజ్ సైన్ ఇన్ అవుతోంది.';

  @override
  String get siloApproveSignInNoRequest =>
      'ఆ కోడ్‌తో ఏ సైన్ ఇన్ అభ్యర్థనా వేచి లేదు. కోడ్‌ను సరిచూడండి లేదా మరో డివైజ్‌లో కొత్త కోడ్ పొందండి.';

  @override
  String get siloNativeOfferTitle => 'నేరుగా Siloకి కనెక్ట్ అవ్వాలా?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'ఈ అడ్రస్ $serverNameకు చెందిన Jellyfin-అనుకూల సేవ. Moonfin నేరుగా $address వద్ద Siloకి కనెక్ట్ అయ్యి, Silo స్వంత ఫీచర్లను అందిస్తుంది.';
  }

  @override
  String get siloNativeOfferUse => 'Siloని ఉపయోగించండి';

  @override
  String get siloNativeOfferKeep => 'Jellyfin అలాగే ఉంచండి';

  @override
  String get siloAppUpdateRequired =>
      'ఈ Silo సర్వర్‌కు Moonfin కొత్త వెర్షన్ అవసరం. దీన్ని ఉపయోగించడానికి Moonfinను అప్‌డేట్ చేయండి.';

  @override
  String get siloServerUpdateRequired =>
      'ఈ Moonfin వెర్షన్‌కు ఈ Silo సర్వర్ చాలా పాతది. దీన్ని ఉపయోగించడానికి Siloను అప్‌డేట్ చేయండి.';

  @override
  String get siloTooManyAttempts =>
      'చాలా సార్లు ప్రయత్నించారు. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'చాలా ఎక్కువ ప్రయత్నాలు జరిగాయి. $wait తర్వాత మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String get siloServerBusy =>
      'సర్వర్ బిజీగా ఉంది లేదా ఇంకా ప్రారంభమవుతోంది. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String siloServerBusyWait(String wait) {
    return 'సర్వర్ బిజీగా ఉంది లేదా ఇంకా ప్రారంభమవుతోంది. $wait తర్వాత మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సెకన్లు',
      one: '1 సెకను',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నిమిషాలు',
      one: '1 నిమిషం',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'ఈ Silo సర్వర్‌లో ప్లేబ్యాక్ అందుబాటులో లేదు.';

  @override
  String get siloPlaybackUpdateRequired =>
      'ప్లే చేయడానికి ఈ Silo సర్వర్‌కు Moonfin కొత్త వెర్షన్ అవసరం.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo సర్వర్‌లో ప్లేబ్యాక్ ఆపివేయబడింది.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo సర్వర్‌లో ప్లేబ్యాక్ ఆపివేయబడింది.';

  @override
  String siloPinTitle(String name) {
    return '$name కోసం PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'అన్‌లాక్ చేయండి';

  @override
  String get siloPinRemember => 'ఈ పరికరంలో PIN గుర్తుంచుకోండి';

  @override
  String get siloPinWrong => 'ఆ PIN సరైనది కాదు.';

  @override
  String get siloPinLocked =>
      'చాలా సార్లు తప్పు PIN నమోదు చేశారు. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String siloPinLockedWait(String wait) {
    return 'చాలా సార్లు తప్పు PIN నమోదు చేశారు. $wait తర్వాత మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String get siloPinFailed => 'PIN తనిఖీ చేయలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ట్రైలర్లు',
      one: '1 ట్రైలర్',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'ట్రైలర్ $number';
  }

  @override
  String get subtitled => 'సబ్‌టైటిల్స్‌తో';

  @override
  String get rommAccount => 'RomM ఖాతా';

  @override
  String get rommAccountIntro =>
      'మీ సొంత RomM లైబ్రరీ నుంచి ఆడటానికి మరియు మీ సేవ్‌లను RomMలోనే ఉంచుకోవడానికి మీ RomM ఖాతాను లింక్ చేయండి.';

  @override
  String get rommLinkAccount => 'RomM ఖాతాను లింక్ చేయండి';

  @override
  String get rommLinkInstructions =>
      'మీ ఖాతాను లింక్ చేయడానికి RomMలో సైన్ ఇన్ చేసి, ఈ కోడ్‌ను నమోదు చేయండి.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'మీ ఫోన్‌తో QR కోడ్‌ను స్కాన్ చేయండి లేదా $urlకు వెళ్లండి';
  }

  @override
  String get rommOpen => 'RomM తెరవండి';

  @override
  String get rommWaitingForApproval =>
      'మీరు RomMలో కోడ్‌ను ఆమోదించే వరకు వేచి ఉంది...';

  @override
  String rommLinkedAs(String username) {
    return '$usernameగా లింక్ అయింది';
  }

  @override
  String get rommLinked => 'మీ RomM ఖాతా లింక్ అయింది.';

  @override
  String get rommUnlinkNote =>
      'అన్‌లింక్ చేస్తే Moonfin మీ RomM కీని వాడటం ఆపేస్తుంది. అక్కడి మీ API టోకెన్ల నుంచి మీరు తొలగించే వరకు ఆ కీ RomMలోనే ఉంటుంది.';

  @override
  String get rommUnlink => 'అన్‌లింక్ చేయండి';

  @override
  String get rommLinkExpired =>
      'ఆమోదించకముందే కోడ్ గడువు ముగిసింది. కొత్త కోడ్ కోసం మళ్లీ లింక్ చేయండి.';

  @override
  String get rommLinkDenied => 'RomMలో లింక్ అభ్యర్థన తిరస్కరించబడింది.';

  @override
  String get rommUnreachable =>
      'Moonfin, RomMకు కనెక్ట్ కాలేకపోయింది. కాసేపట్లో మళ్లీ ప్రయత్నించండి.';

  @override
  String get rommNotAvailable => 'ఈ సర్వర్‌లో RomM లైబ్రరీ లేదు.';

  @override
  String get rommAccountLoadFailed => 'మీ RomM ఖాతాను లోడ్ చేయలేకపోయాం.';

  @override
  String get reviews => 'సమీక్షలు';

  @override
  String get detailSectionReviews => 'సమీక్షలు';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సమీక్షలు',
      one: '1 సమీక్ష',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDBలో చదవండి';

  @override
  String get addServerButtonSubtitle =>
      'చిరునామా ద్వారా, లేదా Plex లేదా Emby Connect ఖాతాతో';

  @override
  String get addServerChooseHow =>
      'మీరు ఎలా కనెక్ట్ కావాలనుకుంటున్నారో ఎంచుకోండి.';

  @override
  String get addServerAddressChoice =>
      'మీ నెట్‌వర్క్‌లో లేదా ఆన్‌లైన్‌లో ఉన్న Jellyfin, Emby లేదా Silo';

  @override
  String get addServerPlexChoice =>
      'దాని సర్వర్లను కనుగొనడానికి మీ Plex ఖాతాను ఉపయోగించండి';

  @override
  String get addServerAddressHelp =>
      'బ్రౌజర్‌లో మీరు తెరిచే అదే చిరునామా, పోర్ట్‌తో సహా.';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby మరియు Siloతో పనిచేస్తుంది. Plex అడ్రస్ ఇస్తే Plex సైన్ ఇన్ తెరుచుకుంటుంది.';

  @override
  String addServerChecking(String address) {
    return '$addressని తనిఖీ చేస్తోంది';
  }

  @override
  String get addServerUnreachableDetail =>
      'చిరునామా, పోర్ట్‌ను తనిఖీ చేసి, సర్వర్ రన్ అవుతోందో లేదో చూడండి.';

  @override
  String get addServerFound => 'సర్వర్ కనుగొనబడింది';

  @override
  String get addServerFoundNote =>
      'ఎవరు సైన్ ఇన్ చేస్తున్నారో ఎంచుకోవడానికి కొనసాగండి.';

  @override
  String get addServerUseDifferentAddress => 'వేరే చిరునామాను ఉపయోగించండి';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆర్టిస్టులు',
      one: '1 ఆర్టిస్ట్',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పాటలు',
      one: '1 పాట',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ప్లేలిస్ట్‌లు',
      one: '1 ప్లేలిస్ట్',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సార్లు ప్లే',
      one: '1 సారి ప్లే',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'అందరు ఆర్టిస్టులు';

  @override
  String get libraryZToA => 'Z నుండి A వరకు';

  @override
  String get musicSortYear => 'సంవత్సరం';

  @override
  String get musicFilter => 'ఫిల్టర్';

  @override
  String get musicGenreFilterTitle => 'శైలి ఆధారంగా ఫిల్టర్ చేయండి';

  @override
  String get openAlbum => 'ఆల్బమ్ తెరవండి';

  @override
  String get openPlaylist => 'ప్లేలిస్ట్ తెరవండి';

  @override
  String get allSongsAToZ => 'అన్ని పాటలు A నుండి Z';

  @override
  String get musicMix => 'మిక్స్';

  @override
  String get musicMixEverything => 'అన్నీ';

  @override
  String get musicMixEverythingSubtitle => 'రాండమ్‌గా 300 పాటలు';

  @override
  String get mostPlayed => 'ఎక్కువగా ప్లే చేసినవి';

  @override
  String get musicMixMostPlayedSubtitle => 'మీ టాప్ 100';

  @override
  String get musicMixFreshArrivals => 'కొత్తగా వచ్చినవి';

  @override
  String get musicMixFreshArrivalsSubtitle => 'తాజా 100 పాటలు';

  @override
  String get musicMixRediscover => 'మళ్లీ వినండి';

  @override
  String get musicMixRediscoverSubtitle => 'ఈ మధ్య ప్లే చేయని మీకు ఇష్టమైనవి';

  @override
  String get musicSortMostAlbums => 'ఎక్కువ ఆల్బమ్‌లు';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$totalలో $indexవ పుస్తకం';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఇష్టమైనవి',
      one: '1 ఇష్టమైనది',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z నుండి A వరకు';

  @override
  String get bookSortMostTitles => 'ఎక్కువ టైటిళ్లు';

  @override
  String get bookSurpriseMe => 'ఆశ్చర్యపరచండి';

  @override
  String get bookShuffleAudiobooks => 'ఆడియోబుక్‌లను షఫుల్ చేయండి';

  @override
  String get bookStartReading => 'చదవడం ప్రారంభించండి';

  @override
  String get bookOtherBooks => 'ఇతర పుస్తకాలు';

  @override
  String get bookDiscoverSearchBooks => 'Open Libraryలో వెతకండి';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVoxలో వెతకండి';

  @override
  String get bookDiscoverFeatured => 'ఫీచర్ చేసినది';

  @override
  String get bookReaderControlsAutoHide => 'కంట్రోల్స్ ఆటోమేటిక్‌గా దాగుతాయి';

  @override
  String get bookReaderControlsStayVisible => 'కంట్రోల్స్ కనిపిస్తూనే ఉంటాయి';

  @override
  String get settingsLivePreview => 'లైవ్ ప్రివ్యూ';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen ప్రివ్యూలో కనిపిస్తుంది';
  }

  @override
  String get settingsPreviewNotShown => 'ప్రివ్యూలో కనిపించదు';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'ఆల్బమ్‌లు, కళాకారులు మరియు ఆడియో ప్లేలిస్ట్‌లు అన్నీ ఆఫ్‌లో ఉన్నాయి. ఒకదాన్ని చూపించడానికి \'వరుసలు\'కు వెళ్లి, $disabled కింద ఉన్న $groupను తెరిచి, ఆన్ చేయండి.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'హోమ్‌లో ఆల్బమ్‌లు, కళాకారులు లేదా ఆడియో ప్లేలిస్ట్‌లను చూడాలంటే, ముందుగా $setting ఆన్ చేయండి. ఆ తర్వాత \'వరుసలు\'కు వెళ్లి, $disabled కింద ఉన్న $groupను తెరిచి, ఏదైనా ఒకదాన్ని ఆన్ చేయండి.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'కలెక్షన్ల వరుస ఆఫ్‌లో ఉంది. దాన్ని చూపించడానికి, వరుసలు విభాగానికి వెళ్లి, $disabled కింద $group తెరిచి, ఆన్ చేయండి.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'హోమ్‌లో కలెక్షన్ల వరుసను చూడాలంటే, ముందుగా $setting ఆన్ చేయండి. తర్వాత వరుసలు విభాగానికి వెళ్లి, $disabled కింద $group తెరిచి, దాన్ని ఆన్ చేయండి.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'కిడ్స్ మోడ్ ఈ వరుసలను హోమ్‌లో చూపించదు, కాబట్టి ఈ సెట్టింగ్‌లతో మార్పు ఉండదు.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'వరుసలు విభాగంలో, $disabled కింద ఉన్న ఒక వరుసను ఆన్ చేయండి';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting ఆన్ చేసి, ఆపై వరుసలు విభాగంలో ఒక వరుసను ఆన్ చేయండి';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'కిడ్స్ మోడ్ దీనిని హోమ్‌లో చూపించదు';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'చూపించడానికి సంగీతం లేదు, కాబట్టి హోమ్‌లో ఈ వరుసలు కనిపించవు.';

  @override
  String get settingsPreviewRowsEmpty =>
      'ఈ వరుసల్లో చూపించడానికి ఏమీ లేదు, అందుకే హోమ్ వీటిని చూపించదు.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'చూపించడానికి కలెక్షన్లు లేవు, కాబట్టి హోమ్‌లో ఈ వరుస కనిపించదు.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'ఇది వరుసలు విభాగంలో జోడించిన ఒకే కలెక్షన్ వరుసలను మాత్రమే మారుస్తుంది. కలెక్షన్ల వరుస అలాగే ఉంటుంది.';

  @override
  String get settingsPreviewSaved => 'సేవ్ చేయబడింది';

  @override
  String get smartSearch => 'స్మార్ట్ శోధన';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerrలో స్మార్ట్ శోధన';
  }

  @override
  String get calendar => 'క్యాలెండర్';

  @override
  String get showCalendarButton => 'క్యాలెండర్ బటన్‌ను చూపండి';

  @override
  String get showCalendarButtonSubtitle =>
      'నావిగేషన్ బార్‌లో రాబోయే ఎపిసోడ్లు, సినిమాల క్యాలెండర్‌ను చూపండి';

  @override
  String get calendarFullCalendar => 'పూర్తి క్యాలెండర్';

  @override
  String get calendarUpcoming => 'రాబోయేవి';

  @override
  String get calendarRecentlyAired => 'ఇటీవల ప్రసారమైనవి';

  @override
  String get calendarRemindMe => 'నాకు గుర్తు చేయండి';

  @override
  String get calendarReminderSet => 'రిమైండర్ సెట్ అయింది';

  @override
  String get calendarReminderFailed => 'రిమైండర్ సేవ్ చేయలేకపోయాం';

  @override
  String get calendarReadyToWatch => 'చూడటానికి సిద్ధం';

  @override
  String get calendarComingUpThisWeek => 'ఈ వారం రాబోయేవి';

  @override
  String get calendarNothingUpcoming => 'రాబోయేవి ఏవీ లేవు';

  @override
  String get calendarNothingRecent => 'ఇటీవల ఏవీ ప్రసారం కాలేదు';

  @override
  String get calendarEmptyDay => 'ఈ రోజు ఏవీ లేవు';

  @override
  String get calendarStartsIn => 'మొదలవడానికి';

  @override
  String get calendarUnitDays => 'రోజులు';

  @override
  String get calendarUnitHours => 'గం';

  @override
  String get calendarUnitMinutes => 'నిమి';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $timeకి';
  }

  @override
  String get calendarAllDay => 'రోజంతా';

  @override
  String get calendarBadgeSeriesPremiere => 'సిరీస్ ప్రీమియర్';

  @override
  String get calendarBadgeSeasonPremiere => 'కొత్త సీజన్';

  @override
  String get calendarBadgeSeasonFinale => 'ఫినాలే';

  @override
  String get calendarBadgeMidseasonFinale => 'మిడ్‌సీజన్ ఫినాలే';

  @override
  String get calendarBadgeSeriesFinale => 'సిరీస్ ఫినాలే';

  @override
  String get calendarBadgeNew => 'కొత్తది';

  @override
  String get calendarStatusInLibrary => 'లైబ్రరీలో ఉంది';

  @override
  String get calendarNotMonitored => 'మానిటర్‌లో లేదు';

  @override
  String get calendarMovieDetails => 'సినిమా వివరాలు';

  @override
  String get calendarProblemAdminsOnly =>
      'ఈ సర్వర్‌లో క్యాలెండర్ అడ్మిన్‌లకు మాత్రమే అందుబాటులో ఉంది.';

  @override
  String get calendarProblemNeedsSeerr =>
      'క్యాలెండర్ లోడ్ అవ్వాలంటే అడ్మిన్ ముందుగా Moonfinలో Seerrకు సైన్ ఇన్ చేయాలి.';

  @override
  String get calendarProblemNotConfigured =>
      'ఇంకా ఏ Sonarr లేదా Radarr సర్వర్ లింక్ కాలేదు.';

  @override
  String get calendarProblemFailed => 'క్యాలెండర్‌ను లోడ్ చేయడం సాధ్యం కాలేదు.';

  @override
  String get calendarSettingsSubtitle =>
      'క్యాలెండర్ కోసం స్టైల్, ఫిల్టర్‌లు మరియు చర్యలు';

  @override
  String get calendarSettingsView => 'చూడండి';

  @override
  String get calendarSettingsStyle => 'క్యాలెండర్ స్టైల్';

  @override
  String get calendarSettingsStyleDescription =>
      'క్యాలెండర్ బటన్ తెరిచే వీక్షణ. రెండింటిలోనూ పూర్తి నెల ఒక బటన్ దూరంలోనే ఉంటుంది.';

  @override
  String get calendarSettingsStyleAgenda => 'ఎజెండా';

  @override
  String get calendarSettingsStyleCountdown => 'కౌంట్‌డౌన్';

  @override
  String get calendarSettingsWeekStart => 'వారం ప్రారంభమయ్యే రోజు';

  @override
  String get calendarSettingsWhatShows => 'కనిపించేవి';

  @override
  String get calendarSettingsScope => 'చూపించేవి';

  @override
  String get calendarSettingsScopeDescription =>
      'నా షోలు మీరు ఇష్టపడిన లేదా చూడటం ప్రారంభించిన సిరీస్‌లను మాత్రమే ఉంచుతుంది';

  @override
  String get calendarSettingsScopeEverything => 'అన్నీ';

  @override
  String get calendarSettingsScopeMyShows => 'నా షోలు';

  @override
  String get calendarSettingsUnmonitored => 'మానిటర్ చేయని వాటిని చేర్చండి';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr మరియు Radarr డౌన్‌లోడ్ చేయడానికి సెట్ చేయని ఎపిసోడ్లు మరియు సినిమాలను కూడా చూపిస్తుంది';

  @override
  String get calendarSettingsSpecials => 'ప్రత్యేకతలు';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'సీజన్ 0 ఎపిసోడ్లు, ఎక్స్‌ట్రాలు, హాలిడే స్పెషల్స్ వంటివి';

  @override
  String get calendarSettingsBadges => 'ప్రీమియర్ మరియు ఫినాలే ట్యాగ్‌లు';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'ప్రీమియర్లు, ఫినాలేలు మరియు కొత్త సీజన్లను గుర్తించండి';

  @override
  String get calendarSettingsColorBy => 'రంగు ఆధారం';

  @override
  String get calendarSettingsColorByDescription =>
      'రకం ద్వారా ఎపిసోడ్లు మరియు సినిమాలను వేరుగా చూడవచ్చు. స్థితి ద్వారా మీ లైబ్రరీలో ఉన్నవి, రాబోయేవి లేదా లేనివి కనిపిస్తాయి.';

  @override
  String get calendarSettingsColorByType => 'టైప్ చేయండి';

  @override
  String get calendarSettingsImageType => 'కార్డ్ చిత్రం';

  @override
  String get calendarSettingsImageTypeDescription =>
      'కౌంట్‌డౌన్ వరుసలలో కనిపించే ఆర్ట్‌వర్క్';

  @override
  String get calendarSettingsSpoilerSafe => 'స్పాయిలర్లు లేకుండా';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'మీరు ఇంకా పూర్తిగా చూడని షోల ఎపిసోడ్ శీర్షికలు మరియు స్టిల్స్‌ను దాచండి';

  @override
  String get calendarSettingsActions => 'చర్యలు';

  @override
  String get calendarSettingsSelectAction => 'అంశాన్ని ఎంచుకున్నప్పుడు';

  @override
  String get calendarSettingsSelectActionDescription =>
      'మీ లైబ్రరీలో ఇప్పటికే ఉన్న దానిపై OK లేదా ట్యాప్ చేసినప్పుడు జరిగేది';

  @override
  String get calendarSettingsSelectDetails => 'వివరాలు తెరవండి';

  @override
  String get calendarSettingsSelectPlay => 'లైబ్రరీలో ఉంటే ప్లే చేయండి';

  @override
  String get calendarSettingsRequestButton => 'అభ్యర్థన బటన్';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'అందుబాటులో లేని సినిమాలు మరియు సీజన్లపై Seerr అభ్యర్థన బటన్‌ను చూపించండి';

  @override
  String get calendarSettingsReminders => 'రిమైండర్‌లు';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'ఏదైనా టైటిల్ మీ లైబ్రరీలోకి వచ్చినప్పుడు నోటిఫికేషన్ పంపే \'నాకు గుర్తు చేయండి\' బటన్‌ను చూపించండి';

  @override
  String get calendarRowSeeAll => '\'అన్నీ చూడండి\' కార్డ్';

  @override
  String get calendarRowSeeAllSubtitle =>
      'రాబోయే వరుసల చివర క్యాలెండర్‌ను తెరిచే కార్డ్‌ను చూపించండి';

  @override
  String get showNextAirDate => 'చివరలో తదుపరి ప్రసార తేదీ';

  @override
  String get showNextAirDateSubtitle =>
      'తదుపరి ఎపిసోడ్ ఇంకా మీ లైబ్రరీలో లేకపోతే, అది ఎప్పుడు ప్రసారమవుతుందో ఎపిసోడ్ ముగింపు కార్డ్ చెబుతుంది';

  @override
  String get afterHoursTitle => 'ఆఫ్టర్ అవర్స్';

  @override
  String get afterHoursUnlocked => 'ఆఫ్టర్ అవర్స్ అన్‌లాక్ అయింది';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మరో $count సార్లు నొక్కాలి',
      one: 'మరో 1 సారి నొక్కాలి',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మరో $count సార్లు ట్యాప్ చేయాలి',
      one: 'మరో 1 సారి ట్యాప్ చేయాలి',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'ప్లే చేయండి';

  @override
  String get afterHoursLeaderboards => 'లీడర్‌బోర్డ్‌లు';

  @override
  String get afterHoursTop3 => 'టాప్ 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server నుండి స్కోర్లు';
  }

  @override
  String get afterHoursScoresOnDevice => 'ఈ పరికరంలోని స్కోర్లు';

  @override
  String get afterHoursGameOver => 'గేమ్ ముగిసింది';

  @override
  String afterHoursNewRank(int rank) {
    return 'బోర్డులో కొత్త #$rank స్థానం';
  }

  @override
  String get afterHoursPlayAgain => 'మళ్లీ ఆడండి';

  @override
  String get afterHoursBackToArcade => 'ఆర్కేడ్‌కు తిరిగి వెళ్లండి';

  @override
  String get afterHoursArcade => 'ఆర్కేడ్';

  @override
  String get afterHoursLandscapeNote =>
      'ఆడుతున్నప్పుడు ల్యాండ్‌స్కేప్‌లోకి తిరుగుతుంది';

  @override
  String get afterHoursTouch => 'టచ్';

  @override
  String get afterHoursNewTag => 'కొత్తది';

  @override
  String get afterHoursNoScores => 'ఇంకా స్కోర్లు లేవు';

  @override
  String get afterHoursPerfect => 'పర్ఫెక్ట్';

  @override
  String get afterHoursBoxSet => 'బాక్స్ సెట్';

  @override
  String get afterHoursBufferRun => 'బఫర్ రన్';

  @override
  String get afterHoursBufferRunGenre => 'గ్రావిటీ ఫ్లిప్‌తో అంతులేని రన్నర్';

  @override
  String get afterHoursBufferRunPitch =>
      'లోడింగ్ స్క్రీన్‌లోని రన్నర్‌కు ఎట్టకేలకు వెళ్లడానికి ఓ చోటు దొరికింది. డబుల్ జంప్ చేస్తే గ్రావిటీ దాన్ని సీలింగ్‌పైకి తిప్పుతుంది.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK దూకుతుంది, గాలిలో మళ్లీ నొక్కితే తలకిందులు. కింద స్లైడ్. సీలింగ్‌లో పై, కింద మారతాయి.';

  @override
  String get afterHoursBufferRunTouch =>
      'దూకడానికి ట్యాప్, గాలిలో మళ్లీ ట్యాప్ చేస్తే ఫ్లిప్. స్లైడ్‌కు మీ వైపు స్వైప్.';

  @override
  String get afterHoursFastForward => 'ఫాస్ట్ ఫార్వర్డ్';

  @override
  String get afterHoursFastForwardGenre => 'మూడు లేన్ల రన్నర్';

  @override
  String get afterHoursFastForwardPitch =>
      'మూడు లాబీ వరుసల్లో వేగవంతమైన పరుగు. చిన్న అడ్డంకులను దూకేయండి, కానీ పాప్‌కార్న్ బండ్లు ఎవరి కోసమూ తప్పుకోవని గుర్తుంచుకోండి.';

  @override
  String get afterHoursFastForwardRemote =>
      'పైకి, కిందకు నొక్కితే లేన్ మారుతుంది. OK నొక్కితే దూకుతుంది.';

  @override
  String get afterHoursFastForwardTouch =>
      'లేన్ మారడానికి పైకి లేదా కిందికి స్వైప్. దూకడానికి ట్యాప్ చేయండి.';

  @override
  String get afterHoursCableCrawl => 'కేబుల్ క్రాల్';

  @override
  String get afterHoursCableCrawlGenre => 'గ్రిడ్ క్రాలర్';

  @override
  String get afterHoursCableCrawlPitch =>
      'టీవీ క్యాబినెట్ వెనుక HDMI కేబుల్‌ను నడుపుతూ సిగ్నల్‌కు ప్లగ్ చేయండి. ప్రతి బార్‌తో ఇది మరింత పొడవవుతుంది.';

  @override
  String get afterHoursCableCrawlRemote =>
      'బాణం గుర్తులతో తిప్పండి. కేబుల్ ఎప్పటికీ ఆగదు.';

  @override
  String get afterHoursCableCrawlTouch => 'తిరగడానికి స్వైప్ చేయండి.';

  @override
  String get afterHoursCaseStack => 'కేస్ స్టాక్';

  @override
  String get afterHoursCaseStackGenre => 'ఒకే బటన్ స్టాకర్';

  @override
  String get afterHoursCaseStackPitch =>
      'మీ సొంత లైబ్రరీలోని టైటిల్స్ ఉన్న Blu-ray కేసులతో షెల్ఫ్ ఎత్తున టవర్ కట్టండి. అంచు దాటి ఉన్న భాగం కట్ అయిపోతుంది, కాబట్టి సరిగ్గా ఒకదానిపై ఒకటి దించండి.';

  @override
  String get afterHoursCaseStackRemote => 'OK కేస్‌ను వదులుతుంది.';

  @override
  String get afterHoursCaseStackTouch => 'దించడానికి ఎక్కడైనా ట్యాప్ చేయండి.';

  @override
  String get afterHoursPixelPurge => 'పిక్సెల్ పర్జ్';

  @override
  String get afterHoursPixelPurgeGenre => 'ప్యాడిల్ బ్రేకర్';

  @override
  String get afterHoursPixelPurgePitch =>
      'సరిగా ఎన్‌కోడ్ కాకపోవడంతో పిక్చర్ నిండా గళ్లు నిండిపోయాయి, అవి ప్రతి సెకనుకు కొంచెం కిందికి దిగుతాయి. అవి సీక్ బార్‌ను చేరకముందే, ప్లే బటన్‌ను సీక్ బార్‌తో బౌన్స్ చేసి వాటిని క్లియర్ చేయండి.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'ఎడమ, కుడి బటన్లతో స్క్రబ్బర్ కదులుతుంది. బంతి దానంతట అదే మొదలవుతుంది.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'స్క్రబ్బర్‌ను జరపడానికి డ్రాగ్ చేయండి.';

  @override
  String get afterHoursHowToPlay => 'ఎలా ఆడాలి';

  @override
  String get afterHoursStart => 'ప్రారంభం';

  @override
  String get afterHoursBackToGame => 'గేమ్‌కు తిరిగి వెళ్లండి';

  @override
  String get afterHoursEnemies => 'శత్రువులు';

  @override
  String get afterHoursObstacles => 'అడ్డంకులు';

  @override
  String get afterHoursPowerups => 'పవర్‌అప్‌లు';

  @override
  String get afterHoursCastShieldLine => 'ఒక దెబ్బను తట్టుకునే కవచం.';

  @override
  String get afterHoursCastPointsLine => 'ఒక్కో దానికి 25 పాయింట్లు.';

  @override
  String get afterHoursCastLagBat => 'ల్యాగ్ గబ్బిలం';

  @override
  String get afterHoursCastLagBatLine =>
      'తల ఎత్తులో దూసుకొస్తుంది. కింది నుండి జారండి.';

  @override
  String get afterHoursCastGremlin => 'స్టాటిక్ గ్రెమ్లిన్';

  @override
  String get afterHoursCastGremlinLine =>
      'నేలపై లేదా పైకప్పుపై గంతులేస్తూ వస్తుంది. దూకండి.';

  @override
  String get afterHoursCastCable => 'కేబుల్ చుట్ట';

  @override
  String get afterHoursCastCableLine =>
      'నేలపై లేదా పైకప్పుపై తక్కువ ఎత్తులో ఉంటుంది. దూకండి.';

  @override
  String get afterHoursCastBanner => 'బఫరింగ్ బ్యానర్';

  @override
  String get afterHoursCastBannerLine =>
      'బోర్డు కిందగా స్లైడ్ చేయండి. దాని స్తంభం మరోవైపు గోడ.';

  @override
  String get afterHoursCastSkipIntro => 'ఇంట్రోను దాటవేయండి';

  @override
  String get afterHoursCastSkipIntroLine =>
      '3 సెకన్లు వేగంగా దూసుకెళ్లి దేన్నైనా బద్దలు కొడుతుంది.';

  @override
  String get afterHoursCastPopcorn => 'పాప్‌కార్న్';

  @override
  String get afterHoursCastRollingReel => 'దొర్లే రీల్';

  @override
  String get afterHoursCastRollingReelLine =>
      'మీకంటే వేగంగా మీ లేన్‌లో దొర్లుతూ వస్తుంది. దూకండి.';

  @override
  String get afterHoursCastUsher => 'థియేటర్ అషర్';

  @override
  String get afterHoursCastUsherLine =>
      'మీ వైపు నడుస్తూ ఒకసారి లేన్ మారుస్తాడు.';

  @override
  String get afterHoursCastVelvetRope => 'వెల్వెట్ తాడు';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'తక్కువ ఎత్తులో ఉంటుంది. దూకండి లేదా లేన్ మారండి.';

  @override
  String get afterHoursCastPopcornCart => 'పాప్‌కార్న్ బండి';

  @override
  String get afterHoursCastPopcornCartLine =>
      'దూకలేనంత ఎత్తు ఉంటుంది. లేన్ మారండి.';

  @override
  String get afterHoursCastFrontRowPass => 'ఫ్రంట్ రో పాస్';

  @override
  String get afterHoursCastMagnet => 'అయస్కాంతం';

  @override
  String get afterHoursCastMagnetLine =>
      '8 సెకన్ల పాటు అన్ని లేన్ల టికెట్లను లాక్కుంటుంది.';

  @override
  String get afterHoursCastTicket => 'టికెట్';

  @override
  String get afterHoursCastBug => 'సిగ్నల్ బగ్';

  @override
  String get afterHoursCastBugLine => 'అటు ఇటు ఇష్టం వచ్చినట్లు తిరుగుతుంది.';

  @override
  String get afterHoursCastTangle => 'కేబుల్ చిక్కు';

  @override
  String get afterHoursCastTangleLine => 'మీ ప్లగ్‌ను నెమ్మదిగా వెంబడిస్తుంది.';

  @override
  String get afterHoursCastStatic => 'స్థిరం';

  @override
  String get afterHoursCastStaticLine =>
      'డెడ్ సెల్. ప్రతి మూడో సిగ్నల్‌కు ఒకటి వస్తుంది.';

  @override
  String get afterHoursCastBrick => 'పవర్ బ్రిక్';

  @override
  String get afterHoursCastBrickLine => 'ప్రతి ఐదో సిగ్నల్‌కు 2×2 బ్లాక్.';

  @override
  String get afterHoursCastGhost => 'దెయ్యం';

  @override
  String get afterHoursCastGhostLine =>
      '5 సెకన్ల పాటు అంచు తప్ప అన్నింటినీ దాటి వెళ్లవచ్చు.';

  @override
  String get afterHoursCastSnip => 'కట్';

  @override
  String get afterHoursCastSnipLine =>
      'బోనస్ పాయింట్ల కోసం కేబుల్‌ను సగానికి కట్ చేస్తుంది.';

  @override
  String get afterHoursCastSignal => 'సిగ్నల్';

  @override
  String get afterHoursCastSignalLine => 'పాయింట్లు, మరో రెండు భాగాలు.';

  @override
  String get afterHoursCastShelfCat => 'షెల్ఫ్ పిల్లి';

  @override
  String get afterHoursCastShelfCatLine =>
      'వస్తున్న కేస్‌ను తట్టి, అది వేగంగా జారేలా చేస్తుంది.';

  @override
  String get afterHoursCastBluCase => 'బ్లూ-రే కేస్';

  @override
  String get afterHoursCastBluCaseLine =>
      'మీ లైబ్రరీలోని టైటిల్. బయటకు వచ్చిన భాగం కట్ అవుతుంది.';

  @override
  String get afterHoursCastSteelbook => 'స్టీల్‌బుక్';

  @override
  String get afterHoursCastSteelbookLine =>
      'ప్రతి పదో కేస్. చాలా వేగంగా కదులుతుంది.';

  @override
  String get afterHoursCastPerfect => 'పర్ఫెక్ట్ డ్రాప్';

  @override
  String get afterHoursCastPerfectLine =>
      'సరిగ్గా దానిపై పెడితే స్టాక్ కొంచెం వెడల్పవుతుంది.';

  @override
  String get afterHoursCastBoxSet => 'బాక్స్ సెట్';

  @override
  String get afterHoursCastBoxSetLine =>
      'వరుసగా మూడు పర్ఫెక్ట్ డ్రాప్‌లతో ఇది బాగా వెడల్పవుతుంది.';

  @override
  String get afterHoursCastDeadPixel => 'డెడ్ పిక్సెల్';

  @override
  String get afterHoursCastDeadPixelLine =>
      'తొలగిన బ్లాక్‌ల నుంచి పడుతుంది. అందుకుంటే స్క్రబ్బర్ చిన్నదవుతుంది.';

  @override
  String get afterHoursCastMacroblock => 'మ్యాక్రోబ్లాక్';

  @override
  String get afterHoursCastMacroblockLine => 'ఒకే దెబ్బతో తొలగిపోతుంది.';

  @override
  String get afterHoursCastKeyframe => 'కీఫ్రేమ్';

  @override
  String get afterHoursCastKeyframeLine =>
      'మూడు దెబ్బలకు పగిలి పవర్‌అప్ ఇస్తుంది.';

  @override
  String get afterHoursCastHdrLine =>
      '8 సెకన్ల పాటు స్క్రబ్బర్ రెట్టింపు వెడల్పు అవుతుంది.';

  @override
  String get afterHoursCastBufferNet => 'బఫర్';

  @override
  String get afterHoursCastBufferNetLine =>
      'ఒక మిస్‌ను కాపాడే స్క్రబ్బర్ కింది వల.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'దూకడానికి ట్యాప్, వైపు మారడానికి గాలిలో మళ్లీ ట్యాప్. స్లైడ్‌కు మీ వైపు స్వైప్.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'ఎడమ, కుడి బటన్లు స్క్రబ్బర్‌ను కదుపుతాయి.';

  @override
  String get remoteMediaNotificationTitle => 'రిమోట్ ప్లేబ్యాక్ నోటిఫికేషన్';

  @override
  String get remoteMediaNotificationSubtitle =>
      'మరో పరికరంలో చూస్తున్నప్పుడు సిస్టమ్ మీడియా కంట్రోల్స్ చూపించండి';

  @override
  String get remoteActivityWatching => 'Moonfinలో చూస్తున్నారు';

  @override
  String get remoteActivityListening => 'Moonfinలో వింటున్నారు';

  @override
  String get clickpadSeeking => 'క్లిక్‌ప్యాడ్ సీకింగ్‌ను అనుమతించండి';

  @override
  String get clickpadSeekingDescription =>
      'ఎడమ, కుడి మరియు టచ్‌ప్యాడ్ స్వైప్‌లతో ఎప్పుడు సీక్ చేయవచ్చో నిర్ణయిస్తుంది. లేదంటే మొదటిది కంట్రోల్స్‌ను చూపిస్తుంది.';

  @override
  String get clickpadSeekingControlsVisible => 'కంట్రోల్స్ కనిపిస్తున్నప్పుడు';

  @override
  String get clickpadSeekingPausedOnly => 'పాజ్‌లో ఉన్నప్పుడు మాత్రమే';

  @override
  String get topNavbarStyle => 'టాప్ బార్ స్టైల్';

  @override
  String get topNavbarStyleClassic => 'క్లాసిక్';

  @override
  String get topNavbarStyleTabline => 'ట్యాబ్‌లైన్';

  @override
  String get topNavbarStyleAtlas => 'అట్లాస్';

  @override
  String get topNavbarStyleClassicHint => 'సాధారణ బార్';

  @override
  String get topNavbarStyleTablineHint =>
      'పిల్ లేకుండా అండర్‌లైన్ ఉన్న టెక్స్ట్ ట్యాబ్‌లు';

  @override
  String get topNavbarStyleAtlasHint =>
      'షార్ట్‌కట్‌లు, ఆర్ట్‌వర్క్ ఉన్న ప్యానెల్‌ను ట్యాబ్‌లు తెరుస్తాయి';

  @override
  String get sidebarStyle => 'సైడ్‌బార్ స్టైల్';

  @override
  String get sidebarStyleClassic => 'క్లాసిక్';

  @override
  String get sidebarStyleReel => 'రీల్';

  @override
  String get sidebarStyleMosaic => 'మొజాయిక్';

  @override
  String get sidebarStyleClassicHint => 'సాధారణ సైడ్‌బార్';

  @override
  String get sidebarStyleReelHint => 'విభాగాల మధ్య తిరిగే చక్రం';

  @override
  String get sidebarStyleMosaicHint =>
      'లైబ్రరీ ఆర్ట్‌వర్క్ ఉన్న టైల్స్ ప్యానెల్';

  @override
  String navContinueIn(String section) {
    return '$section లో కొనసాగించండి';
  }

  @override
  String navFeatured(String title) {
    return 'ప్రత్యేకం: $title';
  }

  @override
  String get navOpenMenu => 'మెనూ తెరవండి';

  @override
  String get navReelSwipeHint =>
      'తిప్పడానికి స్వైప్ చేయండి, వెళ్లడానికి మధ్యలో ట్యాప్ చేయండి';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'మీకు $genres ఇష్టం కాబట్టి';
  }

  @override
  String get siloSectionBecauseYouWatched => 'మీరు చూసిన దాని ఆధారంగా';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'మీరు $title చూశారు కాబట్టి';
  }

  @override
  String get siloSectionForYou => 'మీ కోసం';

  @override
  String get siloSectionHiddenGems => 'దాగి ఉన్న ఆణిముత్యాలు';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'మీ లైబ్రరీలో అత్యధిక రేటింగ్ పొందినవి';

  @override
  String get siloSectionNextInYourSeries => 'మీ సిరీస్‌లో తదుపరి';

  @override
  String get siloSectionPickedFromYourHistory =>
      'మీ హిస్టరీ నుండి ఎంపిక చేసినవి';

  @override
  String get siloSectionPopularOnServer => 'ఈ సర్వర్‌లో జనాదరణ పొందినవి';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'మీలాంటి ప్రొఫైల్స్ ఇష్టపడినవి';

  @override
  String get siloSectionRandomPicks => 'రాండమ్ ఎంపికలు';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'ఇటీవల జోడించిన ఆడియోబుక్స్';

  @override
  String get siloSectionRecentlyAddedEbooks => 'ఇటీవల జోడించిన ఈ-బుక్స్';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$libraryలో ఇటీవల జోడించినవి';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'ఇటీవల జోడించిన మాంగా';

  @override
  String get siloSectionRecentlyAddedMovies => 'ఇటీవల జోడించిన సినిమాలు';

  @override
  String get siloSectionRecentlyAddedTv => 'ఇటీవల జోడించిన టీవీ షోలు';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'ఇటీవల విడుదలైన ఆడియోబుక్స్';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'ఇటీవల విడుదలైన ఈ-బుక్స్';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$libraryలో ఇటీవల విడుదలైన ఎపిసోడ్లు';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$libraryలో ఇటీవల విడుదలైనవి';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'ఇటీవల విడుదలైన మాంగా';

  @override
  String get siloSectionRecentlyReleasedMovies => 'ఇటీవల విడుదలైన సినిమాలు';

  @override
  String get siloSectionRecommendedForYou => 'మీ కోసం సిఫార్సు చేసినవి';

  @override
  String get siloSectionReturningShows => 'తిరిగి వస్తున్న షోలు';

  @override
  String get siloSectionSeasonalChristmasClassics => 'క్రిస్మస్ క్లాసిక్స్';

  @override
  String get siloSectionSeasonalChristmasComedies => 'క్రిస్మస్ కామెడీలు';

  @override
  String get siloSectionSeasonalChristmasFamily => 'కుటుంబంతో క్రిస్మస్';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'క్రిస్మస్‌లో ఇష్టమైనవి';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark క్రిస్మస్';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'క్రిస్మస్ రొమాంటిక్ కామెడీలు';

  @override
  String get siloSectionSeasonalEasterFaith => 'ఈస్టర్ కథలు';

  @override
  String get siloSectionSeasonalEasterFamily => 'ఈస్టర్ సినిమాలు';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'కుటుంబానికి ఇష్టమైనవి';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'కుటుంబంతో సినిమా రాత్రి';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'యానిమేటెడ్ హాలోవీన్';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'కుటుంబంతో హాలోవీన్';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'హాలోవీన్‌లో ఇష్టమైనవి';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'హాలోవీన్ హారర్';

  @override
  String get siloSectionSeasonalHalloweenTv => 'హాలోవీన్ టీవీ';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'నూతన సంవత్సరం సినిమాలు';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'శనివారం ఉదయం కార్టూన్లు';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'శనివారం ఉదయం ఇష్టమైనవి';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties => '90ల శనివారం ఉదయాలు';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'ఐరిష్ సినిమాలు';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'ఐరిష్ టీవీ';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'వేసవి బ్లాక్‌బస్టర్లు';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'క్లాసిక్ వేసవి సినిమాలు';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'వేసవి మధుర స్మృతులు';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'థాంక్స్‌గివింగ్ సినిమాలు';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'మనసుకు హాయినిచ్చే ఇష్టమైనవి';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'వాలెంటైన్స్ ఇష్టమైనవి';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'క్లాసిక్ ప్రేమకథలు';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'రొమాంటిక్ డ్రామాలు';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'వాలెంటైన్స్ రొమాంటిక్ కామెడీలు';

  @override
  String get siloSectionSeasonalPicks => 'సీజనల్ ఎంపికలు';

  @override
  String siloSectionTopGenre(String genre) {
    return 'టాప్ $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'ఈరోజు ఉత్తమ ఎంపికలు';

  @override
  String get siloSectionTopRated => 'అత్యధిక రేటింగ్ పొందినవి';

  @override
  String get siloSectionTopRatedMovies => 'అత్యధిక రేటింగ్ సినిమాలు';

  @override
  String get siloSectionTopRatedTv => 'అత్యధిక రేటింగ్ టీవీ షోలు';

  @override
  String get siloSectionTrendingOnServer => 'సర్వర్‌లో ట్రెండింగ్';

  @override
  String get siloSectionTrendingThisWeek => 'ఈ వారం ట్రెండింగ్';

  @override
  String get recordingsScopeMine => 'నావి';

  @override
  String get recordingsScopeEveryone => 'అందరివి';

  @override
  String get myRecordings => 'నా రికార్డింగ్‌లు';

  @override
  String get myRecordingsEmpty =>
      'మీరు షెడ్యూల్ చేసే రికార్డింగ్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get addToMyRecordings => 'నా రికార్డింగ్‌లకు జోడించండి';

  @override
  String get addedToMyRecordings => 'నా రికార్డింగ్‌లకు జోడించబడింది';

  @override
  String get addSeriesToMyRecordings =>
      'నా రికార్డింగ్‌లకు సిరీస్‌ను జోడించండి';

  @override
  String ownerRecordingOne(String name) {
    return '$name దీన్ని రికార్డ్ చేస్తున్నారు';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first మరియు $second దీన్ని రికార్డ్ చేస్తున్నారు';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మరో $count మంది వినియోగదారులు దీన్ని రికార్డ్ చేస్తున్నారు',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name కూడా దీని కోసం ఎదురు చూస్తున్నారు';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first మరియు $second కూడా దీని కోసం ఎదురు చూస్తున్నారు';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మరో $count మంది వినియోగదారులు కూడా దీని కోసం వేచి ఉన్నారు',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name వద్ద కూడా ఇది \'నా రికార్డింగ్‌లు\'లో ఉంది. రద్దు చేస్తే అందరికీ ఆగిపోతుంది.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first మరియు $second వద్ద కూడా ఇది \'నా రికార్డింగ్‌లు\'లో ఉంది. రద్దు చేస్తే అందరికీ ఆగిపోతుంది.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'మరో $count మంది వినియోగదారులకు కూడా ఇది నా రికార్డింగ్‌లలో ఉంది. రద్దు చేస్తే అందరికీ ఆగిపోతుంది.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$nameకి కూడా ఇది నా రికార్డింగ్‌లలో ఉంది. తొలగిస్తే ఇది అందరికీ తీసివేయబడుతుంది.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first మరియు $second ఇద్దరికీ కూడా ఇది నా రికార్డింగ్‌లలో ఉంది. తొలగిస్తే ఇది అందరికీ తీసివేయబడుతుంది.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'మరో $count మంది వినియోగదారులకు కూడా ఇది నా రికార్డింగ్‌లలో ఉంది. తొలగిస్తే అందరికీ తొలగిపోతుంది.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'ఉంచండి';

  @override
  String get sharedCancelForEveryone => 'అందరికీ రద్దు చేయండి';

  @override
  String get sharedDeleteForEveryone => 'అందరికీ తొలగించండి';

  @override
  String get sharedSeriesChange =>
      'ఇతర వినియోగదారులు కూడా ఈ సిరీస్‌ను రికార్డ్ చేస్తున్నారు. మార్పులు అందరికీ వర్తిస్తాయి.';

  @override
  String get sharedKeepAsIs => 'అలాగే ఉంచండి';

  @override
  String get sharedChangeForEveryone => 'అందరికీ మార్చండి';

  @override
  String get showOriginalTitle => 'అసలు శీర్షికను చూపండి';

  @override
  String get showOriginalTitleDetailsDescription =>
      'స్థానిక శీర్షిక కంటే భిన్నంగా ఉన్నప్పుడు వివరాల పేజీలలో అసలు శీర్షికను చూపండి';

  @override
  String get showOriginalTitleLibraryDescription =>
      'స్థానిక శీర్షిక కంటే భిన్నంగా ఉన్నప్పుడు లైబ్రరీ అంశాలలో అసలు శీర్షికను చూపండి';

  @override
  String get originalTitleModeOff => 'ఆఫ్';

  @override
  String get originalTitleModeReplace => 'అసలు శీర్షికను చూపండి';

  @override
  String get originalTitleModeSubtitle => 'ఉప శీర్షికగా చూపండి';

  @override
  String get originalTitleModeParentheses => 'బ్రాకెట్లలో చూపండి';

  @override
  String get readerLayoutSingle => 'ఒక పేజీ';

  @override
  String get readerLayoutTwoPage => 'రెండు పేజీలు';

  @override
  String get readerLayoutVertical => 'నిలువు';

  @override
  String get readerRightToLeft => 'కుడి నుండి ఎడమకు (మాంగా)';

  @override
  String get readerLeftToRight => 'ఎడమ నుండి కుడికి';

  @override
  String get readerThumbnails => 'థంబ్‌నెయిల్స్';

  @override
  String get readerHighlight => 'హైలైట్ చేయండి';

  @override
  String get readerHighlightSaved => 'హైలైట్ సేవ్ అయింది';

  @override
  String get readerTextSelected => 'టెక్స్ట్ ఎంపికైంది';

  @override
  String get readerSearchInDocument => 'డాక్యుమెంట్‌లో వెతకండి';

  @override
  String get readerContents => 'కంటెంట్';

  @override
  String get readerHighlights => 'హైలైట్స్';

  @override
  String get readerNoHighlights => 'ఇంకా హైలైట్స్ ఏవీ లేవు';

  @override
  String get readerSettings => 'రీడింగ్ సెట్టింగ్‌లు';

  @override
  String get readerThemeOriginal => 'అసలైనది';

  @override
  String get readerThemePaper => 'పేపర్';

  @override
  String get readerThemeQuiet => 'ప్రశాంతం';

  @override
  String get readerThemeCalm => 'ప్రశాంతం';

  @override
  String get readerThemeNight => 'రాత్రి';

  @override
  String get readerFontSystem => 'సిస్టమ్';

  @override
  String get readerFontSerif => 'సెరిఫ్';

  @override
  String get readerFontSans => 'సాన్స్';

  @override
  String get readerFontMono => 'మోనో';

  @override
  String get readerJustify => 'జస్టిఫై';

  @override
  String get readerBold => 'బోల్డ్';

  @override
  String get readerScroll => 'స్క్రోల్';

  @override
  String get readerInvertColors => 'రంగులను తారుమారు చేయండి';

  @override
  String get readerMarkRead => 'చదివినట్లు గుర్తించండి';

  @override
  String get readerReload => 'మళ్లీ లోడ్ చేయండి';

  @override
  String get readerFontBook => 'పుస్తకం';

  @override
  String get readerLinkFailed => 'ఈ లింక్‌ను తెరవలేకపోయాం';

  @override
  String get readerFitPage => 'పేజీకి సరిపోయేలా';

  @override
  String get readerFitWidth => 'వెడల్పుకు సరిపోయేలా';

  @override
  String get readerFitHeight => 'ఎత్తుకు సరిపోయేలా';

  @override
  String get readerZoom => 'జూమ్';

  @override
  String get readerReadNextIssue => 'తదుపరి సంచిక చదవండి';

  @override
  String get readerPdfWrongPassword => 'ఆ పాస్‌వర్డ్‌తో ఈ PDF తెరుచుకోలేదు';

  @override
  String get shufflePickBadge => 'ఎంపికలో సహాయం';

  @override
  String shufflePickProgress(int current, int total) {
    return '$totalలో $currentవ ప్రశ్న';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$totalలో $current';
  }

  @override
  String get shufflePickYourAnswers => 'మీ సమాధానాలు';

  @override
  String get shufflePickChange => 'మార్చండి';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ప్రశ్న $number';
  }

  @override
  String get shufflePickTypeTitle => 'సినిమా లేదా సిరీస్?';

  @override
  String get shufflePickTypeSub => 'ఒకదాన్ని ఎంచుకోండి, లేదా ఏదైనా పర్వాలేదు.';

  @override
  String get shufflePickMovie => 'సినిమా';

  @override
  String get shufflePickShow => 'సిరీస్';

  @override
  String get shufflePickEither => 'ఏదైనా';

  @override
  String get shufflePickAnythingGoes => 'ఏదైనా పర్వాలేదు';

  @override
  String get shufflePickMovieOrShow => 'సినిమా లేదా సిరీస్';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString సినిమాలు',
      one: '1 సినిమా',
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
      other: '$countString షోలు',
      one: '1 షో',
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
      other: '$countString టైటిల్‌లు',
      one: '1 టైటిల్',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'ఏ లైబ్రరీ?';

  @override
  String get shufflePickLibrarySubMovies =>
      'సినిమాలు ఉన్న లైబ్రరీలు మాత్రమే ఇక్కడ కనిపిస్తాయి.';

  @override
  String get shufflePickLibrarySubShows =>
      'సిరీస్ ఉన్న లైబ్రరీలు మాత్రమే ఇక్కడ కనిపిస్తాయి.';

  @override
  String get shufflePickLibrarySubBoth =>
      'సినిమాలు లేదా సిరీస్ ఉన్న లైబ్రరీలు మాత్రమే ఇక్కడ కనిపిస్తాయి.';

  @override
  String get shufflePickAllLibraries => 'అన్ని లైబ్రరీలు';

  @override
  String get shufflePickGenreTitle => 'ఏదైనా శైలి ఇష్టమా?';

  @override
  String get shufflePickGenreSub =>
      'ఒకదాన్ని ఎంచుకోండి, లేదా ఎంచుకోకపోయినా పర్వాలేదు.';

  @override
  String get shufflePickAnyGenre => 'ఏ శైలి అయినా';

  @override
  String get shufflePickTimeTitle => 'మీ దగ్గర ఎంత సమయం ఉంది?';

  @override
  String get shufflePickTimeSub =>
      'మీ సమయానికి సరిపోయే సినిమాలను మాత్రమే ఎంచుకుంటాం.';

  @override
  String get shufflePickTimeShort => '90 నిమిషాలలోపు';

  @override
  String get shufflePickTimeShortHint => 'త్వరగా పూర్తయ్యేది';

  @override
  String get shufflePickTimeNormal => 'సుమారు 2 గంటలు';

  @override
  String get shufflePickTimeNormalHint => 'సాధారణ నిడివి ఉన్న సినిమా';

  @override
  String get shufflePickTimeLong => 'భారీ సినిమా';

  @override
  String get shufflePickTimeLongHint => 'ఎక్కువ నిడివి ఉన్నా పర్వాలేదు';

  @override
  String get shufflePickDoesntMatter => 'ఏదైనా సరే';

  @override
  String get shufflePickAnyLength => 'ఏ నిడివి అయినా';

  @override
  String get shufflePickSeenTitle => 'ఇంతకుముందు చూశారా?';

  @override
  String get shufflePickSeenSub =>
      'కొత్తవి చూడండి, లేదా పాత ఇష్టమైన దాన్ని ఎంచుకోండి.';

  @override
  String get shufflePickSomethingNew => 'కొత్తది';

  @override
  String get shufflePickSomethingNewHint => 'ఇంకా చూడలేదు';

  @override
  String get shufflePickRewatch => 'మళ్లీ చూడటం';

  @override
  String get shufflePickRewatchHint => 'పాత ఇష్టమైనది';

  @override
  String get shufflePickSeenOrNot => 'చూసినా చూడకపోయినా';

  @override
  String get shufflePickProgressTitle => 'కొత్తదా లేదా చూడటం కొనసాగిస్తారా?';

  @override
  String get shufflePickProgressSub =>
      'కొత్త సిరీస్ మొదలుపెట్టండి లేదా ఆపిన చోట నుండి కొనసాగించండి.';

  @override
  String get shufflePickStartNew => 'కొత్తది మొదలుపెట్టండి';

  @override
  String get shufflePickStartNewHint => 'మీరు ఇంకా మొదలుపెట్టని సిరీస్';

  @override
  String get shufflePickKeepWatching => 'చూడటం కొనసాగించండి';

  @override
  String get shufflePickKeepWatchingHint => 'ఆపిన చోట నుండి కొనసాగించండి';

  @override
  String get shufflePickNewOrStarted => 'కొత్తది లేదా మొదలుపెట్టినది';

  @override
  String get shufflePickSurprise => 'సర్‌ప్రైజ్';

  @override
  String get shufflePickPicked => 'మీ కోసం ఎంచుకున్నది';

  @override
  String get shufflePickClosest => 'దగ్గరి ఫలితం';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'అన్ని సమాధానాలకు సరిపోయేది ఏదీ దొరకలేదు, కాబట్టి మీ $answers సమాధానాలను పక్కన పెట్టి దీన్ని ఎంపిక చేశాం.',
      one:
          'అన్ని సమాధానాలకు సరిపోయేది ఏదీ దొరకలేదు, కాబట్టి మీ $answers సమాధానాన్ని పక్కన పెట్టి దీన్ని ఎంపిక చేశాం.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'వీక్షణ స్థితి';

  @override
  String get shufflePickRelaxProgress => 'కొత్తది లేదా మొదలుపెట్టినది';

  @override
  String get shufflePickRelaxTime => 'సమయం';

  @override
  String get shufflePickRelaxGenre => 'శైలి';

  @override
  String get shufflePickRelaxLibrary => 'లైబ్రరీ';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first మరియు $second';
  }

  @override
  String get shufflePickMoreInfo => 'మరింత సమాచారం';

  @override
  String get shufflePickNotThisOne => 'ఇది కాదు';

  @override
  String get shufflePickShuffleAgain => 'మళ్లీ షఫుల్ చేయండి';

  @override
  String get shufflePickStartOver => 'మళ్లీ ప్రారంభించండి';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString ఫలితాల్లో $currentవ ఎంపిక',
      one: '1 ఫలితంలో $currentవ ఎంపిక',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ఇవి కూడా సరిపోతాయి';

  @override
  String get shufflePickInProgress => 'చూస్తున్నది';

  @override
  String get shufflePickNothing => 'ఎంచుకోవడానికి ఏదీ లేదు';

  @override
  String get shufflePickLoadFailed => 'సర్వర్ నుంచి లోడ్ చేయలేకపోయాం.';

  @override
  String get subtitleSyncTitle => 'ఆడియోకు సింక్ చేయండి';

  @override
  String get subtitleSyncAction => 'సింక్ చేయండి';

  @override
  String get subtitleSyncReset => 'టైమింగ్ రీసెట్ చేయండి';

  @override
  String get subtitleSyncOriginalTiming => 'అసలు టైమింగ్';

  @override
  String get subtitleSyncHint =>
      'సర్వర్ ఆడియోను విని, దానికి సరిపోయేలా సబ్‌టైటిల్స్‌ను సర్దుబాటు చేస్తుంది. పెద్ద వీడియోలకు దీనికి కొన్ని నిమిషాలు పట్టవచ్చు.';

  @override
  String get subtitleSyncQueued => 'సర్వర్ కోసం వేచి ఉంది';

  @override
  String get subtitleSyncAnalyzing => 'ఆడియోను వింటోంది';

  @override
  String get subtitleSyncMatching => 'సబ్‌టైటిల్స్‌ను సరిపోల్చుతోంది';

  @override
  String get subtitleSyncAlreadySynced =>
      'సబ్‌టైటిల్స్ ఇప్పటికే ఆడియోతో సరిపోతున్నాయి.';

  @override
  String get subtitleSyncNoMatch =>
      'ఈ సబ్‌టైటిల్స్ ఆడియోతో సరిపోవడం లేదు. బహుశా ఇవి వేరే రిలీజ్‌కు సంబంధించినవి కావచ్చు.';

  @override
  String get subtitleSyncNoAudio => 'ఈ వీడియో ఆడియోను సర్వర్ చదవలేకపోతోంది.';

  @override
  String get subtitleSyncUnavailable =>
      'సర్వర్ ప్రస్తుతం సబ్‌టైటిల్స్‌ను సింక్ చేయలేకపోతోంది. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get subtitleSyncChanged =>
      'సింక్ అవుతున్న సమయంలో సబ్‌టైటిల్స్ మారాయి. మళ్లీ ప్రయత్నించండి.';

  @override
  String get subtitleSyncFailed => 'సబ్‌టైటిల్స్‌ను సింక్ చేయడం కుదరలేదు.';

  @override
  String get subtitleSyncResetDone => 'అసలు టైమింగ్ తిరిగి సెట్ చేయబడింది.';

  @override
  String get subtitleSyncError =>
      'సర్వర్ సబ్‌టైటిల్ సింక్‌కు కనెక్ట్ చేయడం సాధ్యం కాలేదు.';

  @override
  String get subtitleSyncForbidden => 'ఈ ఖాతా సబ్‌టైటిల్స్‌ను సింక్ చేయలేదు.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'సింక్ అయింది ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'సర్వర్ ఇంకా సింక్ చేస్తోంది. తదుపరిసారి సబ్‌టైటిల్స్ లోడ్ అయినప్పుడు కొత్త సమయం కనిపిస్తుంది.';

  @override
  String get favoriteMoviesRow => 'ఇష్టమైన సినిమాలు';

  @override
  String get favoriteSeriesRow => 'ఇష్టమైన సిరీస్';

  @override
  String get favoriteEpisodesRow => 'ఇష్టమైన ఎపిసోడ్లు';

  @override
  String get favoritePeopleRow => 'ఇష్టమైన వ్యక్తులు';

  @override
  String get favoriteArtistsRow => 'ఇష్టమైన కళాకారులు';

  @override
  String get favoriteMusicVideosRow => 'ఇష్టమైన మ్యూజిక్ వీడియోలు';

  @override
  String get favoriteAlbumsRow => 'ఇష్టమైన ఆల్బమ్‌లు';

  @override
  String get favoriteSongsRow => 'ఇష్టమైన పాటలు';

  @override
  String get imdbListsTitle => 'IMDb జాబితాలు';

  @override
  String get imdbListsSubtitle => 'IMDb చార్ట్ వరుసలను సార్ట్ చేయండి.';

  @override
  String get tmdbListsTitle => 'TMDB జాబితాలు';

  @override
  String get tmdbListsSubtitle => 'TMDB చార్ట్ వరుసలను సార్ట్ చేయండి.';

  @override
  String get tmdbListsNeedsKey =>
      'ఈ ఫీచర్‌ను ఉపయోగించడానికి Moonbase సెట్టింగ్‌లలో TMDB API కీని కాన్ఫిగర్ చేయాలి.';

  @override
  String get seerrRowsTitle => 'Seerr వరుసలు';

  @override
  String get seerrRowsSubtitle => 'Seerr డిస్కవరీ వరుసలను కాన్ఫిగర్ చేయండి.';

  @override
  String get customRowsTitle => 'కస్టమ్ వరుసలు';

  @override
  String get customRowsSubtitle =>
      'అడ్వాన్స్‌డ్: వివిధ మూలాల నుంచి కస్టమ్ హోమ్ వరుసలను కాన్ఫిగర్ చేయండి.';

  @override
  String get mediaTypeBadgesTitle => 'మీడియా రకం బ్యాడ్జ్‌లు';

  @override
  String get mediaTypeBadgesSubtitle =>
      'బాహ్య హోమ్-రో కార్డ్‌లపై సినిమా / సిరీస్ లేబుళ్లను చూపండి';

  @override
  String get refreshCustomRowsTitle => 'కస్టమ్ వరుసలను రిఫ్రెష్ చేయండి';

  @override
  String get refreshCustomRowsSubtitle =>
      'కస్టమ్ వరుసల కాష్‌లను పూర్తిగా అప్‌డేట్ చేయండి.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'కస్టమ్ వరుసలు రిఫ్రెష్ అవుతున్నాయి';

  @override
  String get refreshCustomRowsProgressBody =>
      'మీ కస్టమ్ వరుసలు రిఫ్రెష్ అవుతున్నాయి, వాటి కాష్‌లు అప్‌డేట్ అవుతున్నాయి...';

  @override
  String get refreshCustomRowsDone => 'మీ కస్టమ్ వరుసలు రిఫ్రెష్ అయ్యాయి.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'కస్టమ్ వరుసలను రిఫ్రెష్ చేయడంలో విఫలమైంది: $detail';
  }

  @override
  String get rewatchRowTitle => 'మళ్లీ చూడండి';

  @override
  String get displayRewatchRow => 'మళ్లీ చూసే వరుసను చూపించండి';

  @override
  String get displayRewatchRowSubtitle =>
      'హోమ్ విభాగాలలో మళ్లీ చూసే వరుసను చూపించండి.';

  @override
  String get rewatchSortDescription =>
      'పూర్తి చేసిన అంశాల సార్ట్ విధానాన్ని ఎంచుకోండి';

  @override
  String get rewatchSortRecentlyWatched => 'ఇటీవల చూసినవి';

  @override
  String get rewatchSortRandom => 'యాదృచ్ఛికం';

  @override
  String get rewatchIncludeMovies => 'సినిమాలను చేర్చండి';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'చూసిన సినిమాలను మళ్లీ చూసే వరుసలో చూపించండి';

  @override
  String get rewatchIncludeShows => 'షోలను చేర్చండి';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'చూసిన టీవీ షోలను మళ్లీ చూసే వరుసలో చూపించండి';

  @override
  String get rewatchIncludeCollections => 'కలెక్షన్లను చేర్చండి';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'చూసిన కలెక్షన్లను మళ్లీ చూసే వరుసలో చూపించండి';

  @override
  String get homeRowKindCollections => 'కలెక్షన్ల వరుస';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server నుండి కలెక్షన్ల వరుస';
  }

  @override
  String get homeRowKindGenres => 'శైలుల వరుస';

  @override
  String get homeRowKindPlaylists => 'ప్లేలిస్ట్‌ల వరుస';

  @override
  String get homeRowKindAudio => 'ఆడియో వరుస';

  @override
  String get stillWatchingPromptDescription =>
      'వరుసగా X ఎపిసోడ్ల తర్వాత \'చూడటం కొనసాగించండి\' ప్రాంప్ట్ చూపండి.';

  @override
  String get audioRedetectTitle => 'మళ్లీ గుర్తించి, సూచించినవి వర్తింపజేయండి';

  @override
  String get audioRedetectSubtitle =>
      'ఆడియో సెటప్‌ను మళ్లీ గుర్తించి, సూచించిన సెట్టింగ్‌లకు రీసెట్ చేయండి.';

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
