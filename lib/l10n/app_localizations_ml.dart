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
  String get animeMarkerFiller => 'ഫില്ലർ';

  @override
  String get animeMarkerMixed => 'സമ്മിശ്രം';

  @override
  String get animeMarkerAnimeCanon => 'ആനിമെ കാനൺ';

  @override
  String get animeMarkerMangaCanon => 'മാംഗ കാനൺ';

  @override
  String get animeMarkerSubbed => 'സബ്ബ്ഡ്';

  @override
  String get animeMarkerDubbed => 'ഡബ്ബ്ഡ്';

  @override
  String get animeMarkerSubbedAndDubbed => 'സബ്ബ്ഡ്/ഡബ്ബ്ഡ്';

  @override
  String get animeMarkerSubbedShort => 'സബ്';

  @override
  String get animeMarkerDubbedShort => 'ഡബ്';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'സബ്/ഡബ്';

  @override
  String get animeMarkerPending => 'തീർപ്പാക്കാത്തത്';

  @override
  String get animeMarkerRecap => 'റീക്യാപ്';

  @override
  String get interfaceLanguage => 'ഇന്റർഫേസ് ഭാഷ';

  @override
  String get systemLanguageDefault => 'സിസ്റ്റം ഡിഫോൾട്ട്';

  @override
  String get signIn => 'സൈൻ ഇൻ';

  @override
  String get signingIn => 'സൈൻ ഇൻ ചെയ്യുന്നു...';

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
      'അല്ലെങ്കിൽ നിങ്ങളുടെ സെർവറിൽ സൈൻ ഇൻ ചെയ്തിട്ടുള്ള ഫോൺ ഉപയോഗിച്ച് ഇത് സ്കാൻ ചെയ്യുക';

  @override
  String get quickConnectTapOrScanHint =>
      'ബ്രൗസറിൽ അംഗീകരിക്കാൻ ടാപ്പ് ചെയ്യുക, അല്ലെങ്കിൽ മറ്റൊരു ഉപകരണം ഉപയോഗിച്ച് ഇത് സ്കാൻ ചെയ്യുക';

  @override
  String get timesUpTitle => 'സമയം കഴിഞ്ഞു';

  @override
  String get timesUpMessage => 'ഈ അക്കൗണ്ട് ഇപ്പോൾ ലഭ്യമല്ല.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name ന്റെ അക്കൗണ്ട് ഇപ്പോൾ ലഭ്യമല്ല.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes മിനിറ്റിൽ തിരിച്ചെത്തും',
      one: '$minutes മിനിറ്റിൽ തിരിച്ചെത്തും',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'ഇന്ന് $time ന് നിങ്ങൾക്ക് ഇത് വീണ്ടും ഉപയോഗിക്കാം.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'നാളെ $time ന് നിങ്ങൾക്ക് ഇത് വീണ്ടും ഉപയോഗിക്കാം.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return '$day $time ന് നിങ്ങൾക്ക് ഇത് വീണ്ടും ഉപയോഗിക്കാം.';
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
      'ഈ അക്കൗണ്ട് ഉപയോഗിച്ച് ഇപ്പോൾ സൈൻ ഇൻ ചെയ്യാനാകില്ല. അനുവദിച്ച സമയത്തിന് പുറത്താകാം, ലോക്ക് ചെയ്തിരിക്കാം, അല്ലെങ്കിൽ പ്രവർത്തനരഹിതമാക്കിയിരിക്കാം. പിന്നീട് വീണ്ടും ശ്രമിക്കുക അല്ലെങ്കിൽ അഡ്മിനിസ്ട്രേറ്ററെ സമീപിക്കുക.';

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
  String get signedInOnThisDevice => 'ഈ ഉപകരണത്തിൽ സൈൻ ഇൻ ചെയ്തിട്ടുണ്ട്';

  @override
  String get pinRequired => 'PIN ആവശ്യമാണ്';

  @override
  String get passwordRequired => 'പാസ്വേഡ് ആവശ്യമാണ്';

  @override
  String continueAsUser(String name) {
    return '$name ആയി തുടരുക';
  }

  @override
  String switchToUser(String name) {
    return '$name ലേക്ക് മാറുക';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server സെർവറിൽ $user ആയി സൈൻ ഇൻ ചെയ്തിരിക്കുന്നു';
  }

  @override
  String get accountActive => 'സജീവമാണ്';

  @override
  String get profilePictureChange => 'ചിത്രം മാറ്റുക';

  @override
  String get profilePictureRemove => 'ചിത്രം നീക്കം ചെയ്യുക';

  @override
  String get profilePictureEditHint => 'പ്രൊഫൈൽ ചിത്രം മാറ്റുക';

  @override
  String profilePictureUnsupported(String server) {
    return '$server ൽ ഈ ചിത്രം പ്രൊഫൈൽ ചിത്രമായി ഉപയോഗിക്കാനാകില്ല';
  }

  @override
  String get profilePictureFailed => 'പ്രൊഫൈൽ ചിത്രം പുതുക്കാനായില്ല';

  @override
  String get avatarPickerTitle => 'അവതാർ തിരഞ്ഞെടുക്കുക';

  @override
  String get avatarPickerSubtitle =>
      'ഇതായിരിക്കും ഈ സെർവറിലെ നിങ്ങളുടെ പ്രൊഫൈൽ ചിത്രം.';

  @override
  String get avatarPickerPeople => 'ആളുകൾ';

  @override
  String get avatarPickerAnimals => 'മൃഗങ്ങൾ';

  @override
  String get avatarPickerUse => 'ഈ അവതാർ ഉപയോഗിക്കുക';

  @override
  String get avatarPickerUpdated => 'പ്രൊഫൈൽ ചിത്രം പുതുക്കി';

  @override
  String get avatarPickerUploadPhoto => 'ഫോട്ടോ അപ്ലോഡ് ചെയ്യുക';

  @override
  String get avatarPickerNow => 'ഇപ്പോൾ';

  @override
  String get avatarPickerNew => 'പുതിയത്';

  @override
  String get avatarPickerYourPicture => 'നിങ്ങളുടെ ഇപ്പോഴത്തെ ചിത്രം';

  @override
  String get avatarPickerKeepCurrent => 'നിലവിലെ ചിത്രം നിലനിർത്തുക';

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
    return '$themeName ന്റെ ലേഔട്ട് ഓണായിരിക്കുമ്പോൾ സംഗീതം, പുസ്തകങ്ങൾ, പ്ലേലിസ്റ്റുകൾ എന്നിവയ്ക്കായി ഉപയോഗിക്കുന്നു';
  }

  @override
  String get detailScreenStyleMoonfin => 'ക്ലാസിക്';

  @override
  String get detailScreenStyleModern => 'മോഡേൺ';

  @override
  String get detailScreenStyleSpotlight => 'സ്പോട്ട്ലൈറ്റ്';

  @override
  String get spotlightMoreActions => 'കൂടുതൽ പ്രവർത്തനങ്ങൾ';

  @override
  String get spotlightCastCrewStudios =>
      'അഭിനേതാക്കൾ, അണിയറപ്രവർത്തകർ, സ്റ്റുഡിയോകൾ';

  @override
  String get spotlightChaptersExtras => 'അധ്യായങ്ങളും അധിക ഉള്ളടക്കവും';

  @override
  String get spotlightFileDetails => 'ഫയൽ വിശദാംശങ്ങൾ';

  @override
  String get spotlightSimilarRecommendations => 'സമാനമായവയും ശുപാർശകളും';

  @override
  String get spotlightSeasonsEpisodes => 'സീസണുകളും എപ്പിസോഡുകളും';

  @override
  String get spotlightMoreEpisodes => 'കൂടുതൽ എപ്പിസോഡുകൾ';

  @override
  String get spotlightFilmography => 'സിനിമകളുടെ പട്ടിക';

  @override
  String get spotlightCollectionsCard => 'ശേഖരങ്ങൾ';

  @override
  String get spotlightPlaylistOrder => 'പ്ലേലിസ്റ്റ് ക്രമം';

  @override
  String get spotlightMoviesAndShows => 'സിനിമകളും പരമ്പരകളും';

  @override
  String get spotlightSimilarSeerr => 'സമാനമായവ (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'ശുപാർശകൾ (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേർ',
      one: '$count വ്യക്തി',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വസ്തുതകൾ',
      one: '$count വസ്തുത',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ടാഗുകൾ',
      one: '$count ടാഗ്',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സ്റ്റുഡിയോകൾ',
      one: '$count സ്റ്റുഡിയോ',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അധ്യായങ്ങൾ',
      one: '$count അധ്യായം',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അധിക ഫീച്ചറുകൾ',
      one: '$count അധിക ഫീച്ചർ',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സീസണുകൾ',
      one: '$count സീസൺ',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എപ്പിസോഡുകൾ',
      one: '$count എപ്പിസോഡ്',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സിനിമകൾ',
      one: '$count സിനിമ',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പരമ്പരകൾ',
      one: '$count പരമ്പര',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ട്രാക്കുകൾ',
      one: '$count ട്രാക്ക്',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ',
      one: '$count ഇനം',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ആൽബങ്ങൾ',
      one: '$count ആൽബം',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ശേഖരങ്ങൾ',
      one: '$count ശേഖരം',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ടൈറ്റിലുകൾ',
      one: '$count ടൈറ്റിൽ',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'മിനിമലിസ്റ്റ്';

  @override
  String get detailScreenStyleStage => 'സ്റ്റേജ്';

  @override
  String get detailScreenStylePremiere => 'പ്രീമിയർ';

  @override
  String get detailScreenStyleQuickLook => 'ദ്രുത നോട്ടം';

  @override
  String get detailScreenStyleFrost => 'ഫ്രോസ്റ്റ്';

  @override
  String get detailScreenStyleMarquee => 'മാർക്വീ';

  @override
  String get quickLookOpenFullPage => 'പൂർണ്ണ പേജ് തുറക്കുക';

  @override
  String get quickLookBackToClose => 'അടയ്ക്കാൻ തിരികെ അമർത്തുക';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total ൽ $played';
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
  String get detailShowFullDate => 'മുഴുവൻ തീയതിയും കാണിക്കുക';

  @override
  String get detailShowFullDateSubtitle =>
      'വിശദാംശ പേജുകളിൽ വർഷം മാത്രമല്ലാതെ മുഴുവൻ റിലീസ് തീയതിയോ സംപ്രേഷണ തീയതിയോ കാണിക്കുക';

  @override
  String get recommendationSystem => 'ശുപാർശ സംവിധാനം';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends ലോക്കൽ-ലൈബ്രറി അൽഗോരിതം അല്ലെങ്കിൽ ഓൺലൈൻ TMDb യുടെ സാമ്യതാ മെട്രിക്സ് ഉപയോഗിക്കുക. ശ്രദ്ധിക്കുക: ഓൺലൈൻ ശുപാർശകൾക്ക് Seerr സംയോജനം ആവശ്യമാണ്.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'സെർവർ ശുപാർശകൾ';

  @override
  String get recommendationSystemTmdb => 'TMDb സാമ്യത';

  @override
  String get recommendationSystemHybrid => 'ഹൈബ്രിഡ്';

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
  String get appIcon => 'ആപ്പ് ഐക്കൺ';

  @override
  String get appIconClassic => 'ക്ലാസിക്';

  @override
  String get appIconDeepSea => 'ആഴക്കടൽ';

  @override
  String get appIconPearl => 'മുത്ത്';

  @override
  String get appIconAurora => 'അറോറ';

  @override
  String get appIconDusk => 'സന്ധ്യ';

  @override
  String get appIconEmber => 'തീക്കനൽ';

  @override
  String get appIconLagoon => 'ലഗൂൺ';

  @override
  String get appIconGilded => 'സുവർണ്ണം';

  @override
  String get appIconNeon => 'നിയോൺ';

  @override
  String get appIconGraphite => 'ഗ്രാഫൈറ്റ്';

  @override
  String get appIconBlossom => 'പൂക്കാലം';

  @override
  String get appIconStarlight => 'നക്ഷത്രവെളിച്ചം';

  @override
  String get appIconAndroidCloses =>
      'ഐക്കൺ മാറ്റാനായി Moonfin അടയും. പുതിയ ഐക്കണിൽ നിന്ന് വീണ്ടും തുറക്കുക.';

  @override
  String get interfaceStyleAutomatic => 'ഓട്ടോമാറ്റിക്';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'ഇന്റർഫേസ് ലേഔട്ട്';

  @override
  String get interfaceLayoutSubtitle =>
      'ഈ ഉപകരണം തെറ്റായി തിരിച്ചറിയുകയാണെങ്കിൽ കണ്ടെത്തിയ ലേഔട്ട് മാറ്റുക. മാറ്റങ്ങൾ പ്രാബല്യത്തിൽ വരാൻ Moonfin പുനരാരംഭിക്കുക.';

  @override
  String get interfaceLayoutAutomatic => 'ഓട്ടോമാറ്റിക്';

  @override
  String get interfaceLayoutTv => 'ടി.വി';

  @override
  String get interfaceLayoutDesktop => 'ഡെസ്ക്ടോപ്പ്';

  @override
  String get interfaceLayoutPhone => 'ഫോൺ';

  @override
  String get glassQuality => 'ഗ്ലാസ് ഗുണനിലവാരം';

  @override
  String get oledMode => 'OLED മോഡ്';

  @override
  String get oledModeSubtitle =>
      'കറുപ്പ് നിറം കൂടുതൽ ആഴമുള്ളതാക്കുകയും ചിത്രങ്ങളുടെ മികവ് കൂട്ടുകയും ചെയ്യുന്നു. OLED ഡിസ്പ്ലേകൾക്ക് ഏറ്റവും അനുയോജ്യം.';

  @override
  String get oledModeSubtle => 'നേരിയത്';

  @override
  String get oledModeVivid => 'മിഴിവുള്ളത്';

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
      'ഓട്ടോ ഈ ഉപകരണത്തിന്റെ ശേഷി വിലയിരുത്തി, മെമ്മറി കുറവുള്ള ഉപകരണങ്ങളിൽ കുറച്ച് ചിത്രങ്ങൾ മാത്രം സൂക്ഷിക്കുകയും ട്രെയിലറുകൾ നിശ്ചല ചിത്രങ്ങളായി നിലനിർത്തുകയും ചെയ്യുന്നു. അടുത്ത തവണ ആപ്പ് തുറക്കുമ്പോൾ ഇത് പൂർണ്ണമായി പ്രാബല്യത്തിൽ വരും.';

  @override
  String get performanceModeAuto => 'ഓട്ടോ';

  @override
  String get performanceModeStandard => 'സ്റ്റാൻഡേർഡ്';

  @override
  String get performanceModeReduced => 'റിഡ്യൂസ്ഡ്';

  @override
  String get rendererMode => 'റെൻഡറർ';

  @override
  String get rendererModeSubtitle =>
      'സുഗമമായി പ്രവർത്തിക്കുന്ന ഉപകരണങ്ങളിൽ ഓട്ടോ Impeller ഉപയോഗിക്കും, മറ്റുള്ളവയിൽ Skia ഉപയോഗിക്കും. ആനിമേഷനുകളോ വീഡിയോയോ ശരിയല്ലെന്ന് തോന്നുന്നുവെങ്കിൽ Skia തിരഞ്ഞെടുക്കുക. അടുത്ത തവണ തുറക്കുമ്പോൾ ഇത് പ്രാബല്യത്തിൽ വരും.';

  @override
  String get rendererModeAuto => 'ഓട്ടോ';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'ഈ ഉപകരണത്തിൽ പ്രകടനം \'കുറച്ചത്\' എന്ന് സജ്ജമാക്കിയിട്ടുള്ളതിനാൽ ഓഫാണ്';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'ആപ്പ് പുനരാരംഭിക്കാതെ തന്നെ Moonfin, Neon Pulse എന്നിവയ്ക്കിടയിൽ മാറുക';

  @override
  String get customThemeTitle => 'ഇഷ്ടാനുസൃത തീം';

  @override
  String get customThemeSubtitle =>
      'ഇഷ്ടാനുസൃത തീമുകൾ Moonfin-ൽ ഉടനീളം വിഷ്വൽ ഘടകങ്ങൾ മാറ്റുന്നു. നിങ്ങളുടെ ശൈലിക്ക് അനുയോജ്യമായ ഒന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get keyboardStyle => 'കീബോർഡ് ശൈലി';

  @override
  String get keyboardStyleDescription =>
      'നേറ്റീവ് നിങ്ങളുടെ TV-യുടെ സ്വന്തം കീബോർഡ് ഉപയോഗിക്കുന്നു. ക്ലാസിക് യഥാർത്ഥ Moonfin കീബോർഡാണ്. വലിയ കീകളുള്ള ഫ്രോസ്റ്റഡ് പാനലാണ് ഗ്ലാസ്. ഡോക്ക്ഡ് സ്ക്രീനിന്റെ താഴെ നിറയുകയും നിങ്ങൾ ടൈപ്പ് ചെയ്യുന്നത് കീകൾക്ക് മുകളിൽ കാണിക്കുകയും ചെയ്യുന്നു.';

  @override
  String get keyboardStyleNative => 'നേറ്റീവ്';

  @override
  String get keyboardStyleClassic => 'ക്ലാസിക്';

  @override
  String get keyboardStyleGlass => 'ഗ്ലാസ്';

  @override
  String get keyboardStyleDocked => 'താഴെ ഉറപ്പിച്ചത്';

  @override
  String get keyboardSpace => 'സ്പേസ്';

  @override
  String get keyboardHoldForAccents => 'ആക്സന്റുകൾക്കായി അമർത്തിപ്പിടിക്കുക';

  @override
  String get keyboardClose => 'അടയ്ക്കുക';

  @override
  String get controller => 'കൺട്രോളർ';

  @override
  String get gamepadNavigation => 'ഗെയിംപാഡ് നാവിഗേഷൻ';

  @override
  String get gamepadNavigationDescription =>
      'കണക്റ്റ് ചെയ്ത ഗെയിം കൺട്രോളർ ഉപയോഗിച്ച് ഫോക്കസ് മാറ്റാനും ഇനങ്ങൾ തിരഞ്ഞെടുക്കാനും അനുവദിക്കുക';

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
  String get signInWithPlex => 'Plex ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get plexLinkInstructions =>
      'ഏതെങ്കിലും ഉപകരണത്തിൽ plex.tv/link സന്ദർശിച്ച് ഈ കോഡ് നൽകുക';

  @override
  String get plexOpenLink => 'plex.tv/link തുറക്കുക';

  @override
  String get plexWaitingForApproval =>
      'നിങ്ങൾ കോഡ് അംഗീകരിക്കുന്നതിനായി കാത്തിരിക്കുന്നു...';

  @override
  String get plexSignInWithPassword => 'പാസ്വേഡ് ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get plexVerificationCode => 'സ്ഥിരീകരണ കോഡ്';

  @override
  String get plexNoServers => 'ഈ അക്കൗണ്ടിൽ Plex സെർവറുകളൊന്നും കണ്ടെത്തിയില്ല';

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
  String get gameOrientation => 'ഗെയിം ഓറിയന്റേഷൻ';

  @override
  String get gameOrientationSubtitle =>
      'ഗെയിമുകൾ കളിക്കുമ്പോഴുള്ള സ്ക്രീൻ ഓറിയന്റേഷൻ';

  @override
  String get landscape => 'ലാൻഡ്സ്കേപ്പ്';

  @override
  String get portrait => 'പോർട്രെയ്റ്റ്';

  @override
  String get gameEmulatorSettings => 'എമുലേറ്റർ ക്രമീകരണങ്ങൾ';

  @override
  String get gameNoCoreOptions =>
      'ഈ കോറിന് ക്രമീകരിക്കാവുന്ന ഓപ്ഷനുകളൊന്നുമില്ല.';

  @override
  String get gameHoldToOpenMenu => 'മെനു തുറക്കാൻ അമർത്തിപ്പിടിക്കുക';

  @override
  String get gameKeepPlaying => 'കളിക്കുന്നത് തുടരുക';

  @override
  String get gameSaveAndExit => 'സേവ് ചെയ്ത് പുറത്തുകടക്കുക';

  @override
  String get gameExitGame => 'ഗെയിമിൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get gameSavingBeforeExit => 'സേവ് ചെയ്യുന്നു…';

  @override
  String get gameSaveFailedStillPlaying =>
      'നിലവിലെ അവസ്ഥ സേവ് ചെയ്യാനായില്ല. കളി തുടരുന്നു.';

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
  String get seriesStatusUnreleased => 'റിലീസായിട്ടില്ല';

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
  String get uiScaleGrandparents => 'മുത്തശ്ശി-മുത്തച്ഛന്മാർ';

  @override
  String get uiScaleGreatGrandparents => 'മുതുമുത്തശ്ശന്മാർ';

  @override
  String get scrollDirection => 'സ്ക്രോൾ ദിശ';

  @override
  String get scrollDirectionVertical => 'ലംബം';

  @override
  String get scrollDirectionHorizontal => 'തിരശ്ചീനം';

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
  String get scrollToTop => 'മുകളിലേക്ക് സ്ക്രോൾ ചെയ്യുക';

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
  String get latestComics => 'ഏറ്റവും പുതിയ കോമിക്സുകൾ';

  @override
  String get comics => 'കോമിക്കുകൾ';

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
  String get bookFormatComic => 'കോമിക്';

  @override
  String get noBooksFound => 'ഈ രചയിതാവിനായി പുസ്‌തകങ്ങളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get noBooksFoundDescription =>
      'ഈ ലൈബ്രറിയിൽ ഇതുവരെ പുസ്തകങ്ങളോ ഓഡിയോബുക്കുകളോ കോമിക്കുകളോ ഒന്നുമില്ല.';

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
  String get additionalParts => 'അധിക ഭാഗങ്ങൾ';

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
  String get finalizingDownload => 'പൂർത്തിയാക്കുന്നു…';

  @override
  String get queuedDownload => 'ക്യൂവിൽ';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം കൂടി ക്യൂവിൽ',
      one: '$count എണ്ണം കൂടി ക്യൂവിൽ',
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
  String get goToAlbumOrArtist => 'ആൽബത്തിലേക്കോ കലാകാരനിലേക്കോ പോകുക';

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
    return 'ഇല്ലാതാക്കൽ പരാജയപ്പെട്ടു. പിശക്: $error';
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
  String get noOtherAudioTracks => 'മറ്റ് ഓഡിയോ ട്രാക്കുകൾ ഇല്ല';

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
  String get searchingSubtitles => 'സബ്ടൈറ്റിലുകൾ തിരയുന്നു…';

  @override
  String get fetchingSubtitles => 'സബ്ടൈറ്റിലുകൾ ലഭ്യമാക്കുന്നു';

  @override
  String get downloadingSubtitle => 'സബ്ടൈറ്റിൽ ഡൗൺലോഡ് ചെയ്യുന്നു…';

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
  String get downloadQualityHigh => 'ഉയർന്നത്';

  @override
  String get downloadQualityMedium => 'ഇടത്തരം';

  @override
  String get downloadQualityLow => 'താഴ്ന്നത്';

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
  String get downloadScopeTitle => 'എന്താണ് ഡൗൺലോഡ് ചെയ്യേണ്ടത്';

  @override
  String get downloadAllEpisodes => 'എല്ലാ എപ്പിസോഡുകളും';

  @override
  String get downloadUnwatchedEpisodes => 'കാണാത്ത എല്ലാ എപ്പിസോഡുകളും';

  @override
  String get downloadAllMovies => 'എല്ലാ സിനിമകളും';

  @override
  String get downloadUnwatchedMovies => 'കാണാത്ത എല്ലാ സിനിമകളും';

  @override
  String get downloadAllItems => 'എല്ലാ ഇനങ്ങളും';

  @override
  String get downloadUnwatchedItems => 'കാണാത്ത എല്ലാ ഇനങ്ങളും';

  @override
  String get downloadScopeLoading => 'ഇനങ്ങൾ ലോഡ് ചെയ്യുന്നു...';

  @override
  String get downloadScopeLoadFailed =>
      'ഡൗൺലോഡ് ചെയ്യാനുള്ള ഇനങ്ങൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String downloadEstimateTotal(String size) {
    return 'ആകെ ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total ൽ $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'ആകെ $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count അജ്ഞാതം';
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
  String get starring => 'പ്രധാന അഭിനേതാക്കൾ';

  @override
  String get directors => 'സംവിധായകർ';

  @override
  String get writer => 'രചയിതാവ്';

  @override
  String get writers => 'തിരക്കഥാകൃത്തുക്കൾ';

  @override
  String get episodeDirector => 'എപ്പിസോഡ് സംവിധായകൻ';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (എപ്പിസോഡ് സംവിധായകൻ)';
  }

  @override
  String get episodeWriter => 'എപ്പിസോഡ് രചയിതാവ്';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (എപ്പിസോഡ് രചയിതാവ്)';
  }

  @override
  String get guestStar => 'അതിഥി താരം';

  @override
  String guestStarWithRole(String role) {
    return '$role (അതിഥി താരം)';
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
  String get shuffleAll => 'എല്ലാം ഷഫിൾ ചെയ്യുക';

  @override
  String get shuffleAllMusic => 'എല്ലാ സംഗീതവും ഷഫിൾ ചെയ്യുക';

  @override
  String get carSignInPrompt => 'നിങ്ങളുടെ ഫോണിൽ Moonfin ലേക്ക് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get carServerUnreachable =>
      'നിങ്ങളുടെ സെർവറിലേക്ക് എത്താൻ കഴിയുന്നില്ല';

  @override
  String get carListenNow => 'ഇപ്പോൾ കേൾക്കുക';

  @override
  String get carRecentlyPlayed => 'അടുത്തിടെ കേട്ടവ';

  @override
  String get carInstantMix => 'ഇൻസ്റ്റന്റ് മിക്സ്';

  @override
  String downloadsCount(int count) {
    return '$count ഡൗൺലോഡുകൾ';
  }

  @override
  String get perfectMatch => 'തികഞ്ഞ പൊരുത്തം';

  @override
  String get aiTranslated => 'AI വിവർത്തനം ചെയ്തത്';

  @override
  String get machineTranslated => 'യന്ത്രവിവർത്തനം';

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
  String get playerQueue => 'പ്ലേബാക്ക് ക്യൂ';

  @override
  String get playerPreviousQueueItem => 'ക്യൂവിലെ മുമ്പത്തെ ഇനം';

  @override
  String get playerNextQueueItem => 'ക്യൂവിലെ അടുത്ത ഇനം';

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
  String get unknownSize => 'അജ്ഞാത വലുപ്പം';

  @override
  String get unknownCodec => 'അറിയാത്ത കോഡെക്ക്';

  @override
  String get playbackInformation => 'പ്ലേബാക്ക് വിവരങ്ങൾ';

  @override
  String get showMpvStats => 'mpv സ്ഥിതിവിവരക്കണക്കുകൾ കാണിക്കുക (Shift+I)';

  @override
  String get hideMpvStats => 'mpv സ്ഥിതിവിവരക്കണക്കുകൾ മറയ്ക്കുക (Shift+I)';

  @override
  String get showPlaybackStats => 'പ്ലേബാക്ക് സ്റ്റാറ്റ്സ് കാണിക്കുക';

  @override
  String get hidePlaybackStats => 'പ്ലേബാക്ക് സ്റ്റാറ്റ്സ് മറയ്ക്കുക';

  @override
  String get playbackStatsNetworkActivity => 'നെറ്റ്വർക്ക് പ്രവർത്തനം';

  @override
  String get playbackStatsBufferHealth => 'ബഫർ നില';

  @override
  String get playbackStatsBufferMemory => 'ബഫർ മെമ്മറി';

  @override
  String get playbackStatsRebuffers => 'റീബഫറുകൾ';

  @override
  String get keyboardShortcutsTitle => 'കീബോർഡ് കുറുക്കുവഴികൾ';

  @override
  String get keyboardShortcutsSubtitle =>
      'ആപ്പ്, വീഡിയോ പ്ലെയർ, റീഡർ എന്നിവയ്ക്കുള്ള കീകൾ';

  @override
  String get keyboardShortcutsPlayerHint =>
      'വീഡിയോ പ്ലേ ചെയ്യുമ്പോൾ പ്ലെയറിൽ നിന്ന് പുറത്തുപോകാതെ തന്നെ ഈ പട്ടിക കാണാൻ ? അല്ലെങ്കിൽ F1 അമർത്തുക.';

  @override
  String get keyboardShortcutsSectionApp => 'എല്ലായിടത്തും';

  @override
  String get keyboardShortcutsSectionAppScope => 'ഏത് സ്ക്രീനിലും';

  @override
  String get keyboardShortcutsSectionPlayer => 'വീഡിയോ പ്ലെയർ';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'വീഡിയോ തുറന്നിരിക്കുമ്പോൾ, പ്ലേ ചെയ്യുമ്പോഴോ പോസ് ചെയ്തിരിക്കുമ്പോഴോ';

  @override
  String get keyboardShortcutsSectionReader => 'പുസ്തക, കോമിക് റീഡർ';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'പുസ്തകമോ കോമിക്കോ വായിക്കുമ്പോൾ';

  @override
  String get keyNameArrowKeys => 'ആരോ കീകൾ';

  @override
  String get keyNameSpace => 'സ്പേസ്';

  @override
  String get keyNameEnter => 'എന്റർ';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'ബാക്ക്സ്പേസ്';

  @override
  String get keyNameDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'ഹോം';

  @override
  String get keyNameEnd => 'അവസാനം';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'സ്ക്രോൾ വീൽ';

  @override
  String get shortcutMoveFocus => 'ഇനങ്ങൾക്കിടയിൽ നീങ്ങുക';

  @override
  String get shortcutActivate => 'തിരഞ്ഞെടുത്ത ഇനം തുറക്കുക';

  @override
  String get shortcutGoBack => 'പിന്നോട്ട് പോകുക';

  @override
  String get shortcutToggleFullscreen => 'ഫുൾസ്ക്രീൻ ഓൺ അല്ലെങ്കിൽ ഓഫ്';

  @override
  String get shortcutQuit => 'Moonfin-ൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get shortcutPlayPause => 'പ്ലേ അല്ലെങ്കിൽ പോസ് ചെയ്യുക';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'നിയന്ത്രണങ്ങൾ കാണിക്കുക, അല്ലെങ്കിൽ കാണിക്കുന്നുണ്ടെങ്കിൽ പ്ലേ/പോസ് ചെയ്യുക';

  @override
  String get shortcutSeekBack =>
      'പിന്നോട്ട് നീക്കുക (കൂടുതൽ ദൂരം നീക്കാൻ അമർത്തിപ്പിടിക്കുക)';

  @override
  String get shortcutSeekForward =>
      'മുന്നോട്ട് നീക്കുക (കൂടുതൽ ദൂരം നീക്കാൻ അമർത്തിപ്പിടിക്കുക)';

  @override
  String get shortcutVolumeUp => 'ശബ്ദം കൂട്ടുക';

  @override
  String get shortcutVolumeDown => 'ശബ്ദം കുറയ്ക്കുക';

  @override
  String get shortcutMute => 'നിശബ്ദമാക്കുക അല്ലെങ്കിൽ ശബ്ദം ഓണാക്കുക';

  @override
  String get shortcutToggleSubtitles => 'സബ്ടൈറ്റിലുകൾ ഓൺ അല്ലെങ്കിൽ ഓഫ്';

  @override
  String get shortcutSlower => 'വേഗത കുറയ്ക്കുക';

  @override
  String get shortcutFaster => 'വേഗത കൂട്ടുക';

  @override
  String get shortcutPlaybackInfo => 'പ്ലേബാക്ക് വിവരങ്ങൾ കാണിക്കുക';

  @override
  String get shortcutMpvStats => 'mpv സ്ഥിതിവിവരക്കണക്കുകൾ ഓൺ അല്ലെങ്കിൽ ഓഫ്';

  @override
  String get shortcutRecropBlackBars =>
      'കറുത്ത ബോർഡറുകൾ വീണ്ടും ക്രോപ്പ് ചെയ്യുക';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'ഫുൾസ്ക്രീനിൽ നിന്ന് പുറത്തുകടക്കുക, അല്ലാത്തപക്ഷം നിർത്തുക';

  @override
  String get shortcutHideControls => 'നിയന്ത്രണങ്ങൾ മറയ്ക്കുക';

  @override
  String get shortcutStopPlayback => 'പ്ലേബാക്ക് നിർത്തുക';

  @override
  String get shortcutNextItem => 'അടുത്ത ഇനം';

  @override
  String get shortcutPreviousItem => 'മുമ്പത്തെ ഇനം';

  @override
  String get shortcutSkipSegment =>
      'ലഭ്യമാകുമ്പോൾ ഇൻട്രോ അല്ലെങ്കിൽ ക്രെഡിറ്റുകൾ ഒഴിവാക്കുക';

  @override
  String get shortcutShowShortcuts => 'ഈ പട്ടിക കാണിക്കുക';

  @override
  String get shortcutNextPage => 'അടുത്ത പേജ്';

  @override
  String get shortcutPreviousPage => 'മുമ്പത്തെ പേജ്';

  @override
  String get shortcutScrollPage => 'പേജ് സ്ക്രോൾ ചെയ്യുക (ഇ-ബുക്കുകൾ)';

  @override
  String get shortcutFirstPage =>
      'ആദ്യ പേജ്, അല്ലെങ്കിൽ അധ്യായത്തിന്റെ തുടക്കം';

  @override
  String get shortcutLastPage => 'അവസാന പേജ്, അല്ലെങ്കിൽ അധ്യായത്തിന്റെ അവസാനം';

  @override
  String get shortcutZoom => 'സൂം ഇൻ അല്ലെങ്കിൽ ഔട്ട് ചെയ്യുക (കോമിക്സുകൾ)';

  @override
  String get shortcutResetZoom => 'സൂം പുനഃസജ്ജമാക്കുക (കോമിക്സുകൾ)';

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
  String get videoRenderer => 'വീഡിയോ റെൻഡറർ';

  @override
  String get videoRendererDescription =>
      'നേറ്റീവ് വിൻഡോ ഏറ്റവും സുഗമമായ ചലനം നൽകുകയും HDR മാറ്റങ്ങളില്ലാതെ ഡിസ്പ്ലേയിലേക്ക് അയയ്ക്കുകയും ചെയ്യുന്നു. വീഡിയോ ശരിയായി പ്രവർത്തിക്കുന്നില്ലെങ്കിൽ മറ്റൊരു ഓപ്ഷൻ പരീക്ഷിക്കുക.';

  @override
  String get videoRendererNativeWindow => 'നേറ്റീവ് വിൻഡോ (ശുപാർശ ചെയ്യുന്നത്)';

  @override
  String get videoRendererNativeHdrOnly => 'HDR-ന് മാത്രം നേറ്റീവ് വിൻഡോ';

  @override
  String get videoRendererInApp => 'ആപ്പിനുള്ളിൽ (ലെഗസി)';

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
  String get bookReadingUnavailableTitle =>
      'Apple TV-യിൽ പുസ്തകങ്ങൾ വായിക്കാനാവില്ല';

  @override
  String get bookReadingUnavailableMessage =>
      'ഇത് വായിക്കാൻ ഫോണിലോ ടാബ്ലെറ്റിലോ കമ്പ്യൂട്ടറിലോ Moonfin-ൽ തുറക്കുക. ഓഡിയോബുക്കുകൾ ഇവിടെ ഇപ്പോഴും പ്ലേ ചെയ്യാം.';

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
  String get noProgramData => 'പ്രോഗ്രാം വിവരങ്ങളില്ല';

  @override
  String get liveBadge => 'തത്സമയം';

  @override
  String get liveTvJumpToLive => 'ലൈവിലേക്ക് പോകുക';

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
    return 'അടുത്ത പരമ്പര റെക്കോർഡിംഗ്: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'പരമ്പര റെക്കോർഡിംഗ് ഷെഡ്യൂൾ ചെയ്തിട്ടുണ്ട്, എന്നാൽ ഗൈഡിൽ വരാനിരിക്കുന്ന എപ്പിസോഡുകളില്ല';

  @override
  String get seriesRecordingSkipsShowing =>
      'പരമ്പര റെക്കോർഡിംഗ് ഈ പ്രദർശനം ഒഴിവാക്കും';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'ഏതൊക്കെ എപ്പിസോഡുകളാണ് റെക്കോർഡ് ചെയ്യേണ്ടത്?';

  @override
  String get seriesRecordingAllEpisodes => 'എല്ലാ എപ്പിസോഡുകളും';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'ആവർത്തനങ്ങളടക്കം എല്ലാ സംപ്രേഷണങ്ങളും';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'ഇതുവരെ റെക്കോർഡ് ചെയ്യാത്ത എപ്പിസോഡുകൾ';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'ലൈബ്രറിയിൽ ഇതിനകം ഉള്ള എപ്പിസോഡുകൾ ഒഴിവാക്കി ഓരോ എപ്പിസോഡും ഒരിക്കൽ മാത്രം റെക്കോർഡ് ചെയ്യുന്നു';

  @override
  String get seriesRecordingNewEpisodesOnly => 'പുതിയ എപ്പിസോഡുകൾ മാത്രം';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'ആദ്യ സംപ്രേഷണങ്ങൾ മാത്രം, ആവർത്തനങ്ങളില്ല';

  @override
  String get seriesRecordingSettings => 'പരമ്പര ക്രമീകരണങ്ങൾ';

  @override
  String get seriesRecordingUpdated => 'പരമ്പര റെക്കോർഡിംഗ് പുതുക്കി';

  @override
  String get failedToUpdateSeriesRecording =>
      'പരമ്പര റെക്കോർഡിംഗ് പുതുക്കാനായില്ല';

  @override
  String get recordCurrentEpisode => 'ഈ എപ്പിസോഡ് റെക്കോർഡ് ചെയ്യുക';

  @override
  String get recordCurrentProgram => 'ഈ പരിപാടി റെക്കോർഡ് ചെയ്യുക';

  @override
  String get cancelCurrentRecording => 'ഈ റെക്കോർഡിംഗ് റദ്ദാക്കുക';

  @override
  String get cancelRecordingAction => 'റെക്കോർഡിംഗ് റദ്ദാക്കുക';

  @override
  String get programSetToRecord => 'പ്രോഗ്രാം റെക്കോർഡ് ചെയ്യാൻ സജ്ജമാക്കി';

  @override
  String get recordingCancelled => 'റെക്കോർഡിംഗ് റദ്ദാക്കി';

  @override
  String get unableToCreateRecording => 'റെക്കോർഡിംഗ് സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get recordSeries => 'പരമ്പര റെക്കോർഡ് ചെയ്യുക';

  @override
  String get seriesSetToRecord => 'പരമ്പര റെക്കോർഡ് ചെയ്യാൻ സജ്ജമാക്കി';

  @override
  String get seriesRecordingCancelled => 'പരമ്പര റെക്കോർഡിംഗ് റദ്ദാക്കി';

  @override
  String get unableToCreateSeriesRecording =>
      'പരമ്പര റെക്കോർഡിംഗ് സൃഷ്ടിക്കാനായില്ല';

  @override
  String get watch => 'കാണുക';

  @override
  String get watchChannelLive => 'ചാനൽ ലൈവായി കാണുക';

  @override
  String get liveTvWatchFromStart => 'തുടക്കം മുതൽ കാണുക';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'ഈ പരിപാടി റെക്കോർഡ് ചെയ്തുകൊണ്ടിരിക്കുകയാണ്, അതിനാൽ ഇത് തുടക്കം മുതൽ കാണാം.';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String failedToPlayChannel(String name) {
    return '$name പ്ലേ ചെയ്യാൻ കഴിഞ്ഞില്ല';
  }

  @override
  String get playbackStreamLost => 'പ്ലേബാക്ക് നിലച്ചു, പുനരാരംഭിക്കാനായില്ല.';

  @override
  String get playbackVideoUnsupported =>
      'ഈ വീഡിയോയുടെ ഫോർമാറ്റ് ഈ ഉപകരണത്തിൽ പ്ലേ ചെയ്യാനാവില്ല. ബാഹ്യ പ്ലെയർ പരീക്ഷിക്കുക.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'വീണ്ടും കണക്റ്റ് ചെയ്യുന്നു… ($total ൽ $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'ഡിസ്പ്ലേ $fps fps ആയി ക്രമീകരിക്കുന്നു…';
  }

  @override
  String get playerLoadingStream => 'സ്ട്രീം ലോഡ് ചെയ്യുന്നു...';

  @override
  String get playerStoppingPrevious => 'മുമ്പത്തെ പ്ലേബാക്ക് നിർത്തുന്നു...';

  @override
  String get playerRestoringPosition => 'കണ്ടുനിർത്തിയ ഭാഗത്തേക്ക് പോകുന്നു...';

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
    return '$sources എന്നിവിടങ്ങളിൽ ഇപ്പോഴും തിരയുന്നു';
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
    return 'എപ്പിസോഡ് $first-$last';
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
  String get activeDownloads => 'സജീവ ഡൗൺലോഡുകൾ';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ',
      one: '$count ഇനം',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit ൽ $used';
  }

  @override
  String get savedMediaSelectItems => 'ഇനങ്ങൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get savedMediaNoDownloads => 'ഇതുവരെ ഒന്നും സേവ് ചെയ്തിട്ടില്ല';

  @override
  String get savedMediaNoDownloadsDetail =>
      'നിങ്ങൾ ആരംഭിക്കുന്ന ഡൗൺലോഡുകൾ ഇവിടെ കാണാം, കണക്ഷൻ ഇല്ലാതെയും പ്ലേ ചെയ്യാം.';

  @override
  String get savedMediaNoActiveDownloads =>
      'ഇപ്പോൾ ഒന്നും ഡൗൺലോഡ് ചെയ്യുന്നില്ല';

  @override
  String get savedMediaNoResults =>
      'ആ തിരയലിന് അനുയോജ്യമായ ഡൗൺലോഡുകളൊന്നുമില്ല';

  @override
  String get savedMediaPlayFromStart => 'തുടക്കം മുതൽ പ്ലേ ചെയ്യുക';

  @override
  String get savedMediaGoToDetails => 'വിശദാംശങ്ങളിലേക്ക് പോകുക';

  @override
  String get savedMediaDeleteDownload => 'ഡൗൺലോഡ് ഇല്ലാതാക്കുക';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season ഇല്ലാതാക്കുക';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എപ്പിസോഡുകൾ ഇല്ലാതാക്കുക',
      one: '$count എപ്പിസോഡ് ഇല്ലാതാക്കുക',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'പരമ്പര തുറക്കുക';

  @override
  String get savedMediaPlayNextUnwatched =>
      'കാണാത്ത അടുത്ത എപ്പിസോഡ് പ്ലേ ചെയ്യുക';

  @override
  String get savedMediaRead => 'വായിക്കുക';

  @override
  String get savedMediaCancelDownload => 'ഡൗൺലോഡ് റദ്ദാക്കുക';

  @override
  String get sortBySize => 'വലിപ്പം';

  @override
  String get sortByName => 'പേര്';

  @override
  String get sortByDateAdded => 'ചേർത്ത തീയതി';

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
  String get settingsSearchHint => 'ക്രമീകരണങ്ങൾ തിരയുക';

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
  String get focusColorThemeDefault => 'തീം ഡിഫോൾട്ട്';

  @override
  String get watchedIndicators => 'സൂചകങ്ങൾ നിരീക്ഷിച്ചു';

  @override
  String get showPosterLabels => 'പോസ്റ്റർ ലേബലുകൾ';

  @override
  String get showPosterLabelsSubtitle =>
      'പോസ്റ്ററുകളിൽ 4K, HDR പോലുള്ള ലേബലുകൾ കാണിക്കുക.';

  @override
  String get always => 'എപ്പോഴും';

  @override
  String get mixedRowsOnly => 'ഇടകലർന്ന വരികളിൽ മാത്രം';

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
  String get loadingAnimation => 'ലോഡിംഗ് ആനിമേഷൻ';

  @override
  String get loadingAnimationDescription =>
      'Moonfin ആപ്പിലുടനീളം ഉപയോഗിക്കുന്ന ലോഡിംഗ് ആനിമേഷനുകൾ ക്രമീകരിക്കുക';

  @override
  String get loadingAnimationConfiguration => 'ലോഡിംഗ് ആനിമേഷൻ ക്രമീകരണം';

  @override
  String get loadingAnimationImage => 'ചിത്രം';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin ലോഗോ';

  @override
  String get loadingAnimationImageSpinner => 'സ്പിന്നർ';

  @override
  String get loadingAnimationImageRunner => 'റണ്ണർ';

  @override
  String get loadingAnimationImageMoonPhases => 'ചന്ദ്രന്റെ ഘട്ടങ്ങൾ';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'ആനിമേഷൻ വലുപ്പം';

  @override
  String get loadingAnimationSizeThumbnail => 'ലഘുചിത്രം';

  @override
  String get loadingAnimationSizeSmall => 'ചെറുത്';

  @override
  String get loadingAnimationSizeMedium => 'ഇടത്തരം';

  @override
  String get loadingAnimationSizeLarge => 'വലിയ';

  @override
  String get loadingAnimationPosition => 'ആനിമേഷൻ സ്ഥാനം';

  @override
  String get loadingAnimationPositionTopLeft => 'മുകളിൽ-ഇടത്';

  @override
  String get loadingAnimationPositionTopCenter => 'മുകളിൽ-നടുവിൽ';

  @override
  String get loadingAnimationPositionTopRight => 'മുകളിൽ-വലത്';

  @override
  String get loadingAnimationPositionMiddleLeft => 'മധ്യം-ഇടത്';

  @override
  String get loadingAnimationPositionMiddle => 'മധ്യം';

  @override
  String get loadingAnimationPositionMiddleRight => 'മധ്യം-വലത്';

  @override
  String get loadingAnimationPositionBottomLeft => 'താഴെ-ഇടത്';

  @override
  String get loadingAnimationPositionBottomCenter => 'താഴെ-മധ്യം';

  @override
  String get loadingAnimationPositionBottomRight => 'താഴെ-വലത്';

  @override
  String get loadingAnimationPositionBouncing => 'കുതിക്കുന്ന';

  @override
  String get loadingAnimationSpeed => 'ആനിമേഷൻ വേഗത';

  @override
  String get loadingAnimationSpeedSlow => 'പതുക്കെ';

  @override
  String get loadingAnimationSpeedModerate => 'മിതമായത്';

  @override
  String get loadingAnimationSpeedFast => 'വേഗത്തിൽ';

  @override
  String get loadingAnimationSpeedUltra => 'അൾട്രാ';

  @override
  String get showLoadingAnimationText => 'ടെക്സ്റ്റ് കാണിക്കുക';

  @override
  String get loadingAnimationPreview => 'പ്രിവ്യൂ';

  @override
  String get snow => 'മഞ്ഞ്';

  @override
  String get fireworks => 'വെടിക്കെട്ട്';

  @override
  String get confetti => 'കോൺഫെറ്റി';

  @override
  String get fallingLeaves => 'വീഴുന്ന ഇലകൾ';

  @override
  String get seasonalChristmas => 'ക്രിസ്മസ്';

  @override
  String get seasonalPetals => 'വസന്തത്തിലെ പൂവിതളുകൾ';

  @override
  String get seasonalFireflies => 'മിന്നാമിനുങ്ങുകൾ';

  @override
  String get seasonalHalloween => 'ഹാലോവീൻ';

  @override
  String get seasonalDensity => 'സാന്ദ്രത';

  @override
  String get seasonalDensityLight => 'നേരിയത്';

  @override
  String get seasonalDensityNormal => 'സാധാരണ';

  @override
  String get seasonalDensityHeavy => 'കനത്തത്';

  @override
  String get seasonalFollower => 'ഫോക്കസ് ഫോളോവർ';

  @override
  String get seasonalFollowerDescription =>
      'ഹാലോവീനിലെ പ്ലാൻഷെറ്റ് പോലുള്ള ഉത്സവകാല ചിഹ്നം ഹോമിൽ നിങ്ങൾ തിരഞ്ഞെടുക്കുന്നതിനെ പിന്തുടരും';

  @override
  String get seasonalFollowerPointerDescription =>
      'ഹോം സ്ക്രീനിൽ മൗസ് പോയിന്ററിന് പകരം ഹാലോവീനിലെ പ്ലാൻഷെറ്റ് പോലുള്ള ഉത്സവകാല ചിഹ്നം കാണിക്കും';

  @override
  String get seasonalRow => 'സീസണൽ വരി';

  @override
  String get seasonalRowDescription =>
      'ലഭ്യമാകുമ്പോൾ Seerr നിർദ്ദേശങ്ങളോടൊപ്പം നിങ്ങളുടെ ലൈബ്രറിയിലെ അവധിക്കാല സിനിമകളുടെ ഒരു വരി കാണിക്കുക.';

  @override
  String get seasonalRowSubtitle => 'സീസണൽ';

  @override
  String get seasonalRowCountry => 'രാജ്യം';

  @override
  String get seasonalRowCountryAuto => 'ഓട്ടോമാറ്റിക്';

  @override
  String get countryUnitedStates => 'യുണൈറ്റഡ് സ്റ്റേറ്റ്സ്';

  @override
  String get countryCanada => 'കാനഡ';

  @override
  String get seasonalRowCountryOther => 'മറ്റുള്ളവ';

  @override
  String get seasonalRowHolidays => 'അവധിദിനങ്ങൾ';

  @override
  String get seasonalRowHolidaysHint =>
      'അവധിദിന വരി മറയ്ക്കാൻ അതിലെ ടിക്ക് മാറ്റുക.';

  @override
  String get seasonalRowAllYear => 'വർഷം മുഴുവൻ കാണിക്കുക';

  @override
  String get seasonalRowAllYearDescription =>
      'അവധിദിനങ്ങൾ അല്ലാത്ത സമയത്തും ഒരു അവധിദിന വരി കാണിക്കുക, ടിക്ക് ചെയ്തവയിൽ നിന്ന് ഓരോ ദിവസവും വ്യത്യസ്തമായ ഒന്ന്.';

  @override
  String get holidayNewYear => 'പുതുവത്സരം';

  @override
  String get holidayValentines => 'വാലന്റൈൻസ് ദിനം';

  @override
  String get holidayEaster => 'ഈസ്റ്റർ';

  @override
  String get holidayPride => 'പ്രൈഡ്';

  @override
  String get holidayHalloween => 'ഹാലോവീൻ';

  @override
  String get holidayThanksgiving => 'താങ്ക്സ്ഗിവിംഗ്';

  @override
  String get holidayChristmas => 'ക്രിസ്മസ് സിനിമകൾ';

  @override
  String get holidayLunarNewYear => 'ചാന്ദ്ര പുതുവത്സരം';

  @override
  String get holidayDiwali => 'ദീപാവലി';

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
  String get detailsBackgroundOpacity => 'പശ്ചാത്തല അതാര്യത';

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
  String get cropBlackBars => 'കറുത്ത ബോർഡറുകൾ ക്രോപ്പ് ചെയ്യുക';

  @override
  String get settingsCropBlackBarsDescription =>
      'പ്ലേബാക്ക് ആരംഭിച്ച ശേഷം എൻകോഡ് ചെയ്ത കറുത്ത ബോർഡറുകൾ കണ്ടെത്തി ക്രോപ്പ് ചെയ്ത് സ്ക്രീൻ നിറയ്ക്കുക. പ്ലെയറിലെ സൂം ബട്ടണിൽ നിന്ന് വീണ്ടും ക്രോപ്പ് ചെയ്യാം.';

  @override
  String get cropBlackBarsRecropInterval =>
      'വീണ്ടും ക്രോപ്പ് ചെയ്യാനുള്ള ഇടവേള';

  @override
  String get cropBlackBarsOnce => 'തുടക്കത്തിൽ ഒരിക്കൽ';

  @override
  String get cropBlackBarsEverySecond => 'ഓരോ സെക്കൻഡിലും';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'പ്ലേബാക്കിനിടെ ആസ്പെക്ട് റേഷ്യോ മാറ്റങ്ങൾ പിന്തുടരുക.';

  @override
  String get playerRecroppingBlackBars =>
      'കറുത്ത ബോർഡറുകൾ വീണ്ടും ക്രോപ്പ് ചെയ്യുന്നു';

  @override
  String get playerBlackBarsCropped => 'കറുത്ത ബോർഡറുകൾ ക്രോപ്പ് ചെയ്തു';

  @override
  String get playerNoBlackBarsFound => 'കറുത്ത ബോർഡറുകൾ കണ്ടെത്തിയില്ല';

  @override
  String get playerBlackBarsNotDetected =>
      'കറുത്ത ബോർഡറുകൾ കണ്ടെത്താനായില്ല. കൂടുതൽ വെളിച്ചമുള്ള രംഗത്തിൽ വീണ്ടും ശ്രമിക്കുക';

  @override
  String get stretch => 'വലിച്ചുനീട്ടുക';

  @override
  String get refreshRateSwitching => 'പുതുക്കിയ നിരക്ക് സ്വിച്ചിംഗ്';

  @override
  String get disabled => 'പ്രവർത്തനരഹിതം';

  @override
  String get manual => 'സ്വമേധയാ';

  @override
  String get autoDetect => 'സ്വയം കണ്ടെത്തുക';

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
  String get trickplayDisplayStyleSingle => 'ഒറ്റ ലഘുചിത്രം';

  @override
  String get trickplayDisplayStyleStrip => 'ഫിലിംസ്ട്രിപ്പ്';

  @override
  String get trickplayModeFull => 'ഫുൾ സ്ക്രീൻ';

  @override
  String get trickplaySettingsPreviewHint =>
      'സ്ക്രബിംഗ് പ്രിവ്യൂ കാണാൻ സ്ലൈഡർ നീക്കുക';

  @override
  String get trickplayPreviewScale => 'പ്രിവ്യൂ വലുപ്പം';

  @override
  String get trickplayVerticalOffset => 'സീക്ക്ബാറിൽ നിന്നുള്ള അകലം';

  @override
  String get trickplayFollowScrubPosition => 'സ്ക്രബ് സ്ഥാനം പിന്തുടരുക';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'നടുവിൽ നിൽക്കുന്നതിന് പകരം, സ്ക്രബ് ചെയ്യുമ്പോൾ പ്രിവ്യൂ സീക്ക്ബാറിലൂടെ നീങ്ങുന്നു';

  @override
  String get trickplayPauseWhileScrubbing =>
      'സീക്ക് ചെയ്യുമ്പോൾ താൽക്കാലികമായി നിർത്തുക';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'സീക്ക് ചെയ്യുമ്പോൾ പ്ലേബാക്ക് താൽക്കാലികമായി നിർത്തുകയും പ്ലേ അമർത്തുമ്പോൾ പുനരാരംഭിക്കുകയും ചെയ്യും. പ്ലേബാക്ക് നിർത്താതെ നേരിട്ട് പുതിയ ഭാഗത്തേക്ക് പോകാൻ ഇത് ഓഫ് ചെയ്യുക';

  @override
  String get showDescriptionOnPause =>
      'താൽക്കാലികമായി നിർത്തുന്നതിൽ വിവരണം കാണിക്കുക';

  @override
  String get dimVideoShowOverview =>
      'താൽക്കാലികമായി നിർത്തിയിരിക്കുമ്പോൾ വീഡിയോ ഡിം ചെയ്‌ത് അവലോകന ടെക്‌സ്‌റ്റ് കാണിക്കുക';

  @override
  String get showChapterMarkers => 'അധ്യായ അടയാളങ്ങൾ';

  @override
  String get showChapterMarkersDescription =>
      'സീക്ക് ബാറിൽ ഓരോ അധ്യായവും തുടങ്ങുന്ന സ്ഥലം അടയാളപ്പെടുത്തുക';

  @override
  String get osdLockButton => 'OSD ലോക്ക് ബട്ടൺ';

  @override
  String get osdLockButtonDescription =>
      'ദീർഘനേരം അമർത്തുന്നത് വരെ ടച്ച് ഇൻപുട്ടിനെ തടയുന്ന ഒരു ലോക്ക് ബട്ടൺ കാണിക്കുക';

  @override
  String get playerSwipeGestures => 'ശബ്ദത്തിനും തെളിച്ചത്തിനുമുള്ള സ്വൈപ്പുകൾ';

  @override
  String get playerSwipeGesturesDescription =>
      'ഇടതുവശത്ത് തെളിച്ചവും വലതുവശത്ത് ശബ്ദവും മാറ്റാൻ പ്ലെയറിൽ മുകളിലേക്കോ താഴേക്കോ സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get playerSwipeSeek => 'സീക്ക് ചെയ്യാൻ സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get playerSwipeSeekDescription =>
      'നിയന്ത്രണങ്ങൾ മറഞ്ഞിരിക്കുമ്പോൾ പിന്നോട്ടോ മുന്നോട്ടോ പോകാൻ പ്ലെയറിൽ ഇടത്തോട്ടോ വലത്തോട്ടോ സ്വൈപ്പ് ചെയ്യുക';

  @override
  String get invertGestureIndicators => 'ജെസ്ചർ സൂചകങ്ങൾ വിപരീതമാക്കുക';

  @override
  String get invertGestureIndicatorsDescription =>
      'തെളിച്ചത്തിന്റെയും ശബ്ദത്തിന്റെയും സൂചകങ്ങൾ സ്വൈപ്പ് ചെയ്യുന്ന അതേ വശത്തോ എതിർവശത്തോ കാണിക്കുക';

  @override
  String get gestureIndicatorSame => 'അതേ വശം';

  @override
  String get gestureIndicatorInverted => 'വിപരീതം';

  @override
  String get osdButtons => 'പ്ലെയർ ബട്ടണുകൾ';

  @override
  String get osdButtonsDescription =>
      'പ്ലെയറിൽ കാണിക്കേണ്ട ബട്ടണുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get osdButtonsSectionDescription =>
      'പ്ലേബാക്ക് നിയന്ത്രണങ്ങൾ എപ്പോഴും കാണിക്കും. താഴെയുള്ളവ നിങ്ങളുടെ ഇഷ്ടാനുസരണം ക്രമീകരിക്കാം, കൂടാതെ ഓരോ തരം ഉപകരണത്തിനും സ്വന്തമായ പട്ടിക ഉണ്ടായിരിക്കും.';

  @override
  String get detailButtons => 'ആക്ഷൻ ബട്ടണുകൾ';

  @override
  String get detailButtonsDescription =>
      'വിശദാംശ സ്ക്രീനിൽ കാണിക്കേണ്ട ബട്ടണുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get detailButtonsSectionDescription =>
      'പ്ലേ എപ്പോഴും ആദ്യം ഉണ്ടായിരിക്കും, ലോക്ക് ചെയ്ത ബട്ടണുകൾ എപ്പോഴും കാണിക്കും. മറ്റുള്ളവ നിങ്ങളുടെ ഇഷ്ടാനുസരണം ക്രമീകരിക്കാം, കൂടാതെ ഓരോ തരം ഉപകരണത്തിനും സ്വന്തമായ പട്ടിക ഉണ്ടായിരിക്കും.';

  @override
  String get actionButtonsOnScreen => 'സ്ക്രീനിലെ ആക്ഷൻ ബട്ടണുകൾ';

  @override
  String get actionButtonsOnScreenDescription =>
      '\'കൂടുതൽ പ്രവർത്തനങ്ങൾ\' മെനുവിലേക്ക് മാറ്റുന്നതിന് മുമ്പ് എത്ര ആക്ഷൻ ബട്ടണുകൾ കാണിക്കണമെന്ന് ക്രമീകരിക്കുക.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage പരമാവധി 5 ബട്ടണുകളും Quick Look 6 എണ്ണവും Frost സ്ക്രീനിനനുസരിച്ച് 5 അല്ലെങ്കിൽ 6 എണ്ണവും കാണിക്കുന്നു. ബാക്കിയുള്ളവ കൂടുതൽ എന്നതിലുണ്ടാകും.';

  @override
  String get actionButtonsOnScreenAuto => 'ഓട്ടോ (തീമിന്റെ സ്ഥിരസ്ഥിതി)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (പ്ലേ മാത്രം)';

  @override
  String get actionButtonsOnScreenAll => 'എല്ലാം (തിരശ്ചീന സ്ക്രോൾ)';

  @override
  String get detailMetadata => 'മെറ്റാഡാറ്റ നിര';

  @override
  String get detailMetadataDescription =>
      'വിശദാംശ സ്ക്രീനിൽ കാണിക്കേണ്ട മെറ്റാഡാറ്റ തിരഞ്ഞെടുത്ത് ക്രമീകരിക്കുക';

  @override
  String get detailMetadataSectionDescription =>
      'മെറ്റാഡാറ്റ ഇനങ്ങൾ ഓൺ അല്ലെങ്കിൽ ഓഫ് ചെയ്യുക, വിശദാംശ സ്ക്രീനിൽ അവ കാണേണ്ട ക്രമം നിശ്ചയിക്കുക. ഓരോ തരം ഉപകരണത്തിനും സ്വന്തമായ പട്ടിക ഉണ്ടായിരിക്കും.';

  @override
  String get detailMetadataYear => 'റിലീസ് വർഷം';

  @override
  String get detailMetadataParentalRating => 'രക്ഷാകർതൃ റേറ്റിംഗ്';

  @override
  String get detailMetadataRuntimeAndSeasons => 'ദൈർഘ്യവും സീസണുകളും';

  @override
  String get detailMetadataStatus => 'സീരീസ് സ്റ്റാറ്റസ്';

  @override
  String get detailMetadataStatusSubtitle =>
      'പരമ്പര തുടരുകയാണോ, അവസാനിച്ചോ, തിരിച്ചുവരികയാണോ എന്ന് കാണിക്കുന്നു';

  @override
  String get detailMetadataGenres => 'വിഭാഗങ്ങൾ';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr ലഭ്യത';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr-ൽ നിന്നുള്ള അഭ്യർത്ഥന, മീഡിയ ലഭ്യതാ വിവരങ്ങൾ കാണിക്കുന്നു';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'വരാനിരിക്കുന്ന എപ്പിസോഡുകൾ';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'വരാനിരിക്കുന്ന റിലീസ് തീയതികൾ കാണിക്കാൻ Sonarr, TMDB എന്നിവ ഉപയോഗിക്കുന്നു';

  @override
  String get detailSections => 'ഭാഗങ്ങൾ';

  @override
  String get detailSectionsDescription =>
      'വിശദാംശ സ്ക്രീനിന്റെ ഏതൊക്കെ ഭാഗങ്ങൾ കാണിക്കണമെന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get detailSectionsScreenDescription =>
      'നിലവിലെ വിവര പേജ് ശൈലിക്ക് കാണിക്കാൻ കഴിയുന്ന വിഭാഗങ്ങൾ മാത്രമാണ് പട്ടികപ്പെടുത്തിയിട്ടുള്ളത്. ഒരെണ്ണം മറച്ചാൽ, അത് ഉൾക്കൊള്ളുന്ന എല്ലാ ശൈലികളിലും മറയും.';

  @override
  String get detailSectionGroupHeader => 'ഹെഡർ';

  @override
  String get detailSectionGroupSections => 'ഭാഗങ്ങൾ';

  @override
  String get detailSectionGroupPerson => 'വ്യക്തികളുടെ പേജുകൾ';

  @override
  String get detailSectionGroupCollection => 'ശേഖര പേജുകൾ';

  @override
  String get detailSectionGroupOther => 'മറ്റുള്ളവ';

  @override
  String get detailSectionLogo => 'ലോഗോ';

  @override
  String get detailSectionLogoSubtitle =>
      'ഓഫാക്കുമ്പോൾ പേര് ടെക്സ്റ്റായി കാണിക്കുന്നു';

  @override
  String get detailSectionTagline => 'ടാഗ്‌ലൈൻ';

  @override
  String get detailSectionPoster => 'പോസ്റ്റർ';

  @override
  String get detailSectionVersionBadge => 'പതിപ്പ് ബാഡ്ജ്';

  @override
  String get detailSectionUpNext => 'അടുത്തത്';

  @override
  String get detailSectionLyrics => 'വരികൾ';

  @override
  String get detailSectionCast => 'കാസ്റ്റ് ചെയ്യുക';

  @override
  String get detailSectionCastSubtitle => 'ശേഖരങ്ങളുടെ പേജുകളിലും';

  @override
  String get detailSectionCrew => 'സംവിധായകരും തിരക്കഥാകൃത്തുക്കളും';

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
      'സമാനമായ ആൽബങ്ങളും ആർട്ടിസ്റ്റുകളും കൂടി';

  @override
  String get detailSectionMoreEpisodes => 'കൂടുതൽ എപ്പിസോഡുകൾ';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'എപ്പിസോഡ് പേജുകളിൽ';

  @override
  String get detailSectionMediaInfo => 'മീഡിയ വിവരങ്ങൾ';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ഫയൽ, സ്ട്രീമുകൾ, ഡയറക്റ്റ് പ്ലേ പരിശോധന';

  @override
  String get detailSectionSeerrGenresTags => 'വിഭാഗങ്ങളും ടാഗുകളും';

  @override
  String get detailSectionSeerrStats => 'സ്ഥിതിവിവരങ്ങൾ';

  @override
  String get detailSectionSeerrStreaming => 'സ്ട്രീമിംഗ് സേവനങ്ങൾ';

  @override
  String get seerrStreamingOn => 'സ്ട്രീം ചെയ്യുന്നത്';

  @override
  String get detailSectionSeerrRecommendations => 'ശുപാർശകൾ';

  @override
  String get detailSectionSeerrSimilar => 'സമാനമായവ';

  @override
  String get detailSectionSeerrCollection => 'ശേഖര ബാനർ';

  @override
  String get detailSectionSeerrPersonAppearances => 'പ്രത്യക്ഷപ്പെടലുകൾ';

  @override
  String get detailSectionSeerrPersonCrew => 'അണിയറപ്രവർത്തന ക്രെഡിറ്റുകൾ';

  @override
  String get detailSectionPersonPagesSubtitle => 'വ്യക്തികളുടെ പേജുകളിൽ';

  @override
  String get detailSectionBiography => 'ജീവചരിത്രം';

  @override
  String get detailSectionBirthplace => 'ജന്മസ്ഥലം';

  @override
  String get detailSectionPersonLinks => 'ലിങ്കുകൾ';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB, സോഷ്യൽ മീഡിയ';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist ശൈലി Spotlight-ന് കൈമാറുന്ന പേജുകളിൽ കാണിക്കും';

  @override
  String get detailSectionGuestAppearances => 'അതിഥി വേഷങ്ങൾ';

  @override
  String get detailSectionMusicVideos => 'മ്യൂസിക് വീഡിയോകൾ';

  @override
  String get detailSectionPlaylistOrder => 'പ്ലേലിസ്റ്റ് ക്രമം';

  @override
  String get detailSectionBookGenres => 'പുസ്തക വിഭാഗങ്ങൾ';

  @override
  String get detailSectionPhotoExif => 'ഫോട്ടോ വിശദാംശങ്ങൾ';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'അടുത്തത്: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'ഇന്ന്';

  @override
  String get upcomingEpisodeTomorrow => 'നാളെ';

  @override
  String get radarrCalendarRow => 'വരാനിരിക്കുന്ന സിനിമകൾ (Radarr)';

  @override
  String get sonarrCalendarRow => 'വരാനിരിക്കുന്ന TV പരമ്പരകൾ (Sonarr)';

  @override
  String get mergedCalendarRow => 'വരാനിരിക്കുന്ന റിലീസുകൾ';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr, Sonarr കലണ്ടറുകൾ';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr കലണ്ടർ';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr കലണ്ടർ';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ദിവസം കഴിഞ്ഞ്',
      one: 'നാളെ',
      zero: 'ഇന്ന്',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'തിയേറ്റർ';

  @override
  String get calendarReleaseDigital => 'ഡിജിറ്റൽ';

  @override
  String get calendarReleasePhysical => 'ഫിസിക്കൽ';

  @override
  String get upcomingCalendars => 'വരാനിരിക്കുന്ന കലണ്ടറുകൾ';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr, Sonarr വരികളിൽ എന്തൊക്കെ കാണിക്കണമെന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get radarrCalendarShowCinema =>
      'വരാനിരിക്കുന്ന തിയേറ്റർ റിലീസുകൾ കാണിക്കുക';

  @override
  String get radarrCalendarShowDigital =>
      'വരാനിരിക്കുന്ന ഡിജിറ്റൽ റിലീസുകൾ കാണിക്കുക';

  @override
  String get radarrCalendarShowPhysical =>
      'വരാനിരിക്കുന്ന ഫിസിക്കൽ റിലീസുകൾ കാണിക്കുക';

  @override
  String get calendarShowReleaseDate => 'ഹോം സ്ക്രീനിൽ റിലീസ് തീയതി കാണിക്കുക';

  @override
  String get radarrCalendarHideDownloaded =>
      'സെർവറിൽ ഇതിനകം ഉള്ള സിനിമകൾ മറയ്ക്കുക';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'എപ്പിസോഡ് വിവരങ്ങൾ കാണിക്കുക';

  @override
  String get sonarrCalendarHideDownloaded =>
      'സെർവറിൽ ഇതിനകം ഉള്ള എപ്പിസോഡുകൾ മറയ്ക്കുക';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr, Radarr കലണ്ടറുകൾ ഒരുമിപ്പിക്കുക';

  @override
  String get moveUp => 'മുകളിലേക്ക് നീങ്ങുക';

  @override
  String get moveDown => 'താഴേക്ക് നീങ്ങുക';

  @override
  String get buttonOrderHint =>
      'ക്രമം മാറ്റാൻ അമ്പടയാളങ്ങൾ ഉപയോഗിക്കുക. റിമോട്ടിൽ ഇടതും വലതും ബട്ടണുകൾ ഹൈലൈറ്റ് ചെയ്ത ബട്ടൺ നീക്കുന്നു. ഒരെണ്ണം ഓഫ് ചെയ്താൽ അത് മറ്റുള്ളവയ്ക്ക് താഴേക്ക് പോകും.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'വാച്ച് പാർട്ടിയിലായിരിക്കുമ്പോൾ മാത്രം കാണിക്കും';

  @override
  String get orientationLock => 'ഓറിയന്റേഷൻ ലോക്ക്';

  @override
  String get fullscreen => 'ഫുൾസ്ക്രീൻ';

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
      'ഭാഷകൾ പൊരുത്തപ്പെടുത്തുന്നതിന് മുമ്പ്, ഫയലിൽ ഡിഫോൾട്ടായി അടയാളപ്പെടുത്തിയ ട്രാക്ക് തിരഞ്ഞെടുക്കുക.';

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
  String get transcodeAudioCodecs => 'ട്രാൻസ്കോഡ് ഓഡിയോ കോഡെക്കുകൾ';

  @override
  String get transcodeAudioCodecsDescription =>
      'ഈ ഫോർമാറ്റുകളിലുള്ള ഓഡിയോ നേരിട്ട് അയയ്ക്കുന്നതിന് പകരം സെർവർ പരിവർത്തനം ചെയ്യുന്നു.';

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
      'കംപ്രസ് ചെയ്ത സറൗണ്ട് ശബ്ദം നിങ്ങളുടെ TV അല്ലെങ്കിൽ റിസീവറിലേക്ക് എത്തുന്ന വിധം.';

  @override
  String get settingsAudioDelayDecoded => 'ഓഡിയോ ഡിലേ (ഡീകോഡ് ചെയ്തത്)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'ഈ ഉപകരണം ഓഡിയോ ഡീകോഡ് ചെയ്യുമ്പോൾ എല്ലാ വീഡിയോകൾക്കും ഇത് ബാധകമാകും. നെഗറ്റീവ് മൂല്യം നൽകിയാൽ ശബ്ദം നേരത്തെ കേൾക്കാം.';

  @override
  String get settingsAudioDelayPassthrough => 'ഓഡിയോ ഡിലേ (പാസ്-ത്രൂ)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'ഓഡിയോ നിങ്ങളുടെ TV-യിലേക്കോ റിസീവറിലേക്കോ പാസ്-ത്രൂ ചെയ്യുമ്പോൾ എല്ലാ വീഡിയോകൾക്കും ഇത് ബാധകമാകും. നെഗറ്റീവ് മൂല്യം നൽകിയാൽ ശബ്ദം നേരത്തെ കേൾക്കാം.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'പ്രവർത്തനരഹിതം (എപ്പോഴും ഈ ഉപകരണത്തിൽ ഡീകോഡ് ചെയ്യുക)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'ഓട്ടോ (കണ്ടെത്തിയ ഉപകരണ പിന്തുണയ്ക്ക് അനുസരിച്ച്)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'മാനുവൽ (താഴെയുള്ള ഫോർമാറ്റുകൾ തിരഞ്ഞെടുക്കുക)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'മാറ്റങ്ങളില്ലാതെ ഏത് ഓഡിയോയാണ് നിങ്ങളുടെ റിസീവറിലേക്ക് എത്തേണ്ടതെന്ന് നിങ്ങളുടെ Apple ഉപകരണം സ്വയം തീരുമാനിക്കും. DTS, TrueHD എന്നിവ എപ്പോഴും ആദ്യം ഉപകരണത്തിൽ തന്നെയാണ് ഡീകോഡ് ചെയ്യുക.';

  @override
  String get settingsAudioPassthroughOutput => 'പാസ്-ത്രൂ ഔട്ട്പുട്ട്';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI ലിങ്കിനായി ബിറ്റ്സ്ട്രീമുകൾ പാക്ക് ചെയ്യുന്നത് ആരെന്ന് തിരഞ്ഞെടുക്കുക. ഈ ഉപകരണത്തിൽ പാസ്-ത്രൂവിന് ശബ്ദമില്ലെങ്കിലോ തടസ്സങ്ങളുണ്ടെങ്കിലോ ആപ്പ് പാക്കർ പരീക്ഷിക്കുക.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'ഓട്ടോമാറ്റിക്, സിസ്റ്റം പാക്കർ (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'ആപ്പ് പാക്കർ (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'ആപ്പ് (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'TrueHD-യ്ക്ക് മാത്രമുള്ള ആപ്പ് പാക്കർ';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'ആപ്പ് (TrueHD മാത്രം)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'മിക്ക TV-കളിലും റിസീവറുകളിലും പ്രവർത്തിക്കുന്നു. ഇവിടെ നിന്ന് ആരംഭിക്കുക.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'ഓട്ടോമാറ്റിക്കിൽ പാസ്-ത്രൂവിന് ശബ്ദമില്ലെങ്കിലോ തടസ്സങ്ങളുണ്ടെങ്കിലോ ഇത് പരീക്ഷിക്കുക.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'ഓട്ടോമാറ്റിക്കിൽ TrueHD പ്ലേ ചെയ്യുമ്പോൾ Atmos ലഭിക്കാതിരിക്കുകയും, ആപ്പ് പാക്കർ ഉപയോഗിക്കുമ്പോൾ മറ്റ് ഫോർമാറ്റുകൾ ആരംഭിക്കാതിരിക്കുകയും ചെയ്യുന്നുവെങ്കിൽ ഇത് പരീക്ഷിക്കുക.';

  @override
  String get settingsAudioPassthroughFallback =>
      'ശബ്ദമില്ലാത്ത പാസ്-ത്രൂ ഡീകോഡ് ചെയ്യുക';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'ഔട്ട്പുട്ടിന് ഒരു പാസ്-ത്രൂ ട്രാക്ക് പ്ലേ ചെയ്യാൻ കഴിയാതെ ശബ്ദമില്ലാതിരിക്കുകയാണെങ്കിൽ, പകരം ഈ ഉപകരണത്തിൽ അത് ഡീകോഡ് ചെയ്യുക.';

  @override
  String get settingsDownmixToStereoDescription =>
      'ഡീകോഡ് ചെയ്ത എല്ലാ ഓഡിയോയും രണ്ട് ചാനലുകളിലേക്ക് മിക്സ് ചെയ്യുക.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) ഉൾപ്പെടെ E-AC-3 ബിറ്റ് സ്ട്രീം ചെയ്യുക.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X ഉൾപ്പെടെ DTS-HD ബിറ്റ് സ്ട്രീം ചെയ്യുക.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos ഉൾപ്പെടെ TrueHD ബിറ്റ് സ്ട്രീം ചെയ്യുക.';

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
  String get subtitleDownloadLanguages => 'സബ്ടൈറ്റിൽ ഡൗൺലോഡ് ഭാഷകൾ';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'സബ്ടൈറ്റിലുകൾ ഡൗൺലോഡ് ചെയ്യുമ്പോൾ തിരയേണ്ട ഭാഷകൾ (പരമാവധി 5). നിങ്ങളുടെ ഡിഫോൾട്ട് സബ്ടൈറ്റിൽ ഭാഷയിൽ നിന്നോ വീഡിയോയിൽ നിന്നോ തിരഞ്ഞെടുക്കുന്ന ഒരു ഭാഷയിൽ ഓട്ടോ തിരയും.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'ഇഷ്ടപ്പെട്ട ദ്വിതീയ സബ്ടൈറ്റിൽ ഭാഷ';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'ഒരേ സമയം രണ്ടാമതൊരു സബ്ടൈറ്റിൽ ട്രാക്ക് കൂടി കാണിക്കുക. ഇതോടെ സബ്ടൈറ്റിൽ മെനുവിൽ ആദ്യം പ്രാഥമികമോ ദ്വിതീയമോ ആയ ട്രാക്ക് ഏതെന്ന് ചോദിക്കും';

  @override
  String get defaultToNoSubtitles =>
      'സബ്‌ടൈറ്റിലുകൾ ഇല്ല എന്നതിലേക്ക് ഡിഫോൾട്ട്';

  @override
  String get turnOffSubtitlesByDefault =>
      'സ്ഥിരസ്ഥിതിയായി സബ്‌ടൈറ്റിലുകൾ ഓഫാക്കുക';

  @override
  String get subtitleSize => 'ഉപശീർഷക വലുപ്പം';

  @override
  String get primarySubtitleSlot => 'പ്രാഥമിക ട്രാക്ക്';

  @override
  String get secondarySubtitleSlot => 'ദ്വിതീയ ട്രാക്ക്';

  @override
  String get secondarySubtitleTrack => 'ദ്വിതീയ സബ്ടൈറ്റിലുകൾ';

  @override
  String get secondaryDelayAdjustment => 'ദ്വിതീയ ഡിലേ ക്രമീകരണം';

  @override
  String decreaseValue(String setting) {
    return '$setting കുറയ്ക്കുക';
  }

  @override
  String increaseValue(String setting) {
    return '$setting കൂട്ടുക';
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
  String get semiTransparentWhite => 'അർദ്ധസുതാര്യമായ വെള്ള';

  @override
  String get lightGray => 'ഇളം ചാരനിറം';

  @override
  String get darkGray => 'കടും ചാരനിറം';

  @override
  String get blue => 'നീല';

  @override
  String get magenta => 'മജന്ത';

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
    return '$profile റീസെറ്റ് ചെയ്യണോ?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'ഇത് സെർവറിൽ നിന്ന് $profile പ്രൊഫൈൽ ഇല്ലാതാക്കുകയും, ഈ ഉപകരണത്തിൽ സിങ്ക് ചെയ്ത എല്ലാ ക്രമീകരണങ്ങളും ഡിഫോൾട്ടിലേക്ക് മാറ്റുകയും ചെയ്യും.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'ഇത് സെർവറിൽ സേവ് ചെയ്ത എല്ലാ പ്രൊഫൈലുകളും ഇല്ലാതാക്കുകയും, ഈ ഉപകരണത്തിൽ സിങ്ക് ചെയ്ത എല്ലാ ക്രമീകരണങ്ങളും ഡിഫോൾട്ടിലേക്ക് മാറ്റുകയും ചെയ്യും.';

  @override
  String profileReset(String profile) {
    return '$profile പ്രൊഫൈൽ ഡിഫോൾട്ടിലേക്ക് റീസെറ്റ് ചെയ്തു.';
  }

  @override
  String get resetRatingsTitle => 'റേറ്റിംഗുകൾ റീസെറ്റ് ചെയ്യണോ?';

  @override
  String get resetRatingsDescription =>
      'കാണിക്കുന്ന ഉറവിടങ്ങളും അവയുടെ ക്രമവും ഉൾപ്പെടെ എല്ലാ റേറ്റിംഗ് ക്രമീകരണങ്ങളും ഇത് ഡിഫോൾട്ടിലേക്ക് മാറ്റും.';

  @override
  String get ratingsReset => 'റേറ്റിംഗുകൾ ഡിഫോൾട്ടിലേക്ക് റീസെറ്റ് ചെയ്തു.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile പ്രൊഫൈൽ റീസെറ്റ് ചെയ്യാനായില്ല.';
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
  String get tvOfflineDownloads => 'ഓഫ്-ലൈൻ ഡൗൺലോഡുകൾ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'ഐറ്റം പേജുകളിൽ ഡൗൺലോഡ് ഓപ്ഷനുകൾ കാണിക്കുക';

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
  String get sdCard => 'SD കാർഡ്';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android-ൽ Moonfin-ന് സ്വന്തം ഫോൾഡറുകളിലേക്ക് മാത്രമേ എഴുതാൻ അനുവാദമുള്ളൂ, ഈ ഉപകരണത്തിൽ നീക്കം ചെയ്യാവുന്ന സ്റ്റോറേജ് ഇല്ല. മറ്റ് ആപ്പുകൾക്ക് ആക്സസ് ചെയ്യാൻ കഴിയുന്നിടത്ത് ഡൗൺലോഡുകൾ സൂക്ഷിക്കാൻ മുകളിലുള്ള \"Downloads ഫോൾഡറിൽ സേവ് ചെയ്യുക\" ഓണാക്കുക.';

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
      'ട്രാൻസ്കോഡിംഗ്: ശേഷിക്കുന്ന സമയം ലഭ്യമല്ല';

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
  String get showLiveTvButton => 'ലൈവ് TV ബട്ടൺ കാണിക്കുക';

  @override
  String get showDownloadsButton => 'ഡൗൺലോഡുകൾ ബട്ടൺ കാണിക്കുക';

  @override
  String get showLibrariesInButton => 'ടൂൾബാറിൽ ലൈബ്രറികൾ കാണിക്കുക';

  @override
  String get showLibrariesIndividually => 'ലൈബ്രറികൾ വെവ്വേറെ കാണിക്കുക';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'ലൈബ്രറികൾ മെനുവിന് പകരം നാവിഗേഷൻ ബാറിൽ ഓരോ ലൈബ്രറിയും പ്രത്യേക ബട്ടണായി കാണിക്കുക';

  @override
  String get navbarAlwaysExpanded => 'നാവ്ബാർ ലേബലുകൾ എപ്പോഴും വിപുലീകരിക്കുക';

  @override
  String get showSeerrButton => 'Seerr ബട്ടൺ കാണിക്കുക';

  @override
  String get navbarOpacity => 'നവബാർ അതാര്യത';

  @override
  String get navbarColor => 'നവബാർ നിറം';

  @override
  String get mediaBarOverlayColor => 'ഓവർലേ നിറം';

  @override
  String get mediaBarOverlayOpacity => 'ഓവർലേ അതാര്യത';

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
  String get mergeLibrariesByType => 'സിനിമ, പരമ്പര ലൈബ്രറികൾ ലയിപ്പിക്കുക';

  @override
  String get mergeLibrariesByTypeDescription =>
      'മൾട്ടി-സെർവർ ലൈബ്രറികൾ ഓണായിരിക്കുമ്പോൾ, എല്ലാ സെർവറുകൾക്കുമായി ഒരു \'സിനിമകൾ\' ലൈബ്രറിയും ഒരു \'പരമ്പരകൾ\' ലൈബ്രറിയും കാണിക്കുക. ഒന്നിലധികം സെർവറുകളിലുള്ള ഒരു ശീർഷകം ഒരിക്കൽ മാത്രം പട്ടികപ്പെടുത്തും.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സെർവറുകളിൽ',
      one: '$count സെർവറിൽ',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'മാറ്റം വരുത്താനായില്ല: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'അടുത്തിടെ ചേർത്തതും റിലീസായതും';

  @override
  String get hideWatchedInRecentRows => 'കണ്ടവ മറയ്ക്കുക';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'അടുത്തിടെ ചേർത്തവ, അടുത്തിടെ റിലീസ് ചെയ്തവ എന്നീ ഹോം നിരകളിൽ നിന്ന് കണ്ട ഉള്ളടക്കങ്ങൾ മറയ്ക്കുക.';

  @override
  String get mergeRecentRowsByType =>
      'തരം അനുസരിച്ച് സമീപകാല നിരകൾ ലയിപ്പിക്കുക';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'ഹോമിലെ \'സമീപകാലത്ത് ചേർത്തവ\', \'സമീപകാലത്ത് റിലീസ് ചെയ്തവ\' എന്നീ വരികൾക്കായി ഒരേ തരത്തിലുള്ള വ്യത്യസ്ത ലൈബ്രറികൾ സംയോജിപ്പിക്കുക.';

  @override
  String get libraryView => 'ലൈബ്രറി കാഴ്ച';

  @override
  String get libraryStyle => 'വീഡിയോ ലൈബ്രറി ശൈലി';

  @override
  String get libraryStyleDescription =>
      'ഐക്കൺ ബട്ടണുകളുള്ള യഥാർത്ഥ ഹെഡറാണ് ക്ലാസിക്. മോഡേൺ ശൈലിയിൽ തിരയലും ലേബലുള്ള അടുക്കുക, ഗ്രൂപ്പ്, ഫിൽട്ടർ ബട്ടണുകളും ഒരൊറ്റ ബാറിൽ കാണിക്കുന്നു. ഡോക്ക്ഡ് ശൈലിയിൽ നിയന്ത്രണങ്ങളും അക്ഷരങ്ങളും ഒരു സൈഡ് പാനലിലേക്ക് മാറ്റുന്നു.';

  @override
  String get libraryStyleDescriptionPhone =>
      'ഐക്കൺ ബട്ടണുകളുള്ള യഥാർത്ഥ ഹെഡറാണ് ക്ലാസിക്. മോഡേൺ ശൈലിയിൽ തിരയലിന് താഴെ ലേബലുള്ള അടുക്കുക, ഗ്രൂപ്പ്, ഫിൽട്ടർ ചിപ്പുകൾ ചേർക്കുന്നു. ഡോക്ക്ഡ് ശൈലിയിൽ നിയന്ത്രണങ്ങൾ സ്ക്രീനിന്റെ താഴെയുള്ള ഒരു ബാറിൽ സൂക്ഷിക്കുന്നു.';

  @override
  String get libraryStyleClassic => 'ക്ലാസിക്';

  @override
  String get libraryStyleModern => 'മോഡേൺ';

  @override
  String get libraryStyleDocked => 'താഴെ ഉറപ്പിച്ചത്';

  @override
  String get bookLibraryStyle => 'പുസ്തക ലൈബ്രറി ശൈലി';

  @override
  String get bookLibraryStyleDescription =>
      'ക്ലാസിക് എന്നത് ഫീച്ചർ ചെയ്ത ശീർഷകത്തിന് താഴെയുള്ള യഥാർത്ഥ ഷെൽഫുകളാണ്. റീഡിംഗ് റൂം നിങ്ങൾ വായിച്ചുകൊണ്ടിരിക്കുന്നവ വലിയ കാർഡുകളിൽ മുന്നിൽ കാണിക്കുന്നു. ബുക്ക്സ്റ്റോർ മുഴുവൻ ലൈബ്രറിയും ഒരു ഗ്രിഡിൽ ബ്രൗസ് ചെയ്യാൻ സഹായിക്കുന്നു.';

  @override
  String get bookLibraryStyleClassic => 'ക്ലാസിക്';

  @override
  String get bookLibraryStyleReadingRoom => 'വായനാമുറി';

  @override
  String get bookLibraryStyleBookstore => 'പുസ്തകശാല';

  @override
  String get musicLibraryStyle => 'മ്യൂസിക് ലൈബ്രറി ശൈലി';

  @override
  String get musicLibraryStyleDescription =>
      'ക്ലാസിക് എന്നത് \'വീണ്ടും തുടങ്ങുക\' കാർഡിന് താഴെയുള്ള യഥാർത്ഥ വരികളാണ്. ക്വിക്ക് ആക്സസ് നിങ്ങളുടെ സമീപകാല ആൽബങ്ങളുടെയും പ്ലേലിസ്റ്റുകളുടെയും ഗ്രിഡോടെ ആരംഭിക്കുന്നു. ഇമ്മേഴ്സീവ് നിങ്ങൾ കേട്ടുകൊണ്ടിരിക്കുന്ന ആൽബത്തിന് മുൻഗണന നൽകുന്നു.';

  @override
  String get musicLibraryStyleClassic => 'ക്ലാസിക്';

  @override
  String get musicLibraryStyleQuickAccess => 'ദ്രുത പ്രവേശനം';

  @override
  String get musicLibraryStyleImmersive => 'ഇമ്മേഴ്സീവ്';

  @override
  String get jumpBackIn => 'വീണ്ടും കേൾക്കാം';

  @override
  String get yourPlaylists => 'നിങ്ങളുടെ പ്ലേലിസ്റ്റുകൾ';

  @override
  String get fromThisAlbum => 'ഈ ആൽബത്തിൽ നിന്ന്';

  @override
  String get searchMusic => 'സംഗീതം തിരയുക';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പരമ്പരകൾ',
      one: '$count പരമ്പര',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count എണ്ണം പുരോഗതിയിലാണ്';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'എല്ലാ $count ടൈറ്റിലുകളും കാണുക',
      one: '$count ടൈറ്റിൽ കാണുക',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'പുസ്തകങ്ങൾ തിരയുക';

  @override
  String get libraryShowLabel => 'കാണിക്കുക';

  @override
  String get libraryAToZ => 'A മുതൽ Z വരെ';

  @override
  String get libraryJumpToLetter => 'അക്ഷരത്തിലേക്ക് പോകുക';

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
  String get libraryOrder => 'ലൈബ്രറി ക്രമം';

  @override
  String get libraryOrderSubtitle =>
      'നിങ്ങളുടെ ലൈബ്രറികളുടെ ക്രമം തിരഞ്ഞെടുക്കുക';

  @override
  String get libraryOrderDescription =>
      'എന്റെ മീഡിയ, അടുത്തിടെ ചേർത്ത വരികൾ, നാവിഗേഷൻ ബാർ എന്നിവയിൽ നിങ്ങളുടെ ലൈബ്രറികൾ ഈ ക്രമത്തിൽ കാണിക്കും. ഈ ക്രമം നിങ്ങളുടെ സെർവർ അക്കൗണ്ടിൽ സേവ് ചെയ്യുന്നതിനാൽ, നിങ്ങൾ സൈൻ ഇൻ ചെയ്യുന്ന മറ്റ് ആപ്പുകളിലും ഇതേ ക്രമം തന്നെയായിരിക്കും.';

  @override
  String get libraryOrderTvHint =>
      'ഹൈലൈറ്റ് ചെയ്ത ലൈബ്രറി നീക്കാൻ ഇടത്തോ വലത്തോ അമർത്തുക.';

  @override
  String get libraryOrderSaveFailed => 'ലൈബ്രറി ക്രമം സംരക്ഷിക്കാനായില്ല';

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
  String get peekHomeRows => 'ഹോം വരികൾ ചെറുതായി കാണിക്കുക';

  @override
  String get peekHomeRowsDescription =>
      'മീഡിയ ബാറിന്റെ താഴെയായി ആദ്യ വരിയുടെ മുകൾ പകുതി കാണിക്കുക';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'ഓഫ്';

  @override
  String get mediaBarModeBookshelf => 'പുസ്തകഷെൽഫ്';

  @override
  String get mediaBarModeGallery => 'ഗാലറി';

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
  String get mediaBarSourceType => 'ഉറവിടം';

  @override
  String get mediaBarSourceRandom => 'റാൻഡം';

  @override
  String get mediaBarSortOrder => 'അടുക്കുന്ന ക്രമം';

  @override
  String get mediaBarSortOrderDescription =>
      'തിരഞ്ഞെടുത്ത മീഡിയ ബാർ സ്ലൈഡുകൾ കാണിക്കുന്ന ക്രമം';

  @override
  String get mediaBarSortDefault => 'സോഴ്സിന്റെ തനത് ക്രമം';

  @override
  String get mediaBarSortRandom => 'റാൻഡം';

  @override
  String get mediaBarSortDateAddedNewest => 'ചേർത്ത തീയതി (പുതിയത് ആദ്യം)';

  @override
  String get mediaBarSortDateAddedOldest => 'ചേർത്ത തീയതി (പഴയത് ആദ്യം)';

  @override
  String get mediaBarSortReleaseDateNewest => 'റിലീസ് തീയതി (പുതിയത് ആദ്യം)';

  @override
  String get mediaBarSortReleaseDateOldest => 'റിലീസ് തീയതി (പഴയത് ആദ്യം)';

  @override
  String get mediaBarNewReleaseBanner => 'പുതിയ റിലീസ് ബാനർ';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'ഒരു എപ്പിസോഡ് സംപ്രേഷണം ചെയ്ത ശേഷം എത്ര കാലം വരെ അത് പുതിയതായി കണക്കാക്കണം.';

  @override
  String get mediaBarNewSeries => 'പുതിയ പരമ്പര';

  @override
  String get mediaBarNewSeason => 'പുതിയ സീസൺ';

  @override
  String get mediaBarNewEpisode => 'പുതിയ എപ്പിസോഡ്';

  @override
  String get mediaBarNewEpisodes => 'പുതിയ എപ്പിസോഡുകൾ';

  @override
  String get mediaBarNewMovie => 'പുതിയ സിനിമ';

  @override
  String get mediaBarNewReleasesSection => 'പുതിയ റിലീസുകൾ';

  @override
  String get mediaBarSourceNewReleasesAll => 'പുതിയ റിലീസുകൾ';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'പുതിയ പരമ്പരകൾ, സീസണുകൾ, എപ്പിസോഡുകൾ, സിനിമകൾ എന്നിവ അടയാളപ്പെടുത്തുക.';

  @override
  String get mediaBarNewReleaseKinds => 'ലേബലുകൾ';

  @override
  String get mediaBarNewEpisodeDays => 'പുതിയ എപ്പിസോഡ് കാലാവധി';

  @override
  String get mediaBarNewMovieDays => 'പുതിയ സിനിമ കാലാവധി';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'റിലീസായ ശേഷം ഒരു സിനിമ എത്ര കാലം \'പുതിയത്\' ആയി തുടരും. തിയേറ്റർ സിനിമകൾ പലപ്പോഴും റിലീസിന് കുറച്ച് കഴിഞ്ഞാണ് സെർവറുകളിൽ എത്തുന്നത്, അതിനാൽ എപ്പിസോഡുകളെക്കാൾ കൂടുതൽ കാലാവധി നൽകുക.';

  @override
  String get mediaBarNewMovieDetail => 'ടാഗ്-ലൈൻ കാണിക്കുക';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'പുതിയ സിനിമ എന്ന ലേബലിന് താഴെ സിനിമയുടെ ടാഗ്-ലൈൻ കാണിക്കുക. ടാഗ്-ലൈൻ ഇല്ലെങ്കിൽ ലേബൽ മാത്രമേ കാണിക്കൂ.';

  @override
  String get mediaBarFollowedFirst => 'പിന്തുടരുന്ന പരമ്പരകൾ ആദ്യം';

  @override
  String get mediaBarFollowedFirstDescription =>
      'നിങ്ങൾ കാണാൻ തുടങ്ങിയതോ പ്രിയപ്പെട്ടവയായി അടയാളപ്പെടുത്തിയതോ ആയ പരമ്പരകൾ ആദ്യം വരും.';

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
  String get trailerVolume => 'ട്രെയിലർ വോളിയം';

  @override
  String get trailerVolumeDescription =>
      'മീഡിയ ബാറിലെ ട്രെയിലറുകൾ പ്ലേ ചെയ്യേണ്ട ശബ്ദനില';

  @override
  String get trailerCaptions => 'ട്രെയിലർ അടിക്കുറിപ്പുകൾ';

  @override
  String get trailerCaptionsDescription =>
      'YouTube ട്രെയിലറുകളിൽ അടിക്കുറിപ്പുകൾ കാണിക്കുക';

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
  String get previewVolume => 'പ്രിവ്യൂ വോളിയം';

  @override
  String get previewVolumeDescription =>
      'കാർഡുകളിലെ മീഡിയ പ്രിവ്യൂകൾ എത്ര ഉച്ചത്തിൽ പ്ലേ ചെയ്യണം';

  @override
  String get latestMedia => 'ഏറ്റവും പുതിയ മീഡിയ';

  @override
  String get recentlyReleased => 'അടുത്തിടെ പുറത്തിറങ്ങിയത്';

  @override
  String get recentlyReleasedSeriesType =>
      'അടുത്തിടെ റിലീസായ പരമ്പരകൾ അടുക്കേണ്ട രീതി';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'അടുത്തിടെ റിലീസായ പരമ്പരകളുടെ ഹോം വരികൾ പരമ്പര, ഏറ്റവും പുതിയ സീസൺ, അല്ലെങ്കിൽ ഏറ്റവും പുതിയ എപ്പിസോഡ് സംപ്രേഷണ തീയതി അനുസരിച്ച് അടുക്കുക';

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
  String get favoriteChannels => 'പ്രിയപ്പെട്ട ചാനലുകൾ';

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
  String get continueWatchingDefaultAction => 'ഡിഫോൾട്ട് പ്രവർത്തനം';

  @override
  String get continueWatchingDefaultActionDescription =>
      'കാണുന്നത് തുടരുക അല്ലെങ്കിൽ അടുത്തത് വിഭാഗത്തിലെ ഒരു ഇനം തിരഞ്ഞെടുക്കുമ്പോൾ എന്ത് സംഭവിക്കും';

  @override
  String get goToDetailsScreen => 'വിശദാംശങ്ങളിലേക്ക് പോവുക';

  @override
  String get playImmediately => 'ഉടൻ പ്ലേ ചെയ്യുക';

  @override
  String get nextUpMaxDays => 'അടുത്തത് നിരയിലെ പരമാവധി ദിവസങ്ങൾ';

  @override
  String get nextUpMaxDaysDescription =>
      'അവസാനം കണ്ടതിനു ശേഷം ഒരു പരമ്പര എത്ര കാലം അടുത്തത് വിഭാഗത്തിൽ നിലനിൽക്കും';

  @override
  String daysValue(int days) {
    return '$days ദിവസങ്ങൾ';
  }

  @override
  String get fullScreenRows => 'വിപുലീകരിച്ച ഹോം വരികൾ';

  @override
  String get fullScreenRowsDescription =>
      'ഹോം വരികൾ ഒരു സ്ക്രീനിന് 1 വരിയായി പരിമിതപ്പെടുത്തുക';

  @override
  String get homeRowsPadding => 'വരികൾക്കിടയിലെ അകലം';

  @override
  String get homeRowsPaddingDescription =>
      'ഹോം വരികൾക്കിടയിലുള്ള അകലം ക്രമീകരിക്കുക';

  @override
  String get homeRowsPaddingClassic => 'ക്ലാസിക് വരികളുടെ അകലം';

  @override
  String get homeRowsPaddingModern => 'മോഡേൺ വരികളുടെ അകലം';

  @override
  String get homeRowsGenresAndStudios => 'വിഭാഗങ്ങളും സ്റ്റുഡിയോകളും';

  @override
  String get homeRowsExternalLists => 'ബാഹ്യ ലിസ്റ്റുകൾ';

  @override
  String get homeRowsStreamingServices => 'സ്ട്രീമിംഗ് സേവനങ്ങൾ';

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
  String get pinSynced => 'PIN സിങ്ക് ചെയ്തു';

  @override
  String get pinResetFailed =>
      'സെർവറിലെ PIN മായ്ക്കാൻ കഴിഞ്ഞില്ല. അത് ഇപ്പോഴും സെറ്റ് ചെയ്തിട്ടുണ്ടെങ്കിൽ, നീക്കം ചെയ്യാൻ ഒരു സെർവർ അഡ്മിനിസ്ട്രേറ്ററോട് ആവശ്യപ്പെടുക.';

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
  String get screensaverDuringAudio =>
      'സംഗീതവും ഓഡിയോ ബുക്കുകളും കേൾക്കുമ്പോൾ കാണിക്കുക';

  @override
  String get screensaverDuringAudioDescription =>
      'കവർ ആർട്ട് മണിക്കൂറുകളോളം സ്ക്രീനിൽ നിൽക്കാതിരിക്കാൻ, ഓഡിയോ പ്ലേ ചെയ്യുമ്പോൾ സ്ക്രീൻ സേവർ ആരംഭിക്കാൻ അനുവദിക്കുക.';

  @override
  String get sleepAfterIdle => 'TV സ്ലീപ്പ് ആകാൻ അനുവദിക്കേണ്ട സമയം';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'TV-യുടെ സ്വന്തം സ്ക്രീൻ സേവറും സ്ലീപ്പ് ടൈമറും പ്രവർത്തിക്കാനായി, ഇത്ര നേരം ബട്ടൺ അമർത്തിയില്ലെങ്കിൽ Moonfin അടയ്ക്കും. താൽക്കാലികമായി നിർത്തിവെച്ചവ ആദ്യം പൂർണ്ണമായി നിർത്തും, അതിനാൽ പുനരാരംഭിക്കേണ്ട സ്ഥാനം നഷ്ടമാകില്ല.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'ഇത്രയും നേരം ബട്ടണൊന്നും അമർത്താതിരുന്നാൽ, സ്ക്രീൻ നിങ്ങളുടെ Apple TV-യുടെ സ്വന്തം സ്ക്രീൻസേവറിനും സ്ലീപ്പ് ക്രമീകരണത്തിനും കൈമാറും. Moonfin തുറന്നുതന്നെ തുടരുന്നതിനാൽ നിർത്തിയ ഇടത്തുനിന്ന് തന്നെ തുടരാം.';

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
  String get screensaverVisualComponents => 'ദൃശ്യ ഘടകങ്ങൾ';

  @override
  String get screensaverLibraryContent => 'ലൈബ്രറി ഉള്ളടക്കം';

  @override
  String get screensaverBackdrop => 'പശ്ചാത്തലം';

  @override
  String get screensaverBackdropBlack => 'കറുപ്പ്';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'ശാന്തം';

  @override
  String get screensaverBackdropNeonPulse => 'നിയോൺ പൾസ്';

  @override
  String get screensaverBackdropAurora => 'അറോറ';

  @override
  String get screensaverAdditionalComponent => 'അധിക ഘടകം';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin ലോഗോ';

  @override
  String get screensaverComponentRunner => 'റണ്ണർ';

  @override
  String get screensaverComponentMovement => 'ഘടകങ്ങളുടെ ചലനം';

  @override
  String get screensaverComponentPosition => 'ഘടകങ്ങളുടെ സ്ഥാനം';

  @override
  String get screensaverComponentSize => 'ഘടകങ്ങളുടെ വലുപ്പം';

  @override
  String get screensaverSourceLibrariesDefault => 'എല്ലാം (സ്ഥിരസ്ഥിതി)';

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
  String get mdblistWatchingNow => 'MDBList-ൽ കാണുന്നത്';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count പേർ കാണുന്നു';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users പേർ ഇപ്പോൾ കാണുന്നു · $movies സിനിമകൾ · $shows പരമ്പരകൾ';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users പേർ ഇന്ന് കണ്ടു · $movies സിനിമകൾ · $shows പരമ്പരകൾ';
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
  String get moonbaseAddress => 'Moonbase വിലാസം';

  @override
  String get pluginConnected => 'കണക്റ്റ് ചെയ്തു';

  @override
  String pluginConnectedVersion(String version) {
    return 'കണക്റ്റ് ചെയ്തു, പതിപ്പ് $version';
  }

  @override
  String get pluginSyncOn => 'സിങ്ക് ഓൺ';

  @override
  String get pluginSyncOff => 'സിങ്ക് ഓഫ്';

  @override
  String get syncProfileDescription =>
      'നിങ്ങൾ മറ്റൊന്ന് തിരഞ്ഞെടുക്കുന്നതുവരെ ഈ ഉപകരണം തിരഞ്ഞെടുത്ത പ്രൊഫൈലുമായി സിങ്ക് ചെയ്യും.';

  @override
  String get profileAppliesEverywhere => 'എല്ലായിടത്തും ബാധകമാണ്';

  @override
  String get profileOverridesGlobal => 'ഗ്ലോബൽ ക്രമീകരണത്തെ മറികടക്കുന്നു';

  @override
  String get profileThisDevice => 'ഈ ഉപകരണം';

  @override
  String get profileLoad => 'ലോഡ് ചെയ്യുക';

  @override
  String get profileLoadSubtitle => 'സെർവറിൽ നിന്ന് ഈ ഉപകരണത്തിലേക്ക്';

  @override
  String get profileSaveSubtitle => 'ഈ ഉപകരണത്തിൽ നിന്ന് സെർവറിലേക്ക്';

  @override
  String resetNamedProfile(String profile) {
    return '$profile പ്രൊഫൈൽ റീസെറ്റ് ചെയ്യുക';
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
  String get genresAndTags => 'വിഭാഗങ്ങളും ടാഗുകളും';

  @override
  String get seerrDiscoveryRows => 'Seerr ഡിസ്കവറി വരികൾ';

  @override
  String get seerrDiscoverSliders => 'Seerr ഡിസ്കവർ സ്ലൈഡറുകൾ';

  @override
  String get yourWatchlist => 'നിങ്ങളുടെ കാണാനുള്ള പട്ടിക';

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
  String get showMissingCollectionItems =>
      'ശേഖരത്തിൽ ഇല്ലാത്ത ഇനങ്ങൾ കാണിക്കുക';

  @override
  String get showMissingCollectionItemsDesc =>
      'ശേഖര പേജുകളിൽ ലഭ്യമല്ലാത്ത ഇനങ്ങൾ ഉൾപ്പെടുത്തുക';

  @override
  String get showSeerrAvailabilityBadges => 'Seerr ലഭ്യതാ ബാഡ്ജുകൾ കാണിക്കുക';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'ആപ്പിലുടനീളമുള്ള പോസ്റ്ററുകളിലും സീസണുകളിലും Seerr നില കാണിക്കുക';

  @override
  String get seerrBadgeStyle => 'ബാഡ്ജ് ശൈലി';

  @override
  String get seerrBadgeStyleDescription =>
      'ബാഡ്ജ് Seerr-ന്റെ ഡോട്ട് ഒരു കോണിൽ കാണിക്കും. ബാനർ പോസ്റ്ററിന്റെ മുകളിൽ കുറുകെ സ്റ്റാറ്റസ് കാണിക്കും.';

  @override
  String get seerrBadgeStyleBadge => 'ബാഡ്ജ്';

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
  String get seerrNotifyNewMediaTitle => 'പുതിയ മീഡിയ ചേർത്തു';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'സെർവർ ലൈബ്രറിയിൽ പുതുതായി ചേർക്കുന്ന എന്തും';

  @override
  String get seerrTestNotification => 'ടെസ്റ്റ് അറിയിപ്പ് അയയ്ക്കുക';

  @override
  String get seerrTestNotificationDesc =>
      'ആപ്പിനുള്ളിലെയും പശ്ചാത്തലത്തിലെയും പുഷ് അറിയിപ്പുകൾ എത്തുന്നുണ്ടോയെന്ന് പരിശോധിക്കുക';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ഉപകരണങ്ങളിലേക്ക്',
      one: '$countString ഉപകരണത്തിലേക്ക്',
    );
    return '$_temp0 അയച്ചു.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'ആപ്പിലെ അറിയിപ്പ് അയച്ചു. സെർവർ പുഷ് പ്രവർത്തനക്ഷമമാക്കിയിട്ടില്ല.';

  @override
  String get seerrTestNotificationFailed =>
      'ടെസ്റ്റ് അറിയിപ്പ് അയയ്ക്കാനായില്ല';

  @override
  String get seerrPushServerStatus => 'സെർവർ പുഷ്';

  @override
  String get seerrPushDeviceStatus => 'ഉപകരണ പുഷ്';

  @override
  String get seerrPushDeviceRegistered => 'രജിസ്റ്റർ ചെയ്തു';

  @override
  String get seerrPushDeviceNotRegistered => 'രജിസ്റ്റർ ചെയ്തിട്ടില്ല';

  @override
  String get notificationsTitle => 'അറിയിപ്പുകൾ';

  @override
  String get notificationsSettingsSubtitle =>
      'സെർവറിൽ നിന്നുള്ള അറിയിപ്പുകൾ, നിശ്ശബ്ദ സമയം, ചരിത്രം';

  @override
  String get notificationsSeerrLink =>
      'ഏതൊക്കെ അഭ്യർത്ഥന, പ്രശ്ന, ലൈബ്രറി അറിയിപ്പുകളാണ് ലഭിക്കേണ്ടതെന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get notificationsLibrarySection => 'ലൈബ്രറി';

  @override
  String get notificationsNewEpisodes => 'പുതിയ എപ്പിസോഡുകൾ';

  @override
  String get notificationsNewEpisodesDescription =>
      'സിനിമകളുടെ അറിയിപ്പുകൾ എപ്പോഴും വരും. നിങ്ങൾ പ്രിയപ്പെട്ടവയിൽ ചേർത്തതോ കണ്ടുതുടങ്ങിയതോ ആയവയാണ് നിങ്ങൾ കാണുന്ന പരമ്പരകൾ.';

  @override
  String get notificationsNewEpisodesAll => 'എല്ലാ പരമ്പരകളും';

  @override
  String get notificationsNewEpisodesWatching => 'ഞാൻ കാണുന്ന പരമ്പരകൾ മാത്രം';

  @override
  String get notificationsRecordings => 'റെക്കോർഡിംഗുകൾ';

  @override
  String get notificationsRecordingsSubtitle =>
      'നിങ്ങൾ ഷെഡ്യൂൾ ചെയ്ത റെക്കോർഡിംഗ് പൂർത്തിയാകുമ്പോഴോ പരാജയപ്പെടുമ്പോഴോ';

  @override
  String get notificationsOtherSection => 'മറ്റുള്ളവ';

  @override
  String get quietHours => 'നിശ്ശബ്ദ സമയം';

  @override
  String get quietHoursSubtitle =>
      'ഫോൺ അറിയിപ്പുകൾ തടഞ്ഞുവെച്ച്, നിശ്ശബ്ദ സമയം കഴിയുമ്പോൾ ഒരൊറ്റ സംഗ്രഹമായി അയയ്ക്കുക';

  @override
  String get quietHoursStart => 'ആരംഭം';

  @override
  String get quietHoursEnd => 'അവസാനം';

  @override
  String get notificationHistory => 'അറിയിപ്പ് ചരിത്രം';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'വായിക്കാത്ത $countString എണ്ണം',
      one: 'വായിക്കാത്ത $countString എണ്ണം',
      zero: 'വായിക്കാത്തവ ഒന്നുമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'ഇതുവരെ അറിയിപ്പുകളൊന്നുമില്ല';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ഉപകരണങ്ങളിലേക്ക്',
      one: '$countString ഉപകരണത്തിലേക്ക്',
    );
    return '$_temp0 അയച്ചു.';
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
          '$countString ഉപകരണങ്ങൾ നിലവിൽ രജിസ്റ്റർ ചെയ്തിട്ടില്ലാത്തതിനാൽ നീക്കം ചെയ്തു.',
      one:
          '$countString ഉപകരണം നിലവിൽ രജിസ്റ്റർ ചെയ്തിട്ടില്ലാത്തതിനാൽ നീക്കം ചെയ്തു.',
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
      other: '$countString ഉപകരണങ്ങളുമായി ബന്ധപ്പെടാനായില്ല.',
      one: '$countString ഉപകരണവുമായി ബന്ധപ്പെടാനായില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'ആപ്പിലെ അറിയിപ്പ് അയച്ചു. പുഷ് അറിയിപ്പുകൾക്കായി ഉപകരണങ്ങളൊന്നും രജിസ്റ്റർ ചെയ്തിട്ടില്ല.';

  @override
  String get notificationChannelGeneral => 'പൊതുവായത്';

  @override
  String get notificationChannelRequests => 'പുതിയ അഭ്യർത്ഥനകൾ';

  @override
  String get notificationChannelRequestUpdates => 'അഭ്യർത്ഥന അപ്ഡേറ്റുകൾ';

  @override
  String get notificationChannelIssues => 'പ്രശ്നങ്ങൾ';

  @override
  String get notificationChannelNewMedia => 'പുതിയ മീഡിയ';

  @override
  String get notificationChannelReminders => 'ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get notificationChannelMessages => 'സെർവർ സന്ദേശങ്ങൾ';

  @override
  String get notificationChannelWatchParty => 'വാച്ച് പാർട്ടികൾ';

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
    return 'ഡൗൺലോഡ് ചെയ്യുന്നു · $done / $total';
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
  String get seerrWaitingForImport =>
      'ഡൗൺലോഡ് ചെയ്തു, ഇംപോർട്ടിനായി കാത്തിരിക്കുന്നു';

  @override
  String get seerrDownloadStalled => 'സ്തംഭിച്ചു';

  @override
  String get seerrDownloadFailed => 'ഡൗൺലോഡ് പരാജയപ്പെട്ടു';

  @override
  String get seerrImportBlocked => 'ഇംപോർട്ട് തടഞ്ഞു';

  @override
  String get seerrNotFoundYet => 'ഇതുവരെ കണ്ടെത്തിയില്ല';

  @override
  String get seerrSearchingIndexers => 'ഇൻഡെക്സറുകളിൽ തിരയുന്നു';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'ഇതുവരെ കണ്ടെത്തിയില്ല · $when തിരഞ്ഞു';
  }

  @override
  String get seerrNotAvailableYet => 'ഇതുവരെ ലഭ്യമല്ല';

  @override
  String seerrAvailableOn(String date) {
    return '$date മുതൽ ലഭ്യമാകും';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'അടുത്ത എപ്പിസോഡ് $date';
  }

  @override
  String get seerrGetDifferentRelease => 'മറ്റൊരു റിലീസ് എടുക്കുക';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service ഡൗൺലോഡ് ക്ലയന്റിൽ നിന്ന് $release നീക്കം ചെയ്യുകയും വീണ്ടും എടുക്കാതിരിക്കാൻ ബ്ലോക്ക് ചെയ്യുകയും മറ്റൊരു റിലീസിനായി തിരയുകയും ചെയ്യും.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'നീക്കം ചെയ്തു. $service മറ്റൊരു റിലീസിനായി തിരയുകയാണ്.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'ഡൗൺലോഡ് നീക്കം ചെയ്യാനായില്ല';

  @override
  String itemsCount(int count) {
    return '$count ഇനങ്ങൾ';
  }

  @override
  String get seerrSettings => 'Seerr ക്രമീകരണങ്ങൾ';

  @override
  String get requestMore => 'കൂടുതൽ അഭ്യർത്ഥിക്കുക';

  @override
  String get requestMore4k => '4K യിൽ കൂടുതൽ അഭ്യർത്ഥിക്കുക';

  @override
  String get request => 'അഭ്യർത്ഥിക്കുക';

  @override
  String get request4k => '4K അഭ്യർത്ഥിക്കുക';

  @override
  String get requested4k => '4K അഭ്യർത്ഥിച്ചു';

  @override
  String get cancelRequest => 'അഭ്യർത്ഥന റദ്ദാക്കുക';

  @override
  String get cancelRequest4k => '4K അഭ്യർത്ഥന റദ്ദാക്കുക';

  @override
  String get playInMoonfin => 'Moonfin എന്നതിൽ പ്ലേ ചെയ്യുക';

  @override
  String get requestedByLabel => 'അഭ്യർത്ഥിച്ചത്';

  @override
  String requestedByName(String name) {
    return '$name അഭ്യർത്ഥിച്ചു';
  }

  @override
  String get manageRequests => 'അഭ്യർത്ഥനകൾ നിയന്ത്രിക്കുക';

  @override
  String get watchlist => 'കാണാനുള്ള പട്ടിക';

  @override
  String get onWatchlist => 'കാണാനുള്ള പട്ടികയിലുണ്ട്';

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
  String get removeRequest => 'അഭ്യർത്ഥന നീക്കം ചെയ്യുക';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\" എന്നതിനായുള്ള നിങ്ങളുടെ പരാജയപ്പെട്ട അഭ്യർത്ഥന ഇല്ലാതാക്കും. പിന്നീട് നിങ്ങൾക്ക് ഇത് വീണ്ടും അഭ്യർത്ഥിക്കാം.';
  }

  @override
  String get removeFailedRequestRefused =>
      'അഭ്യർത്ഥന നീക്കം ചെയ്തില്ല. അത് വീണ്ടും ശ്രമിക്കുകയോ അതിന്റെ ഒരു ഭാഗം എത്തുകയോ ചെയ്തു.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name നൽകിയ \"$title\" എന്നതിനായുള്ള പരാജയപ്പെട്ട അഭ്യർത്ഥന ഇല്ലാതാക്കും. പിന്നീട് അവർക്ക് ഇത് വീണ്ടും അഭ്യർത്ഥിക്കാം.';
  }

  @override
  String get removeFailedRequestError =>
      'അഭ്യർത്ഥന നീക്കം ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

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
    return '4K $type അഭ്യർത്ഥിക്കുക';
  }

  @override
  String get submitRequest => 'അഭ്യർത്ഥന സമർപ്പിക്കുക';

  @override
  String get allSeasons => 'എല്ലാ സീസണുകളും';

  @override
  String get seerrSeriesContinuing =>
      'പരമ്പര തുടരുന്നു · ഭാവിയിലെ സീസണുകൾ അഭ്യർത്ഥിക്കാം';

  @override
  String get seerrSeriesMatchDescription =>
      'ഈ പരമ്പര സ്വയമേവ പൊരുത്തപ്പെടുത്താനായില്ല. ശരിയായത് താഴെ നിന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get seerrSeriesNoMatch =>
      'ഈ പരമ്പരയുമായി ചേരുന്ന ഒന്ന് കണ്ടെത്താനായില്ല, അതിനാൽ ഇത് അഭ്യർത്ഥിക്കാനാകില്ല.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr-ന് ഈ പരമ്പരയുമായി ചേരുന്നത് കണ്ടെത്താനായില്ല, അല്ലെങ്കിൽ ബന്ധപ്പെടാനായില്ല. വീണ്ടും ശ്രമിക്കുക, അല്ലെങ്കിൽ Seerr-ൽ പരമ്പര പരിശോധിക്കുക.';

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
  String get issueTypeMetadata => 'വിശദാംശങ്ങളോ ചിത്രങ്ങളോ';

  @override
  String get issueTypeVersion => 'തെറ്റായ പതിപ്പോ എഡിഷനോ';

  @override
  String get issueDetailsOptional => 'വിശദാംശങ്ങൾ (ഐച്ഛികം)';

  @override
  String get issueDetailsRequiredHint =>
      'മറ്റുള്ളവ എന്ന വിഭാഗത്തിൽ റിപ്പോർട്ട് ചെയ്യാൻ പ്രശ്നം വിവരിക്കുക.';

  @override
  String issueDetailsTooLong(int max) {
    return '$max അക്ഷരങ്ങളോ അതിൽ കുറവോ ഉപയോഗിക്കുക.';
  }

  @override
  String get issueReportPrivate =>
      'നിങ്ങളുടെ റിപ്പോർട്ട് നിങ്ങൾക്കും അഡ്മിനുകൾക്കും മാത്രമേ കാണാനാകൂ.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo യിൽ നിങ്ങളുടെ റിപ്പോർട്ട് നിങ്ങൾക്കും അഡ്മിനുകൾക്കും മാത്രമേ കാണാനാകൂ. അഡ്മിനുകൾ ഉപയോഗിക്കുന്ന ഇഷ്യൂ ട്രാക്കറിലേക്കും നിങ്ങളുടെ പേരിനോടൊപ്പം ഇത് അയയ്ക്കും.';

  @override
  String get issueReported => 'പ്രശ്നം റിപ്പോർട്ട് ചെയ്തു';

  @override
  String get issueStatusDismissed => 'തള്ളിക്കളഞ്ഞു';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count റിപ്പോർട്ടുകൾ',
      one: '$count റിപ്പോർട്ട്',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name, കൂടാതെ $count പേർ കൂടി റിപ്പോർട്ട് ചെയ്തത്';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'നിങ്ങളുടെ സെർവറിലെ അഡ്മിനുകൾ ഉപയോഗിക്കുന്ന ഇഷ്യൂ ട്രാക്കറിലേക്കും അഭിപ്രായങ്ങൾ അയയ്ക്കും.';

  @override
  String get withdrawIssueAction => 'പ്രശ്നം പിൻവലിക്കുക';

  @override
  String get withdrawIssueConfirm =>
      'ഈ പ്രശ്നം പിൻവലിക്കണോ? നിങ്ങളുടെ റിപ്പോർട്ടും കമന്റുകളും ഇല്ലാതാക്കും.';

  @override
  String get deleteSiloIssueConfirm =>
      'ഈ പ്രശ്നം ഇല്ലാതാക്കണോ? ഇതിന്റെ റിപ്പോർട്ടുകളും ടൈംലൈനും ഇല്ലാതാക്കും. ഇഷ്യൂ ട്രാക്കറിലുള്ള പകർപ്പ് നിലനിൽക്കും.';

  @override
  String get issueReportDisabled =>
      'ഈ സെർവറിൽ പ്രശ്ന റിപ്പോർട്ടിംഗ് ഓഫ് ചെയ്തിരിക്കുന്നു.';

  @override
  String get issueReportUnavailable => 'ഈ ടൈറ്റിൽ ഇനി നിങ്ങൾക്ക് ലഭ്യമല്ല.';

  @override
  String get issueReportQuota =>
      'നിങ്ങൾക്ക് പരിഹരിക്കാത്ത നിരവധി പ്രശ്നങ്ങൾ നിലവിലുണ്ട്. അവയിൽ ചിലത് പരിഹരിച്ച ശേഷം കൂടുതൽ റിപ്പോർട്ട് ചെയ്യാം.';

  @override
  String get issueReportLater =>
      'ഇപ്പോൾ കൂടുതൽ പ്രശ്നങ്ങൾ റിപ്പോർട്ട് ചെയ്യാനാവില്ല. പിന്നീട് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get issueReportFailed =>
      'ഈ പ്രശ്നം റിപ്പോർട്ട് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get issueActionFailed =>
      'ഈ പ്രശ്നം അപ്ഡേറ്റ് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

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
      'ലൈവ് TV-ക്ക് Emby Premiere ആവശ്യമാണ്. അതില്ലെങ്കിൽ സെർവർ ചാനലുകൾ ഇംപോർട്ട് ചെയ്യുകയോ ഒന്നും റെക്കോർഡ് ചെയ്യുകയോ ചെയ്യില്ല.';

  @override
  String get adminPremiereNoteBackups =>
      'ട്രയൽ കാലാവധി കഴിഞ്ഞാൽ Backup & Restore-ന് Emby Premiere ആവശ്യമാണ്.';

  @override
  String get adminGeneralRunAtStartup =>
      'സ്റ്റാർട്ടപ്പിൽ സെർവർ പ്രവർത്തിപ്പിക്കുക';

  @override
  String get adminGeneralLaunchWebApp =>
      'സെർവർ ആരംഭിക്കുമ്പോൾ ബ്രൗസറിൽ വെബ് ആപ്പ് തുറക്കുക';

  @override
  String get adminGeneralBannerText => 'ഹോം സ്ക്രീൻ ബാനർ ടെക്സ്റ്റ്';

  @override
  String get adminGeneralBannerTextHelp =>
      'എല്ലാ ഉപയോക്താക്കൾക്കും അവരുടെ ഹോം സ്ക്രീനിൽ കാണിക്കും';

  @override
  String get adminGeneralSectionMaintenance => 'മെയിന്റനൻസ് മോഡ്';

  @override
  String get adminGeneralMaintenanceMode =>
      'സെർവറിനെ മെയിന്റനൻസ് മോഡിലേക്ക് മാറ്റുക';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'ഉപയോക്താക്കൾക്ക് മെയിന്റനൻസ് സന്ദേശം മാത്രമേ കാണാനാകൂ.';

  @override
  String get adminGeneralMaintenanceMessage => 'മെയിന്റനൻസ് സന്ദേശം';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'ഓരോ ഉപയോക്താവിന്റെയും ഭാഷയിൽ ഒരു പൊതുവായ സന്ദേശം കാണിക്കാൻ ഇത് ശൂന്യമായി വിടുക.';

  @override
  String get adminGeneralSectionUpdates => 'ഓട്ടോമാറ്റിക് അപ്ഡേറ്റുകൾ';

  @override
  String get adminGeneralAutoUpdate =>
      'സെർവർ ഓട്ടോമാറ്റിക്കായി അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get adminGeneralAutoRestart =>
      'അപ്ഡേറ്റുകൾ പ്രയോഗിക്കാൻ ഓട്ടോമാറ്റിക്കായി റീസ്റ്റാർട്ട് ചെയ്യുക';

  @override
  String get adminGeneralAutoRestartHelp =>
      'ഉപയോക്താക്കളാരും സജീവമല്ലാത്തപ്പോൾ മാത്രമേ സെർവർ റീസ്റ്റാർട്ട് ചെയ്യൂ.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'ഒരു സിസ്റ്റം ഇവന്റിന് ശേഷം ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 ദിവസത്തെ സൗജന്യ ട്രയലിന് ശേഷം Emby Premiere ആവശ്യമാണ്';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby അതിന്റെ Backup & Restore പ്ലഗിൻ വഴിയാണ് ബാക്കപ്പ് എടുക്കുന്നത്.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore പ്ലഗിൻ ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല. ഈ സെർവർ ബാക്കപ്പ് ചെയ്യാൻ പ്ലഗിൻ കാറ്റലോഗിൽ നിന്ന് അത് ഇൻസ്റ്റാൾ ചെയ്യുക.';

  @override
  String get adminEmbyBackupNow => 'ഇപ്പോൾ ബാക്കപ്പ് ചെയ്യുക';

  @override
  String get adminEmbyFullBackup => 'പൂർണ്ണ ബാക്കപ്പ്';

  @override
  String get adminEmbyLightBackups => 'ഡാറ്റാബേസ് ബാക്കപ്പുകൾ';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name റീസ്റ്റോർ ചെയ്യണോ? ഇത് ഈ സെർവറിന്റെ ലൈബ്രറികൾ, ക്രമീകരണങ്ങൾ, ഉപയോക്താക്കൾ, പാസ്-വേഡുകൾ എന്നിവ മാറ്റിസ്ഥാപിക്കുകയും പൂർത്തിയാകുമ്പോൾ സെർവർ ഷട്ട് ഡൗൺ ആകുകയും ചെയ്യും. നിങ്ങൾ അത് സ്വയം വീണ്ടും ആരംഭിക്കേണ്ടി വന്നേക്കാം.';
  }

  @override
  String get adminEmbyRestoreServerId => 'സെർവർ ID റീസ്റ്റോർ ചെയ്യുക';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'ഒരേ ബാക്കപ്പ് ഒന്നിലധികം സെർവറുകളിൽ റീസ്റ്റോർ ചെയ്യുമ്പോൾ ഇത് ഓഫ് ചെയ്യുക.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'റീസ്റ്റോർ പൂർത്തിയായി, സെർവർ ഷട്ട് ഡൗൺ ആവുകയാണ്. അത് സ്വയം റീസ്റ്റാർട്ട് ആകുന്നില്ലെങ്കിൽ വീണ്ടും ആരംഭിക്കുക.';

  @override
  String get adminHiddenRemotely =>
      'വിദൂരമായി കണക്റ്റ് ചെയ്യുമ്പോൾ ലോഗിൻ സ്ക്രീനുകളിൽ നിന്ന് മറയ്ക്കുക';

  @override
  String get adminHiddenFromUnusedDevices =>
      'ഒരിക്കലും സൈൻ ഇൻ ചെയ്തിട്ടില്ലാത്ത ഉപകരണങ്ങളിലെ ലോഗിൻ സ്ക്രീനുകളിൽ നിന്ന് മറയ്ക്കുക';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'ഈ ഉപയോക്താവിന് ഒരേസമയം എത്ര വീഡിയോകൾ പ്ലേ ചെയ്യാനാകും എന്ന് പരിമിതപ്പെടുത്തുന്നു.';

  @override
  String get adminUnlimited => 'പരിധിയില്ലാത്തത്';

  @override
  String get adminAutoRemoteQuality => 'ഓട്ടോ റിമോട്ട് ക്വാളിറ്റി (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'പ്ലെയർ ഓട്ടോ ക്വാളിറ്റിയിൽ സെറ്റ് ചെയ്തിരിക്കുമ്പോൾ വിദൂരമായി ഉപയോഗിക്കുന്നു. സ്വയം കണ്ടെത്താൻ ഇത് ശൂന്യമായി വിടുക.';

  @override
  String get adminAllowCameraUpload => 'ക്യാമറ അപ്ലോഡ് അനുവദിക്കുക';

  @override
  String get adminAllowSubtitleDownloading => 'സബ്ടൈറ്റിൽ ഡൗൺലോഡ് അനുവദിക്കുക';

  @override
  String get adminAllowMediaConversion => 'മീഡിയ പരിവർത്തനം അനുവദിക്കുക';

  @override
  String get adminAllowSyncTranscoding =>
      'ട്രാൻസ്കോഡ് ചെയ്യേണ്ട ഡൗൺലോഡുകൾ അനുവദിക്കുക';

  @override
  String get adminAllowSharingPersonalItems =>
      'മറ്റ് ഉപയോക്താക്കളുമായി പ്ലേലിസ്റ്റുകൾ പങ്കിടാൻ അനുവദിക്കുക';

  @override
  String get adminAllowPreferenceAccess =>
      'സ്വന്തം പാസ്വേഡും പ്രൊഫൈൽ ചിത്രവും മാറ്റാൻ അനുവദിക്കുക';

  @override
  String get adminTagMode => 'ടാഗ് മോഡ്';

  @override
  String get adminEmbyConnect => 'Emby ബന്ധിപ്പിക്കുക';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect ഉപയോക്തൃനാമം അല്ലെങ്കിൽ ഇമെയിൽ';

  @override
  String get adminEmbyConnectHelp =>
      'സെർവർ വിലാസം അറിയാതെ ഏത് Emby ആപ്പിൽ നിന്നും സൈൻ ഇൻ ചെയ്യാൻ ഈ ഉപയോക്താവിനെ ഇത് അനുവദിക്കുന്നു.';

  @override
  String get adminEmbyConnectLink => 'ലിങ്ക് ചെയ്യുക';

  @override
  String get adminEmbyConnectUnlink => 'ലിങ്ക് നീക്കുക';

  @override
  String get adminEmbyConnectLinked =>
      'Emby Connect അക്കൗണ്ടുമായി ലിങ്ക് ചെയ്തു';

  @override
  String get adminEmbyConnectPending =>
      'ക്ഷണം അയച്ചു. അവർ അത് സ്വീകരിക്കുന്നതോടെ ലിങ്ക് പൂർത്തിയാകും.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect ലിങ്ക് നീക്കം ചെയ്തു';

  @override
  String get adminEmbyConnectNotFound =>
      'ആ ഉപയോക്തൃനാമമോ ഇമെയിലോ ഉള്ള Emby Connect അക്കൗണ്ട് ലഭ്യമല്ല.';

  @override
  String get adminLibImportPlaylists => 'പ്ലേലിസ്റ്റ് ഫയലുകൾ ഇറക്കുമതി ചെയ്യുക';

  @override
  String get adminLibExcludeFromSearch => 'ഗ്ലോബൽ തിരയലിൽ നിന്ന് ഒഴിവാക്കുക';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'ഫോഴ്സ്ഡ് സബ്ടൈറ്റിലുകൾ മാത്രം ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get adminLibImportCollections =>
      'മെറ്റാഡാറ്റ ഡൗൺലോഡറുകളിൽ നിന്ന് ശേഖരങ്ങൾ ഇറക്കുമതി ചെയ്യുക';

  @override
  String get adminLibThumbnailInterval => 'പ്രിവ്യൂ ലഘുചിത്ര ഇടവേള';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'ഓരോ $count സെക്കൻഡിലും';
  }

  @override
  String get adminLibThumbnailAtChapters => 'അധ്യായ മാർക്കറുകളിൽ';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'പ്രിവ്യൂ ലഘുചിത്രങ്ങൾ മീഡിയ ഫോൾഡറുകളിൽ സംരക്ഷിക്കുക';

  @override
  String get adminLibrarySectionMarkers => 'ഇൻട്രോ മാർക്കറുകൾ';

  @override
  String get adminLibIntroDetection => 'ഇൻട്രോകൾ കണ്ടെത്തുക';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'ലൈബ്രറി സ്കാൻ ചെയ്യുമ്പോൾ ഇൻട്രോകൾ കണ്ടെത്തുക';

  @override
  String get adminProviderEmbyGuide => 'Emby ഗൈഡ് ഡാറ്റ';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'ഒരു ലൈനപ്പ് തിരഞ്ഞെടുക്കുക. ഒന്നും കാണിക്കുന്നില്ലെങ്കിൽ, പോസ്റ്റൽ കോഡ് പരിശോധിക്കുക. ലൈനപ്പുകൾക്ക് Emby Premiere ആവശ്യമാണ്.';

  @override
  String get adminLiveTvWakeServer => 'റെക്കോർഡിംഗുകൾക്കായി സെർവർ ഉണർത്തുക';

  @override
  String get adminDrawerLiveTvChannels => 'ലൈവ് TV ചാനലുകൾ';

  @override
  String get adminPageDescLiveTvChannels =>
      'ചാനലുകൾ ഓൺ/ഓഫ് ചെയ്ത് അവയുടെ ക്രമം സജ്ജീകരിക്കുക';

  @override
  String get adminLiveTvChannelsEmpty =>
      'ഇതുവരെ ചാനലുകൾ ഇല്ല. ഒരു ട്യൂണർ സജ്ജീകരിച്ച് സെർവർ അതിന്റെ ചാനലുകൾ ഇറക്കുമതി ചെയ്താൽ അവ ഇവിടെ കാണാം.';

  @override
  String get adminTranscodingHwaAdvanced => 'വിപുലമായ';

  @override
  String get adminTranscodingHwaHelp =>
      'ഹാർഡ് വെയർ കോഡെക്കുകൾ തിരഞ്ഞെടുക്കാനും അവയുടെ ക്രമം നിശ്ചയിക്കാനും അഡ്വാൻസ്ഡ് സഹായിക്കുന്നു.';

  @override
  String get adminTranscodingHwDecoders => 'മുൻഗണനയുള്ള ഹാർഡ് വെയർ ഡീകോഡറുകൾ';

  @override
  String get adminTranscodingHwEncoders => 'മുൻഗണനയുള്ള ഹാർഡ് വെയർ എൻകോഡറുകൾ';

  @override
  String get adminTranscodingTempPathHelp =>
      'ട്രാൻസ്കോഡർ അതിന്റെ പ്രവർത്തന ഫയലുകൾ സൂക്ഷിക്കുന്ന സ്ഥലം. സെർവറിന്റെ ഡാറ്റ ഫോൾഡർ ഉപയോഗിക്കാൻ ഇത് ശൂന്യമായി വിടുക.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU ഉപയോഗം കുറയ്ക്കാൻ, ആവശ്യത്തിന് ബഫർ ചെയ്തുകഴിഞ്ഞാൽ ട്രാൻസ്കോഡിംഗ് വേഗത കുറയ്ക്കുന്നു.';

  @override
  String get adminTranscodingDownmixHelp =>
      'ഓഡിയോ ഡൗൺമിക്സ് ചെയ്യുമ്പോൾ ശബ്ദം വർദ്ധിപ്പിക്കുന്നു. 1 നൽകിയാൽ യഥാർത്ഥ ശബ്ദം നിലനിൽക്കും.';

  @override
  String get adminTranscodingFontExtraction =>
      'തത്സമയം ഫോണ്ടുകൾ വേർതിരിച്ചെടുക്കാൻ അനുവദിക്കുക';

  @override
  String get adminTranscodingMaxResolution => 'പരമാവധി ട്രാൻസ്കോഡിംഗ് റെസലൂഷൻ';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'ആപ്പ് ഏത് ഗുണനിലവാരം ആവശ്യപ്പെട്ടാലും, എല്ലാ ട്രാൻസ്കോഡുകൾക്കും ബാധകമായ പരിധി.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'സോഫ്റ്റ് വെയർ ട്രാൻസ്കോഡുകളിൽ ടോൺ മാപ്പിംഗ്';

  @override
  String get adminTranscodingToneMapHardware =>
      'ഹാർഡ് വെയർ ട്രാൻസ്കോഡുകളിൽ ടോൺ മാപ്പിംഗ്';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR വീഡിയോ ട്രാൻസ്കോഡ് ചെയ്യുമ്പോൾ മങ്ങിയതും വിളറിയതുമായി കാണാതിരിക്കാൻ ഇത് സഹായിക്കുന്നു.';

  @override
  String get adminNetworkingLocalAddress => 'ലോക്കൽ IP വിലാസം';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'സെർവർ ആപ്പുകൾക്ക് നൽകുന്ന ലോക്കൽ വിലാസം. സ്വയമേവ കണ്ടെത്താൻ ഇത് ശൂന്യമായി വിടുക.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS കൈകാര്യം ചെയ്യുന്നത് റിവേഴ്സ് പ്രോക്സിയാണ്';

  @override
  String get adminNetworkingExternalDomain => 'ബാഹ്യ ഡൊമെയ്ൻ';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'പ്രോട്ടോക്കോളോ പോർട്ടോ ഇല്ലാതെ, വിദൂര കണക്ഷനുകൾക്കുള്ള ഒരു ഡൊമെയ്ൻ അല്ലെങ്കിൽ ഡൈനാമിക് DNS നാമം. ഇഷ്ടാനുസൃത സർട്ടിഫിക്കറ്റിന് ഇത് ആവശ്യമാണ്.';

  @override
  String get adminNetworkingUpnp =>
      'സ്വയമേവയുള്ള പോർട്ട് മാപ്പിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP ഉപയോഗിച്ച് പബ്ലിക് പോർട്ട് ലോക്കൽ പോർട്ടുമായി മാപ്പ് ചെയ്യാൻ ശ്രമിക്കുന്നു. ചില റൗട്ടറുകൾ ഇത് പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get adminNetworkingProxyHeaders =>
      'ക്ലയന്റ് വിലാസങ്ങൾക്കായി പ്രോക്സി ഹെഡറുകൾ വായിക്കുക';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'ഓരോ ക്ലയന്റിന്റെയും വിലാസം കണ്ടെത്താൻ X-Forwarded-For പോലുള്ള ഹെഡറുകൾ ഉപയോഗിക്കുന്നു. റിവേഴ്സ് പ്രോക്സിക്ക് പിന്നിലാണെങ്കിൽ മാത്രം ഇത് ഓണാക്കുക.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'വിദൂര വിലാസങ്ങൾ ഉള്ളപ്പോൾ മാത്രം';

  @override
  String get adminNetworkingIpv4Only =>
      'പുറത്തേക്കുള്ള അഭ്യർത്ഥനകൾക്ക് IPv4 ഉപയോഗിക്കുക';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'IPv6 വഴി മെറ്റാഡാറ്റ ദാതാക്കളെയും മറ്റ് സേവനങ്ങളെയും ബന്ധപ്പെടാൻ കഴിയാത്ത സാഹചര്യത്തിൽ.';

  @override
  String get adminOnePerLine => 'ഓരോ വരിയിലും ഒന്ന്';

  @override
  String get adminStreamingStreamLimit =>
      'ഒരേസമയം പ്ലേ ചെയ്യാവുന്ന പരമാവധി വീഡിയോ സ്ട്രീമുകൾ';

  @override
  String get adminStreamingStreamLimitHelp =>
      'സെർവറിൽ ഒരേസമയം എത്ര വീഡിയോകൾ പ്ലേ ചെയ്യാം. 0 എന്നാൽ പരിധിയില്ല.';

  @override
  String get adminSyncJobsConversions => 'പരിവർത്തന ടാസ്കുകൾ';

  @override
  String get adminSyncJobsDownloads => 'ഡൗൺലോഡ് ടാസ്കുകൾ';

  @override
  String get adminSyncJobsEmpty => 'ടാസ്കുകൾ ഒന്നുമില്ല';

  @override
  String get adminSyncJobCancel => 'ടാസ്ക് റദ്ദാക്കുക';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name റദ്ദാക്കി പട്ടികയിൽ നിന്ന് നീക്കം ചെയ്യണോ?';
  }

  @override
  String get adminSyncJobConverting => 'പരിവർത്തനം ചെയ്യുന്നു';

  @override
  String get adminSyncJobReady => 'കൈമാറാൻ തയ്യാറാണ്';

  @override
  String get adminSyncJobTransferring => 'കൈമാറുന്നു';

  @override
  String get adminSyncJobCompletedWithError => 'പിശകുകളോടെ പൂർത്തിയായി';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ',
      one: '$count ഇനം',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'ഡാറ്റാബേസ്';

  @override
  String get adminPageDescDatabase => 'കാഷെ വലുപ്പവും പരിപാലനവും';

  @override
  String get adminDatabaseWarning =>
      'ഇവ വിപുലമായ ഓപ്ഷനുകളാണ്. മാറ്റാൻ കാരണമില്ലെങ്കിൽ ഇവ ഡിഫോൾട്ടായി തന്നെ വിടുക.';

  @override
  String get adminDatabaseCacheSize => 'ഡാറ്റാബേസ് കാഷെ വലുപ്പം (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'ഓരോ ഡാറ്റാബേസ് ഫയലിന്റെയും എത്ര ഭാഗം സെർവർ മെമ്മറിയിൽ സൂക്ഷിക്കും. ഉയർന്ന മൂല്യം സെർവറിന്റെ വേഗത കൂട്ടിയേക്കാം. റീസ്റ്റാർട്ട് ചെയ്ത ശേഷം ഇത് പ്രാബല്യത്തിൽ വരും.';

  @override
  String get adminDatabaseOptimize =>
      'സെർവർ ഷട്ട് ഡൗൺ ചെയ്യുമ്പോൾ ഡാറ്റാബേസ് ഒപ്റ്റിമൈസ് ചെയ്യുക';

  @override
  String get adminDatabaseOptimizeHelp =>
      'സാധാരണയായി ഇത് ഒന്നും ചെയ്യുന്നില്ല, എന്നാൽ ഇടയ്ക്കിടെ സെർവറിന്റെ ക്വറികളെ സഹായിക്കുന്ന ഒരു വിശകലനം നടത്തുന്നു. ഷട്ട് ഡൗണിന് കൂടുതൽ സമയമെടുത്തേക്കാം.';

  @override
  String get adminDatabaseAnalysisLimit => 'വിശകലന വരി പരിധി';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'ഒപ്റ്റിമൈസ് ഘട്ടത്തിൽ ഓരോ ഇൻഡക്സിൽ നിന്നും ഏകദേശം എത്ര വരികൾ വായിക്കും. കൂടുതൽ വരികൾ മികച്ച ഫലം നൽകും, പക്ഷേ ഷട്ട് ഡൗൺ വേഗത കുറഞ്ഞേക്കാം.';

  @override
  String get adminDatabaseVacuum =>
      'അടുത്ത സ്റ്റാർട്ടപ്പിൽ ഡാറ്റാബേസ് വാക്വം ചെയ്യുക';

  @override
  String get adminDatabaseVacuumHelp =>
      'ഏറ്റവും കുറഞ്ഞ സ്ഥലം എടുക്കുന്ന വിധത്തിൽ ഡാറ്റാബേസ് ഫയൽ പുനർനിർമ്മിക്കുന്നു, ഇത് പ്രകടനം മെച്ചപ്പെടുത്തിയേക്കാം. ഇത് പ്രവർത്തിക്കുമ്പോൾ സെർവർ ഉപയോഗിക്കാനാകില്ല, പുരോഗതി കാണിക്കുകയുമില്ല; അതിനാൽ നിർബന്ധിച്ച് അടയ്ക്കരുത്. ആ സ്റ്റാർട്ടപ്പിന് ശേഷം ഇത് സ്വയമേവ ഓഫാകും.';

  @override
  String get adminDrawerCinemaIntros => 'സിനിമ ഇൻട്രോകൾ';

  @override
  String get adminPageDescCinemaIntros =>
      'പ്ലേബാക്കിന് മുമ്പുള്ള ട്രെയിലറുകളും ഇൻട്രോകളും';

  @override
  String get adminCinemaIntrosPlayBefore =>
      'ഇവയ്ക്ക് മുമ്പ് ഇൻട്രോകൾ പ്ലേ ചെയ്യുക';

  @override
  String get adminCinemaIntrosUpcoming =>
      'പുതിയതും വരാനിരിക്കുന്നതുമായ സിനിമകളുടെ ട്രെയിലറുകൾ ഉൾപ്പെടുത്തുക';

  @override
  String get adminCinemaIntrosOlder =>
      'പഴയ സിനിമകളുടെ ട്രെയിലറുകൾ ഉൾപ്പെടുത്തുക';

  @override
  String get adminCinemaIntrosLibrary =>
      'എന്റെ ലൈബ്രറികളിലെ സിനിമകളുടെ ട്രെയിലറുകൾ ഉൾപ്പെടുത്തുക';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'ലോക്കൽ ട്രെയിലറുകൾ സജ്ജീകരിക്കേണ്ടതുണ്ട്.';

  @override
  String get adminCinemaIntrosCount => 'പ്ലേ ചെയ്യേണ്ട ട്രെയിലറുകളുടെ എണ്ണം';

  @override
  String get adminCinemaIntrosParental => 'സ്മാർട്ട് രക്ഷാകർതൃ നിയന്ത്രണം';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'കാണുന്ന ഉള്ളടക്കത്തിന് തുല്യമോ അതിൽ കുറഞ്ഞതോ ആയ റേറ്റിംഗുള്ള ട്രെയിലറുകൾ മാത്രം തിരഞ്ഞെടുക്കുന്നു.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'കാണാത്ത ഉള്ളടക്കത്തിന് മുമ്പ് മാത്രം ഇൻട്രോകൾ പ്ലേ ചെയ്യുക';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'കാണുന്ന ഉള്ളടക്കത്തിന് സമാനമായ ട്രെയിലറുകൾ മാത്രം പ്ലേ ചെയ്യുക';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'പൊതുവായ വിഭാഗങ്ങൾ, ടാഗുകൾ, സ്റ്റുഡിയോകൾ മുതലായവ അടിസ്ഥാനമാക്കി.';

  @override
  String get adminCinemaIntrosCustom => 'ഇഷ്ടാനുസൃത ഇൻട്രോകൾ';

  @override
  String get adminCinemaIntrosCustomPath => 'ഇഷ്ടാനുസൃത ഇൻട്രോ ഫോൾഡർ';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'വീഡിയോകളുടെ ഒരു ഫോൾഡർ. ഇതിൽ നിന്ന് ഒരെണ്ണം ക്രമരഹിതമായി തിരഞ്ഞെടുത്ത് ട്രെയിലറുകൾക്ക് ശേഷം പ്ലേ ചെയ്യും.';

  @override
  String get adminCinemaIntrosCodecPath => 'കോഡെക് ഇൻട്രോ ഫോൾഡർ';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'വീഡിയോകളുടെ ഒരു ഫോൾഡർ. വീഡിയോ കോഡെക്, ഓഡിയോ കോഡെക്, ഓഡിയോ പ്രൊഫൈൽ അല്ലെങ്കിൽ ഒരു ടാഗ് എന്നിവയുമായി ഫയൽ നാമം പൊരുത്തപ്പെടുന്ന ഒന്ന് പ്രധാന വീഡിയോയ്ക്ക് മുമ്പ് പ്ലേ ചെയ്യും.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To, DLNA സെർവർ എന്നിവ';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminDlnaPlayToHelp =>
      'നിങ്ങളുടെ നെറ്റ് വർക്കിലെ ഉപകരണങ്ങൾ കണ്ടെത്താനും അവ വിദൂരമായി നിയന്ത്രിക്കാനും Emby സഹായിക്കുന്നു.';

  @override
  String get adminDlnaServer => 'DLNA സെർവർ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminDlnaServerHelp =>
      'DLNA ഉപകരണങ്ങളിലേക്ക് മീഡിയ സ്ട്രീം ചെയ്യാൻ സെർവറിനെ അനുവദിക്കുന്നു.';

  @override
  String get adminDlnaDefaultUser => 'ഡിഫോൾട്ട് ഉപയോക്താവ്';

  @override
  String get adminDlnaDefaultUserHelp =>
      'ബന്ധിപ്പിച്ച ഉപകരണങ്ങൾക്ക് ആരുടെ ലൈബ്രറികളാണ് കാണാനാകുക. ഒരു ഉപകരണ പ്രൊഫൈലിന് ഇത് മറികടക്കാനാകും.';

  @override
  String get adminDlnaDebugLog => 'DLNA ഡീബഗ് ലോഗിംഗ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminDlnaDebugLogHelp =>
      'ഇത് വലിയ ലോഗ് ഫയലുകൾ ഉണ്ടാക്കുന്നു. പ്രശ്നങ്ങൾ പരിഹരിക്കുമ്പോൾ മാത്രം ഇത് ഓണാക്കുക.';

  @override
  String get adminDrawerCameraUpload => 'ക്യാമറ അപ്ലോഡ്';

  @override
  String get adminPageDescCameraUpload =>
      'ഫോണുകളിൽ നിന്നുള്ള ഫോട്ടോകൾ സംരക്ഷിക്കുന്ന സ്ഥലം';

  @override
  String get adminCameraUploadPath => 'ക്യാമറ അപ്ലോഡ് ഫോൾഡർ';

  @override
  String get adminCameraUploadPathHelp =>
      'ഡിഫോൾട്ട് ഫോൾഡർ ഉപയോഗിക്കാൻ ഇത് ശൂന്യമായി വിടുക. ഇഷ്ടാനുസൃത ഫോൾഡർ ഒരു ലൈബ്രറിയായും ചേർക്കേണ്ടതുണ്ട്.';

  @override
  String get adminCameraUploadSubfolders =>
      'ഓരോ ഉപകരണത്തിനും പ്രത്യേകം ഉപഫോൾഡർ ഉണ്ടാക്കുക';

  @override
  String get adminDrawerConversions => 'പരിവർത്തനങ്ങൾ';

  @override
  String get adminPageDescConversions =>
      'പരിവർത്തനം ചെയ്ത മീഡിയയും ഡൗൺലോഡുകളും';

  @override
  String get adminConversionsTempPath => 'താൽക്കാലിക ഫയൽ ഫോൾഡർ';

  @override
  String get adminConversionsTempPathHelp =>
      'പരിവർത്തനം ചെയ്യുമ്പോൾ മീഡിയ സൂക്ഷിക്കുന്ന സ്ഥലം.';

  @override
  String get adminConversionsFullSpeed => 'പൂർണ്ണ വേഗത്തിൽ പരിവർത്തനം ചെയ്യുക';

  @override
  String get adminConversionsFullSpeedHelp =>
      'ലോഡ് കുറയ്ക്കാൻ പരിവർത്തനങ്ങൾ ഡിഫോൾട്ടായി പതുക്കെയാണ് നടക്കുന്നത്.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'ലൈസൻസ് നിലയും കീയും';

  @override
  String get adminPremiereActive => 'ഈ സെർവറിൽ Premiere സജീവമാണ്.';

  @override
  String get adminPremiereInactive => 'ഈ സെർവറിൽ Premiere കീ ഇല്ല.';

  @override
  String get adminPremiereKeyInvalid =>
      'ഒരു കീ നൽകിയിട്ടുണ്ടെങ്കിലും അത് സജീവമല്ല. അത് തെറ്റായി ടൈപ്പ് ചെയ്തതോ കാലഹരണപ്പെട്ടതോ ആകാം.';

  @override
  String get adminPremiereCurrentKey => 'നിലവിലെ കീ';

  @override
  String get adminPremiereNewKey => 'പുതിയ കീ';

  @override
  String get adminPremiereNewKeyHint =>
      'നിങ്ങളുടെ Emby Premiere ഇമെയിലിലെ കീ പേസ്റ്റ് ചെയ്യുക.';

  @override
  String get adminPremiereSaveKey => 'കീ സംരക്ഷിക്കുക';

  @override
  String get adminPremiereRemoveKey => 'കീ നീക്കം ചെയ്യുക';

  @override
  String get adminPremiereKeyRejected =>
      'Emby കീ സംരക്ഷിച്ചെങ്കിലും അത് സ്വീകരിച്ചില്ല.';

  @override
  String get adminPremiereLoadFailed => 'Premiere നില ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere ആവശ്യമാണ്';

  @override
  String get embyPremiereRequiredBody =>
      'ഇതിന് സെർവറിൽ സജീവമായ Emby Premiere സബ്സ്ക്രിപ്ഷൻ ആവശ്യമാണ്.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'ഇതിന് സജീവമായ Emby Premiere സബ്സ്ക്രിപ്ഷൻ ആവശ്യമാണ്. Emby ഈ ക്രമീകരണം സൂക്ഷിക്കും, എന്നാൽ Premiere സജീവമാകുന്നത് വരെ അത് ഉപയോഗിക്കില്ല.';

  @override
  String get embyPremiereLearnMore => 'കൂടുതലറിയുക';

  @override
  String get embyPremiereSaveAnyway => 'എന്തായാലും സംരക്ഷിക്കുക';

  @override
  String get embyPremiereEnterKey => 'കീ നൽകുക';

  @override
  String get adminPremiereNote =>
      'Emby Premiere ആവശ്യമാണ്. സെർവർ ഈ ക്രമീകരണം സൂക്ഷിക്കും, എന്നാൽ Premiere സജീവമാകുന്നത് വരെ അത് ഉപയോഗിക്കില്ല.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'വ്യക്തി';

  @override
  String get adminExternalIdTypeArtist => 'ആർട്ടിസ്റ്റ്';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ആൽബം കലാകാരൻ';

  @override
  String get adminExternalIdTypeOtherArtist => 'മറ്റ് കലാകാരൻ';

  @override
  String get adminExternalIdTypeReleaseGroup => 'റിലീസ് ഗ്രൂപ്പ്';

  @override
  String get adminExternalIdTypeBook => 'പുസ്തകം';

  @override
  String get adminPlaybackHwAccelWarning =>
      'ചില സിസ്റ്റങ്ങളിൽ ഹാർഡ്വെയർ ആക്സിലറേഷൻ അസ്ഥിരമാകാം. ഓപ്പറേറ്റിംഗ് സിസ്റ്റവും വീഡിയോ ഡ്രൈവറുകളും പുതുക്കി സൂക്ഷിക്കുക, വീഡിയോ പ്ലേ ചെയ്യുന്നത് നിന്നാൽ ഇത് ഒന്നുമില്ല എന്നതിലേക്ക് തിരികെ മാറ്റുക.';

  @override
  String get adminLibMetadataChangeHelp =>
      'മെറ്റാഡേറ്റ ക്രമീകരണങ്ങളിലെ മാറ്റങ്ങൾ പുതിയ ഉള്ളടക്കത്തിന് ബാധകമാകും. നിലവിലുള്ള ഉള്ളടക്കം അപ്ഡേറ്റ് ചെയ്യാൻ, അതിന്റെ വിശദാംശ പേജിൽ നിന്ന് പുതുക്കുകയോ ലൈബ്രറി പുതുക്കുകയോ ചെയ്യുക.';

  @override
  String get adminLibFetcherSettings => 'ഫെച്ചർ ക്രമീകരണങ്ങൾ';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type എന്നതിനുള്ള ചിത്ര ഓപ്ഷനുകൾ';
  }

  @override
  String get adminLibFetchImages => 'ചിത്രങ്ങൾ ശേഖരിക്കുക';

  @override
  String get adminLibMaxBackdrops => 'ഒരു ഇനത്തിലെ പരമാവധി പശ്ചാത്തല ചിത്രങ്ങൾ';

  @override
  String get adminLibMinBackdropWidth =>
      'പശ്ചാത്തല ചിത്രത്തിന്റെ കുറഞ്ഞ ഡൗൺലോഡ് വീതി';

  @override
  String get adminImageTypeArt => 'ക്ലിയർ ആർട്ട്';

  @override
  String get adminImageTypeBox => 'ബോക്സ്';

  @override
  String get adminImageTypeBoxRear => 'ബോക്സ് (പിൻഭാഗം)';

  @override
  String get adminImageTypeDisc => 'ഡിസ്ക്';

  @override
  String get adminImageTypeMenu => 'മെനു';

  @override
  String get adminActivityMediaDetails => 'മീഡിയ വിശദാംശങ്ങൾ';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'ഉദാ. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'യഥാർത്ഥ ഭാഷ';

  @override
  String get adminMetadataFieldDateAdded => 'ചേർത്ത തീയതി';

  @override
  String get adminMetadataFieldArtists => 'കലാകാരന്മാർ';

  @override
  String get adminMetadataFieldAlbumArtists => 'ആൽബം കലാകാരന്മാർ';

  @override
  String get adminMetadataFieldAlbum => 'ആൽബം';

  @override
  String get adminMetadataFieldSeriesName => 'പരമ്പരയുടെ പേര്';

  @override
  String get adminMetadataFieldEpisodeNumber => 'എപ്പിസോഡ് നമ്പർ';

  @override
  String get adminMetadataFieldSeasonNumber => 'സീസൺ നമ്പർ';

  @override
  String get adminMetadataFieldTrackNumber => 'ട്രാക്ക് നമ്പർ';

  @override
  String get adminMetadataFieldDiscNumber => 'ഡിസ്ക് നമ്പർ';

  @override
  String get adminMetadataFieldAirTime => 'പ്രക്ഷേപണ സമയം';

  @override
  String get adminMetadataFieldRuntime => 'ദൈർഘ്യം (മിനിറ്റിൽ)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'ജനനസ്ഥലം';

  @override
  String get adminMetadataFieldBirthDate => 'ജനനത്തീയതി';

  @override
  String get adminMetadataFieldBirthYear => 'ജനനവർഷം';

  @override
  String get adminMetadataFieldDeathDate => 'മരണത്തീയതി';

  @override
  String get adminMetadataFieldAspectRatio => 'യഥാർത്ഥ ആസ്പെക്റ്റ് റേഷ്യോ';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'സീസണിന് മുമ്പ് പ്രക്ഷേപണം';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'സീസണിന് ശേഷം പ്രക്ഷേപണം';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'എപ്പിസോഡിന് മുമ്പ് പ്രക്ഷേപണം';

  @override
  String get adminMetadataNamesHelp =>
      'ഒന്നിലധികം പേരുകൾ സെമികോളൻ ഉപയോഗിച്ച് വേർതിരിക്കുക.';

  @override
  String get adminMetadataSectionRatings => 'റേറ്റിംഗുകൾ';

  @override
  String get adminMetadataItemLocked =>
      'ഈ ഇനത്തിന്റെ മെറ്റാഡേറ്റ ലോക്ക് ചെയ്തിരിക്കുന്നു. ഇത് തിരിച്ചറിയുന്നതിന് മുമ്പ് അൺലോക്ക് ചെയ്യുക.';

  @override
  String get adminMetadataNameOrIdRequired => 'പേര് അല്ലെങ്കിൽ ബാഹ്യ ID നൽകുക.';

  @override
  String get adminLibMetadataReaders => 'മെറ്റാഡേറ്റ റീഡറുകൾ';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'സമാന ഇന ദാതാക്കൾ: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'മീഡിയ സെഗ്മെന്റ് ദാതാക്കൾ';

  @override
  String get adminLibEnableLibrary => 'ലൈബ്രറി പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get adminLibEnableLibraryHelp =>
      'ലൈബ്രറി പ്രവർത്തനരഹിതമാക്കിയാൽ എല്ലാ ഉപയോക്തൃ കാഴ്ചകളിൽ നിന്നും ഇത് മറയ്ക്കപ്പെടും.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'വരികൾ മീഡിയ ഫോൾഡറുകളിൽ സംരക്ഷിക്കുക';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'ഇഷ്ടാനുസൃത ടാഗ് ഡിലിമിറ്റർ ഉപയോഗിക്കുക';

  @override
  String get adminLibCustomTagDelimiters => 'ഇഷ്ടാനുസൃത ടാഗ് ഡിലിമിറ്റർ';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'ടാഗുകൾ വേർതിരിക്കാൻ ഡിലിമിറ്ററുകളായി കണക്കാക്കേണ്ട അക്ഷരങ്ങൾ.';

  @override
  String get adminLibDelimiterWhitelist => 'ഡിലിമിറ്റർ വൈറ്റ്ലിസ്റ്റ്';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'ടാഗ് വിഭജനത്തിൽ നിന്ന് ഒഴിവാക്കേണ്ട ഇനങ്ങൾ, ഓരോ വരിയിലും ഒന്ന്.';

  @override
  String get adminLibDownloadLanguages => 'ഡൗൺലോഡ് ഭാഷകൾ';

  @override
  String get adminLibraryFolderRequired =>
      'ഈ ലൈബ്രറിയിലേക്ക് കുറഞ്ഞത് ഒരു ഫോൾഡറെങ്കിലും ചേർക്കുക.';

  @override
  String get adminRenameLibraryWarning =>
      'ലൈബ്രറിയുടെ പേര് മാറ്റിയാൽ അതിന്റെ എല്ലാ മെറ്റാഡേറ്റയും നഷ്ടമാകും. ശ്രദ്ധയോടെ തുടരുക.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" എന്ന ലൈബ്രറി നീക്കം ചെയ്യണോ? ഡിസ്കിലെ ഫയലുകൾ ഇല്ലാതാക്കില്ല.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'ഈ മീഡിയ ലൊക്കേഷനുകൾ ലൈബ്രറിയിൽ നിന്ന് നീക്കം ചെയ്യപ്പെടും:';

  @override
  String get adminRefreshMode => 'പുതുക്കൽ രീതി';

  @override
  String get adminRefreshModeScan =>
      'പുതിയതും അപ്ഡേറ്റ് ചെയ്തതുമായ ഫയലുകൾ സ്കാൻ ചെയ്യുക';

  @override
  String get adminRefreshModeMissing => 'ലഭ്യമല്ലാത്ത മെറ്റാഡേറ്റ തിരയുക';

  @override
  String get adminReplaceTrickplayImages =>
      'നിലവിലുള്ള ട്രിക് പ്ലേ ചിത്രങ്ങൾ മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get adminRefreshDialogHelp =>
      'ഡാഷ്ബോർഡിൽ പ്രവർത്തനക്ഷമമാക്കിയിട്ടുള്ള ക്രമീകരണങ്ങളുടെയും ഇന്റർനെറ്റ് സേവനങ്ങളുടെയും അടിസ്ഥാനത്തിലാണ് മെറ്റാഡേറ്റ പുതുക്കുന്നത്.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total എണ്ണത്തിൽ $shown';
  }

  @override
  String get adminLiveTvTabSources => 'ട്യൂണറുകളും ഗൈഡും';

  @override
  String get adminLiveTvTabRecordings => 'റെക്കോർഡിംഗുകൾ';

  @override
  String get adminLiveTvAddTuner => 'ട്യൂണർ ഉപകരണം ചേർക്കുക';

  @override
  String get adminLiveTvEditTuner => 'ട്യൂണർ ഉപകരണം എഡിറ്റ് ചെയ്യുക';

  @override
  String get adminLiveTvTunerType => 'ട്യൂണർ തരം';

  @override
  String get adminLiveTvDetectDevices => 'എന്റെ ഉപകരണങ്ങൾ കണ്ടെത്തുക';

  @override
  String get adminLiveTvNoNewDevices => 'പുതിയ ഉപകരണങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminLiveTvDrmNote => 'DRM ഉള്ള ചാനലുകൾ ഇംപോർട്ട് ചെയ്യില്ല.';

  @override
  String get adminLiveTvTunerSaved => 'ട്യൂണർ സംരക്ഷിച്ചു';

  @override
  String get adminLiveTvDeleteTuner => 'ട്യൂണർ ഉപകരണം ഇല്ലാതാക്കുക';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'ഈ ട്യൂണർ ഉപകരണം ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ?';

  @override
  String get adminLiveTvDeleteProvider => 'ഗൈഡ് ദാതാവിനെ ഇല്ലാതാക്കുക';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'ഈ ഗൈഡ് ദാതാവിനെ ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ?';

  @override
  String get adminLiveTvProviderSaved => 'ഗൈഡ് ദാതാവിനെ സംരക്ഷിച്ചു';

  @override
  String get adminLiveTvAddProvider => 'ദാതാവിനെ ചേർക്കുക';

  @override
  String get adminLiveTvRefreshGuide => 'ഗൈഡ് ഡാറ്റ പുതുക്കുക';

  @override
  String get adminLiveTvMapChannels => 'ചാനലുകൾ മാപ്പ് ചെയ്യുക';

  @override
  String get adminLiveTvNoTunerChannels =>
      'ട്യൂണർ ചാനലുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'ഒരു XMLTV ഫയലിലേക്കുള്ള പാത്ത് അല്ലെങ്കിൽ URL. സെർവർ ഇത് വായിക്കുകയും അപ്ഡേറ്റുകൾക്കായി പരിശോധിക്കുകയും ചെയ്യുന്നു. ഫയൽ സൃഷ്ടിക്കുന്നതിനും അപ്ഡേറ്റ് ചെയ്യുന്നതിനുമുള്ള ഉത്തരവാദിത്തം നിങ്ങൾക്കാണ്.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url എന്നതിൽ ഒരു അക്കൗണ്ട് സൃഷ്ടിക്കുക';
  }

  @override
  String get adminLiveTvSdSignIn => 'സൈൻ ഇൻ';

  @override
  String get adminLiveTvSdLineup => 'ലൈനപ്പ്';

  @override
  String get adminLiveTvSdSelectLineup =>
      'ഒരു ലൈനപ്പ് തിരഞ്ഞെടുക്കുക. ഒന്നും പട്ടികയിൽ ഇല്ലെങ്കിൽ, നിങ്ങളുടെ ഉപയോക്തൃനാമം, പാസ്വേഡ്, തപാൽ കോഡ് എന്നിവ പരിശോധിക്കുക.';

  @override
  String get adminLiveTvGuideDays =>
      'ഡൗൺലോഡ് ചെയ്യേണ്ട ഗൈഡ് ഡാറ്റ (ദിവസങ്ങളിൽ)';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'കൂടുതൽ ദിവസങ്ങൾ തിരഞ്ഞെടുത്താൽ മുന്നോട്ട് കൂടുതൽ ഷെഡ്യൂൾ ചെയ്യാനും കൂടുതൽ വിവരങ്ങൾ കാണാനും കഴിയും, എന്നാൽ ഡൗൺലോഡിന് കൂടുതൽ സമയമെടുക്കും. ഓട്ടോമാറ്റിക് രീതി ചാനലുകളുടെ എണ്ണം അനുസരിച്ച് ഒരു മൂല്യം തിരഞ്ഞെടുക്കും.';

  @override
  String get adminLiveTvRecordingPath => 'ഡിഫോൾട്ട് റെക്കോർഡിംഗ് പാത്ത്';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'റെക്കോർഡിംഗുകൾ സംരക്ഷിക്കുന്ന സ്ഥലം. ശൂന്യമാണെങ്കിൽ, സെർവറിന്റെ പ്രോഗ്രാം ഡാറ്റ ഫോൾഡർ ഉപയോഗിക്കും.';

  @override
  String get adminLiveTvStartWhenPossible => 'സാധ്യമാകുമ്പോൾ ആരംഭിക്കുക';

  @override
  String get adminLiveTvStopWhenPossible => 'സാധ്യമാകുമ്പോൾ നിർത്തുക';

  @override
  String get adminLiveTvMinutesBefore => 'മിനിറ്റ് മുമ്പ്';

  @override
  String get adminLiveTvMinutesAfter => 'മിനിറ്റ് ശേഷം';

  @override
  String get adminLiveTvSectionGuide => 'ഗൈഡ് ഡാറ്റ';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'ഡിഫോൾട്ട് റെക്കോർഡിംഗ് ക്രമീകരണങ്ങൾ';

  @override
  String get adminLiveTvSectionMetadata => 'റെക്കോർഡിംഗ് മെറ്റാഡേറ്റ';

  @override
  String adminUserLastActivity(String time) {
    return 'അവസാന പ്രവർത്തനം $time';
  }

  @override
  String get adminCurrentPassword => 'നിലവിലെ പാസ്വേഡ്';

  @override
  String get adminChannelAccess => 'ചാനൽ ആക്സസ്';

  @override
  String get adminDeviceAccess => 'ഉപകരണ ആക്സസ്';

  @override
  String get adminDeleteFromAllLibraries => 'എല്ലാ ലൈബ്രറികളും';

  @override
  String get adminUserDisabledBanner =>
      'ഈ ഉപയോക്താവ് പ്രവർത്തനരഹിതമാണ്. വീണ്ടും സൈൻ ഇൻ ചെയ്യാൻ, അനുമതികൾ എന്നതിൽ പ്രവർത്തനരഹിതമാക്കിയത് ഓഫ് ചെയ്യുക.';

  @override
  String get adminNewPasswordEmpty => 'പുതിയ പാസ്വേഡ് ശൂന്യമാകരുത്';

  @override
  String get adminScheduleStartBeforeEnd =>
      'ആരംഭ സമയം അവസാന സമയത്തിന് മുമ്പായിരിക്കണം';

  @override
  String get adminDashboardAlerts => 'അലേർട്ടുകൾ';

  @override
  String get adminSessionGoHome => 'ഹോം സ്ക്രീനിലേക്ക് പോകുക';

  @override
  String get adminPlayMethodRemux => 'റിമക്സിംഗ്';

  @override
  String get adminPlayMethodDirectStream => 'ഡയറക്റ്റ് സ്ട്രീമിംഗ്';

  @override
  String get adminPlayMethodDirectPlay => 'ഡയറക്റ്റ് പ്ലേ';

  @override
  String get adminLogLevelTrace => 'ട്രേസ്';

  @override
  String get adminLogLevelDebug => 'ഡീബഗ്';

  @override
  String get adminLogLevelInformation => 'വിവരം';

  @override
  String get adminLogLevelWarning => 'മുന്നറിയിപ്പ്';

  @override
  String get adminLogLevelError => 'പിശക്';

  @override
  String get adminLogLevelCritical => 'ഗുരുതരം';

  @override
  String get adminLogLevelNone => 'ഒന്നുമില്ല';

  @override
  String get adminActivityAllUsers => 'എല്ലാ ഉപയോക്താക്കളും';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'അവസാനം പ്രവർത്തിച്ചത് $time, എടുത്ത സമയം $duration.';
  }

  @override
  String get adminTaskResultFailed => 'പരാജയപ്പെട്ടു';

  @override
  String get adminTaskResultCancelled => 'റദ്ദാക്കി';

  @override
  String get adminTaskResultAborted => 'സെർവർ ഷട്ട്ഡൗൺ കാരണം നിർത്തിവെച്ചു';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds സെക്കൻഡ്';
  }

  @override
  String get adminDeleteTaskTrigger => 'ടാസ്ക് ട്രിഗർ ഇല്ലാതാക്കുക';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'ഈ ടാസ്ക് ട്രിഗർ ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'ഓരോ $minutes മിനിറ്റിലും';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'ഓരോ $hours മണിക്കൂറിലും';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours മണിക്കൂർ';
  }

  @override
  String get adminTimeLimitHours => 'സമയപരിധി (മണിക്കൂർ)';

  @override
  String get adminTranscodingDecodingFor =>
      'ഇവയ്ക്ക് ഹാർഡ് വെയർ ഡീകോഡിംഗ് സജീവമാക്കുക';

  @override
  String get adminTranscodingThreadCountHelp =>
      'ഒരു ട്രാൻസ്കോഡിന് ഉപയോഗിക്കാവുന്ന പരമാവധി ത്രെഡുകളുടെ എണ്ണം. ത്രെഡുകൾ കുറയ്ക്കുന്നത് CPU ഉപയോഗം കുറയ്ക്കുമെങ്കിലും, തടസ്സമില്ലാത്ത പ്ലേബാക്കിന് വേഗത പോരാതെ വന്നേക്കാം.';

  @override
  String get adminTranscodingThreadMax => 'പരമാവധി';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg പാത്ത്';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'സെർവർ പ്രവർത്തിപ്പിക്കുന്ന FFmpeg. ഇത് ഇവിടെയല്ല, സെർവറിലാണ് സജ്ജീകരിക്കുന്നത്.';

  @override
  String get adminTranscodingAudioSeek => 'ഓഡിയോ സീക്ക് രീതി';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS സ്ട്രീമിൽ സീക്ക് ചെയ്യുമ്പോൾ സെർവർ ഓഡിയോ എങ്ങനെ കൈകാര്യം ചെയ്യുന്നു.';

  @override
  String get adminTranscodingTrimCopiedAudio =>
      'കോപ്പി ചെയ്ത ഓഡിയോ ട്രിം ചെയ്യുക';

  @override
  String get adminTranscodingTranscodeAudio => 'ഓഡിയോ ട്രാൻസ്കോഡ് ചെയ്യുക';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ഓഡിയോബുക്ക് പുനരാരംഭിക്കാനുള്ള കുറഞ്ഞ സമയം (മിനിറ്റ്)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'ഈ സമയത്തിന് മുൻപ് നിർത്തിയ ഓഡിയോബുക്കുകൾ കേൾക്കാത്തവയായി കണക്കാക്കും.';

  @override
  String get adminResumeAudiobookRemaining =>
      'ഓഡിയോബുക്ക് പുനരാരംഭിക്കാൻ ശേഷിക്കുന്ന മിനിറ്റ്';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'ഇത്രയും മിനിറ്റിൽ താഴെ മാത്രം ബാക്കിയുള്ളപ്പോൾ നിർത്തിയ ഓഡിയോബുക്കുകൾ കേട്ടവയായി കണക്കാക്കും.';

  @override
  String get adminBrandingSplashSection => 'സ്പ്ലാഷ് സ്ക്രീൻ';

  @override
  String get adminBrandingSectionWebClient => 'വെബ് ക്ലയന്റ്';

  @override
  String get adminBrandingSplashSizeHint =>
      'കസ്റ്റം ചിത്രങ്ങൾ 16x9 അനുപാതത്തിലും കുറഞ്ഞത് 1920x1080 വലുപ്പത്തിലും ആയിരിക്കണം.';

  @override
  String get adminNetworkingSectionServerAddress => 'സെർവർ വിലാസ ക്രമീകരണങ്ങൾ';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS ക്രമീകരണങ്ങൾ';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'റിമോട്ട് ആക്സസ് ക്രമീകരണങ്ങൾ';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP പ്രോട്ടോക്കോളുകൾ';

  @override
  String get adminNetworkingSectionDiscovery => 'നെറ്റ് വർക്ക് ഡിസ്കവറി';

  @override
  String get adminNetworkingSectionFirewall => 'ഫയർവാൾ, പ്രോക്സി ക്രമീകരണങ്ങൾ';

  @override
  String get adminNetworkingLocalHttpPort => 'ലോക്കൽ HTTP പോർട്ട് നമ്പർ';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP സെർവറിനായുള്ള TCP പോർട്ട് നമ്പർ.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS പോർട്ടിൽ കണക്ഷനുകൾ സ്വീകരിക്കുക. ഇത് പ്രാബല്യത്തിൽ വരാൻ സാധുവായ ഒരു സർട്ടിഫിക്കറ്റും സജ്ജീകരിക്കേണ്ടതുണ്ട്.';

  @override
  String get adminNetworkingLocalHttpsPort => 'ലോക്കൽ HTTPS പോർട്ട് നമ്പർ';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS സെർവറിനായുള്ള TCP പോർട്ട് നമ്പർ.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'സെർവർ URL-ലേക്ക് ഒരു സബ്-ഡയറക്ടറി ചേർക്കുന്നു, ഉദാഹരണത്തിന് https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'ലോക്കൽ നെറ്റ് വർക്ക് വിലാസവുമായി ബന്ധിപ്പിക്കുക';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP സെർവറിന്റെ ലോക്കൽ IP വിലാസം മാറ്റി ഉപയോഗിക്കുന്നു. എല്ലാ വിലാസങ്ങളുമായും ബന്ധിപ്പിക്കാൻ ശൂന്യമായി വിടുക. മാറ്റം വരുത്തിയാൽ റീസ്റ്റാർട്ട് ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'ബാൻഡ് വിഡ്ത്ത്, റിമോട്ട് ആക്സസ് പരിധികൾ എന്നിവയ്ക്കായി ലോക്കലായി കണക്കാക്കുന്ന നെറ്റ് വർക്കുകളുടെ IP വിലാസങ്ങളോ IP/netmask എൻട്രികളോ. എല്ലാ RFC1918 വിലാസങ്ങളും ലോക്കലായി കണക്കാക്കാൻ ഇത് ശൂന്യമായി വിടുക.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'ഈ സെർവറിന് മുന്നിലുള്ള പ്രോക്സികളുടെ IP വിലാസങ്ങളോ ഹോസ്റ്റ് നാമങ്ങളോ. X-Forwarded-For ഹെഡറുകൾ വായിക്കാൻ ഇവ ആവശ്യമാണ്. മാറ്റം വരുത്തിയാൽ റീസ്റ്റാർട്ട് ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String get adminNetworkingCustomCertPath =>
      'കസ്റ്റം SSL സർട്ടിഫിക്കറ്റ് പാത്ത്';

  @override
  String get adminNetworkingCertPathHelp =>
      'കസ്റ്റം ഡൊമെയ്നിൽ TLS ഉപയോഗിക്കുന്നതിനായി, സർട്ടിഫിക്കറ്റും പ്രൈവറ്റ് കീയും അടങ്ങിയ PKCS #12 ഫയലിലേക്കുള്ള പാത്ത്.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'നിങ്ങളുടെ സർട്ടിഫിക്കറ്റിന് പാസ് വേഡ് ആവശ്യമുണ്ടെങ്കിൽ അത് നൽകുക.';

  @override
  String get adminNetworkingAllowRemote =>
      'ഈ സെർവറിലേക്ക് റിമോട്ട് കണക്ഷനുകൾ അനുവദിക്കുക';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'ഓഫായിരിക്കുമ്പോൾ, എല്ലാ റിമോട്ട് കണക്ഷനുകളും തടയും.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'റിമോട്ട് നെറ്റ് വർക്കുകളുടെ IP വിലാസങ്ങളോ IP/netmask എൻട്രികളോ. എല്ലാ റിമോട്ട് വിലാസങ്ങളും അനുവദിക്കാൻ ഇത് ശൂന്യമായി വിടുക.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'റിമോട്ട് IP വിലാസ ഫിൽട്ടർ രീതി';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'ലോക്കൽ HTTP പോർട്ടിലേക്ക് മാപ്പ് ചെയ്ത പബ്ലിക് പോർട്ട്.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'ലോക്കൽ HTTPS പോർട്ടിലേക്ക് മാപ്പ് ചെയ്ത പബ്ലിക് പോർട്ട്.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'ഓട്ടോ ഡിസ്കവറി സജീവമാക്കുക';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'UDP പോർട്ട് 7359 വഴി ഈ സെർവർ കണ്ടെത്താൻ ആപ്പുകളെ അനുവദിക്കുന്നു.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'ആന്തരിക, ബാഹ്യ ആക്സസിന് ഒരേ പബ്ലിഷ് ചെയ്ത സെർവർ URI ഉപയോഗിക്കുക';

  @override
  String get adminNetworkingPublishedUri => 'പബ്ലിഷ് ചെയ്ത സെർവർ URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'ഇന്റർഫേസിന്റെയോ ക്ലയന്റ് IP വിലാസത്തിന്റെയോ അടിസ്ഥാനത്തിൽ സെർവർ നൽകുന്ന URI മാറ്റി ഉപയോഗിക്കുന്നു.';

  @override
  String get adminNetworkingInternalUri => 'ആന്തരിക URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'ആന്തരിക ആക്സസിനായി പബ്ലിഷ് ചെയ്ത സെർവർ URI.';

  @override
  String get adminNetworkingExternalUri => 'ബാഹ്യ URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'ബാഹ്യ ആക്സസിനായി പബ്ലിഷ് ചെയ്ത സെർവർ URI.';

  @override
  String get adminNetworkingOtherPublishedUris => 'മറ്റ് പബ്ലിഷ് ചെയ്ത URI-കൾ';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'ഒരു സബ്-നെറ്റിനോ ഇന്റർഫേസിനോ ഉള്ള URI-കൾ, subnet=URI എന്ന രൂപത്തിൽ എഴുതിയവ.';

  @override
  String get adminBackupsHelp =>
      'നിങ്ങളുടെ സെർവറിന്റെ സ്നാപ്ഷോട്ടുകൾ സൃഷ്ടിക്കുകയും പുനഃസ്ഥാപിക്കുകയും ചെയ്യുക. ഇവയിൽ ഡാറ്റാബേസ്, മെറ്റാഡാറ്റ, സബ്ടൈറ്റിലുകൾ, ട്രിക്ക് പ്ലേ ചിത്രങ്ങൾ എന്നിവ ഉൾപ്പെടുത്താം.';

  @override
  String get adminBackupDisclaimer =>
      'നിങ്ങളുടെ ലൈബ്രറിയുടെ വലുപ്പമനുസരിച്ച് ബാക്കപ്പിന് അൽപ്പസമയം എടുത്തേക്കാം.';

  @override
  String get adminBackupTasksWarningTitle =>
      'ഷെഡ്യൂൾ ചെയ്ത ടാസ്കുകൾ പ്രവർത്തിക്കുന്നു';

  @override
  String get adminBackupTasksWarning =>
      'ബാക്കപ്പ് സൃഷ്ടിക്കുന്നതിന് മുൻപ് ഈ ടാസ്കുകൾ നിർത്തുകയോ പൂർത്തിയാകുന്നത് വരെ കാത്തിരിക്കുകയോ ചെയ്യുക.';

  @override
  String get adminBackupArchiveNotFound =>
      'സെർവറിന് ഈ ബാക്കപ്പ് ആർക്കൈവ് കണ്ടെത്താനായില്ല.';

  @override
  String get adminRestoreInProgress => 'പുനഃസ്ഥാപിക്കൽ പുരോഗമിക്കുന്നു';

  @override
  String get adminRestoreWaitingForServer =>
      'സെർവർ വീണ്ടും ലഭ്യമാകാൻ കാത്തിരിക്കുന്നു.';

  @override
  String get adminRestoreSucceeded => 'പുനഃസ്ഥാപിക്കൽ പൂർത്തിയായി';

  @override
  String get adminLogWatch => 'കാണുക';

  @override
  String get adminLogStopWatching => 'കാണുന്നത് നിർത്തുക';

  @override
  String get adminPluginInstallConfirmTitle =>
      'പ്ലഗിൻ ഇൻസ്റ്റാളേഷൻ സ്ഥിരീകരിക്കുക';

  @override
  String get adminPluginInstallDisclaimer =>
      'മൂന്നാം കക്ഷി പ്ലഗിൻ ഇൻസ്റ്റാൾ ചെയ്യുന്നതിൽ അപകടസാധ്യതകളുണ്ട്. ഇതിൽ അസ്ഥിരമോ ദോഷകരമോ ആയ കോഡ് അടങ്ങിയിരിക്കാം, മാത്രമല്ല ഇത് എപ്പോൾ വേണമെങ്കിലും മാറിയേക്കാം. നിങ്ങൾക്ക് വിശ്വാസമുള്ള ഡെവലപ്പർമാരുടെ പ്ലഗിനുകൾ മാത്രം ഇൻസ്റ്റാൾ ചെയ്യുക; ബാഹ്യ സേവനങ്ങളുമായി ബന്ധപ്പെടുക, ലൈബ്രറി സ്കാനുകൾ മന്ദഗതിയിലാക്കുക, അല്ലെങ്കിൽ പശ്ചാത്തല ജോലികൾ ചേർക്കുക പോലെയുള്ള കാര്യങ്ങൾ ഇവയ്ക്ക് ചെയ്യാനാകുമെന്നും അറിഞ്ഞിരിക്കുക.';

  @override
  String get adminGroupOverview => 'അവലോകനം';

  @override
  String get adminGroupLibrary => 'ലൈബ്രറി';

  @override
  String get adminGroupPlayback => 'പ്ലേബാക്ക്';

  @override
  String get adminGroupPeople => 'ആളുകൾ';

  @override
  String get adminGroupSystem => 'സിസ്റ്റം';

  @override
  String get adminAreasLabel => 'അഡ്മിൻ വിഭാഗങ്ങൾ';

  @override
  String get adminPagesLabel => 'പേജുകൾ';

  @override
  String get adminPageDescDashboard =>
      'സെർവർ പ്രവർത്തനനില, സെഷനുകൾ, സമീപകാല പ്രവർത്തനങ്ങൾ';

  @override
  String get adminPageDescAnalytics =>
      'ലൈബ്രറി വലുപ്പങ്ങൾ, കോഡെക്കുകൾ, ഫോർമാറ്റുകൾ';

  @override
  String get adminPageDescActivity => 'സെർവറിൽ സംഭവിച്ചതെല്ലാം';

  @override
  String get adminPageDescTasks => 'സ്കാനുകൾ, ക്ലീനപ്പുകൾ, അവയുടെ ട്രിഗറുകൾ';

  @override
  String get adminPageDescLibraries =>
      'ഫോൾഡറുകൾ, സ്കാനറുകൾ, മെറ്റാഡാറ്റ ഫെച്ചറുകൾ';

  @override
  String get adminPageDescDisplay => 'ഉപയോക്താക്കൾക്ക് ലൈബ്രറികൾ കാണുന്ന വിധം';

  @override
  String get adminPageDescMetadata => 'ഡിഫോൾട്ട് ഭാഷ, രാജ്യം, ചിത്രങ്ങൾ';

  @override
  String get adminPageDescNfo => 'Kodi NFO വായിക്കുന്നതും സംരക്ഷിക്കുന്നതും';

  @override
  String get adminPageDescLiveTv => 'ട്യൂണറുകൾ, ഗൈഡ് ഡാറ്റ, റെക്കോർഡിംഗുകൾ';

  @override
  String get adminPageDescTranscoding =>
      'ഹാർഡ് വെയർ ആക്സിലറേഷൻ, എൻകോഡറുകൾ, ടോൺ മാപ്പിംഗ്';

  @override
  String get adminPageDescResume =>
      'ഉള്ളടക്കം ആരംഭിച്ചതായോ പ്ലേ ചെയ്തതായോ കണക്കാക്കുന്ന സമയം';

  @override
  String get adminPageDescStreaming => 'റിമോട്ട് ബിറ്റ് റേറ്റ് പരിധി';

  @override
  String get adminPageDescTrickplay => 'സീക്ക് പ്രിവ്യൂ ലഘുചിത്രങ്ങൾ';

  @override
  String get adminPageDescUsers =>
      'അക്കൗണ്ടുകൾ, ആക്സസ്, രക്ഷാകർതൃ നിയന്ത്രണങ്ങൾ';

  @override
  String get adminPageDescDevices => 'സൈൻ ഇൻ ചെയ്ത ഉപകരണങ്ങളും അവയുടെ പേരുകളും';

  @override
  String get adminPageDescApiKeys =>
      'ആപ്പുകൾക്കും സ്ക്രിപ്റ്റുകൾക്കുമുള്ള കീകൾ';

  @override
  String get adminPageDescSettings => 'സെർവർ പേര്, ഭാഷ, പാത്തുകൾ, പ്രകടനം';

  @override
  String get adminPageDescBranding =>
      'ലോഗിൻ സന്ദേശം, കസ്റ്റം CSS, സ്പ്ലാഷ് സ്ക്രീൻ';

  @override
  String get adminPageDescNetworking =>
      'പോർട്ടുകൾ, HTTPS, LAN, റിമോട്ട് ആക്സസ്';

  @override
  String get adminPageDescPlugins => 'ഇൻസ്റ്റാൾ ചെയ്ത പ്ലഗിനുകളും കാറ്റലോഗും';

  @override
  String get adminPageDescRepositories => 'പ്ലഗിനുകൾ ലഭിക്കുന്ന ഉറവിടങ്ങൾ';

  @override
  String get adminPageDescBackups =>
      'സെർവർ ബാക്കപ്പുകൾ സൃഷ്ടിക്കുകയും പുനഃസ്ഥാപിക്കുകയും ചെയ്യുക';

  @override
  String get adminPageDescLogs => 'സെർവർ ലോഗ് ഫയലുകൾ';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count ക്രമീകരണങ്ങളിൽ തിരയുക';
  }

  @override
  String get adminSearchNoResults => 'പൊരുത്തപ്പെടുന്ന ക്രമീകരണങ്ങളില്ല';

  @override
  String get adminSearchClear => 'തിരയൽ മായ്ക്കുക';

  @override
  String get adminUnsavedChanges => 'സംരക്ഷിക്കാത്ത മാറ്റങ്ങൾ';

  @override
  String get adminDiscard => 'ഉപേക്ഷിക്കുക';

  @override
  String get adminLeaveTitle => 'സംരക്ഷിക്കാത്ത മാറ്റങ്ങൾ ഉപേക്ഷിക്കണോ?';

  @override
  String get adminLeaveMessage =>
      'ഈ പേജിലെ മാറ്റങ്ങൾ ഇതുവരെ സംരക്ഷിച്ചിട്ടില്ല.';

  @override
  String get adminKeepEditing => 'എഡിറ്റിംഗ് തുടരുക';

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
  String get adminMetadataFieldCustomRating => 'കസ്റ്റം റേറ്റിംഗ്';

  @override
  String get adminMetadataFieldTagline => 'ടാഗ്‌ലൈൻ';

  @override
  String get adminMetadataFieldOverview => 'അവലോകനം';

  @override
  String get adminMetadataFieldDisplayOrder => 'പ്രദർശന ക്രമം';

  @override
  String get adminMetadataDisplayOrderAired => 'സംപ്രേഷണം ചെയ്തത്';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'ആദ്യ സംപ്രേഷണ തീയതി';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'സമ്പൂർണ്ണം';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'ഡിജിറ്റൽ';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'കഥാക്രമം';

  @override
  String get adminMetadataDisplayOrderProduction => 'നിർമ്മാണം';

  @override
  String get adminMetadataDisplayOrderTv => 'ടി.വി';

  @override
  String get adminMetadataDisplayOrderAlternate => 'ബദൽ';

  @override
  String get adminMetadataDisplayOrderRegional => 'പ്രാദേശികം';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'ബദൽ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'മാറ്റം വരുത്തിയ തീയതി';

  @override
  String get adminMetadataDisplayOrderSortName => 'അടുക്കാനുള്ള പേര്';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'റിലീസ് തീയതി';

  @override
  String get adminMetadataSettings => 'മെറ്റാഡാറ്റ ക്രമീകരണങ്ങൾ';

  @override
  String get adminMetadataDownloadLanguage => 'മുൻഗണനയുള്ള ഡൗൺലോഡ് ഭാഷ';

  @override
  String get adminMetadataCountryRegion => 'രാജ്യം/പ്രദേശം';

  @override
  String get adminMetadataInheritHelp =>
      'പ്രധാന ഇനത്തിൽ നിന്നോ സെർവർ ഡിഫോൾട്ടിൽ നിന്നോ ക്രമീകരണം ലഭിക്കാൻ ഇത് ഡിഫോൾട്ടായി നിലനിർത്തുക.';

  @override
  String get adminMetadataField3DFormat => '3D ഫോർമാറ്റ്';

  @override
  String get adminMetadataPersonKindActor => 'അഭിനേതാവ്';

  @override
  String get adminMetadataPersonKindDirector => 'സംവിധായകൻ';

  @override
  String get adminMetadataPersonKindComposer => 'സംഗീതസംവിധായകൻ';

  @override
  String get adminMetadataPersonKindWriter => 'രചയിതാവ്';

  @override
  String get adminMetadataPersonKindGuestStar => 'അതിഥി താരം';

  @override
  String get adminMetadataPersonKindProducer => 'നിർമ്മാതാവ്';

  @override
  String get adminMetadataPersonKindConductor => 'കണ്ടക്ടർ';

  @override
  String get adminMetadataPersonKindLyricist => 'ഗാനരചയിതാവ്';

  @override
  String get adminMetadataPersonKindArranger => 'സംഗീത സംയോജകൻ';

  @override
  String get adminMetadataPersonKindEngineer => 'എഞ്ചിനീയർ';

  @override
  String get adminMetadataPersonKindMixer => 'മിക്സർ';

  @override
  String get adminMetadataPersonKindRemixer => 'റീമിക്സർ';

  @override
  String get adminMetadataPersonKindCreator => 'സ്രഷ്ടാവ്';

  @override
  String get adminMetadataPersonKindArtist => 'ആർട്ടിസ്റ്റ്';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ആൽബം ആർട്ടിസ്റ്റ്';

  @override
  String get adminMetadataPersonKindAuthor => 'രചയിതാവ്';

  @override
  String get adminMetadataPersonKindIllustrator => 'ചിത്രകാരൻ';

  @override
  String get adminMetadataPersonKindPenciller => 'പെൻസിലർ';

  @override
  String get adminMetadataPersonKindInker => 'ഇങ്കർ';

  @override
  String get adminMetadataPersonKindColorist => 'കളറിസ്റ്റ്';

  @override
  String get adminMetadataPersonKindLetterer => 'ലെറ്ററർ';

  @override
  String get adminMetadataPersonKindCoverArtist => 'കവർ ആർട്ടിസ്റ്റ്';

  @override
  String get adminMetadataPersonKindEditor => 'എഡിറ്റർ';

  @override
  String get adminMetadataPersonKindTranslator => 'വിവർത്തകൻ';

  @override
  String get adminMetadataPersonKindNarrator => 'ആഖ്യാതാവ്';

  @override
  String get adminMetadataAirDays => 'സംപ്രേഷണ ദിവസങ്ങൾ';

  @override
  String get adminMetadataLockItem =>
      'ഭാവിയിൽ മെറ്റാഡാറ്റ മാറ്റങ്ങൾ തടയാൻ ഈ ഇനം ലോക്ക് ചെയ്യുക';

  @override
  String get adminMetadataEnabledFields => 'പ്രവർത്തനക്ഷമമാക്കിയ ഫീൽഡുകൾ';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ഒരു ഫീൽഡ് ലോക്ക് ചെയ്യാനും അതിലെ വിവരങ്ങൾ മാറുന്നത് തടയാനും അതിന്റെ തിരഞ്ഞെടുപ്പ് മാറ്റുക.';

  @override
  String get adminMetadataLockFieldName => 'പേര്';

  @override
  String get adminMetadataLockFieldOverview => 'അവലോകനം';

  @override
  String get adminMetadataLockFieldGenres => 'വിഭാഗങ്ങൾ';

  @override
  String get adminMetadataLockFieldOfficialRating => 'രക്ഷാകർതൃ റേറ്റിംഗ്';

  @override
  String get adminMetadataLockFieldCast => 'ആളുകൾ';

  @override
  String get adminMetadataLockFieldProductionLocations => 'നിർമ്മാണ സ്ഥലങ്ങൾ';

  @override
  String get adminMetadataLockFieldBirthLocation => 'ജന്മസ്ഥലം';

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
  String get adminPluginsRestartRequired => 'പുനരാരംഭിക്കൽ ആവശ്യമാണ്';

  @override
  String get adminPluginsNoSearchResults =>
      'നിങ്ങളുടെ തിരയലുമായി പൊരുത്തപ്പെടുന്ന പ്ലഗിനുകളൊന്നും ഇല്ല';

  @override
  String get adminPluginsNoneInstalled =>
      'പ്ലഗിന്നുകളൊന്നും ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String get adminPluginsNoneActive => 'സജീവമായ പ്ലഗിനുകളില്ല';

  @override
  String get adminPluginsNoneRequireRestart =>
      'സെർവർ പുനരാരംഭിക്കേണ്ട പ്ലഗിനുകളില്ല';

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
  String get syncPlayRepeatSubtitle =>
      'ഒരു ഇനമോ മുഴുവൻ ക്യൂവോ ആവർത്തിച്ച് പ്ലേ ചെയ്യുക';

  @override
  String get syncPlayRepeatOne => 'ഒന്ന്';

  @override
  String get syncPlayShuffleSubtitle =>
      'ക്യൂ ക്രമത്തിലോ ഷഫിൾ ചെയ്തോ പ്ലേ ചെയ്യുക';

  @override
  String get syncPlayShuffleModeShuffled => 'കലക്കി';

  @override
  String get syncPlayShuffleModeSorted => 'അടുക്കി';

  @override
  String get syncPlayParticipantYou => 'നിങ്ങൾ';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'ഇതുവരെ ക്യൂവിൽ ഒന്നുമില്ല';

  @override
  String get syncPlayOthersCanJoinHint =>
      'ഈ ഗ്രൂപ്പ് ഉള്ളപ്പോൾ മറ്റുള്ളവർക്ക് അവരുടെ SyncPlay സ്ക്രീനിൽ നിന്ന് ചേരാനാകും.';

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
      'ചേരുന്ന എല്ലാവർക്കുമൊപ്പം ഒരുമിച്ച് കാണുക';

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
    return 'ലഭ്യമായ ഗ്രൂപ്പുകൾ · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'ഗ്രൂപ്പുകളൊന്നും ലഭ്യമല്ല';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'ഈ സെർവറിൽ മറ്റുള്ളവർ സൃഷ്ടിക്കുന്ന ഗ്രൂപ്പുകൾ ഇവിടെ കാണാം.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay ഗ്രൂപ്പിൽ ചേരണോ?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay ഗ്രൂപ്പിൽ ചേരുന്നത് നിങ്ങളുടെ നിലവിലെ പ്ലേബാക്ക് ക്യൂ മാറ്റിസ്ഥാപിച്ചേക്കാം. തുടരണോ?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'ഒരു ഗ്രൂപ്പിൽ ചേരുന്നത് നിങ്ങളുടെ നിലവിലെ പ്ലേബാക്ക് ക്യൂ മാറ്റിയേക്കാം.';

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
  String get kidsMode => 'കുട്ടികളുടെ മോഡ്';

  @override
  String get kidsModeSubtitle =>
      'ആപ്പ് ലളിതമാക്കി പുറത്തുകടക്കുന്നത് PIN ഉപയോഗിച്ച് ലോക്ക് ചെയ്യുക';

  @override
  String get kidsModeExit => 'കിഡ്സ് മോഡിൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get kidsModeExitSubtitle =>
      'പൂർണ്ണ ആപ്പ് തിരികെ കൊണ്ടുവരാൻ നിങ്ങളുടെ PIN നൽകുക';

  @override
  String get kidsModeNoPin =>
      'ഈ ഉപകരണത്തിൽ കിഡ്സ് മോഡ് PIN ഇല്ലാത്തതിനാൽ കിഡ്സ് മോഡ് ഓണായിത്തന്നെ തുടരും. ആപ്പിന്റെ ഡാറ്റ മായ്ച്ചാൽ ഇത് ഓഫാകും.';

  @override
  String get kidsShowsTitle => 'എന്റെ പരമ്പരകൾ';

  @override
  String get kidsShowsSayIt => 'പറയൂ';

  @override
  String get kidsShowsSpellIt => 'സ്പെൽ ചെയ്യൂ';

  @override
  String get kidsShowsEmpty => 'ഇവിടെ ഇതുവരെ പരമ്പരകളൊന്നുമില്ല';

  @override
  String get kidsSpellPickLetter => 'ഒരു അക്ഷരം തിരഞ്ഞെടുക്കൂ';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” എന്ന് പേരുള്ളതൊന്നുമില്ല';
  }

  @override
  String get kidsSpellTryAnother =>
      'വേറൊരു അക്ഷരം നോക്കൂ, അല്ലെങ്കിൽ ഇവയിൽ ഒന്ന് തിരഞ്ഞെടുക്കൂ';

  @override
  String get kidsMoviesTitle => 'എന്റെ സിനിമകൾ';

  @override
  String get kidsMoviesEmpty => 'ഇവിടെ ഇതുവരെ സിനിമകളൊന്നുമില്ല';

  @override
  String get kidsGamesTitle => 'എന്റെ ഗെയിമുകൾ';

  @override
  String get kidsGamesEmpty => 'ഇവിടെ ഇതുവരെ ഗെയിമുകളൊന്നുമില്ല';

  @override
  String kidsHomeGreeting(String name) {
    return 'ഹായ്, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names നോട് ചോദിക്കൂ';
  }

  @override
  String get kidsModeAskSubtitle =>
      'കിഡ്സ് മോഡ് ഓഫാക്കാൻ അവർക്ക് ഒരു സന്ദേശം അയയ്ക്കുന്നു';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first അല്ലെങ്കിൽ $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names മറുപടി തരുന്നതുവരെ കാത്തിരിക്കുന്നു';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title സമ്മതിച്ചു';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ഇപ്പോൾ വേണ്ടെന്ന് പറഞ്ഞു';
  }

  @override
  String get kidsModeAskEnded =>
      'ആരും മറുപടി തന്നില്ല. കുറച്ചുകഴിഞ്ഞ് വീണ്ടും ചോദിക്കാം.';

  @override
  String get kidsModeAskFailed => 'സന്ദേശം എത്തിയില്ല. വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String kidsAskTitle(String name) {
    return '$name കുട്ടികളുടെ മോഡിൽ നിന്ന് പുറത്തുകടക്കാൻ ആഗ്രഹിക്കുന്നു';
  }

  @override
  String kidsAskBody(String name) {
    return 'അംഗീകരിച്ചാൽ $name ഉപയോഗിക്കുന്ന ഉപകരണത്തിൽ കുട്ടികളുടെ മോഡ് ഓഫാകും.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name നായി കുട്ടികളുടെ മോഡ് ഓഫാകുന്നു';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name നായി കുട്ടികളുടെ മോഡ് ഓണായി തുടരും';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ഇതിനകം മറുപടി നൽകി';
  }

  @override
  String get kidsAskGone => 'ഈ അഭ്യർത്ഥന അവസാനിച്ചു';

  @override
  String get kidsAskInKidsMode =>
      'ഈ ഉപകരണം കുട്ടികളുടെ മോഡിലായതിനാൽ മുതിർന്ന ഒരാൾ സ്വന്തം ഉപകരണത്തിൽ നിന്ന് മറുപടി നൽകണം.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name ലേക്ക് മാറാൻ കുട്ടികളുടെ മോഡ് PIN നൽകുക';
  }

  @override
  String get kidsPlayerWords => 'സ്ക്രീനിലെ വാക്കുകൾ';

  @override
  String get kidsPlayerAlmostDone => 'കഴിയാറായി!';

  @override
  String get pinIncorrect => 'തെറ്റായ പിൻ';

  @override
  String pinTryAgainIn(String wait) {
    return 'വളരെയധികം ശ്രമങ്ങൾ നടത്തി. $wait കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';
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
  String get removeFromPlaylist => 'പ്ലേലിസ്റ്റിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist ൽ നിന്ന് $item നീക്കം ചെയ്യണോ?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'പ്ലേലിസ്റ്റിൽ നിന്ന് നീക്കം ചെയ്യാനായില്ല';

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
  String get playerTooltipPictureInPicture => 'പിക്ചർ-ഇൻ-പിക്ചർ';

  @override
  String get playerTooltipExitPictureInPicture =>
      'പിക്ചർ-ഇൻ-പിക്ചറിൽ നിന്ന് പുറത്തുകടക്കുക';

  @override
  String get playerPlayingInPictureInPicture =>
      'പിക്ചർ-ഇൻ-പിക്ചറിൽ പ്ലേ ചെയ്യുന്നു';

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
  String get playerTooltipMinimize => 'പ്ലേയർ ചെറുതാക്കുക';

  @override
  String get miniPlayerOpenPlayer => 'പ്ലേയർ തുറക്കുക';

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
  String get contextMenuGoToSeason => 'സീസണിലേക്ക് പോകുക';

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
  String get contextMenuRemoveFromCollection =>
      'ശേഖരത്തിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$collection എന്ന ശേഖരത്തിൽ നിന്ന് $item നീക്കം ചെയ്യണോ? ഇത് നിങ്ങളുടെ ലൈബ്രറിയിൽ തന്നെ ഉണ്ടായിരിക്കും.';
  }

  @override
  String get removeFromCollectionFailed =>
      'ശേഖരത്തിൽ നിന്ന് നീക്കം ചെയ്യാനായില്ല';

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
      'ഈ സെർവറിന്റെ സർട്ടിഫിക്കറ്റ് വിശ്വസനീയമല്ല. സ്വയം ഒപ്പിട്ടതോ സ്വകാര്യമോ ആയ സർട്ടിഫിക്കറ്റ് ഉപയോഗിക്കുന്ന നിങ്ങളുടെ സ്വന്തം സെർവറാണെങ്കിൽ, അത് ഇവിടെ അനുവദിക്കാം.';

  @override
  String get clientCertTitle => 'ക്ലയന്റ് സർട്ടിഫിക്കറ്റ്';

  @override
  String clientCertHost(String host) {
    return '$host നുള്ള സർട്ടിഫിക്കറ്റ്';
  }

  @override
  String get clientCertChooseFile => 'ഫയൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get clientCertPassword => 'സർട്ടിഫിക്കറ്റ് പാസ്‌വേഡ്';

  @override
  String get clientCertStartUpload => 'ഫോണിൽ നിന്ന് അയയ്ക്കുക';

  @override
  String get clientCertUploadHint =>
      'നിങ്ങളുടെ ഫോൺ ഉപയോഗിച്ച് ഈ കോഡ് സ്കാൻ ചെയ്യുക അല്ലെങ്കിൽ ബ്രൗസറിൽ വിലാസം തുറക്കുക; തുടർന്ന് ഫയൽ തിരഞ്ഞെടുത്ത് അതിന്റെ പാസ് വേഡ് നൽകുക.';

  @override
  String get clientCertStopUpload => 'കാത്തിരിപ്പ് നിർത്തുക';

  @override
  String get clientCertNoFileData => 'ഫയൽ വായിക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get clientCertPickFailed => 'ഫയൽ പിക്കർ തുറക്കാനായില്ല.';

  @override
  String get clientCertUploadFailed =>
      'അപ്ലോഡ് പേജ് തുടങ്ങാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get clientCertNoSecureStorage =>
      'ഈ ഉപകരണത്തിൽ സുരക്ഷിത സ്റ്റോറേജ് ഇല്ലാത്തതിനാൽ സർട്ടിഫിക്കറ്റ് സേവ് ചെയ്യാനാവില്ല. Linux ൽ libsecret ഇൻസ്റ്റാൾ ചെയ്ത് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get clientCertDecodeFailed =>
      'ആ ഫയൽ ഒരു സർട്ടിഫിക്കറ്റായി വായിക്കാനായില്ല. അത് .p12 അല്ലെങ്കിൽ .pfx ഫയലാണെന്ന് ഉറപ്പാക്കുക.';

  @override
  String get clientCertWrongPassword =>
      'ആ പാസ് വേഡ് ഉപയോഗിച്ച് ഈ സർട്ടിഫിക്കറ്റ് അൺലോക്ക് ചെയ്യാനാവില്ല.';

  @override
  String get clientCertRequired =>
      'ഈ സെർവറിന് ഒരു ക്ലയന്റ് സർട്ടിഫിക്കറ്റ് (mTLS) ആവശ്യമാണ്. തുടരാൻ ഈ ഹോസ്റ്റിനായി ഒന്ന് ചേർക്കുക.';

  @override
  String clientCertExpired(String date) {
    return 'ഈ സെർവറിന്റെ സർട്ടിഫിക്കറ്റിന്റെ കാലാവധി $date ന് അവസാനിച്ചു. തുടരാൻ അത് മാറ്റിസ്ഥാപിക്കുക.';
  }

  @override
  String get clientCertAddButton => 'ക്ലയന്റ് സർട്ടിഫിക്കറ്റ് ചേർക്കുക';

  @override
  String get settingsClientCertificates => 'ക്ലയന്റ് സർട്ടിഫിക്കറ്റുകൾ';

  @override
  String get settingsClientCertificatesSubtitle =>
      'ആവശ്യമുള്ള സെർവറുകൾക്ക് (mTLS) ഈ ആപ്പ് നൽകുന്ന സർട്ടിഫിക്കറ്റുകൾ';

  @override
  String get clientCertSubject => 'സബ്ജക്റ്റ്';

  @override
  String clientCertExpires(String date) {
    return '$date ന് കാലാവധി അവസാനിക്കും';
  }

  @override
  String get clientCertReplace => 'മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get clientCertAdd => 'സർട്ടിഫിക്കറ്റ് ചേർക്കുക';

  @override
  String get clientCertAddHostPrompt =>
      'ഏത് സെർവർ ഹോസ്റ്റിനാണ് സർട്ടിഫിക്കറ്റ് ആവശ്യം?';

  @override
  String get itemBlockedByParentalControls => 'ഇത് ലഭ്യമല്ല';

  @override
  String get blockedRatingsCeilingHint =>
      'ഒരു റേറ്റിംഗ് ബ്ലോക്ക് ചെയ്താൽ അതിനേക്കാൾ ഉയർന്ന എല്ലാ റേറ്റിംഗുകളും ബ്ലോക്ക് ചെയ്യപ്പെടും.';

  @override
  String get blockedRatingsUnrankedSection => 'അത് മാത്രം തടയുന്നു';

  @override
  String get settingsHomePage => 'ഹോം പേജ്';

  @override
  String get settingsTwentyFourHourClock => '24-മണിക്കൂർ ക്ലോക്ക്';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ക്ലോക്ക് കാണിക്കുന്നിടത്തെല്ലാം 24 മണിക്കൂർ സമയ ഫോർമാറ്റിംഗ് ഉപയോഗിക്കുക';

  @override
  String get settingsDateFormat => 'തീയതി ഫോർമാറ്റ്';

  @override
  String get settingsDateFormatDescription =>
      'കലണ്ടറിനും റിലീസ് തീയതികൾക്കും മാസം-ദിവസം, ദിവസം-മാസം, അല്ലെങ്കിൽ പ്രാദേശിക ഡിഫോൾട്ട് തിരഞ്ഞെടുക്കുക';

  @override
  String get dateFormatSystem => 'പ്രാദേശിക ഡിഫോൾട്ട്';

  @override
  String get dateFormatMonthDay => 'മാസം / ദിവസം (നവം 10)';

  @override
  String get dateFormatDayMonth => 'ദിവസം / മാസം (10 നവം)';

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
      'സെർവറിൽ ലൈവ് TV ലൈബ്രറി ഉള്ളപ്പോൾ നാവിഗേഷൻ ബാറിൽ ലൈവ് TV ബട്ടൺ കാണിക്കുക';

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
  String get useNativeEmulator => 'നേറ്റീവ് എമുലേഷൻ';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS വെബ് പ്ലേയറിന് പകരം നേറ്റീവ് കോറുകൾ ഉപയോഗിച്ച് ഗെയിമുകൾ കളിക്കുക';

  @override
  String get emulatorCores => 'എമുലേറ്റർ കോറുകൾ';

  @override
  String get emulatorCoresSubtitle =>
      'ഗെയിമുകൾ നേറ്റീവായി കളിക്കാൻ സിസ്റ്റങ്ങൾ ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get emulatorCoresDescription =>
      'ഏതെല്ലാം സിസ്റ്റങ്ങൾ ഇൻസ്റ്റാൾ ചെയ്യണമെന്ന് തിരഞ്ഞെടുക്കുക. libretro പ്രോജക്റ്റ് നൽകുന്ന ഈ കോറുകൾ ബ്രൗസർ വ്യൂവിന് പകരം ഗെയിമുകൾ നേറ്റീവായി പ്രവർത്തിക്കാൻ സഹായിക്കുന്നു.';

  @override
  String get emulatorCoreDownloading => 'ഡൗൺലോഡ് ചെയ്യുന്നു';

  @override
  String get emulatorCoreUnavailable => 'ഈ ഉപകരണത്തിൽ ലഭ്യമല്ല';

  @override
  String get emulatorCoreDownloadFailed =>
      'കോർ ഡൗൺലോഡ് ചെയ്യാനായില്ല. കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system ക്രമീകരണങ്ങൾ ഡിഫോൾട്ടിലേക്ക് പുനഃസജ്ജമാക്കുക';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'ക്രമീകരണങ്ങൾ ഡിഫോൾട്ടിലേക്ക് പുനഃസജ്ജമാക്കി.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'ക്രമീകരണങ്ങൾ പുനഃസജ്ജമാക്കാനായില്ല. കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get downloadedGames => 'ഡൗൺലോഡ് ചെയ്ത ഗെയിമുകൾ';

  @override
  String get downloadedGamesSubtitle =>
      'ഗെയിം ഫയലുകൾ ഉപയോഗിക്കുന്ന സ്ഥലം ഒഴിവാക്കുക';

  @override
  String get downloadedGamesDescription =>
      'കളിക്കുന്നതിന് മുമ്പ് ഗെയിമുകൾ ഈ ഉപകരണത്തിലേക്ക് പകർത്തും. സ്ഥലം ഒഴിവാക്കാൻ പൂർത്തിയാക്കിയ ഗെയിമുകൾ നീക്കം ചെയ്യുക. സേവുകൾ സെർവറിൽ സൂക്ഷിക്കുന്നതിനാൽ അവ ഇല്ലാതാക്കില്ല.';

  @override
  String get downloadedGamesEmpty =>
      'ഈ ഉപകരണത്തിലേക്ക് ഇതുവരെ ഗെയിമുകളൊന്നും ഡൗൺലോഡ് ചെയ്തിട്ടില്ല.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count ഗെയിമുകൾ, $size';
  }

  @override
  String get removeAllDownloadedGames => 'എല്ലാം നീക്കം ചെയ്യുക';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'ഈ ഉപകരണത്തിൽ നിന്ന് $title നീക്കം ചെയ്യണോ? അടുത്ത തവണ കളിക്കുമ്പോൾ ഇത് വീണ്ടും ഡൗൺലോഡ് ചെയ്യും.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'ഡൗൺലോഡ് ചെയ്ത എല്ലാ ഗെയിമുകളും ഈ ഉപകരണത്തിൽ നിന്ന് നീക്കം ചെയ്യണോ? അടുത്ത തവണ കളിക്കുമ്പോൾ ഇവ വീണ്ടും ഡൗൺലോഡ് ചെയ്യും.';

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
    return '$segment സെഗ്മെന്റുകൾ';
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
  String get settingsSkipButtonAutoHide => 'ഒഴിവാക്കുക ബട്ടൺ സ്വയം മറയ്ക്കുക';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'ഇൻട്രോയും ഔട്രോയും ഒഴിവാക്കാനുള്ള ബട്ടൺ കുറച്ച് സെക്കൻഡുകൾക്ക് ശേഷം സ്വയം മറയും.';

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
  String get settingsRedetectDisplay => 'ഡിസ്പ്ലേ വീണ്ടും കണ്ടെത്തുക';

  @override
  String get settingsRedetectDisplayDescription =>
      'പിന്തുണയ്ക്കുന്ന HDR ഫോർമാറ്റുകൾ ഏതെല്ലാമെന്ന് TV യോട് വീണ്ടും പരിശോധിക്കുക. TV അല്ലെങ്കിൽ റിസീവർ വൈകി ഓൺ ചെയ്തതിന് ശേഷം Dolby Vision അല്ലെങ്കിൽ HDR10 ഉള്ളടക്കങ്ങൾ ട്രാൻസ്കോഡ് ചെയ്യപ്പെടുന്നുണ്ടെങ്കിൽ ഇത് ഉപയോഗിക്കുക.';

  @override
  String get settingsDisplayIsSdr => 'എന്റെ TV HDR അല്ല';

  @override
  String get settingsDisplayIsSdrDescription =>
      'ഈ ഡിസ്പ്ലേയുടെ HDR പിന്തുണ അറിയിക്കുന്നത് നിർത്തുക. നിങ്ങളുടെ TV യ്ക്ക് യഥാർത്ഥത്തിൽ കാണിക്കാനാകാത്ത HDR വീണ്ടും വീണ്ടും കണ്ടെത്തുകയാണെങ്കിൽ മാത്രം ഇത് ഉപയോഗിക്കുക.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'ഡിസ്പ്ലേ വീണ്ടും കണ്ടെത്തി: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'HDR ഫോർമാറ്റുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get settingsDisplayMarkedSdr => 'ഡിസ്പ്ലേ SDR ആയി സേവ് ചെയ്തു';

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
  String get settingsHideControlsAfter => 'നിയന്ത്രണങ്ങൾ മറയ്ക്കാനുള്ള സമയം';

  @override
  String get settingsHideControlsAfterDescription =>
      'നിങ്ങൾ അവസാനമായി ബട്ടൺ അമർത്തുകയോ ടാപ്പ് ചെയ്യുകയോ മൗസ് നീക്കുകയോ ചെയ്തതിന് ശേഷം പ്ലേയർ നിയന്ത്രണങ്ങൾ സ്ക്രീനിൽ തുടരുന്ന സമയം.';

  @override
  String get settingsHdrControlsDimming =>
      'HDR-ൽ നിയന്ത്രണങ്ങളുടെ പ്രകാശം കുറയ്ക്കുക';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR വീഡിയോയ്ക്കൊപ്പം വെള്ള നിറം കൂടുതൽ തെളിച്ചമുള്ളതായി തോന്നുന്നതിനാൽ, പ്ലേ ചെയ്യുമ്പോൾ പ്ലെയർ നിയന്ത്രണങ്ങളുടെ പ്രകാശം ഇത്രത്തോളം കുറയ്ക്കും.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'ബിറ്റ്സ്ട്രീം AC3 ബാഹ്യ ഡീകോഡറിലേക്ക്';

  @override
  String get settingsCinemaMode => 'സിനിമാ മോഡ്';

  @override
  String get settingsCinemaModeSubtitle =>
      'ഒരു പ്രധാന ഫീച്ചറിന് മുമ്പ് ട്രെയിലറുകൾ/പ്രീറോളുകൾ പ്ലേ ചെയ്യുക';

  @override
  String get settingsCinemaModeEpisodes => 'എപ്പിസോഡുകൾക്കും Cinema Mode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'TV എപ്പിസോഡുകൾക്ക് മുമ്പും പ്രീ-റോളുകൾ പ്ലേ ചെയ്യുക';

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
      'HDR10+ ഉള്ള Dolby Vision ഉള്ളടക്കങ്ങൾ HDR10+ ആയി പ്ലേ ചെയ്യുക';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ കൂടിയുള്ള വീഡിയോകളിൽ നിന്ന് Dolby Vision ലെയർ ഒഴിവാക്കുക. അത്തരം വീഡിയോകൾക്ക് ശബ്ദമുണ്ടാവുകയും സ്ക്രീൻ കറുത്തിരിക്കുകയും ചെയ്യുന്നുണ്ടെങ്കിൽ ഇത് ഓൺ ചെയ്യുക.';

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
  String get libraryCardTitles => 'പോസ്റ്ററുകൾക്ക് താഴെയുള്ള പേരുകൾ';

  @override
  String get libraryCardTitlesDescription =>
      'ലൈബ്രറി ഗ്രിഡുകളിൽ ഓരോ ഇനത്തിന്റെയും പേരും വിവരങ്ങളും ചിത്രത്തിന് താഴെ കാണിക്കുക.';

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
      'ഈ തീം ഡൗൺലോഡ് ചെയ്യാനായില്ല. നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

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
      'നിങ്ങളുടെ സെർവറിൽ നിന്നുള്ള തീമുകളും തീം സ്റ്റോറിൽ നിന്ന് സേവ് ചെയ്തവയും. തീം സ്റ്റോറിലെ തീമുകൾ മാത്രമേ ഇവിടെ നിന്ന് ഇല്ലാതാക്കാനാകൂ.';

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
  String get themePreview => 'പ്രിവ്യൂ';

  @override
  String get themePreviewKeep => 'സൂക്ഷിക്കുക';

  @override
  String get themePreviewRevert => 'പഴയപടിയാക്കുക';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName ന് സ്വന്തമായ ലേഔട്ട് ഉണ്ട്';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'ഈ ഉപകരണത്തിലും ഇതിന്റെ ലേഔട്ട് ഉപയോഗിക്കണോ? ഇത് മാറ്റുന്നവ: $settings.';
  }

  @override
  String get themeLayoutUse => 'ഇതിന്റെ ലേഔട്ട് ഉപയോഗിക്കുക';

  @override
  String get themeLayoutKeepMine => 'എന്റേത് നിലനിർത്തുക';

  @override
  String get themeLayoutRestore => 'എന്റെ മുൻ ലേഔട്ട് പുനഃസ്ഥാപിക്കുക';

  @override
  String get themeLayoutScreens => 'വിശദാംശ പേജ് ലേഔട്ട്';

  @override
  String get themeLayoutMediaBar => 'മീഡിയ ബാർ ലേഔട്ട്';

  @override
  String get themeScreenLayouts => 'തീമിന്റെ ലേഔട്ട് ഉപയോഗിക്കുക';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'മുകളിലെ മോഡിന് പകരം $themeName സ്വന്തമായ രീതിയിൽ മീഡിയ ബാർ ക്രമീകരിക്കുന്നു';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'മുകളിലെ ശൈലിക്ക് പകരം $themeName സ്വന്തമായ രീതിയിൽ ഈ പേജ് ക്രമീകരിക്കുന്നു';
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
  String get homeRowsStyleCarousel => 'കറൗസൽ';

  @override
  String get homeRowsSection => 'ഹോം വരികൾ';

  @override
  String get rowsType => 'വരികളുടെ തരം';

  @override
  String get rowsTypeDescription =>
      'ക്ലാസിക് ഓരോ വരി ചിത്ര തരവും വിവര ഓവർലേയും നിലനിർത്തുന്നു. മോഡേൺ പോർട്രെയ്‌റ്റ്-ടു-ബാക്ക്‌ഡ്രോപ്പ് വരികൾ ഉപയോഗിക്കുന്നു.';

  @override
  String get modernCardsOnMyMediaRow => 'എന്റെ മീഡിയ നിരയിൽ ആധുനിക കാർഡുകൾ';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'ഫോക്കസ് ചെയ്യുമ്പോൾ വലുതാകുന്ന, ഇഷ്ടാനുസൃതമാക്കാവുന്ന പോസ്റ്ററുകൾ പ്രദർശിപ്പിക്കുക. എപ്പോഴും ലാൻഡ്സ്കേപ്പ് ലഘുചിത്രം കാണിക്കാൻ ഇത് ഓഫാക്കുക.';

  @override
  String get homeRowsAllRows => 'എല്ലാ നിരകളും';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'എല്ലാ നിരകളും പിന്തുടരുക എന്ന് സജ്ജമാക്കിയ നിരകൾ ഇത് ഉപയോഗിക്കും';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'എല്ലാ നിരകളും പിന്തുടരുക എന്ന് സജ്ജമാക്കിയ നിരകൾക്കുള്ള കാർഡ് ചിത്രം';

  @override
  String get homeRowTypeCarouselDescription => 'നിരയ്ക്ക് താഴെ വിശദാംശ പാനൽ';

  @override
  String get homeRowTypeModernDescription => 'കാർഡിന് താഴെ ചെറിയ വിവര വരി';

  @override
  String get homeRowTypeClassicDescription =>
      'ചിത്രത്തിന്റെ തരം തിരഞ്ഞെടുക്കുക, വിശദാംശങ്ങൾ ഹോമിന് മുകളിൽ കാണാം';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'കാർഡുകൾ അവയുടെ ആകൃതി നിലനിർത്തും, വിശദാംശങ്ങളില്ല';

  @override
  String get homeRowFollowAllRows => 'എല്ലാ നിരകളും പിന്തുടരുക';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'ഇപ്പോൾ $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'എല്ലാ നിരകളും പിന്തുടരുക ($type)';
  }

  @override
  String get homeRowDetailsOn => 'വിശദാംശങ്ങൾ ഓൺ';

  @override
  String get homeRowDetailsOff => 'വിശദാംശങ്ങൾ ഓഫ്';

  @override
  String get homeRowDetailsCarouselDescription =>
      'ഫോക്കസ് ചെയ്ത ഇനത്തിന്റെ വിശദാംശങ്ങൾ നിരയ്ക്ക് താഴെയുള്ള പാനലിൽ കാണിക്കുക';

  @override
  String get homeRowDetailsModernDescription =>
      'ഫോക്കസ് ചെയ്ത ഇനത്തിന്റെ റേറ്റിംഗുകളും വിവരണവും കാർഡിന് താഴെ കാണിക്കുക';

  @override
  String get homeRowDetailsClassicDescription =>
      'ഫോക്കസ് ചെയ്ത ഇനത്തിന്റെ വിശദാംശങ്ങൾ ഹോമിന് മുകളിൽ കാണിക്കുക';

  @override
  String get homeRowImageTypeDescription => 'ഈ നിരയ്ക്കുള്ള കാർഡ് ചിത്രം';

  @override
  String get homeRowOptions => 'ഓപ്ഷനുകൾ';

  @override
  String get homeRowShowOnHome => 'ഹോമിൽ കാണിക്കുക';

  @override
  String get homeRowMusicNote =>
      'സംഗീത നിരകൾക്ക് ചതുരാകൃതിയിലുള്ള കവറുകളായിരിക്കും, അവയിൽ വിശദാംശങ്ങൾ കാണിക്കുകയുമില്ല; അതിനാൽ കറൗസൽ, ചിത്രത്തിന്റെ തരം, വിശദാംശങ്ങൾ എന്നിവ ഇവിടെ ലഭ്യമല്ല.';

  @override
  String get homeRowMyMediaNote =>
      'എന്റെ മീഡിയ അതിന്റെ ലൈബ്രറി ടൈലുകൾ നിലനിർത്തും, വിശദാംശങ്ങൾ കാണിക്കുകയുമില്ല; അതിനാൽ കറൗസൽ, ചിത്രത്തിന്റെ തരം, വിശദാംശങ്ങൾ എന്നിവ ഇവിടെ ലഭ്യമല്ല.';

  @override
  String get homeRowMergedNextUpNote =>
      'കാണുന്നത് തുടരുക എന്ന നിരയുമായി ചേർത്തിരിക്കുന്നു; ഈ നിരയുടെ രൂപം അത് നിശ്ചയിക്കും.';

  @override
  String get sortOrder => 'അടുക്കുന്ന ക്രമം';

  @override
  String get ascending => 'ആരോഹണ ക്രമം';

  @override
  String get descending => 'അവരോഹണ ക്രമം';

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
      'പ്രിയപ്പെട്ടവയുടെ വരികൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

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
      'ശേഖരങ്ങളുടെ വരികൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

  @override
  String get collectionsRowShowEpisodes => 'ഓരോ എപ്പിസോഡും വെവ്വേറെ കാണിക്കുക';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'ഓരോ എപ്പിസോഡും വെവ്വേറെ കാണിക്കാൻ TV പരമ്പരകൾ വികസിപ്പിക്കുക.';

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
      'വിഭാഗങ്ങളുടെ വരികൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

  @override
  String get genresRowItems => 'വിഭാഗങ്ങളുടെ വരി ഇനങ്ങൾ';

  @override
  String get genresRowItemsDescription =>
      'സിനിമകൾ, പരമ്പരകൾ, അല്ലെങ്കിൽ രണ്ടും വിഭാഗങ്ങളുടെ വരികളിൽ കാണിക്കുക.';

  @override
  String get displayStudiosRows => 'സ്റ്റുഡിയോ നിര കാണിക്കുക';

  @override
  String get displayStudiosRowsSubtitle =>
      'ഹോം വിഭാഗങ്ങളിൽ സ്റ്റുഡിയോ നിര കാണിക്കുക.';

  @override
  String get sinceYouWatched => 'നിങ്ങൾ കണ്ടതിന്റെ അടിസ്ഥാനത്തിൽ';

  @override
  String get sinceYouWatchedRowTitle => 'നിങ്ങൾ കണ്ടതിന്റെ അടിസ്ഥാനത്തിൽ';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return '\"$title\" കണ്ടതുകൊണ്ട്';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'കണ്ടതനുസരിച്ചുള്ള വരി $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'കണ്ടതനുസരിച്ചുള്ള വരികൾ കാണിക്കുക';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'ഹോം വിഭാഗങ്ങളിൽ കണ്ടതനുസരിച്ചുള്ള വരികൾ കാണിക്കുകയും ക്രമീകരിക്കുകയും ചെയ്യുക.';

  @override
  String get sinceYouWatchedSource => 'ശുപാർശ ഉറവിടം';

  @override
  String get sinceYouWatchedSourceDescription =>
      'ശുപാർശകളുടെ ഉറവിടം തിരഞ്ഞെടുക്കുക (Moonfin ശുപാർശകളുടെ കസ്റ്റം ലോക്കൽ അൽഗോരിതം, നിങ്ങളുടെ മീഡിയ സെർവറിൽ നിന്നുള്ള സെർവർ ശുപാർശകൾ, അല്ലെങ്കിൽ TMDb യുടെ സമാനതാ മാനദണ്ഡങ്ങൾ. ശ്രദ്ധിക്കുക: ഓൺലൈൻ ശുപാർശകൾക്ക് Seerr സംയോജനം ആവശ്യമാണ്).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'സെർവർ ശുപാർശകൾ';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb സാമ്യത';

  @override
  String get sinceYouWatchedSourceType => 'ഉറവിട തരം';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'ശുപാർശ ചെയ്യേണ്ടവയുടെ തരം തിരഞ്ഞെടുക്കുക';

  @override
  String get sinceYouWatchedSourceItem => 'ഉറവിട ഇനം';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'ഏത് ഉള്ളടക്കത്തെ അടിസ്ഥാനമാക്കി ശുപാർശകൾ നൽകണമെന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get sinceYouWatchedRecentlyWatched => 'അടുത്തിടെ കണ്ടവ';

  @override
  String get sinceYouWatchedNumRows => 'ചേർക്കേണ്ട വരികളുടെ എണ്ണം';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'കാണിക്കേണ്ട കണ്ടതനുസരിച്ചുള്ള വരികളുടെ എണ്ണം തിരഞ്ഞെടുക്കുക (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'മുമ്പ് കണ്ടവ ഉൾപ്പെടുത്തുക';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'ശുപാർശകളിൽ കണ്ട ഇനങ്ങൾ ഉൾപ്പെടുത്തുക';

  @override
  String get studiosRowSorting => 'സ്റ്റുഡിയോ വരി അടുക്കൽ';

  @override
  String get studiosRowSortingDescription =>
      'പേര്, അടുത്തിടെ ചേർത്തവ തുടങ്ങിയവ അനുസരിച്ചുള്ള സ്റ്റുഡിയോ വരി.';

  @override
  String get studiosRowSortOrderDescription =>
      'ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമം തിരഞ്ഞെടുക്കുക.';

  @override
  String get selectStudiosToInclude =>
      'ഉൾപ്പെടുത്തേണ്ട സ്റ്റുഡിയോകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get selectStudiosToIncludeDescription =>
      'ഹോം വരിയിൽ ഏതൊക്കെ സ്റ്റുഡിയോകൾ ഉൾപ്പെടുത്തണമെന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get selectAllStudios => 'എല്ലാം തിരഞ്ഞെടുക്കുക';

  @override
  String get deselectAllStudios => 'എല്ലാ തിരഞ്ഞെടുപ്പും ഒഴിവാക്കുക';

  @override
  String get tvStudiosFilter => 'TV സ്റ്റുഡിയോകൾ';

  @override
  String get movieStudiosFilter => 'സിനിമാ സ്റ്റുഡിയോകൾ';

  @override
  String get selectedStudiosFilter => 'തിരഞ്ഞെടുത്ത സ്റ്റുഡിയോകൾ';

  @override
  String get unselectedStudiosFilter => 'തിരഞ്ഞെടുക്കാത്ത സ്റ്റുഡിയോകൾ';

  @override
  String get filtersHeader => 'ഫിൽട്ടറുകൾ';

  @override
  String get showHeader => 'കാണിക്കുക';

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
      'പ്ലേലിസ്റ്റ് വരികൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

  @override
  String get playlistsRowShowEpisodes => 'ഓരോ എപ്പിസോഡും വെവ്വേറെ കാണിക്കുക';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'ഓരോ എപ്പിസോഡും വെവ്വേറെ കാണിക്കാൻ TV പരമ്പരകൾ വികസിപ്പിക്കുക.';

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
      'ഓഡിയോ വരികൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

  @override
  String get sorting => 'അടുക്കുന്ന രീതി';

  @override
  String get imdbRowsSorting => 'IMDb നിര അടുക്കൽ';

  @override
  String get imdbRowsSortingDescription =>
      'പേര്, റിലീസ് തീയതി, റേറ്റിംഗ് തുടങ്ങിയവ പ്രകാരം IMDb നിരകൾ അടുക്കുക.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb നിരകൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

  @override
  String get tmdbRowsSorting => 'TMDB വരികൾ അടുക്കുന്ന രീതി';

  @override
  String get tmdbRowsSortingDescription =>
      'പേര്, റിലീസ് തീയതി, റേറ്റിംഗ് തുടങ്ങിയവ അനുസരിച്ച് TMDB വരികൾ അടുക്കുക.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB വരികൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

  @override
  String get seerrRowsSorting => 'Seerr നിര അടുക്കൽ';

  @override
  String get seerrRowsSortingDescription =>
      'പേര്, റിലീസ് തീയതി, റേറ്റിംഗ് തുടങ്ങിയവ പ്രകാരം Seerr നിരകൾ അടുക്കുക.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr നിരകൾ ആരോഹണ അല്ലെങ്കിൽ അവരോഹണ ക്രമത്തിൽ അടുക്കുക.';

  @override
  String get externalRowSortDefault => 'ഡിഫോൾട്ട് (ലിസ്റ്റ് ക്രമം)';

  @override
  String get externalRowSortName => 'പേര്';

  @override
  String get externalRowSortReleaseDate => 'റിലീസ് തീയതി';

  @override
  String get externalRowSortRating => 'റേറ്റിംഗ്';

  @override
  String get externalRowSortPopularity => 'ജനപ്രീതി';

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
  String get locallyDecodedCodecs => 'ഉപകരണത്തിൽ ഡീകോഡ് ചെയ്യുന്ന കോഡെക്കുകൾ';

  @override
  String get transcodeTargetCodecs => 'ട്രാൻസ്കോഡ് ടാർഗെറ്റ് കോഡെക്കുകൾ';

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
  String get hevcSoftwareDirectPlay =>
      'HEVC ഡയറക്റ്റ് പ്ലേ (സോഫ്റ്റ് വെയർ ഡീകോഡ്)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'സെർവറിൽ നിന്ന് ട്രാൻസ്കോഡ് ചെയ്യുന്നതിന് പകരം 1080p വരെയുള്ള HEVC വീഡിയോകൾ ഒറിജിനൽ ഫയലിൽ നിന്ന് തന്നെ പ്ലേ ചെയ്യുക. ഈ Apple TV സോഫ്റ്റ് വെയർ വഴിയാണ് ഇത് ഡീകോഡ് ചെയ്യുന്നത്, അതിനാൽ വലിയ 10-ബിറ്റ് അല്ലെങ്കിൽ ഉയർന്ന ബിറ്റ് റേറ്റ് ഫയലുകൾക്ക് ഇടർച്ചയുണ്ടാകാം.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 ഡയറക്റ്റ് പ്ലേ (സോഫ്റ്റ് വെയർ ഡീകോഡ്)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'സെർവറിൽ നിന്ന് ട്രാൻസ്കോഡ് ചെയ്യുന്നതിന് പകരം HDR10 ഉൾപ്പെടെ 1080p ക്ക് മുകളിലുള്ള AV1 വീഡിയോകൾ ഒറിജിനൽ ഫയലിൽ നിന്ന് തന്നെ പ്ലേ ചെയ്യുക. ഈ ഉപകരണം സോഫ്റ്റ് വെയർ വഴിയാണ് AV1 ഡീകോഡ് ചെയ്യുന്നത്, അതിനാൽ വലിയ 4K അല്ലെങ്കിൽ ഉയർന്ന ബിറ്റ് റേറ്റ് ഫയലുകൾക്ക് ഇടർച്ചയുണ്ടാകാം.';

  @override
  String get cadenceSlowdown => '60 Hz TV യിൽ സുഗമമായ 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'Match Frame Rate ഓഫ് ആയിരിക്കുമ്പോൾ, ഫ്രെയിമുകൾ നഷ്ടപ്പെടാതെ TV യിൽ കൃത്യമായി ലഭിക്കുന്നതിന് 24 fps വീഡിയോ 0.1% വേഗത കുറച്ച് പ്ലേ ചെയ്യുക. ഓഡിയോ ഒരു റിസീവറിലേക്ക് പാസ്-ത്രൂ ചെയ്യുമ്പോൾ ഇത് ഉപയോഗിക്കില്ല.';

  @override
  String get upscaleLowResolutionVideo =>
      '1080p ക്ക് താഴെയുള്ള വീഡിയോ അപ്-സ്കേൽ ചെയ്യുക';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'നിങ്ങളുടെ സ്ക്രീനിന് അനുയോജ്യമാക്കാൻ SD, 720p വീഡിയോകൾക്ക് കൂടുതൽ വ്യക്തത നൽകുന്നു. ഇതിന് iOS, tvOS അല്ലെങ്കിൽ macOS 26 ആവശ്യമാണ്, കൂടാതെ കൂടുതൽ പവർ ഉപയോഗിക്കുകയും ചെയ്യും. HDR, Dolby Vision എന്നിവ സാധാരണ പോലെ പ്ലേ ചെയ്യും.';

  @override
  String get upscaleFullHdVideo => '1080p വീഡിയോ അപ്-സ്കേൽ ചെയ്യുക';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K TV പോലുള്ള 1080p ക്ക് മുകളിലുള്ള സ്ക്രീനുകളിൽ 1080p വീഡിയോയ്ക്ക് കൂടുതൽ വ്യക്തത നൽകുന്നു. ഇതിന് iOS, tvOS അല്ലെങ്കിൽ macOS 26 ആവശ്യമാണ്, കൂടാതെ കൂടുതൽ പവർ ഉപയോഗിക്കുകയും ചെയ്യും. Apple TV യിൽ, Dolby Digital Plus ലെ Dolby Atmos സാധാരണ സറൗണ്ട് ആയി പ്ലേ ചെയ്യും.';

  @override
  String get upscaleAnimationLineArt =>
      'ലൈൻ ആർട്ട് ഉപയോഗിച്ച് ആനിമെ അപ്-സ്കേൽ ചെയ്യുക';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'ആനിമേറ്റഡ് ഷോകൾക്കും Anime വിഭാഗത്തിലുള്ള 1080p വരെയുള്ള ഉള്ളടക്കത്തിനും, വരച്ച ആനിമേഷനായി നിർമ്മിച്ച സ്കെയിലർ ഉപയോഗിക്കുന്നു. ഇതിന് iOS, tvOS അല്ലെങ്കിൽ macOS 26 ആവശ്യമാണ്, കൂടാതെ കൂടുതൽ പവർ ഉപയോഗിക്കുകയും ചെയ്യും.';

  @override
  String get hdrToneMapping => 'HDR ടോൺ മാപ്പിംഗ്';

  @override
  String get hdrToneMappingDescription =>
      'ഇത് നിങ്ങളുടെ സ്ക്രീനിന്റെ പരമാവധി തെളിച്ചത്തിലേക്ക് സജ്ജമാക്കുക. അപ്പോൾ കൂടുതൽ തെളിച്ചത്തിൽ മാസ്റ്റർ ചെയ്ത HDR10 വീഡിയോകൾ സ്ക്രീനിന് പകരം Moonfin ലാണ് ടോൺ മാപ്പ് ചെയ്യപ്പെടുക. ഇതിന് tvOS അല്ലെങ്കിൽ macOS 26 ആവശ്യമാണ്. Dolby Vision, HDR10+ എന്നിവ സാധാരണ പോലെ പ്ലേ ചെയ്യും. Apple TV യിൽ, Dolby Digital Plus ലെ Dolby Atmos സാധാരണ സറൗണ്ട് ആയി പ്ലേ ചെയ്യും.';

  @override
  String get binauralHeadphones => 'ഹെഡ്ഫോണുകൾക്കായുള്ള ബൈനോറൽ ഓഡിയോ';

  @override
  String get binauralHeadphonesSubtitle =>
      'സറൗണ്ട് ശബ്ദം നിങ്ങൾക്ക് ചുറ്റുനിന്നും കേൾക്കാനാകുന്ന വിധം 5.1, 7.1 ഓഡിയോ 3D സ്റ്റീരിയോ ആയി പ്ലേ ചെയ്യുന്നു. ഹെഡ്ഫോണുകൾ കണക്റ്റ് ചെയ്തിരിക്കുമ്പോൾ മാത്രമേ ഇത് ഉപയോഗിക്കൂ.';

  @override
  String get atmosSpeakerLayout => 'Atmos സ്പീക്കർ ലേഔട്ട്';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 പോലെ Apple TV സ്വയം ഡീകോഡ് ചെയ്യുന്ന വീഡിയോകളിലും Dolby Atmos നിലനിർത്തുന്നു. നിങ്ങളുടെ റിസീവറിന്റെയോ സൗണ്ട്ബാറിന്റെയോ സ്പീക്കർ ലേഔട്ട് തിരഞ്ഞെടുക്കുക, അല്ലെങ്കിൽ Atmos ഇല്ലെങ്കിൽ ഇത് ഓഫ് ആക്കി ഇടുക.';

  @override
  String get loudnessTarget => 'ലൗഡ്നസ് ടാർഗെറ്റ്';

  @override
  String get loudnessTargetDescription =>
      'കുറഞ്ഞ ശബ്ദത്തിൽ മിക്സ് ചെയ്ത സിനിമകളും പരമ്പരകളും ഒരേ ശബ്ദനിലയിലേക്ക് ഉയർത്തുന്നു. ഒന്നിന്റെയും ശബ്ദം ഇത് കുറയ്ക്കില്ല. ഇത് ഓൺ ആയിരിക്കുമ്പോൾ, Atmos സാധാരണ സറൗണ്ട് ആയി പ്ലേ ചെയ്യും, പാസ്-ത്രൂ ഓഫ് ആയിരിക്കും.';

  @override
  String get loudnessTargetStandard => 'സ്റ്റാൻഡേർഡ് (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'ഉയർന്ന ശബ്ദം (-16 LUFS)';

  @override
  String get bufferAhead => 'മുൻകൂർ ബഫറിംഗ്';

  @override
  String get bufferAheadDescription =>
      'പ്ലേ ചെയ്യുമ്പോൾ വീഡിയോ എത്രത്തോളം മുൻകൂട്ടി ലോഡ് ചെയ്യണമെന്നത്. കൂടുതൽ തിരഞ്ഞെടുക്കുന്നത് ദുർബലമായ കണക്ഷനിൽ സഹായിക്കും, പക്ഷേ കൂടുതൽ സ്റ്റോറേജ് ഉപയോഗിക്കും. ലൈവ് TV യെയും ട്രാൻസ്കോഡ് ചെയ്ത വീഡിയോകളെയും ഇത് ബാധിക്കില്ല.';

  @override
  String get bufferAheadWholeVideo => 'മുഴുവൻ വീഡിയോയും';

  @override
  String get cadenceTipTitle => 'Match Frame Rate ഓൺ ചെയ്യുക';

  @override
  String get cadenceTipMessage =>
      'നിങ്ങളുടെ TV യുടെ നിലവിലെ റിഫ്രഷ് റേറ്റിൽ ഈ വീഡിയോ സുഗമമായി പ്ലേ ചെയ്യാനാകില്ല. നിങ്ങളുടെ Apple TV യിൽ Settings > Video and Audio > Match Content തുറന്ന് Match Frame Rate ഓൺ ചെയ്യുക.';

  @override
  String get cadenceTipSlowdownHint =>
      'അല്ലെങ്കിൽ Moonfin ലെ പ്ലേബാക്ക് > ക്വാളിറ്റിയും ഡീകോഡിംഗും എന്നതിന് കീഴിൽ \'60 Hz TV യിൽ സുഗമമായ 24 fps\' ഓൺ ചെയ്യുക.';

  @override
  String get useExternalPlayer => 'ബാഹ്യ പ്ലേയർ ഉപയോഗിക്കുക';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV-യിൽ നിങ്ങൾ തിരഞ്ഞെടുത്ത ബാഹ്യ ആപ്പിൽ വീഡിയോ പ്ലേബാക്ക് തുറക്കുക.';

  @override
  String get externalPlayerLiveTvOnly => 'ലൈവ് TV മാത്രം';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'ലൈവ് TV ക്ക് ബാഹ്യ പ്ലേയർ ഉപയോഗിക്കുകയും മറ്റെല്ലാം ബിൽറ്റ്-ഇൻ പ്ലേയറിൽ തന്നെ നിലനിർത്തുകയും ചെയ്യുക.';

  @override
  String get automaticQueuing => 'ഓട്ടോമാറ്റിക് ക്യൂയിംഗ്';

  @override
  String get preferSdhSubtitles => 'SDH സബ്‌ടൈറ്റിലുകൾ തിരഞ്ഞെടുക്കുക';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'സ്വയമേവ തിരഞ്ഞെടുക്കുമ്പോൾ SDH/CC സബ്‌ടൈറ്റിൽ ട്രാക്കുകൾക്ക് മുൻഗണന നൽകുക.';

  @override
  String get preferTextSubtitles => 'ടെക്സ്റ്റ് സബ്ടൈറ്റിലുകൾക്ക് മുൻഗണന നൽകുക';

  @override
  String get preferTextSubtitlesSubtitle =>
      'ചിത്രരൂപത്തിലുള്ള ഫോർമാറ്റുകളേക്കാൾ (PGS, VobSub) ടെക്സ്റ്റ് അടിസ്ഥാനമാക്കിയുള്ള സബ്ടൈറ്റിലുകൾക്ക് (SRT, VTT) മുൻഗണന നൽകുക.';

  @override
  String get preferExternalSubtitles => 'ബാഹ്യ സബ്ടൈറ്റിലുകൾക്ക് മുൻഗണന നൽകുക';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'ഉൾച്ചേർത്ത ട്രാക്കുകളേക്കാൾ ബാഹ്യ സബ്ടൈറ്റിൽ ഫയലുകൾക്ക് മുൻഗണന നൽകുക.';

  @override
  String get rewindSubtitles => 'കുറച്ച് പിന്നോട്ട് പോകുമ്പോൾ സബ്ടൈറ്റിലുകൾ';

  @override
  String get rewindSubtitlesDescription =>
      'സബ്ടൈറ്റിലുകൾ ഓഫായിരിക്കുമ്പോൾ, 30 സെക്കൻഡോ അതിൽ കുറവോ പിന്നോട്ട് പോയാൽ പ്ലേബാക്ക് പഴയ സ്ഥാനത്തെത്തുന്നതുവരെ അവ കാണിക്കും.';

  @override
  String get quickSubtitleToggle => 'വേഗത്തിലുള്ള സബ്ടൈറ്റിൽ ടോഗിൾ';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'കൺട്രോളുകൾ മറച്ചിരിക്കുമ്പോൾ \'മുകളിലേക്ക്\' അമർത്തുക അല്ലെങ്കിൽ സബ്ടൈറ്റിലുകൾ ഓൺ/ഓഫ് ചെയ്യാൻ റിമോട്ടിലെ CC ബട്ടൺ ചെറുതായി അമർത്തുക. ഒരു ട്രാക്ക് തിരഞ്ഞെടുക്കാൻ CC ദീർഘനേരം അമർത്തുക.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'സബ്ടൈറ്റിലുകൾ ഓൺ/ഓഫ് ചെയ്യാൻ സബ്ടൈറ്റിൽ ബട്ടണിൽ ടാപ്പ് ചെയ്യുക. ഒരു ട്രാക്ക് തിരഞ്ഞെടുക്കാൻ അതിൽ ദീർഘനേരം അമർത്തുക.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'സബ്ടൈറ്റിലുകൾ ഓൺ/ഓഫ് ചെയ്യാൻ C അമർത്തുക അല്ലെങ്കിൽ സബ്ടൈറ്റിൽ ബട്ടണിൽ ക്ലിക്ക് ചെയ്യുക. ഒരു ട്രാക്ക് തിരഞ്ഞെടുക്കാൻ ബട്ടണിൽ ദീർഘനേരം അമർത്തുക.';

  @override
  String get quickSubtitleToggleToast => 'സബ്ടൈറ്റിൽ ടോഗിൾ അറിയിപ്പ്';

  @override
  String get quickSubtitleToggleToastDescription =>
      'സബ്ടൈറ്റിലുകൾ വേഗത്തിൽ ഓൺ/ഓഫ് ചെയ്യുമ്പോൾ ചെറിയൊരു അറിയിപ്പ് കാണിക്കുക.';

  @override
  String get playerSubtitlesOff => 'സബ്ടൈറ്റിലുകൾ: ഓഫ്';

  @override
  String playerSubtitlesOn(String track) {
    return 'സബ്ടൈറ്റിലുകൾ: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'സബ്ടൈറ്റിലുകളൊന്നും ലഭ്യമല്ല';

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
  String get personWebsite => 'ഔദ്യോഗിക വെബ്സൈറ്റ്';

  @override
  String get watchWithGroup => 'ഗ്രൂപ്പിനൊപ്പം കാണുക';

  @override
  String get watchPartyGroupSubtitles => 'എല്ലാവർക്കുമുള്ള സബ്ടൈറ്റിലുകൾ';

  @override
  String get watchPartyOwnSubtitles => 'ഓരോരുത്തരുടെയും തിരഞ്ഞെടുപ്പ്';

  @override
  String get watchPartyLobby => 'ലോബിയിൽ';

  @override
  String get watchPartyUpNextLabel => 'അടുത്തത്';

  @override
  String get watchPartyRoomSettings => 'റൂം ക്രമീകരണങ്ങൾ';

  @override
  String get watchPartyCodeOrLink => 'റൂം കോഡ് അല്ലെങ്കിൽ ക്ഷണ ലിങ്ക്';

  @override
  String get watchPartyCopyInvite => 'ക്ഷണ ലിങ്ക് പകർത്തുക';

  @override
  String get watchPartyInviteCopied => 'ക്ഷണ ലിങ്ക് പകർത്തി';

  @override
  String get watchPartyLetEveryoneVote =>
      'സിനിമകൾക്ക് വോട്ട് ചെയ്യാൻ എല്ലാവരെയും അനുവദിക്കുക';

  @override
  String get watchPartyVoteHelp =>
      'എല്ലാവർക്കും വോട്ട് ചെയ്യാൻ സിനിമകൾ ചേർക്കുക, തുടർന്ന് നിങ്ങൾക്ക് ഇഷ്ടമുള്ളത് പ്ലേ ചെയ്യുക. TV എപ്പിസോഡുകൾ തിരഞ്ഞെടുക്കുന്നത് ഇപ്പോഴും നിങ്ങൾ തന്നെയായിരിക്കും.';

  @override
  String get watchPartyGuestVoteHelp =>
      'കാണാൻ ആഗ്രഹിക്കുന്നതിന് വോട്ട് ചെയ്യുക. ഹോസ്റ്റ് ഒരെണ്ണം പ്ലേ ചെയ്യും.';

  @override
  String get watchPartySearchMovies => 'സിനിമകൾ തിരയുക';

  @override
  String get watchPartyNoSuggestions =>
      'വോട്ട് ചെയ്യാൻ ഇതുവരെ സിനിമകളൊന്നുമില്ല.';

  @override
  String get watchPartySuggested => 'വാച്ച് പാർട്ടി വോട്ടിലേക്ക് ചേർത്തു';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വോട്ടുകൾ',
      one: '$count വോട്ട്',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'വാച്ച് പാർട്ടി';

  @override
  String get watchPartyUnavailable => 'ഈ സെർവറിൽ വാച്ച് പാർട്ടി ലഭ്യമല്ല.';

  @override
  String get watchPartyRoomCode => 'റൂം കോഡ്';

  @override
  String get watchPartyStart => 'വാച്ച് പാർട്ടി ആരംഭിക്കുക';

  @override
  String get watchPartyPickTitle =>
      'എല്ലാവരും കാണേണ്ടത് തിരഞ്ഞെടുക്കാൻ ഒരു ടൈറ്റിൽ തുറന്ന് \'ഗ്രൂപ്പിനൊപ്പം കാണുക\' തിരഞ്ഞെടുക്കുക.';

  @override
  String get watchPartyWaitingForHost =>
      'ഹോസ്റ്റ് എന്തെങ്കിലും തിരഞ്ഞെടുക്കുന്നതിനായി കാത്തിരിക്കുന്നു.';

  @override
  String get watchPartyShareCode =>
      'മറ്റുള്ളവർ അവരുടെ വാച്ച് പാർട്ടി സ്ക്രീനിൽ നിന്ന് ഈ കോഡ് ഉപയോഗിച്ച് ചേരുന്നു.';

  @override
  String get watchPartyReconnecting => 'വീണ്ടും ബന്ധിപ്പിക്കുന്നു...';

  @override
  String get watchPartyOffline => 'ഓഫ് ലൈൻ';

  @override
  String get watchPartyStartForEveryone => 'എല്ലാവർക്കുമായി തുടങ്ങുക';

  @override
  String watchPartyResumeAt(String time) {
    return '$time മുതൽ പുനരാരംഭിക്കുക';
  }

  @override
  String get watchPartyStartFromBeginning => 'തുടക്കം മുതൽ ആരംഭിക്കുക';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name നിർത്തിയ ഇടം, ഇവിടെയുള്ളവരിൽ ഏറ്റവും പിന്നിലുള്ള ഭാഗം.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'ഇവിടെയുള്ളവരിൽ ഏറ്റവും കുറച്ച് കണ്ടിട്ടുള്ളയാൾ എത്തിയ ഭാഗം.';

  @override
  String get watchPartyResumeYours =>
      'നിങ്ങൾ നിർത്തിയിടത്തു നിന്ന് തന്നെ. എല്ലാവർക്കും അവിടെ നിന്ന് തുടങ്ങാം.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേർ ഇത് ഇതുവരെ തുടങ്ങിയിട്ടില്ല.',
      one: '$count വ്യക്തി ഇത് ഇതുവരെ തുടങ്ങിയിട്ടില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'ലോബിയിലേക്ക് മടങ്ങുക';

  @override
  String get watchPartyGuestsCanPause =>
      'അതിഥികൾക്ക് പ്ലേ ചെയ്യാനും പോസ് ചെയ്യാനും കഴിയും';

  @override
  String get watchPartyEnd => 'എല്ലാവർക്കുമായി അവസാനിപ്പിക്കുക';

  @override
  String get watchPartyEnded => 'വാച്ച് പാർട്ടി അവസാനിച്ചു.';

  @override
  String get watchPartyStaged => 'വാച്ച് പാർട്ടിക്കായി തിരഞ്ഞെടുത്തു';

  @override
  String watchPartyUpNext(String title) {
    return 'അടുത്തത്: $title';
  }

  @override
  String get watchParties => 'SyncPlay പ്രവർത്തനക്ഷമമാക്കി';

  @override
  String get watchPartyStartWith => 'പാർട്ടികൾ ആരംഭിക്കേണ്ടത്';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'ചാറ്റ്, റിയാക്ഷനുകൾ, വോട്ടിംഗ്. Moonbase ൽ പ്രവർത്തിക്കുന്നു.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin ന്റെ സ്വന്തം സംവിധാനം. മറ്റ് Jellyfin ആപ്പുകളിലെ സുഹൃത്തുക്കൾക്കും ചേരാം.';

  @override
  String get watchPartyServiceNote =>
      'നിങ്ങൾക്ക് രണ്ട് തരത്തിലുള്ള റൂമുകളിലും ചേരാം. നിങ്ങൾ തുടങ്ങുന്നത് ഏത് തരമായിരിക്കണമെന്ന് മാത്രമേ ഇത് തിരഞ്ഞെടുക്കുന്നുള്ളൂ.';

  @override
  String get watchPartyDuringParty => 'പാർട്ടിക്കിടെ';

  @override
  String get watchPartyChatOverlay => 'വീഡിയോയ്ക്ക് മുകളിൽ ചാറ്റ് കാണിക്കുക';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'പുതിയ സന്ദേശങ്ങൾ കുറച്ച് സെക്കൻഡ് കാണിക്കും';

  @override
  String get watchPartyAlerts => 'പാർട്ടി അലേർട്ടുകൾ';

  @override
  String get watchPartyAlertsSubtitle =>
      'ഈ സെർവറിൽ ആരെങ്കിലും ഒരെണ്ണം തുടങ്ങുമ്പോൾ എന്നെ അറിയിക്കുക';

  @override
  String get watchPartyJoinWithCode => 'കോഡ് ഉപയോഗിച്ച് ചേരുക';

  @override
  String get watchPartyOnThisServer => 'ഈ സെർവറിൽ';

  @override
  String watchPartyCountOnServer(int count) {
    return 'ഈ സെർവറിൽ $count എണ്ണം';
  }

  @override
  String get watchPartyRoomsHint =>
      'ചേരാൻ നിങ്ങൾക്ക് ആ ഉള്ളടക്കത്തിലേക്ക് ആക്സസ് ആവശ്യമാണ്. അവസാനത്തെ ആളും പുറത്തുപോകുമ്പോൾ റൂം അടയും.';

  @override
  String get watchPartyRoomsEmpty =>
      'നിങ്ങൾക്ക് കാണാൻ കഴിയുന്ന പാർട്ടികൾ ഇവിടെ കാണാം. ആരുടെയെങ്കിലും കയ്യിൽ നിന്ന് കോഡ് ലഭിച്ചോ? \'കോഡ് ഉപയോഗിച്ച് ചേരുക\' തിരഞ്ഞെടുക്കുക.';

  @override
  String get watchPartyPasteHint =>
      'ക്ഷണ ലിങ്ക് ഇവിടെ പേസ്റ്റ് ചെയ്താലും മതിയാകും. ഫോണിൽ, ഈ ലിങ്ക് Moonfin നേരിട്ട് പാർട്ടിയിലേക്ക് തുറക്കും.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പേർ കാണുന്നു',
      one: '$count ആൾ കാണുന്നു',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name ഒരുക്കുന്ന പാർട്ടി';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'എല്ലാവർക്കും നിയന്ത്രണം';

  @override
  String get watchPartyVotingNow => 'എന്ത് കാണണമെന്ന് വോട്ട് ചെയ്യുന്നു';

  @override
  String get watchPartyNeedsMoonbase =>
      'വാച്ച് പാർട്ടികൾക്ക് ഈ സെർവറിൽ Moonbase ആവശ്യമാണ്';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Moonbase പ്ലഗിൻ ഇൻസ്റ്റാൾ ചെയ്യാൻ സെർവർ നടത്തുന്നവരോട് ആവശ്യപ്പെടുക. Jellyfin-ൽ അതില്ലാതെയും SyncPlay പ്രവർത്തിക്കും.';

  @override
  String get watchPartyWrongPin => 'ആ PIN ശരിയല്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get watchPartyTooManyTries =>
      'വളരെ കൂടുതൽ തവണ ശ്രമിച്ചു. ഒരു മിനിറ്റ് കാത്തിരിക്കുക.';

  @override
  String get watchPartyFull => 'ഈ പാർട്ടി നിറഞ്ഞിരിക്കുന്നു.';

  @override
  String get watchPartyNoSuchCode => 'ആ കോഡുള്ള റൂമൊന്നുമില്ല.';

  @override
  String get watchPartyNoAccess =>
      'അവർ കാണുന്നത് കാണാൻ നിങ്ങൾക്ക് അനുമതിയില്ല.';

  @override
  String get watchPartyRemoved =>
      'ഹോസ്റ്റ് നിങ്ങളെ പാർട്ടിയിൽ നിന്ന് നീക്കം ചെയ്തു.';

  @override
  String get watchPartyYours => 'നിങ്ങളുടെ വാച്ച് പാർട്ടി';

  @override
  String get watchPartyInviteHint =>
      'ഏതെങ്കിലും ചാറ്റിൽ ഇത് പേസ്റ്റ് ചെയ്യുക. \'Moonfin ൽ തുറക്കുക\' ബട്ടണുള്ള ഒരു പേജ് ഈ സെർവറിൽ ഇത് തുറക്കും.';

  @override
  String get watchPartySendInvite => 'ക്ഷണം അയയ്ക്കുക';

  @override
  String get watchPartyScanInvite =>
      'ക്ഷണ ലിങ്ക് ലഭിക്കാൻ നിങ്ങളുടെ ഫോണിൽ സ്കാൻ ചെയ്ത് അവിടെ നിന്ന് അയയ്ക്കുക. അല്ലെങ്കിൽ കോഡ് പങ്കിട്ടാൽ മതി.';

  @override
  String get watchPartyStartsTogether =>
      'എല്ലാവരുടെയും പ്ലെയർ തയ്യാറാകുന്നത് വരെ പരമാവധി 10 സെക്കൻഡ് കാത്തിരിക്കും, തുടർന്ന് 3, 2, 1 എന്ന് കൗണ്ട്ഡൗൺ ചെയ്യും.';

  @override
  String get watchPartyStatusInSync => 'സിങ്കിലാണ്';

  @override
  String get watchPartyStatusCatchingUp => 'ഒപ്പമെത്തുന്നു';

  @override
  String get watchPartyStatusBuffering => 'ബഫറിംഗ്';

  @override
  String get watchPartyStatusNotWatching => 'കാണുന്നില്ല';

  @override
  String get watchPartyStatusReady => 'തയ്യാറാണ്';

  @override
  String get watchPartyStatusJoining => 'ചേരുന്നു';

  @override
  String get watchPartyHost => 'ഹോസ്റ്റ്';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name ന്റെ പ്ലെയറിനായി കാത്തിരിക്കുന്നു';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പ്ലെയറുകൾക്കായി കാത്തിരിക്കുന്നു',
      one: '$count പ്ലെയറിനായി കാത്തിരിക്കുന്നു',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return '$seconds സെക്കൻഡിൽ എന്തായാലും ആരംഭിക്കും';
  }

  @override
  String get watchPartyStartingTogether => 'ഒന്നിച്ച് ആരംഭിക്കുന്നു';

  @override
  String watchPartyToastPaused(String name) {
    return '$name പോസ് ചെയ്തു';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name പുനരാരംഭിച്ചു';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time ലേക്ക് സ്കിപ്പ് ചെയ്തു';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name ചേർന്നു';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name പുറത്തുപോയി';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name $title ലേക്ക് മാറി';
  }

  @override
  String get watchPartyToastYouAreHost => 'ഇപ്പോൾ നിങ്ങളാണ് ഹോസ്റ്റ്';

  @override
  String watchPartyToastNewHost(String name) {
    return 'ഇപ്പോൾ $name ആണ് ഹോസ്റ്റ്';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'ഇനി എല്ലാവർക്കും പ്ലേബാക്ക് നിയന്ത്രിക്കാം';

  @override
  String get watchPartyToastHostControls =>
      'ഇനി ഹോസ്റ്റ് മാത്രമാണ് പ്ലേബാക്ക് നിയന്ത്രിക്കുന്നത്';

  @override
  String get watchPartyOnlyHostControls =>
      'ഹോസ്റ്റിന് മാത്രമേ പ്ലേബാക്ക് നിയന്ത്രിക്കാനാകൂ.';

  @override
  String get watchPartyToastReconnecting =>
      'പാർട്ടിയിലേക്ക് വീണ്ടും കണക്റ്റ് ചെയ്യുന്നു...';

  @override
  String get watchPartyToastReconnected => 'വീണ്ടും പാർട്ടിയിൽ എത്തി';

  @override
  String watchPartyToastEnded(String name) {
    return '$name പാർട്ടി അവസാനിപ്പിച്ചു';
  }

  @override
  String get watchPartyChat => 'ചാറ്റ്';

  @override
  String get watchPartySendToParty => 'പാർട്ടിയിലേക്ക് അയയ്ക്കുക';

  @override
  String get watchPartyBackToClose => 'അടയ്ക്കാൻ തിരികെ അമർത്തുക';

  @override
  String get watchPartyType => 'ടൈപ്പ് ചെയ്യുക';

  @override
  String get watchPartyReplyHaha => 'ഹാഹാ';

  @override
  String get watchPartyReplyNoWay => 'ഒരിക്കലുമില്ല';

  @override
  String get watchPartyReplyPausePlease => 'ദയവായി പോസ് ചെയ്യുക';

  @override
  String get watchPartyReplyBrb => 'ഉടൻ വരാം';

  @override
  String get watchPartyReplyAgain => 'വീണ്ടും!';

  @override
  String get watchPartyReactionLove => 'സ്നേഹം';

  @override
  String get watchPartyReactionHaha => 'ഹാഹാ';

  @override
  String get watchPartyReactionWow => 'വൗ';

  @override
  String get watchPartyReactionSad => 'സങ്കടം';

  @override
  String get watchPartyReactionFire => 'തീപ്പൊരി';

  @override
  String get watchPartyReactionPopcorn => 'പോപ്കോൺ';

  @override
  String get watchPartyMakeHost => 'ഹോസ്റ്റാക്കുക';

  @override
  String get watchPartyEveryoneControls =>
      'എല്ലാവർക്കും പ്ലേബാക്ക് നിയന്ത്രിക്കാം';

  @override
  String get watchPartyEveryoneControlsHint =>
      'ആർക്കും പ്ലേ ചെയ്യാനും പോസ് ചെയ്യാനും സ്കിപ്പ് ചെയ്യാനും കഴിയും';

  @override
  String get watchPartyRoomPin => 'റൂം PIN';

  @override
  String get watchPartyRoomPinHint =>
      'ആരെങ്കിലും ചേരുന്നതിന് മുമ്പ് PIN ചോദിക്കുക';

  @override
  String get watchPartyPinDigits => '4 മുതൽ 8 വരെ അക്കങ്ങൾ';

  @override
  String get watchPartyLeave => 'പുറത്തുകടക്കുക';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'പുറത്തുപോകുക · $name ഹോസ്റ്റ് ചെയ്യും';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name ഒരു വാച്ച് പാർട്ടി ആരംഭിച്ചു';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count പേർ ലോബിയിൽ',
      one: '$title · $count ആൾ ലോബിയിൽ',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'ഹോമിലെ വാച്ച് പാർട്ടികളിൽ ഇത് ആദ്യം കാണാം';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'ഈ ക്ഷണം നിങ്ങൾ ഇതുവരെ ചേർത്തിട്ടില്ലാത്ത ഒരു സെർവറിനുള്ളതാണ് ($address). ചേരാൻ അത് ചേർത്ത് സൈൻ ഇൻ ചെയ്യുക.';
  }

  @override
  String get disk => 'ഡിസ്ക്';

  @override
  String get openInBrowser => 'ബ്രൗസറിൽ തുറക്കുക';

  @override
  String get achievementBadges => 'നേട്ടങ്ങളുടെ ബാഡ്ജുകൾ';

  @override
  String get achievementBadgesSubtitle =>
      'നിങ്ങൾ കാണുന്നവയിലൂടെ നേടുന്ന ബാഡ്ജുകളും റാങ്കുകളും ദൗത്യങ്ങളും';

  @override
  String get achievementsBadges => 'ബാഡ്ജുകൾ';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total ൽ $unlocked ബാഡ്ജുകൾ';
  }

  @override
  String get achievementsUnlockToasts => 'അൺലോക്ക് അറിയിപ്പുകൾ';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'ഒരു ബാഡ്ജ് അൺലോക്ക് ചെയ്യുമ്പോൾ അറിയിപ്പ് കാണിക്കുക';

  @override
  String get achievementsUnlockedNotification => 'നേട്ടം കൈവരിച്ചു';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നേട്ടങ്ങൾ അൺലോക്ക് ചെയ്തു',
      one: '$count നേട്ടം അൺലോക്ക് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count കൂടുതൽ';
  }

  @override
  String get achievementsQuests => 'ദൗത്യങ്ങൾ';

  @override
  String achievementsQuestCount(int count) {
    return '$count എണ്ണം പൂർത്തിയായി';
  }

  @override
  String get achievementsLeaderboard => 'ലീഡർബോർഡ്';

  @override
  String get achievementsLeaderboardSubtitle =>
      'ഈ സെർവറിലെ മറ്റ് ഉപയോക്താക്കളുമായി താരതമ്യം ചെയ്യുമ്പോൾ നിങ്ങളുടെ സ്ഥാനം';

  @override
  String get achievementsRecap => 'റീക്യാപ്';

  @override
  String get achievementsRecapSubtitle => 'നിങ്ങൾ അടുത്തിടെ കണ്ടവ';

  @override
  String get achievementsLibraryCompletion => 'ലൈബ്രറി പൂർത്തീകരണം';

  @override
  String achievementsLibraryCount(int count) {
    return '$count ലൈബ്രറികൾ';
  }

  @override
  String achievementsScore(int score) {
    return '$score പോയിന്റുകൾ';
  }

  @override
  String get achievementsScoreLabel => 'സ്കോർ';

  @override
  String get achievementsTopRank => 'ഉയർന്ന റാങ്കിലെത്തി';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier ലേക്ക് $points പോയിന്റുകൾ';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days ദിവസത്തെ തുടർച്ച';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'മികച്ചത്: $days ദിവസം';
  }

  @override
  String get achievementsShowcase => 'ഷോകേസ്';

  @override
  String get achievementsUnlocked => 'അൺലോക്ക് ചെയ്തവ';

  @override
  String get achievementsLocked => 'ലോക്ക് ചെയ്തവ';

  @override
  String get achievementsNothingHere => 'ഇവിടെ ഇതുവരെ ഒന്നുമില്ല.';

  @override
  String get achievementsHiddenBadge => 'മറച്ചുവെച്ച നേട്ടം';

  @override
  String achievementsUnlockedOn(String date) {
    return 'അൺലോക്ക് ചെയ്തത് $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points പോയിന്റ്';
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
  String get achievementsRerollDaily => 'പ്രതിദിന ദൗത്യങ്ങൾ മാറ്റുക';

  @override
  String get achievementsRerollWeekly => 'പ്രതിവാര ദൗത്യങ്ങൾ മാറ്റുക';

  @override
  String get achievementsRerollOffer => 'ഈ സെറ്റ് മാറ്റി മറ്റൊന്നാക്കുക';

  @override
  String get achievementsRerollSpentDaily =>
      'ഇന്ന് ഉപയോഗിച്ചു, അർദ്ധരാത്രി (UTC) വീണ്ടും ലഭിക്കും';

  @override
  String get achievementsRerollSpentWeekly =>
      'ഈ ആഴ്ച ഉപയോഗിച്ചു, തിങ്കളാഴ്ച (UTC) വീണ്ടും ലഭിക്കും';

  @override
  String get achievementsRerollConfirm => 'ഈ ദൗത്യങ്ങൾ മാറ്റണോ?';

  @override
  String get achievementsRerollConfirmBody =>
      'നിങ്ങൾക്ക് ദിവസവും ഒന്നും ആഴ്ചയിൽ ഒന്നും റീറോൾ ലഭിക്കും, ഇത് അത് ഉപയോഗിക്കും.';

  @override
  String get achievementsRerollFailed => 'ആ ദൗത്യങ്ങൾ പുതുക്കാനായില്ല.';

  @override
  String get achievementsSuggested => 'കാണാൻ നിർദ്ദേശിക്കുന്നവ';

  @override
  String get achievementsNoSuggestions =>
      'ഈ ബാഡ്ജിനായി നിർദ്ദേശിക്കാൻ ഒന്നുമില്ല.';

  @override
  String get achievementsProgressLabel => 'പുരോഗതി';

  @override
  String get achievementsLoadout => 'ലോഡ്ഔട്ട്';

  @override
  String get achievementsLoadoutSubtitle =>
      'ചെലവഴിക്കാനുള്ള സ്കോറും നിങ്ങളുടെ കൈവശമുള്ള ബൂസ്റ്റുകളും';

  @override
  String get achievementsAppearance => 'രൂപഭാവം';

  @override
  String get achievementsAppearanceSubtitle =>
      'നിങ്ങളുടെ പ്രൊഫൈലിലെ അവതാറും ശീർഷകവും';

  @override
  String get achievementsAvatars => 'അവതാറുകൾ';

  @override
  String get achievementsTitles => 'ശീർഷകങ്ങൾ';

  @override
  String get achievementsEquipped => 'ഉപയോഗത്തിലുണ്ട്';

  @override
  String get achievementsOwned => 'സ്വന്തമാക്കിയത്';

  @override
  String achievementsEarnedAt(int score) {
    return 'ആകെ $score സ്കോറിൽ ലഭിക്കും';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'ഈ സെർവറിൽ ഉപയോഗിക്കാൻ അവതാറുകളോ ശീർഷകങ്ങളോ ഇല്ല.';

  @override
  String get achievementsAppearanceFailed => 'പ്രൊഫൈലിന്റെ രൂപം മാറ്റാനായില്ല.';

  @override
  String get achievementsPowerUps => 'പവർ-അപ്പുകൾ';

  @override
  String get achievementsStats => 'സ്ഥിതിവിവരങ്ങൾ';

  @override
  String get achievementsStatsSubtitle =>
      'നിങ്ങളുടെ റെക്കോർഡുകളും സെർവറിന്റെ പ്രകടനവും';

  @override
  String get achievementsStatsWatched => 'കണ്ടവ';

  @override
  String get achievementsStatsBests => 'മികച്ചവ';

  @override
  String get achievementsStatsHabits => 'ശീലങ്ങൾ';

  @override
  String get achievementsStatsVariety => 'വൈവിധ്യം';

  @override
  String get achievementsStatsServer => 'ഈ സെർവർ';

  @override
  String get achievementsStatsClock => 'നിങ്ങൾ കാണുന്ന സമയം';

  @override
  String get achievementsStatItems => 'കണ്ട ഇനങ്ങൾ';

  @override
  String get achievementsStatMovies => 'കണ്ട സിനിമകൾ';

  @override
  String get achievementsStatSeries => 'പൂർത്തിയാക്കിയ പരമ്പരകൾ';

  @override
  String get achievementsStatHours => 'കണ്ട മണിക്കൂറുകൾ';

  @override
  String get achievementsStatDays => 'കണ്ട ദിവസങ്ങൾ';

  @override
  String get achievementsStatRewatches => 'വീണ്ടും കണ്ടത്';

  @override
  String get achievementsStatBestWatchStreak => 'മികച്ച കാണൽ തുടർച്ച';

  @override
  String get achievementsStatBestLoginStreak => 'മികച്ച ലോഗിൻ തുടർച്ച';

  @override
  String get achievementsStatMostEpisodes =>
      'ഒരു ദിവസത്തെ ഏറ്റവും കൂടുതൽ എപ്പിസോഡുകൾ';

  @override
  String get achievementsStatMostMovies =>
      'ഒരു ദിവസത്തെ ഏറ്റവും കൂടുതൽ സിനിമകൾ';

  @override
  String get achievementsStatLongestItem => 'ഏറ്റവും ദൈർഘ്യമേറിയ ഒറ്റ ഇനം';

  @override
  String get achievementsStatBestCombo => 'മികച്ച കോംബോ';

  @override
  String get achievementsStatLateNight => 'രാത്രി വൈകിയുള്ള കാഴ്ചകൾ';

  @override
  String get achievementsStatEarlyMorning => 'പുലർകാല സെഷനുകൾ';

  @override
  String get achievementsStatWeekend => 'വാരാന്ത്യ സെഷനുകൾ';

  @override
  String get achievementsStatDaysSignedIn => 'സൈൻ ഇൻ ചെയ്ത ദിവസങ്ങൾ';

  @override
  String get achievementsStatLibraries => 'സന്ദർശിച്ച ലൈബ്രറികൾ';

  @override
  String get achievementsStatGenres => 'കണ്ട വിഭാഗങ്ങൾ';

  @override
  String get achievementsStatDecades => 'കണ്ട ദശകങ്ങൾ';

  @override
  String get achievementsStatCountries => 'കണ്ട രാജ്യങ്ങൾ';

  @override
  String get achievementsStatLanguages => 'കണ്ട ഭാഷകൾ';

  @override
  String get achievementsStatUsers => 'ഉപയോക്താക്കൾ';

  @override
  String get achievementsStatBadgesUnlocked => 'അൺലോക്ക് ചെയ്ത ബാഡ്ജുകൾ';

  @override
  String get achievementsStatScoreEarned => 'നേടിയ സ്കോർ';

  @override
  String get achievementsStatCommonBadge => 'ഏറ്റവും സാധാരണമായ ബാഡ്ജ്';

  @override
  String get achievementsActivity => 'പ്രവർത്തനം';

  @override
  String get achievementsActivitySubtitle => 'സെർവർ അടുത്തിടെ അൺലോക്ക് ചെയ്തവ';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user \'$badge\' അൺലോക്ക് ചെയ്തു';
  }

  @override
  String get achievementsShop => 'ഷോപ്പ്';

  @override
  String get achievementsShopSubtitle =>
      'കൂടുതൽ ബൂസ്റ്റുകൾക്കായി സ്കോർ ചെലവഴിക്കുക';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'ഇപ്പോൾ വിൽപ്പനയ്ക്ക് ഒന്നുമില്ല.';

  @override
  String get achievementsBuyConfirm => 'ഇത് വാങ്ങണോ?';

  @override
  String get achievementsBuyConfirmBody =>
      'ഇത് നിങ്ങളുടെ സ്കോർ ബാങ്കിൽ നിന്ന് നേരിട്ട് കുറയ്ക്കും.';

  @override
  String get achievementsBuyFailed => 'അത് വാങ്ങാനായില്ല.';

  @override
  String get achievementsScoreBank => 'സ്കോർ ബാങ്ക്';

  @override
  String get achievementsBoost => 'XP ബൂസ്റ്റ്';

  @override
  String get achievementsBoostBody =>
      'ഒരു മണിക്കൂർ നേരത്തേക്ക് സ്കോർ ഇരട്ടിയാക്കും. വീണ്ടും ഉപയോഗിച്ചാൽ സമയം ആദ്യം മുതൽ തുടങ്ങും.';

  @override
  String get achievementsDoubleCredit => 'ഇരട്ടി ക്രെഡിറ്റ്';

  @override
  String get achievementsDoubleCreditBody =>
      'നിങ്ങൾ അടുത്തതായി പൂർത്തിയാക്കുന്നത് ബാഡ്ജുകൾക്ക് ഇരട്ടിയായി കണക്കാക്കും.';

  @override
  String get achievementsStreakFreeze => 'തുടർച്ചാ ഫ്രീസ്';

  @override
  String get achievementsStreakFreezeBody =>
      'മുടങ്ങിയ ഒരു ദിവസം നികത്തും. ഒരെണ്ണം മാത്രമേ സൂക്ഷിക്കാൻ കഴിയൂ.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം കൈവശമുണ്ട്',
      one: '$count എണ്ണം കൈവശമുണ്ട്',
      zero: 'ഒന്നും കൈവശമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'ഇപ്പോൾ പ്രവർത്തിക്കുന്നു';

  @override
  String get achievementsUsePowerUp => 'ഈ പവർ-അപ്പ് ഉപയോഗിക്കണോ?';

  @override
  String get achievementsUsePowerUpBody =>
      'സ്ഥിരീകരിച്ചാലുടൻ ഇത് ചെലവഴിക്കപ്പെടും.';

  @override
  String get achievementsPowerUpFailed => 'ആ പവർ-അപ്പ് ഉപയോഗിക്കാനായില്ല.';

  @override
  String get achievementsHours => 'മണിക്കൂറുകൾ';

  @override
  String get achievementsStreak => 'തുടർച്ച';

  @override
  String get achievementsPeriodWeek => 'ആഴ്ച';

  @override
  String get achievementsPeriodMonth => 'മാസം';

  @override
  String get achievementsPeriodYear => 'വർഷം';

  @override
  String achievementsDaysWatched(int count) {
    return '$count ദിവസം കണ്ടു';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count ബാഡ്ജുകൾ നേടി';
  }

  @override
  String get achievementsTopDirectors => 'കൂടുതൽ കണ്ട സംവിധായകർ';

  @override
  String get achievementsTopActors => 'കൂടുതൽ കണ്ട അഭിനേതാക്കൾ';

  @override
  String get achievementsLoadFailed =>
      'നിങ്ങളുടെ നേട്ടങ്ങൾ ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get friends => 'സുഹൃത്തുക്കൾ';

  @override
  String get friendsSubtitle =>
      'ഈ സെർവറിൽ ആരൊക്കെ ഓൺലൈനിലുണ്ടെന്ന് കാണുകയും അവരുമായി ചാറ്റ് ചെയ്യുകയും ചെയ്യുക';

  @override
  String get friendsShowButton => 'സുഹൃത്തുക്കൾ ബട്ടൺ കാണിക്കുക';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges പ്ലഗിനിൽ നിന്നുള്ള സുഹൃത്തുക്കളും ചാറ്റും';

  @override
  String get friendsMessages => 'സന്ദേശങ്ങൾ';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'വായിക്കാത്ത $count സന്ദേശങ്ങൾ',
      one: 'വായിക്കാത്ത $count സന്ദേശം',
      zero: 'വായിക്കാത്ത സന്ദേശങ്ങളില്ല',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'സൗഹൃദ അഭ്യർത്ഥനകൾ';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം നിങ്ങൾക്കായി കാത്തിരിക്കുന്നു',
      one: '$count എണ്ണം നിങ്ങൾക്കായി കാത്തിരിക്കുന്നു',
      zero: 'കാത്തിരിക്കുന്നവ ഒന്നുമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'സുഹൃത്തുക്കളെ ചേർക്കുക';

  @override
  String get friendsAddSubtitle => 'ഈ സെർവറിൽ ആളുകളെ കണ്ടെത്തുക';

  @override
  String get friendsPrivacy => 'സ്വകാര്യത';

  @override
  String get friendsPrivacySubtitle =>
      'നിങ്ങളുടെ സുഹൃത്തുക്കൾക്ക് കാണാനാകുന്നവ';

  @override
  String get friendsOnline => 'ഓൺലൈൻ';

  @override
  String get friendsOffline => 'ഓഫ്-ലൈൻ';

  @override
  String get friendsNone =>
      'ഇതുവരെ സുഹൃത്തുക്കളില്ല. അവരെ ഇവിടെ കാണാൻ ഈ സെർവറിൽ നിന്നുള്ളവരെ ചേർക്കുക.';

  @override
  String friendsWatching(String title) {
    return '$title കാണുന്നു';
  }

  @override
  String friendsLastWatched(String title) {
    return 'അവസാനം കണ്ടത്: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'അവസാനം കണ്ടത് $time';
  }

  @override
  String get friendsLoadFailed =>
      'ഇത് ലോഡ് ചെയ്യാനായില്ല. നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get friendsActionFailed =>
      'അത് നടന്നില്ല. കുറച്ച് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get friendsIncoming => 'നിങ്ങൾക്കായി കാത്തിരിക്കുന്നവ';

  @override
  String get friendsOutgoing => 'നിങ്ങൾ അയച്ചവ';

  @override
  String get friendsNoRequests => 'സുഹൃത്ത് അഭ്യർത്ഥനകളൊന്നുമില്ല.';

  @override
  String get friendsAccept => 'സ്വീകരിക്കുക';

  @override
  String get friendsDecline => 'നിരസിക്കുക';

  @override
  String get friendsCancelRequest => 'അഭ്യർത്ഥന റദ്ദാക്കുക';

  @override
  String friendsRequestFrom(String name) {
    return '$name സുഹൃത്താകാൻ ആഗ്രഹിക്കുന്നു';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name ന് അയച്ച അഭ്യർത്ഥന പിൻവലിക്കണോ?';
  }

  @override
  String get friendsSearchHint => 'ആളുകളെ തിരയുക';

  @override
  String get friendsNoMatches => 'ആ പേരിൽ ആരെയും കണ്ടെത്തിയില്ല.';

  @override
  String friendsRequestSent(String name) {
    return '$name എന്നയാൾക്ക് അഭ്യർത്ഥന അയച്ചു';
  }

  @override
  String get friendsSendRequest => 'സുഹൃത്തായി ചേർക്കുക';

  @override
  String get friendsSendMessage => 'സന്ദേശം അയയ്ക്കുക';

  @override
  String friendsOpenItem(String title) {
    return '$title തുറക്കുക';
  }

  @override
  String get friendsRemove => 'സുഹൃത്തിനെ നീക്കം ചെയ്യുക';

  @override
  String friendsRemoveBody(String name) {
    return '$name എന്നയാളെ നിങ്ങളുടെ സുഹൃത്തുക്കളിൽ നിന്ന് നീക്കം ചെയ്യണോ? പിന്നീട് വീണ്ടും ചേർക്കാനാകും.';
  }

  @override
  String get friendsBlock => 'ബ്ലോക്ക് ചെയ്യുക';

  @override
  String get friendsUnblock => 'അൺബ്ലോക്ക് ചെയ്യുക';

  @override
  String friendsBlockBody(String name) {
    return '$name നെ ബ്ലോക്ക് ചെയ്യണോ? നിങ്ങൾക്ക് പരസ്പരം നേരിട്ട് സന്ദേശമയക്കാൻ കഴിയില്ല. നിങ്ങൾ ഒരുമിച്ചുള്ള ഗ്രൂപ്പ് ചാറ്റുകൾ തുടർന്നും തുറന്നിരിക്കും.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name നെ അൺബ്ലോക്ക് ചെയ്യണോ?';
  }

  @override
  String get friendsBlocked => 'ബ്ലോക്ക് ചെയ്ത ഉപയോക്താക്കൾ';

  @override
  String friendsProfileHidden(String name) {
    return '$name തന്റെ പ്രൊഫൈൽ സ്വകാര്യമായി സൂക്ഷിച്ചിരിക്കുന്നു.';
  }

  @override
  String get friendsAppearOffline => 'ഓഫ്-ലൈൻ ആയി കാണിക്കുക';

  @override
  String get friendsAppearOfflineSubtitle =>
      'സുഹൃത്തുക്കൾ നിങ്ങളെ എപ്പോഴും ഓഫ്-ലൈനായി കാണും';

  @override
  String get friendsHideNowPlaying => 'ഞാൻ കാണുന്നത് മറയ്ക്കുക';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'നിങ്ങൾ ഓൺലൈനാണെന്ന് സുഹൃത്തുക്കൾക്ക് കാണാം, പക്ഷേ എന്താണ് പ്ലേ ചെയ്യുന്നതെന്ന് കാണില്ല';

  @override
  String get friendsHideLastWatched => 'ഞാൻ അവസാനം കണ്ടത് മറയ്ക്കുക';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'ഓഫ്-ലൈനായിരിക്കുമ്പോൾ നിങ്ങൾ അവസാനം കണ്ടത് സുഹൃത്തുക്കൾക്ക് കാണാനാകില്ല';

  @override
  String get friendsMessageNotifications => 'സന്ദേശ അറിയിപ്പുകൾ';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'ഒരു സുഹൃത്ത് സന്ദേശം അയയ്ക്കുമ്പോൾ ബാനർ കാണിക്കുക';

  @override
  String get friendsMuteDuringPlayback => 'പ്ലേബാക്കിനിടെ നിശ്ശബ്ദമാക്കുക';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'വീഡിയോയോ ഗെയിമോ പ്ലേ ചെയ്യുമ്പോൾ സന്ദേശ ബാനറുകൾ ഉണ്ടാകില്ല';

  @override
  String get friendsSaveFailed => 'നിങ്ങളുടെ ക്രമീകരണങ്ങൾ സംരക്ഷിക്കാനായില്ല.';

  @override
  String get chatNew => 'പുതിയ സന്ദേശം';

  @override
  String get chatNewSubtitle => 'സുഹൃത്തുമായി ചാറ്റ് ആരംഭിക്കുക';

  @override
  String get chatNewGroup => 'പുതിയ ഗ്രൂപ്പ്';

  @override
  String get chatNewGroupSubtitle =>
      'ഒരേസമയം ഒന്നിലധികം സുഹൃത്തുക്കളുമായി ചാറ്റ് ചെയ്യുക';

  @override
  String get chatNone => 'ഇതുവരെ സന്ദേശങ്ങളില്ല.';

  @override
  String get chatYou => 'നിങ്ങൾ';

  @override
  String chatYouSaid(String text) {
    return 'നിങ്ങൾ: $text';
  }

  @override
  String get chatPhoto => 'ഫോട്ടോ';

  @override
  String get chatEmoji => 'ഇമോജി';

  @override
  String get chatEmojiSearch => 'ഇമോജി തിരയുക';

  @override
  String get chatNoRecentEmoji => 'അടുത്തിടെ ഉപയോഗിച്ച ഇമോജികളില്ല';

  @override
  String get chatViewPhoto => 'ഫോട്ടോ കാണുക';

  @override
  String get chatHint => 'ഒരു സന്ദേശം എഴുതുക';

  @override
  String get chatAttach => 'ഫോട്ടോ അയയ്ക്കുക';

  @override
  String get chatEdited => 'എഡിറ്റ് ചെയ്തു';

  @override
  String get chatSeen => 'കണ്ടു';

  @override
  String get chatSent => 'അയച്ചു';

  @override
  String get chatEditing => 'സന്ദേശം തിരുത്തുന്നു';

  @override
  String get chatMessageOptions => 'സന്ദേശ ഓപ്ഷനുകൾ';

  @override
  String get chatDeleteBody => 'എല്ലാവർക്കുമായി ഈ സന്ദേശം ഇല്ലാതാക്കണോ?';

  @override
  String get chatClear => 'സംഭാഷണം മായ്ക്കുക';

  @override
  String get chatClearBody =>
      'ഈ ചാറ്റിലെ എല്ലാവർക്കുമായി എല്ലാ സന്ദേശങ്ങളും ഇല്ലാതാക്കണോ?';

  @override
  String get chatGroupInfo => 'ഗ്രൂപ്പ് വിവരങ്ങൾ';

  @override
  String get chatGroupName => 'ഗ്രൂപ്പിൻ്റെ പേര്';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അംഗങ്ങൾ',
      one: '$count അംഗം',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'ഉടമ';

  @override
  String get chatAdmin => 'അഡ്മിൻ';

  @override
  String get chatMakeAdmin => 'അഡ്മിനാക്കുക';

  @override
  String get chatRemoveAdmin => 'അഡ്മിൻ പദവി നീക്കം ചെയ്യുക';

  @override
  String get chatRemoveMember => 'ഗ്രൂപ്പിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String get chatAddMember => 'ആളുകളെ ചേർക്കുക';

  @override
  String get chatNobodyToAdd => 'ചേർക്കാൻ ഇനി ആരും ബാക്കിയില്ല.';

  @override
  String get chatLeave => 'ഗ്രൂപ്പ് വിടുക';

  @override
  String get chatLeaveBody =>
      'ഈ ഗ്രൂപ്പിൽ നിന്ന് പുറത്തുകടക്കണോ? വീണ്ടും ചേരണമെങ്കിൽ മറ്റാരെങ്കിലും നിങ്ങളെ ചേർക്കേണ്ടി വരും.';

  @override
  String get chatCreate => 'ഗ്രൂപ്പ് സൃഷ്ടിക്കുക';

  @override
  String get chatPickMembers =>
      'കുറഞ്ഞത് രണ്ട് സുഹൃത്തുക്കളെയെങ്കിലും തിരഞ്ഞെടുക്കുക';

  @override
  String chatNewMessageFrom(String name) {
    return '$name അയച്ച പുതിയ സന്ദേശം';
  }

  @override
  String get chatImageTooLarge => 'ആ ചിത്രത്തിന് 8 MB യിലധികം വലുപ്പമുണ്ട്.';

  @override
  String get chatImageUnsupported =>
      'PNG, JPEG, GIF, WebP ചിത്രങ്ങൾ മാത്രമേ അയയ്ക്കാൻ കഴിയൂ.';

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
  String get analyticsLibraryShare => 'ഓരോ ലൈബ്രറിയിലെയും ഇനങ്ങളുടെ വിഹിതം';

  @override
  String get analyticsTopRating => 'ഏറ്റവും സാധാരണമായ റേറ്റിംഗ്';

  @override
  String get analyticsTypicalRuntime => 'സാധാരണ ദൈർഘ്യം';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ഇനങ്ങൾ';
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
  String get audiobookFullTimeline => 'പൂർണ്ണ ടൈംലൈൻ';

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
    return 'ചേർത്ത തീയതി: $date';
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
    return 'ഓഡിയോ കോഡെക്കിന് ($codec) നേരിട്ടുള്ള പിന്തുണയില്ല.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'സൂചന: നിങ്ങളുടെ ഓഡിയോ റിസീവറോ സൗണ്ട്ബാറോ $codec പിന്തുണയ്ക്കുന്നുണ്ടെങ്കിൽ, ഓഡിയോ ക്രമീകരണങ്ങളിൽ ഓഡിയോ പാസ്-ത്രൂ ഓൺ ചെയ്യുക.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ഓഡിയോ ചാനലുകളുടെ എണ്ണം (${channels}ch) പ്ലെയറിന്റെ പരിധി കവിയുന്നു.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'സൂചന: ഓഡിയോ ക്രമീകരണങ്ങളിൽ \'പരമാവധി ഓഡിയോ ചാനലുകൾ\' അല്ലെങ്കിൽ മൾട്ടിചാനൽ ഡൗൺമിക്സിംഗ് ക്രമീകരിക്കുക.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ഡയറക്റ്റ് പ്ലേ ഓഫ് ആയതിനാൽ ASS/SSA സബ്ടൈറ്റിലുകൾക്ക് ട്രാൻസ്കോഡിംഗ് ആവശ്യമാണ്.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'സൂചന: ട്രാൻസ്കോഡ് ചെയ്യാതെ നേരിട്ട് പ്ലേ ചെയ്യാൻ പ്ലേബാക്ക് ക്രമീകരണങ്ങളിൽ \'ASS/SSA ഡയറക്റ്റ് പ്ലേ\' ഓൺ ചെയ്യുക.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'ഡയറക്റ്റ് പ്ലേ ഓഫ് ചെയ്തിരിക്കുന്നതിനാൽ PGS സബ്ടൈറ്റിലുകൾക്ക് ട്രാൻസ്കോഡിംഗ് ആവശ്യമാണ്.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'സൂചന: ട്രാൻസ്കോഡ് ചെയ്യാതെ നേരിട്ട് പ്ലേ ചെയ്യാൻ പ്ലേബാക്ക് ക്രമീകരണങ്ങളിൽ \'PGS ഡയറക്റ്റ് പ്ലേ\' ഓൺ ചെയ്യുക.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'സബ്ടൈറ്റിൽ ഫോർമാറ്റ് ($codec) നേരിട്ട് പിന്തുണയ്ക്കുന്നില്ല; ഇത് വീഡിയോയിൽ ഉൾപ്പെടുത്തേണ്ടിവരും.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ഫയലിന്റെ ബിറ്റ് റേറ്റ് ($fileBitrate) സജ്ജീകരിച്ച സ്ട്രീമിംഗ് പരിധിയെക്കാൾ ($maxBitrate) കൂടുതലാണ്.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ഫയലിന്റെ ബിറ്റ് റേറ്റ് ($fileBitrate) സെർവറിൽ സജ്ജമാക്കിയിട്ടുള്ള സ്ട്രീമിംഗ് പരിധിയേക്കാൾ ($maxBitrate) കൂടുതലാണ്.';
  }

  @override
  String get transcodeBitrateHint =>
      'സൂചന: ഡയറക്റ്റ് സ്ട്രീമിംഗ് അനുവദിക്കാൻ പ്ലേബാക്ക് ക്രമീകരണങ്ങളിൽ \'പരമാവധി സ്ട്രീമിംഗ് ബിറ്റ് റേറ്റ്\' വർദ്ധിപ്പിക്കുക.';

  @override
  String get transcodeResolutionHint =>
      'സൂചന: ഡയറക്റ്റ് സ്ട്രീമിംഗ് അനുവദിക്കാൻ പ്ലേബാക്ക് ക്രമീകരണങ്ങളിൽ \'പരമാവധി റെസല്യൂഷൻ\' വർദ്ധിപ്പിക്കുക.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'ഈ ഡിസ്പ്ലേ വീഡിയോ ഡൈനാമിക് റേഞ്ച് (ഉദാ. Dolby Vision / HDR) പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 എൻഹാൻസ്മെന്റ് ലെയർ ഡയറക്റ്റ് പ്ലേ ഓഫ് ചെയ്തിരിക്കുകയാണ്.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'സൂചന: നിങ്ങളുടെ ഡിസ്പ്ലേ ഇത് പിന്തുണയ്ക്കുന്നുണ്ടെങ്കിൽ പ്ലേബാക്ക് ക്രമീകരണങ്ങളിൽ \'Dolby Vision Profile 7 ഡയറക്റ്റ് പ്ലേ\' ഓൺ ചെയ്യുക.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'ഉപയോക്തൃ ക്രമീകരണങ്ങൾ അനുസരിച്ച് Dolby Vision ഫോൾബാക്കിനായി ട്രാൻസ്കോഡിംഗ് തിരഞ്ഞെടുത്തിരിക്കുന്നു.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'സൂചന: ട്രാൻസ്കോഡിംഗ് ഒഴിവാക്കാൻ പ്ലേബാക്ക് ക്രമീകരണങ്ങളിൽ \'Dolby Vision ഫോൾബാക്ക്\' എന്നത് \'HDR10 ആയി പ്ലേ ചെയ്യുക\' എന്നതിലേക്ക് മാറ്റുക.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'കണക്റ്റ് ചെയ്ത ഡിസ്പ്ലേ HDR അല്ലെങ്കിൽ Dolby Vision പിന്തുണ റിപ്പോർട്ട് ചെയ്യുന്നില്ല.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Dolby Vision ഫോൾബാക്കിന് ആവശ്യമായ HDR10 പിന്തുണ കണക്റ്റ് ചെയ്ത ഡിസ്പ്ലേയ്ക്കില്ല.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ഓഡിയോ സാമ്പിൾ റേറ്റിന് പിന്തുണയില്ല.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ഓഡിയോ ബിറ്റ് ഡെപ്തിന് പിന്തുണയില്ല.';

  @override
  String get transcodeRefFramesNotSupported =>
      'വീഡിയോ റഫറൻസ് ഫ്രെയിമുകൾ പ്ലെയറിന്റെ പരിധി കവിയുന്നു.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'അനാമോർഫിക് വീഡിയോയ്ക്ക് പിന്തുണയില്ല.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'ഇന്റർലേസ്ഡ് വീഡിയോ പിന്തുണയ്ക്കുന്നില്ല.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'ദ്വിതീയ ഓഡിയോ സ്ട്രീമിന് ട്രാൻസ്കോഡിംഗ് ആവശ്യമാണ്.';

  @override
  String get transcodeDirectPlayError =>
      'ഈ മീഡിയ ഫോർമാറ്റിന് ഡയറക്റ്റ് പ്ലേ പിന്തുണയില്ല.';

  @override
  String get sortServerOrder => 'സെർവർ ക്രമം';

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
    return 'അടുക്കുക: $option';
  }

  @override
  String get playlistSortOptions => 'പ്ലേലിസ്റ്റ് അടുക്കൽ ഓപ്ഷനുകൾ';

  @override
  String playlistSortPill(String sort) {
    return 'അടുക്കുക: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'ഫിൽട്ടർ: $filter';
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
  String get addToWatchlist => 'കാണാനുള്ള പട്ടികയിൽ ചേർക്കുക';

  @override
  String get removeFromWatchlist => 'കാണാനുള്ള പട്ടികയിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String get watchlistUpdateFailed =>
      'കാണാനുള്ള പട്ടിക അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String get adminSearchParameters => 'തിരയൽ മാനദണ്ഡങ്ങൾ';

  @override
  String get adminCurrentMetadata => 'നിലവിലെ മെറ്റാഡാറ്റ';

  @override
  String get adminLabelYear => 'വർഷം';

  @override
  String get adminReplaceImages => 'നിലവിലുള്ള ചിത്രങ്ങൾ മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get adminBackToSearch => 'തിരയൽ മാനദണ്ഡങ്ങളിലേക്ക് മടങ്ങുക';

  @override
  String get grouping => 'ഗ്രൂപ്പിംഗ്';

  @override
  String get groupByType => 'തരം അനുസരിച്ച് ഗ്രൂപ്പ് ചെയ്യുക';

  @override
  String get playlistTypes => 'പ്ലേലിസ്റ്റ് തരങ്ങൾ';

  @override
  String get playlistTypeVideo => 'വീഡിയോ';

  @override
  String get playlistTypeMusicVideo => 'മ്യൂസിക് വീഡിയോ';

  @override
  String get playlistTypeAudio => 'ഓഡിയോ (സംഗീതം)';

  @override
  String get playlistTypeAudiobook => 'ഓഡിയോബുക്ക്';

  @override
  String get playlistTypeBook => 'പുസ്തകം';

  @override
  String get playlistTypePhoto => 'ഫോട്ടോ';

  @override
  String get playlistTypeMixed => 'സമ്മിശ്രം';

  @override
  String get videoPlaylistsSection => 'വീഡിയോ പ്ലേലിസ്റ്റുകൾ';

  @override
  String get musicVideoPlaylistsSection => 'മ്യൂസിക് വീഡിയോ പ്ലേലിസ്റ്റുകൾ';

  @override
  String get audioPlaylistsSection => 'ഓഡിയോ പ്ലേലിസ്റ്റുകൾ';

  @override
  String get audiobookPlaylistsSection => 'ഓഡിയോബുക്ക് പ്ലേലിസ്റ്റുകൾ';

  @override
  String get bookPlaylistsSection => 'പുസ്തക പ്ലേലിസ്റ്റുകൾ';

  @override
  String get photoPlaylistsSection => 'ഫോട്ടോ പ്ലേലിസ്റ്റുകൾ';

  @override
  String get mixedPlaylistsSection => 'മിക്സഡ് പ്ലേലിസ്റ്റുകൾ';

  @override
  String get currentTime => 'നിലവിലെ സമയം';

  @override
  String get playbackTimeDisplay => 'പ്രോഗ്രസ് ബാർ സമയം';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'പ്ലേബാക്ക് പ്രോഗ്രസ് ബാറിനു ചുറ്റും കാണിക്കേണ്ട സമയ ലേബലുകൾ തിരഞ്ഞെടുക്കുക.';

  @override
  String get playbackTimeTotal => 'ആകെ ദൈർഘ്യം';

  @override
  String get playbackTimeRemaining => 'ബാക്കി സമയം';

  @override
  String get playbackTimeEndsAt => 'അവസാനിക്കുന്ന സമയം';

  @override
  String get playbackTimeElapsed => 'കഴിഞ്ഞ സമയം';

  @override
  String get playbackTimeVideoSection => 'വീഡിയോ പ്ലെയർ';

  @override
  String get playbackTimeMusicSection => 'മ്യൂസിക് പ്ലെയർ';

  @override
  String get playbackTimeSlotDescription =>
      'ഇവിടെ എന്താണ് കാണിക്കേണ്ടതെന്ന് തിരഞ്ഞെടുക്കുക, അല്ലെങ്കിൽ മറയ്ക്കുക.';

  @override
  String get playbackTimeAboveBarLeft => 'ബാറിന് മുകളിൽ, ഇടതുവശത്ത്';

  @override
  String get playbackTimeAboveBarCenter => 'ബാറിന് മുകളിൽ, മധ്യത്തിൽ';

  @override
  String get playbackTimeAboveBarRight => 'ബാറിന് മുകളിൽ, വലതുവശത്ത്';

  @override
  String get playbackTimeBelowBarLeft => 'ബാറിന് താഴെ, ഇടതുവശത്ത്';

  @override
  String get playbackTimeBelowBarCenter => 'ബാറിന് താഴെ, മധ്യത്തിൽ';

  @override
  String get playbackTimeBelowBarRight => 'ബാറിന് താഴെ, വലതുവശത്ത്';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'മ്യൂസിക് പ്രോഗ്രസ് ബാറിന്റെ വലതുവശത്ത് കാണിക്കേണ്ടത് തിരഞ്ഞെടുക്കുക.';

  @override
  String get groupByTitle => 'ഗ്രൂപ്പ് ചെയ്യുക';

  @override
  String get groupByDecade => 'ദശാബ്ദം (വർഷം)';

  @override
  String get groupByParentalRating => 'രക്ഷാകർതൃ റേറ്റിംഗ്';

  @override
  String get groupByStudio => 'സ്റ്റുഡിയോ';

  @override
  String get showAlphabeticalFilters => 'അക്ഷരമാല കാണിക്കുക';

  @override
  String get libraryFolderView => 'ഫോൾഡർ കാഴ്ച';

  @override
  String get personalRatingStyle => 'വ്യക്തിഗത റേറ്റിംഗ് ശൈലി';

  @override
  String get personalRatingThumbs => 'ലൈക്ക് / ഡിസ്ലൈക്ക്';

  @override
  String get personalRatingStars => '5 നക്ഷത്രങ്ങൾ';

  @override
  String get personalRatingNumeric => '10-ൽ ഉള്ള സംഖ്യാ സ്കോർ';

  @override
  String get personalRatingIntervals => 'റേറ്റിംഗ് ഇടവേളകൾ';

  @override
  String get personalRatingIntervalWhole => 'പൂർണ്ണം (1)';

  @override
  String get personalRatingIntervalHalf => 'പകുതി (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'കാൽഭാഗം (0.25)';

  @override
  String get rate => 'റേറ്റ് ചെയ്യുക';

  @override
  String get like => 'ലൈക്ക്';

  @override
  String get dislike => 'ഇഷ്ടമല്ല';

  @override
  String get personalRatingClear => 'റേറ്റിംഗ് മായ്ക്കുക';

  @override
  String get personalRatingRated => 'റേറ്റ് ചെയ്തു';

  @override
  String get personalRatingMine => 'എന്റെ റേറ്റിംഗ്';

  @override
  String get personalRatingSaveFailed => 'റേറ്റിംഗ് സംരക്ഷിക്കാനായില്ല';

  @override
  String get increase => 'കൂട്ടുക';

  @override
  String get decrease => 'കുറയ്ക്കുക';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'കണ്ടുകൊണ്ടിരിക്കുന്നവ';

  @override
  String get filterUnreleased => 'റിലീസായിട്ടില്ല';

  @override
  String get filterTrailers => 'ട്രെയിലറുകൾ';

  @override
  String get filterExtras => 'എക്സ്ട്രാകൾ';

  @override
  String get filterThemeSongs => 'തീം ഗാനങ്ങൾ';

  @override
  String get filterThemeVideos => 'തീം വീഡിയോകൾ';

  @override
  String get source => 'ഉറവിടം';

  @override
  String get years => 'വർഷങ്ങൾ';

  @override
  String get audioLanguage => 'ഓഡിയോ ഭാഷ';

  @override
  String get subtitleLanguage => 'സബ്ടൈറ്റിൽ ഭാഷ';

  @override
  String get clearFilters => 'ഫിൽട്ടറുകൾ മായ്ക്കുക';

  @override
  String get seerrShortcutsRow => 'Seerr ബ്രൗസ്';

  @override
  String get seerrReleased => 'റിലീസായവ';

  @override
  String get seerrMinRating => 'ഏറ്റവും കുറഞ്ഞ റേറ്റിംഗ്';

  @override
  String get seerrMinVotes => 'ഏറ്റവും കുറഞ്ഞ വോട്ടുകൾ';

  @override
  String get seerrOriginalLanguage => 'യഥാർത്ഥ ഭാഷ';

  @override
  String get seerrRuntime => 'പ്രവർത്തനസമയം';

  @override
  String get seerrStatusReturning => 'തിരികെയെത്തുന്നു';

  @override
  String get seerrStatusPlanned => 'ആസൂത്രണം ചെയ്തത്';

  @override
  String get seerrStatusInProduction => 'നിർമ്മാണത്തിൽ';

  @override
  String get seerrStatusCanceled => 'റദ്ദാക്കി';

  @override
  String get seerrStatusPilot => 'പൈലറ്റ്';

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
  String get subtitleHdrSeparate => 'പ്രത്യേക HDR ശൈലി';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'SDR നെ അപേക്ഷിച്ച് HDR ൽ വെള്ള നിറത്തിന് തിളക്കം വളരെ കൂടുതലാണ്, അതിനാൽ ഇവിടെ കുറച്ച് മങ്ങിയ ശൈലി ഉപയോഗിക്കുന്നത് കണ്ണ് മഞ്ഞളിക്കുന്നത് ഒഴിവാക്കും';

  @override
  String get subtitleBold => 'ബോൾഡ് ടെക്സ്റ്റ്';

  @override
  String get subtitleStrokeWidth => 'ടെക്സ്റ്റ് സ്ട്രോക്ക് വീതി';

  @override
  String get subtitleFont => 'ഫോണ്ട്';

  @override
  String get subtitleFontDescription =>
      'ഫോണ്ടുകൾ ആദ്യമായി തിരഞ്ഞെടുക്കുമ്പോൾ അവ Google Fonts-ൽ നിന്ന് ഡൗൺലോഡ് ചെയ്യും';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font ഡൗൺലോഡ് ചെയ്യാനായില്ല';
  }

  @override
  String get subtitleShadow => 'ടെക്സ്റ്റ് നിഴൽ';

  @override
  String get subtitleShadowIntensity => 'നിഴലിന്റെ തീവ്രത';

  @override
  String get subtitleShadowOffset => 'നിഴലിന്റെ അകലം';

  @override
  String get subtitleShadowBlur => 'നിഴലിന്റെ മങ്ങൽ';

  @override
  String get scrollSensitivity => 'സ്ക്രോൾ സെൻസിറ്റിവിറ്റി';

  @override
  String get scrollSensitivitySubtitle =>
      'മൗസ് വീൽ ഒരു തവണ തിരിക്കുമ്പോൾ എത്ര ദൂരം സ്ക്രോൾ ചെയ്യണം';

  @override
  String get mediaDetailsAndSpoilers => 'മീഡിയ വിശദാംശങ്ങളും സ്പോയിലറുകളും';

  @override
  String get openTrailersExternally => 'ബാഹ്യ ആപ്പിൽ ട്രെയിലറുകൾ തുറക്കുക';

  @override
  String get openTrailersExternallySubtitle =>
      'ബിൽറ്റ്-ഇൻ പ്ലെയറിന് പകരം YouTube ആപ്പിലോ ബ്രൗസറിലോ ട്രെയിലറുകൾ തുറക്കും';

  @override
  String get hideDetailsMediaDescription => 'മീഡിയ വിവരണം മറയ്ക്കുക';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'സിനിമയുടെയോ എപ്പിസോഡിന്റെയോ വിവരണം മറയ്ക്കുക.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'മീഡിയ വിവരണം കാണിക്കുക/മറയ്ക്കുക';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'വിവിധ വിശദാംശ പേജുകളിൽ നിന്ന് മീഡിയ വിവരണങ്ങൾ മറയ്ക്കുക.';

  @override
  String get mediaDescriptionVisibilityTitle => 'മീഡിയ വിവരണ ദൃശ്യത';

  @override
  String get hideMediaDescriptionMovie => 'സിനിമ പേജുകൾ';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'സിനിമ വിശദാംശ പേജുകളിൽ വിവരണങ്ങൾ മറയ്ക്കുക';

  @override
  String get hideMediaDescriptionShow => 'പരമ്പര പേജുകൾ';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'TV പരമ്പര വിശദാംശ പേജുകളിൽ വിവരണങ്ങൾ മറയ്ക്കുക';

  @override
  String get hideMediaDescriptionSeason => 'സീസൺ പേജുകൾ';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'സീസൺ വിശദാംശ പേജുകളിൽ വിവരണങ്ങൾ മറയ്ക്കുക';

  @override
  String get hideMediaDescriptionEpisode => 'എപ്പിസോഡ് പേജുകൾ';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'എപ്പിസോഡ് വിശദാംശ പേജുകളിലും സീസൺ എപ്പിസോഡ് പട്ടികകളിലും പ്ലെയർ ഡ്രോയറിലും വിവരണങ്ങൾ മറയ്ക്കുക';

  @override
  String get hideMediaDescriptionBoxSet => 'ശേഖര പേജുകൾ';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'ശേഖരങ്ങളുടെയും ബോക്സ് സെറ്റുകളുടെയും പേജുകളിൽ വിവരണങ്ങൾ മറയ്ക്കുക';

  @override
  String get detailUseSeriesThumbnails => 'പരമ്പര ലഘുചിത്രങ്ങൾ ഉപയോഗിക്കുക';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'ക്ലാസിക് വിശദാംശ പേജിലെ എല്ലാ ലഘുചിത്രങ്ങളും പരമ്പരയുടെ ലഘുചിത്രമാക്കി മാറ്റുക';

  @override
  String get minimalistEpisodeDetails => 'മിനിമലിസ്റ്റ് എപ്പിസോഡ് വിവരങ്ങൾ';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'മിനിമലിസ്റ്റ് ശൈലിയിലെ എപ്പിസോഡ് കാർഡുകളിൽ ഓരോ എപ്പിസോഡിന്റെയും വിവരണവും ദൈർഘ്യവും പുരോഗതിയും കാണിക്കുക.';

  @override
  String get hideHomeMediaDescription => 'മീഡിയ വിവരണം മറയ്ക്കുക';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'സിനിമയുടെയോ എപ്പിസോഡിന്റെയോ വിവരണം മറയ്ക്കുക.';

  @override
  String get hideHomeWatchProgress => 'കാഴ്ചാ പുരോഗതി മറയ്ക്കുക';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'കാണാൻ തുടങ്ങിയ പോസ്റ്ററുകളിലെ പുരോഗതി ബാർ മറയ്ക്കുക.';

  @override
  String get hideHomeUnwatchedCount => 'കാണാത്തവയുടെ എണ്ണം മറയ്ക്കുക';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'ഇനി കാണാനുള്ള എപ്പിസോഡുകളുടെ എണ്ണം കാണിക്കുന്ന ബാഡ്ജ് മറയ്ക്കുക.';

  @override
  String get continueWatchingAndNextUpHeader => 'കാണുന്നത് തുടരുക, അടുത്തത്';

  @override
  String get setupSkip => 'സജ്ജീകരണം ഒഴിവാക്കുക';

  @override
  String get setupNavbarQuestion => 'നാവിഗേഷൻ ബാർ എവിടെ ആയിരിക്കണം?';

  @override
  String get setupMediaBarQuestion =>
      'നിങ്ങളുടെ ഹോം സ്ക്രീനിന്റെ മുകൾഭാഗം എങ്ങനെ കാണപ്പെടണം?';

  @override
  String get setupHomeRowsQuestion => 'നിങ്ങളുടെ വരികൾ എങ്ങനെ കാണപ്പെടണം?';

  @override
  String get setupDetailQuestion =>
      'ഒരു സിനിമയോ പരമ്പരയോ തുറക്കുമ്പോൾ എങ്ങനെ കാണപ്പെടണം?';

  @override
  String get setupTourQuestion =>
      'എല്ലാം സജ്ജമായി. ഇവിടെ മറ്റെന്തൊക്കെ ഉണ്ടെന്ന് നോക്കാം.';

  @override
  String get setupPlaybackLanguages => 'പ്ലേബാക്ക് ഭാഷകൾ';

  @override
  String get setupOptional => 'ഓപ്ഷണൽ';

  @override
  String get setupStyleClassic => 'ക്ലാസിക്';

  @override
  String get setupStyleModern => 'മോഡേൺ';

  @override
  String get setupRowsClassicHint =>
      'ഒതുക്കമുള്ളത്. ഒരേ സമയം കൂടുതൽ വരികൾ സ്ക്രീനിൽ കാണാം.';

  @override
  String get setupRowsModernHint => 'താഴെ തലക്കെട്ടുകളുള്ള വലിയ കാർഡുകൾ.';

  @override
  String get setupRowsCarouselHint =>
      'താഴെ വലിയൊരു വിശദാംശ പാനലോടുകൂടിയ പോസ്റ്ററുകൾ.';

  @override
  String get setupDetailClassicHint =>
      'എല്ലാം മധ്യഭാഗത്ത് ഒന്നിനു താഴെ ഒന്നായി.';

  @override
  String get setupDetailModernHint =>
      'സിനിമാറ്റിക് ശൈലി, അഭിനേതാക്കൾക്കും അധിക ഉള്ളടക്കത്തിനും പ്രത്യേക ടാബുകളോടെ.';

  @override
  String get setupStyleSpotlight => 'സ്പോട്ട്ലൈറ്റ്';

  @override
  String get setupDetailSpotlightHint =>
      'പ്രധാന ചിത്രത്തിന് മുൻഗണന, അഭിനേതാക്കൾക്കും എക്സ്ട്രാകൾക്കുമായി പോപ്പ്-അപ്പ് കാർഡുകൾ.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'ടാബുകൾക്ക് പകരം വിഭാഗങ്ങൾ ഒന്നിന് താഴെ ഒന്നായി അടുക്കിയ ഫുൾ സ്ക്രീൻ ശൈലി.';

  @override
  String get setupStyleMinimalist => 'മിനിമലിസ്റ്റ്';

  @override
  String get setupDetailMinimalistHint =>
      'ആർട്ട് വർക്ക്, ഒരു പ്ലേ ബട്ടൺ, പിന്നെ എപ്പിസോഡുകളും.';

  @override
  String get setupStyleStage => 'സ്റ്റേജ്';

  @override
  String get setupDetailStageHint =>
      'പോസ്റ്റർ മുൻപിൽ, അതിന് താഴെ പ്ലേ ബട്ടണും വശത്ത് വിവരങ്ങളും.';

  @override
  String get setupStylePremiere => 'പ്രീമിയർ';

  @override
  String get setupDetailPremiereHint =>
      'മുഴുവൻ സ്ക്രീൻ പശ്ചാത്തല ചിത്രത്തിന് മുകളിൽ നടുവിലായി പേര്, ബാക്കിയെല്ലാം താഴേക്ക്.';

  @override
  String get setupStyleQuickLook => 'ദ്രുത നോട്ടം';

  @override
  String get setupDetailQuickLookHint =>
      'നിങ്ങൾ ഉണ്ടായിരുന്ന സ്ക്രീനിന് മുകളിൽ പ്ലേ ബട്ടണും അടിസ്ഥാന വിവരങ്ങളും അടങ്ങുന്ന ഒരു പാനൽ; ഒരൊറ്റ അമർത്തലിൽ പൂർണ പേജിലെത്താം.';

  @override
  String get setupStyleFrost => 'ഫ്രോസ്റ്റ്';

  @override
  String get setupDetailFrostHint =>
      'മങ്ങിയ ചിത്രത്തിന് മുകളിൽ ഗ്ലാസ് വിൻഡോയിൽ പേര്, ബട്ടണുകൾക്ക് താഴെ ടാബുകൾ.';

  @override
  String get setupStyleMarquee => 'മാർക്വീ';

  @override
  String get setupDetailMarqueeHint =>
      'ടൈറ്റിലിന് മുകളിൽ പ്രകാശിക്കുന്ന ടാബുകൾ, പ്ലേ ചെയ്യാൻ ഒരു ടിക്കറ്റ്, പേജിന്റെ ഓരോ ഭാഗവും സ്വന്തം ടാബിൽ.';

  @override
  String get marqueeNowShowing => 'ഇപ്പോൾ പ്രദർശിപ്പിക്കുന്നു';

  @override
  String get marqueeDirectorsWriters => 'സംവിധായകരും രചയിതാക്കളും';

  @override
  String get marqueePartOf => 'ഇതിന്റെ ഭാഗം';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'ഈ ഉപകരണത്തിൽ ഡയറക്റ്റ് പ്ലേ';

  @override
  String get marqueeEpisodeDetails => 'എപ്പിസോഡ് വിശദാംശങ്ങൾ';

  @override
  String get marqueeOpenSeason => 'സീസൺ തുറക്കുക';

  @override
  String get marqueeNowReading => 'ഇപ്പോൾ വായിക്കുന്നു';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, പുസ്തകം $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$count ൽ $number-ാം അധ്യായം';
  }

  @override
  String get marqueePerson => 'വ്യക്തി';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ടൈറ്റിലുകളിൽ',
      one: '$count ടൈറ്റിലിൽ',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'ഉടൻ വരുന്നു';

  @override
  String get marqueeNotInLibrary => 'നിങ്ങളുടെ ലൈബ്രറിയിലില്ല';

  @override
  String marqueeRequestedOn(String date) {
    return '$date ന് അഭ്യർത്ഥിച്ചത്';
  }

  @override
  String get marqueeArtist => 'ആർട്ടിസ്റ്റ്';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ',
      one: '$count ഇനം',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സിനിമകൾ',
      one: '$count സിനിമ',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$count ൽ $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count എണ്ണം നിങ്ങളുടെ ലൈബ്രറിയിലുണ്ട്';
  }

  @override
  String get marqueeDirectPlayNo => 'ഈ ഉപകരണത്തിൽ ട്രാൻസ്കോഡ് ചെയ്യുന്നു';

  @override
  String get setupNavbarStyleQuestion => 'താഴത്തെ ബാർ എങ്ങനെയായിരിക്കണം?';

  @override
  String get setupTopNavbarStyleQuestion => 'മുകളിലെ ബാർ എങ്ങനെ കാണപ്പെടണം?';

  @override
  String get setupSidebarStyleQuestion => 'സൈഡ്ബാർ എങ്ങനെ കാണപ്പെടണം?';

  @override
  String get setupNavbarStyleDockHint =>
      'ഓരോ ടാബിനും താഴെ ലേബലുകളുള്ള ഫ്ലോട്ടിംഗ് പിൽ.';

  @override
  String get setupNavbarStyleSplitHint =>
      'തിരയലിന് സ്വന്തമായി ഒരു ബട്ടൺ ഉണ്ടാകും, സ്ക്രോൾ ചെയ്യുമ്പോൾ ബാർ ചെറുതാകും.';

  @override
  String get setupNavbarStyleStripHint =>
      'താഴത്തെ അരികിലൂടെ പൂർണ വീതിയിലുള്ള ബാർ.';

  @override
  String get setupPickALook => 'ഒരു രൂപം തിരഞ്ഞെടുക്കുക';

  @override
  String get setupTourMoreHeader => 'ക്രമീകരണങ്ങളിൽ ഇനിയും കൂടുതലുണ്ട്';

  @override
  String get setupTourBulletRequests => 'Seerr അഭ്യർത്ഥനകൾ';

  @override
  String get setupTourBulletThemes => 'ഇഷ്ടാനുസൃത തീമുകൾ';

  @override
  String get setupTourBulletDownloads => 'ഓഫ്-ലൈൻ ഡൗൺലോഡുകൾ';

  @override
  String get setupTourBulletMore => 'കൂടാതെ ഇനിയും ഏറെ';

  @override
  String setupStepOf(int current, int total) {
    return '$total ൽ $current-ാം ഘട്ടം';
  }

  @override
  String get setupCurrent => 'നിലവിലുള്ളത്';

  @override
  String get setupMoonbaseTitle => 'നിങ്ങളുടെ സെർവറിൽ Moonbase ചേർക്കുക';

  @override
  String get setupMoonbaseHint =>
      'Moonfin കൂടുതൽ സൗകര്യങ്ങളോടെ ഉപയോഗിക്കാനുള്ള സൗജന്യ സെർവർ പ്ലഗിൻ';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase സൗജന്യമാണ്, ഇത് നിങ്ങളുടെ സെർവറിൽ പ്രവർത്തിക്കുന്നു. ഇതിലൂടെ Moonfin-ന് ലഭിക്കുന്നവ:';

  @override
  String get setupMoonbaseAskAdmin =>
      'ഒരു സെർവർ അഡ്മിന് മാത്രമേ ഇത് ഇൻസ്റ്റാൾ ചെയ്യാൻ കഴിയൂ. ഈ ലിങ്ക് അവർക്ക് അയയ്ക്കുക.';

  @override
  String get setupMoonbaseManualSteps =>
      'ഇൻസ്റ്റാൾ ചെയ്യാൻ നിങ്ങളുടെ സെർവറിൽ കുറച്ച് ഘട്ടങ്ങൾ പൂർത്തിയാക്കേണ്ടതുണ്ട്. അവയെല്ലാം ഈ ലിങ്കിലുണ്ട്.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase ഇൻസ്റ്റാൾ ചെയ്യുന്നു...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase ഇൻസ്റ്റാൾ ചെയ്തു. സെർവർ റീസ്റ്റാർട്ട് ചെയ്യുമ്പോൾ ഇത് പ്രവർത്തനക്ഷമമാകും; അതോടെ ഇപ്പോൾ പ്ലേ ചെയ്യുന്നതെല്ലാം നിലയ്ക്കും.';

  @override
  String get setupMoonbaseRestarting =>
      'സെർവർ പുനരാരംഭിക്കുകയാണ്. തിരികെ വരുമ്പോൾ Moonbase ഓണാകും.';

  @override
  String get moonbaseFeatureSync =>
      'നിങ്ങളുടെ ഉപകരണങ്ങളിലുടനീളം സിങ്ക് ചെയ്ത ക്രമീകരണങ്ങൾ';

  @override
  String get moonbaseFeatureRatings => 'അധിക റേറ്റിംഗുകളും TMDB അവലോകനങ്ങളും';

  @override
  String get moonbaseFeatureRows =>
      'നിങ്ങളുടെ പ്രിയപ്പെട്ട പട്ടികകളിൽ നിന്നുള്ള ഇഷ്ടാനുസൃത വരികൾ';

  @override
  String get moonbaseFeatureGames => 'സിങ്ക് ചെയ്ത സേവുകളുള്ള റെട്രോ ഗെയിമുകൾ';

  @override
  String get moonbaseFeatureCalendar => 'വരാനിരിക്കുന്നവയുടെ കലണ്ടർ';

  @override
  String get moonbaseFeatureCollections =>
      'ഓരോ ശേഖരത്തിനും നിങ്ങളുടെ സ്വന്തം ക്രമം';

  @override
  String get moonbaseFeatureMessages =>
      'നിങ്ങളുടെ സെർവർ അഡ്മിനിൽ നിന്നുള്ള സന്ദേശങ്ങൾ';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase ഇൻസ്റ്റാൾ ചെയ്യാനായില്ല. $error';
  }

  @override
  String get setupTvHint =>
      'പ്രിവ്യൂ കാണാൻ മുകളിലേക്കും താഴേക്കും · തിരഞ്ഞെടുക്കാൻ OK · ഒഴിവാക്കാൻ രണ്ടുതവണ Back';

  @override
  String get setupNavbarTopHint => 'സ്ക്രീനിന്റെ മുകളിലായി ടാബുകൾ.';

  @override
  String get setupNavbarLeftHint => 'ഇടതുവശത്ത് ഐക്കണുകളുള്ള നേർത്ത നിര.';

  @override
  String get setupNavbarBottomHint =>
      'നിങ്ങളുടെ തള്ളവിരലിന് എളുപ്പത്തിൽ എത്താവുന്ന വിധം, താഴത്തെ അരികിലുള്ള ടാബുകൾ.';

  @override
  String get setupMediaBarMoonfinHint =>
      'പേരും വിവരങ്ങളും സംഗ്രഹവും മുകളിൽ കാണിക്കുന്ന വലിയ ചിത്രം.';

  @override
  String get setupMediaBarMakdHint =>
      'വലിയ ടൈറ്റിൽ ലോഗോയ്ക്ക് മുൻഗണനയുള്ള വലിയ ചിത്രം.';

  @override
  String get setupMediaBarBookshelfHint =>
      'ഷെൽഫിൽ പുസ്തകങ്ങൾ അടുക്കിവെച്ചതുപോലെ, പ്രധാന ഇനം മുൻപിലേക്ക് തിരിഞ്ഞ നിലയിൽ.';

  @override
  String get setupMediaBarGalleryHint =>
      'പ്രധാന ഇനം വലുതായി തുറന്നുവരും, അടുത്ത ഏതാനും എണ്ണം അതിനരികിൽ നിരന്നിരിക്കും.';

  @override
  String get setupMediaBarBannerHint =>
      'വരികൾക്ക് മുകളിൽ ഉയരം കുറഞ്ഞ ബാനർ; അതിനാൽ കൂടുതൽ വരികൾ സ്ക്രീനിൽ കാണാം.';

  @override
  String get setupMediaBarAyaHint =>
      'ഫ്രെയിം ചെയ്ത പാനലിൽ ആർട്ട് വർക്ക് ആദ്യം, തൊട്ടുതാഴെ നിങ്ങളുടെ നിരകളും.';

  @override
  String get setupMediaBarOffHint =>
      'ഫീച്ചർ ചെയ്ത ഭാഗം ഉണ്ടാകില്ല. ഹോം നേരിട്ട് നിങ്ങളുടെ വരികളിലേക്ക് തുറക്കും.';

  @override
  String get runSetupAgain => 'സെറ്റപ്പ് വീണ്ടും നടത്തുക';

  @override
  String get serverMessages => 'സന്ദേശങ്ങൾ';

  @override
  String get serverMessagesEmpty =>
      'നിങ്ങളുടെ സെർവറിൽ നിന്ന് ഇതുവരെ സന്ദേശങ്ങളൊന്നുമില്ല';

  @override
  String get serverMessagesMarkAllRead => 'എല്ലാം വായിച്ചതായി അടയാളപ്പെടുത്തുക';

  @override
  String get serverMessagesShowButton => 'സന്ദേശങ്ങൾ ബട്ടൺ കാണിക്കുക';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'സെർവർ അഡ്മിൻ അയയ്ക്കുന്ന സന്ദേശങ്ങൾക്കായി മെനുവിൽ ഒരു ബട്ടൺ ചേർക്കുന്നു';

  @override
  String get showBookDiscoverTab => 'പുസ്തക ലൈബ്രറിയിലെ കണ്ടെത്തൽ കാണിക്കുക';

  @override
  String get showBookDiscoverTabDescription =>
      'നിങ്ങളുടെ പുസ്തക, ഓഡിയോബുക്ക് ലൈബ്രറികളിൽ Open Library, LibriVox എന്നിവയിൽ നിന്നുള്ള ശീർഷകങ്ങൾ ബ്രൗസ് ചെയ്യുക';

  @override
  String get bookFoldersAsSeries => 'പുസ്തക ഫോൾഡറുകളെ പരമ്പരകളായി കണക്കാക്കുക';

  @override
  String get bookFoldersAsSeriesDescription =>
      'ഓരോ പുസ്തകത്തിന്റെയും മെറ്റാഡേറ്റയെ ആശ്രയിക്കുന്നതിനു പകരം പുസ്തകങ്ങളുള്ള ഫോൾഡറുകളെ പരമ്പരയായി കണക്കാക്കുക';

  @override
  String get autoDownloadNewEpisodes =>
      'പുതിയ എപ്പിസോഡുകൾ സ്വയമേവ ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get autoDownloadStop => 'സ്വയമേവയുള്ള ഡൗൺലോഡ് നിർത്തുക';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'പുതിയ എപ്പിസോഡുകൾ ഡൗൺലോഡ് ചെയ്യും, കാണാത്തവ ഒരേസമയം $count എണ്ണം വരെ',
      one:
          'പുതിയ എപ്പിസോഡുകൾ ഡൗൺലോഡ് ചെയ്യും, കാണാത്തവ ഒരേസമയം $count എണ്ണം വരെ',
      zero: 'എല്ലാ പുതിയ എപ്പിസോഡുകളും ഡൗൺലോഡ് ചെയ്യും',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'ഓൺ • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'ട്രാൻസ്കോഡ് ചെയ്ത നിലവാരത്തിലുള്ളവ Moonfin തുറന്നിരിക്കുമ്പോൾ മാത്രമേ ഡൗൺലോഡ് ചെയ്യൂ. ഒറിജിനൽ നിലവാരത്തിലുള്ളവ പശ്ചാത്തലത്തിലും ഡൗൺലോഡ് ചെയ്യും.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'തടസ്സം നേരിട്ടാൽ ട്രാൻസ്കോഡ് ചെയ്ത ഡൗൺലോഡുകൾ നിർത്തിയിടത്തുനിന്ന് പുനരാരംഭിക്കാനാകില്ല; അവ ആദ്യം മുതൽ വീണ്ടും തുടങ്ങും. ഒറിജിനൽ നിലവാരത്തിലുള്ളവ പുനരാരംഭിക്കാനാകും.';

  @override
  String get autoDownloadForegroundOnly =>
      'Moonfin തുറന്നിരിക്കുമ്പോൾ മാത്രമേ ഡൗൺലോഡ് ചെയ്യൂ';

  @override
  String get autoDownloadQualityTitle => 'സ്വയമേവയുള്ള ഡൗൺലോഡ് നിലവാരം';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title ന് സ്വയമേവയുള്ള ഡൗൺലോഡ് പ്രവർത്തനക്ഷമമാക്കി';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title ന് സ്വയമേവയുള്ള ഡൗൺലോഡ് നിർത്തി';
  }

  @override
  String get smartDownloadsSection => 'സ്മാർട്ട് ഡൗൺലോഡുകൾ';

  @override
  String get smartDownloadsEnable => 'അടുത്ത എപ്പിസോഡുകൾ ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String get smartDownloadsEnableDescription =>
      'ഏതെങ്കിലും ഉപകരണത്തിൽ ഒരു എപ്പിസോഡ് കണ്ടുതീർക്കുമ്പോൾ, അടുത്ത എപ്പിസോഡുകൾ Moonfin ഡൗൺലോഡ് ചെയ്യും. ഇങ്ങനെ ഡൗൺലോഡ് ചെയ്യുന്നവ കണ്ടുകഴിയുമ്പോൾ ഇല്ലാതാക്കും.';

  @override
  String get smartDownloadsKeepReady =>
      'ഡൗൺലോഡ് ചെയ്ത് സൂക്ഷിക്കേണ്ട എപ്പിസോഡുകൾ';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'അടുത്ത $count എപ്പിസോഡുകൾ ഡൗൺലോഡ് ചെയ്ത് സൂക്ഷിക്കും',
      one: 'അടുത്ത $count എപ്പിസോഡ് ഡൗൺലോഡ് ചെയ്ത് സൂക്ഷിക്കും',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'ഇതിനകം ഡൗൺലോഡ് ചെയ്ത എപ്പിസോഡുകൾ നിങ്ങളുടെ ഉപകരണത്തിൽ തുടരും. പുതിയ എണ്ണം ഇനി വരുന്ന ഡൗൺലോഡുകൾക്കാണ് ബാധകമാവുക.';

  @override
  String get autoDownloadSection => 'സ്വയമേവയുള്ള ഡൗൺലോഡുകൾ';

  @override
  String get autoDownloadEnable =>
      'സ്വയമേവയുള്ള ഡൗൺലോഡുകൾ പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get autoDownloadEnableSubtitle =>
      'നിങ്ങൾ പിന്തുടരുന്ന പരമ്പരകളുടെ പുതിയ എപ്പിസോഡുകൾ ഡൗൺലോഡ് ചെയ്യും. നിലവിലുള്ള എപ്പിസോഡുകൾ നിങ്ങൾക്ക് സ്വയം ഡൗൺലോഡ് ചെയ്യാം.';

  @override
  String get autoDownloadKeepUnwatched => 'കാണാത്ത എപ്പിസോഡുകൾ സൂക്ഷിക്കുക';

  @override
  String get autoDownloadKeepAll => 'എല്ലാം';

  @override
  String get autoDownloadDelete => 'ഡൗൺലോഡ് ചെയ്ത എപ്പിസോഡുകൾ ഇല്ലാതാക്കുക';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'നിങ്ങൾ പിന്തുടരുന്ന പരമ്പരകൾക്കായി ഡൗൺലോഡ് ചെയ്ത എപ്പിസോഡുകൾ കണ്ടുകഴിഞ്ഞാൽ എപ്പോൾ നീക്കം ചെയ്യണം';

  @override
  String get removeWatchedDownloads => 'കണ്ട ഡൗൺലോഡുകൾ നീക്കം ചെയ്യുക';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'നിങ്ങൾ സ്വയം ഡൗൺലോഡ് ചെയ്ത എപ്പിസോഡുകളും സിനിമകളും എപ്പോൾ നീക്കം ചെയ്യണം. ഇത് ഓണാക്കിയ ശേഷം കാണുന്നവ മാത്രമേ നീക്കം ചെയ്യൂ';

  @override
  String get removeWatchedAsk => 'എന്നോട് ചോദിക്കുക';

  @override
  String get deleteFinishedDownloadTitle => 'ഈ ഡൗൺലോഡ് ഇല്ലാതാക്കണോ?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'നിങ്ങൾ $title കണ്ടുതീർത്തു. സ്ഥലം കാലിയാക്കാൻ ഇതിന്റെ ഡൗൺലോഡ് ഇല്ലാതാക്കുക, അല്ലെങ്കിൽ ഇത് സൂക്ഷിച്ച് ഇനി ചോദിക്കുന്നത് നിർത്തുക.';
  }

  @override
  String get notNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get keepDownloaded => 'ഡൗൺലോഡ് സൂക്ഷിക്കുക';

  @override
  String get keepDownloadedSubtitle =>
      'കണ്ടുകഴിഞ്ഞാൽ ഇത് ഒരിക്കലും സ്വയമേവ നീക്കം ചെയ്യരുത്';

  @override
  String get autoDownloadDeleteNever => 'ഒരിക്കലും';

  @override
  String get autoDownloadDeleteImmediately => 'കണ്ടയുടൻ തന്നെ';

  @override
  String get autoDownloadDeleteAfterDay => 'കണ്ട് 1 ദിവസത്തിനു ശേഷം';

  @override
  String get autoDownloadDeleteAfterWeek => 'കണ്ട് 1 ആഴ്ചയ്ക്കു ശേഷം';

  @override
  String get autoDownloadBackgroundRefresh => 'പശ്ചാത്തലത്തിൽ പരിശോധിക്കുക';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin അടച്ചിരിക്കുമ്പോൾ പുതിയ എപ്പിസോഡുകൾക്കായി ഇടയ്ക്കിടെ പരിശോധിക്കാൻ സിസ്റ്റത്തെ അനുവദിക്കുക';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin ന് പശ്ചാത്തല ആപ്പ് പുതുക്കൽ പ്രവർത്തനരഹിതമാണ്. iOS ക്രമീകരണങ്ങളിൽ ഇത് പ്രവർത്തനക്ഷമമാക്കുക.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android ക്രമീകരണങ്ങളിൽ Moonfin ന്റെ പശ്ചാത്തല ഉപയോഗം പരിമിതപ്പെടുത്തിയിരിക്കുന്നു.';

  @override
  String get autoDownloadCheckNow => 'ഇപ്പോൾ പരിശോധിക്കുക';

  @override
  String get autoDownloadChecking => 'പരിശോധിക്കുന്നു...';

  @override
  String get autoDownloadNeverChecked => 'ഇതുവരെ പരിശോധിച്ചിട്ടില്ല';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued എപ്പിസോഡുകൾ ക്യൂവിൽ',
      one: '$queued എപ്പിസോഡ് ക്യൂവിൽ',
      zero: 'പുതിയവ ഒന്നുമില്ല',
    );
    return 'അവസാന പരിശോധന $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'അവസാന പരിശോധന ($when) പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'പിന്തുടരുന്ന പരമ്പരകൾ';

  @override
  String get autoDownloadNoSubscriptions =>
      'ഒരു പരമ്പര തുറന്ന് അതിന്റെ ഡൗൺലോഡ് മെനുവിൽ നിന്ന് \"പുതിയ എപ്പിസോഡുകൾ സ്വയമേവ ഡൗൺലോഡ് ചെയ്യുക\" തിരഞ്ഞെടുക്കുക';

  @override
  String get autoDownloadRemove => 'പിന്തുടരുന്നത് നിർത്തുക';

  @override
  String get autoDownloadStorageFull => 'ആവശ്യത്തിന് സ്റ്റോറേജ് ഇല്ല';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi കണക്ഷനായി കാത്തിരിക്കുന്നു';

  @override
  String get downloadNotificationRunning => 'ഡൗൺലോഡ് ചെയ്യുന്നു';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'ഡൗൺലോഡ് ചെയ്യുന്നു ($done/$total)';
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
      other: 'ഡൗൺലോഡുകൾ പൂർത്തിയായി',
      one: 'ഡൗൺലോഡ് പൂർത്തിയായി',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name ഓഫ്-ലൈനായി സംരക്ഷിച്ചു';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ ഓഫ്‌ലൈൻ ഉപയോഗത്തിനായി സംരക്ഷിച്ചു',
      one: '$count ഇനം ഓഫ്‌ലൈൻ ഉപയോഗത്തിനായി സംരക്ഷിച്ചു',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എപ്പിസോഡുകൾ',
      one: '$count എപ്പിസോഡ്',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'ഡൗൺലോഡ് പരാജയപ്പെട്ടു';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'റിമോട്ട് സന്ദേശം';

  @override
  String get serverMessagesNotificationReceived => 'സന്ദേശം ലഭിച്ചു';

  @override
  String get downloadStorageLimitReached =>
      'സ്റ്റോറേജ് പരിധിയിലെത്തി. സ്ഥലം കാലിയാക്കുകയോ പരിധി കൂട്ടുകയോ ചെയ്യുക.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'ആവശ്യത്തിന് സ്റ്റോറേജ് ഇല്ല: $needed വേണം, $free ലഭ്യമാണ്';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'പുതിയ എപ്പിസോഡുകൾക്ക് ആവശ്യത്തിന് സ്റ്റോറേജ് ഇല്ല';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എപ്പിസോഡുകൾ സ്ഥലത്തിനായി കാത്തിരിക്കുന്നു.',
      one: '$name-ന് $size ആവശ്യമാണ്.',
    );
    return '$_temp0 സ്ഥലം ഒഴിവാക്കുകയോ ഡൗൺലോഡ് പരിധി ഉയർത്തുകയോ ചെയ്യുക.';
  }

  @override
  String get pageTransitions => 'പേജ് ട്രാൻസിഷനുകൾ';

  @override
  String get pageTransitionsSubtitle =>
      'പേജുകൾക്കിടയിൽ മാറുമ്പോഴുള്ള ഫേഡ് സമയം ക്രമീകരിക്കുന്നു';

  @override
  String get navigationSpeed => 'നാവിഗേഷൻ വേഗത';

  @override
  String get navigationSpeedSubtitle =>
      'ഇനങ്ങൾക്കും വരികൾക്കുമിടയിൽ ഫോക്കസ് സൂചകം എത്ര വേഗത്തിൽ നീങ്ങണമെന്ന് ക്രമീകരിക്കുന്നു';

  @override
  String get modernCardsTransitionSpeed => 'മോഡേൺ കാർഡ് ട്രാൻസിഷൻ വേഗത';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'ഫോക്കസ് ചെയ്ത മോഡേൺ കാർഡുകൾ വികസിക്കുമ്പോഴുള്ള ആനിമേഷൻ വേഗത ക്രമീകരിക്കുന്നു';

  @override
  String get animationSpeedExtraSlow => 'വളരെ സാവധാനം';

  @override
  String get animationSpeedSlow => 'പതുക്കെ';

  @override
  String get animationSpeedMedium => 'ഇടത്തരം';

  @override
  String get animationSpeedFast => 'വേഗത്തിൽ';

  @override
  String get animationSpeedOff => 'ഓഫ്';

  @override
  String get pageTransitionFadeNone => 'ഫേഡ് ഇല്ല';

  @override
  String get pageTransitionFadeShort => 'ചെറിയ ഫേഡ്';

  @override
  String get pageTransitionFadeMedium => 'ഇടത്തരം ഫേഡ്';

  @override
  String get pageTransitionFadeLong => 'നീണ്ട ഫേഡ്';

  @override
  String get siriRemoteSwipeSensitivity => 'ടച്ച്പാഡ് സ്വൈപ്പ് സെൻസിറ്റിവിറ്റി';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote ടച്ച്പാഡിൽ ഓരോ തവണ സ്വൈപ്പ് ചെയ്യുമ്പോഴും ഫോക്കസ് എത്ര ദൂരം നീങ്ങണം';

  @override
  String get appleTvHomeScreen => 'Apple TV ഹോം സ്ക്രീൻ';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Moonfin ഐക്കൺ തിരഞ്ഞെടുക്കുമ്പോൾ Apple TV ഹോം സ്ക്രീനിൽ അതിനു മുകളിൽ കാണിക്കുന്ന ഉള്ളടക്കം. ഈ ക്രമീകരണം ഈ ഉപകരണത്തിൽ മാത്രമായിരിക്കും.';

  @override
  String get topShelfLatestMedia => 'ഏറ്റവും പുതിയ മീഡിയ';

  @override
  String get topShelfAppBanner => 'Moonfin ബാനർ';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Dynamic Island ൽ വീഡിയോ മറയാതെ സൂക്ഷിക്കുക';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'ലാൻഡ്സ്കേപ്പ് മോഡിൽ ക്യാമറ ഭാഗം സ്ക്രീനിന്റെ ഒരു അരിക് മറയ്ക്കുന്നു. ഇത് ചിത്രത്തെ അവിടെനിന്ന് മാറ്റിനിർത്തുന്നു; അത്രയും വീതിയുള്ള വീഡിയോകൾക്ക് മാത്രമേ ഇതിൽ മാറ്റം കാണൂ.';

  @override
  String get bottomNavbarStyle => 'താഴത്തെ ബാർ ശൈലി';

  @override
  String get bottomNavbarStyleDock => 'ഡോക്ക്';

  @override
  String get bottomNavbarStyleSplit => 'സ്പ്ലിറ്റ്';

  @override
  String get bottomNavbarStyleStrip => 'സ്ട്രിപ്പ്';

  @override
  String get bottomNavbarTabs => 'താഴത്തെ ബാർ ടാബുകൾ';

  @override
  String get bottomNavbarTabsDescription =>
      'ഹോം, നിങ്ങൾ എന്നിവയ്ക്കിടയിൽ പരമാവധി 3 ടാബുകൾ പിൻ ചെയ്യുക. മറ്റെല്ലാം താഴത്തെ ബാർ ഹബ്ബിൽ ഉണ്ടാകും.';

  @override
  String get bottomNavbarTabsAutomatic => 'ഓട്ടോമാറ്റിക്';

  @override
  String get bottomNavbarTabsPinned => 'പിൻ ചെയ്തവ';

  @override
  String get bottomNavbarTabsAvailable => 'ലഭ്യമാണ്';

  @override
  String get bottomNavbarTabsReset => 'സ്വയമേവയുള്ളതിലേക്ക് പുനഃസജ്ജമാക്കുക';

  @override
  String get bottomNavbarTabsLimit =>
      'പരമാവധി 3 ടാബുകൾ പിൻ ചെയ്യാം. മറ്റൊന്ന് പിൻ ചെയ്യാൻ ഒരെണ്ണം നീക്കം ചെയ്യുക.';

  @override
  String get bottomNavbarTabTurnedOff =>
      'ബട്ടണുകൾ എന്നതിന് കീഴിൽ ഓഫ് ചെയ്തിരിക്കുന്നു';

  @override
  String get bottomNavbarSplitSearchNote =>
      'സ്പ്ലിറ്റ് ശൈലിയിൽ, തിരയലിന് എപ്പോഴും സ്വന്തമായി ഒരു ബട്ടൺ ഉണ്ടാകും.';

  @override
  String get bottomNavbarButtonsNote =>
      'താഴത്തെ ബാർ ഹബ്ബിൽ എന്തൊക്കെ കാണിക്കണമെന്നും ഏതൊക്കെ ടാബുകൾ താഴത്തെ ബാറിൽ പിൻ ചെയ്യാമെന്നും ഇവ തീരുമാനിക്കുന്നു. ഇതിനകം ബാറിലുള്ള ടാബുകൾ ഇവിടെ കാണിക്കില്ല.';

  @override
  String get navYou => 'നിങ്ങൾ';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode ഒഴിവാക്കൽ ബട്ടൺ';

  @override
  String get cinemaSkipPrerollsDescription =>
      'സിനിമാ മോഡ് ട്രെയിലറുകൾ, പരസ്യങ്ങൾ, മറ്റ് പ്രീ-റോളുകൾ എന്നിവയ്ക്കിടെ ഒരു \'ഒഴിവാക്കുക\' ബട്ടൺ കാണിക്കുക.';

  @override
  String get detailsPage => 'വിശദാംശ പേജ്';

  @override
  String get storageAndDownloads => 'സ്റ്റോറേജും ഡൗൺലോഡുകളും';

  @override
  String get integrations => 'സംയോജനങ്ങൾ';

  @override
  String get settingsSync => 'ക്രമീകരണങ്ങളുടെ സിങ്ക്';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase പ്ലഗിൻ സിങ്കും ഇഷ്ടാനുസൃതമാക്കൽ പ്രൊഫൈലുകളും';

  @override
  String get navigationBar => 'നാവിഗേഷൻ ബാർ';

  @override
  String get homeRows => 'വരികൾ';

  @override
  String get arrangeRows => 'വരികൾ ക്രമീകരിക്കുക';

  @override
  String get arrangeRowsSubtitle =>
      'വരികൾ ഓൺ/ഓഫ് ആക്കുകയും ഇടത്, വലത് ബട്ടണുകൾ ഉപയോഗിച്ച് നീക്കുകയും ചെയ്യുക';

  @override
  String get homeRowsSubtitle =>
      'വരികൾ ഓൺ/ഓഫ് ആക്കുകയും അവയുടെ ക്രമം മാറ്റുകയും ചെയ്യുക';

  @override
  String get rowOptions => 'വരി ഓപ്ഷനുകൾ';

  @override
  String get rowOptionsSubtitle => 'ഓരോ വരിയും അടുക്കേണ്ട രീതിയും ഉള്ളടക്കവും';

  @override
  String get imageTypePerRow => 'ഓരോ വരിയിലെയും ചിത്രത്തിന്റെ തരം';

  @override
  String get externalSources => 'ബാഹ്യ സ്രോതസ്സുകൾ';

  @override
  String get qualityAndDecoding => 'ഗുണമേന്മയും ഡീകോഡിംഗും';

  @override
  String get qualityAndDecodingSubtitle =>
      'ബിറ്റ് റേറ്റ്, റെസല്യൂഷൻ, ഡീകോഡിംഗ്, HDR, Dolby Vision';

  @override
  String get skippingAndAutoplay => 'ഒഴിവാക്കലും ഓട്ടോപ്ലേയും';

  @override
  String get advancedPlayback => 'വിപുലമായ പ്ലേബാക്ക്';

  @override
  String get advancedPlaybackSubtitle =>
      'പ്ലെയർ റൂട്ടിംഗ്, ബാഹ്യ പ്ലെയറുകൾ, mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'ബാഹ്യ പ്ലെയറിൽ തുറക്കുക';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'ട്രാൻസ്കോഡ് സ്ട്രീം: ഉയർന്ന നിലവാരം (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'ട്രാൻസ്കോഡ് സ്ട്രീം: ഇടത്തരം നിലവാരം (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'ട്രാൻസ്കോഡ് സ്ട്രീം: കുറഞ്ഞ നിലവാരം (480p)';

  @override
  String get settingsAccountSubtitle =>
      'സൈൻ ഇൻ, PIN കോഡ്, കിഡ്സ് മോഡ്, രക്ഷാകർതൃ നിയന്ത്രണങ്ങൾ, ക്രമീകരണങ്ങളുടെ സിങ്ക്';

  @override
  String get settingsGeneralSubtitle => 'ഭാഷ, ക്ലോക്ക്, ഇൻപുട്ട്, പ്രകടനം';

  @override
  String get settingsAppearanceSubtitle =>
      'നാവിഗേഷൻ, ഹോം സ്ക്രീൻ, ലൈബ്രറികൾ, വിവര പേജ്, തീമുകൾ';

  @override
  String get settingsHomeScreenSubtitle =>
      'വരികൾ, മീഡിയ ബാർ, രൂപഭാവം, ബാഹ്യ ഉറവിടങ്ങൾ';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'ലൈബ്രറി ദൃശ്യത, ക്രമം, ലൈബ്രറി പേജുകൾ';

  @override
  String get settingsDetailsPageSubtitle =>
      'ലേഔട്ട്, ബട്ടണുകൾ, വിഭാഗങ്ങൾ, റേറ്റിംഗുകൾ, തീം ഗാനം';

  @override
  String get settingsPlaybackSubtitle =>
      'പ്ലെയർ, നിലവാരം, ഓഡിയോ, സബ്ടൈറ്റിലുകൾ, ഒഴിവാക്കൽ, വാച്ച് പാർട്ടികൾ';

  @override
  String get settingsStorageSubtitle =>
      'ഡൗൺലോഡുകൾ, സ്റ്റോറേജ് ലൊക്കേഷൻ, ചിത്ര കാഷെ';

  @override
  String get settingsServicesSubtitle => 'Seerr ഉം നേട്ടങ്ങളുടെ ബാഡ്ജുകളും';

  @override
  String get settingsSignInSection => 'സൈൻ ഇൻ';

  @override
  String get settingsFamilySection => 'കുടുംബം';

  @override
  String get settingsServersSection => 'സെർവറുകൾ';

  @override
  String get settingsLanguageSection => 'ഭാഷ';

  @override
  String get settingsInputSection => 'ഇൻപുട്ട്';

  @override
  String get settingsMotionSection => 'ചലനം';

  @override
  String get settingsContentsSection => 'ഉള്ളടക്കം';

  @override
  String get settingsLooksSection => 'രൂപഭാവം';

  @override
  String get settingsAudioAndSubtitlesSection => 'ഓഡിയോയും സബ്ടൈറ്റിലുകളും';

  @override
  String get settingsSkippingAndQueueSection => 'ഒഴിവാക്കലും ക്യൂവും';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay പ്രവർത്തനക്ഷമമാക്കി';

  @override
  String get settingsAdvancedSection => 'വിപുലമായ';

  @override
  String get settingsDecodingAndRenderingSection => 'ഡീകോഡിംഗും റെൻഡറിംഗും';

  @override
  String get settingsAudioStreamSection => 'ഓഡിയോ സ്ട്രീം';

  @override
  String get settingsAudioOutputSection => 'ഓഡിയോ ഔട്ട്പുട്ട്';

  @override
  String get settingsPassthroughSettingsSection => 'പാസ്-ത്രൂ ക്രമീകരണങ്ങൾ';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr ഹോം പേജ് വരികൾ';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'സംരക്ഷിച്ച കസ്റ്റം ഹോം വരികൾ';

  @override
  String get settingsRewatchSection => 'വീണ്ടും കാണുക';

  @override
  String get favoritesSwitchViewSection => 'കാഴ്ച മാറ്റുക';

  @override
  String get playerSettingsSubtitle =>
      'നിയന്ത്രണങ്ങൾ, സീക്കിംഗ്, പ്ലെയർ ബട്ടണുകൾ, ട്രിക്ക് പ്ലേ';

  @override
  String get siloPasswordChangeTitle => 'പുതിയ പാസ് വേഡ് തിരഞ്ഞെടുക്കുക';

  @override
  String get siloPasswordChangeMessage =>
      'ഈ അക്കൗണ്ടിന് താൽക്കാലിക പാസ് വേഡ് ആണുള്ളത്. സൈൻ ഇൻ പൂർത്തിയാക്കാൻ പുതിയൊരെണ്ണം തിരഞ്ഞെടുക്കുക.';

  @override
  String get siloPasswordChangeNew => 'പുതിയ പാസ് വേഡ്';

  @override
  String get siloPasswordChangeConfirm => 'പുതിയ പാസ് വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get siloPasswordChangeSubmit => 'പാസ് വേഡ് മാറ്റുക';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'കുറഞ്ഞത് $count ക്യാരക്ടറുകൾ ഉപയോഗിക്കുക',
      one: 'കുറഞ്ഞത് $count ക്യാരക്ടർ ഉപയോഗിക്കുക',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'ആ പാസ്വേഡിന് നീളം കൂടുതലാണ്';

  @override
  String get siloPasswordChangeMismatch => 'പാസ് വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'താൽക്കാലിക പാസ് വേഡിൽ നിന്ന് വ്യത്യസ്തമായ ഒരു പാസ് വേഡ് തിരഞ്ഞെടുക്കുക';

  @override
  String get siloPasswordChangeFailed =>
      'പാസ് വേഡ് മാറ്റാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get siloPasswordChangeUnavailable =>
      'ഈ അക്കൗണ്ടിന് താൽക്കാലിക പാസ് വേഡ് ആണുള്ളത്, അത് ഇവിടെ മാറ്റാൻ ഈ സെർവർ അനുവദിക്കുന്നില്ല. Silo വെബ് ആപ്പിൽ അത് മാറ്റിയ ശേഷം വീണ്ടും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'നിങ്ങളുടെ പാസ് വേഡ് മാറ്റി. പുതിയ പാസ് വേഡ് ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get siloServerRowSubtitle => 'നിങ്ങളുടെ സെർവറിൽ നിന്ന്';

  @override
  String get playlistSortReleaseDate => 'റിലീസ് തീയതി';

  @override
  String get playlistSortCriticRating => 'നിരൂപക റേറ്റിംഗ്';

  @override
  String get playlistSortRuntime => 'പ്രവർത്തനസമയം';

  @override
  String get playlistSortLastPlayed => 'അവസാനം കളിച്ചത്';

  @override
  String get playlistSortPlayCount => 'പ്ലേ ചെയ്ത എണ്ണം';

  @override
  String get playlistSortRandom => 'റാൻഡം';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം സജീവം',
      one: '$count എണ്ണം സജീവം',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'സജീവമായ ഫിൽട്ടറുകളുമായി പൊരുത്തപ്പെടുന്ന ട്രാക്കുകളൊന്നുമില്ല';

  @override
  String get librarySortPlaylistOrder => 'പ്ലേലിസ്റ്റ് ക്രമം';

  @override
  String get librarySortDateAdded => 'ചേർത്ത തീയതി';

  @override
  String get librarySortDateEpisodeAdded => 'എപ്പിസോഡ് ചേർത്ത തീയതി';

  @override
  String get librarySortParentalRating => 'രക്ഷാകർതൃ റേറ്റിംഗ്';

  @override
  String get librarySortMyRating => 'എന്റെ റേറ്റിംഗ്';

  @override
  String get librarySortAlbumArtist => 'ആൽബം കലാകാരൻ';

  @override
  String get librarySortAlbum => 'ആൽബം';

  @override
  String get librarySortArtist => 'ആർട്ടിസ്റ്റ്';

  @override
  String get librarySortTrackNumber => 'ട്രാക്ക് നമ്പർ';

  @override
  String get librarySortGenre => 'തരം';

  @override
  String get librarySortFoldersFirst => 'ഫോൾഡറുകൾ ആദ്യം';

  @override
  String get librarySortLength => 'ദൈർഘ്യം';

  @override
  String get homeScreenBackdrop => 'ഹോം സ്ക്രീൻ പശ്ചാത്തല ചിത്രം';

  @override
  String get homeScreenBackdropFullScreen => 'ഫുൾ സ്ക്രീൻ';

  @override
  String get homeScreenBackdropCorner => 'മൂല';

  @override
  String get homeScreenBackdropTop => 'മുകൾഭാഗം';

  @override
  String get detailsScreenBackdrop => 'വിശദാംശ സ്ക്രീനിലെ പശ്ചാത്തല ചിത്രം';

  @override
  String get shuffleBackdrops => 'പശ്ചാത്തല ചിത്രങ്ങൾ ഷഫിൾ ചെയ്യുക';

  @override
  String get shuffleBackdropsDescription =>
      'പശ്ചാത്തല ചിത്രങ്ങൾ സെർവർ ക്രമത്തിലോ ക്രമരഹിതമായോ കാണിക്കുക';

  @override
  String get backdropDuration => 'പശ്ചാത്തല ചിത്രത്തിന്റെ ദൈർഘ്യം';

  @override
  String get detailsBackdropSize => 'പശ്ചാത്തല ചിത്രത്തിന്റെ വലുപ്പം';

  @override
  String get detailsBackdropFullScreen => 'ഫുൾ സ്ക്രീൻ';

  @override
  String get detailsBackdropFit => 'അനുയോജ്യം';

  @override
  String get libraryBackdrops => 'ലൈബ്രറി പശ്ചാത്തല ചിത്രങ്ങൾ';

  @override
  String get playbackInfoChannel => 'ചാനൽ';

  @override
  String get playbackInfoProgram => 'പ്രോഗ്രാം';

  @override
  String get playbackInfoWhy => 'കാരണം';

  @override
  String get playbackInfoServerCompatibilityCheck => 'സെർവർ അനുയോജ്യതാ പരിശോധന';

  @override
  String get playbackInfoBitrateUnavailable => 'ബിറ്റ് റേറ്റ് ലഭ്യമല്ല';

  @override
  String get playbackInfoQualityLimit => 'നിലവാര പരിധി';

  @override
  String get playbackInfoFrameRate => 'ഫ്രെയിം റേറ്റ്';

  @override
  String get playbackInfoDelivery => 'ലഭ്യമാക്കുന്ന രീതി';

  @override
  String get playbackInfoFile => 'ഫയൽ';

  @override
  String get playbackInfoTechnical => 'സാങ്കേതികം';

  @override
  String get playbackInfoDevice => 'ഉപകരണം';

  @override
  String get playbackInfoAudioRoute => 'ഓഡിയോ റൂട്ട്';

  @override
  String get playbackInfoSurround51 => '5.1 സറൗണ്ട്';

  @override
  String get playbackInfoSurround71 => '7.1 സറൗണ്ട്';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count ചാനലുകൾ';
  }

  @override
  String get playbackInfoBurnedIn => 'സെർവർ വീഡിയോയിൽ പതിപ്പിച്ചത്';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (യഥാർത്ഥത്തിൽ $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source ൽ നിന്ന് മാറ്റിയത്)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source ൽ നിന്ന് മാറ്റിയത്)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'യഥാർത്ഥ ഫയൽ മാറ്റമില്ലാതെ പ്ലേ ചെയ്യുന്നു.';

  @override
  String get playbackInfoNoteDirectStream =>
      'ഫയൽ പരിവർത്തനം ചെയ്യാതെ സെർവർ വീണ്ടും പാക്ക് ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'മാറ്റമൊന്നും വരുത്താതെ സെർവർ ചാനൽ നേരിട്ട് കൈമാറുകയാണ്.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'സ്ട്രീം ഹെഡർ';

  @override
  String get playbackInfoRateSourceMeasured => 'അളന്നത്';

  @override
  String get playbackInfoRateSourceServer => 'സെർവർ';

  @override
  String get playbackInfoServerFrameRate => 'സെർവർ ഫ്രെയിം റേറ്റ്';

  @override
  String get playbackInfoScan => 'സ്കാൻ';

  @override
  String get playbackInfoProgressive => 'പ്രോഗ്രസീവ്';

  @override
  String get playbackInfoInterlaced => 'ഇന്റർലേസ്ഡ്';

  @override
  String get playbackInfoRepeatedFields =>
      'ടെലിസീൻ ചെയ്തത് (ആവർത്തിച്ച ഫീൽഡുകൾ)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI ഔട്ട്പുട്ട്';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'റേറ്റ് തിരുത്തലുകൾ';

  @override
  String get playbackInfoAudioOutput => 'ഔട്ട്പുട്ട്';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'പാസ്-ത്രൂ ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'ഡീകോഡ് ചെയ്തത് ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'ഈ ഉപകരണത്തിൽ പ്ലേ ചെയ്യാനായി സെർവർ വീഡിയോ പരിവർത്തനം ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'ഈ ഉപകരണത്തിൽ പ്ലേ ചെയ്യാനായി സെർവർ ഓഡിയോ പരിവർത്തനം ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'ഈ ഉപകരണത്തിൽ പ്ലേ ചെയ്യാനായി സെർവർ വീഡിയോയും ഓഡിയോയും പരിവർത്തനം ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'ഈ ഉപകരണത്തിൽ പ്ലേ ചെയ്യാനായി സെർവർ ഈ ഫയൽ പരിവർത്തനം ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'സ്ട്രീമിംഗ് പരിധിക്കുള്ളിൽ നിർത്താൻ സെർവർ വീഡിയോ കൺവെർട്ട് ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'സ്ട്രീമിംഗ് പരിധിക്കുള്ളിൽ നിർത്താൻ സെർവർ ഓഡിയോ കൺവെർട്ട് ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'സ്ട്രീമിംഗ് പരിധിക്കുള്ളിൽ നിർത്താൻ സെർവർ വീഡിയോയും ഓഡിയോയും കൺവെർട്ട് ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'സ്ട്രീമിംഗ് പരിധിക്കുള്ളിൽ നിർത്താൻ സെർവർ ഈ ഫയൽ കൺവെർട്ട് ചെയ്യുകയാണ്.';

  @override
  String get playbackInfoNoteOffline =>
      'ഡൗൺലോഡ് ചെയ്ത പകർപ്പ് പ്ലേ ചെയ്യുന്നു.';

  @override
  String get playbackInfoWhyForced =>
      'ക്രമീകരണങ്ങളിൽ ട്രാൻസ്കോഡിംഗ് നിർബന്ധമാക്കിയിട്ടുണ്ട്';

  @override
  String get playbackInfoWhyBitrate =>
      'ബിറ്റ് റേറ്റ് സ്ട്രീമിംഗ് പരിധിക്കും മുകളിലാണ്';

  @override
  String get playbackInfoWhyContainer =>
      'ഈ ഉപകരണത്തിൽ ഈ ഫയൽ തരം പ്ലേ ചെയ്യാനാകില്ല';

  @override
  String get playbackInfoWhyVideo =>
      'ഈ ഉപകരണത്തിൽ ഈ വീഡിയോ ഫോർമാറ്റ് പ്ലേ ചെയ്യാനാകില്ല';

  @override
  String get playbackInfoWhyHdr =>
      'ഈ ഉപകരണത്തിന് ഈ HDR ഫോർമാറ്റ് പ്രദർശിപ്പിക്കാൻ കഴിയില്ല';

  @override
  String get playbackInfoWhyAudio =>
      'ഈ ഉപകരണത്തിൽ ഈ ഓഡിയോ ഫോർമാറ്റ് പ്ലേ ചെയ്യാനാകില്ല';

  @override
  String get playbackInfoWhySubtitles =>
      'സബ്ടൈറ്റിലുകൾ വീഡിയോയിൽ പതിപ്പിക്കുകയാണ്';

  @override
  String get playbackInfoWhyOther => 'ഫയൽ നേരിട്ട് പ്ലേ ചെയ്യാനായില്ല';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate എന്നത് $limit സ്ട്രീമിംഗ് പരിധിക്ക് മുകളിലാണ്';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'ഈ ഉപകരണത്തിന് $container ഫയലുകൾ തുറക്കാൻ കഴിയില്ല';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'ഈ ഉപകരണത്തിൽ $codec വീഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'ഈ സ്ട്രീമിന്റെ $codec പ്രൊഫൈൽ സെർവറിന് സ്ഥിരീകരിക്കാനായില്ല.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'ഈ ഉപകരണത്തിൽ $codec $profile വീഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'ഈ ഉപകരണത്തിൽ $codec ലെവൽ $level വീഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'ഈ ഉപകരണത്തിൽ $bits-ബിറ്റ് വീഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'ഈ ഉപകരണത്തിൽ $resolution വീഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'ഈ ഉപകരണത്തിൽ $fps fps വീഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'ഈ ഉപകരണത്തിൽ ഇന്റർലേസ്ഡ് വീഡിയോ പ്ലേ ചെയ്യാനാകില്ല';

  @override
  String get playbackInfoWhyAnamorphic =>
      'ഈ ഉപകരണത്തിന് അനാമോർഫിക് വീഡിയോ പ്ലേ ചെയ്യാൻ കഴിയില്ല';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'ഈ ഉപകരണത്തിന് $range പ്രദർശിപ്പിക്കാൻ കഴിയില്ല';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'ഈ ഉപകരണത്തിൽ $format ഓഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'ഈ ഉപകരണത്തിൽ $fullFormat പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'ഈ ഉപകരണത്തിൽ $channels ഓഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'ഈ ഉപകരണത്തിൽ $rate kHz ഓഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'ഈ ഉപകരണത്തിൽ $bits-ബിറ്റ് ഓഡിയോ പ്ലേ ചെയ്യാനാകില്ല';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'ഓഡിയോ ട്രാക്ക് മറ്റൊരു ഫയലിലാണ്';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'ഈ ഉപകരണത്തിന് ആദ്യ ഓഡിയോ ട്രാക്ക് മാത്രമേ പ്ലേ ചെയ്യാൻ കഴിയൂ';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format സബ്ടൈറ്റിലുകൾ വീഡിയോയിലേക്ക് ബേൺ ചെയ്യുകയാണ്';
  }

  @override
  String get playbackInfoDroppedFrames => 'നഷ്ടമായ ഫ്രെയിമുകൾ';

  @override
  String get playFromServer => 'സെർവറിൽ നിന്ന് പ്ലേ ചെയ്യുക';

  @override
  String get settingsApplePlayerUi => 'വീഡിയോ പ്ലെയർ';

  @override
  String get settingsApplePlayerUiStandard => 'സ്റ്റാൻഡേർഡ്';

  @override
  String get settingsApplePlayerUiNative => 'നേറ്റീവ് Apple ശൈലി';

  @override
  String get playerTransportPosition => 'പ്ലേ ബട്ടണുകൾ';

  @override
  String get playerTransportPositionDescription =>
      'പ്ലേ, സ്കിപ്പ്, സീക്ക് ബട്ടണുകൾ വീഡിയോയുടെ മധ്യത്തിലോ താഴെയുള്ള ബാറിലോ കാണിക്കുക';

  @override
  String get playerTransportOnScreen => 'സ്ക്രീനിൽ';

  @override
  String get playerTransportDocked => 'താഴെ ഉറപ്പിച്ചത്';

  @override
  String get incompleteRecording => 'അപൂർണ്ണം';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expected ൽ $recorded മിനിറ്റ്';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'പൂർണ്ണ സംപ്രേഷണം $dateTime ന് ഷെഡ്യൂൾ ചെയ്തിരിക്കുന്നു';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'പൂർണ്ണ പകർപ്പ് $dateTime ന് റെക്കോർഡ് ചെയ്തു';
  }

  @override
  String get noCompleteShowingFound => 'പൂർണ്ണ സംപ്രേക്ഷണം കണ്ടെത്തിയില്ല';

  @override
  String get keepAsComplete => 'പൂർണ്ണമായി നിലനിർത്തുക';

  @override
  String get keptAsComplete => 'പൂർത്തിയായതായി അടയാളപ്പെടുത്തി';

  @override
  String get unableToKeepAsComplete => 'പൂർത്തിയായതായി അടയാളപ്പെടുത്താനായില്ല';

  @override
  String recordPromptTitle(String name) {
    return '$name റെക്കോർഡ് ചെയ്യുക';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'ഈ പ്രോഗ്രാം $minutes മിനിറ്റ് മുമ്പ് ആരംഭിച്ചതിനാൽ റെക്കോർഡിംഗിൽ തുടക്കം നഷ്ടമാകും.',
      one:
          'ഈ പ്രോഗ്രാം $minutes മിനിറ്റ് മുമ്പ് ആരംഭിച്ചതിനാൽ റെക്കോർഡിംഗിൽ തുടക്കം നഷ്ടമാകും.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'പൂർണ്ണമായ റെക്കോർഡിംഗ് ലഭിക്കാൻ വരാനിരിക്കുന്ന സംപ്രേഷണവും റെക്കോർഡ് ചെയ്യണോ?';

  @override
  String get recordPromptSearchLater =>
      'പൂർണമായ റെക്കോർഡിംഗ് ലഭിക്കാൻ, ഭാവിയിലെ സംപ്രേഷണം കണ്ടെത്തിയാലുടൻ അതും സ്വയമേവ റെക്കോർഡ് ചെയ്യട്ടെ?';

  @override
  String get recordPromptNow => 'ഇപ്പോൾ';

  @override
  String get recordPromptLater => 'വരാനിരിക്കുന്ന സംപ്രേഷണം';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes മിനിറ്റ് ഇതിനകം സംപ്രേഷണം ചെയ്തു',
      one: '$minutes മിനിറ്റ് ഇതിനകം സംപ്രേഷണം ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'ശീർഷകവും വിവരണവും മാത്രം അടിസ്ഥാനമാക്കിയാണ് പൊരുത്തപ്പെടുത്തിയത്. ഇത് ഒരേ പരിപാടിയാണോ എന്ന് ഉറപ്പാക്കുക.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'വിവരണങ്ങൾ വ്യത്യസ്തമാണ്, അതിനാൽ ഇത് മറ്റൊരു പരിപാടിയായിരിക്കാം.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'ഇതേ എപ്പിസോഡ് (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled =>
      'റെക്കോർഡ് ചെയ്യാൻ ഇതിനകം സജ്ജമാക്കിയിട്ടുണ്ട്';

  @override
  String get recordPromptTomorrow => 'നാളെ';

  @override
  String get recordNowOnly => 'ഇപ്പോൾ മാത്രം റെക്കോർഡ് ചെയ്യുക';

  @override
  String recordNowAnd(String when) {
    return 'ഇപ്പോഴും അടുത്ത സംപ്രേഷണവും ($when) റെക്കോർഡ് ചെയ്യുക';
  }

  @override
  String get recordNowAndLater =>
      'ഇപ്പോഴും ഭാവിയിലെ സംപ്രേഷണവും റെക്കോർഡ് ചെയ്യുക';

  @override
  String recordOnlyLater(String when) {
    return '$when മാത്രം റെക്കോർഡ് ചെയ്യുക';
  }

  @override
  String get recordLaterShowingOnly =>
      'ഭാവിയിലെ സംപ്രേഷണം മാത്രം റെക്കോർഡ് ചെയ്യുക';

  @override
  String get laterShowingOnlyRequested =>
      'വരാനിരിക്കുന്ന പ്രദർശനം റെക്കോർഡ് ചെയ്യും.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'വരാനിരിക്കുന്ന പ്രദർശനം അഭ്യർത്ഥിക്കാനായില്ല, അതിനാൽ ഒന്നും റെക്കോർഡ് ചെയ്യില്ല.';

  @override
  String get laterShowingRequested =>
      'റെക്കോർഡിംഗ് ആരംഭിച്ചു. ഭാവിയിലെ ഒരു സംപ്രേഷണവും റെക്കോർഡ് ചെയ്യും.';

  @override
  String get unableToRequestLaterShowing =>
      'റെക്കോർഡിംഗ് ആരംഭിച്ചു, എന്നാൽ ഭാവിയിലെ സംപ്രേഷണം അഭ്യർത്ഥിക്കാനായില്ല.';

  @override
  String get siloCodeSignIn => 'കോഡ് ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'നിങ്ങളുടെ ഫോൺ ഉപയോഗിച്ച് QR കോഡ് സ്കാൻ ചെയ്യുക, അല്ലെങ്കിൽ സൈൻ ഇൻ ചെയ്ത ഏതെങ്കിലും ഉപകരണത്തിൽ $address എന്നതിൽ പോയി ഈ കോഡ് നൽകുക:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'സൈൻ ഇൻ ചെയ്ത ഒരു ഉപകരണത്തിൽ Silo തുറന്ന് ഈ കോഡ് നൽകുക:';

  @override
  String get siloCodeSignInOpened =>
      'കോഡ് കണ്ടെത്തി. നിങ്ങളുടെ മറ്റേ ഉപകരണത്തിൽ സൈൻ ഇൻ അംഗീകരിക്കുക.';

  @override
  String get siloCodeSignInDenied => 'ഈ സൈൻ ഇൻ നിരസിച്ചു.';

  @override
  String get siloCodeSignInNewCode => 'പുതിയ കോഡ് നേടുക';

  @override
  String get siloCodeSignInOff =>
      'ഈ സെർവറിൽ കോഡ് ഉപയോഗിച്ചുള്ള സൈൻ ഇൻ ഓഫ് ചെയ്തിരിക്കുന്നു.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'ഈ അക്കൗണ്ടിന് താൽക്കാലിക പാസ് വേഡ് ആണുള്ളത്. അത് മാറ്റാൻ ഒരിക്കൽ പാസ് വേഡ് ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get siloApproveSignIn => 'സൈൻ ഇൻ അംഗീകരിക്കുക';

  @override
  String get siloApproveSignInHint => 'മറ്റേ ഉപകരണത്തിൽ കാണുന്ന കോഡ്';

  @override
  String get siloApproveSignInApprove => 'അംഗീകരിക്കുക';

  @override
  String get siloApproveSignInDone =>
      'അംഗീകരിച്ചു. മറ്റേ ഉപകരണം സൈൻ ഇൻ ചെയ്യുന്നു.';

  @override
  String get siloApproveSignInNoRequest =>
      'ആ കോഡുമായി കാത്തിരിക്കുന്ന സൈൻ ഇൻ അഭ്യർത്ഥനകളൊന്നുമില്ല. അത് പരിശോധിക്കുക, അല്ലെങ്കിൽ മറ്റേ ഉപകരണത്തിൽ പുതിയ കോഡ് നേടുക.';

  @override
  String get siloNativeOfferTitle => 'നേരിട്ട് Silo ലേക്ക് കണക്റ്റ് ചെയ്യണോ?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'ഈ വിലാസം $serverName ന്റെ Jellyfin-അനുയോജ്യമായ സേവനമാണ്. Silo യുടെ സ്വന്തം ഫീച്ചറുകളോടെ Moonfin ന് $address എന്ന വിലാസത്തിൽ നേരിട്ട് Silo ലേക്ക് കണക്റ്റ് ചെയ്യാം.';
  }

  @override
  String get siloNativeOfferUse => 'Silo ഉപയോഗിക്കുക';

  @override
  String get siloNativeOfferKeep => 'Jellyfin നിലനിർത്തുക';

  @override
  String get siloAppUpdateRequired =>
      'ഈ Silo സെർവറിന് Moonfin-ന്റെ പുതിയ പതിപ്പ് ആവശ്യമാണ്. ഇത് ഉപയോഗിക്കാൻ Moonfin അപ്ഡേറ്റ് ചെയ്യുക.';

  @override
  String get siloServerUpdateRequired =>
      'Moonfin-ന്റെ ഈ പതിപ്പിന് ഈ Silo സെർവർ വളരെ പഴയതാണ്. ഇത് ഉപയോഗിക്കാൻ Silo അപ്ഡേറ്റ് ചെയ്യുക.';

  @override
  String get siloTooManyAttempts =>
      'വളരെയധികം തവണ ശ്രമിച്ചു. പിന്നീട് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'വളരെയധികം ശ്രമങ്ങൾ നടത്തി. $wait കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';
  }

  @override
  String get siloServerBusy =>
      'സെർവർ തിരക്കിലാണ് അല്ലെങ്കിൽ ആരംഭിച്ചുകൊണ്ടിരിക്കുകയാണ്. കുറച്ച് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String siloServerBusyWait(String wait) {
    return 'സെർവർ തിരക്കിലാണ് അല്ലെങ്കിൽ ആരംഭിച്ചുകൊണ്ടിരിക്കുകയാണ്. $wait കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സെക്കൻഡ്',
      one: '$count സെക്കൻഡ്',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മിനിറ്റ്',
      one: '$count മിനിറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable => 'ഈ Silo സെർവറിൽ പ്ലേബാക്ക് ലഭ്യമല്ല.';

  @override
  String get siloPlaybackUpdateRequired =>
      'പ്ലേ ചെയ്യാൻ ഈ Silo സെർവറിന് Moonfin-ന്റെ പുതിയ പതിപ്പ് ആവശ്യമാണ്.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo സെർവറിൽ പ്ലേബാക്ക് അവസാനിപ്പിച്ചു.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo സെർവറിൽ പ്ലേബാക്ക് നിർത്തിവച്ചു.';

  @override
  String siloPinTitle(String name) {
    return '$name നായുള്ള PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'അൺലോക്ക് ചെയ്യുക';

  @override
  String get siloPinRemember => 'ഈ ഉപകരണത്തിൽ PIN ഓർമ്മിക്കുക';

  @override
  String get siloPinWrong => 'ആ PIN ശരിയല്ല.';

  @override
  String get siloPinLocked =>
      'വളരെയധികം തവണ തെറ്റായ PIN നൽകി. പിന്നീട് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String siloPinLockedWait(String wait) {
    return 'വളരെയധികം തവണ തെറ്റായ PIN നൽകി. $wait കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';
  }

  @override
  String get siloPinFailed => 'PIN പരിശോധിക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ട്രെയിലറുകൾ',
      one: '$count ട്രെയിലർ',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'ട്രെയിലർ $number';
  }

  @override
  String get subtitled => 'സബ്ടൈറ്റിലുള്ളത്';

  @override
  String get rommAccount => 'RomM അക്കൗണ്ട്';

  @override
  String get rommAccountIntro =>
      'നിങ്ങളുടെ സ്വന്തം RomM ലൈബ്രറിയിൽ നിന്ന് പ്ലേ ചെയ്യാനും ഗെയിം സേവുകൾ RomM ൽ സൂക്ഷിക്കാനും നിങ്ങളുടെ RomM അക്കൗണ്ട് ലിങ്ക് ചെയ്യുക.';

  @override
  String get rommLinkAccount => 'RomM അക്കൗണ്ട് ലിങ്ക് ചെയ്യുക';

  @override
  String get rommLinkInstructions =>
      'നിങ്ങളുടെ അക്കൗണ്ട് ലിങ്ക് ചെയ്യാൻ RomM ൽ സൈൻ ഇൻ ചെയ്ത് ഈ കോഡ് നൽകുക.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'നിങ്ങളുടെ ഫോൺ ഉപയോഗിച്ച് QR കോഡ് സ്കാൻ ചെയ്യുക, അല്ലെങ്കിൽ $url സന്ദർശിക്കുക';
  }

  @override
  String get rommOpen => 'RomM തുറക്കുക';

  @override
  String get rommWaitingForApproval =>
      'നിങ്ങൾ RomM ൽ കോഡ് അംഗീകരിക്കുന്നതിനായി കാത്തിരിക്കുന്നു...';

  @override
  String rommLinkedAs(String username) {
    return '$username ആയി ലിങ്ക് ചെയ്തു';
  }

  @override
  String get rommLinked => 'നിങ്ങളുടെ RomM അക്കൗണ്ട് ലിങ്ക് ചെയ്തു.';

  @override
  String get rommUnlinkNote =>
      'ലിങ്ക് വിച്ഛേദിച്ചാൽ Moonfin നിങ്ങളുടെ RomM കീ ഉപയോഗിക്കുന്നത് നിർത്തും. RomM ലെ നിങ്ങളുടെ API ടോക്കണുകളിൽ നിന്ന് അത് നീക്കം ചെയ്യുന്നതുവരെ കീ അവിടെ തുടരും.';

  @override
  String get rommUnlink => 'ലിങ്ക് നീക്കുക';

  @override
  String get rommLinkExpired =>
      'അംഗീകരിക്കുന്നതിന് മുമ്പ് കോഡിന്റെ കാലാവധി അവസാനിച്ചു. പുതിയ ഒരെണ്ണം ലഭിക്കാൻ വീണ്ടും ലിങ്ക് ചെയ്യുക.';

  @override
  String get rommLinkDenied => 'RomM-ൽ ലിങ്ക് അഭ്യർത്ഥന നിരസിച്ചു.';

  @override
  String get rommUnreachable =>
      'Moonfin ന് RomM മായി ബന്ധപ്പെടാനായില്ല. കുറച്ചുനേരം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get rommNotAvailable => 'ഈ സെർവറിൽ RomM ലൈബ്രറി ഇല്ല.';

  @override
  String get rommAccountLoadFailed =>
      'നിങ്ങളുടെ RomM അക്കൗണ്ട് ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get reviews => 'അവലോകനങ്ങൾ';

  @override
  String get detailSectionReviews => 'അവലോകനങ്ങൾ';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അവലോകനങ്ങൾ',
      one: '$count അവലോകനം',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB ൽ വായിക്കുക';

  @override
  String get addServerButtonSubtitle =>
      'വിലാസം വഴി, അല്ലെങ്കിൽ Plex, Emby Connect അക്കൗണ്ട് ഉപയോഗിച്ച്';

  @override
  String get addServerChooseHow => 'എങ്ങനെ ബന്ധിപ്പിക്കണമെന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get addServerAddressChoice =>
      'നിങ്ങളുടെ നെറ്റ് വർക്കിലോ ഓൺലൈനിലോ ഉള്ള Jellyfin, Emby അല്ലെങ്കിൽ Silo';

  @override
  String get addServerPlexChoice =>
      'സെർവറുകൾ കണ്ടെത്താൻ നിങ്ങളുടെ Plex അക്കൗണ്ട് ഉപയോഗിക്കുക';

  @override
  String get addServerAddressHelp =>
      'പോർട്ട് ഉൾപ്പെടെ ബ്രൗസറിൽ തുറക്കുന്ന അതേ വിലാസം.';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby, Silo എന്നിവയിൽ പ്രവർത്തിക്കുന്നു. ഒരു Plex വിലാസം നൽകിയാൽ Plex സൈൻ ഇൻ തുറക്കും.';

  @override
  String addServerChecking(String address) {
    return '$address പരിശോധിക്കുന്നു';
  }

  @override
  String get addServerUnreachableDetail =>
      'വിലാസവും പോർട്ടും സെർവർ പ്രവർത്തിക്കുന്നുണ്ടോ എന്നും പരിശോധിക്കുക.';

  @override
  String get addServerFound => 'സെർവർ കണ്ടെത്തി';

  @override
  String get addServerFoundNote =>
      'ആരാണ് സൈൻ ഇൻ ചെയ്യുന്നതെന്ന് തിരഞ്ഞെടുക്കാൻ തുടരുക.';

  @override
  String get addServerUseDifferentAddress => 'മറ്റൊരു വിലാസം ഉപയോഗിക്കുക';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count കലാകാരന്മാർ',
      one: '$count കലാകാരൻ',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഗാനങ്ങൾ',
      one: '$count ഗാനം',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പ്ലേലിസ്റ്റുകൾ',
      one: '$count പ്ലേലിസ്റ്റ്',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തവണ പ്ലേ ചെയ്തു',
      one: '$count തവണ പ്ലേ ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'എല്ലാ കലാകാരന്മാരും';

  @override
  String get libraryZToA => 'Z മുതൽ A വരെ';

  @override
  String get musicSortYear => 'വർഷം';

  @override
  String get musicFilter => 'ഫിൽട്ടർ';

  @override
  String get musicGenreFilterTitle => 'വിഭാഗം അനുസരിച്ച് ഫിൽട്ടർ ചെയ്യുക';

  @override
  String get openAlbum => 'ആൽബം തുറക്കുക';

  @override
  String get openPlaylist => 'പ്ലേലിസ്റ്റ് തുറക്കുക';

  @override
  String get allSongsAToZ => 'എല്ലാ ഗാനങ്ങളും A മുതൽ Z വരെ';

  @override
  String get musicMix => 'മിക്സ്';

  @override
  String get musicMixEverything => 'എല്ലാം';

  @override
  String get musicMixEverythingSubtitle => 'ക്രമരഹിതമായ 300 ഗാനങ്ങൾ';

  @override
  String get mostPlayed => 'ഏറ്റവും കൂടുതൽ പ്ലേ ചെയ്തവ';

  @override
  String get musicMixMostPlayedSubtitle => 'നിങ്ങളുടെ മികച്ച 100';

  @override
  String get musicMixFreshArrivals => 'പുത്തൻ ഗാനങ്ങൾ';

  @override
  String get musicMixFreshArrivalsSubtitle => 'ഏറ്റവും പുതിയ 100 ഗാനങ്ങൾ';

  @override
  String get musicMixRediscover => 'വീണ്ടും കണ്ടെത്തുക';

  @override
  String get musicMixRediscoverSubtitle =>
      'അടുത്തിടെ പ്ലേ ചെയ്യാത്ത പ്രിയപ്പെട്ടവ';

  @override
  String get musicSortMostAlbums => 'ഏറ്റവും കൂടുതൽ ആൽബങ്ങൾ';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'പുസ്തകം $index / $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'പ്രിയപ്പെട്ട $count എണ്ണം',
      one: 'പ്രിയപ്പെട്ട $count എണ്ണം',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z മുതൽ A വരെ';

  @override
  String get bookSortMostTitles => 'ഏറ്റവും കൂടുതൽ പുസ്തകങ്ങൾ';

  @override
  String get bookSurpriseMe => 'സർപ്രൈസ് തിരഞ്ഞെടുക്കുക';

  @override
  String get bookShuffleAudiobooks => 'ഓഡിയോബുക്കുകൾ ഷഫിൾ ചെയ്യുക';

  @override
  String get bookStartReading => 'വായിക്കാൻ തുടങ്ങുക';

  @override
  String get bookOtherBooks => 'മറ്റ് പുസ്തകങ്ങൾ';

  @override
  String get bookDiscoverSearchBooks => 'Open Library യിൽ തിരയുക';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox ൽ തിരയുക';

  @override
  String get bookDiscoverFeatured => 'ഫീച്ചർ ചെയ്തത്';

  @override
  String get bookReaderControlsAutoHide => 'നിയന്ത്രണങ്ങൾ സ്വയമേവ മറയും';

  @override
  String get bookReaderControlsStayVisible => 'നിയന്ത്രണങ്ങൾ ദൃശ്യമായി തുടരും';

  @override
  String get settingsLivePreview => 'ലൈവ് പ്രിവ്യൂ';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen പ്രിവ്യൂവിൽ കാണിക്കും';
  }

  @override
  String get settingsPreviewNotShown => 'പ്രിവ്യൂവിൽ കാണിക്കുന്നില്ല';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'ആൽബങ്ങൾ, കലാകാരന്മാർ, ഓഡിയോ പ്ലേലിസ്റ്റുകൾ എന്നിവയെല്ലാം ഓഫ് ചെയ്തിരിക്കുകയാണ്. അവയിലൊന്ന് കാണിക്കാൻ, വരികൾ എന്നതിൽ പോയി $disabled എന്നതിന് കീഴിൽ $group തുറന്ന് അത് ഓൺ ചെയ്യുക.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ഹോമിൽ ആൽബങ്ങളോ കലാകാരന്മാരോ ഓഡിയോ പ്ലേലിസ്റ്റുകളോ കാണാൻ, ആദ്യം $setting ഓൺ ചെയ്യുക. തുടർന്ന് വരികൾ എന്നതിൽ പോയി $disabled എന്നതിന് കീഴിൽ $group തുറന്ന് ഒരെണ്ണം ഓൺ ചെയ്യുക.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'ശേഖരങ്ങളുടെ വരി ഓഫാക്കിയിരിക്കുകയാണ്. ഇത് കാണിക്കാൻ \'വരികൾ\' എന്നതിലേക്ക് പോയി, $disabled എന്നതിന് കീഴിൽ $group തുറന്ന് ഓണാക്കുക.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ഹോമിൽ ശേഖരങ്ങളുടെ വരി കാണാൻ ആദ്യം $setting ഓണാക്കുക. തുടർന്ന് \'വരികൾ\' എന്നതിലേക്ക് പോയി, $disabled എന്നതിന് കീഴിൽ $group തുറന്ന് ഓണാക്കുക.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'കുട്ടികളുടെ മോഡ് ഈ വരികൾ ഹോമിൽ നിന്ന് ഒഴിവാക്കുന്നതിനാൽ ഈ ക്രമീകരണങ്ങൾ മാറ്റം വരുത്തില്ല.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'വരികളിൽ $disabled എന്നതിന് കീഴെ ഒരു വരി ഓണാക്കുക';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting ഓണാക്കുക, തുടർന്ന് വരികൾ എന്നതിൽ ഒരു വരി ഓണാക്കുക';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'കുട്ടികളുടെ മോഡ് ഇത് ഹോമിൽ നിന്ന് മറയ്ക്കുന്നു';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'കാണിക്കാൻ സംഗീതമില്ല, അതിനാൽ ഹോമിൽ ഈ വരികൾ കാണിക്കില്ല.';

  @override
  String get settingsPreviewRowsEmpty =>
      'ഈ വരികളിൽ കാണിക്കാൻ ഒന്നുമില്ല, അതിനാൽ ഹോം അവ ഒഴിവാക്കുന്നു.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'കാണിക്കാൻ ശേഖരങ്ങളില്ല, അതിനാൽ ഹോമിൽ ഈ വരി കാണിക്കില്ല.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      '\'വരികൾ\' എന്നതിൽ ചേർത്ത ഒറ്റ ശേഖരത്തിന്റെ വരികളിൽ മാത്രമേ ഇത് മാറ്റം വരുത്തൂ. ശേഖരങ്ങളുടെ വരി പഴയതുപോലെ തന്നെയിരിക്കും.';

  @override
  String get settingsPreviewSaved => 'സംരക്ഷിച്ചു';

  @override
  String get smartSearch => 'സ്മാർട്ട് തിരയൽ';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr ലെ സ്മാർട്ട് തിരയൽ';
  }

  @override
  String get calendar => 'കലണ്ടർ';

  @override
  String get showCalendarButton => 'കലണ്ടർ ബട്ടൺ കാണിക്കുക';

  @override
  String get showCalendarButtonSubtitle =>
      'വരാനിരിക്കുന്ന എപ്പിസോഡുകളുടെയും സിനിമകളുടെയും കലണ്ടർ നാവിഗേഷൻ ബാറിൽ കാണിക്കുക';

  @override
  String get calendarFullCalendar => 'മുഴുവൻ കലണ്ടർ';

  @override
  String get calendarUpcoming => 'വരാനിരിക്കുന്നവ';

  @override
  String get calendarRecentlyAired => 'അടുത്തിടെ സംപ്രേഷണം ചെയ്തവ';

  @override
  String get calendarRemindMe => 'എന്നെ ഓർമ്മിപ്പിക്കുക';

  @override
  String get calendarReminderSet => 'ഓർമ്മപ്പെടുത്തൽ സജ്ജമാക്കി';

  @override
  String get calendarReminderFailed => 'ഓർമ്മപ്പെടുത്തൽ സേവ് ചെയ്യാനായില്ല';

  @override
  String get calendarReadyToWatch => 'കാണാൻ തയ്യാറാണ്';

  @override
  String get calendarComingUpThisWeek => 'ഈ ആഴ്ച വരാനിരിക്കുന്നവ';

  @override
  String get calendarNothingUpcoming => 'ഉടനെ ഒന്നും വരാനില്ല';

  @override
  String get calendarNothingRecent =>
      'അടുത്ത കാലത്തൊന്നും സംപ്രേഷണം ചെയ്തിട്ടില്ല';

  @override
  String get calendarEmptyDay => 'ഈ ദിവസം ഒന്നുമില്ല';

  @override
  String get calendarStartsIn => 'ആരംഭിക്കാൻ';

  @override
  String get calendarUnitDays => 'ദിവസം';

  @override
  String get calendarUnitHours => 'മണിക്കൂർ';

  @override
  String get calendarUnitMinutes => 'മിനിറ്റ്';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $time ന്';
  }

  @override
  String get calendarAllDay => 'ദിവസം മുഴുവൻ';

  @override
  String get calendarBadgeSeriesPremiere => 'പരമ്പരയുടെ പ്രീമിയർ';

  @override
  String get calendarBadgeSeasonPremiere => 'പുതിയ സീസൺ';

  @override
  String get calendarBadgeSeasonFinale => 'ഫിനാലെ';

  @override
  String get calendarBadgeMidseasonFinale => 'മിഡ്-സീസൺ ഫിനാലെ';

  @override
  String get calendarBadgeSeriesFinale => 'പരമ്പരയുടെ അവസാന എപ്പിസോഡ്';

  @override
  String get calendarBadgeNew => 'പുതിയത്';

  @override
  String get calendarStatusInLibrary => 'ലൈബ്രറിയിലുണ്ട്';

  @override
  String get calendarNotMonitored => 'നിരീക്ഷിക്കുന്നില്ല';

  @override
  String get calendarMovieDetails => 'സിനിമയുടെ വിവരങ്ങൾ';

  @override
  String get calendarProblemAdminsOnly =>
      'ഈ സെർവറിൽ കലണ്ടർ അഡ്മിനുകൾക്ക് മാത്രമായി പരിമിതപ്പെടുത്തിയിരിക്കുന്നു.';

  @override
  String get calendarProblemNeedsSeerr =>
      'കലണ്ടർ ലോഡ് ചെയ്യുന്നതിന് മുമ്പ് ഒരു അഡ്മിൻ Moonfin ലെ Seerr ൽ സൈൻ ഇൻ ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String get calendarProblemNotConfigured =>
      'ഇതുവരെ Sonarr അല്ലെങ്കിൽ Radarr സെർവർ ലിങ്ക് ചെയ്തിട്ടില്ല.';

  @override
  String get calendarProblemFailed => 'കലണ്ടർ ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get calendarSettingsSubtitle =>
      'കലണ്ടറിന്റെ ശൈലി, ഫിൽട്ടറുകൾ, പ്രവർത്തനങ്ങൾ';

  @override
  String get calendarSettingsView => 'കാണുക';

  @override
  String get calendarSettingsStyle => 'കലണ്ടർ ശൈലി';

  @override
  String get calendarSettingsStyleDescription =>
      'കലണ്ടർ ബട്ടൺ തുറക്കുമ്പോൾ കാണേണ്ടത്. രണ്ടിലും ഒരു ബട്ടൺ അമർത്തിയാൽ മുഴുവൻ മാസവും കാണാം.';

  @override
  String get calendarSettingsStyleAgenda => 'അജണ്ട';

  @override
  String get calendarSettingsStyleCountdown => 'കൗണ്ട്ഡൗൺ';

  @override
  String get calendarSettingsWeekStart => 'ആഴ്ച ആരംഭിക്കുന്നത്';

  @override
  String get calendarSettingsWhatShows => 'കാണിക്കുന്നവ';

  @override
  String get calendarSettingsScope => 'കാണിക്കുക';

  @override
  String get calendarSettingsScopeDescription =>
      'പ്രിയപ്പെട്ടവയിൽ ചേർത്തതോ കാണാൻ തുടങ്ങിയതോ ആയ പരമ്പരകൾ മാത്രം \'എന്റെ പരമ്പരകൾ\' കാണിക്കുന്നു';

  @override
  String get calendarSettingsScopeEverything => 'എല്ലാം';

  @override
  String get calendarSettingsScopeMyShows => 'എന്റെ പരമ്പരകൾ';

  @override
  String get calendarSettingsUnmonitored => 'നിരീക്ഷിക്കാത്തവയും ഉൾപ്പെടുത്തുക';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'ഡൗൺലോഡ് ചെയ്യാൻ Sonarr, Radarr എന്നിവയിൽ സജ്ജമാക്കിയിട്ടില്ലാത്ത എപ്പിസോഡുകളും സിനിമകളും കൂടി കാണിക്കുക';

  @override
  String get calendarSettingsSpecials => 'വിശേഷങ്ങൾ';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'എക്സ്ട്രാകളും അവധിക്കാല സ്പെഷ്യലുകളും പോലുള്ള സീസൺ 0 എപ്പിസോഡുകൾ';

  @override
  String get calendarSettingsBadges => 'പ്രീമിയർ, ഫിനാലെ ടാഗുകൾ';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'പ്രീമിയറുകൾ, ഫിനാലെകൾ, പുതിയ സീസണുകൾ എന്നിവ അടയാളപ്പെടുത്തുക';

  @override
  String get calendarSettingsColorBy => 'നിറത്തിന്റെ അടിസ്ഥാനം';

  @override
  String get calendarSettingsColorByDescription =>
      'തരം എപ്പിസോഡുകളെയും സിനിമകളെയും വേർതിരിക്കുന്നു. അവസ്ഥ നിങ്ങളുടെ ലൈബ്രറിയിലുള്ളവ, വരാനിരിക്കുന്നവ, ലഭ്യമല്ലാത്തവ എന്നിവ കാണിക്കുന്നു.';

  @override
  String get calendarSettingsColorByType => 'ടൈപ്പ് ചെയ്യുക';

  @override
  String get calendarSettingsImageType => 'കാർഡ് ചിത്രം';

  @override
  String get calendarSettingsImageTypeDescription =>
      'കൗണ്ട്ഡൗൺ വരികളിലെ ചിത്രം';

  @override
  String get calendarSettingsSpoilerSafe => 'സ്പോയിലർ സുരക്ഷിതം';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'നിങ്ങൾ കാണാൻ ബാക്കിയുള്ള പരമ്പരകളുടെ എപ്പിസോഡ് പേരുകളും ചിത്രങ്ങളും മറയ്ക്കുക';

  @override
  String get calendarSettingsActions => 'പ്രവർത്തനങ്ങൾ';

  @override
  String get calendarSettingsSelectAction => 'ഒരു ഇനം തിരഞ്ഞെടുക്കുമ്പോൾ';

  @override
  String get calendarSettingsSelectActionDescription =>
      'നിങ്ങളുടെ ലൈബ്രറിയിൽ ഇതിനകം ഉള്ള ഒന്നിൽ OK അമർത്തുമ്പോഴോ ടാപ്പ് ചെയ്യുമ്പോഴോ സംഭവിക്കുന്നത്';

  @override
  String get calendarSettingsSelectDetails => 'വിവരങ്ങൾ തുറക്കുക';

  @override
  String get calendarSettingsSelectPlay => 'ലൈബ്രറിയിലുണ്ടെങ്കിൽ പ്ലേ ചെയ്യുക';

  @override
  String get calendarSettingsRequestButton => 'അഭ്യർത്ഥന ബട്ടൺ';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'ലഭ്യമല്ലാത്ത സിനിമകളിലും സീസണുകളിലും Seerr അഭ്യർത്ഥന ബട്ടൺ കാണിക്കുക';

  @override
  String get calendarSettingsReminders => 'ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'നിങ്ങളുടെ ലൈബ്രറിയിൽ ഒരു ഉള്ളടക്കം എത്തുമ്പോൾ അറിയിപ്പ് അയയ്ക്കുന്ന \'എന്നെ ഓർമ്മിപ്പിക്കുക\' ബട്ടൺ കാണിക്കുക';

  @override
  String get calendarRowSeeAll => '\'എല്ലാം കാണുക\' കാർഡ്';

  @override
  String get calendarRowSeeAllSubtitle =>
      'വരാനിരിക്കുന്ന വരികളുടെ അവസാനം കലണ്ടർ തുറക്കുന്ന ഒരു കാർഡ് നൽകുക';

  @override
  String get showNextAirDate => 'അവസാനം അടുത്ത സംപ്രേഷണ തീയതി';

  @override
  String get showNextAirDateSubtitle =>
      'അടുത്ത എപ്പിസോഡ് നിങ്ങളുടെ ലൈബ്രറിയിൽ എത്തിയിട്ടില്ലെങ്കിൽ, എപ്പിസോഡ് അവസാനിക്കുമ്പോഴുള്ള കാർഡിൽ അത് എപ്പോൾ സംപ്രേഷണം ചെയ്യുമെന്ന് കാണിക്കും';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours അൺലോക്ക് ചെയ്തു';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തവണ കൂടി അമർത്തുക',
      one: '$count തവണ കൂടി അമർത്തുക',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തവണ കൂടി ടാപ്പ് ചെയ്യുക',
      one: '$count തവണ കൂടി ടാപ്പ് ചെയ്യുക',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'പ്ലേ ചെയ്യുക';

  @override
  String get afterHoursLeaderboards => 'ലീഡർബോർഡുകൾ';

  @override
  String get afterHoursTop3 => 'മികച്ച 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server ൽ നിന്നുള്ള സ്കോറുകൾ';
  }

  @override
  String get afterHoursScoresOnDevice => 'ഈ ഉപകരണത്തിലെ സ്കോറുകൾ';

  @override
  String get afterHoursGameOver => 'ഗെയിം ഓവർ';

  @override
  String afterHoursNewRank(int rank) {
    return 'ബോർഡിൽ പുതിയ #$rank സ്ഥാനം';
  }

  @override
  String get afterHoursPlayAgain => 'വീണ്ടും കളിക്കുക';

  @override
  String get afterHoursBackToArcade => 'ആർക്കേഡിലേക്ക് മടങ്ങുക';

  @override
  String get afterHoursArcade => 'ആർക്കേഡ്';

  @override
  String get afterHoursLandscapeNote =>
      'കളിക്കുമ്പോൾ സ്ക്രീൻ ലാൻഡ്സ്കേപ്പിലേക്ക് തിരിയും';

  @override
  String get afterHoursTouch => 'ടച്ച്';

  @override
  String get afterHoursNewTag => 'പുതിയത്';

  @override
  String get afterHoursNoScores => 'ഇതുവരെ സ്കോറുകളൊന്നുമില്ല';

  @override
  String get afterHoursPerfect => 'പെർഫെക്റ്റ്';

  @override
  String get afterHoursBoxSet => 'ബോക്സ് സെറ്റ്';

  @override
  String get afterHoursBufferRun => 'ബഫർ റൺ';

  @override
  String get afterHoursBufferRunGenre =>
      'ഗ്രാവിറ്റി മാറുന്ന അവസാനമില്ലാത്ത റണ്ണർ';

  @override
  String get afterHoursBufferRunPitch =>
      'ലോഡിംഗ് സ്ക്രീനിലെ ആ ഓട്ടക്കാരന് ഒടുവിൽ പോകാനൊരിടമായി. ഡബിൾ ജമ്പിലൂടെയും ഗുരുത്വാകർഷണത്തിലൂടെയും അതിനെ സീലിംഗിലേക്ക് മറിക്കാം.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: ചാടുക, വായുവിൽ വീണ്ടും വശം മാറുക. താഴെ: സ്ലൈഡ്. സീലിംഗിൽ മുകളിലും താഴെയും മാറും.';

  @override
  String get afterHoursBufferRunTouch =>
      'ചാടാൻ ടാപ്പ്, മറിയാൻ വായുവിൽ വീണ്ടും. സ്ലൈഡ് ചെയ്യാൻ ഓടുന്ന വശത്തേക്ക് സ്വൈപ്പ്.';

  @override
  String get afterHoursFastForward => 'ഫാസ്റ്റ് ഫോർവേഡ്';

  @override
  String get afterHoursFastForwardGenre => 'മൂന്ന് പാതകളുള്ള റണ്ണർ';

  @override
  String get afterHoursFastForwardPitch =>
      'മൂന്ന് ലോബി ഇടനാഴികളിലൂടെയുള്ള ഒരു കുതിപ്പ്. താഴ്ന്ന തടസ്സങ്ങൾ ചാടിക്കടക്കുക, പോപ്കോൺ വണ്ടികൾ ആർക്കും വഴിമാറില്ലെന്ന് ഓർക്കുക.';

  @override
  String get afterHoursFastForwardRemote =>
      'മുകളിലേക്കും താഴേക്കും: പാത മാറ്റാം. OK: ചാടാം.';

  @override
  String get afterHoursFastForwardTouch =>
      'വരി മാറാൻ മുകളിലോ താഴെയോ സ്വൈപ്പ് ചെയ്യുക. ചാടാൻ ടാപ്പ് ചെയ്യുക.';

  @override
  String get afterHoursCableCrawl => 'കേബിൾ ക്രോൾ';

  @override
  String get afterHoursCableCrawlGenre => 'ഗ്രിഡ് ക്രോളർ';

  @override
  String get afterHoursCableCrawlPitch =>
      'TV ക്യാബിനറ്റിന്റെ പിന്നിലൂടെ ഒരു HDMI കേബിൾ നയിച്ച് സിഗ്നലിൽ പ്ലഗ് ചെയ്യുക. ഓരോ ബാർ ലഭിക്കുമ്പോഴും അതിന് നീളം കൂടും.';

  @override
  String get afterHoursCableCrawlRemote =>
      'ആരോ കീകൾ: തിരിയാം. കേബിൾ നിൽക്കില്ല.';

  @override
  String get afterHoursCableCrawlTouch => 'തിരിയാൻ സ്വൈപ്പ് ചെയ്യുക.';

  @override
  String get afterHoursCaseStack => 'കേസ് സ്റ്റാക്ക്';

  @override
  String get afterHoursCaseStackGenre => 'ഒറ്റ-ബട്ടൺ സ്റ്റാക്കർ';

  @override
  String get afterHoursCaseStackPitch =>
      'നിങ്ങളുടെ ലൈബ്രറിയിലെ ടൈറ്റിലുകളുടെ Blu-ray കേസുകൾ കൊണ്ട് ഷെൽഫ് ഉയരത്തിൽ ഒരു ടവർ പണിയുക. അരികിലൂടെ തള്ളിനിൽക്കുന്ന ഭാഗം മുറിച്ചുനീക്കപ്പെടും, അതിനാൽ അവ കൃത്യമായി മുകളിൽത്തന്നെ ഇറക്കുക.';

  @override
  String get afterHoursCaseStackRemote => 'കേസ് ഇടാൻ OK അമർത്തുക.';

  @override
  String get afterHoursCaseStackTouch => 'താഴെയിടാൻ എവിടെയും ടാപ്പ് ചെയ്യുക.';

  @override
  String get afterHoursPixelPurge => 'പിക്സൽ പർജ്';

  @override
  String get afterHoursPixelPurgeGenre => 'പാഡിൽ ബ്രേക്കർ';

  @override
  String get afterHoursPixelPurgePitch =>
      'മോശം എൻകോഡ് കാരണം ചിത്രം നിറയെ ചതുരക്കട്ടകളായ തകരാറുകളാണ്, അവ ഓരോ സെക്കൻഡിലും കുറച്ചുവീതം താഴേക്ക് ഇറങ്ങിവരുന്നു. സീക്ക് ബാറിൽ എത്തുന്നതിന് മുമ്പ് പ്ലേ ബട്ടൺ തട്ടിത്തെറിപ്പിച്ച് അവയെ മായ്ച്ചുകളയുക.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'സ്ക്രബ്ബർ നീക്കാൻ ഇടതും വലതും ബട്ടണുകൾ. ബോൾ തനിയെ നീങ്ങും.';

  @override
  String get afterHoursPixelPurgeTouch => 'സ്ക്രബ്ബർ നീക്കാൻ വലിച്ചിടുക.';

  @override
  String get afterHoursHowToPlay => 'കളിക്കേണ്ട വിധം';

  @override
  String get afterHoursStart => 'ആരംഭം';

  @override
  String get afterHoursBackToGame => 'കളിയിലേക്ക് മടങ്ങുക';

  @override
  String get afterHoursEnemies => 'ശത്രുക്കൾ';

  @override
  String get afterHoursObstacles => 'തടസ്സങ്ങൾ';

  @override
  String get afterHoursPowerups => 'പവർ-അപ്പുകൾ';

  @override
  String get afterHoursCastShieldLine => 'ഒരു ഇടി തടുക്കുന്ന കവചം.';

  @override
  String get afterHoursCastPointsLine => 'ഒന്നിന് 25 പോയിന്റ്.';

  @override
  String get afterHoursCastLagBat => 'ലാഗ് ബാറ്റ്';

  @override
  String get afterHoursCastLagBatLine =>
      'തലയുടെ ഉയരത്തിൽ പറന്നെത്തും. താഴെക്കൂടി സ്ലൈഡ് ചെയ്യുക.';

  @override
  String get afterHoursCastGremlin => 'സ്റ്റാറ്റിക് ഗ്രെംലിൻ';

  @override
  String get afterHoursCastGremlinLine =>
      'തറയിലോ മേൽക്കൂരയിലോ ചാടി വരും. മുകളിലൂടെ ചാടുക.';

  @override
  String get afterHoursCastCable => 'കേബിൾ ചുരുൾ';

  @override
  String get afterHoursCastCableLine =>
      'തറയിലോ മേൽക്കൂരയിലോ താഴ്ന്നുകിടക്കും. ചാടി കടക്കുക.';

  @override
  String get afterHoursCastBanner => 'ബഫറിംഗ് ബാനർ';

  @override
  String get afterHoursCastBannerLine =>
      'ബോർഡിനടിയിലൂടെ സ്ലൈഡ് ചെയ്യുക. തൂൺ മറുവശത്ത് മതിലാണ്.';

  @override
  String get afterHoursCastSkipIntro => 'ഇൻട്രോ ഒഴിവാക്കുക';

  @override
  String get afterHoursCastSkipIntroLine =>
      'എന്തിനെയും തകർക്കുന്ന മൂന്ന് സെക്കൻഡ് കുതിപ്പ്.';

  @override
  String get afterHoursCastPopcorn => 'പോപ്കോൺ';

  @override
  String get afterHoursCastRollingReel => 'അഴിഞ്ഞ റീൽ';

  @override
  String get afterHoursCastRollingReelLine =>
      'ഓടുന്നതിലും വേഗത്തിൽ പാതയിലൂടെ ഉരുളും. ചാടി കടക്കുക.';

  @override
  String get afterHoursCastUsher => 'അറ്റൻഡർ';

  @override
  String get afterHoursCastUsherLine => 'നേരെ നടന്നുവന്ന് ഒരിക്കൽ പാത മാറും.';

  @override
  String get afterHoursCastVelvetRope => 'വെൽവെറ്റ് കയർ';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'താഴ്ന്നതാണ്. ചാടുകയോ പാത മാറുകയോ ചെയ്യുക.';

  @override
  String get afterHoursCastPopcornCart => 'പോപ്കോൺ വണ്ടി';

  @override
  String get afterHoursCastPopcornCartLine =>
      'ചാടാൻ ഉയരം കൂടുതലാണ്. പാത മാറുക.';

  @override
  String get afterHoursCastFrontRowPass => 'മുൻനിര പാസ്';

  @override
  String get afterHoursCastMagnet => 'കാന്തം';

  @override
  String get afterHoursCastMagnetLine =>
      '8 സെക്കൻഡ് എല്ലാ പാതകളിലെയും ടിക്കറ്റുകൾ ആകർഷിക്കും.';

  @override
  String get afterHoursCastTicket => 'ടിക്കറ്റ്';

  @override
  String get afterHoursCastBug => 'തടസ്സ ബഗ്';

  @override
  String get afterHoursCastBugLine => 'ക്രമമില്ലാതെ അലഞ്ഞുതിരിയും.';

  @override
  String get afterHoursCastTangle => 'കുരുക്ക്';

  @override
  String get afterHoursCastTangleLine => 'പ്ലഗിനെ പതുക്കെ പിന്തുടരും.';

  @override
  String get afterHoursCastStatic => 'സ്ഥിരം';

  @override
  String get afterHoursCastStaticLine =>
      'നിർജീവ കള്ളി. ഓരോ മൂന്നാം സിഗ്നലിനും ഒരെണ്ണം വരും.';

  @override
  String get afterHoursCastBrick => 'പവർ ബ്രിക്ക്';

  @override
  String get afterHoursCastBrickLine => 'ഓരോ അഞ്ചാം സിഗ്നലിനും 2×2 ബ്ലോക്ക്.';

  @override
  String get afterHoursCastGhost => 'പ്രേതം';

  @override
  String get afterHoursCastGhostLine =>
      '5 സെക്കൻഡ് അരിക് ഒഴികെ എന്തിലൂടെയും കടന്നുപോകാം.';

  @override
  String get afterHoursCastSnip => 'കട്ട്';

  @override
  String get afterHoursCastSnipLine =>
      'ബോണസ് പോയിന്റിനായി കേബിൾ പകുതിയായി മുറിക്കും.';

  @override
  String get afterHoursCastSignal => 'സിഗ്നൽ';

  @override
  String get afterHoursCastSignalLine => 'പോയിന്റുകൾ, ഒപ്പം 2 അധിക ഭാഗങ്ങളും.';

  @override
  String get afterHoursCastShelfCat => 'ഷെൽഫ് പൂച്ച';

  @override
  String get afterHoursCastShelfCatLine => 'വരുന്ന കേസിനെ തട്ടി വേഗം കൂട്ടും.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray കേസ്';

  @override
  String get afterHoursCastBluCaseLine =>
      'ലൈബ്രറിയിലെ ഒരു ശീർഷകം. അധിക ഭാഗം മുറിച്ചുമാറ്റും.';

  @override
  String get afterHoursCastSteelbook => 'സ്റ്റീൽബുക്ക്';

  @override
  String get afterHoursCastSteelbookLine =>
      'ഓരോ പത്താം കേസും. വളരെ വേഗത്തിൽ തെന്നിനീങ്ങും.';

  @override
  String get afterHoursCastPerfect => 'കൃത്യമായ വീഴ്ച';

  @override
  String get afterHoursCastPerfectLine =>
      'കൃത്യമായി വെച്ചാൽ അടുക്കിന് അൽപം വീതി കൂടും.';

  @override
  String get afterHoursCastBoxSet => 'ബോക്സ് സെറ്റ്';

  @override
  String get afterHoursCastBoxSetLine =>
      'തുടർച്ചയായി 3 കൃത്യമായ വീഴ്ചകൾ വീതി നന്നായി കൂട്ടും.';

  @override
  String get afterHoursCastDeadPixel => 'ഡെഡ് പിക്സൽ';

  @override
  String get afterHoursCastDeadPixelLine =>
      'മാഞ്ഞ ബ്ലോക്കിൽ നിന്ന് വീഴും. പിടിച്ചാൽ സ്ക്രബ്ബർ ചുരുങ്ങും.';

  @override
  String get afterHoursCastMacroblock => 'മാക്രോബ്ലോക്ക്';

  @override
  String get afterHoursCastMacroblockLine => 'ഒരു തവണ തട്ടിയാൽ മായും.';

  @override
  String get afterHoursCastKeyframe => 'കീഫ്രെയിം';

  @override
  String get afterHoursCastKeyframeLine => '3 തവണ തട്ടണം. പവർ-അപ്പ് വീഴും.';

  @override
  String get afterHoursCastHdrLine =>
      '8 സെക്കൻഡ് സ്ക്രബ്ബറിന് ഇരട്ടി വീതിയാകും.';

  @override
  String get afterHoursCastBufferNet => 'ബഫർ';

  @override
  String get afterHoursCastBufferNetLine =>
      'സ്ക്രബ്ബറിനു താഴെ ഒരു തവണ രക്ഷിക്കുന്ന വല.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'ചാടാൻ ടാപ്പ്, മറിയാൻ വായുവിൽ വീണ്ടും. സ്ലൈഡ് ചെയ്യാൻ നിങ്ങളുടെ വശത്തേക്ക് സ്വൈപ്പ്.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'സ്ക്രബ്ബർ നീക്കാൻ ഇടതും വലതും ഉപയോഗിക്കുക.';

  @override
  String get remoteMediaNotificationTitle => 'റിമോട്ട് പ്ലേബാക്ക് അറിയിപ്പ്';

  @override
  String get remoteMediaNotificationSubtitle =>
      'മറ്റൊരു ഉപകരണത്തിൽ കാണുമ്പോൾ സിസ്റ്റം മീഡിയ നിയന്ത്രണങ്ങൾ കാണിക്കുക';

  @override
  String get remoteActivityWatching => 'Moonfin ൽ കാണുന്നു';

  @override
  String get remoteActivityListening => 'Moonfin ൽ കേൾക്കുന്നു';

  @override
  String get clickpadSeeking => 'ക്ലിക്ക്പാഡ് സീക്കിംഗ് അനുവദിക്കുക';

  @override
  String get clickpadSeekingDescription =>
      'ഇടത്, വലത്, ടച്ച്പാഡ് സ്വൈപ്പുകൾ എപ്പോൾ സീക്ക് ചെയ്യാമെന്ന് നിശ്ചയിക്കുന്നു. അല്ലാത്തപക്ഷം ആദ്യത്തേത് നിയന്ത്രണങ്ങൾ കാണിക്കും.';

  @override
  String get clickpadSeekingControlsVisible => 'നിയന്ത്രണങ്ങൾ കാണിക്കുമ്പോൾ';

  @override
  String get clickpadSeekingPausedOnly => 'പോസ് ചെയ്തിരിക്കുമ്പോൾ മാത്രം';

  @override
  String get topNavbarStyle => 'ടോപ്പ് ബാർ ശൈലി';

  @override
  String get topNavbarStyleClassic => 'ക്ലാസിക്';

  @override
  String get topNavbarStyleTabline => 'ടാബ് ലൈൻ';

  @override
  String get topNavbarStyleAtlas => 'അറ്റ്ലസ്';

  @override
  String get topNavbarStyleClassicHint => 'സാധാരണ ടോപ്പ് ബാർ';

  @override
  String get topNavbarStyleTablineHint =>
      'പശ്ചാത്തലമില്ലാതെ അടിവരയുള്ള ടെക്സ്റ്റ് ടാബുകൾ';

  @override
  String get topNavbarStyleAtlasHint =>
      'ടാബുകൾ കുറുക്കുവഴികളും ചിത്രങ്ങളുമുള്ള പാനൽ തുറക്കും';

  @override
  String get sidebarStyle => 'സൈഡ് ബാർ ശൈലി';

  @override
  String get sidebarStyleClassic => 'ക്ലാസിക്';

  @override
  String get sidebarStyleReel => 'റീൽ';

  @override
  String get sidebarStyleMosaic => 'മൊസൈക്ക്';

  @override
  String get sidebarStyleClassicHint => 'സാധാരണ സൈഡ് ബാർ';

  @override
  String get sidebarStyleReelHint => 'വിഭാഗങ്ങളിലൂടെ തിരിയുന്ന ചക്രം';

  @override
  String get sidebarStyleMosaicHint => 'ലൈബ്രറി ചിത്രങ്ങളടങ്ങിയ ടൈലുകളുടെ പാനൽ';

  @override
  String navContinueIn(String section) {
    return 'തുടരുക: $section';
  }

  @override
  String navFeatured(String title) {
    return 'ഫീച്ചർ ചെയ്തത്: $title';
  }

  @override
  String get navOpenMenu => 'മെനു തുറക്കുക';

  @override
  String get navReelSwipeHint =>
      'തിരിക്കാൻ സ്വൈപ്പ് ചെയ്യുക, പോകാൻ നടുവിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'നിങ്ങൾക്ക് $genres ഇഷ്ടമായതിനാൽ';
  }

  @override
  String get siloSectionBecauseYouWatched => 'നിങ്ങൾ കണ്ടതിന്റെ അടിസ്ഥാനത്തിൽ';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'നിങ്ങൾ $title കണ്ടതിനാൽ';
  }

  @override
  String get siloSectionForYou => 'നിങ്ങൾക്കായി';

  @override
  String get siloSectionHiddenGems => 'അധികം അറിയപ്പെടാത്ത മികച്ചവ';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'നിങ്ങളുടെ ലൈബ്രറിയിലെ മികച്ച റേറ്റിംഗുള്ളവ';

  @override
  String get siloSectionNextInYourSeries => 'നിങ്ങളുടെ പരമ്പരയിലെ അടുത്തത്';

  @override
  String get siloSectionPickedFromYourHistory =>
      'നിങ്ങൾ കണ്ടവയിൽ നിന്ന് തിരഞ്ഞെടുത്തവ';

  @override
  String get siloSectionPopularOnServer => 'ഈ സെർവറിൽ ജനപ്രിയമായവ';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'നിങ്ങളെപ്പോലുള്ള പ്രൊഫൈലുകൾ ഇഷ്ടപ്പെട്ടവ';

  @override
  String get siloSectionRandomPicks => 'ക്രമരഹിത തിരഞ്ഞെടുപ്പുകൾ';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'അടുത്തിടെ ചേർത്ത ഓഡിയോബുക്കുകൾ';

  @override
  String get siloSectionRecentlyAddedEbooks => 'അടുത്തിടെ ചേർത്ത ഇ-ബുക്കുകൾ';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library ൽ അടുത്തിടെ ചേർത്തവ';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'അടുത്തിടെ ചേർത്ത മാംഗ';

  @override
  String get siloSectionRecentlyAddedMovies => 'അടുത്തിടെ ചേർത്ത സിനിമകൾ';

  @override
  String get siloSectionRecentlyAddedTv => 'അടുത്തിടെ ചേർത്ത TV പരമ്പരകൾ';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'അടുത്തിടെ പുറത്തിറങ്ങിയ ഓഡിയോബുക്കുകൾ';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'അടുത്തിടെ പുറത്തിറങ്ങിയ ഇ-ബുക്കുകൾ';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library ൽ അടുത്തിടെ പുറത്തിറങ്ങിയ എപ്പിസോഡുകൾ';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library ൽ അടുത്തിടെ പുറത്തിറങ്ങിയവ';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'അടുത്തിടെ പുറത്തിറങ്ങിയ മാംഗ';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'അടുത്തിടെ പുറത്തിറങ്ങിയ സിനിമകൾ';

  @override
  String get siloSectionRecommendedForYou => 'നിങ്ങൾക്കുള്ള നിർദ്ദേശങ്ങൾ';

  @override
  String get siloSectionReturningShows => 'തിരിച്ചെത്തുന്ന പരമ്പരകൾ';

  @override
  String get siloSectionSeasonalChristmasClassics => 'ക്രിസ്മസ് ക്ലാസിക്കുകൾ';

  @override
  String get siloSectionSeasonalChristmasComedies => 'ക്രിസ്മസ് കോമഡികൾ';

  @override
  String get siloSectionSeasonalChristmasFamily => 'കുടുംബ ക്രിസ്മസ്';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'ക്രിസ്മസിലെ പ്രിയപ്പെട്ടവ';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark ക്രിസ്മസ്';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'ക്രിസ്മസ് റൊമാന്റിക് കോമഡികൾ';

  @override
  String get siloSectionSeasonalEasterFaith => 'ഈസ്റ്റർ കഥകൾ';

  @override
  String get siloSectionSeasonalEasterFamily => 'ഈസ്റ്റർ സിനിമകൾ';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'കുടുംബത്തിന് പ്രിയപ്പെട്ടവ';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'കുടുംബ സിനിമാരാത്രി';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'ആനിമേറ്റഡ് ഹാലോവീൻ';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'കുടുംബ ഹാലോവീൻ';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'ഹാലോവീൻ പ്രിയപ്പെട്ടവ';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'ഹാലോവീൻ ഹൊറർ';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ഹാലോവീൻ TV';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'പുതുവത്സര സിനിമകൾ';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'ശനിയാഴ്ച രാവിലത്തെ കാർട്ടൂണുകൾ';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'ശനിയാഴ്ച രാവിലത്തെ പ്രിയപ്പെട്ടവ';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90-കളിലെ ശനിയാഴ്ച പ്രഭാതങ്ങൾ';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'ഐറിഷ് സിനിമകൾ';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'ഐറിഷ് TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'വേനൽക്കാല ബ്ലോക്ക്ബസ്റ്ററുകൾ';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'ക്ലാസിക് വേനൽക്കാല സിനിമകൾ';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'വേനൽക്കാല ഓർമ്മകൾ';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'താങ്ക്സ്ഗിവിംഗ് സിനിമകൾ';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'മനസ്സു നിറയ്ക്കുന്ന പ്രിയപ്പെട്ടവ';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'വാലന്റൈൻസ് പ്രിയപ്പെട്ടവ';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'ക്ലാസിക് പ്രണയകഥകൾ';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'റൊമാന്റിക് ഡ്രാമകൾ';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'വാലന്റൈൻസ് റൊമാന്റിക് കോമഡികൾ';

  @override
  String get siloSectionSeasonalPicks => 'സീസണൽ തിരഞ്ഞെടുപ്പുകൾ';

  @override
  String siloSectionTopGenre(String genre) {
    return 'മികച്ച $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'ഇന്നത്തെ മികച്ച തിരഞ്ഞെടുപ്പുകൾ';

  @override
  String get siloSectionTopRated => 'മികച്ച റേറ്റിംഗുള്ളവ';

  @override
  String get siloSectionTopRatedMovies => 'മികച്ച റേറ്റിംഗുള്ള സിനിമകൾ';

  @override
  String get siloSectionTopRatedTv => 'മികച്ച റേറ്റിംഗുള്ള TV';

  @override
  String get siloSectionTrendingOnServer => 'സെർവറിൽ ട്രെൻഡിംഗ്';

  @override
  String get siloSectionTrendingThisWeek => 'ഈ ആഴ്ചത്തെ ട്രെൻഡിംഗ്';

  @override
  String get recordingsScopeMine => 'എന്റേത്';

  @override
  String get recordingsScopeEveryone => 'എല്ലാവരുടേതും';

  @override
  String get myRecordings => 'എന്റെ റെക്കോർഡിംഗുകൾ';

  @override
  String get myRecordingsEmpty =>
      'നിങ്ങൾ ഷെഡ്യൂൾ ചെയ്യുന്ന റെക്കോർഡിംഗുകൾ ഇവിടെ കാണിക്കും.';

  @override
  String get addToMyRecordings => 'എന്റെ റെക്കോർഡിംഗുകളിലേക്ക് ചേർക്കുക';

  @override
  String get addedToMyRecordings => 'എന്റെ റെക്കോർഡിംഗുകളിലേക്ക് ചേർത്തു';

  @override
  String get addSeriesToMyRecordings =>
      'പരമ്പര എന്റെ റെക്കോർഡിംഗുകളിലേക്ക് ചേർക്കുക';

  @override
  String ownerRecordingOne(String name) {
    return '$name ഇത് റെക്കോർഡ് ചെയ്യുന്നുണ്ട്';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first, $second എന്നിവർ ഇത് റെക്കോർഡ് ചെയ്യുന്നുണ്ട്';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'മറ്റ് $count ഉപയോക്താക്കൾ ഇത് റെക്കോർഡ് ചെയ്യുന്നുണ്ട്',
      one: 'മറ്റ് $count ഉപയോക്താവ് ഇത് റെക്കോർഡ് ചെയ്യുന്നുണ്ട്',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name ഉം ഇതിനായി കാത്തിരിക്കുന്നു';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first, $second എന്നിവരും ഇതിനായി കാത്തിരിക്കുന്നു';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'മറ്റ് $count ഉപയോക്താക്കളും ഇതിനായി കാത്തിരിക്കുന്നു',
      one: 'മറ്റ് $count ഉപയോക്താവും ഇതിനായി കാത്തിരിക്കുന്നു',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name ന്റെ \'എന്റെ റെക്കോർഡിംഗുകൾ\' എന്നതിലും ഇതുണ്ട്. റദ്ദാക്കിയാൽ എല്ലാവർക്കും ഇത് നിലയ്ക്കും.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first, $second എന്നിവരുടെ \'എന്റെ റെക്കോർഡിംഗുകൾ\' എന്നതിലും ഇതുണ്ട്. റദ്ദാക്കിയാൽ എല്ലാവർക്കും ഇത് നിലയ്ക്കും.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'മറ്റ് $count ഉപയോക്താക്കളുടെയും \'എന്റെ റെക്കോർഡിംഗുകൾ\' എന്നതിൽ ഇതുണ്ട്. റദ്ദാക്കിയാൽ എല്ലാവർക്കും ഇത് നിർത്തലാകും.',
      one:
          'മറ്റ് $count ഉപയോക്താവിന്റെയും \'എന്റെ റെക്കോർഡിംഗുകൾ\' എന്നതിൽ ഇതുണ്ട്. റദ്ദാക്കിയാൽ എല്ലാവർക്കും ഇത് നിർത്തലാകും.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name ന്റെ \'എന്റെ റെക്കോർഡിംഗുകൾ\' പട്ടികയിലും ഇതുണ്ട്. ഇല്ലാതാക്കിയാൽ ഇത് എല്ലാവരിൽ നിന്നും നീക്കം ചെയ്യും.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first, $second എന്നിവരുടെ \'എന്റെ റെക്കോർഡിംഗുകൾ\' പട്ടികയിലും ഇതുണ്ട്. ഇല്ലാതാക്കിയാൽ ഇത് എല്ലാവരിൽ നിന്നും നീക്കം ചെയ്യും.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'മറ്റ് $count ഉപയോക്താക്കളുടെയും \'എന്റെ റെക്കോർഡിംഗുകൾ\' എന്നതിൽ ഇതുണ്ട്. ഇല്ലാതാക്കിയാൽ എല്ലാവർക്കും ഇത് നീക്കം ചെയ്യപ്പെടും.',
      one:
          'മറ്റ് $count ഉപയോക്താവിന്റെയും \'എന്റെ റെക്കോർഡിംഗുകൾ\' എന്നതിൽ ഇതുണ്ട്. ഇല്ലാതാക്കിയാൽ എല്ലാവർക്കും ഇത് നീക്കം ചെയ്യപ്പെടും.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'സൂക്ഷിക്കുക';

  @override
  String get sharedCancelForEveryone => 'എല്ലാവർക്കുമായി റദ്ദാക്കുക';

  @override
  String get sharedDeleteForEveryone => 'എല്ലാവർക്കുമായി ഇല്ലാതാക്കുക';

  @override
  String get sharedSeriesChange =>
      'മറ്റ് ഉപയോക്താക്കളും ഈ പരമ്പര റെക്കോർഡ് ചെയ്യുന്നുണ്ട്. മാറ്റങ്ങൾ എല്ലാവർക്കും ബാധകമാകും.';

  @override
  String get sharedKeepAsIs => 'മാറ്റാതെ നിലനിർത്തുക';

  @override
  String get sharedChangeForEveryone => 'എല്ലാവർക്കുമായി മാറ്റുക';

  @override
  String get showOriginalTitle => 'യഥാർത്ഥ ടൈറ്റിൽ കാണിക്കുക';

  @override
  String get showOriginalTitleDetailsDescription =>
      'പ്രാദേശിക ടൈറ്റിലിൽ നിന്ന് വ്യത്യസ്തമാണെങ്കിൽ വിശദാംശ പേജുകളിൽ യഥാർത്ഥ ടൈറ്റിൽ കാണിക്കുക';

  @override
  String get showOriginalTitleLibraryDescription =>
      'പ്രാദേശിക ടൈറ്റിലിൽ നിന്ന് വ്യത്യസ്തമാണെങ്കിൽ ലൈബ്രറി ഇനങ്ങളിൽ യഥാർത്ഥ ടൈറ്റിൽ കാണിക്കുക';

  @override
  String get originalTitleModeOff => 'ഓഫ്';

  @override
  String get originalTitleModeReplace => 'യഥാർത്ഥ ടൈറ്റിൽ കാണിക്കുക';

  @override
  String get originalTitleModeSubtitle => 'ഉപശീർഷകമായി കാണിക്കുക';

  @override
  String get originalTitleModeParentheses => 'ബ്രാക്കറ്റിൽ കാണിക്കുക';

  @override
  String get readerLayoutSingle => 'ഒറ്റ പേജ്';

  @override
  String get readerLayoutTwoPage => 'ഇരട്ട പേജ്';

  @override
  String get readerLayoutVertical => 'ലംബം';

  @override
  String get readerRightToLeft => 'വലത്തുനിന്ന് ഇടത്തോട്ട് (മാംഗ)';

  @override
  String get readerLeftToRight => 'ഇടത്തുനിന്ന് വലത്തോട്ട്';

  @override
  String get readerThumbnails => 'ലഘുചിത്രങ്ങൾ';

  @override
  String get readerHighlight => 'ഹൈലൈറ്റ് ചെയ്യുക';

  @override
  String get readerHighlightSaved => 'ഹൈലൈറ്റ് സേവ് ചെയ്തു';

  @override
  String get readerTextSelected => 'ടെക്സ്റ്റ് തിരഞ്ഞെടുത്തു';

  @override
  String get readerSearchInDocument => 'ഡോക്യുമെന്റിൽ തിരയുക';

  @override
  String get readerContents => 'ഉള്ളടക്കം';

  @override
  String get readerHighlights => 'ഹൈലൈറ്റുകൾ';

  @override
  String get readerNoHighlights => 'ഇതുവരെ ഹൈലൈറ്റുകളില്ല';

  @override
  String get readerSettings => 'വായനാ ക്രമീകരണങ്ങൾ';

  @override
  String get readerThemeOriginal => 'ഒറിജിനൽ';

  @override
  String get readerThemePaper => 'പേപ്പർ';

  @override
  String get readerThemeQuiet => 'ശാന്തം';

  @override
  String get readerThemeCalm => 'ശാന്തം';

  @override
  String get readerThemeNight => 'രാത്രി';

  @override
  String get readerFontSystem => 'സിസ്റ്റം';

  @override
  String get readerFontSerif => 'സെരിഫ്';

  @override
  String get readerFontSans => 'സാൻസ്';

  @override
  String get readerFontMono => 'മോണോ';

  @override
  String get readerJustify => 'ജസ്റ്റിഫൈ';

  @override
  String get readerBold => 'ബോൾഡ്';

  @override
  String get readerScroll => 'സ്ക്രോൾ';

  @override
  String get readerInvertColors => 'നിറങ്ങൾ വിപരീതമാക്കുക';

  @override
  String get readerMarkRead => 'വായിച്ചതായി അടയാളപ്പെടുത്തുക';

  @override
  String get readerReload => 'വീണ്ടും ലോഡ് ചെയ്യുക';

  @override
  String get readerFontBook => 'പുസ്തകം';

  @override
  String get readerLinkFailed => 'ഈ ലിങ്ക് തുറക്കാനായില്ല';

  @override
  String get readerFitPage => 'മുഴുവൻ പേജ്';

  @override
  String get readerFitWidth => 'സ്ക്രീൻ വീതി';

  @override
  String get readerFitHeight => 'സ്ക്രീൻ ഉയരം';

  @override
  String get readerZoom => 'സൂം';

  @override
  String get readerReadNextIssue => 'അടുത്ത ലക്കം വായിക്കുക';

  @override
  String get readerPdfWrongPassword =>
      'നൽകിയ പാസ് വേഡ് ഉപയോഗിച്ച് ഈ PDF തുറക്കാനാവില്ല';

  @override
  String get shufflePickBadge => 'തിരഞ്ഞെടുക്കാൻ സഹായിക്കൂ';

  @override
  String shufflePickProgress(int current, int total) {
    return 'ചോദ്യം $current / $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current / $total';
  }

  @override
  String get shufflePickYourAnswers => 'നിങ്ങളുടെ ഉത്തരങ്ങൾ';

  @override
  String get shufflePickChange => 'മാറ്റുക';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ചോദ്യം $number';
  }

  @override
  String get shufflePickTypeTitle => 'സിനിമയോ പരമ്പരയോ?';

  @override
  String get shufflePickTypeSub =>
      'ഒന്ന് തിരഞ്ഞെടുക്കുക, അല്ലെങ്കിൽ ഏതെങ്കിലുമാകാം.';

  @override
  String get shufflePickMovie => 'സിനിമ';

  @override
  String get shufflePickShow => 'പരമ്പര';

  @override
  String get shufflePickEither => 'ഏതുമാകാം';

  @override
  String get shufflePickAnythingGoes => 'എന്തായാലും കുഴപ്പമില്ല';

  @override
  String get shufflePickMovieOrShow => 'സിനിമയോ പരമ്പരയോ';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString സിനിമകൾ',
      one: '$countString സിനിമ',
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
      other: '$countString പരമ്പരകൾ',
      one: '$countString പരമ്പര',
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
      other: '$countString ടൈറ്റിലുകൾ',
      one: '$countString ടൈറ്റിൽ',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'ഏത് ലൈബ്രറി?';

  @override
  String get shufflePickLibrarySubMovies =>
      'സിനിമകളുള്ള ലൈബ്രറികൾ മാത്രമാണ് ഇവിടെയുള്ളത്.';

  @override
  String get shufflePickLibrarySubShows =>
      'പരമ്പരകളുള്ള ലൈബ്രറികൾ മാത്രമാണ് ഇവിടെയുള്ളത്.';

  @override
  String get shufflePickLibrarySubBoth =>
      'സിനിമകളോ പരമ്പരകളോ ഉള്ള ലൈബ്രറികൾ മാത്രമാണ് ഇവിടെയുള്ളത്.';

  @override
  String get shufflePickAllLibraries => 'എല്ലാ ലൈബ്രറികളും';

  @override
  String get shufflePickGenreTitle => 'മനസ്സിൽ ഏതെങ്കിലും വിഭാഗമുണ്ടോ?';

  @override
  String get shufflePickGenreSub =>
      'ഒന്ന് തിരഞ്ഞെടുക്കുക, അല്ലെങ്കിൽ ഏതുമാകാം.';

  @override
  String get shufflePickAnyGenre => 'ഏത് വിഭാഗവും';

  @override
  String get shufflePickTimeTitle => 'എത്ര സമയമുണ്ട്?';

  @override
  String get shufflePickTimeSub =>
      'ആ സമയത്തിനുള്ളിൽ തീരുന്ന സിനിമകൾ മാത്രമേ തിരഞ്ഞെടുക്കൂ.';

  @override
  String get shufflePickTimeShort => '90 മിനിറ്റിൽ താഴെ';

  @override
  String get shufflePickTimeShortHint => 'വേഗം തീരുന്നത്';

  @override
  String get shufflePickTimeNormal => 'ഏകദേശം 2 മണിക്കൂർ';

  @override
  String get shufflePickTimeNormalHint => 'സാധാരണ ഒരു സിനിമാ രാത്രി';

  @override
  String get shufflePickTimeLong => 'ഒരു എപ്പിക് സിനിമ';

  @override
  String get shufflePickTimeLongHint => 'നീണ്ടവയും ആകാം';

  @override
  String get shufflePickDoesntMatter => 'ഏതായാലും മതി';

  @override
  String get shufflePickAnyLength => 'ഏത് ദൈർഘ്യവും';

  @override
  String get shufflePickSeenTitle => 'മുമ്പ് കണ്ടിട്ടുണ്ടോ?';

  @override
  String get shufflePickSeenSub =>
      'പുതിയവ തിരഞ്ഞെടുക്കാം, അല്ലെങ്കിൽ പ്രിയപ്പെട്ട പഴയതിലേക്ക് മടങ്ങാം.';

  @override
  String get shufflePickSomethingNew => 'പുതിയത്';

  @override
  String get shufflePickSomethingNewHint => 'ഇതുവരെ കാണാത്തത്';

  @override
  String get shufflePickRewatch => 'വീണ്ടും കാണാൻ';

  @override
  String get shufflePickRewatchHint => 'പഴയ പ്രിയപ്പെട്ടത്';

  @override
  String get shufflePickSeenOrNot => 'കണ്ടതോ കാണാത്തതോ';

  @override
  String get shufflePickProgressTitle => 'പുതിയതാണോ, അതോ കാണുന്നത് തുടരണോ?';

  @override
  String get shufflePickProgressSub =>
      'പുതിയൊരു പരമ്പര തുടങ്ങാം, അല്ലെങ്കിൽ പകുതിയിൽ നിർത്തിയത് തുടരാം.';

  @override
  String get shufflePickStartNew => 'പുതിയത് തുടങ്ങുക';

  @override
  String get shufflePickStartNewHint => 'ഇതുവരെ തുടങ്ങാത്ത പരമ്പരകൾ';

  @override
  String get shufflePickKeepWatching => 'കാണുന്നത് തുടരുക';

  @override
  String get shufflePickKeepWatchingHint => 'നിർത്തിയിടത്തു നിന്ന് തുടരാം';

  @override
  String get shufflePickNewOrStarted => 'പുതിയതോ തുടങ്ങിയതോ';

  @override
  String get shufflePickSurprise => 'സർപ്രൈസ്';

  @override
  String get shufflePickPicked => 'നിങ്ങൾക്കായി തിരഞ്ഞെടുത്തത്';

  @override
  String get shufflePickClosest => 'ഏറ്റവും യോജിച്ചത്';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'എല്ലാ ഉത്തരങ്ങളുമായും പൊരുത്തപ്പെടുന്ന ഒന്നും കണ്ടെത്താനായില്ല, അതിനാൽ ഈ തിരഞ്ഞെടുപ്പ് നിങ്ങളുടെ $answers എന്നീ ഉത്തരങ്ങൾ അവഗണിക്കുന്നു.',
      one:
          'എല്ലാ ഉത്തരങ്ങളുമായും പൊരുത്തപ്പെടുന്ന ഒന്നും കണ്ടെത്താനായില്ല, അതിനാൽ ഈ തിരഞ്ഞെടുപ്പ് നിങ്ങളുടെ $answers എന്ന ഉത്തരം അവഗണിക്കുന്നു.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'കണ്ടതാണോ എന്നത്';

  @override
  String get shufflePickRelaxProgress => 'പുതിയതോ തുടങ്ങിയതോ';

  @override
  String get shufflePickRelaxTime => 'സമയം';

  @override
  String get shufflePickRelaxGenre => 'വിഭാഗം';

  @override
  String get shufflePickRelaxLibrary => 'ലൈബ്രറി';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ഉം $second ഉം';
  }

  @override
  String get shufflePickMoreInfo => 'കൂടുതൽ വിവരങ്ങൾ';

  @override
  String get shufflePickNotThisOne => 'ഇതല്ല';

  @override
  String get shufflePickShuffleAgain => 'വീണ്ടും ഷഫിൾ ചെയ്യുക';

  @override
  String get shufflePickStartOver => 'വീണ്ടും തുടങ്ങുക';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString പൊരുത്തങ്ങളിൽ തിരഞ്ഞെടുപ്പ് $current',
      one: '$totalString പൊരുത്തത്തിൽ തിരഞ്ഞെടുപ്പ് $current',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ഇവയും യോജിക്കും';

  @override
  String get shufflePickInProgress => 'തുടങ്ങിയത്';

  @override
  String get shufflePickNothing => 'തിരഞ്ഞെടുക്കാൻ ഒന്നുമില്ല';

  @override
  String get shufflePickLoadFailed => 'സെർവറിൽ നിന്ന് ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get subtitleSyncTitle => 'ഓഡിയോയുമായി സിങ്ക് ചെയ്യുക';

  @override
  String get subtitleSyncAction => 'സിങ്ക് ചെയ്യുക';

  @override
  String get subtitleSyncReset => 'സമയക്രമം പുനഃസജ്ജമാക്കുക';

  @override
  String get subtitleSyncOriginalTiming => 'യഥാർത്ഥ സമയക്രമം';

  @override
  String get subtitleSyncHint =>
      'സെർവർ ഓഡിയോ കേട്ട് അതിനനുസരിച്ച് സബ്ടൈറ്റിലുകൾ ക്രമീകരിക്കും. ദൈർഘ്യമേറിയ വീഡിയോകളിൽ ഇതിന് ഏതാനും മിനിറ്റുകൾ എടുത്തേക്കാം.';

  @override
  String get subtitleSyncQueued => 'സെർവറിനായി കാത്തിരിക്കുന്നു';

  @override
  String get subtitleSyncAnalyzing => 'ഓഡിയോ കേൾക്കുന്നു';

  @override
  String get subtitleSyncMatching => 'സബ്ടൈറ്റിലുകൾ പൊരുത്തപ്പെടുത്തുന്നു';

  @override
  String get subtitleSyncAlreadySynced =>
      'സബ്ടൈറ്റിലുകൾ ഇതിനകം ഓഡിയോയുമായി പൊരുത്തപ്പെടുന്നുണ്ട്.';

  @override
  String get subtitleSyncNoMatch =>
      'ഈ സബ്ടൈറ്റിലുകൾ ഓഡിയോയുമായി പൊരുത്തപ്പെടുന്നില്ല. ഇവ മറ്റൊരു റിലീസിന്റേതായിരിക്കാം.';

  @override
  String get subtitleSyncNoAudio =>
      'ഈ വീഡിയോയുടെ ഓഡിയോ സെർവറിന് വായിക്കാൻ കഴിയില്ല.';

  @override
  String get subtitleSyncUnavailable =>
      'സെർവറിന് ഇപ്പോൾ സബ്ടൈറ്റിലുകൾ സിങ്ക് ചെയ്യാൻ കഴിയില്ല. കുറച്ച് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get subtitleSyncChanged =>
      'സിങ്ക് ചെയ്യുന്നതിനിടെ സബ്ടൈറ്റിലുകൾ മാറി. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get subtitleSyncFailed => 'സബ്ടൈറ്റിലുകൾ സിങ്ക് ചെയ്യാനായില്ല.';

  @override
  String get subtitleSyncResetDone => 'യഥാർത്ഥ സമയക്രമം പുനഃസ്ഥാപിച്ചു.';

  @override
  String get subtitleSyncError =>
      'സെർവറിലെ സബ്ടൈറ്റിൽ സിങ്കുമായി ബന്ധപ്പെടാനായില്ല.';

  @override
  String get subtitleSyncForbidden =>
      'ഈ അക്കൗണ്ടിന് സബ്ടൈറ്റിലുകൾ സിങ്ക് ചെയ്യാൻ കഴിയില്ല.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'സിങ്ക് ചെയ്തു ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'സെർവർ ഇപ്പോഴും സിങ്ക് ചെയ്തുകൊണ്ടിരിക്കുകയാണ്. അടുത്ത തവണ സബ്ടൈറ്റിലുകൾ ലോഡ് ചെയ്യുമ്പോൾ പുതിയ സമയം കാണാം.';

  @override
  String get favoriteMoviesRow => 'പ്രിയപ്പെട്ട സിനിമകൾ';

  @override
  String get favoriteSeriesRow => 'പ്രിയപ്പെട്ട പരമ്പരകൾ';

  @override
  String get favoriteEpisodesRow => 'പ്രിയപ്പെട്ട എപ്പിസോഡുകൾ';

  @override
  String get favoritePeopleRow => 'പ്രിയപ്പെട്ട വ്യക്തികൾ';

  @override
  String get favoriteArtistsRow => 'പ്രിയപ്പെട്ട കലാകാരന്മാർ';

  @override
  String get favoriteMusicVideosRow => 'പ്രിയപ്പെട്ട മ്യൂസിക് വീഡിയോകൾ';

  @override
  String get favoriteAlbumsRow => 'പ്രിയപ്പെട്ട ആൽബങ്ങൾ';

  @override
  String get favoriteSongsRow => 'പ്രിയപ്പെട്ട ഗാനങ്ങൾ';

  @override
  String get imdbListsTitle => 'IMDb പട്ടികകൾ';

  @override
  String get imdbListsSubtitle => 'IMDb ചാർട്ട് നിരകൾ അടുക്കുക.';

  @override
  String get tmdbListsTitle => 'TMDB പട്ടികകൾ';

  @override
  String get tmdbListsSubtitle => 'TMDB ചാർട്ട് നിരകൾ അടുക്കുക.';

  @override
  String get tmdbListsNeedsKey =>
      'ഈ സവിശേഷത ഉപയോഗിക്കാൻ Moonbase ക്രമീകരണങ്ങളിൽ TMDB API കീ സജ്ജീകരിക്കണം.';

  @override
  String get seerrRowsTitle => 'Seerr നിരകൾ';

  @override
  String get seerrRowsSubtitle => 'Seerr ഡിസ്കവറി വരികൾ ക്രമീകരിക്കുക.';

  @override
  String get customRowsTitle => 'ഇഷ്ടാനുസൃത വരികൾ';

  @override
  String get customRowsSubtitle =>
      'വിപുലമായത്: വിവിധ ഉറവിടങ്ങളിൽ നിന്ന് ഇഷ്ടാനുസൃത ഹോം നിരകൾ ക്രമീകരിക്കുക.';

  @override
  String get mediaTypeBadgesTitle => 'മീഡിയ തരം ബാഡ്ജുകൾ';

  @override
  String get mediaTypeBadgesSubtitle =>
      'പുറത്തുനിന്നുള്ള ഹോം നിര കാർഡുകളിൽ സിനിമ / പരമ്പര ലേബലുകൾ കാണിക്കുക';

  @override
  String get refreshCustomRowsTitle => 'ഇഷ്ടാനുസൃത നിരകൾ പുതുക്കുക';

  @override
  String get refreshCustomRowsSubtitle =>
      'ഇഷ്ടാനുസൃത നിരകളുടെ കാഷെകൾ നിർബന്ധപൂർവ്വം പൂർണ്ണമായി അപ്ഡേറ്റ് ചെയ്യുക.';

  @override
  String get refreshCustomRowsProgressTitle => 'ഇഷ്ടാനുസൃത നിരകൾ പുതുക്കുന്നു';

  @override
  String get refreshCustomRowsProgressBody =>
      'നിങ്ങളുടെ ഇഷ്ടാനുസൃത നിരകൾ പുതുക്കുകയും അവയുടെ കാഷെകൾ അപ്ഡേറ്റ് ചെയ്യുകയും ചെയ്യുന്നു...';

  @override
  String get refreshCustomRowsDone => 'നിങ്ങളുടെ ഇഷ്ടാനുസൃത നിരകൾ പുതുക്കി.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'ഇഷ്ടാനുസൃത നിരകൾ പുതുക്കാനായില്ല: $detail';
  }

  @override
  String get rewatchRowTitle => 'വീണ്ടും കാണുക';

  @override
  String get displayRewatchRow => 'വീണ്ടും കാണാനുള്ള നിര കാണിക്കുക';

  @override
  String get displayRewatchRowSubtitle =>
      'ഹോം വിഭാഗങ്ങളിൽ വീണ്ടും കാണുക നിര കാണിക്കുക.';

  @override
  String get rewatchSortDescription =>
      'പൂർത്തിയാക്കിയവ അടുക്കാനുള്ള രീതി തിരഞ്ഞെടുക്കുക';

  @override
  String get rewatchSortRecentlyWatched => 'അടുത്തിടെ കണ്ടവ';

  @override
  String get rewatchSortRandom => 'റാൻഡം';

  @override
  String get rewatchIncludeMovies => 'സിനിമകൾ ഉൾപ്പെടുത്തുക';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'വീണ്ടും കാണുക നിരയിൽ കണ്ട സിനിമകൾ കാണിക്കുക';

  @override
  String get rewatchIncludeShows => 'പരമ്പരകൾ ഉൾപ്പെടുത്തുക';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'വീണ്ടും കാണുക നിരയിൽ കണ്ട പരമ്പരകൾ കാണിക്കുക';

  @override
  String get rewatchIncludeCollections => 'ശേഖരങ്ങൾ ഉൾപ്പെടുത്തുക';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'വീണ്ടും കാണുക നിരയിൽ കണ്ട ശേഖരങ്ങൾ കാണിക്കുക';

  @override
  String get homeRowKindCollections => 'ശേഖരങ്ങളുടെ വരി';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server ൽ നിന്നുള്ള ശേഖരങ്ങളുടെ വരി';
  }

  @override
  String get homeRowKindGenres => 'വിഭാഗങ്ങളുടെ വരി';

  @override
  String get homeRowKindPlaylists => 'പ്ലേലിസ്റ്റുകളുടെ വരി';

  @override
  String get homeRowKindAudio => 'ഓഡിയോ നിര';

  @override
  String get stillWatchingPromptDescription =>
      'തുടർച്ചയായി X എപ്പിസോഡുകൾക്ക് ശേഷം കാണുന്നത് തുടരാൻ ചോദിക്കുക.';

  @override
  String get audioRedetectTitle =>
      'വീണ്ടും കണ്ടെത്തി ശുപാർശ ചെയ്തവ പ്രയോഗിക്കുക';

  @override
  String get audioRedetectSubtitle =>
      'ഓഡിയോ കണ്ടെത്തൽ വീണ്ടും നടത്തി ശുപാർശ ചെയ്ത ക്രമീകരണങ്ങളിലേക്ക് പുനഃസജ്ജമാക്കുക.';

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
