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
  String get animeMarkerPending => 'පොරොත්තුවෙන්';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'අතුරුමුහුණතේ භාෂාව';

  @override
  String get systemLanguageDefault => 'පද්ධතියේ පෙරනිමිය';

  @override
  String get signIn => 'පුරන්න';

  @override
  String get signingIn => 'Signing in...';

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
  String get waitingForAuthorization => 'අවසරය සඳහා රැඳී සිටිමින්...';

  @override
  String get back => 'ආපසු';

  @override
  String get serverUnavailable => 'සේවාදායකය නොමැත';

  @override
  String get loginFailed => 'ඇතුළු වීම අසාර්ථක විය';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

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
  String get accountActive => 'ක්රියාකාරී';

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
  String get avatarPickerPeople => 'මිනිස්සු';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'දැන්';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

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
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'සම්භාව්‍ය';

  @override
  String get detailScreenStyleModern => 'නවීන';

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
  String get spotlightCollectionsCard => 'එකතු කිරීම්';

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
  String get detailScreenStylePremiere => 'මංගල දර්ශනය';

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
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'නිර්දේශ පද්ධතිය';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin නිර්දේශ නම් දේශීය පුස්තකාල ඇල්ගොරිතමය හෝ මාර්ගගත TMDb සමානතා මිතික භාවිත කරන්න. සටහන: මාර්ගගත නිර්දේශ සඳහා Seerr ඒකාබද්ධතාව අවශ්‍ය වේ.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin නිර්දේශ';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb සමානතාව';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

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
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'සම්භාව්‍ය';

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
  String get interfaceStyleAutomatic => 'ස්වයංක්‍රීය';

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
  String get interfaceLayoutAutomatic => 'ස්වයංක්‍රීය';

  @override
  String get interfaceLayoutTv => 'රූපවාහිනිය';

  @override
  String get interfaceLayoutDesktop => 'ඩෙස්ක්ටොප්';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'වීදුරු ගුණාත්මකභාවය';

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
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'ස්වයංක්‍රීය';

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
  String get rendererModeAuto => 'ස්වයංක්‍රීය';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'යෙදුම නැවත ආරම්භ නොකර Moonfin සහ Neon Pulse අතර මාරු වන්න';

  @override
  String get customThemeTitle => 'අභිරුචි තේමාව';

  @override
  String get customThemeSubtitle =>
      'අභිරුචි තේමා Moonfin පුරා දෘශ්‍ය අංග වෙනස් කරයි. ඔබේ විලාසයට ගැළපෙන විකල්පයක් තෝරන්න.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'සම්භාව්‍ය';

  @override
  String get keyboardStyleGlass => 'වීදුරු';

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
  String get gameOrientation => 'Game orientation';

  @override
  String get gameOrientationSubtitle =>
      'Screen orientation while playing games';

  @override
  String get landscape => 'Landscape';

  @override
  String get portrait => 'Portrait';

  @override
  String get gameEmulatorSettings => 'අනුකාරක සැකසීම්';

  @override
  String get gameNoCoreOptions => 'මෙම කෝරයෙහි සකස් කළ හැකි විකල්ප නොමැත.';

  @override
  String get gameHoldToOpenMenu => 'මෙනුව විවෘත කිරීමට තදින් අල්ලාගෙන සිටින්න';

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
  String get seriesStatusUnreleased => 'Unreleased';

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
  String get scrollToTop => 'Scroll to top';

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
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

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
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'මෙම කතුවරයා සඳහා පොත් කිසිවක් හමු නොවීය.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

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
  String get additionalParts => 'Additional Parts';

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
  String get goToAlbumOrArtist => 'Go to Album or Artist';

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
    return 'Deletion operation failed with the following error: $error';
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
  String get noOtherAudioTracks => 'No other audio tracks';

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
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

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
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'මධ්යම';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'ජංගම';

  @override
  String get originalFileNoReencoding => 'මුල් ගොනුව, නැවත කේතනය කිරීමක් නොමැත';

  @override
  String get originalFilesNoReencoding => 'මුල් ගොනු, නැවත කේතනය කිරීමක් නොමැත';

  @override
  String get noEpisodesLoaded => 'කථාංග කිසිවක් පූරණය කර නැත';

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
  String get starring => 'STARRING';

  @override
  String get directors => 'අධ්‍යක්ෂවරු';

  @override
  String get writer => 'රචකයා';

  @override
  String get writers => 'තිර රචකයන්';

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
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'සියලු සංගීතය කලවම් කර වාදනය කරන්න';

  @override
  String get carSignInPrompt => 'ඔබේ දුරකථනයෙන් Moonfin වෙත පුරන්න';

  @override
  String get carServerUnreachable => 'ඔබේ සේවාදායකයට ළඟා විය නොහැක';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return 'බාගැනීම් $count';
  }

  @override
  String get perfectMatch => 'පරිපූර්ණ ගැලපීම';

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
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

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
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'පසුධාවන තොරතුරු';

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
  String get keyNameDelete => 'මකන්න';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'මුල් පිටුව';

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
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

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
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'සජීවී';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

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
  String get seriesRecordingAllEpisodes => 'සියලු කථාංග';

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
  String get cancelRecordingAction => 'පටිගත කිරීම අවලංගු කරන්න';

  @override
  String get programSetToRecord => 'වැඩසටහන පටිගත කිරීමට සකසන ලදී';

  @override
  String get recordingCancelled => 'පටිගත කිරීම අවලංගු කරන ලදී';

  @override
  String get unableToCreateRecording => 'පටිගත කිරීමක් සෑදිය නොහැක';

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
  String get watch => 'නරඹන්න';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'වසන්න';

  @override
  String failedToPlayChannel(String name) {
    return '$name වාදනය කිරීමට අසමත් විය';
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
    return 'Still searching $sources';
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
    return 'Episode $first-$last';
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
  String get savedMediaRead => 'කියවන්න';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'නම';

  @override
  String get sortByDateAdded => 'Date added';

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
  String get settingsSearchHint => 'Search settings';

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
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'දර්ශක නැරඹුවා';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'සෑම විටම';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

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
  String get loadingAnimationSizeThumbnail => 'සිඟිති රුව';

  @override
  String get loadingAnimationSizeSmall => 'කුඩා';

  @override
  String get loadingAnimationSizeMedium => 'මධ්යම';

  @override
  String get loadingAnimationSizeLarge => 'විශාල';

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
  String get loadingAnimationPositionBouncing => 'පනින';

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
  String get snow => 'හිම';

  @override
  String get fireworks => 'ගිනිකෙළි';

  @override
  String get confetti => 'කොන්ෆෙට්ටි';

  @override
  String get fallingLeaves => 'වැටෙන කොළ';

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
  String get seasonalDensityNormal => 'සාමාන්යයි';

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
  String get seasonalRowCountry => 'රට';

  @override
  String get seasonalRowCountryAuto => 'ස්වයංක්‍රීය';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'වෙනත්';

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
  String get detailsBackgroundOpacity => 'Background Opacity';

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
  String get stretch => 'දිගු කරන්න';

  @override
  String get refreshRateSwitching => 'නැවුම් අනුපාත මාරු කිරීම';

  @override
  String get disabled => 'අක්‍රියයි';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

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
  String get showDescriptionOnPause => 'විරාමය මත විස්තරය පෙන්වන්න';

  @override
  String get dimVideoShowOverview =>
      'විරාමය ඇති අතරතුර වීඩියෝව අඳුරු කර දළ විශ්ලේෂණය පෙළ පෙන්වන්න';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD අගුළු බොත්තම';

  @override
  String get osdLockButtonDescription =>
      'දිගු එබීම දක්වා ස්පර්ශ ආදානය අවහිර කරන අගුළු බොත්තමක් පෙන්වන්න';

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
  String get detailMetadataStatus => 'මාලාවේ තත්ත්වය';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'ප්‍රභේද';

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
  String get detailSectionGroupOther => 'වෙනත්';

  @override
  String get detailSectionLogo => 'ලාංඡනය';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'ටැග්ලයින්';

  @override
  String get detailSectionPoster => 'පෝස්ටර්';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'ඊළඟට';

  @override
  String get detailSectionLyrics => 'ගී පද';

  @override
  String get detailSectionCast => 'කාස්ට් කරන්න';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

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
  String get detailSectionSeerrRecommendations => 'නිර්දේශ';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'පෙනී සිටීම්';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'චරිතාපදානය';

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
  String get upcomingEpisodeToday => 'අද';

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
  String get moveUp => 'ඉහළට ගෙන යන්න';

  @override
  String get moveDown => 'පහළට ගමන් කරන්න';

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
      'Pick the track the file marks as default before matching languages.';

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
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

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
  String get defaultToNoSubtitles => 'උපසිරැසි නැත යන්නට පෙරනිමිය';

  @override
  String get turnOffSubtitlesByDefault => 'පෙරනිමියෙන් උපසිරැසි අක්‍රිය කරන්න';

  @override
  String get subtitleSize => 'උපසිරැසි ප්රමාණය';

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
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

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
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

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
      'Transcoding: Time Remaining Unavailable';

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
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'මෙවලම් තීරුවේ පුස්තකාල පෙන්වන්න';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'සංචාලන තීරුවේ ලේබල සැමවිටම විදහන්න';

  @override
  String get showSeerrButton => 'Seerr බොත්තම පෙන්වන්න';

  @override
  String get navbarOpacity => 'Navbar පාරාන්ධතාව';

  @override
  String get navbarColor => 'නවබාර් වර්ණය';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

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
  String get libraryStyleClassic => 'සම්භාව්‍ය';

  @override
  String get libraryStyleModern => 'නවීන';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'සම්භාව්‍ය';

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
  String get musicLibraryStyleClassic => 'සම්භාව්‍ය';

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
  String get peekHomeRows => 'Peek Home Rows';

  @override
  String get peekHomeRowsDescription =>
      'Show the top half of the first row along the bottom of the media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'මැක්ඩී';

  @override
  String get mediaBarModeOff => 'අක්‍රියයි';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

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
  String get mediaBarSortDateAddedNewest => 'එක් කළ දිනය (නවතම පළමුව)';

  @override
  String get mediaBarSortDateAddedOldest => 'එක් කළ දිනය (පැරණිතම පළමුව)';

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
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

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
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'නවතම මාධ්‍ය';

  @override
  String get recentlyReleased => 'මෑතකදී නිකුත් කරන ලදී';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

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
  String get favoriteChannels => 'Favorite Channels';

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
  String get fullScreenRows => 'විස්තීරණ මුල් තිර පේළි';

  @override
  String get fullScreenRowsDescription =>
      'මුල් තිර පේළි එක් තිරයකට පේළි 1කට සීමා කරන්න';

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
  String get homeRowsExternalLists => 'බාහිර ලැයිස්තු';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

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
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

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
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'පසුතලය';

  @override
  String get screensaverBackdropBlack => 'කළු';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'නියොන් ස්පන්දනය';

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
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr සොයාගැනීමේ පේළි';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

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
  String get notificationsTitle => 'දැනුම්දීම්';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'පුස්තකාලය';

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
  String get notificationsRecordings => 'පටිගත කිරීම්';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'වෙනත්';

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
  String get notificationChannelGeneral => 'සාමාන්‍ය';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'ගැටලු';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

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
    return 'බාගත වෙමින් · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ආයාත වෙමින්';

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
    return 'අයිතම $count';
  }

  @override
  String get seerrSettings => 'Seerr සැකසීම්';

  @override
  String get requestMore => 'තවත් ඉල්ලන්න';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'ඉල්ලීම';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'ඉල්ලීම අවලංගු කරන්න';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moonfin හි සෙල්ලම් කරන්න';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return '$name විසින් ඉල්ලා ඇත';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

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
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'ඉල්ලීම ඉදිරිපත් කරන්න';

  @override
  String get allSeasons => 'සියලුම වාර';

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
  String get adminEmbyConnect => 'Emby සම්බන්ධ කරන්න';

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
  String get adminTranscodingHwaAdvanced => 'උසස්';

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
  String get adminExternalIdTypeBook => 'පොත';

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
  String get adminImageTypeMenu => 'මෙනුව';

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
  String get adminMetadataFieldArtists => 'කලාකරුවන්';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'ඇල්බමය';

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
  String get adminMetadataSectionRatings => 'ශ්රේණිගත කිරීම්';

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
  String get adminLiveTvTabRecordings => 'පටිගත කිරීම්';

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
  String get adminLogLevelNone => 'කිසිවක් නැත';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'අසාර්ථකයි';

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
  String get adminLogWatch => 'නරඹන්න';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'දළ විශ්ලේෂණය';

  @override
  String get adminGroupLibrary => 'පුස්තකාලය';

  @override
  String get adminGroupPlayback => 'නැවත ධාවනය';

  @override
  String get adminGroupPeople => 'මිනිස්සු';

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
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'ටැග්ලයින්';

  @override
  String get adminMetadataFieldOverview => 'දළ විශ්ලේෂණය';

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
  String get adminMetadataDisplayOrderTv => 'රූපවාහිනිය';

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
  String get adminMetadataPersonKindAuthor => 'කර්තෘ';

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
  String get adminMetadataLockFieldName => 'නම';

  @override
  String get adminMetadataLockFieldOverview => 'දළ විශ්ලේෂණය';

  @override
  String get adminMetadataLockFieldGenres => 'ප්‍රභේද';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'මිනිස්සු';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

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
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'ඔබගේ සෙවුමට ගැලපෙන ප්ලගීන කිසිවක් නැත';

  @override
  String get adminPluginsNoneInstalled => 'ප්ලගීන ස්ථාපනය කර නැත';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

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
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'එකක්';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'කලවම් කළා';

  @override
  String get syncPlayShuffleModeSorted => 'වර්ග කර ඇත';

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
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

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
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'කණ්ඩායම් නොමැත';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay කණ්ඩායමට සම්බන්ධ වන්නද?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay කණ්ඩායමකට සම්බන්ධ වීමෙන් ඔබේ වත්මන් පසුධාවන පෝලිම ප්‍රතිස්ථාපනය කළ හැක. දිගටම කරගෙන යන්නද?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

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
  String get pinIncorrect => 'වැරදි PIN අංකය';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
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
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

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
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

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
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'නැරඹූ ලෙස ලකුණු කරන්න';

  @override
  String get contextMenuMarkUnwatched => 'නොබැලු ලෙස ලකුණු කරන්න';

  @override
  String get contextMenuAddToFavorites => 'ප්‍රියතමයන් වෙත එක් කරන්න';

  @override
  String get contextMenuRemoveFromFavorites => 'ප්‍රියතමයන් වෙතින් ඉවත් කරන්න';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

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
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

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
  String get settingsHomePage => 'මුල් පිටුව';

  @override
  String get settingsTwentyFourHourClock => 'පැය 24 ඔරලෝසුව';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ඔරලෝසුව පෙන්වන ඕනෑම තැනක පැය 24 කාල හැඩතල ගැන්වීම භාවිතා කරන්න';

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
      'සංචාලන තීරුවේ කලවම් බොත්තම පෙන්වන්න';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'සංචාලන තීරුවේ ප්‍රභේද බොත්තම පෙන්වන්න';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'සංචාලන තීරුවේ ප්‍රියතම බොත්තම පෙන්වන්න';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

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
  String get emulatorCoreDownloading => 'බාගත කිරීම';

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
    return '$segment Segments';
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
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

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
      'Bitstream AC3 බාහිර විකේතකය වෙත';

  @override
  String get settingsCinemaMode => 'සිනමා මාදිලිය';

  @override
  String get settingsCinemaModeSubtitle =>
      'ප්‍රධාන විශේෂාංගයකට පෙර ට්‍රේලර්/පෙරෝල් වාදනය කරන්න';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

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
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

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
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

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
      'Couldn\'t download this theme. Check your connection and try again.';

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
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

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
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'තබා ගන්න';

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
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'මුල් තිර පේළි';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'සම්භාව්‍ය මඟින් පේළියකට රූප වර්ගය සහ තොරතුරු උඩැතිරිය තබා ගනී. නවීන මඟින් සිරස්-සිට-පසුබිම පේළි භාවිත කරයි.';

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
  String get homeRowOptions => 'විකල්ප';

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
      'Sort Favorites rows in ascending or descending order.';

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
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'ප්‍රභේද පේළි අයිතම';

  @override
  String get genresRowItemsDescription =>
      'ප්‍රභේද පේළිවල චිත්‍රපට, මාලා හෝ දෙකම පෙන්වන්න.';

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
  String get sinceYouWatchedSourceLocal => 'Moonfin නිර්දේශ';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb සමානතාව';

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
  String get selectAllStudios => 'සියල්ල තෝරන්න';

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
  String get filtersHeader => 'පෙරහන්';

  @override
  String get showHeader => 'Show';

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
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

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
  String get externalRowSortName => 'නම';

  @override
  String get externalRowSortReleaseDate => 'නිකුත් කරන දිනය';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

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
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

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
      'Android TV හි ඔබ තෝරාගත් බාහිර යෙදුමේ වීඩියෝ ධාවනය විවෘත කරන්න.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'ස්වයංක්‍රීය පෝලිම් කිරීම';

  @override
  String get preferSdhSubtitles => 'SDH උපසිරැසිවලට මුල් තැන දෙන්න';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'ස්වයංක්‍රීයව තෝරන විට SDH/CC උපසිරැසි පථවලට ප්‍රමුඛත්වය දෙන්න.';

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
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'කණ්ඩායම සමඟ නරඹන්න';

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
  String get watchPartyType => 'ටයිප් කරන්න';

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
  String get disk => 'තැටිය';

  @override
  String get openInBrowser => 'බ්‍රවුසරයේ විවෘත කරන්න';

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
    return 'තවත් +$count';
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
  String get achievementsDailyQuests => 'දිනපතා';

  @override
  String get achievementsWeeklyQuests => 'සතිපතා';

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
  String get achievementsAppearance => 'පෙනුම';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'මාතෘකා';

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
  String get achievementsStatsWatched => 'නරඹා ඇත';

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
  String get achievementsStatUsers => 'පරිශීලකයන්';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'ක්රියාකාරිත්වය';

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
  String get friendsDecline => 'ප්රතික්ෂේප කරන්න';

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
  String get chatGroupName => 'කණ්ඩායමේ නම';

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
  String get chatAdmin => 'පරිපාලක';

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
  String get chatLeave => 'කණ්ඩායම හැර යන්න';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'කණ්ඩායමක් සාදන්න';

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
  String get audiobookFullTimeline => 'Full Timeline';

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
    return 'Date Added: $date';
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
  String get sortAlphabetical => 'අකාරාදී';

  @override
  String get sortReleaseAscending => 'නිකුත් වූ පිළිවෙළ (ආරෝහණ)';

  @override
  String get sortReleaseDescending => 'නිකුත් වූ පිළිවෙළ (අවරෝහණ)';

  @override
  String get sortCustomDragDrop => 'අභිරුචි (ඇදගෙන-දමන්න)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'ධාවන ලැයිස්තු වර්ග කිරීමේ විකල්ප';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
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
  String get playlistTypeVideo => 'වීඩියෝ';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'ශ්‍රව්‍ය පොත';

  @override
  String get playlistTypeBook => 'පොත';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'ශ්‍රව්‍ය ධාවන ලැයිස්තු';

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
  String get filterTrailers => 'ට්‍රේලර්';

  @override
  String get filterExtras => 'අමතර';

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
  String get seerrOriginalLanguage => 'මුල් භාෂාව';

  @override
  String get seerrRuntime => 'ධාවන කාලය';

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
  String get setupStyleClassic => 'සම්භාව්‍ය';

  @override
  String get setupStyleModern => 'නවීන';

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
  String get setupStylePremiere => 'මංගල දර්ශනය';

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
  String get autoDownloadKeepAll => 'සියල්ල';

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
  String get autoDownloadDeleteNever => 'කවදාවත් නැහැ';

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
  String get downloadNotificationRunning => 'බාගත කිරීම';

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
  String get animationSpeedMedium => 'මධ්යම';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'අක්‍රියයි';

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
  String get bottomNavbarTabsAutomatic => 'ස්වයංක්‍රීය';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'ලබා ගත හැක';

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
  String get integrations => 'ඒකාබද්ධ කිරීම්';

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
  String get settingsAdvancedSection => 'උසස්';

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
  String get playlistSortReleaseDate => 'නිකුත් කරන දිනය';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'ධාවන කාලය';

  @override
  String get playlistSortLastPlayed => 'අවසන් වරට ක්‍රීඩා කළේ';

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
  String get librarySortAlbum => 'ඇල්බමය';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'ප්‍රභේදය';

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
  String get detailsBackdropFit => 'සුදුසුයි';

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
  String get recordPromptNow => 'දැන්';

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
  String get siloApproveSignInApprove => 'අනුමත කරන්න';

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
  String get calendarSettingsView => 'බලන්න';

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
  String get calendarSettingsSpecials => 'විශේෂ';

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
  String get calendarSettingsColorByType => 'ටයිප් කරන්න';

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
  String get calendarSettingsActions => 'ක්රියාවන්';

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
  String get afterHoursPlay => 'වාදනය කරන්න';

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
  String get afterHoursStart => 'ආරම්භය';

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
  String get afterHoursCastStatic => 'ස්ථිර';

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
  String get topNavbarStyleClassic => 'සම්භාව්‍ය';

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
  String get sidebarStyleClassic => 'සම්භාව්‍ය';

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
  String get sharedKeep => 'තබා ගන්න';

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
  String get originalTitleModeOff => 'අක්‍රියයි';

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
  String get readerThemeOriginal => 'මුල්';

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
  String get readerFontMono => 'මොනෝ';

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
  String get readerFontBook => 'පොත';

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
