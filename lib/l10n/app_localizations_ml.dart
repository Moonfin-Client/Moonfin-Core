// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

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
  String get animeMarkerPending => 'തീർപ്പാക്കാത്തത്';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'ഇന്റർഫേസ് ഭാഷ';

  @override
  String get systemLanguageDefault => 'സിസ്റ്റം ഡിഫോൾട്ട്';

  @override
  String get signIn => 'സൈൻ ഇൻ';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'ശൂന്യം';

  @override
  String connectingToServer(String serverName) {
    return '$serverName ലേക്ക് കണക്റ്റ് ചെയ്യുന്നു';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'രഹസ്യവാക്ക്';

  @override
  String get username => 'ഉപയോക്തൃനാമം';

  @override
  String get email => 'ഇമെയിൽ';

  @override
  String get quickConnectInstruction =>
      'നിങ്ങളുടെ സെർവറിൻ്റെ വെബ് ഡാഷ്‌ബോർഡിൽ ഈ കോഡ് നൽകുക:';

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
  String get waitingForAuthorization => 'അംഗീകാരത്തിനായി കാത്തിരിക്കുന്നു...';

  @override
  String get back => 'തിരികെ';

  @override
  String get serverUnavailable => 'സെർവർ ലഭ്യമല്ല';

  @override
  String get loginFailed => 'ലോഗിൻ ചെയ്യുന്നത് പരാജയപ്പെട്ടു';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ലഭ്യമല്ല: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ലഭ്യമല്ല ($status): $detail';
  }

  @override
  String get whosWatching => 'ആരാണ് നിരീക്ഷിക്കുന്നത്?';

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
  String get accountActive => 'സജീവമാണ്';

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
  String get avatarPickerPeople => 'ആളുകൾ';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'ഇപ്പോൾ';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'ഉപയോക്താവിനെ ചേർക്കുക';

  @override
  String get selectServer => 'സെർവർ തിരഞ്ഞെടുക്കുക';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin പതിപ്പ് $version';
  }

  @override
  String get savedServers => 'സംരക്ഷിച്ച സെർവറുകൾ';

  @override
  String get discoveredServers => 'കണ്ടെത്തിയ സെർവറുകൾ';

  @override
  String get noneFound => 'ഒന്നും കണ്ടെത്തിയില്ല';

  @override
  String get unableToConnectToServer => 'സെർവറിലേക്ക് കണക്റ്റുചെയ്യാനായില്ല';

  @override
  String get addServer => 'സെർവർ ചേർക്കുക';

  @override
  String get embyConnect => 'Emby ബന്ധിപ്പിക്കുക';

  @override
  String get removeServer => 'സെർവർ നീക്കം ചെയ്യുക';

  @override
  String removeServerConfirmation(String serverName) {
    return 'നിങ്ങളുടെ സെർവറുകളിൽ നിന്ന് \"$serverName\" നീക്കം ചെയ്യണോ?';
  }

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get remove => 'നീക്കം ചെയ്യുക';

  @override
  String get connectToServer => 'സെർവറിലേക്ക് ബന്ധിപ്പിക്കുക';

  @override
  String get serverAddress => 'സെർവർ വിലാസം';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'ബന്ധിപ്പിക്കുക';

  @override
  String get secureStorageUnavailable => 'സുരക്ഷിത സംഭരണം ലഭ്യമല്ല';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin നിങ്ങളുടെ സിസ്റ്റം കീറിംഗ് ആക്സസ് ചെയ്യാനായില്ല. ലോഗിൻ തുടരാം, പക്ഷേ കീറിംഗ് അൺലോക്ക് ചെയ്യുന്നതുവരെ സുരക്ഷിത ടോക്കൺ സംഭരണം ലഭ്യമല്ലായിരിക്കാം.';

  @override
  String get ok => 'ശരി';

  @override
  String get settingsAppearanceTheme => 'ആപ്പ് തീം';

  @override
  String get detailScreenStyle => 'വിശദാംശ സ്ക്രീൻ ശൈലി';

  @override
  String get detailScreenStyleSubtitle =>
      'ക്ലാസിക് എന്നത് യഥാർത്ഥ കേന്ദ്രീകൃത Moonfin ലേഔട്ടാണ്. മോഡേൺ എന്നത് ഒരു റെസ്പോൺസീവ് സിനിമാറ്റിക് ലേഔട്ടാണ്.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'ക്ലാസിക്';

  @override
  String get detailScreenStyleModern => 'മോഡേൺ';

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
  String get spotlightCollectionsCard => 'ശേഖരങ്ങൾ';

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
  String get detailScreenStylePremiere => 'പ്രീമിയർ';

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
  String get expandedTabs => 'വിപുലീകരിച്ച ടാബുകൾ';

  @override
  String get expandedTabsSubtitle =>
      'ടാബുകൾ ബ്രൗസ് ചെയ്യുമ്പോൾ ടാബ് ഉള്ളടക്കം സ്വയമേവ കാണിക്കുക. ഓരോ ടാബും സ്വമേധയാ തുറക്കാനും അടയ്ക്കാനും ഓഫ് ചെയ്യുക.';

  @override
  String get showTechnicalDetails => 'സാങ്കേതിക വിശദാംശങ്ങൾ കാണിക്കണോ?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'ബാനർ സംഗ്രഹത്തിൽ കോഡെക്, റെസലൂഷൻ, സ്ട്രീം വിവരങ്ങൾ കാണിക്കുക';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'ശുപാർശ സംവിധാനം';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends ലോക്കൽ-ലൈബ്രറി അൽഗോരിതം അല്ലെങ്കിൽ ഓൺലൈൻ TMDb യുടെ സാമ്യതാ മെട്രിക്സ് ഉപയോഗിക്കുക. ശ്രദ്ധിക്കുക: ഓൺലൈൻ ശുപാർശകൾക്ക് Seerr സംയോജനം ആവശ്യമാണ്.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb സാമ്യത';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'പേരന്റൽ റേറ്റിംഗ് പരിധി പ്രയോഗിക്കണോ?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'ലക്ഷ്യ മീഡിയയുടെ പേരന്റൽ റേറ്റിംഗ് അനുസരിച്ച് Moonfin Recommends നിർദ്ദേശങ്ങൾ പരിമിതപ്പെടുത്തുക';

  @override
  String get interfaceStyle => 'ഇന്റർഫേസ് ശൈലി';

  @override
  String get interfaceStyleSubtitle =>
      'ഓട്ടോമാറ്റിക് നിങ്ങളുടെ ഉപകരണവുമായി പൊരുത്തപ്പെടുന്നു. ഒരു രൂപം നിർബന്ധമാക്കാൻ Apple അല്ലെങ്കിൽ Material തിരഞ്ഞെടുക്കുക.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'ക്ലാസിക്';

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
  String get interfaceStyleAutomatic => 'ഓട്ടോമാറ്റിക്';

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
  String get interfaceLayoutAutomatic => 'ഓട്ടോമാറ്റിക്';

  @override
  String get interfaceLayoutTv => 'ടി.വി';

  @override
  String get interfaceLayoutDesktop => 'ഡെസ്ക്ടോപ്പ്';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'ഗ്ലാസ് ഗുണനിലവാരം';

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
      'ഓട്ടോ ഈ ഉപകരണത്തിനുള്ള മികച്ച ഗ്ലാസ് ഇഫക്റ്റ് തിരഞ്ഞെടുക്കുന്നു. ഫുൾ യഥാർത്ഥ ബ്ലർ നിർബന്ധമാക്കുന്നു; റിഡ്യൂസ്ഡ് GPU പവർ ലാഭിക്കുന്ന ഭാരം കുറഞ്ഞ ഗ്ലാസ് ഉപയോഗിക്കുന്നു.';

  @override
  String get glassQualityAuto => 'ഓട്ടോ';

  @override
  String get glassQualityFull => 'ഫുൾ';

  @override
  String get glassQualityReduced => 'റിഡ്യൂസ്ഡ്';

  @override
  String get performanceMode => 'പ്രകടനം';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'ഓട്ടോ';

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
  String get rendererModeAuto => 'ഓട്ടോ';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'ആപ്പ് പുനരാരംഭിക്കാതെ തന്നെ Moonfin, Neon Pulse എന്നിവയ്ക്കിടയിൽ മാറുക';

  @override
  String get customThemeTitle => 'ഇഷ്ടാനുസൃത തീം';

  @override
  String get customThemeSubtitle =>
      'ഇഷ്ടാനുസൃത തീമുകൾ Moonfin-ൽ ഉടനീളം വിഷ്വൽ ഘടകങ്ങൾ മാറ്റുന്നു. നിങ്ങളുടെ ശൈലിക്ക് അനുയോജ്യമായ ഒന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'ക്ലാസിക്';

  @override
  String get keyboardStyleGlass => 'ഗ്ലാസ്';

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
      'നിലവിലെ Moonfin നിങ്ങൾ എല്ലാവരും ഇഷ്ടപ്പെട്ടു';

  @override
  String get themeNeonPulse => 'നിയോൺ പൾസ്';

  @override
  String get themeNeonPulseSubtitle =>
      'മജന്ത ഗ്ലോ, സിയാൻ ടെക്‌സ്‌റ്റ്, ശക്തമായ ക്രോം കോൺട്രാസ്റ്റ് എന്നിവയ്‌ക്കൊപ്പം സിന്ത്‌വേവ് സ്‌റ്റൈലിംഗ്';

  @override
  String get themeGlass => 'ഗ്ലാസ്';

  @override
  String get themeGlassSubtitle =>
      'ഒഴുകുന്ന ഗ്രേഡിയന്റ് പശ്ചാത്തലം, ഫ്രോസ്റ്റഡ് പ്രതലങ്ങൾ, Apple-നീല ആക്സന്റ് എന്നിവയുള്ള ലിക്വിഡ്-ഗ്ലാസ് ശൈലി';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'കട്ടിയുള്ള പാലറ്റ്, ബ്ലോക്കി ബോർഡറുകൾ, കടുത്ത ഡ്രോപ്പ്-ഷാഡോകൾ, പിക്സൽ ഫോണ്ട് എന്നിവയുള്ള റെട്രോ പിക്സൽ-ആർട്ട് ശൈലി';

  @override
  String get embyConnectSignInSubtitle =>
      'നിങ്ങളുടെ Emby കണക്റ്റ് അക്കൗണ്ട് ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get emailOrUsername => 'ഇമെയിൽ അല്ലെങ്കിൽ ഉപയോക്തൃനാമം';

  @override
  String get selectAServer => 'ഒരു സെർവർ തിരഞ്ഞെടുക്കുക';

  @override
  String get tryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get noLinkedServers =>
      'ഈ Emby കണക്‌റ്റ് അക്കൗണ്ടിലേക്ക് സെർവറുകളൊന്നും ലിങ്ക് ചെയ്‌തിട്ടില്ല';

  @override
  String get invalidEmbyConnectCredentials =>
      'അസാധുവായ Emby കണക്റ്റ് ക്രെഡൻഷ്യലുകൾ';

  @override
  String get invalidEmbyConnectLogin =>
      'Emby Connect ഉപയോക്തൃനാമമോ പാസ്‌വേഡോ അസാധുവാണ്';

  @override
  String get embyConnectExchangeNotSupported =>
      'സെർവർ Emby കണക്റ്റ് എക്സ്ചേഞ്ചിനെ പിന്തുണയ്ക്കുന്നില്ല';

  @override
  String get embyConnectNetworkError =>
      'Emby Connect അല്ലെങ്കിൽ തിരഞ്ഞെടുത്ത സെർവറുമായി ബന്ധപ്പെടുമ്പോൾ നെറ്റ്‌വർക്ക് പിശക്';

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
  String get loadingLinkedServers => 'ലിങ്ക് ചെയ്‌ത സെർവറുകൾ ലോഡുചെയ്യുന്നു...';

  @override
  String get connectingToServerEllipsis => 'സെർവറിലേക്ക് ബന്ധിപ്പിക്കുന്നു...';

  @override
  String get noReachableAddress =>
      'എത്തിച്ചേരാവുന്ന വിലാസമൊന്നും നൽകിയിട്ടില്ല';

  @override
  String get invalidServerExchangeResponse =>
      'സെർവർ എക്സ്ചേഞ്ച് എൻഡ് പോയിൻ്റിൽ നിന്നുള്ള അസാധുവായ പ്രതികരണം';

  @override
  String unableToConnectTo(String target) {
    return '$target ലേക്ക് കണക്റ്റ് ചെയ്യാൻ കഴിഞ്ഞില്ല';
  }

  @override
  String get exitApp => 'Moonfin-ൽ നിന്ന് പുറത്തുകടക്കണോ?';

  @override
  String get exitAppConfirmation => 'പുറത്തുകടക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get exit => 'പുറത്ത്';

  @override
  String get gameMenu => 'മെനു';

  @override
  String get gamePaused => 'താൽക്കാലികമായി നിർത്തി';

  @override
  String get gameSaveState => 'സ്റ്റേറ്റ് സംരക്ഷിക്കുക';

  @override
  String get games => 'ഗെയിമുകൾ';

  @override
  String get gameLoadState => 'സ്റ്റേറ്റ് ലോഡ് ചെയ്യുക';

  @override
  String get gameFastForward => 'ഫാസ്റ്റ്-ഫോർവേഡ്';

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
  String get gameEmulatorSettings => 'എമുലേറ്റർ ക്രമീകരണങ്ങൾ';

  @override
  String get gameNoCoreOptions =>
      'ഈ കോറിന് ക്രമീകരിക്കാവുന്ന ഓപ്ഷനുകളൊന്നുമില്ല.';

  @override
  String get gameHoldToOpenMenu => 'മെനു തുറക്കാൻ അമർത്തിപ്പിടിക്കുക';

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
      'ഈ ഉപകരണത്തിൽ ഗെയിം കളിക്കുന്നത് ഇതുവരെ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get noHomeRowsLoaded => 'ഹോം വരികളൊന്നും ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get noHomeRowsHint =>
      'സജീവമായ ഹോം സെക്ഷനുകൾ പുതുക്കാനോ കുറയ്ക്കാനോ ശ്രമിക്കുക.';

  @override
  String get retryHomeRows => 'ഹോം വരികൾ വീണ്ടും ശ്രമിക്കുക';

  @override
  String get guide => 'വഴികാട്ടി';

  @override
  String get recordings => 'റെക്കോർഡിംഗുകൾ';

  @override
  String get schedule => 'ഷെഡ്യൂൾ';

  @override
  String get series => 'പരമ്പരകൾ';

  @override
  String get noItemsFound => 'ഇനങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get home => 'ഹോം';

  @override
  String get browseAll => 'എല്ലാം ബ്രൗസ് ചെയ്യുക';

  @override
  String get genres => 'വിഭാഗങ്ങൾ';

  @override
  String get collectionPlaceholder => 'ശേഖരണ ഇനങ്ങൾ ഇവിടെ ദൃശ്യമാകും';

  @override
  String get browseByLetter => 'കത്ത് ഉപയോഗിച്ച് ബ്രൗസ് ചെയ്യുക';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'അക്ഷരമാലാക്രമത്തിലുള്ള ബ്രൗസ് ഇവിടെ ദൃശ്യമാകും';

  @override
  String get suggestions => 'നിർദ്ദേശങ്ങൾ';

  @override
  String get suggestionsPlaceholder => 'നിർദ്ദേശിച്ച ഇനങ്ങൾ ഇവിടെ ദൃശ്യമാകും';

  @override
  String get failedToLoadLibraries =>
      'ലൈബ്രറികൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get noLibrariesFound => 'ലൈബ്രറികളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get library => 'ലൈബ്രറി';

  @override
  String get displaySettings => 'പ്രദർശന ക്രമീകരണങ്ങൾ';

  @override
  String get allGenres => 'എല്ലാ വിഭാഗങ്ങളും';

  @override
  String get noGenresFound => 'വിഭാഗങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String failedToLoadFolderError(String error) {
    return 'ഫോൾഡർ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String get thisFolderIsEmpty => 'ഈ ഫോൾഡർ ശൂന്യമാണ്';

  @override
  String itemCountLabel(int count) {
    return '$count ഇനങ്ങൾ';
  }

  @override
  String get failedToLoadFavorites => 'പ്രിയപ്പെട്ടവ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get noFavoritesYet => 'ഇതുവരെ പ്രിയങ്കരങ്ങളൊന്നുമില്ല';

  @override
  String get favorites => 'പ്രിയപ്പെട്ടവ';

  @override
  String totalCountItems(int count) {
    return '$count ഇനങ്ങൾ';
  }

  @override
  String get continuing => 'തുടരുന്നു';

  @override
  String get ended => 'അവസാനിച്ചു';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'അടുക്കുക & ഫിൽട്ടർ ചെയ്യുക';

  @override
  String get type => 'ടൈപ്പ് ചെയ്യുക';

  @override
  String get sortBy => 'ഇങ്ങനെ അടുക്കുക';

  @override
  String get display => 'പ്രദർശിപ്പിക്കുക';

  @override
  String get imageType => 'ഇമേജ് തരം';

  @override
  String get posterSize => 'പോസ്റ്റർ വലിപ്പം';

  @override
  String get small => 'ചെറുത്';

  @override
  String get medium => 'ഇടത്തരം';

  @override
  String get large => 'വലിയ';

  @override
  String get extraLarge => 'എക്സ്ട്രാ ലാർജ്';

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
    return '$name — വിഭാഗങ്ങൾ';
  }

  @override
  String get views => 'കാഴ്ചകൾ';

  @override
  String get albums => 'ആൽബങ്ങൾ';

  @override
  String get albumArtists => 'ആൽബം ആർട്ടിസ്റ്റുകൾ';

  @override
  String get artists => 'കലാകാരന്മാർ';

  @override
  String get bookmarks => 'ബുക്ക്മാർക്കുകൾ';

  @override
  String get noSavedBookmarks =>
      'ഈ ശീർഷകത്തിനായി ഇതുവരെ സംരക്ഷിച്ച ബുക്ക്‌മാർക്കുകളൊന്നുമില്ല.';

  @override
  String get openBook => 'പുസ്തകം തുറക്കുക';

  @override
  String get chapter => 'അധ്യായം';

  @override
  String get page => 'പേജ്';

  @override
  String get bookmark => 'ബുക്ക്മാർക്ക്';

  @override
  String get justNow => 'ഇപ്പോള്';

  @override
  String minutesAgo(int count) {
    return '$countമി മുമ്പ്';
  }

  @override
  String hoursAgo(int count) {
    return '$countമ മുമ്പ്';
  }

  @override
  String daysAgo(int count) {
    return '$countദി മുമ്പ്';
  }

  @override
  String get discoverySubjects => 'കണ്ടെത്തൽ വിഷയങ്ങൾ';

  @override
  String get apply => 'പ്രയോഗിക്കുക';

  @override
  String get openLink => 'ലിങ്ക് തുറക്കുക';

  @override
  String get scanWithYourPhone => 'നിങ്ങളുടെ ഫോൺ ഉപയോഗിച്ച് സ്കാൻ ചെയ്യുക';

  @override
  String get audiobookGenres => 'ഓഡിയോബുക്ക് വിഭാഗങ്ങൾ';

  @override
  String get scrollLeft => 'ഇടത്തേക്ക് സ്ക്രോൾ ചെയ്യുക';

  @override
  String get scrollRight => 'വലത്തേക്ക് സ്ക്രോൾ ചെയ്യുക';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'ഈ തരം ഇപ്പോൾ ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get continueReading => 'വായന തുടരുക';

  @override
  String get savedHighlights => 'സംരക്ഷിച്ച ഹൈലൈറ്റുകൾ';

  @override
  String get continueListening => 'കേൾക്കുന്നത് തുടരുക';

  @override
  String get listen => 'കേൾക്കുക';

  @override
  String get resume => 'തുടരുക';

  @override
  String get failedToLoadLibrary => 'ലൈബ്രറി ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get popularNow => 'ഇപ്പോൾ ജനപ്രിയമായത്';

  @override
  String get savedForLater => 'പിന്നീട് വേണ്ടി സംരക്ഷിച്ചു';

  @override
  String get topListens => 'മികച്ച ശ്രവിക്കുന്നവ';

  @override
  String get unreadDiscoveries => 'വായിക്കാത്ത കണ്ടെത്തലുകൾ';

  @override
  String get pickUpAgain => 'വീണ്ടും എടുക്കുക';

  @override
  String get bookHighlightsDescription =>
      'ഹൈലൈറ്റുകളോ പ്രിയങ്കരങ്ങളോ വായനാ പുരോഗതിയോ ഉള്ള നിങ്ങളുടെ പുസ്‌തകങ്ങൾ.';

  @override
  String get handPickedFromLibrary =>
      'നിങ്ങളുടെ ലൈബ്രറിയിൽ നിന്ന് തിരഞ്ഞെടുത്തത്.';

  @override
  String get handPickedFromListeningQueue =>
      'നിങ്ങളുടെ ശ്രവിക്കുന്ന ക്യൂവിൽ നിന്ന് തിരഞ്ഞെടുത്തത്.';

  @override
  String get booksWithHighlights =>
      'ഹൈലൈറ്റുകളോ പ്രിയങ്കരങ്ങളോ വായനാ പുരോഗതിയോ ഉള്ള പുസ്‌തകങ്ങൾ.';

  @override
  String get jumpBackNarration =>
      'നിങ്ങളുടെ സ്ഥലത്തെ വേട്ടയാടാതെ ആഖ്യാനത്തിലേക്ക് മടങ്ങുക.';

  @override
  String get unreadBooksReady =>
      'അടുത്ത നിശബ്‌ദ സമയത്തേക്ക് വായിക്കാത്ത പുസ്തകങ്ങൾ തയ്യാറാണ്.';

  @override
  String get quickAccessFavorites =>
      'നിങ്ങൾ തിരികെ വരുന്ന പുസ്‌തകങ്ങളിലേക്കുള്ള ദ്രുത പ്രവേശനം.';

  @override
  String get searchAudiobooks => 'ഓഡിയോബുക്കുകൾ തിരയുക';

  @override
  String get searchYourLibrary => 'നിങ്ങളുടെ ലൈബ്രറി തിരയുക';

  @override
  String get pickUpStory => 'നിങ്ങൾ നിർത്തിയിടത്ത് നിന്ന് കഥ എടുക്കുക';

  @override
  String get savedPlacesChapters =>
      'നിങ്ങളുടെ സംരക്ഷിച്ച സ്ഥലങ്ങളും പൂർത്തിയാകാത്ത അധ്യായങ്ങളും';

  @override
  String authorsCount(int count) {
    return '$count രചയിതാക്കൾ';
  }

  @override
  String genresCount(int count) {
    return '$count വിഭാഗങ്ങൾ';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% പൂർത്തിയായി';
  }

  @override
  String get readyWhenYouAre => 'നിങ്ങൾ ആയിരിക്കുമ്പോൾ തയ്യാറാണ്';

  @override
  String get details => 'വിശദാംശങ്ങൾ';

  @override
  String get listeningRoom => 'ശ്രവണമുറി';

  @override
  String get bookmarksAndProgress => 'ബുക്ക്‌മാർക്കുകളും പുരോഗതിയും';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'വായന-ആദ്യ ബ്രൗസിംഗിനായി ക്രമീകരിച്ച $count ശീർഷകങ്ങൾ.';
  }

  @override
  String get titles => 'ശീർഷകങ്ങൾ';

  @override
  String get allTitles => 'എല്ലാ ശീർഷകങ്ങളും';

  @override
  String get authors => 'രചയിതാക്കൾ';

  @override
  String get browseByAuthor => 'രചയിതാവ് പ്രകാരം ബ്രൗസ് ചെയ്യുക';

  @override
  String get browseByGenre => 'തരം അനുസരിച്ച് ബ്രൗസ് ചെയ്യുക';

  @override
  String get discover => 'കണ്ടെത്തുക';

  @override
  String get noBookmarkedItems => 'ബുക്ക്‌മാർക്ക് ചെയ്‌ത ഇനങ്ങളൊന്നുമില്ല';

  @override
  String get nothingMatchesSection =>
      'ഈ വിഭാഗവുമായി ഇതുവരെ ഒന്നും പൊരുത്തപ്പെടുന്നില്ല. മറ്റൊരു ടാബ് പരീക്ഷിക്കുക അല്ലെങ്കിൽ ലൈബ്രറി സമന്വയം പൂർത്തിയാക്കിയ ശേഷം തിരികെ വരിക.';

  @override
  String get audiobooks => 'ഓഡിയോബുക്കുകൾ';

  @override
  String noLabelFound(String label) {
    return '$label ഒന്നും കണ്ടെത്തിയില്ല';
  }

  @override
  String get folder => 'ഫോൾഡർ';

  @override
  String get filters => 'ഫിൽട്ടറുകൾ';

  @override
  String get readingStatus => 'വായനാ നില';

  @override
  String get playedStatus => 'പ്ലേ ചെയ്ത സ്റ്റാറ്റസ്';

  @override
  String get readStatus => 'വായിക്കുക';

  @override
  String get watched => 'കണ്ടവ';

  @override
  String get unread => 'വായിക്കാത്തത്';

  @override
  String get unwatched => 'കാണാത്തവ';

  @override
  String get seriesStatus => 'സീരീസ് സ്റ്റാറ്റസ്';

  @override
  String get allLibraries => 'എല്ലാ ലൈബ്രറികളും';

  @override
  String get books => 'പുസ്തകങ്ങൾ';

  @override
  String get latestBooks => 'ഏറ്റവും പുതിയ പുസ്തകങ്ങൾ';

  @override
  String get latestAudiobooks => 'ഏറ്റവും പുതിയ ഓഡിയോബുക്കുകൾ';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പുസ്തകങ്ങൾ',
      one: '1 പുസ്തകം',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'പുസ്തകം';

  @override
  String get bookFormatAudiobook => 'ഓഡിയോബുക്ക്';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'ഈ രചയിതാവിനായി പുസ്‌തകങ്ങളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% വായിച്ചു';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time ബാക്കി';
  }

  @override
  String get bookHeroRead => 'വായിക്കുക';

  @override
  String get bookHeroListen => 'കേൾക്കുക';

  @override
  String get author => 'രചയിതാവ്';

  @override
  String get unknownAuthor => 'അജ്ഞാത രചയിതാവ്';

  @override
  String get uncategorized => 'വർഗ്ഗീകരിക്കാത്തത്';

  @override
  String get overview => 'അവലോകനം';

  @override
  String get noLibrivoxDescription =>
      'ഈ ശീർഷകത്തിന് LibriVox ഇതുവരെ വിവരണമൊന്നും നൽകിയിട്ടില്ല.';

  @override
  String get readers => 'വായനക്കാർ';

  @override
  String get openLinks => 'ലിങ്കുകൾ തുറക്കുക';

  @override
  String get librivoxPage => 'LibriVox പേജ്';

  @override
  String get internetArchive => 'ഇൻ്റർനെറ്റ് ആർക്കൈവ്';

  @override
  String get rssFeed => 'ആർഎസ്എസ് ഫീഡ്';

  @override
  String get downloadZip => 'Zip ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String sectionCountLabel(int count) {
    return '$count വിഭാഗങ്ങൾ';
  }

  @override
  String firstPublished(int year) {
    return 'ആദ്യം പ്രസിദ്ധീകരിച്ചത് $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'ഈ ശീർഷകത്തിന് Open Library എന്നതിൽ നിന്ന് ഇതുവരെ ഒരു അവലോകനവും ലഭ്യമല്ല.';

  @override
  String get subjects => 'വിഷയങ്ങൾ';

  @override
  String get all => 'എല്ലാം';

  @override
  String booksCount(int count) {
    return '$count പുസ്തകങ്ങൾ';
  }

  @override
  String get couldNotLoadSubject => 'ഈ വിഷയം ഇപ്പോൾ ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get audiobookDetails => 'ഓഡിയോബുക്ക് വിശദാംശങ്ങൾ';

  @override
  String authorsCountTitle(int count) {
    return '$count രചയിതാക്കൾ';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഓഡിയോബുക്കുകൾ',
      one: '1 ഓഡിയോബുക്ക്',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ട്രാക്ക് ലിസ്റ്റ്';

  @override
  String get itemListPlaceholder => 'ഇനങ്ങളുടെ ലിസ്റ്റ് ഇവിടെ ദൃശ്യമാകും';

  @override
  String get failedToLoad => 'ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get delete => 'ഇല്ലാതാക്കുക';

  @override
  String get save => 'സംരക്ഷിക്കുക';

  @override
  String get moreLikeThis => 'ഇത് പോലെ കൂടുതൽ';

  @override
  String get castAndCrew => 'കാസ്റ്റ് & ക്രൂ';

  @override
  String get collection => 'ശേഖരണം';

  @override
  String get episodes => 'എപ്പിസോഡുകൾ';

  @override
  String get nextUp => 'അടുത്തത്';

  @override
  String get seasons => 'സീസണുകൾ';

  @override
  String get chapters => 'അധ്യായങ്ങൾ';

  @override
  String get features => 'ഫീച്ചറുകൾ';

  @override
  String get movies => 'സിനിമകൾ';

  @override
  String get musicVideos => 'മ്യൂസിക് വീഡിയോകൾ';

  @override
  String get other => 'മറ്റുള്ളവ';

  @override
  String get discography => 'ഡിസ്ക്കോഗ്രാഫി';

  @override
  String get similarArtists => 'സമാന കലാകാരന്മാർ';

  @override
  String get tableOfContents => 'ഉള്ളടക്ക പട്ടിക';

  @override
  String get tracklist => 'ട്രാക്ക്ലിസ്റ്റ്';

  @override
  String discNumber(int number) {
    return 'ഡിസ്ക് $number';
  }

  @override
  String get biography => 'ജീവചരിത്രം';

  @override
  String get authorDetails => 'രചയിതാവിൻ്റെ വിശദാംശങ്ങൾ';

  @override
  String get noOverviewAvailable =>
      'ഈ ശീർഷകത്തിന് ഇതുവരെ ഒരു അവലോകനവും ലഭ്യമല്ല.';

  @override
  String get noBiographyAvailable => 'ഈ രചയിതാവിന് ജീവചരിത്രമൊന്നും ലഭ്യമല്ല.';

  @override
  String get unableToLoadAuthorDetails =>
      'രചയിതാവിൻ്റെ വിശദാംശങ്ങൾ ഇപ്പോൾ ലോഡ് ചെയ്യാൻ കഴിയുന്നില്ല.';

  @override
  String published(int year) {
    return 'പ്രസിദ്ധീകരിച്ചത് $year';
  }

  @override
  String get publicationDateUnknown => 'പ്രസിദ്ധീകരണ തീയതി അജ്ഞാതമാണ്';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സീസണുകൾ',
      one: '1 സീസൺ',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time ന് അവസാനിക്കുന്നു';
  }

  @override
  String get items => 'ഇനങ്ങൾ';

  @override
  String get extras => 'എക്സ്ട്രാകൾ';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'ബിഹൈൻഡ് ദ സീൻസ്';

  @override
  String get deletedScenes => 'ഒഴിവാക്കിയ രംഗങ്ങൾ';

  @override
  String get featurettes => 'ഫീച്ചറെറ്റുകൾ';

  @override
  String get interviews => 'അഭിമുഖങ്ങൾ';

  @override
  String get scenes => 'രംഗങ്ങൾ';

  @override
  String get shorts => 'ഹ്രസ്വചിത്രങ്ങൾ';

  @override
  String get trailers => 'ട്രെയിലറുകൾ';

  @override
  String timeRemaining(String time) {
    return '$time ബാക്കി';
  }

  @override
  String endsIn(String time) {
    return '$time ൽ അവസാനിക്കുന്നു';
  }

  @override
  String get view => 'കാണുക';

  @override
  String get resumeReading => 'വായന പുനരാരംഭിക്കുക';

  @override
  String get read => 'വായിക്കുക';

  @override
  String resumeFrom(String position) {
    return '$position ൽ നിന്ന് പുനരാരംഭിക്കുക';
  }

  @override
  String get play => 'പ്ലേ ചെയ്യുക';

  @override
  String get startOver => 'വീണ്ടും ആരംഭിക്കുക';

  @override
  String get restart => 'പുനരാരംഭിക്കുക';

  @override
  String get readOffline => 'ഓഫ്‌ലൈനിൽ വായിക്കുക';

  @override
  String get playOffline => 'ഓഫ്‌ലൈനിൽ പ്ലേ ചെയ്യുക';

  @override
  String get audio => 'ഓഡിയോ';

  @override
  String get subtitles => 'സബ്ടൈറ്റിലുകൾ';

  @override
  String get version => 'പതിപ്പ്';

  @override
  String get cast => 'കാസ്റ്റ് ചെയ്യുക';

  @override
  String get castMembers => 'കാസ്റ്റ് ചെയ്യുക';

  @override
  String get trailer => 'ട്രെയിലർ';

  @override
  String get finished => 'തീർന്നു';

  @override
  String get favorited => 'പ്രിയപ്പെട്ടത്';

  @override
  String get favorite => 'പ്രിയപ്പെട്ടത്';

  @override
  String get playlist => 'പ്ലേലിസ്റ്റ്';

  @override
  String get downloaded => 'ഡൗൺലോഡ് ചെയ്തു';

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
  String get downloadAll => 'എല്ലാം ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get download => 'ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get deleteDownloaded => 'ഡൗൺലോഡ് ചെയ്‌തത് ഇല്ലാതാക്കുക';

  @override
  String get goToSeries => 'സീരീസിലേക്ക് പോകുക';

  @override
  String get goToAlbum => 'ആൽബത്തിലേക്ക് പോകുക';

  @override
  String get goToArtist => 'കലാകാരനിലേക്ക് പോകുക';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'മെറ്റാഡാറ്റ എഡിറ്റ് ചെയ്യുക';

  @override
  String get less => 'കുറവ്';

  @override
  String get more => 'കൂടുതൽ';

  @override
  String get deleteItem => 'ഇനം ഇല്ലാതാക്കുക';

  @override
  String get deletePlaylist => 'പ്ലേലിസ്റ്റ് ഇല്ലാതാക്കുക';

  @override
  String get deletePlaylistMessage =>
      'സെർവറിൽ നിന്ന് ഈ പ്ലേലിസ്റ്റ് ഇല്ലാതാക്കണോ?';

  @override
  String get deleteItemMessage => 'സെർവറിൽ നിന്ന് ഈ ഇനം ഇല്ലാതാക്കണോ?';

  @override
  String get failedToDeletePlaylist =>
      'പ്ലേലിസ്റ്റ് ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get failedToDeleteItem => 'ഇനം ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'പ്ലേലിസ്റ്റ് പേരുമാറ്റുക';

  @override
  String get playlistName => 'പ്ലേലിസ്റ്റ് പേര്';

  @override
  String get deleteDownloadedAlbum => 'ഡൗൺലോഡ് ചെയ്ത ആൽബം ഇല്ലാതാക്കുക';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" നായി ഡൗൺലോഡ് ചെയ്ത ട്രാക്കുകൾ ഇല്ലാതാക്കണോ?';
  }

  @override
  String get downloadedTracksDeleted => 'ഡൗൺലോഡ് ചെയ്ത ട്രാക്കുകൾ ഇല്ലാതാക്കി';

  @override
  String get downloadedTracksDeleteFailed =>
      'ഡൗൺലോഡ് ചെയ്‌ത ചില ട്രാക്കുകൾ ഇല്ലാതാക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get noTracksLoaded => 'ട്രാക്കുകളൊന്നും ലോഡ് ചെയ്തിട്ടില്ല';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel ഒന്നും ലോഡ് ചെയ്തിട്ടില്ല';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title ഡൗൺലോഡ് ചെയ്യുന്നു ($count ഇനങ്ങൾ)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'സെർവറിൽ നിന്ന് \"$name\" ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ? ഈ പ്രവർത്തനം പഴയപടിയാക്കാൻ കഴിയില്ല.';
  }

  @override
  String get itemDeleted => 'ഇനം ഇല്ലാതാക്കി';

  @override
  String get noPlayableTrailerFound =>
      'പ്ലേ ചെയ്യാവുന്ന ട്രെയിലറൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'പിന്തുണയ്ക്കാത്ത പുസ്തക ഫോർമാറ്റ്: .$extension';
  }

  @override
  String get audioTrack => 'ഓഡിയോ ട്രാക്ക്';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'സബ്ടൈറ്റിൽ ട്രാക്ക്';

  @override
  String get none => 'ഒന്നുമില്ല';

  @override
  String get downloadSubtitlesLabel => 'സബ്‌ടൈറ്റിലുകൾ ഡൗൺലോഡ് ചെയ്യുക...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles പ്ലഗിൻ ഉപയോഗിച്ച് തിരയുക';

  @override
  String get downloadSubtitles => 'സബ്‌ടൈറ്റിലുകൾ ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'തിരഞ്ഞെടുത്ത സബ്ടൈറ്റിൽ അസാധുവാണ്.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'സബ്ടൈറ്റിൽ ഡൗൺലോഡ് ചെയ്ത് തിരഞ്ഞെടുത്തു: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'സബ്ടൈറ്റിൽ ഡൗൺലോഡ് ചെയ്തു. Jellyfin ഇനം പുതുക്കുമ്പോൾ അത് ദൃശ്യമാകാൻ കുറച്ച് സമയമെടുത്തേക്കാം.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language നായി റിമോട്ട് സബ്ടൈറ്റിലുകളൊന്നും കണ്ടെത്തിയില്ല.';
  }

  @override
  String get selectVersion => 'പതിപ്പ് തിരഞ്ഞെടുക്കുക';

  @override
  String versionNumber(int number) {
    return 'പതിപ്പ് $number';
  }

  @override
  String get downloadAllQuality => 'എല്ലാം ഡൗൺലോഡ് ചെയ്യുക - ഗുണനിലവാരം';

  @override
  String get downloadQuality => 'ഡൗൺലോഡ് ഗുണനിലവാരം';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'ഇടത്തരം';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'മൊബൈൽ';

  @override
  String get originalFileNoReencoding => 'യഥാർത്ഥ ഫയൽ, വീണ്ടും എൻകോഡിംഗ് ഇല്ല';

  @override
  String get originalFilesNoReencoding =>
      'യഥാർത്ഥ ഫയലുകൾ, വീണ്ടും എൻകോഡിംഗ് ഇല്ല';

  @override
  String get noEpisodesLoaded => 'എപ്പിസോഡുകളൊന്നും ലോഡ് ചെയ്തിട്ടില്ല';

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
    return '$name ഡൗൺലോഡ് ചെയ്യുന്നു ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'ഡൗൺലോഡ് ചെയ്ത ഫയലുകൾ ഇല്ലാതാക്കുക';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel നായുള്ള ലോക്കൽ ഫയലുകൾ ഇല്ലാതാക്കണോ?\n\nഇത് സ്റ്റോറേജ് സ്ഥലം ഒഴിവാക്കും. നിങ്ങൾക്ക് പിന്നീട് വീണ്ടും ഡൗൺലോഡ് ചെയ്യാം.';
  }

  @override
  String get downloadedFilesDeleted => 'ഡൗൺലോഡ് ചെയ്ത ഫയലുകൾ ഇല്ലാതാക്കി';

  @override
  String get failedToDeleteFiles => 'ഫയലുകൾ ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get deleteFiles => 'ഫയലുകൾ ഇല്ലാതാക്കുക';

  @override
  String get director => 'ഡയറക്ടർ';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'സംവിധായകർ';

  @override
  String get writer => 'രചയിതാവ്';

  @override
  String get writers => 'തിരക്കഥാകൃത്തുക്കൾ';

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
  String get studio => 'സ്റ്റുഡിയോ';

  @override
  String studioMoreCount(int count) {
    return '+$count കൂടുതൽ';
  }

  @override
  String totalEpisodes(int count) {
    return '$count എപ്പിസോഡുകൾ';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'എപ്പിസോഡ് $number';
  }

  @override
  String chapterNumber(int number) {
    return 'അധ്യായം $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ട്രാക്കുകൾ',
      one: '1 ട്രാക്ക്',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അധ്യായങ്ങൾ',
      one: '1 അധ്യായം',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'ജനനം $date';
  }

  @override
  String died(String date) {
    return 'മരണം $date';
  }

  @override
  String age(int age) {
    return 'വയസ്സ് $age';
  }

  @override
  String get showLess => 'കുറവ് കാണിക്കുക';

  @override
  String get readMore => 'കൂടുതൽ വായിക്കുക';

  @override
  String get shuffle => 'ഷഫിൾ';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'എല്ലാ സംഗീതവും ഷഫിൾ ചെയ്യുക';

  @override
  String get carSignInPrompt => 'നിങ്ങളുടെ ഫോണിൽ Moonfin ലേക്ക് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get carServerUnreachable =>
      'നിങ്ങളുടെ സെർവറിലേക്ക് എത്താൻ കഴിയുന്നില്ല';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count ഡൗൺലോഡുകൾ';
  }

  @override
  String get perfectMatch => 'തികഞ്ഞ പൊരുത്തം';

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
  String get mono => 'മോണോ';

  @override
  String get stereo => 'സ്റ്റീരിയോ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'റിമോട്ട് സബ്ടൈറ്റിൽ $action ന് ഈ ഉപയോക്താവിന് Jellyfin സബ്ടൈറ്റിൽ മാനേജ്മെന്റ് അനുമതി ആവശ്യമാണ്.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'റിമോട്ട് സബ്ടൈറ്റിൽ $action നായി ഈ ഇനം സെർവറിൽ കണ്ടെത്താൻ കഴിഞ്ഞില്ല.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'റിമോട്ട് സബ്ടൈറ്റിൽ $action പരാജയപ്പെട്ടു: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'റിമോട്ട് സബ്ടൈറ്റിൽ $action പരാജയപ്പെട്ടു (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'റിമോട്ട് സബ്ടൈറ്റിലുകൾ $action ചെയ്യാൻ കഴിഞ്ഞില്ല.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" നായി ഡൗൺലോഡ് ചെയ്ത എല്ലാ എപ്പിസോഡുകളും';
  }

  @override
  String get deleteSeasonFiles => 'ഈ സീസണിൽ ഡൗൺലോഡ് ചെയ്ത എല്ലാ എപ്പിസോഡുകളും';

  @override
  String get stillWatching => 'ഇപ്പോഴും കാണുന്നുണ്ടോ?';

  @override
  String get unableToLoadTrailerStream =>
      'ട്രെയിലർ സ്ട്രീം ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get trailerTimedOut => 'ട്രെയിലർ ലോഡ് ചെയ്യുമ്പോൾ സമയം കഴിഞ്ഞു.';

  @override
  String get playbackFailedForTrailer =>
      'ഈ ട്രെയിലറിൻ്റെ പ്ലേബാക്ക് പരാജയപ്പെട്ടു.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ഓഫ്‌ലൈൻ പ്ലേബാക്ക് സമയത്ത് കാസ്റ്റിംഗ് ലഭ്യമല്ല.';

  @override
  String castActionFailed(String label, String error) {
    return '$label പ്രവർത്തനം പരാജയപ്പെട്ടു: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'കാസ്റ്റ് വോളിയം സജ്ജമാക്കാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label നിയന്ത്രണങ്ങൾ';
  }

  @override
  String get deviceVolume => 'ഉപകരണ വോളിയം';

  @override
  String get unavailable => 'ലഭ്യമല്ല';

  @override
  String get pause => 'താൽക്കാലികമായി നിർത്തുക';

  @override
  String get syncPosition => 'സമന്വയ സ്ഥാനം';

  @override
  String stopCast(String label) {
    return '$label നിർത്തുക';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'ക്യൂ ശൂന്യമാണ്';

  @override
  String trackNumber(int number) {
    return 'ട്രാക്ക് $number';
  }

  @override
  String get remotePlayback => 'റിമോട്ട് പ്ലേബാക്ക്';

  @override
  String get castingToGoogleCast => 'Google Cast-ലേക്ക് കാസ്‌റ്റുചെയ്യുന്നു';

  @override
  String get castingViaAirPlay => 'AirPlay വഴി കാസ്റ്റുചെയ്യുന്നു';

  @override
  String get castingViaDlna => 'DLNA വഴി കാസ്റ്റിംഗ്';

  @override
  String secondsCount(int seconds) {
    return '$seconds സെക്കൻഡുകൾ';
  }

  @override
  String get longPressToUnlock => 'അൺലോക്ക് ചെയ്യാൻ ദീർഘനേരം അമർത്തുക';

  @override
  String get off => 'ഓഫ്';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ഓട്ടോ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ഓഡിയോ കാലതാമസം';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'സബ്‌ടൈറ്റിൽ കാലതാമസം';

  @override
  String get reset => 'പുനഃസജ്ജമാക്കുക';

  @override
  String get unknown => 'അജ്ഞാതം';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'പ്ലേബാക്ക് വിവരങ്ങൾ';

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
  String get keyNameDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'ഹോം';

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
  String get playback => 'പ്ലേബാക്ക്';

  @override
  String get playMethod => 'കളി രീതി';

  @override
  String get directPlay => 'നേരിട്ടുള്ള പ്ലേ';

  @override
  String get directStream => 'നേരിട്ടുള്ള സ്ട്രീം';

  @override
  String get transcoding => 'ട്രാൻസ്കോഡിംഗ്';

  @override
  String get transcodeReasons => 'ട്രാൻസ്കോഡ് കാരണങ്ങൾ';

  @override
  String get player => 'പ്ലെയർ';

  @override
  String get container => 'കണ്ടെയ്നർ';

  @override
  String get bitrate => 'ബിറ്റ്റേറ്റ്';

  @override
  String get video => 'വീഡിയോ';

  @override
  String get resolution => 'റെസലൂഷൻ';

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
  String get track => 'ട്രാക്ക്';

  @override
  String get channels => 'ചാനലുകൾ';

  @override
  String get format => 'ഫോർമാറ്റ്';

  @override
  String get external => 'ബാഹ്യ';

  @override
  String get embedded => 'ഉൾച്ചേർത്തത്';

  @override
  String castSessionError(String protocol) {
    return '$protocol സെഷൻ പിശക്';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'പുസ്തക വിശദാംശങ്ങൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'ഈ പ്ലാറ്റ്‌ഫോമിൽ EPUB റെൻഡറിംഗ് ഇൻ-ആപ്പ് ഇതുവരെ ലഭ്യമല്ല.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'ഈ ഫോർമാറ്റ് (.$extension) ഇതുവരെ ആപ്പിനുള്ളിൽ കാണിക്കാൻ കഴിയില്ല.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'എംബഡഡ് ഡോക്യുമെൻ്റ് റെൻഡറിംഗ് ഈ പ്ലാറ്റ്‌ഫോമിൽ ലഭ്യമല്ല.';

  @override
  String get couldNotOpenExternalViewer => 'ബാഹ്യ വ്യൂവർ തുറക്കാൻ കഴിഞ്ഞില്ല.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ആപ്പിനുള്ളിലെ റീഡർ തുറക്കാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label ൽ ബുക്ക്മാർക്ക് ഇതിനകം സംരക്ഷിച്ചു.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'ബുക്ക്മാർക്ക് ചേർത്തു: $label';
  }

  @override
  String get noBookmarksYet =>
      'ഇതുവരെ ബുക്ക്‌മാർക്കുകളൊന്നുമില്ല.\nനിങ്ങളുടെ സ്ഥാനം സംരക്ഷിക്കാൻ വായിക്കുമ്പോൾ ബുക്ക്മാർക്ക് ഐക്കണിൽ ടാപ്പുചെയ്യുക.';

  @override
  String get noTableOfContentsAvailable => 'ഉള്ളടക്ക പട്ടിക ലഭ്യമല്ല';

  @override
  String pageLabel(int number) {
    return 'പേജ് $number';
  }

  @override
  String get position => 'സ്ഥാനം';

  @override
  String get bookReader => 'ബുക്ക് റീഡർ';

  @override
  String formatExtension(String extension) {
    return 'ഫോർമാറ്റ്: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% വായിച്ചു';
  }

  @override
  String get updating => 'അപ്ഡേറ്റ് ചെയ്യുന്നു...';

  @override
  String get markUnread => 'വായിക്കാത്തതായി അടയാളപ്പെടുത്തുക';

  @override
  String get markAsRead => 'വായിച്ചതായി അടയാളപ്പെടുത്തുക';

  @override
  String get reloadReader => 'റീഡർ റീലോഡ് ചെയ്യുക';

  @override
  String get noPagesFound => 'പേജുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get failedToDecodePageImage =>
      'പേജ് ചിത്രം ഡീകോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു.';

  @override
  String resetZoom(String zoom) {
    return 'സൂം പുനഃസജ്ജമാക്കുക (${zoom}x)';
  }

  @override
  String get singlePage => 'ഒറ്റ പേജ്';

  @override
  String get twoPageSpread => 'രണ്ട് പേജ് വ്യാപനം';

  @override
  String get addBookmark => 'ബുക്ക്മാർക്ക് ചേർക്കുക';

  @override
  String get bookmarksEllipsis => 'ബുക്ക്‌മാർക്കുകൾ...';

  @override
  String get markedAsRead => 'വായിച്ചതായി അടയാളപ്പെടുത്തി';

  @override
  String get markedAsUnread => 'വായിക്കാത്തതായി അടയാളപ്പെടുത്തി';

  @override
  String failedToUpdateReadState(String error) {
    return 'വായന നില അപ്ഡേറ്റ് ചെയ്യാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String get themeSystem => 'തീം: സിസ്റ്റം';

  @override
  String get themeLight => 'തീം: വെളിച്ചം';

  @override
  String get themeDark => 'തീം: ഇരുട്ട്';

  @override
  String get themeSepia => 'തീം: സെപിയ';

  @override
  String get invertColorsFixedLayout => 'വിപരീത നിറങ്ങൾ (നിശ്ചിത ലേഔട്ട്)';

  @override
  String get invertColorsPdf => 'വിപരീത നിറങ്ങൾ (PDF)';

  @override
  String get preparingInAppReader => 'ഇൻ-ആപ്പ് റീഡർ തയ്യാറാക്കുന്നു...';

  @override
  String get pdfDataNotAvailable => 'PDF ഡാറ്റ ലഭ്യമല്ല.';

  @override
  String get readerFallbackModeActive => 'റീഡർ ഫാൾബാക്ക് മോഡ് സജീവമാണ്';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'ഈ പ്ലാറ്റ്ഫോമിന് $extension ഫയലുകൾക്കായി എംബഡഡ് ഡോക്യുമെന്റ് എഞ്ചിൻ ഹോസ്റ്റ് ചെയ്യാൻ കഴിയില്ല.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'പിന്തുണയ്‌ക്കുന്ന പ്ലാറ്റ്‌ഫോം ലക്ഷ്യത്തിലേക്ക് (Android, iOS, macOS) മാറിയതിന് ശേഷം റീലോഡ് റീഡർ ഉപയോഗിക്കുക.';

  @override
  String get openExternally => 'ബാഹ്യമായി തുറക്കുക';

  @override
  String get noEpubChaptersFound => 'EPUB ചാപ്റ്ററുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get readerNotReady => 'വായനക്കാരൻ തയ്യാറല്ല.';

  @override
  String get seriesRecordings => 'സീരീസ് റെക്കോർഡിംഗുകൾ';

  @override
  String get now => 'ഇപ്പോൾ';

  @override
  String get sports => 'സ്പോർട്സ്';

  @override
  String get news => 'വാർത്ത';

  @override
  String get kids => 'കുട്ടികൾ';

  @override
  String get premiere => 'പ്രീമിയർ';

  @override
  String get guideRepeatBadge => 'ആവർത്തിക്കുക';

  @override
  String get guideTimeline => 'ഗൈഡ് ടൈംലൈൻ';

  @override
  String failedToLoadGuide(String error) {
    return 'ഗൈഡ് ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String get noChannelsFound => 'ചാനലുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'തത്സമയം';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'അടുത്തത്: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesമി ബാക്കി';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursമ ബാക്കി';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursമ $minutesമി ബാക്കി';
  }

  @override
  String get movie => 'സിനിമ';

  @override
  String get removedFromFavoriteChannels =>
      'പ്രിയപ്പെട്ട ചാനലുകളിൽ നിന്ന് നീക്കം ചെയ്‌തു';

  @override
  String get addedToFavoriteChannels => 'പ്രിയപ്പെട്ട ചാനലുകളിലേക്ക് ചേർത്തു';

  @override
  String get failedToUpdateFavoriteChannel =>
      'പ്രിയപ്പെട്ട ചാനൽ അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String get unfavoriteChannel => 'ഇഷ്ടപ്പെടാത്ത ചാനൽ';

  @override
  String get favoriteChannel => 'പ്രിയപ്പെട്ട ചാനൽ';

  @override
  String get record => 'റെക്കോർഡ് ചെയ്യുക';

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
  String get seriesRecordingAllEpisodes => 'എല്ലാ എപ്പിസോഡുകളും';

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
  String get cancelRecordingAction => 'റെക്കോർഡിംഗ് റദ്ദാക്കുക';

  @override
  String get programSetToRecord => 'പ്രോഗ്രാം റെക്കോർഡ് ചെയ്യാൻ സജ്ജമാക്കി';

  @override
  String get recordingCancelled => 'റെക്കോർഡിംഗ് റദ്ദാക്കി';

  @override
  String get unableToCreateRecording => 'റെക്കോർഡിംഗ് സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല';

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
  String get watch => 'കാണുക';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String failedToPlayChannel(String name) {
    return '$name പ്ലേ ചെയ്യാൻ കഴിഞ്ഞില്ല';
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
  String get failedToLoadRecordings => 'റെക്കോർഡിംഗുകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get scheduledInNext24Hours =>
      'അടുത്ത 24 മണിക്കൂറിനുള്ളിൽ ഷെഡ്യൂൾ ചെയ്‌തു';

  @override
  String get recentRecordings => 'സമീപകാല റെക്കോർഡിംഗുകൾ';

  @override
  String get tvSeries => 'TV പരമ്പര';

  @override
  String get failedToLoadSchedule => 'ഷെഡ്യൂൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get noScheduledRecordings => 'ഷെഡ്യൂൾ ചെയ്ത റെക്കോർഡിംഗുകളൊന്നുമില്ല';

  @override
  String get cancelRecording => 'റെക്കോർഡിംഗ് റദ്ദാക്കണോ?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" ന്റെ ഷെഡ്യൂൾ ചെയ്ത റെക്കോർഡിംഗ് റദ്ദാക്കണോ?';
  }

  @override
  String get no => 'ഇല്ല';

  @override
  String get yesCancel => 'അതെ, റദ്ദാക്കുക';

  @override
  String get failedToCancelRecording =>
      'റെക്കോർഡിംഗ് റദ്ദാക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get failedToLoadSeriesRecordings =>
      'സീരീസ് റെക്കോർഡിംഗുകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get noSeriesRecordings => 'സീരീസ് റെക്കോർഡിംഗുകളൊന്നുമില്ല';

  @override
  String get cancelSeriesRecording => 'സീരീസ് റെക്കോർഡിംഗ് റദ്ദാക്കുക';

  @override
  String get cancelSeriesRecordingQuestion => 'സീരീസ് റെക്കോർഡിംഗ് റദ്ദാക്കണോ?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" റെക്കോർഡിംഗ് നിർത്തണോ?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'സീരീസ് റെക്കോർഡിംഗ് റദ്ദാക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get searchThisLibrary => 'ഈ ലൈബ്രറി തിരയൂ...';

  @override
  String get searchEllipsis => 'തിരയുക...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" നായി ഫലങ്ങളൊന്നുമില്ല';
  }

  @override
  String searchFailedError(String error) {
    return 'തിരയൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr അക്കൗണ്ട് തരം';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'പ്രാദേശിക';

  @override
  String get savedMedia => 'സംരക്ഷിച്ച മീഡിയ';

  @override
  String get tvShows => 'ടിവി ഷോകൾ';

  @override
  String get music => 'സംഗീതം';

  @override
  String get musicAlbums => 'സംഗീത ആൽബങ്ങൾ';

  @override
  String get noMediaInFilter => 'ഈ ഫിൽട്ടറിൽ മീഡിയയില്ല';

  @override
  String get noDownloadedMediaYet => 'ഇതുവരെ ഡൗൺലോഡ് ചെയ്ത മീഡിയകളൊന്നുമില്ല';

  @override
  String get browseLibrary => 'ലൈബ്രറി ബ്രൗസ് ചെയ്യുക';

  @override
  String get deleteDownload => 'ഡൗൺലോഡ് ഇല്ലാതാക്കുക';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" ഉം അതിന്റെ ഫയലുകളും നീക്കം ചെയ്യണോ?';
  }

  @override
  String tracksCount(int count) {
    return '$count ട്രാക്കുകൾ';
  }

  @override
  String get album => 'ആൽബം';

  @override
  String get playAlbum => 'ആൽബം പ്ലേ ചെയ്യുക';

  @override
  String failedToLoadAlbum(String error) {
    return 'ആൽബം ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name നായി ഡൗൺലോഡ് ചെയ്ത ട്രാക്കുകളൊന്നും കണ്ടെത്തിയില്ല.';
  }

  @override
  String get season => 'സീസൺ';

  @override
  String get errorLoadingEpisodes => 'എപ്പിസോഡുകൾ ലോഡുചെയ്യുന്നതിൽ പിശക്';

  @override
  String get noDownloadedEpisodes => 'ഡൗൺലോഡ് ചെയ്ത എപ്പിസോഡുകളൊന്നുമില്ല';

  @override
  String get deleteEpisode => 'എപ്പിസോഡ് ഇല്ലാതാക്കുക';

  @override
  String removeName(String name) {
    return '\"$name\" നീക്കം ചെയ്യണോ?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes മിനി';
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
    return 'എപ്പിസോഡ് $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'സീരീസ് കണ്ടെത്തിയില്ല';

  @override
  String get errorLoadingSeries => 'സീരീസ് ലോഡുചെയ്യുന്നതിൽ പിശക്';

  @override
  String get downloadedEpisodes => 'എപ്പിസോഡുകൾ ഡൗൺലോഡ് ചെയ്തു';

  @override
  String seasonNumber(int number) {
    return 'സീസൺ $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'വിശേഷങ്ങൾ';

  @override
  String get deleteSeason => 'സീസൺ ഇല്ലാതാക്കുക';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season ലെ ഡൗൺലോഡ് ചെയ്ത എല്ലാ എപ്പിസോഡുകളും ഇല്ലാതാക്കണോ?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എപ്പിസോഡുകൾ',
      one: '1 എപ്പിസോഡ്',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'സ്റ്റോറേജ് മാനേജ്മെൻ്റ്';

  @override
  String get storageBreakdown => 'സ്റ്റോറേജ് ബ്രേക്ക്ഡൗൺ';

  @override
  String get downloadedItems => 'ഡൗൺലോഡ് ചെയ്ത ഇനങ്ങൾ';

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
  String get savedMediaRead => 'വായിക്കുക';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'പേര്';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'സംഭരണ ​​പരിധി';

  @override
  String get noLimit => 'പരിധിയില്ല';

  @override
  String get deleteAllDownloads => 'എല്ലാ ഡൗൺലോഡുകളും ഇല്ലാതാക്കുക';

  @override
  String get deleteAllDownloadsWarning =>
      'ഇത് ഡൗൺലോഡ് ചെയ്ത എല്ലാ മീഡിയ ഫയലുകളും നീക്കം ചെയ്യും, പഴയപടിയാക്കാനാകില്ല.';

  @override
  String get deleteAll => 'എല്ലാം ഇല്ലാതാക്കുക';

  @override
  String get deleteSelected => 'തിരഞ്ഞെടുത്തത് ഇല്ലാതാക്കുക';

  @override
  String deleteSelectedCount(int count) {
    return 'ഡൗൺലോഡ് ചെയ്ത $count ഇനങ്ങൾ ഇല്ലാതാക്കണോ?';
  }

  @override
  String get musicAndAudiobooks => 'സംഗീതവും ഓഡിയോബുക്കുകളും';

  @override
  String get images => 'ചിത്രങ്ങൾ';

  @override
  String get database => 'ഡാറ്റാബേസ്';

  @override
  String ofStorageLimit(String limit) {
    return '$limit പരിധിയിൽ';
  }

  @override
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'പ്രാമാണീകരണം';

  @override
  String get autoLoginServerManagement => 'ഓട്ടോ ലോഗിൻ, സെർവർ മാനേജ്മെൻ്റ്';

  @override
  String get pinCode => 'പിൻ കോഡ്';

  @override
  String get setUpPinCodeProtection => 'പിൻ കോഡ് പരിരക്ഷ സജ്ജീകരിക്കുക';

  @override
  String get parentalControls => 'രക്ഷാകർതൃ നിയന്ത്രണങ്ങൾ';

  @override
  String get contentRatingRestrictions => 'ഉള്ളടക്ക റേറ്റിംഗ് നിയന്ത്രണങ്ങൾ';

  @override
  String get bitRateResolutionBehavior => 'ബിറ്റ്റേറ്റ്, റെസല്യൂഷൻ, പെരുമാറ്റം';

  @override
  String get languageSizeAppearance => 'ഭാഷ, വലിപ്പം, രൂപം';

  @override
  String get qualityStorage => 'ഗുണനിലവാരം, സംഭരണം';

  @override
  String get mediaRequestIntegration => 'മീഡിയ അഭ്യർത്ഥന ഏകീകരണം';

  @override
  String get switchServer => 'സെർവർ മാറുക';

  @override
  String get signOut => 'സൈൻ ഔട്ട്';

  @override
  String get versionLicenses => 'പതിപ്പ്, ലൈസൻസുകൾ';

  @override
  String get account => 'അക്കൗണ്ട്';

  @override
  String get signInAndSecurity => 'പ്രവേശനവും സുരക്ഷയും';

  @override
  String get administration => 'അഡ്മിനിസ്ട്രേഷൻ';

  @override
  String get serverSettingsUsersLibraries =>
      'സെർവർ ക്രമീകരണങ്ങൾ, ഉപയോക്താക്കൾ, ലൈബ്രറികൾ';

  @override
  String get customization => 'ഇഷ്ടാനുസൃതമാക്കൽ';

  @override
  String get themeAndLayout => 'തീമും ലേഔട്ടും';

  @override
  String get videoAndSubtitles => 'വീഡിയോയും സബ്ടൈറ്റിലുകളും';

  @override
  String get pluginAndRequests => 'പ്ലഗിനും അഭ്യർത്ഥനകളും';

  @override
  String get customizeAccountPlaybackInterface =>
      'അക്കൗണ്ട്, പ്ലേബാക്ക്, ഇൻ്റർഫേസ് പെരുമാറ്റം എന്നിവ ഇഷ്ടാനുസൃതമാക്കുക';

  @override
  String optionsCount(int count) {
    return '$count ഓപ്ഷനുകൾ';
  }

  @override
  String get themeAndAppearance => 'തീം & രൂപഭാവം';

  @override
  String get focusBorderColor => 'ഫോക്കസ് ബോർഡർ കളർ';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'സൂചകങ്ങൾ നിരീക്ഷിച്ചു';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'എപ്പോഴും';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'കാണാത്തവ മറയ്ക്കുക';

  @override
  String get episodesOnly => 'എപ്പിസോഡുകൾ മാത്രം';

  @override
  String get never => 'ഒരിക്കലും';

  @override
  String get focusExpansionAnimation => 'ഫോക്കസ് എക്സ്പാൻഷൻ ആനിമേഷൻ';

  @override
  String get desktopUiScale => 'ഡെസ്ക്ടോപ്പ് യുഐ സ്കെയിൽ';

  @override
  String get scaleFocusedCards =>
      'സ്കെയിൽ ഫോക്കസ് ചെയ്‌തതോ ഹോവർ ചെയ്‌തതോ ആയ കാർഡുകളും ടൈലുകളും';

  @override
  String get seriesThumbnails => 'സീരീസ് ലഘുചിത്രങ്ങൾ';

  @override
  String get seriesThumbnailsDescription =>
      'എപ്പിസോഡുകൾ മാത്രം: ഓരോ വരി ചിത്ര തരവുമായി പൊരുത്തപ്പെടുന്ന സീരീസ് ആർട്ട് വർക്ക് ഉപയോഗിക്കുക';

  @override
  String get homeRowInfoOverlay => 'ഹോം റോ വിവര ഓവർലേ';

  @override
  String get showTitleMetadataOnHomeRows =>
      'ഹോം വരികൾ ബ്രൗസ് ചെയ്യുമ്പോൾ ശീർഷകവും മെറ്റാഡാറ്റയും കാണിക്കുക';

  @override
  String get clockDisplay => 'ക്ലോക്ക് ഡിസ്പ്ലേ';

  @override
  String get inMenus => 'മെനുകളിൽ';

  @override
  String get inVideo => 'വീഡിയോയിൽ';

  @override
  String get seasonalEffects => 'സീസണൽ ഇഫക്റ്റുകൾ';

  @override
  String get seasonalEffectsDescription =>
      'വിഷ്വൽ ഇഫക്റ്റുകളും സീസണൽ അലങ്കാരങ്ങളും';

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
  String get loadingAnimationSizeThumbnail => 'ലഘുചിത്രം';

  @override
  String get loadingAnimationSizeSmall => 'ചെറുത്';

  @override
  String get loadingAnimationSizeMedium => 'ഇടത്തരം';

  @override
  String get loadingAnimationSizeLarge => 'വലിയ';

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
  String get loadingAnimationPositionBouncing => 'കുതിക്കുന്ന';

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
  String get snow => 'മഞ്ഞ്';

  @override
  String get fireworks => 'വെടിക്കെട്ട്';

  @override
  String get confetti => 'കോൺഫെറ്റി';

  @override
  String get fallingLeaves => 'വീഴുന്ന ഇലകൾ';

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
  String get seasonalDensityNormal => 'സാധാരണ';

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
  String get seasonalRowCountry => 'രാജ്യം';

  @override
  String get seasonalRowCountryAuto => 'ഓട്ടോമാറ്റിക്';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'മറ്റുള്ളവ';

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
  String get themeMusic => 'തീം സംഗീതം';

  @override
  String get playThemeMusicOnDetailPages =>
      'വിശദമായ പേജുകളിൽ തീം മ്യൂസിക് പ്ലേ ചെയ്യുക';

  @override
  String get themeMusicVolume => 'തീം മ്യൂസിക് വോളിയം';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'ഹോം റോകളിൽ തീം മ്യൂസിക്';

  @override
  String get playWhenBrowsingHomeScreen =>
      'ഹോം സ്‌ക്രീൻ ബ്രൗസ് ചെയ്യുമ്പോൾ പ്ലേ ചെയ്യുക';

  @override
  String get loopThemeMusic => 'തീം സംഗീതം ലൂപ്പ് ചെയ്യുക';

  @override
  String get loopThemeMusicSubtitle =>
      'ട്രാക്ക് ഒരിക്കൽ പ്ലേ ചെയ്യുന്നതിന് പകരം ആവർത്തിക്കുക';

  @override
  String get detailsBackgroundBlur => 'വിശദാംശങ്ങളുടെ പശ്ചാത്തല മങ്ങൽ';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ബ്രൗസിംഗ് പശ്ചാത്തല മങ്ങൽ';

  @override
  String get maxStreamingBitrate => 'പരമാവധി സ്ട്രീമിംഗ് ബിറ്റ്റേറ്റ്';

  @override
  String get maxResolution => 'പരമാവധി റെസല്യൂഷൻ';

  @override
  String get playerZoomMode => 'പ്ലെയർ സൂം മോഡ്';

  @override
  String get settingsScrollWheelAction => 'മൗസ് സ്ക്രോൾ വീൽ';

  @override
  String get settingsScrollWheelActionDescription =>
      'പ്ലേബാക്ക് സമയത്ത് വീഡിയോയ്ക്ക് മുകളിലൂടെ മൗസ് വീൽ സ്ക്രോൾ ചെയ്യുമ്പോൾ എന്ത് സംഭവിക്കണമെന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get scrollWheelActionOff => 'ഓഫ്';

  @override
  String get scrollWheelActionSeek => 'സീക്ക് (മുന്നോട്ട് / പിന്നോട്ട്)';

  @override
  String get scrollWheelActionVolume => 'വോളിയം';

  @override
  String get playerTooltipVolume => 'വോളിയം';

  @override
  String get fit => 'അനുയോജ്യം';

  @override
  String get autoCrop => 'ഓട്ടോ ക്രോപ്പ്';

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
  String get stretch => 'വലിച്ചുനീട്ടുക';

  @override
  String get refreshRateSwitching => 'പുതുക്കിയ നിരക്ക് സ്വിച്ചിംഗ്';

  @override
  String get disabled => 'പ്രവർത്തനരഹിതം';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'ടിവിയിൽ സ്കെയിൽ';

  @override
  String get scaleOnDevice => 'ഉപകരണത്തിൽ സ്കെയിൽ ചെയ്യുക';

  @override
  String get trickPlay => 'ട്രിക്ക് പ്ലേ';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'തിരയുമ്പോൾ പ്രിവ്യൂ ലഘുചിത്രങ്ങൾ കാണിക്കുക';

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
  String get showDescriptionOnPause =>
      'താൽക്കാലികമായി നിർത്തുന്നതിൽ വിവരണം കാണിക്കുക';

  @override
  String get dimVideoShowOverview =>
      'താൽക്കാലികമായി നിർത്തിയിരിക്കുമ്പോൾ വീഡിയോ ഡിം ചെയ്‌ത് അവലോകന ടെക്‌സ്‌റ്റ് കാണിക്കുക';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD ലോക്ക് ബട്ടൺ';

  @override
  String get osdLockButtonDescription =>
      'ദീർഘനേരം അമർത്തുന്നത് വരെ ടച്ച് ഇൻപുട്ടിനെ തടയുന്ന ഒരു ലോക്ക് ബട്ടൺ കാണിക്കുക';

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
  String get detailMetadataStatus => 'സീരീസ് സ്റ്റാറ്റസ്';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'വിഭാഗങ്ങൾ';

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
  String get detailSectionGroupOther => 'മറ്റുള്ളവ';

  @override
  String get detailSectionLogo => 'ലോഗോ';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'ടാഗ്‌ലൈൻ';

  @override
  String get detailSectionPoster => 'പോസ്റ്റർ';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'അടുത്തത്';

  @override
  String get detailSectionLyrics => 'വരികൾ';

  @override
  String get detailSectionCast => 'കാസ്റ്റ് ചെയ്യുക';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'സ്റ്റുഡിയോകൾ';

  @override
  String get detailSectionChapters => 'അധ്യായങ്ങൾ';

  @override
  String get detailSectionExtras => 'എക്സ്ട്രാകൾ';

  @override
  String get detailSectionCollections => 'ശേഖരങ്ങൾ';

  @override
  String get detailSectionMoreLikeThis => 'ഇത് പോലെ കൂടുതൽ';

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
  String get detailSectionSeerrRecommendations => 'ശുപാർശകൾ';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'പ്രത്യക്ഷപ്പെടലുകൾ';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'ജീവചരിത്രം';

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
  String get upcomingEpisodeToday => 'ഇന്ന്';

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
  String get moveUp => 'മുകളിലേക്ക് നീങ്ങുക';

  @override
  String get moveDown => 'താഴേക്ക് നീങ്ങുക';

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
  String get audioBehavior => 'ഓഡിയോ പെരുമാറ്റം';

  @override
  String get downmixToStereo => 'സ്റ്റീരിയോയിലേക്ക് ഡൗൺമിക്സ് ചെയ്യുക';

  @override
  String get defaultAudioLanguage => 'ഡിഫോൾട്ട് ഓഡിയോ ഭാഷ';

  @override
  String get fallbackAudioLanguage => 'ഫോൾബാക്ക് ഓഡിയോ ഭാഷ';

  @override
  String get preferDefaultAudioTrack =>
      'ഡിഫോൾട്ട് ഓഡിയോ ട്രാക്ക് തിരഞ്ഞെടുക്കുക';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'ഓഡിയോ വിവരണ ട്രാക്കുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get preferAudioDescriptionDescription =>
      'സാധാരണ ട്രാക്കുകളേക്കാൾ ഓഡിയോ വിവരണ ട്രാക്കുകൾ തിരഞ്ഞെടുക്കുക.';

  @override
  String get autoServerDefault => 'സ്വയമേവ (സെർവർ ഡിഫോൾട്ട്)';

  @override
  String get english => 'ഇംഗ്ലീഷ്';

  @override
  String get spanish => 'സ്പാനിഷ്';

  @override
  String get french => 'ഫ്രഞ്ച്';

  @override
  String get german => 'ജർമ്മൻ';

  @override
  String get italian => 'ഇറ്റാലിയൻ';

  @override
  String get portuguese => 'പോർച്ചുഗീസ്';

  @override
  String get japanese => 'ജാപ്പനീസ്';

  @override
  String get korean => 'കൊറിയൻ';

  @override
  String get chinese => 'ചൈനീസ്';

  @override
  String get russian => 'റഷ്യൻ';

  @override
  String get arabic => 'അറബി';

  @override
  String get hindi => 'ഹിന്ദി';

  @override
  String get dutch => 'ഡച്ച്';

  @override
  String get swedish => 'സ്വീഡിഷ്';

  @override
  String get norwegian => 'നോർവീജിയൻ';

  @override
  String get danish => 'ഡാനിഷ്';

  @override
  String get finnish => 'ഫിന്നിഷ്';

  @override
  String get polish => 'പോളിഷ്';

  @override
  String get ac3Passthrough => 'AC3 പാസ്ത്രൂ';

  @override
  String get dtsPassthrough => 'DTS പാസ്ത്രൂ';

  @override
  String get trueHdSupport => 'TrueHD പിന്തുണ';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS ഓഡിയോ AVR-ലേക്ക് മാത്രം; റിസീവർ പിന്തുണയും DTS ഉറവിട ട്രാക്കും ആവശ്യമാണ്';

  @override
  String get settingsAudioFallbackCodec => 'ഓഡിയോ ഫോൾബാക്ക് കോഡെക്';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'സോഴ്സ് സ്ട്രീം നേരിട്ട് പ്ലേ ചെയ്യാനോ പാസ്ത്രൂ ചെയ്യാനോ കഴിയാത്തപ്പോൾ മൾട്ടി-ചാനൽ ഓഡിയോ ട്രാൻസ്കോഡ് ചെയ്യുന്നതിനുള്ള ലക്ഷ്യ ഫോർമാറ്റ് തിരഞ്ഞെടുക്കുക.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'ഓട്ടോ ഡിറ്റക്റ്റ്\n(ശുപാർശ ചെയ്യുന്നത്)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ഡിഫോൾട്ട്)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(സ്റ്റീരിയോ മാത്രം)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(കാര്യക്ഷമം)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(ലോസ്‌ലെസ്)';

  @override
  String get settingsMaxAudioChannels => 'പരമാവധി ഓഡിയോ ചാനലുകൾ';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'നിങ്ങളുടെ ഓഡിയോ സെറ്റപ്പിന്റെ പരമാവധി ചാനലുകൾ കോൺഫിഗർ ചെയ്യുക. ഈ പരിധി കവിയുന്ന മൾട്ടിചാനൽ സ്ട്രീമുകൾ ഡൗൺമിക്സ് അല്ലെങ്കിൽ ട്രാൻസ്കോഡ് ചെയ്യപ്പെടും.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ഓട്ടോ ഡിറ്റക്റ്റ്\n(ഹാർഡ്‌വെയർ ഡിഫോൾട്ട്)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'പാസ്ത്രൂ (വിപുലം)';

  @override
  String get settingsAudioCodecPassthrough => 'കോഡെക് പാസ്ത്രൂ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'നിങ്ങളുടെ AVR അല്ലെങ്കിൽ HDMI സിങ്ക് പിന്തുണയ്ക്കുന്ന ഫോർമാറ്റുകൾ മാത്രം പ്രവർത്തനക്ഷമമാക്കുക.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 പാസ്ത്രൂ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core പാസ്ത്രൂ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA പാസ്ത്രൂ';

  @override
  String get settingsAudioPassthroughMode => 'പാസ്ത്രൂ';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD പാസ്ത്രൂ';

  @override
  String get settingsDetectedAudioCapabilities => 'കണ്ടെത്തിയ ഓഡിയോ കഴിവുകൾ';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ഇതുവരെ റൺടൈം കപ്പാബിലിറ്റി സ്നാപ്ഷോട്ട് ലഭ്യമല്ല.';

  @override
  String get settingsAudioRouteLabel => 'റൂട്ട്';

  @override
  String get settingsAudioDecodeLabel => 'ഡീകോഡ്';

  @override
  String get settingsAudioPassthroughLabel => 'പാസ്ത്രൂ';

  @override
  String get settingsAudioHdRoute => 'HD ഓഡിയോ റൂട്ട്';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'സ്പീക്കർ';

  @override
  String get settingsAudioRouteHeadphones => 'ഹെഡ്ഫോണുകൾ';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'രാത്രി മോഡ്';

  @override
  String get compressDynamicRange => 'ഡൈനാമിക് ശ്രേണി കംപ്രസ് ചെയ്യുക';

  @override
  String get advancedMpv => 'വിപുലമായ mpv';

  @override
  String get enableCustomMpvConf => 'ഇഷ്‌ടാനുസൃത mpv.conf പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get applyMpvConfBeforePlayback =>
      'പ്ലേബാക്ക് ആരംഭിക്കുന്നതിന് മുമ്പ് ഉപയോക്താവ് വ്യക്തമാക്കിയ mpv.conf പ്രയോഗിക്കുക';

  @override
  String get unsafeAdvancedMpvOptions =>
      'സുരക്ഷിതമല്ലാത്ത വിപുലമായ mpv ഓപ്ഷനുകൾ';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv ഓപ്‌ഷനുകളുടെ വിശാലമായ സെറ്റ് അനുവദിക്കുക. പ്ലേബാക്ക് സ്വഭാവം തകർത്തേക്കാം.';

  @override
  String get hardwareDecoding => 'ഹാർഡ്‌വെയർ ഡീകോഡിംഗ്';

  @override
  String get hardwareDecodingSubtitle =>
      'പ്രകടനം മെച്ചപ്പെടുത്തിയേക്കാം എന്നാൽ ചില ഉപകരണങ്ങളിൽ പ്ലേബാക്ക് പ്രശ്നങ്ങൾ ഉണ്ടാക്കാം.';

  @override
  String get nextUpAndQueuing => 'അടുത്തത് & ക്യൂയിംഗ്';

  @override
  String get nextUpDisplay => 'അടുത്ത ഡിസ്പ്ലേ';

  @override
  String get extended => 'വിപുലീകരിച്ചു';

  @override
  String get minimal => 'ചുരുങ്ങിയത്';

  @override
  String get nextUpTimeout => 'അടുത്തത് ടൈംഔട്ട്';

  @override
  String secondsValue(int value) {
    return '$valueസെ';
  }

  @override
  String get mediaQueuing => 'മാധ്യമങ്ങൾ ക്യൂവിംഗ്';

  @override
  String get autoQueueNextEpisodes => 'അടുത്ത എപ്പിസോഡുകൾ സ്വയമേവ ക്യൂ';

  @override
  String get stillWatchingPrompt => 'ഇപ്പോഴും പ്രോംപ്റ്റ് വീക്ഷിക്കുന്നു';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes എപ്പിസോഡുകൾക്ക് ശേഷം / $hoursമ';
  }

  @override
  String get resumeAndSkip => 'പുനരാരംഭിക്കുക & ഒഴിവാക്കുക';

  @override
  String get resumeRewind => 'റിവൈൻഡ് പുനരാരംഭിക്കുക';

  @override
  String get unpauseRewind => 'റിവൈൻഡ് താൽക്കാലികമായി നിർത്തുക';

  @override
  String get fiveSeconds => '5 സെക്കൻഡ്';

  @override
  String get tenSeconds => '10 സെക്കൻഡ്';

  @override
  String get fifteenSeconds => '15 സെക്കൻഡ്';

  @override
  String get thirtySeconds => '30 സെക്കൻഡ്';

  @override
  String get skipBackLength => 'പിന്നോട്ട് ദൈർഘ്യം ഒഴിവാക്കുക';

  @override
  String get skipForwardLength => 'മുന്നോട്ട് നീളം ഒഴിവാക്കുക';

  @override
  String get customMpvConfPath => 'ഇഷ്‌ടാനുസൃത mpv.conf പാത';

  @override
  String get notSetMpvConf =>
      'സജ്ജമാക്കിയിട്ടില്ല. ആപ്പ്/ഡാറ്റ ഫോൾഡറുകളിൽ Moonfin ഒരു ഡിഫോൾട്ട് mpv.conf പരീക്ഷിക്കും.';

  @override
  String get selectMpvConf => 'mpv.conf തിരഞ്ഞെടുക്കുക';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'സ്റ്റൈൽ ക്രമീകരണങ്ങൾ (വലിപ്പം, നിറം, ഓഫ്‌സെറ്റ്) ടെക്‌സ്‌റ്റ് അധിഷ്‌ഠിത സബ്‌ടൈറ്റിലുകൾക്ക് (SRT, VTT, TTML) ബാധകമാണ്. \"ASS/SSA ഡയറക്ട് പ്ലേ\" ഓഫാക്കിയിട്ടില്ലെങ്കിൽ ASS/SSA സബ്‌ടൈറ്റിലുകൾ അവരുടേതായ എംബഡഡ് സ്റ്റൈലിംഗ് ഉപയോഗിക്കുന്നു. ബിറ്റ്മാപ്പ് സബ്ടൈറ്റിലുകൾ (PGS, DVB, VobSub) പുനഃസ്ഥാപിക്കാൻ കഴിയില്ല.';

  @override
  String get defaultSubtitleLanguage => 'ഡിഫോൾട്ട് സബ്ടൈറ്റിൽ ഭാഷ';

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
  String get defaultToNoSubtitles =>
      'സബ്‌ടൈറ്റിലുകൾ ഇല്ല എന്നതിലേക്ക് ഡിഫോൾട്ട്';

  @override
  String get turnOffSubtitlesByDefault =>
      'സ്ഥിരസ്ഥിതിയായി സബ്‌ടൈറ്റിലുകൾ ഓഫാക്കുക';

  @override
  String get subtitleSize => 'ഉപശീർഷക വലുപ്പം';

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
  String get textFillColor => 'ടെക്സ്റ്റ് ഫിൽ കളർ';

  @override
  String get backgroundColor => 'പശ്ചാത്തല നിറം';

  @override
  String get textStrokeColor => 'ടെക്സ്റ്റ് സ്ട്രോക്ക് നിറം';

  @override
  String get subtitleCustomization => 'സബ്ടൈറ്റിൽ ഇഷ്‌ടാനുസൃതമാക്കൽ';

  @override
  String get subtitleCustomizationDescription =>
      'ഉപശീർഷക രൂപം ഇഷ്ടാനുസൃതമാക്കുക';

  @override
  String get subtitleMode => 'സബ്ടൈറ്റിൽ മോഡ്';

  @override
  String get subtitleModeFlagged => 'ഫ്ലാഗ് ചെയ്തത്';

  @override
  String get subtitleModeAlways => 'എപ്പോഴും';

  @override
  String get subtitleModeForeign => 'വിദേശ';

  @override
  String get subtitleModeForced => 'ഫോഴ്സ്ഡ്';

  @override
  String get subtitleModeFlaggedDescription =>
      'മീഡിയ ഫയലിന്റെ മെറ്റാഡാറ്റയിൽ \"default\" അല്ലെങ്കിൽ \"forced\" എന്ന് ആന്തരികമായി ഫ്ലാഗ് ചെയ്ത ട്രാക്കുകൾ പ്ലേ ചെയ്യുന്നു.';

  @override
  String get subtitleModeAlwaysDescription =>
      'ഒരു വീഡിയോ ആരംഭിക്കുമ്പോഴെല്ലാം സബ്ടൈറ്റിലുകൾ സ്വയമേവ ലോഡ് ചെയ്ത് പ്രദർശിപ്പിക്കുന്നു.';

  @override
  String get subtitleModeForeignDescription =>
      'ഡിഫോൾട്ട് ഓഡിയോ ട്രാക്ക് ഒരു വിദേശ ഭാഷയിലാണെങ്കിൽ സബ്ടൈറ്റിലുകൾ സ്വയമേവ ഓണാക്കുന്നു.';

  @override
  String get subtitleModeForcedDescription =>
      'ഫോഴ്സ്ഡ് മെറ്റാഡാറ്റ ഫ്ലാഗ് ഉപയോഗിച്ച് വ്യക്തമായി ടാഗ് ചെയ്ത സബ്ടൈറ്റിലുകൾ മാത്രം ലോഡ് ചെയ്യുന്നു.';

  @override
  String get subtitleModeNoneDescription =>
      'സ്വയമേവയുള്ള സബ്ടൈറ്റിൽ ലോഡിംഗ് പൂർണ്ണമായി പ്രവർത്തനരഹിതമാക്കുന്നു.';

  @override
  String get fallbackSubtitleLanguage => 'ഫോൾബാക്ക് സബ്ടൈറ്റിൽ ഭാഷ';

  @override
  String get subtitleStream => 'സബ്ടൈറ്റിൽ സ്ട്രീം';

  @override
  String get subtitlePreviewText =>
      'പെട്ടെന്നുള്ള തവിട്ട് കുറുക്കൻ മടിയനായ നായയുടെ മുകളിലൂടെ ചാടുന്നു';

  @override
  String get verticalOffset => 'ലംബമായ ഓഫ്സെറ്റ്';

  @override
  String get pgsDirectPlay => 'PGS ഡയറക്ട് പ്ലേ';

  @override
  String get directPlayPgsSubtitles => 'നേരിട്ടുള്ള പ്ലേ PGS സബ്‌ടൈറ്റിലുകൾ';

  @override
  String get assSsaDirectPlay => 'ASS/SSA ഡയറക്ട് പ്ലേ';

  @override
  String get directPlayAssSsaSubtitles =>
      'ASS/SSA സബ്‌ടൈറ്റിലുകൾ നേരിട്ട് പ്ലേ ചെയ്യുക';

  @override
  String get white => 'വെള്ള';

  @override
  String get black => 'കറുപ്പ്';

  @override
  String get yellow => 'മഞ്ഞ';

  @override
  String get green => 'പച്ച';

  @override
  String get cyan => 'സിയാൻ';

  @override
  String get red => 'ചുവപ്പ്';

  @override
  String get transparent => 'സുതാര്യം';

  @override
  String get semiTransparentBlack => 'അർദ്ധ സുതാര്യമായ കറുപ്പ്';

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
  String get global => 'ആഗോള';

  @override
  String get desktop => 'ഡെസ്ക്ടോപ്പ്';

  @override
  String get mobile => 'മൊബൈൽ';

  @override
  String get tv => 'ടി.വി';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile പ്രൊഫൈൽ ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്തു.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile പ്രൊഫൈൽ ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'ലോക്കൽ ക്രമീകരണങ്ങൾ $profile പ്രൊഫൈലിലേക്ക് സിങ്ക് ചെയ്തു.';
  }

  @override
  String get syncing => 'സമന്വയിപ്പിക്കുന്നു...';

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
  String get profileSyncHidden => 'പ്രൊഫൈൽ സമന്വയം മറച്ചിരിക്കുന്നു';

  @override
  String get enablePluginSyncDescription =>
      'പ്രൊഫൈൽ നിയന്ത്രണങ്ങൾ ഇവിടെ കാണിക്കാൻ പ്ലഗിൻ ക്രമീകരണങ്ങളിൽ സെർവർ പ്ലഗിൻ സമന്വയം പ്രവർത്തനക്ഷമമാക്കുക.';

  @override
  String get quality => 'ഗുണനിലവാരം';

  @override
  String get defaultDownloadQuality => 'ഡിഫോൾട്ട് ഡൗൺലോഡ് നിലവാരം';

  @override
  String get network => 'നെറ്റ്വർക്ക്';

  @override
  String get wifiOnlyDownloads => 'വൈഫൈ-മാത്രം ഡൗൺലോഡുകൾ';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'സെർവറിൽ ഡൗൺലോഡുകൾ കാണിക്കുക';

  @override
  String get reportDownloadsActivitySubtitle =>
      'ഡാഷ്ബോർഡിൽ നിങ്ങളുടെ ട്രാൻസ്കോഡ് ചെയ്ത ഡൗൺലോഡുകൾ കാണാൻ സെർവർ അഡ്മിനെ അനുവദിക്കുക';

  @override
  String get onlyDownloadOnWifi =>
      'വൈഫൈയിലേക്ക് കണക്റ്റ് ചെയ്യുമ്പോൾ മാത്രം ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get storage => 'സംഭരണം';

  @override
  String get storageUsed => 'ഉപയോഗിച്ച സംഭരണം';

  @override
  String get manage => 'കൈകാര്യം ചെയ്യുക';

  @override
  String get calculating => 'കണക്കാക്കുന്നു...';

  @override
  String get downloadLocation => 'ലൊക്കേഷൻ ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get defaultLabel => 'സ്ഥിരസ്ഥിതി';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'ഡൗൺലോഡ് ഫോൾഡറിലേക്ക് സംരക്ഷിക്കുക';

  @override
  String get downloadsVisibleToOtherApps =>
      'ഡൗൺലോഡുകൾ/Moonfin — മറ്റ് ആപ്പുകൾക്ക് ദൃശ്യമാണ്';

  @override
  String get dangerZone => 'അപകടമേഖല';

  @override
  String get clearAllDownloads => 'എല്ലാ ഡൗൺലോഡുകളും മായ്‌ക്കുക';

  @override
  String get original => 'ഒറിജിനൽ';

  @override
  String get changeDownloadLocation => 'ഡൗൺലോഡ് ലൊക്കേഷൻ മാറ്റുക';

  @override
  String get changeDownloadLocationDescription =>
      'പുതിയ ഡൗൺലോഡുകൾ തിരഞ്ഞെടുത്ത ഫോൾഡറിലേക്ക് സംരക്ഷിക്കപ്പെടും. നിലവിലുള്ള ഡൗൺലോഡുകൾ അവയുടെ നിലവിലെ ലൊക്കേഷനിൽ തന്നെ നിലനിൽക്കും, അവ സ്‌റ്റോറേജ് ക്രമീകരണങ്ങളിൽ നിന്ന് മാനേജ് ചെയ്യാനുമാകും.';

  @override
  String get confirm => 'സ്ഥിരീകരിക്കുക';

  @override
  String get cannotWriteToFolder =>
      'തിരഞ്ഞെടുത്ത ഫോൾഡറിലേക്ക് എഴുതാൻ കഴിയില്ല. ദയവായി മറ്റൊരു ലൊക്കേഷൻ തിരഞ്ഞെടുക്കുക അല്ലെങ്കിൽ സംഭരണ ​​അനുമതികൾ നൽകുക.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'ഡൗൺലോഡ് ഫോൾഡറിലേക്ക് സംരക്ഷിക്കണോ?';

  @override
  String get saveToDownloadsFolderDescription =>
      'ഡൗൺലോഡ് ചെയ്‌ത മീഡിയ നിങ്ങളുടെ ഉപകരണത്തിലെ ഡൗൺലോഡുകൾ/Moonfin എന്നതിലേക്ക് സംരക്ഷിക്കപ്പെടും. നിങ്ങളുടെ ഗാലറി അല്ലെങ്കിൽ മ്യൂസിക് പ്ലെയർ പോലുള്ള മറ്റ് ആപ്പുകൾക്ക് ഈ ഫയലുകൾ ദൃശ്യമാകും.\n\nനിലവിലുള്ള ഡൗൺലോഡുകൾ അവയുടെ നിലവിലെ ലൊക്കേഷനിൽ തന്നെ നിലനിൽക്കും.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get clearAllDownloadsWarning =>
      'ഇത് ഡൗൺലോഡ് ചെയ്ത എല്ലാ മീഡിയയും ഇല്ലാതാക്കും, പഴയപടിയാക്കാനാകില്ല.';

  @override
  String get clearAll => 'എല്ലാം മായ്‌ക്കുക';

  @override
  String get navigationStyle => 'നാവിഗേഷൻ ശൈലി';

  @override
  String get topBar => 'മുകളിലെ ബാർ';

  @override
  String get leftSidebar => 'ഇടത് സൈഡ്‌ബാർ';

  @override
  String get showShuffleButton => 'ഷഫിൾ ബട്ടൺ കാണിക്കുക';

  @override
  String get showGenresButton => 'ജനറസ് ബട്ടൺ കാണിക്കുക';

  @override
  String get showFavoritesButton => 'പ്രിയപ്പെട്ടവ ബട്ടൺ കാണിക്കുക';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'ടൂൾബാറിൽ ലൈബ്രറികൾ കാണിക്കുക';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'നാവ്ബാർ ലേബലുകൾ എപ്പോഴും വിപുലീകരിക്കുക';

  @override
  String get showSeerrButton => 'Seerr ബട്ടൺ കാണിക്കുക';

  @override
  String get navbarOpacity => 'നവബാർ അതാര്യത';

  @override
  String get navbarColor => 'നവബാർ നിറം';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'ചാരനിറം';

  @override
  String get darkBlue => 'കടും നീല';

  @override
  String get purple => 'പർപ്പിൾ';

  @override
  String get teal => 'ടീൽ';

  @override
  String get navy => 'നാവികസേന';

  @override
  String get charcoal => 'കരി';

  @override
  String get brown => 'തവിട്ട്';

  @override
  String get darkRed => 'കടും ചുവപ്പ്';

  @override
  String get darkGreen => 'ഇരുണ്ട പച്ച';

  @override
  String get slate => 'സ്ലേറ്റ്';

  @override
  String get indigo => 'ഇൻഡിഗോ';

  @override
  String get libraryDisplay => 'ലൈബ്രറി ഡിസ്പ്ലേ';

  @override
  String get posterLabel => 'പോസ്റ്റർ';

  @override
  String get thumbnailLabel => 'ലഘുചിത്രം';

  @override
  String get bannerLabel => 'ബാനർ';

  @override
  String get overridePerLibrarySettings =>
      'ഓരോ-ലൈബ്രറി ക്രമീകരണങ്ങളും അസാധുവാക്കുക';

  @override
  String get applyImageTypeToAllLibraries =>
      'എല്ലാ ലൈബ്രറികളിലും ഇമേജ് തരം പ്രയോഗിക്കുക';

  @override
  String get multiServerLibraries => 'മൾട്ടി-സെർവർ ലൈബ്രറികൾ';

  @override
  String get showLibrariesFromAllServers =>
      'ബന്ധിപ്പിച്ച എല്ലാ സെർവറുകളിൽ നിന്നും ലൈബ്രറികൾ കാണിക്കുക';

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
  String get libraryStyleClassic => 'ക്ലാസിക്';

  @override
  String get libraryStyleModern => 'മോഡേൺ';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'ക്ലാസിക്';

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
  String get musicLibraryStyleClassic => 'ക്ലാസിക്';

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
  String get groupItemsIntoCollections => 'ഇനങ്ങൾ ശേഖരങ്ങളായി ഗ്രൂപ്പ് ചെയ്യുക';

  @override
  String get hideCollectionAssociatedItems =>
      'ലൈബ്രറികൾ ബ്രൗസ് ചെയ്യുമ്പോൾ ശേഖരവുമായി ബന്ധപ്പെട്ട ലൈബ്രറി ഇനങ്ങൾ മറയ്ക്കുക';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'ലൈബ്രറി ഗ്രൂപ്പിംഗ് അറിയിപ്പ്';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'ഈ ക്രമീകരണം ഉപയോഗിക്കാൻ, നിങ്ങളുടെ Jellyfin അല്ലെങ്കിൽ Emby സെർവറിലെ നിങ്ങളുടെ ലൈബ്രറിയുടെ ഡിസ്പ്ലേ ക്രമീകരണങ്ങൾക്ക് കീഴിൽ \"Group movies into collections\" കൂടാതെ/അല്ലെങ്കിൽ \"Group shows into collections\" ലൈബ്രറി ക്രമീകരണങ്ങൾ പ്രവർത്തനക്ഷമമാക്കിയിട്ടുണ്ടെന്ന് ഉറപ്പാക്കുക.';

  @override
  String get libraryVisibility => 'ലൈബ്രറി ദൃശ്യപരത';

  @override
  String get libraryVisibilityDescription =>
      'ഓരോ ലൈബ്രറിയിലും ഹോം പേജ് ദൃശ്യപരത ടോഗിൾ ചെയ്യുക. മാറ്റങ്ങൾ പ്രാബല്യത്തിൽ വരാൻ Moonfin പുനരാരംഭിക്കുക.';

  @override
  String get showInNavigation => 'നാവിഗേഷനിൽ കാണിക്കുക';

  @override
  String get showInLatestMedia => 'ഏറ്റവും പുതിയ മീഡിയയിൽ കാണിക്കുക';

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
  String get sourceLibraries => 'ഉറവിട ലൈബ്രറികൾ';

  @override
  String get sourceCollections => 'ഉറവിട ശേഖരങ്ങൾ';

  @override
  String get excludedGenres => 'ഒഴിവാക്കിയ വിഭാഗങ്ങൾ';

  @override
  String get selectAll => 'എല്ലാം തിരഞ്ഞെടുക്കുക';

  @override
  String itemsSelected(int count) {
    return '$count തിരഞ്ഞെടുത്തു';
  }

  @override
  String get mediaBar => 'മീഡിയ ബാർ';

  @override
  String get mediaSources => 'മാധ്യമ സ്രോതസ്സുകൾ';

  @override
  String get behavior => 'പെരുമാറ്റം';

  @override
  String get seconds => 'സെക്കൻ്റുകൾ';

  @override
  String get mediaBarMode => 'മീഡിയ ബാർ ശൈലി';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD എന്നിവയ്ക്കിടയിൽ തിരഞ്ഞെടുക്കുക അല്ലെങ്കിൽ മീഡിയ ബാർ ഓഫാക്കുക';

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
  String get mediaBarModeOff => 'ഓഫ്';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'ബാനർ';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'മീഡിയ ബാർ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get showFeaturedContentSlideshow =>
      'ഹോമിൽ ഫീച്ചർ ചെയ്‌ത ഉള്ളടക്ക സ്ലൈഡ്‌ഷോ കാണിക്കുക';

  @override
  String get contentType => 'ഉള്ളടക്ക തരം';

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
  String get mediaBarSortDateAddedNewest => 'ചേർത്ത തീയതി (പുതിയത് ആദ്യം)';

  @override
  String get mediaBarSortDateAddedOldest => 'ചേർത്ത തീയതി (പഴയത് ആദ്യം)';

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
  String get moviesAndTvShows => 'സിനിമകളും ടിവി ഷോകളും';

  @override
  String get moviesOnly => 'സിനിമകൾ മാത്രം';

  @override
  String get tvShowsOnly => 'ടിവി ഷോകൾ മാത്രം';

  @override
  String get itemCount => 'ഇനങ്ങളുടെ എണ്ണം';

  @override
  String get noneSelected => 'ഒന്നും തിരഞ്ഞെടുത്തില്ല';

  @override
  String get noneExcluded => 'ആരും ഒഴിവാക്കിയിട്ടില്ല';

  @override
  String get autoAdvance => 'ഓട്ടോ അഡ്വാൻസ്';

  @override
  String get autoAdvanceSlides => 'അടുത്ത സ്ലൈഡിലേക്ക് സ്വയമേവ മുന്നേറുക';

  @override
  String get autoAdvanceInterval => 'ഓട്ടോ അഡ്വാൻസ് ഇടവേള';

  @override
  String get trailerPreview => 'ട്രെയിലർ പ്രിവ്യൂ';

  @override
  String get autoPlayTrailers =>
      '3 സെക്കൻഡിന് ശേഷം മീഡിയ ബാറിൽ ട്രെയിലറുകൾ സ്വയമേവ പ്ലേ ചെയ്യുക';

  @override
  String get trailerAudio => 'ട്രെയിലർ ഓഡിയോ';

  @override
  String get enableTrailerAudio =>
      'മീഡിയ ബാറിലെ ട്രെയിലറുകൾക്ക് ഓഡിയോ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'എപ്പിസോഡ് പ്രിവ്യൂ';

  @override
  String get mediaPreview => 'മീഡിയ പ്രിവ്യൂ';

  @override
  String get episodePreviewDescription =>
      'ഫോക്കസ് ചെയ്‌തതോ ഹോവർ ചെയ്‌തതോ ദീർഘനേരം അമർത്തിപ്പിടിച്ചതോ ആയ കാർഡുകളിൽ 30 സെക്കൻഡ് ഇൻലൈൻ പ്രിവ്യൂ പ്ലേ ചെയ്യുക';

  @override
  String get mediaPreviewDescription =>
      'ഫോക്കസ് ചെയ്‌തതോ ഹോവർ ചെയ്‌തതോ ദീർഘനേരം അമർത്തിപ്പിടിച്ചതോ ആയ കാർഡുകളിൽ 30 സെക്കൻഡ് ഇൻലൈൻ പ്രിവ്യൂ പ്ലേ ചെയ്യുക';

  @override
  String get previewAudio => 'പ്രിവ്യൂ ഓഡിയോ';

  @override
  String get enablePreviewAudio =>
      'ട്രെയിലറിനും എപ്പിസോഡ് പ്രിവ്യൂവിനും ഓഡിയോ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'ഏറ്റവും പുതിയ മീഡിയ';

  @override
  String get recentlyReleased => 'അടുത്തിടെ പുറത്തിറങ്ങിയത്';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'എൻ്റെ മീഡിയ';

  @override
  String get myMediaSmall => 'എൻ്റെ മീഡിയ (ചെറിയ)';

  @override
  String get continueWatching => 'കാണുന്നത് തുടരുക';

  @override
  String get resumeAudio => 'ഓഡിയോ പുനരാരംഭിക്കുക';

  @override
  String get resumeBooks => 'പുസ്തകങ്ങൾ പുനരാരംഭിക്കുക';

  @override
  String get activeRecordings => 'സജീവമായ റെക്കോർഡിംഗുകൾ';

  @override
  String get playlists => 'പ്ലേലിസ്റ്റുകൾ';

  @override
  String get liveTV => 'ലൈവ് ടി.വി';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'സ്ഥിരസ്ഥിതികളിലേക്ക് പുനഃസജ്ജമാക്കുക';

  @override
  String get homeRowPosterSize => 'ഹോം റോ പോസ്റ്റർ വലിപ്പം';

  @override
  String get configureImageTypeForEachRow =>
      'പ്രവർത്തനക്ഷമമാക്കിയ ഓരോ ഹോം റോയ്‌ക്കും ഇമേജ് തരം കോൺഫിഗർ ചെയ്യുക';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'കാണൽ തുടരുക, അടുത്തത് എന്നിവ ലയിപ്പിക്കുക';

  @override
  String get combineBothRows =>
      'രണ്ട് വരികളും ഒരു ഹോം വിഭാഗത്തിലേക്ക് സംയോജിപ്പിക്കുക';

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
  String get fullScreenRows => 'വിപുലീകരിച്ച ഹോം വരികൾ';

  @override
  String get fullScreenRowsDescription =>
      'ഹോം വരികൾ ഒരു സ്ക്രീനിന് 1 വരിയായി പരിമിതപ്പെടുത്തുക';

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
  String get homeRowsExternalLists => 'ബാഹ്യ ലിസ്റ്റുകൾ';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'ഓരോ-വരി ക്രമീകരണങ്ങൾ';

  @override
  String get autoLogin => 'യാന്ത്രിക ലോഗിൻ';

  @override
  String get lastUser => 'അവസാന ഉപയോക്താവ്';

  @override
  String get currentUser => 'നിലവിലെ ഉപയോക്താവ്';

  @override
  String get alwaysAuthenticate => 'എപ്പോഴും പ്രാമാണീകരിക്കുക';

  @override
  String get requirePasswordWithToken =>
      'സംഭരിച്ച ടോക്കണിനൊപ്പം പോലും പാസ്‌വേഡ് ആവശ്യമാണ്';

  @override
  String get confirmExit => 'പുറത്തുകടക്കുക സ്ഥിരീകരിക്കുക';

  @override
  String get showConfirmationBeforeExiting =>
      'പുറത്തുകടക്കുന്നതിന് മുമ്പ് സ്ഥിരീകരണം കാണിക്കുക';

  @override
  String get blockContentWithRatings =>
      'ഇനിപ്പറയുന്ന റേറ്റിംഗുകൾ ഉള്ള ഉള്ളടക്കം തടയുക:';

  @override
  String get noContentRatingsFound =>
      'ഈ സെർവറിൽ ഇതുവരെ ഉള്ളടക്ക റേറ്റിംഗുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get couldNotLoadServerRatings =>
      'സെർവർ റേറ്റിംഗുകൾ ലോഡ് ചെയ്യാനായില്ല. സംരക്ഷിച്ച റേറ്റിംഗുകൾ മാത്രം കാണിക്കുന്നു.';

  @override
  String get couldNotRefreshRatings =>
      'സെർവറിൽ നിന്ന് റേറ്റിംഗുകൾ പുതുക്കാൻ കഴിഞ്ഞില്ല. സംരക്ഷിച്ച റേറ്റിംഗുകൾ കാണിക്കുന്നു.';

  @override
  String get enablePinCode => 'പിൻ കോഡ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'നിങ്ങളുടെ അക്കൗണ്ട് ആക്‌സസ് ചെയ്യാൻ ഒരു പിൻ ആവശ്യമാണ്';

  @override
  String get changePin => 'പിൻ മാറ്റുക';

  @override
  String get setNewPinCode => 'ഒരു പുതിയ പിൻ കോഡ് സജ്ജീകരിക്കുക';

  @override
  String get removePin => 'പിൻ നീക്കം ചെയ്യുക';

  @override
  String get removePinProtection => 'പിൻ കോഡ് പരിരക്ഷ നീക്കം ചെയ്യുക';

  @override
  String get screensaver => 'സ്ക്രീൻ സേവർ';

  @override
  String get inAppScreensaver => 'ഇൻ-ആപ്പ് സ്ക്രീൻസേവർ';

  @override
  String get enableBuiltInScreensaver =>
      'അന്തർനിർമ്മിത സ്ക്രീൻസേവർ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get mode => 'മോഡ്';

  @override
  String get libraryArt => 'ലൈബ്രറി ആർട്ട്';

  @override
  String get logo => 'ലോഗോ';

  @override
  String get clock => 'ക്ലോക്ക്';

  @override
  String get timeout => 'ടൈം ഔട്ട്';

  @override
  String minutesShort(int minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String get dimmingLevel => 'ഡിമ്മിംഗ് ലെവൽ';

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
  String get maxAgeRating => 'പരമാവധി പ്രായ റേറ്റിംഗ്';

  @override
  String get any => 'ഏതെങ്കിലും';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'പ്രായ റേറ്റിംഗ് ആവശ്യമാണ്';

  @override
  String get onlyShowRatedContent => 'റേറ്റുചെയ്ത ഉള്ളടക്കം മാത്രം കാണിക്കുക';

  @override
  String get displayClockDuringScreensaver =>
      'സ്ക്രീൻസേവർ സമയത്ത് ക്ലോക്ക് പ്രദർശിപ്പിക്കുക';

  @override
  String get clockModeStatic => 'സ്ഥിരം';

  @override
  String get clockModeBouncing => 'കുതിക്കുന്ന';

  @override
  String get screensaverGeneralSettings => 'പൊതുവായ ക്രമീകരണങ്ങൾ';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'പശ്ചാത്തലം';

  @override
  String get screensaverBackdropBlack => 'കറുപ്പ്';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'നിയോൺ പൾസ്';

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
  String get rottenTomatoesCritics => 'റോട്ടൻ തക്കാളി (വിമർശകർ)';

  @override
  String get rottenTomatoesAudience => 'റോട്ടൻ തക്കാളി (പ്രേക്ഷകർ)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'മെറ്റാക്രിറ്റിക്';

  @override
  String get metacriticUser => 'മെറ്റാക്രിറ്റിക് (ഉപയോക്താവ്)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'ലെറ്റർബോക്സ്ഡ്';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'അനിലിസ്റ്റ്';

  @override
  String get communityRating => 'കമ്മ്യൂണിറ്റി റേറ്റിംഗ്';

  @override
  String get ratings => 'റേറ്റിംഗുകൾ';

  @override
  String get additionalRatings => 'അധിക റേറ്റിംഗുകൾ';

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
  String get showMdbListAndTmdbRatings => 'MDBList, TMDB റേറ്റിംഗുകൾ കാണിക്കുക';

  @override
  String get ratingLabels => 'റേറ്റിംഗ് ലേബലുകൾ';

  @override
  String get showLabelsNextToIcons =>
      'റേറ്റിംഗ് ഐക്കണുകൾക്ക് അടുത്തുള്ള ലേബലുകൾ കാണിക്കുക';

  @override
  String get ratingBadges => 'റേറ്റിംഗ് ബാഡ്ജുകൾ';

  @override
  String get showDecorativeBadges =>
      'റേറ്റിംഗുകൾക്ക് പിന്നിൽ അലങ്കാര ബാഡ്ജുകൾ കാണിക്കുക';

  @override
  String get episodeRatings => 'എപ്പിസോഡ് റേറ്റിംഗുകൾ';

  @override
  String get showRatingsOnEpisodes =>
      'വ്യക്തിഗത എപ്പിസോഡുകളിൽ റേറ്റിംഗുകൾ കാണിക്കുക';

  @override
  String get ratingSources => 'റേറ്റിംഗ് ഉറവിടങ്ങൾ';

  @override
  String get ratingSourcesDescription =>
      'ആപ്പിലുടനീളം കാണിച്ചിരിക്കുന്ന റേറ്റിംഗ് ഉറവിടങ്ങൾ പ്രവർത്തനക്ഷമമാക്കുകയും പുനഃക്രമീകരിക്കുകയും ചെയ്യുക';

  @override
  String get pluginDetected => 'പ്ലഗിൻ കണ്ടെത്തി';

  @override
  String get pluginNotDetected => 'പ്ലഗിൻ കണ്ടെത്തിയില്ല';

  @override
  String get pluginNotDetectedDescription =>
      'സെർവർ പ്ലഗിൻ നിലവിൽ കണ്ടെത്തിയിട്ടില്ല. പ്രാദേശിക ക്രമീകരണങ്ങൾ ഇപ്പോഴും അവയുടെ സംരക്ഷിച്ച മൂല്യങ്ങളോ ബിൽറ്റ്-ഇൻ ഡിഫോൾട്ടുകളോ ഉപയോഗിക്കുന്നു.';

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
  String get recentRequests => 'സമീപകാല അഭ്യർത്ഥനകൾ';

  @override
  String get recentlyAdded => 'അടുത്തിടെ ചേർത്തത്';

  @override
  String get trending => 'ട്രെൻഡിംഗ്';

  @override
  String get popularMovies => 'ജനപ്രിയ സിനിമകൾ';

  @override
  String get movieGenres => 'സിനിമാ വിഭാഗങ്ങൾ';

  @override
  String get upcomingMovies => 'വരാനിരിക്കുന്ന സിനിമകൾ';

  @override
  String get studios => 'സ്റ്റുഡിയോകൾ';

  @override
  String get popularSeries => 'ജനപ്രിയ സീരീസ്';

  @override
  String get seriesGenres => 'സീരീസ് വിഭാഗങ്ങൾ';

  @override
  String get upcomingSeries => 'വരാനിരിക്കുന്ന സീരീസ്';

  @override
  String get networks => 'നെറ്റ്വർക്കുകൾ';

  @override
  String get tags => 'ടാഗുകൾ';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr ഡിസ്കവറി വരികൾ';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'വരികൾ ഡിഫോൾട്ടിലേക്ക് പുനഃസജ്ജമാക്കുക';

  @override
  String get enableSeerr => 'Seerr പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get showSeerrInNavigation =>
      'നാവിഗേഷനിൽ Seerr കാണിക്കുക (സെർവർ പ്ലഗിൻ ആവശ്യമാണ്)';

  @override
  String get seerrUnavailable =>
      'സെർവർ പ്ലഗിന്റെ Seerr പിന്തുണ പ്രവർത്തനരഹിതമായതിനാൽ ലഭ്യമല്ല.';

  @override
  String get nsfwFilter => 'NSFW ഫിൽട്ടർ';

  @override
  String get hideAdultContent =>
      'ഫലങ്ങളിൽ മുതിർന്നവർക്കുള്ള ഉള്ളടക്കം മറയ്ക്കുക';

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
  String get seerrNotificationsSection => 'അറിയിപ്പുകൾ';

  @override
  String get seerrNotifyNewRequestsTitle => 'പുതിയ അഭ്യർത്ഥന അറിയിപ്പുകൾ';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'ആരെങ്കിലും ഒരു അഭ്യർത്ഥന സമർപ്പിക്കുമ്പോൾ എന്നെ അറിയിക്കുക';

  @override
  String get seerrNotifyLibraryAddedTitle => 'അഭ്യർത്ഥന അപ്ഡേറ്റുകൾ';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'അംഗീകരിച്ചു, നിരസിച്ചു, നിങ്ങളുടെ ലൈബ്രറിയിലേക്ക് ചേർത്തു';

  @override
  String get seerrNotifyIssuesTitle => 'പ്രശ്ന അപ്ഡേറ്റുകൾ';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'പുതിയ പ്രശ്നങ്ങൾ, മറുപടികൾ, പരിഹാരങ്ങൾ';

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
  String get notificationsTitle => 'അറിയിപ്പുകൾ';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'ലൈബ്രറി';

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
  String get notificationsRecordings => 'റെക്കോർഡിംഗുകൾ';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'മറ്റുള്ളവ';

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
  String get notificationChannelGeneral => 'പൊതുവായത്';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'പ്രശ്നങ്ങൾ';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'റെക്കോർഡിംഗുകൾ';

  @override
  String loggedInAs(String username) {
    return 'ഇതായി ലോഗിൻ ചെയ്‌തു: $username';
  }

  @override
  String get discoverRows => 'Seerr ഡിസ്കവറി പേജ്';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr മെയിൻപേജിൽ കാണാൻ വരികൾ പ്രവർത്തനക്ഷമമാക്കുക. പുനഃക്രമീകരിക്കാൻ വലിച്ചിടുക. ഇഷ്ടാനുസൃത ക്രമം Moonbase-മായി സിങ്ക് ചെയ്യുന്നു.';

  @override
  String get discoverRowsDescription =>
      'Seerr മെയിൻപേജിൽ കാണാൻ വരികൾ പ്രവർത്തനക്ഷമമാക്കുക. പുനഃക്രമീകരിക്കാൻ വലിച്ചിടുക. ഇഷ്ടാനുസൃത ക്രമം Moonbase-മായി സിങ്ക് ചെയ്യുന്നു.';

  @override
  String get enabled => 'പ്രവർത്തനക്ഷമം';

  @override
  String get hidden => 'മറച്ചിരിക്കുന്നു';

  @override
  String get aboutTitle => 'കുറിച്ച്';

  @override
  String versionValue(String version) {
    return 'പതിപ്പ് $version';
  }

  @override
  String get openSourceLicenses => 'ഓപ്പൺ സോഴ്സ് ലൈസൻസുകൾ';

  @override
  String get sourceCode => 'ഉറവിട കോഡ്';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'ഇപ്പോൾ അപ്ഡേറ്റുകൾ പരിശോധിക്കുക';

  @override
  String get checksLatestDesktopRelease =>
      'ഈ പ്ലാറ്റ്‌ഫോമിനായുള്ള ഏറ്റവും പുതിയ ഡെസ്‌ക്‌ടോപ്പ് റിലീസ് പരിശോധിക്കുന്നു';

  @override
  String get youAreUpToDate => 'നിങ്ങൾ കാലികമാണ്.';

  @override
  String get couldNotCheckForUpdates =>
      'ഇപ്പോൾ അപ്‌ഡേറ്റുകൾക്കായി പരിശോധിക്കാനായില്ല.';

  @override
  String get noCompatibleUpdate =>
      'ഈ പ്ലാറ്റ്‌ഫോമിന് അനുയോജ്യമായ അപ്‌ഡേറ്റ് പാക്കേജുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get updateChecksNotSupported =>
      'ഈ പ്ലാറ്റ്‌ഫോമിൽ അപ്‌ഡേറ്റ് പരിശോധനകൾ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get updateNotificationsDisabled =>
      'അപ്‌ഡേറ്റ് അറിയിപ്പുകൾ പ്രവർത്തനരഹിതമാക്കി.';

  @override
  String get pleaseWaitBeforeChecking =>
      'വീണ്ടും പരിശോധിക്കുന്നതിന് മുമ്പ് ദയവായി കാത്തിരിക്കുക.';

  @override
  String get latestUpdateAlreadyShown =>
      'ഏറ്റവും പുതിയ അപ്ഡേറ്റ് ഇതിനകം കാണിച്ചിട്ടുണ്ട്.';

  @override
  String get updateAvailable => 'അപ്ഡേറ്റ് ലഭ്യമാണ്.';

  @override
  String updateAvailableVersion(String version) {
    return 'അപ്‌ഡേറ്റ് ലഭ്യമാണ്: v$version';
  }

  @override
  String get updateNotifications => 'അറിയിപ്പുകൾ അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get showWhenUpdatesAvailable => 'അപ്ഡേറ്റുകൾ ലഭ്യമാകുമ്പോൾ കാണിക്കുക';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version ലഭ്യമാണ്';
  }

  @override
  String get readReleaseNotes => 'റിലീസ് കുറിപ്പുകൾ വായിക്കുക';

  @override
  String get downloadingUpdate => 'അപ്‌ഡേറ്റ് ഡൗൺലോഡ് ചെയ്യുന്നു...';

  @override
  String get updateDownloadFailed =>
      'അപ്‌ഡേറ്റ് ഡൗൺലോഡ് പരാജയപ്പെട്ടു. ദയവായി വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get openReleasesPage => 'റിലീസുകളുടെ പേജ് തുറക്കുക';

  @override
  String get navigation => 'നാവിഗേഷൻ';

  @override
  String get watchedIndicatorsBackdrops =>
      'സൂചകങ്ങൾ, ബാക്ക്‌ഡ്രോപ്പുകൾ നിരീക്ഷിച്ചു';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'ഫോക്കസ് കളർ, കണ്ട സൂചകങ്ങൾ, ബാക്ക്‌ഡ്രോപ്പുകൾ';

  @override
  String get navbarStyleToolbarAppearance =>
      'നവബാർ ശൈലി, ടൂൾബാർ ബട്ടണുകൾ, രൂപം';

  @override
  String get featuredContentAppearance => 'ഫീച്ചർ ചെയ്ത ഉള്ളടക്കം, രൂപം';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'ചിത്ര കാഷെ പരിധി';

  @override
  String get clearImageCache => 'ചിത്ര കാഷെ മായ്ക്കുക';

  @override
  String get imageCacheCleared => 'ചിത്ര കാഷെ മായ്ച്ചു';

  @override
  String get clear => 'മായ്ക്കുക';

  @override
  String get browse => 'ബ്രൗസ് ചെയ്യുക';

  @override
  String get noResults => 'ഫലങ്ങളൊന്നുമില്ല';

  @override
  String get seerrAvailableStatus => 'ലഭ്യമാണ്';

  @override
  String get seerrRequestedStatus => 'അഭ്യർത്ഥിച്ചു';

  @override
  String get seerrDownloading => 'ഡൗൺലോഡ് ചെയ്യുന്നു';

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
    return 'ഡൗൺലോഡ് ചെയ്യുന്നു · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ഇറക്കുമതി ചെയ്യുന്നു';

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
    return '$count ഇനങ്ങൾ';
  }

  @override
  String get seerrSettings => 'Seerr ക്രമീകരണങ്ങൾ';

  @override
  String get requestMore => 'കൂടുതൽ അഭ്യർത്ഥിക്കുക';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'അഭ്യർത്ഥിക്കുക';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'അഭ്യർത്ഥന റദ്ദാക്കുക';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Moonfin എന്നതിൽ പ്ലേ ചെയ്യുക';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return '$name അഭ്യർത്ഥിച്ചു';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'അംഗീകരിക്കുക';

  @override
  String get declineAction => 'നിരസിക്കുക';

  @override
  String get similar => 'സമാനമായ';

  @override
  String get recommendations => 'ശുപാർശകൾ';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" എന്നതിനായുള്ള അഭ്യർത്ഥന റദ്ദാക്കണോ?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" എന്നതിനായുള്ള $count അഭ്യർത്ഥനകൾ റദ്ദാക്കണോ?';
  }

  @override
  String get keep => 'സൂക്ഷിക്കുക';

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
      'നിങ്ങളുടെ Moonfin ലൈബ്രറിയിൽ ഇനം കണ്ടെത്തിയില്ല';

  @override
  String get errorSearchingLibrary => 'ലൈബ്രറി തിരയുന്നതിൽ പിശക്';

  @override
  String budgetAmount(String amount) {
    return 'ബജറ്റ്: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'വരുമാനം: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type അഭ്യർത്ഥിക്കുക';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'അഭ്യർത്ഥന സമർപ്പിക്കുക';

  @override
  String get allSeasons => 'എല്ലാ സീസണുകളും';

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
  String get advancedOptions => 'വിപുലമായ ഓപ്ഷനുകൾ';

  @override
  String get noServiceServersConfigured =>
      'സേവന സെർവറുകളൊന്നും കോൺഫിഗർ ചെയ്തിട്ടില്ല';

  @override
  String get server => 'സെർവർ';

  @override
  String get qualityProfile => 'ഗുണമേന്മയുള്ള പ്രൊഫൈൽ';

  @override
  String get rootFolder => 'റൂട്ട് ഫോൾഡർ';

  @override
  String get showMore => 'കൂടുതൽ കാണിക്കുക';

  @override
  String get appearances => 'പ്രത്യക്ഷപ്പെടലുകൾ';

  @override
  String get crewSection => 'ക്രൂ';

  @override
  String get noRequests => 'അഭ്യർത്ഥനകളൊന്നുമില്ല';

  @override
  String get pendingStatus => 'തീർപ്പാക്കാത്തത്';

  @override
  String get declinedStatus => 'നിരസിച്ചു';

  @override
  String get partiallyAvailable => 'ഭാഗികമായി ലഭ്യമാണ്';

  @override
  String get downloadingStatus => 'ഡൗൺലോഡ് ചെയ്യുന്നു';

  @override
  String get approvedStatus => 'അംഗീകരിച്ചു';

  @override
  String get notRequestedStatus => 'ആവശ്യപ്പെട്ടിട്ടില്ല';

  @override
  String get blocklistedStatus => 'ബ്ലോക്ക്‌ലിസ്റ്റ് ചെയ്‌തു';

  @override
  String get deletedStatus => 'ഇല്ലാതാക്കി';

  @override
  String get failedStatus => 'പരാജയപ്പെട്ടു';

  @override
  String get processingStatus => 'പ്രോസസ് ചെയ്യുന്നു';

  @override
  String modifiedByName(String name) {
    return '$name പരിഷ്കരിച്ചു';
  }

  @override
  String get completedStatus => 'പൂർത്തിയായി';

  @override
  String get requestErrorDuplicate => 'ഈ ശീർഷകം ഇതിനകം അഭ്യർത്ഥിച്ചു';

  @override
  String get requestErrorQuota => 'അഭ്യർത്ഥന പരിധി എത്തി';

  @override
  String get requestErrorBlocklisted => 'ഈ ശീർഷകം ബ്ലോക്ക്‌ലിസ്റ്റിലാണ്';

  @override
  String get requestErrorNoSeasons =>
      'അഭ്യർത്ഥിക്കാൻ സീസണുകളൊന്നും ബാക്കിയില്ല';

  @override
  String get requestErrorPermission =>
      'ഈ അഭ്യർത്ഥന നടത്താൻ നിങ്ങൾക്ക് അനുമതിയില്ല';

  @override
  String get seerrRequestsTitle => 'അഭ്യർത്ഥനകൾ';

  @override
  String get seerrIssuesTitle => 'പ്രശ്നങ്ങൾ';

  @override
  String get sortNewest => 'ഏറ്റവും പുതിയത്';

  @override
  String get sortLastModified => 'അവസാനം പരിഷ്കരിച്ചത്';

  @override
  String get noIssues => 'പ്രശ്നങ്ങളൊന്നുമില്ല';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit സിനിമ അഭ്യർത്ഥനകളിൽ $remaining ബാക്കി';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit സീസൺ അഭ്യർത്ഥനകളിൽ $remaining ബാക്കി';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name ന്റെ ഭാഗം';
  }

  @override
  String get viewCollection => 'ശേഖരം കാണുക';

  @override
  String get requestCollection => 'ശേഖരം അഭ്യർത്ഥിക്കുക';

  @override
  String requestMoviesCount(int count) {
    return '$count സിനിമകൾ അഭ്യർത്ഥിക്കുക';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total ൽ $current അഭ്യർത്ഥിക്കുന്നു...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count സിനിമകൾ അഭ്യർത്ഥിച്ചു';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total സിനിമകളിൽ $ok എണ്ണം അഭ്യർത്ഥിച്ചു';
  }

  @override
  String get reportIssue => 'പ്രശ്നം റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get issueTypeVideo => 'വീഡിയോ';

  @override
  String get issueTypeAudio => 'ഓഡിയോ';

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
  String get whatsWrong => 'എന്താണ് തെറ്റ്?';

  @override
  String get allEpisodes => 'എല്ലാ എപ്പിസോഡുകളും';

  @override
  String get episode => 'എപ്പിസോഡ്';

  @override
  String get openStatus => 'ഓപ്പൺ';

  @override
  String get resolvedStatus => 'പരിഹരിച്ചു';

  @override
  String get resolveAction => 'പരിഹരിക്കുക';

  @override
  String get reopenAction => 'വീണ്ടും തുറക്കുക';

  @override
  String reportedByName(String name) {
    return '$name റിപ്പോർട്ട് ചെയ്തു';
  }

  @override
  String commentsCount(int count) {
    return '$count അഭിപ്രായങ്ങൾ';
  }

  @override
  String get addComment => 'ഒരു അഭിപ്രായം ചേർക്കുക';

  @override
  String get deleteIssueConfirm => 'ഈ പ്രശ്നം ഇല്ലാതാക്കണോ?';

  @override
  String get submitReport => 'റിപ്പോർട്ട് സമർപ്പിക്കുക';

  @override
  String get tmdbScore => 'TMDB സ്കോർ';

  @override
  String get releaseDateLabel => 'റിലീസ് തീയതി';

  @override
  String get firstAirDateLabel => 'ആദ്യ എയർ തീയതി';

  @override
  String get revenueLabel => 'വരുമാനം';

  @override
  String get runtimeLabel => 'പ്രവർത്തനസമയം';

  @override
  String get budgetLabel => 'ബജറ്റ്';

  @override
  String get originalLanguageLabel => 'യഥാർത്ഥ ഭാഷ';

  @override
  String get seasonsLabel => 'സീസണുകൾ';

  @override
  String get episodesLabel => 'എപ്പിസോഡുകൾ';

  @override
  String get access => 'പ്രവേശനം';

  @override
  String get add => 'ചേർക്കുക';

  @override
  String get address => 'വിലാസം';

  @override
  String get analytics => 'അനലിറ്റിക്സ്';

  @override
  String get catalog => 'കാറ്റലോഗ്';

  @override
  String get content => 'ഉള്ളടക്കം';

  @override
  String get copy => 'പകർത്തുക';

  @override
  String get create => 'സൃഷ്ടിക്കുക';

  @override
  String get disable => 'പ്രവർത്തനരഹിതമാക്കുക';

  @override
  String get done => 'പൂർത്തിയായി';

  @override
  String get edit => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String get encoding => 'എൻകോഡിംഗ്';

  @override
  String get error => 'പിശക്';

  @override
  String get forward => 'മുന്നോട്ട്';

  @override
  String get general => 'പൊതുവായത്';

  @override
  String get go => 'പോകൂ';

  @override
  String get install => 'ഇൻസ്റ്റാൾ ചെയ്യുക';

  @override
  String get installed => 'ഇൻസ്റ്റാൾ ചെയ്തു';

  @override
  String get interval => 'ഇടവേള';

  @override
  String get name => 'പേര്';

  @override
  String get networking => 'നെറ്റ്വർക്കിംഗ്';

  @override
  String get next => 'അടുത്തത്';

  @override
  String get path => 'പാത';

  @override
  String get paused => 'താൽക്കാലികമായി നിർത്തി';

  @override
  String get permissions => 'അനുമതികൾ';

  @override
  String get processing => 'പ്രോസസ്സിംഗ്';

  @override
  String get profile => 'പ്രൊഫൈൽ';

  @override
  String get provider => 'ദാതാവ്';

  @override
  String get refresh => 'പുതുക്കുക';

  @override
  String get remote => 'റിമോട്ട്';

  @override
  String get rename => 'പേരുമാറ്റുക';

  @override
  String get revoke => 'അസാധുവാക്കുക';

  @override
  String get role => 'പങ്ക്';

  @override
  String get root => 'റൂട്ട്';

  @override
  String get run => 'ഓടുക';

  @override
  String get search => 'തിരയുക';

  @override
  String get select => 'തിരഞ്ഞെടുക്കുക';

  @override
  String get send => 'അയക്കുക';

  @override
  String get sessions => 'സെഷനുകൾ';

  @override
  String get set => 'സജ്ജമാക്കുക';

  @override
  String get status => 'നില';

  @override
  String get stop => 'നിർത്തുക';

  @override
  String get streaming => 'സ്ട്രീമിംഗ്';

  @override
  String get time => 'സമയം';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'അൺഇൻസ്റ്റാൾ ചെയ്യുക';

  @override
  String get up => 'മുകളിലേക്ക്';

  @override
  String get update => 'അപ്ഡേറ്റ്';

  @override
  String get upload => 'അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get unmute => 'അൺമ്യൂട്ട് ചെയ്യുക';

  @override
  String get mute => 'നിശബ്ദമാക്കുക';

  @override
  String get branding => 'ബ്രാൻഡിംഗ്';

  @override
  String get adminDrawerDashboard => 'ഡാഷ്ബോർഡ്';

  @override
  String get adminDrawerAnalytics => 'അനലിറ്റിക്സ്';

  @override
  String get adminDrawerSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get adminDrawerBranding => 'ബ്രാൻഡിംഗ്';

  @override
  String get adminDrawerUsers => 'ഉപയോക്താക്കൾ';

  @override
  String get adminDrawerLibraries => 'ലൈബ്രറികൾ';

  @override
  String get adminDrawerDisplay => 'ഡിസ്പ്ലേ';

  @override
  String get adminDrawerMetadata => 'മെറ്റാഡാറ്റ';

  @override
  String get adminDrawerNfo => 'NFO ക്രമീകരണങ്ങൾ';

  @override
  String get adminDrawerTranscoding => 'ട്രാൻസ്കോഡിംഗ്';

  @override
  String get adminDrawerResume => 'തുടരുക';

  @override
  String get adminDrawerStreaming => 'സ്ട്രീമിംഗ്';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'ഉപകരണങ്ങൾ';

  @override
  String get adminDrawerActivity => 'പ്രവർത്തനം';

  @override
  String get adminDrawerNetworking => 'നെറ്റ്വർക്കിംഗ്';

  @override
  String get adminDrawerApiKeys => 'API കീകൾ';

  @override
  String get adminDrawerBackups => 'ബാക്കപ്പുകൾ';

  @override
  String get adminDrawerLogs => 'രേഖകൾ';

  @override
  String get adminDrawerScheduledTasks => 'ഷെഡ്യൂൾ ചെയ്ത ജോലികൾ';

  @override
  String get adminDrawerPlugins => 'പ്ലഗിനുകൾ';

  @override
  String get adminDrawerRepositories => 'ശേഖരങ്ങൾ';

  @override
  String get adminDrawerLiveTv => 'ലൈവ് ടി.വി';

  @override
  String get adminExitTooltip => 'അഡ്മിൻ പുറത്തുകടക്കുക';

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
  String get adminEmbyConnect => 'Emby ബന്ധിപ്പിക്കുക';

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
  String get adminTranscodingHwaAdvanced => 'വിപുലമായ';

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
  String get adminExternalIdTypeBook => 'പുസ്തകം';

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
  String get adminImageTypeMenu => 'മെനു';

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
  String get adminMetadataFieldArtists => 'കലാകാരന്മാർ';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'ആൽബം';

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
  String get adminMetadataSectionRatings => 'റേറ്റിംഗുകൾ';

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
  String get adminLiveTvTabRecordings => 'റെക്കോർഡിംഗുകൾ';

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
  String get adminLogLevelNone => 'ഒന്നുമില്ല';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'പരാജയപ്പെട്ടു';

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
  String get adminLogWatch => 'കാണുക';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'അവലോകനം';

  @override
  String get adminGroupLibrary => 'ലൈബ്രറി';

  @override
  String get adminGroupPlayback => 'പ്ലേബാക്ക്';

  @override
  String get adminGroupPeople => 'ആളുകൾ';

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
      'ഡാഷ്‌ബോർഡ് ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminMediaOverview => 'മീഡിയ അവലോകനം';

  @override
  String get adminMediaTotalsError =>
      'സെർവർ മീഡിയ ടോട്ടലുകൾ ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get adminMediaOverviewSubtitle =>
      'ഈ സെർവറിൽ എത്രമാത്രം ഉള്ളടക്കം ഉണ്ടെന്ന് ഒരു പെട്ടെന്നുള്ള വായന.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'പ്ലഗിൻ അപ്‌ഡേറ്റുകൾ ലഭ്യമാണ്: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'പുനരാരംഭിക്കേണ്ട പ്ലഗിനുകൾ: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'ഷെഡ്യൂൾ ചെയ്ത ജോലികൾ പരാജയപ്പെട്ടു: $count';
  }

  @override
  String get analyticsMediaDistribution => 'മീഡിയ വിതരണം';

  @override
  String get analyticsVideoCodecs => 'വീഡിയോ കോഡെക്കുകൾ';

  @override
  String get analyticsAudioCodecs => 'ഓഡിയോ കോഡെക്കുകൾ';

  @override
  String get analyticsContainers => 'കണ്ടെയ്നറുകൾ';

  @override
  String get analyticsTopGenres => 'മുൻനിര വിഭാഗങ്ങൾ';

  @override
  String get analyticsReleaseYears => 'റിലീസ് വർഷങ്ങൾ';

  @override
  String get analyticsContentRatings => 'ഉള്ളടക്ക റേറ്റിംഗുകൾ';

  @override
  String get analyticsRuntimeBuckets => 'റൺടൈം ബക്കറ്റുകൾ';

  @override
  String get analyticsFileFormats => 'ഫയൽ ഫോർമാറ്റുകൾ';

  @override
  String get analyticsNoData => 'ഡാറ്റ ലഭ്യമല്ല.';

  @override
  String get adminServerInfo => 'സെർവർ വിവരം';

  @override
  String get adminRestartPending =>
      'പുനരാരംഭിക്കുന്നത് തീർച്ചപ്പെടുത്തിയിട്ടില്ല';

  @override
  String get adminServerPaths => 'സെർവർ പാതകൾ';

  @override
  String get adminServerActions => 'സെർവർ പ്രവർത്തനങ്ങൾ';

  @override
  String get adminRestartServer => 'സെർവർ പുനരാരംഭിക്കുക';

  @override
  String get adminShutdownServer => 'ഷട്ട്ഡൗൺ സെർവർ';

  @override
  String get adminLibraryScanStarted => 'ലൈബ്രറി സ്കാൻ ആരംഭിച്ചു';

  @override
  String errorGeneric(String error) {
    return 'പിശക്: $error';
  }

  @override
  String get adminServerRebootInProgress => 'സെർവർ റീബൂട്ട് പുരോഗമിക്കുന്നു';

  @override
  String get adminServerRebootMessage =>
      'സെർവർ റീബൂട്ട് പുരോഗതിയിലാണ്, Moonfin പുനരാരംഭിക്കുക';

  @override
  String get adminActiveSessions => 'സജീവ സെഷനുകൾ';

  @override
  String get adminSessionsLoadFailed =>
      'സെഷനുകൾ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminNoActiveSessions => 'സജീവമായ സെഷനുകളൊന്നുമില്ല';

  @override
  String get adminRecentActivity => 'സമീപകാല പ്രവർത്തനം';

  @override
  String get adminNoRecentActivity => 'സമീപകാല പ്രവർത്തനങ്ങളൊന്നുമില്ല';

  @override
  String adminCommandFailed(String error) {
    return 'കമാൻഡ് പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminSendMessage => 'സന്ദേശം അയയ്‌ക്കുക';

  @override
  String get adminMessageTextHint => 'സന്ദേശ വാചകം';

  @override
  String get adminSetVolume => 'വോളിയം സജ്ജമാക്കുക';

  @override
  String get sessionPrev => 'മുൻ';

  @override
  String get sessionRewind => 'റിവൈൻഡ് ചെയ്യുക';

  @override
  String get sessionForward => 'മുന്നോട്ട്';

  @override
  String get sessionNext => 'അടുത്തത്';

  @override
  String get sessionVolumeDown => 'വാല്യം -';

  @override
  String get sessionVolumeUp => 'വാല്യം +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'ഇപ്പോൾ പ്ലേ ചെയ്യുന്നു';

  @override
  String get volume => 'വോളിയം';

  @override
  String get actions => 'പ്രവർത്തനങ്ങൾ';

  @override
  String get videoCodec => 'വീഡിയോ കോഡെക്';

  @override
  String get audioCodec => 'ഓഡിയോ കോഡെക്';

  @override
  String get hwAccel => 'HW ആക്സൽ';

  @override
  String get completion => 'പൂർത്തീകരണം';

  @override
  String get adminClearDates => 'വ്യക്തമായ തീയതികൾ';

  @override
  String get adminActivitySeverityAll => 'എല്ലാ തീവ്രതകളും';

  @override
  String get adminActivityDateRange => 'തീയതി ശ്രേണി';

  @override
  String adminActivityLoadFailed(String error) {
    return 'പ്രവർത്തന ലോഗ് ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminNoActivityEntries => 'പ്രവർത്തന എൻട്രികളൊന്നുമില്ല';

  @override
  String get adminEditDeviceName => 'ഉപകരണത്തിൻ്റെ പേര് എഡിറ്റ് ചെയ്യുക';

  @override
  String get adminCustomName => 'ഇഷ്ടാനുസൃത നാമം';

  @override
  String get adminDeviceNameUpdated => 'ഉപകരണത്തിൻ്റെ പേര് അപ്ഡേറ്റ് ചെയ്തു';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ഉപകരണം അപ്‌ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminDeleteDevice => 'ഉപകരണം ഇല്ലാതാക്കുക';

  @override
  String get adminDeviceDeleted => 'ഉപകരണം ഇല്ലാതാക്കി';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ഉപകരണം ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\"$name\" ഉപകരണം നീക്കം ചെയ്യണോ? ഉപയോക്താവിന് ഈ ഉപകരണത്തിൽ വീണ്ടും സൈൻ ഇൻ ചെയ്യേണ്ടിവരും.';
  }

  @override
  String get adminDeleteAllDevices => 'എല്ലാ ഉപകരണങ്ങളും ഇല്ലാതാക്കുക';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count ഉപകരണങ്ങൾ നീക്കം ചെയ്യണോ? ബാധിക്കപ്പെട്ട ഉപയോക്താക്കൾക്ക് വീണ്ടും സൈൻ ഇൻ ചെയ്യേണ്ടിവരും. നിങ്ങളുടെ നിലവിലെ ഉപകരണത്തെ ഇത് ബാധിക്കില്ല.';
  }

  @override
  String get adminDevicesDeletedAll => 'ഉപകരണങ്ങൾ നീക്കം ചെയ്തു';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'ചില ഉപകരണങ്ങൾ നീക്കം ചെയ്തു; $count എണ്ണം നീക്കം ചെയ്യാൻ കഴിഞ്ഞില്ല.';
  }

  @override
  String get adminDevicesLoadFailed =>
      'ഉപകരണങ്ങൾ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminSearchDevices => 'ഉപകരണങ്ങൾ തിരയുക';

  @override
  String get adminThisDevice => 'ഈ ഉപകരണം';

  @override
  String get adminEditName => 'പേര് എഡിറ്റ് ചെയ്യുക';

  @override
  String get adminLibrariesLoadFailed =>
      'ലൈബ്രറികൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminNoLibraries => 'ലൈബ്രറികളൊന്നും ക്രമീകരിച്ചിട്ടില്ല';

  @override
  String get adminScanAllLibraries => 'എല്ലാ ലൈബ്രറികളും സ്കാൻ ചെയ്യുക';

  @override
  String get adminAddLibrary => 'ലൈബ്രറി ചേർക്കുക';

  @override
  String adminScanFailed(String error) {
    return 'സ്കാൻ ആരംഭിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminRenameLibrary => 'ലൈബ്രറിയുടെ പേര് മാറ്റുക';

  @override
  String get adminNewName => 'പുതിയ പേര്';

  @override
  String adminLibraryRenamed(String name) {
    return 'ലൈബ്രറി \"$name\" എന്ന് പുനർനാമകരണം ചെയ്തു';
  }

  @override
  String adminRenameFailed(String error) {
    return 'പേരുമാറ്റുന്നത് പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminDeleteLibrary => 'ലൈബ്രറി ഇല്ലാതാക്കുക';

  @override
  String adminLibraryDeleted(String name) {
    return 'ലൈബ്രറി \"$name\" ഇല്ലാതാക്കി';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'ലൈബ്രറി ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'പാത ചേർക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminRemovePath => 'പാത നീക്കം ചെയ്യുക';

  @override
  String adminRemovePathConfirm(String path) {
    return 'ഈ ലൈബ്രറിയിൽ നിന്ന് \"$path\" നീക്കം ചെയ്യണോ?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'പാത നീക്കം ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminLibraryLoadFailed =>
      'ലൈബ്രറി ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminNoMediaPaths => 'മീഡിയ പാതകളൊന്നും കോൺഫിഗർ ചെയ്തിട്ടില്ല';

  @override
  String get adminAddPath => 'പാത ചേർക്കുക';

  @override
  String get adminBrowseFilesystem => 'സെർവർ ഫയൽസിസ്റ്റം ബ്രൗസ് ചെയ്യുക:';

  @override
  String get adminPreferredMetadataLanguage => 'തിരഞ്ഞെടുത്ത മെറ്റാഡാറ്റ ഭാഷ';

  @override
  String get adminMetadataLanguageHint => 'ഉദാ. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'മെറ്റാഡാറ്റ രാജ്യ കോഡ്';

  @override
  String get adminMetadataCountryHint => 'ഉദാ. യുഎസ്, ഡിഇ, എഫ്ആർ';

  @override
  String get adminLibraryTabPaths => 'പാതകൾ';

  @override
  String get adminLibraryTabOptions => 'ഓപ്ഷനുകൾ';

  @override
  String get adminLibraryTabDownloaders => 'ഡൗൺലോഡറുകൾ';

  @override
  String get adminLibMetadataSavers => 'മെറ്റാഡാറ്റ സേവറുകൾ';

  @override
  String get adminLibSubtitleDownloaders => 'സബ്ടൈറ്റിൽ ഡൗൺലോഡറുകൾ';

  @override
  String get adminLibLyricDownloaders => 'വരികൾ ഡൗൺലോഡറുകൾ';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'മെറ്റാഡാറ്റ ഡൗൺലോഡറുകൾ: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'ചിത്ര ഫെച്ചറുകൾ: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'ഈ സെർവർ ഈ ലൈബ്രറി തരത്തിനായി ഡൗൺലോഡറുകളൊന്നും നൽകുന്നില്ല.';

  @override
  String get adminLibrarySectionGeneral => 'പൊതുവായത്';

  @override
  String get adminLibrarySectionMetadata => 'മെറ്റാഡാറ്റ';

  @override
  String get adminLibrarySectionEmbedded => 'എംബഡഡ് വിവരം';

  @override
  String get adminLibrarySectionSubtitles => 'സബ്ടൈറ്റിലുകൾ';

  @override
  String get adminLibrarySectionImages => 'ചിത്രങ്ങൾ';

  @override
  String get adminLibrarySectionSeries => 'പരമ്പരകൾ';

  @override
  String get adminLibrarySectionMusic => 'സംഗീതം';

  @override
  String get adminLibrarySectionMovies => 'സിനിമകൾ';

  @override
  String get adminLibRealtimeMonitor => 'തത്സമയ നിരീക്ഷണം പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ഫയൽ മാറ്റങ്ങൾ കണ്ടെത്തി അവ സ്വയമേവ പ്രോസസ് ചെയ്യുക.';

  @override
  String get adminLibEnablePhotos => 'ഫോട്ടോകൾ പ്രദർശിപ്പിക്കുക';

  @override
  String get adminLibSaveLocalMetadata =>
      'ആർട്ട്‌വർക്ക് മീഡിയ ഫോൾഡറുകളിൽ സംരക്ഷിക്കുക';

  @override
  String get adminLibRefreshInterval => 'സ്വയമേവയുള്ള മെറ്റാഡാറ്റ പുതുക്കൽ';

  @override
  String get adminLibRefreshNever => 'ഒരിക്കലും';

  @override
  String get adminLibDefault => 'ഡിഫോൾട്ട്';

  @override
  String get adminLibDisplayTitle => 'ഡിസ്പ്ലേ';

  @override
  String get adminLibDisplaySection => 'ലൈബ്രറി ഡിസ്പ്ലേ';

  @override
  String get adminLibFolderView =>
      'സാധാരണ മീഡിയ ഫോൾഡറുകൾ കാണിക്കാൻ ഒരു ഫോൾഡർ കാഴ്ച പ്രദർശിപ്പിക്കുക';

  @override
  String get adminLibSpecialsInSeasons =>
      'സ്പെഷ്യലുകൾ അവ സംപ്രേഷണം ചെയ്ത സീസണുകൾക്കുള്ളിൽ പ്രദർശിപ്പിക്കുക';

  @override
  String get adminLibGroupMovies => 'സിനിമകൾ ശേഖരങ്ങളായി ഗ്രൂപ്പ് ചെയ്യുക';

  @override
  String get adminLibGroupShows => 'ഷോകൾ ശേഖരങ്ങളായി ഗ്രൂപ്പ് ചെയ്യുക';

  @override
  String get adminLibExternalSuggestions =>
      'നിർദ്ദേശങ്ങളിൽ ബാഹ്യ ഉള്ളടക്കം കാണിക്കുക';

  @override
  String get adminLibDateAddedSection => 'ചേർത്ത തീയതി സ്വഭാവം';

  @override
  String get adminLibDateAddedLabel => 'ചേർത്ത തീയതി ഇവിടെ നിന്ന് ഉപയോഗിക്കുക';

  @override
  String get adminLibDateAddedImport => 'ലൈബ്രറിയിലേക്ക് സ്കാൻ ചെയ്ത തീയതി';

  @override
  String get adminLibDateAddedFile => 'ഫയൽ സൃഷ്ടിച്ച തീയതി';

  @override
  String get adminLibMetadataTitle => 'മെറ്റാഡാറ്റയും ചിത്രങ്ങളും';

  @override
  String get adminLibMetadataLangSection => 'ഇഷ്ട മെറ്റാഡാറ്റ ഭാഷ';

  @override
  String get adminLibChaptersSection => 'അധ്യായങ്ങൾ';

  @override
  String get adminLibDummyChapterDuration =>
      'ഡമ്മി അധ്യായ ദൈർഘ്യം (സെക്കൻഡുകൾ)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'അധ്യായങ്ങളില്ലാത്ത മീഡിയയ്ക്കായി സൃഷ്ടിക്കുന്ന അധ്യായങ്ങളുടെ ദൈർഘ്യം. പ്രവർത്തനരഹിതമാക്കാൻ 0 ആയി സജ്ജമാക്കുക.';

  @override
  String get adminLibChapterImageResolution => 'അധ്യായ ചിത്ര റെസലൂഷൻ';

  @override
  String get adminLibNfoTitle => 'NFO ക്രമീകരണങ്ങൾ';

  @override
  String get adminLibNfoHelp =>
      'NFO മെറ്റാഡാറ്റ Kodi യുമായും സമാന ക്ലയന്റുകളുമായും അനുയോജ്യമാണ്. ക്രമീകരണങ്ങൾ NFO മെറ്റാഡാറ്റ സംരക്ഷിക്കുന്ന എല്ലാ ലൈബ്രറികൾക്കും ബാധകമാണ്.';

  @override
  String get adminLibKodiUser =>
      'NFO ഫയലുകളിൽ വാച്ച് ഡാറ്റ സംഭരിക്കാനുള്ള ഉപയോക്താവ്';

  @override
  String get adminLibSaveImagePaths =>
      'NFO ഫയലുകൾക്കുള്ളിൽ ചിത്ര പാതകൾ സംരക്ഷിക്കുക';

  @override
  String get adminLibPathSubstitution =>
      'NFO ചിത്ര പാതകൾക്കായി പാത പകരംവയ്ക്കൽ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart ചിത്രങ്ങൾ extrathumbs ഫോൾഡറിലേക്ക് പകർത്തുക';

  @override
  String get adminLibNone => 'ഒന്നുമില്ല';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ദിവസങ്ങൾ';
  }

  @override
  String get adminLibEmbeddedTitles => 'എംബഡഡ് ശീർഷകങ്ങൾ ഉപയോഗിക്കുക';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'എക്സ്ട്രാകൾക്കായി എംബഡഡ് ശീർഷകങ്ങൾ ഉപയോഗിക്കുക';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'എംബഡഡ് എപ്പിസോഡ് വിവരം ഉപയോഗിക്കുക';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'എംബഡഡ് സബ്ടൈറ്റിലുകൾ അനുവദിക്കുക';

  @override
  String get adminLibEmbeddedAllowAll => 'എല്ലാം അനുവദിക്കുക';

  @override
  String get adminLibEmbeddedAllowText => 'ടെക്സ്റ്റ് മാത്രം';

  @override
  String get adminLibEmbeddedAllowImage => 'ചിത്രം മാത്രം';

  @override
  String get adminLibEmbeddedAllowNone => 'ഒന്നുമില്ല';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'എംബഡഡ് സബ്ടൈറ്റിലുകൾ ഉണ്ടെങ്കിൽ ഡൗൺലോഡ് ഒഴിവാക്കുക';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ഓഡിയോ ട്രാക്ക് ഡൗൺലോഡ് ഭാഷയുമായി പൊരുത്തപ്പെടുന്നെങ്കിൽ ഡൗൺലോഡ് ഒഴിവാക്കുക';

  @override
  String get adminLibRequirePerfectMatch =>
      'ഒരു കൃത്യമായ സബ്ടൈറ്റിൽ പൊരുത്തം ആവശ്യമാണ്';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'സബ്ടൈറ്റിലുകൾ മീഡിയ ഫോൾഡറുകളിൽ സംരക്ഷിക്കുക';

  @override
  String get adminLibChapterImageExtraction =>
      'അധ്യായ ചിത്രങ്ങൾ എക്സ്ട്രാക്റ്റ് ചെയ്യുക';

  @override
  String get adminLibChapterImagesDuringScan =>
      'ലൈബ്രറി സ്കാൻ സമയത്ത് അധ്യായ ചിത്രങ്ങൾ എക്സ്ട്രാക്റ്റ് ചെയ്യുക';

  @override
  String get adminLibTrickplayExtraction =>
      'trickplay ചിത്ര എക്സ്ട്രാക്ഷൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminLibTrickplayDuringScan =>
      'ലൈബ്രറി സ്കാൻ സമയത്ത് trickplay ചിത്രങ്ങൾ എക്സ്ട്രാക്റ്റ് ചെയ്യുക';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'trickplay ചിത്രങ്ങൾ മീഡിയ ഫോൾഡറുകളിൽ സംരക്ഷിക്കുക';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'ഒന്നിലധികം ഫോൾഡറുകളിൽ വ്യാപിച്ചുകിടക്കുന്ന പരമ്പരകൾ സ്വയമേവ ലയിപ്പിക്കുക';

  @override
  String get adminLibSeasonZeroName => 'സീസൺ പൂജ്യം ഡിസ്പ്ലേ പേര്';

  @override
  String get adminLibLufsScan =>
      'ഓഡിയോ നോർമലൈസേഷനായി LUFS സ്കാൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminLibPreferNonstandardArtist =>
      'നിലവാരമില്ലാത്ത ആർട്ടിസ്റ്റ് ടാഗ് തിരഞ്ഞെടുക്കുക';

  @override
  String get adminLibAutoAddToCollection =>
      'സിനിമകൾ സ്വയമേവ ശേഖരങ്ങളിലേക്ക് ചേർക്കുക';

  @override
  String get adminLibraryNameRequired => 'ലൈബ്രറിയുടെ പേര് ആവശ്യമാണ്';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'ലൈബ്രറി സൃഷ്ടിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminLibraryName => 'ലൈബ്രറിയുടെ പേര്';

  @override
  String get adminSelectedPaths => 'തിരഞ്ഞെടുത്ത പാതകൾ:';

  @override
  String get adminCreateLibrary => 'ലൈബ്രറി സൃഷ്ടിക്കുക';

  @override
  String get paths => 'പാതകൾ:';

  @override
  String get adminDisableUser => 'ഉപയോക്താവിനെ പ്രവർത്തനരഹിതമാക്കുക';

  @override
  String get adminEnableUser => 'ഉപയോക്താവിനെ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name പ്രവർത്തനരഹിതമാക്കണോ? അവർക്ക് സൈൻ ഇൻ ചെയ്യാൻ കഴിയില്ല.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name പ്രവർത്തനക്ഷമമാക്കണോ? അവർക്ക് വീണ്ടും സൈൻ ഇൻ ചെയ്യാൻ കഴിയും.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'ഉപയോക്താവ് \"$name\" പ്രവർത്തനരഹിതമാക്കി';
  }

  @override
  String adminUserEnabled(String name) {
    return 'ഉപയോക്താവ് \"$name\" പ്രവർത്തനക്ഷമമാക്കി';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ഉപയോക്തൃ നയം അപ്ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminUsersLoadFailed =>
      'ഉപയോക്താക്കളെ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminSearchUsers => 'ഉപയോക്താക്കളെ തിരയുക';

  @override
  String get adminEditUser => 'ഉപയോക്താവിനെ എഡിറ്റ് ചെയ്യുക';

  @override
  String get adminAddUser => 'ഉപയോക്താവിനെ ചേർക്കുക';

  @override
  String adminUserCreateFailed(String error) {
    return 'ഉപയോക്താവിനെ സൃഷ്ടിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminCreateUser => 'ഉപയോക്താവിനെ സൃഷ്ടിക്കുക';

  @override
  String get adminPasswordOptional => 'പാസ്‌വേഡ് (ഓപ്ഷണൽ)';

  @override
  String get adminUsernameRequired => 'ഉപയോക്തൃനാമം ശൂന്യമാക്കാൻ കഴിയില്ല';

  @override
  String adminSaveFailed(String error) {
    return 'സംരക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminPasswordsMismatch => 'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String adminFailed(String error) {
    return 'പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminUserLoadFailed =>
      'ഉപയോക്താവിനെ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminDeleteUser => 'ഉപയോക്താവിനെ ഇല്ലാതാക്കുക';

  @override
  String get admin => 'അഡ്മിൻ';

  @override
  String get adminFullAccessWarning =>
      'അഡ്മിനിസ്ട്രേറ്റർക്ക് സെർവറിലേക്ക് പൂർണ്ണമായ ആക്സസ് ഉണ്ട്. ജാഗ്രതയോടെ നൽകുക.';

  @override
  String get administrator => 'കാര്യനിർവാഹകൻ';

  @override
  String get adminHiddenUser => 'മറഞ്ഞിരിക്കുന്ന ഉപയോക്താവ്';

  @override
  String get adminAllowMediaPlayback => 'മീഡിയ പ്ലേബാക്ക് അനുവദിക്കുക';

  @override
  String get adminAllowAudioTranscoding => 'ഓഡിയോ ട്രാൻസ്കോഡിംഗ് അനുവദിക്കുക';

  @override
  String get adminAllowVideoTranscoding => 'വീഡിയോ ട്രാൻസ്‌കോഡിംഗ് അനുവദിക്കുക';

  @override
  String get adminAllowRemuxing => 'റീമുക്സിംഗ് അനുവദിക്കുക';

  @override
  String get adminForceRemoteTranscoding =>
      'വിദൂര ഉറവിട ട്രാൻസ്‌കോഡിംഗ് നിർബന്ധമാക്കുക';

  @override
  String get adminAllowContentDownloading =>
      'ഉള്ളടക്കം ഡൗൺലോഡ് ചെയ്യാൻ അനുവദിക്കുക';

  @override
  String get adminAllowPublicSharing => 'പൊതു പങ്കിടൽ അനുവദിക്കുക';

  @override
  String get adminAllowRemoteControl =>
      'മറ്റ് ഉപയോക്താക്കളുടെ വിദൂര നിയന്ത്രണം അനുവദിക്കുക';

  @override
  String get adminAllowSharedDeviceControl =>
      'പങ്കിട്ട ഉപകരണ നിയന്ത്രണം അനുവദിക്കുക';

  @override
  String get adminAllowRemoteAccess => 'വിദൂര ആക്സസ് അനുവദിക്കുക';

  @override
  String get adminLeaveEmptyNoLimit => 'പരിധിയില്ലാതെ ശൂന്യമായി വിടുക';

  @override
  String get adminMaxActiveSessions => 'പരമാവധി സജീവമായ സെഷനുകൾ';

  @override
  String get adminAllowLiveTvAccess => 'ലൈവ് ടിവി ആക്‌സസ് അനുവദിക്കുക';

  @override
  String get adminAllowLiveTvManagement =>
      'ലൈവ് ടിവി മാനേജ്‌മെൻ്റ് അനുവദിക്കുക';

  @override
  String get adminAllowCollectionManagement => 'ശേഖരണ മാനേജ്മെൻ്റ് അനുവദിക്കുക';

  @override
  String get adminAllowSubtitleManagement =>
      'സബ്ടൈറ്റിൽ മാനേജ്മെൻ്റ് അനുവദിക്കുക';

  @override
  String get adminAllowLyricManagement => 'ഗാനരചന നിയന്ത്രിക്കാൻ അനുവദിക്കുക';

  @override
  String get adminEnableAllLibraryAccess =>
      'എല്ലാ ലൈബ്രറികളിലേക്കും പ്രവേശനം പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminChangePassword => 'പാസ്വേഡ് മാറ്റുക';

  @override
  String get adminNewPassword => 'പുതിയ പാസ്വേഡ്';

  @override
  String get adminConfirmPassword => 'പാസ്വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get adminSetPassword => 'പാസ്‌വേഡ് സജ്ജമാക്കുക';

  @override
  String get adminResetPassword => 'പാസ്‌വേഡ് പുനഃസജ്ജമാക്കുക';

  @override
  String get adminPasswordReset => 'പാസ്‌വേഡ് റീസെറ്റ്';

  @override
  String get adminPasswordUpdated => 'പാസ്‌വേഡ് അപ്‌ഡേറ്റ് ചെയ്‌തു';

  @override
  String get adminUserSettings => 'ഉപയോക്തൃ ക്രമീകരണങ്ങൾ';

  @override
  String get adminLibraryAccess => 'ലൈബ്രറി പ്രവേശനം';

  @override
  String get adminEnableAllDevices =>
      'എല്ലാ ഉപകരണങ്ങളിലേക്കും ആക്‌സസ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminEnableAllChannels =>
      'എല്ലാ ചാനലുകളിലേക്കും ആക്സസ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminParentalControl => 'പേരന്റൽ കൺട്രോൾ';

  @override
  String get adminMaxParentalRating => 'അനുവദനീയമായ പരമാവധി പേരന്റൽ റേറ്റിംഗ്';

  @override
  String get adminMaxParentalRatingHint =>
      'ഉയർന്ന റേറ്റിംഗുള്ള ഉള്ളടക്കം ഈ ഉപയോക്താവിൽ നിന്ന് മറയ്ക്കപ്പെടും.';

  @override
  String get adminParentalRatingNone => 'ഒന്നുമില്ല';

  @override
  String get adminBlockUnratedItems =>
      'റേറ്റിംഗ് വിവരമില്ലാത്ത അല്ലെങ്കിൽ തിരിച്ചറിയാൻ കഴിയാത്ത ഇനങ്ങൾ തടയുക';

  @override
  String get adminUnratedBook => 'പുസ്തകങ്ങൾ';

  @override
  String get adminUnratedChannelContent => 'ചാനലുകൾ';

  @override
  String get adminUnratedLiveTvChannel => 'ലൈവ് ടിവി';

  @override
  String get adminUnratedMovie => 'സിനിമകൾ';

  @override
  String get adminUnratedMusic => 'സംഗീതം';

  @override
  String get adminUnratedTrailer => 'ട്രെയിലറുകൾ';

  @override
  String get adminUnratedSeries => 'ഷോകൾ';

  @override
  String get adminAccessSchedules => 'ആക്സസ് ഷെഡ്യൂളുകൾ';

  @override
  String get adminAccessSchedulesHint =>
      'ചുവടെയുള്ള ഷെഡ്യൂൾ ചെയ്ത സമയങ്ങളിൽ മാത്രം ആക്സസ് അനുവദിക്കുക. ഷെഡ്യൂൾ സജ്ജീകരിക്കാത്തപ്പോൾ ദിവസം മുഴുവൻ ആക്സസ് അനുവദനീയമാണ്.';

  @override
  String get adminAddSchedule => 'ഷെഡ്യൂൾ ചേർക്കുക';

  @override
  String get adminScheduleDay => 'ദിവസം';

  @override
  String get adminScheduleStart => 'ആരംഭം';

  @override
  String get adminScheduleEnd => 'അവസാനം';

  @override
  String get adminDayEveryday => 'എല്ലാ ദിവസവും';

  @override
  String get adminDayWeekday => 'പ്രവൃത്തിദിവസം';

  @override
  String get adminDayWeekend => 'വാരാന്ത്യം';

  @override
  String get adminDaySunday => 'ഞായർ';

  @override
  String get adminDayMonday => 'തിങ്കൾ';

  @override
  String get adminDayTuesday => 'ചൊവ്വ';

  @override
  String get adminDayWednesday => 'ബുധൻ';

  @override
  String get adminDayThursday => 'വ്യാഴം';

  @override
  String get adminDayFriday => 'വെള്ളി';

  @override
  String get adminDaySaturday => 'ശനി';

  @override
  String get adminAllowedTags => 'അനുവദനീയമായ ടാഗുകൾ';

  @override
  String get adminAllowedTagsHint =>
      'ഈ ടാഗുകളുള്ള ഉള്ളടക്കം മാത്രം കാണിക്കുന്നു. എല്ലാം അനുവദിക്കാൻ ശൂന്യമായി വിടുക.';

  @override
  String get adminBlockedTags => 'തടഞ്ഞ ടാഗുകൾ';

  @override
  String get adminBlockedTagsHint =>
      'ഈ ടാഗുകളുള്ള ഉള്ളടക്കം ഈ ഉപയോക്താവിൽ നിന്ന് മറയ്ക്കപ്പെടും.';

  @override
  String get adminAddTag => 'ടാഗ് ചേർക്കുക';

  @override
  String get adminAuthProvider => 'പ്രാമാണീകരണ ദാതാവ്';

  @override
  String get adminPasswordResetProvider => 'പാസ്‌വേഡ് പുനഃസജ്ജീകരണ ദാതാവ്';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'ലോക്ക്ഔട്ടിന് മുമ്പുള്ള പരമാവധി പരാജയപ്പെട്ട ലോഗിൻ ശ്രമങ്ങൾ';

  @override
  String get adminLoginAttemptsHint =>
      'ഡിഫോൾട്ടിനായി 0 ആയി സജ്ജമാക്കുക, അല്ലെങ്കിൽ ലോക്ക്ഔട്ട് പ്രവർത്തനരഹിതമാക്കാൻ -1.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay ആക്സസ്';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'ഗ്രൂപ്പുകൾ സൃഷ്ടിക്കാനും ചേരാനും അനുവദിക്കുക';

  @override
  String get adminSyncPlayJoin => 'ഗ്രൂപ്പുകളിൽ ചേരാൻ അനുവദിക്കുക';

  @override
  String get adminSyncPlayNone => 'ആക്സസ് ഇല്ല';

  @override
  String get adminContentDeletionFolders =>
      'ഇവിടെ നിന്ന് ഉള്ളടക്കം ഇല്ലാതാക്കാൻ അനുവദിക്കുക';

  @override
  String get adminResetPasswordWarning =>
      'ഇത് പാസ്‌വേഡ് നീക്കം ചെയ്യും. പാസ്‌വേഡ് ഇല്ലാതെ തന്നെ ഉപയോക്താവിന് ലോഗിൻ ചെയ്യാൻ സാധിക്കും.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'സെർവർ HTTP തിരികെ നൽകി $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'ഉപയോക്താവ് \"$name\" ഇല്ലാതാക്കി';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ഉപയോക്താവിനെ ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminCreateApiKey => 'API കീ സൃഷ്‌ടിക്കുക';

  @override
  String get adminAppName => 'ആപ്പിൻ്റെ പേര്';

  @override
  String get adminApiKeyCreated => 'API കീ സൃഷ്ടിച്ചു';

  @override
  String get adminApiKeyCreatedNoToken =>
      'കീ സൃഷ്ടിച്ചു. സെർവർ ടോക്കൺ തിരികെ നൽകിയില്ല. സെർവർ API കീകൾ പരിശോധിക്കുക.';

  @override
  String get adminKeyCopied => 'കീ ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'കീ സൃഷ്ടിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'സെർവർ പ്രതികരണത്തിൽ നിന്ന് കീ ടോക്കൺ കാണുന്നില്ല';

  @override
  String get adminRevokeApiKey => 'API കീ അസാധുവാക്കുക';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name എന്നതിനായുള്ള കീ അസാധുവാക്കണോ?';
  }

  @override
  String get adminApiKeyRevoked => 'API കീ അസാധുവാക്കി';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'കീ അസാധുവാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'API കീകൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminApiKeysTitle => 'API കീകൾ';

  @override
  String get adminCreateKey => 'കീ സൃഷ്ടിക്കുക';

  @override
  String get adminNoApiKeys => 'API കീകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminUnknownApp => 'അജ്ഞാത ആപ്പ്';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'ടോക്കൺ: $token\\nസൃഷ്ടിച്ചത്: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'ബാക്കപ്പ് സൃഷ്ടിക്കുക';

  @override
  String get adminBackupDatabase => 'ഡാറ്റാബേസ്';

  @override
  String get adminBackupDatabaseAlways => 'എപ്പോഴും ഉൾപ്പെടുത്തിയത്';

  @override
  String get adminBackupMetadata => 'മെറ്റാഡാറ്റ';

  @override
  String get adminBackupSubtitles => 'സബ്ടൈറ്റിലുകൾ';

  @override
  String get adminBackupTrickplay => 'Trickplay ചിത്രങ്ങൾ';

  @override
  String get adminCreatingBackup => 'ബാക്കപ്പ് സൃഷ്‌ടിക്കുന്നു...';

  @override
  String get adminBackupCreated => 'ബാക്കപ്പ് സൃഷ്‌ടിച്ചു';

  @override
  String adminBackupCreateFailed(String error) {
    return 'ബാക്കപ്പ് സൃഷ്ടിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'സെർവർ പ്രതികരണത്തിൽ ബാക്കപ്പ് പാത്ത് കാണുന്നില്ല';

  @override
  String adminBackupManifest(String name) {
    return 'മാനിഫെസ്റ്റ്: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'മാനിഫെസ്റ്റ് ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminConfirmRestore => 'പുനഃസ്ഥാപിക്കൽ സ്ഥിരീകരിക്കുക';

  @override
  String get adminRestoringBackup => 'ബാക്കപ്പ് പുനഃസ്ഥാപിക്കുന്നു...';

  @override
  String adminRestoreFailed(String error) {
    return 'ബാക്കപ്പ് പുനഃസ്ഥാപിക്കാനായില്ല: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'ബാക്കപ്പുകൾ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminCreateBackup => 'ബാക്കപ്പ് സൃഷ്ടിക്കുക';

  @override
  String get adminNoBackups => 'ബാക്കപ്പുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminViewDetails => 'വിശദാംശങ്ങൾ കാണുക';

  @override
  String get restore => 'പുനഃസ്ഥാപിക്കുക';

  @override
  String get adminLogsLoadFailed =>
      'സെർവർ ലോഗുകൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminNoLogFiles => 'ലോഗ് ഫയലുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminLogCopied => 'ലോഗ് ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി';

  @override
  String get adminSaveLogFile => 'ലോഗ് ഫയൽ സംരക്ഷിക്കുക';

  @override
  String adminSavedTo(String path) {
    return '$path എന്നതിൽ സംരക്ഷിച്ചു';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ഫയൽ സംരക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName ലോഡ് ചെയ്യാനായില്ല';
  }

  @override
  String get adminSearchInLog => 'ലോഗിൽ തിരയുക';

  @override
  String get adminNoMatchingLines => 'പൊരുത്തപ്പെടുന്ന വരികളൊന്നുമില്ല';

  @override
  String adminTasksLoadFailed(String error) {
    return 'ടാസ്‌ക്കുകൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminNoScheduledTasks =>
      'ഷെഡ്യൂൾ ചെയ്ത ജോലികളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminNoTasksMatchFilter =>
      'നിലവിലെ ഫിൽട്ടറുമായി പൊരുത്തപ്പെടുന്ന ടാസ്ക്കുകളൊന്നുമില്ല';

  @override
  String adminTaskStartFailed(String error) {
    return 'ടാസ്ക് ആരംഭിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'ടാസ്ക് നിർത്തുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'ടാസ്‌ക് ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminRunNow => 'ഇപ്പോൾ പ്രവർത്തിപ്പിക്കുക';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ട്രിഗർ നീക്കംചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ട്രിഗർ ചേർക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminLastExecution => 'അവസാന നിർവ്വഹണം';

  @override
  String get adminTriggers => 'ട്രിഗറുകൾ';

  @override
  String get adminAddTrigger => 'ട്രിഗർ ചേർക്കുക';

  @override
  String get adminNoTriggers => 'ട്രിഗറുകളൊന്നും കോൺഫിഗർ ചെയ്തിട്ടില്ല';

  @override
  String get adminTriggerType => 'ട്രിഗർ തരം';

  @override
  String get adminNoLimit => 'പരിധിയില്ല';

  @override
  String adminHours(String hours) {
    return '$hours മണിക്കൂർ(ങ്ങൾ)';
  }

  @override
  String get adminDayOfWeek => 'ആഴ്ചയിലെ ദിവസം';

  @override
  String get adminSearchPlugins => 'പ്ലഗിനുകൾ തിരയുക...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'പ്ലഗിൻ ടോഗിൾ ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminUninstallPlugin => 'പ്ലഗിൻ അൺഇൻസ്റ്റാൾ ചെയ്യുക';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '\"$name\" അൺഇൻസ്റ്റാൾ ചെയ്യണമെന്ന് തീർച്ചയാണോ?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'പ്ലഗിൻ അൺഇൻസ്റ്റാൾ ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'പാക്കേജ് ഇൻസ്റ്റാൾ ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'അപ്‌ഡേറ്റ് ഇൻസ്റ്റാൾ ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'പ്ലഗിനുകൾ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'നിങ്ങളുടെ തിരയലുമായി പൊരുത്തപ്പെടുന്ന പ്ലഗിനുകളൊന്നും ഇല്ല';

  @override
  String get adminNoPluginsInstalled =>
      'പ്ലഗിന്നുകളൊന്നും ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String adminInstallUpdate(String version) {
    return 'അപ്ഡേറ്റ് ഇൻസ്റ്റാൾ ചെയ്യുക (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'കാറ്റലോഗ് ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'നിങ്ങളുടെ തിരയലുമായി പൊരുത്തപ്പെടുന്ന പാക്കേജുകളൊന്നുമില്ല';

  @override
  String get adminNoPackagesAvailable => 'പാക്കേജുകളൊന്നും ലഭ്യമല്ല';

  @override
  String get adminExperimentalIntegration => 'പരീക്ഷണാത്മക ഏകീകരണം';

  @override
  String get adminExperimentalWarning =>
      'പ്ലഗിൻ ക്രമീകരണങ്ങളുടെ ഏകീകരണം ഇപ്പോഴും പരീക്ഷണാത്മകമാണ്. ചില ക്രമീകരണ പേജുകൾ ശരിയായി റെൻഡർ ചെയ്തേക്കില്ല.';

  @override
  String get continueAction => 'തുടരുക';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'സെർവർ പുനരാരംഭിച്ചതിന് ശേഷം \"$name\" നീക്കം ചെയ്യപ്പെടും';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'അൺഇൻസ്റ്റാൾ ചെയ്യാനായില്ല: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" v$version എന്നതിലേക്ക് അപ്ഡേറ്റ് ചെയ്യുന്നു...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'പ്ലഗിൻ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminPluginNotFound => 'പ്ലഗിൻ കണ്ടെത്തിയില്ല';

  @override
  String adminPluginVersion(String version) {
    return 'പതിപ്പ് $version';
  }

  @override
  String get adminEnablePlugin => 'പ്ലഗിൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPluginSettingsPage => 'പ്ലഗിൻ ക്രമീകരണ പേജ്';

  @override
  String get adminRevisionHistory => 'റിവിഷൻ ചരിത്രം';

  @override
  String get adminNoChangelog => 'ചേഞ്ച്ലോഗ് ലഭ്യമല്ല.';

  @override
  String get adminRemoveRepository => 'റിപ്പോസിറ്ററി നീക്കം ചെയ്യുക';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '\"$name\" നീക്കം ചെയ്യണമെന്ന് തീർച്ചയാണോ?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'ശേഖരണങ്ങൾ സംരക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'ശേഖരണങ്ങൾ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminRepositoryNameHint => 'ഉദാ. Jellyfin സ്ഥിരതയുള്ള';

  @override
  String get adminRepositoryUrl => 'റിപ്പോസിറ്ററി URL';

  @override
  String get adminAddEntry => 'എൻട്രി ചേർക്കുക';

  @override
  String get adminInvalidUrl => 'അസാധുവായ URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'പ്ലഗിൻ ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യാൻ കഴിയുന്നില്ല: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri തുറക്കാൻ കഴിഞ്ഞില്ല';
  }

  @override
  String get adminOpenInBrowser => 'ബ്രൗസറിൽ തുറക്കുക';

  @override
  String get adminOpenExternally => 'ബാഹ്യമായി തുറക്കുക';

  @override
  String get adminGeneralSettings => 'പൊതുവായ ക്രമീകരണങ്ങൾ';

  @override
  String get adminServerName => 'സെർവറിൻ്റെ പേര്';

  @override
  String get adminPreferredMetadataCountry => 'തിരഞ്ഞെടുത്ത മെറ്റാഡാറ്റ രാജ്യം';

  @override
  String get adminCachePath => 'കാഷെ പാത';

  @override
  String get adminMetadataPath => 'മെറ്റാഡാറ്റ പാത';

  @override
  String get adminLibraryScanConcurrency => 'ലൈബ്രറി സ്കാൻ കൺകറൻസി';

  @override
  String get adminParallelImageEncodingLimit => 'സമാന്തര ഇമേജ് എൻകോഡിംഗ് പരിധി';

  @override
  String get adminSlowResponseThreshold =>
      'മന്ദഗതിയിലുള്ള പ്രതികരണ പരിധി (മിസെ)';

  @override
  String get adminBrandingLoadFailed =>
      'ബ്രാൻഡിംഗ് ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminLoginDisclaimer => 'ലോഗിൻ നിരാകരണം';

  @override
  String get adminLoginDisclaimerHint =>
      'ലോഗിൻ ഫോമിന് താഴെ പ്രദർശിപ്പിച്ചിരിക്കുന്ന HTML';

  @override
  String get adminCustomCss => 'ഇഷ്ടാനുസൃത CSS';

  @override
  String get adminCustomCssHint =>
      'ഇഷ്‌ടാനുസൃത CSS വെബ് ഇൻ്റർഫേസിലേക്ക് പ്രയോഗിച്ചു';

  @override
  String get adminEnableSplashScreen => 'സ്പ്ലാഷ് സ്ക്രീൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminStreamingLoadFailed =>
      'സ്ട്രീമിംഗ് ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminStreamingDescription =>
      'റിമോട്ട് കണക്ഷനുകൾക്കായി ആഗോള സ്ട്രീമിംഗ് ബിറ്റ്റേറ്റ് പരിധികൾ സജ്ജമാക്കുക.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'റിമോട്ട് ക്ലയൻ്റ് ബിറ്റ്റേറ്റ് പരിധി (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'അൺലിമിറ്റഡ് എന്നതിന് ശൂന്യമോ 0യോ ഇടുക';

  @override
  String get adminPlaybackLoadFailed =>
      'പ്ലേബാക്ക് ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminHardwareAcceleration => 'ഹാർഡ്‌വെയർ ത്വരണം';

  @override
  String get adminVaapiDevice => 'VA-API ഉപകരണം';

  @override
  String get adminEnableHardwareEncoding =>
      'ഹാർഡ്‌വെയർ എൻകോഡിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminEnableHardwareDecoding =>
      'ഇതിനായി ഹാർഡ്‌വെയർ ഡീകോഡിംഗ് പ്രവർത്തനക്ഷമമാക്കുക:';

  @override
  String get adminEncodingThreads => 'എൻകോഡിംഗ് ത്രെഡുകൾ';

  @override
  String get adminAutomatic => '0 = ഓട്ടോമാറ്റിക്';

  @override
  String get adminTranscodingTempPath => 'ട്രാൻസ്കോഡിംഗ് ടെമ്പ് പാത്ത്';

  @override
  String get adminEnableFallbackFont => 'ഫോൾബാക്ക് ഫോണ്ട് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminFallbackFontPath => 'ഫോൾബാക്ക് ഫോണ്ട് പാത്ത്';

  @override
  String get adminAllowSegmentDeletion =>
      'സെഗ്‌മെൻ്റ് ഇല്ലാതാക്കാൻ അനുവദിക്കുക';

  @override
  String get adminSegmentKeepSeconds => 'സെഗ്മെൻ്റ് സൂക്ഷിക്കുക (സെക്കൻഡ്)';

  @override
  String get adminThrottleBuffering => 'ത്രോട്ടിൽ ബഫറിംഗ്';

  @override
  String get adminTrickplayLoadFailed =>
      'trickplay ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get adminEnableHardwareAcceleration =>
      'ഹാർഡ്‌വെയർ ആക്സിലറേഷൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminEnableKeyFrameExtraction =>
      'കീ ഫ്രെയിം മാത്രം എക്സ്ട്രാക്ഷൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminKeyFrameSubtitle => 'വേഗതയേറിയതും എന്നാൽ കുറഞ്ഞ കൃത്യതയും';

  @override
  String get adminScanBehavior => 'പെരുമാറ്റം സ്കാൻ ചെയ്യുക';

  @override
  String get adminProcessPriority => 'പ്രോസസ്സ് മുൻഗണന';

  @override
  String get adminImageSettings => 'ഇമേജ് ക്രമീകരണങ്ങൾ';

  @override
  String get adminIntervalMs => 'ഇടവേള (മിസെ)';

  @override
  String get adminCaptureFrameSubtitle => 'എത്ര തവണ ഫ്രെയിമുകൾ പിടിച്ചെടുക്കണം';

  @override
  String get adminWidthResolutions => 'വീതി റെസലൂഷനുകൾ';

  @override
  String get adminTileWidth => 'ടൈൽ വീതി';

  @override
  String get adminTileHeight => 'ടൈൽ ഉയരം';

  @override
  String get adminQualitySubtitle =>
      'താഴ്ന്ന മൂല്യങ്ങൾ = മികച്ച നിലവാരം, വലിയ ഫയലുകൾ';

  @override
  String get adminProcessThreads => 'ത്രെഡുകൾ പ്രോസസ്സ് ചെയ്യുക';

  @override
  String get adminResumeLoadFailed =>
      'റെസ്യൂമെ ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminResumeDescription =>
      'ഉള്ളടക്കം ഭാഗികമായി പ്ലേ ചെയ്തതോ പൂർണ്ണമായി പ്ലേ ചെയ്തതോ ആയി അടയാളപ്പെടുത്തുമ്പോൾ കോൺഫിഗർ ചെയ്യുക.';

  @override
  String get adminMinResumePercentage => 'ഏറ്റവും കുറഞ്ഞ റെസ്യൂമെ ശതമാനം';

  @override
  String get adminMinResumeSubtitle =>
      'പുരോഗതി സംരക്ഷിക്കാൻ ഈ ശതമാനം കഴിഞ്ഞുള്ള ഉള്ളടക്കം പ്ലേ ചെയ്യണം';

  @override
  String get adminMaxResumePercentage => 'പരമാവധി റെസ്യൂമെ ശതമാനം';

  @override
  String get adminMaxResumeSubtitle =>
      'ഈ ശതമാനത്തിന് ശേഷം ഉള്ളടക്കം പൂർണ്ണമായി പ്ലേ ചെയ്തതായി കണക്കാക്കുന്നു';

  @override
  String get adminMinResumeDuration =>
      'ഏറ്റവും കുറഞ്ഞ പുനരാരംഭിക്കൽ ദൈർഘ്യം (സെക്കൻഡ്)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'ഇതിലും ചെറിയ ഇനങ്ങൾ പുനരാരംഭിക്കാനാവില്ല';

  @override
  String get adminMinAudiobookResume =>
      'ഏറ്റവും കുറഞ്ഞ ഓഡിയോബുക്ക് റെസ്യൂമെ ശതമാനം';

  @override
  String get adminMaxAudiobookResume => 'പരമാവധി ഓഡിയോബുക്ക് റെസ്യൂമെ ശതമാനം';

  @override
  String get adminNetworkingLoadFailed =>
      'നെറ്റ്‌വർക്കിംഗ് ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminNetworkingWarning =>
      'നെറ്റ്‌വർക്കിംഗ് ക്രമീകരണങ്ങളിലെ മാറ്റങ്ങൾക്ക് സെർവർ പുനരാരംഭിക്കേണ്ടതുണ്ട്.';

  @override
  String get adminEnableRemoteAccess => 'വിദൂര ആക്സസ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get ports => 'തുറമുഖങ്ങൾ';

  @override
  String get adminHttpPort => 'HTTP പോർട്ട്';

  @override
  String get adminHttpsPort => 'HTTPS പോർട്ട്';

  @override
  String get adminPublicHttpsPort => 'പൊതു HTTPS പോർട്ട്';

  @override
  String get adminBaseUrl => 'അടിസ്ഥാന URL';

  @override
  String get adminBaseUrlHint => 'ഉദാ. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminLocalNetwork => 'പ്രാദേശിക നെറ്റ്‌വർക്ക്';

  @override
  String get adminLocalNetworkAddresses => 'പ്രാദേശിക നെറ്റ്‌വർക്ക് വിലാസങ്ങൾ';

  @override
  String get adminKnownProxies => 'അറിയപ്പെടുന്ന പ്രോക്സികൾ';

  @override
  String get adminRemoteIpFilter => 'വിദൂര ഐപി ഫിൽട്ടർ';

  @override
  String get adminRemoteIpFilterEntries => 'വിദൂര ഐപി ഫിൽട്ടർ';

  @override
  String get adminCertificatePath => 'സർട്ടിഫിക്കറ്റ് പാത';

  @override
  String get whitelist => 'വൈറ്റ്‌ലിസ്റ്റ്';

  @override
  String get blacklist => 'കരിമ്പട്ടിക';

  @override
  String get notSet => 'സജ്ജമാക്കിയിട്ടില്ല';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'മെറ്റാഡാറ്റ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminRefreshMetadata => 'മെറ്റാഡാറ്റ പുതുക്കുക';

  @override
  String get recursive => 'ആവർത്തിച്ചുള്ള';

  @override
  String get adminReplaceAllMetadata =>
      'എല്ലാ മെറ്റാഡാറ്റയും മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get adminMetadataRefreshRequested =>
      'മെറ്റാഡാറ്റ പുതുക്കാൻ അഭ്യർത്ഥിച്ചു';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'മെറ്റാഡാറ്റ പുതുക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminNoRemoteMatches => 'വിദൂര പൊരുത്തങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminRemoteResults => 'റിമോട്ട് ഫലങ്ങൾ';

  @override
  String get adminRemoteMetadataApplied => 'റിമോട്ട് മെറ്റാഡാറ്റ പ്രയോഗിച്ചു';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'വിദൂര തിരയൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminUpdateContentType => 'ഉള്ളടക്ക തരം അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get adminContentType => 'ഉള്ളടക്ക തരം';

  @override
  String get adminContentTypeUpdated => 'ഉള്ളടക്ക തരം അപ്ഡേറ്റ് ചെയ്തു';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'ഉള്ളടക്ക തരം അപ്‌ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'മെറ്റാഡാറ്റ എഡിറ്റർ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get adminNoPeopleEntries => 'ആളുകളുടെ എൻട്രികളൊന്നുമില്ല';

  @override
  String get adminNoExternalIds => 'ബാഹ്യ ഐഡികളൊന്നും ലഭ്യമല്ല';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType ചിത്രം അപ്ഡേറ്റ് ചെയ്തു';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'ചിത്രം ഡൗൺലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'പിന്തുണയ്ക്കാത്ത ചിത്ര ഫോർമാറ്റ്';

  @override
  String get adminImageReadFailed =>
      'തിരഞ്ഞെടുത്ത ചിത്രം വായിക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType ചിത്രം അപ്‌ലോഡ് ചെയ്‌തു';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'ചിത്രം അപ്‌ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType ചിത്രം ഇല്ലാതാക്കുക';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType ചിത്രം ഇല്ലാതാക്കി';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'ചിത്രം ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminAllProviders => 'എല്ലാ ദാതാക്കളും';

  @override
  String get adminNoRemoteImages => 'വിദൂര ചിത്രങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'ട്യൂണർ കണ്ടെത്തൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U ട്യൂണർ';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ഫയൽ അല്ലെങ്കിൽ URL';

  @override
  String get adminTunerIpAddress => 'ട്യൂണർ IP വിലാസം';

  @override
  String get adminTunerFriendlyName => 'ഡിസ്പ്ലേ പേര്';

  @override
  String get adminTunerUserAgent => 'യൂസർ ഏജന്റ്';

  @override
  String get adminTunerCount => 'ഒരേസമയമുള്ള കണക്ഷൻ പരിധി';

  @override
  String get adminTunerCountHelp =>
      'ട്യൂണർ ഒരേസമയം അനുവദിക്കുന്ന പരമാവധി സ്ട്രീമുകളുടെ എണ്ണം. അൺലിമിറ്റഡിന് 0 ആയി സജ്ജമാക്കുക.';

  @override
  String get adminTunerFallbackBitrate =>
      'ഫോൾബാക്ക് പരമാവധി സ്ട്രീമിംഗ് ബിറ്റ്റേറ്റ്';

  @override
  String get adminTunerImportFavoritesOnly =>
      'പ്രിയപ്പെട്ട ചാനലുകൾ മാത്രം ഇറക്കുമതി ചെയ്യുക';

  @override
  String get adminTunerAllowHwTranscoding =>
      'ഹാർഡ്‌വെയർ ട്രാൻസ്കോഡിംഗ് അനുവദിക്കുക';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 ട്രാൻസ്കോഡിംഗ് കണ്ടെയ്നർ അനുവദിക്കുക';

  @override
  String get adminTunerAllowStreamSharing => 'സ്ട്രീം പങ്കിടൽ അനുവദിക്കുക';

  @override
  String get adminTunerEnableStreamLooping =>
      'സ്ട്രീം ലൂപ്പിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminTunerIgnoreDts => 'DTS അവഗണിക്കുക';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'നേറ്റീവ് ഫ്രെയിം റേറ്റിൽ ഇൻപുട്ട് വായിക്കുക';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ഫയൽ അല്ലെങ്കിൽ URL';

  @override
  String get adminXmltvMoviePrefix => 'സിനിമ പ്രിഫിക്സ്';

  @override
  String get adminXmltvMovieCategories => 'സിനിമ വിഭാഗങ്ങൾ';

  @override
  String get adminXmltvCategoriesHelp =>
      'ഒന്നിലധികം വിഭാഗങ്ങൾ ഒരു ലംബ ബാർ ഉപയോഗിച്ച് വേർതിരിക്കുക.';

  @override
  String get adminXmltvKidsCategories => 'കുട്ടികളുടെ വിഭാഗങ്ങൾ';

  @override
  String get adminXmltvNewsCategories => 'വാർത്ത വിഭാഗങ്ങൾ';

  @override
  String get adminXmltvSportsCategories => 'കായിക വിഭാഗങ്ങൾ';

  @override
  String get adminSdUsername => 'ഉപയോക്തൃനാമം';

  @override
  String get adminSdPassword => 'പാസ്‌വേഡ്';

  @override
  String get adminSdCountry => 'രാജ്യം';

  @override
  String get adminSdCountrySelect => 'ഒരു രാജ്യം തിരഞ്ഞെടുക്കുക';

  @override
  String get adminSdPostalCode => 'പോസ്റ്റൽ കോഡ്';

  @override
  String get adminEnableAllTuners => 'എല്ലാ ട്യൂണറുകളും പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ട്യൂണർ നീക്കം ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'ദാതാവിനെ നീക്കം ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'സീരീസ് റെക്കോർഡിംഗ് പാത';

  @override
  String get adminMovieRecordingPath => 'സിനിമ റെക്കോർഡിംഗ് പാത';

  @override
  String get adminGuideDaysAuto => 'ഓട്ടോമാറ്റിക്';

  @override
  String get adminRecordingPostProcessor =>
      'പോസ്റ്റ്-പ്രോസസിംഗ് ആപ്ലിക്കേഷൻ പാത';

  @override
  String get adminRecordingPostProcessorArgs =>
      'പോസ്റ്റ്-പ്രോസസർ ആർഗ്യുമെന്റുകൾ';

  @override
  String get adminSaveRecordingNfo =>
      'റെക്കോർഡിംഗ് NFO മെറ്റാഡാറ്റ സംരക്ഷിക്കുക';

  @override
  String get adminSaveRecordingImages => 'റെക്കോർഡിംഗ് ചിത്രങ്ങൾ സംരക്ഷിക്കുക';

  @override
  String get adminLiveTvSectionPaths => 'റെക്കോർഡിംഗ് പാതകൾ';

  @override
  String get adminLiveTvSectionPostProcessing => 'പോസ്റ്റ്-പ്രോസസിംഗ്';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'ക്രമീകരണങ്ങൾ സംരക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'തത്സമയ ടിവി അഡ്മിനിസ്ട്രേഷൻ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get adminTunerDevices => 'ട്യൂണർ ഉപകരണങ്ങൾ';

  @override
  String get adminNoTunerHosts =>
      'ട്യൂണർ ഹോസ്റ്റുകളൊന്നും കോൺഫിഗർ ചെയ്തിട്ടില്ല';

  @override
  String get adminGuideProviders => 'ഗൈഡ് ദാതാക്കൾ';

  @override
  String get adminGuideRefreshStarted => 'ഗൈഡ് ഡാറ്റ പുതുക്കൽ ആരംഭിച്ചു';

  @override
  String get adminGuideRefreshUnavailable =>
      'ഈ സെർവറിൽ ഗൈഡ് പുതുക്കൽ ടാസ്ക് ലഭ്യമല്ല.';

  @override
  String get adminNoListingProviders =>
      'ലിസ്റ്റിംഗ് ദാതാക്കളൊന്നും കോൺഫിഗർ ചെയ്തിട്ടില്ല';

  @override
  String get adminSettingsSaved => 'ക്രമീകരണങ്ങൾ സംരക്ഷിച്ചു';

  @override
  String get adminBackupsNotAvailable => 'ഈ സെർവർ ബിൽഡിൽ ബാക്കപ്പുകൾ ലഭ്യമല്ല.';

  @override
  String get adminRestoreWarning1 =>
      'പുനഃസ്ഥാപിക്കുന്നത് നിലവിലുള്ള എല്ലാ സെർവർ ഡാറ്റയും ബാക്കപ്പ് ഡാറ്റ ഉപയോഗിച്ച് മാറ്റിസ്ഥാപിക്കും.';

  @override
  String get adminRestoreWarning2 =>
      'നിലവിലെ സെർവർ ക്രമീകരണങ്ങൾ, ഉപയോക്താക്കൾ, ലൈബ്രറി ഡാറ്റ എന്നിവ തിരുത്തിയെഴുതപ്പെടും.';

  @override
  String get adminRestoreWarning3 =>
      'പുനഃസ്ഥാപിച്ചതിന് ശേഷം സെർവർ പുനരാരംഭിക്കും.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name ഇപ്പോൾ ബാക്കപ്പ് പുനഃസ്ഥാപിക്കണോ?';
  }

  @override
  String get adminBackupsTitle => 'ബാക്കപ്പുകൾ';

  @override
  String get adminUnknownDate => 'അജ്ഞാത തീയതി';

  @override
  String get adminUnnamedBackup => 'പേരിടാത്ത ബാക്കപ്പ്';

  @override
  String get adminApply => 'പ്രയോഗിക്കുക';

  @override
  String get adminLogsTitle => 'സെർവർ ലോഗുകൾ';

  @override
  String get adminLogsNewestFirst => 'ഏറ്റവും പുതിയത് ആദ്യം';

  @override
  String get adminLogsOldestFirst => 'ഏറ്റവും പഴയ ആദ്യ';

  @override
  String get adminLogsJustNow => 'ഇപ്പോള്';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m മുമ്പ്';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h മുമ്പ്';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d മുമ്പ്';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName ലോഡ് ചെയ്യാനായില്ല';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count പൊരുത്തങ്ങൾ';
  }

  @override
  String get adminLogViewerNoMatches => 'പൊരുത്തപ്പെടുന്ന വരികളൊന്നുമില്ല';

  @override
  String get adminMetadataEditorTitle => 'മെറ്റാഡാറ്റ എഡിറ്റർ';

  @override
  String get adminMetadataIdentify => 'തിരിച്ചറിയുക';

  @override
  String get adminMetadataType => 'ടൈപ്പ് ചെയ്യുക';

  @override
  String get adminMetadataDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get adminMetadataExternalIds => 'ബാഹ്യ ഐഡികൾ';

  @override
  String get adminMetadataImages => 'ചിത്രങ്ങൾ';

  @override
  String get adminMetadataFieldTitle => 'ശീർഷകം';

  @override
  String get adminMetadataFieldSortTitle => 'ശീർഷകം അടുക്കുക';

  @override
  String get adminMetadataFieldOriginalTitle => 'യഥാർത്ഥ തലക്കെട്ട്';

  @override
  String get adminMetadataFieldPremiereDate => 'പ്രീമിയർ തീയതി (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'അവസാന തീയതി (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'ഉൽപ്പാദന വർഷം';

  @override
  String get adminMetadataFieldOfficialRating => 'ഔദ്യോഗിക റേറ്റിംഗ്';

  @override
  String get adminMetadataFieldCommunityRating => 'കമ്മ്യൂണിറ്റി റേറ്റിംഗ്';

  @override
  String get adminMetadataFieldCriticRating => 'നിരൂപക റേറ്റിംഗ്';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'ടാഗ്‌ലൈൻ';

  @override
  String get adminMetadataFieldOverview => 'അവലോകനം';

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
  String get adminMetadataDisplayOrderTv => 'ടി.വി';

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
  String get adminMetadataPersonKindAuthor => 'രചയിതാവ്';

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
  String get adminMetadataLockFieldName => 'പേര്';

  @override
  String get adminMetadataLockFieldOverview => 'അവലോകനം';

  @override
  String get adminMetadataLockFieldGenres => 'വിഭാഗങ്ങൾ';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'ആളുകൾ';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'പ്രവർത്തനസമയം';

  @override
  String get adminMetadataLockFieldStudios => 'സ്റ്റുഡിയോകൾ';

  @override
  String get adminMetadataLockFieldTags => 'ടാഗുകൾ';

  @override
  String get adminMetadataGenres => 'വിഭാഗങ്ങൾ';

  @override
  String get adminMetadataTags => 'ടാഗുകൾ';

  @override
  String get adminMetadataStudios => 'സ്റ്റുഡിയോകൾ';

  @override
  String get adminMetadataPeople => 'ആളുകൾ';

  @override
  String get adminMetadataAddGenre => 'തരം ചേർക്കുക';

  @override
  String get adminMetadataAddTag => 'ടാഗ് ചേർക്കുക';

  @override
  String get adminMetadataAddStudio => 'സ്റ്റുഡിയോ ചേർക്കുക';

  @override
  String get adminMetadataAddPerson => 'വ്യക്തിയെ ചേർക്കുക';

  @override
  String get adminMetadataEditPerson => 'വ്യക്തിയെ എഡിറ്റ് ചെയ്യുക';

  @override
  String get adminMetadataRole => 'പങ്ക്';

  @override
  String get adminMetadataImagePrimary => 'പ്രാഥമികം';

  @override
  String get adminMetadataImageBackdrop => 'പശ്ചാത്തലം';

  @override
  String get adminMetadataImageLogo => 'ലോഗോ';

  @override
  String get adminMetadataImageBanner => 'ബാനർ';

  @override
  String get adminMetadataImageThumb => 'തള്ളവിരൽ';

  @override
  String get adminMetadataProvider => 'ദാതാവ്';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType ചിത്രം അപ്ഡേറ്റ് ചെയ്തു';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType ചിത്രം അപ്‌ലോഡ് ചെയ്‌തു';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType ചിത്രം ഇല്ലാതാക്കി';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'ചിത്രം ഡൗൺലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'തിരഞ്ഞെടുത്ത ചിത്രം വായിക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'ചിത്രം അപ്‌ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType ചിത്രം ഇല്ലാതാക്കുക';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'ഇത് ഇനത്തിൽ നിന്ന് നിലവിലെ ചിത്രം നീക്കംചെയ്യുന്നു.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'ചിത്രം ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType ചിത്രം തിരഞ്ഞെടുക്കുക';
  }

  @override
  String get adminMetadataUpload => 'അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get adminMetadataUpdate => 'അപ്ഡേറ്റ്';

  @override
  String get adminMetadataRemoteImage => 'വിദൂര ചിത്രം';

  @override
  String get adminPluginsInstalled => 'ഇൻസ്റ്റാൾ ചെയ്തു';

  @override
  String get adminPluginsCatalog => 'കാറ്റലോഗ്';

  @override
  String get adminPluginsActive => 'സജീവമാണ്';

  @override
  String get adminPluginsRestart => 'പുനരാരംഭിക്കുക';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'നിങ്ങളുടെ തിരയലുമായി പൊരുത്തപ്പെടുന്ന പ്ലഗിനുകളൊന്നും ഇല്ല';

  @override
  String get adminPluginsNoneInstalled =>
      'പ്ലഗിന്നുകളൊന്നും ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'അപ്‌ഡേറ്റ് ലഭ്യമാണ്: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'അപ്ഡേറ്റ് ലഭ്യമാണ്';

  @override
  String get adminPluginsPendingRemoval =>
      'പുനരാരംഭിച്ചതിന് ശേഷം നീക്കം ചെയ്യപ്പെടാതെ കിടക്കുന്നു';

  @override
  String get adminPluginsChangesPending => 'പുനരാരംഭിക്കാത്ത മാറ്റങ്ങൾ';

  @override
  String get adminPluginsEnable => 'പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPluginsDisable => 'പ്രവർത്തനരഹിതമാക്കുക';

  @override
  String get adminPluginsInstallUpdate => 'അപ്ഡേറ്റ് ഇൻസ്റ്റാൾ ചെയ്യുക';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'അപ്ഡേറ്റ് ഇൻസ്റ്റാൾ ചെയ്യുക (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'നിങ്ങളുടെ തിരയലുമായി പൊരുത്തപ്പെടുന്ന പാക്കേജുകളൊന്നുമില്ല';

  @override
  String get adminPluginsCatalogEmpty => 'പാക്കേജുകളൊന്നും ലഭ്യമല്ല';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ഇൻസ്റ്റാൾ ചെയ്യുന്നു...';
  }

  @override
  String get adminPluginDetailExperimental => 'പരീക്ഷണാത്മക ഏകീകരണം';

  @override
  String get adminPluginDetailExperimentalContent =>
      'പ്ലഗിൻ ക്രമീകരണങ്ങളുടെ ഏകീകരണം ഇപ്പോഴും പരീക്ഷണാത്മകമാണ്. ചില ഫീൽഡുകളോ ലേഔട്ടുകളോ ഇതുവരെ ശരിയായി റെൻഡർ ചെയ്തേക്കില്ല.';

  @override
  String get adminPluginDetailToggle404 =>
      'പ്ലഗിൻ ടോഗിൾ ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു. സെർവറിന് ഈ പ്ലഗിൻ പതിപ്പ് കണ്ടെത്താൻ കഴിഞ്ഞില്ല. പ്ലഗിനുകൾ പുതുക്കാൻ ശ്രമിക്കുക, തുടർന്ന് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get adminPluginDetailToggleDioError =>
      'പ്ലഗിൻ ടോഗിൾ ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു. വിശദാംശങ്ങൾക്ക് ദയവായി സെർവർ ലോഗുകൾ പരിശോധിക്കുക.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name ക്രമീകരണങ്ങൾ';
  }

  @override
  String get adminPluginDetailDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get adminPluginDetailDeveloper => 'ഡെവലപ്പർ';

  @override
  String get adminPluginDetailRepository => 'ശേഖരം';

  @override
  String get adminPluginDetailBundled => 'ബണ്ടിൽ';

  @override
  String get adminPluginDetailEnablePlugin => 'പ്ലഗിൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPluginDetailRestartRequired =>
      'മാറ്റങ്ങൾ പ്രാബല്യത്തിൽ വരുന്നതിന് ഒരു സെർവർ പുനരാരംഭിക്കേണ്ടതുണ്ട്.';

  @override
  String get adminPluginDetailRemovalPending =>
      'സെർവർ പുനരാരംഭിച്ചതിന് ശേഷം ഈ പ്ലഗിൻ നീക്കം ചെയ്യപ്പെടും.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'ഈ പ്ലഗിൻ തകരാറിലായതിനാൽ ശരിയായി പ്രവർത്തിച്ചേക്കില്ല.';

  @override
  String get adminPluginDetailNotSupported =>
      'ഈ പ്ലഗിൻ നിലവിലെ സെർവർ പതിപ്പ് പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get adminPluginDetailSuperseded =>
      'ഈ പ്ലഗിൻ ഒരു പുതിയ പതിപ്പ് അസാധുവാക്കിയിരിക്കുന്നു.';

  @override
  String adminReposLoadFailed(String error) {
    return 'ശേഖരണങ്ങൾ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminReposRemoveTitle => 'റിപ്പോസിറ്ററി നീക്കം ചെയ്യുക';

  @override
  String adminReposRemoveConfirm(String name) {
    return '\"$name\" നീക്കം ചെയ്യണമെന്ന് തീർച്ചയാണോ?';
  }

  @override
  String get adminReposRemove => 'നീക്കം ചെയ്യുക';

  @override
  String adminReposSaveFailed(String error) {
    return 'ശേഖരണങ്ങൾ സംരക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminReposEmpty => 'റിപ്പോസിറ്ററികളൊന്നും ക്രമീകരിച്ചിട്ടില്ല';

  @override
  String get adminReposEmptySubtitle =>
      'ലഭ്യമായ പ്ലഗിനുകൾ ബ്രൗസ് ചെയ്യാൻ ഒരു ശേഖരം ചേർക്കുക';

  @override
  String get adminReposUnnamed => '(പേരില്ല)';

  @override
  String get adminReposEditTitle => 'ശേഖരം എഡിറ്റ് ചെയ്യുക';

  @override
  String get adminReposAddTitle => 'ശേഖരം ചേർക്കുക';

  @override
  String get adminReposUrl => 'റിപ്പോസിറ്ററി URL';

  @override
  String get adminReposNameHint => 'ഉദാ. Jellyfin സ്ഥിരതയുള്ള';

  @override
  String get adminPluginSettingsInvalidUrl => 'അസാധുവായ URL';

  @override
  String get adminGeneralSettingsTitle => 'പൊതുവായ ക്രമീകരണങ്ങൾ';

  @override
  String get adminGeneralMetadataLanguage => 'തിരഞ്ഞെടുത്ത മെറ്റാഡാറ്റ ഭാഷ';

  @override
  String get adminGeneralMetadataLanguageHint => 'ഉദാ. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'തിരഞ്ഞെടുത്ത മെറ്റാഡാറ്റ രാജ്യം';

  @override
  String get adminGeneralMetadataCountryHint => 'ഉദാ. യുഎസ്, ഡിഇ, എഫ്ആർ';

  @override
  String get adminGeneralLibraryScanConcurrency => 'ലൈബ്രറി സ്കാൻ കൺകറൻസി';

  @override
  String get adminGeneralImageEncodingLimit => 'സമാന്തര ഇമേജ് എൻകോഡിംഗ് പരിധി';

  @override
  String get adminUnknownError => 'അജ്ഞാത പിശക്';

  @override
  String get adminBrowse => 'ബ്രൗസ് ചെയ്യുക';

  @override
  String get adminCloseBrowser => 'ബ്രൗസർ അടയ്ക്കുക';

  @override
  String get adminNetworkingTitle => 'നെറ്റ്വർക്കിംഗ്';

  @override
  String get adminNetworkingRestartWarning =>
      'നെറ്റ്‌വർക്കിംഗ് ക്രമീകരണങ്ങളിലെ മാറ്റങ്ങൾക്ക് സെർവർ പുനരാരംഭിക്കേണ്ടതുണ്ട്.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminNetworkingAddressHint => 'ഉദാ. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'അറിയപ്പെടുന്ന പ്രോക്സികൾ';

  @override
  String get adminNetworkingProxyHint => 'ഉദാ. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'വൈറ്റ്‌ലിസ്റ്റ്';

  @override
  String get adminNetworkingBlacklist => 'കരിമ്പട്ടിക';

  @override
  String get adminNetworkingAddEntry => 'എൻട്രി ചേർക്കുക';

  @override
  String get adminBrandingTitle => 'ബ്രാൻഡിംഗ്';

  @override
  String get adminBrandingLoginDisclaimer => 'ലോഗിൻ നിരാകരണം';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'ലോഗിൻ ഫോമിന് താഴെ പ്രദർശിപ്പിച്ചിരിക്കുന്ന HTML';

  @override
  String get adminBrandingCustomCss => 'ഇഷ്ടാനുസൃത CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'ഇഷ്‌ടാനുസൃത CSS വെബ് ഇൻ്റർഫേസിലേക്ക് പ്രയോഗിച്ചു';

  @override
  String get adminBrandingEnableSplash =>
      'സ്പ്ലാഷ് സ്ക്രീൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminBrandingSplashUpload => 'ചിത്രം അപ്‌ലോഡ് ചെയ്യുക';

  @override
  String get adminBrandingSplashUploaded =>
      'സ്‌പ്ലാഷ്‌സ്‌ക്രീൻ അപ്ഡേറ്റ് ചെയ്തു';

  @override
  String get adminBrandingSplashUploadFailed =>
      'സ്‌പ്ലാഷ്‌സ്‌ക്രീൻ അപ്‌ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get adminBrandingSplashDeleted => 'സ്‌പ്ലാഷ്‌സ്‌ക്രീൻ നീക്കം ചെയ്തു';

  @override
  String get adminBrandingNoSplash => 'ഇഷ്ടാനുസൃത സ്‌പ്ലാഷ്‌സ്‌ക്രീൻ ഇല്ല';

  @override
  String get adminPlaybackHwAccel => 'ഹാർഡ്‌വെയർ ആക്സിലറേഷൻ';

  @override
  String get adminPlaybackHwAccelLabel => 'ഹാർഡ്‌വെയർ ത്വരണം';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'ഹാർഡ്‌വെയർ എൻകോഡിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackQsvDevice => 'QSV ഉപകരണം';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'മെച്ചപ്പെടുത്തിയ NVDEC ഡീകോഡർ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'സിസ്റ്റം നേറ്റീവ് ഹാർഡ്‌വെയർ ഡീകോഡർ തിരഞ്ഞെടുക്കുക';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC ഡീകോഡിംഗ്';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 ഡീകോഡിംഗ്';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bit ഡീകോഡിംഗ്';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit ഡീകോഡിംഗ്';

  @override
  String get adminPlaybackHwEncodingSection => 'ഹാർഡ്‌വെയർ എൻകോഡിംഗ്';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC എൻകോഡിംഗ് അനുവദിക്കുക';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 എൻകോഡിംഗ് അനുവദിക്കുക';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel ലോ-പവർ H.264 എൻകോഡർ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel ലോ-പവർ HEVC എൻകോഡർ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackToneMapping => 'ടോൺ മാപ്പിംഗ്';

  @override
  String get adminPlaybackEnableTonemapping =>
      'ടോൺ മാപ്പിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP ടോൺ മാപ്പിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox ടോൺ മാപ്പിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'ടോൺ മാപ്പിംഗ് അൽഗോരിതം';

  @override
  String get adminPlaybackTonemappingMode => 'ടോൺ മാപ്പിംഗ് മോഡ്';

  @override
  String get adminPlaybackTonemappingRange => 'ടോൺ മാപ്പിംഗ് റേഞ്ച്';

  @override
  String get adminPlaybackTonemappingDesat => 'ടോൺ മാപ്പിംഗ് ഡീസാച്ചുറേഷൻ';

  @override
  String get adminPlaybackTonemappingPeak => 'ടോൺ മാപ്പിംഗ് പീക്ക്';

  @override
  String get adminPlaybackTonemappingParam => 'ടോൺ മാപ്പിംഗ് പാരാമീറ്റർ';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP ടോൺ മാപ്പിംഗ് തെളിച്ചം';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP ടോൺ മാപ്പിംഗ് കോൺട്രാസ്റ്റ്';

  @override
  String get adminPlaybackEncoderPreset => 'എൻകോഡർ പ്രീസെറ്റ്';

  @override
  String get adminPlaybackH264Crf => 'H.264 എൻകോഡിംഗ് CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) എൻകോഡിംഗ് CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'ഡീഇന്റർലേസ് രീതി';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ഡീഇന്റർലേസ് ചെയ്യുമ്പോൾ ഫ്രെയിം റേറ്റ് ഇരട്ടിയാക്കുക';

  @override
  String get adminPlaybackAudioSection => 'ഓഡിയോ';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'ഓഡിയോ VBR എൻകോഡിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackDownmixBoost => 'ഓഡിയോ ഡൗൺമിക്സ് ബൂസ്റ്റ്';

  @override
  String get adminPlaybackDownmixAlgorithm => 'സ്റ്റീരിയോ ഡൗൺമിക്സ് അൽഗോരിതം';

  @override
  String get adminPlaybackMaxMuxingQueue => 'പരമാവധി മക്സിംഗ് ക്യൂ വലുപ്പം';

  @override
  String get adminPlaybackAutoOption => 'ഓട്ടോ';

  @override
  String get adminPlaybackEncoding => 'എൻകോഡിംഗ്';

  @override
  String get adminPlaybackEncodingThreads => 'എൻകോഡിംഗ് ത്രെഡുകൾ';

  @override
  String get adminPlaybackFallbackFont =>
      'ഫോൾബാക്ക് ഫോണ്ട് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminPlaybackFallbackFontPath => 'ഫോൾബാക്ക് ഫോണ്ട് പാത്ത്';

  @override
  String get adminPlaybackStreaming => 'സ്ട്രീമിംഗ്';

  @override
  String get adminResumeVideo => 'വീഡിയോ';

  @override
  String get adminResumeAudiobooks => 'ഓഡിയോബുക്കുകൾ';

  @override
  String get adminStreamingBitrateLimit =>
      'റിമോട്ട് ക്ലയൻ്റ് ബിറ്റ്റേറ്റ് പരിധി (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'അൺലിമിറ്റഡ് എന്നതിന് ശൂന്യമോ 0യോ ഇടുക';

  @override
  String get adminTrickplayHwAccel =>
      'ഹാർഡ്‌വെയർ ആക്സിലറേഷൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminTrickplayHwEncoding =>
      'ഹാർഡ്‌വെയർ എൻകോഡിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'കീ ഫ്രെയിം മാത്രം എക്സ്ട്രാക്ഷൻ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'വേഗതയേറിയതും എന്നാൽ കുറഞ്ഞ കൃത്യതയും';

  @override
  String get adminTrickplayNonBlocking => 'നോൺ-ബ്ലോക്കിംഗ്';

  @override
  String get adminTrickplayBlocking => 'തടയുന്നു';

  @override
  String get adminTrickplayPriorityHigh => 'ഉയർന്നത്';

  @override
  String get adminTrickplayPriorityAboveNormal => 'സാധാരണ മുകളിൽ';

  @override
  String get adminTrickplayPriorityNormal => 'സാധാരണ';

  @override
  String get adminTrickplayPriorityBelowNormal => 'സാധാരണ താഴെ';

  @override
  String get adminTrickplayPriorityIdle => 'നിഷ്ക്രിയ';

  @override
  String get adminTrickplayImageSettings => 'ഇമേജ് ക്രമീകരണങ്ങൾ';

  @override
  String get adminTrickplayInterval => 'ഇടവേള (മിസെ)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'എത്ര തവണ ഫ്രെയിമുകൾ പിടിച്ചെടുക്കണം';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'കോമയാൽ വേർതിരിച്ച പിക്സൽ വീതികൾ (ഉദാ. 320)';

  @override
  String get adminTrickplayQuality => 'ഗുണനിലവാരം';

  @override
  String get adminTrickplayQScale => 'ഗുണനിലവാര സ്കെയിൽ';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'താഴ്ന്ന മൂല്യങ്ങൾ = മികച്ച നിലവാരം, വലിയ ഫയലുകൾ';

  @override
  String get adminTrickplayJpegQuality => 'JPEG നിലവാരം';

  @override
  String get adminTrickplayProcessing => 'പ്രോസസ്സിംഗ്';

  @override
  String get adminTasksEmpty => 'ഷെഡ്യൂൾ ചെയ്ത ജോലികളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminTasksNoFilterMatch =>
      'നിലവിലെ ഫിൽട്ടറുമായി പൊരുത്തപ്പെടുന്ന ടാസ്ക്കുകളൊന്നുമില്ല';

  @override
  String get adminTaskCancelling => 'റദ്ദാക്കുന്നു...';

  @override
  String get adminTaskRunning => 'ഓടുന്നു...';

  @override
  String get adminTaskNeverRun => 'ഒരിക്കലും ഓടരുത്';

  @override
  String get adminTaskStop => 'നിർത്തുക';

  @override
  String get adminRunningTasks => 'പ്രവർത്തിക്കുന്ന ടാസ്കുകൾ';

  @override
  String get adminTaskRun => 'ഓടുക';

  @override
  String get adminTaskDetailLastExecution => 'അവസാന നിർവ്വഹണം';

  @override
  String get adminTaskDetailStarted => 'ആരംഭിച്ചു';

  @override
  String get adminTaskDetailEnded => 'അവസാനിച്ചു';

  @override
  String get adminTaskDetailDuration => 'ദൈർഘ്യം';

  @override
  String get adminTaskDetailErrorLabel => 'പിശക്:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'ദിവസവും $time എന്നതിൽ';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'എല്ലാ $day $time';
  }

  @override
  String get adminTaskTriggerStartup => 'ആപ്ലിക്കേഷൻ ആരംഭിക്കുമ്പോൾ';

  @override
  String get adminTaskTriggerTypeDaily => 'ദിവസേന';

  @override
  String get adminTaskTriggerTypeWeekly => 'പ്രതിവാരം';

  @override
  String get adminTaskTriggerTypeInterval => 'ഒരു ഇടവേളയിൽ';

  @override
  String get adminTaskTriggerIntervalLabel => 'ഇടവേള';

  @override
  String get adminTaskTriggerEveryHour => 'ഓരോ മണിക്കൂറിലും';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മണിക്കൂർ',
      one: '1 മണിക്കൂർ',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'സമയം';

  @override
  String get adminActivityJustNow => 'ഇപ്പോള്';

  @override
  String get adminActivityLastHour => 'അവസാന മണിക്കൂർ';

  @override
  String get adminActivityToday => 'ഇന്ന്';

  @override
  String get adminActivityYesterday => 'ഇന്നലെ';

  @override
  String get adminActivityOlder => 'പഴയത്';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d മുമ്പ്';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h മുമ്പ്';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m മുമ്പ്';
  }

  @override
  String get adminActivityNow => 'ഇപ്പോൾ';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesമി';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursമ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysദി';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'സീക്ക് പ്രിവ്യൂ തംബ്‌നെയിലുകൾക്കായി trickplay ചിത്ര സൃഷ്ടിക്കൽ കോൺഫിഗർ ചെയ്യുക.';

  @override
  String get adminNetworkingPublicHttpsPort => 'പൊതു HTTPS പോർട്ട്';

  @override
  String get adminNetworkingBaseUrl => 'അടിസ്ഥാന URL';

  @override
  String get adminNetworkingBaseUrlHint => 'ഉദാ. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'പബ്ലിക് HTTP പോർട്ട്';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS ആവശ്യമാണ്';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'എല്ലാ റിമോട്ട് അഭ്യർത്ഥനകളും HTTPS ലേക്ക് റീഡയറക്റ്റ് ചെയ്യുക. സെർവറിന് സാധുവായ സർട്ടിഫിക്കറ്റ് ഇല്ലെങ്കിൽ ഇതിന് ഒരു ഫലവുമില്ല.';

  @override
  String get adminNetworkingCertPassword => 'സർട്ടിഫിക്കറ്റ് പാസ്‌വേഡ്';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminNetworkingLocalSubnets => 'LAN നെറ്റ്‌വർക്കുകൾ';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'വിദൂര ഐപി ഫിൽട്ടർ';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ഉപകരണം';

  @override
  String get adminPlaybackAutomatic => '0 = ഓട്ടോമാറ്റിക്';

  @override
  String get adminPlaybackTranscodeTempPath => 'ട്രാൻസ്കോഡിംഗ് ടെമ്പ് പാത്ത്';

  @override
  String get adminPlaybackSegmentDeletion =>
      'സെഗ്‌മെൻ്റ് ഇല്ലാതാക്കാൻ അനുവദിക്കുക';

  @override
  String get adminPlaybackSegmentKeep => 'സെഗ്മെൻ്റ് സൂക്ഷിക്കുക (സെക്കൻഡ്)';

  @override
  String get adminPlaybackThrottleBuffering => 'ത്രോട്ടിൽ ബഫറിംഗ്';

  @override
  String get adminPlaybackThrottleDelay => 'ത്രോട്ടിൽ കാലതാമസം (സെക്കൻഡുകൾ)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'തത്സമയ സബ്ടൈറ്റിൽ എക്സ്ട്രാക്ഷൻ അനുവദിക്കുക';

  @override
  String get adminResumeMinPct => 'ഏറ്റവും കുറഞ്ഞ റെസ്യൂമെ ശതമാനം';

  @override
  String get adminResumeMinPctSubtitle =>
      'പുരോഗതി സംരക്ഷിക്കാൻ ഈ ശതമാനം കഴിഞ്ഞുള്ള ഉള്ളടക്കം പ്ലേ ചെയ്യണം';

  @override
  String get adminResumeMaxPct => 'പരമാവധി റെസ്യൂമെ ശതമാനം';

  @override
  String get adminResumeMaxPctSubtitle =>
      'ഈ ശതമാനത്തിന് ശേഷം ഉള്ളടക്കം പൂർണ്ണമായി പ്ലേ ചെയ്തതായി കണക്കാക്കുന്നു';

  @override
  String get adminResumeMinDuration =>
      'ഏറ്റവും കുറഞ്ഞ പുനരാരംഭിക്കൽ ദൈർഘ്യം (സെക്കൻഡ്)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'ഇതിലും ചെറിയ ഇനങ്ങൾ പുനരാരംഭിക്കാനാവില്ല';

  @override
  String get adminTrickplayScanBehavior => 'പെരുമാറ്റം സ്കാൻ ചെയ്യുക';

  @override
  String get adminTrickplayProcessPriority => 'പ്രോസസ്സ് മുൻഗണന';

  @override
  String get adminTrickplayTileWidth => 'ടൈൽ വീതി';

  @override
  String get adminTrickplayTileHeight => 'ടൈൽ ഉയരം';

  @override
  String get adminTrickplayProcessThreads => 'ത്രെഡുകൾ പ്രോസസ്സ് ചെയ്യുക';

  @override
  String get adminTrickplayWidthResolutions => 'വീതി റെസലൂഷനുകൾ';

  @override
  String get adminMetadataDefault => 'സ്ഥിരസ്ഥിതി';

  @override
  String get adminMetadataContentTypeUpdated => 'ഉള്ളടക്ക തരം അപ്ഡേറ്റ് ചെയ്തു';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'ഉള്ളടക്ക തരം അപ്‌ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'മന്ദഗതിയിലുള്ള പ്രതികരണ പരിധി (മിസെ)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'സാവധാന പ്രതികരണ മുന്നറിയിപ്പുകൾ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminGeneralSectionServer => 'സെർവർ';

  @override
  String get adminGeneralSectionMetadata => 'മെറ്റാഡാറ്റ';

  @override
  String get adminGeneralSectionPaths => 'പാതകൾ';

  @override
  String get adminGeneralSectionPerformance => 'പ്രകടനം';

  @override
  String get adminGeneralCachePath => 'കാഷെ പാത';

  @override
  String get adminGeneralMetadataPath => 'മെറ്റാഡാറ്റ പാത';

  @override
  String get adminGeneralServerName => 'സെർവറിൻ്റെ പേര്';

  @override
  String get adminGeneralDisplayLanguage => 'ഇഷ്ട ഡിസ്പ്ലേ ഭാഷ';

  @override
  String get adminSettingsLoadFailed =>
      'ക്രമീകരണങ്ങൾ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'മാപ്പിംഗുകൾ അപ്ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'സമയ പരിധി: $duration';
  }

  @override
  String get folders => 'ഫോൾഡറുകൾ';

  @override
  String get libraries => 'ലൈബ്രറികൾ';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay പ്രവർത്തനരഹിതമാക്കി';

  @override
  String get syncPlayDisabledMessage =>
      'സമന്വയിപ്പിച്ച പ്ലേബാക്ക് ഉപയോഗിക്കുന്നതിന് ക്രമീകരണങ്ങളിൽ SyncPlay പ്രവർത്തനക്ഷമമാക്കുക.';

  @override
  String get syncPlayServerUnsupportedTitle => 'സെർവർ പിന്തുണയ്ക്കുന്നില്ല';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay എന്നതിന് Jellyfin സെർവർ ആവശ്യമാണ്. നിലവിലെ സെർവർ അതിനെ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay ഗ്രൂപ്പ്';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay ഗ്രൂപ്പ്';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# പങ്കാളികൾ',
      one: '# പങ്കാളി',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'കാത്തിരിക്കുന്നത് അവഗണിക്കുക';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'ഈ ഉപകരണം ബഫർ ചെയ്യുമ്പോൾ ഗ്രൂപ്പിനെ പിടിച്ച് നിർത്തരുത്';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'സ്ലോ അംഗങ്ങൾക്കായി കാത്തിരിക്കാതെ പ്രാദേശികമായി തുടരുക';

  @override
  String get syncPlayRepeat => 'ആവർത്തിക്കുക';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'ഒന്ന്';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'കലക്കി';

  @override
  String get syncPlayShuffleModeSorted => 'അടുക്കി';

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
      'നിലവിലെ പ്ലേബാക്ക് ക്യൂ സമന്വയിപ്പിക്കുക';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'പ്രാദേശികമായി പ്ലേ ചെയ്യുന്നവ ഉപയോഗിച്ച് ഗ്രൂപ്പ് ക്യൂ മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get syncPlayLeaveGroup => 'ഗ്രൂപ്പ് വിടുക';

  @override
  String get syncPlayGroupQueue => 'ഗ്രൂപ്പ് ക്യൂ';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'ഇനം $index';
  }

  @override
  String get syncPlayPlayNow => 'ഇപ്പോൾ കളിക്കുക';

  @override
  String get syncPlayCreateNewGroup => 'ഒരു പുതിയ ഗ്രൂപ്പ് ഉണ്ടാക്കുക';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'ഗ്രൂപ്പിൻ്റെ പേര്';

  @override
  String get syncPlayDefaultGroupName => 'എൻ്റെ SyncPlay ഗ്രൂപ്പ്';

  @override
  String get syncPlayCreateGroup => 'ഗ്രൂപ്പ് സൃഷ്ടിക്കുക';

  @override
  String get syncPlayAvailableGroups => 'ലഭ്യമായ ഗ്രൂപ്പുകൾ';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'ഗ്രൂപ്പുകളൊന്നും ലഭ്യമല്ല';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay ഗ്രൂപ്പിൽ ചേരണോ?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay ഗ്രൂപ്പിൽ ചേരുന്നത് നിങ്ങളുടെ നിലവിലെ പ്ലേബാക്ക് ക്യൂ മാറ്റിസ്ഥാപിച്ചേക്കാം. തുടരണോ?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'ചേരുക';

  @override
  String get syncPlayStateIdle => 'നിഷ്ക്രിയ';

  @override
  String get syncPlayStateWaiting => 'കാത്തിരിക്കുന്നു';

  @override
  String get syncPlayStatePaused => 'താൽക്കാലികമായി നിർത്തി';

  @override
  String get syncPlayStatePlaying => 'കളിക്കുന്നു';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay ഗ്രൂപ്പിൽ ചേർന്നു';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay ഗ്രൂപ്പ് വിട്ടു';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay ആക്സസ് നിരസിച്ചു';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ഈ SyncPlay ഗ്രൂപ്പിലെ ഒന്നോ അതിലധികമോ ഇനങ്ങളിലേക്ക് നിങ്ങൾക്ക് ആക്‌സസ് ഇല്ല. ലൈബ്രറി അനുമതികൾ പരിശോധിക്കാൻ ഗ്രൂപ്പ് ഉടമയോട് ആവശ്യപ്പെടുക അല്ലെങ്കിൽ മറ്റൊരു ക്യൂ തിരഞ്ഞെടുക്കുക.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName എന്നതിലേക്ക് പ്ലേബാക്ക് സമന്വയിപ്പിക്കുന്നു';
  }

  @override
  String get voiceSearchUnavailable => 'ശബ്ദ തിരയൽ ലഭ്യമല്ല.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision ഡയറക്ട് പ്ലേ പരാജയപ്പെട്ടു';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'ഈ Dolby Vision സ്ട്രീമിനായി നേരിട്ടുള്ള പ്ലേ ആരംഭിക്കുന്നത് പരാജയപ്പെട്ടു. സെർവർ ട്രാൻസ്‌കോഡ് ഉപയോഗിച്ച് വീണ്ടും ശ്രമിക്കണോ?';

  @override
  String get retryWithTranscode => 'ട്രാൻസ്കോഡ് ഉപയോഗിച്ച് വീണ്ടും ശ്രമിക്കുക';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Dolby Vision പിന്തുണയ്ക്കുന്നില്ല';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'ഈ ഉപകരണത്തിന് Dolby Vision ഉള്ളടക്കം നേരിട്ട് ഡീകോഡ് ചെയ്യാൻ കഴിയില്ല. HDR10 ഫാൾബാക്ക് ഉപയോഗിക്കുക അല്ലെങ്കിൽ സെർവർ ട്രാൻസ്‌കോഡിംഗ് അഭ്യർത്ഥിക്കുക.';

  @override
  String get rememberMyChoice => 'എൻ്റെ തിരഞ്ഞെടുപ്പ് ഓർക്കുക';

  @override
  String get playHdr10Fallback => 'HDR10 ഫാൾബാക്ക് പ്ലേ ചെയ്യുക';

  @override
  String get requestTranscode => 'ട്രാൻസ്കോഡ് അഭ്യർത്ഥിക്കുക';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# വരികൾ കണ്ടെത്തി',
      one: '# വരി കണ്ടെത്തി',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'എല്ലാം കാണുക';

  @override
  String get noItems => 'ഇനങ്ങളില്ല';

  @override
  String get switchUser => 'ഉപയോക്താവിനെ മാറ്റുക';

  @override
  String get remoteControl => 'റിമോട്ട് കൺട്രോൾ';

  @override
  String get mediaBarLoading => 'മീഡിയ ബാർ ലോഡ് ചെയ്യുന്നു...';

  @override
  String get mediaBarError => 'മീഡിയ ബാർ ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get offlineServerUnavailable =>
      'ഇൻ്റർനെറ്റിലേക്ക് കണക്‌റ്റ് ചെയ്‌തിട്ടുണ്ട്, എന്നാൽ നിലവിലെ സെർവർ ലഭ്യമല്ല.';

  @override
  String get offlineNoInternet =>
      'നിങ്ങൾ ഓഫ്‌ലൈനാണ്. ഡൗൺലോഡ് ചെയ്ത ഉള്ളടക്കം മാത്രമേ ലഭ്യമാകൂ.';

  @override
  String get offlineFileNotAvailable => 'ഫയൽ ലഭ്യമല്ല';

  @override
  String get offlineSwitchServer => 'സെർവർ മാറുക';

  @override
  String get offlineSavedMedia => 'സംരക്ഷിച്ച മീഡിയ';

  @override
  String get offlineBannerTitle => 'നിങ്ങൾ ഓഫ്‌ലൈനാണ്';

  @override
  String get offlineBannerSubtitle => 'നിങ്ങളുടെ ഡൗൺലോഡുകൾ കാണിക്കുന്നു';

  @override
  String get serverUnreachableBannerTitle =>
      'നിങ്ങളുടെ സെർവറിലേക്ക് എത്താൻ കഴിയുന്നില്ല';

  @override
  String get serverUnreachableBannerSubtitle =>
      'അത് തിരികെ വരുന്നതുവരെ ഡൗൺലോഡുകളിൽ നിന്ന് പ്ലേ ചെയ്യുന്നു';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'റിമോട്ട് പ്ലേബാക്ക്';

  @override
  String castControlFailed(String error) {
    return 'കാസ്റ്റ് നിയന്ത്രണം പരാജയപ്പെട്ടു: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind നിയന്ത്രണങ്ങൾ';
  }

  @override
  String get castDeviceVolume => 'ഉപകരണ വോളിയം';

  @override
  String get castVolumeUnavailable => 'ലഭ്യമല്ല';

  @override
  String castStopKind(String kind) {
    return 'നിർത്തുക $kind';
  }

  @override
  String get audioLabel => 'ഓഡിയോ';

  @override
  String get subtitlesLabel => 'സബ്ടൈറ്റിലുകൾ';

  @override
  String get pinConfirmTitle => 'പിൻ സ്ഥിരീകരിക്കുക';

  @override
  String get pinSetTitle => 'പിൻ സജ്ജീകരിക്കുക';

  @override
  String get pinEnterTitle => 'പിൻ നൽകുക';

  @override
  String get pinReenterToConfirm =>
      'സ്ഥിരീകരിക്കാൻ നിങ്ങളുടെ പിൻ വീണ്ടും നൽകുക';

  @override
  String pinEnterNDigit(int length) {
    return '$length-അക്ക പിൻ നൽകുക';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'നിങ്ങളുടെ $length-അക്ക പിൻ നൽകുക';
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
  String get pinIncorrect => 'തെറ്റായ പിൻ';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PIN-കൾ പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String get pinForgot => 'പിൻ മറന്നോ?';

  @override
  String get pinClear => 'മായ്ക്കുക';

  @override
  String get pinBackspace => 'ബാക്ക്സ്പേസ്';

  @override
  String get quickConnectAuthorized => 'Quick Connect അഭ്യർത്ഥന അംഗീകരിച്ചു.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect കോഡ് അസാധുവാണ് അല്ലെങ്കിൽ കാലഹരണപ്പെട്ടു.';

  @override
  String get quickConnectNotSupported =>
      'ഈ സെർവറിൽ Quick Connect പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect കോഡ് അംഗീകരിക്കുന്നതിൽ പരാജയപ്പെട്ടു.';

  @override
  String get quickConnectDisabled =>
      'ഈ സെർവറിൽ Quick Connect പ്രവർത്തനരഹിതമാണ്.';

  @override
  String get quickConnectForbidden =>
      'നിങ്ങളുടെ അക്കൗണ്ടിന് ഈ Quick Connect അഭ്യർത്ഥന അംഗീകരിക്കാൻ കഴിയില്ല.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect കോഡ് കണ്ടെത്തിയില്ല. ഒരു പുതിയ കോഡ് പരീക്ഷിക്കുക.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect പരാജയപ്പെട്ടു: $message';
  }

  @override
  String get quickConnectEnterCode => 'കോഡ് നൽകുക';

  @override
  String get quickConnectAuthorize => 'അധികാരപ്പെടുത്തുക';

  @override
  String remoteCommandFailed(String error) {
    return 'കമാൻഡ് പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get remoteControlTitle => 'റിമോട്ട് കൺട്രോൾ';

  @override
  String get remoteFailedToLoadSessions =>
      'സെഷനുകൾ ലോഡുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get remoteNoSessions => 'നിയന്ത്രിക്കാവുന്ന സെഷനുകളൊന്നുമില്ല';

  @override
  String get remoteStartPlayback => 'മറ്റൊരു ഉപകരണത്തിൽ പ്ലേബാക്ക് ആരംഭിക്കുക';

  @override
  String get unknownUser => 'അജ്ഞാതം';

  @override
  String get unknownItem => 'അജ്ഞാതം';

  @override
  String get remoteNothingPlaying => 'ഈ സെഷനിൽ ഒന്നും പ്ലേ ചെയ്യുന്നില്ല';

  @override
  String get castingStarted => 'തിരഞ്ഞെടുത്ത ഉപകരണത്തിൽ കാസ്റ്റിംഗ് ആരംഭിച്ചു';

  @override
  String castingFailed(String error) {
    return 'കാസ്റ്റിംഗ് ആരംഭിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get noRemoteDevices => 'വിദൂര പ്ലേബാക്ക് ഉപകരണങ്ങളൊന്നും ലഭ്യമല്ല.';

  @override
  String get noRemoteDevicesIos =>
      'വിദൂര പ്ലേബാക്ക് ഉപകരണങ്ങളൊന്നും ലഭ്യമല്ല.\n\niOS-ൽ, AirPlay ടാർഗെറ്റുകൾ സിമുലേറ്ററിൽ ലഭ്യമല്ലായിരിക്കാം.';

  @override
  String get trackActionPlayNext => 'അടുത്തത് കളിക്കുക';

  @override
  String get trackActionViewDetails => 'വിശദാംശങ്ങൾ കാണുക';

  @override
  String get trackActionAddToQueue => 'ക്യൂവിൽ ചേർക്കുക';

  @override
  String get trackActionAddToPlaylist => 'പ്ലേലിസ്റ്റിലേക്ക് ചേർക്കുക';

  @override
  String get trackActionCancelDownload => 'ഡൗൺലോഡ് റദ്ദാക്കുക';

  @override
  String get trackActionDeleteFromPlaylist =>
      'പ്ലേലിസ്റ്റിൽ നിന്ന് ഇല്ലാതാക്കുക';

  @override
  String get trackActionMoveUp => 'മുകളിലേക്ക് നീങ്ങുക';

  @override
  String get trackActionMoveDown => 'താഴേക്ക് നീങ്ങുക';

  @override
  String get trackActionRemoveFromFavorites =>
      'പ്രിയപ്പെട്ടവയിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String get trackActionAddToFavorites => 'പ്രിയപ്പെട്ടവയിലേക്ക് ചേർക്കുക';

  @override
  String get trackActionGoToAlbum => 'ആൽബത്തിലേക്ക് പോകുക';

  @override
  String get trackActionGoToArtist => 'കലാകാരനിലേക്ക് പോകുക';

  @override
  String trackActionDownloading(String name) {
    return 'ഡൗൺലോഡ് ചെയ്യുന്നു $name...';
  }

  @override
  String get trackActionDeletedFile => 'ഡൗൺലോഡ് ചെയ്ത ഫയൽ ഇല്ലാതാക്കി';

  @override
  String get trackActionDeleteFileFailed =>
      'ഡൗൺലോഡ് ചെയ്ത ഫയൽ ഇല്ലാതാക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get shuffleBy => 'ഷഫിൾ ബൈ';

  @override
  String get shuffleLibrary => 'ലൈബ്രറി';

  @override
  String get shuffleGenre => 'തരം';

  @override
  String get posterDisplayTitle => 'പ്രദർശിപ്പിക്കുക';

  @override
  String get posterImageType => 'ഇമേജ് തരം';

  @override
  String get imageTypePoster => 'പോസ്റ്റർ';

  @override
  String get imageTypeThumbnail => 'ലഘുചിത്രം';

  @override
  String get imageTypeBanner => 'ബാനർ';

  @override
  String get playlistAddFailed =>
      'പ്ലേലിസ്റ്റിലേക്ക് ചേർക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get playlistCreateFailed =>
      'പ്ലേലിസ്റ്റ് സൃഷ്ടിക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get playlistNew => 'പുതിയ പ്ലേലിസ്റ്റ്';

  @override
  String get playlistCreate => 'സൃഷ്ടിക്കുക';

  @override
  String get playlistCreateNew => 'പുതിയ പ്ലേലിസ്റ്റ് സൃഷ്ടിക്കുക';

  @override
  String get playlistNoneFound => 'പ്ലേലിസ്റ്റുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get addToPlaylist => 'പ്ലേലിസ്റ്റിലേക്ക് ചേർക്കുക';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'വരികളൊന്നും ലഭ്യമല്ല';

  @override
  String get upNext => 'അടുത്തത്';

  @override
  String get playNext => 'അടുത്തത് കളിക്കുക';

  @override
  String get stillWatchingContent =>
      'പ്ലേബാക്ക് താൽക്കാലികമായി നിർത്തി. നിങ്ങൾ ഇപ്പോഴും കാണുന്നുണ്ടോ?';

  @override
  String get stillWatchingStop => 'നിർത്തുക';

  @override
  String get stillWatchingContinue => 'തുടരുക';

  @override
  String skipSegment(String segment) {
    return 'ഒഴിവാക്കുക $segment';
  }

  @override
  String get liveTv => 'ലൈവ് ടി.വി';

  @override
  String get continueWatchingAndNextUp => 'കാണുന്നത് തുടരുക & അടുത്തത്';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'ഡൗൺലോഡ് ചെയ്യുന്നു $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'ഡൗൺലോഡ് ചെയ്യുന്നു $fileName';
  }

  @override
  String get nextEpisode => 'അടുത്ത എപ്പിസോഡ്';

  @override
  String get moreFromThisSeason => 'ഈ സീസണിൽ നിന്ന് കൂടുതൽ';

  @override
  String get playerTooltipPlaybackSpeed => 'പ്ലേബാക്ക് വേഗത';

  @override
  String get playerTooltipCastControls => 'കാസ്റ്റ് നിയന്ത്രണങ്ങൾ';

  @override
  String get playerTooltipPlaybackQuality => 'ബിറ്റ്റേറ്റ്';

  @override
  String get playerTooltipEnterFullscreen => 'പൂർണ്ണസ്‌ക്രീനിൽ പ്രവേശിക്കുക';

  @override
  String get playerTooltipExitFullscreen =>
      'പൂർണ്ണസ്‌ക്രീനിൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get playerTooltipFloatOnTop => 'മുകളിൽ ഫ്ലോട്ട്';

  @override
  String get playerTooltipExitFloatOnTop =>
      'മുകളിൽ ഫ്ലോട്ട് പ്രവർത്തനരഹിതമാക്കുക';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'ലാൻഡ്സ്കേപ്പ് ലോക്ക് ചെയ്യുക';

  @override
  String get playerTooltipUnlockOrientation => 'റൊട്ടേഷൻ അനുവദിക്കുക';

  @override
  String get playerTooltipPrevious => 'മുമ്പത്തേത്';

  @override
  String get playerTooltipSeekBack => 'തിരികെ അന്വേഷിക്കുക';

  @override
  String get playerTooltipSeekForward => 'മുന്നോട്ട് അന്വേഷിക്കുക';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'കണ്ടതായി അടയാളപ്പെടുത്തുക';

  @override
  String get contextMenuMarkUnwatched => 'കണ്ടിട്ടില്ലെന്ന് അടയാളപ്പെടുത്തുക';

  @override
  String get contextMenuAddToFavorites => 'പ്രിയപ്പെട്ടവയിലേക്ക് ചേർക്കുക';

  @override
  String get contextMenuRemoveFromFavorites =>
      'പ്രിയപ്പെട്ടവയിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'സീരീസിലേക്ക് പോകുക';

  @override
  String get contextMenuHideFromContinueWatching =>
      '\"കാണുന്നത് തുടരുക\" എന്നതിൽ നിന്ന് മറയ്ക്കുക';

  @override
  String get contextMenuHideFromNextUp =>
      '\"അടുത്തത്\" എന്നതിൽ നിന്ന് മറയ്ക്കുക';

  @override
  String get contextMenuAddToCollection => 'ശേഖരത്തിലേക്ക് ചേർക്കുക';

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
      'സെർവർ അഡ്മിനിസ്ട്രേഷൻ പാനൽ ആക്സസ് ചെയ്യുക';

  @override
  String get settingsDynamicContent => 'ഡൈനാമിക് ഉള്ളടക്കം';

  @override
  String get settingsDynamicContentSubtitle => 'മീഡിയ ബാറും വിഷ്വൽ ഓവർലേകളും';

  @override
  String get settingsAboutSubtitle =>
      'ആപ്പ് പതിപ്പ്, നിയമപരമായ വിവരങ്ങൾ, ക്രെഡിറ്റുകൾ';

  @override
  String get settingsSortServersBy => 'സെർവറുകൾ അടുക്കുക';

  @override
  String get settingsLastUsed => 'അവസാനം ഉപയോഗിച്ചത്';

  @override
  String get settingsAlphabetical => 'അക്ഷരമാലാക്രമം';

  @override
  String get settingsAllowSelfSignedCerts =>
      'സ്വയം-സൈൻ ചെയ്ത സർട്ടിഫിക്കറ്റുകൾ അനുവദിക്കുക';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'സ്വയം-സൈൻ ചെയ്ത അല്ലെങ്കിൽ പ്രൈവറ്റ്-CA TLS സർട്ടിഫിക്കറ്റുകൾ ഉപയോഗിക്കുന്ന സെർവറുകളെ വിശ്വസിക്കുക. നിങ്ങൾ നിയന്ത്രിക്കുന്ന സെർവറുകൾക്ക് മാത്രം പ്രവർത്തനക്ഷമമാക്കുക. ഇത് എല്ലാ കണക്ഷനുകൾക്കുമുള്ള സർട്ടിഫിക്കറ്റ് മൂല്യനിർണ്ണയം പ്രവർത്തനരഹിതമാക്കുന്നു.';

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
  String get settingsHomePage => 'ഹോം പേജ്';

  @override
  String get settingsTwentyFourHourClock => '24-മണിക്കൂർ ക്ലോക്ക്';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ക്ലോക്ക് കാണിക്കുന്നിടത്തെല്ലാം 24 മണിക്കൂർ സമയ ഫോർമാറ്റിംഗ് ഉപയോഗിക്കുക';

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
      'നാവിഗേഷൻ ബാറിൽ ഷഫിൾ ബട്ടൺ കാണിക്കുക';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'നാവിഗേഷൻ ബാറിൽ വിഭാഗങ്ങളുടെ ബട്ടൺ കാണിക്കുക';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'നാവിഗേഷൻ ബാറിൽ പ്രിയപ്പെട്ടവ ബട്ടൺ കാണിക്കുക';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'നാവിഗേഷൻ ബാറിലെ ലൈബ്രറികളുടെ ബട്ടൺ കാണിക്കുക';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'നാവിഗേഷൻ ബാറിൽ Seerr ബട്ടൺ കാണിക്കുക';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'മുകളിലെ നാവിഗേഷൻ ബാറിൽ ടെക്സ്റ്റ് ലേബലുകൾ എപ്പോഴും കാണിക്കുക';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ഓരോ ലൈബ്രറിയിലും ഹോം പേജ് ദൃശ്യപരത ടോഗിൾ ചെയ്യുക. മാറ്റങ്ങൾ പ്രാബല്യത്തിൽ വരുന്നതിന് Moonfin പുനരാരംഭിക്കുക.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'മീഡിയ ബാറും പ്രാദേശിക പ്രിവ്യൂകളും';

  @override
  String get settingsVisualOverlays => 'വിഷ്വൽ ഓവർലേകൾ';

  @override
  String get settingsSeasonalSurprise => 'സീസണൽ സർപ്രൈസ്';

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
  String get emulatorCoreDownloading => 'ഡൗൺലോഡ് ചെയ്യുന്നു';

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
  String get settingsHigh => 'ഉയർന്നത്';

  @override
  String get settingsLow => 'താഴ്ന്നത്';

  @override
  String get settingsCustomPath => 'ഇഷ്ടാനുസൃത പാത';

  @override
  String get settingsEnterDownloadFolderPath => 'ഡൗൺലോഡ് ഫോൾഡർ പാത്ത് നൽകുക';

  @override
  String get settingsConcurrentDownloads => 'കൺകറൻ്റ് ഡൗൺലോഡുകൾ';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'ഒരേസമയം ഡൗൺലോഡ് ചെയ്യാനുള്ള പരമാവധി എണ്ണം ഇനങ്ങൾ.';

  @override
  String get settingsAppInfo => 'ആപ്പ് വിവരം';

  @override
  String get settingsReportAnIssue => 'ഒരു പ്രശ്നം റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHub എന്നതിൽ ഇഷ്യൂ ട്രാക്കർ തുറക്കുക';

  @override
  String get settingsJoinDiscord => 'ചേരുക Discord';

  @override
  String get settingsJoinDiscordSubtitle =>
      'കമ്മ്യൂണിറ്റിയുമായി ചാറ്റ് ചെയ്യുക';

  @override
  String get settingsJoinTheDiscord => 'Discord എന്നതിൽ ചേരുക';

  @override
  String get settingsSupportMoonfin => 'പിന്തുണ Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'ഡെവലപ്പർക്ക് ഒരു കോഫി സംഭാവന ചെയ്യുക';

  @override
  String get settingsLegal => 'നിയമപരമായ';

  @override
  String get settingsLicenses => 'ലൈസൻസുകൾ';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'ഓപ്പൺ സോഴ്സ് ലൈസൻസ് അറിയിപ്പുകൾ';

  @override
  String get settingsPrivacyPolicy => 'സ്വകാര്യതാ നയം';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'എങ്ങനെയാണ് Moonfin നിങ്ങളുടെ ഡാറ്റ കൈകാര്യം ചെയ്യുന്നത്';

  @override
  String get settingsCheckForUpdates => 'അപ്‌ഡേറ്റുകൾക്കായി പരിശോധിക്കുക';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'ഏറ്റവും പുതിയ Moonfin റിലീസിനായി പരിശോധിക്കുക';

  @override
  String get settingsBoth => 'രണ്ടും';

  @override
  String get settingsShuffleContentTypeFilter =>
      'ഉള്ളടക്ക തരം ഫിൽട്ടർ ഷഫിൾ ചെയ്യുക';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ഓഡിയോ ട്രാക്കുകൾ, പ്രോസസ്സിംഗ്, പാസ്ത്രൂ ഓപ്ഷനുകൾ';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'ഓട്ടോമേറ്റഡ് പ്ലേബാക്കും സീക്വൻസിംഗും';

  @override
  String get settingsSyncplaySubtitle =>
      'ഗ്രൂപ്പ് സെഷനുകൾക്കുള്ള സിൻക്രൊണൈസേഷൻ ലോജിക്';

  @override
  String get settingsSkipIntrosAndOutros =>
      'ആമുഖങ്ങളും ഔട്ട്റോകളും ഒഴിവാക്കണോ?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'മീഡിയ സെഗ്‌മെന്റ് കൗണ്ട്ഡൗൺ';

  @override
  String get settingsProgressBar => 'പ്രോഗ്രസ് ബാർ';

  @override
  String get settingsTimer => 'ടൈമർ';

  @override
  String get settingsNone => 'ഒന്നുമില്ല';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'പ്രോംപ്റ്റ് ഉപയോക്താവ്';

  @override
  String get settingsSkip => 'ഒഴിവാക്കുക';

  @override
  String get settingsDoNothing => 'ഒന്നും ചെയ്യരുത്';

  @override
  String get settingsMaxBitrateDescription =>
      'സ്ട്രീമിംഗ് ബിറ്റ്റേറ്റ് ക്യാപ് ചെയ്യുക. ഈ പരിധിക്ക് മുകളിലുള്ള ഉള്ളടക്കം അനുയോജ്യമാക്കുന്നതിന് ട്രാൻസ്കോഡ് ചെയ്യപ്പെടും.';

  @override
  String get settingsMaxResolutionDescription =>
      'കളിക്കാരൻ ആവശ്യപ്പെടുന്ന പരമാവധി റെസല്യൂഷൻ പരിമിതപ്പെടുത്തുക. ഉയർന്ന മിഴിവുള്ള ഉള്ളടക്കം ട്രാൻസ്‌കോഡ് ഡൗൺ ചെയ്യപ്പെടും.';

  @override
  String get settingsPlayerZoomDescription =>
      'സ്‌ക്രീനിന് അനുയോജ്യമായ രീതിയിൽ വീഡിയോ എങ്ങനെ സ്‌കെയിൽ ചെയ്യണം.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'പ്ലേബാക്ക് എഞ്ചിൻ (ആൻഡ്രോയിഡ് ടിവി)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV ഉപകരണങ്ങളിൽ ഡിഫോൾട്ട് പ്ലേബാക്ക് എഞ്ചിൻ തിരഞ്ഞെടുക്കുക. അടുത്ത പ്ലേബാക്ക് സെഷനിൽ മാറ്റങ്ങൾ ബാധകമാണ്.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (ശുപാർശ ചെയ്യുന്നു)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (പൈതൃകം)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision ഫാൾബാക്ക്';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision ഡീകോഡിംഗ് ഇല്ലാതെ ഉപകരണങ്ങളിൽ Dolby Vision ശീർഷകങ്ങൾക്കുള്ള പെരുമാറ്റം.';

  @override
  String get settingsAskEachTime => 'ഓരോ തവണയും ചോദിക്കുക';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 ഫാൾബാക്ക് തിരഞ്ഞെടുക്കുക';

  @override
  String get settingsPreferServerTranscode =>
      'സെർവർ ട്രാൻസ്‌കോഡ് തിരഞ്ഞെടുക്കുക';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision പ്രൊഫൈൽ 7 ഡയറക്ട് പ്ലേ';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision പ്രൊഫൈൽ 7 എൻഹാൻസ്‌മെൻ്റ്-ലെയർ സ്ട്രീമുകൾ നേരിട്ട് പ്ലേ ചെയ്യണമോ എന്നത് നിയന്ത്രിക്കുന്നു.';

  @override
  String get settingsAutoAftkrtEnabled => 'ഓട്ടോ';

  @override
  String get settingsEnabledOnThisDevice => 'പ്രവർത്തനക്ഷമം';

  @override
  String get settingsDisabledPreferTranscode => 'ഓഫ്';

  @override
  String get settingsResumeRewindDescription =>
      'പ്ലേബാക്ക് പുനരാരംഭിക്കുമ്പോൾ (കാണുന്നത് തുടരുക എന്നതിൽ നിന്നോ മീഡിയ ഇനം പേജിൽ നിന്നോ), എത്ര സെക്കൻഡ് റിവൈൻഡ് ചെയ്യണം?';

  @override
  String get settingsUnpauseRewindDescription =>
      'താൽക്കാലികമായി നിർത്തുക ബട്ടൺ അമർത്തിപ്പിടിച്ച് പ്ലേബാക്ക് പുനരാരംഭിക്കുമ്പോൾ, എത്ര സെക്കൻഡ് റിവൈൻഡ് ചെയ്യണം?';

  @override
  String get settingsSkipBackLengthDescription =>
      'റിവൈൻഡ് ബട്ടൺ അമർത്തി എത്ര സെക്കൻ്റുകൾ പിന്നിലേക്ക് ചാടണം.';

  @override
  String get settingsOneSecond => '1 സെക്കൻഡ്';

  @override
  String get settingsThreeSeconds => '3 സെക്കൻഡ്';

  @override
  String get settingsFortyFiveSeconds => '45 സെക്കൻഡ്';

  @override
  String get settingsSixtySeconds => '60 സെക്കൻഡ്';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ഫാസ്റ്റ് ഫോർവേഡ് ബട്ടൺ അമർത്തിയാൽ എത്ര സെക്കൻ്റുകൾ മുന്നോട്ട് കുതിക്കണം.';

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
      'ബിറ്റ്സ്ട്രീം AC3 ബാഹ്യ ഡീകോഡറിലേക്ക്';

  @override
  String get settingsCinemaMode => 'സിനിമാ മോഡ്';

  @override
  String get settingsCinemaModeSubtitle =>
      'ഒരു പ്രധാന ഫീച്ചറിന് മുമ്പ് ട്രെയിലറുകൾ/പ്രീറോളുകൾ പ്ലേ ചെയ്യുക';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'എപ്പിസോഡ് കലാസൃഷ്‌ടിയും വിവരണവും ഉള്ള ഒരു മുഴുവൻ കാർഡ് വിപുലീകരിച്ചത് കാണിക്കുന്നു. ചുരുങ്ങിയത് ഒരു കോംപാക്റ്റ് കൗണ്ട്ഡൗൺ ഓവർലേ കാണിക്കുന്നു. പ്രവർത്തനരഹിതമാക്കിയത് നിർദ്ദേശം പൂർണ്ണമായും മറയ്ക്കുന്നു.';

  @override
  String get settingsShort => 'ചെറുത്';

  @override
  String get settingsLong => 'നീണ്ട';

  @override
  String get settingsVeryLong => 'വളരെ നീണ്ട';

  @override
  String get settingsVideoStartDelay => 'വീഡിയോ ആരംഭിക്കാൻ കാലതാമസം';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'ലൈവ് ടിവി ഡയറക്ട്';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'തത്സമയ ടിവിയ്‌ക്കായി നേരിട്ട് പ്ലേ ചെയ്യുന്നത് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get settingsOpenGroups => 'ഗ്രൂപ്പുകൾ തുറക്കുക';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay ഗ്രൂപ്പുകൾ സൃഷ്‌ടിക്കുക, ചേരുക അല്ലെങ്കിൽ നിയന്ത്രിക്കുക';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay പ്രവർത്തനക്ഷമമാക്കി';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'ഗ്രൂപ്പ് കാണൽ ഫീച്ചറുകൾ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get settingsSyncplayButton => 'SyncPlay ബട്ടൺ';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'നാവിഗേഷൻ ബാറിൽ SyncPlay ബട്ടൺ കാണിക്കുക';

  @override
  String get settingsSyncplayAdvancedCorrection => 'വിപുലമായ തിരുത്തൽ';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'സൂക്ഷ്മമായ സമന്വയ ലോജിക് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get settingsSyncplaySyncCorrection => 'സമന്വയ തിരുത്തൽ';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'സമന്വയത്തിൽ തുടരാൻ പ്ലേബാക്ക് സ്വയമേവ ക്രമീകരിക്കുക';

  @override
  String get settingsSyncplaySpeedToSync => 'സമന്വയിപ്പിക്കുന്നതിനുള്ള വേഗത';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'സമന്വയിപ്പിക്കാൻ പ്ലേബാക്ക് വേഗത ക്രമീകരണം ഉപയോഗിക്കുക';

  @override
  String get settingsSyncplaySkipToSync => 'സമന്വയത്തിലേക്ക് പോകുക';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'സമന്വയിപ്പിക്കാൻ തിരയുന്നത് ഉപയോഗിക്കുക';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'കുറഞ്ഞ വേഗത കാലതാമസം';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'പരമാവധി വേഗത കാലതാമസം';

  @override
  String get settingsSyncplaySpeedDuration => 'സ്പീഡ് ദൈർഘ്യം';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'ഏറ്റവും കുറഞ്ഞ ഒഴിവാക്കൽ കാലതാമസം';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay അധിക ഓഫ്സെറ്റ്';

  @override
  String get onNow => 'ഇപ്പോൾ';

  @override
  String get collections => 'ശേഖരങ്ങൾ';

  @override
  String get lastPlayed => 'അവസാനം കളിച്ചത്';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'ഏറ്റവും പുതിയ $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'അടുത്തിടെ പുറത്തിറങ്ങിയ $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'അടുത്ത എപ്പിസോഡ് സ്വയമേവ പ്ലേ ചെയ്യുക';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'ലഭ്യമാകുമ്പോൾ അടുത്ത എപ്പിസോഡ് സ്വയമേവ പ്ലേ ചെയ്യുക.';

  @override
  String get skipSilenceTitle => 'നിശബ്ദത ഒഴിവാക്കുക';

  @override
  String get skipSilenceSubtitle =>
      'സ്ട്രീം പിന്തുണയ്‌ക്കുമ്പോൾ നിശബ്ദ ഓഡിയോ സെഗ്‌മെൻ്റുകൾ സ്വയമേവ ഒഴിവാക്കുക.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'ബാഹ്യ ഓഡിയോ ഇഫക്റ്റുകൾ അനുവദിക്കുക';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Media3 പ്ലേബാക്ക് സെഷനുകളിലേക്ക് അറ്റാച്ചുചെയ്യാൻ ഇക്വലൈസർ, ഇഫക്റ്റ് ആപ്പുകൾ (ഉദാ. Wavelet) അനുവദിക്കുക.';

  @override
  String get disableTunnelingTitle => 'ടണലിംഗ് പ്രവർത്തനരഹിതമാക്കുക';

  @override
  String get disableTunnelingSubtitle =>
      'ടണൽ ചെയ്യാത്ത പ്ലേബാക്ക് നിർബന്ധിക്കുക. ടണലിംഗ് ഓഡിയോ/വീഡിയോ നിർത്തലുള്ള ഉപകരണങ്ങളിൽ ഉപയോഗപ്രദമാണ്.';

  @override
  String get enableTunnelingTitle => 'ടണലിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get enableTunnelingSubtitle =>
      'വിപുലം. ഓഡിയോയും വീഡിയോയും ഒരു കപ്പിൾഡ് ഹാർഡ്‌വെയർ പാതയിലൂടെ റൂട്ട് ചെയ്യുന്നു. ചില ഉപകരണങ്ങളിൽ ഓഡിയോ/വീഡിയോ ഡ്രോപ്പ്‌ഔട്ടുകൾക്ക് കാരണമാകുന്നതിനാൽ ഡിഫോൾട്ടായി ഓഫാണ്.';

  @override
  String get mapDolbyVisionP7Title =>
      'മാപ്പ് Dolby Vision പ്രൊഫൈൽ 7-ലേക്ക് HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'ഡിവി ഇതര ഉപകരണങ്ങളിൽ Dolby Vision പ്രൊഫൈൽ 7 സ്ട്രീമുകൾ HDR10-അനുയോജ്യമായ HEVC ആയി പ്ലേ ചെയ്യുക.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'ഉൾച്ചേർത്ത സബ്ടൈറ്റിൽ ശൈലികൾ ഉപയോഗിക്കുക';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'സബ്‌ടൈറ്റിൽ ട്രാക്കിൽ ഉൾച്ചേർത്ത നിറങ്ങൾ, ഫോണ്ടുകൾ, പൊസിഷനിംഗ് എന്നിവ പ്രയോഗിക്കുക. പകരം നിങ്ങളുടെ അടിക്കുറിപ്പ് ശൈലി മുൻഗണനകൾ ഉപയോഗിക്കുന്നത് പ്രവർത്തനരഹിതമാക്കുക.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'ഉൾച്ചേർത്ത സബ്ടൈറ്റിൽ ഫോണ്ട് വലുപ്പങ്ങൾ ഉപയോഗിക്കുക';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'സബ്‌ടൈറ്റിൽ ട്രാക്കിൽ ഉൾച്ചേർത്ത ഫോണ്ട് സൈസ് സൂചനകൾ പ്രയോഗിക്കുക. നിങ്ങളുടെ ശൈലി മുൻഗണനകളിൽ നിന്ന് സബ്‌ടൈറ്റിൽ സൈസ് ഉപയോഗിക്കുന്നത് പ്രവർത്തനരഹിതമാക്കുക.';

  @override
  String get showMediaDetailsOnLibraryPage => 'മീഡിയ വിശദാംശങ്ങൾ കാണിക്കുക';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'ലൈബ്രറി പേജുകളുടെ മുകളിൽ തിരഞ്ഞെടുത്ത ഇനത്തിന്റെ വിശദാംശങ്ങൾ കാണിക്കുക.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'വിശദമായ ഉപതലക്കെട്ടുകൾ ഉപയോഗിക്കുക';

  @override
  String get useDetailedSubHeadingsDescription =>
      'ലൈബ്രറി പേജുകളിൽ വിശദമായതോ കുറഞ്ഞതോ ആയ സബ്റോ കാണിക്കുക.';

  @override
  String get savedThemesDeleteDialogTitle => 'സംരക്ഷിച്ച തീം ഇല്ലാതാക്കണോ?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'ഈ ഉപകരണ കാഷെയിൽ നിന്ന് \"$themeName\" നീക്കം ചെയ്യണോ?';
  }

  @override
  String get themeStore => 'തീം സ്റ്റോർ';

  @override
  String get themeStoreSubtitle =>
      'കമ്മ്യൂണിറ്റി തീമുകൾ ബ്രൗസ് ചെയ്ത് സംരക്ഷിക്കുക';

  @override
  String get themeStoreDescription =>
      'നിങ്ങളുടെ മറ്റ് സംരക്ഷിച്ച തീമുകൾ പോലെ ഉപയോഗിക്കാൻ ഒരു തീം സംരക്ഷിക്കുക.';

  @override
  String get themeStoreEmpty => 'ഇപ്പോൾ തീമുകളൊന്നും ലഭ്യമല്ല.';

  @override
  String get themeStoreLoadFailed =>
      'തീം സ്റ്റോർ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല. നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get themeStoreSave => 'സംരക്ഷിക്കുക';

  @override
  String get themeStoreSaveAndApply => 'സംരക്ഷിച്ച് പ്രയോഗിക്കുക';

  @override
  String get themeStoreSaved => 'സംരക്ഷിച്ചു';

  @override
  String get themeStoreInvalidMessage => 'ഈ തീം ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" സംരക്ഷിച്ചു.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'ഈ ഉപകരണത്തിൽ നിന്ന് \"$themeName\" ഇല്ലാതാക്കി.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" ഇല്ലാതാക്കാൻ കഴിഞ്ഞില്ല.';
  }

  @override
  String get savedThemesTitle => 'സംരക്ഷിച്ച തീമുകൾ';

  @override
  String get savedThemesEmpty =>
      'ഈ സെർവറിനായി സംരക്ഷിച്ച തീമുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • നിലവിൽ സജീവമാണ്';
  }

  @override
  String get savedThemesDeleteTooltip => 'സംരക്ഷിച്ച തീം ഇല്ലാതാക്കുക';

  @override
  String get savedThemesManageSubtitle =>
      'ഈ ഉപകരണത്തിൽ ഡൗൺലോഡ് ചെയ്‌ത പ്ലഗിൻ തീമുകൾ നിയന്ത്രിക്കുക';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'സൂക്ഷിക്കുക';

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
  String get themeEditor => 'തീം എഡിറ്റർ';

  @override
  String get themeEditorSubtitle =>
      'നിങ്ങളുടെ ബ്രൗസറിൽ Moonfin തീം എഡിറ്റർ തുറക്കുക';

  @override
  String get homeScreen => 'ഹോം സ്‌ക്രീൻ';

  @override
  String get bottomBar => 'താഴെയുള്ള ബാർ';

  @override
  String get homeRowsStyleClassic => 'ക്ലാസിക്';

  @override
  String get homeRowsStyleModern => 'ആധുനികം';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'ഹോം വരികൾ';

  @override
  String get rowsType => 'വരികളുടെ തരം';

  @override
  String get rowsTypeDescription =>
      'ക്ലാസിക് ഓരോ വരി ചിത്ര തരവും വിവര ഓവർലേയും നിലനിർത്തുന്നു. മോഡേൺ പോർട്രെയ്‌റ്റ്-ടു-ബാക്ക്‌ഡ്രോപ്പ് വരികൾ ഉപയോഗിക്കുന്നു.';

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
  String get homeRowOptions => 'ഓപ്ഷനുകൾ';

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
  String get displayFavoritesRows => 'പ്രിയപ്പെട്ട വരികൾ പ്രദർശിപ്പിക്കുക';

  @override
  String get displayFavoritesRowsSubtitle =>
      'ഹോം സെക്ഷനുകളിൽ പ്രിയപ്പെട്ട സിനിമകൾ, പരമ്പരകൾ, മറ്റ് പ്രിയപ്പെട്ട വരികൾ എന്നിവ കാണിക്കുക.';

  @override
  String get favoritesRowSorting => 'പ്രിയപ്പെട്ടവ വരി അടുക്കൽ';

  @override
  String get favoritesRowSortingDescription =>
      'ചേർത്ത തീയതി, റിലീസ് തീയതി, അക്ഷരമാലാക്രമം എന്നിവയും അതിലേറെയും അനുസരിച്ച് പ്രിയപ്പെട്ട വരികൾ അടുക്കുക.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'ശേഖരണ വരികൾ പ്രദർശിപ്പിക്കുക';

  @override
  String get displayCollectionsRowsSubtitle =>
      'ഹോം സെക്ഷനുകളിൽ ശേഖരണ വരികൾ കാണിക്കുക.';

  @override
  String get collectionsRowSorting => 'ശേഖരങ്ങളുടെ വരി അടുക്കൽ';

  @override
  String get collectionsRowSortingDescription =>
      'ചേർത്ത തീയതി, റിലീസ് തീയതി, അക്ഷരമാലാക്രമം എന്നിവയും അതിലേറെയും അനുസരിച്ച് ശേഖരങ്ങളുടെ വരികൾ അടുക്കുക.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'ജനറുകളുടെ വരികൾ പ്രദർശിപ്പിക്കുക';

  @override
  String get displayGenresRowsSubtitle =>
      'ഹോം വിഭാഗങ്ങളിൽ വിഭാഗങ്ങളുടെ വരികൾ കാണിക്കുക.';

  @override
  String get genresRowSorting => 'വിഭാഗങ്ങളുടെ വരി അടുക്കൽ';

  @override
  String get genresRowSortingDescription =>
      'ചേർത്ത തീയതി, റിലീസ് തീയതി, അക്ഷരമാലാക്രമം എന്നിവയും അതിലേറെയും അനുസരിച്ച് വിഭാഗങ്ങളുടെ വരികൾ അടുക്കുക.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'വിഭാഗങ്ങളുടെ വരി ഇനങ്ങൾ';

  @override
  String get genresRowItemsDescription =>
      'സിനിമകൾ, പരമ്പരകൾ, അല്ലെങ്കിൽ രണ്ടും വിഭാഗങ്ങളുടെ വരികളിൽ കാണിക്കുക.';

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
  String get sinceYouWatchedSourceOnline => 'TMDb സാമ്യത';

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
  String get selectAllStudios => 'എല്ലാം തിരഞ്ഞെടുക്കുക';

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
  String get filtersHeader => 'ഫിൽട്ടറുകൾ';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'പ്ലേലിസ്റ്റ് വരികൾ പ്രദർശിപ്പിക്കുക';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'ഹോം വിഭാഗങ്ങളിൽ പ്ലേലിസ്റ്റ് വരികൾ കാണിക്കുക.';

  @override
  String get playlistsRowSorting => 'പ്ലേലിസ്റ്റ് വരി അടുക്കൽ';

  @override
  String get playlistsRowSortingDescription =>
      'പ്ലേലിസ്റ്റ് വരികൾ ചേർത്ത തീയതി, റിലീസ് തീയതി, അക്ഷരമാലാക്രമം എന്നിവയും അതിലേറെയും അനുസരിച്ച് അടുക്കുക.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'ഓഡിയോ വരികൾ പ്രദർശിപ്പിക്കുക';

  @override
  String get displayAudioRowsSubtitle =>
      'ഹോം വിഭാഗങ്ങളിൽ ഓഡിയോ വരികൾ കാണിക്കുക.';

  @override
  String get audioRowsSorting => 'ഓഡിയോ വരികളുടെ അടുക്കൽ';

  @override
  String get audioRowsSortingDescription =>
      'ഓഡിയോ വരികൾ ചേർത്ത തീയതി, റിലീസ് തീയതി, അക്ഷരമാലാക്രമം എന്നിവയും അതിലേറെയും അനുസരിച്ച് അടുക്കുക.';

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
  String get externalRowSortName => 'പേര്';

  @override
  String get externalRowSortReleaseDate => 'റിലീസ് തീയതി';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'ഷഫിൾ';

  @override
  String get audioPlaylists => 'ഓഡിയോ പ്ലേലിസ്റ്റുകൾ';

  @override
  String get appearance => 'രൂപഭാവം';

  @override
  String get layout => 'ലേഔട്ട്';

  @override
  String get theme => 'തീം';

  @override
  String get keyboard => 'കീബോർഡ്';

  @override
  String get navButtons => 'ബട്ടണുകൾ';

  @override
  String get rendering => 'റെൻഡറിംഗ്';

  @override
  String get mpvConfiguration => 'MPV കോൺഫിഗറേഷൻ';

  @override
  String get cardSize => 'കാർഡ് വലിപ്പം';

  @override
  String get externalPlayerApp => 'ബാഹ്യ പ്ലെയർ ആപ്പ്';

  @override
  String get externalPlayerAppDescription =>
      'ലോംഗ്-പ്രസ് പ്ലേ ഓപ്ഷൻ പ്രവർത്തനക്ഷമമാക്കാൻ ബാഹ്യ പ്ലേയർ സജ്ജമാക്കുക';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'പ്ലേബാക്ക് ആരംഭിക്കുമ്പോൾ ആപ്പ് ചൂസർ കാണിക്കുക.';

  @override
  String get loadingInstalledPlayers =>
      'ഇൻസ്റ്റാൾ ചെയ്ത പ്ലേയറുകൾ ലോഡുചെയ്യുന്നു...';

  @override
  String get connection => 'കണക്ഷൻ';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'പാസ്ത്രൂ';

  @override
  String get supportedOnThisDevice => 'ഈ ഉപകരണത്തിൽ പിന്തുണയ്ക്കുന്നു';

  @override
  String get notSupportedOnThisDevice => 'ഈ ഉപകരണത്തിൽ പിന്തുണയില്ല';

  @override
  String get mediaPlayerBehavior => 'മീഡിയ പ്ലെയർ പെരുമാറ്റം';

  @override
  String get playbackEnhancements => 'പ്ലേബാക്ക് മെച്ചപ്പെടുത്തലുകൾ';

  @override
  String get alwaysOn => 'എപ്പോഴും ഓണാണ്.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'സ്‌കിപ്പ് ഔട്ട്‌റോയ്ക്ക് പകരം നെക്സ്റ്റ് അപ്പ് ഡിസ്‌പ്ലേ';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'സ്കിപ്പ് ഔട്ട്‌റോ ബട്ടണിന് പകരം അടുത്ത അപ്പ് ഓവർലേ കാണിക്കുക.';

  @override
  String get playerRouting => 'പ്ലെയർ റൂട്ടിംഗ്';

  @override
  String get preferSoftwareDecoders => 'സോഫ്റ്റ്‌വെയർ ഡീകോഡറുകൾ മുൻഗണന നൽകുക';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'ഹാർഡ്‌വെയർ ഡീകോഡറുകൾക്ക് മുമ്പ് FFmpeg (ഓഡിയോ), libgav1 (AV1) എന്നിവ ഉപയോഗിക്കുക. HDMI ഓഡിയോ പാസ്‌ത്രൂ തകരാറിലായാൽ പ്രവർത്തനരഹിതമാക്കുക.';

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
  String get useExternalPlayer => 'ബാഹ്യ പ്ലേയർ ഉപയോഗിക്കുക';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV-യിൽ നിങ്ങൾ തിരഞ്ഞെടുത്ത ബാഹ്യ ആപ്പിൽ വീഡിയോ പ്ലേബാക്ക് തുറക്കുക.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'ഓട്ടോമാറ്റിക് ക്യൂയിംഗ്';

  @override
  String get preferSdhSubtitles => 'SDH സബ്‌ടൈറ്റിലുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'സ്വയമേവ തിരഞ്ഞെടുക്കുമ്പോൾ SDH/CC സബ്‌ടൈറ്റിൽ ട്രാക്കുകൾക്ക് മുൻഗണന നൽകുക.';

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
  String get webDiagnostics => 'വെബ് ഡയഗ്നോസ്റ്റിക്സ്';

  @override
  String get webDiagnosticsTitle => 'Moonfin വെബ് ഡയഗ്നോസ്റ്റിക്സ്';

  @override
  String get webDiagnosticsIntro =>
      'ബ്രൗസർ കണക്റ്റിവിറ്റി പ്രശ്നങ്ങൾ (CORS, മിക്സഡ് ഉള്ളടക്കം, കണ്ടെത്തൽ ക്രമീകരണം) കണ്ടുപിടിക്കാൻ ഈ പേജ് ഉപയോഗിക്കുക.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'മിക്സഡ്-ഉള്ളടക്ക പരാജയം കണ്ടെത്തി';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/പ്രീഫ്ലൈറ്റ് പരാജയം കണ്ടെത്തി';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin ഒരു HTTP സെർവർ URL-ലേക്ക് വിളിക്കാൻ ശ്രമിക്കുന്ന ഒരു HTTPS പേജ് കണ്ടെത്തി. ഈ അഭ്യർത്ഥന നിങ്ങളുടെ സെർവറിൽ എത്തുന്നതിന് മുമ്പ് ബ്രൗസറുകൾ തടയുന്നു.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin മീഡിയ സെർവറിലെ CORS അല്ലെങ്കിൽ പ്രിഫ്ലൈറ്റ് ഹെഡറുകൾ നഷ്‌ടപ്പെടുന്നത് കാരണം സാധാരണയായി സംഭവിക്കുന്ന ബ്രൗസർ-ലെവൽ അഭ്യർത്ഥന പരാജയം കണ്ടെത്തി.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'ടാർഗെറ്റ് URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'വിശദാംശങ്ങൾ: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'നിലവിലെ റൺടൈം സന്ദർഭം';

  @override
  String get webDiagnosticsOrigin => 'ഉത്ഭവം';

  @override
  String get webDiagnosticsScheme => 'സ്കീം';

  @override
  String get webDiagnosticsPluginMode => 'പ്ലഗിൻ മോഡ്';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC സ്കാൻ';

  @override
  String get webDiagnosticsForcedServerUrl => 'നിർബന്ധിത സെർവർ URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'ഡിഫോൾട്ട് സെർവർ URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'ഡിസ്കവറി പ്രോക്സി URL';

  @override
  String get notConfigured => 'ക്രമീകരിച്ചിട്ടില്ല';

  @override
  String get webDiagnosticsMixedContent => 'സമ്മിശ്ര ഉള്ളടക്കം';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'ഈ പേജ് HTTPS-ൽ ലോഡുചെയ്‌തു, എന്നാൽ ഒന്നോ അതിലധികമോ കോൺഫിഗർ ചെയ്‌ത URL-കൾ HTTP ആണ്. HTTP API-കളെ വിളിക്കുന്നതിൽ നിന്ന് HTTPS പേജുകളെ ബ്രൗസറുകൾ തടയുന്നു.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'പരിഹരിക്കുക: HTTPS വഴി നിങ്ങളുടെ മീഡിയ സെർവർ അല്ലെങ്കിൽ പ്രോക്സി എൻഡ്‌പോയിൻ്റ് സേവിക്കുക, അല്ലെങ്കിൽ വിശ്വസനീയമായ പ്രാദേശിക നെറ്റ്‌വർക്കുകളിൽ മാത്രം HTTP വഴി Moonfin ലോഡ് ചെയ്യുക.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'നിലവിലെ റൺടൈം ക്രമീകരണങ്ങളിൽ നിന്ന് വ്യക്തമായ മിക്സഡ്-ഉള്ളടക്ക കോൺഫിഗറേഷനൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS ചെക്ക്‌ലിസ്റ്റ്';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin-ൽ ബ്രൗസർ ഉത്ഭവം അനുവദിക്കുക.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers-ൽ Authorization, X-Emby-Authorization, X-Emby-Token എന്നിവ ഉൾപ്പെടുത്തുക.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• സ്ട്രീമിംഗിനായി ഉള്ളടക്ക-പരിധി, അംഗീകരിക്കൽ-പരിധികൾ എന്നിവ വെളിപ്പെടുത്തുക, പെരുമാറ്റം തേടുക.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS പ്രിഫ്ലൈറ്റ് അഭ്യർത്ഥനകളിലേക്ക് 204 മടങ്ങുക.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'ഉദാഹരണ തലക്കെട്ട് സ്നിപ്പെറ്റ് (nginx-ശൈലി)';

  @override
  String get note => 'കുറിപ്പ്';

  @override
  String get webDiagnosticsNonWebNote =>
      'ഈ ഡയഗ്നോസ്റ്റിക്സ് റൂട്ട് വെബ് ബിൽഡുകൾക്ക് വേണ്ടിയുള്ളതാണ്. നിങ്ങൾ ഇത് മറ്റൊരു പ്ലാറ്റ്‌ഫോമിൽ കാണുന്നുണ്ടെങ്കിൽ, ഈ പരിശോധനകൾ ബാധകമായേക്കില്ല.';

  @override
  String get backToServerSelect => 'സെർവറിലേക്ക് മടങ്ങുക തിരഞ്ഞെടുക്കുക';

  @override
  String get signOutAllUsers => 'എല്ലാ ഉപയോക്താക്കളെയും സൈൻ ഔട്ട് ചെയ്യുക';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'മൈക്രോഫോൺ അനുമതി ശാശ്വതമായി നിരസിക്കപ്പെട്ടു. സിസ്റ്റം ക്രമീകരണങ്ങളിൽ ഇത് പ്രവർത്തനക്ഷമമാക്കുക.';

  @override
  String get voiceSearchPermissionRequired =>
      'ശബ്ദ തിരയലിന് മൈക്രോഫോൺ അനുമതി ആവശ്യമാണ്.';

  @override
  String get voiceSearchNoMatch => 'അത് പിടികിട്ടിയില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get voiceSearchNoSpeechDetected => 'സംസാരമൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get voiceSearchMicrophoneError => 'മൈക്രോഫോൺ പിശക്.';

  @override
  String get voiceSearchNeedsInternet => 'ശബ്ദ തിരയലിന് ഇൻ്റർനെറ്റ് ആവശ്യമാണ്.';

  @override
  String get voiceSearchServiceBusy =>
      'വോയ്സ് സർവീസ് തിരക്കിലാണ്. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'മൈക്രോഫോൺ അനുമതി ശാശ്വതമായി നിരസിക്കപ്പെട്ടു.';

  @override
  String get microphonePermissionDenied => 'മൈക്രോഫോൺ അനുമതി നിരസിച്ചു.';

  @override
  String get speechRecognitionUnavailable =>
      'ഈ ഉപകരണത്തിൽ സംഭാഷണം തിരിച്ചറിയൽ ലഭ്യമല്ല.';

  @override
  String get openIosRoutePicker => 'iOS റൂട്ട് പിക്കർ തുറക്കുക';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay റൂട്ട് പിക്കർ ഈ ഉപകരണത്തിൽ ലഭ്യമല്ല.';

  @override
  String get videos => 'വീഡിയോകൾ';

  @override
  String get programs => 'പ്രോഗ്രാമുകൾ';

  @override
  String get songs => 'ഗാനങ്ങൾ';

  @override
  String get photoAlbums => 'ഫോട്ടോ ആൽബങ്ങൾ';

  @override
  String get photos => 'ഫോട്ടോകൾ';

  @override
  String get people => 'ആളുകൾ';

  @override
  String get recentlyReleasedEpisodes => 'അടുത്തിടെ പുറത്തിറങ്ങിയ എപ്പിസോഡുകൾ';

  @override
  String get watchAgain => 'വീണ്ടും കാണുക';

  @override
  String get guestAppearances => 'അതിഥി വേഷങ്ങൾ';

  @override
  String get appearancesSeerr => 'പ്രത്യക്ഷപ്പെടലുകൾ (Seerr)';

  @override
  String get crewContributionsSeerr => 'ക്രൂ സംഭാവനകൾ (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'ഗ്രൂപ്പിനൊപ്പം കാണുക';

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
  String get watchPartyType => 'ടൈപ്പ് ചെയ്യുക';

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
  String get disk => 'ഡിസ്ക്';

  @override
  String get openInBrowser => 'ബ്രൗസറിൽ തുറക്കുക';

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
    return '+$count കൂടുതൽ';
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
  String get achievementsDailyQuests => 'ദിവസേന';

  @override
  String get achievementsWeeklyQuests => 'പ്രതിവാരം';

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
  String get achievementsAppearance => 'രൂപഭാവം';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'ശീർഷകങ്ങൾ';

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
  String get achievementsStatsWatched => 'കണ്ടവ';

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
  String get achievementsStatUsers => 'ഉപയോക്താക്കൾ';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'പ്രവർത്തനം';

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
  String get friendsDecline => 'നിരസിക്കുക';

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
  String get chatGroupName => 'ഗ്രൂപ്പിൻ്റെ പേര്';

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
  String get chatAdmin => 'അഡ്മിൻ';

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
  String get chatLeave => 'ഗ്രൂപ്പ് വിടുക';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'ഗ്രൂപ്പ് സൃഷ്ടിക്കുക';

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
      'എംബഡഡ് ബ്രൗസർ ഈ പ്ലാറ്റ്‌ഫോമിൽ ലഭ്യമല്ല.';

  @override
  String get adminRestartServerConfirmation =>
      'സെർവർ പുനരാരംഭിക്കണമെന്ന് തീർച്ചയാണോ?';

  @override
  String get adminShutdownServerConfirmation =>
      'സെർവർ ഷട്ട് ഡൗൺ ചെയ്യണമെന്ന് തീർച്ചയാണോ? നിങ്ങൾ ഇത് സ്വമേധയാ പുനരാരംഭിക്കേണ്ടതുണ്ട്.';

  @override
  String get internal => 'ആന്തരികം';

  @override
  String get idle => 'നിഷ്ക്രിയ';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'ഉപയോക്താക്കളെ കണ്ടെത്തിയില്ല';

  @override
  String get adminNoUsersMatchSearch =>
      'നിങ്ങളുടെ തിരയലുമായി പൊരുത്തപ്പെടുന്ന ഉപയോക്താക്കളൊന്നും ഇല്ല';

  @override
  String get adminNoDevicesFound => 'ഉപകരണങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'നിലവിലെ ഫിൽട്ടറുകളുമായി ഉപകരണങ്ങളൊന്നും പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String get remoteAccess => 'വിദൂര ആക്സസ്';

  @override
  String get localOnly => 'ലോക്കൽ മാത്രം';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'മീഡിയ അനലിറ്റിക്‌സ് ലോഡ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'എല്ലാ മീഡിയ ലൈബ്രറികളിലും സംയോജിത വിശകലനം.';

  @override
  String get analyticsTopArtists => 'മുൻനിര കലാകാരന്മാർ';

  @override
  String get analyticsTopAuthors => 'മുൻനിര എഴുത്തുകാർ';

  @override
  String get analyticsTopContributors => 'മുൻനിര സംഭാവകർ';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ലൈബ്രറികൾ',
      one: '1 ലൈബ്രറി',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'ഈ തിരഞ്ഞെടുപ്പിനായി ഇതുവരെ സൂചികയിലാക്കിയ മീഡിയ മൊത്തങ്ങളൊന്നും ലഭ്യമല്ല.';

  @override
  String get analyticsLibraryDetails => 'ലൈബ്രറി വിശദാംശങ്ങൾ';

  @override
  String get analyticsLibraryBreakdown => 'ലൈബ്രറി തകരാർ';

  @override
  String get analyticsNoLibrariesAvailable => 'ലൈബ്രറികളൊന്നും ലഭ്യമല്ല.';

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
  String get adminServerAdministrationTitle => 'സെർവർ അഡ്മിനിസ്ട്രേഷൻ';

  @override
  String get adminServerPathData => 'ഡാറ്റ';

  @override
  String get adminServerPathImageCache => 'ഇമേജ് കാഷെ';

  @override
  String get adminServerPathCache => 'കാഷെ';

  @override
  String get adminServerPathLogs => 'രേഖകൾ';

  @override
  String get adminServerPathMetadata => 'മെറ്റാഡാറ്റ';

  @override
  String get adminServerPathTranscode => 'ട്രാൻസ്കോഡ്';

  @override
  String get adminServerPathWeb => 'വെബ്';

  @override
  String get adminNoServerPathsReturned =>
      'ഈ സെർവർ തിരികെ നൽകിയ സെർവർ പാതകളൊന്നും.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ഉപയോഗിച്ചു';
  }

  @override
  String get userActivity => 'ഉപയോക്തൃ പ്രവർത്തനം';

  @override
  String get systemEvents => 'സിസ്റ്റം ഇവൻ്റുകൾ';

  @override
  String get needsAttention => 'ശ്രദ്ധ ആവശ്യമാണ്';

  @override
  String get homeVideos => 'ഹോം വീഡിയോകൾ';

  @override
  String get mixedContent => 'സമ്മിശ്ര ഉള്ളടക്കം';

  @override
  String get homeVideosAndPhotos => 'ഹോം വീഡിയോകളും ഫോട്ടോകളും';

  @override
  String get mixedMoviesAndShows => 'മിക്സഡ് സിനിമകളും ഷോകളും';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'റെക്കോർഡിംഗുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension ആർക്കൈവിനുള്ളിൽ ചിത്ര പേജുകളൊന്നും കണ്ടെത്തിയില്ല.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'ഉൾച്ചേർത്ത റെൻഡറർ പരാജയപ്പെട്ടു ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB റെൻഡറർ പരാജയപ്പെട്ടു ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'വായനക്കാരന് പ്രാദേശിക ഫയൽ നഷ്‌ടമായി: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri എന്നതിൽ നിന്ന് ബുക്ക് ഡാറ്റ തുറക്കുമ്പോൾ HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'വായിക്കാനാകുന്ന ബുക്ക് എൻഡ് പോയിൻ്റ് ലഭ്യമല്ല';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'പിന്തുണയ്ക്കാത്ത കോമിക് ആർക്കൈവ് ഫോർമാറ്റ്: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR എക്‌സ്‌ട്രാക്ഷൻ പ്ലഗിൻ ഈ പ്ലാറ്റ്‌ഫോമിൽ ലഭ്യമല്ല.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr ആർക്കൈവ് എക്‌സ്‌ട്രാക്‌റ്റുചെയ്യുന്നതിൽ പരാജയപ്പെട്ടു.';

  @override
  String get cb7ExtractionUnavailable =>
      'ഈ പ്ലാറ്റ്‌ഫോമിൽ CB7 എക്‌സ്‌ട്രാക്ഷൻ ലഭ്യമല്ല.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 എക്‌സ്‌ട്രാക്ഷൻ പ്ലഗിൻ ഈ പ്ലാറ്റ്‌ഫോമിൽ ലഭ്യമല്ല.';

  @override
  String get autoHdrSwitching => 'യാന്ത്രിക HDR സ്വിച്ചിംഗ്';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR വീഡിയോ പ്ലേബാക്കിനായി HDR സ്വയമേവ പ്രവർത്തനക്ഷമമാക്കുകയും പുറത്തുകടക്കുമ്പോൾ ഡിസ്പ്ലേ മോഡ് പുനഃസ്ഥാപിക്കുകയും ചെയ്യുക.';

  @override
  String get whenFullscreen => 'ഫുൾസ്ക്രീൻ ആയിരിക്കുമ്പോൾ';

  @override
  String get changeArtwork => 'ആർട്ട്‌വർക്ക് മാറ്റുക';

  @override
  String get missing => 'കാണുന്നില്ല';

  @override
  String get clearAllArtworkButton => 'എല്ലാ ആർട്ട്‌വർക്കും മായ്ക്കണോ?';

  @override
  String get clearAllArtworkWarning =>
      'ഡൗൺലോഡ് ചെയ്ത എല്ലാ ആർട്ട്‌വർക്കും മായ്ക്കണമെന്ന് ഉറപ്പാണോ?';

  @override
  String get confirmClear => 'മായ്ക്കൽ സ്ഥിരീകരിക്കുക';

  @override
  String confirmClearMessage(String itemType) {
    return 'ഈ $itemType മായ്ക്കണമെന്ന് ഉറപ്പാണോ?';
  }

  @override
  String get uploadButton => 'അപ്‌ലോഡ് ചെയ്യണോ?';

  @override
  String get resolutionLabel => 'റെസലൂഷൻ: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'ഇന്റർഫേസ് ഭാഷയിൽ മാത്രം ആർട്ട്‌വർക്ക് കാണിക്കുക';

  @override
  String get confirmClearAll => 'എല്ലാം മായ്ക്കൽ സ്ഥിരീകരിക്കുക';

  @override
  String get imageUploadSuccess => 'ചിത്രം വിജയകരമായി അപ്‌ലോഡ് ചെയ്തു!';

  @override
  String imageUploadFailed(String error) {
    return 'ചിത്രം അപ്‌ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'ചിത്രം സജ്ജമാക്കാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'ചിത്രം ഇല്ലാതാക്കാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'എല്ലാ ആർട്ട്‌വർക്കും മായ്ക്കാൻ കഴിഞ്ഞില്ല: $error';
  }

  @override
  String get yes => 'അതെ';

  @override
  String get posterCategory => 'പോസ്റ്റർ';

  @override
  String get backdropsCategory => 'ബാക്ക്‌ഡ്രോപ്പുകൾ';

  @override
  String get bannerCategory => 'ബാനർ';

  @override
  String get logoCategory => 'ലോഗോ';

  @override
  String get thumbnailCategory => 'തംബ്‌നെയിൽ';

  @override
  String get artCategory => 'ആർട്ട്';

  @override
  String get discArtCategory => 'ഡിസ്ക് ആർട്ട്';

  @override
  String get screenshotCategory => 'സ്ക്രീൻഷോട്ട്';

  @override
  String get boxCoverCategory => 'ബോക്സ് കവർ';

  @override
  String get boxRearCoverCategory => 'ബോക്സ് പിൻ കവർ';

  @override
  String get menuArtCategory => 'മെനു ആർട്ട്';

  @override
  String get confirmItemPoster => 'പോസ്റ്റർ';

  @override
  String get confirmItemBackdrop => 'ബാക്ക്‌ഡ്രോപ്പ്';

  @override
  String get confirmItemBanner => 'ബാനർ';

  @override
  String get confirmItemLogo => 'ലോഗോ';

  @override
  String get confirmItemThumbnail => 'തംബ്‌നെയിൽ';

  @override
  String get confirmItemArt => 'ആർട്ട്';

  @override
  String get confirmItemDiscArt => 'ഡിസ്ക് ആർട്ട്';

  @override
  String get confirmItemScreenshot => 'സ്ക്രീൻഷോട്ട്';

  @override
  String get confirmItemBoxCover => 'ബോക്സ് കവർ';

  @override
  String get confirmItemBoxRearCover => 'ബോക്സ് പിൻ കവർ';

  @override
  String get confirmItemMenuArt => 'മെനു ആർട്ട്';

  @override
  String get resolutionAll => 'എല്ലാം';

  @override
  String get resolutionHigh => 'ഉയർന്നത് (1080p+)';

  @override
  String get resolutionMedium => 'ഇടത്തരം (720p)';

  @override
  String get resolutionLow => 'കുറഞ്ഞത് (<720p)';

  @override
  String get sources => 'ഉറവിടങ്ങൾ';

  @override
  String get audiobookChapters => 'അധ്യായങ്ങൾ';

  @override
  String get audiobookBookmarks => 'ബുക്ക്മാർക്കുകൾ';

  @override
  String get audiobookNotes => 'കുറിപ്പുകൾ';

  @override
  String get audiobookQueue => 'ക്യൂ';

  @override
  String get audiobookTimeline => 'ടൈംലൈൻ';

  @override
  String get audiobookTimelineEmpty => 'ടൈംലൈൻ ശൂന്യമാണ്';

  @override
  String get audiobookFocusedTimeline => 'കേന്ദ്രീകൃത ടൈംലൈൻ';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'ബുക്ക്മാർക്കുകൾ എക്സ്പോർട്ട് ചെയ്യുക';

  @override
  String get audiobookExportNotes => 'കുറിപ്പുകൾ എക്സ്പോർട്ട് ചെയ്യുക';

  @override
  String get audiobookExportAll => 'എല്ലാം എക്സ്പോർട്ട് ചെയ്യുക';

  @override
  String audiobookExportSuccess(String path) {
    return '$path ലേക്ക് എക്സ്പോർട്ട് ചെയ്തു';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'എക്സ്പോർട്ട് പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get audiobookLyrics => 'വരികൾ';

  @override
  String get audiobookAddBookmark => 'ബുക്ക്മാർക്ക് ചേർക്കുക';

  @override
  String get audiobookAddNote => 'കുറിപ്പ് ചേർക്കുക';

  @override
  String get audiobookEditNote => 'കുറിപ്പ് എഡിറ്റ് ചെയ്യുക';

  @override
  String get audiobookNoteHint => 'ഈ നിമിഷത്തിനായി ഒരു കുറിപ്പ് എഴുതുക';

  @override
  String get audiobookSleepTimer => 'സ്ലീപ്പ് ടൈമർ';

  @override
  String get audiobookSleepOff => 'ഓഫ്';

  @override
  String get audiobookSleepEndOfChapter => 'അധ്യായത്തിന്റെ അവസാനം';

  @override
  String get audiobookSleepCustom => 'ഇഷ്ടാനുസൃതം';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining ബാക്കി';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മിനി',
      one: '1 മിനി',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'പ്ലേബാക്ക് വേഗത';

  @override
  String get audiobookRemainingTime => 'ബാക്കി';

  @override
  String get audiobookElapsedTime => 'കഴിഞ്ഞത്';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$secondsസെ പിന്നോട്ട്';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$secondsസെ മുന്നോട്ട്';
  }

  @override
  String get audiobookPreviousChapter => 'മുൻ അധ്യായം';

  @override
  String get audiobookNextChapter => 'അടുത്ത അധ്യായം';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total ൽ അധ്യായം $current';
  }

  @override
  String get audiobookNoChapters => 'അധ്യായങ്ങളൊന്നുമില്ല';

  @override
  String get audiobookNoBookmarks => 'ഇതുവരെ ബുക്ക്മാർക്കുകളൊന്നുമില്ല';

  @override
  String get audiobookNoNotes => 'ഇതുവരെ കുറിപ്പുകളൊന്നുമില്ല';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position ൽ ബുക്ക്മാർക്ക് ചേർത്തു';
  }

  @override
  String get audiobookSpeedReset => '1.0x ലേക്ക് പുനഃസജ്ജമാക്കുക';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'സംരക്ഷിക്കുക';

  @override
  String get audiobookCancel => 'റദ്ദാക്കുക';

  @override
  String get audiobookDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get subtitlePreferencesDescription =>
      'സബ്ടൈറ്റിൽ മോഡുകൾ, ഡിഫോൾട്ട് ഭാഷകൾ, രൂപഭാവം, റെൻഡറിംഗ് ഓപ്ഷനുകൾ എന്നിവ മാറ്റുക.';

  @override
  String get subtitleRendering => 'സബ്ടൈറ്റിൽ റെൻഡറിംഗ്';

  @override
  String get displayOptions => 'ഡിസ്പ്ലേ ഓപ്ഷനുകൾ';

  @override
  String get releaseDateAscending => 'റിലീസ് തീയതി (ആരോഹണം)';

  @override
  String get releaseDateDescending => 'റിലീസ് തീയതി (അവരോഹണം)';

  @override
  String get groupContributions => 'സംഭാവനകൾ ഗ്രൂപ്പ് ചെയ്യുക';

  @override
  String get groupMultipleRoles => 'ഒന്നിലധികം റോളുകൾ ഗ്രൂപ്പ് ചെയ്യുക';

  @override
  String get libraryWriteAccessWarningTitle =>
      'ലൈബ്രറി റൈറ്റ് ആക്സസ് മുന്നറിയിപ്പ്';

  @override
  String get libraryWriteAccessHowToFix => 'ഇത് എങ്ങനെ പരിഹരിക്കാം:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. സെർവറിലെ നിങ്ങളുടെ മീഡിയ ലൈബ്രറി ഫോൾഡറുകൾക്കായി Jellyfin സേവന ഉപയോക്താവിന് (ഉദാ. jellyfin അല്ലെങ്കിൽ Docker PUID/PGID) റൈറ്റ് അനുമതികൾ നൽകുക.\n\n2. അല്ലെങ്കിൽ, നിങ്ങളുടെ Jellyfin ഡാഷ്ബോർഡ് -> Libraries ലേക്ക് പോയി, ഈ ലൈബ്രറി എഡിറ്റ് ചെയ്യുക, Jellyfin ന്റെ ആന്തരിക ഡാറ്റാബേസിൽ ആർട്ട്‌വർക്ക് സംഭരിക്കാൻ \'Save artwork into media folders\' പ്രവർത്തനരഹിതമാക്കുക.';

  @override
  String get dismiss => 'ഒഴിവാക്കുക';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'നിങ്ങളുടെ \"$libraryName\" ലൈബ്രറി ആർട്ട്‌വർക്ക് നേരിട്ട് മീഡിയ ഫോൾഡറുകളിൽ സംരക്ഷിക്കാൻ കോൺഫിഗർ ചെയ്തിരിക്കുന്നു (\'Save artwork into media folders\' പ്രവർത്തനക്ഷമമാണ്). എന്നിരുന്നാലും, Jellyfin റൈറ്റ് ആക്സസ് പരീക്ഷിച്ചു, ഈ ഡയറക്ടറിയിലേക്ക് ഫയലുകൾ എഴുതാൻ അനുമതിയില്ല:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin ആർട്ട്‌വർക്ക് അപ്ഡേറ്റ് ചെയ്യുന്നതിൽ പരാജയപ്പെട്ടതായി തോന്നുന്നു. നിങ്ങളുടെ ലൈബ്രറി ആർട്ട്‌വർക്ക് നേരിട്ട് മീഡിയ ഫോൾഡറുകളിൽ സംരക്ഷിക്കാൻ കോൺഫിഗർ ചെയ്തിരിക്കുന്നു (\'Save artwork into media folders\' പ്രവർത്തനക്ഷമമാണ്). Jellyfin സെർവർ പ്രോസസിന് നിങ്ങളുടെ മീഡിയ ഡയറക്ടറികളിലേക്ക് ഫയലുകൾ എഴുതാൻ അനുമതിയില്ലാത്തപ്പോൾ ഈ പിശക് സാധാരണയായി സംഭവിക്കുന്നു.';

  @override
  String get replay => 'വീണ്ടും പ്ലേ ചെയ്യുക';

  @override
  String get fileInformation => 'ഫയൽ വിവരം';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'വലുപ്പം: $size  •  ഫോർമാറ്റ്: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'എല്ലാ ($count) ഓഡിയോ ട്രാക്കുകളും കാണിക്കുക';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'എല്ലാ ($count) സബ്ടൈറ്റിൽ ട്രാക്കുകളും കാണിക്കുക';
  }

  @override
  String get checkingDirectPlay => 'ഡയറക്റ്റ് പ്ലേ കഴിവ് പരിശോധിക്കുന്നു...';

  @override
  String get directPlayCapabilityLabel => 'ഡയറക്റ്റ് പ്ലേ കഴിവ്: ';

  @override
  String get forced => 'ഫോഴ്സ്ഡ്';

  @override
  String get transcodeContainerNotSupported =>
      'കണ്ടെയ്നർ ഫോർമാറ്റ് പ്ലേയർ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'വീഡിയോ കോഡെക് പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'ഓഡിയോ കോഡെക് പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'സബ്ടൈറ്റിൽ ഫോർമാറ്റ് പിന്തുണയ്ക്കുന്നില്ല (ബേണിംഗ് ആവശ്യമാണ്).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ഓഡിയോ പ്രൊഫൈൽ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'വീഡിയോ പ്രൊഫൈൽ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'വീഡിയോ ലെവൽ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'ഈ ഉപകരണം വീഡിയോ റെസലൂഷൻ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'വീഡിയോ ബിറ്റ് ഡെപ്ത് പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'വീഡിയോ ഫ്രെയിംറേറ്റ് പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ഫയൽ ബിറ്റ്റേറ്റ് പ്ലേയർ സ്ട്രീമിംഗ് പരിധി കവിയുന്നു.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'വീഡിയോ ബിറ്റ്റേറ്റ് സ്ട്രീമിംഗ് പരിധി കവിയുന്നു.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ഓഡിയോ ബിറ്റ്റേറ്റ് സ്ട്രീമിംഗ് പരിധി കവിയുന്നു.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ഓഡിയോ ചാനലുകളുടെ എണ്ണം പിന്തുണയ്ക്കുന്നില്ല.';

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
  String get sortAlphabetical => 'അക്ഷരമാലാക്രമം';

  @override
  String get sortReleaseAscending => 'റിലീസ് ക്രമം (ആരോഹണം)';

  @override
  String get sortReleaseDescending => 'റിലീസ് ക്രമം (അവരോഹണം)';

  @override
  String get sortCustomDragDrop => 'ഇഷ്ടാനുസൃതം (വലിച്ചിടുക)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'പ്ലേലിസ്റ്റ് അടുക്കൽ ഓപ്ഷനുകൾ';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'അടുക്കൽ പുനഃസജ്ജമാക്കുക';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode വീണ്ടും കാണുക';
  }

  @override
  String get rewatchPlaylist => 'പ്ലേലിസ്റ്റ് വീണ്ടും കാണുക';

  @override
  String get noSubtitlesFound => 'സബ്ടൈറ്റിലുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get adminControls => 'അഡ്മിൻ നിയന്ത്രണങ്ങൾ';

  @override
  String get impellerRendering => 'റെൻഡറിംഗ് എഞ്ചിൻ (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'സുഗമമായ ആനിമേഷനുകൾക്കും കുറഞ്ഞ സ്റ്റട്ടറിനുമായുള്ള Flutter-ന്റെ ആധുനിക GPU റെൻഡററാണ് Impeller. ചില TV ബോക്സുകളിലും പഴയ GPU-കളിലും ഇത് ഗ്ലിച്ചുകൾക്കോ കറുത്ത വീഡിയോയ്ക്കോ കാരണമായേക്കാം; അവ കാണുകയാണെങ്കിൽ ഇത് ഓഫ് ചെയ്യുക. ഓട്ടോമാറ്റിക് നിങ്ങളുടെ ഉപകരണത്തിനുള്ള മികച്ച ഡിഫോൾട്ട് തിരഞ്ഞെടുക്കുന്നു. പ്രയോഗിക്കാൻ Moonfin പുനരാരംഭിക്കുക.';

  @override
  String get impellerAuto => 'ഓട്ടോമാറ്റിക്';

  @override
  String get impellerOn => 'ഓൺ';

  @override
  String get impellerOff => 'ഓഫ്';

  @override
  String get impellerRestartTitle => 'പുനരാരംഭിക്കൽ ആവശ്യമാണ്';

  @override
  String get impellerRestartMessage =>
      'റെൻഡറിംഗ് എഞ്ചിൻ മാറ്റാൻ Moonfin പുനരാരംഭിക്കേണ്ടതുണ്ട്. ഇപ്പോൾ ആപ്പ് അടയ്ക്കുക, തുടർന്ന് പ്രയോഗിക്കാൻ അത് വീണ്ടും തുറക്കുക.';

  @override
  String get impellerCloseNow => 'ഇപ്പോൾ ആപ്പ് അടയ്ക്കുക';

  @override
  String get adminRefreshLibrary => 'ലൈബ്രറി പുതുക്കുക';

  @override
  String get adminRefreshAllLibraries => 'എല്ലാ ലൈബ്രറികളും പുതുക്കുക';

  @override
  String get adminRepoSortDateOldest => 'ചേർത്ത തീയതി (പഴയത് ആദ്യം)';

  @override
  String get adminRepoSortDateNewest => 'ചേർത്ത തീയതി (പുതിയത് ആദ്യം)';

  @override
  String get adminRepoSortNameAsc => 'അക്ഷരമാലാക്രമം (A മുതൽ Z വരെ)';

  @override
  String get adminRepoSortNameDesc => 'അക്ഷരമാലാക്രമം (Z മുതൽ A വരെ)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'സെർവർ അനലിറ്റിക്സ് ലോഡ് ചെയ്യുന്നു... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'സോഴ്സുമായി പൊരുത്തപ്പെടുത്തുക';

  @override
  String get imdbTop250Movies => 'IMDb ടോപ്പ് 250 സിനിമകൾ';

  @override
  String get imdbTop250TvShows => 'IMDb ടോപ്പ് 250 ടിവി ഷോകൾ';

  @override
  String get imdbMostPopularMovies => 'IMDb ഏറ്റവും ജനപ്രിയ സിനിമകൾ';

  @override
  String get imdbMostPopularTvShows => 'IMDb ഏറ്റവും ജനപ്രിയ ടിവി ഷോകൾ';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb ഏറ്റവും കുറഞ്ഞ റേറ്റിംഗുള്ള സിനിമകൾ';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb ഏറ്റവും ഉയർന്ന റേറ്റിംഗുള്ള ഇംഗ്ലീഷ് സിനിമകൾ';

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
  String get playlistTypeVideo => 'വീഡിയോ';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'ഓഡിയോബുക്ക്';

  @override
  String get playlistTypeBook => 'പുസ്തകം';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'ഓഡിയോ പ്ലേലിസ്റ്റുകൾ';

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
  String get filterTrailers => 'ട്രെയിലറുകൾ';

  @override
  String get filterExtras => 'എക്സ്ട്രാകൾ';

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
  String get seerrOriginalLanguage => 'യഥാർത്ഥ ഭാഷ';

  @override
  String get seerrRuntime => 'പ്രവർത്തനസമയം';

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
  String get setupStyleClassic => 'ക്ലാസിക്';

  @override
  String get setupStyleModern => 'മോഡേൺ';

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
  String get setupStylePremiere => 'പ്രീമിയർ';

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
  String get autoDownloadKeepAll => 'എല്ലാം';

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
  String get autoDownloadDeleteNever => 'ഒരിക്കലും';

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
  String get downloadNotificationRunning => 'ഡൗൺലോഡ് ചെയ്യുന്നു';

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
  String get animationSpeedMedium => 'ഇടത്തരം';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'ഓഫ്';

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
  String get bottomNavbarTabsAutomatic => 'ഓട്ടോമാറ്റിക്';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'ലഭ്യമാണ്';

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
  String get integrations => 'സംയോജനങ്ങൾ';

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
  String get settingsAdvancedSection => 'വിപുലമായ';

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
  String get playlistSortReleaseDate => 'റിലീസ് തീയതി';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'പ്രവർത്തനസമയം';

  @override
  String get playlistSortLastPlayed => 'അവസാനം കളിച്ചത്';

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
  String get librarySortAlbum => 'ആൽബം';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'തരം';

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
  String get detailsBackdropFit => 'അനുയോജ്യം';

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
  String get recordPromptNow => 'ഇപ്പോൾ';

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
  String get siloApproveSignInApprove => 'അംഗീകരിക്കുക';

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
  String get calendarSettingsView => 'കാണുക';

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
  String get calendarSettingsSpecials => 'വിശേഷങ്ങൾ';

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
  String get calendarSettingsColorByType => 'ടൈപ്പ് ചെയ്യുക';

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
  String get calendarSettingsActions => 'പ്രവർത്തനങ്ങൾ';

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
  String get afterHoursPlay => 'പ്ലേ ചെയ്യുക';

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
  String get afterHoursStart => 'ആരംഭം';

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
  String get afterHoursCastStatic => 'സ്ഥിരം';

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
  String get topNavbarStyleClassic => 'ക്ലാസിക്';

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
  String get sidebarStyleClassic => 'ക്ലാസിക്';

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
  String get sharedKeep => 'സൂക്ഷിക്കുക';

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
  String get originalTitleModeOff => 'ഓഫ്';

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
  String get readerThemeOriginal => 'ഒറിജിനൽ';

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
  String get readerFontMono => 'മോണോ';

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
  String get readerFontBook => 'പുസ്തകം';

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
