// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sinhala Sinhalese (`si`).
class AppLocalizationsSi extends AppLocalizations {
  AppLocalizationsSi([String locale = 'si']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'ෆිලර්';

  @override
  String get animeMarkerMixed => 'මිශ්ර';

  @override
  String get animeMarkerAnimeCanon => 'ඇනිමේ කැනන්';

  @override
  String get animeMarkerMangaCanon => 'මැන්ගා කැනන්';

  @override
  String get animeMarkerSubbed => 'උපසිරැසි සහිත';

  @override
  String get animeMarkerDubbed => 'හඬකැවූ';

  @override
  String get animeMarkerSubbedAndDubbed => 'උපසිරැසි/හඬකැවූ';

  @override
  String get animeMarkerSubbedShort => 'උපසිරැසි';

  @override
  String get animeMarkerDubbedShort => 'හඬකැවූ';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'උපසිරැසි/හඬකැවූ';

  @override
  String get animeMarkerPending => 'පොරොත්තුවෙන්';

  @override
  String get animeMarkerRecap => 'සාරාංශය';

  @override
  String get interfaceLanguage => 'අතුරුමුහුණතේ භාෂාව';

  @override
  String get systemLanguageDefault => 'පද්ධතියේ පෙරනිමිය';

  @override
  String get signIn => 'පුරන්න';

  @override
  String get signingIn => 'පුරමින්...';

  @override
  String get empty => 'හිස්';

  @override
  String connectingToServer(String serverName) {
    return '$serverName වෙත සම්බන්ධ වෙමින්';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'මුරපදය';

  @override
  String get username => 'පරිශීලක නාමය';

  @override
  String get email => 'ඊමේල් කරන්න';

  @override
  String get quickConnectInstruction =>
      'ඔබගේ සේවාදායකයේ වෙබ් උපකරණ පුවරුවේ මෙම කේතය ඇතුලත් කරන්න:';

  @override
  String get quickConnectScanHint =>
      'නැතහොත් ඔබේ සේවාදායකයට පිවිස සිටින දුරකථනයකින් මෙය ස්කෑන් කරන්න';

  @override
  String get quickConnectTapOrScanHint =>
      'බ්රව්සරයේ අනුමත කිරීමට තට්ටු කරන්න, නැතහොත් වෙනත් උපාංගයකින් මෙය ස්කෑන් කරන්න';

  @override
  String get timesUpTitle => 'කාලය අවසන්';

  @override
  String get timesUpMessage => 'මෙම ගිණුම දැනට භාවිත කළ නොහැක.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name ගේ ගිණුම දැනට ලබා ගත නොහැක.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'මිනිත්තු $minutes කින් නැවත විවෘත වේ',
      one: 'මිනිත්තු $minutes කින් නැවත විවෘත වේ',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'ඔබට අද $time ට නැවත මෙය භාවිත කළ හැක.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'ඔබට හෙට $time ට නැවත මෙය භාවිත කළ හැක.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'ඔබට $day $time ට නැවත මෙය භාවිත කළ හැක.';
  }

  @override
  String get waitingForAuthorization => 'අවසරය සඳහා රැඳී සිටිමින්...';

  @override
  String get back => 'ආපසු';

  @override
  String get serverUnavailable => 'සේවාදායකය නොමැත';

  @override
  String get loginFailed => 'ඇතුළු වීම අසාර්ථක විය';

  @override
  String get loginForbidden =>
      'මෙම ගිණුමෙන් දැනට පුරන්න නොහැක. එය අවසර ලත් වේලාවන්ගෙන් බැහැරව, අගුළු දමා හෝ අබල කර තිබිය හැක. පසුව නැවත උත්සාහ කරන්න හෝ පරිපාලකයෙකුගෙන් විමසන්න.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ලබා ගත නොහැක: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ලබා ගත නොහැක ($status): $detail';
  }

  @override
  String get whosWatching => 'කවුද බලන්නේ?';

  @override
  String get signedInOnThisDevice => 'මෙම උපාංගයේ පුරා ඇත';

  @override
  String get pinRequired => 'PIN අවශ්යයි';

  @override
  String get passwordRequired => 'මුරපදය අවශ්යයි';

  @override
  String continueAsUser(String name) {
    return '$name ලෙස ඉදිරියට යන්න';
  }

  @override
  String switchToUser(String name) {
    return '$name වෙත මාරු වන්න';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server හි $user ලෙස පුරා ඇත';
  }

  @override
  String get accountActive => 'ක්රියාකාරී';

  @override
  String get profilePictureChange => 'පින්තූරය වෙනස් කරන්න';

  @override
  String get profilePictureRemove => 'පින්තූරය ඉවත් කරන්න';

  @override
  String get profilePictureEditHint => 'පැතිකඩ පින්තූරය වෙනස් කරන්න';

  @override
  String profilePictureUnsupported(String server) {
    return '$server හි පැතිකඩ පින්තූරයක් ලෙස මෙම රූපය භාවිත කළ නොහැක';
  }

  @override
  String get profilePictureFailed => 'පැතිකඩ රූපය යාවත්කාලීන කිරීමට නොහැකි විය';

  @override
  String get avatarPickerTitle => 'ඇවටාර් එකක් තෝරන්න';

  @override
  String get avatarPickerSubtitle =>
      'මෙය මෙම සේවාදායකයේ ඔබේ පැතිකඩ පින්තූරය බවට පත්වේ.';

  @override
  String get avatarPickerPeople => 'මිනිස්සු';

  @override
  String get avatarPickerAnimals => 'සතුන්';

  @override
  String get avatarPickerUse => 'මෙම ඇවටාර් එක භාවිත කරන්න';

  @override
  String get avatarPickerUpdated => 'පැතිකඩ රූපය යාවත්කාලීන කරන ලදී';

  @override
  String get avatarPickerUploadPhoto => 'ඡායාරූපයක් උඩුගත කරන්න';

  @override
  String get avatarPickerNow => 'දැන්';

  @override
  String get avatarPickerNew => 'නව';

  @override
  String get avatarPickerYourPicture => 'දැනට ඇති ඔබේ රූපය';

  @override
  String get avatarPickerKeepCurrent => 'දැනට ඇති රූපය තබා ගන්න';

  @override
  String get addUser => 'පරිශීලක එකතු කරන්න';

  @override
  String get selectServer => 'සේවාදායකය තෝරන්න';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin අනුවාදය $version';
  }

  @override
  String get savedServers => 'සුරකින ලද සේවාදායකයන්';

  @override
  String get discoveredServers => 'සොයාගත් සේවාදායකයන්';

  @override
  String get noneFound => 'කිසිවක් හමු නොවීය';

  @override
  String get unableToConnectToServer => 'සේවාදායකයට සම්බන්ධ වීමට නොහැකි විය';

  @override
  String get addServer => 'සේවාදායකය එක් කරන්න';

  @override
  String get embyConnect => 'Emby සම්බන්ධ කරන්න';

  @override
  String get removeServer => 'සේවාදායකය ඉවත් කරන්න';

  @override
  String removeServerConfirmation(String serverName) {
    return 'ඔබේ සේවාදායක අතරින් \"$serverName\" ඉවත් කරන්නද?';
  }

  @override
  String get cancel => 'අවලංගු කරන්න';

  @override
  String get remove => 'ඉවත් කරන්න';

  @override
  String get connectToServer => 'සේවාදායකයට සම්බන්ධ කරන්න';

  @override
  String get serverAddress => 'සේවාදායක ලිපිනය';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'සම්බන්ධ කරන්න';

  @override
  String get secureStorageUnavailable => 'ආරක්ෂිත ගබඩාව නොමැත';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin හට ඔබගේ පද්ධති යතුරුකරණයට ප්‍රවේශ විය නොහැක. පුරනය දිගටම කරගෙන යා හැක, නමුත් යතුර අගුලු හරින තෙක් ආරක්ෂිත ටෝකන ගබඩාව නොතිබිය හැක.';

  @override
  String get ok => 'හරි';

  @override
  String get settingsAppearanceTheme => 'යෙදුම් තේමාව';

  @override
  String get detailScreenStyle => 'විස්තර තිරයේ විලාසය';

  @override
  String get detailScreenStyleSubtitle =>
      'සම්භාව්‍ය යනු Moonfin හි මුල් මධ්‍යගත සැකැස්මයි. නවීන යනු ප්‍රතිචාරාත්මක සිනමාත්මක සැකැස්මකි.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName හි සැලැස්ම ක්රියාත්මකව ඇති විට සංගීතය, පොත් සහ ධාවන ලැයිස්තු සඳහා භාවිත කෙරේ';
  }

  @override
  String get detailScreenStyleMoonfin => 'සම්භාව්‍ය';

  @override
  String get detailScreenStyleModern => 'නවීන';

  @override
  String get detailScreenStyleSpotlight => 'විශේෂ දසුන';

  @override
  String get spotlightMoreActions => 'තවත් ක්රියා';

  @override
  String get spotlightCastCrewStudios =>
      'නළු නිළියන්, කාර්ය මණ්ඩලය සහ චිත්රාගාර';

  @override
  String get spotlightChaptersExtras => 'පරිච්ඡේද සහ අමතර විශේෂාංග';

  @override
  String get spotlightFileDetails => 'ගොනු විස්තර';

  @override
  String get spotlightSimilarRecommendations => 'සමාන සහ නිර්දේශ';

  @override
  String get spotlightSeasonsEpisodes => 'වාර සහ කොටස්';

  @override
  String get spotlightMoreEpisodes => 'තවත් කොටස්';

  @override
  String get spotlightFilmography => 'නිර්මාණාවලිය';

  @override
  String get spotlightCollectionsCard => 'එකතු කිරීම්';

  @override
  String get spotlightPlaylistOrder => 'ධාවන ලැයිස්තු අනුපිළිවෙළ';

  @override
  String get spotlightMoviesAndShows => 'චිත්රපට සහ කතා මාලා';

  @override
  String get spotlightSimilarSeerr => 'සමාන නිර්මාණ (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'නිර්දේශ (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පුද්ගලයින් $count',
      one: 'පුද්ගලයින් $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කරුණු $count',
      one: 'කරුණු $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ටැග් $count',
      one: 'ටැග් $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'චිත්රාගාර $count',
      one: 'චිත්රාගාර $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පරිච්ඡේද $count',
      one: 'පරිච්ඡේද $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'අමතර කොටස් $count',
      one: 'අමතර කොටස් $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වාර $count',
      one: 'වාර $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කොටස් $count',
      one: 'කොටස් $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'චිත්රපට $count',
      one: 'චිත්රපට $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කතා මාලා $count',
      one: 'කතා මාලා $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ශ්රව්ය පථ $count',
      one: 'ශ්රව්ය පථ $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'අයිතම $count',
      one: 'අයිතම $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ඇල්බම $count',
      one: 'ඇල්බම $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'එකතු $count',
      one: 'එකතු $count',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'මාතෘකා $count',
      one: 'මාතෘකා $count',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'සරල';

  @override
  String get detailScreenStyleStage => 'වේදිකාව';

  @override
  String get detailScreenStylePremiere => 'මංගල දර්ශනය';

  @override
  String get detailScreenStyleQuickLook => 'ඉක්මන් දසුන';

  @override
  String get detailScreenStyleFrost => 'තුහින';

  @override
  String get detailScreenStyleMarquee => 'මාකී';

  @override
  String get quickLookOpenFullPage => 'සම්පූර්ණ පිටුව විවෘත කරන්න';

  @override
  String get quickLookBackToClose => 'වැසීමට ආපසු ඔබන්න';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total න් $played';
  }

  @override
  String get expandedTabs => 'විස්තීරණ ටැබ';

  @override
  String get expandedTabsSubtitle =>
      'ටැබ පිරික්සන විට ටැබයේ අන්තර්ගතය ස්වයංක්‍රීයව පෙන්වයි. එක් එක් ටැබය අතින් විවෘත කර වැසීමට මෙය ක්‍රියාවිරහිත කරන්න.';

  @override
  String get showTechnicalDetails => 'තාක්ෂණික විස්තර පෙන්වන්නද?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'බැනර සාරාංශයේ කෝඩෙක්, විභේදනය සහ ප්‍රවාහ තොරතුරු පෙන්වන්න';

  @override
  String get detailShowFullDate => 'සම්පූර්ණ දිනය පෙන්වන්න';

  @override
  String get detailShowFullDateSubtitle =>
      'විස්තර පිටුවල වසර පමණක් වෙනුවට සම්පූර්ණ නිකුත් කිරීමේ හෝ විකාශන දිනය පෙන්වන්න';

  @override
  String get recommendationSystem => 'නිර්දේශ පද්ධතිය';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin නිර්දේශ නම් දේශීය පුස්තකාල ඇල්ගොරිතමය හෝ මාර්ගගත TMDb සමානතා මිතික භාවිත කරන්න. සටහන: මාර්ගගත නිර්දේශ සඳහා Seerr ඒකාබද්ධතාව අවශ්‍ය වේ.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin නිර්දේශ';

  @override
  String get recommendationSystemJellyfin => 'සේවාදායක නිර්දේශ';

  @override
  String get recommendationSystemTmdb => 'TMDb සමානතාව';

  @override
  String get recommendationSystemHybrid => 'දෙමුහුන්';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'මාපිය ශ්‍රේණිගත සීමාව යොදන්නද?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'ඉලක්ක මාධ්‍යයේ මාපිය ශ්‍රේණිගත කිරීම අනුව Moonfin නිර්දේශ යෝජනා සීමා කරන්න';

  @override
  String get interfaceStyle => 'අතුරුමුහුණතේ විලාසය';

  @override
  String get interfaceStyleSubtitle =>
      'ස්වයංක්‍රීය යනු ඔබේ උපාංගයට ගැළපෙන පෙනුමයි. නිශ්චිත පෙනුමක් බලාත්මක කිරීමට Apple හෝ Material තෝරන්න.';

  @override
  String get appIcon => 'යෙදුම් නිරූපකය';

  @override
  String get appIconClassic => 'සම්භාව්‍ය';

  @override
  String get appIconDeepSea => 'ගැඹුරු මුහුද';

  @override
  String get appIconPearl => 'මුතු';

  @override
  String get appIconAurora => 'ඔරෝරා';

  @override
  String get appIconDusk => 'සැන්දෑව';

  @override
  String get appIconEmber => 'ගිනි අඟුරු';

  @override
  String get appIconLagoon => 'කලපුව';

  @override
  String get appIconGilded => 'රන් ආලේපිත';

  @override
  String get appIconNeon => 'නියෝන්';

  @override
  String get appIconGraphite => 'ග්රැෆයිට්';

  @override
  String get appIconBlossom => 'මල් පෙති';

  @override
  String get appIconStarlight => 'තරු එළිය';

  @override
  String get appIconAndroidCloses =>
      'නිරූපකය වෙනස් කිරීමට Moonfin වැසෙනු ඇත. නව නිරූපකයෙන් එය නැවත විවෘත කරන්න.';

  @override
  String get interfaceStyleAutomatic => 'ස්වයංක්‍රීය';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'අතුරුමුහුණත් සැලැස්ම';

  @override
  String get interfaceLayoutSubtitle =>
      'මෙම උපාංගය වැරදියට හඳුනාගත් විට ස්වයංක්රීය සැලැස්ම වෙනස් කරන්න. වෙනස්කම් ක්රියාත්මක වීමට Moonfin නැවත අරඹන්න.';

  @override
  String get interfaceLayoutAutomatic => 'ස්වයංක්‍රීය';

  @override
  String get interfaceLayoutTv => 'රූපවාහිනිය';

  @override
  String get interfaceLayoutDesktop => 'ඩෙස්ක්ටොප්';

  @override
  String get interfaceLayoutPhone => 'දුරකථනය';

  @override
  String get glassQuality => 'වීදුරු ගුණාත්මකභාවය';

  @override
  String get oledMode => 'OLED ප්රකාරය';

  @override
  String get oledModeSubtitle =>
      'කළු පැහැය ගැඹුරු කර රූප වඩාත් සජීවී කරයි. OLED තිර සඳහා වඩාත් සුදුසුයි.';

  @override
  String get oledModeSubtle => 'සියුම්';

  @override
  String get oledModeVivid => 'විචිත්ර';

  @override
  String get glassQualitySubtitle =>
      'ස්වයංක්‍රීය මඟින් මෙම උපාංගයට හොඳම වීදුරු ප්‍රයෝගය තෝරයි. සම්පූර්ණ මඟින් සැබෑ බොඳ කිරීම බලාත්මක කරයි; අඩු කළ මඟින් GPU බලය ඉතිරි කරන සැහැල්ලු වීදුරුවක් භාවිත කරයි.';

  @override
  String get glassQualityAuto => 'ස්වයංක්‍රීය';

  @override
  String get glassQualityFull => 'සම්පූර්ණ';

  @override
  String get glassQualityReduced => 'අඩු කළ';

  @override
  String get performanceMode => 'කාර්යසාධනය';

  @override
  String get performanceModeSubtitle =>
      'ස්වයංක්රීය ක්රමය මෙම උපාංගය පරීක්ෂා කර මතකය අඩු උපාංගවල භාරය අඩු කරන අතර, එමඟින් මතකයේ තබා ගන්නා රූප ගණන අඩු කර පූර්ව දර්ශන නිශ්චල රූප ලෙස පෙන්වයි. ඊළඟ වතාවේ විවෘත කරන විට සම්පූර්ණයෙන් ක්රියාත්මක වේ.';

  @override
  String get performanceModeAuto => 'ස්වයංක්‍රීය';

  @override
  String get performanceModeStandard => 'සම්මත';

  @override
  String get performanceModeReduced => 'අඩු කළ';

  @override
  String get rendererMode => 'රෙන්ඩරය';

  @override
  String get rendererModeSubtitle =>
      'ස්වයංක්රීය ක්රමය Impeller සුමටව ධාවනය වන උපාංගවල Impeller සහ අනෙකුත් සියලු තැන්වල Skia භාවිත කරයි. සජීවිකරණ හෝ වීඩියෝ නිවැරදිව නොපෙනේ නම් Skia තෝරන්න. ඊළඟ වතාවේ විවෘත කරන විට ක්රියාත්මක වේ.';

  @override
  String get rendererModeAuto => 'ස්වයංක්‍රීය';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'මෙම උපාංගය සඳහා කාර්ය සාධනය \'අඩු කළ\' ලෙස සකසා ඇති බැවින් අක්රියයි';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'යෙදුම නැවත ආරම්භ නොකර Moonfin සහ Neon Pulse අතර මාරු වන්න';

  @override
  String get customThemeTitle => 'අභිරුචි තේමාව';

  @override
  String get customThemeSubtitle =>
      'අභිරුචි තේමා Moonfin පුරා දෘශ්‍ය අංග වෙනස් කරයි. ඔබේ විලාසයට ගැළපෙන විකල්පයක් තෝරන්න.';

  @override
  String get keyboardStyle => 'යතුරුපුවරු විලාසය';

  @override
  String get keyboardStyleDescription =>
      'පද්ධති විකල්පය ඔබේ රූපවාහිනියේම යතුරුපුවරුව භාවිත කරයි. සම්භාව්ය යනු මුල් Moonfin යතුරුපුවරුවයි. වීදුරු යනු විශාල යතුරු සහිත බොඳ වීදුරු පුවරුවකි. ඇමිණූ විකල්පය තිරයේ පහළ කොටස පුරවන අතර ඔබ ටයිප් කරන දේ යතුරුවලට ඉහළින් පෙන්වයි.';

  @override
  String get keyboardStyleNative => 'පද්ධති';

  @override
  String get keyboardStyleClassic => 'සම්භාව්‍ය';

  @override
  String get keyboardStyleGlass => 'වීදුරු';

  @override
  String get keyboardStyleDocked => 'පහළ රැඳවූ';

  @override
  String get keyboardSpace => 'හිස්තැන';

  @override
  String get keyboardHoldForAccents => 'උච්චාරණ ලකුණු සඳහා ඔබාගෙන සිටින්න';

  @override
  String get keyboardClose => 'වසන්න';

  @override
  String get controller => 'පාලකය';

  @override
  String get gamepadNavigation => 'ගේම්පෑඩ් සංචලනය';

  @override
  String get gamepadNavigationDescription =>
      'සම්බන්ධිත ක්රීඩා පාලකයකින් අවධානය ගෙන යාමට සහ අයිතම තේරීමට ඉඩ දෙන්න';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'වත්මන් Moonfin පෙනුම ඔබ සියලු දෙනාටම ආදරය කර ඇත';

  @override
  String get themeNeonPulse => 'නියොන් ස්පන්දනය';

  @override
  String get themeNeonPulseSubtitle =>
      'මැජෙන්ටා දිලිසීම, සයන් පෙළ සහ ශක්තිමත් ක්‍රෝම් ප්‍රතිවිරෝධය සහිත සින්ත්වේව් මෝස්තරය';

  @override
  String get themeGlass => 'වීදුරු';

  @override
  String get themeGlassSubtitle =>
      'ගලා යන අනුක්‍රමික පසුබිමක්, තුහින තලයන් සහ Apple-නිල් අවධාරකයක් සහිත ද්‍රව-වීදුරු විලාසය';

  @override
  String get theme8BitHero => '8-bit වීරයා';

  @override
  String get theme8BitHeroSubtitle =>
      'ඝන වර්ණාවලියක්, කොටස්-හැඩැති මායිම්, තද සෙවනැලි සහ පික්සල අකුරු සහිත රෙට්‍රෝ පික්සල-කලා විලාසය';

  @override
  String get embyConnectSignInSubtitle => 'ඔබගේ Emby Connect ගිණුමෙන් පුරන්න';

  @override
  String get emailOrUsername => 'ඊමේල් හෝ පරිශීලක නාමය';

  @override
  String get selectAServer => 'සේවාදායකයක් තෝරන්න';

  @override
  String get tryAgain => 'නැවත උත්සාහ කරන්න';

  @override
  String get noLinkedServers =>
      'මෙම Emby Connect ගිණුමට කිසිදු සේවාදායකයක් සම්බන්ධ කර නොමැත';

  @override
  String get invalidEmbyConnectCredentials =>
      'වලංගු නොවන Emby Connect අක්තපත්‍ර';

  @override
  String get invalidEmbyConnectLogin =>
      'වලංගු නොවන Emby Connect පරිශීලක නාමය හෝ මුරපදය';

  @override
  String get embyConnectExchangeNotSupported =>
      'සේවාදායකය Emby Connect හුවමාරුවට සහය නොදක්වයි';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect හෝ තෝරාගත් සේවාදායකය සම්බන්ධ කර ගැනීමේදී ජාල දෝෂයකි';

  @override
  String get signInWithPlex => 'Plex සමඟ පුරන්න';

  @override
  String get plexLinkInstructions =>
      'ඕනෑම උපාංගයකින් plex.tv/link වෙත ගොස් මෙම කේතය ඇතුළත් කරන්න';

  @override
  String get plexOpenLink => 'plex.tv/link විවෘත කරන්න';

  @override
  String get plexWaitingForApproval =>
      'ඔබ කේතය අනුමත කරන තුරු රැඳී සිටිමින්...';

  @override
  String get plexSignInWithPassword => 'මුරපදයක් සමඟ පුරන්න';

  @override
  String get plexVerificationCode => 'සත්යාපන කේතය';

  @override
  String get plexNoServers => 'මෙම ගිණුමේ Plex සේවාදායකයන් හමු නොවීය';

  @override
  String get loadingLinkedServers => 'සම්බන්ධිත සේවාදායකයන් පූරණය කරමින්...';

  @override
  String get connectingToServerEllipsis => 'සේවාදායකයට සම්බන්ධ වෙමින්...';

  @override
  String get noReachableAddress => 'ළඟා විය හැකි ලිපිනයක් සපයා නැත';

  @override
  String get invalidServerExchangeResponse =>
      'සේවාදායක හුවමාරු අන්ත ලක්ෂ්‍යයෙන් වලංගු නොවන ප්‍රතිචාරයක්';

  @override
  String unableToConnectTo(String target) {
    return '$target වෙත සම්බන්ධ විය නොහැක';
  }

  @override
  String get exitApp => 'Moonfin වෙතින් පිටවන්නද?';

  @override
  String get exitAppConfirmation => 'ඔබට පිටවීමට අවශ්‍ය බව විශ්වාසද?';

  @override
  String get exit => 'පිටවෙන්න';

  @override
  String get gameMenu => 'මෙනුව';

  @override
  String get gamePaused => 'විරාම කර ඇත';

  @override
  String get gameSaveState => 'තත්ත්වය සුරකින්න';

  @override
  String get games => 'ක්‍රීඩා';

  @override
  String get gameLoadState => 'තත්ත්වය පූරණය කරන්න';

  @override
  String get gameFastForward => 'වේගයෙන් ඉදිරියට';

  @override
  String get gameOrientation => 'ක්රීඩා දිශානතිය';

  @override
  String get gameOrientationSubtitle => 'ක්රීඩා කරන විට තිරයේ දිශානතිය';

  @override
  String get landscape => 'තිරස්';

  @override
  String get portrait => 'සිරස්';

  @override
  String get gameEmulatorSettings => 'අනුකාරක සැකසීම්';

  @override
  String get gameNoCoreOptions => 'මෙම කෝරයෙහි සකස් කළ හැකි විකල්ප නොමැත.';

  @override
  String get gameHoldToOpenMenu => 'මෙනුව විවෘත කිරීමට තදින් අල්ලාගෙන සිටින්න';

  @override
  String get gameKeepPlaying => 'දිගටම ක්රීඩා කරන්න';

  @override
  String get gameSaveAndExit => 'සුරැක ඉවත් වන්න';

  @override
  String get gameExitGame => 'ක්රීඩාවෙන් ඉවත් වන්න';

  @override
  String get gameSavingBeforeExit => 'සුරකිමින්…';

  @override
  String get gameSaveFailedStillPlaying =>
      'තත්ත්වය සුරැකීමට නොහැකි විය. ක්රීඩාව දිගටම පවතී.';

  @override
  String get gamePlaybackUnsupported =>
      'මෙම උපාංගයේ ක්‍රීඩා ධාවනයට තවම සහාය නොදක්වයි.';

  @override
  String get noHomeRowsLoaded => 'මුල් පේළි කිසිවක් පූරණය කළ නොහැක';

  @override
  String get noHomeRowsHint =>
      'සක්‍රිය නිවාස කොටස් නැවුම් කිරීමට හෝ අඩු කිරීමට උත්සාහ කරන්න.';

  @override
  String get retryHomeRows => 'මුල් පේළි නැවත උත්සාහ කරන්න';

  @override
  String get guide => 'මාර්ගෝපදේශකය';

  @override
  String get recordings => 'පටිගත කිරීම්';

  @override
  String get schedule => 'කාලසටහන';

  @override
  String get series => 'කතාමාලා';

  @override
  String get noItemsFound => 'අයිතම කිසිවක් හමු නොවීය';

  @override
  String get home => 'මුල් පිටුව';

  @override
  String get browseAll => 'සියල්ල බ්‍රවුස් කරන්න';

  @override
  String get genres => 'ප්‍රභේද';

  @override
  String get collectionPlaceholder => 'එකතු කිරීමේ අයිතම මෙහි දිස් වනු ඇත';

  @override
  String get browseByLetter => 'අකුරින් බ්‍රවුස් කරන්න';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'අකාරාදී බ්‍රවුස් මෙහි දිස්වනු ඇත';

  @override
  String get suggestions => 'යෝජනා';

  @override
  String get suggestionsPlaceholder => 'යෝජිත අයිතම මෙහි දිස් වනු ඇත';

  @override
  String get failedToLoadLibraries => 'පුස්තකාල පූරණය කිරීමට අසමත් විය';

  @override
  String get noLibrariesFound => 'පුස්තකාල හමු නොවීය';

  @override
  String get library => 'පුස්තකාලය';

  @override
  String get displaySettings => 'සංදර්ශක සැකසුම්';

  @override
  String get allGenres => 'සියලුම වර්ග';

  @override
  String get noGenresFound => 'ප්‍රභේද හමු නොවිණි';

  @override
  String failedToLoadFolderError(String error) {
    return 'ෆෝල්ඩරය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get thisFolderIsEmpty => 'මෙම ෆෝල්ඩරය හිස් ය';

  @override
  String itemCountLabel(int count) {
    return 'අයිතම $count';
  }

  @override
  String get failedToLoadFavorites => 'ප්‍රියතමයන් පූරණය කිරීමට අසමත් විය';

  @override
  String get retry => 'නැවත උත්සාහ කරන්න';

  @override
  String get noFavoritesYet => 'තවමත් ප්‍රියතමයන් නැත';

  @override
  String get favorites => 'ප්රියතම';

  @override
  String totalCountItems(int count) {
    return 'අයිතම $count';
  }

  @override
  String get continuing => 'දිගටම කරගෙන යනවා';

  @override
  String get ended => 'අවසන්';

  @override
  String get seriesStatusUnreleased => 'නිකුත් නොවූ';

  @override
  String get sortAndFilter => 'වර්ග කිරීම සහ පෙරීම';

  @override
  String get type => 'ටයිප් කරන්න';

  @override
  String get sortBy => 'අනුව තෝරන්න';

  @override
  String get display => 'ප්රදර්ශනය කරන්න';

  @override
  String get imageType => 'රූප වර්ගය';

  @override
  String get posterSize => 'පෝස්ටර් ප්රමාණය';

  @override
  String get small => 'කුඩා';

  @override
  String get medium => 'මධ්යම';

  @override
  String get large => 'විශාල';

  @override
  String get extraLarge => 'අති විශාල';

  @override
  String get uiScaleGrandparents => 'ආච්චිලා සීයලා';

  @override
  String get uiScaleGreatGrandparents => 'මී මුත්තන්';

  @override
  String get scrollDirection => 'අනුචලන දිශාව';

  @override
  String get scrollDirectionVertical => 'සිරස්';

  @override
  String get scrollDirectionHorizontal => 'තිරස්';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ප්‍රභේද';
  }

  @override
  String get views => 'දසුන්';

  @override
  String get albums => 'ඇල්බම';

  @override
  String get albumArtists => 'ඇල්බම කලාකරුවන්';

  @override
  String get artists => 'කලාකරුවන්';

  @override
  String get bookmarks => 'පිටු සලකුණු';

  @override
  String get noSavedBookmarks =>
      'මෙම මාතෘකාව සඳහා තවමත් සුරැකි පිටු සලකුණු නොමැත.';

  @override
  String get openBook => 'විවෘත පොත';

  @override
  String get chapter => 'පරිච්ඡේදය';

  @override
  String get page => 'පිටුව';

  @override
  String get bookmark => 'පිටු සලකුණ';

  @override
  String get justNow => 'මේ දැන්';

  @override
  String minutesAgo(int count) {
    return 'මිනි. $countකට පෙර';
  }

  @override
  String hoursAgo(int count) {
    return 'පැය $countකට පෙර';
  }

  @override
  String daysAgo(int count) {
    return 'දින $countකට පෙර';
  }

  @override
  String get discoverySubjects => 'සොයාගැනීම් විෂයයන්';

  @override
  String get apply => 'යොදන්න';

  @override
  String get openLink => 'සබැඳිය විවෘත කරන්න';

  @override
  String get scanWithYourPhone => 'ඔබගේ දුරකථනයෙන් ස්කෑන් කරන්න';

  @override
  String get audiobookGenres => 'ශ්‍රව්‍ය පොත් ප්‍රභේද';

  @override
  String get scrollLeft => 'වමට අනුචලනය කරන්න';

  @override
  String get scrollRight => 'දකුණට අනුචලනය කරන්න';

  @override
  String get scrollToTop => 'ඉහළට අනුචලනය කරන්න';

  @override
  String get couldNotLoadGenre => 'මෙම ප්‍රභේදය දැන් පූරණය කළ නොහැක.';

  @override
  String get continueReading => 'දිගටම කියවන්න';

  @override
  String get savedHighlights => 'සුරැකි උද්දීපනය';

  @override
  String get continueListening => 'දිගටම සවන් දෙන්න';

  @override
  String get listen => 'සවන් දෙන්න';

  @override
  String get resume => 'දිගටම කරගෙන යන්න';

  @override
  String get failedToLoadLibrary => 'පුස්තකාලය පූරණය කිරීමට අසමත් විය';

  @override
  String get popularNow => 'දැන් ජනප්‍රියයි';

  @override
  String get savedForLater => 'පසුව සඳහා සුරැකිණි';

  @override
  String get topListens => 'ඉහළම සවන්දෙන්නන්';

  @override
  String get unreadDiscoveries => 'නොකියවූ සොයාගැනීම්';

  @override
  String get pickUpAgain => 'නැවත ලබාගන්න';

  @override
  String get bookHighlightsDescription =>
      'උද්දීපනය, ප්‍රියතමයන් හෝ කියවීමේ ප්‍රගතිය සහිත ඔබේ පොත්.';

  @override
  String get handPickedFromLibrary => 'ඔබගේ පුස්තකාලයෙන් අතින් තෝරා ගන්නා ලදී.';

  @override
  String get handPickedFromListeningQueue =>
      'ඔබගේ සවන්දීමේ පෝලිමෙන් අතින් තෝරා ගන්නා ලදී.';

  @override
  String get booksWithHighlights =>
      'උද්දීපනය, ප්‍රියතමයන් හෝ කියවීමේ ප්‍රගතිය සහිත පොත්.';

  @override
  String get jumpBackNarration =>
      'ඔබේ ස්ථානය සඳහා දඩයම් නොකර නැවත ආඛ්‍යානය වෙත පනින්න.';

  @override
  String get unreadBooksReady => 'ඊළඟ නිහඬ පැය සඳහා නොකියවූ පොත් සූදානම්.';

  @override
  String get quickAccessFavorites => 'ඔබ නැවත එන පොත් වෙත ඉක්මන් ප්‍රවේශය.';

  @override
  String get searchAudiobooks => 'ඕඩියෝ පොත් සොයන්න';

  @override
  String get searchYourLibrary => 'ඔබේ පුස්තකාලය සොයන්න';

  @override
  String get pickUpStory => 'ඔයා නවත්තපු තැනින් කතාව ගන්න';

  @override
  String get savedPlacesChapters => 'ඔබගේ සුරැකි ස්ථාන සහ නිම නොකළ පරිච්ඡේද';

  @override
  String authorsCount(int count) {
    return 'කතුවරුන් $count';
  }

  @override
  String genresCount(int count) {
    return 'ප්‍රභේද $count';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% සම්පූර්ණයි';
  }

  @override
  String get readyWhenYouAre => 'ඔබ සිටින විට සූදානම්';

  @override
  String get details => 'විස්තර';

  @override
  String get listeningRoom => 'සවන්දීමේ කාමරය';

  @override
  String get bookmarksAndProgress => 'පිටු සලකුණු සහ ප්‍රගතිය';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'කියවීම මුල් කරගත් පිරික්සීම සඳහා සකසන ලද මාතෘකා $countක්.';
  }

  @override
  String get titles => 'මාතෘකා';

  @override
  String get allTitles => 'සියලුම මාතෘකා';

  @override
  String get authors => 'කතුවරුන්';

  @override
  String get browseByAuthor => 'කර්තෘ විසින් පිරික්සන්න';

  @override
  String get browseByGenre => 'ප්‍රභේදය අනුව බ්‍රවුස් කරන්න';

  @override
  String get discover => 'සොයා ගන්න';

  @override
  String get noBookmarkedItems => 'තවමත් පිටු සලකුණු කළ අයිතම නැත';

  @override
  String get nothingMatchesSection =>
      'මෙම කොටසට තවමත් කිසිවක් ගැලපෙන්නේ නැත. වෙනත් ටැබයක් උත්සාහ කරන්න හෝ පුස්තකාල සමමුහුර්ත කිරීම අවසන් වූ පසු ආපසු එන්න.';

  @override
  String get audiobooks => 'ශ්රව්ය පොත්';

  @override
  String noLabelFound(String label) {
    return '$label හමු නොවීය';
  }

  @override
  String get folder => 'ෆෝල්ඩරය';

  @override
  String get filters => 'පෙරහන්';

  @override
  String get readingStatus => 'කියවීමේ තත්ත්වය';

  @override
  String get playedStatus => 'වාදනය කළ තත්ත්වය';

  @override
  String get readStatus => 'කියවන්න';

  @override
  String get watched => 'නරඹා ඇත';

  @override
  String get unread => 'නොකියවූ';

  @override
  String get unwatched => 'නරඹා නැත';

  @override
  String get seriesStatus => 'මාලාවේ තත්ත්වය';

  @override
  String get allLibraries => 'සියලුම පුස්තකාල';

  @override
  String get books => 'පොත්';

  @override
  String get latestBooks => 'නවතම පොත්';

  @override
  String get latestAudiobooks => 'නවතම ශ්‍රව්‍ය පොත්';

  @override
  String get latestComics => 'නවතම කොමික්';

  @override
  String get comics => 'චිත්රකතා';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පොත් $count',
      one: 'පොත 1',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'පොත';

  @override
  String get bookFormatAudiobook => 'ශ්‍රව්‍ය පොත';

  @override
  String get bookFormatComic => 'චිත්රකතාව';

  @override
  String get noBooksFound => 'මෙම කතුවරයා සඳහා පොත් කිසිවක් හමු නොවීය.';

  @override
  String get noBooksFoundDescription =>
      'මෙම පුස්තකාලයේ තවමත් පොත්, ශ්රව්ය පොත් හෝ චිත්රකතා කිසිවක් නොමැත.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% කියවා ඇත';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time ඉතිරියි';
  }

  @override
  String get bookHeroRead => 'කියවන්න';

  @override
  String get bookHeroListen => 'අසන්න';

  @override
  String get author => 'කර්තෘ';

  @override
  String get unknownAuthor => 'නොදන්නා කර්තෘ';

  @override
  String get uncategorized => 'වර්ගීකරණය නොකළ';

  @override
  String get overview => 'දළ විශ්ලේෂණය';

  @override
  String get noLibrivoxDescription =>
      'මෙම මාතෘකාව සඳහා තවමත් LibriVox විසින් විස්තරයක් සපයා නැත.';

  @override
  String get readers => 'පාඨකයින්';

  @override
  String get openLinks => 'සබැඳි විවෘත කරන්න';

  @override
  String get librivoxPage => 'LibriVox පිටුව';

  @override
  String get internetArchive => 'අන්තර්ජාල ලේඛනාගාරය';

  @override
  String get rssFeed => 'RSS සංග්‍රහය';

  @override
  String get downloadZip => 'Zip බාගන්න';

  @override
  String sectionCountLabel(int count) {
    return 'කොටස් $count';
  }

  @override
  String firstPublished(int year) {
    return 'මුලින්ම ප්‍රකාශිත $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'මෙම මාතෘකාව සඳහා තවමත් Open Library වෙතින් දළ විශ්ලේෂණයක් නොමැත.';

  @override
  String get subjects => 'විෂයන්';

  @override
  String get all => 'සියල්ල';

  @override
  String booksCount(int count) {
    return 'පොත් $count';
  }

  @override
  String get couldNotLoadSubject => 'මෙම විෂය දැන් පූරණය කළ නොහැක.';

  @override
  String get audiobookDetails => 'Audiobook විස්තර';

  @override
  String authorsCountTitle(int count) {
    return 'කතුවරුන් $count';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ශ්‍රව්‍ය පොත් $count',
      one: 'ශ්‍රව්‍ය පොත 1',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ධාවන ලැයිස්තුව';

  @override
  String get itemListPlaceholder => 'අයිතම ලැයිස්තුව මෙහි දිස්වනු ඇත';

  @override
  String get failedToLoad => 'පූරණය කිරීමට අසමත් විය';

  @override
  String get delete => 'මකන්න';

  @override
  String get save => 'සුරකින්න';

  @override
  String get moreLikeThis => 'තවත් මේ වගේ';

  @override
  String get castAndCrew => 'රංගන ශිල්පීන් සහ කණ්ඩායම';

  @override
  String get collection => 'එකතුව';

  @override
  String get episodes => 'කථාංග';

  @override
  String get nextUp => 'ඊළඟට';

  @override
  String get seasons => 'වාර';

  @override
  String get chapters => 'පරිච්ඡේද';

  @override
  String get features => 'විශේෂාංග';

  @override
  String get movies => 'චිත්රපට';

  @override
  String get musicVideos => 'සංගීත වීඩියෝ';

  @override
  String get other => 'වෙනත්';

  @override
  String get discography => 'ඩිස්කෝග්‍රැෆි';

  @override
  String get similarArtists => 'සමාන කලාකරුවන්';

  @override
  String get tableOfContents => 'අන්තර්ගත වගුව';

  @override
  String get tracklist => 'ධාවන ලැයිස්තුව';

  @override
  String discNumber(int number) {
    return 'තැටිය $number';
  }

  @override
  String get biography => 'චරිතාපදානය';

  @override
  String get authorDetails => 'කර්තෘ විස්තර';

  @override
  String get noOverviewAvailable =>
      'මෙම මාතෘකාව සඳහා තවමත් දළ විශ්ලේෂණයක් නොමැත.';

  @override
  String get noBiographyAvailable => 'මෙම කතුවරයා සඳහා චරිතාපදානයක් නොමැත.';

  @override
  String get unableToLoadAuthorDetails => 'දැන් කර්තෘ විස්තර පූරණය කළ නොහැක.';

  @override
  String published(int year) {
    return 'ප්‍රකාශිත $year';
  }

  @override
  String get publicationDateUnknown => 'ප්‍රකාශන දිනය නොදනී';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වාර $count',
      one: 'වාරය 1',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$timeට අවසන් වේ';
  }

  @override
  String get items => 'අයිතම';

  @override
  String get extras => 'අමතර';

  @override
  String get additionalParts => 'අමතර කොටස්';

  @override
  String get behindTheScenes => 'තිර පිටුපස';

  @override
  String get deletedScenes => 'ඉවත් කළ දර්ශන';

  @override
  String get featurettes => 'විශේෂාංග';

  @override
  String get interviews => 'සම්මුඛ සාකච්ඡා';

  @override
  String get scenes => 'දර්ශන';

  @override
  String get shorts => 'කෙටි චිත්‍රපට';

  @override
  String get trailers => 'ට්‍රේලර්';

  @override
  String timeRemaining(String time) {
    return '$time ඉතිරියි';
  }

  @override
  String endsIn(String time) {
    return '$timeකින් අවසන් වේ';
  }

  @override
  String get view => 'බලන්න';

  @override
  String get resumeReading => 'කියවීම නැවත ආරම්භ කරන්න';

  @override
  String get read => 'කියවන්න';

  @override
  String resumeFrom(String position) {
    return '$position සිට දිගටම කරන්න';
  }

  @override
  String get play => 'වාදනය කරන්න';

  @override
  String get startOver => 'නැවත ආරම්භ කරන්න';

  @override
  String get restart => 'යළි අරඹන්න';

  @override
  String get readOffline => 'නොබැඳි කියවන්න';

  @override
  String get playOffline => 'නොබැඳි ලෙස සෙල්ලම් කරන්න';

  @override
  String get audio => 'ශ්රව්ය උපකරණ';

  @override
  String get subtitles => 'උපසිරැසි';

  @override
  String get version => 'අනුවාදය';

  @override
  String get cast => 'කාස්ට් කරන්න';

  @override
  String get castMembers => 'කාස්ට් කරන්න';

  @override
  String get trailer => 'ට්‍රේලරය';

  @override
  String get finished => 'අවසන්';

  @override
  String get favorited => 'ප්රියතම';

  @override
  String get favorite => 'ප්රියතම';

  @override
  String get playlist => 'ධාවන ලැයිස්තුව';

  @override
  String get downloaded => 'බාගත කර ඇත';

  @override
  String get finalizingDownload => 'අවසන් කරමින්…';

  @override
  String get queuedDownload => 'පෝලිමේ';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'තවත් $count ක් පෝලිමේ',
      one: 'තවත් $count ක් පෝලිමේ',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'සියල්ල බාගත කරන්න';

  @override
  String get download => 'බාගන්න';

  @override
  String get deleteDownloaded => 'මකන්න බාගත කර ඇත';

  @override
  String get goToSeries => 'මාලාව වෙත යන්න';

  @override
  String get goToAlbum => 'ඇල්බමය වෙත යන්න';

  @override
  String get goToArtist => 'කලාකරු වෙත යන්න';

  @override
  String get goToAlbumOrArtist => 'ඇල්බමය හෝ කලාකරු වෙත යන්න';

  @override
  String get editMetadata => 'පාරදත්ත සංස්කරණය කරන්න';

  @override
  String get less => 'අඩු';

  @override
  String get more => 'තව';

  @override
  String get deleteItem => 'අයිතමය මකන්න';

  @override
  String get deletePlaylist => 'ධාවන ලැයිස්තුව මකන්න';

  @override
  String get deletePlaylistMessage => 'මෙම ධාවන ලැයිස්තුව සේවාදායකයෙන් මකන්නද?';

  @override
  String get deleteItemMessage => 'මෙම අයිතමය සේවාදායකයෙන් මකන්නද?';

  @override
  String get failedToDeletePlaylist => 'ධාවන ලැයිස්තුව මැකීමට අසමත් විය';

  @override
  String get failedToDeleteItem => 'අයිතමය මැකීමට අසමත් විය';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'මකා දැමීමේ මෙහෙයුම පහත දෝෂය සමඟ අසාර්ථක විය: $error';
  }

  @override
  String get renamePlaylist => 'ධාවන ලැයිස්තුව නැවත නම් කරන්න';

  @override
  String get playlistName => 'ධාවන ලැයිස්තුවේ නම';

  @override
  String get deleteDownloadedAlbum => 'බාගත කළ ඇල්බමය මකන්න';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" සඳහා බාගත කළ ගීත මකන්නද?';
  }

  @override
  String get downloadedTracksDeleted => 'බාගත කළ ගීත මකා ඇත';

  @override
  String get downloadedTracksDeleteFailed =>
      'සමහර බාගත කළ පීලි මකා දැමිය නොහැක';

  @override
  String get noTracksLoaded => 'ධාවන පථයක් පූරණය කර නැත';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel පූරණය කර නැත';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title බාගත කරමින් (අයිතම $count)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'ඔබට \"$name\" සේවාදායකයෙන් මකා දැමීමට අවශ්‍ය බව විශ්වාසද? මෙම ක්‍රියාව අහෝසි කළ නොහැක.';
  }

  @override
  String get itemDeleted => 'අයිතමය මකා ඇත';

  @override
  String get noPlayableTrailerFound => 'වාදනය කළ හැකි ට්‍රේලරයක් හමු නොවිණි.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'සහාය නොදක්වන පොත් ආකෘතියකි: .$extension';
  }

  @override
  String get audioTrack => 'ශ්‍රව්‍ය පථය';

  @override
  String get noOtherAudioTracks => 'වෙනත් ශ්රව්ය පථ නැත';

  @override
  String get subtitleTrack => 'උපසිරැසි පථය';

  @override
  String get none => 'කිසිවක් නැත';

  @override
  String get downloadSubtitlesLabel => 'උපසිරැසි බාගන්න...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles ප්ලගිනය භාවිතයෙන් සොයන්න';

  @override
  String get downloadSubtitles => 'උපසිරැසි බාගන්න';

  @override
  String get searchingSubtitles => 'උපසිරැසි සොයමින්…';

  @override
  String get fetchingSubtitles => 'උපසිරැසි ලබා ගනිමින්';

  @override
  String get downloadingSubtitle => 'උපසිරැසි බාගත කරමින්…';

  @override
  String get selectedSubtitleInvalid => 'තෝරාගත් උපසිරැසිය වලංගු නොවේ.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'උපසිරැසි බාගත කර තෝරා ගන්නා ලදී: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'උපසිරැසි බාගත කර ඇත. Jellyfin අයිතමය නැවුම් කරන අතරතුර දිස් වීමට මොහොතක් ගත විය හැක.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language සඳහා දුරස්ථ උපසිරැසි හමු නොවීය.';
  }

  @override
  String get selectVersion => 'අනුවාදය තෝරන්න';

  @override
  String versionNumber(int number) {
    return 'අනුවාදය $number';
  }

  @override
  String get downloadAllQuality => 'සියල්ල බාගත කරන්න - ගුණාත්මක';

  @override
  String get downloadQuality => 'ගුණාත්මක බාගන්න';

  @override
  String get downloadQualityHigh => 'ඉහළ';

  @override
  String get downloadQualityMedium => 'මධ්යම';

  @override
  String get downloadQualityLow => 'අඩුයි';

  @override
  String get downloadQualityMobile => 'ජංගම';

  @override
  String get originalFileNoReencoding => 'මුල් ගොනුව, නැවත කේතනය කිරීමක් නොමැත';

  @override
  String get originalFilesNoReencoding => 'මුල් ගොනු, නැවත කේතනය කිරීමක් නොමැත';

  @override
  String get noEpisodesLoaded => 'කථාංග කිසිවක් පූරණය කර නැත';

  @override
  String get downloadScopeTitle => 'බාගත කළ යුතු දෑ';

  @override
  String get downloadAllEpisodes => 'සියලුම කොටස්';

  @override
  String get downloadUnwatchedEpisodes => 'නොනැරඹූ සියලුම කොටස්';

  @override
  String get downloadAllMovies => 'සියලුම චිත්රපට';

  @override
  String get downloadUnwatchedMovies => 'නොනැරඹූ සියලුම චිත්රපට';

  @override
  String get downloadAllItems => 'සියලුම අයිතම';

  @override
  String get downloadUnwatchedItems => 'නොනැරඹූ සියලුම අයිතම';

  @override
  String get downloadScopeLoading => 'අයිතම පූරණය වෙමින්...';

  @override
  String get downloadScopeLoadFailed =>
      'බාගත කිරීම සඳහා අයිතම පූරණය කළ නොහැකි විය';

  @override
  String downloadEstimateTotal(String size) {
    return 'මුළු ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total න් $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'මුළු $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'නොදන්නා $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name බාගත කරමින් ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'බාගත කළ ගොනු මකන්න';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel සඳහා දේශීය ගොනු මකන්නද?\n\nමෙය ගබඩා ඉඩ නිදහස් කරයි. ඔබට පසුව නැවත බාගත කළ හැක.';
  }

  @override
  String get downloadedFilesDeleted => 'බාගත කළ ගොනු මකා ඇත';

  @override
  String get failedToDeleteFiles => 'ගොනු මැකීමට අසමත් විය';

  @override
  String get deleteFiles => 'ගොනු මකන්න';

  @override
  String get director => 'අධ්යක්ෂක';

  @override
  String get starring => 'රංගනයෙන්';

  @override
  String get directors => 'අධ්‍යක්ෂවරු';

  @override
  String get writer => 'රචකයා';

  @override
  String get writers => 'තිර රචකයන්';

  @override
  String get episodeDirector => 'කොටසේ අධ්යක්ෂ';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (කොටසේ අධ්යක්ෂ)';
  }

  @override
  String get episodeWriter => 'කොටසේ රචකයා';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (කොටසේ රචකයා)';
  }

  @override
  String get guestStar => 'ආරාධිත තරුව';

  @override
  String guestStarWithRole(String role) {
    return '$role (ආරාධිත තරුව)';
  }

  @override
  String get studio => 'ස්ටුඩියෝව';

  @override
  String studioMoreCount(int count) {
    return 'තවත් +$count';
  }

  @override
  String totalEpisodes(int count) {
    return 'කථාංග $count';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'කථාංගය $number';
  }

  @override
  String chapterNumber(int number) {
    return 'පරිච්ඡේදය $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ගීත $count',
      one: 'ගීතය 1',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පරිච්ඡේද $count',
      one: 'පරිච්ඡේදය 1',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'උපත $date';
  }

  @override
  String died(String date) {
    return 'මිය ගියේ $date';
  }

  @override
  String age(int age) {
    return 'වයස $age';
  }

  @override
  String get showLess => 'අඩුවෙන් පෙන්වන්න';

  @override
  String get readMore => 'තවත් කියවන්න';

  @override
  String get shuffle => 'කලවම් කරන්න';

  @override
  String get shuffleAll => 'සියල්ල අහඹු ලෙස වාදනය කරන්න';

  @override
  String get shuffleAllMusic => 'සියලු සංගීතය කලවම් කර වාදනය කරන්න';

  @override
  String get carSignInPrompt => 'ඔබේ දුරකථනයෙන් Moonfin වෙත පුරන්න';

  @override
  String get carServerUnreachable => 'ඔබේ සේවාදායකයට ළඟා විය නොහැක';

  @override
  String get carListenNow => 'දැන් අසන්න';

  @override
  String get carRecentlyPlayed => 'මෑතකදී වාදනය කළ';

  @override
  String get carInstantMix => 'ක්ෂණික මිශ්රණය';

  @override
  String downloadsCount(int count) {
    return 'බාගැනීම් $count';
  }

  @override
  String get perfectMatch => 'පරිපූර්ණ ගැලපීම';

  @override
  String get aiTranslated => 'AI පරිවර්තිත';

  @override
  String get machineTranslated => 'යන්ත්ර පරිවර්තිත';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'මොනෝ';

  @override
  String get stereo => 'ස්ටීරියෝ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'දුරස්ථ උපසිරැසි $action සඳහා මෙම පරිශීලකයාට Jellyfin උපසිරැසි කළමනාකරණ අවසරය අවශ්‍ය වේ.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'දුරස්ථ උපසිරැසි $action සඳහා මෙම අයිතමය සේවාදායකයේ හමු නොවීය.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'දුරස්ථ උපසිරැසි $action අසාර්ථක විය: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'දුරස්ථ උපසිරැසි $action අසාර්ථක විය (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'දුරස්ථ උපසිරැසි $action කිරීමට අසමත් විය.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" සඳහා බාගත කළ සියලු කථාංග';
  }

  @override
  String get deleteSeasonFiles => 'මෙම වාරයේ සියලුම බාගත් කථාංග';

  @override
  String get stillWatching => 'තාම බලනවද?';

  @override
  String get unableToLoadTrailerStream => 'ට්‍රේලර් ප්‍රවාහය පූරණය කළ නොහැක.';

  @override
  String get trailerTimedOut => 'ප්‍රචාරක පටය පූරණය කිරීමේදී කල් ඉකුත් විය.';

  @override
  String get playbackFailedForTrailer =>
      'මෙම ට්‍රේලරය සඳහා පසුධාවනය අසාර්ථක විය.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'නොබැඳි නැවත ධාවනය අතරතුර විකාශනය ලබා ගත නොහැක.';

  @override
  String castActionFailed(String label, String error) {
    return '$label ක්‍රියාව අසාර්ථක විය: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'කාස්ට් හඬ පරිමාව සැකසීමට අසමත් විය: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label පාලන';
  }

  @override
  String get deviceVolume => 'උපාංග පරිමාව';

  @override
  String get unavailable => 'ලබා ගත නොහැක';

  @override
  String get pause => 'විරාමය';

  @override
  String get syncPosition => 'සමමුහුර්ත ස්ථානය';

  @override
  String stopCast(String label) {
    return '$label නවත්වන්න';
  }

  @override
  String get playerQueue => 'පසුධාවන පෝලිම';

  @override
  String get playerPreviousQueueItem => 'පෝලිමේ පෙර අයිතමය';

  @override
  String get playerNextQueueItem => 'පෝලිමේ ඊළඟ අයිතමය';

  @override
  String get queueIsEmpty => 'පෝලිම හිස්';

  @override
  String trackNumber(int number) {
    return 'ගීතය $number';
  }

  @override
  String get remotePlayback => 'දුරස්ථ නැවත ධාවනය';

  @override
  String get castingToGoogleCast => 'Google Cast වෙත විකාශනය කිරීම';

  @override
  String get castingViaAirPlay => 'AirPlay හරහා වාත්තු කිරීම';

  @override
  String get castingViaDlna => 'DLNA හරහා වාත්තු කිරීම';

  @override
  String secondsCount(int seconds) {
    return 'තත්පර $seconds';
  }

  @override
  String get longPressToUnlock => 'අගුලු හැරීමට දිගු ඔබන්න';

  @override
  String get off => 'අක්‍රියයි';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ඔටෝ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ශ්‍රව්‍ය ප්‍රමාදය';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'උපසිරැසි ප්‍රමාදය';

  @override
  String get reset => 'යළි සකසන්න';

  @override
  String get unknown => 'නොදන්නා';

  @override
  String get unknownSize => 'නොදන්නා ප්රමාණය';

  @override
  String get unknownCodec => 'නොදන්නා කෝඩෙක්';

  @override
  String get playbackInformation => 'පසුධාවන තොරතුරු';

  @override
  String get showMpvStats => 'mpv සංඛ්යාලේඛන පෙන්වන්න (Shift+I)';

  @override
  String get hideMpvStats => 'mpv සංඛ්යාලේඛන සඟවන්න (Shift+I)';

  @override
  String get showPlaybackStats => 'පසුධාවන සංඛ්යාලේඛන පෙන්වන්න';

  @override
  String get hidePlaybackStats => 'පසුධාවන සංඛ්යාලේඛන සඟවන්න';

  @override
  String get playbackStatsNetworkActivity => 'ජාල ක්රියාකාරිත්වය';

  @override
  String get playbackStatsBufferHealth => 'බෆර් තත්ත්වය';

  @override
  String get playbackStatsBufferMemory => 'බෆර් මතකය';

  @override
  String get playbackStatsRebuffers => 'නැවත බෆර් වීම්';

  @override
  String get keyboardShortcutsTitle => 'යතුරුපුවරු කෙටිමං';

  @override
  String get keyboardShortcutsSubtitle =>
      'යෙදුම, වීඩියෝ වාදකය සහ කියවනය සඳහා යතුරු';

  @override
  String get keyboardShortcutsPlayerHint =>
      'වීඩියෝවක් වාදනය වන විට වාදකයෙන් ඉවත් නොවී මෙම ලැයිස්තුව බැලීමට ? හෝ F1 ඔබන්න.';

  @override
  String get keyboardShortcutsSectionApp => 'සෑම තැනකම';

  @override
  String get keyboardShortcutsSectionAppScope => 'ඕනෑම තිරයක';

  @override
  String get keyboardShortcutsSectionPlayer => 'වීඩියෝ වාදකය';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'වීඩියෝවක් විවෘතව, වාදනය වෙමින් හෝ විරාම කර ඇති විට';

  @override
  String get keyboardShortcutsSectionReader => 'පොත් සහ කොමික් කියවනය';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'පොතක් හෝ කොමික් පොතක් කියවන විට';

  @override
  String get keyNameArrowKeys => 'ඊතල යතුරු';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'පසුඉඩ';

  @override
  String get keyNameDelete => 'මකන්න';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'මුල් පිටුව';

  @override
  String get keyNameEnd => 'අවසානය';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'ස්ක්රෝල් රෝදය';

  @override
  String get shortcutMoveFocus => 'අයිතම අතර ගමන් කරන්න';

  @override
  String get shortcutActivate => 'තෝරාගත් අයිතමය විවෘත කරන්න';

  @override
  String get shortcutGoBack => 'ආපසු යන්න';

  @override
  String get shortcutToggleFullscreen => 'පූර්ණ තිරය සක්රිය හෝ අක්රිය කරන්න';

  @override
  String get shortcutQuit => 'Moonfin වසන්න';

  @override
  String get shortcutPlayPause => 'වාදනය හෝ විරාමය';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'පාලන පෙන්වන්න, දැනටමත් පෙන්වා ඇත්නම් වාදනය/විරාමය';

  @override
  String get shortcutSeekBack =>
      'පසුපසට යන්න (වැඩි දුරක් පැනීමට ඔබාගෙන සිටින්න)';

  @override
  String get shortcutSeekForward =>
      'ඉදිරියට යන්න (වැඩි දුරක් පැනීමට ඔබාගෙන සිටින්න)';

  @override
  String get shortcutVolumeUp => 'ශබ්දය වැඩි කරන්න';

  @override
  String get shortcutVolumeDown => 'ශබ්දය අඩු කරන්න';

  @override
  String get shortcutMute => 'ශබ්දය නිහඬ හෝ සක්රිය කරන්න';

  @override
  String get shortcutToggleSubtitles => 'උපසිරැසි සක්රිය හෝ අක්රිය කරන්න';

  @override
  String get shortcutSlower => 'වේගය අඩු කරන්න';

  @override
  String get shortcutFaster => 'වේගය වැඩි කරන්න';

  @override
  String get shortcutPlaybackInfo => 'පසුධාවන තොරතුරු පෙන්වන්න';

  @override
  String get shortcutMpvStats => 'mpv සංඛ්යාලේඛන සක්රිය හෝ අක්රිය කරන්න';

  @override
  String get shortcutRecropBlackBars => 'කළු තීරු නැවත කපන්න';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'පූර්ණ තිරයෙන් ඉවත් වන්න, පූර්ණ තිරයේ නොමැති නම් නවත්වන්න';

  @override
  String get shortcutHideControls => 'පාලන සඟවන්න';

  @override
  String get shortcutStopPlayback => 'පසුධාවනය නවත්වන්න';

  @override
  String get shortcutNextItem => 'මීළඟ අයිතමය';

  @override
  String get shortcutPreviousItem => 'පෙර අයිතමය';

  @override
  String get shortcutSkipSegment => 'පෙන්වන විට ආරම්භය හෝ නාමාවලිය මඟහරින්න';

  @override
  String get shortcutShowShortcuts => 'මෙම ලැයිස්තුව පෙන්වන්න';

  @override
  String get shortcutNextPage => 'මීළඟ පිටුව';

  @override
  String get shortcutPreviousPage => 'පෙර පිටුව';

  @override
  String get shortcutScrollPage => 'පිටුව ස්ක්රෝල් කරන්න (විද්යුත් පොත්)';

  @override
  String get shortcutFirstPage => 'පළමු පිටුව, හෝ පරිච්ඡේදයේ ආරම්භය';

  @override
  String get shortcutLastPage => 'අවසාන පිටුව, හෝ පරිච්ඡේදයේ අවසානය';

  @override
  String get shortcutZoom => 'විශාල හෝ කුඩා කරන්න (කොමික්)';

  @override
  String get shortcutResetZoom => 'විශාලනය යළි සකසන්න (කොමික්)';

  @override
  String get playback => 'නැවත ධාවනය';

  @override
  String get playMethod => 'ක්‍රීඩා ක්‍රමය';

  @override
  String get directPlay => 'සෘජු වාදනය';

  @override
  String get directStream => 'සෘජු ධාරාව';

  @override
  String get transcoding => 'ට්‍රාන්ස්කෝඩිං';

  @override
  String get transcodeReasons => 'ට්‍රාන්ස්කෝඩ් හේතු';

  @override
  String get player => 'වාදකය';

  @override
  String get container => 'කන්ටේනර්';

  @override
  String get bitrate => 'බිට්රේට්';

  @override
  String get video => 'වීඩියෝ';

  @override
  String get resolution => 'විභේදනය';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'වීඩියෝ රෙන්ඩරය';

  @override
  String get videoRendererDescription =>
      'වෙනම කවුළුව වඩාත්ම සුමට චලනය ලබා දෙන අතර HDR කිසිදු වෙනසකින් තොරව තිරය වෙත යවයි. වීඩියෝව නිසි ලෙස ක්රියා නොකරන්නේ නම් වෙනත් විකල්පයක් උත්සාහ කරන්න.';

  @override
  String get videoRendererNativeWindow => 'වෙනම කවුළුව (නිර්දේශිතයි)';

  @override
  String get videoRendererNativeHdrOnly => 'HDR සඳහා පමණක් වෙනම කවුළුව';

  @override
  String get videoRendererInApp => 'යෙදුම තුළ (පැරණි)';

  @override
  String get track => 'පථය';

  @override
  String get channels => 'නාලිකා';

  @override
  String get format => 'ආකෘතිය';

  @override
  String get external => 'බාහිර';

  @override
  String get embedded => 'කාවැද්දූ';

  @override
  String castSessionError(String protocol) {
    return '$protocol සැසි දෝෂයකි';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'පොතේ විස්තර පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'යෙදුම තුළ EPUB විදැහුම්කරණය තවමත් මෙම වේදිකාවේ නොමැත.';

  @override
  String get bookReadingUnavailableTitle => 'Apple TV මත පොත් කියවිය නොහැක';

  @override
  String get bookReadingUnavailableMessage =>
      'එය කියවීමට දුරකථනයක, ටැබ්ලටයක හෝ පරිගණකයක Moonfin තුළින් විවෘත කරන්න. ශ්රව්ය පොත් තවමත් මෙහි වාදනය වේ.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'මෙම ආකෘතිය (.$extension) තවම යෙදුම තුළ පෙන්විය නොහැක.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'කාවැද්දූ ලේඛන විදැහුම්කරණය මෙම වේදිකාවේ නොමැත.';

  @override
  String get couldNotOpenExternalViewer => 'බාහිර බලන්නා විවෘත කළ නොහැකි විය.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'යෙදුම තුළ ඇති කියවනය විවෘත කිරීමට අසමත් විය: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label හි පිටු සලකුණ දැනටමත් සුරකිනු ලැබ ඇත.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'පිටු සලකුණ එක් කරන ලදී: $label';
  }

  @override
  String get noBookmarksYet =>
      'තවමත් පිටු සලකුණු නොමැත.\nඔබේ ස්ථානය සුරැකීමට කියවීමේදී පිටුසන් නිරූපකය තට්ටු කරන්න.';

  @override
  String get noTableOfContentsAvailable => 'පටුන නොමැත';

  @override
  String pageLabel(int number) {
    return 'පිටුව $number';
  }

  @override
  String get position => 'තනතුර';

  @override
  String get bookReader => 'පොත් කියවන්නා';

  @override
  String formatExtension(String extension) {
    return 'ආකෘතිය: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% කියවා ඇත';
  }

  @override
  String get updating => 'යාවත්කාලීන කරමින්...';

  @override
  String get markUnread => 'නොකියවූ ලකුණු කරන්න';

  @override
  String get markAsRead => 'කියවූ ලෙස ලකුණු කරන්න';

  @override
  String get reloadReader => 'රීඩර් රීඩර්';

  @override
  String get noPagesFound => 'පිටු කිසිවක් හමු නොවීය.';

  @override
  String get failedToDecodePageImage => 'පිටු රූපය විකේතනය කිරීමට අසමත් විය.';

  @override
  String resetZoom(String zoom) {
    return 'විශාලනය යළි පිහිටුවන්න (${zoom}x)';
  }

  @override
  String get singlePage => 'තනි පිටුව';

  @override
  String get twoPageSpread => 'පිටු දෙකක පැතිරීම';

  @override
  String get addBookmark => 'පිටු සලකුණ එක් කරන්න';

  @override
  String get bookmarksEllipsis => 'පිටු සලකුණු...';

  @override
  String get markedAsRead => 'කියවූ ලෙස සලකුණු කර ඇත';

  @override
  String get markedAsUnread => 'නොකියවූ ලෙස ලකුණු කර ඇත';

  @override
  String failedToUpdateReadState(String error) {
    return 'කියවීම් තත්ත්වය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get themeSystem => 'තේමාව: පද්ධතිය';

  @override
  String get themeLight => 'තේමාව: ආලෝකය';

  @override
  String get themeDark => 'තේමාව: අඳුරු';

  @override
  String get themeSepia => 'තේමාව: සේපියා';

  @override
  String get invertColorsFixedLayout => 'ප්‍රතිලෝම වර්ණ (ස්ථාවර පිරිසැලසුම)';

  @override
  String get invertColorsPdf => 'වර්ණ ප්‍රතිලෝම (PDF)';

  @override
  String get preparingInAppReader => 'යෙදුම-තුළ කියවනය සූදානම් කරමින්...';

  @override
  String get pdfDataNotAvailable => 'PDF දත්ත නොමැත.';

  @override
  String get readerFallbackModeActive => 'පාඨක පසුබැසීමේ මාදිලිය සක්‍රීයයි';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return '$extension ගොනු සඳහා වන කාවැද්දූ ලේඛන එන්ජිම මෙම වේදිකාවට දරාගත නොහැක.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'සහය දක්වන වේදිකා ඉලක්කයකට (Android, iOS, macOS) මාරු වීමෙන් පසු Reload Reader භාවිත කරන්න.';

  @override
  String get openExternally => 'බාහිරව විවෘත කරන්න';

  @override
  String get noEpubChaptersFound => 'EPUB පරිච්ඡේද කිසිවක් හමු නොවීය.';

  @override
  String get readerNotReady => 'පාඨකයා සූදානම් නැත.';

  @override
  String get seriesRecordings => 'මාලාවේ පටිගත කිරීම්';

  @override
  String get now => 'දැන්';

  @override
  String get sports => 'ක්රීඩා';

  @override
  String get news => 'පුවත්';

  @override
  String get kids => 'ළමයි';

  @override
  String get premiere => 'මංගල දර්ශනය';

  @override
  String get guideRepeatBadge => 'නැවත නැවත කරන්න';

  @override
  String get guideTimeline => 'මාර්ගෝපදේශ කාලරාමුව';

  @override
  String failedToLoadGuide(String error) {
    return 'මාර්ගෝපදේශකය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get noChannelsFound => 'නාලිකා හමු නොවීය';

  @override
  String get noProgramData => 'වැඩසටහන් දත්ත නොමැත';

  @override
  String get liveBadge => 'සජීවී';

  @override
  String get liveTvJumpToLive => 'සජීවී දසුනට යන්න';

  @override
  String guideNextProgram(String time, String title) {
    return 'ඊළඟට: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'මිනි. $minutesක් ඉතිරියි';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'පැය $hoursක් ඉතිරියි';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'පැය $hours මිනි. $minutesක් ඉතිරියි';
  }

  @override
  String get movie => 'චිත්රපටය';

  @override
  String get removedFromFavoriteChannels =>
      'ප්‍රියතම නාලිකා වලින් ඉවත් කරන ලදී';

  @override
  String get addedToFavoriteChannels => 'ප්‍රියතම නාලිකා වෙත එක් කරන ලදී';

  @override
  String get failedToUpdateFavoriteChannel =>
      'ප්‍රියතම නාලිකාව යාවත්කාලීන කිරීමට අසමත් විය';

  @override
  String get unfavoriteChannel => 'ප්රියතම නාලිකාව';

  @override
  String get favoriteChannel => 'ප්රියතම නාලිකාව';

  @override
  String get record => 'පටිගත කරන්න';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'මීළඟ කතා මාලා පටිගත කිරීම: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'කතා මාලාව පටිගත කිරීම සැලසුම් කර ඇත, නමුත් මාර්ගෝපදේශයේ ඉදිරි කොටස් නොමැත';

  @override
  String get seriesRecordingSkipsShowing =>
      'කතා මාලා පටිගත කිරීම මෙම විකාශය මඟහරිනු ඇත';

  @override
  String get seriesRecordingEpisodesQuestion => 'පටිගත කළ යුත්තේ කුමන කොටස්ද?';

  @override
  String get seriesRecordingAllEpisodes => 'සියලු කථාංග';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'නැවත විකාශයන් ඇතුළුව සෑම විකාශයක්ම';

  @override
  String get seriesRecordingNotRecordedEpisodes => 'තවම පටිගත නොකළ කොටස්';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'දැනටමත් ඔබේ පුස්තකාලයේ ඇති කොටස් මඟහැර සෑම කොටසක්ම එක් වරක් පටිගත කරයි';

  @override
  String get seriesRecordingNewEpisodesOnly => 'නව කොටස් පමණි';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'පළමු විකාශයන් පමණි, නැවත විකාශයන් නැත';

  @override
  String get seriesRecordingSettings => 'කතා මාලා සැකසුම්';

  @override
  String get seriesRecordingUpdated =>
      'කතා මාලා පටිගත කිරීම යාවත්කාලීන කරන ලදී';

  @override
  String get failedToUpdateSeriesRecording =>
      'කතා මාලා පටිගත කිරීම යාවත්කාලීන කිරීමට නොහැකි විය';

  @override
  String get recordCurrentEpisode => 'මෙම කොටස පටිගත කරන්න';

  @override
  String get recordCurrentProgram => 'මෙම වැඩසටහන පටිගත කරන්න';

  @override
  String get cancelCurrentRecording => 'මෙම පටිගත කිරීම අවලංගු කරන්න';

  @override
  String get cancelRecordingAction => 'පටිගත කිරීම අවලංගු කරන්න';

  @override
  String get programSetToRecord => 'වැඩසටහන පටිගත කිරීමට සකසන ලදී';

  @override
  String get recordingCancelled => 'පටිගත කිරීම අවලංගු කරන ලදී';

  @override
  String get unableToCreateRecording => 'පටිගත කිරීමක් සෑදිය නොහැක';

  @override
  String get recordSeries => 'කතා මාලාව පටිගත කරන්න';

  @override
  String get seriesSetToRecord => 'කතා මාලාව පටිගත කිරීමට සකසන ලදී';

  @override
  String get seriesRecordingCancelled => 'කතා මාලා පටිගත කිරීම අවලංගු කරන ලදී';

  @override
  String get unableToCreateSeriesRecording =>
      'කතා මාලා පටිගත කිරීම නිර්මාණය කිරීමට නොහැකි විය';

  @override
  String get watch => 'නරඹන්න';

  @override
  String get watchChannelLive => 'නාලිකාව සජීවීව නරඹන්න';

  @override
  String get liveTvWatchFromStart => 'මුල සිට නරඹන්න';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'මෙම වැඩසටහන පටිගත වෙමින් පවතින බැවින්, ඔබට එය මුල සිට නැරඹිය හැකිය.';

  @override
  String get close => 'වසන්න';

  @override
  String failedToPlayChannel(String name) {
    return '$name වාදනය කිරීමට අසමත් විය';
  }

  @override
  String get playbackStreamLost =>
      'පසුධාවනය නතර වූ අතර නැවත යථා තත්ත්වයට පත් කළ නොහැකි විය.';

  @override
  String get playbackVideoUnsupported =>
      'මෙම වීඩියෝ ආකෘතිය මෙම උපාංගයේ වාදනය කළ නොහැක. බාහිර වාදකයක් උත්සාහ කරන්න.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'නැවත සම්බන්ධ වෙමින්… ($total න් $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'තිරය $fps fps වෙත ගළපමින්…';
  }

  @override
  String get playerLoadingStream => 'ප්රවාහය පූරණය වෙමින්...';

  @override
  String get playerStoppingPrevious => 'පෙර පසුධාවනය නවත්වමින්...';

  @override
  String get playerRestoringPosition => 'නැවතූ ස්ථානයට යමින්...';

  @override
  String get failedToLoadRecordings => 'පටිගත කිරීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get scheduledInNext24Hours => 'ඉදිරි පැය 24 තුළ සැලසුම් කර ඇත';

  @override
  String get recentRecordings => 'මෑත පටිගත කිරීම්';

  @override
  String get tvSeries => 'TV මාලා';

  @override
  String get failedToLoadSchedule => 'කාලසටහන පූරණය කිරීමට අසමත් විය';

  @override
  String get noScheduledRecordings => 'නියමිත පටිගත කිරීම් නොමැත';

  @override
  String get cancelRecording => 'පටිගත කිරීම අවලංගු කරන්නද?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" හි නියමිත පටිගත කිරීම අවලංගු කරන්නද?';
  }

  @override
  String get no => 'නැත';

  @override
  String get yesCancel => 'ඔව්, අවලංගු කරන්න';

  @override
  String get failedToCancelRecording => 'පටිගත කිරීම අවලංගු කිරීමට අසමත් විය';

  @override
  String get failedToLoadSeriesRecordings =>
      'ශ්‍රේණි පටිගත කිරීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get noSeriesRecordings => 'ශ්‍රේණි පටිගත කිරීම් නොමැත';

  @override
  String get cancelSeriesRecording => 'මාලාව පටිගත කිරීම අවලංගු කරන්න';

  @override
  String get cancelSeriesRecordingQuestion =>
      'ශ්‍රේණි පටිගත කිරීම අවලංගු කරන්නද?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" පටිගත කිරීම නවත්වන්නද?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'මාලාව පටිගත කිරීම අවලංගු කිරීමට අසමත් විය';

  @override
  String get searchThisLibrary => 'මෙම පුස්තකාලය සොයන්න...';

  @override
  String get searchEllipsis => 'සොයන්න...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" සඳහා ප්‍රතිඵල නැත';
  }

  @override
  String searchFailedError(String error) {
    return 'සෙවීම අසාර්ථක විය: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return '$sources තවමත් සොයමින්';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr ගිණුම් වර්ගය';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'දේශීය';

  @override
  String get savedMedia => 'සුරැකි මාධ්‍ය';

  @override
  String get tvShows => 'රූපවාහිනී වැඩසටහන්';

  @override
  String get music => 'සංගීතය';

  @override
  String get musicAlbums => 'සංගීත ඇල්බම';

  @override
  String get noMediaInFilter => 'මෙම පෙරහන තුළ මාධ්‍ය නැත';

  @override
  String get noDownloadedMediaYet => 'තවමත් බාගත කළ මාධ්‍ය නැත';

  @override
  String get browseLibrary => 'පුස්තකාලය පිරික්සන්න';

  @override
  String get deleteDownload => 'බාගත කිරීම මකන්න';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" සහ එහි ගොනු ඉවත් කරන්නද?';
  }

  @override
  String tracksCount(int count) {
    return 'ගීත $count';
  }

  @override
  String get album => 'ඇල්බමය';

  @override
  String get playAlbum => 'ඇල්බමය වාදනය කරන්න';

  @override
  String failedToLoadAlbum(String error) {
    return 'ඇල්බමය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name සඳහා බාගත කළ ගීත හමු නොවීය.';
  }

  @override
  String get season => 'වාරය';

  @override
  String get errorLoadingEpisodes => 'කථාංග පූරණය කිරීමේ දෝෂයකි';

  @override
  String get noDownloadedEpisodes => 'බාගත් කථාංග නැත';

  @override
  String get deleteEpisode => 'කථාංගය මකන්න';

  @override
  String removeName(String name) {
    return '\"$name\" ඉවත් කරන්නද?';
  }

  @override
  String durationMinutes(int minutes) {
    return 'මිනි. $minutes';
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
    return 'කථාංගය $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'කොටස් $first-$last';
  }

  @override
  String get seriesNotFound => 'මාලාවක් හමු නොවීය';

  @override
  String get errorLoadingSeries => 'මාලාවක් පූරණය කිරීමේ දෝෂයකි';

  @override
  String get downloadedEpisodes => 'බාගත් කථාංග';

  @override
  String seasonNumber(int number) {
    return 'වාරය $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'විශේෂ';

  @override
  String get deleteSeason => 'වාරය මකන්න';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season හි බාගත කළ සියලු කථාංග මකන්නද?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කථාංග $count',
      one: 'කථාංගය 1',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ගබඩා කළමනාකරණය';

  @override
  String get storageBreakdown => 'ගබඩා බිඳවැටීම';

  @override
  String get downloadedItems => 'බාගත කළ අයිතම';

  @override
  String get activeDownloads => 'ක්රියාකාරී බාගත කිරීම්';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'අයිතම $count',
      one: 'අයිතම $count',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit න් $used';
  }

  @override
  String get savedMediaSelectItems => 'අයිතම තෝරන්න';

  @override
  String get savedMediaNoDownloads => 'තවම කිසිවක් සුරැකී නැත';

  @override
  String get savedMediaNoDownloadsDetail =>
      'ඔබ ආරම්භ කරන බාගත කිරීම් මෙහි දිස්වන අතර සම්බන්ධතාවක් නොමැතිව වාදනය කළ හැක.';

  @override
  String get savedMediaNoActiveDownloads => 'දැනට කිසිවක් බාගත නොවේ';

  @override
  String get savedMediaNoResults => 'එම සෙවුමට ගැළපෙන බාගත කිරීම් නැත';

  @override
  String get savedMediaPlayFromStart => 'මුල සිට වාදනය කරන්න';

  @override
  String get savedMediaGoToDetails => 'විස්තර වෙත යන්න';

  @override
  String get savedMediaDeleteDownload => 'බාගත කිරීම මකන්න';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season මකන්න';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කොටස් $count ක් මකන්න',
      one: 'කොටස් $count ක් මකන්න',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'කතා මාලාව විවෘත කරන්න';

  @override
  String get savedMediaPlayNextUnwatched => 'මීළඟ නොනැරඹූ කොටස වාදනය කරන්න';

  @override
  String get savedMediaRead => 'කියවන්න';

  @override
  String get savedMediaCancelDownload => 'බාගත කිරීම අවලංගු කරන්න';

  @override
  String get sortBySize => 'ප්රමාණය';

  @override
  String get sortByName => 'නම';

  @override
  String get sortByDateAdded => 'එක් කළ දිනය';

  @override
  String get storageLimit => 'ගබඩා සීමාව';

  @override
  String get noLimit => 'සීමාවක් නැත';

  @override
  String get deleteAllDownloads => 'සියලුම බාගැනීම් මකන්න';

  @override
  String get deleteAllDownloadsWarning =>
      'මෙය බාගත කළ සියලුම මාධ්‍ය ගොනු ඉවත් කරනු ඇති අතර පසුගමනය කළ නොහැක.';

  @override
  String get deleteAll => 'සියල්ල මකන්න';

  @override
  String get deleteSelected => 'තෝරාගත් මකන්න';

  @override
  String deleteSelectedCount(int count) {
    return 'බාගත කළ අයිතම $countක් මකන්නද?';
  }

  @override
  String get musicAndAudiobooks => 'සංගීතය සහ ශ්‍රව්‍ය පොත්';

  @override
  String get images => 'රූප';

  @override
  String get database => 'දත්ත සමුදාය';

  @override
  String ofStorageLimit(String limit) {
    return '$limit සීමාවෙන්';
  }

  @override
  String get settings => 'සැකසීම්';

  @override
  String get settingsSearchHint => 'සැකසුම් සොයන්න';

  @override
  String get authentication => 'සත්යාපනය';

  @override
  String get autoLoginServerManagement =>
      'ස්වයංක්‍රීය පුරනය වීම, සේවාදායක කළමනාකරණය';

  @override
  String get pinCode => 'PIN කේතය';

  @override
  String get setUpPinCodeProtection => 'PIN කේත ආරක්ෂාව සකසන්න';

  @override
  String get parentalControls => 'මාපිය පාලන';

  @override
  String get contentRatingRestrictions =>
      'අන්තර්ගත ශ්‍රේණිගත කිරීම් සීමා කිරීම්';

  @override
  String get bitRateResolutionBehavior => 'බිට්රේට්, විභේදනය, හැසිරීම';

  @override
  String get languageSizeAppearance => 'භාෂාව, ප්රමාණය, පෙනුම';

  @override
  String get qualityStorage => 'ගුණාත්මකභාවය, ගබඩා කිරීම';

  @override
  String get mediaRequestIntegration => 'මාධ්‍ය ඉල්ලීම් ඒකාබද්ධ කිරීම';

  @override
  String get switchServer => 'සේවාදායකය මාරු කරන්න';

  @override
  String get signOut => 'වරන්න';

  @override
  String get versionLicenses => 'අනුවාදය, බලපත්ර';

  @override
  String get account => 'ගිණුම';

  @override
  String get signInAndSecurity => 'පුරනය වීම සහ ආරක්ෂාව';

  @override
  String get administration => 'පරිපාලනය';

  @override
  String get serverSettingsUsersLibraries =>
      'සේවාදායක සැකසුම්, පරිශීලකයින්, පුස්තකාල';

  @override
  String get customization => 'අභිරුචිකරණය';

  @override
  String get themeAndLayout => 'තේමාව සහ පිරිසැලසුම';

  @override
  String get videoAndSubtitles => 'වීඩියෝ සහ උපසිරැසි';

  @override
  String get pluginAndRequests => 'ප්ලගිනය සහ ඉල්ලීම්';

  @override
  String get customizeAccountPlaybackInterface =>
      'ගිණුම, නැවත ධාවනය සහ අතුරු මුහුණත් හැසිරීම අභිරුචිකරණය කරන්න';

  @override
  String optionsCount(int count) {
    return 'විකල්ප $count';
  }

  @override
  String get themeAndAppearance => 'තේමාව සහ පෙනුම';

  @override
  String get focusBorderColor => 'නාභිගත මායිම් වර්ණය';

  @override
  String get focusColorThemeDefault => 'තේමා පෙරනිමිය';

  @override
  String get watchedIndicators => 'දර්ශක නැරඹුවා';

  @override
  String get showPosterLabels => 'පෝස්ටර් ලේබල්';

  @override
  String get showPosterLabelsSubtitle =>
      '4K හෝ HDR වැනි ලේබල පෝස්ටර් මත පෙන්වන්න.';

  @override
  String get always => 'සෑම විටම';

  @override
  String get mixedRowsOnly => 'මිශ්ර පේළි පමණක්';

  @override
  String get hideUnwatched => 'නොදුටු සඟවන්න';

  @override
  String get episodesOnly => 'කථාංග පමණි';

  @override
  String get never => 'කවදාවත් නැහැ';

  @override
  String get focusExpansionAnimation => 'අවධානය පුළුල් කිරීමේ සජීවිකරණය';

  @override
  String get desktopUiScale => 'ඩෙස්ක්ටොප් UI පරිමාණය';

  @override
  String get scaleFocusedCards =>
      'පරිමාණ නාභිගත කළ හෝ තබා ඇති කාඩ්පත් සහ ටයිල්';

  @override
  String get seriesThumbnails => 'මාලාවේ සිඟිති රූ';

  @override
  String get seriesThumbnailsDescription =>
      'කථාංග පමණි: එක් එක් පේළි රූප වර්ගයට ගැළපෙන ශ්‍රේණි කලා කෘති භාවිත කරන්න';

  @override
  String get homeRowInfoOverlay => 'මුල් පේළි තොරතුරු ආවරණය';

  @override
  String get showTitleMetadataOnHomeRows =>
      'මුල් පේළි බ්‍රවුස් කරන විට මාතෘකාව සහ පාර-දත්ත පෙන්වන්න';

  @override
  String get clockDisplay => 'ඔරලෝසු සංදර්ශකය';

  @override
  String get inMenus => 'මෙනු වල';

  @override
  String get inVideo => 'වීඩියෝ එකේ';

  @override
  String get seasonalEffects => 'සෘතුමය බලපෑම්';

  @override
  String get seasonalEffectsDescription => 'දෘශ්ය ප්රයෝග සහ සෘතුමය සැරසිලි';

  @override
  String get loadingAnimation => 'පූරණ සජීවීකරණය';

  @override
  String get loadingAnimationDescription =>
      'Moonfin පුරා භාවිත වන පූරණ සජීවීකරණ අභිරුචිකරණය කරන්න';

  @override
  String get loadingAnimationConfiguration => 'පූරණ සජීවීකරණ සැකසුම්';

  @override
  String get loadingAnimationImage => 'රූපය';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin ලෝගෝව';

  @override
  String get loadingAnimationImageSpinner => 'ස්පිනරය';

  @override
  String get loadingAnimationImageRunner => 'ධාවකයා';

  @override
  String get loadingAnimationImageMoonPhases => 'චන්ද්ර කලා';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin කලා';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin කලා';

  @override
  String get loadingAnimationSize => 'සජීවිකරණ ප්රමාණය';

  @override
  String get loadingAnimationSizeThumbnail => 'සිඟිති රුව';

  @override
  String get loadingAnimationSizeSmall => 'කුඩා';

  @override
  String get loadingAnimationSizeMedium => 'මධ්යම';

  @override
  String get loadingAnimationSizeLarge => 'විශාල';

  @override
  String get loadingAnimationPosition => 'සජීවිකරණ පිහිටීම';

  @override
  String get loadingAnimationPositionTopLeft => 'ඉහළ-වම';

  @override
  String get loadingAnimationPositionTopCenter => 'ඉහළ-මැද';

  @override
  String get loadingAnimationPositionTopRight => 'ඉහළ-දකුණ';

  @override
  String get loadingAnimationPositionMiddleLeft => 'මැද-වම';

  @override
  String get loadingAnimationPositionMiddle => 'මැද';

  @override
  String get loadingAnimationPositionMiddleRight => 'මැද-දකුණ';

  @override
  String get loadingAnimationPositionBottomLeft => 'පහළ වම';

  @override
  String get loadingAnimationPositionBottomCenter => 'පහළ මැද';

  @override
  String get loadingAnimationPositionBottomRight => 'පහළ දකුණ';

  @override
  String get loadingAnimationPositionBouncing => 'පනින';

  @override
  String get loadingAnimationSpeed => 'සජීවිකරණ වේගය';

  @override
  String get loadingAnimationSpeedSlow => 'මන්දගාමී';

  @override
  String get loadingAnimationSpeedModerate => 'මධ්යස්ථ';

  @override
  String get loadingAnimationSpeedFast => 'වේගවත්';

  @override
  String get loadingAnimationSpeedUltra => 'අති වේගවත්';

  @override
  String get showLoadingAnimationText => 'පෙළ පෙන්වන්න';

  @override
  String get loadingAnimationPreview => 'පෙරදසුන';

  @override
  String get snow => 'හිම';

  @override
  String get fireworks => 'ගිනිකෙළි';

  @override
  String get confetti => 'කොන්ෆෙට්ටි';

  @override
  String get fallingLeaves => 'වැටෙන කොළ';

  @override
  String get seasonalChristmas => 'නත්තල්';

  @override
  String get seasonalPetals => 'වසන්ත මල් පෙති';

  @override
  String get seasonalFireflies => 'කණාමැදිරියන්';

  @override
  String get seasonalHalloween => 'හැලොවීන්';

  @override
  String get seasonalDensity => 'ඝනත්වය';

  @override
  String get seasonalDensityLight => 'සැහැල්ලු';

  @override
  String get seasonalDensityNormal => 'සාමාන්යයි';

  @override
  String get seasonalDensityHeavy => 'අධික';

  @override
  String get seasonalFollower => 'අවධාන අනුගාමියා';

  @override
  String get seasonalFollowerDescription =>
      'හැලොවීන් ප්ලැන්ෂෙට් එක වැනි උත්සව සැරසිල්ලක් මුල් පිටුවේ ඔබ තෝරාගන්නා දෙය අනුගමනය කරයි';

  @override
  String get seasonalFollowerPointerDescription =>
      'හැලොවීන් ප්ලැන්චෙට් වැනි උත්සව සැරසිල්ලක් මුල් පිටුවේ මූසික දර්ශකය වෙනුවට පෙන්වයි';

  @override
  String get seasonalRow => 'කාලීන පේළිය';

  @override
  String get seasonalRowDescription =>
      'තිබෙන විට Seerr යෝජනා ද සමඟ, ඔබේ පුස්තකාලයේ නිවාඩු දින චිත්රපට පේළියක් පෙන්වන්න.';

  @override
  String get seasonalRowSubtitle => 'කාලීන';

  @override
  String get seasonalRowCountry => 'රට';

  @override
  String get seasonalRowCountryAuto => 'ස්වයංක්‍රීය';

  @override
  String get countryUnitedStates => 'එක්සත් ජනපදය';

  @override
  String get countryCanada => 'කැනඩාව';

  @override
  String get seasonalRowCountryOther => 'වෙනත්';

  @override
  String get seasonalRowHolidays => 'උත්සව දින';

  @override
  String get seasonalRowHolidaysHint =>
      'නිවාඩු දිනයක පේළිය සැඟවීමට එහි සලකුණ ඉවත් කරන්න.';

  @override
  String get seasonalRowAllYear => 'වසර පුරා පෙන්වන්න';

  @override
  String get seasonalRowAllYearDescription =>
      'නිවාඩු දිනවලින් බැහැරවත්, දිනපතා සලකුණු කළ වෙනස් නිවාඩු දිනයක් බැගින් නිවාඩු දින පේළියක් පෙන්වන්න.';

  @override
  String get holidayNewYear => 'නව වසර';

  @override
  String get holidayValentines => 'වැලන්ටයින් දිනය';

  @override
  String get holidayEaster => 'පාස්කු';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'හැලොවීන්';

  @override
  String get holidayThanksgiving => 'ස්තුති දීමේ දිනය';

  @override
  String get holidayChristmas => 'නත්තල් චිත්රපට';

  @override
  String get holidayLunarNewYear => 'චන්ද්ර අලුත් අවුරුද්ද';

  @override
  String get holidayDiwali => 'දීපාවලි';

  @override
  String get themeMusic => 'තේමා සංගීතය';

  @override
  String get playThemeMusicOnDetailPages =>
      'විස්තර පිටුවල තේමා සංගීතය වාදනය කරන්න';

  @override
  String get themeMusicVolume => 'තේමා සංගීත පරිමාව';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'මුල් පේළිවල තේමා සංගීතය';

  @override
  String get playWhenBrowsingHomeScreen =>
      'මුල් තිරය බ්‍රවුස් කරන විට සෙල්ලම් කරන්න';

  @override
  String get loopThemeMusic => 'තේමා සංගීතය පුනරාවර්තනය කරන්න';

  @override
  String get loopThemeMusicSubtitle =>
      'ගීතය එක් වරක් වාදනය කරනවා වෙනුවට නැවත නැවත වාදනය කරන්න';

  @override
  String get detailsBackgroundBlur => 'විස්තර පසුබිම බොඳ කිරීම';

  @override
  String get detailsBackgroundOpacity => 'පසුබිම් පාරාන්ධතාව';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'බ්‍රවුස් කිරීමේ පසුබිම බොඳ කිරීම';

  @override
  String get maxStreamingBitrate => 'උපරිම Streaming Bitrate';

  @override
  String get maxResolution => 'උපරිම විභේදනය';

  @override
  String get playerZoomMode => 'ක්‍රීඩක විශාලන ප්‍රකාරය';

  @override
  String get settingsScrollWheelAction => 'මූසික අනුචලන රෝදය';

  @override
  String get settingsScrollWheelActionDescription =>
      'ධාවනය අතරතුර වීඩියෝව මතින් මූසික රෝදය අනුචලනය කිරීමෙන් සිදුවන දේ තෝරන්න.';

  @override
  String get scrollWheelActionOff => 'අක්‍රියයි';

  @override
  String get scrollWheelActionSeek => 'ගමන් කරන්න (ඉදිරියට / ආපසු)';

  @override
  String get scrollWheelActionVolume => 'හඬ පරිමාව';

  @override
  String get playerTooltipVolume => 'හඬ පරිමාව';

  @override
  String get fit => 'සුදුසුයි';

  @override
  String get autoCrop => 'ස්වයංක්‍රීය බෝග';

  @override
  String get cropBlackBars => 'කළු තීරු කපන්න';

  @override
  String get settingsCropBlackBarsDescription =>
      'පසුධාවනය ආරම්භ වූ පසු වීඩියෝවේ ඇති කළු තීරු හඳුනාගෙන, ඒවා කපා තිරය පුරවන්න. වාදකයේ විශාලන බොත්තමෙන් නැවත කපන්න.';

  @override
  String get cropBlackBarsRecropInterval => 'නැවත කැපීමේ කාල පරතරය';

  @override
  String get cropBlackBarsOnce => 'ආරම්භයේදී එක් වරක්';

  @override
  String get cropBlackBarsEverySecond => 'සෑම තත්පරයකම';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'පසුධාවනය අතරතුර දර්ශන අනුපාත වෙනස්කම් අනුගමනය කරන්න.';

  @override
  String get playerRecroppingBlackBars => 'කළු තීරු නැවත කපමින්';

  @override
  String get playerBlackBarsCropped => 'කළු තීරු කපා දමන ලදී';

  @override
  String get playerNoBlackBarsFound => 'කළු තීරු හමු නොවීය';

  @override
  String get playerBlackBarsNotDetected =>
      'කළු තීරු හඳුනාගත නොහැකි විය. වඩාත් දීප්තිමත් දර්ශනයකදී නැවත උත්සාහ කරන්න';

  @override
  String get stretch => 'දිගු කරන්න';

  @override
  String get refreshRateSwitching => 'නැවුම් අනුපාත මාරු කිරීම';

  @override
  String get disabled => 'අක්‍රියයි';

  @override
  String get manual => 'අතින්';

  @override
  String get autoDetect => 'ස්වයංක්රීයව හඳුනාගන්න';

  @override
  String get scaleOnTv => 'රූපවාහිනියේ පරිමාණය';

  @override
  String get scaleOnDevice => 'උපාංගය මත පරිමාණය';

  @override
  String get trickPlay => 'උපක්‍රම වාදනය';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'සොයන විට පෙරදසුන් සිඟිති රූ පෙන්වන්න';

  @override
  String get trickplayDisplayStyleSingle => 'තනි සිඟිති රූපය';

  @override
  String get trickplayDisplayStyleStrip => 'සේයාපටිය';

  @override
  String get trickplayModeFull => 'පූර්ණ තිරය';

  @override
  String get trickplaySettingsPreviewHint =>
      'පෙරදසුන බැලීමට ස්ලයිඩරය ඇදගෙන යන්න';

  @override
  String get trickplayPreviewScale => 'පෙරදසුන් ප්රමාණය';

  @override
  String get trickplayVerticalOffset => 'සෙවුම් තීරුවේ සිට දුර';

  @override
  String get trickplayFollowScrubPosition => 'සෙවුම් ස්ථානය අනුගමනය කරන්න';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'පෙරදසුන මැද රැඳී සිටිනවා වෙනුවට, ඔබ අදින විට සෙවුම් තීරුව දිගේ ගමන් කරයි';

  @override
  String get trickplayPauseWhileScrubbing => 'කාලය මාරු කිරීමේදී විරාමය';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'කාලය මාරු කිරීමේදී පසුධාවනය විරාම වී වාදනය බොත්තම එබූ විට නැවත ඇරඹේ. දිගටම වාදනය වෙමින් කෙලින්ම නව ස්ථානයට යාමට මෙය අක්රිය කරන්න';

  @override
  String get showDescriptionOnPause => 'විරාමය මත විස්තරය පෙන්වන්න';

  @override
  String get dimVideoShowOverview =>
      'විරාමය ඇති අතරතුර වීඩියෝව අඳුරු කර දළ විශ්ලේෂණය පෙළ පෙන්වන්න';

  @override
  String get showChapterMarkers => 'පරිච්ඡේද සලකුණු';

  @override
  String get showChapterMarkersDescription =>
      'පසුධාවන තීරුවේ එක් එක් පරිච්ඡේදය ආරම්භ වන ස්ථානය සලකුණු කරන්න';

  @override
  String get osdLockButton => 'OSD අගුළු බොත්තම';

  @override
  String get osdLockButtonDescription =>
      'දිගු එබීම දක්වා ස්පර්ශ ආදානය අවහිර කරන අගුළු බොත්තමක් පෙන්වන්න';

  @override
  String get playerSwipeGestures => 'ශබ්දය සහ දීප්තිය සඳහා ස්වයිප්';

  @override
  String get playerSwipeGesturesDescription =>
      'වම් පසින් දීප්තිය සහ දකුණු පසින් ශබ්දය වෙනස් කිරීමට වාදකය මත ඉහළට හෝ පහළට ස්වයිප් කරන්න';

  @override
  String get playerSwipeSeek => 'ඉදිරියට/පසුපසට යාමට ස්වයිප් කරන්න';

  @override
  String get playerSwipeSeekDescription =>
      'පාලන සඟවා ඇති විට පසුපසට හෝ ඉදිරියට යාමට වාදකය මත වමට හෝ දකුණට ස්වයිප් කරන්න';

  @override
  String get invertGestureIndicators => 'අභිනය දර්ශක ප්රතිලෝම කරන්න';

  @override
  String get invertGestureIndicatorsDescription =>
      'දීප්තිය සහ ශබ්ද දෘශ්ය දර්ශක ස්වයිප් කරන පැත්තේම හෝ විරුද්ධ පැත්තේ තිරය මත තබන්න';

  @override
  String get gestureIndicatorSame => 'එකම පැත්ත';

  @override
  String get gestureIndicatorInverted => 'විරුද්ධ පැත්ත';

  @override
  String get osdButtons => 'වාදක බොත්තම්';

  @override
  String get osdButtonsDescription => 'වාදකයේ පෙන්වන බොත්තම් තෝරන්න';

  @override
  String get osdButtonsSectionDescription =>
      'පසුධාවන පාලන සැමවිටම පෙන්වයි. පහත අනෙකුත් සියල්ල ඔබේ කැමැත්ත පරිදි සැකසිය හැකි අතර, සෑම උපාංග වර්ගයකටම තමන්ගේම ලැයිස්තුවක් ඇත.';

  @override
  String get detailButtons => 'ක්රියා බොත්තම්';

  @override
  String get detailButtonsDescription => 'විස්තර තිරයේ පෙන්වන බොත්තම් තෝරන්න';

  @override
  String get detailButtonsSectionDescription =>
      'වාදනය සැමවිටම පළමු තැන පවතින අතර අගුළු දැමූ බොත්තම් සැමවිටම පෙන්වයි. අනෙකුත් සියල්ල ඔබේ කැමැත්ත පරිදි සැකසිය හැකි අතර, සෑම උපාංග වර්ගයකටම තමන්ගේම ලැයිස්තුවක් ඇත.';

  @override
  String get actionButtonsOnScreen => 'තිරයේ පෙන්වන ක්රියා බොත්තම්';

  @override
  String get actionButtonsOnScreenDescription =>
      '\'තවත් ක්රියා\' මෙනුවට ඇතුළත් වීමට පෙර පෙන්වන ක්රියා බොත්තම් ගණන අභිරුචිකරණය කරන්න.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage උපරිම බොත්තම් 5 ක්ද, Quick Look බොත්තම් 6 ක්ද, Frost තිරය අනුව 5 ක් හෝ 6 ක්ද පෙන්වයි. ඉතිරි ඒවා \'තවත්\' යටතේ ඇත.';

  @override
  String get actionButtonsOnScreenAuto => 'ස්වයංක්රීය (තේමා පෙරනිමිය)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (වාදනය පමණි)';

  @override
  String get actionButtonsOnScreenAll => 'සියල්ල (තිරස් අනුචලනය)';

  @override
  String get detailMetadata => 'පාරදත්ත පේළිය';

  @override
  String get detailMetadataDescription =>
      'විස්තර තිරයේ පෙන්වන පාරදත්ත තෝරා නැවත පෙළගස්වන්න';

  @override
  String get detailMetadataSectionDescription =>
      'විස්තර තිරයේ පෙන්වන පාරදත්ත අයිතම සක්රිය හෝ අක්රිය කර, ඒවා දිස්වන පිළිවෙළ සකසන්න. සෑම උපාංග වර්ගයකටම තමන්ගේම ලැයිස්තුවක් ඇත.';

  @override
  String get detailMetadataYear => 'නිකුත් වූ වර්ෂය';

  @override
  String get detailMetadataParentalRating => 'දෙමාපිය ශ්රේණිගත කිරීම';

  @override
  String get detailMetadataRuntimeAndSeasons => 'ධාවන කාලය සහ වාර';

  @override
  String get detailMetadataStatus => 'මාලාවේ තත්ත්වය';

  @override
  String get detailMetadataStatusSubtitle =>
      'කතා මාලාව දිගටම විකාශය වනවාද, අවසන්ද, නැතහොත් නැවත පැමිණෙනවාද යන්න පෙන්වයි';

  @override
  String get detailMetadataGenres => 'ප්‍රභේද';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr ලබාගත හැකි බව';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr වෙතින් ඉල්ලීම් සහ මාධ්ය ලබා ගැනීමේ තත්ත්වය පෙන්වයි';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'ඉදිරි කොටස්';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'ඉදිරි නිකුත් වීමේ දින පෙන්වීමට Sonarr සහ TMDB භාවිත කරයි';

  @override
  String get detailSections => 'අංශ';

  @override
  String get detailSectionsDescription =>
      'විස්තර තිරයේ පෙන්විය යුතු කොටස් තෝරන්න';

  @override
  String get detailSectionsScreenDescription =>
      'වත්මන් විස්තර තිර විලාසයට පෙන්විය හැකි කොටස් පමණක් ලැයිස්තුගත කර ඇත. එකක් සැඟවීමෙන් එය ඇති සෑම විලාසයකම එය සැඟවේ.';

  @override
  String get detailSectionGroupHeader => 'ශීර්ෂය';

  @override
  String get detailSectionGroupSections => 'අංශ';

  @override
  String get detailSectionGroupPerson => 'පුද්ගල පිටු';

  @override
  String get detailSectionGroupCollection => 'එකතු පිටු';

  @override
  String get detailSectionGroupOther => 'වෙනත්';

  @override
  String get detailSectionLogo => 'ලාංඡනය';

  @override
  String get detailSectionLogoSubtitle => 'අක්රිය විට මාතෘකාව පෙළ ලෙස පෙන්වයි';

  @override
  String get detailSectionTagline => 'ටැග්ලයින්';

  @override
  String get detailSectionPoster => 'පෝස්ටර්';

  @override
  String get detailSectionVersionBadge => 'අනුවාද ලාංඡනය';

  @override
  String get detailSectionUpNext => 'ඊළඟට';

  @override
  String get detailSectionLyrics => 'ගී පද';

  @override
  String get detailSectionCast => 'කාස්ට් කරන්න';

  @override
  String get detailSectionCastSubtitle => 'එකතු පිටුවල ද පෙන්වන්න';

  @override
  String get detailSectionCrew => 'අධ්යක්ෂවරුන් සහ රචකයින්';

  @override
  String get detailSectionStudios => 'චිත්රාගාර';

  @override
  String get detailSectionChapters => 'පරිච්ඡේද';

  @override
  String get detailSectionExtras => 'අමතර';

  @override
  String get detailSectionCollections => 'එකතු කිරීම්';

  @override
  String get detailSectionMoreLikeThis => 'තවත් මේ වගේ';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'සමාන ඇල්බම සහ කලාකරුවන්ද ඇතුළුව';

  @override
  String get detailSectionMoreEpisodes => 'තවත් කොටස්';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'කොටස් පිටුවල';

  @override
  String get detailSectionMediaInfo => 'මාධ්ය තොරතුරු';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ගොනුව, ප්රවාහ සහ සෘජු වාදන පරීක්ෂාව';

  @override
  String get detailSectionSeerrGenresTags => 'ප්රභේද සහ ටැග්';

  @override
  String get detailSectionSeerrStats => 'සංඛ්යාලේඛන';

  @override
  String get detailSectionSeerrStreaming => 'ප්රවාහ සේවා';

  @override
  String get seerrStreamingOn => 'නැරඹිය හැක්කේ';

  @override
  String get detailSectionSeerrRecommendations => 'නිර්දේශ';

  @override
  String get detailSectionSeerrSimilar => 'සමාන නිර්මාණ';

  @override
  String get detailSectionSeerrCollection => 'එකතුවේ බැනරය';

  @override
  String get detailSectionSeerrPersonAppearances => 'පෙනී සිටීම්';

  @override
  String get detailSectionSeerrPersonCrew => 'කාර්ය මණ්ඩල දායකත්වය';

  @override
  String get detailSectionPersonPagesSubtitle => 'පුද්ගල පිටුවල';

  @override
  String get detailSectionBiography => 'චරිතාපදානය';

  @override
  String get detailSectionBirthplace => 'උපන් ස්ථානය';

  @override
  String get detailSectionPersonLinks => 'සබැඳි';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB සහ සමාජ මාධ්ය';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist මඟින් Spotlight වෙත භාර දෙන පිටුවල පෙන්වයි';

  @override
  String get detailSectionGuestAppearances => 'ආරාධිත පෙනී සිටීම්';

  @override
  String get detailSectionMusicVideos => 'සංගීත වීඩියෝ';

  @override
  String get detailSectionPlaylistOrder => 'ධාවන ලැයිස්තු අනුපිළිවෙළ';

  @override
  String get detailSectionBookGenres => 'පොත් ප්රභේද';

  @override
  String get detailSectionPhotoExif => 'ඡායාරූප විස්තර';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'මීළඟ: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'අද';

  @override
  String get upcomingEpisodeTomorrow => 'හෙට';

  @override
  String get radarrCalendarRow => 'ඉදිරියට එන චිත්රපට (Radarr)';

  @override
  String get sonarrCalendarRow => 'ඉදිරියට එන කතා මාලා (Sonarr)';

  @override
  String get mergedCalendarRow => 'ඉදිරි නිකුතු';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr සහ Sonarr දින දර්ශන';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr දින දර්ශනය';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr දින දර්ශනය';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'දින $days කින්',
      one: 'දින $days කින්',
      zero: 'අද',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'සිනමා';

  @override
  String get calendarReleaseDigital => 'ඩිජිටල්';

  @override
  String get calendarReleasePhysical => 'භෞතික';

  @override
  String get upcomingCalendars => 'ඉදිරි දින දර්ශන';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr සහ Sonarr පේළිවල පෙන්වන දෑ තෝරන්න.';

  @override
  String get radarrCalendarShowCinema => 'ඉදිරි සිනමා නිකුතු පෙන්වන්න';

  @override
  String get radarrCalendarShowDigital => 'ඉදිරි ඩිජිටල් නිකුතු පෙන්වන්න';

  @override
  String get radarrCalendarShowPhysical => 'ඉදිරි භෞතික නිකුතු පෙන්වන්න';

  @override
  String get calendarShowReleaseDate => 'මුල් තිරයේ නිකුත් වන දිනය පෙන්වන්න';

  @override
  String get radarrCalendarHideDownloaded =>
      'දැනටමත් සේවාදායකයේ ඇති චිත්රපට සඟවන්න';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'කොටස් තොරතුරු පෙන්වන්න';

  @override
  String get sonarrCalendarHideDownloaded =>
      'දැනටමත් සේවාදායකයේ ඇති කොටස් සඟවන්න';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr සහ Radarr දින දර්ශන ඒකාබද්ධ කරන්න';

  @override
  String get moveUp => 'ඉහළට ගෙන යන්න';

  @override
  String get moveDown => 'පහළට ගමන් කරන්න';

  @override
  String get buttonOrderHint =>
      'පිළිවෙළ වෙනස් කිරීමට ඊතල භාවිත කරන්න. දුරස්ථ පාලකයක, වම් සහ දකුණු බොත්තම් මඟින් තෝරාගත් බොත්තම මාරු කරයි. එකක් අක්රිය කළ විට එය අනෙක් ඒවාට පහළට යයි.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'ඔබ සමූහ නැරඹුමක සිටින විට පමණක් පෙන්වයි';

  @override
  String get orientationLock => 'දිශානති අගුල';

  @override
  String get fullscreen => 'පූර්ණ තිරය';

  @override
  String get audioBehavior => 'ශ්රව්ය හැසිරීම්';

  @override
  String get downmixToStereo => 'ස්ටීරියෝ වෙත ඩවුන්මික්ස් කරන්න';

  @override
  String get defaultAudioLanguage => 'පෙරනිමි ශ්‍රව්‍ය භාෂාව';

  @override
  String get fallbackAudioLanguage => 'විකල්ප ශ්‍රව්‍ය භාෂාව';

  @override
  String get preferDefaultAudioTrack => 'පෙරනිමි ශ්‍රව්‍ය පථයට මුල් තැන දෙන්න';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'භාෂා ගැළපීමට පෙර ගොනුවේ පෙරනිමිය ලෙස සලකුණු කර ඇති පථය තෝරන්න.';

  @override
  String get preferAudioDescription => 'ශ්‍රව්‍ය විස්තර පථවලට මුල් තැන දෙන්න';

  @override
  String get preferAudioDescriptionDescription =>
      'සාමාන්‍ය පථවලට වඩා ශ්‍රව්‍ය විස්තර පථවලට මුල් තැන දෙන්න.';

  @override
  String get autoServerDefault => 'ස්වයංක්‍රීය (සේවාදායක පෙරනිමිය)';

  @override
  String get english => 'ඉංග්රීසි';

  @override
  String get spanish => 'ස්පාඤ්ඤ';

  @override
  String get french => 'ප්රංශ';

  @override
  String get german => 'ජර්මන්';

  @override
  String get italian => 'ඉතාලි';

  @override
  String get portuguese => 'පෘතුගීසි';

  @override
  String get japanese => 'ජපන්';

  @override
  String get korean => 'කොරියානු';

  @override
  String get chinese => 'චීන';

  @override
  String get russian => 'රුසියානු';

  @override
  String get arabic => 'අරාබි';

  @override
  String get hindi => 'හින්දි';

  @override
  String get dutch => 'ලන්දේසි';

  @override
  String get swedish => 'ස්වීඩන්';

  @override
  String get norwegian => 'නෝර්වීජියානු';

  @override
  String get danish => 'ඩෙන්මාර්ක';

  @override
  String get finnish => 'ෆින්ලන්ත';

  @override
  String get polish => 'පෝලන්ත';

  @override
  String get ac3Passthrough => 'AC3 පාස්ත්‍රූ';

  @override
  String get dtsPassthrough => 'DTS පාස්ත්‍රූ';

  @override
  String get trueHdSupport => 'TrueHD සහාය';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ශ්‍රව්‍ය AVR වෙත පමණි; ග්‍රාහක සහාය සහ DTS මූලාශ්‍ර ධාවන පථය අවශ්‍ය වේ';

  @override
  String get settingsAudioFallbackCodec => 'විකල්ප ශ්‍රව්‍ය කෝඩෙක්';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'මූලාශ්‍ර ප්‍රවාහය සෘජුව වාදනය කිරීමට හෝ පාස්ත්‍රූ කිරීමට නොහැකි විට බහු-නාලිකා ශ්‍රව්‍ය ට්‍රාන්ස්කෝඩ් කිරීමට ඉලක්ක ආකෘතිය තෝරන්න.';

  @override
  String get transcodeAudioCodecs => 'ට්රාන්ස්කෝඩ් ශ්රව්ය කෝඩෙක්';

  @override
  String get transcodeAudioCodecsDescription =>
      'සේවාදායකය මෙම ආකෘතිවල ශ්රව්ය එලෙසම යවනවා වෙනුවට පරිවර්තනය කරයි.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'ස්වයංක්‍රීයව හඳුනාගන්න\n(නිර්දේශිත)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(පෙරනිමි)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ස්ටීරියෝ පමණි)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(කාර්යක්ෂම)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(හානි රහිත)';

  @override
  String get settingsMaxAudioChannels => 'උපරිම ශ්‍රව්‍ය නාලිකා';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'ඔබේ ශ්‍රව්‍ය පිහිටුවීමේ උපරිම නාලිකා ගණන වින්‍යාස කරන්න. මෙම සීමාව ඉක්මවන බහු-නාලිකා ප්‍රවාහ ඩවුන්මික්ස් හෝ ට්‍රාන්ස්කෝඩ් වේ.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ස්වයංක්‍රීයව හඳුනාගන්න\n(දෘඪාංග පෙරනිමිය)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 මොනෝ';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ස්ටීරියෝ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 ක්වඩ්‍රොෆොනික්';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 සරවුන්ඩ්';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 සරවුන්ඩ්';

  @override
  String get settingsAudioPassthroughAdvanced => 'පාස්ත්‍රූ (උසස්)';

  @override
  String get settingsAudioCodecPassthrough => 'කෝඩෙක් පාස්ත්‍රූ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'ඔබේ AVR හෝ HDMI ග්‍රාහකය සහාය දක්වන ආකෘති පමණක් සබල කරන්න.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 පාස්ත්‍රූ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core පාස්ත්‍රූ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA පාස්ත්‍රූ';

  @override
  String get settingsAudioPassthroughMode => 'පාස්ත්‍රූ';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'සම්පීඩිත සරවුන්ඩ් ශබ්දය ඔබේ රූපවාහිනියට හෝ රිසීවරයට යවන ආකාරය.';

  @override
  String get settingsAudioDelayDecoded => 'ශ්රව්ය ප්රමාදය (විකේතනය කළ)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'මෙම උපාංගය ශ්රව්ය විකේතනය කරන විට සෑම වීඩියෝවකටම අදාළ වේ. සෘණ අගයන් ශබ්දය කලින් වාදනය කරයි.';

  @override
  String get settingsAudioDelayPassthrough =>
      'ශ්රව්ය ප්රමාදය (සෘජු සම්ප්රේෂණය)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'ශ්රව්ය ඔබේ රූපවාහිනියට හෝ රිසීවරයට සෘජු සම්ප්රේෂණය වන විට සෑම වීඩියෝවකටම අදාළ වේ. සෘණ අගයන් ශබ්දය කලින් වාදනය කරයි.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'අක්රියයි (සැමවිටම මෙම උපාංගයේ විකේතනය කරන්න)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'ස්වයංක්රීය (හඳුනාගත් උපාංග සහයට ගැළපෙන සේ)';

  @override
  String get settingsAudioPassthroughModeManual => 'අතින් (පහත ආකෘති තෝරන්න)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'ඔබේ රිසීවරයට වෙනස් නොකර යවන්නේ කුමන ශ්රව්ය දැයි ඔබේ Apple උපාංගය ස්වයංක්රීයව තීරණය කරයි. DTS සහ TrueHD සැමවිටම පළමුව උපාංගයේදී විකේතනය කෙරේ.';

  @override
  String get settingsAudioPassthroughOutput => 'සෘජු සම්ප්රේෂණ ප්රතිදානය';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI සබැඳිය සඳහා බිට්ස්ට්රීම් ඇසුරුම් කරන්නේ කුමක්ද යන්න. මෙම උපාංගයේ සෘජු සම්ප්රේෂණය නිහඬ නම් හෝ බාධා සහිත නම් යෙදුම් ඇසුරුම්කාරකය උත්සාහ කරන්න.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'ස්වයංක්රීය, පද්ධති ඇසුරුම්කාරකය (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'යෙදුම් ඇසුරුම්කාරකය (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'යෙදුම (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'TrueHD සඳහා පමණක් යෙදුම් ඇසුරුම්කාරකය';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'යෙදුම (TrueHD පමණි)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'බොහෝ රූපවාහිනී සහ රිසීවර සමඟ ක්රියා කරයි. මෙතැනින් ආරම්භ කරන්න.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'ස්වයංක්රීය ක්රමය සමඟ සෘජු සම්ප්රේෂණය නිහඬ නම් හෝ බාධා සහිත නම් මෙය උත්සාහ කරන්න.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'ස්වයංක්රීය ක්රමයේදී TrueHD, Atmos නොමැතිව වාදනය වේ නම්, නමුත් යෙදුම් ඇසුරුම්කාරකය සමඟ අනෙක් ආකෘති ආරම්භ නොවේ නම් මෙය උත්සාහ කරන්න.';

  @override
  String get settingsAudioPassthroughFallback =>
      'නිහඬ සෘජු සම්ප්රේෂණය විකේතනය කරන්න';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'ප්රතිදානයට සෘජු සම්ප්රේෂණ පථයක් වාදනය කළ නොහැකිව නිහඬව පවතී නම්, ඒ වෙනුවට එය මෙම උපාංගයේ විකේතනය කරන්න.';

  @override
  String get settingsDownmixToStereoDescription =>
      'විකේතනය කළ සියලුම ශ්රව්ය නාලිකා දෙකකට මිශ්ර කරන්න.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) ඇතුළුව E-AC-3 බිට්ස්ට්රීම් කරන්න.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X ඇතුළුව DTS-HD බිට්ස්ට්රීම් කරන්න.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos ඇතුළුව TrueHD බිට්ස්ට්රීම් කරන්න.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD පාස්ත්‍රූ';

  @override
  String get settingsDetectedAudioCapabilities => 'හඳුනාගත් ශ්‍රව්‍ය හැකියාවන්';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ධාවන කාලයේ හැකියාවන් පිළිබඳ තොරතුරු තවම නොමැත.';

  @override
  String get settingsAudioRouteLabel => 'මාර්ගය';

  @override
  String get settingsAudioDecodeLabel => 'විකේතනය';

  @override
  String get settingsAudioPassthroughLabel => 'පාස්ත්‍රූ';

  @override
  String get settingsAudioHdRoute => 'HD ශ්‍රව්‍ය මාර්ගය';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ස්පීකරය';

  @override
  String get settingsAudioRouteHeadphones => 'හෙඩ්ෆෝන්';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'රාත්රී මාදිලිය';

  @override
  String get compressDynamicRange => 'ගතික පරාසය සම්පීඩනය කරන්න';

  @override
  String get advancedMpv => 'උසස් mpv';

  @override
  String get enableCustomMpvConf => 'අභිරුචි mpv.conf සබල කරන්න';

  @override
  String get applyMpvConfBeforePlayback =>
      'නැවත ධාවනය ආරම්භ කිරීමට පෙර පරිශීලක-නිශ්චිත mpv.conf යොදන්න';

  @override
  String get unsafeAdvancedMpvOptions => 'අනාරක්ෂිත උසස් mpv විකල්ප';

  @override
  String get unsafeMpvOptionsDescription =>
      'පුළුල් mpv විකල්ප කට්ටලයකට ඉඩ දෙන්න. පසුධාවන හැසිරීම බිඳ දැමිය හැක.';

  @override
  String get hardwareDecoding => 'දෘඪාංග විකේතනය කිරීම';

  @override
  String get hardwareDecodingSubtitle =>
      'කාර්ය සාධනය වැඩි දියුණු කළ හැකි නමුත් සමහර උපාංගවල නැවත ධාවනය ගැටලු ඇති කළ හැක.';

  @override
  String get nextUpAndQueuing => 'ඊළඟට සහ පෝලිමේ';

  @override
  String get nextUpDisplay => 'ඊළඟට දර්ශනය';

  @override
  String get extended => 'දිගු කර ඇත';

  @override
  String get minimal => 'අවමයි';

  @override
  String get nextUpTimeout => 'ඊළඟට කල් ඉකුත්වීම';

  @override
  String secondsValue(int value) {
    return '$valueතත්';
  }

  @override
  String get mediaQueuing => 'මාධ්‍ය පෝලිමේ';

  @override
  String get autoQueueNextEpisodes => 'මීළඟ කථාංග ස්වයංක්‍රීය පෝලිමේ';

  @override
  String get stillWatchingPrompt => 'තවමත් Prompt නරඹමින්';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'කථාංග $episodesක් / පැය $hoursකට පසු';
  }

  @override
  String get resumeAndSkip => 'දිගටම කිරීම සහ මඟහැරීම';

  @override
  String get resumeRewind => 'දිගටම කිරීමේදී ආපසු යාම';

  @override
  String get unpauseRewind => 'Rewind නවත්වන්න';

  @override
  String get fiveSeconds => 'තත්පර 5 යි';

  @override
  String get tenSeconds => 'තත්පර 10 යි';

  @override
  String get fifteenSeconds => 'තත්පර 15 යි';

  @override
  String get thirtySeconds => 'තත්පර 30 යි';

  @override
  String get skipBackLength => 'ආපසු මඟහරින කාලය';

  @override
  String get skipForwardLength => 'ඉදිරියට මඟහරින කාලය';

  @override
  String get customMpvConfPath => 'අභිරුචි mpv.conf මාර්ගය';

  @override
  String get notSetMpvConf =>
      'සකසා නැත. Moonfin යෙදුම්/දත්ත ෆෝල්ඩරවල පෙරනිමි mpv.conf එකක් උත්සාහ කරනු ඇත.';

  @override
  String get selectMpvConf => 'mpv.conf තෝරන්න';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'විලාස සැකසුම් (ප්‍රමාණය, වර්ණය, ඕෆ්සෙට්) පෙළ-පාදක උපසිරැසි සඳහා (SRT, VTT, TTML) අදාළ වේ. \"ASS/SSA Direct Play\" ක්‍රියාවිරහිත කර ඇත්නම් මිස ASS/SSA උපසිරැසි ඔවුන්ගේම කාවැද්දූ මෝස්තරයක් භාවිතා කරයි. Bitmap උපසිරැසි (PGS, DVB, VobSub) නැවත සකස් කළ නොහැක.';

  @override
  String get defaultSubtitleLanguage => 'පෙරනිමි උපසිරැසි භාෂාව';

  @override
  String get subtitleDownloadLanguages => 'උපසිරැසි බාගත කිරීමේ භාෂා';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'උපසිරැසි බාගත කිරීමේදී සෙවිය යුතු භාෂා, 5 ක් දක්වා. ස්වයංක්රීය ක්රමය ඔබේ පෙරනිමි උපසිරැසි භාෂාවෙන් හෝ වීඩියෝවෙන් තෝරාගත් එක් භාෂාවක් සොයයි.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'ප්රමුඛ ද්විතීයික උපසිරැසි භාෂාව';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'දෙවන උපසිරැසි පථයක් එකවර පෙන්වන්න. එවිට උපසිරැසි මෙනුව ප්රධාන හෝ දෙවන පථය මුලින් තෝරන ලෙස අසයි';

  @override
  String get defaultToNoSubtitles => 'උපසිරැසි නැත යන්නට පෙරනිමිය';

  @override
  String get turnOffSubtitlesByDefault => 'පෙරනිමියෙන් උපසිරැසි අක්‍රිය කරන්න';

  @override
  String get subtitleSize => 'උපසිරැසි ප්රමාණය';

  @override
  String get primarySubtitleSlot => 'ප්රධාන පථය';

  @override
  String get secondarySubtitleSlot => 'ද්විතීයික පථය';

  @override
  String get secondarySubtitleTrack => 'ද්විතීයික උපසිරැසි';

  @override
  String get secondaryDelayAdjustment => 'ද්විතීයික ප්රමාද ගැළපුම';

  @override
  String decreaseValue(String setting) {
    return '$setting අඩු කරන්න';
  }

  @override
  String increaseValue(String setting) {
    return '$setting වැඩි කරන්න';
  }

  @override
  String get textFillColor => 'පෙළ පිරවුම් වර්ණය';

  @override
  String get backgroundColor => 'පසුබිම් වර්ණය';

  @override
  String get textStrokeColor => 'පෙළ පහර වර්ණය';

  @override
  String get subtitleCustomization => 'උපසිරැසි අභිරුචිකරණය';

  @override
  String get subtitleCustomizationDescription =>
      'උපසිරැසි පෙනුම අභිරුචිකරණය කරන්න';

  @override
  String get subtitleMode => 'උපසිරැසි ප්‍රකාරය';

  @override
  String get subtitleModeFlagged => 'සලකුණු කළ';

  @override
  String get subtitleModeAlways => 'සැමවිටම';

  @override
  String get subtitleModeForeign => 'විදෙස්';

  @override
  String get subtitleModeForced => 'බලාත්මක';

  @override
  String get subtitleModeFlaggedDescription =>
      'මාධ්‍ය ගොනුවේ පාරදත්තවල \"default\" හෝ \"forced\" ලෙස අභ්‍යන්තරව සලකුණු කර ඇති පථ වාදනය කරයි.';

  @override
  String get subtitleModeAlwaysDescription =>
      'වීඩියෝවක් ආරම්භ වන සෑම විටම ස්වයංක්‍රීයව උපසිරැසි පූරණය කර පෙන්වයි.';

  @override
  String get subtitleModeForeignDescription =>
      'පෙරනිමි ශ්‍රව්‍ය පථය විදෙස් භාෂාවකින් නම් ස්වයංක්‍රීයව උපසිරැසි ක්‍රියාත්මක කරයි.';

  @override
  String get subtitleModeForcedDescription =>
      'forced පාරදත්ත සලකුණින් පැහැදිලිව ටැග් කර ඇති උපසිරැසි පමණක් පූරණය කරයි.';

  @override
  String get subtitleModeNoneDescription =>
      'ස්වයංක්‍රීය උපසිරැසි පූරණය සම්පූර්ණයෙන්ම අබල කරයි.';

  @override
  String get fallbackSubtitleLanguage => 'විකල්ප උපසිරැසි භාෂාව';

  @override
  String get subtitleStream => 'උපසිරැසි ප්‍රවාහය';

  @override
  String get subtitlePreviewText =>
      'ඉක්මන් දුඹුරු නරියා කම්මැලි බල්ලා උඩින් පනිනවා';

  @override
  String get verticalOffset => 'සිරස් ඕෆ්සෙට්';

  @override
  String get pgsDirectPlay => 'PGS සෘජු වාදනය';

  @override
  String get directPlayPgsSubtitles => 'සෘජු වාදනය PGS උපසිරැසි';

  @override
  String get assSsaDirectPlay => 'ASS/SSA සෘජු වාදනය';

  @override
  String get directPlayAssSsaSubtitles => 'සෘජු වාදනය ASS/SSA උපසිරැසි';

  @override
  String get white => 'සුදු';

  @override
  String get black => 'කළු';

  @override
  String get yellow => 'කහ';

  @override
  String get green => 'කොළ පාටයි';

  @override
  String get cyan => 'සියන්';

  @override
  String get red => 'රතු';

  @override
  String get transparent => 'විනිවිද පෙනෙන';

  @override
  String get semiTransparentBlack => 'අර්ධ විනිවිද පෙනෙන කළු';

  @override
  String get semiTransparentWhite => 'අර්ධ විනිවිද පෙනෙන සුදු';

  @override
  String get lightGray => 'ළා අළු';

  @override
  String get darkGray => 'තද අළු';

  @override
  String get blue => 'නිල්';

  @override
  String get magenta => 'මැජෙන්ටා';

  @override
  String get global => 'ගෝලීය';

  @override
  String get desktop => 'ඩෙස්ක්ටොප්';

  @override
  String get mobile => 'ජංගම';

  @override
  String get tv => 'රූපවාහිනිය';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile පැතිකඩේ සැකසීම් පූරණය කරන ලදී.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile පැතිකඩේ සැකසීම් පූරණය කිරීමට අසමත් විය.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'දේශීය සැකසීම් $profile පැතිකඩට සමමුහුර්ත කරන ලදී.';
  }

  @override
  String get syncing => 'සමමුහුර්ත කරමින්...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile යළි පිහිටුවන්නද?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'මෙය සේවාදායකයෙන් $profile පැතිකඩ මකා දමන අතර, මෙම උපාංගයේ සමමුහුර්ත කළ සෑම සැකසුමක්ම එහි පෙරනිමියට යළි පිහිටුවයි.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'මෙය සේවාදායකයෙන් සුරැකි සෑම පැතිකඩක්ම මකා දමන අතර, මෙම උපාංගයේ සමමුහුර්ත කළ සෑම සැකසුමක්ම එහි පෙරනිමියට යළි පිහිටුවයි.';

  @override
  String profileReset(String profile) {
    return '$profile පැතිකඩ පෙරනිමියට යළි පිහිටුවන ලදී.';
  }

  @override
  String get resetRatingsTitle => 'ශ්රේණිගත කිරීම් යළි පිහිටුවන්නද?';

  @override
  String get resetRatingsDescription =>
      'මෙය පෙන්වන මූලාශ්ර සහ ඒවා දිස්වන පිළිවෙළ ඇතුළුව, සෑම ශ්රේණිගත කිරීමේ සැකසුමක්ම එහි පෙරනිමියට යළි පිහිටුවයි.';

  @override
  String get ratingsReset => 'ශ්රේණිගත කිරීම් පෙරනිමියට යළි පිහිටුවන ලදී.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile පැතිකඩ යළි පිහිටුවීමට අපොහොසත් විය.';
  }

  @override
  String get profileSyncHidden => 'පැතිකඩ සමමුහුර්ත කිරීම සැඟවී ඇත';

  @override
  String get enablePluginSyncDescription =>
      'මෙහි පැතිකඩ පාලන පෙන්වීමට Plugin සැකසීම් තුළ Server Plugin Sync සබල කරන්න.';

  @override
  String get quality => 'ගුණාත්මකභාවය';

  @override
  String get defaultDownloadQuality => 'පෙරනිමි බාගත කිරීමේ ගුණාත්මකභාවය';

  @override
  String get network => 'ජාලය';

  @override
  String get wifiOnlyDownloads => 'WiFi-පමණි බාගැනීම්';

  @override
  String get tvOfflineDownloads => 'නොබැඳි බාගත කිරීම් සබල කරන්න';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'අයිතම පිටුවල බාගත කිරීමේ ක්රියා පෙන්වන්න';

  @override
  String get reportDownloadsActivity => 'සේවාදායකයේ බාගැනීම් පෙන්වන්න';

  @override
  String get reportDownloadsActivitySubtitle =>
      'ඔබේ ට්‍රාන්ස්කෝඩ් කළ බාගැනීම් උපකරණ පුවරුවේ බැලීමට සේවාදායක පරිපාලකයාට ඉඩ දෙන්න';

  @override
  String get onlyDownloadOnWifi => 'WiFi වෙත සම්බන්ධ වූ විට පමණක් බාගත කරන්න';

  @override
  String get storage => 'ගබඩා කිරීම';

  @override
  String get storageUsed => 'භාවිතා කරන ගබඩා';

  @override
  String get manage => 'කළමනාකරණය කරන්න';

  @override
  String get calculating => 'ගණනය කරමින්...';

  @override
  String get downloadLocation => 'ස්ථානය බාගන්න';

  @override
  String get defaultLabel => 'පෙරනිමිය';

  @override
  String get sdCard => 'SD කාඩ්පත';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android මඟින් Moonfin හට ඉඩ දෙන්නේ එයට අයත් ෆෝල්ඩරවලට පමණක් ලිවීමට වන අතර, මෙම උපාංගයේ ඉවත් කළ හැකි ආචයනයක් නොමැත. වෙනත් යෙදුම්වලට ප්රවේශ විය හැකි ස්ථානයක බාගත කිරීම් තබා ගැනීමට ඉහත ඇති \'බාගත කිරීම් ෆෝල්ඩරයට සුරකින්න\' සක්රිය කරන්න.';

  @override
  String get saveToDownloadsFolder => 'බාගැනීම් ෆෝල්ඩරයට සුරකින්න';

  @override
  String get downloadsVisibleToOtherApps =>
      'බාගැනීම්/Moonfin — වෙනත් යෙදුම්වලට දෘශ්‍යමාන වේ';

  @override
  String get dangerZone => 'අවදානම් කලාපය';

  @override
  String get clearAllDownloads => 'සියලුම බාගැනීම් හිස් කරන්න';

  @override
  String get original => 'මුල්';

  @override
  String get changeDownloadLocation => 'බාගැනීම් ස්ථානය වෙනස් කරන්න';

  @override
  String get changeDownloadLocationDescription =>
      'නව බාගැනීම් තෝරාගත් ෆෝල්ඩරයට සුරකිනු ඇත. පවතින බාගැනීම් ඒවායේ වත්මන් ස්ථානයේ පවතිනු ඇති අතර ගබඩා සැකසීම් වෙතින් කළමනාකරණය කළ හැක.';

  @override
  String get confirm => 'තහවුරු කරන්න';

  @override
  String get cannotWriteToFolder =>
      'තෝරාගත් ෆෝල්ඩරයට ලිවිය නොහැක. කරුණාකර වෙනත් ස්ථානයක් තෝරන්න හෝ ගබඩා අවසර ලබා දෙන්න.';

  @override
  String get saveToDownloadsFolderQuestion => 'බාගැනීම් ෆෝල්ඩරයට සුරකින්නද?';

  @override
  String get saveToDownloadsFolderDescription =>
      'බාගත කළ මාධ්‍ය ඔබගේ උපාංගයේ බාගැනීම්/Moonfin වෙත සුරකිනු ඇත. මෙම ගොනු ඔබගේ ගැලරිය හෝ සංගීත වාදකය වැනි වෙනත් යෙදුම්වලට දෘශ්‍යමාන වනු ඇත.\n\nපවතින බාගැනීම් ඒවායේ වත්මන් ස්ථානයේ පවතිනු ඇත.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'ට්රාන්ස්කෝඩ් වෙමින්: ඉතිරි කාලය ලබා ගත නොහැක';

  @override
  String get enable => 'සබල කරන්න';

  @override
  String get clearAllDownloadsWarning =>
      'මෙය බාගත කළ සියලුම මාධ්‍ය මකනු ඇති අතර පසුගමනය කළ නොහැක.';

  @override
  String get clearAll => 'සියල්ල හිස් කරන්න';

  @override
  String get navigationStyle => 'නාවික විලාසය';

  @override
  String get topBar => 'ඉහළ තීරුව';

  @override
  String get leftSidebar => 'වම් පැති තීරුව';

  @override
  String get showShuffleButton => 'ෂෆල් බොත්තම පෙන්වන්න';

  @override
  String get showGenresButton => 'ප්‍රභේද බොත්තම පෙන්වන්න';

  @override
  String get showFavoritesButton => 'ප්‍රියතම බොත්තම පෙන්වන්න';

  @override
  String get showLiveTvButton => 'සජීවී රූපවාහිනී බොත්තම පෙන්වන්න';

  @override
  String get showDownloadsButton => 'බාගත කිරීම් බොත්තම පෙන්වන්න';

  @override
  String get showLibrariesInButton => 'මෙවලම් තීරුවේ පුස්තකාල පෙන්වන්න';

  @override
  String get showLibrariesIndividually => 'පුස්තකාල වෙන වෙනම පෙන්වන්න';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'පුස්තකාල මෙනුව වෙනුවට සෑම පුස්තකාලයක්ම සංචාලන තීරුවේ වෙනම බොත්තමක් ලෙස පෙන්වන්න';

  @override
  String get navbarAlwaysExpanded => 'සංචාලන තීරුවේ ලේබල සැමවිටම විදහන්න';

  @override
  String get showSeerrButton => 'Seerr බොත්තම පෙන්වන්න';

  @override
  String get navbarOpacity => 'Navbar පාරාන්ධතාව';

  @override
  String get navbarColor => 'නවබාර් වර්ණය';

  @override
  String get mediaBarOverlayColor => 'ආවරණ වර්ණය';

  @override
  String get mediaBarOverlayOpacity => 'ආවරණ පාරාන්ධතාව';

  @override
  String get gray => 'අළු';

  @override
  String get darkBlue => 'තද නිල්';

  @override
  String get purple => 'දම් පාට';

  @override
  String get teal => 'ටීල්';

  @override
  String get navy => 'නාවික හමුදාව';

  @override
  String get charcoal => 'අඟුරු';

  @override
  String get brown => 'දුඹුරු';

  @override
  String get darkRed => 'තද රතු';

  @override
  String get darkGreen => 'තද කොළ';

  @override
  String get slate => 'ස්ලයිට්';

  @override
  String get indigo => 'ඉන්ඩිගෝ';

  @override
  String get libraryDisplay => 'පුස්තකාල සංදර්ශකය';

  @override
  String get posterLabel => 'පෝස්ටර්';

  @override
  String get thumbnailLabel => 'සිඟිති රුව';

  @override
  String get bannerLabel => 'බැනරය';

  @override
  String get overridePerLibrarySettings => 'එක් පුස්තකාලයේ සිටුවම් අභිබවා යන්න';

  @override
  String get applyImageTypeToAllLibraries =>
      'සියලුම පුස්තකාල සඳහා රූප වර්ගය යොදන්න';

  @override
  String get multiServerLibraries => 'බහු-සේවාදායක පුස්තකාල';

  @override
  String get showLibrariesFromAllServers =>
      'සියලුම සම්බන්ධිත සර්වර් වලින් පුස්තකාල පෙන්වන්න';

  @override
  String get mergeLibrariesByType =>
      'චිත්රපට සහ කතා මාලා පුස්තකාල ඒකාබද්ධ කරන්න';

  @override
  String get mergeLibrariesByTypeDescription =>
      'බහු-සේවාදායක පුස්තකාල සක්රිය විට, සියලුම සේවාදායකයන් සඳහා එක් චිත්රපට පුස්තකාලයක් සහ එක් කතා මාලා පුස්තකාලයක් පෙන්වන්න. සේවාදායකයන් කිහිපයක ඇති මාතෘකාවක් එක් වරක් පමණක් ලැයිස්තුගත කෙරේ.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'සේවාදායක $count ක',
      one: 'සේවාදායක $count ක',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return '$servers හි වෙනස් කර නැත';
  }

  @override
  String get recentlyAddedAndReleased => 'මෑතකදී එක් කළ සහ නිකුත් වූ';

  @override
  String get hideWatchedInRecentRows => 'නැරඹූ දෑ සඟවන්න';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'මෑතකදී එක් කළ සහ මෑතකදී නිකුත් වූ මුල් පිටු පේළිවලින් නැරඹූ දෑ සඟවන්න.';

  @override
  String get mergeRecentRowsByType => 'වර්ගය අනුව මෑත පේළි ඒකාබද්ධ කරන්න';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'මෑතකදී එක් කළ සහ මෑතකදී නිකුත් වූ මුල් පිටුවේ පේළි සඳහා එකම වර්ගයේ වෙනම පුස්තකාල එක් කරන්න.';

  @override
  String get libraryView => 'පුස්තකාල දසුන';

  @override
  String get libraryStyle => 'වීඩියෝ පුස්තකාල විලාසය';

  @override
  String get libraryStyleDescription =>
      'සම්භාව්ය ක්රමය යනු අයිකන බොත්තම් සහිත මුල් ශීර්ෂයයි. නවීන ක්රමය සෙවුම සහ ලේබල් කළ පෙළගැස්ම, කණ්ඩායම් සහ පෙරහන් බොත්තම් එක් තීරුවක තබයි. ඩොක් කළ ක්රමය පාලන සහ අකුරු පැති පුවරුවකට ගෙන යයි.';

  @override
  String get libraryStyleDescriptionPhone =>
      'සම්භාව්ය ක්රමය යනු අයිකන බොත්තම් සහිත මුල් ශීර්ෂයයි. නවීන ක්රමය සෙවුමට යටින් ලේබල් කළ පෙළගැස්ම, කණ්ඩායම් සහ පෙරහන් ටැග් එක් කරයි. ඩොක් කළ ක්රමය තිරයේ පහළ තීරුවක පාලන තබා ගනී.';

  @override
  String get libraryStyleClassic => 'සම්භාව්‍ය';

  @override
  String get libraryStyleModern => 'නවීන';

  @override
  String get libraryStyleDocked => 'පහළ රැඳවූ';

  @override
  String get bookLibraryStyle => 'පොත් පුස්තකාල විලාසය';

  @override
  String get bookLibraryStyleDescription =>
      'සම්භාව්ය යනු විශේෂ පොතක් යටතේ ඇති මුල් රාක්ක වේ. කියවීම් කාමරය ඔබ කියවමින් සිටින දෑ විශාල කාඩ්පත්වල මුලින්ම පෙන්වයි. පොත්හල මගින් මුළු පුස්තකාලයම ජාලයක් ලෙස පිරික්සීමට ඉඩ සලසයි.';

  @override
  String get bookLibraryStyleClassic => 'සම්භාව්‍ය';

  @override
  String get bookLibraryStyleReadingRoom => 'කියවීම් කාමරය';

  @override
  String get bookLibraryStyleBookstore => 'පොත්හල';

  @override
  String get musicLibraryStyle => 'සංගීත පුස්තකාල විලාසය';

  @override
  String get musicLibraryStyleDescription =>
      'සම්භාව්ය යනු \'නැවත අරඹන්න\' කාඩ්පතක් යටතේ ඇති මුල් පේළි වේ. ඉක්මන් ප්රවේශය ඔබේ මෑත ඇල්බම සහ ධාවන ලැයිස්තු ජාලයකින් ආරම්භ වේ. Immersive මගින් ඔබ සවන් දෙමින් සිටින ඇල්බමය මුලින්ම පෙන්වයි.';

  @override
  String get musicLibraryStyleClassic => 'සම්භාව්‍ය';

  @override
  String get musicLibraryStyleQuickAccess => 'ඉක්මන් ප්රවේශය';

  @override
  String get musicLibraryStyleImmersive => 'පූර්ණ දසුන';

  @override
  String get jumpBackIn => 'යළි පිවිසෙන්න';

  @override
  String get yourPlaylists => 'ඔබේ ධාවන ලැයිස්තු';

  @override
  String get fromThisAlbum => 'මෙම ඇල්බමයෙන්';

  @override
  String get searchMusic => 'සංගීතය සොයන්න';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පොත් මාලා $count',
      one: 'පොත් මාලා $count',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count ක්රියාත්මකයි';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'සියලුම මාතෘකා $count පිරික්සන්න',
      one: 'සියලුම මාතෘකා $count පිරික්සන්න',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'පොත් සොයන්න';

  @override
  String get libraryShowLabel => 'පෙන්වන්න';

  @override
  String get libraryAToZ => 'A සිට Z දක්වා';

  @override
  String get libraryJumpToLetter => 'අකුර වෙත යන්න';

  @override
  String get groupItemsIntoCollections => 'අයිතම එකතුවලට කාණ්ඩගත කරන්න';

  @override
  String get hideCollectionAssociatedItems =>
      'පුස්තකාල පිරික්සන විට එකතුවකට අයත් පුස්තකාල අයිතම සඟවන්න';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'පුස්තකාල කාණ්ඩගත කිරීමේ දැන්වීම';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'මෙම සැකසුම භාවිත කිරීමට, ඔබේ Jellyfin හෝ Emby සේවාදායකයේ ඔබේ පුස්තකාලයේ Display සැකසීම් යටතේ \"Group movies into collections\" සහ/හෝ \"Group shows into collections\" පුස්තකාල සැකසීම් සබල කර ඇති බවට වග බලා ගන්න.';

  @override
  String get libraryVisibility => 'පුස්තකාල දෘශ්‍යතාව';

  @override
  String get libraryVisibilityDescription =>
      'පුස්තකාලයකට මුල් පිටුව දෘශ්‍යතාව ටොගල් කරන්න. වෙනස්කම් බලාත්මක වීමට Moonfin නැවත ආරම්භ කරන්න.';

  @override
  String get showInNavigation => 'සංචාලනය තුළ පෙන්වන්න';

  @override
  String get showInLatestMedia => 'නවතම මාධ්‍යවල පෙන්වන්න';

  @override
  String get libraryOrder => 'පුස්තකාල අනුපිළිවෙළ';

  @override
  String get libraryOrderSubtitle => 'ඔබේ පුස්තකාලවල අනුපිළිවෙළ තෝරන්න';

  @override
  String get libraryOrderDescription =>
      'ඔබේ පුස්තකාල මගේ මාධ්ය, මෑතකදී එක් කළ පේළි සහ සංචාලන තීරුවේ මෙම පිළිවෙළට දිස්වේ. මෙම පිළිවෙළ ඔබේ සේවාදායක ගිණුමේ සුරැකෙන බැවින්, ඔබ පුරන වෙනත් යෙදුම්ද එයම භාවිත කරයි.';

  @override
  String get libraryOrderTvHint =>
      'තෝරාගත් පුස්තකාලය ගෙන යාමට වමට හෝ දකුණට ඔබන්න.';

  @override
  String get libraryOrderSaveFailed =>
      'පුස්තකාල අනුපිළිවෙල සුරැකීමට නොහැකි විය';

  @override
  String get sourceLibraries => 'මූලාශ්ර පුස්තකාල';

  @override
  String get sourceCollections => 'මූලාශ්ර එකතු කිරීම්';

  @override
  String get excludedGenres => 'බැහැර කළ ප්‍රභේද';

  @override
  String get selectAll => 'සියල්ල තෝරන්න';

  @override
  String itemsSelected(int count) {
    return '$countක් තෝරා ඇත';
  }

  @override
  String get mediaBar => 'මාධ්ය තීරුව';

  @override
  String get mediaSources => 'මාධ්ය මූලාශ්ර';

  @override
  String get behavior => 'හැසිරීම';

  @override
  String get seconds => 'තත්පර';

  @override
  String get mediaBarMode => 'මාධ්‍ය තීරු විලාසය';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD අතර තෝරන්න, නැතහොත් මාධ්‍ය තීරුව අක්‍රිය කරන්න';

  @override
  String get peekHomeRows => 'මුල් පිටු පේළි මඳක් පෙන්වන්න';

  @override
  String get peekHomeRowsDescription =>
      'මාධ්ය තීරුවේ පහළින් පළමු පේළියේ ඉහළ අඩ පෙන්වන්න';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'මැක්ඩී';

  @override
  String get mediaBarModeOff => 'අක්‍රියයි';

  @override
  String get mediaBarModeBookshelf => 'පොත් රාක්කය';

  @override
  String get mediaBarModeGallery => 'ගැලරිය';

  @override
  String get mediaBarModeBanner => 'බැනරය';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'මාධ්‍ය තීරුව සබල කරන්න';

  @override
  String get showFeaturedContentSlideshow =>
      'නිවසේ විශේෂාංගගත අන්තර්ගත විනිවිදක පෙන්වන්න';

  @override
  String get contentType => 'අන්තර්ගත වර්ගය';

  @override
  String get mediaBarSourceType => 'මූලාශ්රය';

  @override
  String get mediaBarSourceRandom => 'අහඹු';

  @override
  String get mediaBarSortOrder => 'පෙළගැස්වීමේ අනුපිළිවෙළ';

  @override
  String get mediaBarSortOrderDescription =>
      'තෝරාගත් මාධ්ය තීරු ස්ලයිඩ පෙන්වන අනුපිළිවෙළ';

  @override
  String get mediaBarSortDefault => 'මූලාශ්රයේ පෙරනිමිය';

  @override
  String get mediaBarSortRandom => 'අහඹු';

  @override
  String get mediaBarSortDateAddedNewest => 'එක් කළ දිනය (නවතම පළමුව)';

  @override
  String get mediaBarSortDateAddedOldest => 'එක් කළ දිනය (පැරණිතම පළමුව)';

  @override
  String get mediaBarSortReleaseDateNewest => 'නිකුත් කළ දිනය (නවතම මුලින්)';

  @override
  String get mediaBarSortReleaseDateOldest => 'නිකුත් කළ දිනය (පැරණිතම මුලින්)';

  @override
  String get mediaBarNewReleaseBanner => 'නව නිකුතු බැනරය';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'කොටසක් විකාශය වූ පසු එය නව කොටසක් ලෙස සලකන කාලසීමාව.';

  @override
  String get mediaBarNewSeries => 'නව කතා මාලාව';

  @override
  String get mediaBarNewSeason => 'නව වාරය';

  @override
  String get mediaBarNewEpisode => 'නව කොටස';

  @override
  String get mediaBarNewEpisodes => 'නව කොටස්';

  @override
  String get mediaBarNewMovie => 'නව චිත්රපටය';

  @override
  String get mediaBarNewReleasesSection => 'නව නිකුතු';

  @override
  String get mediaBarSourceNewReleasesAll => 'නව නිකුතු';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'නව කතා මාලා, වාර, කොටස් සහ චිත්රපට සලකුණු කරන්න.';

  @override
  String get mediaBarNewReleaseKinds => 'ලේබල';

  @override
  String get mediaBarNewEpisodeDays => 'නව කොටස් කාලසීමාව';

  @override
  String get mediaBarNewMovieDays => 'නව චිත්රපට කාලසීමාව';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'චිත්රපටයක් නිකුත් වූ පසු එය කොපමණ කාලයක් අලුත් ලෙස පවතින්නේද යන්න. සිනමාහල් චිත්රපට බොහෝ විට නිකුත් වී ටික කාලයකට පසු සේවාදායකයන් වෙත ලැබෙන බැවින්, කොටස්වලට වඩා වැඩි කාලයක් ලබා දෙන්න.';

  @override
  String get mediaBarNewMovieDetail => 'ටැග්ලයිනය පෙන්වන්න';

  @override
  String get mediaBarNewMovieDetailDescription =>
      '\'නව චිත්රපටය\' යටතේ චිත්රපටයේ ටැග්ලයිනය පෙන්වන්න. එය නොමැති නම්, ලේබලය පමණක් දිස්වේ.';

  @override
  String get mediaBarFollowedFirst => 'අනුගමනය කරන කතා මාලා මුලට';

  @override
  String get mediaBarFollowedFirstDescription =>
      'ඔබ ආරම්භ කළ හෝ ප්රියතම ලෙස සලකුණු කළ කතා මාලා මුලින්ම පෙන්වයි.';

  @override
  String get moviesAndTvShows => 'චිත්‍රපට සහ රූපවාහිනී වැඩසටහන්';

  @override
  String get moviesOnly => 'චිත්‍රපට පමණයි';

  @override
  String get tvShowsOnly => 'රූපවාහිනී වැඩසටහන් පමණි';

  @override
  String get itemCount => 'අයිතම ගණන';

  @override
  String get noneSelected => 'කිසිවක් තෝරා නැත';

  @override
  String get noneExcluded => 'කිසිවක් බැහැර කර නැත';

  @override
  String get autoAdvance => 'ස්වයංක්‍රීය අත්තිකාරම්';

  @override
  String get autoAdvanceSlides => 'ඊළඟ ස්ලයිඩයට ස්වයංක්‍රීයව ඉදිරියට යන්න';

  @override
  String get autoAdvanceInterval => 'ස්වයංක්‍රීය අත්තිකාරම් පරතරය';

  @override
  String get trailerPreview => 'ට්‍රේලර් පෙරදසුන';

  @override
  String get autoPlayTrailers =>
      'තත්පර 3කට පසු මාධ්‍ය තීරුවේ ට්‍රේලර් ස්වයංක්‍රීයව ධාවනය කරන්න';

  @override
  String get trailerAudio => 'ට්‍රේලර ශ්‍රව්‍යය';

  @override
  String get enableTrailerAudio =>
      'මාධ්‍ය තීරුවේ ට්‍රේලර සඳහා ශ්‍රව්‍යය සබල කරන්න';

  @override
  String get trailerVolume => 'පූර්ව දර්ශන ශබ්ද මට්ටම';

  @override
  String get trailerVolumeDescription =>
      'මාධ්ය තීරුවේ පූර්ව දර්ශන වාදනය වන ශබ්ද මට්ටම';

  @override
  String get trailerCaptions => 'පූර්ව දර්ශන උපසිරැසි';

  @override
  String get trailerCaptionsDescription =>
      'YouTube පූර්ව දර්ශනවල උපසිරැසි පෙන්වන්න';

  @override
  String get episodePreview => 'කථාංග පෙරදසුන';

  @override
  String get mediaPreview => 'මාධ්ය පෙරදසුන';

  @override
  String get episodePreviewDescription =>
      'නාභිගත, සැරිසැරූ, හෝ දිගු-පීඩිත කාඩ්පත් මත තත්පර 30ක පේළිගත පෙරදසුනක් වාදනය කරන්න';

  @override
  String get mediaPreviewDescription =>
      'නාභිගත, සැරිසැරූ, හෝ දිගු වේලාවක් එබූ කාඩ්පත් මත තත්පර 30ක පේළිගත පෙරදසුනක් වාදනය කරන්න';

  @override
  String get previewAudio => 'ශ්‍රව්‍ය පෙරදසුන් කරන්න';

  @override
  String get enablePreviewAudio =>
      'ට්‍රේලරය සහ කථාංග පෙරදසුන් සඳහා ශ්‍රව්‍ය සබල කරන්න';

  @override
  String get previewVolume => 'පෙරදසුන් ශබ්ද ප්රමාණය';

  @override
  String get previewVolumeDescription =>
      'කාඩ්පත් මත මාධ්ය පෙරදසුන් වාදනය වන ශබ්ද ප්රමාණය';

  @override
  String get latestMedia => 'නවතම මාධ්‍ය';

  @override
  String get recentlyReleased => 'මෑතකදී නිකුත් කරන ලදී';

  @override
  String get recentlyReleasedSeriesType => 'මෑතකදී නිකුත් වූ කතා මාලා පෙළගැස්ම';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'මෑතකදී නිකුත් වූ කතා මාලා මුල් පිටුවේ පේළි, කතා මාලාව, නවතම වාරය හෝ නවතම කොටස විකාශය වූ දිනය අනුව පෙළගස්වන්න';

  @override
  String get myMedia => 'මගේ මාධ්‍ය';

  @override
  String get myMediaSmall => 'මගේ මාධ්‍ය (කුඩා)';

  @override
  String get continueWatching => 'නැරඹීම දිගටම කරගෙන යන්න';

  @override
  String get resumeAudio => 'ශ්‍රව්‍ය නැවත ආරම්භ කරන්න';

  @override
  String get resumeBooks => 'පොත් නැවත ආරම්භ කරන්න';

  @override
  String get activeRecordings => 'ක්රියාකාරී පටිගත කිරීම්';

  @override
  String get playlists => 'ධාවන ලැයිස්තු';

  @override
  String get liveTV => 'සජීවී රූපවාහිනිය';

  @override
  String get favoriteChannels => 'ප්රියතම නාලිකා';

  @override
  String get resetToDefaults => 'පෙරනිමියට යළි පිහිටුවන්න';

  @override
  String get homeRowPosterSize => 'මුල් පේළි පෝස්ටර් ප්රමාණය';

  @override
  String get configureImageTypeForEachRow =>
      'එක් එක් සක්‍රීය මුල් පේළිය සඳහා රූප වර්ගය වින්‍යාස කරන්න';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'දිගටම නැරඹීම සහ ඊළඟට ඒකාබද්ධ කරන්න';

  @override
  String get combineBothRows => 'පේළි දෙකම එක් නිවසක කොටසකට ඒකාබද්ධ කරන්න';

  @override
  String get continueWatchingDefaultAction => 'පෙරනිමි ක්රියාව';

  @override
  String get continueWatchingDefaultActionDescription =>
      'දිගටම බලන්න හෝ මීළඟට අයිතමයක් තේරීමේදී සිදු වන දේ';

  @override
  String get goToDetailsScreen => 'විස්තර වෙත යන්න';

  @override
  String get playImmediately => 'වහාම වාදනය කරන්න';

  @override
  String get nextUpMaxDays => 'මීළඟට පේළියේ උපරිම දින ගණන';

  @override
  String get nextUpMaxDaysDescription =>
      'අවසන් වරට නැරඹූ පසු කතා මාලාවක් මීළඟට තුළ රැඳී සිටින කාලය';

  @override
  String daysValue(int days) {
    return 'දින $days';
  }

  @override
  String get fullScreenRows => 'විස්තීරණ මුල් තිර පේළි';

  @override
  String get fullScreenRowsDescription =>
      'මුල් තිර පේළි එක් තිරයකට පේළි 1කට සීමා කරන්න';

  @override
  String get homeRowsPadding => 'පේළි පරතරය';

  @override
  String get homeRowsPaddingDescription =>
      'මුල් පිටුවේ පේළි අතර පරතරය අභිරුචිකරණය කරන්න';

  @override
  String get homeRowsPaddingClassic => 'සම්භාව්ය පේළි පරතරය';

  @override
  String get homeRowsPaddingModern => 'නවීන පේළි පරතරය';

  @override
  String get homeRowsGenresAndStudios => 'ප්රභේද සහ චිත්රාගාර';

  @override
  String get homeRowsExternalLists => 'බාහිර ලැයිස්තු';

  @override
  String get homeRowsStreamingServices => 'ස්ට්රීමිං සේවා';

  @override
  String get perRowSettings => 'පේළියකට සැකසීම්';

  @override
  String get autoLogin => 'ස්වයංක්‍රීය පිවිසුම';

  @override
  String get lastUser => 'අවසාන පරිශීලකයා';

  @override
  String get currentUser => 'වත්මන් පරිශීලකයා';

  @override
  String get alwaysAuthenticate => 'සැමවිටම සත්‍යාපනය කරන්න';

  @override
  String get requirePasswordWithToken =>
      'ගබඩා කර ඇති ටෝකනය සමඟ පවා මුරපදය අවශ්‍ය වේ';

  @override
  String get confirmExit => 'පිටවීම තහවුරු කරන්න';

  @override
  String get showConfirmationBeforeExiting =>
      'පිටවීමට පෙර තහවුරු කිරීම පෙන්වන්න';

  @override
  String get blockContentWithRatings =>
      'පහත ශ්‍රේණිගත කිරීම් සමඟ අන්තර්ගතය අවහිර කරන්න:';

  @override
  String get noContentRatingsFound =>
      'මෙම සේවාදායකයේ අන්තර්ගත ශ්‍රේණිගත කිරීම් තවමත් හමු නොවීය.';

  @override
  String get couldNotLoadServerRatings =>
      'සේවාදායක ශ්‍රේණිගත කිරීම් පූරණය කළ නොහැකි විය. සුරැකි ඇගයීම් පමණක් පෙන්වමින්.';

  @override
  String get couldNotRefreshRatings =>
      'සේවාදායකයෙන් ශ්‍රේණිගත කිරීම් නැවුම් කිරීමට නොහැකි විය. සුරැකි ඇගයීම් පෙන්වමින්.';

  @override
  String get enablePinCode => 'PIN කේතය සබල කරන්න';

  @override
  String get pinSynced => 'PIN සමමුහුර්ත වී ඇත';

  @override
  String get pinResetFailed =>
      'සේවාදායකයේ ඇති PIN කේතය ඉවත් කළ නොහැකි විය. එය තවමත් සකසා ඇත්නම්, එය ඉවත් කරන ලෙස සේවාදායක පරිපාලකයෙකුගෙන් ඉල්ලා සිටින්න.';

  @override
  String get requirePinToAccess =>
      'ඔබගේ ගිණුමට ප්‍රවේශ වීමට PIN එකක් අවශ්‍ය වේ';

  @override
  String get changePin => 'PIN වෙනස් කරන්න';

  @override
  String get setNewPinCode => 'නව PIN කේතයක් සකසන්න';

  @override
  String get removePin => 'PIN ඉවත් කරන්න';

  @override
  String get removePinProtection => 'PIN කේත ආරක්ෂාව ඉවත් කරන්න';

  @override
  String get screensaver => 'තිර සුරැකුම';

  @override
  String get inAppScreensaver => 'යෙදුම තුළ තිර සුරැකුම';

  @override
  String get enableBuiltInScreensaver => 'බිල්ට් තිර සුරැකුම සබල කරන්න';

  @override
  String get mode => 'ප්‍රකාරය';

  @override
  String get libraryArt => 'පුස්තකාල කලාව';

  @override
  String get logo => 'ලාංඡනය';

  @override
  String get clock => 'ඔරලෝසුව';

  @override
  String get timeout => 'කාලය හමාරයි';

  @override
  String minutesShort(int minutes) {
    return 'මිනි. $minutes';
  }

  @override
  String get dimmingLevel => 'අඳුරු මට්ටම';

  @override
  String get screensaverDuringAudio => 'සංගීතය සහ ශ්රව්ය පොත් අතරතුර පෙන්වන්න';

  @override
  String get screensaverDuringAudioDescription =>
      'කවර රූපය පැය ගණනක් තිරයේ රැඳී නොසිටින සේ, ශ්රව්ය වාදනය වන අතරතුර තිර සුරැකුම ආරම්භ වීමට ඉඩ දෙන්න.';

  @override
  String get sleepAfterIdle => 'TV නින්දට යාමට ඉඩ දෙන කාලය';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'ඔබේ TV එකේම තිර සුරැකුම සහ නිද්රා ටයිමරය ක්රියාත්මක විය හැකි වන සේ, බොත්තමක් නොඔබා මෙපමණ කාලයක් ගත වූ පසු Moonfin වසා දමන්න. නැවත අරඹන ස්ථානය සුරැකෙන පරිදි, විරාම කර ඇති ඕනෑම දෙයක් පළමුව නතර කරනු ලැබේ.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'බොත්තමක් ඔබන්නේ නැතිව මෙම කාලය ගත වූ පසු, තිරය ඔබේ Apple TV හි ස්ක්රීන්සේවරයට සහ නිද්රා සැකසුමට භාර දෙන්න. Moonfin විවෘතව පවතින බැවින්, ඔබට නැවැත්වූ තැනින්ම නැවත ආරම්භ කළ හැක.';

  @override
  String get maxAgeRating => 'උපරිම වයස් ශ්‍රේණිගත කිරීම';

  @override
  String get any => 'ඕනෑම';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'වයස් ශ්රේණිගත කිරීම අවශ්ය වේ';

  @override
  String get onlyShowRatedContent => 'ශ්‍රේණිගත කළ අන්තර්ගතය පමණක් පෙන්වන්න';

  @override
  String get displayClockDuringScreensaver =>
      'තිර සුරැකුම අතරතුර ඔරලෝසුව පෙන්වන්න';

  @override
  String get clockModeStatic => 'ස්ථිර';

  @override
  String get clockModeBouncing => 'පනින';

  @override
  String get screensaverGeneralSettings => 'සාමාන්ය සැකසුම්';

  @override
  String get screensaverVisualComponents => 'දෘශ්ය සංරචක';

  @override
  String get screensaverLibraryContent => 'පුස්තකාල අන්තර්ගතය';

  @override
  String get screensaverBackdrop => 'පසුතලය';

  @override
  String get screensaverBackdropBlack => 'කළු';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'සන්සුන්';

  @override
  String get screensaverBackdropNeonPulse => 'නියොන් ස්පන්දනය';

  @override
  String get screensaverBackdropAurora => 'ඔරෝරා';

  @override
  String get screensaverAdditionalComponent => 'අතිරේක සංරචකය';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin ලෝගෝව';

  @override
  String get screensaverComponentRunner => 'ධාවකයා';

  @override
  String get screensaverComponentMovement => 'සංරචක චලනය';

  @override
  String get screensaverComponentPosition => 'සංරචක පිහිටීම';

  @override
  String get screensaverComponentSize => 'සංරචක ප්රමාණය';

  @override
  String get screensaverSourceLibrariesDefault => 'සියල්ල (පෙරනිමි)';

  @override
  String get rottenTomatoesCritics => 'කුණු වූ තක්කාලි (විවේචකයන්)';

  @override
  String get rottenTomatoesAudience => 'කුණු තක්කාලි (ප්‍රේක්ෂක)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'මෙටාක්‍රිටික්';

  @override
  String get metacriticUser => 'Metacritic (පරිශීලක)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'ලිපි පෙට්ටිය';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'ඇනිලිස්ට්';

  @override
  String get communityRating => 'ප්‍රජා ශ්‍රේණිගත කිරීම';

  @override
  String get ratings => 'ශ්රේණිගත කිරීම්';

  @override
  String get additionalRatings => 'අතිරේක ශ්රේණිගත කිරීම්';

  @override
  String get mdblistWatchingNow => 'MDBList හි නරඹමින්';

  @override
  String watchingNowWatchersCount(int count) {
    return 'නරඹන්නන් $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'දැන් නරඹන්නන් $users · චිත්රපට $movies · කතා මාලා $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'අද නැරඹූ අය $users · චිත්රපට $movies · කතා මාලා $shows';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList සහ TMDB ශ්‍රේණිගත කිරීම් පෙන්වන්න';

  @override
  String get ratingLabels => 'ශ්‍රේණිගත කිරීමේ ලේබල';

  @override
  String get showLabelsNextToIcons =>
      'ශ්‍රේණිගත කිරීමේ අයිකන අසල ලේබල පෙන්වන්න';

  @override
  String get ratingBadges => 'ශ්‍රේණිගත කිරීමේ ලාංඡන';

  @override
  String get showDecorativeBadges =>
      'ශ්‍රේණිගත කිරීම් පිටුපස අලංකාර ලාංඡන පෙන්වන්න';

  @override
  String get episodeRatings => 'කථාංග ශ්‍රේණිගත කිරීම්';

  @override
  String get showRatingsOnEpisodes => 'තනි කථාංග මත ශ්‍රේණිගත කිරීම් පෙන්වන්න';

  @override
  String get ratingSources => 'ශ්රේණිගත කිරීමේ මූලාශ්ර';

  @override
  String get ratingSourcesDescription =>
      'යෙදුම පුරා පෙන්වා ඇති ශ්‍රේණිගත කිරීමේ මූලාශ්‍ර සබල කර නැවත ඇණවුම් කරන්න';

  @override
  String get pluginDetected => 'ප්ලගිනය අනාවරණය විය';

  @override
  String get pluginNotDetected => 'ප්ලගිනය අනාවරණය කර නොමැත';

  @override
  String get pluginNotDetectedDescription =>
      'සේවාදායක ප්ලගිනය දැනට අනාවරණය කර නොමැත. ස්ථානීය සැකසීම් තවමත් ඒවායේ සුරැකි අගයන් හෝ බිල්ට් පෙරනිමි භාවිතා කරයි.';

  @override
  String get moonbaseAddress => 'Moonbase ලිපිනය';

  @override
  String get pluginConnected => 'සම්බන්ධයි';

  @override
  String pluginConnectedVersion(String version) {
    return 'සම්බන්ධයි, අනුවාදය $version';
  }

  @override
  String get pluginSyncOn => 'සමමුහුර්තකරණය සක්රියයි';

  @override
  String get pluginSyncOff => 'සමමුහුර්තකරණය අක්රියයි';

  @override
  String get syncProfileDescription =>
      'ඔබ වෙනත් පැතිකඩක් තෝරා ගන්නා තුරු මෙම උපාංගය ඔබ තෝරා ගත් පැතිකඩ සමඟ සමමුහුර්ත වේ.';

  @override
  String get profileAppliesEverywhere => 'සෑම තැනකම අදාළ වේ';

  @override
  String get profileOverridesGlobal => 'පොදු සැකසුම් අභිබවා යයි';

  @override
  String get profileThisDevice => 'මෙම උපාංගය';

  @override
  String get profileLoad => 'පූරණය කරන්න';

  @override
  String get profileLoadSubtitle => 'සේවාදායකයෙන් මෙම උපාංගයට';

  @override
  String get profileSaveSubtitle => 'මෙම උපාංගයේ සිට සේවාදායකයට';

  @override
  String resetNamedProfile(String profile) {
    return '$profile පැතිකඩ යළි පිහිටුවන්න';
  }

  @override
  String get recentRequests => 'මෑත ඉල්ලීම්';

  @override
  String get recentlyAdded => 'මෑතකදී එකතු කරන ලදී';

  @override
  String get trending => 'ප්රවණතා';

  @override
  String get popularMovies => 'ජනප්‍රිය චිත්‍රපට';

  @override
  String get movieGenres => 'චිත්‍රපට ප්‍රභේද';

  @override
  String get upcomingMovies => 'ඉදිරියට එන චිත්‍රපට';

  @override
  String get studios => 'චිත්රාගාර';

  @override
  String get popularSeries => 'ජනප්‍රිය මාලාව';

  @override
  String get seriesGenres => 'ශ්‍රේණි ප්‍රභේද';

  @override
  String get upcomingSeries => 'ඉදිරි මාලාව';

  @override
  String get networks => 'ජාල';

  @override
  String get tags => 'ටැග්';

  @override
  String get genresAndTags => 'ප්රභේද සහ ටැග්';

  @override
  String get seerrDiscoveryRows => 'Seerr සොයාගැනීමේ පේළි';

  @override
  String get seerrDiscoverSliders => 'Seerr සොයාගැනීම් ස්ලයිඩර';

  @override
  String get yourWatchlist => 'ඔබේ නැරඹුම් ලැයිස්තුව';

  @override
  String get resetRowsToDefaults => 'පේළි පෙරනිමියට නැවත සකසන්න';

  @override
  String get enableSeerr => 'Seerr සබල කරන්න';

  @override
  String get showSeerrInNavigation =>
      'සංචාලනයේ Seerr පෙන්වන්න (සේවාදායක ප්ලගිනය අවශ්‍යයි)';

  @override
  String get seerrUnavailable =>
      'සේවාදායක ප්ලගිනය Seerr සහාය අක්‍රිය කර ඇති නිසා ලබා ගත නොහැක.';

  @override
  String get nsfwFilter => 'NSFW පෙරහන';

  @override
  String get hideAdultContent => 'ප්‍රතිඵලවල වැඩිහිටි අන්තර්ගතය සඟවන්න';

  @override
  String get showMissingCollectionItems => 'එකතුවේ නොමැති අයිතම පෙන්වන්න';

  @override
  String get showMissingCollectionItemsDesc =>
      'එකතු පිටුවල නොමැති අයිතම ඇතුළත් කරන්න';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr ලබාගත හැකි තත්ත්ව ලාංඡන පෙන්වන්න';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'යෙදුම පුරා පෝස්ටර් සහ වාර මත Seerr තත්ත්වය පෙන්වන්න';

  @override
  String get seerrBadgeStyle => 'ලාංඡන විලාසය';

  @override
  String get seerrBadgeStyleDescription =>
      'ලාංඡනය මගින් Seerr තිත කෙළවරක පෙන්වයි. බැනරය මගින් තත්ත්වය පෝස්ටරයේ ඉහළ කොටස පුරා පෙන්වයි.';

  @override
  String get seerrBadgeStyleBadge => 'ලාංඡනය';

  @override
  String get seerrNotificationsSection => 'දැනුම්දීම්';

  @override
  String get seerrNotifyNewRequestsTitle => 'නව ඉල්ලීම් දැනුම්දීම්';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'යමෙකු ඉල්ලීමක් ඉදිරිපත් කරන විට මට දැනුම් දෙන්න';

  @override
  String get seerrNotifyLibraryAddedTitle => 'ඉල්ලීම් යාවත්කාලීන';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'අනුමත කළ, ප්‍රතික්ෂේප කළ සහ ඔබේ පුස්තකාලයට එක් කළ';

  @override
  String get seerrNotifyIssuesTitle => 'ගැටලු යාවත්කාලීන';

  @override
  String get seerrNotifyIssuesSubtitle => 'නව ගැටලු, පිළිතුරු සහ විසඳුම්';

  @override
  String get seerrNotifyNewMediaTitle => 'නව මාධ්ය එක් කරන ලදී';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'සේවාදායක පුස්තකාලයට එක් කළ ඕනෑම අලුත් දෙයක්';

  @override
  String get seerrTestNotification => 'පරීක්ෂණ දැනුම්දීමක් යවන්න';

  @override
  String get seerrTestNotificationDesc =>
      'යෙදුම තුළ සහ පසුබිම් පුෂ් දැනුම්දීම් ලැබීම තහවුරු කරන්න';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'උපාංග $countString කට',
      one: 'උපාංග $countString කට',
    );
    return '$_temp0 යොමු කරන ලදී.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'යෙදුම තුළ දැනුම්දීම යවන ලදී. සේවාදායක පුෂ් දැනුම්දීම් සක්රිය කර නැත.';

  @override
  String get seerrTestNotificationFailed =>
      'පරීක්ෂණ දැනුම්දීම යැවීමට නොහැකි විය';

  @override
  String get seerrPushServerStatus => 'සේවාදායක පුෂ්';

  @override
  String get seerrPushDeviceStatus => 'උපාංග පුෂ්';

  @override
  String get seerrPushDeviceRegistered => 'ලියාපදිංචි කර ඇත';

  @override
  String get seerrPushDeviceNotRegistered => 'ලියාපදිංචි කර නැත';

  @override
  String get notificationsTitle => 'දැනුම්දීම්';

  @override
  String get notificationsSettingsSubtitle =>
      'ඔබේ සේවාදායකයේ ඇඟවීම්, නිහඬ වේලාවන් සහ ඉතිහාසය';

  @override
  String get notificationsSeerrLink =>
      'ඔබට ලැබිය යුතු ඉල්ලීම්, ගැටලු සහ පුස්තකාල ඇඟවීම් තෝරන්න';

  @override
  String get notificationsLibrarySection => 'පුස්තකාලය';

  @override
  String get notificationsNewEpisodes => 'නව කොටස්';

  @override
  String get notificationsNewEpisodesDescription =>
      'චිත්රපට සඳහා සැමවිටම දැනුම් දෙයි. ඔබ නරඹන කතා මාලා යනු ඔබ ප්රියතම ලෙස සලකුණු කළ හෝ ආරම්භ කළ ඒවාය.';

  @override
  String get notificationsNewEpisodesAll => 'සියලු කතා මාලා';

  @override
  String get notificationsNewEpisodesWatching => 'මම නරඹන කතා මාලා පමණි';

  @override
  String get notificationsRecordings => 'පටිගත කිරීම්';

  @override
  String get notificationsRecordingsSubtitle =>
      'ඔබ නියම කළ පටිගත කිරීමක් අවසන් වූ විට හෝ අසාර්ථක වූ විට';

  @override
  String get notificationsOtherSection => 'වෙනත්';

  @override
  String get quietHours => 'නිහඬ වේලාවන්';

  @override
  String get quietHoursSubtitle =>
      'දුරකථන දැනුම්දීම් රඳවා තබාගෙන, නිහඬ වේලාවන් අවසන් වූ විට එක් සාරාංශයක් යවන්න';

  @override
  String get quietHoursStart => 'ආරම්භය';

  @override
  String get quietHoursEnd => 'අවසානය';

  @override
  String get notificationHistory => 'දැනුම්දීම් ඉතිහාසය';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'නොකියවූ $countString ක්',
      one: 'නොකියවූ $countString ක්',
      zero: 'නොකියවූ කිසිවක් නැත',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'තවම දැනුම්දීම් නැත';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'උපාංග $countString කට',
      one: 'උපාංග $countString කට',
    );
    return '$_temp0 යවන ලදී.';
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
      other:
          'උපාංග $countString ක් තවදුරටත් ලියාපදිංචි වී නොමැති නිසා ඉවත් කරන ලදී.',
      one:
          'උපාංග $countString ක් තවදුරටත් ලියාපදිංචි වී නොමැති නිසා ඉවත් කරන ලදී.',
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
      other: 'උපාංග $countString කට සම්බන්ධ වීමට නොහැකි විය.',
      one: 'උපාංග $countString කට සම්බන්ධ වීමට නොහැකි විය.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'යෙදුම තුළ දැනුම්දීම යවන ලදී. පුෂ් දැනුම්දීම් සඳහා කිසිදු උපාංගයක් ලියාපදිංචි කර නැත.';

  @override
  String get notificationChannelGeneral => 'සාමාන්‍ය';

  @override
  String get notificationChannelRequests => 'නව ඉල්ලීම්';

  @override
  String get notificationChannelRequestUpdates => 'ඉල්ලීම් යාවත්කාලීන';

  @override
  String get notificationChannelIssues => 'ගැටලු';

  @override
  String get notificationChannelNewMedia => 'නව මාධ්ය';

  @override
  String get notificationChannelReminders => 'සිහිකැඳවීම්';

  @override
  String get notificationChannelMessages => 'සේවාදායක පණිවිඩ';

  @override
  String get notificationChannelWatchParty => 'නැරඹුම් සාද';

  @override
  String get notificationChannelRecordings => 'පටිගත කිරීම්';

  @override
  String loggedInAs(String username) {
    return 'පුරන ලද්දේ: $username';
  }

  @override
  String get discoverRows => 'Seerr සොයාගැනීමේ පිටුව';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr ප්‍රධාන පිටුවේ දැකීමට පේළි සබල කරන්න. නැවත පිළිවෙළට සැකසීමට ඇදගෙන යන්න. අභිරුචි පිළිවෙළ Moonbase සමඟ සමමුහුර්ත වේ.';

  @override
  String get discoverRowsDescription =>
      'Seerr ප්‍රධාන පිටුවේ දැකීමට පේළි සබල කරන්න. නැවත පිළිවෙළට සැකසීමට ඇදගෙන යන්න. අභිරුචි පිළිවෙළ Moonbase සමඟ සමමුහුර්ත වේ.';

  @override
  String get enabled => 'සක්‍රියයි';

  @override
  String get hidden => 'සැඟවී ඇත';

  @override
  String get aboutTitle => 'ගැන';

  @override
  String versionValue(String version) {
    return 'අනුවාදය $version';
  }

  @override
  String get openSourceLicenses => 'විවෘත මූලාශ්ර බලපත්ර';

  @override
  String get sourceCode => 'මූලාශ්ර කේතය';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'දැන් යාවත්කාලීන සඳහා පරීක්ෂා කරන්න';

  @override
  String get checksLatestDesktopRelease =>
      'මෙම වේදිකාව සඳහා නවතම ඩෙස්ක්ටොප් නිකුතුව පරීක්ෂා කරයි';

  @override
  String get youAreUpToDate => 'ඔබ යාවත්කාලීනයි.';

  @override
  String get couldNotCheckForUpdates =>
      'දැන් යාවත්කාලීන සඳහා පරීක්ෂා කළ නොහැක.';

  @override
  String get noCompatibleUpdate =>
      'මෙම වේදිකාව සඳහා ගැළපෙන යාවත්කාලීන පැකේජයක් හමු නොවීය.';

  @override
  String get updateChecksNotSupported =>
      'යාවත්කාලීන චෙක්පත් මෙම වේදිකාවේ සහාය නොදක්වයි.';

  @override
  String get updateNotificationsDisabled => 'යාවත්කාලීන දැනුම්දීම් අබල කර ඇත.';

  @override
  String get pleaseWaitBeforeChecking =>
      'කරුණාකර නැවත පරීක්ෂා කිරීමට පෙර රැඳී සිටින්න.';

  @override
  String get latestUpdateAlreadyShown => 'නවතම යාවත්කාලීනය දැනටමත් පෙන්වා ඇත.';

  @override
  String get updateAvailable => 'යාවත්කාලීන ලබා ගත හැක.';

  @override
  String updateAvailableVersion(String version) {
    return 'යාවත්කාලීනයක් තිබේ: v$version';
  }

  @override
  String get updateNotifications => 'දැනුම්දීම් යාවත්කාලීන කරන්න';

  @override
  String get showWhenUpdatesAvailable => 'යාවත්කාලීන ලබා ගත හැකි විට පෙන්වන්න';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version තිබේ';
  }

  @override
  String get readReleaseNotes => 'නිකුතු සටහන් කියවන්න';

  @override
  String get downloadingUpdate => 'යාවත්කාලීනය බාගනිමින්...';

  @override
  String get updateDownloadFailed =>
      'යාවත්කාලීන බාගැනීම අසාර්ථක විය. කරුණාකර නැවත උත්සාහ කරන්න.';

  @override
  String get openReleasesPage => 'නිකුතු පිටුව විවෘත කරන්න';

  @override
  String get navigation => 'සංචලනය';

  @override
  String get watchedIndicatorsBackdrops => 'දර්ශක, පසුතල නැරඹුවා';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'නාභිගත වර්ණය, නැරඹූ දර්ශක, පසුතල';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar විලාසය, මෙවලම් තීරු බොත්තම්, පෙනුම';

  @override
  String get featuredContentAppearance => 'විශේෂාංග අන්තර්ගතය, පෙනුම';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'රූප හැඹිලි සීමාව';

  @override
  String get clearImageCache => 'රූප හැඹිලිය හිස් කරන්න';

  @override
  String get imageCacheCleared => 'රූප හැඹිලිය හිස් කරන ලදී';

  @override
  String get clear => 'හිස් කරන්න';

  @override
  String get browse => 'බ්‍රවුස් කරන්න';

  @override
  String get noResults => 'ප්‍රතිඵල නැත';

  @override
  String get seerrAvailableStatus => 'ලබා ගත හැක';

  @override
  String get seerrRequestedStatus => 'ඉල්ලා ඇත';

  @override
  String get seerrDownloading => 'බාගත කිරීම';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'බාගනිමින් · $done / $total';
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
    return 'බාගත වෙමින් · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ආයාත වෙමින්';

  @override
  String get seerrWaitingForImport => 'බාගත කර ඇත, ආයාත කිරීමට පොරොත්තුවෙන්';

  @override
  String get seerrDownloadStalled => 'ඇණහිට ඇත';

  @override
  String get seerrDownloadFailed => 'බාගත කිරීම අසාර්ථක විය';

  @override
  String get seerrImportBlocked => 'ආයාත කිරීම අවහිරයි';

  @override
  String get seerrNotFoundYet => 'තවම හමු වී නැත';

  @override
  String get seerrSearchingIndexers => 'සුචිකාරක සොයමින්';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'තවම හමු වී නැත · සෙවූයේ $when';
  }

  @override
  String get seerrNotAvailableYet => 'තවම ලබා ගත නොහැක';

  @override
  String seerrAvailableOn(String date) {
    return '$date දින ලබා ගත හැක';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'මීළඟ කොටස $date';
  }

  @override
  String get seerrGetDifferentRelease => 'වෙනත් නිකුතුවක් ලබා ගන්න';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service විසින් $release බාගත කිරීමේ යෙදුමෙන් ඉවත් කර, එය නැවත ලබා නොගන්නා ලෙස අවහිර කර, වෙනත් නිකුතුවක් සොයනු ඇත.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'ඉවත් කරන ලදී. $service වෙනත් නිකුතුවක් සොයමින් පවතී.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'බාගත කිරීම ඉවත් කිරීමට නොහැකි විය';

  @override
  String itemsCount(int count) {
    return 'අයිතම $count';
  }

  @override
  String get seerrSettings => 'Seerr සැකසීම්';

  @override
  String get requestMore => 'තවත් ඉල්ලන්න';

  @override
  String get requestMore4k => '4K වලින් තවත් ඉල්ලන්න';

  @override
  String get request => 'ඉල්ලීම';

  @override
  String get request4k => '4K ඉල්ලන්න';

  @override
  String get requested4k => '4K ඉල්ලා ඇත';

  @override
  String get cancelRequest => 'ඉල්ලීම අවලංගු කරන්න';

  @override
  String get cancelRequest4k => '4K ඉල්ලීම අවලංගු කරන්න';

  @override
  String get playInMoonfin => 'Moonfin හි සෙල්ලම් කරන්න';

  @override
  String get requestedByLabel => 'ඉල්ලීම කළේ';

  @override
  String requestedByName(String name) {
    return '$name විසින් ඉල්ලා ඇත';
  }

  @override
  String get manageRequests => 'ඉල්ලීම් කළමනාකරණය කරන්න';

  @override
  String get watchlist => 'නැරඹුම් ලැයිස්තුව';

  @override
  String get onWatchlist => 'නැරඹුම් ලැයිස්තුවේ ඇත';

  @override
  String get approve => 'අනුමත කරන්න';

  @override
  String get declineAction => 'ප්රතික්ෂේප කරන්න';

  @override
  String get similar => 'සමානයි';

  @override
  String get recommendations => 'නිර්දේශ';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" සඳහා ඉල්ලීම අවලංගු කරන්නද?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" සඳහා ඉල්ලීම් $countක් අවලංගු කරන්නද?';
  }

  @override
  String get keep => 'තබා ගන්න';

  @override
  String get removeRequest => 'ඉල්ලීම ඉවත් කරන්න';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\" සඳහා ඔබ කළ අසාර්ථක ඉල්ලීම මකා දැමෙනු ඇත. ඔබට පසුව එය නැවත ඉල්ලිය හැකිය.';
  }

  @override
  String get removeFailedRequestRefused =>
      'ඉල්ලීම ඉවත් කෙරුණේ නැත. එය නැවත උත්සාහ කර තිබේ, නැතහොත් එහි කොටසක් ලැබී ඇත.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name විසින් කළ \"$title\" සඳහා වූ අසාර්ථක ඉල්ලීම මකා දැමෙනු ඇත. ඔවුන්ට පසුව එය නැවත ඉල්ලිය හැකිය.';
  }

  @override
  String get removeFailedRequestError =>
      'ඉල්ලීම ඉවත් කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';

  @override
  String get itemNotFoundInLibrary =>
      'ඔබගේ Moonfin පුස්තකාලයේ අයිතමය හමු නොවීය';

  @override
  String get errorSearchingLibrary => 'පුස්තකාලය සෙවීමේ දෝෂයකි';

  @override
  String budgetAmount(String amount) {
    return 'අයවැය: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'ආදායම: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type ඉල්ලන්න';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type ඉල්ලන්න';
  }

  @override
  String get submitRequest => 'ඉල්ලීම ඉදිරිපත් කරන්න';

  @override
  String get allSeasons => 'සියලුම වාර';

  @override
  String get seerrSeriesContinuing =>
      'කතා මාලාව ඉදිරියට යයි · ඉදිරි වාර ඉල්ලිය හැක';

  @override
  String get seerrSeriesMatchDescription =>
      'මෙම කතා මාලාව ස්වයංක්රීයව ගැළපීමට අපට නොහැකි විය. පහතින් නිවැරදි එක තෝරන්න.';

  @override
  String get seerrSeriesNoMatch =>
      'මෙම කතා මාලාව සඳහා ගැළපීමක් සොයා ගැනීමට අපට නොහැකි විය, එබැවින් එය ඉල්ලා සිටිය නොහැක.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr හට මෙම කතා මාලාව සඳහා ගැළපීමක් සොයා ගැනීමට නොහැකි විය, නැතහොත් එයට සම්බන්ධ වීමට නොහැකි විය. නැවත උත්සාහ කරන්න, නැතහොත් Seerr හි කතා මාලාව පරීක්ෂා කරන්න.';

  @override
  String get advancedOptions => 'උසස් විකල්ප';

  @override
  String get noServiceServersConfigured => 'සේවා සේවාදායකයන් වින්‍යාස කර නොමැත';

  @override
  String get server => 'සේවාදායකය';

  @override
  String get qualityProfile => 'ගුණාත්මක පැතිකඩ';

  @override
  String get rootFolder => 'මූල ෆෝල්ඩරය';

  @override
  String get showMore => 'තවත් පෙන්වන්න';

  @override
  String get appearances => 'පෙනී සිටීම්';

  @override
  String get crewSection => 'කාර්ය මණ්ඩලය';

  @override
  String get noRequests => 'ඉල්ලීම් නැත';

  @override
  String get pendingStatus => 'පොරොත්තුවෙන්';

  @override
  String get declinedStatus => 'ප්‍රතික්ෂේප කළා';

  @override
  String get partiallyAvailable => 'අර්ධ වශයෙන් පවතී';

  @override
  String get downloadingStatus => 'බාගත කිරීම';

  @override
  String get approvedStatus => 'අනුමත කළා';

  @override
  String get notRequestedStatus => 'ඉල්ලා නැත';

  @override
  String get blocklistedStatus => 'අවහිර ලැයිස්තුගත කර ඇත';

  @override
  String get deletedStatus => 'මකා දමන ලදී';

  @override
  String get failedStatus => 'අසාර්ථකයි';

  @override
  String get processingStatus => 'සකසමින්';

  @override
  String modifiedByName(String name) {
    return '$name විසින් වෙනස් කරන ලදී';
  }

  @override
  String get completedStatus => 'සම්පූර්ණයි';

  @override
  String get requestErrorDuplicate => 'මෙම මාතෘකාව දැනටමත් ඉල්ලා ඇත';

  @override
  String get requestErrorQuota => 'ඉල්ලීම් සීමාවට පැමිණ ඇත';

  @override
  String get requestErrorBlocklisted => 'මෙම මාතෘකාව අවහිර ලැයිස්තුවේ ඇත';

  @override
  String get requestErrorNoSeasons => 'ඉල්ලීමට තවත් වාර ඉතිරි නැත';

  @override
  String get requestErrorPermission => 'මෙම ඉල්ලීම කිරීමට ඔබට අවසර නැත';

  @override
  String get seerrRequestsTitle => 'ඉල්ලීම්';

  @override
  String get seerrIssuesTitle => 'ගැටලු';

  @override
  String get sortNewest => 'නවතම';

  @override
  String get sortLastModified => 'අවසන් වරට වෙනස් කළ';

  @override
  String get noIssues => 'ගැටලු නැත';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'චිත්‍රපට ඉල්ලීම් $limitන් $remainingක් ඉතිරියි';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'වාර ඉල්ලීම් $limitන් $remainingක් ඉතිරියි';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name හි කොටසකි';
  }

  @override
  String get viewCollection => 'එකතුව බලන්න';

  @override
  String get requestCollection => 'එකතුව ඉල්ලන්න';

  @override
  String requestMoviesCount(int count) {
    return 'චිත්‍රපට $countක් ඉල්ලන්න';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$totalන් $current ඉල්ලමින්...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'චිත්‍රපට $countක් ඉල්ලා ඇත';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'චිත්‍රපට $totalන් $okක් ඉල්ලා ඇත';
  }

  @override
  String get reportIssue => 'ගැටලුව වාර්තා කරන්න';

  @override
  String get issueTypeVideo => 'වීඩියෝ';

  @override
  String get issueTypeAudio => 'ශ්‍රව්‍ය';

  @override
  String get issueTypeMetadata => 'විස්තර හෝ කලා නිර්මාණ';

  @override
  String get issueTypeVersion => 'වැරදි අනුවාදය හෝ සංස්කරණය';

  @override
  String get issueDetailsOptional => 'විස්තර (විකල්ප)';

  @override
  String get issueDetailsRequiredHint =>
      '\'වෙනත්\' යටතේ වාර්තා කිරීමට ගැටලුව විස්තර කරන්න.';

  @override
  String issueDetailsTooLong(int max) {
    return 'අක්ෂර $max ක් හෝ ඊට අඩුවෙන් භාවිතා කරන්න.';
  }

  @override
  String get issueReportPrivate =>
      'ඔබේ වාර්තාව දැකිය හැක්කේ ඔබට සහ පරිපාලකයන්ට පමණි.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo හි ඔබේ වාර්තාව දැකිය හැක්කේ ඔබට සහ පරිපාලකයන්ට පමණි. එය ඔබේ නම සමඟ පරිපාලකයන් භාවිත කරන ගැටලු ලුහුබැඳීමේ පද්ධතියටත් යවනු ලැබේ.';

  @override
  String get issueReported => 'ගැටලුව වාර්තා කරන ලදී';

  @override
  String get issueStatusDismissed => 'ඉවත දමන ලදී';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වාර්තා $count',
      one: 'වාර්තා $count',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name සහ තවත් $count දෙනෙකු විසින් වාර්තා කරන ලදී';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'අදහස් ද ඔබේ සේවාදායකයේ පරිපාලකයන් භාවිත කරන ගැටලු ලුහුබැඳීමේ පද්ධතියට යවනු ලැබේ.';

  @override
  String get withdrawIssueAction => 'ගැටලුව ඉවත් කරගන්න';

  @override
  String get withdrawIssueConfirm =>
      'මෙම ගැටලුව ඉවත් කරගන්නද? ඔබේ වාර්තාව සහ අදහස් මකා දැමෙනු ඇත.';

  @override
  String get deleteSiloIssueConfirm =>
      'මෙම ගැටලුව මකන්නද? එහි වාර්තා සහ කාලරේඛාව මකා දැමෙනු ඇත. ගැටලු ලුහුබැඳීමේ පද්ධතියේ ඇති පිටපත ඉතිරිව පවතී.';

  @override
  String get issueReportDisabled =>
      'මෙම සේවාදායකයේ ගැටලු වාර්තා කිරීම අක්රිය කර ඇත.';

  @override
  String get issueReportUnavailable => 'මෙම මාතෘකාව තවදුරටත් ඔබට ලබා ගත නොහැක.';

  @override
  String get issueReportQuota =>
      'ඔබට විසඳා නොමැති ගැටලු බොහොමයක් ඇත. ඒවායින් කිහිපයක් විසඳුණු පසු තවත් වාර්තා කළ හැක.';

  @override
  String get issueReportLater =>
      'මේ මොහොතේ තවත් ගැටලු වාර්තා කළ නොහැක. පසුව නැවත උත්සාහ කරන්න.';

  @override
  String get issueReportFailed =>
      'මෙම ගැටලුව වාර්තා කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';

  @override
  String get issueActionFailed =>
      'මෙම ගැටලුව යාවත්කාලීන කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';

  @override
  String get whatsWrong => 'වැරැද්ද කුමක්ද?';

  @override
  String get allEpisodes => 'සියලු කථාංග';

  @override
  String get episode => 'කථාංගය';

  @override
  String get openStatus => 'විවෘතයි';

  @override
  String get resolvedStatus => 'විසඳා ඇත';

  @override
  String get resolveAction => 'විසඳන්න';

  @override
  String get reopenAction => 'නැවත විවෘත කරන්න';

  @override
  String reportedByName(String name) {
    return '$name විසින් වාර්තා කරන ලදී';
  }

  @override
  String commentsCount(int count) {
    return 'අදහස් $count';
  }

  @override
  String get addComment => 'අදහසක් එක් කරන්න';

  @override
  String get deleteIssueConfirm => 'මෙම ගැටලුව මකන්නද?';

  @override
  String get submitReport => 'වාර්තාව යොමු කරන්න';

  @override
  String get tmdbScore => 'TMDB ලකුණු';

  @override
  String get releaseDateLabel => 'නිකුත් කරන දිනය';

  @override
  String get firstAirDateLabel => 'පළමු ගුවන් දිනය';

  @override
  String get revenueLabel => 'ආදායම';

  @override
  String get runtimeLabel => 'ධාවන කාලය';

  @override
  String get budgetLabel => 'අයවැය';

  @override
  String get originalLanguageLabel => 'මුල් භාෂාව';

  @override
  String get seasonsLabel => 'වාර';

  @override
  String get episodesLabel => 'කථාංග';

  @override
  String get access => 'ප්රවේශය';

  @override
  String get add => 'එක් කරන්න';

  @override
  String get address => 'ලිපිනය';

  @override
  String get analytics => 'විශ්ලේෂණ';

  @override
  String get catalog => 'නාමාවලිය';

  @override
  String get content => 'අන්තර්ගතය';

  @override
  String get copy => 'පිටපත් කරන්න';

  @override
  String get create => 'නිර්මාණය කරන්න';

  @override
  String get disable => 'අක්රිය කරන්න';

  @override
  String get done => 'අවසන්';

  @override
  String get edit => 'සංස්කරණය කරන්න';

  @override
  String get encoding => 'කේතනය කිරීම';

  @override
  String get error => 'දෝෂයකි';

  @override
  String get forward => 'ඉදිරියට';

  @override
  String get general => 'සාමාන්‍ය';

  @override
  String get go => 'යන්න';

  @override
  String get install => 'ස්ථාපනය කරන්න';

  @override
  String get installed => 'ස්ථාපනය කර ඇත';

  @override
  String get interval => 'අන්තරය';

  @override
  String get name => 'නම';

  @override
  String get networking => 'ජාලකරණය';

  @override
  String get next => 'ඊළඟ';

  @override
  String get path => 'මාර්ගය';

  @override
  String get paused => 'විරාම කළා';

  @override
  String get permissions => 'අවසර';

  @override
  String get processing => 'සැකසීම';

  @override
  String get profile => 'පැතිකඩ';

  @override
  String get provider => 'සපයන්නා';

  @override
  String get refresh => 'නැවුම් කරන්න';

  @override
  String get remote => 'දුරස්ථ පාලකය';

  @override
  String get rename => 'නැවත නම් කරන්න';

  @override
  String get revoke => 'අවලංගු කරන්න';

  @override
  String get role => 'භූමිකාව';

  @override
  String get root => 'මූල';

  @override
  String get run => 'දුවන්න';

  @override
  String get search => 'සොයන්න';

  @override
  String get select => 'තෝරන්න';

  @override
  String get send => 'යවන්න';

  @override
  String get sessions => 'සැසි';

  @override
  String get set => 'සකසන්න';

  @override
  String get status => 'තත්ත්වය';

  @override
  String get stop => 'නවත්වන්න';

  @override
  String get streaming => 'ප්‍රවාහය';

  @override
  String get time => 'කාලය';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'අස්ථාපනය කරන්න';

  @override
  String get up => 'ඉහළට';

  @override
  String get update => 'යාවත්කාලීන කරන්න';

  @override
  String get upload => 'උඩුගත කරන්න';

  @override
  String get unmute => 'නිහඬ නොකරන්න';

  @override
  String get mute => 'නිහඬ කරන්න';

  @override
  String get branding => 'වෙළඳ නාමකරණය';

  @override
  String get adminDrawerDashboard => 'උපකරණ පුවරුව';

  @override
  String get adminDrawerAnalytics => 'විශ්ලේෂණ';

  @override
  String get adminDrawerSettings => 'සැකසීම්';

  @override
  String get adminDrawerBranding => 'වෙළඳ නාමකරණය';

  @override
  String get adminDrawerUsers => 'පරිශීලකයන්';

  @override
  String get adminDrawerLibraries => 'පුස්තකාල';

  @override
  String get adminDrawerDisplay => 'සංදර්ශනය';

  @override
  String get adminDrawerMetadata => 'පාරදත්ත';

  @override
  String get adminDrawerNfo => 'NFO සැකසීම්';

  @override
  String get adminDrawerTranscoding => 'ට්‍රාන්ස්කෝඩිං';

  @override
  String get adminDrawerResume => 'දිගටම කරගෙන යන්න';

  @override
  String get adminDrawerStreaming => 'ප්‍රවාහය';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'උපාංග';

  @override
  String get adminDrawerActivity => 'ක්රියාකාරිත්වය';

  @override
  String get adminDrawerNetworking => 'ජාලකරණය';

  @override
  String get adminDrawerApiKeys => 'API යතුරු';

  @override
  String get adminDrawerBackups => 'උපස්ථ';

  @override
  String get adminDrawerLogs => 'ලඝු-සටහන්';

  @override
  String get adminDrawerScheduledTasks => 'උපලේඛනගත කාර්යයන්';

  @override
  String get adminDrawerPlugins => 'ප්ලගීන';

  @override
  String get adminDrawerRepositories => 'ගබඩා';

  @override
  String get adminDrawerLiveTv => 'සජීවී රූපවාහිනිය';

  @override
  String get adminExitTooltip => 'පරිපාලකගෙන් ඉවත් වන්න';

  @override
  String get adminPremiereNoteLiveTv =>
      'සජීවී රූපවාහිනී සඳහා Emby Premiere අවශ්ය වේ. එය නොමැතිව සේවාදායකය නාලිකා ආයාත නොකරන අතර කිසිවක් පටිගත නොකරයි.';

  @override
  String get adminPremiereNoteBackups =>
      'අත්හදා බැලීමේ කාලය අවසන් වූ පසු Backup & Restore සඳහා Emby Premiere අවශ්ය වේ.';

  @override
  String get adminGeneralRunAtStartup =>
      'පද්ධතිය ආරම්භයේදී සේවාදායකය ක්රියාත්මක කරන්න';

  @override
  String get adminGeneralLaunchWebApp =>
      'සේවාදායකය ආරම්භ වන විට වෙබ් යෙදුම බ්රවුසරයක විවෘත කරන්න';

  @override
  String get adminGeneralBannerText => 'මුල් තිරයේ බැනර් පෙළ';

  @override
  String get adminGeneralBannerTextHelp =>
      'සෑම පරිශීලකයෙකුටම ඔවුන්ගේ මුල් තිරයේ පෙන්වයි';

  @override
  String get adminGeneralSectionMaintenance => 'නඩත්තු ක්රමය';

  @override
  String get adminGeneralMaintenanceMode => 'සේවාදායකය නඩත්තු ක්රමයට දමන්න';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'පරිශීලකයින්ට පෙනෙන්නේ නඩත්තු පණිවිඩය පමණි.';

  @override
  String get adminGeneralMaintenanceMessage => 'නඩත්තු පණිවිඩය';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'සෑම පරිශීලකයෙකුගේම භාෂාවෙන් සාමාන්ය පණිවිඩයක් පෙන්වීමට මෙය හිස්ව තබන්න.';

  @override
  String get adminGeneralSectionUpdates => 'ස්වයංක්රීය යාවත්කාලීන';

  @override
  String get adminGeneralAutoUpdate => 'සේවාදායකය ස්වයංක්රීයව යාවත්කාලීන කරන්න';

  @override
  String get adminGeneralAutoRestart =>
      'යාවත්කාලීන යෙදීමට ස්වයංක්රීයව නැවත ආරම්භ කරන්න';

  @override
  String get adminGeneralAutoRestartHelp =>
      'සේවාදායකය නැවත ආරම්භ වන්නේ කිසිදු පරිශීලකයෙකු ක්රියාකාරීව නොසිටින විට පමණි.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'පද්ධති සිදුවීමකින් පසු ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'දින 14 ක නොමිලේ අත්හදා බැලීමෙන් පසු Emby Premiere අවශ්ය වේ';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby උපස්ථ කරනු ලබන්නේ එහි Backup & Restore ප්ලගිනය හරහාය.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore ප්ලගිනය ස්ථාපනය කර නොමැත. මෙම සේවාදායකය උපස්ථ කිරීමට ප්ලගින් නාමාවලියෙන් එය ස්ථාපනය කරන්න.';

  @override
  String get adminEmbyBackupNow => 'දැන් උපස්ථ කරන්න';

  @override
  String get adminEmbyFullBackup => 'සම්පූර්ණ උපස්ථය';

  @override
  String get adminEmbyLightBackups => 'දත්ත සමුදා උපස්ථ';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name ප්රතිස්ථාපනය කරන්නද? එය මෙම සේවාදායකයේ පුස්තකාල, සැකසුම්, පරිශීලකයින් සහ මුරපද ආදේශ කරන අතර, අවසන් වූ පසු සේවාදායකය වසා දමයි. ඔබට එය ඔබම නැවත ආරම්භ කිරීමට සිදු විය හැක.';
  }

  @override
  String get adminEmbyRestoreServerId => 'සේවාදායක ID එක ප්රතිස්ථාපනය කරන්න';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'එකම උපස්ථය සේවාදායකයන් එකකට වඩා වැඩි ගණනකට ප්රතිස්ථාපනය කරන විට මෙය අක්රිය කරන්න.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'ප්රතිස්ථාපනය අවසන් වූ අතර සේවාදායකය වසා දැමෙමින් පවතී. එය ඉබේ නැවත ආරම්භ නොවන්නේ නම්, ඔබම නැවත ආරම්භ කරන්න.';

  @override
  String get adminHiddenRemotely =>
      'දුරස්ථව සම්බන්ධ වූ විට පිවිසුම් තිරවලින් සඟවන්න';

  @override
  String get adminHiddenFromUnusedDevices =>
      'ඔවුන් කිසිදා පිවිස නැති උපාංගවල පිවිසුම් තිරවලින් සඟවන්න';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'මෙම පරිශීලකයාට එකවර වාදනය කළ හැකි වීඩියෝ ගණන සීමා කරයි.';

  @override
  String get adminUnlimited => 'අසීමිත';

  @override
  String get adminAutoRemoteQuality => 'ස්වයංක්රීය දුරස්ථ ගුණත්වය (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'වාදකය ස්වයංක්රීය ගුණත්වයට සකසා ඇති විට දුරස්ථව භාවිත කෙරේ. එය හඳුනා ගැනීමට හිස්ව තබන්න.';

  @override
  String get adminAllowCameraUpload => 'කැමරා උඩුගත කිරීමට ඉඩ දෙන්න';

  @override
  String get adminAllowSubtitleDownloading => 'උපසිරැසි බාගත කිරීමට ඉඩ දෙන්න';

  @override
  String get adminAllowMediaConversion => 'මාධ්ය පරිවර්තනයට ඉඩ දෙන්න';

  @override
  String get adminAllowSyncTranscoding =>
      'ට්රාන්ස්කෝඩ් කිරීම අවශ්ය බාගත කිරීම්වලට ඉඩ දෙන්න';

  @override
  String get adminAllowSharingPersonalItems =>
      'අනෙකුත් පරිශීලකයන් සමඟ ධාවන ලැයිස්තු බෙදා ගැනීමට ඉඩ දෙන්න';

  @override
  String get adminAllowPreferenceAccess =>
      'තමන්ගේම මුරපදය සහ පැතිකඩ රූපය වෙනස් කිරීමට ඉඩ දෙන්න';

  @override
  String get adminTagMode => 'ටැග් ක්රමය';

  @override
  String get adminEmbyConnect => 'Emby සම්බන්ධ කරන්න';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect පරිශීලක නාමය හෝ ඊමේල් ලිපිනය';

  @override
  String get adminEmbyConnectHelp =>
      'සේවාදායක ලිපිනය නොදැන ඕනෑම Emby යෙදුමකින් පිවිසීමට මෙම පරිශීලකයාට ඉඩ සලසයි.';

  @override
  String get adminEmbyConnectLink => 'සම්බන්ධ කරන්න';

  @override
  String get adminEmbyConnectUnlink => 'සබැඳිය ඉවත් කරන්න';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect වෙත සම්බන්ධ කර ඇත';

  @override
  String get adminEmbyConnectPending =>
      'ආරාධනය යවන ලදී. ඔවුන් එය පිළිගත් පසු සම්බන්ධය සකස් වේ.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect සම්බන්ධය ඉවත් කරන ලදී';

  @override
  String get adminEmbyConnectNotFound =>
      'එම පරිශීලක නාමය හෝ ඊමේල් ලිපිනය ඇති Emby Connect ගිණුමක් නොමැත.';

  @override
  String get adminLibImportPlaylists => 'ධාවන ලැයිස්තු ගොනු ආයාත කරන්න';

  @override
  String get adminLibExcludeFromSearch => 'සමස්ත සෙවුමෙන් බැහැර කරන්න';

  @override
  String get adminLibForcedSubtitlesOnly => 'අනිවාර්ය උපසිරැසි පමණක් බාගන්න';

  @override
  String get adminLibImportCollections =>
      'පාරදත්ත බාගත කරන්නන්ගෙන් එකතු ආයාත කරන්න';

  @override
  String get adminLibThumbnailInterval => 'පෙරදසුන් සිඟිති රූප කාල පරතරය';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'සෑම තත්පර $count කට වරක්';
  }

  @override
  String get adminLibThumbnailAtChapters => 'පරිච්ඡේද සලකුණුවලදී';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'පෙරදසුන් සිඟිති රූප මාධ්ය ෆෝල්ඩරවල සුරකින්න';

  @override
  String get adminLibrarySectionMarkers => 'ආරම්භක සලකුණු';

  @override
  String get adminLibIntroDetection => 'ආරම්භක කොටස් හඳුනා ගන්න';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'පුස්තකාල ස්කෑන් කිරීම අතරතුර ආරම්භක කොටස් හඳුනා ගන්න';

  @override
  String get adminProviderEmbyGuide => 'Emby මාර්ගෝපදේශ දත්ත';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'නාලිකා පෙළගැස්මක් තෝරන්න. කිසිවක් ලැයිස්තුගත කර නැති නම්, තැපැල් කේතය පරීක්ෂා කරන්න. නාලිකා පෙළගැසුම් සඳහා Emby Premiere අවශ්ය වේ.';

  @override
  String get adminLiveTvWakeServer => 'පටිගත කිරීම් සඳහා සේවාදායකය අවදි කරන්න';

  @override
  String get adminDrawerLiveTvChannels => 'සජීවී රූපවාහිනී නාලිකා';

  @override
  String get adminPageDescLiveTvChannels =>
      'නාලිකා සක්රීය හෝ අක්රීය කර ඒවායේ පිළිවෙළ සකසන්න';

  @override
  String get adminLiveTvChannelsEmpty =>
      'තවම නාලිකා නොමැත. ටියුනරයක් සකසා සේවාදායකය එහි නාලිකා ආයාත කළ පසු ඒවා මෙහි දිස්වේ.';

  @override
  String get adminTranscodingHwaAdvanced => 'උසස්';

  @override
  String get adminTranscodingHwaHelp =>
      'උසස් විකල්පය මඟින් දෘඩාංග කෝඩෙක් තෝරා පිළිවෙළට සකස් කිරීමට ඉඩ සලසයි.';

  @override
  String get adminTranscodingHwDecoders => 'කැමති දෘඩාංග ඩිකෝඩර්';

  @override
  String get adminTranscodingHwEncoders => 'කැමති දෘඩාංග එන්කෝඩර්';

  @override
  String get adminTranscodingTempPathHelp =>
      'ට්රාන්ස්කෝඩරය එහි ක්රියාකාරී ගොනු තබා ගන්නා ස්ථානය. සේවාදායකයේ දත්ත ෆෝල්ඩරය භාවිත කිරීමට එය හිස්ව තබන්න.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU භාවිතය අඩු කිරීමට, ප්රමාණවත් තරම් බෆර් වූ පසු ට්රාන්ස්කෝඩ් කිරීම මන්දගාමී කරයි.';

  @override
  String get adminTranscodingDownmixHelp =>
      'ශ්රව්ය ඩවුන්මික්ස් කරන විට ශබ්දය වැඩි කරයි. 1 මඟින් මුල් ශබ්ද මට්ටම තබා ගනී.';

  @override
  String get adminTranscodingFontExtraction =>
      'ක්ෂණිකව ෆොන්ට් උපුටා ගැනීමට ඉඩ දෙන්න';

  @override
  String get adminTranscodingMaxResolution => 'උපරිම ට්රාන්ස්කෝඩ් විභේදනය';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'යෙදුම කුමන ගුණත්වයක් ඉල්ලුවත්, සෑම ට්රාන්ස්කෝඩ් කිරීමකටම පැනවෙන සීමාවකි.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'මෘදුකාංග ට්රාන්ස්කෝඩ් කිරීමේදී ටෝන් මැපින්';

  @override
  String get adminTranscodingToneMapHardware =>
      'දෘඩාංග ට්රාන්ස්කෝඩ් කිරීමේදී ටෝන් මැපින්';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR වීඩියෝ ට්රාන්ස්කෝඩ් කරන විට අඳුරු සහ දුර්වර්ණ වී පෙනීම වළක්වයි.';

  @override
  String get adminNetworkingLocalAddress => 'දේශීය IP ලිපිනය';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'සේවාදායකය යෙදුම් වෙත ලබා දෙන දේශීය ලිපිනය. ස්වයංක්රීයව හඳුනා ගැනීමට එය හිස්ව තබන්න.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS හසුරුවන්නේ රිවර්ස් ප්රොක්සියක් මඟිනි';

  @override
  String get adminNetworkingExternalDomain => 'බාහිර ඩොමේනය';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'ප්රොටෝකෝලය හෝ පෝට් එක නොමැතිව, දුරස්ථ සම්බන්ධතා සඳහා ඩොමේනයක් හෝ ගතික DNS නාමයක්. අභිරුචි සහතිකයක් සඳහා මෙය අවශ්ය වේ.';

  @override
  String get adminNetworkingUpnp => 'ස්වයංක්රීය පෝට් මැපින් සක්රීය කරන්න';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP මඟින් පොදු පෝට් එක දේශීය පෝට් එකට මැප් කිරීමට උත්සාහ කරයි. සමහර රවුටර මෙයට සහය නොදක්වයි.';

  @override
  String get adminNetworkingProxyHeaders =>
      'සේවාලාභී ලිපින සඳහා ප්රොක්සි ශීර්ෂ කියවන්න';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'එක් එක් සේවාලාභියාගේ ලිපිනය සොයා ගැනීමට X-Forwarded-For වැනි ශීර්ෂ භාවිත කරයි. රිවර්ස් ප්රොක්සියක් හරහා භාවිත කරන විට පමණක් මෙය සක්රීය කරන්න.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'ඒවායේ දුරස්ථ ලිපින ඇති විට පමණි';

  @override
  String get adminNetworkingIpv4Only =>
      'පිටතට යන ඉල්ලීම් සඳහා IPv4 භාවිත කරන්න';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'IPv6 හරහා පාරදත්ත සපයන්නන් සහ වෙනත් සේවාවන් වෙත ළඟා විය නොහැකි විට භාවිතයට.';

  @override
  String get adminOnePerLine => 'පේළියකට එක බැගින්';

  @override
  String get adminStreamingStreamLimit => 'උපරිම සමගාමී වීඩියෝ ප්රවාහ';

  @override
  String get adminStreamingStreamLimitHelp =>
      'සේවාදායකය පුරා එකවර වාදනය කළ හැකි වීඩියෝ ගණන. 0 යනු සීමාවක් නැත.';

  @override
  String get adminSyncJobsConversions => 'පරිවර්තන කාර්යයන්';

  @override
  String get adminSyncJobsDownloads => 'බාගත කිරීමේ කාර්යයන්';

  @override
  String get adminSyncJobsEmpty => 'කාර්යයන් නොමැත';

  @override
  String get adminSyncJobCancel => 'කාර්යය අවලංගු කරන්න';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name අවලංගු කර ලැයිස්තුවෙන් ඉවත් කරන්නද?';
  }

  @override
  String get adminSyncJobConverting => 'පරිවර්තනය වෙමින්';

  @override
  String get adminSyncJobReady => 'මාරු කිරීමට සූදානම්';

  @override
  String get adminSyncJobTransferring => 'මාරු වෙමින්';

  @override
  String get adminSyncJobCompletedWithError => 'දෝෂ සහිතව සම්පූර්ණ විය';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'අයිතම $count',
      one: 'අයිතම $count',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'දත්ත සමුදාය';

  @override
  String get adminPageDescDatabase => 'හැඹිලි ප්රමාණය සහ නඩත්තුව';

  @override
  String get adminDatabaseWarning =>
      'මේවා උසස් විකල්ප වේ. වෙනස් කිරීමට හේතුවක් නොමැති නම් ඒවා පෙරනිමි අගයන්වල තබන්න.';

  @override
  String get adminDatabaseCacheSize => 'දත්ත සමුදා හැඹිලි ප්රමාණය (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'සේවාදායකය එක් එක් දත්ත සමුදා ගොනුවෙන් මතකයේ තබා ගන්නා ප්රමාණය. වැඩි අගයක් සේවාදායකය වේගවත් කළ හැක. නැවත ආරම්භ කළ පසු ක්රියාත්මක වේ.';

  @override
  String get adminDatabaseOptimize =>
      'සේවාදායකය වසා දමන විට දත්ත සමුදාය ප්රශස්ත කරන්න';

  @override
  String get adminDatabaseOptimizeHelp =>
      'සාමාන්යයෙන් මෙය කිසිවක් නොකරයි, නමුත් විටින් විට එය සේවාදායකයේ විමසුම්වලට උපකාරී වන විශ්ලේෂණයක් ක්රියාත්මක කරයි. වසා දැමීමට වැඩි වේලාවක් ගත විය හැක.';

  @override
  String get adminDatabaseAnalysisLimit => 'විශ්ලේෂණ පේළි සීමාව';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'ප්රශස්ත කිරීමේ පියවර මඟින් එක් එක් සුචියෙන් කියවන දළ පේළි ගණන. වැඩි පේළි ගණනක් වඩා හොඳින් ක්රියා කරයි, නමුත් වසා දැමීම මන්දගාමී විය හැක.';

  @override
  String get adminDatabaseVacuum => 'ඊළඟ ආරම්භයේදී දත්ත සමුදාය Vacuum කරන්න';

  @override
  String get adminDatabaseVacuumHelp =>
      'කාර්යසාධනය වැඩි දියුණු කිරීමට උපකාරී වන පරිදි අවම ඉඩක් ගන්නා ලෙස දත්ත සමුදා ගොනුව නැවත ගොඩනඟයි. මෙය ක්රියාත්මක වන අතරතුර සේවාදායකය භාවිත කළ නොහැකි අතර ප්රගතියක් ද නොපෙන්වයි, එබැවින් බලහත්කාරයෙන් වසා නොදමන්න. එම ආරම්භයෙන් පසු එය ස්වයංක්රීයව නැවත අක්රීය වේ.';

  @override
  String get adminDrawerCinemaIntros => 'සිනමා ආරම්භක දර්ශන';

  @override
  String get adminPageDescCinemaIntros =>
      'පසුධාවනයට පෙර පූර්ව දර්ශන සහ ආරම්භක වීඩියෝ';

  @override
  String get adminCinemaIntrosPlayBefore =>
      'මේවාට පෙර ආරම්භක වීඩියෝ වාදනය කරන්න';

  @override
  String get adminCinemaIntrosUpcoming =>
      'නව සහ ඉදිරියේදී එන චිත්රපටවල පූර්ව දර්ශන ඇතුළත් කරන්න';

  @override
  String get adminCinemaIntrosOlder =>
      'පැරණි චිත්රපටවල පූර්ව දර්ශන ඇතුළත් කරන්න';

  @override
  String get adminCinemaIntrosLibrary =>
      'මගේ පුස්තකාලවල ඇති චිත්රපටවල පූර්ව දර්ශන ඇතුළත් කරන්න';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'දේශීය පූර්ව දර්ශන සකසා තිබීම අවශ්ය වේ.';

  @override
  String get adminCinemaIntrosCount => 'වාදනය කළ යුතු පූර්ව දර්ශන ගණන';

  @override
  String get adminCinemaIntrosParental => 'ස්මාර්ට් දෙමාපිය පාලනය';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'නරඹමින් සිටින දෙයට සමාන හෝ ඊට අඩු ශ්රේණිගත කිරීමක් ඇති පූර්ව දර්ශන පමණක් තෝරයි.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'නොනැරඹූ අන්තර්ගතයට පෙර පමණක් ආරම්භක වීඩියෝ වාදනය කරන්න';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'නරඹමින් සිටින දෙයට සමාන පූර්ව දර්ශන පමණක් වාදනය කරන්න';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'පොදු ප්රභේද, ටැග්, චිත්රාගාර ආදිය මත පදනම්ව.';

  @override
  String get adminCinemaIntrosCustom => 'අභිරුචි ආරම්භක වීඩියෝ';

  @override
  String get adminCinemaIntrosCustomPath => 'අභිරුචි ආරම්භක වීඩියෝ ෆෝල්ඩරය';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'වීඩියෝ ඇති ෆෝල්ඩරයකි. පූර්ව දර්ශනවලට පසු එකක් අහඹු ලෙස තෝරා වාදනය කෙරේ.';

  @override
  String get adminCinemaIntrosCodecPath => 'කෝඩෙක් ආරම්භක වීඩියෝ ෆෝල්ඩරය';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'වීඩියෝ ඇති ෆෝල්ඩරයකි. ගොනු නාමය වීඩියෝ කෝඩෙක්, ශ්රව්ය කෝඩෙක්, ශ්රව්ය පැතිකඩ හෝ ටැගයක් සමඟ ගැළපෙන එකක් ප්රධාන අන්තර්ගතයට පෙර වාදනය කෙරේ.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To සහ DLNA සේවාදායකය';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To සක්රීය කරන්න';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby හට ඔබගේ ජාලයේ ඇති උපාංග සොයා ගෙන දුරස්ථව පාලනය කළ හැක.';

  @override
  String get adminDlnaServer => 'DLNA සේවාදායකය සක්රීය කරන්න';

  @override
  String get adminDlnaServerHelp =>
      'DLNA උපාංග වෙත මාධ්ය ප්රවාහ කිරීමට සේවාදායකයට ඉඩ සලසයි.';

  @override
  String get adminDlnaDefaultUser => 'පෙරනිමි පරිශීලකයා';

  @override
  String get adminDlnaDefaultUserHelp =>
      'සම්බන්ධිත උපාංගවලට පෙනෙන්නේ කාගේ පුස්තකාලද යන්න. උපාංග පැතිකඩකට මෙය අභිබවා යා හැක.';

  @override
  String get adminDlnaDebugLog => 'DLNA ඩීබග් ලොග් සටහන් සක්රීය කරන්න';

  @override
  String get adminDlnaDebugLogHelp =>
      'විශාල ලොග් ගොනු සාදයි. ගැටලු නිරාකරණය කරන විට පමණක් මෙය සක්රීය කරන්න.';

  @override
  String get adminDrawerCameraUpload => 'කැමරා උඩුගත කිරීම';

  @override
  String get adminPageDescCameraUpload =>
      'දුරකථනවලින් ලැබෙන ඡායාරූප සුරැකෙන ස්ථානය';

  @override
  String get adminCameraUploadPath => 'කැමරා උඩුගත කිරීමේ ෆෝල්ඩරය';

  @override
  String get adminCameraUploadPathHelp =>
      'පෙරනිමි ෆෝල්ඩරය භාවිත කිරීමට එය හිස්ව තබන්න. අභිරුචි ෆෝල්ඩරයක් පුස්තකාලයක් ලෙස ද එක් කළ යුතුය.';

  @override
  String get adminCameraUploadSubfolders =>
      'එක් එක් උපාංගය සඳහා උප ෆෝල්ඩරයක් සාදන්න';

  @override
  String get adminDrawerConversions => 'පරිවර්තන';

  @override
  String get adminPageDescConversions => 'පරිවර්තනය කළ මාධ්ය සහ බාගත කිරීම්';

  @override
  String get adminConversionsTempPath => 'තාවකාලික ගොනු ෆෝල්ඩරය';

  @override
  String get adminConversionsTempPathHelp =>
      'මාධ්ය පරිවර්තනය වෙමින් පවතින අතරතුර තබා ගන්නා ස්ථානය.';

  @override
  String get adminConversionsFullSpeed => 'උපරිම වේගයෙන් පරිවර්තනය කරන්න';

  @override
  String get adminConversionsFullSpeedHelp =>
      'භාරය අඩුවෙන් තබා ගැනීමට පරිවර්තන පෙරනිමියෙන් සෙමින් ක්රියාත්මක වේ.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'බලපත්ර තත්ත්වය සහ යතුර';

  @override
  String get adminPremiereActive => 'මෙම සේවාදායකයේ Premiere ක්රියාකාරී වේ.';

  @override
  String get adminPremiereInactive => 'මෙම සේවාදායකයේ Premiere යතුරක් නැත.';

  @override
  String get adminPremiereKeyInvalid =>
      'යතුරක් සකසා ඇතත් එය ක්රියාකාරී නොවේ. එය වැරදියට ඇතුළත් කර තිබීමට හෝ කල් ඉකුත් වී තිබීමට ඉඩ ඇත.';

  @override
  String get adminPremiereCurrentKey => 'වත්මන් යතුර';

  @override
  String get adminPremiereNewKey => 'නව යතුර';

  @override
  String get adminPremiereNewKeyHint =>
      'ඔබේ Emby Premiere ඊමේල් පණිවිඩයෙන් යතුර අලවන්න.';

  @override
  String get adminPremiereSaveKey => 'යතුර සුරකින්න';

  @override
  String get adminPremiereRemoveKey => 'යතුර ඉවත් කරන්න';

  @override
  String get adminPremiereKeyRejected => 'Emby යතුර සුරැකුවද එය පිළිගත්තේ නැත.';

  @override
  String get adminPremiereLoadFailed => 'Premiere තත්ත්වය පූරණය කළ නොහැකි විය';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere අවශ්යයි';

  @override
  String get embyPremiereRequiredBody =>
      'මේ සඳහා සේවාදායකයේ ක්රියාකාරී Emby Premiere දායකත්වයක් අවශ්ය වේ.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'මේ සඳහා ක්රියාකාරී Emby Premiere දායකත්වයක් අවශ්ය වේ. Emby මෙම සැකසුම සුරකින නමුත් Premiere ක්රියාකාරී වන තෙක් එය භාවිත නොකරයි.';

  @override
  String get embyPremiereLearnMore => 'තව දැනගන්න';

  @override
  String get embyPremiereSaveAnyway => 'කෙසේ වෙතත් සුරකින්න';

  @override
  String get embyPremiereEnterKey => 'යතුර ඇතුළත් කරන්න';

  @override
  String get adminPremiereNote =>
      'Emby Premiere අවශ්ය වේ. සේවාදායකය මෙම සැකසුම සුරකින නමුත් Premiere ක්රියාකාරී වන තෙක් එය භාවිත නොකරයි.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'පුද්ගලයා';

  @override
  String get adminExternalIdTypeArtist => 'කලාකරු';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ඇල්බම කලාකරු';

  @override
  String get adminExternalIdTypeOtherArtist => 'වෙනත් කලාකරුවා';

  @override
  String get adminExternalIdTypeReleaseGroup => 'නිකුතු කණ්ඩායම';

  @override
  String get adminExternalIdTypeBook => 'පොත';

  @override
  String get adminPlaybackHwAccelWarning =>
      'සමහර පද්ධතිවල දෘඪාංග ත්වරණය අස්ථාවර විය හැක. මෙහෙයුම් පද්ධතිය සහ වීඩියෝ ධාවක යාවත්කාලීනව තබා ගන්න, වීඩියෝ වාදනය නතර වුවහොත් මෙය නැවත \'කිසිවක් නැත\' ලෙස සකසන්න.';

  @override
  String get adminLibMetadataChangeHelp =>
      'පාරදත්ත සැකසුම්වල වෙනස්කම් නව අන්තර්ගතයට අදාළ වේ. දැනට ඇති අන්තර්ගතය යාවත්කාලීන කිරීමට, එහි විස්තර පිටුවෙන් එය හෝ පුස්තකාලය නැවුම් කරන්න.';

  @override
  String get adminLibFetcherSettings => 'ලබාගැනීමේ සැකසුම්';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type සඳහා රූප විකල්ප';
  }

  @override
  String get adminLibFetchImages => 'රූප ලබාගන්න';

  @override
  String get adminLibMaxBackdrops => 'එක් අයිතමයක් සඳහා උපරිම පසුබිම් රූප ගණන';

  @override
  String get adminLibMinBackdropWidth => 'පසුබිම් රූප බාගත කිරීමේ අවම පළල';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'පෙට්ටිය';

  @override
  String get adminImageTypeBoxRear => 'පෙට්ටිය (පසුපස)';

  @override
  String get adminImageTypeDisc => 'තැටිය';

  @override
  String get adminImageTypeMenu => 'මෙනුව';

  @override
  String get adminActivityMediaDetails => 'මාධ්ය විස්තර';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'උදා. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'මුල් භාෂාව';

  @override
  String get adminMetadataFieldDateAdded => 'එක් කළ දිනය';

  @override
  String get adminMetadataFieldArtists => 'කලාකරුවන්';

  @override
  String get adminMetadataFieldAlbumArtists => 'ඇල්බම කලාකරුවන්';

  @override
  String get adminMetadataFieldAlbum => 'ඇල්බමය';

  @override
  String get adminMetadataFieldSeriesName => 'කතා මාලාවේ නම';

  @override
  String get adminMetadataFieldEpisodeNumber => 'කොටස් අංකය';

  @override
  String get adminMetadataFieldSeasonNumber => 'වාර අංකය';

  @override
  String get adminMetadataFieldTrackNumber => 'පථ අංකය';

  @override
  String get adminMetadataFieldDiscNumber => 'තැටි අංකය';

  @override
  String get adminMetadataFieldAirTime => 'විකාශන වේලාව';

  @override
  String get adminMetadataFieldRuntime => 'ධාවන කාලය (මිනිත්තු)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'උපන් ස්ථානය';

  @override
  String get adminMetadataFieldBirthDate => 'උපන් දිනය';

  @override
  String get adminMetadataFieldBirthYear => 'උපන් වර්ෂය';

  @override
  String get adminMetadataFieldDeathDate => 'මියගිය දිනය';

  @override
  String get adminMetadataFieldAspectRatio => 'මුල් දර්ශන අනුපාතය';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'වාරයට පෙර විකාශය වේ';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'වාරයට පසු විකාශය වේ';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'කොටසට පෙර විකාශය වේ';

  @override
  String get adminMetadataNamesHelp =>
      'නම් කිහිපයක් අර්ධ විරාමයකින් (;) වෙන් කරන්න.';

  @override
  String get adminMetadataSectionRatings => 'ශ්රේණිගත කිරීම්';

  @override
  String get adminMetadataItemLocked =>
      'මෙම අයිතමයේ පාරදත්ත අගුළු දමා ඇත. එය හඳුනා ගැනීමට පෙර අගුළු හරින්න.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'නමක් හෝ බාහිර ID එකක් ඇතුළත් කරන්න.';

  @override
  String get adminLibMetadataReaders => 'පාරදත්ත කියවනයන්';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'සමාන අයිතම සපයන්නන්: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'මාධ්ය කොටස් සපයන්නන්';

  @override
  String get adminLibEnableLibrary => 'පුස්තකාලය සක්රිය කරන්න';

  @override
  String get adminLibEnableLibraryHelp =>
      'පුස්තකාලය අක්රිය කළ විට එය සියලුම පරිශීලක දසුන්වලින් සැඟවේ.';

  @override
  String get adminLibSaveLyricsWithMedia => 'පද රචනා මාධ්ය ෆෝල්ඩර තුළ සුරකින්න';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'අභිරුචි ටැග් වෙන් කිරීමේ සලකුණ භාවිත කරන්න';

  @override
  String get adminLibCustomTagDelimiters => 'අභිරුචි ටැග් වෙන් කිරීමේ සලකුණ';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'ටැග් වෙන් කිරීමේ සලකුණු ලෙස සැලකිය යුතු අක්ෂර.';

  @override
  String get adminLibDelimiterWhitelist => 'වෙන් කිරීමේ අනුමත ලැයිස්තුව';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'ටැග් වෙන් කිරීමෙන් බැහැර කළ යුතු අයිතම, පේළියකට එක බැගින්.';

  @override
  String get adminLibDownloadLanguages => 'බාගත කිරීමේ භාෂා';

  @override
  String get adminLibraryFolderRequired =>
      'මෙම පුස්තකාලයට අවම වශයෙන් එක් ෆෝල්ඩරයක්වත් එක් කරන්න.';

  @override
  String get adminRenameLibraryWarning =>
      'පුස්තකාලයක නම වෙනස් කිරීමෙන් එහි සියලුම පාරදත්ත අහිමි වේ. සැලකිලිමත්ව ඉදිරියට යන්න.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" පුස්තකාලය ඉවත් කරන්නද? තැටියේ ඇති ගොනු මැකෙන්නේ නැත.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'මෙම මාධ්ය ස්ථාන පුස්තකාලයෙන් ඉවත් කරනු ලැබේ:';

  @override
  String get adminRefreshMode => 'නැවුම් කිරීමේ ප්රකාරය';

  @override
  String get adminRefreshModeScan =>
      'නව සහ යාවත්කාලීන කළ ගොනු සඳහා ස්කෑන් කරන්න';

  @override
  String get adminRefreshModeMissing => 'නොමැති පාරදත්ත සොයන්න';

  @override
  String get adminReplaceTrickplayImages =>
      'දැනට ඇති trickplay රූප ප්රතිස්ථාපනය කරන්න';

  @override
  String get adminRefreshDialogHelp =>
      'උපකරණ පුවරුවේ සක්රිය කර ඇති සැකසුම් සහ අන්තර්ජාල සේවා මත පදනම්ව පාරදත්ත නැවුම් කරනු ලැබේ.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total න් $shown';
  }

  @override
  String get adminLiveTvTabSources => 'ටියුනර් සහ මාර්ගෝපදේශය';

  @override
  String get adminLiveTvTabRecordings => 'පටිගත කිරීම්';

  @override
  String get adminLiveTvAddTuner => 'ටියුනර් උපාංගය එක් කරන්න';

  @override
  String get adminLiveTvEditTuner => 'ටියුනර් උපාංගය සංස්කරණය කරන්න';

  @override
  String get adminLiveTvTunerType => 'ටියුනර් වර්ගය';

  @override
  String get adminLiveTvDetectDevices => 'මගේ උපාංග හඳුනාගන්න';

  @override
  String get adminLiveTvNoNewDevices => 'නව උපාංග හමු නොවීය';

  @override
  String get adminLiveTvDrmNote => 'DRM සහිත නාලිකා ආයාත නොකෙරේ.';

  @override
  String get adminLiveTvTunerSaved => 'ටියුනරය සුරකින ලදී';

  @override
  String get adminLiveTvDeleteTuner => 'ටියුනර් උපාංගය මකන්න';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'ඔබට මෙම ටියුනර් උපාංගය මැකීමට අවශ්ය බව විශ්වාසද?';

  @override
  String get adminLiveTvDeleteProvider => 'මාර්ගෝපදේශ සපයන්නා මකන්න';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'ඔබට මෙම මාර්ගෝපදේශ සපයන්නා මැකීමට අවශ්ය බව විශ්වාසද?';

  @override
  String get adminLiveTvProviderSaved => 'මාර්ගෝපදේශ සපයන්නා සුරකින ලදී';

  @override
  String get adminLiveTvAddProvider => 'සපයන්නා එක් කරන්න';

  @override
  String get adminLiveTvRefreshGuide => 'මාර්ගෝපදේශ දත්ත නැවුම් කරන්න';

  @override
  String get adminLiveTvMapChannels => 'නාලිකා ගලපන්න';

  @override
  String get adminLiveTvNoTunerChannels => 'ටියුනර් නාලිකා හමු නොවීය';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV ගොනුවක මාර්ගයක් හෝ URL එකක්. සේවාදායකය එය කියවා යාවත්කාලීන කිරීම් සඳහා පරීක්ෂා කරයි. ගොනුව සෑදීමේ සහ යාවත්කාලීන කිරීමේ වගකීම ඔබ සතුය.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url හි ගිණුමක් සාදන්න';
  }

  @override
  String get adminLiveTvSdSignIn => 'පුරන්න';

  @override
  String get adminLiveTvSdLineup => 'නාලිකා පෙළගැස්ම';

  @override
  String get adminLiveTvSdSelectLineup =>
      'නාලිකා පෙළගැස්මක් තෝරන්න. කිසිවක් ලැයිස්තුගත කර නොමැති නම්, ඔබේ පරිශීලක නාමය, මුරපදය සහ තැපැල් කේතය පරීක්ෂා කරන්න.';

  @override
  String get adminLiveTvGuideDays =>
      'බාගත කිරීමට අවශ්ය මාර්ගෝපදේශ දත්ත දින ගණන';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'වැඩි දින ගණනක් මඟින් බොහෝ ඉදිරියට උපලේඛනගත කිරීමට සහ වැඩි ලැයිස්තුගත කිරීම් බැලීමට හැකි නමුත්, බාගත කිරීමට වැඩි කාලයක් ගත වේ. ස්වයංක්රීය විකල්පය නාලිකා ගණන අනුව අගයක් තෝරයි.';

  @override
  String get adminLiveTvRecordingPath => 'පෙරනිමි පටිගත කිරීමේ මාර්ගය';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'පටිගත කිරීම් සුරකින ස්ථානය. හිස් නම්, සේවාදායකයේ වැඩසටහන් දත්ත ෆෝල්ඩරය භාවිත වේ.';

  @override
  String get adminLiveTvStartWhenPossible => 'හැකි විට ආරම්භ කරන්න';

  @override
  String get adminLiveTvStopWhenPossible => 'හැකි විට නතර කරන්න';

  @override
  String get adminLiveTvMinutesBefore => 'මිනිත්තු කලින්';

  @override
  String get adminLiveTvMinutesAfter => 'මිනිත්තු පසුව';

  @override
  String get adminLiveTvSectionGuide => 'මාර්ගෝපදේශ දත්ත';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'පෙරනිමි පටිගත කිරීමේ සැකසුම්';

  @override
  String get adminLiveTvSectionMetadata => 'පටිගත කිරීමේ පාරදත්ත';

  @override
  String adminUserLastActivity(String time) {
    return 'අවසන් ක්රියාකාරකම $time';
  }

  @override
  String get adminCurrentPassword => 'වත්මන් මුරපදය';

  @override
  String get adminChannelAccess => 'නාලිකා ප්රවේශය';

  @override
  String get adminDeviceAccess => 'උපාංග ප්රවේශය';

  @override
  String get adminDeleteFromAllLibraries => 'සියලුම පුස්තකාල';

  @override
  String get adminUserDisabledBanner =>
      'මෙම පරිශීලකයා අක්රිය කර ඇත. ඔවුන්ට නැවත පුරන්නට ඉඩ දීමට අවසර යටතේ \'අක්රිය\' විකල්පය නිවා දමන්න.';

  @override
  String get adminNewPasswordEmpty => 'නව මුරපදය හිස්ව තැබිය නොහැක';

  @override
  String get adminScheduleStartBeforeEnd =>
      'ආරම්භක වේලාව අවසන් වේලාවට පෙර විය යුතුය';

  @override
  String get adminDashboardAlerts => 'ඇඟවීම්';

  @override
  String get adminSessionGoHome => 'මුල් පිටුවට යන්න';

  @override
  String get adminPlayMethodRemux => 'රීමක්ස් කරමින්';

  @override
  String get adminPlayMethodDirectStream => 'සෘජු ප්රවාහය';

  @override
  String get adminPlayMethodDirectPlay => 'සෘජු වාදනය';

  @override
  String get adminLogLevelTrace => 'ලුහුබැඳීම';

  @override
  String get adminLogLevelDebug => 'නිදොස් කිරීම';

  @override
  String get adminLogLevelInformation => 'තොරතුරු';

  @override
  String get adminLogLevelWarning => 'අවවාදය';

  @override
  String get adminLogLevelError => 'දෝෂයකි';

  @override
  String get adminLogLevelCritical => 'තීරණාත්මක';

  @override
  String get adminLogLevelNone => 'කිසිවක් නැත';

  @override
  String get adminActivityAllUsers => 'සියලුම පරිශීලකයින්';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'අවසන් වරට ක්රියාත්මක වූයේ $time, ගත වූ කාලය $duration.';
  }

  @override
  String get adminTaskResultFailed => 'අසාර්ථකයි';

  @override
  String get adminTaskResultCancelled => 'අවලංගු කරන ලදී';

  @override
  String get adminTaskResultAborted => 'සේවාදායකය වසා දැමීම නිසා නවතා දමන ලදී';

  @override
  String adminDurationSecondsShort(String seconds) {
    return 'තත්පර $seconds';
  }

  @override
  String get adminDeleteTaskTrigger => 'කාර්ය ප්රේරකය මකන්න';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'මෙම කාර්ය ප්රේරකය මැකීමට ඔබට විශ්වාසද?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'සෑම මිනිත්තු $minutes කට වරක්';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'සෑම පැය $hours කට වරක්';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return 'මිනිත්තු $minutes';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return 'පැය $hours';
  }

  @override
  String get adminTimeLimitHours => 'කාල සීමාව (පැය)';

  @override
  String get adminTranscodingDecodingFor =>
      'මේවා සඳහා දෘඪාංග විකේතනය සක්රිය කරන්න';

  @override
  String get adminTranscodingThreadCountHelp =>
      'ට්රාන්ස්කෝඩ් කිරීමකදී භාවිත කළ හැකි උපරිම ත්රෙඩ් ගණන. ත්රෙඩ් ගණන අඩු කළ විට CPU භාවිතය අඩු වුවත්, සුමට පසුධාවනයට එය මන්දගාමී විය හැක.';

  @override
  String get adminTranscodingThreadMax => 'උපරිම';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg මාර්ගය';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'සේවාදායකය ධාවනය කරන FFmpeg. එය සකසන්නේ මෙහි නොව, සේවාදායකයේය.';

  @override
  String get adminTranscodingAudioSeek => 'ශ්රව්ය සීක් ක්රමය';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS ප්රවාහයක ඉදිරියට හෝ පසුපසට යන විට සේවාදායකය ශ්රව්ය හසුරුවන ආකාරය.';

  @override
  String get adminTranscodingTrimCopiedAudio =>
      'පිටපත් කළ ශ්රව්ය කප්පාදු කරන්න';

  @override
  String get adminTranscodingTranscodeAudio => 'ශ්රව්ය ට්රාන්ස්කෝඩ් කරන්න';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ශ්රව්ය පොත නැවත ඇරඹීමට අවම කාලය (මිනිත්තු)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'මෙම කාලයට පෙර නැවැත්වූ ශ්රව්ය පොත් වාදනය නොකළ ඒවා ලෙස සැලකේ.';

  @override
  String get adminResumeAudiobookRemaining =>
      'ශ්රව්ය පොත නැවත ඇරඹීමට ඉතිරි මිනිත්තු';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'මෙම මිනිත්තු ගණනට වඩා අඩු කාලයක් ඉතිරිව තිබියදී නැවැත්වූ ශ්රව්ය පොත් වාදනය කළ ඒවා ලෙස සැලකේ.';

  @override
  String get adminBrandingSplashSection => 'ආරම්භක තිරය';

  @override
  String get adminBrandingSectionWebClient => 'වෙබ් යෙදුම';

  @override
  String get adminBrandingSplashSizeHint =>
      'අභිරුචි රූප 16x9 දර්ශන අනුපාතයකින් සහ අවම වශයෙන් 1920x1080 ප්රමාණයෙන් තිබිය යුතුය.';

  @override
  String get adminNetworkingSectionServerAddress => 'සේවාදායක ලිපින සැකසුම්';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS සැකසුම්';

  @override
  String get adminNetworkingSectionRemoteAccess => 'දුරස්ථ ප්රවේශ සැකසුම්';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP ප්රොටෝකෝල';

  @override
  String get adminNetworkingSectionDiscovery => 'ජාල අනාවරණය';

  @override
  String get adminNetworkingSectionFirewall => 'ෆයර්වෝල් සහ ප්රොක්සි සැකසුම්';

  @override
  String get adminNetworkingLocalHttpPort => 'දේශීය HTTP පෝට් අංකය';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP සේවාදායකය සඳහා TCP පෝට් අංකය.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS පෝට් එකට සවන් දෙන්න. මෙය ක්රියාත්මක වීමට වලංගු සහතිකයක් ද සකසා තිබිය යුතුය.';

  @override
  String get adminNetworkingLocalHttpsPort => 'දේශීය HTTPS පෝට් අංකය';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS සේවාදායකය සඳහා TCP පෝට් අංකය.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'සේවාදායක URL එකට උප නාමාවලියක් එක් කරයි, උදාහරණයක් ලෙස https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'දේශීය ජාල ලිපිනයට සම්බන්ධ කරන්න';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP සේවාදායකයේ දේශීය IP ලිපිනය අභිබවා යයි. සියලු ලිපිනයන්ට සම්බන්ධ කිරීමට එය හිස්ව තබන්න. වෙනස් කළහොත් නැවත ආරම්භ කළ යුතුය.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'කලාප පළල සහ දුරස්ථ ප්රවේශ සීමා සඳහා දේශීය ලෙස සැලකෙන ජාලවල IP ලිපින හෝ IP/netmask ඇතුළත් කිරීම්. සියලුම RFC1918 ලිපින දේශීය ලෙස සැලකීමට එය හිස්ව තබන්න.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'මෙම සේවාදායකය ඉදිරියෙන් ඇති ප්රොක්සිවල IP ලිපින හෝ සත්කාරක නාම. X-Forwarded-For ශීර්ෂ කියවීමට මෙය අවශ්ය වේ. වෙනස් කළහොත් නැවත ආරම්භ කළ යුතුය.';

  @override
  String get adminNetworkingCustomCertPath => 'අභිරුචි SSL සහතික මාර්ගය';

  @override
  String get adminNetworkingCertPathHelp =>
      'අභිරුචි වසමක TLS සඳහා සහතිකයක් සහ පුද්ගලික යතුරක් අඩංගු PKCS #12 ගොනුවකට ඇති මාර්ගය.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'ඔබේ සහතිකයට මුරපදයක් අවශ්ය නම් එය ඇතුළත් කරන්න.';

  @override
  String get adminNetworkingAllowRemote =>
      'මෙම සේවාදායකයට දුරස්ථ සම්බන්ධතා සඳහා ඉඩ දෙන්න';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'ක්රියාවිරහිත කළ විට, සියලුම දුරස්ථ සම්බන්ධතා අවහිර කෙරේ.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'දුරස්ථ ජාලවල IP ලිපින හෝ IP/netmask ඇතුළත් කිරීම්. සියලුම දුරස්ථ ලිපිනවලට ඉඩ දීමට එය හිස්ව තබන්න.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'දුරස්ථ IP ලිපින පෙරහන් ප්රකාරය';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'දේශීය HTTP පෝට් එකට යොමු කළ පොදු පෝට් එක.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'දේශීය HTTPS පෝට් එකට යොමු කළ පොදු පෝට් එක.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'ස්වයංක්රීය අනාවරණය සක්රිය කරන්න';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'UDP පෝට් 7359 හරහා මෙම සේවාදායකය සොයා ගැනීමට යෙදුම්වලට ඉඩ සලසයි.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'අභ්යන්තර සහ බාහිර ප්රවේශය සඳහා එකම ප්රකාශිත සේවාදායක URI භාවිත කරන්න';

  @override
  String get adminNetworkingPublishedUri => 'ප්රකාශිත සේවාදායක URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'අතුරුමුහුණත හෝ සේවාලාභී IP ලිපිනය මත පදනම්ව, සේවාදායකය ලබා දෙන URI අභිබවා යයි.';

  @override
  String get adminNetworkingInternalUri => 'අභ්යන්තර URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'අභ්යන්තර ප්රවේශය සඳහා ප්රකාශිත සේවාදායක URI.';

  @override
  String get adminNetworkingExternalUri => 'බාහිර URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'බාහිර ප්රවේශය සඳහා ප්රකාශිත සේවාදායක URI.';

  @override
  String get adminNetworkingOtherPublishedUris => 'වෙනත් ප්රකාශිත URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'එක් උපජාලයක් හෝ අතුරුමුහුණතක් සඳහා වන URI, subnet=URI ආකාරයෙන් ලියා ඇත.';

  @override
  String get adminBackupsHelp =>
      'ඔබේ සේවාදායකයේ ක්ෂණික පිටපත් සාදා නැවත ප්රතිෂ්ඨාපනය කරන්න. ඒවාට දත්ත සමුදාය, පාරදත්ත, උපසිරැසි සහ ට්රික්ප්ලේ රූප ඇතුළත් විය හැක.';

  @override
  String get adminBackupDisclaimer =>
      'ඔබේ පුස්තකාලයේ ප්රමාණය අනුව, උපස්ථ කිරීමට ටික වේලාවක් ගත විය හැක.';

  @override
  String get adminBackupTasksWarningTitle =>
      'නියමිත කාර්යයන් ක්රියාත්මක වෙමින් පවතී';

  @override
  String get adminBackupTasksWarning =>
      'උපස්ථයක් සෑදීමට පෙර මෙම කාර්යයන් නවත්වන්න, නැතහොත් ඒවා අවසන් වන තෙක් රැඳී සිටින්න.';

  @override
  String get adminBackupArchiveNotFound =>
      'සේවාදායකයට මෙම උපස්ථ සංරක්ෂිතය සොයා ගත නොහැකි විය.';

  @override
  String get adminRestoreInProgress => 'ප්රතිෂ්ඨාපනය සිදු වෙමින් පවතී';

  @override
  String get adminRestoreWaitingForServer =>
      'සේවාදායකය නැවත සක්රිය වන තෙක් රැඳී සිටිමින්.';

  @override
  String get adminRestoreSucceeded => 'ප්රතිෂ්ඨාපනය සම්පූර්ණයි';

  @override
  String get adminLogWatch => 'නරඹන්න';

  @override
  String get adminLogStopWatching => 'නැරඹීම නවත්වන්න';

  @override
  String get adminPluginInstallConfirmTitle =>
      'ප්ලගිනය ස්ථාපනය කිරීම තහවුරු කරන්න';

  @override
  String get adminPluginInstallDisclaimer =>
      'තෙවන පාර්ශ්වීය ප්ලගිනයක් ස්ථාපනය කිරීමේදී අවදානම් පවතී. එහි අස්ථායී හෝ අනිෂ්ට කේත අඩංගු විය හැකි අතර එය ඕනෑම වේලාවක වෙනස් විය හැක. ඔබ විශ්වාස කරන නිර්මාතෘවරුන්ගේ ප්ලගින පමණක් ස්ථාපනය කරන්න; එමෙන්ම බාහිර සේවාවන් වෙතින් දත්ත විමසීම, පුස්තකාල ස්කෑන් මන්දගාමී කිරීම හෝ පසුබිම් කාර්යයන් එක් කිරීම වැනි ඒවාට කළ හැකි දේ පිළිබඳව දැනුවත් වන්න.';

  @override
  String get adminGroupOverview => 'දළ විශ්ලේෂණය';

  @override
  String get adminGroupLibrary => 'පුස්තකාලය';

  @override
  String get adminGroupPlayback => 'නැවත ධාවනය';

  @override
  String get adminGroupPeople => 'මිනිස්සු';

  @override
  String get adminGroupSystem => 'පද්ධතිය';

  @override
  String get adminAreasLabel => 'පරිපාලන අංශ';

  @override
  String get adminPagesLabel => 'පිටු';

  @override
  String get adminPageDescDashboard =>
      'සේවාදායක තත්ත්වය, සැසි සහ මෑත ක්රියාකාරකම්';

  @override
  String get adminPageDescAnalytics => 'පුස්තකාල ප්රමාණ, කෝඩෙක් සහ ආකෘති';

  @override
  String get adminPageDescActivity => 'සේවාදායකයේ සිදු වූ සියලු දේ';

  @override
  String get adminPageDescTasks => 'ස්කෑන්, පිරිසිදු කිරීම් සහ ඒවායේ ප්රේරක';

  @override
  String get adminPageDescLibraries =>
      'ෆෝල්ඩර, ස්කෑනර් සහ පාරදත්ත ලබා ගැනීමේ මෙවලම්';

  @override
  String get adminPageDescDisplay => 'පුස්තකාල පරිශීලකයින්ට පෙන්වන ආකාරය';

  @override
  String get adminPageDescMetadata => 'පෙරනිමි භාෂාව, රට සහ රූප';

  @override
  String get adminPageDescNfo => 'Kodi NFO කියවීම සහ සුරැකීම';

  @override
  String get adminPageDescLiveTv => 'ටියුනර්, මාර්ගෝපදේශ දත්ත සහ පටිගත කිරීම්';

  @override
  String get adminPageDescTranscoding => 'දෘඪාංග ත්වරණය, එන්කෝඩර්, ටෝන් මැපින්';

  @override
  String get adminPageDescResume =>
      'අයිතම ආරම්භ කළ හෝ වාදනය කළ ඒවා ලෙස සැලකෙන අවස්ථා';

  @override
  String get adminPageDescStreaming => 'දුරස්ථ බිට් අනුපාත සීමාව';

  @override
  String get adminPageDescTrickplay => 'කාල තීරු පෙරදසුන් සිඟිති රූප';

  @override
  String get adminPageDescUsers => 'ගිණුම්, ප්රවේශය සහ දෙමාපිය පාලන';

  @override
  String get adminPageDescDevices => 'පුරා ඇති උපාංග සහ ඒවායේ නම්';

  @override
  String get adminPageDescApiKeys => 'යෙදුම් සහ ස්ක්රිප්ට් සඳහා යතුරු';

  @override
  String get adminPageDescSettings => 'සේවාදායක නම, භාෂාව, මාර්ග, කාර්ය සාධනය';

  @override
  String get adminPageDescBranding =>
      'පිවිසුම් පණිවිඩය, අභිරුචි CSS, ආරම්භක තිරය';

  @override
  String get adminPageDescNetworking => 'පෝට්, HTTPS, LAN සහ දුරස්ථ ප්රවේශය';

  @override
  String get adminPageDescPlugins => 'ස්ථාපිත ප්ලගින සහ නාමාවලිය';

  @override
  String get adminPageDescRepositories => 'ප්ලගින ලබා ගන්නා මූලාශ්ර';

  @override
  String get adminPageDescBackups =>
      'සේවාදායක උපස්ථ සාදා නැවත ප්රතිෂ්ඨාපනය කරන්න';

  @override
  String get adminPageDescLogs => 'සේවාදායක ලොග් ගොනු';

  @override
  String adminSearchSettingsHint(int count) {
    return 'සැකසුම් $count ක් සොයන්න';
  }

  @override
  String get adminSearchNoResults => 'ගැළපෙන සැකසුම් නොමැත';

  @override
  String get adminSearchClear => 'සෙවුම හිස් කරන්න';

  @override
  String get adminUnsavedChanges => 'සුරැක නැති වෙනස්කම්';

  @override
  String get adminDiscard => 'ඉවතලන්න';

  @override
  String get adminLeaveTitle => 'සුරැක නැති වෙනස්කම් ඉවතලන්නද?';

  @override
  String get adminLeaveMessage => 'මෙම පිටුවේ වෙනස්කම් තවමත් සුරැක නැත.';

  @override
  String get adminKeepEditing => 'දිගටම සංස්කරණය කරන්න';

  @override
  String get adminDashboardLoadFailed => 'උපකරණ පුවරුව පූරණය කිරීමට අසමත් විය';

  @override
  String get adminMediaOverview => 'මාධ්ය දළ විශ්ලේෂණය';

  @override
  String get adminMediaTotalsError =>
      'සේවාදායක මාධ්‍ය එකතුව පූරණය කළ නොහැකි විය.';

  @override
  String get adminMediaOverviewSubtitle =>
      'මෙම සේවාදායකයේ කොපමණ අන්තර්ගතයක් තිබේද යන්න පිළිබඳ ඉක්මන් කියවීමක්.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'ප්ලගින යාවත්කාලීන තිබේ: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'නැවත ඇරඹීම අවශ්‍ය ප්ලගින: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'අසාර්ථක නියමිත කාර්ය: $count';
  }

  @override
  String get analyticsMediaDistribution => 'මාධ්ය බෙදාහැරීම';

  @override
  String get analyticsVideoCodecs => 'වීඩියෝ කෝඩෙක්ස්';

  @override
  String get analyticsAudioCodecs => 'ශ්රව්ය කෝඩෙක්ස්';

  @override
  String get analyticsContainers => 'බහාලුම්';

  @override
  String get analyticsTopGenres => 'ඉහළම ප්‍රභේද';

  @override
  String get analyticsReleaseYears => 'නිදහස් වසර';

  @override
  String get analyticsContentRatings => 'අන්තර්ගත ශ්‍රේණිගත කිරීම්';

  @override
  String get analyticsRuntimeBuckets => 'ධාවන කාල බාල්දි';

  @override
  String get analyticsFileFormats => 'ගොනු ආකෘති';

  @override
  String get analyticsNoData => 'දත්ත නොමැත.';

  @override
  String get adminServerInfo => 'සේවාදායක තොරතුරු';

  @override
  String get adminRestartPending => 'නැවත ආරම්භ කිරීම පොරොත්තුවෙන්';

  @override
  String get adminServerPaths => 'සේවාදායක මාර්ග';

  @override
  String get adminServerActions => 'සේවාදායක ක්රියා';

  @override
  String get adminRestartServer => 'සේවාදායකය නැවත ආරම්භ කරන්න';

  @override
  String get adminShutdownServer => 'වසා දැමීමේ සේවාදායකය';

  @override
  String get adminLibraryScanStarted => 'පුස්තකාල ස්කෑන් කිරීම ආරම්භ විය';

  @override
  String errorGeneric(String error) {
    return 'දෝෂය: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'සේවාදායකය නැවත ආරම්භ කිරීම සිදු වෙමින් පවතී';

  @override
  String get adminServerRebootMessage =>
      'සේවාදායකය නැවත ආරම්භ කිරීම සිදු වෙමින් පවතී, කරුණාකර Moonfin නැවත ආරම්භ කරන්න';

  @override
  String get adminActiveSessions => 'ක්රියාකාරී සැසි';

  @override
  String get adminSessionsLoadFailed => 'සැසි පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoActiveSessions => 'සක්‍රිය සැසි නැත';

  @override
  String get adminRecentActivity => 'මෑත ක්රියාකාරිත්වය';

  @override
  String get adminNoRecentActivity => 'මෑත ක්‍රියාකාරකම් නැත';

  @override
  String adminCommandFailed(String error) {
    return 'විධානය අසාර්ථක විය: $error';
  }

  @override
  String get adminSendMessage => 'පණිවිඩයක් යවන්න';

  @override
  String get adminMessageTextHint => 'පණිවිඩ පෙළ';

  @override
  String get adminSetVolume => 'පරිමාව සකසන්න';

  @override
  String get sessionPrev => 'පෙර';

  @override
  String get sessionRewind => 'ආපසු හරවන්න';

  @override
  String get sessionForward => 'ඉදිරියට';

  @override
  String get sessionNext => 'ඊළඟ';

  @override
  String get sessionVolumeDown => 'වෙළුම -';

  @override
  String get sessionVolumeUp => 'වෙළුම +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'දැන් සෙල්ලම් කරනවා';

  @override
  String get volume => 'හඬ පරිමාව';

  @override
  String get actions => 'ක්රියාවන්';

  @override
  String get videoCodec => 'වීඩියෝ කෝඩෙක්';

  @override
  String get audioCodec => 'ශ්රව්ය කෝඩෙක්';

  @override
  String get hwAccel => 'දෘඪාංග ත්වරණය';

  @override
  String get completion => 'සම්පූර්ණ කිරීම';

  @override
  String get adminClearDates => 'පැහැදිලි දිනයන්';

  @override
  String get adminActivitySeverityAll => 'සියලු බරපතළකම්';

  @override
  String get adminActivityDateRange => 'දින පරාසය';

  @override
  String adminActivityLoadFailed(String error) {
    return 'ක්‍රියාකාරකම් ලොගය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoActivityEntries => 'ක්‍රියාකාරකම් ඇතුළත් කිරීම් නොමැත';

  @override
  String get adminEditDeviceName => 'උපාංගයේ නම සංස්කරණය කරන්න';

  @override
  String get adminCustomName => 'අභිරුචි නම';

  @override
  String get adminDeviceNameUpdated => 'උපාංගයේ නම යාවත්කාලීන කරන ලදී';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'උපාංගය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminDeleteDevice => 'උපාංගය මකන්න';

  @override
  String get adminDeviceDeleted => 'උපාංගය මකා ඇත';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'උපාංගය මැකීමට අසමත් විය: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\"$name\" උපාංගය ඉවත් කරන්නද? පරිශීලකයාට මෙම උපාංගයේ නැවත පුරන්නට සිදුවේ.';
  }

  @override
  String get adminDeleteAllDevices => 'සියලු උපාංග මකන්න';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'උපාංග $countක් ඉවත් කරන්නද? බලපෑමට ලක්වන පරිශීලකයන්ට නැවත පුරන්නට සිදුවේ. ඔබේ වත්මන් උපාංගයට බලපෑමක් නොවේ.';
  }

  @override
  String get adminDevicesDeletedAll => 'උපාංග ඉවත් කරන ලදී';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'සමහර උපාංග ඉවත් කරන ලදී; $countක් ඉවත් කළ නොහැකි විය.';
  }

  @override
  String get adminDevicesLoadFailed => 'උපාංග පූරණය කිරීමට අසමත් විය';

  @override
  String get adminSearchDevices => 'සෙවුම් උපාංග';

  @override
  String get adminThisDevice => 'මෙම උපාංගය';

  @override
  String get adminEditName => 'නම සංස්කරණය කරන්න';

  @override
  String get adminLibrariesLoadFailed => 'පුස්තකාල පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoLibraries => 'පුස්තකාල වින්‍යාස කර නැත';

  @override
  String get adminScanAllLibraries => 'සියලුම පුස්තකාල පරිලෝකනය කරන්න';

  @override
  String get adminAddLibrary => 'පුස්තකාලය එක් කරන්න';

  @override
  String adminScanFailed(String error) {
    return 'පරිලෝකනය ආරම්භ කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRenameLibrary => 'පුස්තකාලය නැවත නම් කරන්න';

  @override
  String get adminNewName => 'අලුත් නම';

  @override
  String adminLibraryRenamed(String name) {
    return 'පුස්තකාලය \"$name\" ලෙස නැවත නම් කරන ලදී';
  }

  @override
  String adminRenameFailed(String error) {
    return 'නැවත නම් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminDeleteLibrary => 'පුස්තකාලය මකන්න';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" පුස්තකාලය මකා දමන ලදී';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'පුස්තකාලය මැකීමට අසමත් විය: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'මාර්ගය එක් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRemovePath => 'මාර්ගය ඉවත් කරන්න';

  @override
  String adminRemovePathConfirm(String path) {
    return 'මෙම පුස්තකාලයෙන් \"$path\" ඉවත් කරන්නද?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'මාර්ගය ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'පුස්තකාලය පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoMediaPaths => 'මාධ්‍ය මාර්ග වින්‍යාස කර නැත';

  @override
  String get adminAddPath => 'මාර්ගය එකතු කරන්න';

  @override
  String get adminBrowseFilesystem => 'සේවාදායක ගොනු පද්ධතිය පිරික්සන්න:';

  @override
  String get adminPreferredMetadataLanguage => 'කැමති පාරදත්ත භාෂාව';

  @override
  String get adminMetadataLanguageHint => 'උදා. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'පාරදත්ත රටේ කේතය';

  @override
  String get adminMetadataCountryHint => 'උදා. එක්සත් ජනපදය, DE, FR';

  @override
  String get adminLibraryTabPaths => 'මාර්ග';

  @override
  String get adminLibraryTabOptions => 'විකල්ප';

  @override
  String get adminLibraryTabDownloaders => 'බාගැනීම් මෙවලම්';

  @override
  String get adminLibMetadataSavers => 'පාරදත්ත සුරකින්නන්';

  @override
  String get adminLibSubtitleDownloaders => 'උපසිරැසි බාගැනීම් මෙවලම්';

  @override
  String get adminLibLyricDownloaders => 'ගී පද බාගැනීම් මෙවලම්';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'පාරදත්ත බාගැනීම් මෙවලම්: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'රූප ලබාගන්නන්: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'මෙම සේවාදායකය මෙම පුස්තකාල වර්ගය සඳහා බාගැනීම් මෙවලම් සපයන්නේ නැත.';

  @override
  String get adminLibrarySectionGeneral => 'සාමාන්‍ය';

  @override
  String get adminLibrarySectionMetadata => 'පාරදත්ත';

  @override
  String get adminLibrarySectionEmbedded => 'කාවැද්දූ තොරතුරු';

  @override
  String get adminLibrarySectionSubtitles => 'උපසිරැසි';

  @override
  String get adminLibrarySectionImages => 'රූප';

  @override
  String get adminLibrarySectionSeries => 'කතාමාලා';

  @override
  String get adminLibrarySectionMusic => 'සංගීතය';

  @override
  String get adminLibrarySectionMovies => 'චිත්‍රපට';

  @override
  String get adminLibRealtimeMonitor => 'තත්‍ය කාලීන නිරීක්ෂණය සබල කරන්න';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ගොනු වෙනස්කම් හඳුනාගෙන ස්වයංක්‍රීයව සකසන්න.';

  @override
  String get adminLibEnablePhotos => 'ඡායාරූප පෙන්වන්න';

  @override
  String get adminLibSaveLocalMetadata =>
      'කලා නිර්මාණ මාධ්‍ය ෆෝල්ඩරවලට සුරකින්න';

  @override
  String get adminLibRefreshInterval => 'ස්වයංක්‍රීය පාරදත්ත නැවුම් කිරීම';

  @override
  String get adminLibRefreshNever => 'කිසිවිටෙක';

  @override
  String get adminLibDefault => 'පෙරනිමිය';

  @override
  String get adminLibDisplayTitle => 'සංදර්ශනය';

  @override
  String get adminLibDisplaySection => 'පුස්තකාල සංදර්ශනය';

  @override
  String get adminLibFolderView =>
      'සරල මාධ්‍ය ෆෝල්ඩර පෙන්වීමට ෆෝල්ඩර දසුනක් සංදර්ශනය කරන්න';

  @override
  String get adminLibSpecialsInSeasons =>
      'විශේෂාංග ඒවා විකාශය වූ වාර තුළ පෙන්වන්න';

  @override
  String get adminLibGroupMovies => 'චිත්‍රපට එකතුවලට කාණ්ඩගත කරන්න';

  @override
  String get adminLibGroupShows => 'වැඩසටහන් එකතුවලට කාණ්ඩගත කරන්න';

  @override
  String get adminLibExternalSuggestions => 'යෝජනාවල බාහිර අන්තර්ගතය පෙන්වන්න';

  @override
  String get adminLibDateAddedSection => 'එක් කළ දිනයේ හැසිරීම';

  @override
  String get adminLibDateAddedLabel => 'එක් කළ දිනය ලබාගන්නේ';

  @override
  String get adminLibDateAddedImport => 'පුස්තකාලයට පරිලෝකනය කළ දිනය';

  @override
  String get adminLibDateAddedFile => 'ගොනුව සෑදූ දිනය';

  @override
  String get adminLibMetadataTitle => 'පාරදත්ත සහ රූප';

  @override
  String get adminLibMetadataLangSection => 'කැමති පාරදත්ත භාෂාව';

  @override
  String get adminLibChaptersSection => 'පරිච්ඡේද';

  @override
  String get adminLibDummyChapterDuration => 'ව්‍යාජ පරිච්ඡේද කාලය (තත්පර)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'පරිච්ඡේද නොමැති මාධ්‍ය සඳහා ජනනය කරන පරිච්ඡේදවල දිග. අබල කිරීමට 0 ලෙස සකසන්න.';

  @override
  String get adminLibChapterImageResolution => 'පරිච්ඡේද රූප විභේදනය';

  @override
  String get adminLibNfoTitle => 'NFO සැකසීම්';

  @override
  String get adminLibNfoHelp =>
      'NFO පාරදත්ත Kodi සහ සමාන සේවාලාභීන් සමඟ ගැළපේ. සැකසීම් NFO පාරදත්ත සුරකින සියලු පුස්තකාලවලට අදාළ වේ.';

  @override
  String get adminLibKodiUser => 'NFO ගොනුවල නැරඹීමේ දත්ත ගබඩා කරන පරිශීලකයා';

  @override
  String get adminLibSaveImagePaths => 'NFO ගොනු තුළ රූප මාර්ග සුරකින්න';

  @override
  String get adminLibPathSubstitution =>
      'NFO රූප මාර්ග සඳහා මාර්ග ආදේශනය සබල කරන්න';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart රූප extrathumbs ෆෝල්ඩරයකට පිටපත් කරන්න';

  @override
  String get adminLibNone => 'කිසිවක් නැත';

  @override
  String adminLibRefreshDays(int days) {
    return 'දින $days';
  }

  @override
  String get adminLibEmbeddedTitles => 'කාවැද්දූ මාතෘකා භාවිත කරන්න';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'අමතර සඳහා කාවැද්දූ මාතෘකා භාවිත කරන්න';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'කාවැද්දූ කථාංග තොරතුරු භාවිත කරන්න';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'කාවැද්දූ උපසිරැසිවලට ඉඩ දෙන්න';

  @override
  String get adminLibEmbeddedAllowAll => 'සියල්ලට ඉඩ දෙන්න';

  @override
  String get adminLibEmbeddedAllowText => 'පෙළ පමණි';

  @override
  String get adminLibEmbeddedAllowImage => 'රූප පමණි';

  @override
  String get adminLibEmbeddedAllowNone => 'කිසිවක් නැත';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'කාවැද්දූ උපසිරැසි තිබේ නම් බාගැනීම මඟහරින්න';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ශ්‍රව්‍ය පථය බාගැනීමේ භාෂාවට ගැළපේ නම් බාගැනීම මඟහරින්න';

  @override
  String get adminLibRequirePerfectMatch =>
      'පරිපූර්ණ උපසිරැසි ගැළපීමක් අවශ්‍යයි';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'උපසිරැසි මාධ්‍ය ෆෝල්ඩරවලට සුරකින්න';

  @override
  String get adminLibChapterImageExtraction => 'පරිච්ඡේද රූප උපුටා ගන්න';

  @override
  String get adminLibChapterImagesDuringScan =>
      'පුස්තකාල පරිලෝකනය අතරතුර පරිච්ඡේද රූප උපුටා ගන්න';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay රූප උපුටා ගැනීම සබල කරන්න';

  @override
  String get adminLibTrickplayDuringScan =>
      'පුස්තකාල පරිලෝකනය අතරතුර Trickplay රූප උපුටා ගන්න';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay රූප මාධ්‍ය ෆෝල්ඩරවලට සුරකින්න';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'බහු ෆෝල්ඩර හරහා විසිරී ඇති මාලා ස්වයංක්‍රීයව එකට ඒකාබද්ධ කරන්න';

  @override
  String get adminLibSeasonZeroName => 'බිංදු වාරයේ සංදර්ශන නාමය';

  @override
  String get adminLibLufsScan =>
      'ශ්‍රව්‍ය සාමාන්‍යකරණය සඳහා LUFS පරිලෝකනය සබල කරන්න';

  @override
  String get adminLibPreferNonstandardArtist =>
      'සම්මත නොවන කලාකරු ටැගයට මුල් තැන දෙන්න';

  @override
  String get adminLibAutoAddToCollection =>
      'චිත්‍රපට ස්වයංක්‍රීයව එකතුවලට එක් කරන්න';

  @override
  String get adminLibraryNameRequired => 'පුස්තකාලයේ නම අවශ්‍යයි';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'පුස්තකාලය සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminLibraryName => 'පුස්තකාලයේ නම';

  @override
  String get adminSelectedPaths => 'තෝරාගත් මාර්ග:';

  @override
  String get adminCreateLibrary => 'පුස්තකාලයක් සාදන්න';

  @override
  String get paths => 'මාර්ග:';

  @override
  String get adminDisableUser => 'පරිශීලක අක්රිය කරන්න';

  @override
  String get adminEnableUser => 'පරිශීලක සක්රිය කරන්න';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name අබල කරන්නද? ඔවුන්ට පුරන්නට නොහැකි වේ.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name සබල කරන්නද? ඔවුන්ට නැවත පුරන්නට හැකි වේ.';
  }

  @override
  String adminUserDisabled(String name) {
    return '\"$name\" පරිශීලකයා අබල කරන ලදී';
  }

  @override
  String adminUserEnabled(String name) {
    return '\"$name\" පරිශීලකයා සබල කරන ලදී';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'පරිශීලක ප්‍රතිපත්තිය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminUsersLoadFailed => 'පරිශීලකයන් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminSearchUsers => 'පරිශීලකයන් සොයන්න';

  @override
  String get adminEditUser => 'පරිශීලක සංස්කරණය කරන්න';

  @override
  String get adminAddUser => 'පරිශීලක එකතු කරන්න';

  @override
  String adminUserCreateFailed(String error) {
    return 'පරිශීලකයා සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminCreateUser => 'පරිශීලක නිර්මාණය කරන්න';

  @override
  String get adminPasswordOptional => 'මුරපදය (විකල්ප)';

  @override
  String get adminUsernameRequired => 'පරිශීලක නාමය හිස් විය නොහැක';

  @override
  String adminSaveFailed(String error) {
    return 'සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminPasswordsMismatch => 'මුරපද නොගැලපේ';

  @override
  String adminFailed(String error) {
    return 'අසාර්ථක විය: $error';
  }

  @override
  String get adminUserLoadFailed => 'පරිශීලකයා පූරණය කිරීමට අසමත් විය';

  @override
  String get adminDeleteUser => 'පරිශීලක මකන්න';

  @override
  String get admin => 'පරිපාලක';

  @override
  String get adminFullAccessWarning =>
      'පරිපාලකයින්ට සේවාදායකයට සම්පූර්ණ ප්‍රවේශය ඇත. පරිස්සමෙන් දෙන්න.';

  @override
  String get administrator => 'පරිපාලක';

  @override
  String get adminHiddenUser => 'සැඟවුණු පරිශීලක';

  @override
  String get adminAllowMediaPlayback => 'මාධ්‍ය නැවත ධාවනයට ඉඩ දෙන්න';

  @override
  String get adminAllowAudioTranscoding => 'ශ්‍රව්‍ය සම්ප්‍රේෂණයට ඉඩ දෙන්න';

  @override
  String get adminAllowVideoTranscoding => 'වීඩියෝ සම්ප්‍රේෂණයට ඉඩ දෙන්න';

  @override
  String get adminAllowRemuxing => 'Remuxing කිරීමට ඉඩ දෙන්න';

  @override
  String get adminForceRemoteTranscoding =>
      'දුරස්ථ මූලාශ්‍ර ට්‍රාන්ස්කෝඩින් බල කරන්න';

  @override
  String get adminAllowContentDownloading => 'අන්තර්ගතය බාගත කිරීමට ඉඩ දෙන්න';

  @override
  String get adminAllowPublicSharing => 'පොදු බෙදා ගැනීමට ඉඩ දෙන්න';

  @override
  String get adminAllowRemoteControl =>
      'වෙනත් පරිශීලකයින්ගේ දුරස්ථ පාලනයට ඉඩ දෙන්න';

  @override
  String get adminAllowSharedDeviceControl => 'බෙදාගත් උපාංග පාලනයට ඉඩ දෙන්න';

  @override
  String get adminAllowRemoteAccess => 'දුරස්ථ ප්රවේශයට ඉඩ දෙන්න';

  @override
  String get adminLeaveEmptyNoLimit => 'සීමාවක් නොමැතිව හිස්ව තබන්න';

  @override
  String get adminMaxActiveSessions => 'උපරිම ක්රියාකාරී සැසි';

  @override
  String get adminAllowLiveTvAccess => 'සජීවී රූපවාහිනී ප්‍රවේශයට ඉඩ දෙන්න';

  @override
  String get adminAllowLiveTvManagement =>
      'සජීවී රූපවාහිනී කළමනාකරණයට ඉඩ දෙන්න';

  @override
  String get adminAllowCollectionManagement => 'එකතු කළමණාකරණයට ඉඩ දෙන්න';

  @override
  String get adminAllowSubtitleManagement => 'උපසිරැසි කළමනාකරණයට ඉඩ දෙන්න';

  @override
  String get adminAllowLyricManagement => 'ගීත කළමනාකරණයට ඉඩ දෙන්න';

  @override
  String get adminEnableAllLibraryAccess =>
      'සියලුම පුස්තකාල වෙත ප්‍රවේශය සබල කරන්න';

  @override
  String get adminChangePassword => 'මුරපදය වෙනස් කරන්න';

  @override
  String get adminNewPassword => 'නව මුරපදය';

  @override
  String get adminConfirmPassword => 'මුරපදය තහවුරු කරන්න';

  @override
  String get adminSetPassword => 'මුරපදය සකසන්න';

  @override
  String get adminResetPassword => 'මුරපදය යළි පිහිටුවන්න';

  @override
  String get adminPasswordReset => 'මුරපදය යළි පිහිටුවීම';

  @override
  String get adminPasswordUpdated => 'මුරපදය යාවත්කාලීන කරන ලදී';

  @override
  String get adminUserSettings => 'පරිශීලක සැකසුම්';

  @override
  String get adminLibraryAccess => 'පුස්තකාල ප්රවේශය';

  @override
  String get adminEnableAllDevices => 'සියලුම උපාංග වෙත ප්‍රවේශය සබල කරන්න';

  @override
  String get adminEnableAllChannels => 'සියලුම නාලිකා වෙත ප්‍රවේශය සබල කරන්න';

  @override
  String get adminParentalControl => 'මාපිය පාලනය';

  @override
  String get adminMaxParentalRating => 'උපරිම අනුමත මාපිය ශ්‍රේණිගත කිරීම';

  @override
  String get adminMaxParentalRatingHint =>
      'ඊට වඩා ඉහළ ශ්‍රේණිගත කිරීමක් සහිත අන්තර්ගතය මෙම පරිශීලකයාගෙන් සඟවනු ලැබේ.';

  @override
  String get adminParentalRatingNone => 'කිසිවක් නැත';

  @override
  String get adminBlockUnratedItems =>
      'ශ්‍රේණිගත තොරතුරු නොමැති හෝ හඳුනාගත නොහැකි අයිතම අවහිර කරන්න';

  @override
  String get adminUnratedBook => 'පොත්';

  @override
  String get adminUnratedChannelContent => 'නාලිකා';

  @override
  String get adminUnratedLiveTvChannel => 'සජීවී රූපවාහිනිය';

  @override
  String get adminUnratedMovie => 'චිත්‍රපට';

  @override
  String get adminUnratedMusic => 'සංගීතය';

  @override
  String get adminUnratedTrailer => 'ට්‍රේලර්';

  @override
  String get adminUnratedSeries => 'වැඩසටහන්';

  @override
  String get adminAccessSchedules => 'ප්‍රවේශ කාලසටහන්';

  @override
  String get adminAccessSchedulesHint =>
      'පහත නියමිත වේලාවන්හිදී පමණක් ප්‍රවේශයට ඉඩ දෙන්න. කාලසටහනක් සකසා නොමැති විට දවස පුරා ප්‍රවේශයට ඉඩ දෙනු ලැබේ.';

  @override
  String get adminAddSchedule => 'කාලසටහනක් එක් කරන්න';

  @override
  String get adminScheduleDay => 'දිනය';

  @override
  String get adminScheduleStart => 'ආරම්භය';

  @override
  String get adminScheduleEnd => 'අවසානය';

  @override
  String get adminDayEveryday => 'සෑම දිනකම';

  @override
  String get adminDayWeekday => 'සතියේ දිනයක්';

  @override
  String get adminDayWeekend => 'සති අන්තය';

  @override
  String get adminDaySunday => 'ඉරිදා';

  @override
  String get adminDayMonday => 'සඳුදා';

  @override
  String get adminDayTuesday => 'අඟහරුවාදා';

  @override
  String get adminDayWednesday => 'බදාදා';

  @override
  String get adminDayThursday => 'බ්‍රහස්පතින්දා';

  @override
  String get adminDayFriday => 'සිකුරාදා';

  @override
  String get adminDaySaturday => 'සෙනසුරාදා';

  @override
  String get adminAllowedTags => 'අවසර ලත් ටැග';

  @override
  String get adminAllowedTagsHint =>
      'මෙම ටැග සහිත අන්තර්ගතය පමණක් පෙන්වයි. සියල්ලට ඉඩ දීමට හිස්ව තබන්න.';

  @override
  String get adminBlockedTags => 'අවහිර කළ ටැග';

  @override
  String get adminBlockedTagsHint =>
      'මෙම ටැග සහිත අන්තර්ගතය මෙම පරිශීලකයාගෙන් සඟවනු ලැබේ.';

  @override
  String get adminAddTag => 'ටැගයක් එක් කරන්න';

  @override
  String get adminAuthProvider => 'සත්‍යාපන සපයන්නා';

  @override
  String get adminPasswordResetProvider => 'මුරපද යළි පිහිටුවීමේ සපයන්නා';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'අගුළු දැමීමට පෙර උපරිම අසාර්ථක පිවිසුම් උත්සාහ';

  @override
  String get adminLoginAttemptsHint =>
      'පෙරනිමිය සඳහා 0 ලෙසත්, අගුළු දැමීම අබල කිරීමට -1 ලෙසත් සකසන්න.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay ප්‍රවේශය';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'කණ්ඩායම් සෑදීමට සහ ඒවාට එක්වීමට ඉඩ දෙන්න';

  @override
  String get adminSyncPlayJoin => 'කණ්ඩායම්වලට එක්වීමට ඉඩ දෙන්න';

  @override
  String get adminSyncPlayNone => 'ප්‍රවේශයක් නැත';

  @override
  String get adminContentDeletionFolders => 'අන්තර්ගතය මැකීමට ඉඩ දෙන්නේ';

  @override
  String get adminResetPasswordWarning =>
      'මෙය මුරපදය ඉවත් කරනු ඇත. මුරපදයක් නොමැතිව පරිශීලකයාට ලොග් වීමට හැකි වනු ඇත.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'සේවාදායකය HTTP $status ලබා දුන්නේය';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'ඔබට $name මකා දැමීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" පරිශීලකයා මකා දමන ලදී';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'පරිශීලකයා මැකීමට අසමත් විය: $error';
  }

  @override
  String get adminCreateApiKey => 'API යතුර සාදන්න';

  @override
  String get adminAppName => 'යෙදුමේ නම';

  @override
  String get adminApiKeyCreated => 'API යතුර සාදන ලදී';

  @override
  String get adminApiKeyCreatedNoToken =>
      'යතුර සාර්ථකව සාදන ලදී. සේවාදායකයා ටෝකනය ආපසු ලබා දුන්නේ නැත. සේවාදායක API යතුරු පරීක්ෂා කරන්න.';

  @override
  String get adminKeyCopied => 'යතුර පසුරු පුවරුවට පිටපත් කරන ලදී';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'යතුර සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'සේවාදායක ප්‍රතිචාරයෙන් යතුරු ටෝකනය අතුරුදහන්';

  @override
  String get adminRevokeApiKey => 'API යතුර අවලංගු කරන්න';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name සඳහා යතුර අවලංගු කරන්නද?';
  }

  @override
  String get adminApiKeyRevoked => 'API යතුර අවලංගු කරන ලදී';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'යතුර අවලංගු කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API යතුරු පූරණය කිරීමට අසමත් විය';

  @override
  String get adminApiKeysTitle => 'API යතුරු';

  @override
  String get adminCreateKey => 'යතුර සාදන්න';

  @override
  String get adminNoApiKeys => 'API යතුරු හමු නොවීය';

  @override
  String get adminUnknownApp => 'නොදන්නා යෙදුම';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'ටෝකනය: $token\\nසෑදූ දිනය: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'උපස්ථයක් සාදන්න';

  @override
  String get adminBackupDatabase => 'දත්ත සමුදාය';

  @override
  String get adminBackupDatabaseAlways => 'සැමවිටම ඇතුළත්';

  @override
  String get adminBackupMetadata => 'පාරදත්ත';

  @override
  String get adminBackupSubtitles => 'උපසිරැසි';

  @override
  String get adminBackupTrickplay => 'Trickplay රූප';

  @override
  String get adminCreatingBackup => 'උපස්ථයක් නිර්මාණය කරමින්...';

  @override
  String get adminBackupCreated => 'උපස්ථය සාර්ථකව සාදන ලදී';

  @override
  String adminBackupCreateFailed(String error) {
    return 'උපස්ථය සෑදීමට අසමත් විය: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'සේවාදායක ප්‍රතිචාරයේ උපස්ථ මාර්ගය අතුරුදහන්';

  @override
  String adminBackupManifest(String name) {
    return 'මැනිෆෙස්ට්: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'මැනිෆෙස්ට් පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminConfirmRestore => 'ප්‍රතිසාධනය තහවුරු කරන්න';

  @override
  String get adminRestoringBackup => 'උපස්ථය ප්‍රතිසාධනය කරමින්...';

  @override
  String adminRestoreFailed(String error) {
    return 'උපස්ථය ප්‍රතිසාධනය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'උපස්ථ පූරණය කිරීමට අසමත් විය';

  @override
  String get adminCreateBackup => 'උපස්ථ සාදන්න';

  @override
  String get adminNoBackups => 'උපස්ථ කිසිවක් හමු නොවීය';

  @override
  String get adminViewDetails => 'විස්තර බලන්න';

  @override
  String get restore => 'ප්‍රතිෂ්ඨාපනය කරන්න';

  @override
  String get adminLogsLoadFailed => 'සේවාදායක ලොග පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoLogFiles => 'ලොග් ගොනු හමු නොවිණි';

  @override
  String get adminLogCopied => 'ලොගය පසුරු පුවරුවට පිටපත් කරන ලදී';

  @override
  String get adminSaveLogFile => 'ලොග් ගොනුව සුරකින්න';

  @override
  String adminSavedTo(String path) {
    return '$path වෙත සුරකින ලදී';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ගොනුව සුරැකීමට අසමත් විය: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName පූරණය කිරීමට අසමත් විය';
  }

  @override
  String get adminSearchInLog => 'ලොග් එකේ සොයන්න';

  @override
  String get adminNoMatchingLines => 'ගැළපෙන රේඛා නැත';

  @override
  String adminTasksLoadFailed(String error) {
    return 'කාර්ය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoScheduledTasks => 'කාලසටහන්ගත කාර්ය කිසිවක් හමු නොවීය';

  @override
  String get adminNoTasksMatchFilter => 'වත්මන් පෙරහනට කිසිදු කාර්යයක් නොගැලපේ';

  @override
  String adminTaskStartFailed(String error) {
    return 'කාර්යය ආරම්භ කිරීමට අසමත් විය: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'කාර්යය නැවැත්වීමට අසමත් විය: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'කාර්යය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRunNow => 'දැන් ධාවනය කරන්න';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ප්‍රේරකය ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ප්‍රේරකය එක් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminLastExecution => 'අවසාන ක්රියාත්මක කිරීම';

  @override
  String get adminTriggers => 'ප්‍රේරක';

  @override
  String get adminAddTrigger => 'ප්‍රේරකය එක් කරන්න';

  @override
  String get adminNoTriggers => 'ප්‍රේරක කිසිවක් වින්‍යාස කර නැත';

  @override
  String get adminTriggerType => 'ප්‍රේරක වර්ගය';

  @override
  String get adminNoLimit => 'සීමාවක් නැත';

  @override
  String adminHours(String hours) {
    return 'පැය $hours';
  }

  @override
  String get adminDayOfWeek => 'සතියේ දිනය';

  @override
  String get adminSearchPlugins => 'ප්ලගින සොයන්න...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'ප්ලගිනය මාරු කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminUninstallPlugin => 'ප්ලගිනය අස්ථාපනය කරන්න';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'ඔබට \"$name\" අස්ථාපනය කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'ප්ලගිනය අස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'පැකේජය ස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'යාවත්කාලීනය ස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'ප්ලගින පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'ඔබගේ සෙවුමට ගැලපෙන ප්ලගීන කිසිවක් නැත';

  @override
  String get adminNoPluginsInstalled => 'ප්ලගීන ස්ථාපනය කර නැත';

  @override
  String adminInstallUpdate(String version) {
    return 'යාවත්කාලීනය ස්ථාපනය කරන්න (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'නාමාවලිය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'ඔබගේ සෙවුමට ගැලපෙන පැකේජ නොමැත';

  @override
  String get adminNoPackagesAvailable => 'පැකේජ නොමැත';

  @override
  String get adminExperimentalIntegration => 'පර්යේෂණාත්මක ඒකාබද්ධ කිරීම';

  @override
  String get adminExperimentalWarning =>
      'ප්ලගින සැකසුම් ඒකාබද්ධ කිරීම තවමත් පර්යේෂණාත්මක ය. සමහර සිටුවම් පිටු නිවැරදිව විදැහුම් නොකළ හැක.';

  @override
  String get continueAction => 'දිගටම කරගෙන යන්න';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'සේවාදායකය නැවත ඇරඹීමෙන් පසු \"$name\" ඉවත් කරනු ලැබේ';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'අස්ථාපනය කිරීමට අසමත් විය: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" v$version වෙත යාවත්කාලීන කරමින්...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'ප්ලගිනය පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminPluginNotFound => 'ප්ලගිනය හමු නොවීය';

  @override
  String adminPluginVersion(String version) {
    return 'අනුවාදය $version';
  }

  @override
  String get adminEnablePlugin => 'ප්ලගිනය සබල කරන්න';

  @override
  String get adminPluginSettingsPage => 'ප්ලගින සැකසුම් පිටුව';

  @override
  String get adminRevisionHistory => 'සංශෝධන ඉතිහාසය';

  @override
  String get adminNoChangelog => 'වෙනස් ලොග් නොමැත.';

  @override
  String get adminRemoveRepository => 'ගබඩාව ඉවත් කරන්න';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'ඔබට \"$name\" ඉවත් කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'ගබඩා සුරැකීමට අසමත් විය: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'ගබඩා පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRepositoryNameHint => 'උදා. Jellyfin ස්ථාවර';

  @override
  String get adminRepositoryUrl => 'ගබඩා URL';

  @override
  String get adminAddEntry => 'ඇතුළත් කිරීම එකතු කරන්න';

  @override
  String get adminInvalidUrl => 'වලංගු නොවන URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'ප්ලගින සැකසීම් පූරණය කළ නොහැක: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri විවෘත කළ නොහැකි විය';
  }

  @override
  String get adminOpenInBrowser => 'බ්‍රව්සරයේ විවෘත කරන්න';

  @override
  String get adminOpenExternally => 'බාහිරව විවෘත කරන්න';

  @override
  String get adminGeneralSettings => 'සාමාන්ය සැකසුම්';

  @override
  String get adminServerName => 'සේවාදායකයේ නම';

  @override
  String get adminPreferredMetadataCountry => 'කැමති පාරදත්ත රට';

  @override
  String get adminCachePath => 'හැඹිලි මාර්ගය';

  @override
  String get adminMetadataPath => 'පාරදත්ත මාර්ගය';

  @override
  String get adminLibraryScanConcurrency => 'පුස්තකාල ස්කෑන් සමගාමී';

  @override
  String get adminParallelImageEncodingLimit => 'සමාන්තර රූප කේතන සීමාව';

  @override
  String get adminSlowResponseThreshold => 'මන්දගාමී ප්‍රතිචාර සීමාව (මිලි)';

  @override
  String get adminBrandingLoadFailed => 'සන්නම් සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminLoginDisclaimer => 'පිවිසුම් වියාචනය';

  @override
  String get adminLoginDisclaimerHint =>
      'පිවිසුම් පෝරමයට පහළින් HTML දර්ශනය වේ';

  @override
  String get adminCustomCss => 'අභිරුචි CSS';

  @override
  String get adminCustomCssHint => 'අභිරුචි CSS වෙබ් අතුරු මුහුණතට යොදන ලදී';

  @override
  String get adminEnableSplashScreen => 'ස්ප්ලෑෂ් තිරය සබල කරන්න';

  @override
  String get adminStreamingLoadFailed =>
      'ප්‍රවාහ සැකසුම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminStreamingDescription =>
      'දුරස්ථ සම්බන්ධතා සඳහා ගෝලීය ප්‍රවාහ බිට්රේට් සීමාවන් සකසන්න.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'දුරස්ථ සේවාදායක බිටු අනුපාතය සීමාව (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'අසීමිත සඳහා හිස් හෝ 0 තබන්න';

  @override
  String get adminPlaybackLoadFailed =>
      'පසුධාවන සැකසුම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminHardwareAcceleration => 'දෘඪාංග ත්වරණය';

  @override
  String get adminVaapiDevice => 'VA-API උපාංගය';

  @override
  String get adminEnableHardwareEncoding => 'දෘඪාංග කේතනය සක්රිය කරන්න';

  @override
  String get adminEnableHardwareDecoding => 'දෘඪාංග විකේතනය සක්රිය කරන්න:';

  @override
  String get adminEncodingThreads => 'නූල් කේතනය කිරීම';

  @override
  String get adminAutomatic => '0 = ස්වයංක්‍රීය';

  @override
  String get adminTranscodingTempPath => 'ට්‍රාන්ස්කෝඩින් temp path';

  @override
  String get adminEnableFallbackFont => 'ෆොල්බැක් අකුරු සබල කරන්න';

  @override
  String get adminFallbackFontPath => 'ෆොල්බැක් අකුරු මාර්ගය';

  @override
  String get adminAllowSegmentDeletion => 'කොටස මකා දැමීමට ඉඩ දෙන්න';

  @override
  String get adminSegmentKeepSeconds => 'කොටස තබා ගන්න (තත්පර)';

  @override
  String get adminThrottleBuffering => 'බෆරින් සීමා කරන්න';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminEnableHardwareAcceleration => 'දෘඪාංග ත්වරණය සබල කරන්න';

  @override
  String get adminEnableKeyFrameExtraction =>
      'යතුරු රාමු පමණක් නිස්සාරණය සබල කරන්න';

  @override
  String get adminKeyFrameSubtitle => 'වේගවත් නමුත් අඩු නිරවද්‍යතාවයක්';

  @override
  String get adminScanBehavior => 'හැසිරීම පරිලෝකනය කරන්න';

  @override
  String get adminProcessPriority => 'ක්‍රියාවලි ප්‍රමුඛතාවය';

  @override
  String get adminImageSettings => 'රූප සැකසුම්';

  @override
  String get adminIntervalMs => 'අන්තරය (මිලි)';

  @override
  String get adminCaptureFrameSubtitle => 'රාමු අල්ලා ගැනීමට කොපමණ වාරයක්';

  @override
  String get adminWidthResolutions => 'පළල විභේදන';

  @override
  String get adminTileWidth => 'ටයිල් පළල';

  @override
  String get adminTileHeight => 'ටයිල් උස';

  @override
  String get adminQualitySubtitle => 'අඩු අගයන් = වඩා හොඳ ගුණාත්මක, විශාල ගොනු';

  @override
  String get adminProcessThreads => 'ක්‍රියාවලි නූල්';

  @override
  String get adminResumeLoadFailed =>
      'නැවත ආරම්භ සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminResumeDescription =>
      'අන්තර්ගතය අර්ධ වශයෙන් වාදනය කළ හෝ සම්පූර්ණයෙන්ම වාදනය කළ ලෙස සලකුණු කළ යුත්තේ කවදාදැයි වින්‍යාස කරන්න.';

  @override
  String get adminMinResumePercentage => 'අවම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminMinResumeSubtitle =>
      'ප්‍රගතිය සුරැකීමට මෙම ප්‍රතිශතය ඉක්මවා අන්තර්ගතය වාදනය කළ යුතුය';

  @override
  String get adminMaxResumePercentage => 'උපරිම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminMaxResumeSubtitle =>
      'මෙම ප්‍රතිශතයෙන් පසුව අන්තර්ගතය සම්පුර්ණයෙන්ම වාදනය වූ බව සැලකේ';

  @override
  String get adminMinResumeDuration => 'අවම නැවත ආරම්භ කිරීමේ කාලය (තත්පර)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'මීට වඩා කෙටි අයිතම නැවත ආරම්භ කළ නොහැක';

  @override
  String get adminMinAudiobookResume =>
      'අවම ශ්‍රව්‍ය පොත් නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminMaxAudiobookResume =>
      'උපරිම ශ්‍රව්‍ය පොත් නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminNetworkingLoadFailed => 'ජාල සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNetworkingWarning =>
      'ජාල සැකසීම් වෙනස් කිරීමට සේවාදායකය නැවත ආරම්භ කිරීම අවශ්‍ය විය හැක.';

  @override
  String get adminEnableRemoteAccess => 'දුරස්ථ ප්රවේශය සක්රිය කරන්න';

  @override
  String get ports => 'වරායන්';

  @override
  String get adminHttpPort => 'HTTP වරාය';

  @override
  String get adminHttpsPort => 'HTTPS වරාය';

  @override
  String get adminPublicHttpsPort => 'පොදු HTTPS වරාය';

  @override
  String get adminBaseUrl => 'මූලික URL';

  @override
  String get adminBaseUrlHint => 'උදා. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS සබල කරන්න';

  @override
  String get adminLocalNetwork => 'දේශීය ජාලය';

  @override
  String get adminLocalNetworkAddresses => 'දේශීය ජාල ලිපින';

  @override
  String get adminKnownProxies => 'දන්නා ප්‍රොක්සි';

  @override
  String get adminRemoteIpFilter => 'දුරස්ථ IP පෙරහන';

  @override
  String get adminRemoteIpFilterEntries => 'දුරස්ථ IP පෙරහන';

  @override
  String get adminCertificatePath => 'සහතික මාර්ගය';

  @override
  String get whitelist => 'සුදු ලැයිස්තුව';

  @override
  String get blacklist => 'අසාදු ලේඛනය';

  @override
  String get notSet => 'සකසා නැත';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'පාරදත්ත පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminRefreshMetadata => 'පාරදත්ත නැවුම් කරන්න';

  @override
  String get recursive => 'පුනරාවර්තන';

  @override
  String get adminReplaceAllMetadata => 'සියලුම පාර-දත්ත ප්‍රතිස්ථාපනය කරන්න';

  @override
  String get adminMetadataRefreshRequested => 'පාරදත්ත නැවුම් කිරීම ඉල්ලා ඇත';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'පාරදත්ත නැවුම් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminNoRemoteMatches => 'දුරස්ථ ගැළපීමක් හමු නොවීය';

  @override
  String get adminRemoteResults => 'දුරස්ථ ප්රතිඵල';

  @override
  String get adminRemoteMetadataApplied => 'දුරස්ථ පාරදත්ත යොදන ලදී';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'දුරස්ථ සෙවීම අසාර්ථක විය: $error';
  }

  @override
  String get adminUpdateContentType => 'අන්තර්ගත වර්ගය යාවත්කාලීන කරන්න';

  @override
  String get adminContentType => 'අන්තර්ගත වර්ගය';

  @override
  String get adminContentTypeUpdated => 'අන්තර්ගත වර්ගය යාවත්කාලීන කරන ලදී';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'අන්තර්ගත වර්ගය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'පාරදත්ත සංස්කාරකය පූරණය කිරීමට අසමත් විය';

  @override
  String get adminNoPeopleEntries => 'පුද්ගල ඇතුළත් කිරීම් නැත';

  @override
  String get adminNoExternalIds => 'බාහිර හැඳුනුම්පත් නොමැත';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType රූපය යාවත්කාලීන කරන ලදී';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'රූපය බාගැනීමට අසමත් විය: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'සහාය නොදක්වන රූප ආකෘතිය';

  @override
  String get adminImageReadFailed => 'තෝරාගත් රූපය කියවීමට අසමත් විය';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType රූපය උඩුගත කරන ලදී';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'රූපය උඩුගත කිරීමට අසමත් විය: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType රූපය මකන්න';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType රූපය මකා දමන ලදී';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'රූපය මැකීමට අසමත් විය: $error';
  }

  @override
  String get adminAllProviders => 'සියලුම සපයන්නන්';

  @override
  String get adminNoRemoteImages => 'දුරස්ථ පින්තූර හමු නොවිණි';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'ට්‍යූනර සොයාගැනීම අසාර්ථක විය: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U ට්‍යූනරය';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ගොනුව හෝ URL';

  @override
  String get adminTunerIpAddress => 'ට්‍යූනර IP ලිපිනය';

  @override
  String get adminTunerFriendlyName => 'හඳුනාගැනීමේ නම';

  @override
  String get adminTunerUserAgent => 'පරිශීලක නියෝජිතයා';

  @override
  String get adminTunerCount => 'එකවර සම්බන්ධතා සීමාව';

  @override
  String get adminTunerCountHelp =>
      'ට්‍යූනරය එකවර ඉඩ දෙන උපරිම ප්‍රවාහ ගණන. අසීමිත සඳහා 0 ලෙස සකසන්න.';

  @override
  String get adminTunerFallbackBitrate => 'විකල්ප උපරිම ප්‍රවාහ බිට්රේට්';

  @override
  String get adminTunerImportFavoritesOnly =>
      'ප්‍රියතම නාලිකා පමණක් ආයාත කරන්න';

  @override
  String get adminTunerAllowHwTranscoding => 'දෘඪාංග ට්‍රාන්ස්කෝඩිංට ඉඩ දෙන්න';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 ට්‍රාන්ස්කෝඩිං බහාලුමට ඉඩ දෙන්න';

  @override
  String get adminTunerAllowStreamSharing => 'ප්‍රවාහ බෙදාගැනීමට ඉඩ දෙන්න';

  @override
  String get adminTunerEnableStreamLooping => 'ප්‍රවාහ ලූප් කිරීම සබල කරන්න';

  @override
  String get adminTunerIgnoreDts => 'DTS නොසලකා හරින්න';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'ආදානය දේශීය රාමු අනුපාතයෙන් කියවන්න';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ගොනුව හෝ URL';

  @override
  String get adminXmltvMoviePrefix => 'චිත්‍රපට උපසර්ගය';

  @override
  String get adminXmltvMovieCategories => 'චිත්‍රපට ප්‍රවර්ග';

  @override
  String get adminXmltvCategoriesHelp =>
      'බහු ප්‍රවර්ග සිරස් තීරුවකින් වෙන් කරන්න.';

  @override
  String get adminXmltvKidsCategories => 'ළමා ප්‍රවර්ග';

  @override
  String get adminXmltvNewsCategories => 'පුවත් ප්‍රවර්ග';

  @override
  String get adminXmltvSportsCategories => 'ක්‍රීඩා ප්‍රවර්ග';

  @override
  String get adminSdUsername => 'පරිශීලක නාමය';

  @override
  String get adminSdPassword => 'මුරපදය';

  @override
  String get adminSdCountry => 'රට';

  @override
  String get adminSdCountrySelect => 'රටක් තෝරන්න';

  @override
  String get adminSdPostalCode => 'තැපැල් කේතය';

  @override
  String get adminEnableAllTuners => 'සියලු ට්‍යූනර සබල කරන්න';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ට්‍යූනරය ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'සපයන්නා ඉවත් කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'මාලාව පටිගත කිරීමේ මාර්ගය';

  @override
  String get adminMovieRecordingPath => 'චිත්‍රපට පටිගත කිරීමේ මාර්ගය';

  @override
  String get adminGuideDaysAuto => 'ස්වයංක්‍රීය';

  @override
  String get adminRecordingPostProcessor => 'පසු සැකසුම් යෙදුම් මාර්ගය';

  @override
  String get adminRecordingPostProcessorArgs => 'පසු සකසනයේ තර්ක';

  @override
  String get adminSaveRecordingNfo => 'පටිගත කිරීමේ NFO පාරදත්ත සුරකින්න';

  @override
  String get adminSaveRecordingImages => 'පටිගත කිරීමේ රූප සුරකින්න';

  @override
  String get adminLiveTvSectionPaths => 'පටිගත කිරීමේ මාර්ග';

  @override
  String get adminLiveTvSectionPostProcessing => 'පසු සැකසුම්';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'සැකසීම් සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'සජීවී රූපවාහිනී පරිපාලනය පූරණය කිරීමට අසමත් විය';

  @override
  String get adminTunerDevices => 'සුසරක උපාංග';

  @override
  String get adminNoTunerHosts => 'සුසරක සත්කාරක වින්‍යාස කර නැත';

  @override
  String get adminGuideProviders => 'මාර්ගෝපදේශ සපයන්නන්';

  @override
  String get adminGuideRefreshStarted =>
      'මාර්ගෝපදේශ දත්ත නැවුම් කිරීම ආරම්භ විය';

  @override
  String get adminGuideRefreshUnavailable =>
      'මාර්ගෝපදේශ නැවුම් කිරීමේ කාර්යය මෙම සේවාදායකයේ නොමැත.';

  @override
  String get adminNoListingProviders =>
      'ලැයිස්තුගත කිරීමේ සපයන්නන් වින්‍යාස කර නැත';

  @override
  String get adminSettingsSaved => 'සැකසීම් සුරකින ලදී';

  @override
  String get adminBackupsNotAvailable => 'මෙම සේවාදායක ගොඩනැගීමේ උපස්ථ නොමැත.';

  @override
  String get adminRestoreWarning1 =>
      'ප්‍රතිසාධනය මඟින් සියලුම වත්මන් සේවාදායක දත්ත උපස්ථ දත්ත සමඟ ප්‍රතිස්ථාපනය කරනු ඇත.';

  @override
  String get adminRestoreWarning2 =>
      'වත්මන් සේවාදායක සැකසීම්, පරිශීලකයින් සහ පුස්තකාල දත්ත නැවත ලියනු ඇත.';

  @override
  String get adminRestoreWarning3 =>
      'ප්‍රතිසාධනය කිරීමෙන් පසු සේවාදායකය නැවත ආරම්භ වේ.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'දැන් $name උපස්ථය ප්‍රතිසාධනය කරන්නද?';
  }

  @override
  String get adminBackupsTitle => 'උපස්ථ';

  @override
  String get adminUnknownDate => 'නොදන්නා දිනය';

  @override
  String get adminUnnamedBackup => 'නම් නොකළ උපස්ථය';

  @override
  String get adminApply => 'යොදන්න';

  @override
  String get adminLogsTitle => 'සේවාදායක ලොග්';

  @override
  String get adminLogsNewestFirst => 'අලුත්ම මුලින්ම';

  @override
  String get adminLogsOldestFirst => 'පැරණිතම පළමු';

  @override
  String get adminLogsJustNow => 'මේ දැන්';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'මිනි. $minutesකට පෙර';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'පැය $hoursකට පෙර';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'දින $daysකට පෙර';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName පූරණය කිරීමට අසමත් විය';
  }

  @override
  String adminLogViewerMatches(int count) {
    return 'ගැළපීම් $count';
  }

  @override
  String get adminLogViewerNoMatches => 'ගැළපෙන රේඛා නැත';

  @override
  String get adminMetadataEditorTitle => 'පාරදත්ත සංස්කාරකය';

  @override
  String get adminMetadataIdentify => 'හඳුනාගන්න';

  @override
  String get adminMetadataType => 'ටයිප් කරන්න';

  @override
  String get adminMetadataDetails => 'විස්තර';

  @override
  String get adminMetadataExternalIds => 'බාහිර හැඳුනුම්පත්';

  @override
  String get adminMetadataImages => 'රූප';

  @override
  String get adminMetadataFieldTitle => 'මාතෘකාව';

  @override
  String get adminMetadataFieldSortTitle => 'මාතෘකාව වර්ග කරන්න';

  @override
  String get adminMetadataFieldOriginalTitle => 'මුල් මාතෘකාව';

  @override
  String get adminMetadataFieldPremiereDate => 'මංගල දිනය (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'අවසන් දිනය (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'නිෂ්පාදන වර්ෂය';

  @override
  String get adminMetadataFieldOfficialRating => 'නිල ශ්රේණිගත කිරීම';

  @override
  String get adminMetadataFieldCommunityRating => 'ප්‍රජා ශ්‍රේණිගත කිරීම';

  @override
  String get adminMetadataFieldCriticRating => 'විචාරක ශ්රේණිගත කිරීම';

  @override
  String get adminMetadataFieldCustomRating => 'අභිරුචි ශ්රේණිගත කිරීම';

  @override
  String get adminMetadataFieldTagline => 'ටැග්ලයින්';

  @override
  String get adminMetadataFieldOverview => 'දළ විශ්ලේෂණය';

  @override
  String get adminMetadataFieldDisplayOrder => 'දර්ශන පෙළගැස්ම';

  @override
  String get adminMetadataDisplayOrderAired => 'විකාශය වූ';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'මුල් විකාශන දිනය';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'නිරපේක්ෂ';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'ඩිජිටල්';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'කතා ධාරාව';

  @override
  String get adminMetadataDisplayOrderProduction => 'නිෂ්පාදනය';

  @override
  String get adminMetadataDisplayOrderTv => 'රූපවාහිනිය';

  @override
  String get adminMetadataDisplayOrderAlternate => 'විකල්ප';

  @override
  String get adminMetadataDisplayOrderRegional => 'කලාපීය';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'විකල්ප DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'වෙනස් කළ දිනය';

  @override
  String get adminMetadataDisplayOrderSortName => 'පෙළගැසුම් නම';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'නිකුත් කළ දිනය';

  @override
  String get adminMetadataSettings => 'පාරදත්ත සැකසුම්';

  @override
  String get adminMetadataDownloadLanguage => 'වඩාත් කැමති බාගත කිරීමේ භාෂාව';

  @override
  String get adminMetadataCountryRegion => 'රට/කලාපය';

  @override
  String get adminMetadataInheritHelp =>
      'මව් අයිතමයෙන් හෝ සේවාදායකයේ පෙරනිමියෙන් මෙම සැකසුම ලබා ගැනීමට මෙය පෙරනිමිය ලෙස තබන්න.';

  @override
  String get adminMetadataField3DFormat => '3D ආකෘතිය';

  @override
  String get adminMetadataPersonKindActor => 'රංගන ශිල්පී';

  @override
  String get adminMetadataPersonKindDirector => 'අධ්යක්ෂ';

  @override
  String get adminMetadataPersonKindComposer => 'සංගීත නිර්මාපක';

  @override
  String get adminMetadataPersonKindWriter => 'රචකයා';

  @override
  String get adminMetadataPersonKindGuestStar => 'ආරාධිත තරුව';

  @override
  String get adminMetadataPersonKindProducer => 'නිෂ්පාදක';

  @override
  String get adminMetadataPersonKindConductor => 'සංගීත මෙහෙයවන්නා';

  @override
  String get adminMetadataPersonKindLyricist => 'ගී පද රචක';

  @override
  String get adminMetadataPersonKindArranger => 'සංගීත සංයෝජක';

  @override
  String get adminMetadataPersonKindEngineer => 'ඉංජිනේරු';

  @override
  String get adminMetadataPersonKindMixer => 'මිශ්රණ ශිල්පී';

  @override
  String get adminMetadataPersonKindRemixer => 'රීමික්ස් ශිල්පී';

  @override
  String get adminMetadataPersonKindCreator => 'නිර්මාපක';

  @override
  String get adminMetadataPersonKindArtist => 'කලාකරු';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ඇල්බම කලාකරු';

  @override
  String get adminMetadataPersonKindAuthor => 'කර්තෘ';

  @override
  String get adminMetadataPersonKindIllustrator => 'චිත්ර ශිල්පී';

  @override
  String get adminMetadataPersonKindPenciller => 'පැන්සල් චිත්ර ශිල්පී';

  @override
  String get adminMetadataPersonKindInker => 'තීන්ත රේඛා ශිල්පී';

  @override
  String get adminMetadataPersonKindColorist => 'වර්ණ ශිල්පී';

  @override
  String get adminMetadataPersonKindLetterer => 'අක්ෂර ශිල්පී';

  @override
  String get adminMetadataPersonKindCoverArtist => 'කවර චිත්ර ශිල්පී';

  @override
  String get adminMetadataPersonKindEditor => 'සංස්කාරක';

  @override
  String get adminMetadataPersonKindTranslator => 'පරිවර්තක';

  @override
  String get adminMetadataPersonKindNarrator => 'කථක';

  @override
  String get adminMetadataAirDays => 'විකාශන දින';

  @override
  String get adminMetadataLockItem =>
      'අනාගත පාරදත්ත වෙනස්කම් වැළැක්වීමට මෙම අයිතමය අගුළු දමන්න';

  @override
  String get adminMetadataEnabledFields => 'සක්රීය ක්ෂේත්ර';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ක්ෂේත්රයක් අගුළු දමා එහි දත්ත වෙනස් වීම වැළැක්වීමට එහි සලකුණ ඉවත් කරන්න.';

  @override
  String get adminMetadataLockFieldName => 'නම';

  @override
  String get adminMetadataLockFieldOverview => 'දළ විශ්ලේෂණය';

  @override
  String get adminMetadataLockFieldGenres => 'ප්‍රභේද';

  @override
  String get adminMetadataLockFieldOfficialRating => 'දෙමාපිය ශ්රේණිගත කිරීම';

  @override
  String get adminMetadataLockFieldCast => 'මිනිස්සු';

  @override
  String get adminMetadataLockFieldProductionLocations => 'නිෂ්පාදන ස්ථාන';

  @override
  String get adminMetadataLockFieldBirthLocation => 'උපන් ස්ථානය';

  @override
  String get adminMetadataLockFieldRuntime => 'ධාවන කාලය';

  @override
  String get adminMetadataLockFieldStudios => 'චිත්රාගාර';

  @override
  String get adminMetadataLockFieldTags => 'ටැග්';

  @override
  String get adminMetadataGenres => 'ප්‍රභේද';

  @override
  String get adminMetadataTags => 'ටැග්';

  @override
  String get adminMetadataStudios => 'චිත්රාගාර';

  @override
  String get adminMetadataPeople => 'මිනිස්සු';

  @override
  String get adminMetadataAddGenre => 'ප්‍රභේදය එක් කරන්න';

  @override
  String get adminMetadataAddTag => 'ටැගය එක් කරන්න';

  @override
  String get adminMetadataAddStudio => 'චිත්රාගාරය එකතු කරන්න';

  @override
  String get adminMetadataAddPerson => 'පුද්ගලයා එකතු කරන්න';

  @override
  String get adminMetadataEditPerson => 'පුද්ගලයා සංස්කරණය කරන්න';

  @override
  String get adminMetadataRole => 'භූමිකාව';

  @override
  String get adminMetadataImagePrimary => 'ප්රාථමික';

  @override
  String get adminMetadataImageBackdrop => 'පසුතලය';

  @override
  String get adminMetadataImageLogo => 'ලාංඡනය';

  @override
  String get adminMetadataImageBanner => 'බැනරය';

  @override
  String get adminMetadataImageThumb => 'මහපටැඟිල්ල';

  @override
  String get adminMetadataProvider => 'සපයන්නා';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType රූපය යාවත්කාලීන කරන ලදී';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType රූපය උඩුගත කරන ලදී';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType රූපය මකා දමන ලදී';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'රූපය බාගැනීමට අසමත් විය: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'තෝරාගත් රූපය කියවීමට අසමත් විය';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'රූපය උඩුගත කිරීමට අසමත් විය: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType රූපය මකන්න';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'මෙය අයිතමයෙන් වත්මන් රූපය ඉවත් කරයි.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'රූපය මැකීමට අසමත් විය: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType රූපය තෝරන්න';
  }

  @override
  String get adminMetadataUpload => 'උඩුගත කරන්න';

  @override
  String get adminMetadataUpdate => 'යාවත්කාලීන කරන්න';

  @override
  String get adminMetadataRemoteImage => 'දුරස්ථ රූපය';

  @override
  String get adminPluginsInstalled => 'ස්ථාපනය කර ඇත';

  @override
  String get adminPluginsCatalog => 'නාමාවලිය';

  @override
  String get adminPluginsActive => 'ක්රියාකාරී';

  @override
  String get adminPluginsRestart => 'යළි අරඹන්න';

  @override
  String get adminPluginsRestartRequired => 'නැවත ආරම්භ කළ යුතුයි';

  @override
  String get adminPluginsNoSearchResults =>
      'ඔබගේ සෙවුමට ගැලපෙන ප්ලගීන කිසිවක් නැත';

  @override
  String get adminPluginsNoneInstalled => 'ප්ලගීන ස්ථාපනය කර නැත';

  @override
  String get adminPluginsNoneActive => 'ක්රියාකාරී ප්ලගින නොමැත';

  @override
  String get adminPluginsNoneRequireRestart =>
      'සේවාදායකය නැවත ආරම්භ කිරීමට අවශ්ය ප්ලගින නොමැත';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'යාවත්කාලීනයක් තිබේ: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'යාවත්කාලීන ලබා ගත හැක';

  @override
  String get adminPluginsPendingRemoval =>
      'නැවත ආරම්භ කිරීමෙන් පසු ඉවත් කිරීමට බලාපොරොත්තු වේ';

  @override
  String get adminPluginsChangesPending =>
      'නැවත ආරම්භ කිරීමට බලාපොරොත්තු වන වෙනස්කම්';

  @override
  String get adminPluginsEnable => 'සබල කරන්න';

  @override
  String get adminPluginsDisable => 'අක්රිය කරන්න';

  @override
  String get adminPluginsInstallUpdate => 'යාවත්කාලීන ස්ථාපනය කරන්න';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'යාවත්කාලීනය ස්ථාපනය කරන්න (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'ඔබගේ සෙවුමට ගැලපෙන පැකේජ නොමැත';

  @override
  String get adminPluginsCatalogEmpty => 'පැකේජ නොමැත';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ස්ථාපනය වෙමින් පවතී...';
  }

  @override
  String get adminPluginDetailExperimental => 'පර්යේෂණාත්මක ඒකාබද්ධ කිරීම';

  @override
  String get adminPluginDetailExperimentalContent =>
      'ප්ලගින සැකසුම් ඒකාබද්ධ කිරීම තවමත් පර්යේෂණාත්මක ය. සමහර ක්ෂේත්‍ර හෝ පිරිසැලසුම් තවමත් නිවැරදිව ඉදිරිපත් නොවිය හැක.';

  @override
  String get adminPluginDetailToggle404 =>
      'ප්ලගිනය ටොගල් කිරීමට අසමත් විය. සේවාදායකයට මෙම ප්ලගින අනුවාදය සොයාගත නොහැකි විය. ප්ලගින නැවුම් කිරීමට උත්සාහ කරන්න, ඉන්පසු නැවත උත්සාහ කරන්න.';

  @override
  String get adminPluginDetailToggleDioError =>
      'ප්ලගිනය ටොගල් කිරීමට අසමත් විය. විස්තර සඳහා කරුණාකර සේවාදායක ලොග පරීක්ෂා කරන්න.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name සැකසීම්';
  }

  @override
  String get adminPluginDetailDetails => 'විස්තර';

  @override
  String get adminPluginDetailDeveloper => 'සංවර්ධකයා';

  @override
  String get adminPluginDetailRepository => 'ගබඩාව';

  @override
  String get adminPluginDetailBundled => 'බණ්ඩල් කර ඇත';

  @override
  String get adminPluginDetailEnablePlugin => 'ප්ලගිනය සබල කරන්න';

  @override
  String get adminPluginDetailRestartRequired =>
      'වෙනස්කම් බලාත්මක වීමට සේවාදායකය නැවත ආරම්භ කිරීම අවශ්‍ය වේ.';

  @override
  String get adminPluginDetailRemovalPending =>
      'සේවාදායකය නැවත ආරම්භ කිරීමෙන් පසු මෙම ප්ලගිනය ඉවත් කරනු ලැබේ.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'මෙම ප්ලගිනය වැරදි ලෙස ක්‍රියා කර ඇති අතර නිවැරදිව ක්‍රියා නොකරනු ඇත.';

  @override
  String get adminPluginDetailNotSupported =>
      'මෙම ප්ලගිනය වත්මන් සේවාදායක අනුවාදය මගින් සහය නොදක්වයි.';

  @override
  String get adminPluginDetailSuperseded =>
      'මෙම ප්ලගිනය නව අනුවාදයකින් ආදේශ කර ඇත.';

  @override
  String adminReposLoadFailed(String error) {
    return 'ගබඩා පූරණය කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminReposRemoveTitle => 'ගබඩාව ඉවත් කරන්න';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'ඔබට \"$name\" ඉවත් කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String get adminReposRemove => 'ඉවත් කරන්න';

  @override
  String adminReposSaveFailed(String error) {
    return 'ගබඩා සුරැකීමට අසමත් විය: $error';
  }

  @override
  String get adminReposEmpty => 'කිසිදු ගබඩාවක් වින්‍යාස කර නොමැත';

  @override
  String get adminReposEmptySubtitle =>
      'පවතින ප්ලගීන බ්‍රවුස් කිරීමට ගබඩාවක් එක් කරන්න';

  @override
  String get adminReposUnnamed => '(නම් නොකළ)';

  @override
  String get adminReposEditTitle => 'ගබඩාව සංස්කරණය කරන්න';

  @override
  String get adminReposAddTitle => 'ගබඩාව එක් කරන්න';

  @override
  String get adminReposUrl => 'ගබඩා URL';

  @override
  String get adminReposNameHint => 'උදා. Jellyfin ස්ථාවර';

  @override
  String get adminPluginSettingsInvalidUrl => 'වලංගු නොවන URL';

  @override
  String get adminGeneralSettingsTitle => 'සාමාන්ය සැකසුම්';

  @override
  String get adminGeneralMetadataLanguage => 'කැමති පාරදත්ත භාෂාව';

  @override
  String get adminGeneralMetadataLanguageHint => 'උදා. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'කැමති පාරදත්ත රට';

  @override
  String get adminGeneralMetadataCountryHint => 'උදා. එක්සත් ජනපදය, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'පුස්තකාල ස්කෑන් සමගාමී';

  @override
  String get adminGeneralImageEncodingLimit => 'සමාන්තර රූප කේතන සීමාව';

  @override
  String get adminUnknownError => 'නොදන්නා දෝෂයකි';

  @override
  String get adminBrowse => 'බ්‍රවුස් කරන්න';

  @override
  String get adminCloseBrowser => 'බ්‍රවුසරය වසන්න';

  @override
  String get adminNetworkingTitle => 'ජාලකරණය';

  @override
  String get adminNetworkingRestartWarning =>
      'ජාල සැකසීම් වෙනස් කිරීමට සේවාදායකය නැවත ආරම්භ කිරීම අවශ්‍ය විය හැක.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS සබල කරන්න';

  @override
  String get adminNetworkingAddressHint => 'උදා. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'දන්නා ප්‍රොක්සි';

  @override
  String get adminNetworkingProxyHint => 'උදා. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'සුදු ලැයිස්තුව';

  @override
  String get adminNetworkingBlacklist => 'අසාදු ලේඛනය';

  @override
  String get adminNetworkingAddEntry => 'ඇතුළත් කිරීම එකතු කරන්න';

  @override
  String get adminBrandingTitle => 'වෙළඳ නාමකරණය';

  @override
  String get adminBrandingLoginDisclaimer => 'පිවිසුම් වියාචනය';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'පිවිසුම් පෝරමයට පහළින් HTML දර්ශනය වේ';

  @override
  String get adminBrandingCustomCss => 'අභිරුචි CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'අභිරුචි CSS වෙබ් අතුරු මුහුණතට යොදන ලදී';

  @override
  String get adminBrandingEnableSplash => 'ස්ප්ලෑෂ් තිරය සබල කරන්න';

  @override
  String get adminBrandingSplashUpload => 'රූපය උඩුගත කරන්න';

  @override
  String get adminBrandingSplashUploaded => 'විවෘත තිරය යාවත්කාලීන කරන ලදී';

  @override
  String get adminBrandingSplashUploadFailed =>
      'විවෘත තිරය උඩුගත කිරීමට අසමත් විය';

  @override
  String get adminBrandingSplashDeleted => 'විවෘත තිරය ඉවත් කරන ලදී';

  @override
  String get adminBrandingNoSplash => 'අභිරුචි විවෘත තිරයක් නැත';

  @override
  String get adminPlaybackHwAccel => 'දෘඪාංග ත්වරණය';

  @override
  String get adminPlaybackHwAccelLabel => 'දෘඪාංග ත්වරණය';

  @override
  String get adminPlaybackEnableHwEncoding => 'දෘඪාංග කේතනය සක්රිය කරන්න';

  @override
  String get adminPlaybackQsvDevice => 'QSV උපාංගය';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'වැඩිදියුණු කළ NVDEC විකේතකය සබල කරන්න';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'පද්ධතියේ දේශීය දෘඪාංග විකේතකයට මුල් තැන දෙන්න';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC විකේතනය';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 විකේතනය';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-bit විකේතනය';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit විකේතනය';

  @override
  String get adminPlaybackHwEncodingSection => 'දෘඪාංග කේතනය';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC කේතනයට ඉඩ දෙන්න';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 කේතනයට ඉඩ දෙන්න';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel අඩු-බල H.264 කේතකය සබල කරන්න';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel අඩු-බල HEVC කේතකය සබල කරන්න';

  @override
  String get adminPlaybackToneMapping => 'ටෝන් සිතියම්කරණය';

  @override
  String get adminPlaybackEnableTonemapping => 'ටෝන් සිතියම්කරණය සබල කරන්න';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP ටෝන් සිතියම්කරණය සබල කරන්න';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox ටෝන් සිතියම්කරණය සබල කරන්න';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'ටෝන් සිතියම්කරණ ඇල්ගොරිතමය';

  @override
  String get adminPlaybackTonemappingMode => 'ටෝන් සිතියම්කරණ ප්‍රකාරය';

  @override
  String get adminPlaybackTonemappingRange => 'ටෝන් සිතියම්කරණ පරාසය';

  @override
  String get adminPlaybackTonemappingDesat => 'ටෝන් සිතියම්කරණ අසංතෘප්තිය';

  @override
  String get adminPlaybackTonemappingPeak => 'ටෝන් සිතියම්කරණ උච්චය';

  @override
  String get adminPlaybackTonemappingParam => 'ටෝන් සිතියම්කරණ පරාමිතිය';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP ටෝන් සිතියම්කරණ දීප්තිය';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP ටෝන් සිතියම්කරණ ප්‍රතිවිරෝධය';

  @override
  String get adminPlaybackEncoderPreset => 'කේතක පෙරසැකසුම';

  @override
  String get adminPlaybackH264Crf => 'H.264 කේතන CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) කේතන CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'ඩීඉන්ටර්ලේස් ක්‍රමය';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ඩීඉන්ටර්ලේස් කිරීමේදී රාමු අනුපාතය දෙගුණ කරන්න';

  @override
  String get adminPlaybackAudioSection => 'ශ්‍රව්‍ය';

  @override
  String get adminPlaybackEnableAudioVbr => 'ශ්‍රව්‍ය VBR කේතනය සබල කරන්න';

  @override
  String get adminPlaybackDownmixBoost => 'ශ්‍රව්‍ය ඩවුන්මික්ස් වර්ධනය';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ස්ටීරියෝ ඩවුන්මික්ස් ඇල්ගොරිතමය';

  @override
  String get adminPlaybackMaxMuxingQueue => 'උපරිම මක්සිං පෝලිම් ප්‍රමාණය';

  @override
  String get adminPlaybackAutoOption => 'ස්වයංක්‍රීය';

  @override
  String get adminPlaybackEncoding => 'කේතනය කිරීම';

  @override
  String get adminPlaybackEncodingThreads => 'නූල් කේතනය කිරීම';

  @override
  String get adminPlaybackFallbackFont => 'ෆොල්බැක් අකුරු සබල කරන්න';

  @override
  String get adminPlaybackFallbackFontPath => 'ෆොල්බැක් අකුරු මාර්ගය';

  @override
  String get adminPlaybackStreaming => 'ප්‍රවාහය';

  @override
  String get adminResumeVideo => 'වීඩියෝ';

  @override
  String get adminResumeAudiobooks => 'ශ්රව්ය පොත්';

  @override
  String get adminStreamingBitrateLimit =>
      'දුරස්ථ සේවාදායක බිටු අනුපාතය සීමාව (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'අසීමිත සඳහා හිස් හෝ 0 තබන්න';

  @override
  String get adminTrickplayHwAccel => 'දෘඪාංග ත්වරණය සබල කරන්න';

  @override
  String get adminTrickplayHwEncoding => 'දෘඪාංග කේතනය සක්රිය කරන්න';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'යතුරු රාමු පමණක් නිස්සාරණය සබල කරන්න';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'වේගවත් නමුත් අඩු නිරවද්‍යතාවයක්';

  @override
  String get adminTrickplayNonBlocking => 'අවහිර නොකිරීම';

  @override
  String get adminTrickplayBlocking => 'අවහිර කිරීම';

  @override
  String get adminTrickplayPriorityHigh => 'ඉහළ';

  @override
  String get adminTrickplayPriorityAboveNormal => 'සාමාන්‍යයට ඉහළින්';

  @override
  String get adminTrickplayPriorityNormal => 'සාමාන්යයි';

  @override
  String get adminTrickplayPriorityBelowNormal => 'සාමාන්‍යයට පහළින්';

  @override
  String get adminTrickplayPriorityIdle => 'නිෂ්ක්‍රීයයි';

  @override
  String get adminTrickplayImageSettings => 'රූප සැකසුම්';

  @override
  String get adminTrickplayInterval => 'අන්තරය (මිලි)';

  @override
  String get adminTrickplayIntervalSubtitle => 'රාමු අල්ලා ගැනීමට කොපමණ වාරයක්';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'කොමාවෙන් වෙන් වූ පික්සල් පළල (උදා. 320)';

  @override
  String get adminTrickplayQuality => 'ගුණාත්මකභාවය';

  @override
  String get adminTrickplayQScale => 'තත්ත්ව පරිමාණය';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'අඩු අගයන් = වඩා හොඳ ගුණාත්මක, විශාල ගොනු';

  @override
  String get adminTrickplayJpegQuality => 'JPEG ගුණාත්මකභාවය';

  @override
  String get adminTrickplayProcessing => 'සැකසීම';

  @override
  String get adminTasksEmpty => 'කාලසටහන්ගත කාර්ය කිසිවක් හමු නොවීය';

  @override
  String get adminTasksNoFilterMatch => 'වත්මන් පෙරහනට කිසිදු කාර්යයක් නොගැලපේ';

  @override
  String get adminTaskCancelling => 'අවලංගු කරමින්...';

  @override
  String get adminTaskRunning => 'දුවමින්...';

  @override
  String get adminTaskNeverRun => 'කවදාවත් දුවන්න එපා';

  @override
  String get adminTaskStop => 'නවත්වන්න';

  @override
  String get adminRunningTasks => 'ධාවනය වන කාර්ය';

  @override
  String get adminTaskRun => 'දුවන්න';

  @override
  String get adminTaskDetailLastExecution => 'අවසාන ක්රියාත්මක කිරීම';

  @override
  String get adminTaskDetailStarted => 'පටන් ගත්තා';

  @override
  String get adminTaskDetailEnded => 'අවසන්';

  @override
  String get adminTaskDetailDuration => 'කාලසීමාව';

  @override
  String get adminTaskDetailErrorLabel => 'දෝෂය:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'දිනපතා $timeට';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'සෑම $dayම $timeට';
  }

  @override
  String get adminTaskTriggerStartup => 'යෙදුම් ආරම්භයේදී';

  @override
  String get adminTaskTriggerTypeDaily => 'දිනපතා';

  @override
  String get adminTaskTriggerTypeWeekly => 'සතිපතා';

  @override
  String get adminTaskTriggerTypeInterval => 'පරතරයක් මත';

  @override
  String get adminTaskTriggerIntervalLabel => 'අන්තරය';

  @override
  String get adminTaskTriggerEveryHour => 'සෑම පැයකටම';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පැය $count',
      one: 'පැය 1',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'කාලය';

  @override
  String get adminActivityJustNow => 'මේ දැන්';

  @override
  String get adminActivityLastHour => 'පසුගිය පැය';

  @override
  String get adminActivityToday => 'අද';

  @override
  String get adminActivityYesterday => 'ඊයේ';

  @override
  String get adminActivityOlder => 'වැඩිහිටි';

  @override
  String adminActivityDaysAgo(int days) {
    return 'දින $daysකට පෙර';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'පැය $hoursකට පෙර';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'මිනි. $minutesකට පෙර';
  }

  @override
  String get adminActivityNow => 'දැන්';

  @override
  String adminActivityMinutesShort(int minutes) {
    return 'මිනි. $minutes';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return 'පැය $hours';
  }

  @override
  String adminActivityDaysShort(int days) {
    return 'දින $days';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'ගමන් පෙරදැක්ම සිඟිති රූ සඳහා Trickplay රූප ජනනය වින්‍යාස කරන්න.';

  @override
  String get adminNetworkingPublicHttpsPort => 'පොදු HTTPS වරාය';

  @override
  String get adminNetworkingBaseUrl => 'මූලික URL';

  @override
  String get adminNetworkingBaseUrlHint => 'උදා. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'පොදු HTTP තොට';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS අවශ්‍යයි';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'සියලු දුරස්ථ ඉල්ලීම් HTTPS වෙත හරවා යවන්න. සේවාදායකයට වලංගු සහතිකයක් නොමැති නම් බලපෑමක් නැත.';

  @override
  String get adminNetworkingCertPassword => 'සහතික මුරපදය';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 සබල කරන්න';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 සබල කරන්න';

  @override
  String get adminNetworkingLocalSubnets => 'LAN ජාල';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'දුරස්ථ IP පෙරහන';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API උපාංගය';

  @override
  String get adminPlaybackAutomatic => '0 = ස්වයංක්‍රීය';

  @override
  String get adminPlaybackTranscodeTempPath => 'ට්‍රාන්ස්කෝඩින් temp path';

  @override
  String get adminPlaybackSegmentDeletion => 'කොටස මකා දැමීමට ඉඩ දෙන්න';

  @override
  String get adminPlaybackSegmentKeep => 'කොටස තබා ගන්න (තත්පර)';

  @override
  String get adminPlaybackThrottleBuffering => 'බෆරින් සීමා කරන්න';

  @override
  String get adminPlaybackThrottleDelay => 'සීමා ප්‍රමාදය (තත්පර)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'ක්ෂණිකව උපසිරැසි උපුටා ගැනීමට ඉඩ දෙන්න';

  @override
  String get adminResumeMinPct => 'අවම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminResumeMinPctSubtitle =>
      'ප්‍රගතිය සුරැකීමට මෙම ප්‍රතිශතය ඉක්මවා අන්තර්ගතය වාදනය කළ යුතුය';

  @override
  String get adminResumeMaxPct => 'උපරිම නැවත ආරම්භ කිරීමේ ප්‍රතිශතය';

  @override
  String get adminResumeMaxPctSubtitle =>
      'මෙම ප්‍රතිශතයෙන් පසුව අන්තර්ගතය සම්පුර්ණයෙන්ම වාදනය වූ බව සැලකේ';

  @override
  String get adminResumeMinDuration => 'අවම නැවත ආරම්භ කිරීමේ කාලය (තත්පර)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'මීට වඩා කෙටි අයිතම නැවත ආරම්භ කළ නොහැක';

  @override
  String get adminTrickplayScanBehavior => 'හැසිරීම පරිලෝකනය කරන්න';

  @override
  String get adminTrickplayProcessPriority => 'ක්‍රියාවලි ප්‍රමුඛතාවය';

  @override
  String get adminTrickplayTileWidth => 'ටයිල් පළල';

  @override
  String get adminTrickplayTileHeight => 'ටයිල් උස';

  @override
  String get adminTrickplayProcessThreads => 'ක්‍රියාවලි නූල්';

  @override
  String get adminTrickplayWidthResolutions => 'පළල විභේදන';

  @override
  String get adminMetadataDefault => 'පෙරනිමිය';

  @override
  String get adminMetadataContentTypeUpdated =>
      'අන්තර්ගත වර්ගය යාවත්කාලීන කරන ලදී';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'අන්තර්ගත වර්ගය යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'මන්දගාමී ප්‍රතිචාර සීමාව (මිලි)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'මන්දගාමී ප්‍රතිචාර අනතුරු ඇඟවීම් සබල කරන්න';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect සබල කරන්න';

  @override
  String get adminGeneralSectionServer => 'සේවාදායකය';

  @override
  String get adminGeneralSectionMetadata => 'පාරදත්ත';

  @override
  String get adminGeneralSectionPaths => 'මාර්ග';

  @override
  String get adminGeneralSectionPerformance => 'කාර්යසාධනය';

  @override
  String get adminGeneralCachePath => 'හැඹිලි මාර්ගය';

  @override
  String get adminGeneralMetadataPath => 'පාරදත්ත මාර්ගය';

  @override
  String get adminGeneralServerName => 'සේවාදායකයේ නම';

  @override
  String get adminGeneralDisplayLanguage => 'කැමති සංදර්ශන භාෂාව';

  @override
  String get adminSettingsLoadFailed => 'සැකසීම් පූරණය කිරීමට අසමත් විය';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'සිතියම්කරණ යාවත්කාලීන කිරීමට අසමත් විය: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'කාල සීමාව: $duration';
  }

  @override
  String get folders => 'ෆෝල්ඩර';

  @override
  String get libraries => 'පුස්තකාල';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay අබල කර ඇත';

  @override
  String get syncPlayDisabledMessage =>
      'සමමුහුර්ත කළ පසුධාවනය භාවිත කිරීමට සැකසීම් තුළ SyncPlay සබල කරන්න.';

  @override
  String get syncPlayServerUnsupportedTitle => 'සේවාදායකය සහාය නොදක්වයි';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay සඳහා Jellyfin සේවාදායකයක් අවශ්‍ය වේ. වත්මන් සේවාදායකය එයට සහාය නොදක්වයි.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay සමූහය';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay කණ්ඩායම';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# සහභාගිවන්නන්',
      one: '# සහභාගිවන්නා',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'බලා සිටීම නොසලකා හරින්න';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'මෙම උපාංගය බෆරවන අතරතුර සමූහය රඳවා නොගන්න';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'මන්දගාමී සාමාජිකයින් බලා නොසිට දේශීයව ඉදිරියට යන්න';

  @override
  String get syncPlayRepeat => 'නැවත නැවත කරන්න';

  @override
  String get syncPlayRepeatSubtitle =>
      'එක් අයිතමයක් හෝ සම්පූර්ණ පෝලිම නැවත වාදනය කරන්න';

  @override
  String get syncPlayRepeatOne => 'එකක්';

  @override
  String get syncPlayShuffleSubtitle =>
      'පෝලිම පිළිවෙළට හෝ අහඹු ලෙස වාදනය කරන්න';

  @override
  String get syncPlayShuffleModeShuffled => 'කලවම් කළා';

  @override
  String get syncPlayShuffleModeSorted => 'වර්ග කර ඇත';

  @override
  String get syncPlayParticipantYou => 'ඔබ';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'තවම පෝලිමේ කිසිවක් නැත';

  @override
  String get syncPlayOthersCanJoinHint =>
      'මෙම කණ්ඩායම පවතින තාක් අන් අයට ඔවුන්ගේ SyncPlay තිරයෙන් එක් විය හැක.';

  @override
  String get syncPlaySyncCurrentQueue => 'වත්මන් පසුධාවන පෝලිම සමමුහුර්ත කරන්න';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'සමූහ පෝලිම දේශීයව ක්‍රීඩා කරන දේ සමඟ ප්‍රතිස්ථාපනය කරන්න';

  @override
  String get syncPlayLeaveGroup => 'කණ්ඩායම හැර යන්න';

  @override
  String get syncPlayGroupQueue => 'කණ්ඩායම් පෝලිම';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'අයිතමය $index';
  }

  @override
  String get syncPlayPlayNow => 'දැන් සෙල්ලම් කරන්න';

  @override
  String get syncPlayCreateNewGroup => 'නව කණ්ඩායමක් සාදන්න';

  @override
  String get syncPlayCreateGroupSubtitle => 'සම්බන්ධ වන සැම සමඟ එක්ව නරඹන්න';

  @override
  String get syncPlayGroupName => 'කණ්ඩායමේ නම';

  @override
  String get syncPlayDefaultGroupName => 'මගේ SyncPlay සමූහය';

  @override
  String get syncPlayCreateGroup => 'කණ්ඩායමක් සාදන්න';

  @override
  String get syncPlayAvailableGroups => 'පවතින කණ්ඩායම්';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'පවතින කණ්ඩායම් · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'කණ්ඩායම් නොමැත';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'වෙනත් අය මෙම සේවාදායකයේ නිර්මාණය කරන කණ්ඩායම් මෙහි පෙන්වනු ඇත.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay කණ්ඩායමට සම්බන්ධ වන්නද?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay කණ්ඩායමකට සම්බන්ධ වීමෙන් ඔබේ වත්මන් පසුධාවන පෝලිම ප්‍රතිස්ථාපනය කළ හැක. දිගටම කරගෙන යන්නද?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'කණ්ඩායමකට සම්බන්ධ වීමෙන් ඔබේ වත්මන් පසුධාවන පෝලිම ප්රතිස්ථාපනය විය හැක.';

  @override
  String get syncPlayJoin => 'එක්වන්න';

  @override
  String get syncPlayStateIdle => 'නිෂ්ක්‍රීයයි';

  @override
  String get syncPlayStateWaiting => 'බලාගෙන ඉන්නවා';

  @override
  String get syncPlayStatePaused => 'විරාම කළා';

  @override
  String get syncPlayStatePlaying => 'සෙල්ලම් කරනවා';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay කණ්ඩායමට එක් විය';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay කණ්ඩායමෙන් ඉවත් විය';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay ප්‍රවේශය ප්‍රතික්ෂේප විය';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ඔබට මෙම SyncPlay සමූහයේ ඇති අයිතම එකකට හෝ වැඩි ගණනකට ප්‍රවේශය නොමැත. පුස්තකාල අවසර සත්‍යාපනය කිරීමට හෝ වෙනත් පෝලිමක් තෝරා ගැනීමට කණ්ඩායම් හිමිකරුගෙන් ඉල්ලා සිටින්න.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName වෙත ධාවනය සමමුහුර්ත කරමින්';
  }

  @override
  String get voiceSearchUnavailable => 'හඬ සෙවීම නොමැත.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play අසාර්ථක විය';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'මෙම Dolby Vision ප්‍රවාහය සඳහා සෘජු ක්‍රීඩාව ආරම්භ කිරීමට අසමත් විය. සේවාදායක ට්‍රාන්ස්කෝඩ් භාවිතයෙන් නැවත උත්සාහ කරන්නද?';

  @override
  String get retryWithTranscode => 'ට්‍රාන්ස්කෝඩ් සමඟ නැවත උත්සාහ කරන්න';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision සඳහා සහය නොදක්වයි';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'මෙම උපාංගයට Dolby Vision අන්තර්ගතය කෙලින්ම විකේතනය කළ නොහැක. HDR10 පසුබැසීම භාවිතා කරන්න හෝ සේවාදායක ට්‍රාන්ස්කෝඩින් ඉල්ලන්න.';

  @override
  String get rememberMyChoice => 'මගේ තේරීම මතක තබා ගන්න';

  @override
  String get playHdr10Fallback => 'HDR10 පසුබැසීම වාදනය කරන්න';

  @override
  String get requestTranscode => 'ට්‍රාන්ස්කෝඩ් ඉල්ලන්න';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පේළි # ක් සොයාගන්නා ලදී',
      one: 'පේළි # ක් සොයාගන්නා ලදී',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'සියල්ල බලන්න';

  @override
  String get noItems => 'අයිතම නැත';

  @override
  String get switchUser => 'පරිශීලක මාරු කරන්න';

  @override
  String get remoteControl => 'දුරස්ථ පාලකය';

  @override
  String get mediaBarLoading => 'මාධ්‍ය තීරුව පූරණය වෙමින්...';

  @override
  String get mediaBarError => 'මාධ්‍ය තීරුව පූරණය කිරීමට අසමත් විය';

  @override
  String get offlineServerUnavailable =>
      'අන්තර්ජාලයට සම්බන්ධ වී ඇත, නමුත් වත්මන් සේවාදායකය නොමැත.';

  @override
  String get offlineNoInternet => 'ඔබ නොබැඳිය. බාගත කළ අන්තර්ගතය පමණක් තිබේ.';

  @override
  String get offlineFileNotAvailable => 'ගොනුව නොමැත';

  @override
  String get offlineSwitchServer => 'සේවාදායකය මාරු කරන්න';

  @override
  String get offlineSavedMedia => 'සුරැකි මාධ්‍ය';

  @override
  String get offlineBannerTitle => 'ඔබ නොබැඳියි';

  @override
  String get offlineBannerSubtitle => 'ඔබේ බාගැනීම් පෙන්වමින්';

  @override
  String get serverUnreachableBannerTitle => 'ඔබේ සේවාදායකයට ළඟා විය නොහැක';

  @override
  String get serverUnreachableBannerSubtitle =>
      'එය නැවත එනතුරු බාගැනීම්වලින් වාදනය කරමින්';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'දුරස්ථ නැවත ධාවනය';

  @override
  String castControlFailed(String error) {
    return 'කාස්ට් පාලනය අසාර්ථක විය: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind පාලන';
  }

  @override
  String get castDeviceVolume => 'උපාංග පරිමාව';

  @override
  String get castVolumeUnavailable => 'ලබා ගත නොහැක';

  @override
  String castStopKind(String kind) {
    return '$kind නවත්වන්න';
  }

  @override
  String get audioLabel => 'ශ්රව්ය උපකරණ';

  @override
  String get subtitlesLabel => 'උපසිරැසි';

  @override
  String get pinConfirmTitle => 'PIN තහවුරු කරන්න';

  @override
  String get pinSetTitle => 'PIN සකසන්න';

  @override
  String get pinEnterTitle => 'PIN ඇතුලත් කරන්න';

  @override
  String get pinReenterToConfirm =>
      'තහවුරු කිරීමට ඔබගේ PIN අංකය නැවත ඇතුල් කරන්න';

  @override
  String pinEnterNDigit(int length) {
    return 'අංක $lengthක PIN එකක් ඇතුළත් කරන්න';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'ඔබේ අංක $lengthක PIN එක ඇතුළත් කරන්න';
  }

  @override
  String get kidsMode => 'ළමා ප්රකාරය';

  @override
  String get kidsModeSubtitle => 'යෙදුම සරල කර PIN කේතයකින් පිටවීම අගුළු දමන්න';

  @override
  String get kidsModeExit => 'ළමා ප්රකාරයෙන් ඉවත් වන්න';

  @override
  String get kidsModeExitSubtitle =>
      'සම්පූර්ණ යෙදුම නැවත ලබාගැනීමට ඔබේ PIN අංකය ඇතුළත් කරන්න';

  @override
  String get kidsModeNoPin =>
      'මෙම උපාංගයේ ළමා ප්රකාර PIN අංකයක් නැති නිසා ළමා ප්රකාරය දිගටම ක්රියාත්මකව පවතී. යෙදුමේ දත්ත මකා දැමීමෙන් එය අක්රිය වේ.';

  @override
  String get kidsShowsTitle => 'මගේ කතා මාලා';

  @override
  String get kidsShowsSayIt => 'කියන්න';

  @override
  String get kidsShowsSpellIt => 'අකුරු කරන්න';

  @override
  String get kidsShowsEmpty => 'තවම කතා මාලා නැහැ';

  @override
  String get kidsSpellPickLetter => 'අකුරක් තෝරන්න';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” නමින් කිසිවක් නැහැ';
  }

  @override
  String get kidsSpellTryAnother =>
      'වෙන අකුරක් උත්සාහ කරන්න, නැත්නම් මේවායින් එකක් තෝරන්න';

  @override
  String get kidsMoviesTitle => 'මගේ චිත්රපට';

  @override
  String get kidsMoviesEmpty => 'මෙහි තවම චිත්රපට නැහැ';

  @override
  String get kidsGamesTitle => 'මගේ ක්රීඩා';

  @override
  String get kidsGamesEmpty => 'මෙහි තවම ක්රීඩා නැහැ';

  @override
  String kidsHomeGreeting(String name) {
    return 'හායි, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names ගෙන් අහන්න';
  }

  @override
  String get kidsModeAskSubtitle =>
      'ළමා ප්රකාරය අක්රිය කිරීමට ඔවුන්ට පණිවිඩයක් යවයි';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first හෝ $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names පිළිතුරු දෙන තුරු රැඳී සිටිමින්';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title ඔව් කිව්වා';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title දැන් බැහැ කිව්වා';
  }

  @override
  String get kidsModeAskEnded =>
      'කවුරුත් පිළිතුරු දුන්නේ නැහැ. පසුව නැවත අහන්න පුළුවන්.';

  @override
  String get kidsModeAskFailed => 'පණිවිඩය යවන්න බැරි වුණා. නැවත උත්සාහ කරන්න.';

  @override
  String kidsAskTitle(String name) {
    return '$name හට ළමා මාදිලියෙන් ඉවත් වීමට අවශ්යයි';
  }

  @override
  String kidsAskBody(String name) {
    return 'අනුමත කළහොත් $name භාවිත කරන උපාංගයේ ළමා මාදිලිය අක්රිය වේ.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name සඳහා ළමා මාදිලිය අක්රිය වෙමින් පවතී';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name සඳහා ළමා මාදිලිය දිගටම සක්රියව පවතී';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title දැනටමත් පිළිතුරු දී ඇත';
  }

  @override
  String get kidsAskGone => 'මෙම ඉල්ලීම අවසන් වී ඇත';

  @override
  String get kidsAskInKidsMode =>
      'මෙම උපාංගය ළමා මාදිලියේ ඇති බැවින්, වැඩිහිටියෙකු තමන්ගේම උපාංගයෙන් පිළිතුරු දිය යුතුය.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name වෙත මාරු වීමට ළමා මාදිලියේ PIN අංකය ඇතුළත් කරන්න';
  }

  @override
  String get kidsPlayerWords => 'තිරයේ වචන';

  @override
  String get kidsPlayerAlmostDone => 'තව ටිකයි!';

  @override
  String get pinIncorrect => 'වැරදි PIN අංකය';

  @override
  String pinTryAgainIn(String wait) {
    return 'උත්සාහයන් ගණන වැඩියි. $wait කින් නැවත උත්සාහ කරන්න.';
  }

  @override
  String get pinMismatch => 'PIN නොගැලපේ';

  @override
  String get pinForgot => 'PIN අමතකද?';

  @override
  String get pinClear => 'හිස් කරන්න';

  @override
  String get pinBackspace => 'පසුඉඩ';

  @override
  String get quickConnectAuthorized => 'Quick Connect ඉල්ලීම අනුමත කරන ලදී.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect කේතය වලංගු නැත හෝ කල් ඉකුත් වී ඇත.';

  @override
  String get quickConnectNotSupported =>
      'මෙම සේවාදායකයේ Quick Connect සඳහා සහය නොදක්වයි.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect කේතය අනුමත කිරීමට අසමත් විය.';

  @override
  String get quickConnectDisabled => 'මෙම සේවාදායකයේ Quick Connect අබල කර ඇත.';

  @override
  String get quickConnectForbidden =>
      'ඔබේ ගිණුමට මෙම Quick Connect ඉල්ලීම අනුමත කළ නොහැක.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect කේතය හමු නොවීය. නව කේතයක් උත්සාහ කරන්න.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect අසාර්ථක විය: $message';
  }

  @override
  String get quickConnectEnterCode => 'කේතය ඇතුලත් කරන්න';

  @override
  String get quickConnectAuthorize => 'අවසර දෙන්න';

  @override
  String remoteCommandFailed(String error) {
    return 'විධානය අසාර්ථක විය: $error';
  }

  @override
  String get remoteControlTitle => 'දුරස්ථ පාලකය';

  @override
  String get remoteFailedToLoadSessions => 'සැසි පූරණය කිරීමට අසමත් විය';

  @override
  String get remoteNoSessions => 'පාලනය කළ හැකි සැසි නැත';

  @override
  String get remoteStartPlayback => 'වෙනත් උපාංගයක නැවත ධාවනය ආරම්භ කරන්න';

  @override
  String get unknownUser => 'නොදන්නා';

  @override
  String get unknownItem => 'නොදන්නා';

  @override
  String get remoteNothingPlaying => 'මෙම සැසියේ කිසිවක් වාදනය නොවේ';

  @override
  String get castingStarted => 'තෝරාගත් උපාංගය මත විකාශනය ආරම්භ විය';

  @override
  String castingFailed(String error) {
    return 'කාස්ට් කිරීම ආරම්භ කිරීමට අසමත් විය: $error';
  }

  @override
  String get noRemoteDevices => 'දුරස්ථ ධාවන උපාංග නොමැත.';

  @override
  String get noRemoteDevicesIos =>
      'දුරස්ථ ධාවන උපාංග නොමැත.\n\niOS මත, AirPlay ඉලක්ක සිමියුලේටරය තුළ නොතිබිය හැකිය.';

  @override
  String get trackActionPlayNext => 'ඊළඟට සෙල්ලම් කරන්න';

  @override
  String get trackActionViewDetails => 'විස්තර බලන්න';

  @override
  String get trackActionAddToQueue => 'පෝලිමට එකතු කරන්න';

  @override
  String get trackActionAddToPlaylist => 'ධාවන ලැයිස්තුවට එක් කරන්න';

  @override
  String get trackActionCancelDownload => 'බාගත කිරීම අවලංගු කරන්න';

  @override
  String get trackActionDeleteFromPlaylist => 'ධාවන ලැයිස්තුවෙන් මකන්න';

  @override
  String get trackActionMoveUp => 'ඉහළට ගෙන යන්න';

  @override
  String get trackActionMoveDown => 'පහළට ගමන් කරන්න';

  @override
  String get trackActionRemoveFromFavorites => 'ප්‍රියතමයන් වෙතින් ඉවත් කරන්න';

  @override
  String get trackActionAddToFavorites => 'ප්‍රියතමයන් වෙත එක් කරන්න';

  @override
  String get trackActionGoToAlbum => 'ඇල්බමය වෙත යන්න';

  @override
  String get trackActionGoToArtist => 'කලාකරු වෙත යන්න';

  @override
  String trackActionDownloading(String name) {
    return '$name බාගත වෙමින්...';
  }

  @override
  String get trackActionDeletedFile => 'බාගත කළ ගොනුව මකා දමන ලදී';

  @override
  String get trackActionDeleteFileFailed => 'බාගත කළ ගොනුව මැකීමට නොහැකි විය';

  @override
  String get shuffleBy => 'කලවම් කරන්න';

  @override
  String get shuffleLibrary => 'පුස්තකාලය';

  @override
  String get shuffleGenre => 'ප්‍රභේදය';

  @override
  String get posterDisplayTitle => 'ප්රදර්ශනය කරන්න';

  @override
  String get posterImageType => 'රූප වර්ගය';

  @override
  String get imageTypePoster => 'පෝස්ටර්';

  @override
  String get imageTypeThumbnail => 'සිඟිති රුව';

  @override
  String get imageTypeBanner => 'බැනරය';

  @override
  String get playlistAddFailed => 'ධාවන ලැයිස්තුවට එක් කිරීමට අසමත් විය';

  @override
  String get playlistCreateFailed => 'ධාවන ලැයිස්තුව සෑදීමට අසමත් විය';

  @override
  String get playlistNew => 'නව ධාවන ලැයිස්තුව';

  @override
  String get playlistCreate => 'නිර්මාණය කරන්න';

  @override
  String get playlistCreateNew => 'නව ධාවන ලැයිස්තුවක් සාදන්න';

  @override
  String get playlistNoneFound => 'ධාවන ලැයිස්තු හමු නොවීය';

  @override
  String get addToPlaylist => 'ධාවන ලැයිස්තුවට එක් කරන්න';

  @override
  String get removeFromPlaylist => 'ධාවන ලැයිස්තුවෙන් ඉවත් කරන්න';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist වෙතින් $item ඉවත් කරන්නද?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'ධාවන ලැයිස්තුවෙන් ඉවත් කිරීම අසාර්ථක විය';

  @override
  String get lyricsNotAvailable => 'ගී පද නොමැත';

  @override
  String get upNext => 'ඊළඟට';

  @override
  String get playNext => 'ඊළඟට සෙල්ලම් කරන්න';

  @override
  String get stillWatchingContent => 'පසුධාවනය විරාම කර ඇත. ඔබ තවමත් බලනවාද?';

  @override
  String get stillWatchingStop => 'නවත්වන්න';

  @override
  String get stillWatchingContinue => 'දිගටම කරගෙන යන්න';

  @override
  String skipSegment(String segment) {
    return '$segment මඟහරින්න';
  }

  @override
  String get liveTv => 'සජීවී රූපවාහිනිය';

  @override
  String get continueWatchingAndNextUp => 'නැරඹීම දිගටම කරගෙන යන්න සහ ඊළඟට';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'බාගත වෙමින් $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName බාගත වෙමින්';
  }

  @override
  String get nextEpisode => 'ඊළඟ කථාංගය';

  @override
  String get moreFromThisSeason => 'මෙම වාරයේ තවත්';

  @override
  String get playerTooltipPlaybackSpeed => 'නැවත ධාවනය වේගය';

  @override
  String get playerTooltipCastControls => 'වාත්තු පාලන';

  @override
  String get playerTooltipPlaybackQuality => 'බිට්රේට්';

  @override
  String get playerTooltipEnterFullscreen => 'සම්පූර්ණ තිරයට ඇතුළු වන්න';

  @override
  String get playerTooltipExitFullscreen => 'සම්පූර්ණ තිරයෙන් පිටවන්න';

  @override
  String get playerTooltipFloatOnTop => 'උඩින් පාවෙන්න';

  @override
  String get playerTooltipExitFloatOnTop => 'උඩින් float අක්‍රිය කරන්න';

  @override
  String get playerTooltipPictureInPicture => 'රූපය තුළ රූපය';

  @override
  String get playerTooltipExitPictureInPicture => 'රූපය තුළ රූපයෙන් ඉවත් වන්න';

  @override
  String get playerPlayingInPictureInPicture =>
      'රූපය තුළ රූපය ආකාරයෙන් වාදනය වෙමින් පවතී';

  @override
  String get playerTooltipLockLandscape => 'භූ දර්ශනය අගුළු දමන්න';

  @override
  String get playerTooltipUnlockOrientation => 'භ්රමණයට ඉඩ දෙන්න';

  @override
  String get playerTooltipPrevious => 'පෙර';

  @override
  String get playerTooltipSeekBack => 'ආපසු සොයන්න';

  @override
  String get playerTooltipSeekForward => 'ඉදිරියට සොයන්න';

  @override
  String get playerTooltipMinimize => 'වාදකය කුඩා කරන්න';

  @override
  String get miniPlayerOpenPlayer => 'වාදකය විවෘත කරන්න';

  @override
  String get contextMenuMarkWatched => 'නැරඹූ ලෙස ලකුණු කරන්න';

  @override
  String get contextMenuMarkUnwatched => 'නොබැලු ලෙස ලකුණු කරන්න';

  @override
  String get contextMenuAddToFavorites => 'ප්‍රියතමයන් වෙත එක් කරන්න';

  @override
  String get contextMenuRemoveFromFavorites => 'ප්‍රියතමයන් වෙතින් ඉවත් කරන්න';

  @override
  String get contextMenuGoToSeason => 'වාරය වෙත යන්න';

  @override
  String get contextMenuGoToSeries => 'මාලාව වෙත යන්න';

  @override
  String get contextMenuHideFromContinueWatching =>
      'නැරඹීම දිගටම කරන්නෙන් සඟවන්න';

  @override
  String get contextMenuHideFromNextUp => 'ඊළඟට කින් සඟවන්න';

  @override
  String get contextMenuAddToCollection => 'එකතුවට එක් කරන්න';

  @override
  String get contextMenuRemoveFromCollection => 'එකතුවෙන් ඉවත් කරන්න';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$collection එකතුවෙන් $item ඉවත් කරන්නද? එය ඔබේ පුස්තකාලයේ රැඳී පවතී.';
  }

  @override
  String get removeFromCollectionFailed => 'එකතුවෙන් ඉවත් කිරීම අසාර්ථක විය';

  @override
  String get settingsAdministrationSubtitle =>
      'සේවාදායක පරිපාලන පැනලය වෙත පිවිසෙන්න';

  @override
  String get settingsDynamicContent => 'ගතික අන්තර්ගතය';

  @override
  String get settingsDynamicContentSubtitle => 'මාධ්‍ය තීරුව සහ දෘශ්‍ය ආවරණ';

  @override
  String get settingsAboutSubtitle => 'යෙදුම් අනුවාදය, නීතිමය තොරතුරු සහ ණය';

  @override
  String get settingsSortServersBy => 'සේවාදායකයන් අනුව වර්ග කරන්න';

  @override
  String get settingsLastUsed => 'අවසන් වරට භාවිතා කරන ලදී';

  @override
  String get settingsAlphabetical => 'අකාරාදී';

  @override
  String get settingsAllowSelfSignedCerts =>
      'ස්වයං-අත්සන් කළ සහතිකවලට ඉඩ දෙන්න';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'ස්වයං-අත්සන් කළ හෝ පෞද්ගලික-CA TLS සහතික භාවිත කරන සේවාදායක විශ්වාස කරන්න. ඔබ පාලනය කරන සේවාදායක සඳහා පමණක් සබල කරන්න. මෙය සියලු සම්බන්ධතා සඳහා සහතික වලංගුකරණය අබල කරයි.';

  @override
  String get untrustedServerCertificate =>
      'මෙම සේවාදායකයේ සහතිකය විශ්වාසදායක නොවේ. මෙය ඔබගේම සේවාදායකයක් නම් සහ ස්වයං-අත්සන් කළ හෝ පෞද්ගලික සහතිකයක් භාවිත කරන්නේ නම්, ඔබට එයට මෙහිදී ඉඩ දිය හැක.';

  @override
  String get clientCertTitle => 'සේවාලාභී සහතිකය';

  @override
  String clientCertHost(String host) {
    return '$host සඳහා සහතිකය';
  }

  @override
  String get clientCertChooseFile => 'ගොනුව තෝරන්න';

  @override
  String get clientCertPassword => 'සහතික මුරපදය';

  @override
  String get clientCertStartUpload => 'දුරකථනයෙන් එවන්න';

  @override
  String get clientCertUploadHint =>
      'මෙම කේතය ඔබගේ දුරකථනයෙන් ස්කෑන් කරන්න, නැතහොත් එහි බ්රවුසරයේ ලිපිනය විවෘත කර ගොනුව තෝරා එහි මුරපදය ඇතුළත් කරන්න.';

  @override
  String get clientCertStopUpload => 'රැඳී සිටීම නවත්වන්න';

  @override
  String get clientCertNoFileData =>
      'ගොනුව කියවීමට නොහැකි විය. නැවත උත්සාහ කරන්න.';

  @override
  String get clientCertPickFailed => 'ගොනු තෝරකය විවෘත කිරීමට නොහැකි විය.';

  @override
  String get clientCertUploadFailed =>
      'උඩුගත කිරීමේ පිටුව ආරම්භ කිරීමට නොහැකි විය. නැවත උත්සාහ කරන්න.';

  @override
  String get clientCertNoSecureStorage =>
      'මෙම උපාංගයේ ආරක්ෂිත ගබඩාවක් නොමැති බැවින් සහතිකය සුරැකිය නොහැක. Linux මත libsecret ස්ථාපනය කර නැවත උත්සාහ කරන්න.';

  @override
  String get clientCertDecodeFailed =>
      'එම ගොනුව සහතිකයක් ලෙස කියවීමට නොහැකි විය. එය .p12 හෝ .pfx ගොනුවක් බව තහවුරු කර ගන්න.';

  @override
  String get clientCertWrongPassword =>
      'එම මුරපදයෙන් මෙම සහතිකය අගුළු ඇරිය නොහැක.';

  @override
  String get clientCertRequired =>
      'මෙම සේවාදායකයට සේවාලාභී සහතිකයක් (mTLS) අවශ්යයි. ඉදිරියට යාමට මෙම සත්කාරකය සඳහා එකක් එක් කරන්න.';

  @override
  String clientCertExpired(String date) {
    return 'මෙම සේවාදායකය සඳහා වූ සහතිකය $date දින කල් ඉකුත් විය. ඉදිරියට යාමට එය ප්රතිස්ථාපනය කරන්න.';
  }

  @override
  String get clientCertAddButton => 'සේවාලාභී සහතිකය එක් කරන්න';

  @override
  String get settingsClientCertificates => 'සේවාලාභී සහතික';

  @override
  String get settingsClientCertificatesSubtitle =>
      'සහතිකයක් අවශ්ය සේවාදායකයන් වෙත මෙම යෙදුම ඉදිරිපත් කරන සහතික (mTLS)';

  @override
  String get clientCertSubject => 'විෂයය';

  @override
  String clientCertExpires(String date) {
    return '$date දින කල් ඉකුත් වේ';
  }

  @override
  String get clientCertReplace => 'ප්රතිස්ථාපනය කරන්න';

  @override
  String get clientCertAdd => 'සහතිකය එක් කරන්න';

  @override
  String get clientCertAddHostPrompt =>
      'සහතිකයක් අවශ්ය වන්නේ කුමන සේවාදායක සත්කාරකයටද?';

  @override
  String get itemBlockedByParentalControls => 'මෙය ලබා ගත නොහැක';

  @override
  String get blockedRatingsCeilingHint =>
      'ශ්රේණිගත කිරීමක් අවහිර කිරීමෙන් ඊට වඩා ඉහළ සියලු ශ්රේණිගත කිරීම්ද අවහිර වේ.';

  @override
  String get blockedRatingsUnrankedSection => 'එයම පමණක් අවහිර කරයි';

  @override
  String get settingsHomePage => 'මුල් පිටුව';

  @override
  String get settingsTwentyFourHourClock => 'පැය 24 ඔරලෝසුව';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ඔරලෝසුව පෙන්වන ඕනෑම තැනක පැය 24 කාල හැඩතල ගැන්වීම භාවිතා කරන්න';

  @override
  String get settingsDateFormat => 'දින ආකෘතිය';

  @override
  String get settingsDateFormatDescription =>
      'දින දර්ශන සහ නිකුත් කිරීමේ දින සඳහා මාසය-දිනය, දිනය-මාසය හෝ ප්රාදේශීය පෙරනිමිය අතරින් තෝරන්න';

  @override
  String get dateFormatSystem => 'ප්රාදේශීය පෙරනිමිය';

  @override
  String get dateFormatMonthDay => 'මාසය / දිනය (නොවැ 10)';

  @override
  String get dateFormatDayMonth => 'දිනය / මාසය (10 නොවැ)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'සංචාලන තීරුවේ කලවම් බොත්තම පෙන්වන්න';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'සංචාලන තීරුවේ ප්‍රභේද බොත්තම පෙන්වන්න';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'සංචාලන තීරුවේ ප්‍රියතම බොත්තම පෙන්වන්න';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'සේවාදායකයේ සජීවී රූපවාහිනී පුස්තකාලයක් ඇති විට සංචාලන තීරුවේ සජීවී රූපවාහිනී බොත්තම පෙන්වන්න';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'සංචාලන තීරුවේ පුස්තකාල බොත්තම පෙන්වන්න';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'සංචාලන තීරුවේ Seerr බොත්තම පෙන්වන්න';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'ඉහළ සංචාලන තීරුවේ පෙළ ලේබල සැමවිටම පෙන්වන්න';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'පුස්තකාලයකට මුල් පිටුව දෘශ්‍යතාව ටොගල් කරන්න. වෙනස්කම් බලාත්මක වීමට Moonfin නැවත ආරම්භ කරන්න.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'මාධ්‍ය තීරුව සහ දේශීය පෙරදසුන්';

  @override
  String get settingsVisualOverlays => 'දෘශ්ය ආවරණ';

  @override
  String get settingsSeasonalSurprise => 'සෘතුමය පුදුමය';

  @override
  String get useNativeEmulator => 'ස්වදේශීය එමියුලේෂන්';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS වෙබ් වාදකය වෙනුවට ස්වදේශීය හරයන් සමඟ ක්රීඩා කරන්න';

  @override
  String get emulatorCores => 'එමියුලේටර් හරයන්';

  @override
  String get emulatorCoresSubtitle => 'ස්වදේශීයව ක්රීඩා කිරීමට පද්ධති බාගන්න';

  @override
  String get emulatorCoresDescription =>
      'ස්ථාපනය කළ යුතු පද්ධති තෝරන්න. libretro ව්යාපෘතිය මඟින් මෙම හරයන් සපයනු ලබන අතර, බ්රවුසර දසුනක් වෙනුවට ක්රීඩා ස්වදේශීයව ක්රියාත්මක කිරීමට ඉඩ සලසයි.';

  @override
  String get emulatorCoreDownloading => 'බාගත කිරීම';

  @override
  String get emulatorCoreUnavailable => 'මෙම උපාංගය සඳහා ලබා ගත නොහැක';

  @override
  String get emulatorCoreDownloadFailed =>
      'හරය බාගත කිරීමට නොහැකි විය. ඔබගේ සම්බන්ධතාවය පරීක්ෂා කර නැවත උත්සාහ කරන්න.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system සැකසුම් පෙරනිමියට යළි පිහිටුවන්න';
  }

  @override
  String get emulatorCoreSettingsReset => 'සැකසුම් පෙරනිමියට යළි පිහිටුවන ලදී.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'සැකසුම් යළි පිහිටුවීමට නොහැකි විය. ඔබගේ සම්බන්ධතාවය පරීක්ෂා කර නැවත උත්සාහ කරන්න.';

  @override
  String get downloadedGames => 'බාගත කළ ක්රීඩා';

  @override
  String get downloadedGamesSubtitle => 'ක්රීඩා ගොනු භාවිත කරන ඉඩ නිදහස් කරන්න';

  @override
  String get downloadedGamesDescription =>
      'ක්රීඩා ආරම්භ කිරීමට පෙර ඒවා මෙම උපාංගයට පිටපත් කෙරේ. ඉඩ නිදහස් කිරීමට ඔබ අවසන් කළ ක්රීඩා ඉවත් කරන්න. සුරැකුම් දත්ත සේවාදායකයේ තබා ඇති අතර ඒවා මකා දමනු නොලැබේ.';

  @override
  String get downloadedGamesEmpty =>
      'තවමත් මෙම උපාංගයට කිසිදු ක්රීඩාවක් බාගත කර නොමැත.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'ක්රීඩා $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'සියල්ල ඉවත් කරන්න';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'මෙම උපාංගයෙන් $title ඉවත් කරන්නද? ඔබ ඊළඟ වතාවේ එය ක්රීඩා කරන විට එය නැවත බාගත වනු ඇත.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'මෙම උපාංගයෙන් බාගත කළ සියලුම ක්රීඩා ඉවත් කරන්නද? ඔබ ඊළඟ වතාවේ ඒවා ක්රීඩා කරන විට ඒවා නැවත බාගත වනු ඇත.';

  @override
  String get settingsHigh => 'ඉහළ';

  @override
  String get settingsLow => 'අඩුයි';

  @override
  String get settingsCustomPath => 'අභිරුචි මාර්ගය';

  @override
  String get settingsEnterDownloadFolderPath =>
      'බාගැනීම් ෆෝල්ඩර මාර්ගය ඇතුළත් කරන්න';

  @override
  String get settingsConcurrentDownloads => 'සමගාමී බාගැනීම්';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'එකවර බාගැනීමට හැකි උපරිම අයිතම ගණන.';

  @override
  String get settingsAppInfo => 'යෙදුම් තොරතුරු';

  @override
  String get settingsReportAnIssue => 'ගැටලුවක් වාර්තා කරන්න';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHub හි ගැටළු ට්රැකර් විවෘත කරන්න';

  @override
  String get settingsJoinDiscord => 'Discord එක්වන්න';

  @override
  String get settingsJoinDiscordSubtitle => 'ප්රජාව සමඟ කතාබස් කරන්න';

  @override
  String get settingsJoinTheDiscord => 'Discord එකට එකතු වෙන්න';

  @override
  String get settingsSupportMoonfin => 'Moonfin සඳහා සහය වන්න';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'සංවර්ධකයාට කෝපි කෝප්පයක් පරිත්‍යාග කරන්න';

  @override
  String get settingsLegal => 'නීතිමය';

  @override
  String get settingsLicenses => 'බලපත්ර';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'විවෘත මූලාශ්‍ර බලපත්‍ර දැන්වීම්';

  @override
  String get settingsPrivacyPolicy => 'රහස්යතා ප්රතිපත්තිය';

  @override
  String get settingsPrivacyPolicySubtitle => 'Moonfin ඔබේ දත්ත හසුරුවන ආකාරය';

  @override
  String get settingsCheckForUpdates => 'යාවත්කාලීන සඳහා පරීක්ෂා කරන්න';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'නවතම Moonfin නිකුතුව සඳහා පරීක්ෂා කරන්න';

  @override
  String get settingsBoth => 'දෙකම';

  @override
  String get settingsShuffleContentTypeFilter =>
      'අන්තර්ගත ආකාරයේ පෙරහන කලවම් කරන්න';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ශ්‍රව්‍ය ඛණ්ඩ, සැකසීම සහ ගමන් මාර්ග විකල්ප';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'ස්වයංක්‍රීය නැවත ධාවනය සහ අනුපිළිවෙල';

  @override
  String get settingsSyncplaySubtitle =>
      'කණ්ඩායම් සැසි සඳහා සමමුහුර්ත කිරීමේ තර්කනය';

  @override
  String get settingsSkipIntrosAndOutros => 'හැඳින්වීම් සහ පිටවීම් මඟ හරින්නද?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment කොටස්';
  }

  @override
  String get settingsMediaSegmentCountdown => 'මාධ්‍ය කොටස් ආපසු ගණන් කිරීම';

  @override
  String get settingsProgressBar => 'ප්‍රගති තීරුව';

  @override
  String get settingsTimer => 'ටයිමරය';

  @override
  String get settingsNone => 'කිසිවක් නැත';

  @override
  String get settingsSkipButtonAutoHide => 'මඟහැරීමේ බොත්තම ස්වයංක්රීයව සඟවන්න';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'තත්පර කිහිපයකට පසු ආරම්භය සහ අවසානය මඟහැරීමේ බොත්තම ස්වයංක්රීයව ඉවත් කරන්න.';

  @override
  String get settingsPromptUser => 'ඉක්මන් පරිශීලක';

  @override
  String get settingsSkip => 'මඟ හරින්න';

  @override
  String get settingsDoNothing => 'කිසිවක් නොකරන්න';

  @override
  String get settingsMaxBitrateDescription =>
      'ප්‍රවාහ බිටු අනුපාතය සීමා කරන්න. මෙම සීමාවට ඉහළින් ඇති අන්තර්ගතය ගැළපෙන පරිදි පරිවර්තනය කරනු ලැබේ.';

  @override
  String get settingsMaxResolutionDescription =>
      'ක්‍රීඩකයා ඉල්ලා සිටින උපරිම විභේදනය සීමා කරන්න. ඉහළ-විභේදන අන්තර්ගතයන් සංඛේතය අඩු කරනු ඇත.';

  @override
  String get settingsPlayerZoomDescription =>
      'තිරයට ගැළපෙන පරිදි වීඩියෝව පරිමාණය කළ යුතු ආකාරය.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'ප්ලේබැක් එන්ජිම (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV උපාංගවල පෙරනිමි ධාවන එන්ජිම තෝරන්න. මීළඟ පසුධාවන සැසියට වෙනස්කම් අදාළ වේ.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (නිර්දේශිත)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (උරුමය)';

  @override
  String get settingsRedetectDisplay => 'සංදර්ශකය නැවත හඳුනා ගන්න';

  @override
  String get settingsRedetectDisplayDescription =>
      'රූපවාහිනිය සහාය දක්වන HDR ආකෘති මොනවාදැයි නැවත විමසන්න. රූපවාහිනිය හෝ රිසීවරය ප්රමාද වී ක්රියාත්මක කළ පසු Dolby Vision හෝ HDR10 මාතෘකා ට්රාන්ස්කෝඩ් වන්නේ නම් මෙය භාවිත කරන්න.';

  @override
  String get settingsDisplayIsSdr => 'මගේ රූපවාහිනිය HDR නොවේ';

  @override
  String get settingsDisplayIsSdrDescription =>
      'මෙම සංදර්ශකය HDR සඳහා සහාය දක්වන බව දැක්වීම නවත්වන්න. ඔබගේ රූපවාහිනියට සැබවින්ම පෙන්විය නොහැකි HDR සහායක් දිගටම හඳුනා ගන්නේ නම් පමණක් මෙය භාවිත කරන්න.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'සංදර්ශකය නැවත හඳුනා ගන්නා ලදී: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'කිසිදු HDR ආකෘතියක් හඳුනා නොගැනිණි';

  @override
  String get settingsDisplayMarkedSdr => 'සංදර්ශකය SDR ලෙස සුරකින ලදී';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision පසුබැසීම';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision විකේතනය නොමැති උපාංග මත Dolby Vision මාතෘකා සඳහා හැසිරීම.';

  @override
  String get settingsAskEachTime => 'සෑම අවස්ථාවකදීම අසන්න';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 පසුබැසීමට කැමති වන්න';

  @override
  String get settingsPreferServerTranscode =>
      'සේවාදායක ට්‍රාන්ස්කෝඩ් වලට කැමති වන්න';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision පැතිකඩ 7 සෘජු වාදනය';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision profile 7 වැඩිදියුණු කිරීමේ-ස්ථර ප්‍රවාහයන් සෘජු වාදනය කළ යුතුද යන්න පාලනය කරයි.';

  @override
  String get settingsAutoAftkrtEnabled => 'ස්වයංක්‍රීය';

  @override
  String get settingsEnabledOnThisDevice => 'සක්‍රියයි';

  @override
  String get settingsDisabledPreferTranscode => 'අක්‍රියයි';

  @override
  String get settingsResumeRewindDescription =>
      'නැවත ධාවනය ආරම්භ කරන විට (දිගටම නැරඹීමෙන් හෝ මාධ්‍ය අයිතම පිටුවකින්), තත්පර කීයක් නැවත ධාවනය කළ යුතුද?';

  @override
  String get settingsUnpauseRewindDescription =>
      'විරාම බොත්තම එබීමෙන් පසු නැවත ධාවනය නැවත ආරම්භ කරන විට, තත්පර කීයක් නැවත ධාවනය කළ යුතුද?';

  @override
  String get settingsSkipBackLengthDescription =>
      'රිවයින්ඩ් බොත්තම එබීමෙන් පසු තත්පර කීයක් ආපසු පනින්න.';

  @override
  String get settingsOneSecond => 'තත්පර 1';

  @override
  String get settingsThreeSeconds => 'තත්පර 3 යි';

  @override
  String get settingsFortyFiveSeconds => 'තත්පර 45 යි';

  @override
  String get settingsSixtySeconds => 'තත්පර 60 යි';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Fast forward බොත්තම එබීමෙන් පසු තත්පර කීයක් ඉදිරියට පනින්න.';

  @override
  String get settingsHideControlsAfter => 'පාලන සඟවන කාලය';

  @override
  String get settingsHideControlsAfterDescription =>
      'ඔබ අවසන් වරට බොත්තමක් එබූ, ස්පර්ශ කළ හෝ මවුසය චලනය කළ පසු වාදක පාලන තිරය මත පවතින කාලය.';

  @override
  String get settingsHdrControlsDimming => 'HDR වලදී පාලන අඳුරු කරන්න';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR වීඩියෝ සමඟ සුදු පැහැය බෙහෙවින් දීප්තිමත්ව පෙනෙන බැවින්, වාදනය වන විට වාදක පාලන මෙපමණකින් අඳුරු වේ.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 බාහිර විකේතකය වෙත';

  @override
  String get settingsCinemaMode => 'සිනමා මාදිලිය';

  @override
  String get settingsCinemaModeSubtitle =>
      'ප්‍රධාන විශේෂාංගයකට පෙර ට්‍රේලර්/පෙරෝල් වාදනය කරන්න';

  @override
  String get settingsCinemaModeEpisodes => 'කොටස් සඳහා සිනමා ප්රකාරය';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'රූපවාහිනී කොටස්වලට පෙර පූර්ව වීඩියෝ ද වාදනය කරන්න';

  @override
  String get settingsNextUpDisplayDescription =>
      'විස්තීරණ කථාංග කලාකෘති සහ විස්තරය සහිත සම්පූර්ණ කාඩ්පතක් පෙන්වයි. අවමය සංයුක්ත ගණන් කිරීමේ උඩැතිරියක් පෙන්වයි. අබල කර ඇති ප්‍රේරකය සම්පූර්ණයෙන්ම සඟවයි.';

  @override
  String get settingsShort => 'කෙටි';

  @override
  String get settingsLong => 'දිගු';

  @override
  String get settingsVeryLong => 'ඉතා දිගු';

  @override
  String get settingsVideoStartDelay => 'වීඩියෝ ආරම්භය ප්‍රමාදය';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'සජීවී රූපවාහිනී සෘජු';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'සජීවී රූපවාහිනිය සඳහා සෘජු වාදනය සබල කරන්න';

  @override
  String get settingsOpenGroups => 'කණ්ඩායම් විවෘත කරන්න';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay කණ්ඩායම් සාදන්න, සම්බන්ධ වන්න, හෝ කළමනාකරණය කරන්න';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay සබල කර ඇත';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'කණ්ඩායම් නැරඹීමේ විශේෂාංග සබල කරන්න';

  @override
  String get settingsSyncplayButton => 'SyncPlay බොත්තම';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'සංචාලන තීරුවේ SyncPlay බොත්තම පෙන්වන්න';

  @override
  String get settingsSyncplayAdvancedCorrection => 'උසස් නිවැරදි කිරීම';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'සියුම් සමමුහුර්ත තර්කනය සබල කරන්න';

  @override
  String get settingsSyncplaySyncCorrection => 'සමමුහුර්ත නිවැරදි කිරීම';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'සමමුහුර්තව සිටීමට නැවත ධාවනය ස්වයංක්‍රීයව සීරුමාරු කරන්න';

  @override
  String get settingsSyncplaySpeedToSync => 'සමමුහුර්ත කිරීමට වේගය';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'සමමුහුර්ත කිරීමට පසුධාවන වේග ගැලපුම භාවිතා කරන්න';

  @override
  String get settingsSyncplaySkipToSync => 'සමමුහුර්ත කිරීමට යන්න';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'සමමුහුර්ත කිරීමට සෙවීම භාවිතා කරන්න';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'අවම වේග ප්රමාදය';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'උපරිම වේග ප්‍රමාදය';

  @override
  String get settingsSyncplaySpeedDuration => 'වේග කාලසීමාව';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'අවම මඟ හැරීම ප්‍රමාදය';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay අමතර ඕෆ්සෙට්';

  @override
  String get onNow => 'දැන් මත';

  @override
  String get collections => 'එකතු කිරීම්';

  @override
  String get lastPlayed => 'අවසන් වරට ක්‍රීඩා කළේ';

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
    return 'මෑතකදී නිකුත් වූ $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'ඊළඟ කථාංගය ස්වයංක්‍රීයව වාදනය කරන්න';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'ලද හැකි විට ඊළඟ කථාංගය ස්වයංක්‍රීයව වාදනය කරන්න.';

  @override
  String get skipSilenceTitle => 'නිශ්ශබ්දතාව මඟහරින්න';

  @override
  String get skipSilenceSubtitle =>
      'ප්‍රවාහය සහාය දක්වන විට නිශ්ශබ්ද ශ්‍රව්‍ය කොටස් ස්වයංක්‍රීයව මඟහරින්න.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'බාහිර ශ්‍රව්‍ය ප්‍රයෝගවලට ඉඩ දෙන්න';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'සමකාරක සහ ප්‍රයෝග යෙදුම් (උදා. Wavelet) Media3 ධාවන සැසිවලට සම්බන්ධ වීමට ඉඩ දෙන්න.';

  @override
  String get disableTunnelingTitle => 'ටනලින් අබල කරන්න';

  @override
  String get disableTunnelingSubtitle =>
      'ටනල් නොකළ ධාවනය බලාත්මක කරන්න. ටනලින් ශ්‍රව්‍ය/වීඩියෝ අඛණ්ඩතා ගැටලු ඇති උපාංගවල ප්‍රයෝජනවත්.';

  @override
  String get enableTunnelingTitle => 'ටනලින් සබල කරන්න';

  @override
  String get enableTunnelingSubtitle =>
      'උසස්. ශ්‍රව්‍ය සහ වීඩියෝ සම්බන්ධිත දෘඪාංග මාර්ගයක් හරහා යවයි. සමහර උපාංගවල ශ්‍රව්‍ය/වීඩියෝ බිඳවැටීම් ඇති කරන බැවින් පෙරනිමියෙන් ක්‍රියාවිරහිතයි.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision පැතිකඩ 7 HEVC වෙත සිතියම්ගත කරන්න';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV නොවන උපාංගවල Dolby Vision පැතිකඩ 7 ප්‍රවාහ HDR10-ගැළපෙන HEVC ලෙස වාදනය කරන්න.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'HDR10+ සහිත Dolby Vision වීඩියෝ HDR10+ ලෙස වාදනය කරන්න';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ ද ඇති වීඩියෝවලින් Dolby Vision ස්තරය ඉවත් කරන්න. එම වීඩියෝ ශබ්දය සහිතව කළු තිරයක් පමණක් පෙන්වමින් වාදනය වන්නේ නම් මෙය සක්රිය කරන්න.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'කාවැද්දූ උපසිරැසි විලාස භාවිත කරන්න';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'උපසිරැසි පථයේ කාවැද්දූ වර්ණ, අකුරු සහ පිහිටුම යොදන්න. ඒ වෙනුවට ඔබේ සිරැසි විලාස මනාප භාවිත කිරීමට අබල කරන්න.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'කාවැද්දූ උපසිරැසි අකුරු ප්‍රමාණ භාවිත කරන්න';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'උපසිරැසි පථයේ කාවැද්දූ අකුරු-ප්‍රමාණ ඉඟි යොදන්න. ඔබේ විලාස මනාපවල උපසිරැසි ප්‍රමාණය භාවිත කිරීමට අබල කරන්න.';

  @override
  String get showMediaDetailsOnLibraryPage => 'මාධ්‍ය විස්තර පෙන්වන්න';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'පුස්තකාල පිටුවල ඉහළින් තෝරාගත් අයිතමයේ විස්තර පෙන්වන්න.';

  @override
  String get libraryCardTitles => 'පෝස්ටර් යට මාතෘකා';

  @override
  String get libraryCardTitlesDescription =>
      'පුස්තකාල ජාලකවල එක් එක් අයිතමයේ රූපයට පහළින් මාතෘකාව සහ විස්තර පෙන්වන්න.';

  @override
  String get useDetailedSubHeadings => 'විස්තරාත්මක උප-මාතෘකා භාවිත කරන්න';

  @override
  String get useDetailedSubHeadingsDescription =>
      'පුස්තකාල පිටුවල විස්තරාත්මක හෝ අවම උප-පේළියක් පෙන්වන්න.';

  @override
  String get savedThemesDeleteDialogTitle => 'සුරැකි තේමාව මකන්නද?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'මෙම උපාංග හැඹිලියෙන් \"$themeName\" ඉවත් කරන්නද?';
  }

  @override
  String get themeStore => 'තේමා වෙළඳසැල';

  @override
  String get themeStoreSubtitle => 'ප්‍රජා තේමා පිරික්සා සුරකින්න';

  @override
  String get themeStoreDescription =>
      'ඔබේ අනෙකුත් සුරැකි තේමා මෙන් භාවිත කිරීමට තේමාවක් සුරකින්න.';

  @override
  String get themeStoreEmpty => 'දැන් තේමා කිසිවක් නොමැත.';

  @override
  String get themeStoreLoadFailed =>
      'තේමා වෙළඳසැල පූරණය කළ නොහැකි විය. ඔබේ සම්බන්ධතාව පරීක්ෂා කර නැවත උත්සාහ කරන්න.';

  @override
  String get themeStoreSave => 'සුරකින්න';

  @override
  String get themeStoreSaveAndApply => 'සුරැකා යොදන්න';

  @override
  String get themeStoreSaved => 'සුරකින ලදී';

  @override
  String get themeStoreInvalidMessage => 'මෙම තේමාව පූරණය කළ නොහැකි විය.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'මෙම තේමාව බාගත කළ නොහැකි විය. ඔබේ සම්බන්ධතාව පරීක්ෂා කර නැවත උත්සාහ කරන්න.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" සුරකින ලදී.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'මෙම උපාංගයෙන් \"$themeName\" මකා දමන ලදී.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" මැකිය නොහැකි විය.';
  }

  @override
  String get savedThemesTitle => 'සුරැකි තේමා';

  @override
  String get savedThemesEmpty => 'මෙම සේවාදායකය සඳහා සුරැකි තේමා හමු නොවීය.';

  @override
  String get savedThemesListDescription =>
      'ඔබගේ සේවාදායකයේ තේමා සහ තේමා වෙළඳසැලෙන් ඔබ සුරැකි තේමා. මෙහිදී මකා දැමිය හැක්කේ තේමා වෙළඳසැලේ තේමා පමණි.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • දැනට ක්‍රියාත්මකයි';
  }

  @override
  String get savedThemesDeleteTooltip => 'සුරැකි තේමාව මකන්න';

  @override
  String get savedThemesManageSubtitle =>
      'මෙම උපාංගයේ බාගත කළ ප්ලගින තේමා කළමනාකරණය කරන්න';

  @override
  String get themePreview => 'පෙරදසුන';

  @override
  String get themePreviewKeep => 'තබා ගන්න';

  @override
  String get themePreviewRevert => 'ආපසු හරවන්න';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName හට තමන්ගේම පිරිසැලසුමක් ඇත';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'එහි සැකැස්ම මෙම උපාංගයේත් භාවිත කරන්නද? එය මේවා වෙනස් කරයි: $settings.';
  }

  @override
  String get themeLayoutUse => 'එහි පිරිසැලසුම භාවිත කරන්න';

  @override
  String get themeLayoutKeepMine => 'මගේ ඒවා තබා ගන්න';

  @override
  String get themeLayoutRestore => 'මගේ පෙර පිරිසැලසුම යළි යොදන්න';

  @override
  String get themeLayoutScreens => 'විස්තර පිටු පිරිසැලසුම';

  @override
  String get themeLayoutMediaBar => 'මාධ්ය තීරු පිරිසැලසුම';

  @override
  String get themeScreenLayouts => 'තේමාවේ පිරිසැලසුම භාවිත කරන්න';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'ඉහත ප්රකාරය වෙනුවට, $themeName මඟින් මාධ්ය තීරුව තමන්ගේම ආකාරයට සකසයි';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'ඉහත විලාසය වෙනුවට, $themeName මඟින් මෙම පිටුව තමන්ගේම ආකාරයට සකසයි';
  }

  @override
  String get themeEditor => 'තේමා සංස්කාරකය';

  @override
  String get themeEditorSubtitle =>
      'ඔබේ බ්‍රවුසරයේ Moonfin තේමා සංස්කාරකය විවෘත කරන්න';

  @override
  String get homeScreen => 'මුල් තිරය';

  @override
  String get bottomBar => 'පහළ තීරුව';

  @override
  String get homeRowsStyleClassic => 'සම්භාව්‍ය';

  @override
  String get homeRowsStyleModern => 'නවීන';

  @override
  String get homeRowsStyleCarousel => 'කැරොසල්';

  @override
  String get homeRowsSection => 'මුල් තිර පේළි';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'සම්භාව්‍ය මඟින් පේළියකට රූප වර්ගය සහ තොරතුරු උඩැතිරිය තබා ගනී. නවීන මඟින් සිරස්-සිට-පසුබිම පේළි භාවිත කරයි.';

  @override
  String get modernCardsOnMyMediaRow => 'මගේ මාධ්ය පේළියේ නවීන කාඩ්පත්';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'යොමු වූ විට විශාල වන අභිරුචිකරණය කළ හැකි පෝස්ටර් පෙන්වන්න. සෑමවිටම තිරස් සිඟිති රූපය පෙන්වීමට මෙය අබල කරන්න.';

  @override
  String get homeRowsAllRows => 'සියලු පේළි';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '\'සියලු පේළි අනුගමනය කරන්න\' ලෙස සකසා ඇති පේළි මෙය භාවිත කරයි';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '\'සියලු පේළි අනුගමනය කරන්න\' ලෙස සකසා ඇති පේළි සඳහා කාඩ් රූපය';

  @override
  String get homeRowTypeCarouselDescription => 'පේළියට යටින් විස්තර පැනලය';

  @override
  String get homeRowTypeModernDescription =>
      'කාඩ් එකට යටින් කෙටි තොරතුරු පේළිය';

  @override
  String get homeRowTypeClassicDescription =>
      'රූප වර්ගයක් තෝරන්න, විස්තර මුල් පිටුවේ ඉහළින්';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'කාඩ් හැඩය නොවෙනස්ව පවතී, විස්තර නැත';

  @override
  String get homeRowFollowAllRows => 'සියලු පේළි අනුගමනය කරන්න';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'දැනට $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'සියලු පේළි අනුගමනය කරන්න ($type)';
  }

  @override
  String get homeRowDetailsOn => 'විස්තර සක්රියයි';

  @override
  String get homeRowDetailsOff => 'විස්තර අක්රියයි';

  @override
  String get homeRowDetailsCarouselDescription =>
      'තෝරාගත් අයිතමයේ විස්තර පේළියට යටින් ඇති පැනලයේ පෙන්වන්න';

  @override
  String get homeRowDetailsModernDescription =>
      'තෝරාගත් අයිතමයේ ශ්රේණිගත කිරීම් සහ සාරාංශය කාඩ් එකට යටින් පෙන්වන්න';

  @override
  String get homeRowDetailsClassicDescription =>
      'තෝරාගත් අයිතමයේ විස්තර මුල් පිටුවේ ඉහළින් පෙන්වන්න';

  @override
  String get homeRowImageTypeDescription => 'මෙම පේළිය සඳහා කාඩ් රූපය';

  @override
  String get homeRowOptions => 'විකල්ප';

  @override
  String get homeRowShowOnHome => 'මුල් පිටුවේ පෙන්වන්න';

  @override
  String get homeRowMusicNote =>
      'සංගීත පේළි හතරැස් කවර තබා ගන්නා අතර කිසිවිටෙක විස්තර නොපෙන්වයි, එබැවින් කැරොසල්, රූප වර්ගය සහ විස්තර මෙහි ලබා නොදේ.';

  @override
  String get homeRowMyMediaNote =>
      'මගේ මාධ්ය එහි පුස්තකාල කොටු තබා ගන්නා අතර කිසිවිටෙක විස්තර නොපෙන්වයි, එබැවින් කැරොසල්, රූප වර්ගය සහ විස්තර මෙහි ලබා නොදේ.';

  @override
  String get homeRowMergedNextUpNote =>
      'දිගටම බලන්න සමඟ ඒකාබද්ධ කර ඇති අතර, මෙම පේළියේ පෙනුම එමඟින් තීරණය වේ.';

  @override
  String get sortOrder => 'පෙළගැස්වීමේ අනුපිළිවෙළ';

  @override
  String get ascending => 'ආරෝහණ';

  @override
  String get descending => 'අවරෝහණ';

  @override
  String get displayFavoritesRows => 'ප්‍රියතම පේළි පෙන්වන්න';

  @override
  String get displayFavoritesRowsSubtitle =>
      'මුල් තිර කොටස්වල ප්‍රියතම චිත්‍රපට, මාලා සහ අනෙකුත් ප්‍රියතම පේළි පෙන්වන්න.';

  @override
  String get favoritesRowSorting => 'ප්‍රියතම පේළි වර්ග කිරීම';

  @override
  String get favoritesRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ප්‍රියතම පේළි වර්ග කරන්න.';

  @override
  String get favoritesRowSortOrderDescription =>
      'ප්රියතම පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get displayCollectionsRows => 'එකතු පේළි පෙන්වන්න';

  @override
  String get displayCollectionsRowsSubtitle =>
      'මුල් තිර කොටස්වල එකතු පේළි පෙන්වන්න.';

  @override
  String get collectionsRowSorting => 'එකතු පේළි වර්ග කිරීම';

  @override
  String get collectionsRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව එකතු පේළි වර්ග කරන්න.';

  @override
  String get collectionsRowSortOrderDescription =>
      'එකතු පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get collectionsRowShowEpisodes => 'තනි තනි කොටස් පෙන්වන්න';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'එක් එක් කොටස වෙන වෙනම පෙන්වීමට රූපවාහිනී කතා මාලා දිගහරින්න.';

  @override
  String get displayGenresRows => 'ප්‍රභේද පේළි පෙන්වන්න';

  @override
  String get displayGenresRowsSubtitle =>
      'මුල් තිර කොටස්වල ප්‍රභේද පේළි පෙන්වන්න.';

  @override
  String get genresRowSorting => 'ප්‍රභේද පේළි වර්ග කිරීම';

  @override
  String get genresRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ප්‍රභේද පේළි වර්ග කරන්න.';

  @override
  String get genresRowSortOrderDescription =>
      'ප්රභේද පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get genresRowItems => 'ප්‍රභේද පේළි අයිතම';

  @override
  String get genresRowItemsDescription =>
      'ප්‍රභේද පේළිවල චිත්‍රපට, මාලා හෝ දෙකම පෙන්වන්න.';

  @override
  String get displayStudiosRows => 'චිත්රාගාර පේළිය පෙන්වන්න';

  @override
  String get displayStudiosRowsSubtitle =>
      'මුල් පිටු කොටස්වල චිත්රාගාර පේළිය පෙන්වන්න.';

  @override
  String get sinceYouWatched => 'ඔබ නැරඹූ නිසා';

  @override
  String get sinceYouWatchedRowTitle => 'ඔබ නැරඹූ බැවින්';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'ඔබ \"$title\" නැරඹූ නිසා';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'ඔබ නැරඹූ නිසා පේළිය $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'ඔබ නැරඹූ නිසා පේළි පෙන්වන්න';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'මුල් පිටුවේ කොටස්වල \"ඔබ නැරඹූ නිසා\" පේළි පෙන්වා අභිරුචිකරණය කරන්න.';

  @override
  String get sinceYouWatchedSource => 'නිර්දේශ මූලාශ්රය';

  @override
  String get sinceYouWatchedSourceDescription =>
      'නිර්දේශ මූලාශ්රය තෝරන්න (Moonfin නිර්දේශ අභිරුචි දේශීය ඇල්ගොරිතමය, ඔබේ මාධ්ය සේවාදායකයෙන් ලැබෙන සේවාදායක නිර්දේශ, හෝ TMDb හි සමානතා මිනුම්. සටහන: මාර්ගගත නිර්දේශ සඳහා Seerr ඒකාබද්ධ කිරීම අවශ්ය වේ).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin නිර්දේශ';

  @override
  String get sinceYouWatchedSourceServer => 'සේවාදායක නිර්දේශ';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb සමානතාව';

  @override
  String get sinceYouWatchedSourceType => 'මූලාශ්ර වර්ගය';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'නිර්දේශ කළ යුතු අයිතම වර්ගය තෝරන්න';

  @override
  String get sinceYouWatchedSourceItem => 'මූලාශ්ර අයිතමය';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'නිර්දේශ පදනම් කළ යුතු මූලාශ්ර අයිතමය තෝරන්න';

  @override
  String get sinceYouWatchedRecentlyWatched => 'මෑතකදී නැරඹූ';

  @override
  String get sinceYouWatchedNumRows => 'එක් කළ යුතු පේළි ගණන';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'පෙන්විය යුතු \"ඔබ නැරඹූ නිසා\" පේළි ගණන තෝරන්න (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'පෙර නැරඹූ අයිතම ඇතුළත් කරන්න';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'නිර්දේශවලට නැරඹූ අයිතම ඇතුළත් කරන්න';

  @override
  String get studiosRowSorting => 'චිත්රාගාර පේළි පෙළගැස්වීම';

  @override
  String get studiosRowSortingDescription =>
      'නම, මෑතකදී එක් කළ දේ සහ තවත් දේ අනුව චිත්රාගාර පේළිය.';

  @override
  String get studiosRowSortOrderDescription =>
      'ආරෝහණ හෝ අවරෝහණ පෙළගැස්ම තෝරන්න.';

  @override
  String get selectStudiosToInclude => 'ඇතුළත් කළ යුතු චිත්රාගාර තෝරන්න';

  @override
  String get selectStudiosToIncludeDescription =>
      'මුල් පිටුවේ පේළියට ඇතුළත් කළ යුතු චිත්රාගාර තෝරන්න.';

  @override
  String get selectAllStudios => 'සියල්ල තෝරන්න';

  @override
  String get deselectAllStudios => 'සියලු තේරීම් ඉවත් කරන්න';

  @override
  String get tvStudiosFilter => 'රූපවාහිනී චිත්රාගාර';

  @override
  String get movieStudiosFilter => 'චිත්රපට චිත්රාගාර';

  @override
  String get selectedStudiosFilter => 'තෝරාගත් චිත්රාගාර';

  @override
  String get unselectedStudiosFilter => 'නොතේරූ චිත්රාගාර';

  @override
  String get filtersHeader => 'පෙරහන්';

  @override
  String get showHeader => 'පෙන්වන්න';

  @override
  String get displayPlaylistsRows => 'ධාවන ලැයිස්තු පේළි පෙන්වන්න';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'මුල් තිර කොටස්වල ධාවන ලැයිස්තු පේළි පෙන්වන්න.';

  @override
  String get playlistsRowSorting => 'ධාවන ලැයිස්තු පේළි වර්ග කිරීම';

  @override
  String get playlistsRowSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ධාවන ලැයිස්තු පේළි වර්ග කරන්න.';

  @override
  String get playlistsRowSortOrderDescription =>
      'ධාවන ලැයිස්තු පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get playlistsRowShowEpisodes => 'තනි තනි කොටස් පෙන්වන්න';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'එක් එක් කොටස වෙන වෙනම පෙන්වීමට රූපවාහිනී කතා මාලා දිගහරින්න.';

  @override
  String get displayAudioRows => 'ශ්‍රව්‍ය පේළි පෙන්වන්න';

  @override
  String get displayAudioRowsSubtitle =>
      'මුල් තිර කොටස්වල ශ්‍රව්‍ය පේළි පෙන්වන්න.';

  @override
  String get audioRowsSorting => 'ශ්‍රව්‍ය පේළි වර්ග කිරීම';

  @override
  String get audioRowsSortingDescription =>
      'එක් කළ දිනය, නිකුත් වූ දිනය, අකාරාදී ලෙස සහ තවත් ක්‍රම අනුව ශ්‍රව්‍ය පේළි වර්ග කරන්න.';

  @override
  String get audioRowsSortOrderDescription =>
      'ශ්රව්ය පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get sorting => 'පෙළගැස්ම';

  @override
  String get imdbRowsSorting => 'IMDb පේළි පෙළගැස්ම';

  @override
  String get imdbRowsSortingDescription =>
      'නම, නිකුත් කළ දිනය, ශ්රේණිගත කිරීම සහ තවත් දේ අනුව IMDb පේළි පෙළගස්වන්න.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get tmdbRowsSorting => 'TMDB පේළි පෙළගැස්ම';

  @override
  String get tmdbRowsSortingDescription =>
      'නම, නිකුත් කළ දිනය, ශ්රේණිගත කිරීම සහ තවත් දේ අනුව TMDB පේළි පෙළගස්වන්න.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get seerrRowsSorting => 'Seerr පේළි පෙළගැස්ම';

  @override
  String get seerrRowsSortingDescription =>
      'නම, නිකුත් කළ දිනය, ශ්රේණිගත කිරීම සහ තවත් දේ අනුව Seerr පේළි පෙළගස්වන්න.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr පේළි ආරෝහණ හෝ අවරෝහණ පිළිවෙළට පෙළගස්වන්න.';

  @override
  String get externalRowSortDefault => 'පෙරනිමිය (ලැයිස්තු පිළිවෙළ)';

  @override
  String get externalRowSortName => 'නම';

  @override
  String get externalRowSortReleaseDate => 'නිකුත් කරන දිනය';

  @override
  String get externalRowSortRating => 'ශ්රේණිගත කිරීම';

  @override
  String get externalRowSortPopularity => 'ජනප්රියත්වය';

  @override
  String get externalRowSortShuffle => 'කලවම් කරන්න';

  @override
  String get audioPlaylists => 'ශ්‍රව්‍ය ධාවන ලැයිස්තු';

  @override
  String get appearance => 'පෙනුම';

  @override
  String get layout => 'සැකැස්ම';

  @override
  String get theme => 'තේමාව';

  @override
  String get keyboard => 'යතුරුපුවරුව';

  @override
  String get navButtons => 'බොත්තම්';

  @override
  String get rendering => 'විදැහුම්කරණය';

  @override
  String get mpvConfiguration => 'MPV වින්‍යාසය';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'බාහිර ධාවක යෙදුම';

  @override
  String get externalPlayerAppDescription =>
      'දිගු-ඔබන්න වාදන විකල්පය සබල කිරීමට බාහිර ධාවකයක් සකසන්න';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'ධාවනය ආරම්භ වන විට යෙදුම් තෝරකය පෙන්වන්න.';

  @override
  String get loadingInstalledPlayers => 'ස්ථාපිත ධාවක පූරණය වෙමින්...';

  @override
  String get connection => 'සම්බන්ධතාව';

  @override
  String get locallyDecodedCodecs => 'උපාංගයේ විකේතනය කරන කෝඩෙක්';

  @override
  String get transcodeTargetCodecs => 'ට්රාන්ස්කෝඩ් ඉලක්ක කෝඩෙක්';

  @override
  String get passthrough => 'පාස්ත්‍රූ';

  @override
  String get supportedOnThisDevice => 'මෙම උපාංගයේ සහාය දක්වයි';

  @override
  String get notSupportedOnThisDevice => 'මෙම උපාංගයේ සහාය නොදක්වයි';

  @override
  String get mediaPlayerBehavior => 'මාධ්‍ය ධාවක හැසිරීම';

  @override
  String get playbackEnhancements => 'වාදන වැඩිදියුණු කිරීම්';

  @override
  String get alwaysOn => 'සැමවිටම ක්‍රියාත්මකයි.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'අවසානය මඟහැරීම ඊළඟට සංදර්ශනයෙන් ප්‍රතිස්ථාපනය කරන්න';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'අවසානය මඟහරින බොත්තම වෙනුවට ඊළඟට උඩැතිරිය පෙන්වන්න.';

  @override
  String get playerRouting => 'ධාවක මාර්ගගත කිරීම';

  @override
  String get preferSoftwareDecoders => 'මෘදුකාංග විකේතකවලට මුල් තැන දෙන්න';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'දෘඪාංග විකේතකවලට පෙර FFmpeg (ශ්‍රව්‍ය) සහ libgav1 (AV1) භාවිත කරන්න. HDMI ශ්‍රව්‍ය පාස්ත්‍රූ බිඳ වැටේ නම් අබල කරන්න.';

  @override
  String get hevcSoftwareDirectPlay => 'HEVC සෘජු වාදනය (මෘදුකාංග විකේතනය)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'සේවාදායකයෙන් ට්රාන්ස්කෝඩ් කරන ලෙස ඉල්ලීම වෙනුවට, 1080p දක්වා HEVC මුල් ගොනුවෙන්ම වාදනය කරන්න. මෙම Apple TV උපාංගය එය මෘදුකාංග මඟින් විකේතනය කරන නිසා, ධාරිතාව වැඩි 10-bit හෝ ඉහළ බිට් අනුපාත ගොනු කැඩී කැඩී වාදනය විය හැක.';

  @override
  String get av1SoftwareUhdDirectPlay => '4K AV1 සෘජු වාදනය (මෘදුකාංග විකේතනය)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'සේවාදායකයෙන් ට්රාන්ස්කෝඩ් කරන ලෙස ඉල්ලීම වෙනුවට, HDR10 ඇතුළුව 1080p ට වැඩි AV1 මුල් ගොනුවෙන්ම වාදනය කරන්න. මෙම උපාංගය AV1 මෘදුකාංග මඟින් විකේතනය කරන නිසා, ධාරිතාව වැඩි 4K හෝ ඉහළ බිට් අනුපාත ගොනු කැඩී කැඩී වාදනය විය හැක.';

  @override
  String get cadenceSlowdown => '60 Hz රූපවාහිනියක සුමට 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'Match Frame Rate අක්රිය කර ඇති විට, රාමු මඟහැරීමකින් තොරව රූපවාහිනියට ගැළපෙන සේ 24 fps වීඩියෝ 0.1% කින් සෙමින් වාදනය කරන්න. ශ්රව්ය රිසීවරයකට සෘජු සම්ප්රේෂණය කරන විට මෙය භාවිත නොවේ.';

  @override
  String get upscaleLowResolutionVideo => '1080p ට අඩු වීඩියෝ උසස් කරන්න';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'ඔබේ තිරයට ගැළපෙන සේ SD සහ 720p වීඩියෝ තියුණු කරයි. iOS, tvOS හෝ macOS 26 අවශ්ය වන අතර වැඩි බලයක් වැය වේ. HDR සහ Dolby Vision සුපුරුදු ලෙස වාදනය වේ.';

  @override
  String get upscaleFullHdVideo => '1080p වීඩියෝ උසස් කරන්න';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K රූපවාහිනියක් වැනි 1080p ට වැඩි තිරවල 1080p වීඩියෝ තියුණු කරයි. iOS, tvOS හෝ macOS 26 අවශ්ය වන අතර වැඩි බලයක් වැය වේ. Apple TV මත, Dolby Digital Plus තුළ ඇති Dolby Atmos සාමාන්ය සරවුන්ඩ් ශ්රව්ය ලෙස වාදනය වේ.';

  @override
  String get upscaleAnimationLineArt => 'රේඛා චිත්ර ක්රමයෙන් ඇනිමෙ උසස් කරන්න';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'සජීවිකරණ කතා මාලා සහ Anime ප්රභේදයේ ඕනෑම අන්තර්ගතයක් සඳහා 1080p දක්වා අඳින ලද සජීවිකරණ වෙනුවෙන්ම සෑදූ පරිමාණකයක් භාවිත කරයි. iOS, tvOS හෝ macOS 26 අවශ්ය වන අතර වැඩි බලයක් වැය වේ.';

  @override
  String get hdrToneMapping => 'HDR ටෝන් මැපින්';

  @override
  String get hdrToneMappingDescription =>
      'මෙය ඔබේ තිරයේ උපරිම දීප්තියට සකසන්න; එවිට ඊට වඩා දීප්තිමත්ව සැකසූ HDR10 නිර්මාණ තිරය මඟින් වෙනුවට Moonfin තුළ ඊට ගැළපෙන සේ ටෝන් මැප් කරයි. tvOS හෝ macOS 26 අවශ්ය වේ. Dolby Vision සහ HDR10+ සුපුරුදු ලෙස වාදනය වේ. Apple TV මත, Dolby Digital Plus තුළ ඇති Dolby Atmos සාමාන්ය සරවුන්ඩ් ශ්රව්ය ලෙස වාදනය වේ.';

  @override
  String get binauralHeadphones => 'හෙඩ්ෆෝන් සඳහා බයිනෝරල් ශ්රව්ය';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 සහ 7.1 ශ්රව්ය 3D ස්ටීරියෝ ලෙස වාදනය කරයි, එවිට සරවුන්ඩ් ශබ්දය ඔබ වටා ඇති බව දැනේ. මෙය භාවිත වන්නේ හෙඩ්ෆෝන් සම්බන්ධ කර ඇති විට පමණි.';

  @override
  String get atmosSpeakerLayout => 'Atmos ස්පීකර් සැකැස්ම';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 වැනි Apple TV විසින්ම විකේතනය කරන වීඩියෝවල Dolby Atmos රඳවා තබයි. ඔබේ රිසීවරයේ හෝ සවුන්ඩ්බාරයේ ස්පීකර් සැකැස්ම තෝරන්න, නැතහොත් Atmos නොමැති නම් මෙය අක්රිය කර තබන්න.';

  @override
  String get loudnessTarget => 'ශබ්ද මට්ටම් ඉලක්කය';

  @override
  String get loudnessTargetDescription =>
      'අඩු ශබ්දයෙන් සැකසූ චිත්රපට සහ කතා මාලා සමබර ශබ්ද මට්ටමකට ඉහළ නංවයි. එය කිසිවිටෙක ශබ්දය අඩු නොකරයි. මෙය සක්රිය කර ඇති විට, Atmos සාමාන්ය සරවුන්ඩ් ශ්රව්ය ලෙස වාදනය වන අතර සෘජු සම්ප්රේෂණය අක්රිය වේ.';

  @override
  String get loudnessTargetStandard => 'සම්මත (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'ඉහළ (-16 LUFS)';

  @override
  String get bufferAhead => 'කල්තියා බෆර් කිරීම';

  @override
  String get bufferAheadDescription =>
      'වාදනය වන අතරතුර වීඩියෝවක් කොතරම් දුරකට කල්තියා පූරණය වේද යන්න. වැඩි ප්රමාණයක් දුර්වල සබඳතාවකදී උපකාරී වන නමුත් වැඩි ගබඩා ඉඩක් වැය වේ. සජීවී රූපවාහිනී සහ ට්රාන්ස්කෝඩ් කළ වීඩියෝවලට මෙය බල නොපායි.';

  @override
  String get bufferAheadWholeVideo => 'සම්පූර්ණ වීඩියෝව';

  @override
  String get cadenceTipTitle => 'Match Frame Rate සක්රිය කරන්න';

  @override
  String get cadenceTipMessage =>
      'ඔබේ රූපවාහිනියේ වත්මන් නැවුම් කිරීමේ අනුපාතයෙන් මෙම වීඩියෝව සුමටව වාදනය කළ නොහැක. ඔබේ Apple TV හි Settings > Video and Audio > Match Content විවෘත කර Match Frame Rate සක්රිය කරන්න.';

  @override
  String get cadenceTipSlowdownHint =>
      'නැතහොත් Moonfin හි පසුධාවනය > ගුණත්වය සහ විකේතනය යටතේ \"60 Hz රූපවාහිනියක සුමට 24 fps\" සක්රිය කරන්න.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV හි ඔබ තෝරාගත් බාහිර යෙදුමේ වීඩියෝ ධාවනය විවෘත කරන්න.';

  @override
  String get externalPlayerLiveTvOnly => 'සජීවී රූපවාහිනී පමණි';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'සජීවී රූපවාහිනී සඳහා බාහිර වාදකය භාවිත කර, අනෙක් සියල්ල අභ්යන්තර වාදකයේම තබාගන්න.';

  @override
  String get automaticQueuing => 'ස්වයංක්‍රීය පෝලිම් කිරීම';

  @override
  String get preferSdhSubtitles => 'SDH උපසිරැසිවලට මුල් තැන දෙන්න';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'ස්වයංක්‍රීයව තෝරන විට SDH/CC උපසිරැසි පථවලට ප්‍රමුඛත්වය දෙන්න.';

  @override
  String get preferTextSubtitles => 'පෙළ උපසිරැසිවලට ප්රමුඛතාව';

  @override
  String get preferTextSubtitlesSubtitle =>
      'රූප මත පදනම් වූ ආකෘතිවලට (PGS, VobSub) වඩා පෙළ මත පදනම් වූ උපසිරැසිවලට (SRT, VTT) ප්රමුඛතාව දෙන්න.';

  @override
  String get preferExternalSubtitles => 'බාහිර උපසිරැසිවලට ප්රමුඛතාව';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'කාවැද්දූ පථවලට වඩා බාහිර උපසිරැසි ගොනුවලට ප්රමුඛතාව දෙන්න.';

  @override
  String get rewindSubtitles => 'මඳක් ආපසු යාමේදී උපසිරැසි';

  @override
  String get rewindSubtitlesDescription =>
      'උපසිරැසි අක්රිය කර ඇති විට, තත්පර 30 ක් හෝ ඊට අඩුවෙන් ආපසු ගියහොත් පසුධාවනය යළි එතැනට ළඟා වන තෙක් ඒවා පෙන්වනු ලැබේ.';

  @override
  String get quickSubtitleToggle => 'ඉක්මන් උපසිරැසි මාරුව';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'උපසිරැසි සක්රිය හෝ අක්රිය කිරීමට පාලන සඟවා ඇති විට ඉහළ බොත්තම ඔබන්න, නැතහොත් දුරස්ථ පාලකයේ CC බොත්තම කෙටියෙන් ඔබන්න. පථයක් තේරීමට CC බොත්තම දිගු වේලාවක් ඔබාගෙන සිටින්න.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'උපසිරැසි සක්රිය හෝ අක්රිය කිරීමට උපසිරැසි බොත්තම තට්ටු කරන්න. පථයක් තේරීමට එය දිගු වේලාවක් ඔබාගෙන සිටින්න.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'උපසිරැසි සක්රිය හෝ අක්රිය කිරීමට C ඔබන්න හෝ උපසිරැසි බොත්තම ක්ලික් කරන්න. පථයක් තේරීමට බොත්තම දිගු වේලාවක් ඔබාගෙන සිටින්න.';

  @override
  String get quickSubtitleToggleToast => 'උපසිරැසි මාරු දැනුම්දීම';

  @override
  String get quickSubtitleToggleToastDescription =>
      'උපසිරැසි ඉක්මනින් මාරු කරන විට කෙටි දැනුම්දීමක් පෙන්වන්න.';

  @override
  String get playerSubtitlesOff => 'උපසිරැසි: අක්රියයි';

  @override
  String playerSubtitlesOn(String track) {
    return 'උපසිරැසි: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'උපසිරැසි නොමැත';

  @override
  String get webDiagnostics => 'වෙබ් දෝෂ නිර්ණය';

  @override
  String get webDiagnosticsTitle => 'Moonfin වෙබ් දෝෂ නිර්ණය';

  @override
  String get webDiagnosticsIntro =>
      'බ්‍රවුසර සම්බන්ධතා ගැටලු (CORS, මිශ්‍ර අන්තර්ගතය සහ සොයාගැනීමේ සැකසීම්) විනිශ්චය කිරීමට මෙම පිටුව භාවිත කරන්න.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'මිශ්‍ර-අන්තර්ගත අසාර්ථකත්වයක් හඳුනාගන්නා ලදී';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight අසාර්ථකත්වයක් හඳුනාගන්නා ලදී';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'HTTP සේවාදායක URL එකක් ඇමතීමට උත්සාහ කරන HTTPS පිටුවක් Moonfin හඳුනාගත්තේය. බ්‍රවුසර මෙම ඉල්ලීම ඔබේ සේවාදායකයට ළඟා වීමට පෙර අවහිර කරයි.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'මාධ්‍ය සේවාදායකයේ අස්ථානගත වූ CORS හෝ preflight ශීර්ෂ නිසා බහුලව ඇතිවන බ්‍රවුසර මට්ටමේ ඉල්ලීම් අසාර්ථකත්වයක් Moonfin හඳුනාගත්තේය.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'ඉලක්ක URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'විස්තරය: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'වත්මන් ධාවන කාල සන්දර්භය';

  @override
  String get webDiagnosticsOrigin => 'මූලාරම්භය';

  @override
  String get webDiagnosticsScheme => 'යෝජනා ක්‍රමය';

  @override
  String get webDiagnosticsPluginMode => 'ප්ලගින ප්‍රකාරය';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC පරිලෝකනය';

  @override
  String get webDiagnosticsForcedServerUrl => 'බලෙන් යෙදූ සේවාදායක URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'පෙරනිමි සේවාදායක URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'සොයාගැනීමේ ප්‍රොක්සි URL';

  @override
  String get notConfigured => 'වින්‍යාස කර නැත';

  @override
  String get webDiagnosticsMixedContent => 'මිශ්‍ර අන්තර්ගතය';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'මෙම පිටුව HTTPS හරහා පූරණය වී ඇත, නමුත් වින්‍යාස කළ URL එකක් හෝ කිහිපයක් HTTP වේ. බ්‍රවුසර HTTPS පිටුවලට HTTP API ඇමතීම අවහිර කරයි.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'විසඳුම: ඔබේ මාධ්‍ය සේවාදායකය හෝ ප්‍රොක්සි අන්තය HTTPS හරහා සපයන්න, නැතහොත් Moonfin HTTP හරහා විශ්වාසනීය දේශීය ජාලවල පමණක් පූරණය කරන්න.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'වත්මන් ධාවන කාල සැකසීම්වලින් පැහැදිලි මිශ්‍ර-අන්තර්ගත වින්‍යාසයක් හඳුනාගත නොහැකි විය.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS පිරික්සුම් ලැයිස්තුව';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin හි බ්‍රවුසර මූලාරම්භයට ඉඩ දෙන්න.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers හි Authorization, X-Emby-Authorization සහ X-Emby-Token ඇතුළත් කරන්න.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ප්‍රවාහ සහ ගමන් හැසිරීම සඳහා Content-Range සහ Accept-Ranges හෙළිදරව් කරන්න.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight ඉල්ලීම්වලට 204 ලබා දෙන්න.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'උදාහරණ ශීර්ෂ කැබැල්ල (nginx-විලාසය)';

  @override
  String get note => 'සටහන';

  @override
  String get webDiagnosticsNonWebNote =>
      'මෙම දෝෂ නිර්ණ මාර්ගය වෙබ් නිර්මාණ සඳහා අදහස් කර ඇත. ඔබ මෙය වෙනත් වේදිකාවක දකින්නේ නම්, මෙම පරීක්ෂණ අදාළ නොවිය හැක.';

  @override
  String get backToServerSelect => 'සේවාදායක තේරීමට ආපසු';

  @override
  String get signOutAllUsers => 'සියලු පරිශීලකයන් නික්මන්න';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'මයික්‍රොෆෝන අවසරය ස්ථිරවම ප්‍රතික්ෂේප වී ඇත. එය පද්ධති සැකසීම්වල සබල කරන්න.';

  @override
  String get voiceSearchPermissionRequired =>
      'හඬ සෙවීම සඳහා මයික්‍රොෆෝන අවසරය අවශ්‍යයි.';

  @override
  String get voiceSearchNoMatch => 'එය හසු නොවීය. නැවත උත්සාහ කරන්න.';

  @override
  String get voiceSearchNoSpeechDetected => 'කථනයක් හඳුනාගත නොහැකි විය.';

  @override
  String get voiceSearchMicrophoneError => 'මයික්‍රොෆෝන දෝෂයකි.';

  @override
  String get voiceSearchNeedsInternet => 'හඬ සෙවීමට අන්තර්ජාලය අවශ්‍යයි.';

  @override
  String get voiceSearchServiceBusy =>
      'හඬ සේවාව කාර්යබහුලයි. නැවත උත්සාහ කරන්න.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'මයික්‍රොෆෝන අවසරය ස්ථිරවම ප්‍රතික්ෂේප වී ඇත.';

  @override
  String get microphonePermissionDenied =>
      'මයික්‍රොෆෝන අවසරය ප්‍රතික්ෂේප වී ඇත.';

  @override
  String get speechRecognitionUnavailable =>
      'මෙම උපාංගයේ කථන හඳුනාගැනීම නොමැත.';

  @override
  String get openIosRoutePicker => 'iOS මාර්ග තෝරකය විවෘත කරන්න';

  @override
  String get airPlayRoutePickerUnavailable =>
      'මෙම උපාංගයේ AirPlay මාර්ග තෝරකය නොමැත.';

  @override
  String get videos => 'වීඩියෝ';

  @override
  String get programs => 'වැඩසටහන්';

  @override
  String get songs => 'ගීත';

  @override
  String get photoAlbums => 'ඡායාරූප ඇල්බම';

  @override
  String get photos => 'ඡායාරූප';

  @override
  String get people => 'පුද්ගලයන්';

  @override
  String get recentlyReleasedEpisodes => 'මෑතකදී නිකුත් වූ කථාංග';

  @override
  String get watchAgain => 'නැවත නරඹන්න';

  @override
  String get guestAppearances => 'අමුත්තන්ගේ පෙනී සිටීම්';

  @override
  String get appearancesSeerr => 'පෙනී සිටීම් (Seerr)';

  @override
  String get crewContributionsSeerr => 'කණ්ඩායම් දායකත්ව (Seerr)';

  @override
  String get personWebsite => 'නිල වෙබ් අඩවිය';

  @override
  String get watchWithGroup => 'කණ්ඩායම සමඟ නරඹන්න';

  @override
  String get watchPartyGroupSubtitles => 'සැමට උපසිරැසි';

  @override
  String get watchPartyOwnSubtitles => 'එක් එක් අයගේ තේරීම';

  @override
  String get watchPartyLobby => 'ලොබියේ';

  @override
  String get watchPartyUpNextLabel => 'මීළඟට';

  @override
  String get watchPartyRoomSettings => 'කාමර සැකසුම්';

  @override
  String get watchPartyCodeOrLink => 'කාමර කේතය හෝ ආරාධනා සබැඳිය';

  @override
  String get watchPartyCopyInvite => 'ආරාධනා සබැඳිය පිටපත් කරන්න';

  @override
  String get watchPartyInviteCopied => 'ආරාධනා සබැඳිය පිටපත් කළා';

  @override
  String get watchPartyLetEveryoneVote =>
      'සැමට චිත්රපට සඳහා ඡන්දය දීමට ඉඩ දෙන්න';

  @override
  String get watchPartyVoteHelp =>
      'සැමට ඡන්දය දීම සඳහා චිත්රපට එක් කර, පසුව ඔබට අවශ්ය එක වාදනය කරන්න. රූපවාහිනී කොටස් තවමත් තෝරන්නේ ඔබයි.';

  @override
  String get watchPartyGuestVoteHelp =>
      'ඔබට නැරඹීමට අවශ්ය දේට ඡන්දය දෙන්න. සත්කාරකයා එයින් එකක් වාදනය කරයි.';

  @override
  String get watchPartySearchMovies => 'චිත්රපට සොයන්න';

  @override
  String get watchPartyNoSuggestions => 'ඡන්දය දීමට තවම චිත්රපට නොමැත.';

  @override
  String get watchPartySuggested => 'සමූහ නැරඹුම් ඡන්දයට එක් කෙරිණි';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ඡන්ද $count',
      one: 'ඡන්ද $count',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'සමූහ නැරඹුම';

  @override
  String get watchPartyUnavailable =>
      'මෙම සේවාදායකයේ සමූහ නැරඹුම් පහසුකම නොමැත.';

  @override
  String get watchPartyRoomCode => 'කාමර කේතය';

  @override
  String get watchPartyStart => 'සමූහ නැරඹුමක් අරඹන්න';

  @override
  String get watchPartyPickTitle =>
      'සැමට නැරඹීමට දෙයක් තේරීමට, වැඩසටහනක් විවෘත කර \"සමූහය සමඟ නරඹන්න\" තෝරන්න.';

  @override
  String get watchPartyWaitingForHost =>
      'සත්කාරකයා යමක් තෝරන තෙක් රැඳී සිටිමින්.';

  @override
  String get watchPartyShareCode =>
      'අන් අයට ඔවුන්ගේ සමූහ නැරඹුම් තිරයෙන් මෙම කේතය යොදා එක්විය හැකිය.';

  @override
  String get watchPartyReconnecting => 'නැවත සම්බන්ධ වෙමින්...';

  @override
  String get watchPartyOffline => 'නොබැඳි';

  @override
  String get watchPartyStartForEveryone => 'සැමට අරඹන්න';

  @override
  String watchPartyResumeAt(String time) {
    return '$time සිට නැවත අරඹන්න';
  }

  @override
  String get watchPartyStartFromBeginning => 'මුල සිට අරඹන්න';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name නැවැත්වූ තැනින්, මෙහි සිටින අය ළඟා වූ මුල්ම ස්ථානයයි.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'මෙහි සිටින ඕනෑම කෙනෙකු ළඟා වූ මුල්ම ස්ථානය.';

  @override
  String get watchPartyResumeYours =>
      'ඔබ නැවැත්වූ තැන. සියලු දෙනාම එතැනින් ආරම්භ කරයි.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count දෙනෙක් තවමත් මෙය ආරම්භ කර නැත.',
      one: '$count දෙනෙක් තවමත් මෙය ආරම්භ කර නැත.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'නැවත ලොබියට';

  @override
  String get watchPartyGuestsCanPause =>
      'අමුත්තන්ට වාදනය සහ විරාම කිරීමට හැකිය';

  @override
  String get watchPartyEnd => 'සැමටම අවසන් කරන්න';

  @override
  String get watchPartyEnded => 'සමූහ නැරඹුම අවසන් විය.';

  @override
  String get watchPartyStaged => 'සමූහ නැරඹුම සඳහා තෝරා ගැනිණි';

  @override
  String watchPartyUpNext(String title) {
    return 'මීළඟට: $title';
  }

  @override
  String get watchParties => 'SyncPlay සබල කර ඇත';

  @override
  String get watchPartyStartWith => 'සමූහ නැරඹුම් අරඹන ක්රමය';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'චැට්, ප්රතිචාර සහ ඡන්ද විමසීම්. Moonbase මත ක්රියාත්මක වේ.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin හිම ක්රමයයි. වෙනත් Jellyfin යෙදුම්වල සිටින මිතුරන්ටත් එක්විය හැක.';

  @override
  String get watchPartyServiceNote =>
      'ඔබට දෙවර්ගයේම කාමරවලට එක්විය හැක. මෙයින් තෝරන්නේ ඔබ ආරම්භ කරන දේ පමණි.';

  @override
  String get watchPartyDuringParty => 'නැරඹුම් සාදයක් අතරතුර';

  @override
  String get watchPartyChatOverlay => 'වීඩියෝව මත කතාබහ පෙන්වන්න';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'නව පණිවිඩ තත්පර කිහිපයක් පෙන්වයි';

  @override
  String get watchPartyAlerts => 'සමූහ නැරඹුම් දැනුම්දීම්';

  @override
  String get watchPartyAlertsSubtitle =>
      'මෙම සේවාදායකයේ කවුරුහරි එකක් ආරම්භ කළ විට මට දන්වන්න';

  @override
  String get watchPartyJoinWithCode => 'කේතයකින් එක්වන්න';

  @override
  String get watchPartyOnThisServer => 'මෙම සේවාදායකයේ';

  @override
  String watchPartyCountOnServer(int count) {
    return 'මෙම සේවාදායකයේ $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'එක්වීමට ඔබට එම අන්තර්ගතයට ප්රවේශය තිබිය යුතුය. අවසන් සාමාජිකයා ඉවත් වූ විට කාමරය වැසෙයි.';

  @override
  String get watchPartyRoomsEmpty =>
      'ඔබට නැරඹිය හැකි සමූහ නැරඹුම් මෙහි දිස්වේ. කෙනෙකුගෙන් කේතයක් ලැබුණාද? \'කේතයකින් එක්වන්න\' තෝරන්න.';

  @override
  String get watchPartyPasteHint =>
      'ආරාධනා සබැඳියක් මෙහි ඇලවීමත් ක්රියා කරයි. දුරකථනයකින්, එම සබැඳිය Moonfin කෙලින්ම නැරඹුම් සාදය තුළ විවෘත කරයි.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count දෙනෙක් නරඹමින්',
      one: '$count දෙනෙක් නරඹමින්',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name ගේ සාදය';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'සැමටම පාලනය';

  @override
  String get watchPartyVotingNow => 'නරඹන්නේ කුමක්දැයි ඡන්දය දෙමින්';

  @override
  String get watchPartyNeedsMoonbase =>
      'සමූහ නැරඹුම් සඳහා මෙම සේවාදායකයේ Moonbase අවශ්යයි';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Moonbase ප්ලගිනය ස්ථාපනය කරන ලෙස සේවාදායකය මෙහෙයවන අයගෙන් ඉල්ලන්න. Jellyfin හි එය නොමැතිවත් SyncPlay තවමත් ක්රියා කරයි.';

  @override
  String get watchPartyWrongPin =>
      'එම PIN කේතය නිවැරදි නැත. නැවත උත්සාහ කරන්න.';

  @override
  String get watchPartyTooManyTries =>
      'උත්සාහයන් ගණන වැඩියි. මිනිත්තුවක් රැඳී සිටින්න.';

  @override
  String get watchPartyFull => 'මෙම සමූහ නැරඹුමේ ඉඩ පිරී ඇත.';

  @override
  String get watchPartyNoSuchCode => 'එම කේතය සහිත කාමරයක් නැත.';

  @override
  String get watchPartyNoAccess => 'ඔවුන් නරඹන දේට ඔබට ප්රවේශය නැත.';

  @override
  String get watchPartyRemoved => 'සත්කාරකයා ඔබව සමූහ නැරඹුමෙන් ඉවත් කළේය.';

  @override
  String get watchPartyYours => 'ඔබේ සමූහ නැරඹුම';

  @override
  String get watchPartyInviteHint =>
      'එය ඕනෑම චැට් එකක අලවන්න. එය \"Moonfin හි විවෘත කරන්න\" බොත්තමක් සහිත පිටුවක් මෙම සේවාදායකයේ විවෘත කරයි.';

  @override
  String get watchPartySendInvite => 'ආරාධනාව යවන්න';

  @override
  String get watchPartyScanInvite =>
      'ආරාධනා සබැඳිය ලබා ගැනීමට ඔබේ දුරකථනයෙන් ස්කෑන් කර, එතැනින් එය යවන්න. නැතහොත් කේතය පමණක් බෙදාගන්න.';

  @override
  String get watchPartyStartsTogether =>
      'වාදනය සියලු දෙනාගේ වාදකය සූදානම් වන තුරු උපරිම තත්පර 10 ක් රැඳී සිට, ඉන්පසු 3, 2, 1 ලෙස ගණන් කරයි.';

  @override
  String get watchPartyStatusInSync => 'සමමුහුර්තයි';

  @override
  String get watchPartyStatusCatchingUp => 'සමමුහුර්ත වෙමින්';

  @override
  String get watchPartyStatusBuffering => 'බෆර් වෙමින්';

  @override
  String get watchPartyStatusNotWatching => 'නරඹන්නේ නැත';

  @override
  String get watchPartyStatusReady => 'සූදානම්';

  @override
  String get watchPartyStatusJoining => 'එක්වෙමින්';

  @override
  String get watchPartyHost => 'සත්කාරක';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name ගේ වාදකය සඳහා රැඳී සිටිමින්';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වාදක $count ක් සඳහා රැඳී සිටිමින්',
      one: 'වාදක $count ක් සඳහා රැඳී සිටිමින්',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'කෙසේ වෙතත් තත්පර $seconds කින් ඇරඹේ';
  }

  @override
  String get watchPartyStartingTogether => 'එක්ව ඇරඹෙමින්';

  @override
  String watchPartyToastPaused(String name) {
    return '$name විරාම කළේය';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name නැවත ඇරඹුවේය';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time වෙත ගියේය';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name සම්බන්ධ විය';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name ඉවත් විය';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name $title වෙත මාරු විය';
  }

  @override
  String get watchPartyToastYouAreHost => 'දැන් සත්කාරකයා ඔබයි';

  @override
  String watchPartyToastNewHost(String name) {
    return 'දැන් සත්කාරකයා $name';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'දැන් සැමටම පසුධාවනය පාලනය කළ හැක';

  @override
  String get watchPartyToastHostControls =>
      'දැන් පසුධාවනය පාලනය කරන්නේ සත්කාරකයා පමණි';

  @override
  String get watchPartyOnlyHostControls =>
      'පසුධාවනය පාලනය කළ හැක්කේ සත්කාරකයාට පමණි.';

  @override
  String get watchPartyToastReconnecting => 'සමූහය වෙත නැවත සම්බන්ධ වෙමින්...';

  @override
  String get watchPartyToastReconnected => 'නැවත නැරඹුම් කාමරයට එක් විය';

  @override
  String watchPartyToastEnded(String name) {
    return '$name සාදය අවසන් කළා';
  }

  @override
  String get watchPartyChat => 'කතාබහ';

  @override
  String get watchPartySendToParty => 'සමූහයට යවන්න';

  @override
  String get watchPartyBackToClose => 'වැසීමට ආපසු ඔබන්න';

  @override
  String get watchPartyType => 'ටයිප් කරන්න';

  @override
  String get watchPartyReplyHaha => 'හහා';

  @override
  String get watchPartyReplyNoWay => 'වෙන්න බෑ';

  @override
  String get watchPartyReplyPausePlease => 'කරුණාකර විරාම කරන්න';

  @override
  String get watchPartyReplyBrb => 'දැන්ම එන්නම්';

  @override
  String get watchPartyReplyAgain => 'නැවතත්!';

  @override
  String get watchPartyReactionLove => 'ආදරය';

  @override
  String get watchPartyReactionHaha => 'හහා';

  @override
  String get watchPartyReactionWow => 'වාව්';

  @override
  String get watchPartyReactionSad => 'දුක';

  @override
  String get watchPartyReactionFire => 'ගින්දර';

  @override
  String get watchPartyReactionPopcorn => 'පොප්කෝන්';

  @override
  String get watchPartyMakeHost => 'සත්කාරක ලෙස පත් කරන්න';

  @override
  String get watchPartyEveryoneControls => 'සැමටම පසුධාවනය පාලනය කළ හැක';

  @override
  String get watchPartyEveryoneControlsHint =>
      'ඕනෑම කෙනෙකුට වාදනය, විරාමය සහ මඟහැරීම කළ හැක';

  @override
  String get watchPartyRoomPin => 'කාමර PIN';

  @override
  String get watchPartyRoomPinHint => 'කවුරුහරි එක්වීමට පෙර PIN අංකයක් ඉල්ලන්න';

  @override
  String get watchPartyPinDigits => 'ඉලක්කම් 4 සිට 8 දක්වා';

  @override
  String get watchPartyLeave => 'ඉවත් වන්න';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'ඉවත් වන්න · $name සත්කාරකත්වය දරයි';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name සමූහ නැරඹුමක් ආරම්භ කළේය';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count දෙනෙක් ලොබියේ',
      one: '$title · $count දෙනෙක් ලොබියේ',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'එය මුල් පිටුවේ නැරඹුම් සාදවල මුලින්ම ඇත';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'මෙම ආරාධනාව ඔබ තවමත් එක් කර නොමැති $address සේවාදායකය සඳහාය. එක්වීමට එය එක් කර පුරන්න.';
  }

  @override
  String get disk => 'තැටිය';

  @override
  String get openInBrowser => 'බ්‍රවුසරයේ විවෘත කරන්න';

  @override
  String get achievementBadges => 'ජයග්රහණ ලාංඡන';

  @override
  String get achievementBadgesSubtitle =>
      'ඔබ නරඹන දේවලින් උපයාගන්නා ලාංඡන, තරාතිරම් සහ මෙහෙයුම්';

  @override
  String get achievementsBadges => 'ලාංඡන';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return 'ලාංඡන $total න් $unlocked ක්';
  }

  @override
  String get achievementsUnlockToasts => 'අගුළු හැරීමේ දැනුම්දීම්';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'ඔබ ලාංඡනයක් අගුළු හරින විට දැනුම්දීමක් පෙන්වන්න';

  @override
  String get achievementsUnlockedNotification => 'ජයග්රහණය ලබාගත්තා';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ජයග්රහණ $count ක් අගුළු හැරුණා',
      one: 'ජයග්රහණ $count ක් අගුළු හැරුණා',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return 'තවත් +$count';
  }

  @override
  String get achievementsQuests => 'මෙහෙයුම්';

  @override
  String achievementsQuestCount(int count) {
    return '$count සම්පූර්ණයි';
  }

  @override
  String get achievementsLeaderboard => 'ප්රමුඛ පුවරුව';

  @override
  String get achievementsLeaderboardSubtitle =>
      'මෙම සේවාදායකයේ අනෙකුත් පරිශීලකයන් සමඟ ඔබ සැසඳෙන ආකාරය';

  @override
  String get achievementsRecap => 'සාරාංශය';

  @override
  String get achievementsRecapSubtitle => 'ඔබ මෑතකදී නැරඹූ දේ';

  @override
  String get achievementsLibraryCompletion => 'පුස්තකාල සම්පූර්ණත්වය';

  @override
  String achievementsLibraryCount(int count) {
    return 'පුස්තකාල $count';
  }

  @override
  String achievementsScore(int score) {
    return 'ලකුණු $score';
  }

  @override
  String get achievementsScoreLabel => 'ලකුණු';

  @override
  String get achievementsTopRank => 'ඉහළම තරාතිරමට ළඟා විය';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier දක්වා ලකුණු $points ක්';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return 'දින $days අඛණ්ඩ මාලාව';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'හොඳම: දින $days';
  }

  @override
  String get achievementsShowcase => 'ප්රදර්ශනය';

  @override
  String get achievementsUnlocked => 'අගුළු හැරි';

  @override
  String get achievementsLocked => 'අගුළු දැමූ';

  @override
  String get achievementsNothingHere => 'තවම මෙහි කිසිවක් නැත.';

  @override
  String get achievementsHiddenBadge => 'සැඟවුණු ජයග්රහණය';

  @override
  String achievementsUnlockedOn(String date) {
    return 'අගුළු හැරියේ $date';
  }

  @override
  String achievementsPoints(int points) {
    return 'ලකුණු $points';
  }

  @override
  String get achievementsDailyQuests => 'දිනපතා';

  @override
  String get achievementsWeeklyQuests => 'සතිපතා';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'දෛනික මෙහෙයුම් අලුතින් තෝරන්න';

  @override
  String get achievementsRerollWeekly => 'සතිපතා මෙහෙයුම් අලුතින් තෝරන්න';

  @override
  String get achievementsRerollOffer => 'මෙම කට්ටලය වෙනත් එකක් සමඟ මාරු කරන්න';

  @override
  String get achievementsRerollSpentDaily =>
      'අද භාවිත කර ඇත, UTC මධ්යම රාත්රියේ නැවත ලැබේ';

  @override
  String get achievementsRerollSpentWeekly =>
      'මෙම සතියේ භාවිත කර ඇත, සඳුදා UTC වේලාවට නැවත ලැබේ';

  @override
  String get achievementsRerollConfirm => 'මෙම මෙහෙයුම් අලුතින් තෝරන්නද?';

  @override
  String get achievementsRerollConfirmBody =>
      'ඔබට දිනකට එකක් සහ සතියකට එකක් ලෙස නැවත මාරු කිරීමේ අවස්ථා ලැබෙන අතර, මෙමඟින් එය වැය වේ.';

  @override
  String get achievementsRerollFailed =>
      'එම මෙහෙයුම් නැවත මාරු කිරීමට නොහැකි විය.';

  @override
  String get achievementsSuggested => 'නැරඹීමට යෝජිත අයිතම';

  @override
  String get achievementsNoSuggestions =>
      'මෙම ලාංඡනය සඳහා යෝජනා කිරීමට කිසිවක් නැත.';

  @override
  String get achievementsProgressLabel => 'ප්රගතිය';

  @override
  String get achievementsLoadout => 'උපකරණ කට්ටලය';

  @override
  String get achievementsLoadoutSubtitle =>
      'වියදම් කිරීමට ඇති ලකුණු සහ ඔබ සතු බලගැන්වීම්';

  @override
  String get achievementsAppearance => 'පෙනුම';

  @override
  String get achievementsAppearanceSubtitle =>
      'ඔබේ පැතිකඩේ ඇවටාරය සහ පදවි නාමය';

  @override
  String get achievementsAvatars => 'ඇවටාර්';

  @override
  String get achievementsTitles => 'මාතෘකා';

  @override
  String get achievementsEquipped => 'භාවිතයේ ඇත';

  @override
  String get achievementsOwned => 'හිමියි';

  @override
  String achievementsEarnedAt(int score) {
    return 'සමස්ත ලකුණු $score සපිරූ විට හිමිවේ';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'මෙම සේවාදායකයේ පැළඳීමට ඇවටාර හෝ පදවි නාම නොමැත.';

  @override
  String get achievementsAppearanceFailed =>
      'පැතිකඩේ පෙනුම වෙනස් කිරීමට නොහැකි විය.';

  @override
  String get achievementsPowerUps => 'බලවර්ධක';

  @override
  String get achievementsStats => 'සංඛ්යාලේඛන';

  @override
  String get achievementsStatsSubtitle =>
      'ඔබේ වාර්තා සහ සේවාදායකයේ ක්රියාකාරිත්වය';

  @override
  String get achievementsStatsWatched => 'නරඹා ඇත';

  @override
  String get achievementsStatsBests => 'හොඳම වාර්තා';

  @override
  String get achievementsStatsHabits => 'පුරුදු';

  @override
  String get achievementsStatsVariety => 'විවිධත්වය';

  @override
  String get achievementsStatsServer => 'මෙම සේවාදායකය';

  @override
  String get achievementsStatsClock => 'ඔබ නරඹන වේලාවන්';

  @override
  String get achievementsStatItems => 'නැරඹූ අයිතම';

  @override
  String get achievementsStatMovies => 'නැරඹූ චිත්රපට';

  @override
  String get achievementsStatSeries => 'අවසන් කළ කතා මාලා';

  @override
  String get achievementsStatHours => 'නැරඹූ පැය';

  @override
  String get achievementsStatDays => 'නැරඹූ දින';

  @override
  String get achievementsStatRewatches => 'නැවත නැරඹුම්';

  @override
  String get achievementsStatBestWatchStreak => 'හොඳම නැරඹුම් අඛණ්ඩ මාලාව';

  @override
  String get achievementsStatBestLoginStreak => 'හොඳම පිවිසුම් අඛණ්ඩ මාලාව';

  @override
  String get achievementsStatMostEpisodes => 'දිනකදී වැඩිම කොටස්';

  @override
  String get achievementsStatMostMovies => 'දිනකදී වැඩිම චිත්රපට';

  @override
  String get achievementsStatLongestItem => 'දිගම තනි අයිතමය';

  @override
  String get achievementsStatBestCombo => 'හොඳම සංයෝජනය';

  @override
  String get achievementsStatLateNight => 'පසු රාත්රී නැරඹුම් වාර';

  @override
  String get achievementsStatEarlyMorning => 'අලුයම් සැසි';

  @override
  String get achievementsStatWeekend => 'සති අන්ත සැසි';

  @override
  String get achievementsStatDaysSignedIn => 'පිවිසි දින';

  @override
  String get achievementsStatLibraries => 'පිවිසුණු පුස්තකාල';

  @override
  String get achievementsStatGenres => 'නැරඹූ ප්රභේද';

  @override
  String get achievementsStatDecades => 'නැරඹූ දශක';

  @override
  String get achievementsStatCountries => 'නැරඹූ රටවල්';

  @override
  String get achievementsStatLanguages => 'නැරඹූ භාෂා';

  @override
  String get achievementsStatUsers => 'පරිශීලකයන්';

  @override
  String get achievementsStatBadgesUnlocked => 'අගුළු හැරි ලාංඡන';

  @override
  String get achievementsStatScoreEarned => 'උපයාගත් ලකුණු';

  @override
  String get achievementsStatCommonBadge => 'වඩාත් සුලබ ලාංඡනය';

  @override
  String get achievementsActivity => 'ක්රියාකාරිත්වය';

  @override
  String get achievementsActivitySubtitle => 'සේවාදායකය මෑතකදී අගුළු හැරි දේ';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user විසින් $badge අගුළු හරින ලදී';
  }

  @override
  String get achievementsShop => 'වෙළඳසැල';

  @override
  String get achievementsShopSubtitle => 'තවත් බලගැන්වීම් සඳහා ලකුණු වැය කරන්න';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'දැනට විකිණීමට කිසිවක් නොමැත.';

  @override
  String get achievementsBuyConfirm => 'මෙය මිලදී ගන්නද?';

  @override
  String get achievementsBuyConfirmBody =>
      'එය කෙළින්ම ඔබේ ලකුණු බැංකුවෙන් අඩු කෙරේ.';

  @override
  String get achievementsBuyFailed => 'එය මිලදී ගැනීමට නොහැකි විය.';

  @override
  String get achievementsScoreBank => 'ලකුණු බැංකුව';

  @override
  String get achievementsBoost => 'XP වර්ධකය';

  @override
  String get achievementsBoostBody =>
      'පැයකට ලකුණු දෙගුණ කරයි. නැවත භාවිත කළ විට පැය මුල සිට ඇරඹේ.';

  @override
  String get achievementsDoubleCredit => 'ද්විත්ව ලකුණු';

  @override
  String get achievementsDoubleCreditBody =>
      'ඔබ ඊළඟට අවසන් කරන දේ ලාංඡන සඳහා දෙගුණයක් ලෙස ගණන් ගැනේ.';

  @override
  String get achievementsStreakFreeze => 'අඛණ්ඩ මාලා සුරැකුම';

  @override
  String get achievementsStreakFreezeBody =>
      'මඟහැරුණු එක් දිනයක් ආවරණය කරයි. සුරැකිව තබාගත හැක්කේ එකක් පමණි.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ක් ඇත',
      one: '$count ක් ඇත',
      zero: 'කිසිවක් නැත',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'දැන් ක්රියාත්මකයි';

  @override
  String get achievementsUsePowerUp => 'මෙම බල වර්ධකය භාවිත කරන්නද?';

  @override
  String get achievementsUsePowerUpBody => 'ඔබ තහවුරු කළ වහාම එය වැය කෙරේ.';

  @override
  String get achievementsPowerUpFailed =>
      'එම පවර්-අප් එක භාවිත කිරීමට නොහැකි විය.';

  @override
  String get achievementsHours => 'පැය';

  @override
  String get achievementsStreak => 'අඛණ්ඩ මාලාව';

  @override
  String get achievementsPeriodWeek => 'සතිය';

  @override
  String get achievementsPeriodMonth => 'මාසය';

  @override
  String get achievementsPeriodYear => 'වසර';

  @override
  String achievementsDaysWatched(int count) {
    return 'දින $count නරඹා ඇත';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'ලාංඡන $count ක් දිනාගෙන ඇත';
  }

  @override
  String get achievementsTopDirectors => 'ප්රමුඛ අධ්යක්ෂවරුන්';

  @override
  String get achievementsTopActors => 'ප්රමුඛ නළු නිළියන්';

  @override
  String get achievementsLoadFailed => 'ඔබේ ජයග්රහණ පූරණය කිරීමට නොහැකි විය.';

  @override
  String get friends => 'මිතුරන්';

  @override
  String get friendsSubtitle =>
      'මෙම සේවාදායකයේ සබැඳිව සිටින අය බලා ඔවුන් සමඟ කතාබස් කරන්න';

  @override
  String get friendsShowButton => 'මිතුරන් බොත්තම පෙන්වන්න';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges ප්ලගිනයෙන් ලැබෙන මිතුරන් සහ කතාබස්';

  @override
  String get friendsMessages => 'පණිවිඩ';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'නොකියවූ පණිවිඩ $count ක්',
      one: 'නොකියවූ පණිවිඩ $count ක්',
      zero: 'නොකියවූ පණිවිඩ නැත',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'මිතුරු ඉල්ලීම්';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ඔබ වෙනුවෙන් $count ක් රැඳී ඇත',
      one: 'ඔබ වෙනුවෙන් $count ක් රැඳී ඇත',
      zero: 'කිසිවක් රැඳී නැත',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'මිතුරන් එක් කරන්න';

  @override
  String get friendsAddSubtitle => 'මෙම සේවාදායකයේ පුද්ගලයන් සොයන්න';

  @override
  String get friendsPrivacy => 'පෞද්ගලිකත්වය';

  @override
  String get friendsPrivacySubtitle => 'ඔබේ මිතුරන්ට දැකිය හැකි දෑ';

  @override
  String get friendsOnline => 'ඔන්ලයින්';

  @override
  String get friendsOffline => 'නොබැඳි';

  @override
  String get friendsNone =>
      'තවම මිතුරන් නැත. ඔවුන් මෙහි බැලීමට මෙම සේවාදායකයෙන් පුද්ගලයන් එක් කරන්න.';

  @override
  String friendsWatching(String title) {
    return '$title නරඹමින්';
  }

  @override
  String friendsLastWatched(String title) {
    return 'අවසන් වරට නැරඹුවේ $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'අවසන් වරට දුටුවේ $time';
  }

  @override
  String get friendsLoadFailed =>
      'මෙය පූරණය කිරීමට නොහැකි විය. ඔබේ සම්බන්ධතාව පරීක්ෂා කර නැවත උත්සාහ කරන්න.';

  @override
  String get friendsActionFailed =>
      'එය සාර්ථක නොවීය. මොහොතකින් නැවත උත්සාහ කරන්න.';

  @override
  String get friendsIncoming => 'ඔබේ ප්රතිචාරය අපේක්ෂාවෙන්';

  @override
  String get friendsOutgoing => 'ඔබ යැවූ';

  @override
  String get friendsNoRequests => 'මිතුරු ඉල්ලීම් නැත.';

  @override
  String get friendsAccept => 'පිළිගන්න';

  @override
  String get friendsDecline => 'ප්රතික්ෂේප කරන්න';

  @override
  String get friendsCancelRequest => 'ඉල්ලීම අවලංගු කරන්න';

  @override
  String friendsRequestFrom(String name) {
    return '$name මිතුරෙකු වීමට කැමතියි';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name වෙත යැවූ ඉල්ලීම ආපසු ගන්නද?';
  }

  @override
  String get friendsSearchHint => 'පුද්ගලයන් සොයන්න';

  @override
  String get friendsNoMatches => 'එම නමට ගැළපෙන කිසිවෙකු නැත.';

  @override
  String friendsRequestSent(String name) {
    return '$name වෙත ඉල්ලීම යවන ලදී';
  }

  @override
  String get friendsSendRequest => 'මිතුරෙකු ලෙස එක් කරන්න';

  @override
  String get friendsSendMessage => 'පණිවිඩයක් යවන්න';

  @override
  String friendsOpenItem(String title) {
    return '$title විවෘත කරන්න';
  }

  @override
  String get friendsRemove => 'මිතුරා ඉවත් කරන්න';

  @override
  String friendsRemoveBody(String name) {
    return '$name ඔබේ මිතුරන්ගෙන් ඉවත් කරන්නද? ඔබට පසුව ඔවුන්ව නැවත එක් කළ හැක.';
  }

  @override
  String get friendsBlock => 'අවහිර කරන්න';

  @override
  String get friendsUnblock => 'අවහිරය ඉවත් කරන්න';

  @override
  String friendsBlockBody(String name) {
    return '$name අවහිර කරන්නද? ඔබ දෙදෙනාටම එකිනෙකාට සෘජුව පණිවිඩ යැවිය නොහැකි වේ. ඔබ දෙදෙනාම සිටින සමූහ කතාබස් විවෘතව පවතී.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name ගේ අවහිරය ඉවත් කරන්නද?';
  }

  @override
  String get friendsBlocked => 'අවහිර කළ පරිශීලකයන්';

  @override
  String friendsProfileHidden(String name) {
    return '$name තම පැතිකඩ පෞද්ගලිකව තබා ඇත.';
  }

  @override
  String get friendsAppearOffline => 'නොබැඳි ලෙස පෙනෙන්න';

  @override
  String get friendsAppearOfflineSubtitle =>
      'ඔබ සැමවිටම නොබැඳිව සිටින ලෙස මිතුරන්ට පෙනේ';

  @override
  String get friendsHideNowPlaying => 'මා නරඹන දේ සඟවන්න';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'ඔබ සබැඳි බව මිතුරන්ට තවමත් පෙනේ, නමුත් වාදනය වන්නේ කුමක්දැයි නොපෙනේ';

  @override
  String get friendsHideLastWatched => 'මා අවසන් වරට නැරඹූ දේ සඟවන්න';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'ඔබ නොබැඳිව සිටින විට අවසන් වරට නැරඹූ දේ මිතුරන්ට නොපෙනේ';

  @override
  String get friendsMessageNotifications => 'පණිවිඩ දැනුම්දීම්';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'මිතුරෙකු ඔබට පණිවිඩයක් එවූ විට බැනරයක් පෙන්වන්න';

  @override
  String get friendsMuteDuringPlayback => 'පසුධාවනය අතරතුර නිහඬ කරන්න';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'වීඩියෝවක් හෝ ක්රීඩාවක් වාදනය වන අතරතුර පණිවිඩ බැනර් නොපෙන්වයි';

  @override
  String get friendsSaveFailed => 'ඔබේ සැකසුම් සුරැකීමට නොහැකි විය.';

  @override
  String get chatNew => 'නව පණිවිඩය';

  @override
  String get chatNewSubtitle => 'මිතුරෙකු සමඟ කතාබහක් අරඹන්න';

  @override
  String get chatNewGroup => 'නව කණ්ඩායම';

  @override
  String get chatNewGroupSubtitle =>
      'මිතුරන් කිහිප දෙනෙකු සමඟ එකවර කතාබස් කරන්න';

  @override
  String get chatNone => 'තවම පණිවිඩ නැත.';

  @override
  String get chatYou => 'ඔබ';

  @override
  String chatYouSaid(String text) {
    return 'ඔබ: $text';
  }

  @override
  String get chatPhoto => 'ඡායාරූපය';

  @override
  String get chatEmoji => 'ඉමොජි';

  @override
  String get chatEmojiSearch => 'ඉමොජි සොයන්න';

  @override
  String get chatNoRecentEmoji => 'මෑතකදී භාවිත කළ ඉමොජි නැත';

  @override
  String get chatViewPhoto => 'ඡායාරූපය බලන්න';

  @override
  String get chatHint => 'පණිවිඩයක් ලියන්න';

  @override
  String get chatAttach => 'ඡායාරූපයක් යවන්න';

  @override
  String get chatEdited => 'සංස්කරිත';

  @override
  String get chatSeen => 'දැක ඇත';

  @override
  String get chatSent => 'යවන ලදී';

  @override
  String get chatEditing => 'පණිවිඩය සංස්කරණය කරමින්';

  @override
  String get chatMessageOptions => 'පණිවිඩ විකල්ප';

  @override
  String get chatDeleteBody => 'මෙම පණිවිඩය සැමටම මකන්නද?';

  @override
  String get chatClear => 'සංවාදය මකන්න';

  @override
  String get chatClearBody => 'මෙම සංවාදයේ ඇති සියලුම පණිවිඩ සැමටම මකන්නද?';

  @override
  String get chatGroupInfo => 'සමූහ තොරතුරු';

  @override
  String get chatGroupName => 'කණ්ඩායමේ නම';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'සාමාජිකයින් $count',
      one: 'සාමාජිකයින් $count',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'හිමිකරු';

  @override
  String get chatAdmin => 'පරිපාලක';

  @override
  String get chatMakeAdmin => 'පරිපාලක ලෙස පත් කරන්න';

  @override
  String get chatRemoveAdmin => 'පරිපාලක බලතල ඉවත් කරන්න';

  @override
  String get chatRemoveMember => 'සමූහයෙන් ඉවත් කරන්න';

  @override
  String get chatAddMember => 'පුද්ගලයන් එක් කරන්න';

  @override
  String get chatNobodyToAdd => 'එක් කිරීමට තවත් කිසිවෙකු නැත.';

  @override
  String get chatLeave => 'කණ්ඩායම හැර යන්න';

  @override
  String get chatLeaveBody =>
      'මෙම සමූහයෙන් ඉවත් වන්නද? නැවත එක්වීමට කෙනෙකුට ඔබව යළි එක් කිරීමට සිදු වේ.';

  @override
  String get chatCreate => 'කණ්ඩායමක් සාදන්න';

  @override
  String get chatPickMembers => 'අවම වශයෙන් මිතුරන් දෙදෙනෙකු තෝරන්න';

  @override
  String chatNewMessageFrom(String name) {
    return '$name වෙතින් නව පණිවිඩයක්';
  }

  @override
  String get chatImageTooLarge => 'එම රූපය 8 MB ට වඩා වැඩිය.';

  @override
  String get chatImageUnsupported =>
      'යැවිය හැක්කේ PNG, JPEG, GIF සහ WebP රූප පමණි.';

  @override
  String get embeddedBrowserNotAvailable =>
      'මෙම වේදිකාවේ කාවැද්දූ බ්‍රවුසරයක් නොමැත.';

  @override
  String get adminRestartServerConfirmation =>
      'ඔබට සේවාදායකය නැවත ඇරඹීමට අවශ්‍ය බව විශ්වාසද?';

  @override
  String get adminShutdownServerConfirmation =>
      'ඔබට සේවාදායකය වසා දැමීමට අවශ්‍ය බව විශ්වාසද? ඔබට එය අතින් නැවත ඇරඹීමට සිදුවේ.';

  @override
  String get internal => 'අභ්‍යන්තර';

  @override
  String get idle => 'නිෂ්ක්‍රීය';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'පරිශීලකයන් හමු නොවීය';

  @override
  String get adminNoUsersMatchSearch => 'ඔබේ සෙවීමට ගැළපෙන පරිශීලකයන් නැත';

  @override
  String get adminNoDevicesFound => 'උපාංග හමු නොවීය';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'වත්මන් පෙරහන්වලට ගැළපෙන උපාංග නැත';

  @override
  String get remoteAccess => 'දුරස්ථ ප්‍රවේශය';

  @override
  String get localOnly => 'දේශීය පමණි';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'මාධ්‍ය විශ්ලේෂණ පූරණය කිරීමට අසමත් විය';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'සියලු මාධ්‍ය පුස්තකාල හරහා ඒකාබද්ධ විශ්ලේෂණ.';

  @override
  String get analyticsTopArtists => 'ප්‍රමුඛ කලාකරුවන්';

  @override
  String get analyticsTopAuthors => 'ප්‍රමුඛ කතුවරුන්';

  @override
  String get analyticsTopContributors => 'ප්‍රමුඛ දායකයන්';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පුස්තකාල $count',
      one: 'පුස්තකාලය 1',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'මෙම තේරීම සඳහා සුචිගත මාධ්‍ය එකතුවක් තවම නොමැත.';

  @override
  String get analyticsLibraryDetails => 'පුස්තකාල විස්තර';

  @override
  String get analyticsLibraryBreakdown => 'පුස්තකාල විග්‍රහය';

  @override
  String get analyticsNoLibrariesAvailable => 'පුස්තකාල කිසිවක් නොමැත.';

  @override
  String get analyticsLibraryShare => 'පුස්තකාලය අනුව අයිතම ප්රතිශතය';

  @override
  String get analyticsTopRating => 'වඩාත් බහුල ශ්රේණිගත කිරීම';

  @override
  String get analyticsTypicalRuntime => 'සාමාන්ය ධාවන කාලය';

  @override
  String analyticsShareOfItems(String percent) {
    return 'අයිතමවලින් $percent%';
  }

  @override
  String get adminServerAdministrationTitle => 'සේවාදායක පරිපාලනය';

  @override
  String get adminServerPathData => 'දත්ත';

  @override
  String get adminServerPathImageCache => 'රූප හැඹිලිය';

  @override
  String get adminServerPathCache => 'හැඹිලිය';

  @override
  String get adminServerPathLogs => 'ලොග';

  @override
  String get adminServerPathMetadata => 'පාරදත්ත';

  @override
  String get adminServerPathTranscode => 'ට්‍රාන්ස්කෝඩ්';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'මෙම සේවාදායකය සේවාදායක මාර්ග කිසිවක් ලබා දුන්නේ නැත.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% භාවිත කර ඇත';
  }

  @override
  String get userActivity => 'පරිශීලක ක්‍රියාකාරකම්';

  @override
  String get systemEvents => 'පද්ධති සිදුවීම්';

  @override
  String get needsAttention => 'අවධානය අවශ්‍යයි';

  @override
  String get homeVideos => 'නිවසේ වීඩියෝ';

  @override
  String get mixedContent => 'මිශ්‍ර අන්තර්ගතය';

  @override
  String get homeVideosAndPhotos => 'නිවසේ වීඩියෝ සහ ඡායාරූප';

  @override
  String get mixedMoviesAndShows => 'මිශ්‍ර චිත්‍රපට සහ වැඩසටහන්';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'පටිගත කිරීම් හමු නොවීය';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension සංරක්ෂිතය තුළ රූප පිටු හමු නොවීය.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'කාවැද්දූ විදැහුම්කරු අසාර්ථක විය ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB විදැහුම්කරු අසාර්ථක විය ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'කියවනය සඳහා දේශීය ගොනුව අස්ථානගතයි: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri වෙතින් පොත් දත්ත විවෘත කිරීමේදී HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'කියවිය හැකි පොත් අන්තයක් නොමැත';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'සහාය නොදක්වන කොමික් සංරක්ෂිත ආකෘතියකි: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'මෙම වේදිකාවේ CBR උපුටාගැනීමේ ප්ලගිනය නොමැත.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr සංරක්ෂිතය උපුටා ගැනීමට අසමත් විය.';

  @override
  String get cb7ExtractionUnavailable => 'මෙම වේදිකාවේ CB7 උපුටාගැනීම නොමැත.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'මෙම වේදිකාවේ CB7 උපුටාගැනීමේ ප්ලගිනය නොමැත.';

  @override
  String get autoHdrSwitching => 'ස්වයංක්‍රීය HDR මාරු කිරීම';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR වීඩියෝ ධාවනය සඳහා ස්වයංක්‍රීයව HDR සබල කර පිටවීමේදී සංදර්ශන ප්‍රකාරය ප්‍රතිසාධනය කරන්න.';

  @override
  String get whenFullscreen => 'පූර්ණ තිරයේදී';

  @override
  String get changeArtwork => 'කලා නිර්මාණය වෙනස් කරන්න';

  @override
  String get missing => 'අස්ථානගතයි';

  @override
  String get clearAllArtworkButton => 'සියලු කලා නිර්මාණ හිස් කරන්නද?';

  @override
  String get clearAllArtworkWarning =>
      'ඔබට බාගත කළ සියලු කලා නිර්මාණ හිස් කිරීමට අවශ්‍ය බව විශ්වාසද?';

  @override
  String get confirmClear => 'හිස් කිරීම තහවුරු කරන්න';

  @override
  String confirmClearMessage(String itemType) {
    return 'ඔබට මෙම $itemType හිස් කිරීමට අවශ්‍ය බව විශ්වාසද?';
  }

  @override
  String get uploadButton => 'උඩුගත කරන්නද?';

  @override
  String get resolutionLabel => 'විභේදනය: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'අතුරුමුහුණතේ භාෂාවෙන් පමණක් කලා නිර්මාණ පෙන්වන්න';

  @override
  String get confirmClearAll => 'සියල්ල හිස් කිරීම තහවුරු කරන්න';

  @override
  String get imageUploadSuccess => 'රූපය සාර්ථකව උඩුගත කරන ලදී!';

  @override
  String imageUploadFailed(String error) {
    return 'රූපය උඩුගත කිරීමට අසමත් විය: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'රූපය සැකසීමට අසමත් විය: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'රූපය මැකීමට අසමත් විය: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'සියලු කලා නිර්මාණ හිස් කිරීමට අසමත් විය: $error';
  }

  @override
  String get yes => 'ඔව්';

  @override
  String get posterCategory => 'පෝස්ටරය';

  @override
  String get backdropsCategory => 'පසුබිම්';

  @override
  String get bannerCategory => 'බැනරය';

  @override
  String get logoCategory => 'ලාංඡනය';

  @override
  String get thumbnailCategory => 'සිඟිති රූව';

  @override
  String get artCategory => 'කලාව';

  @override
  String get discArtCategory => 'තැටි කලාව';

  @override
  String get screenshotCategory => 'තිර රුව';

  @override
  String get boxCoverCategory => 'පෙට්ටි කවරය';

  @override
  String get boxRearCoverCategory => 'පෙට්ටියේ පිටුපස කවරය';

  @override
  String get menuArtCategory => 'මෙනු කලාව';

  @override
  String get confirmItemPoster => 'පෝස්ටරය';

  @override
  String get confirmItemBackdrop => 'පසුබිම';

  @override
  String get confirmItemBanner => 'බැනරය';

  @override
  String get confirmItemLogo => 'ලාංඡනය';

  @override
  String get confirmItemThumbnail => 'සිඟිති රූව';

  @override
  String get confirmItemArt => 'කලාව';

  @override
  String get confirmItemDiscArt => 'තැටි කලාව';

  @override
  String get confirmItemScreenshot => 'තිර රුව';

  @override
  String get confirmItemBoxCover => 'පෙට්ටි කවරය';

  @override
  String get confirmItemBoxRearCover => 'පෙට්ටියේ පිටුපස කවරය';

  @override
  String get confirmItemMenuArt => 'මෙනු කලාව';

  @override
  String get resolutionAll => 'සියල්ල';

  @override
  String get resolutionHigh => 'ඉහළ (1080p+)';

  @override
  String get resolutionMedium => 'මධ්‍යම (720p)';

  @override
  String get resolutionLow => 'අඩු (<720p)';

  @override
  String get sources => 'මූලාශ්‍ර';

  @override
  String get audiobookChapters => 'පරිච්ඡේද';

  @override
  String get audiobookBookmarks => 'පිටු සලකුණු';

  @override
  String get audiobookNotes => 'සටහන්';

  @override
  String get audiobookQueue => 'පෝලිම';

  @override
  String get audiobookTimeline => 'කාල රේඛාව';

  @override
  String get audiobookTimelineEmpty => 'කාල රේඛාව හිස්ය';

  @override
  String get audiobookFocusedTimeline => 'නාභිගත කාල රේඛාව';

  @override
  String get audiobookFullTimeline => 'සම්පූර්ණ කාලරේඛාව';

  @override
  String get audiobookExportBookmarks => 'පිටු සලකුණු නිර්යාත කරන්න';

  @override
  String get audiobookExportNotes => 'සටහන් නිර්යාත කරන්න';

  @override
  String get audiobookExportAll => 'සියල්ල නිර්යාත කරන්න';

  @override
  String audiobookExportSuccess(String path) {
    return '$path වෙත නිර්යාත කරන ලදී';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'නිර්යාත කිරීම අසාර්ථක විය: $error';
  }

  @override
  String get audiobookLyrics => 'ගී පද';

  @override
  String get audiobookAddBookmark => 'පිටු සලකුණක් එක් කරන්න';

  @override
  String get audiobookAddNote => 'සටහනක් එක් කරන්න';

  @override
  String get audiobookEditNote => 'සටහන සංස්කරණය කරන්න';

  @override
  String get audiobookNoteHint => 'මෙම මොහොත සඳහා සටහනක් ලියන්න';

  @override
  String get audiobookSleepTimer => 'නින්ද ටයිමරය';

  @override
  String get audiobookSleepOff => 'අක්‍රියයි';

  @override
  String get audiobookSleepEndOfChapter => 'පරිච්ඡේදය අවසානය';

  @override
  String get audiobookSleepCustom => 'අභිරුචි';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining ඉතිරියි';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'මිනි. $count',
      one: 'මිනි. 1',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'වාදන වේගය';

  @override
  String get audiobookRemainingTime => 'ඉතිරි';

  @override
  String get audiobookElapsedTime => 'ගත වූ';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'තත් $seconds ආපසු';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'තත් $seconds ඉදිරියට';
  }

  @override
  String get audiobookPreviousChapter => 'පෙර පරිච්ඡේදය';

  @override
  String get audiobookNextChapter => 'ඊළඟ පරිච්ඡේදය';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'පරිච්ඡේද $totalන් $current';
  }

  @override
  String get audiobookNoChapters => 'පරිච්ඡේද නැත';

  @override
  String get audiobookNoBookmarks => 'තවම පිටු සලකුණු නැත';

  @override
  String get audiobookNoNotes => 'තවම සටහන් නැත';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position හි පිටු සලකුණක් එක් කරන ලදී';
  }

  @override
  String get audiobookSpeedReset => '1.0x වෙත යළි පිහිටුවන්න';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'සුරකින්න';

  @override
  String get audiobookCancel => 'අවලංගු කරන්න';

  @override
  String get audiobookDelete => 'මකන්න';

  @override
  String get subtitlePreferencesDescription =>
      'උපසිරැසි ප්‍රකාර, පෙරනිමි භාෂා, පෙනුම සහ විදැහුම්කරණ විකල්ප වෙනස් කරන්න.';

  @override
  String get subtitleRendering => 'උපසිරැසි විදැහුම්කරණය';

  @override
  String get displayOptions => 'සංදර්ශන විකල්ප';

  @override
  String get releaseDateAscending => 'නිකුත් වූ දිනය (ආරෝහණ)';

  @override
  String get releaseDateDescending => 'නිකුත් වූ දිනය (අවරෝහණ)';

  @override
  String get groupContributions => 'දායකත්ව කාණ්ඩගත කරන්න';

  @override
  String get groupMultipleRoles => 'බහු භූමිකා කාණ්ඩගත කරන්න';

  @override
  String get libraryWriteAccessWarningTitle =>
      'පුස්තකාල ලිවීමේ ප්‍රවේශ අනතුරු ඇඟවීම';

  @override
  String get libraryWriteAccessHowToFix => 'මෙය නිවැරදි කරන ආකාරය:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. සේවාදායකයේ ඔබේ මාධ්‍ය පුස්තකාල ෆෝල්ඩර සඳහා Jellyfin සේවා පරිශීලකයාට (උදා. jellyfin හෝ Docker PUID/PGID) ලිවීමේ අවසර ලබා දෙන්න.\n\n2. නැතහොත්, ඔබේ Jellyfin උපකරණ පුවරුව -> පුස්තකාල වෙත ගොස්, මෙම පුස්තකාලය සංස්කරණය කර, කලා නිර්මාණ Jellyfin හි අභ්‍යන්තර දත්ත සමුදායේ ගබඩා කිරීමට \'Save artwork into media folders\' අබල කරන්න.';

  @override
  String get dismiss => 'නොසලකන්න';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'ඔබේ \"$libraryName\" පුස්තකාලය කලා නිර්මාණ කෙලින්ම මාධ්‍ය ෆෝල්ඩරවලට සුරැකීමට වින්‍යාස කර ඇත (\'Save artwork into media folders\' සබලයි). කෙසේ වෙතත්, Jellyfin ලිවීමේ ප්‍රවේශය පරීක්ෂා කර ඇති අතර මෙම නාමාවලියට ගොනු ලිවීමට අවසරයක් නැත:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin කලා නිර්මාණය යාවත්කාලීන කිරීමට අසමත් වූ බව පෙනේ. ඔබේ පුස්තකාලය කලා නිර්මාණ කෙලින්ම මාධ්‍ය ෆෝල්ඩරවලට සුරැකීමට වින්‍යාස කර ඇත (\'Save artwork into media folders\' සබලයි). Jellyfin සේවාදායක ක්‍රියාවලියට ඔබේ මාධ්‍ය නාමාවලිවලට ගොනු ලිවීමට අවසරයක් නොමැති විට මෙම දෝෂය සාමාන්‍යයෙන් ඇතිවේ.';

  @override
  String get replay => 'නැවත වාදනය';

  @override
  String get fileInformation => 'ගොනු තොරතුරු';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'ප්‍රමාණය: $size  •  ආකෘතිය: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'එක් කළ දිනය: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'සියලු ($count) ශ්‍රව්‍ය පථ පෙන්වන්න';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'සියලු ($count) උපසිරැසි පථ පෙන්වන්න';
  }

  @override
  String get checkingDirectPlay => 'සෘජු වාදන හැකියාව පරීක්ෂා කරමින්...';

  @override
  String get directPlayCapabilityLabel => 'සෘජු වාදන හැකියාව: ';

  @override
  String get forced => 'බලාත්මක';

  @override
  String get transcodeContainerNotSupported =>
      'බහාලුම් ආකෘතියට ධාවකය සහාය නොදක්වයි.';

  @override
  String get transcodeVideoCodecNotSupported => 'වීඩියෝ කෝඩෙක් සහාය නොදක්වයි.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'ශ්‍රව්‍ය කෝඩෙක් සහාය නොදක්වයි.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'උපසිරැසි ආකෘතියට සහාය නොදක්වයි (දැවීම අවශ්‍යයි).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ශ්‍රව්‍ය පැතිකඩට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'වීඩියෝ පැතිකඩට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoLevelNotSupported => 'වීඩියෝ මට්ටමට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'මෙම උපාංගය වීඩියෝ විභේදනයට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'වීඩියෝ බිට් ගැඹුරට සහාය නොදක්වයි.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'වීඩියෝ රාමු අනුපාතයට සහාය නොදක්වයි.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ගොනු බිට්රේට් ධාවක ප්‍රවාහ සීමාව ඉක්මවයි.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'වීඩියෝ බිට්රේට් ප්‍රවාහ සීමාව ඉක්මවයි.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ශ්‍රව්‍ය බිට්රේට් ප්‍රවාහ සීමාව ඉක්මවයි.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ශ්‍රව්‍ය නාලිකා ගණනට සහාය නොදක්වයි.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'ශ්රව්ය කෝඩෙක් ($codec) සඳහා සෘජුවම සහය නොදක්වයි.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'ඉඟිය: ඔබේ ශ්රව්ය රිසීවරය හෝ සවුන්ඩ්බාරය $codec සඳහා සහාය දක්වයි නම්, ශ්රව්ය සැකසුම්වල ශ්රව්ය සෘජු සම්ප්රේෂණය සක්රිය කරන්න.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ශ්රව්ය නාලිකා ගණන (${channels}ch) වාදකයේ සීමාව ඉක්මවයි.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'ඉඟිය: ශ්රව්ය සැකසුම්වල \'උපරිම ශ්රව්ය නාලිකා\' හෝ බහු-නාලිකා ඩවුන්මික්ස් කිරීම සකසන්න.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'සෘජු වාදනය ක්රියාවිරහිත කර ඇති නිසා ASS/SSA උපසිරැසි සඳහා ට්රාන්ස්කෝඩ් කිරීම අවශ්ය වේ.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'ඉඟිය: ට්රාන්ස්කෝඩ් නොකර සෘජුවම වාදනය කිරීමට පසුධාවන සැකසුම්වල \'ASS/SSA සෘජු වාදනය\' සක්රිය කරන්න.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'සෘජු වාදනය අක්රිය කර ඇති බැවින් PGS උපසිරැසි සඳහා ට්රාන්ස්කෝඩ් කිරීම අවශ්ය වේ.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'ඉඟිය: ට්රාන්ස්කෝඩ් නොකර සෘජුවම වාදනය කිරීමට පසුධාවන සැකසුම්වල \'PGS සෘජු වාදනය\' සක්රිය කරන්න.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'උපසිරැසි ආකෘතියට ($codec) සෘජුවම සහාය නොදක්වන බැවින් එය වීඩියෝවට කාවැද්දිය යුතුය.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ගොනුවේ බිට් අනුපාතය ($fileBitrate) සකසා ඇති ප්රවාහ සීමාව ($maxBitrate) ඉක්මවයි.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ගොනුවේ බිට් අනුපාතය ($fileBitrate), සේවාදායකයේ සකසා ඇති ප්රවාහ සීමාව ($maxBitrate) ඉක්මවයි.';
  }

  @override
  String get transcodeBitrateHint =>
      'ඉඟිය: සෘජු ප්රවාහයට ඉඩ දීමට පසුධාවන සැකසුම්වල \'උපරිම ප්රවාහ බිට් අනුපාතය\' වැඩි කරන්න.';

  @override
  String get transcodeResolutionHint =>
      'ඉඟිය: සෘජු ප්රවාහයට ඉඩ දීමට පසුධාවන සැකසුම්වල \'උපරිම විභේදනය\' වැඩි කරන්න.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'මෙම තිරය වීඩියෝ ගතික පරාසය (උදා. Dolby Vision / HDR) සඳහා සහය නොදක්වයි.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 වැඩිදියුණු කිරීමේ ස්තරයේ සෘජු වාදනය අක්රිය කර ඇත.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'ඉඟිය: ඔබේ තිරය ඊට සහාය දක්වයි නම්, පසුධාවන සැකසුම්වල \'Dolby Vision Profile 7 සෘජු වාදනය\' සක්රිය කරන්න.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'පරිශීලක සැකසුම් අනුව Dolby Vision විකල්ප ආකෘතිය සඳහා ට්රාන්ස්කෝඩ් කිරීමට ප්රමුඛතාව දී ඇත.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'ඉඟිය: ට්රාන්ස්කෝඩ් කිරීම වැළැක්වීමට පසුධාවන සැකසුම්වල \'Dolby Vision විකල්ප ආකෘතිය\' යන්න \'HDR10 ලෙස වාදනය කරන්න\' ලෙස සකසන්න.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'සම්බන්ධිත තිරය HDR හෝ Dolby Vision සඳහා සහාය වාර්තා නොකරයි.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Dolby Vision විකල්ප ආකෘතිය සඳහා අවශ්ය HDR10 සහාය සම්බන්ධිත තිරයේ නොමැත.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ශ්රව්ය නියැදි අනුපාතය සඳහා සහය නොදක්වයි.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ශ්රව්ය බිට් ගැඹුර සඳහා සහය නොදක්වයි.';

  @override
  String get transcodeRefFramesNotSupported =>
      'වීඩියෝ යොමු රාමු ගණන වාදකයේ සීමාවන් ඉක්මවා ඇත.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'ඇනමෝර්ෆික් වීඩියෝ සඳහා සහය නොදක්වයි.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'ඉන්ටර්ලේස්ඩ් වීඩියෝ සඳහා සහය නොදක්වයි.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'ද්විතීයික ශ්රව්ය ධාරාවට ට්රාන්ස්කෝඩ් කිරීම අවශ්ය වේ.';

  @override
  String get transcodeDirectPlayError =>
      'මෙම මාධ්ය ආකෘතිය සඳහා සෘජු වාදනයට සහය නොදක්වයි.';

  @override
  String get sortServerOrder => 'සේවාදායක පිළිවෙළ';

  @override
  String get sortAlphabetical => 'අකාරාදී';

  @override
  String get sortReleaseAscending => 'නිකුත් වූ පිළිවෙළ (ආරෝහණ)';

  @override
  String get sortReleaseDescending => 'නිකුත් වූ පිළිවෙළ (අවරෝහණ)';

  @override
  String get sortCustomDragDrop => 'අභිරුචි (ඇදගෙන-දමන්න)';

  @override
  String sortCurrent(String option) {
    return 'පෙළගැස්ම: $option';
  }

  @override
  String get playlistSortOptions => 'ධාවන ලැයිස්තු වර්ග කිරීමේ විකල්ප';

  @override
  String playlistSortPill(String sort) {
    return 'පෙළගැස්ම: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'පෙරහන: $filter';
  }

  @override
  String get resetSort => 'වර්ග කිරීම යළි පිහිටුවන්න';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode නැවත නරඹන්න';
  }

  @override
  String get rewatchPlaylist => 'ධාවන ලැයිස්තුව නැවත නරඹන්න';

  @override
  String get noSubtitlesFound => 'උපසිරැසි හමු නොවීය.';

  @override
  String get adminControls => 'පරිපාලක පාලන';

  @override
  String get impellerRendering => 'විදැහුම්කරණ එන්ජිම (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller යනු සුමට සජීවීකරණ සහ අඩු ගැහීම් සඳහා Flutter හි නවීන GPU විදැහුම්කරුයි. සමහර TV පෙට්ටි සහ පැරණි GPU වල එය දෝෂ හෝ කළු වීඩියෝ ඇති කළ හැක; ඒවා දුටුවහොත් එය ක්‍රියාවිරහිත කරන්න. ස්වයංක්‍රීය මඟින් ඔබේ උපාංගයට හොඳම පෙරනිමිය තෝරයි. යෙදීමට Moonfin නැවත අරඹන්න.';

  @override
  String get impellerAuto => 'ස්වයංක්‍රීය';

  @override
  String get impellerOn => 'සක්‍රියයි';

  @override
  String get impellerOff => 'අක්‍රියයි';

  @override
  String get impellerRestartTitle => 'නැවත ඇරඹීම අවශ්‍යයි';

  @override
  String get impellerRestartMessage =>
      'විදැහුම්කරණ එන්ජිම වෙනස් කිරීමට Moonfin නැවත ඇරඹිය යුතුය. දැන් යෙදුම වසා, යෙදීමට එය නැවත විවෘත කරන්න.';

  @override
  String get impellerCloseNow => 'දැන් යෙදුම වසන්න';

  @override
  String get adminRefreshLibrary => 'පුස්තකාලය නැවුම් කරන්න';

  @override
  String get adminRefreshAllLibraries => 'සියලු පුස්තකාල නැවුම් කරන්න';

  @override
  String get adminRepoSortDateOldest => 'එක් කළ දිනය (පැරණිතම පළමුව)';

  @override
  String get adminRepoSortDateNewest => 'එක් කළ දිනය (නවතම පළමුව)';

  @override
  String get adminRepoSortNameAsc => 'අකාරාදී (A සිට Z)';

  @override
  String get adminRepoSortNameDesc => 'අකාරාදී (Z සිට A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'සේවාදායක විශ්ලේෂණ පූරණය වෙමින්... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'මූලාශ්‍රයට ගැළපෙන';

  @override
  String get imdbTop250Movies => 'IMDb හොඳම චිත්‍රපට 250';

  @override
  String get imdbTop250TvShows => 'IMDb හොඳම රූපවාහිනී වැඩසටහන් 250';

  @override
  String get imdbMostPopularMovies => 'IMDb වඩාත් ජනප්‍රිය චිත්‍රපට';

  @override
  String get imdbMostPopularTvShows => 'IMDb වඩාත් ජනප්‍රිය රූපවාහිනී වැඩසටහන්';

  @override
  String get imdbLowestRatedMovies => 'IMDb අඩුම ශ්‍රේණිගත චිත්‍රපට';

  @override
  String get imdbTopEnglishMovies => 'IMDb හොඳම ශ්‍රේණිගත ඉංග්‍රීසි චිත්‍රපට';

  @override
  String get addToWatchlist => 'නැරඹුම් ලැයිස්තුවට එක් කරන්න';

  @override
  String get removeFromWatchlist => 'නැරඹුම් ලැයිස්තුවෙන් ඉවත් කරන්න';

  @override
  String get watchlistUpdateFailed =>
      'නැරඹුම් ලැයිස්තුව යාවත්කාලීන කිරීමට නොහැකි විය';

  @override
  String get adminSearchParameters => 'සෙවුම් පරාමිතීන්';

  @override
  String get adminCurrentMetadata => 'වත්මන් පාරදත්ත';

  @override
  String get adminLabelYear => 'වසර';

  @override
  String get adminReplaceImages => 'පවතින රූප ප්රතිස්ථාපනය කරන්න';

  @override
  String get adminBackToSearch => 'සෙවුම් නිර්ණායක වෙත ආපසු';

  @override
  String get grouping => 'කාණ්ඩගත කිරීම';

  @override
  String get groupByType => 'වර්ගය අනුව කණ්ඩායම් කරන්න';

  @override
  String get playlistTypes => 'ධාවන ලැයිස්තු වර්ග';

  @override
  String get playlistTypeVideo => 'වීඩියෝ';

  @override
  String get playlistTypeMusicVideo => 'සංගීත වීඩියෝ';

  @override
  String get playlistTypeAudio => 'ශ්රව්ය (සංගීතය)';

  @override
  String get playlistTypeAudiobook => 'ශ්‍රව්‍ය පොත';

  @override
  String get playlistTypeBook => 'පොත';

  @override
  String get playlistTypePhoto => 'ඡායාරූපය';

  @override
  String get playlistTypeMixed => 'මිශ්ර';

  @override
  String get videoPlaylistsSection => 'වීඩියෝ ධාවන ලැයිස්තු';

  @override
  String get musicVideoPlaylistsSection => 'සංගීත වීඩියෝ ධාවන ලැයිස්තු';

  @override
  String get audioPlaylistsSection => 'ශ්‍රව්‍ය ධාවන ලැයිස්තු';

  @override
  String get audiobookPlaylistsSection => 'ශ්රව්ය පොත් ධාවන ලැයිස්තු';

  @override
  String get bookPlaylistsSection => 'පොත් ධාවන ලැයිස්තු';

  @override
  String get photoPlaylistsSection => 'ඡායාරූප ධාවන ලැයිස්තු';

  @override
  String get mixedPlaylistsSection => 'මිශ්ර ධාවන ලැයිස්තු';

  @override
  String get currentTime => 'වත්මන් වේලාව';

  @override
  String get playbackTimeDisplay => 'ප්රගති තීරුවේ වේලාව';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'පසුධාවන ප්රගති තීරුව වටා පෙන්වන වේලා ලේබල තෝරන්න.';

  @override
  String get playbackTimeTotal => 'මුළු කාලසීමාව';

  @override
  String get playbackTimeRemaining => 'ඉතිරි කාලය';

  @override
  String get playbackTimeEndsAt => 'අවසන් වන වේලාව';

  @override
  String get playbackTimeElapsed => 'ගත වූ කාලය';

  @override
  String get playbackTimeVideoSection => 'වීඩියෝ වාදකය';

  @override
  String get playbackTimeMusicSection => 'සංගීත වාදකය';

  @override
  String get playbackTimeSlotDescription =>
      'මෙහි පෙන්වන දේ තෝරන්න, නැතහොත් එය සඟවන්න.';

  @override
  String get playbackTimeAboveBarLeft => 'තීරුවට ඉහළින්, වම';

  @override
  String get playbackTimeAboveBarCenter => 'තීරුවට ඉහළින්, මැද';

  @override
  String get playbackTimeAboveBarRight => 'තීරුවට ඉහළින්, දකුණ';

  @override
  String get playbackTimeBelowBarLeft => 'තීරුවට පහළින්, වම';

  @override
  String get playbackTimeBelowBarCenter => 'තීරුවට පහළින්, මැද';

  @override
  String get playbackTimeBelowBarRight => 'තීරුවට පහළින්, දකුණ';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'සංගීත ප්රගති තීරුවේ දකුණු පසින් පෙන්වන දේ තෝරන්න.';

  @override
  String get groupByTitle => 'කණ්ඩායම් කරන ආකාරය';

  @override
  String get groupByDecade => 'දශකය (වසර)';

  @override
  String get groupByParentalRating => 'දෙමාපිය ශ්රේණිගත කිරීම';

  @override
  String get groupByStudio => 'චිත්රාගාරය';

  @override
  String get showAlphabeticalFilters => 'හෝඩිය පෙන්වන්න';

  @override
  String get libraryFolderView => 'ෆෝල්ඩර දසුන';

  @override
  String get personalRatingStyle => 'පුද්ගලික ශ්රේණිගත කිරීමේ විලාසය';

  @override
  String get personalRatingThumbs => 'කැමතියි / අකමැතියි';

  @override
  String get personalRatingStars => 'තරු 5';

  @override
  String get personalRatingNumeric => '10 න් සංඛ්යාත්මක අගය';

  @override
  String get personalRatingIntervals => 'ශ්රේණිගත කිරීමේ පරතර';

  @override
  String get personalRatingIntervalWhole => 'පූර්ණ (1)';

  @override
  String get personalRatingIntervalHalf => 'අර්ධ (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'හතරෙන් එක (0.25)';

  @override
  String get rate => 'ශ්රේණිගත කරන්න';

  @override
  String get like => 'කැමතියි';

  @override
  String get dislike => 'අකමැතියි';

  @override
  String get personalRatingClear => 'ශ්රේණිගත කිරීම ඉවත් කරන්න';

  @override
  String get personalRatingRated => 'ශ්රේණිගත කළ';

  @override
  String get personalRatingMine => 'මගේ ශ්රේණිගත කිරීම';

  @override
  String get personalRatingSaveFailed => 'ශ්රේණිගත කිරීම සුරැකීමට නොහැකි විය';

  @override
  String get increase => 'වැඩි කරන්න';

  @override
  String get decrease => 'අඩු කරන්න';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'නරඹමින් පවතින';

  @override
  String get filterUnreleased => 'නිකුත් නොවූ';

  @override
  String get filterTrailers => 'ට්‍රේලර්';

  @override
  String get filterExtras => 'අමතර';

  @override
  String get filterThemeSongs => 'තේමා ගීත';

  @override
  String get filterThemeVideos => 'තේමා වීඩියෝ';

  @override
  String get source => 'මූලාශ්රය';

  @override
  String get years => 'වසර';

  @override
  String get audioLanguage => 'ශ්රව්ය භාෂාව';

  @override
  String get subtitleLanguage => 'උපසිරැසි භාෂාව';

  @override
  String get clearFilters => 'පෙරහන් ඉවත් කරන්න';

  @override
  String get seerrShortcutsRow => 'Seerr ගවේෂණය';

  @override
  String get seerrReleased => 'නිකුත් වූ';

  @override
  String get seerrMinRating => 'අවම ශ්රේණිගත කිරීම';

  @override
  String get seerrMinVotes => 'අවම ඡන්ද ගණන';

  @override
  String get seerrOriginalLanguage => 'මුල් භාෂාව';

  @override
  String get seerrRuntime => 'ධාවන කාලය';

  @override
  String get seerrStatusReturning => 'නැවත පැමිණෙන';

  @override
  String get seerrStatusPlanned => 'සැලසුම් කළ';

  @override
  String get seerrStatusInProduction => 'නිෂ්පාදනය වෙමින්';

  @override
  String get seerrStatusCanceled => 'අවලංගුයි';

  @override
  String get seerrStatusPilot => 'නියමු කොටස';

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
  String get subtitleHdrSeparate => 'වෙනම HDR විලාසය';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'SDR වලට වඩා HDR හි සුදු වර්ණය ඉතා දීප්තිමත් බැවින්, මෙහි මඳක් අඳුරු විලාසයක් යෙදීමෙන් අධික දීප්තිය වළක්වා ගත හැක';

  @override
  String get subtitleBold => 'තද අකුරු';

  @override
  String get subtitleStrokeWidth => 'අකුරු දාරයේ ඝනකම';

  @override
  String get subtitleFont => 'අකුරු වර්ගය';

  @override
  String get subtitleFontDescription =>
      'අකුරු වර්ග ඔබ පළමු වරට තෝරන විට Google Fonts වෙතින් බාගත වේ';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font බාගත කිරීමට නොහැකි විය';
  }

  @override
  String get subtitleShadow => 'අකුරු සෙවණැල්ල';

  @override
  String get subtitleShadowIntensity => 'සෙවණැලි තීව්රතාව';

  @override
  String get subtitleShadowOffset => 'සෙවණැලි දුර';

  @override
  String get subtitleShadowBlur => 'සෙවණැලි බොඳවීම';

  @override
  String get scrollSensitivity => 'ස්ක්රෝල් සංවේදීතාව';

  @override
  String get scrollSensitivitySubtitle =>
      'මවුස් රෝදයේ එක් පියවරකින් ස්ක්රෝල් වන දුර';

  @override
  String get mediaDetailsAndSpoilers => 'මාධ්ය විස්තර සහ කතා හෙළිදරව්';

  @override
  String get openTrailersExternally => 'පූර්ව දර්ශන බාහිර යෙදුමක විවෘත කරන්න';

  @override
  String get openTrailersExternallySubtitle =>
      'ඇතුළත් වාදකය වෙනුවට YouTube යෙදුමේ හෝ බ්රවුසරයේ පූර්ව දර්ශන විවෘත වේ';

  @override
  String get hideDetailsMediaDescription => 'මාධ්ය විස්තරය සඟවන්න';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'චිත්රපටයේ හෝ කොටසේ විස්තර පෙළ සඟවන්න.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'මාධ්ය විස්තර පෙන්වීම මාරු කරන්න';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'විවිධ විස්තර පිටුවල මාධ්ය විස්තර සඟවන්න.';

  @override
  String get mediaDescriptionVisibilityTitle => 'මාධ්ය විස්තර පෙන්වීම';

  @override
  String get hideMediaDescriptionMovie => 'චිත්රපට පිටු';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'චිත්රපට විස්තර පිටුවල විස්තර සඟවන්න';

  @override
  String get hideMediaDescriptionShow => 'කතා මාලා පිටු';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'රූපවාහිනී කතා මාලා විස්තර පිටුවල විස්තර සඟවන්න';

  @override
  String get hideMediaDescriptionSeason => 'වාර පිටු';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'වාර විස්තර පිටුවල විස්තර සඟවන්න';

  @override
  String get hideMediaDescriptionEpisode => 'කොටස් පිටු';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'කොටස් විස්තර පිටු, වාර කොටස් ලැයිස්තු සහ වාදක පැනලයේ විස්තර සඟවන්න';

  @override
  String get hideMediaDescriptionBoxSet => 'එකතු පිටු';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'එකතු සහ බොක්ස් සෙට් පිටුවල විස්තර සඟවන්න';

  @override
  String get detailUseSeriesThumbnails => 'කතා මාලා සිඟිති රූප භාවිත කරන්න';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Classic විස්තර පිටුවේ ඇති සියලුම සිඟිති රූප කතා මාලාවේ සිඟිති රූපයෙන් ප්රතිස්ථාපනය කරන්න';

  @override
  String get minimalistEpisodeDetails => 'සරල කොටස් විස්තර';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'සරල දසුනේ කොටස් කාඩ්පත් මත එක් එක් කොටසේ විස්තරය, ධාවන කාලය සහ ප්රගතිය පෙන්වන්න.';

  @override
  String get hideHomeMediaDescription => 'මාධ්ය විස්තරය සඟවන්න';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'චිත්රපටයේ හෝ කොටසේ විස්තර පෙළ සඟවන්න.';

  @override
  String get hideHomeWatchProgress => 'නැරඹුම් ප්රගතිය සඟවන්න';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'ඔබ නැරඹීම ආරම්භ කළ පෝස්ටර්වල ප්රගති තීරුව සඟවන්න.';

  @override
  String get hideHomeUnwatchedCount => 'නොනැරඹූ ගණන සඟවන්න';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'නැරඹීමට ඉතිරි කොටස් ගණන පෙන්වන ලාංඡනය සඟවන්න.';

  @override
  String get continueWatchingAndNextUpHeader => 'දිගටම බලන්න සහ මීළඟට';

  @override
  String get setupSkip => 'සැකසීම මඟහරින්න';

  @override
  String get setupNavbarQuestion => 'සංචාලන තීරුව තිබිය යුත්තේ කොතැනද?';

  @override
  String get setupMediaBarQuestion =>
      'ඔබේ මුල් තිරයේ ඉහළ කොටස කෙසේ දිස්විය යුතුද?';

  @override
  String get setupHomeRowsQuestion => 'ඔබේ පේළි කෙසේ දිස්විය යුතුද?';

  @override
  String get setupDetailQuestion =>
      'චිත්රපටයක් හෝ කතා මාලාවක් විවෘත කළ විට එය කෙසේ දිස්විය යුතුද?';

  @override
  String get setupTourQuestion => 'සියල්ල සූදානම්. මෙහි තවත් ඇති දේ මෙන්න.';

  @override
  String get setupPlaybackLanguages => 'පසුධාවන භාෂා';

  @override
  String get setupOptional => 'විකල්ප';

  @override
  String get setupStyleClassic => 'සම්භාව්‍ය';

  @override
  String get setupStyleModern => 'නවීන';

  @override
  String get setupRowsClassicHint =>
      'සංයුක්තයි. තිරයේ එකවර පේළි වැඩි ගණනක් පෙනේ.';

  @override
  String get setupRowsModernHint => 'පහළින් මාතෘකා සහිත වඩා විශාල කාඩ්පත්.';

  @override
  String get setupRowsCarouselHint =>
      'යටින් විශාල විස්තර පුවරුවක් සහිත පෝස්ටර.';

  @override
  String get setupDetailClassicHint => 'සියල්ල තනි තීරුවක මැදින් පෙන්වයි.';

  @override
  String get setupDetailModernHint =>
      'නළු නිළියන් සහ අමතර විශේෂාංග සඳහා ටැබ් සහිත සිනමාත්මක පෙනුමක්.';

  @override
  String get setupStyleSpotlight => 'විශේෂ දසුන';

  @override
  String get setupDetailSpotlightHint =>
      'ප්රධාන රූපය මුල් කරගත්, නළු නිළියන් සහ අමතර දේ සඳහා උත්පතන කාඩ්පත් සහිත දසුන.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'සම්පූර්ණ තිරයේ, ටැබ් වෙනුවට කොටස් එක පිට එක පෙළගස්වා ඇත.';

  @override
  String get setupStyleMinimalist => 'සරල';

  @override
  String get setupDetailMinimalistHint =>
      'ප්රධාන රූපය, එක් වාදන බොත්තමක් සහ කොටස්.';

  @override
  String get setupStyleStage => 'වේදිකාව';

  @override
  String get setupDetailStageHint =>
      'පෝස්ටරය ඉදිරියෙන්ද, වාදන බොත්තම ඊට පහළින්ද, විස්තර ඊට පසෙකින්ද පිහිටයි.';

  @override
  String get setupStylePremiere => 'මංගල දර්ශනය';

  @override
  String get setupDetailPremiereHint =>
      'මාතෘකාව පූර්ණ තිර පසුබිම් රූපයක මැදින්ද, අනෙක් සියල්ල පිටුවේ පහළටද පිහිටයි.';

  @override
  String get setupStyleQuickLook => 'ඉක්මන් දසුන';

  @override
  String get setupDetailQuickLookHint =>
      'ඔබ සිටි තිරය මතම විවෘත වන, වාදනය සහ මූලික තොරතුරු ඇතුළත් පැනලයක්; එක් වරක් එබීමෙන් සම්පූර්ණ පිටුවට පිවිසිය හැක.';

  @override
  String get setupStyleFrost => 'තුහින';

  @override
  String get setupDetailFrostHint =>
      'බොඳ කළ රූපය මත වීදුරු කවුළුවක මාතෘකාවද, බොත්තම්වලට පහළින් ටැබ්ද පිහිටයි.';

  @override
  String get setupStyleMarquee => 'මාකී';

  @override
  String get setupDetailMarqueeHint =>
      'මාතෘකාවට ඉහළින් ආලෝකමත් ටැබ්, වාදනය කිරීමට ටිකට් පතක්, සහ පිටුවේ එක් එක් කොටස තමන්ගේම ටැබ් එකක් යටතේ.';

  @override
  String get marqueeNowShowing => 'දැන් තිරගත වේ';

  @override
  String get marqueeDirectorsWriters => 'අධ්යක්ෂවරුන් සහ තිර රචකයන්';

  @override
  String get marqueePartOf => 'ඇතුළත් එකතු';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'මෙම උපාංගයේ සෘජු වාදනය';

  @override
  String get marqueeEpisodeDetails => 'කොටසේ විස්තර';

  @override
  String get marqueeOpenSeason => 'වාරය විවෘත කරන්න';

  @override
  String get marqueeNowReading => 'දැන් කියවමින්';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, පොත $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'පරිච්ඡේද $count න් $number';
  }

  @override
  String get marqueePerson => 'පුද්ගලයා';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'මාතෘකා $count ක',
      one: 'මාතෘකා $count ක',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'ළඟදීම';

  @override
  String get marqueeNotInLibrary => 'ඔබේ පුස්තකාලයේ නැත';

  @override
  String marqueeRequestedOn(String date) {
    return '$date දින ඉල්ලන ලදී';
  }

  @override
  String get marqueeArtist => 'කලාකරු';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'අයිතම $count',
      one: 'අයිතම $count',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'චිත්රපට $count',
      one: 'චිත්රපට $count',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$count න් $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'ඔබේ පුස්තකාලයේ $count ක්';
  }

  @override
  String get marqueeDirectPlayNo => 'මෙම උපාංගයේ ට්රාන්ස්කෝඩ් වේ';

  @override
  String get setupNavbarStyleQuestion => 'පහළ තීරුව දිස්විය යුත්තේ කෙසේද?';

  @override
  String get setupTopNavbarStyleQuestion => 'ඉහළ තීරුව කෙසේ දිස්විය යුතුද?';

  @override
  String get setupSidebarStyleQuestion => 'පැති තීරුව කෙසේ දිස්විය යුතුද?';

  @override
  String get setupNavbarStyleDockHint =>
      'සෑම ටැබ් එකක් යටින්ම නම් සහිත පාවෙන වටකුරු තීරුවක්.';

  @override
  String get setupNavbarStyleSplitHint =>
      'සොයන්න සඳහා වෙනම බොත්තමක් ලැබෙන අතර, ඔබ ස්ක්රෝල් කරන විට තීරුව කුඩා වේ.';

  @override
  String get setupNavbarStyleStripHint =>
      'පහළ දාරය දිගේ සම්පූර්ණ පළලින් යුත් තීරුවක්.';

  @override
  String get setupPickALook => 'පෙනුමක් තෝරන්න';

  @override
  String get setupTourMoreHeader => 'සැකසුම් තුළ තවත් බොහෝ දේ ඇත';

  @override
  String get setupTourBulletRequests => 'Seerr ඉල්ලීම්';

  @override
  String get setupTourBulletThemes => 'අභිරුචි තේමා';

  @override
  String get setupTourBulletDownloads => 'නොබැඳි බාගත කිරීම්';

  @override
  String get setupTourBulletMore => 'සහ තවත් බොහෝ දේ';

  @override
  String setupStepOf(int current, int total) {
    return 'පියවර $total න් $current';
  }

  @override
  String get setupCurrent => 'වත්මන්';

  @override
  String get setupMoonbaseTitle => 'ඔබේ සේවාදායකයට Moonbase එක් කරන්න';

  @override
  String get setupMoonbaseHint =>
      'Moonfin හි තවත් විශේෂාංග විවෘත කරන, නොමිලේ ලැබෙන සේවාදායක ප්ලගිනයක්';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase නොමිලේ වන අතර ඔබේ සේවාදායකයේ ක්රියාත්මක වේ. එය සමඟ Moonfin වෙත ලැබෙන්නේ:';

  @override
  String get setupMoonbaseAskAdmin =>
      'මෙය ස්ථාපනය කළ හැක්කේ සේවාදායක පරිපාලකයෙකුට පමණි. මෙම සබැඳිය ඔවුන්ට යවන්න.';

  @override
  String get setupMoonbaseManualSteps =>
      'ස්ථාපනය කිරීමට ඔබේ සේවාදායකයේ පියවර කිහිපයක් අවශ්ය වේ. ඒ සියල්ල මෙම සබැඳියේ ඇත.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase ස්ථාපනය කරමින්...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase ස්ථාපනය කර ඇත. සේවාදායකය නැවත ආරම්භ වන විට එය සක්රිය වන අතර, දැනට වාදනය වන දේ නවතිනු ඇත.';

  @override
  String get setupMoonbaseRestarting =>
      'සේවාදායකය නැවත ආරම්භ වෙමින් පවතී. එය නැවත ක්රියාත්මක වූ පසු Moonbase සක්රිය වේ.';

  @override
  String get moonbaseFeatureSync => 'ඔබේ උපාංග හරහා සැකසුම් සමමුහුර්ත කෙරේ';

  @override
  String get moonbaseFeatureRatings => 'අමතර ශ්රේණිගත කිරීම් සහ TMDB විචාර';

  @override
  String get moonbaseFeatureRows => 'ඔබේ ප්රියතම ලැයිස්තුවලින් අභිරුචි පේළි';

  @override
  String get moonbaseFeatureGames => 'සමමුහුර්ත කළ සුරැකුම් සහිත රෙට්රෝ ක්රීඩා';

  @override
  String get moonbaseFeatureCalendar =>
      'ඉදිරියේදී පැමිණෙන දෑ පිළිබඳ දින දර්ශනයක්';

  @override
  String get moonbaseFeatureCollections => 'සෑම එකතුවක් සඳහාම ඔබේම පෙළගැස්ම';

  @override
  String get moonbaseFeatureMessages => 'ඔබේ සේවාදායක පරිපාලකගෙන් ලැබෙන පණිවිඩ';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase ස්ථාපනය කළ නොහැකි විය. $error';
  }

  @override
  String get setupTvHint =>
      'පෙරදසුන් කිරීමට ඉහළ සහ පහළ · තේරීමට OK · මඟහැරීමට දෙවරක් ආපසු';

  @override
  String get setupNavbarTopHint => 'තිරයේ ඉහළින් ටැබ්.';

  @override
  String get setupNavbarLeftHint => 'වම් පසින් පහළට ඇති සිහින් අයිකන තීරුවක්.';

  @override
  String get setupNavbarBottomHint =>
      'මාපටැඟිල්ලට පහසුවෙන් ළඟා විය හැකි ලෙස පහළ දාරය දිගේ ටැබ් පිහිටයි.';

  @override
  String get setupMediaBarMoonfinHint =>
      'මාතෘකාව, විස්තර සහ සාරාංශය උඩින් පෙනෙන විශාල රූප.';

  @override
  String get setupMediaBarMakdHint => 'විශාල මාතෘකා ලාංඡනයක් සහිත පුළුල් රූප.';

  @override
  String get setupMediaBarBookshelfHint =>
      'මාතෘකා පොත් කොඳු ලෙස රාක්කයේ අසුරා, විශේෂිත මාතෘකාව ඉදිරියට පෙනෙන සේ තබා ඇත.';

  @override
  String get setupMediaBarGalleryHint =>
      'විශේෂිත මාතෘකාව විවෘතව පෙන්වා, ඊළඟ කිහිපය ඒ අසල පෙළගස්වා ඇත.';

  @override
  String get setupMediaBarBannerHint =>
      'ඔබේ පේළිවලට ඉහළින් ඇති උසින් අඩු බැනරයක්; එමඟින් තවත් පේළි තිරයේ දැකගත හැක.';

  @override
  String get setupMediaBarAyaHint =>
      'රාමු කළ පුවරුවක ප්රධාන රූපය මුලින්ම, ඊට පහළින්ම ඔබේ පේළි.';

  @override
  String get setupMediaBarOffHint =>
      'විශේෂාංග ප්රදේශයක් නැත. මුල් පිටුව කෙළින්ම ඔබේ පේළි වෙත විවෘත වේ.';

  @override
  String get runSetupAgain => 'පිහිටුවීම නැවත ක්රියාත්මක කරන්න';

  @override
  String get serverMessages => 'පණිවිඩ';

  @override
  String get serverMessagesEmpty => 'ඔබේ සේවාදායකයෙන් තවම පණිවිඩ ලැබී නැත';

  @override
  String get serverMessagesMarkAllRead => 'සියල්ල කියවූ ලෙස සලකුණු කරන්න';

  @override
  String get serverMessagesShowButton => 'පණිවිඩ බොත්තම පෙන්වන්න';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'ඔබේ සේවාදායක පරිපාලකයා එවන පණිවිඩ සඳහා මෙනුවට බොත්තමක් එක් කරයි';

  @override
  String get showBookDiscoverTab => 'පොත් පුස්තකාල ගවේෂණය පෙන්වන්න';

  @override
  String get showBookDiscoverTabDescription =>
      'ඔබේ පොත් සහ ශ්රව්ය පොත් පුස්තකාලවල Open Library සහ LibriVox මාතෘකා පිරික්සන්න';

  @override
  String get bookFoldersAsSeries => 'පොත් ෆෝල්ඩර පොත් මාලා ලෙස සලකන්න';

  @override
  String get bookFoldersAsSeriesDescription =>
      'එක් එක් පොතේ මෙටාදත්ත මත රඳා නොසිට, පොත් ඇති ෆෝල්ඩර කතා මාලා ලෙස සලකන්න';

  @override
  String get autoDownloadNewEpisodes => 'නව කොටස් ස්වයංක්රීයව බාගන්න';

  @override
  String get autoDownloadStop => 'ස්වයංක්රීය බාගත කිරීම නවත්වන්න';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වරකට නොනැරඹූ $count ක් දක්වා නව කොටස් බාගනී',
      one: 'වරකට නොනැරඹූ $count ක් දක්වා නව කොටස් බාගනී',
      zero: 'සෑම නව කොටසක්ම බාගනී',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'ක්රියාත්මකයි • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'ට්රාන්ස්කෝඩ් කළ ගුණාත්මකතා බාගත වන්නේ Moonfin විවෘතව තිබෙන විට පමණි. මුල් ගුණාත්මකතාව පසුබිමේද බාගත වේ.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'බාධාවකින් පසු ට්රාන්ස්කෝඩ් කළ බාගත කිරීම් නැවත ඇරඹිය නොහැකි අතර මුල සිට ආරම්භ වේ. මුල් ගුණාත්මකතාව නැවත ඇරඹිය හැක.';

  @override
  String get autoDownloadForegroundOnly =>
      'බාගත වන්නේ Moonfin විවෘතව ඇති විට පමණි';

  @override
  String get autoDownloadQualityTitle => 'ස්වයංක්රීය බාගත කිරීමේ ගුණාත්මකතාව';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title සඳහා ස්වයංක්රීය බාගත කිරීම සක්රිය කරන ලදී';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title සඳහා ස්වයංක්රීය බාගත කිරීම නවත්වන ලදී';
  }

  @override
  String get smartDownloadsSection => 'ස්මාර්ට් බාගත කිරීම්';

  @override
  String get smartDownloadsEnable => 'මීළඟ කොටස් බාගන්න';

  @override
  String get smartDownloadsEnableDescription =>
      'ඔබ ඕනෑම උපාංගයකින් කොටසක් නරඹා අවසන් කළ විට, Moonfin මීළඟ කොටස් බාගනී. එසේ බාගන්නා කොටස් නැරඹූ පසු මකා දමනු ලැබේ.';

  @override
  String get smartDownloadsKeepReady => 'බාගත කර තබා ගත යුතු කොටස්';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'මීළඟ කොටස් $count බාගත කර තබා ගනී',
      one: 'මීළඟ කොටස් $count බාගත කර තබා ගනී',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'දැනටමත් බාගත කළ කොටස් ඔබේ උපාංගයේම පවතී. නව සංඛ්යාව ඉදිරි බාගත කිරීම් සඳහා අදාළ වේ.';

  @override
  String get autoDownloadSection => 'ස්වයංක්රීය බාගත කිරීම්';

  @override
  String get autoDownloadEnable => 'ස්වයංක්රීය බාගත කිරීම් සක්රිය කරන්න';

  @override
  String get autoDownloadEnableSubtitle =>
      'ඔබ අනුගමනය කරන කතා මාලාවල නව කොටස් බාගනී. දැනට ඇති කොටස් තවමත් අතින් බාගත කළ හැක.';

  @override
  String get autoDownloadKeepUnwatched => 'නොනැරඹූ කොටස් තබා ගන්න';

  @override
  String get autoDownloadKeepAll => 'සියල්ල';

  @override
  String get autoDownloadDelete => 'බාගත කළ කොටස් මකන්න';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'ඔබ අනුගමනය කරන කතා මාලා සඳහා බාගත කළ කොටස් නැරඹීමෙන් පසු ඉවත් කළ යුතු වේලාව';

  @override
  String get removeWatchedDownloads => 'නැරඹූ බාගත කිරීම් ඉවත් කරන්න';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'ඔබ විසින්ම බාගත කළ කොටස් සහ චිත්රපට ඉවත් කළ යුතු වේලාව. මෙය සක්රිය කළ පසු නරඹන ඒවා පමණක් ඉවත් කෙරේ';

  @override
  String get removeWatchedAsk => 'මගෙන් අසන්න';

  @override
  String get deleteFinishedDownloadTitle => 'මෙම බාගත කිරීම මකන්නද?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'ඔබ $title නරඹා අවසන් කළා. ඉඩ ලබා ගැනීමට එහි බාගත කිරීම මකන්න, නැතහොත් එය තබාගෙන නැවත ඇසීම නවත්වන්න.';
  }

  @override
  String get notNow => 'දැන් නොවේ';

  @override
  String get keepDownloaded => 'බාගත කර තබා ගන්න';

  @override
  String get keepDownloadedSubtitle =>
      'නැරඹූ පසු මෙය කිසි විටෙකත් ස්වයංක්රීයව ඉවත් නොකරන්න';

  @override
  String get autoDownloadDeleteNever => 'කවදාවත් නැහැ';

  @override
  String get autoDownloadDeleteImmediately => 'නැරඹූ වහාම';

  @override
  String get autoDownloadDeleteAfterDay => 'නැරඹීමෙන් දින 1 කට පසු';

  @override
  String get autoDownloadDeleteAfterWeek => 'නැරඹීමෙන් සති 1 කට පසු';

  @override
  String get autoDownloadBackgroundRefresh => 'පසුබිමේදී පරීක්ෂා කරන්න';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin වසා ඇති විට වරින් වර නව කොටස් සඳහා පරීක්ෂා කිරීමට පද්ධතියට ඉඩ දෙන්න';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin සඳහා Background App Refresh අක්රිය කර ඇත. iOS සැකසුම් වලින් එය සක්රිය කරන්න.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android සැකසුම් වල Moonfin සඳහා පසුබිම් භාවිතය සීමා කර ඇත.';

  @override
  String get autoDownloadCheckNow => 'දැන් පරීක්ෂා කරන්න';

  @override
  String get autoDownloadChecking => 'පරීක්ෂා කරමින්...';

  @override
  String get autoDownloadNeverChecked => 'තවම පරීක්ෂා කර නැත';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: 'කොටස් $queued ක් පෝලිමේ ඇත',
      one: 'කොටස් $queued ක් පෝලිමේ ඇත',
      zero: 'අලුත් කිසිවක් නැත',
    );
    return 'අවසන් පරීක්ෂාව $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'අවසන් පරීක්ෂාව ($when) අසාර්ථක විය: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'අනුගමනය කරන කතා මාලා';

  @override
  String get autoDownloadNoSubscriptions =>
      'කතා මාලාවක් විවෘත කර එහි බාගත කිරීමේ මෙනුවෙන් \"නව කොටස් ස්වයංක්රීයව බාගන්න\" තෝරන්න';

  @override
  String get autoDownloadRemove => 'අනුගමනය කිරීම නවත්වන්න';

  @override
  String get autoDownloadStorageFull => 'ගබඩා ඉඩ ප්රමාණවත් නැත';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi සඳහා රැඳී සිටිමින්';

  @override
  String get downloadNotificationRunning => 'බාගත කිරීම';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'බාගනිමින් ($done/$total)';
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
      other: 'බාගත කිරීම් සම්පූර්ණයි',
      one: 'බාගත කිරීම් සම්පූර්ණයි',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name නොබැඳිව සුරකින ලදී';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'නොබැඳි භාවිතය සඳහා අයිතම $count ක් සුරකින ලදී',
      one: 'නොබැඳි භාවිතය සඳහා අයිතම $count ක් සුරකින ලදී',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කොටස් $count',
      one: 'කොටස් $count',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'බාගත කිරීම අසාර්ථක විය';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'දුරස්ථ පණිවිඩය';

  @override
  String get serverMessagesNotificationReceived => 'පණිවිඩයක් ලැබුණි';

  @override
  String get downloadStorageLimitReached =>
      'ගබඩා සීමාවට ළඟා විය. ඉඩ නිදහස් කරන්න හෝ සීමාව වැඩි කරන්න.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'ගබඩා ඉඩ ප්රමාණවත් නැත: $needed අවශ්යයි, $free ඉතිරිව ඇත';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'නව කොටස් සඳහා ගබඩා ඉඩ ප්රමාණවත් නැත';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කොටස් $count ක් ඉඩකඩ ලැබෙනතුරු රැඳී සිටී.',
      one: 'කොටස් $count ක් ඉඩකඩ ලැබෙනතුරු රැඳී සිටී.',
    );
    return '$_temp0 ඉඩ හිස් කරන්න හෝ බාගත කිරීමේ සීමාව වැඩි කරන්න.';
  }

  @override
  String get pageTransitions => 'පිටු සංක්රාන්ති';

  @override
  String get pageTransitionsSubtitle =>
      'පිටු අතර මාරු වන විට මැකී යාමේ කාලය සකසයි';

  @override
  String get navigationSpeed => 'සංචාලන වේගය';

  @override
  String get navigationSpeedSubtitle =>
      'අයිතම සහ පේළි අතර තේරීම් දර්ශකය ගමන් කරන වේගය සකසයි';

  @override
  String get modernCardsTransitionSpeed => 'නවීන කාඩ්පත් මාරු වීමේ වේගය';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'ඉස්මතු කළ නවීන කාඩ්පත් විශාල වන විට සජීවිකරණ වේගය සකසයි';

  @override
  String get animationSpeedExtraSlow => 'ඉතා මන්දගාමී';

  @override
  String get animationSpeedSlow => 'මන්දගාමී';

  @override
  String get animationSpeedMedium => 'මධ්යම';

  @override
  String get animationSpeedFast => 'වේගවත්';

  @override
  String get animationSpeedOff => 'අක්‍රියයි';

  @override
  String get pageTransitionFadeNone => 'මැකී යාමක් නැත';

  @override
  String get pageTransitionFadeShort => 'කෙටි මැකී යාම';

  @override
  String get pageTransitionFadeMedium => 'මධ්යම මැකී යාම';

  @override
  String get pageTransitionFadeLong => 'දිගු මැකී යාම';

  @override
  String get siriRemoteSwipeSensitivity => 'ටච්පෑඩ් ස්වයිප් සංවේදීතාව';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote ටච්පෑඩ් එකේ එක් ස්වයිප් එකකින් තේරීම ගමන් කරන දුර';

  @override
  String get appleTvHomeScreen => 'Apple TV මුල් තිරය';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Moonfin අයිකනය තේරූ විට Apple TV මුල් තිරයේ එයට ඉහළින් පෙන්වන දෑ. මෙම සැකසුම මෙම උපාංගයේ පමණක් පවතී.';

  @override
  String get topShelfLatestMedia => 'නවතම මාධ්ය';

  @override
  String get topShelfAppBanner => 'Moonfin බැනරය';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Dynamic Island එකට වීඩියෝව වැසීම වළක්වන්න';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'තිරස් අතට නරඹන විට කැමරා කොටස තිරයේ එක් දාරයක් ආවරණය කරයි. මෙමඟින් රූපය එයට වඩා ඇතුළතින් තබන අතර, එය බලපාන්නේ එතරම් පළල වීඩියෝ සඳහා පමණි.';

  @override
  String get bottomNavbarStyle => 'පහළ තීරුවේ විලාසය';

  @override
  String get bottomNavbarStyleDock => 'ඩොක්';

  @override
  String get bottomNavbarStyleSplit => 'වෙන් කළ';

  @override
  String get bottomNavbarStyleStrip => 'තීරුව';

  @override
  String get bottomNavbarTabs => 'පහළ තීරුවේ ටැබ්';

  @override
  String get bottomNavbarTabsDescription =>
      'මුල් පිටුව සහ ඔබ අතර ටැබ් 3 ක් දක්වා අමුණන්න. අනෙක් සියල්ල පහළ තීරු මධ්යස්ථානයේ ඇත.';

  @override
  String get bottomNavbarTabsAutomatic => 'ස්වයංක්‍රීය';

  @override
  String get bottomNavbarTabsPinned => 'ඇමුණූ ටැබ්';

  @override
  String get bottomNavbarTabsAvailable => 'ලබා ගත හැක';

  @override
  String get bottomNavbarTabsReset => 'ස්වයංක්රීය ලෙස නැවත සකසන්න';

  @override
  String get bottomNavbarTabsLimit =>
      'ඔබට ටැබ් 3 ක් දක්වා ඇමිණිය හැක. තවත් එකක් ඇමිණීමට එකක් ඉවත් කරන්න.';

  @override
  String get bottomNavbarTabTurnedOff => 'බොත්තම් යටතේ අක්රිය කර ඇත';

  @override
  String get bottomNavbarSplitSearchNote =>
      'වෙන් කළ විලාසයේදී, සොයන්න සඳහා සැමවිටම වෙනම බොත්තමක් ඇත.';

  @override
  String get bottomNavbarButtonsNote =>
      'පහළ තීරු මධ්යස්ථානයේ පෙන්වන දෑ සහ පහළ තීරුවට ඇමිණිය හැකි ටැබ් මේවායින් තීරණය වේ. දැනටමත් තීරුවේ ඇති ටැබ් මෙහි ලැයිස්තුගත කර නැත.';

  @override
  String get navYou => 'ඔබ';

  @override
  String get cinemaSkipPrerolls => 'සිනමා ප්රකාරය මඟහැරීමේ බොත්තම';

  @override
  String get cinemaSkipPrerollsDescription =>
      'සිනමා මාදිලියේ පූර්ව දර්ශන, වෙළඳ දැන්වීම් සහ වෙනත් පෙර වීඩියෝ අතරතුර \'මඟහරින්න\' බොත්තමක් පෙන්වන්න.';

  @override
  String get detailsPage => 'විස්තර පිටුව';

  @override
  String get storageAndDownloads => 'ගබඩාව සහ බාගත කිරීම්';

  @override
  String get integrations => 'ඒකාබද්ධ කිරීම්';

  @override
  String get settingsSync => 'සැකසුම් සමමුහුර්තකරණය';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase ප්ලගින සමමුහුර්තකරණය සහ අභිරුචිකරණ පැතිකඩ';

  @override
  String get navigationBar => 'සංචාලන තීරුව';

  @override
  String get homeRows => 'පේළි';

  @override
  String get arrangeRows => 'පේළි පෙළගස්වන්න';

  @override
  String get arrangeRowsSubtitle =>
      'පේළි සක්රිය සහ අක්රිය කර වම සහ දකුණ මඟින් ඒවා ගෙන යන්න';

  @override
  String get homeRowsSubtitle =>
      'පේළි සක්රිය හෝ අක්රිය කර ඒවායේ අනුපිළිවෙළ වෙනස් කරන්න';

  @override
  String get rowOptions => 'පේළි විකල්ප';

  @override
  String get rowOptionsSubtitle => 'එක් එක් පේළිය සඳහා පෙළගැස්ම සහ අන්තර්ගතය';

  @override
  String get imageTypePerRow => 'එක් එක් පේළිය සඳහා රූප වර්ගය';

  @override
  String get externalSources => 'බාහිර මූලාශ්ර';

  @override
  String get qualityAndDecoding => 'ගුණාත්මකභාවය සහ විකේතනය';

  @override
  String get qualityAndDecodingSubtitle =>
      'බිට් අනුපාතය, විභේදනය, විකේතනය, HDR සහ Dolby Vision';

  @override
  String get skippingAndAutoplay => 'මඟහැරීම සහ ස්වයංක්රීය වාදනය';

  @override
  String get advancedPlayback => 'උසස් පසුධාවනය';

  @override
  String get advancedPlaybackSubtitle => 'වාදක යොමු කිරීම, බාහිර වාදක සහ mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'බාහිර වාදකයේ විවෘත කරන්න';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'ට්රාන්ස්කෝඩ් ප්රවාහය: ඉහළ ගුණාත්මකතාව (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'ට්රාන්ස්කෝඩ් ප්රවාහය: මධ්යම ගුණාත්මකතාව (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'ට්රාන්ස්කෝඩ් ධාරාව: අඩු ගුණාත්මකබව (480p)';

  @override
  String get settingsAccountSubtitle =>
      'පුරනය වීම, PIN කේතය, ළමා ප්රකාරය, දෙමාපිය පාලන සහ සැකසුම් සමමුහුර්තකරණය';

  @override
  String get settingsGeneralSubtitle => 'භාෂාව, ඔරලෝසුව, ආදානය සහ කාර්ය සාධනය';

  @override
  String get settingsAppearanceSubtitle =>
      'සංචාලනය, මුල් පිටුව, පුස්තකාල, විස්තර පිටුව සහ තේමා';

  @override
  String get settingsHomeScreenSubtitle =>
      'පේළි, මාධ්ය තීරුව, පෙනුම සහ බාහිර මූලාශ්ර';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'පුස්තකාල පෙන්වීම, අනුපිළිවෙළ සහ පුස්තකාල පිටු';

  @override
  String get settingsDetailsPageSubtitle =>
      'සැකැස්ම, බොත්තම්, කොටස්, ශ්රේණිගත කිරීම් සහ තේමා සංගීතය';

  @override
  String get settingsPlaybackSubtitle =>
      'වාදකය, ගුණාත්මකබව, ශ්රව්ය, උපසිරැසි, මඟහැරීම සහ එක්ව නැරඹීම්';

  @override
  String get settingsStorageSubtitle =>
      'බාගත කිරීම්, ගබඩා ස්ථානය සහ රූප හැඹිලිය';

  @override
  String get settingsServicesSubtitle => 'Seerr සහ ජයග්රහණ ලාංඡන';

  @override
  String get settingsSignInSection => 'පුරනය වීම';

  @override
  String get settingsFamilySection => 'පවුල';

  @override
  String get settingsServersSection => 'සේවාදායකයන්';

  @override
  String get settingsLanguageSection => 'භාෂාව';

  @override
  String get settingsInputSection => 'ආදානය';

  @override
  String get settingsMotionSection => 'චලනය';

  @override
  String get settingsContentsSection => 'අන්තර්ගතය';

  @override
  String get settingsLooksSection => 'පෙනුම';

  @override
  String get settingsAudioAndSubtitlesSection => 'ශ්රව්ය සහ උපසිරැසි';

  @override
  String get settingsSkippingAndQueueSection => 'මඟහැරීම සහ පෝලිම';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay සබල කර ඇත';

  @override
  String get settingsAdvancedSection => 'උසස්';

  @override
  String get settingsDecodingAndRenderingSection => 'විකේතනය සහ විදැහුම';

  @override
  String get settingsAudioStreamSection => 'ශ්රව්ය ප්රවාහය';

  @override
  String get settingsAudioOutputSection => 'ශ්රව්ය ප්රතිදානය';

  @override
  String get settingsPassthroughSettingsSection => 'සෘජු සම්ප්රේෂණ සැකසුම්';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr මුල් පිටුවේ පේළි';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'සුරැකි අභිරුචි මුල් පිටු පේළි';

  @override
  String get settingsRewatchSection => 'නැවත නරඹන්න';

  @override
  String get favoritesSwitchViewSection => 'දසුන මාරු කරන්න';

  @override
  String get playerSettingsSubtitle =>
      'පාලන, ඉදිරියට හා පසුපසට යාම, වාදක බොත්තම් සහ ට්රික් ප්ලේ';

  @override
  String get siloPasswordChangeTitle => 'නව මුරපදයක් තෝරන්න';

  @override
  String get siloPasswordChangeMessage =>
      'මෙම ගිණුමට තාවකාලික මුරපදයක් ඇත. පිවිසීම සම්පූර්ණ කිරීමට නව මුරපදයක් තෝරන්න.';

  @override
  String get siloPasswordChangeNew => 'නව මුරපදය';

  @override
  String get siloPasswordChangeConfirm => 'නව මුරපදය තහවුරු කරන්න';

  @override
  String get siloPasswordChangeSubmit => 'මුරපදය වෙනස් කරන්න';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'අවම වශයෙන් අක්ෂර $count ක් භාවිත කරන්න',
      one: 'අවම වශයෙන් අක්ෂර $count ක් භාවිත කරන්න',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'එම මුරපදය ඉතා දිගුය';

  @override
  String get siloPasswordChangeMismatch => 'මුරපද නොගැළපේ';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'තාවකාලික මුරපදයට වඩා වෙනස් මුරපදයක් තෝරන්න';

  @override
  String get siloPasswordChangeFailed =>
      'මුරපදය වෙනස් කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';

  @override
  String get siloPasswordChangeUnavailable =>
      'මෙම ගිණුමට තාවකාලික මුරපදයක් ඇති අතර, මෙම සේවාදායකය එය මෙහි වෙනස් කිරීමට ඉඩ නොදේ. Silo වෙබ් යෙදුමෙන් එය වෙනස් කර, නැවත පුරන්න.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'ඔබේ මුරපදය වෙනස් කරන ලදී. නව මුරපදයෙන් පුරන්න.';

  @override
  String get siloServerRowSubtitle => 'ඔබේ සේවාදායකයෙන්';

  @override
  String get playlistSortReleaseDate => 'නිකුත් කරන දිනය';

  @override
  String get playlistSortCriticRating => 'විචාරක ශ්රේණිගත කිරීම';

  @override
  String get playlistSortRuntime => 'ධාවන කාලය';

  @override
  String get playlistSortLastPlayed => 'අවසන් වරට ක්‍රීඩා කළේ';

  @override
  String get playlistSortPlayCount => 'වාදන වාර ගණන';

  @override
  String get playlistSortRandom => 'අහඹු';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ක්රියාකාරී $count ක්',
      one: 'ක්රියාකාරී $count ක්',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks => 'ක්රියාකාරී පෙරහන්වලට ගැළපෙන පථ නොමැත';

  @override
  String get librarySortPlaylistOrder => 'ධාවන ලැයිස්තු අනුපිළිවෙළ';

  @override
  String get librarySortDateAdded => 'එක් කළ දිනය';

  @override
  String get librarySortDateEpisodeAdded => 'කොටස එක් කළ දිනය';

  @override
  String get librarySortParentalRating => 'දෙමාපිය ශ්රේණිගත කිරීම';

  @override
  String get librarySortMyRating => 'මගේ ශ්රේණිගත කිරීම';

  @override
  String get librarySortAlbumArtist => 'ඇල්බම කලාකරු';

  @override
  String get librarySortAlbum => 'ඇල්බමය';

  @override
  String get librarySortArtist => 'කලාකරු';

  @override
  String get librarySortTrackNumber => 'පථ අංකය';

  @override
  String get librarySortGenre => 'ප්‍රභේදය';

  @override
  String get librarySortFoldersFirst => 'ෆෝල්ඩර පළමුව';

  @override
  String get librarySortLength => 'ධාවන කාලය';

  @override
  String get homeScreenBackdrop => 'මුල් තිරයේ පසුබිම් රූපය';

  @override
  String get homeScreenBackdropFullScreen => 'පූර්ණ තිරය';

  @override
  String get homeScreenBackdropCorner => 'කෙළවර';

  @override
  String get homeScreenBackdropTop => 'ඉහළ';

  @override
  String get detailsScreenBackdrop => 'විස්තර තිරයේ පසුබිම් රූපය';

  @override
  String get shuffleBackdrops => 'පසුබිම් රූප අහඹු ලෙස';

  @override
  String get shuffleBackdropsDescription =>
      'පසුබිම් රූප සේවාදායකයේ අනුපිළිවෙළට හෝ අහඹු ලෙස පෙන්වන්න';

  @override
  String get backdropDuration => 'පසුබිම් රූප කාලසීමාව';

  @override
  String get detailsBackdropSize => 'පසුබිම් රූපයේ ප්රමාණය';

  @override
  String get detailsBackdropFullScreen => 'පූර්ණ තිරය';

  @override
  String get detailsBackdropFit => 'සුදුසුයි';

  @override
  String get libraryBackdrops => 'පුස්තකාල පසුබිම් රූප';

  @override
  String get playbackInfoChannel => 'නාලිකාව';

  @override
  String get playbackInfoProgram => 'වැඩසටහන';

  @override
  String get playbackInfoWhy => 'හේතුව';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'සේවාදායක ගැළපුම් පරීක්ෂාව';

  @override
  String get playbackInfoBitrateUnavailable => 'බිට් අනුපාතය ලබා ගත නොහැක';

  @override
  String get playbackInfoQualityLimit => 'ගුණාත්මක සීමාව';

  @override
  String get playbackInfoFrameRate => 'රාමු අනුපාතය';

  @override
  String get playbackInfoDelivery => 'සැපයුම් ක්රමය';

  @override
  String get playbackInfoFile => 'ගොනුව';

  @override
  String get playbackInfoTechnical => 'තාක්ෂණික';

  @override
  String get playbackInfoDevice => 'උපාංගය';

  @override
  String get playbackInfoAudioRoute => 'ශ්රව්ය මාර්ගය';

  @override
  String get playbackInfoSurround51 => '5.1 සරවුන්ඩ්';

  @override
  String get playbackInfoSurround71 => '7.1 සරවුන්ඩ්';

  @override
  String playbackInfoChannelCount(int count) {
    return 'නාලිකා $count';
  }

  @override
  String get playbackInfoBurnedIn => 'සේවාදායකය මඟින් කාවැද්දූ';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (මුල් අගය $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source සිට පරිවර්තනය කළ)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source සිට පරිවර්තනය කළ)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'මුල් ගොනුව තිබෙන ලෙසම වාදනය කෙරේ.';

  @override
  String get playbackInfoNoteDirectStream =>
      'සේවාදායකය ගොනුව පරිවර්තනය නොකර නැවත ඇසුරුම් කරමින් පවතී.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'සේවාදායකය නාලිකාව පරිවර්තනය නොකර සෘජුවම ලබා දෙමින් පවතී.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ධාරා ශීර්ෂකය';

  @override
  String get playbackInfoRateSourceMeasured => 'මනින ලද';

  @override
  String get playbackInfoRateSourceServer => 'සේවාදායකය';

  @override
  String get playbackInfoServerFrameRate => 'සේවාදායක රාමු අනුපාතය';

  @override
  String get playbackInfoScan => 'ස්කෑන්';

  @override
  String get playbackInfoProgressive => 'ප්රොග්රෙසිව්';

  @override
  String get playbackInfoInterlaced => 'ඉන්ටර්ලේස්ඩ්';

  @override
  String get playbackInfoRepeatedFields => 'ටෙලිසින් (පුනරාවර්තන ක්ෂේත්ර)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI ප්රතිදානය';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'අනුපාත නිවැරදි කිරීම්';

  @override
  String get playbackInfoAudioOutput => 'ප්රතිදානය';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'සෘජු සම්ප්රේෂණය ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'විකේතනය කළ ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'මෙම උපාංගයේ වාදනය කළ හැකි ලෙස සේවාදායකය වීඩියෝව පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'මෙම උපාංගයේ වාදනය කළ හැකි ලෙස සේවාදායකය ශ්රව්ය කොටස පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'මෙම උපාංගයේ වාදනය කළ හැකි ලෙස සේවාදායකය වීඩියෝව සහ ශ්රව්ය කොටස පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'මෙම උපාංගයේ වාදනය කළ හැකි ලෙස සේවාදායකය මෙම ගොනුව පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'ප්රවාහ සීමාව තුළ තබා ගැනීමට සේවාදායකය වීඩියෝව පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'ප්රවාහ සීමාව තුළ තබා ගැනීමට සේවාදායකය ශ්රව්ය පථය පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'ප්රවාහ සීමාව තුළ තබා ගැනීමට සේවාදායකය වීඩියෝ සහ ශ්රව්ය පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'ප්රවාහ සීමාව තුළ තබා ගැනීමට සේවාදායකය මෙම ගොනුව පරිවර්තනය කරමින් පවතී.';

  @override
  String get playbackInfoNoteOffline => 'බාගත කළ පිටපතක් වාදනය වෙමින් පවතී.';

  @override
  String get playbackInfoWhyForced =>
      'සැකසුම්වල ට්රාන්ස්කෝඩ් කිරීම අනිවාර්ය කර ඇත';

  @override
  String get playbackInfoWhyBitrate => 'බිට් අනුපාතය ස්ට්රීමිං සීමාව ඉක්මවා ඇත';

  @override
  String get playbackInfoWhyContainer =>
      'මෙම උපාංගයට මෙම ගොනු වර්ගය වාදනය කළ නොහැක';

  @override
  String get playbackInfoWhyVideo =>
      'මෙම උපාංගයට මෙම වීඩියෝ ආකෘතිය වාදනය කළ නොහැක';

  @override
  String get playbackInfoWhyHdr => 'මෙම උපාංගයට මෙම HDR ආකෘතිය පෙන්විය නොහැක';

  @override
  String get playbackInfoWhyAudio =>
      'මෙම උපාංගයට මෙම ශ්රව්ය ආකෘතිය වාදනය කළ නොහැක';

  @override
  String get playbackInfoWhySubtitles => 'උපසිරැසි වීඩියෝවටම එක් කරමින් පවතී';

  @override
  String get playbackInfoWhyOther => 'ගොනුව සෘජුවම වාදනය කිරීමට නොහැකි විය';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate අගය $limit ප්රවාහ සීමාව ඉක්මවයි';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'මෙම උපාංගයට $container ගොනු විවෘත කළ නොහැක';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'මෙම උපාංගයට $codec වීඩියෝ වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'සේවාදායකයට මෙම ධාරාවේ $codec පැතිකඩ තහවුරු කළ නොහැකි විය.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'මෙම උපාංගයට $codec $profile වීඩියෝ වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'මෙම උපාංගයට $codec $level මට්ටමේ වීඩියෝ වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'මෙම උපාංගයට $bits-බිට් වීඩියෝ වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'මෙම උපාංගයට $resolution වීඩියෝ වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'මෙම උපාංගයට $fps fps වීඩියෝ වාදනය කළ නොහැක';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'මෙම උපාංගයට ඉන්ටර්ලේස් කළ වීඩියෝ වාදනය කළ නොහැක';

  @override
  String get playbackInfoWhyAnamorphic =>
      'මෙම උපාංගයට ඇනමෝර්ෆික් වීඩියෝ වාදනය කළ නොහැක';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'මෙම උපාංගයට $range පෙන්විය නොහැක';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'මෙම උපාංගයට $format ශ්රව්ය වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'මෙම උපාංගයට $fullFormat වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'මෙම උපාංගයට $channels ශ්රව්ය වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'මෙම උපාංගයට $rate kHz ශ්රව්ය වාදනය කළ නොහැක';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'මෙම උපාංගයට $bits-බිට් ශ්රව්ය වාදනය කළ නොහැක';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'ශ්රව්ය පථය වෙනම ගොනුවක ඇත';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'මෙම උපාංගයට වාදනය කළ හැක්කේ පළමු ශ්රව්ය පථය පමණි';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format උපසිරැසි වීඩියෝවට ස්ථිරව ඇතුළත් කරමින් පවතී';
  }

  @override
  String get playbackInfoDroppedFrames => 'මඟහැරුණු රාමු';

  @override
  String get playFromServer => 'සේවාදායකයෙන් වාදනය කරන්න';

  @override
  String get settingsApplePlayerUi => 'වීඩියෝ වාදකය';

  @override
  String get settingsApplePlayerUiStandard => 'සම්මත';

  @override
  String get settingsApplePlayerUiNative => 'මුල් Apple විලාසය';

  @override
  String get playerTransportPosition => 'වාදන බොත්තම්';

  @override
  String get playerTransportPositionDescription =>
      'වාදනය, මඟහැරීම සහ ඉදිරි/ආපසු බොත්තම් වීඩියෝවේ මැද හෝ පහළ තීරුවේ පෙන්වන්න';

  @override
  String get playerTransportOnScreen => 'තිරය මත';

  @override
  String get playerTransportDocked => 'පහළ රැඳවූ';

  @override
  String get incompleteRecording => 'අසම්පූර්ණ';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return 'මිනිත්තු $expected න් $recorded ක්';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'සම්පූර්ණ විකාශය $dateTime දී උපලේඛනගත කර ඇත';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'සම්පූර්ණ පිටපත $dateTime දී පටිගත කර ඇත';
  }

  @override
  String get noCompleteShowingFound => 'සම්පූර්ණ විකාශනයක් හමු නොවීය';

  @override
  String get keepAsComplete => 'සම්පූර්ණ ලෙස තබන්න';

  @override
  String get keptAsComplete => 'සම්පූර්ණ කළ ලෙස සලකුණු කරන ලදී';

  @override
  String get unableToKeepAsComplete => 'සම්පූර්ණ කළ ලෙස සලකුණු කළ නොහැක';

  @override
  String recordPromptTitle(String name) {
    return '$name පටිගත කරන්න';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'මෙම වැඩසටහන මිනිත්තු $minutes කට පෙර ආරම්භ වූ නිසා, පටිගත කිරීමේදී ආරම්භය මඟ හැරෙනු ඇත.',
      one:
          'මෙම වැඩසටහන මිනිත්තු $minutes කට පෙර ආරම්භ වූ නිසා, පටිගත කිරීමේදී ආරම්භය මඟ හැරෙනු ඇත.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'සම්පූර්ණ පටිගත කිරීමක් ලබා ගැනීමට ඉදිරි විකාශනයත් පටිගත කරන්නද?';

  @override
  String get recordPromptSearchLater =>
      'සම්පූර්ණ පටිගත කිරීමක් ලබාගැනීමට, ඉදිරි විකාශනයක් හමු වූ වහාම එය ද ස්වයංක්රීයව පටිගත කරන්න ද?';

  @override
  String get recordPromptNow => 'දැන්';

  @override
  String get recordPromptLater => 'ඉදිරි විකාශනය';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'මිනිත්තු $minutes ක් දැනටමත් විකාශය වී ඇත',
      one: 'මිනිත්තු $minutes ක් දැනටමත් විකාශය වී ඇත',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'ගළපන ලද්දේ නම සහ විස්තරය අනුව පමණි. එය එම වැඩසටහනම දැයි පරීක්ෂා කරන්න.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'විස්තර එකිනෙකට වෙනස් බැවින්, මෙය වෙනත් වැඩසටහනක් විය හැකිය.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'එම කොටසම (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'දැනටමත් පටිගත කිරීමට සකසා ඇත';

  @override
  String get recordPromptTomorrow => 'හෙට';

  @override
  String get recordNowOnly => 'දැන් පමණක් පටිගත කරන්න';

  @override
  String recordNowAnd(String when) {
    return 'දැන් සහ $when පටිගත කරන්න';
  }

  @override
  String get recordNowAndLater => 'දැන් සහ ඉදිරි විකාශය පටිගත කරන්න';

  @override
  String recordOnlyLater(String when) {
    return '$when පමණක් පටිගත කරන්න';
  }

  @override
  String get recordLaterShowingOnly => 'ඉදිරි විකාශය පමණක් පටිගත කරන්න';

  @override
  String get laterShowingOnlyRequested => 'ඉදිරි විකාශය පටිගත කරනු ඇත.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'ඉදිරි විකාශනය ඉල්ලීමට නොහැකි වූ බැවින් කිසිවක් පටිගත නොකෙරේ.';

  @override
  String get laterShowingRequested =>
      'පටිගත කිරීම ඇරඹුණි. ඉදිරි විකාශයක් ද පටිගත වනු ඇත.';

  @override
  String get unableToRequestLaterShowing =>
      'පටිගත කිරීම ඇරඹුණත්, ඉදිරි විකාශයක් ඉල්ලීමට නොහැකි විය.';

  @override
  String get siloCodeSignIn => 'කේතයකින් පුරන්න';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'ඔබේ දුරකථනයෙන් QR කේතය ස්කෑන් කරන්න, නැතහොත් දැනටමත් පිවිස ඇති ඕනෑම උපාංගයකින් $address වෙත ගොස් මෙම කේතය ඇතුළත් කරන්න:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'ඔබ පිවිස සිටින උපාංගයක Silo තුළ මෙම කේතය ඇතුළත් කරන්න:';

  @override
  String get siloCodeSignInOpened =>
      'කේතය හමු විය. ඔබේ අනෙක් උපාංගයෙන් පිවිසීම අනුමත කරන්න.';

  @override
  String get siloCodeSignInDenied => 'මෙම පිවිසීම ප්රතික්ෂේප කරන ලදී.';

  @override
  String get siloCodeSignInNewCode => 'නව කේතයක් ලබා ගන්න';

  @override
  String get siloCodeSignInOff =>
      'මෙම සේවාදායකයේ කේතයකින් පිවිසීම අක්රිය කර ඇත.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'මෙම ගිණුමට තාවකාලික මුරපදයක් ඇත. එය වෙනස් කිරීමට මුරපදයෙන් වරක් පුරන්න.';

  @override
  String get siloApproveSignIn => 'පිවිසීමක් අනුමත කරන්න';

  @override
  String get siloApproveSignInHint => 'අනෙක් උපාංගයේ පෙන්වන කේතය';

  @override
  String get siloApproveSignInApprove => 'අනුමත කරන්න';

  @override
  String get siloApproveSignInDone =>
      'අනුමත කරන ලදී. අනෙක් උපාංගය පිවිසෙමින් පවතී.';

  @override
  String get siloApproveSignInNoRequest =>
      'එම කේතය සමඟ පොරොත්තුවෙන් ඇති පිවිසීමක් නොමැත. එය පරීක්ෂා කරන්න, නැතහොත් අනෙක් උපාංගයෙන් නව කේතයක් ලබා ගන්න.';

  @override
  String get siloNativeOfferTitle => 'Silo වෙත සෘජුවම සම්බන්ධ වන්නද?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'මෙම ලිපිනය $serverName හි Jellyfin-අනුකූල සේවාවයි. Moonfin හට Silo සතු විශේෂාංග සමඟ $address හිදී Silo වෙත සෘජුවම සම්බන්ධ විය හැක.';
  }

  @override
  String get siloNativeOfferUse => 'Silo භාවිත කරන්න';

  @override
  String get siloNativeOfferKeep => 'Jellyfin තබා ගන්න';

  @override
  String get siloAppUpdateRequired =>
      'මෙම Silo සේවාදායකය සඳහා Moonfin හි නව අනුවාදයක් අවශ්ය වේ. එය භාවිත කිරීමට Moonfin යාවත්කාලීන කරන්න.';

  @override
  String get siloServerUpdateRequired =>
      'මෙම Silo සේවාදායකය වත්මන් Moonfin අනුවාදය සඳහා පැරණි වැඩිය. එය භාවිත කිරීමට Silo යාවත්කාලීන කරන්න.';

  @override
  String get siloTooManyAttempts =>
      'උත්සාහ වාර ගණන වැඩියි. පසුව නැවත උත්සාහ කරන්න.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'උත්සාහයන් ගණන වැඩියි. $wait කින් නැවත උත්සාහ කරන්න.';
  }

  @override
  String get siloServerBusy =>
      'සේවාදායකය කාර්යබහුල හෝ තවමත් ආරම්භ වෙමින් පවතී. පසුව නැවත උත්සාහ කරන්න.';

  @override
  String siloServerBusyWait(String wait) {
    return 'සේවාදායකය කාර්යබහුල හෝ තවමත් ආරම්භ වෙමින් පවතී. $wait කින් නැවත උත්සාහ කරන්න.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'තත්පර $count',
      one: 'තත්පර $count',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'මිනිත්තු $count',
      one: 'මිනිත්තු $count',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'මෙම Silo සේවාදායකයේ පසුධාවනය ලබා ගත නොහැක.';

  @override
  String get siloPlaybackUpdateRequired =>
      'වාදනය කිරීමට මෙම Silo සේවාදායකය සඳහා Moonfin හි නව අනුවාදයක් අවශ්ය වේ.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo සේවාදායකය මඟින් පසුධාවනය අවසන් කරන ලදී.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo සේවාදායකයේදී පසුධාවනය නතර කරන ලදී.';

  @override
  String siloPinTitle(String name) {
    return '$name සඳහා PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'අගුළු හරින්න';

  @override
  String get siloPinRemember => 'මෙම උපාංගයේ PIN මතක තබා ගන්න';

  @override
  String get siloPinWrong => 'එම PIN අංකය නිවැරදි නැත.';

  @override
  String get siloPinLocked =>
      'වැරදි PIN වාර ගණන වැඩියි. පසුව නැවත උත්සාහ කරන්න.';

  @override
  String siloPinLockedWait(String wait) {
    return 'වැරදි PIN වාර ගණන වැඩියි. $wait කින් නැවත උත්සාහ කරන්න.';
  }

  @override
  String get siloPinFailed =>
      'PIN අංකය පරීක්ෂා කළ නොහැකි විය. නැවත උත්සාහ කරන්න.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'පූර්ව දර්ශන $count',
      one: 'පූර්ව දර්ශන $count',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'පූර්ව දර්ශනය $number';
  }

  @override
  String get subtitled => 'උපසිරැසි සහිත';

  @override
  String get rommAccount => 'RomM ගිණුම';

  @override
  String get rommAccountIntro =>
      'ඔබේම RomM පුස්තකාලයෙන් ක්රීඩා කිරීමට සහ ඔබේ සුරැකුම් RomM තුළ තබා ගැනීමට ඔබේ RomM ගිණුම සම්බන්ධ කරන්න.';

  @override
  String get rommLinkAccount => 'RomM ගිණුම සම්බන්ධ කරන්න';

  @override
  String get rommLinkInstructions =>
      'ඔබේ ගිණුම සම්බන්ධ කිරීමට RomM වෙත පිවිස මෙම කේතය ඇතුළත් කරන්න.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'ඔබේ දුරකථනයෙන් QR කේතය ස්කෑන් කරන්න, නැතහොත් $url වෙත යන්න';
  }

  @override
  String get rommOpen => 'RomM විවෘත කරන්න';

  @override
  String get rommWaitingForApproval =>
      'RomM තුළ කේතය අනුමත කරන තෙක් රැඳී සිටිමින්...';

  @override
  String rommLinkedAs(String username) {
    return '$username ලෙස සම්බන්ධ කර ඇත';
  }

  @override
  String get rommLinked => 'ඔබේ RomM ගිණුම සම්බන්ධ කර ඇත.';

  @override
  String get rommUnlinkNote =>
      'සම්බන්ධය ඉවත් කිරීමෙන් Moonfin හට ඔබේ RomM යතුර භාවිත කිරීම නතර වේ. ඔබ එහි ඇති ඔබේ API ටෝකනවලින් එය ඉවත් කරන තෙක් යතුර RomM තුළ රැඳී පවතී.';

  @override
  String get rommUnlink => 'සබැඳිය ඉවත් කරන්න';

  @override
  String get rommLinkExpired =>
      'කේතය අනුමත කිරීමට පෙර කල් ඉකුත් විය. නව කේතයක් ලබා ගැනීමට නැවත සම්බන්ධ කරන්න.';

  @override
  String get rommLinkDenied =>
      'RomM හි සම්බන්ධ කිරීමේ ඉල්ලීම ප්රතික්ෂේප කරන ලදී.';

  @override
  String get rommUnreachable =>
      'Moonfin හට RomM වෙත සම්බන්ධ විය නොහැකි විය. මොහොතකින් නැවත උත්සාහ කරන්න.';

  @override
  String get rommNotAvailable => 'මෙම සේවාදායකයේ RomM පුස්තකාලයක් නොමැත.';

  @override
  String get rommAccountLoadFailed => 'ඔබේ RomM ගිණුම පූරණය කළ නොහැකි විය.';

  @override
  String get reviews => 'විචාර';

  @override
  String get detailSectionReviews => 'විචාර';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'විචාර $count',
      one: 'විචාර $count',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB හි කියවන්න';

  @override
  String get addServerButtonSubtitle =>
      'ලිපිනය මඟින්, නැතහොත් Plex හෝ Emby Connect ගිණුමකින්';

  @override
  String get addServerChooseHow => 'සම්බන්ධ වීමට කැමති ආකාරය තෝරන්න.';

  @override
  String get addServerAddressChoice =>
      'ඔබේ ජාලයේ හෝ අන්තර්ජාලයේ ඇති Jellyfin, Emby හෝ Silo';

  @override
  String get addServerPlexChoice =>
      'එහි සේවාදායකයන් සොයා ගැනීමට ඔබේ Plex ගිණුම භාවිත කරන්න';

  @override
  String get addServerAddressHelp =>
      'පෝට් අංකයද ඇතුළුව, ඔබ බ්රවුසරයක විවෘත කරන එම ලිපිනයම.';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby සහ Silo සමඟ ක්රියා කරයි. Plex ලිපිනයකින් Plex පිවිසුම් තිරය විවෘත වේ.';

  @override
  String addServerChecking(String address) {
    return '$address පරීක්ෂා කරමින්';
  }

  @override
  String get addServerUnreachableDetail =>
      'ලිපිනය සහ පෝට් අංකය පරීක්ෂා කර, සේවාදායකය ක්රියාත්මක වන බව තහවුරු කරන්න.';

  @override
  String get addServerFound => 'සේවාදායකය හමු විය';

  @override
  String get addServerFoundNote =>
      'පුරන්නේ කවුරුන්ද යන්න තෝරාගැනීමට ඉදිරියට යන්න.';

  @override
  String get addServerUseDifferentAddress => 'වෙනත් ලිපිනයක් භාවිත කරන්න';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'කලාකරුවන් $count',
      one: 'කලාකරුවන් $count',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ගීත $count',
      one: 'ගීත $count',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ධාවන ලැයිස්තු $count',
      one: 'ධාවන ලැයිස්තු $count',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වාදන $count',
      one: 'වාදන $count',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'සියලුම කලාකරුවන්';

  @override
  String get libraryZToA => 'Z සිට A දක්වා';

  @override
  String get musicSortYear => 'වසර';

  @override
  String get musicFilter => 'පෙරහන';

  @override
  String get musicGenreFilterTitle => 'ප්රභේදය අනුව පෙරහන් කරන්න';

  @override
  String get openAlbum => 'ඇල්බමය විවෘත කරන්න';

  @override
  String get openPlaylist => 'ධාවන ලැයිස්තුව විවෘත කරන්න';

  @override
  String get allSongsAToZ => 'සියලුම ගීත A සිට Z දක්වා';

  @override
  String get musicMix => 'මිශ්රණය';

  @override
  String get musicMixEverything => 'සියල්ල';

  @override
  String get musicMixEverythingSubtitle => 'අහඹු ලෙස තෝරාගත් ගීත 300';

  @override
  String get mostPlayed => 'වැඩිපුරම වාදනය වූ';

  @override
  String get musicMixMostPlayedSubtitle => 'ඔබේ හොඳම 100';

  @override
  String get musicMixFreshArrivals => 'නවතම ගීත';

  @override
  String get musicMixFreshArrivalsSubtitle => 'නවතම ගීත 100';

  @override
  String get musicMixRediscover => 'නැවත සොයාගන්න';

  @override
  String get musicMixRediscoverSubtitle => 'ඔබ මෑතකදී වාදනය නොකළ ප්රියතම';

  @override
  String get musicSortMostAlbums => 'වැඩිම ඇල්බම';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$total න් $index වන පොත';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ප්රියතම $count',
      one: 'ප්රියතම $count',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z සිට A දක්වා';

  @override
  String get bookSortMostTitles => 'වැඩිම කෘති';

  @override
  String get bookSurpriseMe => 'අහඹු තේරීමක්';

  @override
  String get bookShuffleAudiobooks => 'ශ්රව්ය පොත් අහඹු ලෙස වාදනය කරන්න';

  @override
  String get bookStartReading => 'කියවීම අරඹන්න';

  @override
  String get bookOtherBooks => 'වෙනත් පොත්';

  @override
  String get bookDiscoverSearchBooks => 'Open Library හි සොයන්න';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox හි සොයන්න';

  @override
  String get bookDiscoverFeatured => 'විශේෂිත';

  @override
  String get bookReaderControlsAutoHide => 'පාලන ස්වයංක්රීයව සැඟවේ';

  @override
  String get bookReaderControlsStayVisible => 'පාලන දිගටම පෙනේ';

  @override
  String get settingsLivePreview => 'සජීවී පෙරදසුන';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen පෙරදසුනේ පෙන්වයි';
  }

  @override
  String get settingsPreviewNotShown => 'පෙරදසුනේ නොපෙන්වයි';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'ඇල්බම, කලාකරුවන් සහ ශ්රව්ය ධාවන ලැයිස්තු සියල්ලම අක්රිය කර ඇත. එකක් පෙන්වීමට, පේළි වෙත ගොස්, $disabled යටතේ ඇති $group විවෘත කර, එය සක්රිය කරන්න.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'මුල් පිටුවේ ඇල්බම, කලාකරුවන් හෝ ශ්රව්ය ධාවන ලැයිස්තු බැලීමට, පළමුව $setting සක්රිය කරන්න. ඉන්පසු පේළි වෙත ගොස්, $disabled යටතේ ඇති $group විවෘත කර, එකක් සක්රිය කරන්න.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'එකතු පේළිය අක්රිය කර ඇත. එය පෙන්වීමට, පේළි වෙත ගොස්, $disabled යටතේ ඇති $group විවෘත කර, එය සක්රිය කරන්න.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'මුල් පිටුවේ එකතු පේළිය පෙන්වීමට, මුලින්ම $setting සක්රිය කරන්න. ඉන්පසු පේළි වෙත ගොස්, $disabled යටතේ ඇති $group විවෘත කර, එය සක්රිය කරන්න.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'ළමා මාදිලිය මෙම පේළි මුල් පිටුවෙන් සඟවා තබන නිසා, මෙම සැකසුම් එය වෙනස් නොකරයි.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'පේළි තුළ $disabled යටතේ ඇති පේළියක් සක්රිය කරන්න';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting සක්රිය කර, පේළි තුළින් පේළියක් සක්රිය කරන්න';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'ළමා මාදිලිය මෙය මුල් පිටුවෙන් සඟවා තබයි';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'පෙන්වීමට සංගීතය නොමැති බැවින්, මුල් පිටුව මෙම පේළි මඟහරියි.';

  @override
  String get settingsPreviewRowsEmpty =>
      'මෙම පේළිවල පෙන්වීමට කිසිවක් නොමැති බැවින්, මුල් පිටුව ඒවා මඟහරියි.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'පෙන්වීමට එකතු නොමැති බැවින්, මුල් පිටුව මෙම පේළිය මඟහරියි.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'මෙය වෙනස් කරන්නේ පේළි තුළ එක් කර ඇති තනි එකතුවක් සඳහා වන පේළි පමණි. එකතු පේළිය එලෙසම පවතී.';

  @override
  String get settingsPreviewSaved => 'සුරකින ලදී';

  @override
  String get smartSearch => 'ස්මාර්ට් සෙවුම';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr හි ස්මාර්ට් සෙවුම';
  }

  @override
  String get calendar => 'දින දර්ශනය';

  @override
  String get showCalendarButton => 'දින දර්ශන බොත්තම පෙන්වන්න';

  @override
  String get showCalendarButtonSubtitle =>
      'ඉදිරියේදී එන කොටස් සහ චිත්රපටවල දින දර්ශනය සංචාලන තීරුවේ පෙන්වන්න';

  @override
  String get calendarFullCalendar => 'සම්පූර්ණ දින දර්ශනය';

  @override
  String get calendarUpcoming => 'ඉදිරියේදී';

  @override
  String get calendarRecentlyAired => 'මෑතකදී විකාශය වූ';

  @override
  String get calendarRemindMe => 'මට මතක් කරන්න';

  @override
  String get calendarReminderSet => 'මතක් කිරීම සකසා ඇත';

  @override
  String get calendarReminderFailed => 'මතක් කිරීම සුරැකිය නොහැකි විය';

  @override
  String get calendarReadyToWatch => 'නැරඹීමට සූදානම්';

  @override
  String get calendarComingUpThisWeek => 'මේ සතියේ නිකුත් වන දෑ';

  @override
  String get calendarNothingUpcoming => 'ඉදිරියට කිසිවක් නැත';

  @override
  String get calendarNothingRecent => 'මෑතකදී කිසිවක් විකාශනය වී නැත';

  @override
  String get calendarEmptyDay => 'මෙදින කිසිවක් නැත';

  @override
  String get calendarStartsIn => 'ඇරඹෙන්නේ';

  @override
  String get calendarUnitDays => 'දින';

  @override
  String get calendarUnitHours => 'පැය';

  @override
  String get calendarUnitMinutes => 'මිනිත්තු';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $time ට';
  }

  @override
  String get calendarAllDay => 'දවස පුරා';

  @override
  String get calendarBadgeSeriesPremiere => 'කතා මාලාවේ මංගල කොටස';

  @override
  String get calendarBadgeSeasonPremiere => 'නව වාරය';

  @override
  String get calendarBadgeSeasonFinale => 'අවසන් කොටස';

  @override
  String get calendarBadgeMidseasonFinale => 'වාරය මැද අවසන් කොටස';

  @override
  String get calendarBadgeSeriesFinale => 'කතා මාලාවේ අවසන් කොටස';

  @override
  String get calendarBadgeNew => 'නව';

  @override
  String get calendarStatusInLibrary => 'පුස්තකාලයේ ඇත';

  @override
  String get calendarNotMonitored => 'නිරීක්ෂණය නොකෙරේ';

  @override
  String get calendarMovieDetails => 'චිත්රපට විස්තර';

  @override
  String get calendarProblemAdminsOnly =>
      'මෙම සේවාදායකයේ දින දර්ශනය පරිපාලකයන්ට පමණක් සීමා කර ඇත.';

  @override
  String get calendarProblemNeedsSeerr =>
      'දින දර්ශනය පූරණය වීමට පෙර පරිපාලකයෙකු Moonfin තුළ Seerr වෙත පිවිසිය යුතුය.';

  @override
  String get calendarProblemNotConfigured =>
      'තවම Sonarr හෝ Radarr සේවාදායකයක් සම්බන්ධ කර නැත.';

  @override
  String get calendarProblemFailed => 'දින දර්ශනය පූරණය කිරීමට නොහැකි විය.';

  @override
  String get calendarSettingsSubtitle =>
      'දින දර්ශනය සඳහා ශෛලිය, පෙරහන් සහ ක්රියා';

  @override
  String get calendarSettingsView => 'බලන්න';

  @override
  String get calendarSettingsStyle => 'දින දර්ශන විලාසය';

  @override
  String get calendarSettingsStyleDescription =>
      'දින දර්ශන බොත්තමෙන් විවෘත වන දසුන. දෙකෙහිම එක් බොත්තමකින් සම්පූර්ණ මාසය බැලිය හැක.';

  @override
  String get calendarSettingsStyleAgenda => 'කාලසටහන';

  @override
  String get calendarSettingsStyleCountdown => 'ආපසු ගණනය';

  @override
  String get calendarSettingsWeekStart => 'සතිය ආරම්භ වන දිනය';

  @override
  String get calendarSettingsWhatShows => 'පෙන්වන දෑ';

  @override
  String get calendarSettingsScope => 'පෙන්වන්න';

  @override
  String get calendarSettingsScopeDescription =>
      'මගේ කතා මාලා මඟින් ඔබ ප්රියතම කළ හෝ නැරඹීම ඇරඹූ කතා මාලා තබා ගනී';

  @override
  String get calendarSettingsScopeEverything => 'සියල්ල';

  @override
  String get calendarSettingsScopeMyShows => 'මගේ කතා මාලා';

  @override
  String get calendarSettingsUnmonitored => 'අධීක්ෂණය නොකරන ඒවාත් ඇතුළත් කරන්න';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr සහ Radarr බාගත කිරීමට සකසා නැති කොටස් සහ චිත්රපට ද ලැයිස්තුගත කරන්න';

  @override
  String get calendarSettingsSpecials => 'විශේෂ';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'අතිරේක දෑ සහ නිවාඩු විශේෂාංග වැනි වාරය 0 කොටස්';

  @override
  String get calendarSettingsBadges => 'පළමු සහ අවසන් විකාශන ටැග්';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'මංගල දර්ශන, අවසන් කොටස් සහ නව වාර සලකුණු කරන්න';

  @override
  String get calendarSettingsColorBy => 'වර්ණ පදනම';

  @override
  String get calendarSettingsColorByDescription =>
      'වර්ගය මඟින් කොටස් සහ චිත්රපට වෙන් කර දක්වයි. තත්ත්වය මඟින් ඔබේ පුස්තකාලයේ ඇති, ඉදිරියේදී පැමිණෙන හෝ නොමැති දේ පෙන්වයි.';

  @override
  String get calendarSettingsColorByType => 'ටයිප් කරන්න';

  @override
  String get calendarSettingsImageType => 'කාඩ්පත් රූපය';

  @override
  String get calendarSettingsImageTypeDescription =>
      'ආපසු ගණන් කිරීමේ පේළිවල රූපය';

  @override
  String get calendarSettingsSpoilerSafe => 'ස්පොයිලර් රහිත';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'ඔබ තවම නරඹා නැති කතා මාලාවල කොටස් නම් සහ රූප සඟවන්න';

  @override
  String get calendarSettingsActions => 'ක්රියාවන්';

  @override
  String get calendarSettingsSelectAction => 'අයිතමයක් තේරීම';

  @override
  String get calendarSettingsSelectActionDescription =>
      'දැනටමත් ඔබේ පුස්තකාලයේ ඇති දෙයක් මත OK එබීමෙන් හෝ තට්ටු කිරීමෙන් සිදුවන දේ';

  @override
  String get calendarSettingsSelectDetails => 'විස්තර විවෘත කරන්න';

  @override
  String get calendarSettingsSelectPlay => 'පුස්තකාලයේ ඇති විට වාදනය කරන්න';

  @override
  String get calendarSettingsRequestButton => 'ඉල්ලීම් බොත්තම';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'නොමැති චිත්රපට සහ වාර මත Seerr ඉල්ලීම් බොත්තම පෙන්වන්න';

  @override
  String get calendarSettingsReminders => 'සිහිකැඳවීම්';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'ඔබේ පුස්තකාලයට මාතෘකාවක් එක් වූ විට දැනුම්දීමක් යවන \"මට මතක් කරන්න\" පෙන්වන්න';

  @override
  String get calendarRowSeeAll => '\'සියල්ල බලන්න\' කාඩ්පත';

  @override
  String get calendarRowSeeAllSubtitle =>
      'ඉදිරි පේළි අවසානයේ දින දර්ශනය විවෘත කරන කාඩ්පතක් එක් කරන්න';

  @override
  String get showNextAirDate => 'අවසානයේ ඊළඟ විකාශන දිනය';

  @override
  String get showNextAirDateSubtitle =>
      'ඊළඟ කොටස තවම ඔබේ පුස්තකාලයේ නොමැති විට, එය විකාශය වන දිනය කොටස අවසාන කාඩ්පතේ පෙන්වයි';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours අගුළු හැරිණි';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'තවත් $count වරක් ඔබන්න',
      one: 'තවත් $count වරක් ඔබන්න',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'තවත් $count වරක් තට්ටු කරන්න',
      one: 'තවත් $count වරක් තට්ටු කරන්න',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'වාදනය කරන්න';

  @override
  String get afterHoursLeaderboards => 'ප්රමුඛ පුවරු';

  @override
  String get afterHoursTop3 => 'මුල් 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server වෙතින් ලකුණු';
  }

  @override
  String get afterHoursScoresOnDevice => 'මෙම උපාංගයේ ලකුණු';

  @override
  String get afterHoursGameOver => 'ක්රීඩාව අවසන්';

  @override
  String afterHoursNewRank(int rank) {
    return 'පුවරුවේ නව #$rank ස්ථානය';
  }

  @override
  String get afterHoursPlayAgain => 'නැවත ක්රීඩා කරන්න';

  @override
  String get afterHoursBackToArcade => 'නැවත ආකේඩ් මෙනුවට';

  @override
  String get afterHoursArcade => 'ආකේඩ්';

  @override
  String get afterHoursLandscapeNote => 'ක්රීඩා කරන අතරතුර තිරස් අතට හැරේ';

  @override
  String get afterHoursTouch => 'ස්පර්ශ';

  @override
  String get afterHoursNewTag => 'නව';

  @override
  String get afterHoursNoScores => 'තවම ලකුණු නොමැත';

  @override
  String get afterHoursPerfect => 'පරිපූර්ණයි';

  @override
  String get afterHoursBoxSet => 'බොක්ස් සෙට්';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'ගුරුත්වාකර්ෂණය මාරු වන අනන්ත ධාවන ක්රීඩාව';

  @override
  String get afterHoursBufferRunPitch =>
      'පූරණ තිරයේ දිව යන චරිතයට අවසානයේ යන්නට තැනක් ලැබී ඇත. ද්විත්ව පිම්ම සහ ගුරුත්වාකර්ෂණය එය සිවිලිමට පෙරළයි.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK පනී, ගුවනේ නැවත එබීමෙන් පැත්ත මාරු වේ. පහළ බොත්තමෙන් ලිස්සයි. වහලයේ ඉහළ-පහළ මාරු වේ.';

  @override
  String get afterHoursBufferRunTouch =>
      'පනින්න තට්ටු කර, පෙරළෙන්න උඩදී යළි තට්ටු කරන්න. ලිස්සන්න ඔබේ පැත්තට ස්වයිප් කරන්න.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'මංතීරු තුනේ ධාවන ක්රීඩාව';

  @override
  String get afterHoursFastForwardPitch =>
      'ලොබි මංතීරු තුනක් දිගේ වේගවත් දිවීමක්. පහළ බාධක උඩින් පනින්න; පොප්කෝන් කරත්ත කාටවත් අයින් නොවන බව මතක තබා ගන්න.';

  @override
  String get afterHoursFastForwardRemote =>
      'ඉහළ සහ පහළ මඟින් මංතීරු මාරු කරන්න. OK මඟින් පනින්න.';

  @override
  String get afterHoursFastForwardTouch =>
      'මංතීරු මාරු කිරීමට උඩට හෝ පහළට ස්වයිප් කරන්න. පැනීමට තට්ටු කරන්න.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'කොටු දැල් සර්ප ක්රීඩාව';

  @override
  String get afterHoursCableCrawlPitch =>
      'රූපවාහිනී කැබිනට්ටුව පිටුපසින් HDMI කේබලයක් මෙහෙයවා සංඥාවට සම්බන්ධ කරන්න. සෑම සංඥා තීරුවකින්ම එය දිගු වේ.';

  @override
  String get afterHoursCableCrawlRemote =>
      'ඊතල මඟින් හැරෙන්න. කේබලය කිසිවිටෙක නොනවතී.';

  @override
  String get afterHoursCableCrawlTouch => 'හැරීමට ස්වයිප් කරන්න.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'එක් බොත්තමකින් ගොඩගසන ක්රීඩාව';

  @override
  String get afterHoursCaseStackPitch =>
      'ඔබේම පුස්තකාලයේ මාතෘකා සහිත Blu-ray කවරවලින් රාක්කයක් තරම් උස කුළුණක් ගොඩනඟන්න. අද්දරින් එල්ලෙන කොටස් කපා ඉවත් කරන බැවින්, හරියටම මත තබන්න.';

  @override
  String get afterHoursCaseStackRemote => 'OK කවරය පහළට දමයි.';

  @override
  String get afterHoursCaseStackTouch => 'අතහැරීමට ඕනෑම තැනක තට්ටු කරන්න.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'පැඩල් ගඩොල් බිඳීමේ ක්රීඩාව';

  @override
  String get afterHoursPixelPurgePitch =>
      'දුර්වල කේතනයක් නිසා රූපය කොටු කොටු දෝෂවලින් පිරී ඇති අතර, ඒවා සෑම තත්පරයකම ටිකෙන් ටික පහළට එයි. ඒවා එහි ළඟා වීමට පෙර ඉවත් කිරීමට, වාදන බොත්තම කාල තීරුවේ වද්දවා ඉහළට යවන්න.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'වම සහ දකුණ කාල තීරුව එහා මෙහා කරයි. බෝලය ඉබේම දියත් වේ.';

  @override
  String get afterHoursPixelPurgeTouch => 'කාල තීරුව එහා මෙහා කිරීමට අදින්න.';

  @override
  String get afterHoursHowToPlay => 'ක්රීඩා කරන ආකාරය';

  @override
  String get afterHoursStart => 'ආරම්භය';

  @override
  String get afterHoursBackToGame => 'නැවත ක්රීඩාවට';

  @override
  String get afterHoursEnemies => 'සතුරන්';

  @override
  String get afterHoursObstacles => 'බාධක';

  @override
  String get afterHoursPowerups => 'බලගැන්වීම්';

  @override
  String get afterHoursCastShieldLine => 'එක් පහරක් වළකන පලිහක්.';

  @override
  String get afterHoursCastPointsLine => 'එකකට ලකුණු 25 යි.';

  @override
  String get afterHoursCastLagBat => 'ලැග් වවුලා';

  @override
  String get afterHoursCastLagBatLine => 'හිස මට්ටමින් එයි. යටින් ලිස්සා යන්න.';

  @override
  String get afterHoursCastGremlin => 'ස්ටැටික් ග්රෙම්ලින්';

  @override
  String get afterHoursCastGremlinLine =>
      'බිම හෝ සිවිලිම දිගේ පැන පැන එයි. උඩින් පනින්න.';

  @override
  String get afterHoursCastCable => 'කේබල් දඟරය';

  @override
  String get afterHoursCastCableLine =>
      'බිම හෝ සිවිලිමේ පහතින් ඇත. උඩින් පනින්න.';

  @override
  String get afterHoursCastBanner => 'බෆරින් බැනරය';

  @override
  String get afterHoursCastBannerLine =>
      'පුවරුව යටින් ලිස්සන්න. කණුව අනෙක් පැත්තේ බිත්තියකි.';

  @override
  String get afterHoursCastSkipIntro => 'ආරම්භය මඟහරින්න';

  @override
  String get afterHoursCastSkipIntroLine =>
      'ඕනෑම දෙයක් බිඳගෙන තත්පර 3 ක් වේගයෙන් දිව යයි.';

  @override
  String get afterHoursCastPopcorn => 'පොප්කෝන්';

  @override
  String get afterHoursCastRollingReel => 'ලිහිල් රීලය';

  @override
  String get afterHoursCastRollingReelLine =>
      'ඔබට වඩා වේගයෙන් මංතීරුවේ පෙරළෙයි. උඩින් පනින්න.';

  @override
  String get afterHoursCastUsher => 'ශාලා සේවකයා';

  @override
  String get afterHoursCastUsherLine =>
      'ඔබ දෙසට ඇවිද එමින් එක් වරක් මංතීරුව මාරු කරයි.';

  @override
  String get afterHoursCastVelvetRope => 'වෙල්වට් ලණුව';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'උස අඩුයි. උඩින් පනින්න හෝ මංතීරුව මාරු කරන්න.';

  @override
  String get afterHoursCastPopcornCart => 'පොප්කෝන් කරත්තය';

  @override
  String get afterHoursCastPopcornCartLine =>
      'පනින්න උස වැඩියි. මංතීරුව මාරු කරන්න.';

  @override
  String get afterHoursCastFrontRowPass => 'ඉදිරි පේළි අවසරපත';

  @override
  String get afterHoursCastMagnet => 'කාන්දම';

  @override
  String get afterHoursCastMagnetLine =>
      'තත්පර 8 ක් සියලු මංතීරුවල ටිකට්පත් ඇද ගනී.';

  @override
  String get afterHoursCastTicket => 'ටිකට්පත';

  @override
  String get afterHoursCastBug => 'බාධා කෘමියා';

  @override
  String get afterHoursCastBugLine => 'අහඹු ලෙස එහා මෙහා යයි.';

  @override
  String get afterHoursCastTangle => 'පැටලුම';

  @override
  String get afterHoursCastTangleLine => 'ඔබේ ප්ලගය පසුපස හෙමින් හඹා එයි.';

  @override
  String get afterHoursCastStatic => 'ස්ථිර';

  @override
  String get afterHoursCastStaticLine =>
      'අක්රිය කොටුවක්. සෑම සංඥා 3 කටම එකක් මතු වේ.';

  @override
  String get afterHoursCastBrick => 'බල ඇඩැප්ටරය';

  @override
  String get afterHoursCastBrickLine => 'සෑම සංඥා 5 කටම 2×2 බ්ලොක් එකක්.';

  @override
  String get afterHoursCastGhost => 'හොල්මන';

  @override
  String get afterHoursCastGhostLine =>
      'තත්පර 5 ක් දාරය හැර සියල්ල හරහා යා හැක.';

  @override
  String get afterHoursCastSnip => 'කැපුම';

  @override
  String get afterHoursCastSnipLine => 'අමතර ලකුණු සඳහා කේබලය දෙකට කපයි.';

  @override
  String get afterHoursCastSignal => 'සංඥාව';

  @override
  String get afterHoursCastSignalLine => 'ලකුණු සහ තවත් කැබලි 2 ක්.';

  @override
  String get afterHoursCastShelfCat => 'රාක්ක පූසා';

  @override
  String get afterHoursCastShelfCatLine =>
      'එන කවරයකට ගසා එහි ලිස්සන වේගය වැඩි කරයි.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray කවරය';

  @override
  String get afterHoursCastBluCaseLine =>
      'ඔබේ පුස්තකාලයේ එකක්. පිටතට නෙරා යන කොටස කැපී යයි.';

  @override
  String get afterHoursCastSteelbook => 'ලෝහ කවරය';

  @override
  String get afterHoursCastSteelbookLine =>
      'සෑම 10 වන කවරයම. බොහෝ වේගයෙන් ලිස්සා යයි.';

  @override
  String get afterHoursCastPerfect => 'විශිෂ්ට තැබීම';

  @override
  String get afterHoursCastPerfectLine =>
      'හරියටම උඩින් තැබුවොත් ගොඩ ටිකක් පළල් වේ.';

  @override
  String get afterHoursCastBoxSet => 'තැටි කට්ටලය';

  @override
  String get afterHoursCastBoxSetLine =>
      'එක දිගට විශිෂ්ට තැබීම් 3 කින් එය බොහෝ පළල් වේ.';

  @override
  String get afterHoursCastDeadPixel => 'මළ පික්සලය';

  @override
  String get afterHoursCastDeadPixelLine =>
      'ඉවත් කළ කොටුවලින් වැටේ. ඇල්ලුවොත් ධාවන තීරුව කුඩා වේ.';

  @override
  String get afterHoursCastMacroblock => 'මැක්රෝබ්ලොක්';

  @override
  String get afterHoursCastMacroblockLine => 'එක් පහරකින් ඉවත් වේ.';

  @override
  String get afterHoursCastKeyframe => 'ප්රධාන රාමුව';

  @override
  String get afterHoursCastKeyframeLine =>
      'පහර 3 කින් බිඳෙන අතර බලගැන්වීමක් වැටේ.';

  @override
  String get afterHoursCastHdrLine => 'තත්පර 8 ක් දෙගුණයක් පළල් ධාවන තීරුවක්.';

  @override
  String get afterHoursCastBufferNet => 'බෆරය';

  @override
  String get afterHoursCastBufferNetLine =>
      'ධාවන තීරුව යට දැලක්; එක් මඟහැරීමක් බේරාගනී.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'පනින්න තට්ටු කර, උඩදී යළි තට්ටු කර පෙරළෙන්න. ලිස්සන්න ඔබේ පැත්තට ස්වයිප් කරන්න.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'වම සහ දකුණ ධාවන තීරුව ලිස්සවයි.';

  @override
  String get remoteMediaNotificationTitle => 'දුරස්ථ පසුධාවන දැනුම්දීම';

  @override
  String get remoteMediaNotificationSubtitle =>
      'වෙනත් උපාංගයක නරඹන විට පද්ධති මාධ්ය පාලන පෙන්වන්න';

  @override
  String get remoteActivityWatching => 'Moonfin හි නරඹමින්';

  @override
  String get remoteActivityListening => 'Moonfin හි සවන් දෙමින්';

  @override
  String get clickpadSeeking => 'Clickpad මඟින් ඉදිරියට/ආපසු යාමට ඉඩ දෙන්න';

  @override
  String get clickpadSeekingDescription =>
      'වම, දකුණ සහ ටච්පෑඩ් ස්වයිප්වලින් ඉදිරියට/ආපසු යා හැකි අවස්ථා. නැතිනම් පළමු ස්වයිප් එකෙන් පාලන මතු වේ.';

  @override
  String get clickpadSeekingControlsVisible => 'පාලන පෙනෙන විට';

  @override
  String get clickpadSeekingPausedOnly => 'විරාමයේ පවතින විට පමණි';

  @override
  String get topNavbarStyle => 'ඉහළ තීරුවේ විලාසය';

  @override
  String get topNavbarStyleClassic => 'සම්භාව්‍ය';

  @override
  String get topNavbarStyleTabline => 'ටැබ් රේඛාව';

  @override
  String get topNavbarStyleAtlas => 'ඇට්ලස්';

  @override
  String get topNavbarStyleClassicHint => 'සම්මත තීරුව';

  @override
  String get topNavbarStyleTablineHint =>
      'පසුබිම් ආවරණයක් නොමැති, යටින් ඉරක් ඇති පෙළ ටැබ්';

  @override
  String get topNavbarStyleAtlasHint =>
      'ටැබ් මගින් කෙටිමං සහ කලා නිර්මාණ සහිත පුවරුවක් විවෘත වේ';

  @override
  String get sidebarStyle => 'පැති තීරුවේ විලාසය';

  @override
  String get sidebarStyleClassic => 'සම්භාව්‍ය';

  @override
  String get sidebarStyleReel => 'රීල්';

  @override
  String get sidebarStyleMosaic => 'මොසයික්';

  @override
  String get sidebarStyleClassicHint => 'සම්මත පැති තීරුව';

  @override
  String get sidebarStyleReelHint => 'ගමනාන්ත අතර කැරකෙන රෝදයක්';

  @override
  String get sidebarStyleMosaicHint =>
      'පුස්තකාල කලා නිර්මාණ සහිත ටයිල් පුවරුවක්';

  @override
  String navContinueIn(String section) {
    return '$section හි දිගටම බලන්න';
  }

  @override
  String navFeatured(String title) {
    return 'විශේෂාංගගත: $title';
  }

  @override
  String get navOpenMenu => 'මෙනුව විවෘත කරන්න';

  @override
  String get navReelSwipeHint =>
      'කැරකැවීමට ස්වයිප් කරන්න, යාමට මැද තට්ටු කරන්න';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'ඔබ $genres ප්රිය කරන නිසා';
  }

  @override
  String get siloSectionBecauseYouWatched => 'ඔබ නැරඹූ නිසා';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'ඔබ $title නැරඹූ නිසා';
  }

  @override
  String get siloSectionForYou => 'ඔබ වෙනුවෙන්';

  @override
  String get siloSectionHiddenGems => 'සැඟවුණු මැණික්';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'ඔබේ පුස්තකාලයේ ඉහළ ශ්රේණිගත නිර්මාණ';

  @override
  String get siloSectionNextInYourSeries => 'ඔබේ කතා මාලාවල මීළඟ කොටස';

  @override
  String get siloSectionPickedFromYourHistory => 'ඔබේ ඉතිහාසයෙන් තෝරාගත්';

  @override
  String get siloSectionPopularOnServer => 'මෙම සේවාදායකයේ ජනප්රිය දේ';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'ඔබ වැනි පැතිකඩ රසවිඳි දේ';

  @override
  String get siloSectionRandomPicks => 'අහඹු තේරීම්';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'මෑතකදී එක් කළ ශ්රව්ය පොත්';

  @override
  String get siloSectionRecentlyAddedEbooks => 'මෑතකදී එක් කළ විද්යුත් පොත්';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library හි මෑතකදී එක් කළ දේ';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'මෑතකදී එක් කළ මංගා';

  @override
  String get siloSectionRecentlyAddedMovies => 'මෑතකදී එක් කළ චිත්රපට';

  @override
  String get siloSectionRecentlyAddedTv => 'මෑතකදී එක් කළ රූපවාහිනී කතා මාලා';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'මෑතකදී නිකුත් වූ ශ්රව්ය පොත්';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'මෑතකදී නිකුත් වූ විද්යුත් පොත්';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library හි මෑතකදී නිකුත් වූ කොටස්';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library හි මෑතකදී නිකුත් වූ දේ';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'මෑතකදී නිකුත් වූ මංගා';

  @override
  String get siloSectionRecentlyReleasedMovies => 'මෑතකදී නිකුත් වූ චිත්රපට';

  @override
  String get siloSectionRecommendedForYou => 'ඔබ වෙනුවෙන් නිර්දේශිත';

  @override
  String get siloSectionReturningShows => 'නැවත එන කතා මාලා';

  @override
  String get siloSectionSeasonalChristmasClassics => 'නත්තල් සම්භාව්ය නිර්මාණ';

  @override
  String get siloSectionSeasonalChristmasComedies => 'නත්තල් හාස්ය චිත්රපට';

  @override
  String get siloSectionSeasonalChristmasFamily => 'පවුලේ නත්තල්';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'නත්තල් ප්රියතම';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark නත්තල්';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'නත්තල් ආදර හාස්ය චිත්රපට';

  @override
  String get siloSectionSeasonalEasterFaith => 'පාස්කු කතා';

  @override
  String get siloSectionSeasonalEasterFamily => 'පාස්කු චිත්රපට';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'පවුලේ ප්රියතම';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'පවුලේ චිත්රපට රාත්රිය';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'සජීවිකරණ හැලොවීන්';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'පවුලේ හැලොවීන්';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'හැලොවීන් ප්රියතම';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'හැලොවීන් බියජනක';

  @override
  String get siloSectionSeasonalHalloweenTv => 'හැලොවීන් රූපවාහිනී';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'නව වසරේ චිත්රපට';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'සෙනසුරාදා උදෑසන කාටූන්';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'සෙනසුරාදා උදෑසන ප්රියතම';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90 දශකයේ සෙනසුරාදා උදෑසන';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'අයර්ලන්ත චිත්රපට';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'අයර්ලන්ත රූපවාහිනී';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'ගිම්හාන දැවැන්ත චිත්රපට';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'සම්භාව්ය ගිම්හාන චිත්රපට';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'ගිම්හාන අතීත මතක';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'ස්තුති දීමේ දිනයේ චිත්රපට';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'සිත සතුටු කරන ප්රියතම';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'වැලන්ටයින් ප්රියතම';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'සම්භාව්ය ආදර කතා';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'ආදර නාට්ය';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'වැලන්ටයින් ආදර හාස්ය චිත්රපට';

  @override
  String get siloSectionSeasonalPicks => 'කාලීන තේරීම්';

  @override
  String siloSectionTopGenre(String genre) {
    return 'ඉහළම $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'අද හොඳම තේරීම්';

  @override
  String get siloSectionTopRated => 'ඉහළම ශ්රේණිගත කිරීම්';

  @override
  String get siloSectionTopRatedMovies => 'ඉහළම ශ්රේණිගත චිත්රපට';

  @override
  String get siloSectionTopRatedTv => 'ඉහළම ශ්රේණිගත කතා මාලා';

  @override
  String get siloSectionTrendingOnServer => 'සේවාදායකයේ ප්රවණතා';

  @override
  String get siloSectionTrendingThisWeek => 'මේ සතියේ ප්රවණතා';

  @override
  String get recordingsScopeMine => 'මගේ';

  @override
  String get recordingsScopeEveryone => 'සැමගේම';

  @override
  String get myRecordings => 'මගේ පටිගත කිරීම්';

  @override
  String get myRecordingsEmpty => 'ඔබ උපලේඛනගත කරන පටිගත කිරීම් මෙහි දිස් වේ.';

  @override
  String get addToMyRecordings => 'මගේ පටිගත කිරීම් වෙත එක් කරන්න';

  @override
  String get addedToMyRecordings => 'මගේ පටිගත කිරීම් වෙත එක් කරන ලදී';

  @override
  String get addSeriesToMyRecordings =>
      'කතා මාලාව මගේ පටිගත කිරීම් වෙත එක් කරන්න';

  @override
  String ownerRecordingOne(String name) {
    return '$name මෙය පටිගත කරමින් සිටී';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first සහ $second මෙය පටිගත කරමින් සිටිති';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වෙනත් පරිශීලකයින් $count දෙනෙක් මෙය පටිගත කරමින් සිටිති',
      one: 'වෙනත් පරිශීලකයින් $count දෙනෙක් මෙය පටිගත කරමින් සිටිති',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name ද මේ සඳහා රැඳී සිටී';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first සහ $second ද මේ සඳහා රැඳී සිටිති';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'වෙනත් පරිශීලකයින් $count දෙනෙක් ද මේ සඳහා රැඳී සිටිති',
      one: 'වෙනත් පරිශීලකයින් $count දෙනෙක් ද මේ සඳහා රැඳී සිටිති',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name ගේ මගේ පටිගත කිරීම්වල ද මෙය ඇත. අවලංගු කළහොත් එය සැමටම නවතී.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first සහ $second ගේ මගේ පටිගත කිරීම්වල ද මෙය ඇත. අවලංගු කළහොත් එය සැමටම නවතී.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'වෙනත් පරිශීලකයින් $count දෙනෙකුගේ ද මගේ පටිගත කිරීම්වල මෙය ඇත. අවලංගු කිරීමෙන් සියලු දෙනාටම එය නතර වේ.',
      one:
          'වෙනත් පරිශීලකයින් $count දෙනෙකුගේ ද මගේ පටිගත කිරීම්වල මෙය ඇත. අවලංගු කිරීමෙන් සියලු දෙනාටම එය නතර වේ.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name ගේ \'මගේ පටිගත කිරීම්\' තුළ ද මෙය ඇත. මැකීමෙන් එය සැමටම ඉවත් වේ.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first සහ $second ගේ \'මගේ පටිගත කිරීම්\' තුළ ද මෙය ඇත. මැකීමෙන් එය සැමටම ඉවත් වේ.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'වෙනත් පරිශීලකයින් $count දෙනෙකුගේ ද මගේ පටිගත කිරීම්වල මෙය ඇත. මකා දැමීමෙන් සියලු දෙනාටම එය ඉවත් වේ.',
      one:
          'වෙනත් පරිශීලකයින් $count දෙනෙකුගේ ද මගේ පටිගත කිරීම්වල මෙය ඇත. මකා දැමීමෙන් සියලු දෙනාටම එය ඉවත් වේ.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'තබා ගන්න';

  @override
  String get sharedCancelForEveryone => 'සැමටම අවලංගු කරන්න';

  @override
  String get sharedDeleteForEveryone => 'සැමටම මකන්න';

  @override
  String get sharedSeriesChange =>
      'වෙනත් පරිශීලකයන් ද මෙම කතා මාලාව පටිගත කරති. වෙනස්කම් සැමටම බලපායි.';

  @override
  String get sharedKeepAsIs => 'එලෙසම තබන්න';

  @override
  String get sharedChangeForEveryone => 'සැමටම වෙනස් කරන්න';

  @override
  String get showOriginalTitle => 'මුල් නාමය පෙන්වන්න';

  @override
  String get showOriginalTitleDetailsDescription =>
      'දේශීයකරණය කළ නාමයට වඩා වෙනස් වන විට විස්තර පිටුවල මුල් නාමය පෙන්වන්න';

  @override
  String get showOriginalTitleLibraryDescription =>
      'දේශීයකරණය කළ නාමයට වඩා වෙනස් වන විට පුස්තකාල අයිතමවල මුල් නාමය පෙන්වන්න';

  @override
  String get originalTitleModeOff => 'අක්‍රියයි';

  @override
  String get originalTitleModeReplace => 'මුල් නාමය පෙන්වන්න';

  @override
  String get originalTitleModeSubtitle => 'උප ශීර්ෂයක් ලෙස පෙන්වන්න';

  @override
  String get originalTitleModeParentheses => 'වරහන් තුළ පෙන්වන්න';

  @override
  String get readerLayoutSingle => 'තනි පිටුව';

  @override
  String get readerLayoutTwoPage => 'පිටු දෙක';

  @override
  String get readerLayoutVertical => 'සිරස්';

  @override
  String get readerRightToLeft => 'දකුණේ සිට වමට (මැන්ගා)';

  @override
  String get readerLeftToRight => 'වමේ සිට දකුණට';

  @override
  String get readerThumbnails => 'සිඟිති රූප';

  @override
  String get readerHighlight => 'උද්දීපනය කරන්න';

  @override
  String get readerHighlightSaved => 'උද්දීපනය සුරකින ලදී';

  @override
  String get readerTextSelected => 'පෙළ තෝරාගෙන ඇත';

  @override
  String get readerSearchInDocument => 'ලේඛනය තුළ සොයන්න';

  @override
  String get readerContents => 'අන්තර්ගතය';

  @override
  String get readerHighlights => 'උද්දීපන';

  @override
  String get readerNoHighlights => 'තවම උද්දීපන නැත';

  @override
  String get readerSettings => 'කියවීමේ සැකසුම්';

  @override
  String get readerThemeOriginal => 'මුල්';

  @override
  String get readerThemePaper => 'කඩදාසි';

  @override
  String get readerThemeQuiet => 'සන්සුන්';

  @override
  String get readerThemeCalm => 'සන්සුන්';

  @override
  String get readerThemeNight => 'රාත්රී';

  @override
  String get readerFontSystem => 'පද්ධතිය';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'මොනෝ';

  @override
  String get readerJustify => 'දෙපස සමපෙළ';

  @override
  String get readerBold => 'තද අකුරු';

  @override
  String get readerScroll => 'අනුචලනය';

  @override
  String get readerInvertColors => 'වර්ණ ප්රතිලෝම කරන්න';

  @override
  String get readerMarkRead => 'කියවූ ලෙස සලකුණු කරන්න';

  @override
  String get readerReload => 'නැවත පූරණය කරන්න';

  @override
  String get readerFontBook => 'පොත';

  @override
  String get readerLinkFailed => 'මෙම සබැඳිය විවෘත කළ නොහැකි විය';

  @override
  String get readerFitPage => 'පිටුව ගළපන්න';

  @override
  String get readerFitWidth => 'පළලට ගළපන්න';

  @override
  String get readerFitHeight => 'උසට ගළපන්න';

  @override
  String get readerZoom => 'විශාල කරන්න';

  @override
  String get readerReadNextIssue => 'මීළඟ කලාපය කියවන්න';

  @override
  String get readerPdfWrongPassword => 'එම මුරපදයෙන් මෙම PDF ගොනුව විවෘත නොවේ';

  @override
  String get shufflePickBadge => 'තෝරා ගන්න උදව්';

  @override
  String shufflePickProgress(int current, int total) {
    return '$total න් $current වන ප්රශ්නය';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$total න් $current';
  }

  @override
  String get shufflePickYourAnswers => 'ඔබේ පිළිතුරු';

  @override
  String get shufflePickChange => 'වෙනස් කරන්න';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ප්රශ්නය $number';
  }

  @override
  String get shufflePickTypeTitle => 'චිත්රපටයක්ද කතා මාලාවක්ද?';

  @override
  String get shufflePickTypeSub => 'එකක් තෝරන්න, නැත්නම් දෙකෙන් ඕනෑම එකක්.';

  @override
  String get shufflePickMovie => 'චිත්රපටයක්';

  @override
  String get shufflePickShow => 'කතා මාලාවක්';

  @override
  String get shufflePickEither => 'ඕනෑම එකක්';

  @override
  String get shufflePickAnythingGoes => 'ඕනෑම දෙයක් හරි';

  @override
  String get shufflePickMovieOrShow => 'චිත්රපටයක් හෝ කතා මාලාවක්';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'චිත්රපට $countString',
      one: 'චිත්රපට $countString',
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
      other: 'කතා මාලා $countString',
      one: 'කතා මාලා $countString',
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
      other: 'මාතෘකා $countString',
      one: 'මාතෘකා $countString',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'කුමන පුස්තකාලයද?';

  @override
  String get shufflePickLibrarySubMovies =>
      'චිත්රපට ඇති පුස්තකාල පමණක් ලැයිස්තුගත කර ඇත.';

  @override
  String get shufflePickLibrarySubShows =>
      'කතා මාලා ඇති පුස්තකාල පමණක් ලැයිස්තුගත කර ඇත.';

  @override
  String get shufflePickLibrarySubBoth =>
      'චිත්රපට හෝ කතා මාලා ඇති පුස්තකාල පමණක් ලැයිස්තුගත කර ඇත.';

  @override
  String get shufflePickAllLibraries => 'සියලුම පුස්තකාල';

  @override
  String get shufflePickGenreTitle => 'කැමති ප්රභේදයක් තිබේද?';

  @override
  String get shufflePickGenreSub => 'එකක් තෝරන්න, නැත්නම් විවෘතව තබන්න.';

  @override
  String get shufflePickAnyGenre => 'ඕනෑම ප්රභේදයක්';

  @override
  String get shufflePickTimeTitle => 'ඔබට කොපමණ වේලාවක් තිබේද?';

  @override
  String get shufflePickTimeSub => 'ගැළපෙන චිත්රපට පමණක් අපි තෝරන්නෙමු.';

  @override
  String get shufflePickTimeShort => 'මිනිත්තු 90 ට අඩු';

  @override
  String get shufflePickTimeShortHint => 'කෙටි දෙයක්';

  @override
  String get shufflePickTimeNormal => 'පැය 2 ක් පමණ';

  @override
  String get shufflePickTimeNormalHint => 'සාමාන්ය චිත්රපට රාත්රියක්';

  @override
  String get shufflePickTimeLong => 'දිගු චිත්රපටයක්';

  @override
  String get shufflePickTimeLongHint => 'දිගු ඒවා වුවත් කමක් නැහැ';

  @override
  String get shufflePickDoesntMatter => 'ගැටලුවක් නැහැ';

  @override
  String get shufflePickAnyLength => 'ඕනෑම දිගක්';

  @override
  String get shufflePickSeenTitle => 'කලින් නරඹා තිබේද?';

  @override
  String get shufflePickSeenSub =>
      'අලුත් එකක් බලන්න, නැත්නම් පැරණි ප්රියතම එකක් නැවත බලන්න.';

  @override
  String get shufflePickSomethingNew => 'අලුත් දෙයක්';

  @override
  String get shufflePickSomethingNewHint => 'තවම නරඹා නැහැ';

  @override
  String get shufflePickRewatch => 'නැවත නැරඹුමක්';

  @override
  String get shufflePickRewatchHint => 'පැරණි ප්රියතම එකක්';

  @override
  String get shufflePickSeenOrNot => 'නැරඹූ හෝ නොනැරඹූ';

  @override
  String get shufflePickProgressTitle => 'අලුත් දෙයක්ද, දිගටම බලනවාද?';

  @override
  String get shufflePickProgressSub =>
      'අලුත් කතා මාලාවක් අරඹන්න නැත්නම් නැවැත්වූ තැනින් බලන්න.';

  @override
  String get shufflePickStartNew => 'අලුත් දෙයක් අරඹන්න';

  @override
  String get shufflePickStartNewHint => 'ඔබ තවම අරඹා නැති කතා මාලා';

  @override
  String get shufflePickKeepWatching => 'දිගටම බලන්න';

  @override
  String get shufflePickKeepWatchingHint => 'නැවැත්වූ තැනින් අරඹන්න';

  @override
  String get shufflePickNewOrStarted => 'අලුත් හෝ ඇරඹූ';

  @override
  String get shufflePickSurprise => 'පුදුම කරන්න';

  @override
  String get shufflePickPicked => 'ඔබ වෙනුවෙන් තෝරාගත්';

  @override
  String get shufflePickClosest => 'ආසන්නතම ගැළපීම';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'සියලු පිළිතුරුවලට ගැළපෙන කිසිවක් හමු නොවූ නිසා, මෙම තේරීම ඔබේ $answers පිළිතුරු නොසලකා හරී.',
      one:
          'සියලු පිළිතුරුවලට ගැළපෙන කිසිවක් හමු නොවූ නිසා, මෙම තේරීම ඔබේ $answers පිළිතුරු නොසලකා හරී.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'නැරඹූ බව';

  @override
  String get shufflePickRelaxProgress => 'අලුත් හෝ ඇරඹූ බව';

  @override
  String get shufflePickRelaxTime => 'කාලය';

  @override
  String get shufflePickRelaxGenre => 'ප්රභේදය';

  @override
  String get shufflePickRelaxLibrary => 'පුස්තකාලය';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first සහ $second';
  }

  @override
  String get shufflePickMoreInfo => 'වැඩි විස්තර';

  @override
  String get shufflePickNotThisOne => 'මෙය නොවේ';

  @override
  String get shufflePickShuffleAgain => 'නැවත අහඹු ලෙස තෝරන්න';

  @override
  String get shufflePickStartOver => 'මුල සිට අරඹන්න';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'ගැළපුම් $totalString න් තේරීම $current',
      one: 'ගැළපුම් $totalString න් තේරීම $current',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'තවත් ගැළපෙන දෑ';

  @override
  String get shufflePickInProgress => 'නරඹමින් පවතී';

  @override
  String get shufflePickNothing => 'තෝරා ගැනීමට කිසිවක් නැත';

  @override
  String get shufflePickLoadFailed => 'සේවාදායකයෙන් පූරණය කළ නොහැකි විය.';

  @override
  String get subtitleSyncTitle => 'ශ්රව්ය සමඟ සමමුහුර්ත කරන්න';

  @override
  String get subtitleSyncAction => 'සමමුහුර්ත කරන්න';

  @override
  String get subtitleSyncReset => 'කාල සැකසුම යළි පිහිටුවන්න';

  @override
  String get subtitleSyncOriginalTiming => 'මුල් කාල සැකසුම';

  @override
  String get subtitleSyncHint =>
      'සේවාදායකය ශ්රව්ය පථයට සවන් දී එයට ගැළපෙන ලෙස උපසිරැසි සකසයි. දිගු වීඩියෝවකදී මේ සඳහා මිනිත්තු කිහිපයක් ගත විය හැකිය.';

  @override
  String get subtitleSyncQueued => 'සේවාදායකය සඳහා රැඳී සිටිමින්';

  @override
  String get subtitleSyncAnalyzing => 'ශ්රව්ය පථයට සවන් දෙමින්';

  @override
  String get subtitleSyncMatching => 'උපසිරැසි ගළපමින්';

  @override
  String get subtitleSyncAlreadySynced => 'උපසිරැසි දැනටමත් ශ්රව්ය පථයට ගැළපේ.';

  @override
  String get subtitleSyncNoMatch =>
      'මෙම උපසිරැසි ශ්රව්ය පථයට නොගැළපේ. ඒවා බොහෝ විට වෙනත් නිකුතුවක් සඳහා විය හැකිය.';

  @override
  String get subtitleSyncNoAudio =>
      'මෙම වීඩියෝවේ ශ්රව්ය පථය සේවාදායකයට කියවිය නොහැක.';

  @override
  String get subtitleSyncUnavailable =>
      'සේවාදායකයට දැන් උපසිරැසි සමමුහුර්ත කළ නොහැක. පසුව නැවත උත්සාහ කරන්න.';

  @override
  String get subtitleSyncChanged =>
      'සමමුහුර්ත කරමින් සිටින අතරතුර උපසිරැසි වෙනස් විය. නැවත උත්සාහ කරන්න.';

  @override
  String get subtitleSyncFailed => 'උපසිරැසි සමමුහුර්ත කළ නොහැකි විය.';

  @override
  String get subtitleSyncResetDone => 'මුල් කාල සැකසුම නැවත සකසා ඇත.';

  @override
  String get subtitleSyncError =>
      'සේවාදායකයේ උපසිරැසි සමමුහුර්තකරණයට සම්බන්ධ විය නොහැකි විය.';

  @override
  String get subtitleSyncForbidden => 'මෙම ගිණුමට උපසිරැසි සමමුහුර්ත කළ නොහැක.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'සමමුහුර්තයි ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'සේවාදායකය තවමත් සමමුහුර්ත කරමින් පවතී. ඊළඟ වතාවේ උපසිරැසි පූරණය වන විට නව වේලා ගැලපීම පෙන්වනු ඇත.';

  @override
  String get favoriteMoviesRow => 'ප්රියතම චිත්රපට';

  @override
  String get favoriteSeriesRow => 'ප්රියතම කතා මාලා';

  @override
  String get favoriteEpisodesRow => 'ප්රියතම කොටස්';

  @override
  String get favoritePeopleRow => 'ප්රියතම පුද්ගලයන්';

  @override
  String get favoriteArtistsRow => 'ප්රියතම කලාකරුවන්';

  @override
  String get favoriteMusicVideosRow => 'ප්රියතම සංගීත වීඩියෝ';

  @override
  String get favoriteAlbumsRow => 'ප්රියතම ඇල්බම';

  @override
  String get favoriteSongsRow => 'ප්රියතම ගීත';

  @override
  String get imdbListsTitle => 'IMDb ලැයිස්තු';

  @override
  String get imdbListsSubtitle => 'IMDb ලැයිස්තු පේළි පෙළගස්වන්න.';

  @override
  String get tmdbListsTitle => 'TMDB ලැයිස්තු';

  @override
  String get tmdbListsSubtitle => 'TMDB ලැයිස්තු පේළි පෙළගස්වන්න.';

  @override
  String get tmdbListsNeedsKey =>
      'මෙම විශේෂාංගය භාවිත කිරීමට Moonbase සැකසුම් තුළ TMDB API යතුර සකසා තිබිය යුතුය.';

  @override
  String get seerrRowsTitle => 'Seerr පේළි';

  @override
  String get seerrRowsSubtitle => 'Seerr සොයාගැනීම් පේළි සකසන්න.';

  @override
  String get customRowsTitle => 'අභිරුචි පේළි';

  @override
  String get customRowsSubtitle =>
      'උසස්: විවිධ මූලාශ්රවලින් මුල් පිටුව සඳහා අභිරුචි පේළි සකසන්න.';

  @override
  String get mediaTypeBadgesTitle => 'මාධ්ය වර්ග ලාංඡන';

  @override
  String get mediaTypeBadgesSubtitle =>
      'බාහිර මුල් පිටු පේළි කාඩ්පත්වල චිත්රපටය / කතා මාලාව ලේබල පෙන්වන්න';

  @override
  String get refreshCustomRowsTitle => 'අභිරුචි පේළි නැවුම් කරන්න';

  @override
  String get refreshCustomRowsSubtitle =>
      'අභිරුචි පේළි හැඹිලි සම්පූර්ණයෙන්ම නැවත යාවත්කාලීන කරන්න.';

  @override
  String get refreshCustomRowsProgressTitle => 'අභිරුචි පේළි නැවුම් කරමින්';

  @override
  String get refreshCustomRowsProgressBody =>
      'ඔබේ අභිරුචි පේළි නැවුම් කර ඒවායේ හැඹිලි යාවත්කාලීන කරමින්...';

  @override
  String get refreshCustomRowsDone => 'ඔබේ අභිරුචි පේළි නැවුම් කරන ලදී.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'අභිරුචි පේළි නැවුම් කිරීමට අසමත් විය: $detail';
  }

  @override
  String get rewatchRowTitle => 'නැවත නරඹන්න';

  @override
  String get displayRewatchRow => 'නැවත නැරඹුම් පේළිය පෙන්වන්න';

  @override
  String get displayRewatchRowSubtitle =>
      'මුල් පිටු කොටස්වල නැවත නැරඹීමේ පේළිය පෙන්වන්න.';

  @override
  String get rewatchSortDescription =>
      'සම්පූර්ණ කළ අයිතම පෙළගැස්වීමේ ක්රමය තෝරන්න';

  @override
  String get rewatchSortRecentlyWatched => 'මෑතකදී නැරඹූ';

  @override
  String get rewatchSortRandom => 'අහඹු';

  @override
  String get rewatchIncludeMovies => 'චිත්රපට ඇතුළත් කරන්න';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'නැවත නැරඹීමේ පේළියේ නැරඹූ චිත්රපට පෙන්වන්න';

  @override
  String get rewatchIncludeShows => 'කතා මාලා ඇතුළත් කරන්න';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'නැවත නැරඹීමේ පේළියේ නැරඹූ කතා මාලා පෙන්වන්න';

  @override
  String get rewatchIncludeCollections => 'එකතු ඇතුළත් කරන්න';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'නැවත නැරඹීමේ පේළියේ නැරඹූ එකතු පෙන්වන්න';

  @override
  String get homeRowKindCollections => 'එකතු පේළිය';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server වෙතින් එකතු පේළිය';
  }

  @override
  String get homeRowKindGenres => 'ප්රභේද පේළිය';

  @override
  String get homeRowKindPlaylists => 'ධාවන ලැයිස්තු පේළිය';

  @override
  String get homeRowKindAudio => 'ශ්රව්ය පේළිය';

  @override
  String get stillWatchingPromptDescription =>
      'අඛණ්ඩව කොටස් X කින් පසු දිගටම බලන්නදැයි විමසන්න.';

  @override
  String get audioRedetectTitle => 'නැවත හඳුනාගෙන නිර්දේශිත සැකසුම් යොදන්න';

  @override
  String get audioRedetectSubtitle =>
      'ශ්රව්ය හඳුනාගැනීම නැවත සිදු කර නිර්දේශිත සැකසුම් වෙත යළි සකසන්න.';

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
