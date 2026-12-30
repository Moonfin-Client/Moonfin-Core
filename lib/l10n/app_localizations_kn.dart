// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'ಫಿಲ್ಲರ್';

  @override
  String get animeMarkerMixed => 'ಮಿಶ್ರಿತ';

  @override
  String get animeMarkerAnimeCanon => 'ಅನಿಮೆ ಕ್ಯಾನನ್';

  @override
  String get animeMarkerMangaCanon => 'ಮಂಗಾ ಕ್ಯಾನನ್';

  @override
  String get animeMarkerSubbed => 'ಸಬ್‌ಡ್';

  @override
  String get animeMarkerDubbed => 'ಡಬ್‌ಡ್';

  @override
  String get animeMarkerSubbedAndDubbed => 'ಸಬ್‌ಡ್/ಡಬ್‌ಡ್';

  @override
  String get animeMarkerSubbedShort => 'ಸಬ್';

  @override
  String get animeMarkerDubbedShort => 'ಡಬ್';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'ಸಬ್/ಡಬ್';

  @override
  String get animeMarkerPending => 'ಬಾಕಿಯಿದೆ';

  @override
  String get animeMarkerRecap => 'ಸಾರಾಂಶ';

  @override
  String get interfaceLanguage => 'ಇಂಟರ್‌ಫೇಸ್ ಭಾಷೆ';

  @override
  String get systemLanguageDefault => 'ಸಿಸ್ಟಂ ಡೀಫಾಲ್ಟ್';

  @override
  String get signIn => 'ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get signingIn => 'ಸೈನ್ ಇನ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get empty => 'ಖಾಲಿ';

  @override
  String connectingToServer(String serverName) {
    return '$serverName ಗೆ ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'ಪಾಸ್ವರ್ಡ್';

  @override
  String get username => 'ಬಳಕೆದಾರ ಹೆಸರು';

  @override
  String get email => 'ಇಮೇಲ್';

  @override
  String get quickConnectInstruction =>
      'ನಿಮ್ಮ ಸರ್ವರ್‌ನ ವೆಬ್ ಡ್ಯಾಶ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿ ಈ ಕೋಡ್ ಅನ್ನು ನಮೂದಿಸಿ:';

  @override
  String get quickConnectScanHint =>
      'ಅಥವಾ ನಿಮ್ಮ ಸರ್ವರ್‌ಗೆ ಸೈನ್ ಇನ್ ಆಗಿರುವ ಫೋನ್‌ನಿಂದ ಇದನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get quickConnectTapOrScanHint =>
      'ನಿಮ್ಮ ಬ್ರೌಸರ್‌ನಲ್ಲಿ ಅನುಮೋದಿಸಲು ಟ್ಯಾಪ್ ಮಾಡಿ, ಅಥವಾ ಬೇರೆ ಸಾಧನದಿಂದ ಇದನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get timesUpTitle => 'ಸಮಯ ಮುಗಿದಿದೆ';

  @override
  String get timesUpMessage => 'ಈ ಖಾತೆ ಸದ್ಯಕ್ಕೆ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name ಅವರ ಖಾತೆ ಸದ್ಯಕ್ಕೆ ಲಭ್ಯವಿಲ್ಲ.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ನಿಮಿಷಗಳಲ್ಲಿ ಮತ್ತೆ ಲಭ್ಯ',
      one: '1 ನಿಮಿಷದಲ್ಲಿ ಮತ್ತೆ ಲಭ್ಯ',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'ನೀವು ಇದನ್ನು ಇಂದು $time ಕ್ಕೆ ಮತ್ತೆ ಬಳಸಬಹುದು.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'ನೀವು ಇದನ್ನು ನಾಳೆ $time ಕ್ಕೆ ಮತ್ತೆ ಬಳಸಬಹುದು.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'ನೀವು ಇದನ್ನು $day $time ಕ್ಕೆ ಮತ್ತೆ ಬಳಸಬಹುದು.';
  }

  @override
  String get waitingForAuthorization => 'ದೃಢೀಕರಣಕ್ಕಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get back => 'ಹಿಂದೆ';

  @override
  String get serverUnavailable => 'ಸರ್ವರ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get loginFailed => 'ಲಾಗಿನ್ ವಿಫಲವಾಗಿದೆ';

  @override
  String get loginForbidden =>
      'ಈ ಖಾತೆಯಿಂದ ಈಗ ಸೈನ್ ಇನ್ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ. ಇದು ಅನುಮತಿಸಲಾದ ಸಮಯದ ಹೊರಗಿರಬಹುದು, ಲಾಕ್ ಆಗಿರಬಹುದು ಅಥವಾ ನಿಷ್ಕ್ರಿಯಗೊಂಡಿರಬಹುದು. ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ ಅಥವಾ ನಿರ್ವಾಹಕರನ್ನು ಸಂಪರ್ಕಿಸಿ.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ಲಭ್ಯವಿಲ್ಲ: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ಲಭ್ಯವಿಲ್ಲ ($status): $detail';
  }

  @override
  String get whosWatching => 'ಯಾರು ನೋಡುತ್ತಿದ್ದಾರೆ?';

  @override
  String get signedInOnThisDevice => 'ಈ ಸಾಧನದಲ್ಲಿ ಸೈನ್ ಇನ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get pinRequired => 'PIN ಅಗತ್ಯವಿದೆ';

  @override
  String get passwordRequired => 'ಪಾಸ್ವರ್ಡ್ ಅಗತ್ಯವಿದೆ';

  @override
  String continueAsUser(String name) {
    return '$name ಆಗಿ ಮುಂದುವರಿಸಿ';
  }

  @override
  String switchToUser(String name) {
    return '$name ಗೆ ಬದಲಾಯಿಸಿ';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server ನಲ್ಲಿ $user ಆಗಿ ಸೈನ್ ಇನ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String get accountActive => 'ಸಕ್ರಿಯ';

  @override
  String get profilePictureChange => 'ಚಿತ್ರ ಬದಲಾಯಿಸಿ';

  @override
  String get profilePictureRemove => 'ಚಿತ್ರ ತೆಗೆದುಹಾಕಿ';

  @override
  String get profilePictureEditHint => 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರ ಬದಲಾಯಿಸಿ';

  @override
  String profilePictureUnsupported(String server) {
    return 'ಈ ಚಿತ್ರವನ್ನು $server ನಲ್ಲಿ ಪ್ರೊಫೈಲ್ ಚಿತ್ರವಾಗಿ ಬಳಸಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String get profilePictureFailed => 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರ ನವೀಕರಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get avatarPickerTitle => 'ಅವತಾರ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get avatarPickerSubtitle =>
      'ಇದು ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಚಿತ್ರವಾಗುತ್ತದೆ.';

  @override
  String get avatarPickerPeople => 'ಜನರು';

  @override
  String get avatarPickerAnimals => 'ಪ್ರಾಣಿಗಳು';

  @override
  String get avatarPickerUse => 'ಈ ಅವತಾರ್ ಬಳಸಿ';

  @override
  String get avatarPickerUpdated => 'ಪ್ರೊಫೈಲ್ ಚಿತ್ರ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get avatarPickerUploadPhoto => 'ಫೋಟೋ ಅಪ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get avatarPickerNow => 'ಈಗ';

  @override
  String get avatarPickerNew => 'ಹೊಸದು';

  @override
  String get avatarPickerYourPicture => 'ನಿಮ್ಮ ಈಗಿನ ಚಿತ್ರ';

  @override
  String get avatarPickerKeepCurrent => 'ಪ್ರಸ್ತುತ ಚಿತ್ರವನ್ನೇ ಇರಿಸಿ';

  @override
  String get addUser => 'ಬಳಕೆದಾರರನ್ನು ಸೇರಿಸಿ';

  @override
  String get selectServer => 'ಸರ್ವರ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin ಆವೃತ್ತಿ $version';
  }

  @override
  String get savedServers => 'ಉಳಿಸಿದ ಸರ್ವರ್‌ಗಳು';

  @override
  String get discoveredServers => 'ಪತ್ತೆಯಾದ ಸರ್ವರ್‌ಗಳು';

  @override
  String get noneFound => 'ಯಾವುದೂ ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get unableToConnectToServer => 'ಸರ್ವರ್‌ಗೆ ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ';

  @override
  String get addServer => 'ಸರ್ವರ್ ಸೇರಿಸಿ';

  @override
  String get embyConnect => 'Emby ಸಂಪರ್ಕಿಸಿ';

  @override
  String get removeServer => 'ಸರ್ವರ್ ತೆಗೆದುಹಾಕಿ';

  @override
  String removeServerConfirmation(String serverName) {
    return 'ನಿಮ್ಮ ಸರ್ವರ್‌ಗಳಿಂದ \"$serverName\" ಅನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';
  }

  @override
  String get cancel => 'ರದ್ದುಮಾಡು';

  @override
  String get remove => 'ತೆಗೆದುಹಾಕಿ';

  @override
  String get connectToServer => 'ಸರ್ವರ್‌ಗೆ ಸಂಪರ್ಕಪಡಿಸಿ';

  @override
  String get serverAddress => 'ಸರ್ವರ್ ವಿಳಾಸ';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'ಸಂಪರ್ಕಿಸಿ';

  @override
  String get secureStorageUnavailable => 'ಸುರಕ್ಷಿತ ಸಂಗ್ರಹಣೆ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin ನಿಮ್ಮ ಸಿಸ್ಟಂ ಕೀರಿಂಗ್ ಅನ್ನು ಪ್ರವೇಶಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಲಾಗಿನ್ ಅನ್ನು ಮುಂದುವರಿಸಬಹುದು, ಆದರೆ ಕೀರಿಂಗ್ ಅನ್‌ಲಾಕ್ ಆಗುವವರೆಗೆ ಸುರಕ್ಷಿತ ಟೋಕನ್ ಸಂಗ್ರಹಣೆ ಲಭ್ಯವಿರುವುದಿಲ್ಲ.';

  @override
  String get ok => 'ಸರಿ';

  @override
  String get settingsAppearanceTheme => 'ಅಪ್ಲಿಕೇಶನ್ ಥೀಮ್';

  @override
  String get detailScreenStyle => 'ವಿವರ ಪರದೆಯ ಶೈಲಿ';

  @override
  String get detailScreenStyleSubtitle =>
      'ಕ್ಲಾಸಿಕ್ ಎಂಬುದು ಮೂಲ ಕೇಂದ್ರೀಕೃತ Moonfin ವಿನ್ಯಾಸ. ಮಾಡರ್ನ್ ಎಂಬುದು ಸ್ಪಂದನಶೀಲ ಸಿನಿಮ್ಯಾಟಿಕ್ ವಿನ್ಯಾಸ.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName ಲೇಔಟ್ ಆನ್ ಆಗಿರುವಾಗ ಸಂಗೀತ, ಪುಸ್ತಕಗಳು ಮತ್ತು ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳಿಗಾಗಿ ಬಳಸಲಾಗುತ್ತದೆ';
  }

  @override
  String get detailScreenStyleMoonfin => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get detailScreenStyleModern => 'ಮಾಡರ್ನ್';

  @override
  String get detailScreenStyleSpotlight => 'ಸ್ಪಾಟ್‌ಲೈಟ್';

  @override
  String get spotlightMoreActions => 'ಇನ್ನಷ್ಟು ಕ್ರಿಯೆಗಳು';

  @override
  String get spotlightCastCrewStudios =>
      'ಪಾತ್ರವರ್ಗ, ತಾಂತ್ರಿಕ ತಂಡ ಮತ್ತು ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get spotlightChaptersExtras => 'ಅಧ್ಯಾಯಗಳು ಮತ್ತು ಹೆಚ್ಚುವರಿಗಳು';

  @override
  String get spotlightFileDetails => 'ಫೈಲ್ ವಿವರಗಳು';

  @override
  String get spotlightSimilarRecommendations => 'ಇದೇ ರೀತಿಯವು ಮತ್ತು ಶಿಫಾರಸುಗಳು';

  @override
  String get spotlightSeasonsEpisodes => 'ಸೀಸನ್‌ಗಳು ಮತ್ತು ಸಂಚಿಕೆಗಳು';

  @override
  String get spotlightMoreEpisodes => 'ಇನ್ನಷ್ಟು ಸಂಚಿಕೆಗಳು';

  @override
  String get spotlightFilmography => 'ಚಲನಚಿತ್ರ ಪಟ್ಟಿ';

  @override
  String get spotlightCollectionsCard => 'ಸಂಗ್ರಹಣೆಗಳು';

  @override
  String get spotlightPlaylistOrder => 'ಪ್ಲೇಲಿಸ್ಟ್ ಕ್ರಮ';

  @override
  String get spotlightMoviesAndShows => 'ಚಲನಚಿತ್ರಗಳು & ಸರಣಿಗಳು';

  @override
  String get spotlightSimilarSeerr => 'ಇದೇ ರೀತಿಯವು (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'ಶಿಫಾರಸುಗಳು (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಜನರು',
      one: '1 ವ್ಯಕ್ತಿ',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಂಗತಿಗಳು',
      one: '1 ಸಂಗತಿ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಟ್ಯಾಗ್‌ಗಳು',
      one: '1 ಟ್ಯಾಗ್',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸ್ಟುಡಿಯೋಗಳು',
      one: '1 ಸ್ಟುಡಿಯೋ',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಅಧ್ಯಾಯಗಳು',
      one: '1 ಅಧ್ಯಾಯ',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವಿಶೇಷಾಂಶಗಳು',
      one: '1 ವಿಶೇಷಾಂಶ',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೀಸನ್‌ಗಳು',
      one: '1 ಸೀಸನ್',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಂಚಿಕೆಗಳು',
      one: '1 ಸಂಚಿಕೆ',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಚಲನಚಿತ್ರಗಳು',
      one: '1 ಚಲನಚಿತ್ರ',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸರಣಿಗಳು',
      one: '1 ಸರಣಿ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಟ್ರ್ಯಾಕ್‌ಗಳು',
      one: '1 ಟ್ರ್ಯಾಕ್',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಐಟಂಗಳು',
      one: '1 ಐಟಂ',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಲ್ಬಮ್‌ಗಳು',
      one: '1 ಆಲ್ಬಮ್',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಂಗ್ರಹಗಳು',
      one: '1 ಸಂಗ್ರಹ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಶೀರ್ಷಿಕೆಗಳು',
      one: '1 ಶೀರ್ಷಿಕೆ',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'ಮಿನಿಮಲಿಸ್ಟ್';

  @override
  String get detailScreenStyleStage => 'ಸ್ಟೇಜ್';

  @override
  String get detailScreenStylePremiere => 'ಪ್ರಥಮ ಪ್ರದರ್ಶನ';

  @override
  String get detailScreenStyleQuickLook => 'ತ್ವರಿತ ನೋಟ';

  @override
  String get detailScreenStyleFrost => 'ಫ್ರಾಸ್ಟ್';

  @override
  String get detailScreenStyleMarquee => 'ಮಾರ್ಕಿ';

  @override
  String get quickLookOpenFullPage => 'ಪೂರ್ಣ ಪುಟ ತೆರೆಯಿರಿ';

  @override
  String get quickLookBackToClose => 'ಮುಚ್ಚಲು ಹಿಂದೆ ಒತ್ತಿ';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total ರಲ್ಲಿ $played';
  }

  @override
  String get expandedTabs => 'ವಿಸ್ತರಿಸಿದ ಟ್ಯಾಬ್‌ಗಳು';

  @override
  String get expandedTabsSubtitle =>
      'ಟ್ಯಾಬ್‌ಗಳನ್ನು ಬ್ರೌಸ್ ಮಾಡುವಾಗ ಟ್ಯಾಬ್ ವಿಷಯವನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ತೋರಿಸಿ. ಪ್ರತಿ ಟ್ಯಾಬ್ ಅನ್ನು ಹಸ್ತಚಾಲಿತವಾಗಿ ತೆರೆಯಲು ಮತ್ತು ಮುಚ್ಚಲು ಆಫ್ ಮಾಡಿ.';

  @override
  String get showTechnicalDetails => 'ತಾಂತ್ರಿಕ ವಿವರಗಳನ್ನು ತೋರಿಸುವುದೇ?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'ಬ್ಯಾನರ್ ಸಾರಾಂಶದಲ್ಲಿ ಕೊಡೆಕ್, ರೆಸಲ್ಯೂಶನ್ ಮತ್ತು ಸ್ಟ್ರೀಮ್ ಮಾಹಿತಿಯನ್ನು ತೋರಿಸಿ';

  @override
  String get detailShowFullDate => 'ಪೂರ್ಣ ದಿನಾಂಕವನ್ನು ತೋರಿಸಿ';

  @override
  String get detailShowFullDateSubtitle =>
      'ವಿವರಗಳ ಪುಟಗಳಲ್ಲಿ ಕೇವಲ ವರ್ಷದ ಬದಲಿಗೆ ಪೂರ್ಣ ಬಿಡುಗಡೆ ಅಥವಾ ಪ್ರಸಾರ ದಿನಾಂಕವನ್ನು ತೋರಿಸಿ';

  @override
  String get recommendationSystem => 'ಶಿಫಾರಸು ವ್ಯವಸ್ಥೆ';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends ಸ್ಥಳೀಯ-ಲೈಬ್ರರಿ ಅಲ್ಗಾರಿದಮ್ ಅಥವಾ ಆನ್‌ಲೈನ್ TMDb ಸಾಮ್ಯತೆ ಮಾಪನಗಳನ್ನು ಬಳಸಿ. ಗಮನಿಸಿ: ಆನ್‌ಲೈನ್ ಶಿಫಾರಸುಗಳಿಗೆ Seerr ಸಂಯೋಜನೆ ಅಗತ್ಯವಿದೆ.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'ಸರ್ವರ್ ಶಿಫಾರಸುಗಳು';

  @override
  String get recommendationSystemTmdb => 'TMDb ಸಾಮ್ಯತೆ';

  @override
  String get recommendationSystemHybrid => 'ಹೈಬ್ರಿಡ್';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'ಪೋಷಕರ ರೇಟಿಂಗ್ ಮಿತಿಯನ್ನು ಅನ್ವಯಿಸುವುದೇ?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'ಗುರಿ ಮಾಧ್ಯಮದ ಪೋಷಕರ ರೇಟಿಂಗ್ ಪ್ರಕಾರ Moonfin Recommends ಸಲಹೆಗಳನ್ನು ಮಿತಿಗೊಳಿಸಿ';

  @override
  String get interfaceStyle => 'ಇಂಟರ್‌ಫೇಸ್ ಶೈಲಿ';

  @override
  String get interfaceStyleSubtitle =>
      'ಸ್ವಯಂಚಾಲಿತವು ನಿಮ್ಮ ಸಾಧನಕ್ಕೆ ಹೊಂದಿಕೊಳ್ಳುತ್ತದೆ. ನಿರ್ದಿಷ್ಟ ನೋಟವನ್ನು ಒತ್ತಾಯಿಸಲು Apple ಅಥವಾ Material ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get appIcon => 'ಆಪ್ ಐಕಾನ್';

  @override
  String get appIconClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get appIconDeepSea => 'ಆಳ ಸಮುದ್ರ';

  @override
  String get appIconPearl => 'ಮುತ್ತು';

  @override
  String get appIconAurora => 'ಅರೋರಾ';

  @override
  String get appIconDusk => 'ಮುಸ್ಸಂಜೆ';

  @override
  String get appIconEmber => 'ಕೆಂಡ';

  @override
  String get appIconLagoon => 'ಲಗೂನ್';

  @override
  String get appIconGilded => 'ಸ್ವರ್ಣ';

  @override
  String get appIconNeon => 'ನಿಯಾನ್';

  @override
  String get appIconGraphite => 'ಗ್ರಾಫೈಟ್';

  @override
  String get appIconBlossom => 'ಹೂದಳ';

  @override
  String get appIconStarlight => 'ನಕ್ಷತ್ರ ಬೆಳಕು';

  @override
  String get appIconAndroidCloses =>
      'ಐಕಾನ್ ಬದಲಾಯಿಸಲು Moonfin ಮುಚ್ಚಿಕೊಳ್ಳುತ್ತದೆ. ಹೊಸ ಐಕಾನ್‌ನಿಂದ ಅದನ್ನು ಮತ್ತೆ ತೆರೆಯಿರಿ.';

  @override
  String get interfaceStyleAutomatic => 'ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'ಇಂಟರ್‌ಫೇಸ್ ಲೇಔಟ್';

  @override
  String get interfaceLayoutSubtitle =>
      'ಈ ಸಾಧನವನ್ನು ತಪ್ಪಾಗಿ ಗುರುತಿಸಿದಾಗ ಪತ್ತೆಯಾದ ಲೇಔಟ್ ಅನ್ನು ಬದಲಿಸಿ. ಬದಲಾವಣೆಗಳು ಅನ್ವಯವಾಗಲು Moonfin ಅನ್ನು ಮರುಪ್ರಾರಂಭಿಸಿ.';

  @override
  String get interfaceLayoutAutomatic => 'ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get interfaceLayoutTv => 'ಟಿ.ವಿ';

  @override
  String get interfaceLayoutDesktop => 'ಡೆಸ್ಕ್ಟಾಪ್';

  @override
  String get interfaceLayoutPhone => 'ಫೋನ್';

  @override
  String get glassQuality => 'ಗ್ಲಾಸ್ ಗುಣಮಟ್ಟ';

  @override
  String get oledMode => 'OLED ಮೋಡ್';

  @override
  String get oledModeSubtitle =>
      'ಕಪ್ಪು ಬಣ್ಣವನ್ನು ಇನ್ನಷ್ಟು ಗಾಢವಾಗಿಸುತ್ತದೆ ಮತ್ತು ಕಲಾಕೃತಿಯನ್ನು ಇನ್ನಷ್ಟು ಆಕರ್ಷಕವಾಗಿಸುತ್ತದೆ. OLED ಡಿಸ್‌ಪ್ಲೇಗಳಲ್ಲಿ ಅತ್ಯುತ್ತಮ.';

  @override
  String get oledModeSubtle => 'ಸೌಮ್ಯ';

  @override
  String get oledModeVivid => 'ಪ್ರಖರ';

  @override
  String get glassQualitySubtitle =>
      'ಆಟೋ ಈ ಸಾಧನಕ್ಕೆ ಅತ್ಯುತ್ತಮ ಗ್ಲಾಸ್ ಪರಿಣಾಮವನ್ನು ಆಯ್ಕೆಮಾಡುತ್ತದೆ. ಫುಲ್ ನಿಜವಾದ ಬ್ಲರ್ ಅನ್ನು ಒತ್ತಾಯಿಸುತ್ತದೆ; ರಿಡ್ಯೂಸ್ಡ್ GPU ಶಕ್ತಿಯನ್ನು ಉಳಿಸುವ ಹಗುರವಾದ ಗ್ಲಾಸ್ ಅನ್ನು ಬಳಸುತ್ತದೆ.';

  @override
  String get glassQualityAuto => 'ಆಟೋ';

  @override
  String get glassQualityFull => 'ಫುಲ್';

  @override
  String get glassQualityReduced => 'ರಿಡ್ಯೂಸ್ಡ್';

  @override
  String get performanceMode => 'ಕಾರ್ಯಕ್ಷಮತೆ';

  @override
  String get performanceModeSubtitle =>
      'ಸ್ವಯಂಚಾಲಿತ ಆಯ್ಕೆಯು ಈ ಸಾಧನವನ್ನು ಪರೀಕ್ಷಿಸಿ ಕಡಿಮೆ ಮೆಮೊರಿ ಇರುವ ಸಾಧನಗಳಲ್ಲಿ ಬಳಕೆಯನ್ನು ಮಿತಗೊಳಿಸುತ್ತದೆ, ಇದರಿಂದ ಮೆಮೊರಿಯಲ್ಲಿ ಕಡಿಮೆ ಚಿತ್ರಗಳನ್ನು ಇರಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ಟ್ರೇಲರ್‌ಗಳು ಸ್ಥಿರ ಚಿತ್ರಗಳಾಗಿಯೇ ಉಳಿಯುತ್ತವೆ. ಮುಂದಿನ ಬಾರಿ ತೆರೆದಾಗ ಇದು ಪೂರ್ಣವಾಗಿ ಅನ್ವಯವಾಗುತ್ತದೆ.';

  @override
  String get performanceModeAuto => 'ಆಟೋ';

  @override
  String get performanceModeStandard => 'ಸಾಮಾನ್ಯ';

  @override
  String get performanceModeReduced => 'ರಿಡ್ಯೂಸ್ಡ್';

  @override
  String get rendererMode => 'ರೆಂಡರರ್';

  @override
  String get rendererModeSubtitle =>
      'ಸ್ವಯಂಚಾಲಿತ ಆಯ್ಕೆಯು Impeller ಅನ್ನು ಸುಗಮವಾಗಿ ಚಲಾಯಿಸುವ ಸಾಧನಗಳಲ್ಲಿ Impeller ಬಳಸುತ್ತದೆ ಮತ್ತು ಉಳಿದೆಲ್ಲೆಡೆ Skia ಬಳಸುತ್ತದೆ. ಅನಿಮೇಷನ್ ಅಥವಾ ವೀಡಿಯೋ ಸರಿಯಾಗಿ ಕಾಣದಿದ್ದರೆ Skia ಆಯ್ಕೆಮಾಡಿ. ಮುಂದಿನ ಬಾರಿ ತೆರೆದಾಗ ಇದು ಅನ್ವಯವಾಗುತ್ತದೆ.';

  @override
  String get rendererModeAuto => 'ಆಟೋ';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'ಈ ಸಾಧನಕ್ಕೆ ಕಾರ್ಯಕ್ಷಮತೆಯನ್ನು \'ಕಡಿಮೆ\' ಎಂದು ಹೊಂದಿಸಿರುವುದರಿಂದ ಆಫ್ ಆಗಿದೆ';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'ಅಪ್ಲಿಕೇಶನ್ ಅನ್ನು ಮರುಪ್ರಾರಂಭಿಸದೆಯೇ Moonfin ಮತ್ತು Neon Pulse ನಡುವೆ ಬದಲಿಸಿ';

  @override
  String get customThemeTitle => 'ಕಸ್ಟಮ್ ಥೀಮ್';

  @override
  String get customThemeSubtitle =>
      'ಕಸ್ಟಮ್ ಥೀಮ್‌ಗಳು Moonfin ನಾದ್ಯಂತ ದೃಶ್ಯ ಅಂಶಗಳನ್ನು ಬದಲಾಯಿಸುತ್ತವೆ. ನಿಮ್ಮ ಶೈಲಿಗೆ ಸರಿಹೊಂದುವ ಒಂದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get keyboardStyle => 'ಕೀಬೋರ್ಡ್ ಶೈಲಿ';

  @override
  String get keyboardStyleDescription =>
      'ನೇಟಿವ್ ನಿಮ್ಮ ಟಿವಿಯ ಸ್ವಂತ ಕೀಬೋರ್ಡ್ ಬಳಸುತ್ತದೆ. ಕ್ಲಾಸಿಕ್ ಮೂಲ Moonfin ಕೀಬೋರ್ಡ್ ಆಗಿದೆ. ಗ್ಲಾಸ್ ದೊಡ್ಡ ಕೀಗಳಿರುವ ಅರೆಪಾರದರ್ಶಕ ಪ್ಯಾನೆಲ್ ಆಗಿದೆ. ಡಾಕ್ಡ್ ಸ್ಕ್ರೀನ್‌ನ ಕೆಳಭಾಗವನ್ನು ಆವರಿಸಿ, ನೀವು ಟೈಪ್ ಮಾಡುವುದನ್ನು ಕೀಗಳ ಮೇಲೆ ತೋರಿಸುತ್ತದೆ.';

  @override
  String get keyboardStyleNative => 'ನೇಟಿವ್';

  @override
  String get keyboardStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get keyboardStyleGlass => 'ಗ್ಲಾಸ್';

  @override
  String get keyboardStyleDocked => 'ಡಾಕ್';

  @override
  String get keyboardSpace => 'ಸ್ಪೇಸ್';

  @override
  String get keyboardHoldForAccents => 'ವಿಶೇಷ ಅಕ್ಷರಗಳಿಗಾಗಿ ಒತ್ತಿ ಹಿಡಿಯಿರಿ';

  @override
  String get keyboardClose => 'ಮುಚ್ಚಿ';

  @override
  String get controller => 'ಕಂಟ್ರೋಲರ್';

  @override
  String get gamepadNavigation => 'ಗೇಮ್‌ಪ್ಯಾಡ್ ನ್ಯಾವಿಗೇಷನ್';

  @override
  String get gamepadNavigationDescription =>
      'ಸಂಪರ್ಕಿತ ಗೇಮ್ ಕಂಟ್ರೋಲರ್ ಮೂಲಕ ಫೋಕಸ್ ಸರಿಸಲು ಮತ್ತು ಐಟಂಗಳನ್ನು ಆಯ್ಕೆಮಾಡಲು ಅನುಮತಿಸಿ';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'ಪ್ರಸ್ತುತ Moonfin ನೋಟ ನೀವೆಲ್ಲರೂ ಪ್ರೀತಿಸುವಂತೆ ಮಾಡಿದ್ದೀರಿ';

  @override
  String get themeNeonPulse => 'ನಿಯಾನ್ ಪಲ್ಸ್';

  @override
  String get themeNeonPulseSubtitle =>
      'ಮೆಜೆಂಟಾ ಗ್ಲೋ, ಸಯಾನ್ ಪಠ್ಯ ಮತ್ತು ಬಲವಾದ ಕ್ರೋಮ್ ಕಾಂಟ್ರಾಸ್ಟ್‌ನೊಂದಿಗೆ ಸಿಂಥ್ವೇವ್ ಸ್ಟೈಲಿಂಗ್';

  @override
  String get themeGlass => 'ಗ್ಲಾಸ್';

  @override
  String get themeGlassSubtitle =>
      'ತೇಲುವ ಗ್ರೇಡಿಯಂಟ್ ಹಿನ್ನೆಲೆ, ಮಂಜುಗಟ್ಟಿದ ಮೇಲ್ಮೈಗಳು ಮತ್ತು Apple-ನೀಲಿ ಆಕ್ಸೆಂಟ್‌ನೊಂದಿಗೆ ಲಿಕ್ವಿಡ್-ಗ್ಲಾಸ್ ಶೈಲಿ';

  @override
  String get theme8BitHero => '8-bit ಹೀರೋ';

  @override
  String get theme8BitHeroSubtitle =>
      'ದಪ್ಪ ಬಣ್ಣದ ಪ್ಯಾಲೆಟ್, ಬ್ಲಾಕಿ ಅಂಚುಗಳು, ಗಟ್ಟಿಯಾದ ಡ್ರಾಪ್-ಶ್ಯಾಡೋಗಳು ಮತ್ತು ಪಿಕ್ಸೆಲ್ ಫಾಂಟ್‌ನೊಂದಿಗೆ ರೆಟ್ರೊ ಪಿಕ್ಸೆಲ್-ಆರ್ಟ್ ಶೈಲಿ';

  @override
  String get embyConnectSignInSubtitle =>
      'ನಿಮ್ಮ Emby ಸಂಪರ್ಕ ಖಾತೆಯೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get emailOrUsername => 'ಇಮೇಲ್ ಅಥವಾ ಬಳಕೆದಾರಹೆಸರು';

  @override
  String get selectAServer => 'ಸರ್ವರ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get tryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get noLinkedServers =>
      'ಈ Emby ಸಂಪರ್ಕ ಖಾತೆಗೆ ಯಾವುದೇ ಸರ್ವರ್‌ಗಳನ್ನು ಲಿಂಕ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get invalidEmbyConnectCredentials => 'ಅಮಾನ್ಯ Emby ಸಂಪರ್ಕ ರುಜುವಾತುಗಳು';

  @override
  String get invalidEmbyConnectLogin =>
      'ಅಮಾನ್ಯ Emby ಬಳಕೆದಾರಹೆಸರು ಅಥವಾ ಪಾಸ್‌ವರ್ಡ್ ಅನ್ನು ಸಂಪರ್ಕಿಸಿ';

  @override
  String get embyConnectExchangeNotSupported =>
      'ಸರ್ವರ್ Emby ಸಂಪರ್ಕ ವಿನಿಮಯವನ್ನು ಬೆಂಬಲಿಸುವುದಿಲ್ಲ';

  @override
  String get embyConnectNetworkError =>
      'Emby ಸಂಪರ್ಕ ಅಥವಾ ಆಯ್ಕೆಮಾಡಿದ ಸರ್ವರ್ ಅನ್ನು ಸಂಪರ್ಕಿಸುವಾಗ ನೆಟ್‌ವರ್ಕ್ ದೋಷ';

  @override
  String get signInWithPlex => 'Plex ಮೂಲಕ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get plexLinkInstructions =>
      'ಯಾವುದೇ ಸಾಧನದಲ್ಲಿ plex.tv/link ಗೆ ಹೋಗಿ ಮತ್ತು ಈ ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get plexOpenLink => 'plex.tv/link ತೆರೆಯಿರಿ';

  @override
  String get plexWaitingForApproval =>
      'ನೀವು ಕೋಡ್ ಅನ್ನು ಅನುಮೋದಿಸಲು ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get plexSignInWithPassword => 'ಪಾಸ್ವರ್ಡ್ ಮೂಲಕ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get plexVerificationCode => 'ಪರಿಶೀಲನಾ ಕೋಡ್';

  @override
  String get plexNoServers => 'ಈ ಖಾತೆಯಲ್ಲಿ ಯಾವುದೇ Plex ಸರ್ವರ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get loadingLinkedServers =>
      'ಲಿಂಕ್ ಮಾಡಲಾದ ಸರ್ವರ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get connectingToServerEllipsis => 'ಸರ್ವರ್‌ಗೆ ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get noReachableAddress => 'ತಲುಪಬಹುದಾದ ವಿಳಾಸವನ್ನು ಒದಗಿಸಲಾಗಿಲ್ಲ';

  @override
  String get invalidServerExchangeResponse =>
      'ಸರ್ವರ್ ಎಕ್ಸ್ಚೇಂಜ್ ಎಂಡ್ ಪಾಯಿಂಟ್ನಿಂದ ಅಮಾನ್ಯ ಪ್ರತಿಕ್ರಿಯೆ';

  @override
  String unableToConnectTo(String target) {
    return '$target ಗೆ ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';
  }

  @override
  String get exitApp => 'Moonfin ನಿರ್ಗಮಿಸುವುದೇ?';

  @override
  String get exitAppConfirmation => 'ನೀವು ನಿರ್ಗಮಿಸಲು ಖಚಿತವಾಗಿ ಬಯಸುವಿರಾ?';

  @override
  String get exit => 'ನಿರ್ಗಮಿಸಿ';

  @override
  String get gameMenu => 'ಮೆನು';

  @override
  String get gamePaused => 'ವಿರಾಮಗೊಂಡಿದೆ';

  @override
  String get gameSaveState => 'ಸ್ಥಿತಿಯನ್ನು ಉಳಿಸಿ';

  @override
  String get games => 'ಆಟಗಳು';

  @override
  String get gameLoadState => 'ಸ್ಥಿತಿಯನ್ನು ಲೋಡ್ ಮಾಡಿ';

  @override
  String get gameFastForward => 'ಫಾಸ್ಟ್-ಫಾರ್ವರ್ಡ್';

  @override
  String get gameOrientation => 'ಗೇಮ್ ಓರಿಯಂಟೇಶನ್';

  @override
  String get gameOrientationSubtitle => 'ಗೇಮ್ ಆಡುವಾಗ ಪರದೆಯ ಓರಿಯಂಟೇಶನ್';

  @override
  String get landscape => 'ಲ್ಯಾಂಡ್‌ಸ್ಕೇಪ್';

  @override
  String get portrait => 'ಪೋರ್ಟ್ರೇಟ್';

  @override
  String get gameEmulatorSettings => 'ಎಮ್ಯುಲೇಟರ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get gameNoCoreOptions => 'ಈ ಕೋರ್‌ಗೆ ಹೊಂದಿಸಬಹುದಾದ ಆಯ್ಕೆಗಳಿಲ್ಲ.';

  @override
  String get gameHoldToOpenMenu => 'ಮೆನು ತೆರೆಯಲು ಒತ್ತಿ ಹಿಡಿಯಿರಿ';

  @override
  String get gameKeepPlaying => 'ಆಡುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get gameSaveAndExit => 'ಉಳಿಸಿ ಮತ್ತು ಹೊರಬನ್ನಿ';

  @override
  String get gameExitGame => 'ಗೇಮ್‌ನಿಂದ ಹೊರಬನ್ನಿ';

  @override
  String get gameSavingBeforeExit => 'ಉಳಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get gameSaveFailedStillPlaying =>
      'ಸ್ಥಿತಿಯನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಆಟ ಮುಂದುವರಿದಿದೆ.';

  @override
  String get gamePlaybackUnsupported =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಆಟ ಆಡುವುದನ್ನು ಇನ್ನೂ ಬೆಂಬಲಿಸಲಾಗಿಲ್ಲ.';

  @override
  String get noHomeRowsLoaded => 'ಯಾವುದೇ ಹೋಮ್ ಸಾಲುಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗುವುದಿಲ್ಲ';

  @override
  String get noHomeRowsHint =>
      'ಸಕ್ರಿಯ ಹೋಮ್ ವಿಭಾಗಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಲು ಅಥವಾ ಕಡಿಮೆ ಮಾಡಲು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get retryHomeRows => 'ಮುಖಪುಟ ಸಾಲುಗಳನ್ನು ಮರುಪ್ರಯತ್ನಿಸಿ';

  @override
  String get guide => 'ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get recordings => 'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get schedule => 'ವೇಳಾಪಟ್ಟಿ';

  @override
  String get series => 'ಸರಣಿಗಳು';

  @override
  String get noItemsFound => 'ಯಾವುದೇ ಐಟಂಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get home => 'ಮುಖಪುಟ';

  @override
  String get browseAll => 'ಎಲ್ಲವನ್ನೂ ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get genres => 'ಪ್ರಕಾರಗಳು';

  @override
  String get collectionPlaceholder => 'ಸಂಗ್ರಹಣೆಯ ಐಟಂಗಳು ಇಲ್ಲಿ ಗೋಚರಿಸುತ್ತವೆ';

  @override
  String get browseByLetter => 'ಅಕ್ಷರದ ಮೂಲಕ ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'ವರ್ಣಮಾಲೆಯ ಬ್ರೌಸ್ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ';

  @override
  String get suggestions => 'ಸಲಹೆಗಳು';

  @override
  String get suggestionsPlaceholder => 'ಸೂಚಿಸಿದ ಐಟಂಗಳು ಇಲ್ಲಿ ಗೋಚರಿಸುತ್ತವೆ';

  @override
  String get failedToLoadLibraries => 'ಲೈಬ್ರರಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get noLibrariesFound => 'ಯಾವುದೇ ಗ್ರಂಥಾಲಯಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get library => 'ಲೈಬ್ರರಿ';

  @override
  String get displaySettings => 'ಪ್ರದರ್ಶನ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get allGenres => 'ಎಲ್ಲಾ ಪ್ರಕಾರಗಳು';

  @override
  String get noGenresFound => 'ಯಾವುದೇ ಪ್ರಕಾರಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String failedToLoadFolderError(String error) {
    return 'ಫೋಲ್ಡರ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get thisFolderIsEmpty => 'ಈ ಫೋಲ್ಡರ್ ಖಾಲಿಯಾಗಿದೆ';

  @override
  String itemCountLabel(int count) {
    return '$count ಐಟಂಗಳು';
  }

  @override
  String get failedToLoadFavorites => 'ಮೆಚ್ಚಿನವುಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get retry => 'ಮರುಪ್ರಯತ್ನಿಸಿ';

  @override
  String get noFavoritesYet => 'ಇನ್ನೂ ಯಾವುದೇ ಮೆಚ್ಚಿನವುಗಳಿಲ್ಲ';

  @override
  String get favorites => 'ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String totalCountItems(int count) {
    return '$count ಐಟಂಗಳು';
  }

  @override
  String get continuing => 'ಮುಂದುವರೆಯುತ್ತಿದೆ';

  @override
  String get ended => 'ಕೊನೆಗೊಂಡಿದೆ';

  @override
  String get seriesStatusUnreleased => 'ಬಿಡುಗಡೆಯಾಗಿಲ್ಲ';

  @override
  String get sortAndFilter => 'ವಿಂಗಡಿಸಿ ಮತ್ತು ಫಿಲ್ಟರ್ ಮಾಡಿ';

  @override
  String get type => 'ಟೈಪ್ ಮಾಡಿ';

  @override
  String get sortBy => 'ವಿಂಗಡಿಸಿ';

  @override
  String get display => 'ಪ್ರದರ್ಶನ';

  @override
  String get imageType => 'ಚಿತ್ರದ ಪ್ರಕಾರ';

  @override
  String get posterSize => 'ಪೋಸ್ಟರ್ ಗಾತ್ರ';

  @override
  String get small => 'ಚಿಕ್ಕದು';

  @override
  String get medium => 'ಮಧ್ಯಮ';

  @override
  String get large => 'ದೊಡ್ಡದು';

  @override
  String get extraLarge => 'ಹೆಚ್ಚುವರಿ ದೊಡ್ಡದು';

  @override
  String get uiScaleGrandparents => 'ಅಜ್ಜ-ಅಜ್ಜಿಯರಿಗಾಗಿ';

  @override
  String get uiScaleGreatGrandparents => 'ಮುತ್ತಜ್ಜ-ಮುತ್ತಜ್ಜಿ';

  @override
  String get scrollDirection => 'ಸ್ಕ್ರೋಲ್ ದಿಕ್ಕು';

  @override
  String get scrollDirectionVertical => 'ಲಂಬ';

  @override
  String get scrollDirectionHorizontal => 'ಅಡ್ಡ';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ಪ್ರಕಾರಗಳು';
  }

  @override
  String get views => 'ವೀಕ್ಷಣೆಗಳು';

  @override
  String get albums => 'ಆಲ್ಬಮ್‌ಗಳು';

  @override
  String get albumArtists => 'ಆಲ್ಬಮ್ ಕಲಾವಿದರು';

  @override
  String get artists => 'ಕಲಾವಿದರು';

  @override
  String get bookmarks => 'ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳು';

  @override
  String get noSavedBookmarks =>
      'ಈ ಶೀರ್ಷಿಕೆಗಾಗಿ ಇನ್ನೂ ಯಾವುದೇ ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳನ್ನು ಉಳಿಸಲಾಗಿಲ್ಲ.';

  @override
  String get openBook => 'ಪುಸ್ತಕ ತೆರೆಯಿರಿ';

  @override
  String get chapter => 'ಅಧ್ಯಾಯ';

  @override
  String get page => 'ಪುಟ';

  @override
  String get bookmark => 'ಬುಕ್ಮಾರ್ಕ್';

  @override
  String get justNow => 'ಈಗಷ್ಟೇ';

  @override
  String minutesAgo(int count) {
    return '$countನಿ ಹಿಂದೆ';
  }

  @override
  String hoursAgo(int count) {
    return '$countಗಂ ಹಿಂದೆ';
  }

  @override
  String daysAgo(int count) {
    return '$countದಿ ಹಿಂದೆ';
  }

  @override
  String get discoverySubjects => 'ಡಿಸ್ಕವರಿ ವಿಷಯಗಳು';

  @override
  String get apply => 'ಅನ್ವಯಿಸಿ';

  @override
  String get openLink => 'ಲಿಂಕ್ ತೆರೆಯಿರಿ';

  @override
  String get scanWithYourPhone => 'ನಿಮ್ಮ ಫೋನ್‌ನೊಂದಿಗೆ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get audiobookGenres => 'ಆಡಿಯೋಬುಕ್ ಪ್ರಕಾರಗಳು';

  @override
  String get scrollLeft => 'ಎಡಕ್ಕೆ ಸ್ಕ್ರಾಲ್ ಮಾಡಿ';

  @override
  String get scrollRight => 'ಬಲಕ್ಕೆ ಸ್ಕ್ರಾಲ್ ಮಾಡಿ';

  @override
  String get scrollToTop => 'ಮೇಲ್ಭಾಗಕ್ಕೆ ಸ್ಕ್ರೋಲ್ ಮಾಡಿ';

  @override
  String get couldNotLoadGenre =>
      'ಇದೀಗ ಈ ಪ್ರಕಾರವನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get continueReading => 'ಓದುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get savedHighlights => 'ಉಳಿಸಿದ ಮುಖ್ಯಾಂಶಗಳು';

  @override
  String get continueListening => 'ಕೇಳುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get listen => 'ಕೇಳು';

  @override
  String get resume => 'ಮುಂದುವರಿಸಿ';

  @override
  String get failedToLoadLibrary => 'ಲೈಬ್ರರಿಯನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get popularNow => 'ಈಗ ಜನಪ್ರಿಯವಾಗಿದೆ';

  @override
  String get savedForLater => 'ನಂತರ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get topListens => 'ಟಾಪ್ ಕೇಳುಗರು';

  @override
  String get unreadDiscoveries => 'ಓದದ ಅನ್ವೇಷಣೆಗಳು';

  @override
  String get pickUpAgain => 'ಮತ್ತೆ ಎತ್ತಿಕೊಳ್ಳಿ';

  @override
  String get bookHighlightsDescription =>
      'ಮುಖ್ಯಾಂಶಗಳು, ಮೆಚ್ಚಿನವುಗಳು ಅಥವಾ ಓದುವ ಪ್ರಗತಿಯೊಂದಿಗೆ ನಿಮ್ಮ ಪುಸ್ತಕಗಳು.';

  @override
  String get handPickedFromLibrary => 'ನಿಮ್ಮ ಲೈಬ್ರರಿಯಿಂದ ಕೈಯಿಂದ ಆರಿಸಲಾಗಿದೆ.';

  @override
  String get handPickedFromListeningQueue =>
      'ನಿಮ್ಮ ಆಲಿಸುವ ಸರದಿಯಿಂದ ಕೈಯಿಂದ ಆರಿಸಲಾಗಿದೆ.';

  @override
  String get booksWithHighlights =>
      'ಮುಖ್ಯಾಂಶಗಳು, ಮೆಚ್ಚಿನವುಗಳು ಅಥವಾ ಓದುವ ಪ್ರಗತಿಯೊಂದಿಗೆ ಪುಸ್ತಕಗಳು.';

  @override
  String get jumpBackNarration =>
      'ನಿಮ್ಮ ಸ್ಥಳವನ್ನು ಬೇಟೆಯಾಡದೆ ನಿರೂಪಣೆಗೆ ಹಿಂತಿರುಗಿ.';

  @override
  String get unreadBooksReady =>
      'ಮುಂದಿನ ಸ್ತಬ್ಧ ಗಂಟೆಗೆ ಓದದ ಪುಸ್ತಕಗಳು ಸಿದ್ಧವಾಗಿವೆ.';

  @override
  String get quickAccessFavorites =>
      'ನೀವು ಮರಳಿ ಬರುತ್ತಿರುವ ಪುಸ್ತಕಗಳಿಗೆ ತ್ವರಿತ ಪ್ರವೇಶ.';

  @override
  String get searchAudiobooks => 'ಆಡಿಯೋಬುಕ್‌ಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get searchYourLibrary => 'ನಿಮ್ಮ ಲೈಬ್ರರಿಯನ್ನು ಹುಡುಕಿ';

  @override
  String get pickUpStory => 'ನೀವು ನಿಲ್ಲಿಸಿದ ಕಥೆಯನ್ನು ಎತ್ತಿಕೊಳ್ಳಿ';

  @override
  String get savedPlacesChapters =>
      'ನಿಮ್ಮ ಉಳಿಸಿದ ಸ್ಥಳಗಳು ಮತ್ತು ಅಪೂರ್ಣ ಅಧ್ಯಾಯಗಳು';

  @override
  String authorsCount(int count) {
    return '$count ಲೇಖಕರು';
  }

  @override
  String genresCount(int count) {
    return '$count ಪ್ರಕಾರಗಳು';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% ಪೂರ್ಣಗೊಂಡಿದೆ';
  }

  @override
  String get readyWhenYouAre => 'ನೀವು ಇರುವಾಗ ಸಿದ್ಧ';

  @override
  String get details => 'ವಿವರಗಳು';

  @override
  String get listeningRoom => 'ಆಲಿಸುವ ಕೊಠಡಿ';

  @override
  String get bookmarksAndProgress => 'ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳು ಮತ್ತು ಪ್ರಗತಿ';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'ಓದುವಿಕೆಗೆ ಆದ್ಯತೆ ನೀಡುವ ಬ್ರೌಸಿಂಗ್‌ಗಾಗಿ ಜೋಡಿಸಲಾದ $count ಶೀರ್ಷಿಕೆಗಳು.';
  }

  @override
  String get titles => 'ಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get allTitles => 'ಎಲ್ಲಾ ಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get authors => 'ಲೇಖಕರು';

  @override
  String get browseByAuthor => 'ಲೇಖಕರಿಂದ ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get browseByGenre => 'ಪ್ರಕಾರದ ಪ್ರಕಾರ ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get discover => 'ಅನ್ವೇಷಿಸಿ';

  @override
  String get noBookmarkedItems => 'ಯಾವುದೇ ಬುಕ್‌ಮಾರ್ಕ್ ಮಾಡಲಾದ ಐಟಂಗಳು ಇನ್ನೂ ಇಲ್ಲ';

  @override
  String get nothingMatchesSection =>
      'ಈ ವಿಭಾಗಕ್ಕೆ ಇನ್ನೂ ಯಾವುದೂ ಹೊಂದಾಣಿಕೆಯಾಗುತ್ತಿಲ್ಲ. ಇನ್ನೊಂದು ಟ್ಯಾಬ್ ಪ್ರಯತ್ನಿಸಿ ಅಥವಾ ಲೈಬ್ರರಿ ಸಿಂಕ್ ಮುಗಿದ ನಂತರ ಹಿಂತಿರುಗಿ.';

  @override
  String get audiobooks => 'ಆಡಿಯೋಬುಕ್‌ಗಳು';

  @override
  String noLabelFound(String label) {
    return 'ಯಾವುದೇ $label ಕಂಡುಬಂದಿಲ್ಲ';
  }

  @override
  String get folder => 'ಫೋಲ್ಡರ್';

  @override
  String get filters => 'ಶೋಧಕಗಳು';

  @override
  String get readingStatus => 'ಓದುವ ಸ್ಥಿತಿ';

  @override
  String get playedStatus => 'ಆಡಿದ ಸ್ಥಿತಿ';

  @override
  String get readStatus => 'ಓದು';

  @override
  String get watched => 'ವೀಕ್ಷಿಸಲಾಗಿದೆ';

  @override
  String get unread => 'ಓದಿಲ್ಲ';

  @override
  String get unwatched => 'ವೀಕ್ಷಿಸಲಾಗಿಲ್ಲ';

  @override
  String get seriesStatus => 'ಸರಣಿ ಸ್ಥಿತಿ';

  @override
  String get allLibraries => 'ಎಲ್ಲಾ ಗ್ರಂಥಾಲಯಗಳು';

  @override
  String get books => 'ಪುಸ್ತಕಗಳು';

  @override
  String get latestBooks => 'ಇತ್ತೀಚಿನ ಪುಸ್ತಕಗಳು';

  @override
  String get latestAudiobooks => 'ಇತ್ತೀಚಿನ ಆಡಿಯೋಬುಕ್‌ಗಳು';

  @override
  String get latestComics => 'ಇತ್ತೀಚಿನ ಕಾಮಿಕ್ಸ್';

  @override
  String get comics => 'ಕಾಮಿಕ್ಸ್';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪುಸ್ತಕಗಳು',
      one: '1 ಪುಸ್ತಕ',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'ಪುಸ್ತಕ';

  @override
  String get bookFormatAudiobook => 'ಆಡಿಯೋಬುಕ್';

  @override
  String get bookFormatComic => 'ಕಾಮಿಕ್';

  @override
  String get noBooksFound => 'ಈ ಲೇಖಕರಿಗೆ ಯಾವುದೇ ಪುಸ್ತಕಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get noBooksFoundDescription =>
      'ಈ ಲೈಬ್ರರಿಯಲ್ಲಿ ಇನ್ನೂ ಯಾವುದೇ ಪುಸ್ತಕಗಳು, ಆಡಿಯೋಬುಕ್‌ಗಳು ಅಥವಾ ಕಾಮಿಕ್ಸ್ ಇಲ್ಲ.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% ಓದಲಾಗಿದೆ';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time ಬಾಕಿ';
  }

  @override
  String get bookHeroRead => 'ಓದಿ';

  @override
  String get bookHeroListen => 'ಕೇಳಿ';

  @override
  String get author => 'ಲೇಖಕ';

  @override
  String get unknownAuthor => 'ಅಜ್ಞಾತ ಲೇಖಕ';

  @override
  String get uncategorized => 'ವರ್ಗೀಕರಿಸಲಾಗಿಲ್ಲ';

  @override
  String get overview => 'ಅವಲೋಕನ';

  @override
  String get noLibrivoxDescription =>
      'ಈ ಶೀರ್ಷಿಕೆಗೆ LibriVox ಯಾವುದೇ ವಿವರಣೆಯನ್ನು ಇನ್ನೂ ಒದಗಿಸಿಲ್ಲ.';

  @override
  String get readers => 'ಓದುಗರು';

  @override
  String get openLinks => 'ಲಿಂಕ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get librivoxPage => 'LibriVox ಪುಟ';

  @override
  String get internetArchive => 'ಇಂಟರ್ನೆಟ್ ಆರ್ಕೈವ್';

  @override
  String get rssFeed => 'RSS ಫೀಡ್';

  @override
  String get downloadZip => 'ಜಿಪ್ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String sectionCountLabel(int count) {
    return '$count ವಿಭಾಗಗಳು';
  }

  @override
  String firstPublished(int year) {
    return 'ಮೊದಲ ಪ್ರಕಟಣೆ $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'ಈ ಶೀರ್ಷಿಕೆಗಾಗಿ ಇನ್ನೂ Open Library ನಿಂದ ಯಾವುದೇ ಅವಲೋಕನ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get subjects => 'ವಿಷಯಗಳು';

  @override
  String get all => 'ಎಲ್ಲಾ';

  @override
  String booksCount(int count) {
    return '$count ಪುಸ್ತಕಗಳು';
  }

  @override
  String get couldNotLoadSubject =>
      'ಇದೀಗ ಈ ವಿಷಯವನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get audiobookDetails => 'ಆಡಿಯೋಬುಕ್ ವಿವರಗಳು';

  @override
  String authorsCountTitle(int count) {
    return '$count ಲೇಖಕರು';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಆಡಿಯೋಬುಕ್‌ಗಳು',
      one: '1 ಆಡಿಯೋಬುಕ್',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ಟ್ರ್ಯಾಕ್ ಪಟ್ಟಿ';

  @override
  String get itemListPlaceholder => 'ಐಟಂ ಪಟ್ಟಿ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ';

  @override
  String get failedToLoad => 'ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get delete => 'ಅಳಿಸಿ';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get moreLikeThis => 'ಈ ರೀತಿ ಇನ್ನಷ್ಟು';

  @override
  String get castAndCrew => 'ಪಾತ್ರವರ್ಗ ಮತ್ತು ಸಿಬ್ಬಂದಿ';

  @override
  String get collection => 'ಸಂಗ್ರಹ';

  @override
  String get episodes => 'ಸಂಚಿಕೆಗಳು';

  @override
  String get nextUp => 'ಮುಂದೆ';

  @override
  String get seasons => 'ಸೀಸನ್‌ಗಳು';

  @override
  String get chapters => 'ಅಧ್ಯಾಯಗಳು';

  @override
  String get features => 'ವೈಶಿಷ್ಟ್ಯಗಳು';

  @override
  String get movies => 'ಚಲನಚಿತ್ರಗಳು';

  @override
  String get musicVideos => 'ಸಂಗೀತ ವಿಡಿಯೋಗಳು';

  @override
  String get other => 'ಇತರೆ';

  @override
  String get discography => 'ಧ್ವನಿಮುದ್ರಿಕೆ';

  @override
  String get similarArtists => 'ಇದೇ ಕಲಾವಿದರು';

  @override
  String get tableOfContents => 'ಪರಿವಿಡಿ';

  @override
  String get tracklist => 'ಟ್ರ್ಯಾಕ್‌ಲಿಸ್ಟ್';

  @override
  String discNumber(int number) {
    return 'ಡಿಸ್ಕ್ $number';
  }

  @override
  String get biography => 'ಜೀವನಚರಿತ್ರೆ';

  @override
  String get authorDetails => 'ಲೇಖಕರ ವಿವರಗಳು';

  @override
  String get noOverviewAvailable =>
      'ಈ ಶೀರ್ಷಿಕೆಗೆ ಇನ್ನೂ ಯಾವುದೇ ಅವಲೋಕನ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get noBiographyAvailable => 'ಈ ಲೇಖಕರಿಗೆ ಯಾವುದೇ ಜೀವನಚರಿತ್ರೆ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get unableToLoadAuthorDetails =>
      'ಇದೀಗ ಲೇಖಕರ ವಿವರಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ.';

  @override
  String published(int year) {
    return 'ಪ್ರಕಟಣೆ $year';
  }

  @override
  String get publicationDateUnknown => 'ಪ್ರಕಟಣೆಯ ದಿನಾಂಕ ತಿಳಿದಿಲ್ಲ';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೀಸನ್‌ಗಳು',
      one: '1 ಸೀಸನ್',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time ಕ್ಕೆ ಮುಗಿಯುತ್ತದೆ';
  }

  @override
  String get items => 'ಐಟಂಗಳು';

  @override
  String get extras => 'ಹೆಚ್ಚುವರಿಗಳು';

  @override
  String get additionalParts => 'ಹೆಚ್ಚುವರಿ ಭಾಗಗಳು';

  @override
  String get behindTheScenes => 'ತೆರೆಯ ಹಿಂದೆ';

  @override
  String get deletedScenes => 'ಅಳಿಸಿದ ದೃಶ್ಯಗಳು';

  @override
  String get featurettes => 'ಫೀಚರೆಟ್‌ಗಳು';

  @override
  String get interviews => 'ಸಂದರ್ಶನಗಳು';

  @override
  String get scenes => 'ದೃಶ್ಯಗಳು';

  @override
  String get shorts => 'ಕಿರುಚಿತ್ರಗಳು';

  @override
  String get trailers => 'ಟ್ರೇಲರ್‌ಗಳು';

  @override
  String timeRemaining(String time) {
    return '$time ಉಳಿದಿದೆ';
  }

  @override
  String endsIn(String time) {
    return '$time ನಲ್ಲಿ ಮುಗಿಯುತ್ತದೆ';
  }

  @override
  String get view => 'ವೀಕ್ಷಿಸಿ';

  @override
  String get resumeReading => 'ಓದುವಿಕೆಯನ್ನು ಪುನರಾರಂಭಿಸಿ';

  @override
  String get read => 'ಓದು';

  @override
  String resumeFrom(String position) {
    return '$position ರಿಂದ ಪುನರಾರಂಭಿಸಿ';
  }

  @override
  String get play => 'ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get startOver => 'ಮತ್ತೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get restart => 'ಮರುಪ್ರಾರಂಭಿಸಿ';

  @override
  String get readOffline => 'ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಓದಿ';

  @override
  String get playOffline => 'ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get audio => 'ಆಡಿಯೋ';

  @override
  String get subtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get version => 'ಆವೃತ್ತಿ';

  @override
  String get cast => 'ಬಿತ್ತರಿಸಿ';

  @override
  String get castMembers => 'ಬಿತ್ತರಿಸಿ';

  @override
  String get trailer => 'ಟ್ರೇಲರ್';

  @override
  String get finished => 'ಮುಗಿದಿದೆ';

  @override
  String get favorited => 'ಮೆಚ್ಚಿನವು';

  @override
  String get favorite => 'ಮೆಚ್ಚಿನ';

  @override
  String get playlist => 'ಪ್ಲೇಪಟ್ಟಿ';

  @override
  String get downloaded => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get finalizingDownload => 'ಅಂತಿಮಗೊಳಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get queuedDownload => 'ಸರತಿಯಲ್ಲಿದೆ';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇನ್ನೂ $count ಸರತಿಯಲ್ಲಿವೆ',
      one: 'ಇನ್ನೂ 1 ಸರತಿಯಲ್ಲಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'ಎಲ್ಲವನ್ನೂ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get download => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get deleteDownloaded => 'ಅಳಿಸಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get goToSeries => 'ಸರಣಿಗೆ ಹೋಗಿ';

  @override
  String get goToAlbum => 'ಆಲ್ಬಮ್‌ಗೆ ಹೋಗಿ';

  @override
  String get goToArtist => 'ಕಲಾವಿದರ ಬಳಿಗೆ ಹೋಗಿ';

  @override
  String get goToAlbumOrArtist => 'ಆಲ್ಬಮ್ ಅಥವಾ ಕಲಾವಿದರಿಗೆ ಹೋಗಿ';

  @override
  String get editMetadata => 'ಮೆಟಾಡೇಟಾ ಸಂಪಾದಿಸಿ';

  @override
  String get less => 'ಕಡಿಮೆ';

  @override
  String get more => 'ಇನ್ನಷ್ಟು';

  @override
  String get deleteItem => 'ಐಟಂ ಅಳಿಸಿ';

  @override
  String get deletePlaylist => 'ಪ್ಲೇಪಟ್ಟಿಯನ್ನು ಅಳಿಸಿ';

  @override
  String get deletePlaylistMessage => 'ಸರ್ವರ್‌ನಿಂದ ಈ ಪ್ಲೇಪಟ್ಟಿಯನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String get deleteItemMessage => 'ಸರ್ವರ್‌ನಿಂದ ಈ ಐಟಂ ಅನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String get failedToDeletePlaylist => 'ಪ್ಲೇಪಟ್ಟಿಯನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get failedToDeleteItem => 'ಐಟಂ ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'ಅಳಿಸುವ ಪ್ರಕ್ರಿಯೆ ಈ ದೋಷದಿಂದಾಗಿ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get renamePlaylist => 'ಪ್ಲೇಪಟ್ಟಿಗೆ ಮರುಹೆಸರಿಸಿ';

  @override
  String get playlistName => 'ಪ್ಲೇಪಟ್ಟಿ ಹೆಸರು';

  @override
  String get deleteDownloadedAlbum => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಆಲ್ಬಮ್ ಅನ್ನು ಅಳಿಸಿ';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" ಗಾಗಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಟ್ರ್ಯಾಕ್‌ಗಳನ್ನು ಅಳಿಸುವುದೇ?';
  }

  @override
  String get downloadedTracksDeleted =>
      'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಟ್ರ್ಯಾಕ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get downloadedTracksDeleteFailed =>
      'ಕೆಲವು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಟ್ರ್ಯಾಕ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗಲಿಲ್ಲ';

  @override
  String get noTracksLoaded => 'ಯಾವುದೇ ಟ್ರ್ಯಾಕ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'ಯಾವುದೇ $itemLabel ಲೋಡ್ ಆಗಿಲ್ಲ';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ ($count ಐಟಂಗಳು)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'ಸರ್ವರ್‌ನಿಂದ \"$name\" ಅನ್ನು ಅಳಿಸಲು ನಿಮಗೆ ಖಚಿತವೇ? ಈ ಕ್ರಿಯೆಯನ್ನು ರದ್ದುಗೊಳಿಸಲಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String get itemDeleted => 'ಐಟಂ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get noPlayableTrailerFound => 'ಪ್ಲೇ ಮಾಡಬಹುದಾದ ಟ್ರೇಲರ್ ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'ಬೆಂಬಲಿಸದ ಪುಸ್ತಕ ಸ್ವರೂಪ: .$extension';
  }

  @override
  String get audioTrack => 'ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್';

  @override
  String get noOtherAudioTracks => 'ಬೇರೆ ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್‌ಗಳಿಲ್ಲ';

  @override
  String get subtitleTrack => 'ಉಪಶೀರ್ಷಿಕೆ ಟ್ರ್ಯಾಕ್';

  @override
  String get none => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get downloadSubtitlesLabel => 'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ...';

  @override
  String get searchOpenSubtitlesPlugin => 'OpenSubtitles ಪ್ಲಗಿನ್ ಬಳಸಿ ಹುಡುಕಿ';

  @override
  String get downloadSubtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get searchingSubtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಹುಡುಕಲಾಗುತ್ತಿದೆ…';

  @override
  String get fetchingSubtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಪಡೆಯಲಾಗುತ್ತಿದೆ';

  @override
  String get downloadingSubtitle => 'ಉಪಶೀರ್ಷಿಕೆ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ…';

  @override
  String get selectedSubtitleInvalid => 'ಆಯ್ಕೆಮಾಡಿದ ಉಪಶೀರ್ಷಿಕೆ ಅಮಾನ್ಯವಾಗಿದೆ.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'ಉಪಶೀರ್ಷಿಕೆ ಡೌನ್‌ಲೋಡ್ ಆಗಿ ಆಯ್ಕೆಯಾಗಿದೆ: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'ಉಪಶೀರ್ಷಿಕೆ ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗಿದೆ. Jellyfin ಐಟಂ ಅನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡುವಾಗ ಅದು ಕಾಣಿಸಿಕೊಳ್ಳಲು ಸ್ವಲ್ಪ ಸಮಯ ತೆಗೆದುಕೊಳ್ಳಬಹುದು.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language ಗಾಗಿ ಯಾವುದೇ ರಿಮೋಟ್ ಉಪಶೀರ್ಷಿಕೆಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';
  }

  @override
  String get selectVersion => 'ಆವೃತ್ತಿಯನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String versionNumber(int number) {
    return 'ಆವೃತ್ತಿ $number';
  }

  @override
  String get downloadAllQuality => 'ಎಲ್ಲವನ್ನೂ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ - ಗುಣಮಟ್ಟ';

  @override
  String get downloadQuality => 'ಡೌನ್‌ಲೋಡ್ ಗುಣಮಟ್ಟ';

  @override
  String get downloadQualityHigh => 'ಹೆಚ್ಚು';

  @override
  String get downloadQualityMedium => 'ಮಧ್ಯಮ';

  @override
  String get downloadQualityLow => 'ಕಡಿಮೆ';

  @override
  String get downloadQualityMobile => 'ಮೊಬೈಲ್';

  @override
  String get originalFileNoReencoding => 'ಮೂಲ ಫೈಲ್, ಮರು-ಎನ್ಕೋಡಿಂಗ್ ಇಲ್ಲ';

  @override
  String get originalFilesNoReencoding => 'ಮೂಲ ಫೈಲ್‌ಗಳು, ಮರು-ಎನ್‌ಕೋಡಿಂಗ್ ಇಲ್ಲ';

  @override
  String get noEpisodesLoaded => 'ಯಾವುದೇ ಸಂಚಿಕೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get downloadScopeTitle => 'ಏನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಬೇಕು';

  @override
  String get downloadAllEpisodes => 'ಎಲ್ಲಾ ಸಂಚಿಕೆಗಳು';

  @override
  String get downloadUnwatchedEpisodes => 'ಎಲ್ಲಾ ನೋಡದ ಸಂಚಿಕೆಗಳು';

  @override
  String get downloadAllMovies => 'ಎಲ್ಲಾ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get downloadUnwatchedMovies => 'ಎಲ್ಲಾ ನೋಡದ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get downloadAllItems => 'ಎಲ್ಲಾ ಐಟಂಗಳು';

  @override
  String get downloadUnwatchedItems => 'ಎಲ್ಲಾ ನೋಡದ ಐಟಂಗಳು';

  @override
  String get downloadScopeLoading => 'ಐಟಂಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get downloadScopeLoadFailed =>
      'ಡೌನ್‌ಲೋಡ್‌ಗಾಗಿ ಐಟಂಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String downloadEstimateTotal(String size) {
    return 'ಒಟ್ಟು ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total ರಲ್ಲಿ $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'ಒಟ್ಟು $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count ಅಜ್ಞಾತ';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel ಗಾಗಿ ಸ್ಥಳೀಯ ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸುವುದೇ?\n\nಇದು ಸಂಗ್ರಹಣಾ ಸ್ಥಳವನ್ನು ಮುಕ್ತಗೊಳಿಸುತ್ತದೆ. ನೀವು ನಂತರ ಮತ್ತೆ ಡೌನ್‌ಲೋಡ್ ಮಾಡಬಹುದು.';
  }

  @override
  String get downloadedFilesDeleted => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get failedToDeleteFiles => 'ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get deleteFiles => 'ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String get director => 'ನಿರ್ದೇಶಕ';

  @override
  String get starring => 'ತಾರಾಗಣ';

  @override
  String get directors => 'ನಿರ್ದೇಶಕರು';

  @override
  String get writer => 'ಬರಹಗಾರ';

  @override
  String get writers => 'ಬರಹಗಾರರು';

  @override
  String get episodeDirector => 'ಸಂಚಿಕೆ ನಿರ್ದೇಶಕರು';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (ಸಂಚಿಕೆ ನಿರ್ದೇಶಕರು)';
  }

  @override
  String get episodeWriter => 'ಸಂಚಿಕೆ ಬರಹಗಾರರು';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (ಸಂಚಿಕೆ ಬರಹಗಾರರು)';
  }

  @override
  String get guestStar => 'ಅತಿಥಿ ಕಲಾವಿದರು';

  @override
  String guestStarWithRole(String role) {
    return '$role (ಅತಿಥಿ ಕಲಾವಿದರು)';
  }

  @override
  String get studio => 'ಸ್ಟುಡಿಯೋ';

  @override
  String studioMoreCount(int count) {
    return '+$count ಇನ್ನಷ್ಟು';
  }

  @override
  String totalEpisodes(int count) {
    return '$count ಸಂಚಿಕೆಗಳು';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'ಸಂಚಿಕೆ $number';
  }

  @override
  String chapterNumber(int number) {
    return 'ಅಧ್ಯಾಯ $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಟ್ರ್ಯಾಕ್‌ಗಳು',
      one: '1 ಟ್ರ್ಯಾಕ್',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಅಧ್ಯಾಯಗಳು',
      one: '1 ಅಧ್ಯಾಯ',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'ಜನನ $date';
  }

  @override
  String died(String date) {
    return 'ಮರಣ $date';
  }

  @override
  String age(int age) {
    return 'ವಯಸ್ಸು $age';
  }

  @override
  String get showLess => 'ಕಡಿಮೆ ತೋರಿಸು';

  @override
  String get readMore => 'ಮುಂದೆ ಓದಿ';

  @override
  String get shuffle => 'ಷಫಲ್';

  @override
  String get shuffleAll => 'ಎಲ್ಲವನ್ನೂ ಶಫಲ್ ಮಾಡಿ';

  @override
  String get shuffleAllMusic => 'ಎಲ್ಲಾ ಸಂಗೀತವನ್ನು ಷಫಲ್ ಮಾಡಿ';

  @override
  String get carSignInPrompt => 'ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿ Moonfin ಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get carServerUnreachable =>
      'ನಿಮ್ಮ ಸರ್ವರ್ ಅನ್ನು ತಲುಪಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ';

  @override
  String get carListenNow => 'ಈಗ ಆಲಿಸಿ';

  @override
  String get carRecentlyPlayed => 'ಇತ್ತೀಚೆಗೆ ಪ್ಲೇ ಮಾಡಿದವು';

  @override
  String get carInstantMix => 'ತತ್‌ಕ್ಷಣದ ಮಿಕ್ಸ್';

  @override
  String downloadsCount(int count) {
    return '$count ಡೌನ್‌ಲೋಡ್‌ಗಳು';
  }

  @override
  String get perfectMatch => 'ಪರಿಪೂರ್ಣ ಹೊಂದಾಣಿಕೆ';

  @override
  String get aiTranslated => 'AI ಅನುವಾದಿತ';

  @override
  String get machineTranslated => 'ಯಂತ್ರ ಅನುವಾದಿತ';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'ಮೊನೊ';

  @override
  String get stereo => 'ಸ್ಟೀರಿಯೋ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'ರಿಮೋಟ್ ಉಪಶೀರ್ಷಿಕೆ $action ಗೆ ಈ ಬಳಕೆದಾರರಿಗೆ Jellyfin ಉಪಶೀರ್ಷಿಕೆ ನಿರ್ವಹಣೆ ಅನುಮತಿ ಅಗತ್ಯವಿದೆ.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'ರಿಮೋಟ್ ಉಪಶೀರ್ಷಿಕೆ $action ಗಾಗಿ ಈ ಐಟಂ ಸರ್ವರ್‌ನಲ್ಲಿ ಕಂಡುಬಂದಿಲ್ಲ.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'ರಿಮೋಟ್ ಉಪಶೀರ್ಷಿಕೆ $action ವಿಫಲವಾಗಿದೆ: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'ರಿಮೋಟ್ ಉಪಶೀರ್ಷಿಕೆ $action ವಿಫಲವಾಗಿದೆ (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'ರಿಮೋಟ್ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು $action ಮಾಡಲು ವಿಫಲವಾಗಿದೆ.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" ಗಾಗಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಎಲ್ಲಾ ಸಂಚಿಕೆಗಳು';
  }

  @override
  String get deleteSeasonFiles =>
      'ಈ ಋತುವಿನಲ್ಲಿ ಎಲ್ಲಾ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಸಂಚಿಕೆಗಳು';

  @override
  String get stillWatching => 'ಇನ್ನೂ ನೋಡುತ್ತಿರುವಿರಾ?';

  @override
  String get unableToLoadTrailerStream =>
      'ಟ್ರೇಲರ್ ಸ್ಟ್ರೀಮ್ ಅನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ.';

  @override
  String get trailerTimedOut => 'ಲೋಡ್ ಮಾಡುವಾಗ ಟ್ರೈಲರ್ ಸಮಯ ಮೀರಿದೆ.';

  @override
  String get playbackFailedForTrailer =>
      'ಈ ಟ್ರೈಲರ್‌ಗಾಗಿ ಪ್ಲೇಬ್ಯಾಕ್ ವಿಫಲವಾಗಿದೆ.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ಆಫ್‌ಲೈನ್ ಪ್ಲೇಬ್ಯಾಕ್ ಸಮಯದಲ್ಲಿ ಬಿತ್ತರಿಸುವಿಕೆ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String castActionFailed(String label, String error) {
    return '$label ಕ್ರಿಯೆ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'ಕಾಸ್ಟ್ ವಾಲ್ಯೂಮ್ ಹೊಂದಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label ನಿಯಂತ್ರಣಗಳು';
  }

  @override
  String get deviceVolume => 'ಸಾಧನದ ಪರಿಮಾಣ';

  @override
  String get unavailable => 'ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get pause => 'ವಿರಾಮ';

  @override
  String get syncPosition => 'ಸಿಂಕ್ ಸ್ಥಾನ';

  @override
  String stopCast(String label) {
    return '$label ನಿಲ್ಲಿಸಿ';
  }

  @override
  String get playerQueue => 'ಪ್ಲೇಬ್ಯಾಕ್ ಸರತಿ';

  @override
  String get playerPreviousQueueItem => 'ಸರತಿಯ ಹಿಂದಿನ ಐಟಂ';

  @override
  String get playerNextQueueItem => 'ಸರತಿಯ ಮುಂದಿನ ಐಟಂ';

  @override
  String get queueIsEmpty => 'ಸರತಿ ಸಾಲು ಖಾಲಿಯಾಗಿದೆ';

  @override
  String trackNumber(int number) {
    return 'ಟ್ರ್ಯಾಕ್ $number';
  }

  @override
  String get remotePlayback => 'ರಿಮೋಟ್ ಪ್ಲೇಬ್ಯಾಕ್';

  @override
  String get castingToGoogleCast => 'Google Cast ಗೆ ಬಿತ್ತರಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get castingViaAirPlay => 'AirPlay ಮೂಲಕ ಬಿತ್ತರಿಸುವುದು';

  @override
  String get castingViaDlna => 'DLNA ಮೂಲಕ ಬಿತ್ತರಿಸುವುದು';

  @override
  String secondsCount(int seconds) {
    return '$seconds ಸೆಕೆಂಡುಗಳು';
  }

  @override
  String get longPressToUnlock => 'ಅನ್‌ಲಾಕ್ ಮಾಡಲು ದೀರ್ಘವಾಗಿ ಒತ್ತಿರಿ';

  @override
  String get off => 'ಆಫ್';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ಆಟೋ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ಆಡಿಯೋ ವಿಳಂಬ';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'ಉಪಶೀರ್ಷಿಕೆ ವಿಳಂಬ';

  @override
  String get reset => 'ಮರುಹೊಂದಿಸಿ';

  @override
  String get unknown => 'ಅಜ್ಞಾತ';

  @override
  String get unknownSize => 'ಅಜ್ಞಾತ ಗಾತ್ರ';

  @override
  String get unknownCodec => 'ಅಜ್ಞಾತ ಕೋಡೆಕ್';

  @override
  String get playbackInformation => 'ಪ್ಲೇಬ್ಯಾಕ್ ಮಾಹಿತಿ';

  @override
  String get showMpvStats => 'mpv ಅಂಕಿಅಂಶಗಳನ್ನು ತೋರಿಸಿ (Shift+I)';

  @override
  String get hideMpvStats => 'mpv ಅಂಕಿಅಂಶಗಳನ್ನು ಮರೆಮಾಡಿ (Shift+I)';

  @override
  String get showPlaybackStats => 'ಪ್ಲೇಬ್ಯಾಕ್ ಅಂಕಿಅಂಶಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get hidePlaybackStats => 'ಪ್ಲೇಬ್ಯಾಕ್ ಅಂಕಿಅಂಶಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get playbackStatsNetworkActivity => 'ನೆಟ್‌ವರ್ಕ್ ಚಟುವಟಿಕೆ';

  @override
  String get playbackStatsBufferHealth => 'ಬಫರ್ ಸ್ಥಿತಿ';

  @override
  String get playbackStatsBufferMemory => 'ಬಫರ್ ಮೆಮೊರಿ';

  @override
  String get playbackStatsRebuffers => 'ಮರುಬಫರ್‌ಗಳು';

  @override
  String get keyboardShortcutsTitle => 'ಕೀಬೋರ್ಡ್ ಶಾರ್ಟ್‌ಕಟ್‌ಗಳು';

  @override
  String get keyboardShortcutsSubtitle =>
      'ಆಪ್, ವೀಡಿಯೋ ಪ್ಲೇಯರ್ ಮತ್ತು ರೀಡರ್‌ಗಾಗಿ ಕೀಗಳು';

  @override
  String get keyboardShortcutsPlayerHint =>
      'ಪ್ಲೇಯರ್ ಬಿಟ್ಟು ಹೋಗದೆಯೇ ಈ ಪಟ್ಟಿಯನ್ನು ನೋಡಲು ವೀಡಿಯೋ ಪ್ಲೇ ಆಗುತ್ತಿರುವಾಗ ? ಅಥವಾ F1 ಒತ್ತಿರಿ.';

  @override
  String get keyboardShortcutsSectionApp => 'ಎಲ್ಲೆಡೆ';

  @override
  String get keyboardShortcutsSectionAppScope => 'ಯಾವುದೇ ಪರದೆಯಲ್ಲಿ';

  @override
  String get keyboardShortcutsSectionPlayer => 'ವೀಡಿಯೋ ಪ್ಲೇಯರ್';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'ವೀಡಿಯೋ ತೆರೆದಿರುವಾಗ, ಪ್ಲೇ ಆಗುತ್ತಿರುವಾಗ ಅಥವಾ ವಿರಾಮಗೊಳಿಸಿದಾಗ';

  @override
  String get keyboardShortcutsSectionReader => 'ಪುಸ್ತಕ ಮತ್ತು ಕಾಮಿಕ್ ರೀಡರ್';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'ಪುಸ್ತಕ ಅಥವಾ ಕಾಮಿಕ್ ಓದುತ್ತಿರುವಾಗ';

  @override
  String get keyNameArrowKeys => 'ಬಾಣದ ಕೀಗಳು';

  @override
  String get keyNameSpace => 'ಸ್ಪೇಸ್';

  @override
  String get keyNameEnter => 'ಎಂಟರ್';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'ಬ್ಯಾಕ್‌ಸ್ಪೇಸ್';

  @override
  String get keyNameDelete => 'ಅಳಿಸಿ';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'ಮುಖಪುಟ';

  @override
  String get keyNameEnd => 'ಅಂತ್ಯ';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'ಸ್ಕ್ರಾಲ್ ವ್ಹೀಲ್';

  @override
  String get shortcutMoveFocus => 'ಐಟಂಗಳ ನಡುವೆ ಚಲಿಸಿ';

  @override
  String get shortcutActivate => 'ಆಯ್ಕೆಮಾಡಿದ ಐಟಂ ತೆರೆಯಿರಿ';

  @override
  String get shortcutGoBack => 'ಹಿಂದೆ ಹೋಗಿ';

  @override
  String get shortcutToggleFullscreen => 'ಫುಲ್‌ಸ್ಕ್ರೀನ್ ಆನ್ ಅಥವಾ ಆಫ್ ಮಾಡಿ';

  @override
  String get shortcutQuit => 'Moonfin ನಿಂದ ನಿರ್ಗಮಿಸಿ';

  @override
  String get shortcutPlayPause => 'ಪ್ಲೇ ಅಥವಾ ವಿರಾಮಗೊಳಿಸಿ';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'ನಿಯಂತ್ರಣಗಳನ್ನು ತೋರಿಸಿ, ಅಥವಾ ಕಾಣಿಸುತ್ತಿದ್ದರೆ ಪ್ಲೇ/ವಿರಾಮಗೊಳಿಸಿ';

  @override
  String get shortcutSeekBack =>
      'ಹಿಂದಕ್ಕೆ ಸರಿಸಿ (ಹೆಚ್ಚು ಹಿಂದಕ್ಕೆ ಸರಿಸಲು ಒತ್ತಿ ಹಿಡಿಯಿರಿ)';

  @override
  String get shortcutSeekForward =>
      'ಮುಂದಕ್ಕೆ ಸರಿಸಿ (ಹೆಚ್ಚು ಮುಂದಕ್ಕೆ ಸರಿಸಲು ಒತ್ತಿ ಹಿಡಿಯಿರಿ)';

  @override
  String get shortcutVolumeUp => 'ವಾಲ್ಯೂಮ್ ಹೆಚ್ಚಿಸಿ';

  @override
  String get shortcutVolumeDown => 'ವಾಲ್ಯೂಮ್ ಕಡಿಮೆ ಮಾಡಿ';

  @override
  String get shortcutMute => 'ಮ್ಯೂಟ್ ಅಥವಾ ಅನ್‌ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get shortcutToggleSubtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಆನ್ ಅಥವಾ ಆಫ್ ಮಾಡಿ';

  @override
  String get shortcutSlower => 'ವೇಗ ಕಡಿಮೆ ಮಾಡಿ';

  @override
  String get shortcutFaster => 'ವೇಗ ಹೆಚ್ಚಿಸಿ';

  @override
  String get shortcutPlaybackInfo => 'ಪ್ಲೇಬ್ಯಾಕ್ ಮಾಹಿತಿ ತೋರಿಸಿ';

  @override
  String get shortcutMpvStats => 'mpv ಅಂಕಿಅಂಶಗಳನ್ನು ಆನ್ ಅಥವಾ ಆಫ್ ಮಾಡಿ';

  @override
  String get shortcutRecropBlackBars => 'ಕಪ್ಪು ಪಟ್ಟಿಗಳನ್ನು ಮತ್ತೆ ಕ್ರಾಪ್ ಮಾಡಿ';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'ಫುಲ್‌ಸ್ಕ್ರೀನ್‌ನಿಂದ ನಿರ್ಗಮಿಸಿ, ಅಥವಾ ಫುಲ್‌ಸ್ಕ್ರೀನ್ ಅಲ್ಲದಿದ್ದರೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get shortcutHideControls => 'ನಿಯಂತ್ರಣಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get shortcutStopPlayback => 'ಪ್ಲೇಬ್ಯಾಕ್ ನಿಲ್ಲಿಸಿ';

  @override
  String get shortcutNextItem => 'ಮುಂದಿನ ಐಟಂ';

  @override
  String get shortcutPreviousItem => 'ಹಿಂದಿನ ಐಟಂ';

  @override
  String get shortcutSkipSegment =>
      'ಆಯ್ಕೆ ಕಾಣಿಸಿದಾಗ ಇಂಟ್ರೋ ಅಥವಾ ಕ್ರೆಡಿಟ್ಸ್ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get shortcutShowShortcuts => 'ಈ ಪಟ್ಟಿಯನ್ನು ತೋರಿಸಿ';

  @override
  String get shortcutNextPage => 'ಮುಂದಿನ ಪುಟ';

  @override
  String get shortcutPreviousPage => 'ಹಿಂದಿನ ಪುಟ';

  @override
  String get shortcutScrollPage => 'ಪುಟವನ್ನು ಸ್ಕ್ರಾಲ್ ಮಾಡಿ (ಇ-ಬುಕ್‌ಗಳು)';

  @override
  String get shortcutFirstPage => 'ಮೊದಲ ಪುಟ, ಅಥವಾ ಅಧ್ಯಾಯದ ಆರಂಭ';

  @override
  String get shortcutLastPage => 'ಕೊನೆಯ ಪುಟ, ಅಥವಾ ಅಧ್ಯಾಯದ ಅಂತ್ಯ';

  @override
  String get shortcutZoom => 'ಜೂಮ್ ಇನ್ ಅಥವಾ ಔಟ್ ಮಾಡಿ (ಕಾಮಿಕ್ಸ್)';

  @override
  String get shortcutResetZoom => 'ಜೂಮ್ ಮರುಹೊಂದಿಸಿ (ಕಾಮಿಕ್ಸ್)';

  @override
  String get playback => 'ಪ್ಲೇಬ್ಯಾಕ್';

  @override
  String get playMethod => 'ಆಟದ ವಿಧಾನ';

  @override
  String get directPlay => 'ನೇರ ಆಟ';

  @override
  String get directStream => 'ನೇರ ಸ್ಟ್ರೀಮ್';

  @override
  String get transcoding => 'ಟ್ರಾನ್ಸ್ಕೋಡಿಂಗ್';

  @override
  String get transcodeReasons => 'ಟ್ರಾನ್ಸ್ಕೋಡ್ ಕಾರಣಗಳು';

  @override
  String get player => 'ಪ್ಲೇಯರ್';

  @override
  String get container => 'ಕಂಟೈನರ್';

  @override
  String get bitrate => 'ಬಿಟ್ರೇಟ್';

  @override
  String get video => 'ವೀಡಿಯೊ';

  @override
  String get resolution => 'ರೆಸಲ್ಯೂಶನ್';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'ವೀಡಿಯೋ ರೆಂಡರರ್';

  @override
  String get videoRendererDescription =>
      'ನೇಟಿವ್ ವಿಂಡೋ ಅತ್ಯಂತ ಸುಗಮ ಚಲನೆಯನ್ನು ನೀಡುತ್ತದೆ ಮತ್ತು HDR ಅನ್ನು ಯಾವುದೇ ಬದಲಾವಣೆಯಿಲ್ಲದೆ ಡಿಸ್‌ಪ್ಲೇಗೆ ಕಳುಹಿಸುತ್ತದೆ. ವೀಡಿಯೋ ಸರಿಯಾಗಿ ಪ್ಲೇ ಆಗದಿದ್ದರೆ ಬೇರೆ ಆಯ್ಕೆಯನ್ನು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get videoRendererNativeWindow => 'ನೇಟಿವ್ ವಿಂಡೋ (ಶಿಫಾರಸು ಮಾಡಲಾಗಿದೆ)';

  @override
  String get videoRendererNativeHdrOnly => 'HDR ಗೆ ಮಾತ್ರ ನೇಟಿವ್ ವಿಂಡೋ';

  @override
  String get videoRendererInApp => 'ಆ್ಯಪ್ ಒಳಗೆ (ಹಳೆಯದು)';

  @override
  String get track => 'ಟ್ರ್ಯಾಕ್';

  @override
  String get channels => 'ಚಾನೆಲ್‌ಗಳು';

  @override
  String get format => 'ಫಾರ್ಮ್ಯಾಟ್';

  @override
  String get external => 'ಬಾಹ್ಯ';

  @override
  String get embedded => 'ಎಂಬೆಡ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String castSessionError(String protocol) {
    return '$protocol ಸೆಷನ್ ದೋಷ';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'ಪುಸ್ತಕದ ವಿವರಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'ಅಪ್ಲಿಕೇಶನ್‌ನಲ್ಲಿ EPUB ರೆಂಡರಿಂಗ್ ಇನ್ನೂ ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get bookReadingUnavailableTitle =>
      'Apple TV ಯಲ್ಲಿ ಪುಸ್ತಕಗಳನ್ನು ಓದಲಾಗುವುದಿಲ್ಲ';

  @override
  String get bookReadingUnavailableMessage =>
      'ಇದನ್ನು ಓದಲು ಫೋನ್, ಟ್ಯಾಬ್ಲೆಟ್ ಅಥವಾ ಕಂಪ್ಯೂಟರ್‌ನಲ್ಲಿ Moonfin ತೆರೆಯಿರಿ. ಆಡಿಯೋಬುಕ್‌ಗಳು ಇಲ್ಲಿಯೂ ಪ್ಲೇ ಆಗುತ್ತವೆ.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'ಈ ಸ್ವರೂಪವನ್ನು (.$extension) ಇನ್ನೂ ಆ್ಯಪ್‌ನಲ್ಲಿ ತೋರಿಸಲಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'ಎಂಬೆಡೆಡ್ ಡಾಕ್ಯುಮೆಂಟ್ ರೆಂಡರಿಂಗ್ ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get couldNotOpenExternalViewer =>
      'ಬಾಹ್ಯ ವೀಕ್ಷಕವನ್ನು ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ಆ್ಯಪ್‌ನಲ್ಲಿನ ರೀಡರ್ ತೆರೆಯಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label ನಲ್ಲಿ ಬುಕ್‌ಮಾರ್ಕ್ ಈಗಾಗಲೇ ಉಳಿಸಲಾಗಿದೆ.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'ಬುಕ್‌ಮಾರ್ಕ್ ಸೇರಿಸಲಾಗಿದೆ: $label';
  }

  @override
  String get noBookmarksYet =>
      'ಇನ್ನೂ ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳಿಲ್ಲ.\nನಿಮ್ಮ ಸ್ಥಾನವನ್ನು ಉಳಿಸಲು ಓದುವಾಗ ಬುಕ್‌ಮಾರ್ಕ್ ಐಕಾನ್ ಅನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get noTableOfContentsAvailable => 'ಯಾವುದೇ ಪರಿವಿಡಿ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String pageLabel(int number) {
    return 'ಪುಟ $number';
  }

  @override
  String get position => 'ಸ್ಥಾನ';

  @override
  String get bookReader => 'ಪುಸ್ತಕ ಓದುಗ';

  @override
  String formatExtension(String extension) {
    return 'ಸ್ವರೂಪ: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% ಓದಲಾಗಿದೆ';
  }

  @override
  String get updating => 'ನವೀಕರಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get markUnread => 'ಓದದಿರುವುದನ್ನು ಗುರುತಿಸಿ';

  @override
  String get markAsRead => 'ಓದಿದಂತೆ ಗುರುತಿಸಿ';

  @override
  String get reloadReader => 'ರೀಡರ್ ಅನ್ನು ಮರುಲೋಡ್ ಮಾಡಿ';

  @override
  String get noPagesFound => 'ಯಾವುದೇ ಪುಟಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get failedToDecodePageImage =>
      'ಪುಟದ ಚಿತ್ರವನ್ನು ಡಿಕೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ.';

  @override
  String resetZoom(String zoom) {
    return 'ಝೂಮ್ ಮರುಹೊಂದಿಸಿ (${zoom}x)';
  }

  @override
  String get singlePage => 'ಏಕ ಪುಟ';

  @override
  String get twoPageSpread => 'ಎರಡು ಪುಟಗಳ ಹರಡುವಿಕೆ';

  @override
  String get addBookmark => 'ಬುಕ್ಮಾರ್ಕ್ ಸೇರಿಸಿ';

  @override
  String get bookmarksEllipsis => 'ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳು...';

  @override
  String get markedAsRead => 'ಓದಿದೆ ಎಂದು ಗುರುತಿಸಲಾಗಿದೆ';

  @override
  String get markedAsUnread => 'ಓದಿಲ್ಲ ಎಂದು ಗುರುತಿಸಲಾಗಿದೆ';

  @override
  String failedToUpdateReadState(String error) {
    return 'ಓದಿದ ಸ್ಥಿತಿಯನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get themeSystem => 'ಥೀಮ್: ವ್ಯವಸ್ಥೆ';

  @override
  String get themeLight => 'ಥೀಮ್: ಬೆಳಕು';

  @override
  String get themeDark => 'ಥೀಮ್: ಡಾರ್ಕ್';

  @override
  String get themeSepia => 'ಥೀಮ್: ಸೆಪಿಯಾ';

  @override
  String get invertColorsFixedLayout => 'ವಿಲೋಮ ಬಣ್ಣಗಳು (ಸ್ಥಿರ ವಿನ್ಯಾಸ)';

  @override
  String get invertColorsPdf => 'ವಿಲೋಮ ಬಣ್ಣಗಳು (PDF)';

  @override
  String get preparingInAppReader =>
      'ಅಪ್ಲಿಕೇಶನ್‌ನಲ್ಲಿ ರೀಡರ್ ಅನ್ನು ಸಿದ್ಧಪಡಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get pdfDataNotAvailable => 'PDF ಡೇಟಾ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get readerFallbackModeActive => 'ರೀಡರ್ ಫಾಲ್‌ಬ್ಯಾಕ್ ಮೋಡ್ ಸಕ್ರಿಯವಾಗಿದೆ';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್ $extension ಫೈಲ್‌ಗಳಿಗಾಗಿ ಎಂಬೆಡೆಡ್ ಡಾಕ್ಯುಮೆಂಟ್ ಎಂಜಿನ್ ಅನ್ನು ಹೋಸ್ಟ್ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'ಬೆಂಬಲಿತ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್ ಗುರಿಗೆ ಬದಲಾಯಿಸಿದ ನಂತರ ರೀಲೋಡ್ ರೀಡರ್ ಅನ್ನು ಬಳಸಿ (Android, iOS, macOS).';

  @override
  String get openExternally => 'ಬಾಹ್ಯವಾಗಿ ತೆರೆಯಿರಿ';

  @override
  String get noEpubChaptersFound => 'ಯಾವುದೇ EPUB ಅಧ್ಯಾಯಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get readerNotReady => 'ಓದುಗ ಸಿದ್ಧವಾಗಿಲ್ಲ.';

  @override
  String get seriesRecordings => 'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get now => 'ಈಗ';

  @override
  String get sports => 'ಕ್ರೀಡೆಗಳು';

  @override
  String get news => 'ಸುದ್ದಿ';

  @override
  String get kids => 'ಮಕ್ಕಳು';

  @override
  String get premiere => 'ಪ್ರಥಮ ಪ್ರದರ್ಶನ';

  @override
  String get guideRepeatBadge => 'ಪುನರಾವರ್ತಿಸಿ';

  @override
  String get guideTimeline => 'ಮಾರ್ಗದರ್ಶಿ ಟೈಮ್‌ಲೈನ್';

  @override
  String failedToLoadGuide(String error) {
    return 'ಗೈಡ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get noChannelsFound => 'ಯಾವುದೇ ಚಾನಲ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get noProgramData => 'ಕಾರ್ಯಕ್ರಮದ ಮಾಹಿತಿ ಇಲ್ಲ';

  @override
  String get liveBadge => 'ಲೈವ್';

  @override
  String get liveTvJumpToLive => 'ಲೈವ್‌ಗೆ ಹೋಗಿ';

  @override
  String guideNextProgram(String time, String title) {
    return 'ಮುಂದೆ: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesನಿ ಬಾಕಿ';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursಗಂ ಬಾಕಿ';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursಗಂ $minutesನಿ ಬಾಕಿ';
  }

  @override
  String get movie => 'ಚಲನಚಿತ್ರ';

  @override
  String get removedFromFavoriteChannels =>
      'ಮೆಚ್ಚಿನ ಚಾನಲ್‌ಗಳಿಂದ ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String get addedToFavoriteChannels => 'ಮೆಚ್ಚಿನ ಚಾನಲ್‌ಗಳಿಗೆ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String get failedToUpdateFavoriteChannel =>
      'ಮೆಚ್ಚಿನ ಚಾನಲ್ ಅನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get unfavoriteChannel => 'ಮೆಚ್ಚಿನವಲ್ಲದ ಚಾನಲ್';

  @override
  String get favoriteChannel => 'ಮೆಚ್ಚಿನ ಚಾನಲ್';

  @override
  String get record => 'ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'ಮುಂದಿನ ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ನಿಗದಿಪಡಿಸಲಾಗಿದೆ, ಆದರೆ ಮಾರ್ಗದರ್ಶಿಯಲ್ಲಿ ಮುಂದಿನ ಸಂಚಿಕೆಗಳಿಲ್ಲ';

  @override
  String get seriesRecordingSkipsShowing =>
      'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ಈ ಪ್ರಸಾರವನ್ನು ಬಿಟ್ಟುಬಿಡುತ್ತದೆ';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'ಯಾವ ಸಂಚಿಕೆಗಳನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡಬೇಕು?';

  @override
  String get seriesRecordingAllEpisodes => 'ಎಲ್ಲಾ ಸಂಚಿಕೆಗಳು';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'ಮರುಪ್ರಸಾರಗಳೂ ಸೇರಿದಂತೆ ಪ್ರತಿಯೊಂದು ಪ್ರಸಾರ';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'ಇನ್ನೂ ರೆಕಾರ್ಡ್ ಆಗದ ಸಂಚಿಕೆಗಳು';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿ ಈಗಾಗಲೇ ಇರುವ ಸಂಚಿಕೆಗಳನ್ನು ಬಿಟ್ಟು ಪ್ರತಿ ಸಂಚಿಕೆಯನ್ನು ಒಮ್ಮೆ ಮಾತ್ರ ರೆಕಾರ್ಡ್ ಮಾಡುತ್ತದೆ';

  @override
  String get seriesRecordingNewEpisodesOnly => 'ಹೊಸ ಸಂಚಿಕೆಗಳು ಮಾತ್ರ';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'ಮೊದಲ ಪ್ರಸಾರಗಳು ಮಾತ್ರ, ಮರುಪ್ರಸಾರಗಳಿಲ್ಲ';

  @override
  String get seriesRecordingSettings => 'ಸರಣಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get seriesRecordingUpdated => 'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get failedToUpdateSeriesRecording =>
      'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ನವೀಕರಿಸಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ';

  @override
  String get recordCurrentEpisode => 'ಈ ಸಂಚಿಕೆ ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String get recordCurrentProgram => 'ಈ ಕಾರ್ಯಕ್ರಮ ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String get cancelCurrentRecording => 'ಈ ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get cancelRecordingAction => 'ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಮಾಡಿ';

  @override
  String get programSetToRecord => 'ಪ್ರೋಗ್ರಾಂ ರೆಕಾರ್ಡ್ ಮಾಡಲು ಹೊಂದಿಸಲಾಗಿದೆ';

  @override
  String get recordingCancelled => 'ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದಾಗಿದೆ';

  @override
  String get unableToCreateRecording => 'ರೆಕಾರ್ಡಿಂಗ್ ರಚಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get recordSeries => 'ಸರಣಿ ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String get seriesSetToRecord => 'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ನಿಗದಿಪಡಿಸಲಾಗಿದೆ';

  @override
  String get seriesRecordingCancelled => 'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get unableToCreateSeriesRecording =>
      'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ರಚಿಸಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ';

  @override
  String get watch => 'ವೀಕ್ಷಿಸಿ';

  @override
  String get watchChannelLive => 'ಚಾನೆಲ್ ಲೈವ್ ಆಗಿ ನೋಡಿ';

  @override
  String get liveTvWatchFromStart => 'ಆರಂಭದಿಂದ ನೋಡಿ';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'ಈ ಕಾರ್ಯಕ್ರಮವನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ, ಆದ್ದರಿಂದ ನೀವು ಅದನ್ನು ಆರಂಭದಿಂದಲೇ ನೋಡಬಹುದು.';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String failedToPlayChannel(String name) {
    return '$name ಪ್ಲೇ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';
  }

  @override
  String get playbackStreamLost =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ನಿಂತಿದೆ ಮತ್ತು ಪುನರಾರಂಭಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get playbackVideoUnsupported =>
      'ಈ ಸಾಧನಕ್ಕೆ ಈ ವೀಡಿಯೋ ಫಾರ್ಮ್ಯಾಟ್ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ. ಬಾಹ್ಯ ಪ್ಲೇಯರ್ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'ಮರುಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ… ($total ರಲ್ಲಿ $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'ಡಿಸ್‌ಪ್ಲೇಯನ್ನು $fps fps ಗೆ ಹೊಂದಿಸಲಾಗುತ್ತಿದೆ…';
  }

  @override
  String get playerLoadingStream => 'ಸ್ಟ್ರೀಮ್ ಲೋಡ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get playerStoppingPrevious => 'ಹಿಂದಿನ ಪ್ಲೇಬ್ಯಾಕ್ ನಿಲ್ಲಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get playerRestoringPosition => 'ನಿಲ್ಲಿಸಿದ ಸ್ಥಾನಕ್ಕೆ ಮರಳಲಾಗುತ್ತಿದೆ...';

  @override
  String get failedToLoadRecordings =>
      'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get scheduledInNext24Hours => 'ಮುಂದಿನ 24 ಗಂಟೆಗಳಲ್ಲಿ ನಿಗದಿಪಡಿಸಲಾಗಿದೆ';

  @override
  String get recentRecordings => 'ಇತ್ತೀಚಿನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get tvSeries => 'ಟಿವಿ ಸರಣಿ';

  @override
  String get failedToLoadSchedule => 'ವೇಳಾಪಟ್ಟಿಯನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get noScheduledRecordings => 'ಯಾವುದೇ ನಿಗದಿತ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳಿಲ್ಲ';

  @override
  String get cancelRecording => 'ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಗೊಳಿಸುವುದೇ?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" ನ ನಿಗದಿತ ರೆಕಾರ್ಡಿಂಗ್ ಅನ್ನು ರದ್ದುಮಾಡುವುದೇ?';
  }

  @override
  String get no => 'ಇಲ್ಲ';

  @override
  String get yesCancel => 'ಹೌದು, ರದ್ದುಮಾಡಿ';

  @override
  String get failedToCancelRecording => 'ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಗೊಳಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get failedToLoadSeriesRecordings =>
      'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get noSeriesRecordings => 'ಯಾವುದೇ ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳಿಲ್ಲ';

  @override
  String get cancelSeriesRecording => 'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಮಾಡಿ';

  @override
  String get cancelSeriesRecordingQuestion =>
      'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಗೊಳಿಸುವುದೇ?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" ರೆಕಾರ್ಡಿಂಗ್ ನಿಲ್ಲಿಸುವುದೇ?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ರದ್ದುಗೊಳಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get searchThisLibrary => 'ಈ ಗ್ರಂಥಾಲಯವನ್ನು ಹುಡುಕಿ...';

  @override
  String get searchEllipsis => 'ಹುಡುಕು...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" ಗಾಗಿ ಯಾವುದೇ ಫಲಿತಾಂಶಗಳಿಲ್ಲ';
  }

  @override
  String searchFailedError(String error) {
    return 'ಹುಡುಕಾಟ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return '$sources ನಲ್ಲಿ ಇನ್ನೂ ಹುಡುಕಲಾಗುತ್ತಿದೆ';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr ಖಾತೆ ಪ್ರಕಾರ';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'ಸ್ಥಳೀಯ';

  @override
  String get savedMedia => 'ಉಳಿಸಿದ ಮಾಧ್ಯಮ';

  @override
  String get tvShows => 'ಟಿವಿ ಶೋಗಳು';

  @override
  String get music => 'ಸಂಗೀತ';

  @override
  String get musicAlbums => 'ಸಂಗೀತ ಆಲ್ಬಂಗಳು';

  @override
  String get noMediaInFilter => 'ಈ ಫಿಲ್ಟರ್‌ನಲ್ಲಿ ಯಾವುದೇ ಮಾಧ್ಯಮವಿಲ್ಲ';

  @override
  String get noDownloadedMediaYet =>
      'ಇನ್ನೂ ಯಾವುದೇ ಮಾಧ್ಯಮವನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿಲ್ಲ';

  @override
  String get browseLibrary => 'ಲೈಬ್ರರಿ ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get deleteDownload => 'ಡೌನ್‌ಲೋಡ್ ಅಳಿಸಿ';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" ಮತ್ತು ಅದರ ಫೈಲ್‌ಗಳನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';
  }

  @override
  String tracksCount(int count) {
    return '$count ಟ್ರ್ಯಾಕ್‌ಗಳು';
  }

  @override
  String get album => 'ಆಲ್ಬಮ್';

  @override
  String get playAlbum => 'ಆಲ್ಬಮ್ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String failedToLoadAlbum(String error) {
    return 'ಆಲ್ಬಮ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name ಗಾಗಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಯಾವುದೇ ಟ್ರ್ಯಾಕ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';
  }

  @override
  String get season => 'ಸೀಸನ್';

  @override
  String get errorLoadingEpisodes => 'ಸಂಚಿಕೆಗಳನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ';

  @override
  String get noDownloadedEpisodes => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಸಂಚಿಕೆಗಳಿಲ್ಲ';

  @override
  String get deleteEpisode => 'ಸಂಚಿಕೆಯನ್ನು ಅಳಿಸಿ';

  @override
  String removeName(String name) {
    return '\"$name\" ಅನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes ನಿಮಿ';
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
    return 'ಸಂಚಿಕೆ $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'ಸಂಚಿಕೆ $first-$last';
  }

  @override
  String get seriesNotFound => 'ಸರಣಿ ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get errorLoadingSeries => 'ಸರಣಿಯನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ';

  @override
  String get downloadedEpisodes => 'ಸಂಚಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String seasonNumber(int number) {
    return 'ಸೀಸನ್ $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'ವಿಶೇಷತೆಗಳು';

  @override
  String get deleteSeason => 'ಸೀಸನ್ ಅಳಿಸಿ';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season ನಲ್ಲಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಎಲ್ಲಾ ಸಂಚಿಕೆಗಳನ್ನು ಅಳಿಸುವುದೇ?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಂಚಿಕೆಗಳು',
      one: '1 ಸಂಚಿಕೆ',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ಶೇಖರಣಾ ನಿರ್ವಹಣೆ';

  @override
  String get storageBreakdown => 'ಶೇಖರಣಾ ಸ್ಥಗಿತ';

  @override
  String get downloadedItems => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಐಟಂಗಳು';

  @override
  String get activeDownloads => 'ಸಕ್ರಿಯ ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಐಟಂಗಳು',
      one: '1 ಐಟಂ',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit ರಲ್ಲಿ $used';
  }

  @override
  String get savedMediaSelectItems => 'ಐಟಂಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get savedMediaNoDownloads => 'ಇನ್ನೂ ಏನನ್ನೂ ಉಳಿಸಲಾಗಿಲ್ಲ';

  @override
  String get savedMediaNoDownloadsDetail =>
      'ನೀವು ಪ್ರಾರಂಭಿಸಿದ ಡೌನ್‌ಲೋಡ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ ಮತ್ತು ಸಂಪರ್ಕವಿಲ್ಲದೆಯೂ ಪ್ಲೇ ಆಗುತ್ತವೆ.';

  @override
  String get savedMediaNoActiveDownloads => 'ಪ್ರಸ್ತುತ ಏನೂ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿಲ್ಲ';

  @override
  String get savedMediaNoResults =>
      'ಆ ಹುಡುಕಾಟಕ್ಕೆ ಹೊಂದಿಕೆಯಾಗುವ ಯಾವುದೇ ಡೌನ್‌ಲೋಡ್‌ಗಳಿಲ್ಲ';

  @override
  String get savedMediaPlayFromStart => 'ಮೊದಲಿನಿಂದ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get savedMediaGoToDetails => 'ವಿವರಗಳಿಗೆ ಹೋಗಿ';

  @override
  String get savedMediaDeleteDownload => 'ಡೌನ್‌ಲೋಡ್ ಅಳಿಸಿ';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season ಅಳಿಸಿ';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಂಚಿಕೆಗಳನ್ನು ಅಳಿಸಿ',
      one: '1 ಸಂಚಿಕೆಯನ್ನು ಅಳಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'ಸರಣಿ ತೆರೆಯಿರಿ';

  @override
  String get savedMediaPlayNextUnwatched => 'ನೋಡದ ಮುಂದಿನ ಸಂಚಿಕೆ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get savedMediaRead => 'ಓದು';

  @override
  String get savedMediaCancelDownload => 'ಡೌನ್‌ಲೋಡ್ ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get sortBySize => 'ಗಾತ್ರ';

  @override
  String get sortByName => 'ಹೆಸರು';

  @override
  String get sortByDateAdded => 'ಸೇರಿಸಿದ ದಿನಾಂಕ';

  @override
  String get storageLimit => 'ಶೇಖರಣಾ ಮಿತಿ';

  @override
  String get noLimit => 'ಮಿತಿ ಇಲ್ಲ';

  @override
  String get deleteAllDownloads => 'ಎಲ್ಲಾ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String get deleteAllDownloadsWarning =>
      'ಇದು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾದ ಎಲ್ಲಾ ಮಾಧ್ಯಮ ಫೈಲ್‌ಗಳನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ ಮತ್ತು ರದ್ದುಗೊಳಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get deleteAll => 'ಎಲ್ಲವನ್ನೂ ಅಳಿಸಿ';

  @override
  String get deleteSelected => 'ಆಯ್ಕೆ ಮಾಡಿರುವುದನ್ನು ಅಳಿಸಿ';

  @override
  String deleteSelectedCount(int count) {
    return 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ $count ಐಟಂಗಳನ್ನು ಅಳಿಸುವುದೇ?';
  }

  @override
  String get musicAndAudiobooks => 'ಸಂಗೀತ ಮತ್ತು ಆಡಿಯೋಬುಕ್‌ಗಳು';

  @override
  String get images => 'ಚಿತ್ರಗಳು';

  @override
  String get database => 'ಡೇಟಾಬೇಸ್';

  @override
  String ofStorageLimit(String limit) {
    return '$limit ಮಿತಿಯಲ್ಲಿ';
  }

  @override
  String get settings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get settingsSearchHint => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get authentication => 'ದೃಢೀಕರಣ';

  @override
  String get autoLoginServerManagement => 'ಸ್ವಯಂ ಲಾಗಿನ್, ಸರ್ವರ್ ನಿರ್ವಹಣೆ';

  @override
  String get pinCode => 'ಪಿನ್ ಕೋಡ್';

  @override
  String get setUpPinCodeProtection => 'ಪಿನ್ ಕೋಡ್ ರಕ್ಷಣೆಯನ್ನು ಹೊಂದಿಸಿ';

  @override
  String get parentalControls => 'ಪೋಷಕರ ನಿಯಂತ್ರಣಗಳು';

  @override
  String get contentRatingRestrictions => 'ವಿಷಯ ರೇಟಿಂಗ್ ನಿರ್ಬಂಧಗಳು';

  @override
  String get bitRateResolutionBehavior => 'ಬಿಟ್ರೇಟ್, ರೆಸಲ್ಯೂಶನ್, ನಡವಳಿಕೆ';

  @override
  String get languageSizeAppearance => 'ಭಾಷೆ, ಗಾತ್ರ, ನೋಟ';

  @override
  String get qualityStorage => 'ಗುಣಮಟ್ಟ, ಸಂಗ್ರಹಣೆ';

  @override
  String get mediaRequestIntegration => 'ಮಾಧ್ಯಮ ವಿನಂತಿ ಏಕೀಕರಣ';

  @override
  String get switchServer => 'ಸರ್ವರ್ ಬದಲಿಸಿ';

  @override
  String get signOut => 'ಸೈನ್ ಔಟ್';

  @override
  String get versionLicenses => 'ಆವೃತ್ತಿ, ಪರವಾನಗಿಗಳು';

  @override
  String get account => 'ಖಾತೆ';

  @override
  String get signInAndSecurity => 'ಸೈನ್ ಇನ್ ಮತ್ತು ಭದ್ರತೆ';

  @override
  String get administration => 'ಆಡಳಿತ';

  @override
  String get serverSettingsUsersLibraries =>
      'ಸರ್ವರ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು, ಬಳಕೆದಾರರು, ಲೈಬ್ರರಿಗಳು';

  @override
  String get customization => 'ಗ್ರಾಹಕೀಕರಣ';

  @override
  String get themeAndLayout => 'ಥೀಮ್ ಮತ್ತು ಲೇಔಟ್';

  @override
  String get videoAndSubtitles => 'ವೀಡಿಯೊ ಮತ್ತು ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get pluginAndRequests => 'ಪ್ಲಗಿನ್ ಮತ್ತು ವಿನಂತಿಗಳು';

  @override
  String get customizeAccountPlaybackInterface =>
      'ಖಾತೆ, ಪ್ಲೇಬ್ಯಾಕ್ ಮತ್ತು ಇಂಟರ್ಫೇಸ್ ನಡವಳಿಕೆಯನ್ನು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ';

  @override
  String optionsCount(int count) {
    return '$count ಆಯ್ಕೆಗಳು';
  }

  @override
  String get themeAndAppearance => 'ಥೀಮ್ ಮತ್ತು ಗೋಚರತೆ';

  @override
  String get focusBorderColor => 'ಫೋಕಸ್ ಬಾರ್ಡರ್ ಕಲರ್';

  @override
  String get focusColorThemeDefault => 'ಥೀಮ್ ಡೀಫಾಲ್ಟ್';

  @override
  String get watchedIndicators => 'ಸೂಚಕಗಳನ್ನು ವೀಕ್ಷಿಸಲಾಗಿದೆ';

  @override
  String get showPosterLabels => 'ಪೋಸ್ಟರ್ ಲೇಬಲ್‌ಗಳು';

  @override
  String get showPosterLabelsSubtitle =>
      'ಪೋಸ್ಟರ್‌ಗಳ ಮೇಲೆ 4K ಅಥವಾ HDR ನಂತಹ ಲೇಬಲ್‌ಗಳನ್ನು ತೋರಿಸಿ.';

  @override
  String get always => 'ಯಾವಾಗಲೂ';

  @override
  String get mixedRowsOnly => 'ಮಿಶ್ರ ಸಾಲುಗಳು ಮಾತ್ರ';

  @override
  String get hideUnwatched => 'ವೀಕ್ಷಿಸದಿರುವುದನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get episodesOnly => 'ಸಂಚಿಕೆಗಳು ಮಾತ್ರ';

  @override
  String get never => 'ಎಂದಿಗೂ ಇಲ್ಲ';

  @override
  String get focusExpansionAnimation => 'ಫೋಕಸ್ ವಿಸ್ತರಣೆ ಅನಿಮೇಷನ್';

  @override
  String get desktopUiScale => 'ಡೆಸ್ಕ್‌ಟಾಪ್ UI ಸ್ಕೇಲ್';

  @override
  String get scaleFocusedCards =>
      'ಸ್ಕೇಲ್ ಫೋಕಸ್ಡ್ ಅಥವಾ ಹೋವರ್ಡ್ ಕಾರ್ಡ್‌ಗಳು ಮತ್ತು ಟೈಲ್ಸ್';

  @override
  String get seriesThumbnails => 'ಸರಣಿ ಥಂಬ್‌ನೇಲ್‌ಗಳು';

  @override
  String get seriesThumbnailsDescription =>
      'ಸಂಚಿಕೆಗಳು ಮಾತ್ರ: ಪ್ರತಿ ಸಾಲಿನ ಚಿತ್ರ ಪ್ರಕಾರಕ್ಕೆ ಹೊಂದಿಕೆಯಾಗುವ ಸರಣಿ ಕಲಾಕೃತಿಯನ್ನು ಬಳಸಿ';

  @override
  String get homeRowInfoOverlay => 'ಮುಖಪುಟ ಸಾಲಿನ ಮಾಹಿತಿ ಓವರ್‌ಲೇ';

  @override
  String get showTitleMetadataOnHomeRows =>
      'ಹೋಮ್ ಸಾಲುಗಳನ್ನು ಬ್ರೌಸ್ ಮಾಡುವಾಗ ಶೀರ್ಷಿಕೆ ಮತ್ತು ಮೆಟಾಡೇಟಾವನ್ನು ತೋರಿಸಿ';

  @override
  String get clockDisplay => 'ಗಡಿಯಾರ ಪ್ರದರ್ಶನ';

  @override
  String get inMenus => 'ಮೆನುಗಳಲ್ಲಿ';

  @override
  String get inVideo => 'ವೀಡಿಯೊದಲ್ಲಿ';

  @override
  String get seasonalEffects => 'ಕಾಲೋಚಿತ ಪರಿಣಾಮಗಳು';

  @override
  String get seasonalEffectsDescription =>
      'ದೃಶ್ಯ ಪರಿಣಾಮಗಳು ಮತ್ತು ಕಾಲೋಚಿತ ಅಲಂಕಾರಗಳು';

  @override
  String get loadingAnimation => 'ಲೋಡಿಂಗ್ ಅನಿಮೇಶನ್';

  @override
  String get loadingAnimationDescription =>
      'Moonfin ನಾದ್ಯಂತ ಬಳಸುವ ಲೋಡಿಂಗ್ ಅನಿಮೇಷನ್‌ಗಳನ್ನು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ';

  @override
  String get loadingAnimationConfiguration => 'ಲೋಡಿಂಗ್ ಅನಿಮೇಶನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get loadingAnimationImage => 'ಚಿತ್ರ';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin ಲೋಗೋ';

  @override
  String get loadingAnimationImageSpinner => 'ಸ್ಪಿನ್ನರ್';

  @override
  String get loadingAnimationImageRunner => 'ರನ್ನರ್';

  @override
  String get loadingAnimationImageMoonPhases => 'ಚಂದ್ರನ ಕಲೆಗಳು';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin ಹಂತಗಳು';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin ಹಂತಗಳು';

  @override
  String get loadingAnimationSize => 'ಅನಿಮೇಷನ್ ಗಾತ್ರ';

  @override
  String get loadingAnimationSizeThumbnail => 'ಥಂಬ್‌ನೇಲ್';

  @override
  String get loadingAnimationSizeSmall => 'ಚಿಕ್ಕದು';

  @override
  String get loadingAnimationSizeMedium => 'ಮಧ್ಯಮ';

  @override
  String get loadingAnimationSizeLarge => 'ದೊಡ್ಡದು';

  @override
  String get loadingAnimationPosition => 'ಅನಿಮೇಷನ್ ಸ್ಥಾನ';

  @override
  String get loadingAnimationPositionTopLeft => 'ಮೇಲೆ-ಎಡ';

  @override
  String get loadingAnimationPositionTopCenter => 'ಮೇಲೆ-ಮಧ್ಯ';

  @override
  String get loadingAnimationPositionTopRight => 'ಮೇಲೆ-ಬಲ';

  @override
  String get loadingAnimationPositionMiddleLeft => 'ಮಧ್ಯ-ಎಡ';

  @override
  String get loadingAnimationPositionMiddle => 'ಮಧ್ಯ';

  @override
  String get loadingAnimationPositionMiddleRight => 'ಮಧ್ಯ-ಬಲ';

  @override
  String get loadingAnimationPositionBottomLeft => 'ಕೆಳಗೆ-ಎಡ';

  @override
  String get loadingAnimationPositionBottomCenter => 'ಕೆಳಗೆ-ಮಧ್ಯ';

  @override
  String get loadingAnimationPositionBottomRight => 'ಕೆಳಗೆ-ಬಲ';

  @override
  String get loadingAnimationPositionBouncing => 'ಪುಟಿಯುವ';

  @override
  String get loadingAnimationSpeed => 'ಅನಿಮೇಷನ್ ವೇಗ';

  @override
  String get loadingAnimationSpeedSlow => 'ನಿಧಾನ';

  @override
  String get loadingAnimationSpeedModerate => 'ಮಧ್ಯಮ';

  @override
  String get loadingAnimationSpeedFast => 'ವೇಗ';

  @override
  String get loadingAnimationSpeedUltra => 'ಅಲ್ಟ್ರಾ';

  @override
  String get showLoadingAnimationText => 'ಪಠ್ಯ ತೋರಿಸಿ';

  @override
  String get loadingAnimationPreview => 'ಪೂರ್ವವೀಕ್ಷಣೆ';

  @override
  String get snow => 'ಹಿಮ';

  @override
  String get fireworks => 'ಪಟಾಕಿ';

  @override
  String get confetti => 'ಕಾನ್ಫೆಟ್ಟಿ';

  @override
  String get fallingLeaves => 'ಬೀಳುವ ಎಲೆಗಳು';

  @override
  String get seasonalChristmas => 'ಕ್ರಿಸ್‌ಮಸ್';

  @override
  String get seasonalPetals => 'ವಸಂತ ಹೂದಳಗಳು';

  @override
  String get seasonalFireflies => 'ಮಿಂಚುಹುಳುಗಳು';

  @override
  String get seasonalHalloween => 'ಹ್ಯಾಲೋವೀನ್';

  @override
  String get seasonalDensity => 'ಸಾಂದ್ರತೆ';

  @override
  String get seasonalDensityLight => 'ಕಡಿಮೆ';

  @override
  String get seasonalDensityNormal => 'ಸಾಮಾನ್ಯ';

  @override
  String get seasonalDensityHeavy => 'ದಟ್ಟ';

  @override
  String get seasonalFollower => 'ಫೋಕಸ್ ಫಾಲೋವರ್';

  @override
  String get seasonalFollowerDescription =>
      'ಹ್ಯಾಲೋವೀನ್‌ನ ಪ್ಲಾಂಚೆಟ್‌ನಂತಹ ಹಬ್ಬದ ಚಿಹ್ನೆಯು ಮುಖಪುಟದಲ್ಲಿ ನೀವು ಆಯ್ಕೆಮಾಡಿದ್ದನ್ನು ಅನುಸರಿಸುತ್ತದೆ';

  @override
  String get seasonalFollowerPointerDescription =>
      'ಹ್ಯಾಲೋವೀನ್‌ನ ಪ್ಲಾಂಚೆಟ್‌ನಂತಹ ಹಬ್ಬದ ಚಿಹ್ನೆಯು ಮುಖಪುಟದಲ್ಲಿ ಮೌಸ್ ಪಾಯಿಂಟರ್ ಬದಲು ಕಾಣಿಸುತ್ತದೆ';

  @override
  String get seasonalRow => 'ಕಾಲೋಚಿತ ಸಾಲು';

  @override
  String get seasonalRowDescription =>
      'ಲಭ್ಯವಿದ್ದಾಗ Seerr ಸಲಹೆಗಳೊಂದಿಗೆ, ನಿಮ್ಮ ಲೈಬ್ರರಿಯಿಂದ ರಜಾದಿನದ ಚಲನಚಿತ್ರಗಳ ಸಾಲನ್ನು ತೋರಿಸಿ.';

  @override
  String get seasonalRowSubtitle => 'ಕಾಲೋಚಿತ';

  @override
  String get seasonalRowCountry => 'ದೇಶ';

  @override
  String get seasonalRowCountryAuto => 'ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get countryUnitedStates => 'ಯುನೈಟೆಡ್ ಸ್ಟೇಟ್ಸ್';

  @override
  String get countryCanada => 'ಕೆನಡಾ';

  @override
  String get seasonalRowCountryOther => 'ಇತರೆ';

  @override
  String get seasonalRowHolidays => 'ರಜಾದಿನಗಳು';

  @override
  String get seasonalRowHolidaysHint =>
      'ರಜಾದಿನದ ಸಾಲನ್ನು ಮರೆಮಾಡಲು ಅದರ ಗುರುತು ತೆಗೆಯಿರಿ.';

  @override
  String get seasonalRowAllYear => 'ವರ್ಷಪೂರ್ತಿ ತೋರಿಸಿ';

  @override
  String get seasonalRowAllYearDescription =>
      'ರಜಾದಿನದ ದಿನಾಂಕಗಳನ್ನು ಹೊರತುಪಡಿಸಿ ಇತರ ದಿನಗಳಲ್ಲೂ ರಜಾದಿನದ ಸಾಲನ್ನು ತೋರಿಸಿ; ಪ್ರತಿ ದಿನ ಗುರುತಿಸಿದ ಬೇರೆ ಬೇರೆ ರಜಾದಿನ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತದೆ.';

  @override
  String get holidayNewYear => 'ಹೊಸ ವರ್ಷ';

  @override
  String get holidayValentines => 'ಪ್ರೇಮಿಗಳ ದಿನ';

  @override
  String get holidayEaster => 'ಈಸ್ಟರ್';

  @override
  String get holidayPride => 'ಪ್ರೈಡ್';

  @override
  String get holidayHalloween => 'ಹ್ಯಾಲೋವೀನ್';

  @override
  String get holidayThanksgiving => 'ಥ್ಯಾಂಕ್ಸ್‌ಗಿವಿಂಗ್';

  @override
  String get holidayChristmas => 'ಕ್ರಿಸ್‌ಮಸ್ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get holidayLunarNewYear => 'ಚಾಂದ್ರಮಾನ ಹೊಸ ವರ್ಷ';

  @override
  String get holidayDiwali => 'ದೀಪಾವಳಿ';

  @override
  String get themeMusic => 'ಥೀಮ್ ಸಂಗೀತ';

  @override
  String get playThemeMusicOnDetailPages =>
      'ವಿವರ ಪುಟಗಳಲ್ಲಿ ಥೀಮ್ ಸಂಗೀತವನ್ನು ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get themeMusicVolume => 'ಥೀಮ್ ಸಂಗೀತ ಸಂಪುಟ';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'ಹೋಮ್ ರೋಗಳಲ್ಲಿ ಥೀಮ್ ಸಂಗೀತ';

  @override
  String get playWhenBrowsingHomeScreen =>
      'ಹೋಮ್ ಸ್ಕ್ರೀನ್ ಬ್ರೌಸ್ ಮಾಡುವಾಗ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get loopThemeMusic => 'ಥೀಮ್ ಸಂಗೀತವನ್ನು ಲೂಪ್ ಮಾಡಿ';

  @override
  String get loopThemeMusicSubtitle =>
      'ಟ್ರ್ಯಾಕ್ ಅನ್ನು ಒಮ್ಮೆ ಪ್ಲೇ ಮಾಡುವ ಬದಲು ಪುನರಾವರ್ತಿಸಿ';

  @override
  String get detailsBackgroundBlur => 'ವಿವರಗಳ ಹಿನ್ನೆಲೆ ಮಸುಕು';

  @override
  String get detailsBackgroundOpacity => 'ಹಿನ್ನೆಲೆ ಅಪಾರದರ್ಶಕತೆ';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ಬ್ರೌಸಿಂಗ್ ಹಿನ್ನೆಲೆ ಮಸುಕು';

  @override
  String get maxStreamingBitrate => 'ಗರಿಷ್ಠ ಸ್ಟ್ರೀಮಿಂಗ್ ಬಿಟ್ರೇಟ್';

  @override
  String get maxResolution => 'ಗರಿಷ್ಠ ರೆಸಲ್ಯೂಶನ್';

  @override
  String get playerZoomMode => 'ಪ್ಲೇಯರ್ ಜೂಮ್ ಮೋಡ್';

  @override
  String get settingsScrollWheelAction => 'ಮೌಸ್ ಸ್ಕ್ರಾಲ್ ವೀಲ್';

  @override
  String get settingsScrollWheelActionDescription =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಸಮಯದಲ್ಲಿ ವಿಡಿಯೋ ಮೇಲೆ ಮೌಸ್ ವೀಲ್ ಸ್ಕ್ರಾಲ್ ಮಾಡಿದಾಗ ಏನಾಗಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get scrollWheelActionOff => 'ಆಫ್';

  @override
  String get scrollWheelActionSeek => 'ಸೀಕ್ (ಮುಂದೆ / ಹಿಂದೆ)';

  @override
  String get scrollWheelActionVolume => 'ವಾಲ್ಯೂಮ್';

  @override
  String get playerTooltipVolume => 'ವಾಲ್ಯೂಮ್';

  @override
  String get fit => 'ಫಿಟ್';

  @override
  String get autoCrop => 'ಸ್ವಯಂ ಬೆಳೆ';

  @override
  String get cropBlackBars => 'ಕಪ್ಪು ಪಟ್ಟಿಗಳನ್ನು ಕ್ರಾಪ್ ಮಾಡಿ';

  @override
  String get settingsCropBlackBarsDescription =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಪ್ರಾರಂಭವಾದ ನಂತರ ಎನ್‌ಕೋಡ್ ಮಾಡಿದ ಲೆಟರ್‌ಬಾಕ್ಸ್ ಪಟ್ಟಿಗಳನ್ನು ಪತ್ತೆಹಚ್ಚಿ, ಅವುಗಳನ್ನು ಕ್ರಾಪ್ ಮಾಡಿ, ನಂತರ ಪರದೆಯನ್ನು ತುಂಬಿಸಿ. ಪ್ಲೇಯರ್‌ನ ಜೂಮ್ ಬಟನ್‌ನಿಂದ ಮತ್ತೆ ಕ್ರಾಪ್ ಮಾಡಿ.';

  @override
  String get cropBlackBarsRecropInterval => 'ಮತ್ತೆ ಕ್ರಾಪ್ ಮಾಡುವ ಮಧ್ಯಂತರ';

  @override
  String get cropBlackBarsOnce => 'ಪ್ರಾರಂಭದಲ್ಲಿ ಒಮ್ಮೆ';

  @override
  String get cropBlackBarsEverySecond => 'ಪ್ರತಿ ಸೆಕೆಂಡಿಗೆ';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಸಮಯದಲ್ಲಿ ಆಸ್ಪೆಕ್ಟ್ ರೇಶಿಯೋ ಬದಲಾವಣೆಗಳನ್ನು ಅನುಸರಿಸಿ.';

  @override
  String get playerRecroppingBlackBars =>
      'ಕಪ್ಪು ಪಟ್ಟಿಗಳನ್ನು ಮತ್ತೆ ಕ್ರಾಪ್ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String get playerBlackBarsCropped => 'ಕಪ್ಪು ಪಟ್ಟಿಗಳನ್ನು ಕ್ರಾಪ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get playerNoBlackBarsFound => 'ಯಾವುದೇ ಕಪ್ಪು ಪಟ್ಟಿಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get playerBlackBarsNotDetected =>
      'ಕಪ್ಪು ಪಟ್ಟಿಗಳನ್ನು ಪತ್ತೆಹಚ್ಚಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಹೆಚ್ಚು ಬೆಳಕಿರುವ ದೃಶ್ಯದಲ್ಲಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get stretch => 'ಸ್ಟ್ರೆಚ್';

  @override
  String get refreshRateSwitching => 'ರಿಫ್ರೆಶ್ ದರ ಸ್ವಿಚಿಂಗ್';

  @override
  String get disabled => 'ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get manual => 'ಮ್ಯಾನುಯಲ್';

  @override
  String get autoDetect => 'ಸ್ವಯಂ ಪತ್ತೆ';

  @override
  String get scaleOnTv => 'ಟಿವಿಯಲ್ಲಿ ಸ್ಕೇಲ್';

  @override
  String get scaleOnDevice => 'ಸಾಧನದಲ್ಲಿ ಸ್ಕೇಲ್';

  @override
  String get trickPlay => 'ಟ್ರಿಕ್ ಪ್ಲೇ';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'ಹುಡುಕುತ್ತಿರುವಾಗ ಪೂರ್ವವೀಕ್ಷಣೆ ಥಂಬ್‌ನೇಲ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get trickplayDisplayStyleSingle => 'ಒಂದೇ ಥಂಬ್‌ನೇಲ್';

  @override
  String get trickplayDisplayStyleStrip => 'ಫಿಲ್ಮ್‌ಸ್ಟ್ರಿಪ್';

  @override
  String get trickplayModeFull => 'ಪೂರ್ಣ ಪರದೆ';

  @override
  String get trickplaySettingsPreviewHint =>
      'ಸ್ಕ್ರಬ್ಬಿಂಗ್ ಮುನ್ನೋಟ ನೋಡಲು ಸ್ಲೈಡರ್ ಎಳೆಯಿರಿ';

  @override
  String get trickplayPreviewScale => 'ಮುನ್ನೋಟದ ಗಾತ್ರ';

  @override
  String get trickplayVerticalOffset => 'ಸೀಕ್‌ಬಾರ್‌ನಿಂದ ಅಂತರ';

  @override
  String get trickplayFollowScrubPosition => 'ಸ್ಕ್ರಬ್ ಸ್ಥಾನವನ್ನು ಅನುಸರಿಸಿ';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'ಮಧ್ಯದಲ್ಲಿ ನಿಲ್ಲುವ ಬದಲು, ನೀವು ಸ್ಕ್ರಬ್ ಮಾಡಿದಂತೆ ಮುನ್ನೋಟವು ಸೀಕ್‌ಬಾರ್‌ನೊಂದಿಗೆ ಚಲಿಸುತ್ತದೆ';

  @override
  String get trickplayPauseWhileScrubbing => 'ಸ್ಕ್ರಬ್ ಮಾಡುವಾಗ ವಿರಾಮಗೊಳಿಸಿ';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'ನೀವು ಸೀಕ್ ಮಾಡುವಾಗ ಪ್ಲೇಬ್ಯಾಕ್ ವಿರಾಮಗೊಳ್ಳುತ್ತದೆ ಮತ್ತು ಪ್ಲೇ ಒತ್ತಿದಾಗ ಪುನರಾರಂಭವಾಗುತ್ತದೆ. ಪ್ಲೇ ಮುಂದುವರಿಸುತ್ತಲೇ ನೇರವಾಗಿ ಹೊಸ ಸ್ಥಾನಕ್ಕೆ ಹೋಗಲು ಇದನ್ನು ಆಫ್ ಮಾಡಿ';

  @override
  String get showDescriptionOnPause => 'ವಿರಾಮದಲ್ಲಿ ವಿವರಣೆಯನ್ನು ತೋರಿಸಿ';

  @override
  String get dimVideoShowOverview =>
      'ವಿರಾಮಗೊಳಿಸಿದಾಗ ವೀಡಿಯೊವನ್ನು ಮಂದಗೊಳಿಸಿ ಮತ್ತು ಅವಲೋಕನ ಪಠ್ಯವನ್ನು ತೋರಿಸಿ';

  @override
  String get showChapterMarkers => 'ಅಧ್ಯಾಯ ಗುರುತುಗಳು';

  @override
  String get showChapterMarkersDescription =>
      'ಸೀಕ್ ಬಾರ್‌ನಲ್ಲಿ ಪ್ರತಿ ಅಧ್ಯಾಯ ಎಲ್ಲಿ ಪ್ರಾರಂಭವಾಗುತ್ತದೆ ಎಂಬುದನ್ನು ಗುರುತಿಸಿ';

  @override
  String get osdLockButton => 'OSD ಲಾಕ್ ಬಟನ್';

  @override
  String get osdLockButtonDescription =>
      'ದೀರ್ಘಕಾಲ ಒತ್ತಿದರೆ ಸ್ಪರ್ಶ ಇನ್‌ಪುಟ್ ಅನ್ನು ನಿರ್ಬಂಧಿಸುವ ಲಾಕ್ ಬಟನ್ ಅನ್ನು ತೋರಿಸಿ';

  @override
  String get playerSwipeGestures => 'ವಾಲ್ಯೂಮ್ ಮತ್ತು ಬ್ರೈಟ್‌ನೆಸ್ ಸ್ವೈಪ್‌ಗಳು';

  @override
  String get playerSwipeGesturesDescription =>
      'ಎಡಭಾಗದಲ್ಲಿ ಬ್ರೈಟ್‌ನೆಸ್ ಮತ್ತು ಬಲಭಾಗದಲ್ಲಿ ವಾಲ್ಯೂಮ್ ಬದಲಾಯಿಸಲು ಪ್ಲೇಯರ್ ಮೇಲೆ ಮೇಲಕ್ಕೆ ಅಥವಾ ಕೆಳಕ್ಕೆ ಸರಿಸಿ';

  @override
  String get playerSwipeSeek => 'ಸೀಕ್ ಮಾಡಲು ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get playerSwipeSeekDescription =>
      'ನಿಯಂತ್ರಣಗಳು ಮರೆಯಾಗಿರುವಾಗ ಹಿಂದಕ್ಕೆ ಅಥವಾ ಮುಂದಕ್ಕೆ ಹೋಗಲು ಪ್ಲೇಯರ್ ಮೇಲೆ ಎಡಕ್ಕೆ ಅಥವಾ ಬಲಕ್ಕೆ ಸರಿಸಿ';

  @override
  String get invertGestureIndicators => 'ಗೆಸ್ಚರ್ ಸೂಚಕಗಳ ಬದಿ ಬದಲಿಸಿ';

  @override
  String get invertGestureIndicatorsDescription =>
      'ಸ್ವೈಪ್ ಮಾಡುವ ಬದಿಯಲ್ಲಿಯೇ ಅಥವಾ ವಿರುದ್ಧ ಬದಿಯಲ್ಲಿ ಬ್ರೈಟ್‌ನೆಸ್ ಮತ್ತು ವಾಲ್ಯೂಮ್ ಸೂಚಕಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get gestureIndicatorSame => 'ಅದೇ ಬದಿ';

  @override
  String get gestureIndicatorInverted => 'ವಿರುದ್ಧ ಬದಿ';

  @override
  String get osdButtons => 'ಪ್ಲೇಯರ್ ಬಟನ್‌ಗಳು';

  @override
  String get osdButtonsDescription =>
      'ಪ್ಲೇಯರ್‌ನಲ್ಲಿ ಯಾವ ಬಟನ್‌ಗಳು ಕಾಣಿಸಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get osdButtonsSectionDescription =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ನಿಯಂತ್ರಣಗಳು ಯಾವಾಗಲೂ ಕಾಣಿಸುತ್ತವೆ. ಕೆಳಗಿನವುಗಳು ನಿಮ್ಮ ಆಯ್ಕೆಗೆ ಬಿಟ್ಟಿದ್ದು ಮತ್ತು ಪ್ರತಿ ರೀತಿಯ ಸಾಧನವು ತನ್ನದೇ ಆದ ಪಟ್ಟಿಯನ್ನು ಹೊಂದಿರುತ್ತದೆ.';

  @override
  String get detailButtons => 'ಕ್ರಿಯಾ ಬಟನ್‌ಗಳು';

  @override
  String get detailButtonsDescription =>
      'ವಿವರಗಳ ಪರದೆಯಲ್ಲಿ ಯಾವ ಬಟನ್‌ಗಳು ಕಾಣಿಸಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get detailButtonsSectionDescription =>
      'ಪ್ಲೇ ಯಾವಾಗಲೂ ಮೊದಲಿಗೆ ಇರುತ್ತದೆ ಮತ್ತು ಲಾಕ್ ಮಾಡಿದ ಬಟನ್‌ಗಳು ಯಾವಾಗಲೂ ಕಾಣಿಸುತ್ತವೆ. ಉಳಿದವು ನಿಮ್ಮ ಆಯ್ಕೆಗೆ ಬಿಟ್ಟಿದ್ದು ಮತ್ತು ಪ್ರತಿ ರೀತಿಯ ಸಾಧನವು ತನ್ನದೇ ಆದ ಪಟ್ಟಿಯನ್ನು ಹೊಂದಿರುತ್ತದೆ.';

  @override
  String get actionButtonsOnScreen => 'ಪರದೆಯ ಮೇಲಿನ ಕ್ರಿಯಾ ಬಟನ್‌ಗಳು';

  @override
  String get actionButtonsOnScreenDescription =>
      '\'ಇನ್ನಷ್ಟು ಕ್ರಿಯೆಗಳು\' ಮೆನುಗೆ ಸೇರುವ ಮೊದಲು ಎಷ್ಟು ಕ್ರಿಯಾ ಬಟನ್‌ಗಳು ಕಾಣಿಸಬೇಕು ಎಂಬುದನ್ನು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage ಗರಿಷ್ಠ 5 ಬಟನ್‌ಗಳನ್ನು, Quick Look 6 ಬಟನ್‌ಗಳನ್ನು ಮತ್ತು Frost ಪರದೆಯ ಆಧಾರದ ಮೇಲೆ 5 ಅಥವಾ 6 ಬಟನ್‌ಗಳನ್ನು ತೋರಿಸುತ್ತದೆ. ಉಳಿದವು \'ಇನ್ನಷ್ಟು\' ಅಡಿಯಲ್ಲಿರುತ್ತವೆ.';

  @override
  String get actionButtonsOnScreenAuto => 'ಸ್ವಯಂ (ಥೀಮ್ ಡೀಫಾಲ್ಟ್)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (ಪ್ಲೇ ಮಾತ್ರ)';

  @override
  String get actionButtonsOnScreenAll => 'ಎಲ್ಲವೂ (ಅಡ್ಡ ಸ್ಕ್ರೋಲ್)';

  @override
  String get detailMetadata => 'ಮೆಟಾಡೇಟಾ ಸಾಲು';

  @override
  String get detailMetadataDescription =>
      'ವಿವರಗಳ ಪರದೆಯಲ್ಲಿ ತೋರಿಸಬೇಕಾದ ಮೆಟಾಡೇಟಾವನ್ನು ಆಯ್ಕೆಮಾಡಿ ಮತ್ತು ಮರುಕ್ರಮಗೊಳಿಸಿ';

  @override
  String get detailMetadataSectionDescription =>
      'ಮೆಟಾಡೇಟಾ ಐಟಂಗಳನ್ನು ಆನ್ ಅಥವಾ ಆಫ್ ಮಾಡಿ ಮತ್ತು ವಿವರಗಳ ಪರದೆಯಲ್ಲಿ ಅವು ಕಾಣಿಸುವ ಕ್ರಮವನ್ನು ಜೋಡಿಸಿ. ಪ್ರತಿ ರೀತಿಯ ಸಾಧನವು ತನ್ನದೇ ಆದ ಪಟ್ಟಿಯನ್ನು ಹೊಂದಿರುತ್ತದೆ.';

  @override
  String get detailMetadataYear => 'ಬಿಡುಗಡೆ ವರ್ಷ';

  @override
  String get detailMetadataParentalRating => 'ಪೋಷಕರ ರೇಟಿಂಗ್';

  @override
  String get detailMetadataRuntimeAndSeasons => 'ಅವಧಿ ಮತ್ತು ಸೀಸನ್‌ಗಳು';

  @override
  String get detailMetadataStatus => 'ಸರಣಿ ಸ್ಥಿತಿ';

  @override
  String get detailMetadataStatusSubtitle =>
      'ಸರಣಿ ಮುಂದುವರಿಯುತ್ತಿದೆಯೇ, ಮುಗಿದಿದೆಯೇ ಅಥವಾ ಮರಳಲಿದೆಯೇ ಎಂದು ತೋರಿಸುತ್ತದೆ';

  @override
  String get detailMetadataGenres => 'ಪ್ರಕಾರಗಳು';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr ಲಭ್ಯತೆ';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr ನಿಂದ ವಿನಂತಿ ಮತ್ತು ಮೀಡಿಯಾ ಲಭ್ಯತೆಯ ಸ್ಥಿತಿಯನ್ನು ತೋರಿಸುತ್ತದೆ';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'ಮುಂಬರುವ ಸಂಚಿಕೆಗಳು';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'ಮುಂಬರುವ ಬಿಡುಗಡೆ ದಿನಾಂಕಗಳನ್ನು ತೋರಿಸಲು Sonarr ಮತ್ತು TMDB ಬಳಸುತ್ತದೆ';

  @override
  String get detailSections => 'ವಿಭಾಗಗಳು';

  @override
  String get detailSectionsDescription =>
      'ವಿವರಗಳ ಪರದೆಯ ಯಾವ ವಿಭಾಗಗಳನ್ನು ತೋರಿಸಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get detailSectionsScreenDescription =>
      'ಪ್ರಸ್ತುತ ವಿವರಗಳ ಸ್ಕ್ರೀನ್ ಶೈಲಿ ತೋರಿಸಬಹುದಾದ ವಿಭಾಗಗಳನ್ನು ಮಾತ್ರ ಪಟ್ಟಿ ಮಾಡಲಾಗಿದೆ. ಒಂದನ್ನು ಮರೆಮಾಡಿದರೆ, ಅದನ್ನು ಹೊಂದಿರುವ ಪ್ರತಿಯೊಂದು ಶೈಲಿಯಲ್ಲೂ ಅದು ಮರೆಯಾಗುತ್ತದೆ.';

  @override
  String get detailSectionGroupHeader => 'ಹೆಡರ್';

  @override
  String get detailSectionGroupSections => 'ವಿಭಾಗಗಳು';

  @override
  String get detailSectionGroupPerson => 'ವ್ಯಕ್ತಿಯ ಪುಟಗಳು';

  @override
  String get detailSectionGroupCollection => 'ಸಂಗ್ರಹ ಪುಟಗಳು';

  @override
  String get detailSectionGroupOther => 'ಇತರೆ';

  @override
  String get detailSectionLogo => 'ಲೋಗೋ';

  @override
  String get detailSectionLogoSubtitle =>
      'ಆಫ್ ಆಗಿದ್ದಾಗ ಶೀರ್ಷಿಕೆಯನ್ನು ಪಠ್ಯವಾಗಿ ತೋರಿಸುತ್ತದೆ';

  @override
  String get detailSectionTagline => 'ಅಡಿಬರಹ';

  @override
  String get detailSectionPoster => 'ಪೋಸ್ಟರ್';

  @override
  String get detailSectionVersionBadge => 'ಆವೃತ್ತಿ ಬ್ಯಾಡ್ಜ್';

  @override
  String get detailSectionUpNext => 'ಮುಂದೆ';

  @override
  String get detailSectionLyrics => 'ಸಾಹಿತ್ಯ';

  @override
  String get detailSectionCast => 'ಬಿತ್ತರಿಸಿ';

  @override
  String get detailSectionCastSubtitle => 'ಸಂಗ್ರಹ ಪುಟಗಳಲ್ಲಿಯೂ';

  @override
  String get detailSectionCrew => 'ನಿರ್ದೇಶಕರು ಮತ್ತು ಬರಹಗಾರರು';

  @override
  String get detailSectionStudios => 'ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get detailSectionChapters => 'ಅಧ್ಯಾಯಗಳು';

  @override
  String get detailSectionExtras => 'ಹೆಚ್ಚುವರಿಗಳು';

  @override
  String get detailSectionCollections => 'ಸಂಗ್ರಹಣೆಗಳು';

  @override
  String get detailSectionMoreLikeThis => 'ಈ ರೀತಿ ಇನ್ನಷ್ಟು';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'ಇದೇ ರೀತಿಯ ಆಲ್ಬಮ್‌ಗಳು ಮತ್ತು ಕಲಾವಿದರು ಸಹ';

  @override
  String get detailSectionMoreEpisodes => 'ಹೆಚ್ಚಿನ ಸಂಚಿಕೆಗಳು';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'ಸಂಚಿಕೆ ಪುಟಗಳಲ್ಲಿ';

  @override
  String get detailSectionMediaInfo => 'ಮಾಧ್ಯಮ ಮಾಹಿತಿ';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ಫೈಲ್, ಸ್ಟ್ರೀಮ್‌ಗಳು ಮತ್ತು ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ಪರಿಶೀಲನೆ';

  @override
  String get detailSectionSeerrGenresTags => 'ಪ್ರಕಾರಗಳು ಮತ್ತು ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get detailSectionSeerrStats => 'ಅಂಕಿಅಂಶಗಳು';

  @override
  String get detailSectionSeerrStreaming => 'ಸ್ಟ್ರೀಮಿಂಗ್ ಸೇವೆಗಳು';

  @override
  String get seerrStreamingOn => 'ಇಲ್ಲಿ ಸ್ಟ್ರೀಮ್ ಆಗುತ್ತಿದೆ';

  @override
  String get detailSectionSeerrRecommendations => 'ಶಿಫಾರಸುಗಳು';

  @override
  String get detailSectionSeerrSimilar => 'ಇದೇ ರೀತಿಯ ಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get detailSectionSeerrCollection => 'ಸಂಗ್ರಹ ಬ್ಯಾನರ್';

  @override
  String get detailSectionSeerrPersonAppearances => 'ಕಾಣಿಸಿಕೊಂಡ ಕೃತಿಗಳು';

  @override
  String get detailSectionSeerrPersonCrew => 'ತಾಂತ್ರಿಕ ತಂಡದ ಕ್ರೆಡಿಟ್ಸ್';

  @override
  String get detailSectionPersonPagesSubtitle => 'ವ್ಯಕ್ತಿಯ ಪುಟಗಳಲ್ಲಿ';

  @override
  String get detailSectionBiography => 'ಜೀವನಚರಿತ್ರೆ';

  @override
  String get detailSectionBirthplace => 'ಜನ್ಮಸ್ಥಳ';

  @override
  String get detailSectionPersonLinks => 'ಲಿಂಕ್‌ಗಳು';

  @override
  String get detailSectionPersonLinksSubtitle =>
      'IMDb, TMDB ಮತ್ತು ಸಾಮಾಜಿಕ ಮಾಧ್ಯಮ';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Minimalist ಶೈಲಿಯು Spotlight ಗೆ ವರ್ಗಾಯಿಸುವ ಪುಟಗಳಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ';

  @override
  String get detailSectionGuestAppearances => 'ಅತಿಥಿ ಪಾತ್ರಗಳು';

  @override
  String get detailSectionMusicVideos => 'ಸಂಗೀತ ವೀಡಿಯೊಗಳು';

  @override
  String get detailSectionPlaylistOrder => 'ಪ್ಲೇಲಿಸ್ಟ್ ಕ್ರಮ';

  @override
  String get detailSectionBookGenres => 'ಪುಸ್ತಕದ ಪ್ರಕಾರಗಳು';

  @override
  String get detailSectionPhotoExif => 'ಫೋಟೋ ವಿವರಗಳು';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'ಮುಂದಿನದು: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'ಇಂದು';

  @override
  String get upcomingEpisodeTomorrow => 'ನಾಳೆ';

  @override
  String get radarrCalendarRow => 'ಮುಂಬರುವ ಚಲನಚಿತ್ರಗಳು (Radarr)';

  @override
  String get sonarrCalendarRow => 'ಮುಂಬರುವ ಟಿವಿ ಸರಣಿಗಳು (Sonarr)';

  @override
  String get mergedCalendarRow => 'ಮುಂಬರುವ ಬಿಡುಗಡೆಗಳು';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr ಮತ್ತು Sonarr ಕ್ಯಾಲೆಂಡರ್‌ಗಳು';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr ಕ್ಯಾಲೆಂಡರ್';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr ಕ್ಯಾಲೆಂಡರ್';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ದಿನಗಳಲ್ಲಿ',
      one: 'ನಾಳೆ',
      zero: 'ಇಂದು',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'ಚಿತ್ರಮಂದಿರ';

  @override
  String get calendarReleaseDigital => 'ಡಿಜಿಟಲ್';

  @override
  String get calendarReleasePhysical => 'ಭೌತಿಕ';

  @override
  String get upcomingCalendars => 'ಮುಂಬರುವ ಕ್ಯಾಲೆಂಡರ್‌ಗಳು';

  @override
  String get upcomingCalendarsDescription =>
      'Radarr ಮತ್ತು Sonarr ಸಾಲುಗಳು ಏನನ್ನು ತೋರಿಸುತ್ತವೆ ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get radarrCalendarShowCinema =>
      'ಮುಂಬರುವ ಚಿತ್ರಮಂದಿರ ಬಿಡುಗಡೆಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get radarrCalendarShowDigital =>
      'ಮುಂಬರುವ ಡಿಜಿಟಲ್ ಬಿಡುಗಡೆಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get radarrCalendarShowPhysical => 'ಮುಂಬರುವ ಭೌತಿಕ ಬಿಡುಗಡೆಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get calendarShowReleaseDate => 'ಮುಖಪುಟದಲ್ಲಿ ಬಿಡುಗಡೆ ದಿನಾಂಕ ತೋರಿಸಿ';

  @override
  String get radarrCalendarHideDownloaded =>
      'ಈಗಾಗಲೇ ಸರ್ವರ್‌ನಲ್ಲಿರುವ ಚಲನಚಿತ್ರಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'ಸಂಚಿಕೆಯ ಮಾಹಿತಿ ತೋರಿಸಿ';

  @override
  String get sonarrCalendarHideDownloaded =>
      'ಈಗಾಗಲೇ ಸರ್ವರ್‌ನಲ್ಲಿರುವ ಸಂಚಿಕೆಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr ಮತ್ತು Radarr ಕ್ಯಾಲೆಂಡರ್‌ಗಳನ್ನು ಒಗ್ಗೂಡಿಸಿ';

  @override
  String get moveUp => 'ಮೇಲಕ್ಕೆ ಸರಿಸಿ';

  @override
  String get moveDown => 'ಕೆಳಗೆ ಸರಿಸಿ';

  @override
  String get buttonOrderHint =>
      'ಕ್ರಮವನ್ನು ಬದಲಾಯಿಸಲು ಬಾಣದ ಗುರುತುಗಳನ್ನು ಬಳಸಿ. ರಿಮೋಟ್‌ನಲ್ಲಿ, ಎಡ ಮತ್ತು ಬಲ ಬಟನ್‌ಗಳು ಹೈಲೈಟ್ ಆದ ಬಟನ್ ಅನ್ನು ಸರಿಸುತ್ತವೆ. ಒಂದನ್ನು ಆಫ್ ಮಾಡಿದರೆ ಅದು ಉಳಿದವುಗಳ ಕೆಳಗೆ ಹೋಗುತ್ತದೆ.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'ನೀವು ವಾಚ್ ಪಾರ್ಟಿಯಲ್ಲಿದ್ದಾಗ ಮಾತ್ರ ಕಾಣಿಸುತ್ತದೆ';

  @override
  String get orientationLock => 'ಓರಿಯೆಂಟೇಶನ್ ಲಾಕ್';

  @override
  String get fullscreen => 'ಫುಲ್‌ಸ್ಕ್ರೀನ್';

  @override
  String get audioBehavior => 'ಆಡಿಯೋ ಬಿಹೇವಿಯರ್';

  @override
  String get downmixToStereo => 'ಸ್ಟಿರಿಯೊಗೆ ಡೌನ್ಮಿಕ್ಸ್ ಮಾಡಿ';

  @override
  String get defaultAudioLanguage => 'ಡೀಫಾಲ್ಟ್ ಆಡಿಯೊ ಭಾಷೆ';

  @override
  String get fallbackAudioLanguage => 'ಪರ್ಯಾಯ ಆಡಿಯೋ ಭಾಷೆ';

  @override
  String get preferDefaultAudioTrack =>
      'ಡೀಫಾಲ್ಟ್ ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್‌ಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'ಭಾಷೆಗಳನ್ನು ಹೊಂದಿಸುವ ಮೊದಲು ಫೈಲ್ ಡೀಫಾಲ್ಟ್ ಎಂದು ಗುರುತಿಸಿರುವ ಟ್ರ್ಯಾಕ್ ಅನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get preferAudioDescription =>
      'ಆಡಿಯೋ ವಿವರಣೆ ಟ್ರ್ಯಾಕ್‌ಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get preferAudioDescriptionDescription =>
      'ಸಾಮಾನ್ಯ ಟ್ರ್ಯಾಕ್‌ಗಳಿಗಿಂತ ಆಡಿಯೋ ವಿವರಣೆ ಟ್ರ್ಯಾಕ್‌ಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ.';

  @override
  String get autoServerDefault => 'ಸ್ವಯಂ (ಸರ್ವರ್ ಡೀಫಾಲ್ಟ್)';

  @override
  String get english => 'ಇಂಗ್ಲೀಷ್';

  @override
  String get spanish => 'ಸ್ಪ್ಯಾನಿಷ್';

  @override
  String get french => 'ಫ್ರೆಂಚ್';

  @override
  String get german => 'ಜರ್ಮನ್';

  @override
  String get italian => 'ಇಟಾಲಿಯನ್';

  @override
  String get portuguese => 'ಪೋರ್ಚುಗೀಸ್';

  @override
  String get japanese => 'ಜಪಾನೀಸ್';

  @override
  String get korean => 'ಕೊರಿಯನ್';

  @override
  String get chinese => 'ಚೈನೀಸ್';

  @override
  String get russian => 'ರಷ್ಯನ್';

  @override
  String get arabic => 'ಅರೇಬಿಕ್';

  @override
  String get hindi => 'ಹಿಂದಿ';

  @override
  String get dutch => 'ಡಚ್';

  @override
  String get swedish => 'ಸ್ವೀಡಿಷ್';

  @override
  String get norwegian => 'ನಾರ್ವೇಜಿಯನ್';

  @override
  String get danish => 'ಡ್ಯಾನಿಶ್';

  @override
  String get finnish => 'ಫಿನ್ನಿಶ್';

  @override
  String get polish => 'ಪೋಲಿಷ್';

  @override
  String get ac3Passthrough => 'AC3 ಪಾಸ್ಥ್ರೂ';

  @override
  String get dtsPassthrough => 'ಡಿಟಿಎಸ್ ಪಾಸ್ ಥ್ರೂ';

  @override
  String get trueHdSupport => 'TrueHD ಬೆಂಬಲ';

  @override
  String get enableDtsPassthrough =>
      'ಬಿಟ್‌ಸ್ಟ್ರೀಮ್ DTS ಆಡಿಯೋ AVR ಗೆ ಮಾತ್ರ; ರಿಸೀವರ್ ಬೆಂಬಲ ಮತ್ತು DTS ಮೂಲ ಟ್ರ್ಯಾಕ್ ಅಗತ್ಯವಿದೆ';

  @override
  String get settingsAudioFallbackCodec => 'ಆಡಿಯೋ ಪರ್ಯಾಯ ಕೊಡೆಕ್';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'ಮೂಲ ಸ್ಟ್ರೀಮ್ ಅನ್ನು ನೇರವಾಗಿ ಪ್ಲೇ ಮಾಡಲು ಅಥವಾ ಪಾಸ್‌ಥ್ರೂ ಮಾಡಲು ಸಾಧ್ಯವಾಗದಿದ್ದಾಗ ಬಹು-ಚಾನೆಲ್ ಆಡಿಯೋವನ್ನು ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಲು ಗುರಿ ಸ್ವರೂಪವನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get transcodeAudioCodecs => 'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಆಡಿಯೋ ಕೋಡೆಕ್‌ಗಳು';

  @override
  String get transcodeAudioCodecsDescription =>
      'ಸರ್ವರ್ ಈ ಫಾರ್ಮ್ಯಾಟ್‌ಗಳಲ್ಲಿರುವ ಆಡಿಯೋವನ್ನು ಹಾಗೆಯೇ ಕಳುಹಿಸುವ ಬದಲು ಪರಿವರ್ತಿಸುತ್ತದೆ.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'ಸ್ವಯಂ ಪತ್ತೆ\n(ಶಿಫಾರಸು ಮಾಡಲಾಗಿದೆ)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ಡೀಫಾಲ್ಟ್)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ಸ್ಟೀರಿಯೋ ಮಾತ್ರ)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(ದಕ್ಷ)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(ನಷ್ಟರಹಿತ)';

  @override
  String get settingsMaxAudioChannels => 'ಗರಿಷ್ಠ ಆಡಿಯೋ ಚಾನೆಲ್‌ಗಳು';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'ನಿಮ್ಮ ಆಡಿಯೋ ಸೆಟಪ್‌ನ ಗರಿಷ್ಠ ಚಾನೆಲ್‌ಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಿ. ಈ ಮಿತಿಯನ್ನು ಮೀರಿದ ಬಹು-ಚಾನೆಲ್ ಸ್ಟ್ರೀಮ್‌ಗಳು ಡೌನ್‌ಮಿಕ್ಸ್ ಅಥವಾ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಆಗುತ್ತವೆ.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'ಸ್ವಯಂ ಪತ್ತೆ\n(ಹಾರ್ಡ್‌ವೇರ್ ಡೀಫಾಲ್ಟ್)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 ಮೊನೊ';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ಸ್ಟೀರಿಯೋ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 ಸರೌಂಡ್';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 ಕ್ವಾಡ್ರಾಫೋನಿಕ್';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 ಸರೌಂಡ್';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 ಸರೌಂಡ್';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 ಸರೌಂಡ್';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 ಸರೌಂಡ್';

  @override
  String get settingsAudioPassthroughAdvanced => 'ಪಾಸ್‌ಥ್ರೂ (ಸುಧಾರಿತ)';

  @override
  String get settingsAudioCodecPassthrough => 'ಕೊಡೆಕ್ ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'ನಿಮ್ಮ AVR ಅಥವಾ HDMI ಸಿಂಕ್ ಬೆಂಬಲಿಸುವ ಸ್ವರೂಪಗಳನ್ನು ಮಾತ್ರ ಸಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS ಕೋರ್ ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get settingsAudioPassthroughMode => 'ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'ಸಂಕುಚಿತ ಸರೌಂಡ್ ಸೌಂಡ್ ನಿಮ್ಮ ಟಿವಿ ಅಥವಾ ರಿಸೀವರ್‌ಗೆ ಹೇಗೆ ತಲುಪುತ್ತದೆ.';

  @override
  String get settingsAudioDelayDecoded => 'ಆಡಿಯೋ ವಿಳಂಬ (ಡಿಕೋಡೆಡ್)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'ಈ ಸಾಧನವು ಆಡಿಯೋವನ್ನು ಡಿಕೋಡ್ ಮಾಡಿದಾಗ ಪ್ರತಿ ವೀಡಿಯೋಗೆ ಅನ್ವಯಿಸುತ್ತದೆ. ಋಣಾತ್ಮಕ ಮೌಲ್ಯವು ಧ್ವನಿಯನ್ನು ಮುಂಚಿತವಾಗಿ ಪ್ಲೇ ಮಾಡುತ್ತದೆ.';

  @override
  String get settingsAudioDelayPassthrough => 'ಆಡಿಯೋ ವಿಳಂಬ (ಪಾಸ್‌ಥ್ರೂ)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'ಆಡಿಯೋವನ್ನು ನಿಮ್ಮ ಟಿವಿ ಅಥವಾ ರಿಸೀವರ್‌ಗೆ ಪಾಸ್‌ಥ್ರೂ ಮಾಡಿದಾಗ ಪ್ರತಿ ವೀಡಿಯೋಗೆ ಅನ್ವಯಿಸುತ್ತದೆ. ಋಣಾತ್ಮಕ ಮೌಲ್ಯವು ಧ್ವನಿಯನ್ನು ಮುಂಚಿತವಾಗಿ ಪ್ಲೇ ಮಾಡುತ್ತದೆ.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ (ಯಾವಾಗಲೂ ಈ ಸಾಧನದಲ್ಲಿ ಡಿಕೋಡ್ ಮಾಡಿ)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'ಸ್ವಯಂ (ಪತ್ತೆಯಾದ ಸಾಧನ ಬೆಂಬಲಕ್ಕೆ ಹೊಂದಿಸಿ)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'ಹಸ್ತಚಾಲಿತ (ಕೆಳಗಿನ ಫಾರ್ಮ್ಯಾಟ್‌ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'ಯಾವ ಆಡಿಯೋ ಬದಲಾವಣೆಯಿಲ್ಲದೆ ನಿಮ್ಮ ರಿಸೀವರ್ ತಲುಪುತ್ತದೆ ಎಂಬುದನ್ನು ನಿಮ್ಮ Apple ಸಾಧನವೇ ನಿರ್ಧರಿಸುತ್ತದೆ. DTS ಮತ್ತು TrueHD ಯಾವಾಗಲೂ ಮೊದಲು ಸಾಧನದಲ್ಲೇ ಡಿಕೋಡ್ ಆಗುತ್ತವೆ.';

  @override
  String get settingsAudioPassthroughOutput => 'ಪಾಸ್‌ಥ್ರೂ ಔಟ್‌ಪುಟ್';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI ಲಿಂಕ್‌ಗೆ ಬಿಟ್‌ಸ್ಟ್ರೀಮ್‌ಗಳನ್ನು ಪ್ಯಾಕ್ ಮಾಡುವ ಆಯ್ಕೆ. ಈ ಸಾಧನದಲ್ಲಿ ಪಾಸ್‌ಥ್ರೂ ಧ್ವನಿ ಬರದಿದ್ದರೆ ಅಥವಾ ಅಡಚಣೆಯಾಗುತ್ತಿದ್ದರೆ ಆಪ್ ಪ್ಯಾಕರ್ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'ಸ್ವಯಂಚಾಲಿತ, ಸಿಸ್ಟಂ ಪ್ಯಾಕರ್ (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'ಆಪ್ ಪ್ಯಾಕರ್ (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'ಆಪ್ (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'TrueHD ಗೆ ಮಾತ್ರ ಆಪ್ ಪ್ಯಾಕರ್';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'ಆಪ್ (TrueHD ಮಾತ್ರ)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'ಹೆಚ್ಚಿನ ಟಿವಿಗಳು ಮತ್ತು ರಿಸೀವರ್‌ಗಳೊಂದಿಗೆ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತದೆ. ಇಲ್ಲಿಂದ ಪ್ರಾರಂಭಿಸಿ.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'ಸ್ವಯಂಚಾಲಿತ ಆಯ್ಕೆಯಲ್ಲಿ ಪಾಸ್‌ಥ್ರೂ ಧ್ವನಿ ಬರದಿದ್ದರೆ ಅಥವಾ ಅಡಚಣೆಯಾಗುತ್ತಿದ್ದರೆ ಇದನ್ನು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'ಸ್ವಯಂಚಾಲಿತದಲ್ಲಿ Atmos ಇಲ್ಲದೆ TrueHD ಪ್ಲೇ ಆಗುತ್ತಿದ್ದು, ಆಪ್ ಪ್ಯಾಕರ್‌ನೊಂದಿಗೆ ಇತರ ಫಾರ್ಮ್ಯಾಟ್‌ಗಳು ಪ್ರಾರಂಭವಾಗದಿದ್ದರೆ ಇದನ್ನು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get settingsAudioPassthroughFallback =>
      'ಧ್ವನಿಯಿಲ್ಲದ ಪಾಸ್‌ಥ್ರೂ ಡಿಕೋಡ್ ಮಾಡಿ';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'ಔಟ್‌ಪುಟ್ ಪಾಸ್‌ಥ್ರೂ ಟ್ರ್ಯಾಕ್ ಪ್ಲೇ ಮಾಡಲಾಗದೆ ಧ್ವನಿಯಿಲ್ಲದಿದ್ದರೆ, ಬದಲಿಗೆ ಅದನ್ನು ಈ ಸಾಧನದಲ್ಲೇ ಡಿಕೋಡ್ ಮಾಡಿ.';

  @override
  String get settingsDownmixToStereoDescription =>
      'ಡೀಕೋಡ್ ಮಾಡಿದ ಎಲ್ಲಾ ಆಡಿಯೋವನ್ನು ಎರಡು ಚಾನೆಲ್‌ಗಳಿಗೆ ಮಿಕ್ಸ್ ಮಾಡಿ.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) ಸೇರಿದಂತೆ E-AC-3 ಅನ್ನು ಬಿಟ್‌ಸ್ಟ್ರೀಮ್ ಮಾಡಿ.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X ಸೇರಿದಂತೆ DTS-HD ಅನ್ನು ಬಿಟ್‌ಸ್ಟ್ರೀಮ್ ಮಾಡಿ.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos ಸೇರಿದಂತೆ TrueHD ಅನ್ನು ಬಿಟ್‌ಸ್ಟ್ರೀಮ್ ಮಾಡಿ.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get settingsDetectedAudioCapabilities => 'ಪತ್ತೆಯಾದ ಆಡಿಯೋ ಸಾಮರ್ಥ್ಯಗಳು';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ಇನ್ನೂ ಯಾವುದೇ ರನ್‌ಟೈಮ್ ಸಾಮರ್ಥ್ಯ ಸ್ನ್ಯಾಪ್‌ಶಾಟ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get settingsAudioRouteLabel => 'ಮಾರ್ಗ';

  @override
  String get settingsAudioDecodeLabel => 'ಡಿಕೋಡ್';

  @override
  String get settingsAudioPassthroughLabel => 'ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get settingsAudioHdRoute => 'HD ಆಡಿಯೋ ಮಾರ್ಗ';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ಸ್ಪೀಕರ್';

  @override
  String get settingsAudioRouteHeadphones => 'ಹೆಡ್‌ಫೋನ್‌ಗಳು';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'ರಾತ್ರಿ ಮೋಡ್';

  @override
  String get compressDynamicRange => 'ಡೈನಾಮಿಕ್ ಶ್ರೇಣಿಯನ್ನು ಕುಗ್ಗಿಸಿ';

  @override
  String get advancedMpv => 'ಸುಧಾರಿತ mpv';

  @override
  String get enableCustomMpvConf => 'ಕಸ್ಟಮ್ mpv.conf ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get applyMpvConfBeforePlayback =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಪ್ರಾರಂಭವಾಗುವ ಮೊದಲು ಬಳಕೆದಾರ-ನಿರ್ದಿಷ್ಟಪಡಿಸಿದ mpv.conf ಅನ್ನು ಅನ್ವಯಿಸಿ';

  @override
  String get unsafeAdvancedMpvOptions => 'ಅಸುರಕ್ಷಿತ ಸುಧಾರಿತ mpv ಆಯ್ಕೆಗಳು';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv ಆಯ್ಕೆಗಳ ವ್ಯಾಪಕ ಸೆಟ್ ಅನ್ನು ಅನುಮತಿಸಿ. ಪ್ಲೇಬ್ಯಾಕ್ ನಡವಳಿಕೆಯನ್ನು ಮುರಿಯಬಹುದು.';

  @override
  String get hardwareDecoding => 'ಹಾರ್ಡ್ವೇರ್ ಡಿಕೋಡಿಂಗ್';

  @override
  String get hardwareDecodingSubtitle =>
      'ಕಾರ್ಯಕ್ಷಮತೆಯನ್ನು ಸುಧಾರಿಸಬಹುದು ಆದರೆ ಕೆಲವು ಸಾಧನಗಳಲ್ಲಿ ಪ್ಲೇಬ್ಯಾಕ್ ಸಮಸ್ಯೆಗಳನ್ನು ಉಂಟುಮಾಡಬಹುದು.';

  @override
  String get nextUpAndQueuing => 'ಮುಂದಿನದು ಮತ್ತು ಸರತಿ ಸಾಲಿನಲ್ಲಿ';

  @override
  String get nextUpDisplay => 'ಮುಂದಿನ ಪ್ರದರ್ಶನ';

  @override
  String get extended => 'ವಿಸ್ತರಿಸಲಾಗಿದೆ';

  @override
  String get minimal => 'ಕನಿಷ್ಠ';

  @override
  String get nextUpTimeout => 'ಮುಂದಿನ ಕಾಲಾವಧಿ';

  @override
  String secondsValue(int value) {
    return '$valueಸೆ';
  }

  @override
  String get mediaQueuing => 'ಮಾಧ್ಯಮ ಕ್ಯೂಯಿಂಗ್';

  @override
  String get autoQueueNextEpisodes => 'ಮುಂದಿನ ಸಂಚಿಕೆಗಳಲ್ಲಿ ಸ್ವಯಂ-ಸರದಿ';

  @override
  String get stillWatchingPrompt => 'ಇನ್ನೂ ಪ್ರಾಂಪ್ಟ್ ವೀಕ್ಷಿಸುತ್ತಿದೆ';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes ಸಂಚಿಕೆಗಳ ನಂತರ / $hoursಗಂ';
  }

  @override
  String get resumeAndSkip => 'ಪುನರಾರಂಭಿಸಿ ಮತ್ತು ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get resumeRewind => 'ರಿಸ್ಯೂಮ್ ರಿವೈಂಡ್';

  @override
  String get unpauseRewind => 'ರಿವೈಂಡ್ ಅನ್ನು ವಿರಾಮಗೊಳಿಸಬೇಡಿ';

  @override
  String get fiveSeconds => '5 ಸೆಕೆಂಡುಗಳು';

  @override
  String get tenSeconds => '10 ಸೆಕೆಂಡುಗಳು';

  @override
  String get fifteenSeconds => '15 ಸೆಕೆಂಡುಗಳು';

  @override
  String get thirtySeconds => '30 ಸೆಕೆಂಡುಗಳು';

  @override
  String get skipBackLength => 'ಸ್ಕಿಪ್ ಬ್ಯಾಕ್ ಲೆಂಗ್ತ್';

  @override
  String get skipForwardLength => 'ಮುಂದಕ್ಕೆ ಉದ್ದವನ್ನು ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get customMpvConfPath => 'ಕಸ್ಟಮ್ mpv.conf ಮಾರ್ಗ';

  @override
  String get notSetMpvConf =>
      'ಹೊಂದಿಸಿಲ್ಲ. Moonfin ಅಪ್ಲಿಕೇಶನ್/ಡೇಟಾ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಡೀಫಾಲ್ಟ್ mpv.conf ಅನ್ನು ಪ್ರಯತ್ನಿಸುತ್ತದೆ.';

  @override
  String get selectMpvConf => 'mpv.conf ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'ಶೈಲಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳು (ಗಾತ್ರ, ಬಣ್ಣ, ಆಫ್‌ಸೆಟ್) ಪಠ್ಯ ಆಧಾರಿತ ಉಪಶೀರ್ಷಿಕೆಗಳಿಗೆ (SRT, VTT, TTML) ಅನ್ವಯಿಸುತ್ತವೆ. \"ASS/SSA ಡೈರೆಕ್ಟ್ ಪ್ಲೇ\" ಅನ್ನು ಆಫ್ ಮಾಡದ ಹೊರತು ASS/SSA ಉಪಶೀರ್ಷಿಕೆಗಳು ತಮ್ಮದೇ ಆದ ಎಂಬೆಡೆಡ್ ಸ್ಟೈಲಿಂಗ್ ಅನ್ನು ಬಳಸುತ್ತವೆ. ಬಿಟ್‌ಮ್ಯಾಪ್ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು (PGS, DVB, VobSub) ಮರುಹೊಂದಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get defaultSubtitleLanguage => 'ಡೀಫಾಲ್ಟ್ ಉಪಶೀರ್ಷಿಕೆ ಭಾಷೆ';

  @override
  String get subtitleDownloadLanguages => 'ಉಪಶೀರ್ಷಿಕೆ ಡೌನ್‌ಲೋಡ್ ಭಾಷೆಗಳು';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡುವಾಗ ಹುಡುಕಬೇಕಾದ ಭಾಷೆಗಳು (ಗರಿಷ್ಠ 5). ಸ್ವಯಂಚಾಲಿತ ಆಯ್ಕೆಯು ನಿಮ್ಮ ಡೀಫಾಲ್ಟ್ ಉಪಶೀರ್ಷಿಕೆ ಭಾಷೆ ಅಥವಾ ವೀಡಿಯೊದಿಂದ ಆಯ್ದ ಒಂದು ಭಾಷೆಯನ್ನು ಹುಡುಕುತ್ತದೆ.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'ಆದ್ಯತೆಯ ದ್ವಿತೀಯ ಉಪಶೀರ್ಷಿಕೆ ಭಾಷೆ';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'ಒಂದೇ ಸಮಯದಲ್ಲಿ ಎರಡನೇ ಉಪಶೀರ್ಷಿಕೆ ಟ್ರ್ಯಾಕ್ ತೋರಿಸಿ. ಆಗ ಉಪಶೀರ್ಷಿಕೆ ಮೆನು ಮೊದಲು ಪ್ರಾಥಮಿಕ ಅಥವಾ ದ್ವಿತೀಯ ಟ್ರ್ಯಾಕ್ ಆಯ್ಕೆಮಾಡಲು ಕೇಳುತ್ತದೆ';

  @override
  String get defaultToNoSubtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳಿಲ್ಲ ಎಂಬುದಕ್ಕೆ ಡೀಫಾಲ್ಟ್';

  @override
  String get turnOffSubtitlesByDefault =>
      'ಡೀಫಾಲ್ಟ್ ಆಗಿ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಆಫ್ ಮಾಡಿ';

  @override
  String get subtitleSize => 'ಉಪಶೀರ್ಷಿಕೆ ಗಾತ್ರ';

  @override
  String get primarySubtitleSlot => 'ಪ್ರಾಥಮಿಕ ಟ್ರ್ಯಾಕ್';

  @override
  String get secondarySubtitleSlot => 'ದ್ವಿತೀಯ ಟ್ರ್ಯಾಕ್';

  @override
  String get secondarySubtitleTrack => 'ದ್ವಿತೀಯ ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get secondaryDelayAdjustment => 'ದ್ವಿತೀಯ ವಿಳಂಬ ಹೊಂದಾಣಿಕೆ';

  @override
  String decreaseValue(String setting) {
    return '$setting ಕಡಿಮೆ ಮಾಡಿ';
  }

  @override
  String increaseValue(String setting) {
    return '$setting ಹೆಚ್ಚಿಸಿ';
  }

  @override
  String get textFillColor => 'ಪಠ್ಯವನ್ನು ತುಂಬುವ ಬಣ್ಣ';

  @override
  String get backgroundColor => 'ಹಿನ್ನೆಲೆ ಬಣ್ಣ';

  @override
  String get textStrokeColor => 'ಪಠ್ಯ ಸ್ಟ್ರೋಕ್ ಬಣ್ಣ';

  @override
  String get subtitleCustomization => 'ಉಪಶೀರ್ಷಿಕೆ ಗ್ರಾಹಕೀಕರಣ';

  @override
  String get subtitleCustomizationDescription =>
      'ಉಪಶೀರ್ಷಿಕೆ ನೋಟವನ್ನು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ';

  @override
  String get subtitleMode => 'ಉಪಶೀರ್ಷಿಕೆ ಮೋಡ್';

  @override
  String get subtitleModeFlagged => 'ಫ್ಲ್ಯಾಗ್ ಮಾಡಲಾದ';

  @override
  String get subtitleModeAlways => 'ಯಾವಾಗಲೂ';

  @override
  String get subtitleModeForeign => 'ವಿದೇಶಿ';

  @override
  String get subtitleModeForced => 'ಫೋರ್ಸ್ಡ್';

  @override
  String get subtitleModeFlaggedDescription =>
      'ಮಾಧ್ಯಮ ಫೈಲ್‌ನ ಮೆಟಾಡೇಟಾದಲ್ಲಿ \"default\" ಅಥವಾ \"forced\" ಎಂದು ಆಂತರಿಕವಾಗಿ ಫ್ಲ್ಯಾಗ್ ಮಾಡಲಾದ ಟ್ರ್ಯಾಕ್‌ಗಳನ್ನು ಪ್ಲೇ ಮಾಡುತ್ತದೆ.';

  @override
  String get subtitleModeAlwaysDescription =>
      'ವಿಡಿಯೋ ಪ್ರಾರಂಭವಾದಾಗಲೆಲ್ಲಾ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಲೋಡ್ ಮಾಡಿ ತೋರಿಸುತ್ತದೆ.';

  @override
  String get subtitleModeForeignDescription =>
      'ಡೀಫಾಲ್ಟ್ ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್ ವಿದೇಶಿ ಭಾಷೆಯಲ್ಲಿದ್ದರೆ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಆನ್ ಮಾಡುತ್ತದೆ.';

  @override
  String get subtitleModeForcedDescription =>
      'ಫೋರ್ಸ್ಡ್ ಮೆಟಾಡೇಟಾ ಫ್ಲ್ಯಾಗ್‌ನೊಂದಿಗೆ ಸ್ಪಷ್ಟವಾಗಿ ಟ್ಯಾಗ್ ಮಾಡಲಾದ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಮಾತ್ರ ಲೋಡ್ ಮಾಡುತ್ತದೆ.';

  @override
  String get subtitleModeNoneDescription =>
      'ಸ್ವಯಂಚಾಲಿತ ಉಪಶೀರ್ಷಿಕೆ ಲೋಡಿಂಗ್ ಅನ್ನು ಸಂಪೂರ್ಣವಾಗಿ ನಿಷ್ಕ್ರಿಯಗೊಳಿಸುತ್ತದೆ.';

  @override
  String get fallbackSubtitleLanguage => 'ಪರ್ಯಾಯ ಉಪಶೀರ್ಷಿಕೆ ಭಾಷೆ';

  @override
  String get subtitleStream => 'ಉಪಶೀರ್ಷಿಕೆ ಸ್ಟ್ರೀಮ್';

  @override
  String get subtitlePreviewText =>
      'ತ್ವರಿತ ಕಂದು ನರಿ ಸೋಮಾರಿಯಾದ ನಾಯಿಯ ಮೇಲೆ ಜಿಗಿಯುತ್ತದೆ';

  @override
  String get verticalOffset => 'ಲಂಬ ಆಫ್ಸೆಟ್';

  @override
  String get pgsDirectPlay => 'PGS ಡೈರೆಕ್ಟ್ ಪ್ಲೇ';

  @override
  String get directPlayPgsSubtitles => 'ನೇರ ಪ್ಲೇ PGS ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get assSsaDirectPlay => 'ASS/SSA ಡೈರೆಕ್ಟ್ ಪ್ಲೇ';

  @override
  String get directPlayAssSsaSubtitles =>
      'ASS/SSA ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ನೇರವಾಗಿ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get white => 'ಬಿಳಿ';

  @override
  String get black => 'ಕಪ್ಪು';

  @override
  String get yellow => 'ಹಳದಿ';

  @override
  String get green => 'ಹಸಿರು';

  @override
  String get cyan => 'ಸಯಾನ್';

  @override
  String get red => 'ಕೆಂಪು';

  @override
  String get transparent => 'ಪಾರದರ್ಶಕ';

  @override
  String get semiTransparentBlack => 'ಅರೆ-ಪಾರದರ್ಶಕ ಕಪ್ಪು';

  @override
  String get semiTransparentWhite => 'ಅರೆ-ಪಾರದರ್ಶಕ ಬಿಳಿ';

  @override
  String get lightGray => 'ತಿಳಿ ಬೂದು';

  @override
  String get darkGray => 'ಗಾಢ ಬೂದು';

  @override
  String get blue => 'ನೀಲಿ';

  @override
  String get magenta => 'ಮೆಜೆಂಟಾ';

  @override
  String get global => 'ಜಾಗತಿಕ';

  @override
  String get desktop => 'ಡೆಸ್ಕ್ಟಾಪ್';

  @override
  String get mobile => 'ಮೊಬೈಲ್';

  @override
  String get tv => 'ಟಿ.ವಿ';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile ಪ್ರೊಫೈಲ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗಿದೆ.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile ಪ್ರೊಫೈಲ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'ಸ್ಥಳೀಯ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು $profile ಪ್ರೊಫೈಲ್‌ಗೆ ಸಿಂಕ್ ಮಾಡಲಾಗಿದೆ.';
  }

  @override
  String get syncing => 'ಸಿಂಕ್ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile ಮರುಹೊಂದಿಸುವುದೇ?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'ಇದು ಸರ್ವರ್‌ನಿಂದ $profile ಪ್ರೊಫೈಲ್ ಅನ್ನು ಅಳಿಸುತ್ತದೆ ಮತ್ತು ಈ ಸಾಧನದಲ್ಲಿನ ಸಿಂಕ್ ಮಾಡಲಾದ ಪ್ರತಿಯೊಂದು ಸೆಟ್ಟಿಂಗ್ ಅನ್ನು ಡೀಫಾಲ್ಟ್ ಸ್ಥಿತಿಗೆ ಮರುಹೊಂದಿಸುತ್ತದೆ.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'ಇದು ಸರ್ವರ್‌ನಿಂದ ಉಳಿಸಲಾದ ಪ್ರತಿಯೊಂದು ಪ್ರೊಫೈಲ್ ಅನ್ನು ಅಳಿಸುತ್ತದೆ ಮತ್ತು ಈ ಸಾಧನದಲ್ಲಿನ ಸಿಂಕ್ ಮಾಡಲಾದ ಪ್ರತಿಯೊಂದು ಸೆಟ್ಟಿಂಗ್ ಅನ್ನು ಡೀಫಾಲ್ಟ್ ಸ್ಥಿತಿಗೆ ಮರುಹೊಂದಿಸುತ್ತದೆ.';

  @override
  String profileReset(String profile) {
    return '$profile ಪ್ರೊಫೈಲ್ ಅನ್ನು ಡೀಫಾಲ್ಟ್‌ಗಳಿಗೆ ಮರುಹೊಂದಿಸಲಾಗಿದೆ.';
  }

  @override
  String get resetRatingsTitle => 'ರೇಟಿಂಗ್‌ಗಳನ್ನು ಮರುಹೊಂದಿಸುವುದೇ?';

  @override
  String get resetRatingsDescription =>
      'ಯಾವ ಮೂಲಗಳು ಕಾಣಿಸುತ್ತವೆ ಮತ್ತು ಅವು ಯಾವ ಕ್ರಮದಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ ಎಂಬುದೂ ಸೇರಿದಂತೆ, ಇದು ಪ್ರತಿಯೊಂದು ರೇಟಿಂಗ್ ಸೆಟ್ಟಿಂಗ್ ಅನ್ನು ಡೀಫಾಲ್ಟ್ ಸ್ಥಿತಿಗೆ ಮರುಹೊಂದಿಸುತ್ತದೆ.';

  @override
  String get ratingsReset => 'ರೇಟಿಂಗ್‌ಗಳನ್ನು ಡೀಫಾಲ್ಟ್‌ಗಳಿಗೆ ಮರುಹೊಂದಿಸಲಾಗಿದೆ.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile ಪ್ರೊಫೈಲ್ ಅನ್ನು ಮರುಹೊಂದಿಸಲು ವಿಫಲವಾಗಿದೆ.';
  }

  @override
  String get profileSyncHidden => 'ಪ್ರೊಫೈಲ್ ಸಿಂಕ್ ಮರೆಮಾಡಲಾಗಿದೆ';

  @override
  String get enablePluginSyncDescription =>
      'ಪ್ರೊಫೈಲ್ ನಿಯಂತ್ರಣಗಳನ್ನು ಇಲ್ಲಿ ತೋರಿಸಲು ಪ್ಲಗಿನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಸರ್ವರ್ ಪ್ಲಗಿನ್ ಸಿಂಕ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get quality => 'ಗುಣಮಟ್ಟ';

  @override
  String get defaultDownloadQuality => 'ಡೀಫಾಲ್ಟ್ ಡೌನ್‌ಲೋಡ್ ಗುಣಮಟ್ಟ';

  @override
  String get network => 'ನೆಟ್ವರ್ಕ್';

  @override
  String get wifiOnlyDownloads => 'ವೈಫೈ-ಮಾತ್ರ ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get tvOfflineDownloads => 'ಆಫ್‌ಲೈನ್ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'ಐಟಂ ಪುಟಗಳಲ್ಲಿ ಡೌನ್‌ಲೋಡ್ ಆಯ್ಕೆಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get reportDownloadsActivity => 'ಸರ್ವರ್‌ನಲ್ಲಿ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get reportDownloadsActivitySubtitle =>
      'ಡ್ಯಾಶ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿ ನಿಮ್ಮ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಿದ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಸರ್ವರ್ ನಿರ್ವಾಹಕರು ನೋಡಲು ಅನುಮತಿಸಿ';

  @override
  String get onlyDownloadOnWifi => 'ವೈಫೈಗೆ ಸಂಪರ್ಕಗೊಂಡಾಗ ಮಾತ್ರ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get storage => 'ಸಂಗ್ರಹಣೆ';

  @override
  String get storageUsed => 'ಶೇಖರಣೆಯನ್ನು ಬಳಸಲಾಗಿದೆ';

  @override
  String get manage => 'ನಿರ್ವಹಿಸಿ';

  @override
  String get calculating => 'ಲೆಕ್ಕಾಚಾರ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get downloadLocation => 'ಸ್ಥಳವನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get defaultLabel => 'ಡೀಫಾಲ್ಟ್';

  @override
  String get sdCard => 'SD ಕಾರ್ಡ್';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Moonfin ತನ್ನದೇ ಆದ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಮಾತ್ರ ಬರೆಯಲು Android ಅನುಮತಿ ನೀಡುತ್ತದೆ ಮತ್ತು ಈ ಸಾಧನದಲ್ಲಿ ತೆಗೆಯಬಹುದಾದ ಸ್ಟೋರೇಜ್ ಇಲ್ಲ. ಇತರ ಆಪ್‌ಗಳು ಪ್ರವೇಶಿಸಬಹುದಾದ ಸ್ಥಳದಲ್ಲಿ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಇರಿಸಲು ಮೇಲಿನ \'ಡೌನ್‌ಲೋಡ್ಸ್ ಫೋಲ್ಡರ್‌ಗೆ ಉಳಿಸಿ\' ಆಯ್ಕೆಯನ್ನು ಆನ್ ಮಾಡಿ.';

  @override
  String get saveToDownloadsFolder => 'ಡೌನ್‌ಲೋಡ್‌ಗಳ ಫೋಲ್ಡರ್‌ಗೆ ಉಳಿಸಿ';

  @override
  String get downloadsVisibleToOtherApps =>
      'ಡೌನ್‌ಲೋಡ್‌ಗಳು/Moonfin — ಇತರ ಅಪ್ಲಿಕೇಶನ್‌ಗಳಿಗೆ ಗೋಚರಿಸುತ್ತದೆ';

  @override
  String get dangerZone => 'ಡೇಂಜರ್ ಝೋನ್';

  @override
  String get clearAllDownloads => 'ಎಲ್ಲಾ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get original => 'ಮೂಲ';

  @override
  String get changeDownloadLocation => 'ಡೌನ್‌ಲೋಡ್ ಸ್ಥಳವನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get changeDownloadLocationDescription =>
      'ಹೊಸ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿದ ಫೋಲ್ಡರ್‌ಗೆ ಉಳಿಸಲಾಗುತ್ತದೆ. ಅಸ್ತಿತ್ವದಲ್ಲಿರುವ ಡೌನ್‌ಲೋಡ್‌ಗಳು ಅವುಗಳ ಪ್ರಸ್ತುತ ಸ್ಥಳದಲ್ಲಿಯೇ ಉಳಿಯುತ್ತವೆ ಮತ್ತು ಶೇಖರಣಾ ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಂದ ನಿರ್ವಹಿಸಬಹುದು.';

  @override
  String get confirm => 'ದೃಢೀಕರಿಸಿ';

  @override
  String get cannotWriteToFolder =>
      'ಆಯ್ಕೆಮಾಡಿದ ಫೋಲ್ಡರ್‌ಗೆ ಬರೆಯಲು ಸಾಧ್ಯವಿಲ್ಲ. ದಯವಿಟ್ಟು ಬೇರೆ ಸ್ಥಳವನ್ನು ಆಯ್ಕೆಮಾಡಿ ಅಥವಾ ಶೇಖರಣಾ ಅನುಮತಿಗಳನ್ನು ನೀಡಿ.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'ಡೌನ್‌ಲೋಡ್‌ಗಳ ಫೋಲ್ಡರ್‌ಗೆ ಉಳಿಸುವುದೇ?';

  @override
  String get saveToDownloadsFolderDescription =>
      'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಮಾಧ್ಯಮವನ್ನು ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿ ಡೌನ್‌ಲೋಡ್‌ಗಳು/Moonfin ಗೆ ಉಳಿಸಲಾಗುತ್ತದೆ. ಈ ಫೈಲ್‌ಗಳು ನಿಮ್ಮ ಗ್ಯಾಲರಿ ಅಥವಾ ಮ್ಯೂಸಿಕ್ ಪ್ಲೇಯರ್‌ನಂತಹ ಇತರ ಅಪ್ಲಿಕೇಶನ್‌ಗಳಿಗೆ ಗೋಚರಿಸುತ್ತವೆ.\n\nಅಸ್ತಿತ್ವದಲ್ಲಿರುವ ಡೌನ್‌ಲೋಡ್‌ಗಳು ಅವುಗಳ ಪ್ರಸ್ತುತ ಸ್ಥಳದಲ್ಲಿಯೇ ಉಳಿಯುತ್ತವೆ.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಆಗುತ್ತಿದೆ: ಉಳಿದ ಸಮಯ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get enable => 'ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get clearAllDownloadsWarning =>
      'ಇದು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಎಲ್ಲಾ ಮಾಧ್ಯಮವನ್ನು ಅಳಿಸುತ್ತದೆ ಮತ್ತು ರದ್ದುಗೊಳಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get clearAll => 'ಎಲ್ಲವನ್ನೂ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get navigationStyle => 'ನ್ಯಾವಿಗೇಷನ್ ಶೈಲಿ';

  @override
  String get topBar => 'ಟಾಪ್ ಬಾರ್';

  @override
  String get leftSidebar => 'ಎಡ ಸೈಡ್ಬಾರ್';

  @override
  String get showShuffleButton => 'ಷಫಲ್ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get showGenresButton => 'ಪ್ರಕಾರಗಳ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get showFavoritesButton => 'ಮೆಚ್ಚಿನವುಗಳ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get showLiveTvButton => 'ಲೈವ್ ಟಿವಿ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get showDownloadsButton => 'ಡೌನ್‌ಲೋಡ್ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get showLibrariesInButton => 'ಟೂಲ್‌ಬಾರ್‌ನಲ್ಲಿ ಲೈಬ್ರರಿಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get showLibrariesIndividually => 'ಲೈಬ್ರರಿಗಳನ್ನು ಪ್ರತ್ಯೇಕವಾಗಿ ತೋರಿಸಿ';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'ಲೈಬ್ರರಿಗಳ ಮೆನುವಿನಲ್ಲಿ ಇಡುವ ಬದಲು ಪ್ರತಿ ಲೈಬ್ರರಿಯನ್ನು ನ್ಯಾವಿಗೇಷನ್ ಬಾರ್‌ನಲ್ಲಿ ಪ್ರತ್ಯೇಕ ಬಟನ್ ಆಗಿ ತೋರಿಸಿ';

  @override
  String get navbarAlwaysExpanded =>
      'ನ್ಯಾವ್‌ಬಾರ್ ಲೇಬಲ್‌ಗಳನ್ನು ಯಾವಾಗಲೂ ವಿಸ್ತರಿಸಿ';

  @override
  String get showSeerrButton => 'Seerr ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get navbarOpacity => 'ನವಬಾರ್ ಅಪಾರದರ್ಶಕತೆ';

  @override
  String get navbarColor => 'ನವಬಾರ್ ಬಣ್ಣ';

  @override
  String get mediaBarOverlayColor => 'ಓವರ್‌ಲೇ ಬಣ್ಣ';

  @override
  String get mediaBarOverlayOpacity => 'ಓವರ್‌ಲೇ ಅಪಾರದರ್ಶಕತೆ';

  @override
  String get gray => 'ಬೂದು';

  @override
  String get darkBlue => 'ಗಾಢ ನೀಲಿ';

  @override
  String get purple => 'ನೇರಳೆ';

  @override
  String get teal => 'ಟೀಲ್';

  @override
  String get navy => 'ನೌಕಾಪಡೆ';

  @override
  String get charcoal => 'ಇದ್ದಿಲು';

  @override
  String get brown => 'ಕಂದು';

  @override
  String get darkRed => 'ಗಾಢ ಕೆಂಪು';

  @override
  String get darkGreen => 'ಗಾಢ ಹಸಿರು';

  @override
  String get slate => 'ಸ್ಲೇಟ್';

  @override
  String get indigo => 'ಇಂಡಿಗೊ';

  @override
  String get libraryDisplay => 'ಲೈಬ್ರರಿ ಪ್ರದರ್ಶನ';

  @override
  String get posterLabel => 'ಪೋಸ್ಟರ್';

  @override
  String get thumbnailLabel => 'ಥಂಬ್‌ನೇಲ್';

  @override
  String get bannerLabel => 'ಬ್ಯಾನರ್';

  @override
  String get overridePerLibrarySettings =>
      'ಪ್ರತಿ-ಲೈಬ್ರರಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಅತಿಕ್ರಮಿಸಿ';

  @override
  String get applyImageTypeToAllLibraries =>
      'ಎಲ್ಲಾ ಲೈಬ್ರರಿಗಳಿಗೆ ಚಿತ್ರದ ಪ್ರಕಾರವನ್ನು ಅನ್ವಯಿಸಿ';

  @override
  String get multiServerLibraries => 'ಬಹು-ಸರ್ವರ್ ಗ್ರಂಥಾಲಯಗಳು';

  @override
  String get showLibrariesFromAllServers =>
      'ಎಲ್ಲಾ ಸಂಪರ್ಕಿತ ಸರ್ವರ್‌ಗಳಿಂದ ಲೈಬ್ರರಿಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get mergeLibrariesByType =>
      'ಚಲನಚಿತ್ರ ಮತ್ತು ಟಿವಿ ಸರಣಿ ಲೈಬ್ರರಿಗಳನ್ನು ವಿಲೀನಗೊಳಿಸಿ';

  @override
  String get mergeLibrariesByTypeDescription =>
      'ಮಲ್ಟಿ-ಸರ್ವರ್ ಲೈಬ್ರರಿಗಳು ಆನ್ ಇರುವಾಗ, ಎಲ್ಲಾ ಸರ್ವರ್‌ಗಳಿಗೆ ಒಂದೇ \'ಚಲನಚಿತ್ರಗಳು\' ಲೈಬ್ರರಿ ಮತ್ತು ಒಂದೇ \'ಟಿವಿ ಸರಣಿಗಳು\' ಲೈಬ್ರರಿ ತೋರಿಸಿ. ಹಲವು ಸರ್ವರ್‌ಗಳಲ್ಲಿರುವ ಶೀರ್ಷಿಕೆಯನ್ನು ಒಮ್ಮೆ ಮಾತ್ರ ಪಟ್ಟಿ ಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸರ್ವರ್‌ಗಳಲ್ಲಿ',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return '$servers ನಲ್ಲಿ ಬದಲಾವಣೆಯಾಗಿಲ್ಲ';
  }

  @override
  String get recentlyAddedAndReleased =>
      'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದವು ಮತ್ತು ಬಿಡುಗಡೆಯಾದವು';

  @override
  String get hideWatchedInRecentRows => 'ನೋಡಿದವುಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದ ಮತ್ತು ಬಿಡುಗಡೆಯಾದ ಮುಖಪುಟ ಸಾಲುಗಳಿಂದ ನೋಡಿದ ವಿಷಯಗಳನ್ನು ಮರೆಮಾಡಿ.';

  @override
  String get mergeRecentRowsByType =>
      'ಇತ್ತೀಚಿನ ಸಾಲುಗಳನ್ನು ಪ್ರಕಾರವಾರು ವಿಲೀನಗೊಳಿಸಿ';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದ ಮತ್ತು ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಮುಖಪುಟದ ಸಾಲುಗಳಿಗಾಗಿ ಒಂದೇ ಪ್ರಕಾರದ ಪ್ರತ್ಯೇಕ ಲೈಬ್ರರಿಗಳನ್ನು ಸಂಯೋಜಿಸಿ.';

  @override
  String get libraryView => 'ಲೈಬ್ರರಿ ವೀಕ್ಷಣೆ';

  @override
  String get libraryStyle => 'ವೀಡಿಯೊ ಲೈಬ್ರರಿ ಶೈಲಿ';

  @override
  String get libraryStyleDescription =>
      'ಕ್ಲಾಸಿಕ್ ಎಂದರೆ ಐಕಾನ್ ಬಟನ್‌ಗಳಿರುವ ಮೂಲ ಹೆಡರ್. ಮಾಡರ್ನ್ ಶೈಲಿಯಲ್ಲಿ ಹುಡುಕಾಟ ಮತ್ತು ಲೇಬಲ್ ಇರುವ ವಿಂಗಡಣೆ, ಗುಂಪು ಹಾಗೂ ಫಿಲ್ಟರ್ ಬಟನ್‌ಗಳು ಒಂದೇ ಬಾರ್‌ನಲ್ಲಿರುತ್ತವೆ. ಡಾಕ್ಡ್ ಶೈಲಿಯಲ್ಲಿ ನಿಯಂತ್ರಣಗಳು ಮತ್ತು ಅಕ್ಷರಗಳು ಸೈಡ್ ಪ್ಯಾನೆಲ್‌ನಲ್ಲಿರುತ್ತವೆ.';

  @override
  String get libraryStyleDescriptionPhone =>
      'ಕ್ಲಾಸಿಕ್ ಎಂದರೆ ಐಕಾನ್ ಬಟನ್‌ಗಳಿರುವ ಮೂಲ ಹೆಡರ್. ಮಾಡರ್ನ್ ಶೈಲಿಯಲ್ಲಿ ಹುಡುಕಾಟದ ಕೆಳಗೆ ಲೇಬಲ್ ಇರುವ ವಿಂಗಡಣೆ, ಗುಂಪು ಹಾಗೂ ಫಿಲ್ಟರ್ ಚಿಪ್‌ಗಳು ಇರುತ್ತವೆ. ಡಾಕ್ಡ್ ಶೈಲಿಯಲ್ಲಿ ನಿಯಂತ್ರಣಗಳು ಪರದೆಯ ಕೆಳಭಾಗದ ಬಾರ್‌ನಲ್ಲಿರುತ್ತವೆ.';

  @override
  String get libraryStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get libraryStyleModern => 'ಮಾಡರ್ನ್';

  @override
  String get libraryStyleDocked => 'ಡಾಕ್';

  @override
  String get bookLibraryStyle => 'ಪುಸ್ತಕ ಲೈಬ್ರರಿ ಶೈಲಿ';

  @override
  String get bookLibraryStyleDescription =>
      'ಕ್ಲಾಸಿಕ್ ವಿಶೇಷ ಶೀರ್ಷಿಕೆಯ ಕೆಳಗಿರುವ ಮೂಲ ಶೆಲ್ಫ್‌ಗಳನ್ನು ತೋರಿಸುತ್ತದೆ. ರೀಡಿಂಗ್ ರೂಮ್ ನೀವು ಓದುತ್ತಿರುವ ಪುಸ್ತಕಗಳನ್ನು ದೊಡ್ಡ ಕಾರ್ಡ್‌ಗಳಲ್ಲಿ ಮುಂಚೂಣಿಯಲ್ಲಿ ತೋರಿಸುತ್ತದೆ. ಬುಕ್‌ಸ್ಟೋರ್ ಇಡೀ ಲೈಬ್ರರಿಯನ್ನು ಗ್ರಿಡ್‌ನಲ್ಲಿ ಬ್ರೌಸ್ ಮಾಡಲು ಅವಕಾಶ ನೀಡುತ್ತದೆ.';

  @override
  String get bookLibraryStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get bookLibraryStyleReadingRoom => 'ಓದುವ ಕೋಣೆ';

  @override
  String get bookLibraryStyleBookstore => 'ಬುಕ್‌ಸ್ಟೋರ್';

  @override
  String get musicLibraryStyle => 'ಸಂಗೀತ ಲೈಬ್ರರಿ ಶೈಲಿ';

  @override
  String get musicLibraryStyleDescription =>
      'ಕ್ಲಾಸಿಕ್ \'ಮತ್ತೆ ಮುಂದುವರಿಸಿ\' ಕಾರ್ಡ್‌ನ ಕೆಳಗಿರುವ ಮೂಲ ಸಾಲುಗಳನ್ನು ತೋರಿಸುತ್ತದೆ. ಕ್ವಿಕ್ ಆಕ್ಸೆಸ್ ನಿಮ್ಮ ಇತ್ತೀಚಿನ ಆಲ್ಬಮ್‌ಗಳು ಮತ್ತು ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳ ಗ್ರಿಡ್‌ನೊಂದಿಗೆ ಪ್ರಾರಂಭವಾಗುತ್ತದೆ. ಇಮ್ಮರ್ಸಿವ್ ನೀವು ಕೇಳುತ್ತಿರುವ ಆಲ್ಬಮ್‌ನೊಂದಿಗೆ ಆರಂಭವಾಗುತ್ತದೆ.';

  @override
  String get musicLibraryStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get musicLibraryStyleQuickAccess => 'ತ್ವರಿತ ಪ್ರವೇಶ';

  @override
  String get musicLibraryStyleImmersive => 'ಇಮ್ಮರ್ಸಿವ್';

  @override
  String get jumpBackIn => 'ಮತ್ತೆ ಕೇಳಿ';

  @override
  String get yourPlaylists => 'ನಿಮ್ಮ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು';

  @override
  String get fromThisAlbum => 'ಈ ಆಲ್ಬಂನಿಂದ';

  @override
  String get searchMusic => 'ಸಂಗೀತ ಹುಡುಕಿ';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸರಣಿಗಳು',
      one: '1 ಸರಣಿ',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count ಪ್ರಗತಿಯಲ್ಲಿವೆ';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಎಲ್ಲಾ $count ಶೀರ್ಷಿಕೆಗಳನ್ನು ವೀಕ್ಷಿಸಿ',
      one: '1 ಶೀರ್ಷಿಕೆಯನ್ನು ವೀಕ್ಷಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'ಪುಸ್ತಕಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get libraryShowLabel => 'ತೋರಿಸಿ';

  @override
  String get libraryAToZ => 'A ಇಂದ Z';

  @override
  String get libraryJumpToLetter => 'ಅಕ್ಷರಕ್ಕೆ ಹೋಗಿ';

  @override
  String get groupItemsIntoCollections => 'ಐಟಂಗಳನ್ನು ಸಂಗ್ರಹಣೆಗಳಾಗಿ ಗುಂಪು ಮಾಡಿ';

  @override
  String get hideCollectionAssociatedItems =>
      'ಲೈಬ್ರರಿಗಳನ್ನು ಬ್ರೌಸ್ ಮಾಡುವಾಗ ಸಂಗ್ರಹಣೆಗೆ ಸಂಬಂಧಿಸಿದ ಲೈಬ್ರರಿ ಐಟಂಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'ಲೈಬ್ರರಿ ಗುಂಪುಗೊಳಿಸುವಿಕೆ ಸೂಚನೆ';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'ಈ ಸೆಟ್ಟಿಂಗ್ ಅನ್ನು ಬಳಸಲು, ನಿಮ್ಮ Jellyfin ಅಥವಾ Emby ಸರ್ವರ್‌ನಲ್ಲಿ ನಿಮ್ಮ ಲೈಬ್ರರಿಯ ಪ್ರದರ್ಶನ ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಅಡಿಯಲ್ಲಿ \"Group movies into collections\" ಮತ್ತು/ಅಥವಾ \"Group shows into collections\" ಲೈಬ್ರರಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳು ಸಕ್ರಿಯಗೊಂಡಿವೆ ಎಂದು ಖಚಿತಪಡಿಸಿಕೊಳ್ಳಿ.';

  @override
  String get libraryVisibility => 'ಲೈಬ್ರರಿ ಗೋಚರತೆ';

  @override
  String get libraryVisibilityDescription =>
      'ಪ್ರತಿ ಲೈಬ್ರರಿಗೆ ಮುಖಪುಟದ ಗೋಚರತೆಯನ್ನು ಟಾಗಲ್ ಮಾಡಿ. ಬದಲಾವಣೆಗಳು ಕಾರ್ಯರೂಪಕ್ಕೆ ಬರಲು Moonfin ಅನ್ನು ಮರುಪ್ರಾರಂಭಿಸಿ.';

  @override
  String get showInNavigation => 'ನ್ಯಾವಿಗೇಶನ್‌ನಲ್ಲಿ ತೋರಿಸಿ';

  @override
  String get showInLatestMedia => 'ಇತ್ತೀಚಿನ ಮಾಧ್ಯಮದಲ್ಲಿ ತೋರಿಸಿ';

  @override
  String get libraryOrder => 'ಲೈಬ್ರರಿ ಕ್ರಮ';

  @override
  String get libraryOrderSubtitle => 'ನಿಮ್ಮ ಲೈಬ್ರರಿಗಳ ಕ್ರಮವನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get libraryOrderDescription =>
      'ನನ್ನ ಮೀಡಿಯಾ, ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಲಾದ ಸಾಲುಗಳು ಮತ್ತು ನ್ಯಾವಿಗೇಷನ್ ಬಾರ್‌ನಲ್ಲಿ ನಿಮ್ಮ ಲೈಬ್ರರಿಗಳು ಈ ಕ್ರಮದಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ. ಈ ಕ್ರಮವನ್ನು ನಿಮ್ಮ ಸರ್ವರ್ ಖಾತೆಯಲ್ಲಿ ಉಳಿಸಲಾಗುತ್ತದೆ, ಆದ್ದರಿಂದ ನೀವು ಸೈನ್ ಇನ್ ಆಗಿರುವ ಇತರ ಆ್ಯಪ್‌ಗಳಲ್ಲೂ ಇದೇ ಕ್ರಮ ಬಳಕೆಯಾಗುತ್ತದೆ.';

  @override
  String get libraryOrderTvHint =>
      'ಹೈಲೈಟ್ ಮಾಡಿದ ಲೈಬ್ರರಿಯನ್ನು ಸರಿಸಲು ಎಡ ಅಥವಾ ಬಲ ಒತ್ತಿ.';

  @override
  String get libraryOrderSaveFailed => 'ಲೈಬ್ರರಿ ಕ್ರಮವನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get sourceLibraries => 'ಮೂಲ ಗ್ರಂಥಾಲಯಗಳು';

  @override
  String get sourceCollections => 'ಮೂಲ ಸಂಗ್ರಹಣೆಗಳು';

  @override
  String get excludedGenres => 'ಹೊರತುಪಡಿಸಿದ ಪ್ರಕಾರಗಳು';

  @override
  String get selectAll => 'ಎಲ್ಲವನ್ನೂ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String itemsSelected(int count) {
    return '$count ಆಯ್ಕೆಮಾಡಲಾಗಿದೆ';
  }

  @override
  String get mediaBar => 'ಮೀಡಿಯಾ ಬಾರ್';

  @override
  String get mediaSources => 'ಮಾಧ್ಯಮ ಮೂಲಗಳು';

  @override
  String get behavior => 'ನಡವಳಿಕೆ';

  @override
  String get seconds => 'ಸೆಕೆಂಡುಗಳು';

  @override
  String get mediaBarMode => 'ಮೀಡಿಯಾ ಬಾರ್ ಶೈಲಿ';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD ನಡುವೆ ಆಯ್ಕೆಮಾಡಿ ಅಥವಾ ಮಾಧ್ಯಮ ಬಾರ್ ಅನ್ನು ಆಫ್ ಮಾಡಿ';

  @override
  String get peekHomeRows => 'ಮುಖಪುಟ ಸಾಲುಗಳ ಮುನ್ನೋಟ';

  @override
  String get peekHomeRowsDescription =>
      'ಮೀಡಿಯಾ ಬಾರ್‌ನ ಕೆಳಭಾಗದಲ್ಲಿ ಮೊದಲ ಸಾಲಿನ ಮೇಲ್ಭಾಗದ ಅರ್ಧವನ್ನು ತೋರಿಸಿ';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'ಆಫ್';

  @override
  String get mediaBarModeBookshelf => 'ಬುಕ್‌ಶೆಲ್ಫ್';

  @override
  String get mediaBarModeGallery => 'ಗ್ಯಾಲರಿ';

  @override
  String get mediaBarModeBanner => 'ಬ್ಯಾನರ್';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'ಮೀಡಿಯಾ ಬಾರ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get showFeaturedContentSlideshow =>
      'ಮುಖಪುಟದಲ್ಲಿ ವೈಶಿಷ್ಟ್ಯಗೊಳಿಸಿದ ವಿಷಯ ಸ್ಲೈಡ್‌ಶೋ ತೋರಿಸಿ';

  @override
  String get contentType => 'ವಿಷಯದ ಪ್ರಕಾರ';

  @override
  String get mediaBarSourceType => 'ಮೂಲ';

  @override
  String get mediaBarSourceRandom => 'ಯಾದೃಚ್ಛಿಕ';

  @override
  String get mediaBarSortOrder => 'ವಿಂಗಡಣೆ ಕ್ರಮ';

  @override
  String get mediaBarSortOrderDescription =>
      'ಆಯ್ಕೆಮಾಡಿದ ಮೀಡಿಯಾ ಬಾರ್ ಸ್ಲೈಡ್‌ಗಳು ಕಾಣಿಸುವ ಕ್ರಮ';

  @override
  String get mediaBarSortDefault => 'ಮೂಲ ಡೀಫಾಲ್ಟ್';

  @override
  String get mediaBarSortRandom => 'ಯಾದೃಚ್ಛಿಕ';

  @override
  String get mediaBarSortDateAddedNewest => 'ಸೇರಿಸಿದ ದಿನಾಂಕ (ಹೊಸದು ಮೊದಲು)';

  @override
  String get mediaBarSortDateAddedOldest => 'ಸೇರಿಸಿದ ದಿನಾಂಕ (ಹಳೆಯದು ಮೊದಲು)';

  @override
  String get mediaBarSortReleaseDateNewest => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ (ಹೊಸದು ಮೊದಲು)';

  @override
  String get mediaBarSortReleaseDateOldest => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ (ಹಳೆಯದು ಮೊದಲು)';

  @override
  String get mediaBarNewReleaseBanner => 'ಹೊಸ ಬಿಡುಗಡೆ ಬ್ಯಾನರ್';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'ಸಂಚಿಕೆ ಪ್ರಸಾರವಾದ ನಂತರ ಎಷ್ಟು ಸಮಯದವರೆಗೆ ಅದನ್ನು ಹೊಸದೆಂದು ಪರಿಗಣಿಸಬೇಕು.';

  @override
  String get mediaBarNewSeries => 'ಹೊಸ ಸರಣಿ';

  @override
  String get mediaBarNewSeason => 'ಹೊಸ ಸೀಸನ್';

  @override
  String get mediaBarNewEpisode => 'ಹೊಸ ಸಂಚಿಕೆ';

  @override
  String get mediaBarNewEpisodes => 'ಹೊಸ ಸಂಚಿಕೆಗಳು';

  @override
  String get mediaBarNewMovie => 'ಹೊಸ ಚಲನಚಿತ್ರ';

  @override
  String get mediaBarNewReleasesSection => 'ಹೊಸ ಬಿಡುಗಡೆಗಳು';

  @override
  String get mediaBarSourceNewReleasesAll => 'ಹೊಸ ಬಿಡುಗಡೆಗಳು';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'ಹೊಸ ಸರಣಿಗಳು, ಸೀಸನ್‌ಗಳು, ಸಂಚಿಕೆಗಳು ಮತ್ತು ಚಲನಚಿತ್ರಗಳನ್ನು ಗುರುತಿಸಿ.';

  @override
  String get mediaBarNewReleaseKinds => 'ಲೇಬಲ್‌ಗಳು';

  @override
  String get mediaBarNewEpisodeDays => 'ಹೊಸ ಸಂಚಿಕೆ ಅವಧಿ';

  @override
  String get mediaBarNewMovieDays => 'ಹೊಸ ಚಲನಚಿತ್ರ ಅವಧಿ';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'ಚಲನಚಿತ್ರ ಬಿಡುಗಡೆಯಾದ ನಂತರ ಅದು ಎಷ್ಟು ಕಾಲ \'ಹೊಸದು\' ಎಂದು ತೋರಿಸಬೇಕು. ಚಿತ್ರಮಂದಿರದಲ್ಲಿ ಬಿಡುಗಡೆಯಾಗುವ ಚಲನಚಿತ್ರಗಳು ಸಾಮಾನ್ಯವಾಗಿ ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಸರ್ವರ್‌ಗಳಿಗೆ ಬರುತ್ತವೆ, ಆದ್ದರಿಂದ ಸಂಚಿಕೆಗಳಿಗಿಂತ ಹೆಚ್ಚಿನ ಅವಧಿ ನೀಡಿ.';

  @override
  String get mediaBarNewMovieDetail => 'ಟ್ಯಾಗ್‌ಲೈನ್ ತೋರಿಸಿ';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'ಹೊಸ ಚಲನಚಿತ್ರ ಲೇಬಲ್ ಅಡಿಯಲ್ಲಿ ಚಲನಚಿತ್ರದ ಟ್ಯಾಗ್‌ಲೈನ್ ತೋರಿಸಿ. ಟ್ಯಾಗ್‌ಲೈನ್ ಇಲ್ಲದಿದ್ದರೆ, ಲೇಬಲ್ ಮಾತ್ರ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get mediaBarFollowedFirst => 'ಅನುಸರಿಸುವ ಸರಣಿಗಳು ಮೊದಲು';

  @override
  String get mediaBarFollowedFirstDescription =>
      'ನೀವು ಪ್ರಾರಂಭಿಸಿದ ಅಥವಾ ಮೆಚ್ಚಿನವು ಎಂದು ಗುರುತಿಸಿದ ಸರಣಿಗಳು ಮೊದಲು ಬರುತ್ತವೆ.';

  @override
  String get moviesAndTvShows => 'ಚಲನಚಿತ್ರಗಳು ಮತ್ತು ಟಿವಿ ಶೋಗಳು';

  @override
  String get moviesOnly => 'ಚಲನಚಿತ್ರಗಳು ಮಾತ್ರ';

  @override
  String get tvShowsOnly => 'ಟಿವಿ ಶೋಗಳು ಮಾತ್ರ';

  @override
  String get itemCount => 'ಐಟಂ ಎಣಿಕೆ';

  @override
  String get noneSelected => 'ಯಾವುದನ್ನೂ ಆಯ್ಕೆ ಮಾಡಿಲ್ಲ';

  @override
  String get noneExcluded => 'ಯಾವುದನ್ನೂ ಹೊರಗಿಡಲಾಗಿಲ್ಲ';

  @override
  String get autoAdvance => 'ಆಟೋ ಅಡ್ವಾನ್ಸ್';

  @override
  String get autoAdvanceSlides => 'ಮುಂದಿನ ಸ್ಲೈಡ್‌ಗೆ ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಮುನ್ನಡೆಯಿರಿ';

  @override
  String get autoAdvanceInterval => 'ಸ್ವಯಂ ಮುಂಗಡ ಮಧ್ಯಂತರ';

  @override
  String get trailerPreview => 'ಟ್ರೈಲರ್ ಪೂರ್ವವೀಕ್ಷಣೆ';

  @override
  String get autoPlayTrailers =>
      '3 ಸೆಕೆಂಡುಗಳ ನಂತರ ಮೀಡಿಯಾ ಬಾರ್‌ನಲ್ಲಿ ಸ್ವಯಂ-ಪ್ಲೇ ಟ್ರೇಲರ್‌ಗಳು';

  @override
  String get trailerAudio => 'ಟ್ರೇಲರ್ ಆಡಿಯೋ';

  @override
  String get enableTrailerAudio =>
      'ಮೀಡಿಯಾ ಬಾರ್‌ನಲ್ಲಿ ಟ್ರೇಲರ್‌ಗಳಿಗೆ ಆಡಿಯೋ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get trailerVolume => 'ಟ್ರೇಲರ್ ವಾಲ್ಯೂಮ್';

  @override
  String get trailerVolumeDescription =>
      'ಮೀಡಿಯಾ ಬಾರ್ ಟ್ರೇಲರ್‌ಗಳು ಎಷ್ಟು ಜೋರಾಗಿ ಪ್ಲೇ ಆಗಬೇಕು';

  @override
  String get trailerCaptions => 'ಟ್ರೇಲರ್ ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get trailerCaptionsDescription =>
      'YouTube ಟ್ರೇಲರ್‌ಗಳಲ್ಲಿ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get episodePreview => 'ಸಂಚಿಕೆ ಮುನ್ನೋಟ';

  @override
  String get mediaPreview => 'ಮಾಧ್ಯಮ ಮುನ್ನೋಟ';

  @override
  String get episodePreviewDescription =>
      'ಕೇಂದ್ರೀಕರಿಸಿದ, ಸುಳಿದಾಡಿದ ಅಥವಾ ದೀರ್ಘ-ಒತ್ತಿದ ಕಾರ್ಡ್‌ಗಳಲ್ಲಿ 30-ಸೆಕೆಂಡ್ ಇನ್‌ಲೈನ್ ಪೂರ್ವವೀಕ್ಷಣೆಯನ್ನು ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get mediaPreviewDescription =>
      'ಕೇಂದ್ರೀಕರಿಸಿದ, ಸುಳಿದಾಡಿದ ಅಥವಾ ದೀರ್ಘ-ಒತ್ತಿದ ಕಾರ್ಡ್‌ಗಳಲ್ಲಿ 30-ಸೆಕೆಂಡ್ ಇನ್‌ಲೈನ್ ಪೂರ್ವವೀಕ್ಷಣೆಯನ್ನು ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get previewAudio => 'ಪೂರ್ವವೀಕ್ಷಣೆ ಆಡಿಯೋ';

  @override
  String get enablePreviewAudio =>
      'ಟ್ರೈಲರ್ ಮತ್ತು ಎಪಿಸೋಡ್ ಪೂರ್ವವೀಕ್ಷಣೆಗಳಿಗಾಗಿ ಆಡಿಯೊವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get previewVolume => 'ಪೂರ್ವವೀಕ್ಷಣೆ ವಾಲ್ಯೂಮ್';

  @override
  String get previewVolumeDescription =>
      'ಕಾರ್ಡ್‌ಗಳಲ್ಲಿ ಮೀಡಿಯಾ ಪೂರ್ವವೀಕ್ಷಣೆಗಳು ಎಷ್ಟು ಜೋರಾಗಿ ಪ್ಲೇ ಆಗಬೇಕು';

  @override
  String get latestMedia => 'ಇತ್ತೀಚಿನ ಮಾಧ್ಯಮ';

  @override
  String get recentlyReleased => 'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾಗಿದೆ';

  @override
  String get recentlyReleasedSeriesType =>
      'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಸರಣಿಗಳ ವಿಂಗಡಣೆ';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಸರಣಿಗಳ ಮುಖಪುಟ ಸಾಲುಗಳನ್ನು ಸರಣಿ, ಇತ್ತೀಚಿನ ಸೀಸನ್ ಅಥವಾ ಇತ್ತೀಚಿನ ಸಂಚಿಕೆ ಪ್ರಸಾರ ದಿನಾಂಕದ ಪ್ರಕಾರ ವಿಂಗಡಿಸಿ';

  @override
  String get myMedia => 'ನನ್ನ ಮಾಧ್ಯಮ';

  @override
  String get myMediaSmall => 'ನನ್ನ ಮಾಧ್ಯಮ (ಸಣ್ಣ)';

  @override
  String get continueWatching => 'ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get resumeAudio => 'ಆಡಿಯೊವನ್ನು ಪುನರಾರಂಭಿಸಿ';

  @override
  String get resumeBooks => 'ಪುಸ್ತಕಗಳನ್ನು ಪುನರಾರಂಭಿಸಿ';

  @override
  String get activeRecordings => 'ಸಕ್ರಿಯ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get playlists => 'ಪ್ಲೇಪಟ್ಟಿಗಳು';

  @override
  String get liveTV => 'ಲೈವ್ ಟಿವಿ';

  @override
  String get favoriteChannels => 'ಮೆಚ್ಚಿನ ಚಾನೆಲ್‌ಗಳು';

  @override
  String get resetToDefaults => 'ಡೀಫಾಲ್ಟ್‌ಗಳಿಗೆ ಮರುಹೊಂದಿಸಿ';

  @override
  String get homeRowPosterSize => 'ಹೋಮ್ ರೋ ಪೋಸ್ಟರ್ ಗಾತ್ರ';

  @override
  String get configureImageTypeForEachRow =>
      'ಪ್ರತಿ ಸಕ್ರಿಯಗೊಳಿಸಲಾದ ಹೋಮ್ ಸಾಲಿಗೆ ಚಿತ್ರದ ಪ್ರಕಾರವನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಿ';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'ವಿಲೀನವನ್ನು ಮುಂದುವರಿಸಿ ವೀಕ್ಷಣೆ ಮತ್ತು ಮುಂದಿನದು';

  @override
  String get combineBothRows => 'ಎರಡೂ ಸಾಲುಗಳನ್ನು ಒಂದೇ ಹೋಮ್ ವಿಭಾಗಕ್ಕೆ ಸೇರಿಸಿ';

  @override
  String get continueWatchingDefaultAction => 'ಡೀಫಾಲ್ಟ್ ಕ್ರಿಯೆ';

  @override
  String get continueWatchingDefaultActionDescription =>
      '\'ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ\' ಅಥವಾ \'ಮುಂದಿನದು\' ಐಟಂ ಆಯ್ಕೆಮಾಡಿದಾಗ ಏನಾಗುತ್ತದೆ';

  @override
  String get goToDetailsScreen => 'ವಿವರಗಳಿಗೆ ಹೋಗಿ';

  @override
  String get playImmediately => 'ತಕ್ಷಣ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get nextUpMaxDays => '\'ಮುಂದಿನದು\' ಸಾಲಿನಲ್ಲಿ ಗರಿಷ್ಠ ದಿನಗಳು';

  @override
  String get nextUpMaxDaysDescription =>
      'ಕೊನೆಯದಾಗಿ ವೀಕ್ಷಿಸಿದ ನಂತರ ಸರಣಿಯು \'ಮುಂದಿನದು\' ವಿಭಾಗದಲ್ಲಿ ಎಷ್ಟು ಸಮಯ ಇರಬೇಕು';

  @override
  String daysValue(int days) {
    return '$days ದಿನಗಳು';
  }

  @override
  String get fullScreenRows => 'ವಿಸ್ತರಿಸಿದ ಹೋಮ್ ಸಾಲುಗಳು';

  @override
  String get fullScreenRowsDescription =>
      'ಹೋಮ್ ಸಾಲುಗಳನ್ನು ಪ್ರತಿ ಪರದೆಗೆ 1 ಸಾಲಿಗೆ ಮಿತಿಗೊಳಿಸಿ';

  @override
  String get homeRowsPadding => 'ಸಾಲಿನ ಅಂತರ';

  @override
  String get homeRowsPaddingDescription =>
      'ಮುಖಪುಟದ ಸಾಲುಗಳ ನಡುವಿನ ಅಂತರವನ್ನು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ';

  @override
  String get homeRowsPaddingClassic => 'ಕ್ಲಾಸಿಕ್ ಸಾಲಿನ ಅಂತರ';

  @override
  String get homeRowsPaddingModern => 'ಮಾಡರ್ನ್ ಸಾಲಿನ ಅಂತರ';

  @override
  String get homeRowsGenresAndStudios => 'ಪ್ರಕಾರಗಳು ಮತ್ತು ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get homeRowsExternalLists => 'ಬಾಹ್ಯ ಪಟ್ಟಿಗಳು';

  @override
  String get homeRowsStreamingServices => 'ಸ್ಟ್ರೀಮಿಂಗ್ ಸೇವೆಗಳು';

  @override
  String get perRowSettings => 'ಪ್ರತಿ ಸಾಲಿನ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get autoLogin => 'ಸ್ವಯಂ ಲಾಗಿನ್';

  @override
  String get lastUser => 'ಕೊನೆಯ ಬಳಕೆದಾರ';

  @override
  String get currentUser => 'ಪ್ರಸ್ತುತ ಬಳಕೆದಾರ';

  @override
  String get alwaysAuthenticate => 'ಯಾವಾಗಲೂ ಪ್ರಮಾಣೀಕರಿಸಿ';

  @override
  String get requirePasswordWithToken =>
      'ಸಂಗ್ರಹಿಸಿದ ಟೋಕನ್‌ನೊಂದಿಗೆ ಸಹ ಪಾಸ್‌ವರ್ಡ್ ಅಗತ್ಯವಿದೆ';

  @override
  String get confirmExit => 'ನಿರ್ಗಮನವನ್ನು ದೃಢೀಕರಿಸಿ';

  @override
  String get showConfirmationBeforeExiting =>
      'ನಿರ್ಗಮಿಸುವ ಮೊದಲು ದೃಢೀಕರಣವನ್ನು ತೋರಿಸಿ';

  @override
  String get blockContentWithRatings =>
      'ಕೆಳಗಿನ ರೇಟಿಂಗ್‌ಗಳೊಂದಿಗೆ ವಿಷಯವನ್ನು ನಿರ್ಬಂಧಿಸಿ:';

  @override
  String get noContentRatingsFound =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಇನ್ನೂ ಯಾವುದೇ ವಿಷಯ ರೇಟಿಂಗ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get couldNotLoadServerRatings =>
      'ಸರ್ವರ್ ರೇಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಉಳಿಸಿದ ರೇಟಿಂಗ್‌ಗಳನ್ನು ಮಾತ್ರ ತೋರಿಸಲಾಗುತ್ತಿದೆ.';

  @override
  String get couldNotRefreshRatings =>
      'ಸರ್ವರ್‌ನಿಂದ ರೇಟಿಂಗ್‌ಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಉಳಿಸಿದ ರೇಟಿಂಗ್‌ಗಳನ್ನು ತೋರಿಸಲಾಗುತ್ತಿದೆ.';

  @override
  String get enablePinCode => 'ಪಿನ್ ಕೋಡ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get pinSynced => 'PIN ಸಿಂಕ್ ಆಗಿದೆ';

  @override
  String get pinResetFailed =>
      'ಸರ್ವರ್‌ನಲ್ಲಿರುವ PIN ಅನ್ನು ತೆರವುಗೊಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಅದು ಇನ್ನೂ ಸೆಟ್ ಆಗಿದ್ದರೆ, ಅದನ್ನು ತೆಗೆದುಹಾಕಲು ಸರ್ವರ್ ನಿರ್ವಾಹಕರನ್ನು ಕೇಳಿ.';

  @override
  String get requirePinToAccess => 'ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಪ್ರವೇಶಿಸಲು ಪಿನ್ ಅಗತ್ಯವಿದೆ';

  @override
  String get changePin => 'ಪಿನ್ ಬದಲಾಯಿಸಿ';

  @override
  String get setNewPinCode => 'ಹೊಸ ಪಿನ್ ಕೋಡ್ ಹೊಂದಿಸಿ';

  @override
  String get removePin => 'ಪಿನ್ ತೆಗೆದುಹಾಕಿ';

  @override
  String get removePinProtection => 'ಪಿನ್ ಕೋಡ್ ರಕ್ಷಣೆಯನ್ನು ತೆಗೆದುಹಾಕಿ';

  @override
  String get screensaver => 'ಸ್ಕ್ರೀನ್ ಸೇವರ್';

  @override
  String get inAppScreensaver => 'ಇನ್-ಅಪ್ಲಿಕೇಶನ್ ಸ್ಕ್ರೀನ್ ಸೇವರ್';

  @override
  String get enableBuiltInScreensaver =>
      'ಅಂತರ್ನಿರ್ಮಿತ ಸ್ಕ್ರೀನ್ ಸೇವರ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get mode => 'ಮೋಡ್';

  @override
  String get libraryArt => 'ಗ್ರಂಥಾಲಯ ಕಲೆ';

  @override
  String get logo => 'ಲೋಗೋ';

  @override
  String get clock => 'ಗಡಿಯಾರ';

  @override
  String get timeout => 'ಸಮಯ ಮೀರಿದೆ';

  @override
  String minutesShort(int minutes) {
    return '$minutes ನಿಮಿ';
  }

  @override
  String get dimmingLevel => 'ಮಬ್ಬಾಗಿಸುವಿಕೆ ಮಟ್ಟ';

  @override
  String get screensaverDuringAudio => 'ಸಂಗೀತ ಮತ್ತು ಆಡಿಯೋಬುಕ್ ಸಮಯದಲ್ಲಿ ತೋರಿಸಿ';

  @override
  String get screensaverDuringAudioDescription =>
      'ಆಡಿಯೋ ಪ್ಲೇ ಆಗುವಾಗ ಸ್ಕ್ರೀನ್‌ಸೇವರ್ ಆರಂಭವಾಗಲಿ, ಇದರಿಂದ ಕವರ್ ಆರ್ಟ್ ಗಂಟೆಗಟ್ಟಲೆ ಪರದೆಯ ಮೇಲೆ ಉಳಿಯುವುದಿಲ್ಲ.';

  @override
  String get sleepAfterIdle => 'ಟಿವಿ ಸ್ಲೀಪ್ ಆಗುವ ಸಮಯ';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'ಇಷ್ಟು ಸಮಯ ಯಾವುದೇ ಬಟನ್ ಒತ್ತದಿದ್ದರೆ Moonfin ಮುಚ್ಚುತ್ತದೆ, ಇದರಿಂದ ನಿಮ್ಮ ಟಿವಿಯ ಸ್ವಂತ ಸ್ಕ್ರೀನ್‌ಸೇವರ್ ಮತ್ತು ಸ್ಲೀಪ್ ಟೈಮರ್ ಕೆಲಸ ಮಾಡುತ್ತವೆ. ವಿರಾಮದಲ್ಲಿರುವುದನ್ನು ಮೊದಲು ನಿಲ್ಲಿಸಲಾಗುತ್ತದೆ, ಆದ್ದರಿಂದ ಅದು ಪುನರಾರಂಭಿಸುವ ಸ್ಥಳವನ್ನು ಉಳಿಸಿಕೊಳ್ಳುತ್ತದೆ.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'ಇಷ್ಟು ಸಮಯ ಯಾವುದೇ ಬಟನ್ ಒತ್ತದಿದ್ದರೆ, ಪರದೆಯನ್ನು ನಿಮ್ಮ Apple TV ಯ ಸ್ವಂತ ಸ್ಕ್ರೀನ್‌ಸೇವರ್ ಮತ್ತು ಸ್ಲೀಪ್ ಸೆಟ್ಟಿಂಗ್‌ಗೆ ಹಸ್ತಾಂತರಿಸಲಾಗುತ್ತದೆ. Moonfin ತೆರೆದೇ ಇರುತ್ತದೆ, ಆದ್ದರಿಂದ ನೀವು ನಿಲ್ಲಿಸಿದಲ್ಲಿಂದಲೇ ಮುಂದುವರಿಸಬಹುದು.';

  @override
  String get maxAgeRating => 'ಗರಿಷ್ಠ ವಯಸ್ಸಿನ ರೇಟಿಂಗ್';

  @override
  String get any => 'ಯಾವುದೇ';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'ವಯಸ್ಸಿನ ರೇಟಿಂಗ್ ಅಗತ್ಯವಿದೆ';

  @override
  String get onlyShowRatedContent => 'ರೇಟ್ ಮಾಡಲಾದ ವಿಷಯವನ್ನು ಮಾತ್ರ ತೋರಿಸಿ';

  @override
  String get displayClockDuringScreensaver =>
      'ಸ್ಕ್ರೀನ್ ಸೇವರ್ ಸಮಯದಲ್ಲಿ ಗಡಿಯಾರವನ್ನು ಪ್ರದರ್ಶಿಸಿ';

  @override
  String get clockModeStatic => 'ಸ್ಥಿರ';

  @override
  String get clockModeBouncing => 'ಪುಟಿಯುವ';

  @override
  String get screensaverGeneralSettings => 'ಸಾಮಾನ್ಯ ಸೆಟ್ಟಿಂಗ್ಗಳು';

  @override
  String get screensaverVisualComponents => 'ದೃಶ್ಯ ಘಟಕಗಳು';

  @override
  String get screensaverLibraryContent => 'ಲೈಬ್ರರಿ ವಿಷಯ';

  @override
  String get screensaverBackdrop => 'ಹಿನ್ನೆಲೆ';

  @override
  String get screensaverBackdropBlack => 'ಕಪ್ಪು';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'ಶಾಂತ';

  @override
  String get screensaverBackdropNeonPulse => 'ನಿಯಾನ್ ಪಲ್ಸ್';

  @override
  String get screensaverBackdropAurora => 'ಅರೋರಾ';

  @override
  String get screensaverAdditionalComponent => 'ಹೆಚ್ಚುವರಿ ಅಂಶ';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin ಲೋಗೋ';

  @override
  String get screensaverComponentRunner => 'ರನ್ನರ್';

  @override
  String get screensaverComponentMovement => 'ಘಟಕದ ಚಲನೆ';

  @override
  String get screensaverComponentPosition => 'ಘಟಕದ ಸ್ಥಾನ';

  @override
  String get screensaverComponentSize => 'ಘಟಕದ ಗಾತ್ರ';

  @override
  String get screensaverSourceLibrariesDefault => 'ಎಲ್ಲವೂ (ಡೀಫಾಲ್ಟ್)';

  @override
  String get rottenTomatoesCritics => 'ರಾಟನ್ ಟೊಮ್ಯಾಟೋಸ್ (ವಿಮರ್ಶಕರು)';

  @override
  String get rottenTomatoesAudience => 'ರಾಟನ್ ಟೊಮ್ಯಾಟೋಸ್ (ಪ್ರೇಕ್ಷಕರು)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'ಮೆಟಾಕ್ರಿಟಿಕ್';

  @override
  String get metacriticUser => 'ಮೆಟಾಕ್ರಿಟಿಕ್ (ಬಳಕೆದಾರ)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'ಲೆಟರ್ ಬಾಕ್ಸ್';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'ಅನಿಲಿಸ್ಟ್';

  @override
  String get communityRating => 'ಸಮುದಾಯ ರೇಟಿಂಗ್';

  @override
  String get ratings => 'ರೇಟಿಂಗ್‌ಗಳು';

  @override
  String get additionalRatings => 'ಹೆಚ್ಚುವರಿ ರೇಟಿಂಗ್‌ಗಳು';

  @override
  String get mdblistWatchingNow => 'MDBList ನಲ್ಲಿ ನೋಡಲಾಗುತ್ತಿದೆ';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count ನೋಡುತ್ತಿದ್ದಾರೆ';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users ಜನರು ಈಗ ನೋಡುತ್ತಿದ್ದಾರೆ · $movies ಚಲನಚಿತ್ರಗಳು · $shows ಸರಣಿಗಳು';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users ಜನರು ಇಂದು ನೋಡಿದ್ದಾರೆ · $movies ಚಲನಚಿತ್ರಗಳು · $shows ಸರಣಿಗಳು';
  }

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList ಮತ್ತು TMDB ರೇಟಿಂಗ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get ratingLabels => 'ರೇಟಿಂಗ್ ಲೇಬಲ್‌ಗಳು';

  @override
  String get showLabelsNextToIcons =>
      'ರೇಟಿಂಗ್ ಐಕಾನ್‌ಗಳ ಪಕ್ಕದಲ್ಲಿ ಲೇಬಲ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get ratingBadges => 'ರೇಟಿಂಗ್ ಬ್ಯಾಡ್ಜ್‌ಗಳು';

  @override
  String get showDecorativeBadges =>
      'ರೇಟಿಂಗ್‌ಗಳ ಹಿಂದೆ ಅಲಂಕಾರಿಕ ಬ್ಯಾಡ್ಜ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get episodeRatings => 'ಸಂಚಿಕೆ ರೇಟಿಂಗ್‌ಗಳು';

  @override
  String get showRatingsOnEpisodes =>
      'ಪ್ರತ್ಯೇಕ ಸಂಚಿಕೆಗಳಲ್ಲಿ ರೇಟಿಂಗ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get ratingSources => 'ರೇಟಿಂಗ್ ಮೂಲಗಳು';

  @override
  String get ratingSourcesDescription =>
      'ಅಪ್ಲಿಕೇಶನ್‌ನಾದ್ಯಂತ ತೋರಿಸಲಾದ ರೇಟಿಂಗ್ ಮೂಲಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ ಮತ್ತು ಮರುಕ್ರಮಗೊಳಿಸಿ';

  @override
  String get pluginDetected => 'ಪ್ಲಗಿನ್ ಪತ್ತೆಯಾಗಿದೆ';

  @override
  String get pluginNotDetected => 'ಪ್ಲಗಿನ್ ಪತ್ತೆಯಾಗಿಲ್ಲ';

  @override
  String get pluginNotDetectedDescription =>
      'ಸರ್ವರ್ ಪ್ಲಗಿನ್ ಪ್ರಸ್ತುತ ಪತ್ತೆಯಾಗಿಲ್ಲ. ಸ್ಥಳೀಯ ಸೆಟ್ಟಿಂಗ್‌ಗಳು ಇನ್ನೂ ತಮ್ಮ ಉಳಿಸಿದ ಮೌಲ್ಯಗಳನ್ನು ಅಥವಾ ಅಂತರ್ನಿರ್ಮಿತ ಡೀಫಾಲ್ಟ್‌ಗಳನ್ನು ಬಳಸುತ್ತವೆ.';

  @override
  String get moonbaseAddress => 'Moonbase ವಿಳಾಸ';

  @override
  String get pluginConnected => 'ಸಂಪರ್ಕಗೊಂಡಿದೆ';

  @override
  String pluginConnectedVersion(String version) {
    return 'ಸಂಪರ್ಕಗೊಂಡಿದೆ, ಆವೃತ್ತಿ $version';
  }

  @override
  String get pluginSyncOn => 'ಸಿಂಕ್ ಆನ್';

  @override
  String get pluginSyncOff => 'ಸಿಂಕ್ ಆಫ್';

  @override
  String get syncProfileDescription =>
      'ನೀವು ಇನ್ನೊಂದನ್ನು ಆಯ್ಕೆಮಾಡುವವರೆಗೆ, ಈ ಸಾಧನವು ನೀವು ಆಯ್ಕೆಮಾಡಿದ ಪ್ರೊಫೈಲ್‌ನೊಂದಿಗೆ ಸಿಂಕ್ ಆಗುತ್ತದೆ.';

  @override
  String get profileAppliesEverywhere => 'ಎಲ್ಲೆಡೆ ಅನ್ವಯಿಸುತ್ತದೆ';

  @override
  String get profileOverridesGlobal => 'ಗ್ಲೋಬಲ್ ಅನ್ನು ಮೀರಿಸುತ್ತದೆ';

  @override
  String get profileThisDevice => 'ಈ ಸಾಧನ';

  @override
  String get profileLoad => 'ಲೋಡ್ ಮಾಡಿ';

  @override
  String get profileLoadSubtitle => 'ಸರ್ವರ್‌ನಿಂದ ಈ ಸಾಧನಕ್ಕೆ';

  @override
  String get profileSaveSubtitle => 'ಈ ಸಾಧನದಿಂದ ಸರ್ವರ್‌ಗೆ';

  @override
  String resetNamedProfile(String profile) {
    return '$profile ಪ್ರೊಫೈಲ್ ಮರುಹೊಂದಿಸಿ';
  }

  @override
  String get recentRequests => 'ಇತ್ತೀಚಿನ ವಿನಂತಿಗಳು';

  @override
  String get recentlyAdded => 'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String get trending => 'ಟ್ರೆಂಡಿಂಗ್';

  @override
  String get popularMovies => 'ಜನಪ್ರಿಯ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get movieGenres => 'ಚಲನಚಿತ್ರ ಪ್ರಕಾರಗಳು';

  @override
  String get upcomingMovies => 'ಮುಂಬರುವ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get studios => 'ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get popularSeries => 'ಜನಪ್ರಿಯ ಸರಣಿ';

  @override
  String get seriesGenres => 'ಸರಣಿ ಪ್ರಕಾರಗಳು';

  @override
  String get upcomingSeries => 'ಮುಂಬರುವ ಸರಣಿ';

  @override
  String get networks => 'ಜಾಲಗಳು';

  @override
  String get tags => 'ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get genresAndTags => 'ಪ್ರಕಾರಗಳು ಮತ್ತು ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get seerrDiscoveryRows => 'Seerr ಡಿಸ್ಕವರಿ ಸಾಲುಗಳು';

  @override
  String get seerrDiscoverSliders => 'Seerr ಡಿಸ್ಕವರ್ ಸ್ಲೈಡರ್‌ಗಳು';

  @override
  String get yourWatchlist => 'ನಿಮ್ಮ ವೀಕ್ಷಣಾ ಪಟ್ಟಿ';

  @override
  String get resetRowsToDefaults => 'ಸಾಲುಗಳನ್ನು ಡೀಫಾಲ್ಟ್‌ಗೆ ಮರುಹೊಂದಿಸಿ';

  @override
  String get enableSeerr => 'Seerr ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get showSeerrInNavigation =>
      'ನ್ಯಾವಿಗೇಶನ್‌ನಲ್ಲಿ Seerr ತೋರಿಸಿ (ಸರ್ವರ್ ಪ್ಲಗಿನ್ ಅಗತ್ಯವಿದೆ)';

  @override
  String get seerrUnavailable =>
      'ಸರ್ವರ್ ಪ್ಲಗಿನ್‌ನ Seerr ಬೆಂಬಲ ನಿಷ್ಕ್ರಿಯಗೊಂಡಿರುವುದರಿಂದ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get nsfwFilter => 'NSFW ಫಿಲ್ಟರ್';

  @override
  String get hideAdultContent => 'ಫಲಿತಾಂಶಗಳಲ್ಲಿ ವಯಸ್ಕ ವಿಷಯವನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get showMissingCollectionItems => 'ಸಂಗ್ರಹದಲ್ಲಿಲ್ಲದ ಐಟಂಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get showMissingCollectionItemsDesc =>
      'ಸಂಗ್ರಹ ಪುಟಗಳಲ್ಲಿ ಲಭ್ಯವಿಲ್ಲದ ಐಟಂಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get showSeerrAvailabilityBadges =>
      'Seerr ಲಭ್ಯತೆ ಬ್ಯಾಡ್ಜ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'ಆ್ಯಪ್‌ನಾದ್ಯಂತ ಪೋಸ್ಟರ್‌ಗಳು ಮತ್ತು ಸೀಸನ್‌ಗಳಲ್ಲಿ Seerr ಸ್ಥಿತಿಯನ್ನು ತೋರಿಸಿ';

  @override
  String get seerrBadgeStyle => 'ಬ್ಯಾಡ್ಜ್ ಶೈಲಿ';

  @override
  String get seerrBadgeStyleDescription =>
      'ಬ್ಯಾಡ್ಜ್‌ನಲ್ಲಿ Seerr ನ ಚುಕ್ಕೆ ಮೂಲೆಯಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ. ಬ್ಯಾನರ್‌ನಲ್ಲಿ ಸ್ಥಿತಿಯು ಪೋಸ್ಟರ್‌ನ ಮೇಲ್ಭಾಗದಲ್ಲಿ ಅಡ್ಡಲಾಗಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get seerrBadgeStyleBadge => 'ಬ್ಯಾಡ್ಜ್';

  @override
  String get seerrNotificationsSection => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get seerrNotifyNewRequestsTitle => 'ಹೊಸ ವಿನಂತಿ ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'ಯಾರಾದರೂ ವಿನಂತಿ ಸಲ್ಲಿಸಿದಾಗ ನನಗೆ ತಿಳಿಸಿ';

  @override
  String get seerrNotifyLibraryAddedTitle => 'ವಿನಂತಿ ನವೀಕರಣಗಳು';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'ಅನುಮೋದಿಸಲಾಗಿದೆ, ತಿರಸ್ಕರಿಸಲಾಗಿದೆ ಮತ್ತು ನಿಮ್ಮ ಲೈಬ್ರರಿಗೆ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String get seerrNotifyIssuesTitle => 'ಸಮಸ್ಯೆ ನವೀಕರಣಗಳು';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'ಹೊಸ ಸಮಸ್ಯೆಗಳು, ಪ್ರತ್ಯುತ್ತರಗಳು ಮತ್ತು ಪರಿಹಾರಗಳು';

  @override
  String get seerrNotifyNewMediaTitle => 'ಹೊಸ ಮೀಡಿಯಾ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'ಸರ್ವರ್ ಲೈಬ್ರರಿಗೆ ಸೇರಿಸಲಾದ ಯಾವುದೇ ಹೊಸ ಮೀಡಿಯಾ';

  @override
  String get seerrTestNotification => 'ಪರೀಕ್ಷಾ ಅಧಿಸೂಚನೆ ಕಳುಹಿಸಿ';

  @override
  String get seerrTestNotificationDesc =>
      'ಆಪ್‌ನೊಳಗಿನ ಮತ್ತು ಹಿನ್ನೆಲೆ ಪುಶ್ ವಿತರಣೆಯನ್ನು ಪರಿಶೀಲಿಸಿ';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ಸಾಧನಗಳಿಗೆ',
      one: '1 ಸಾಧನಕ್ಕೆ',
    );
    return '$_temp0 ಕಳುಹಿಸಲಾಗಿದೆ.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'ಆ್ಯಪ್‌ನೊಳಗಿನ ಅಧಿಸೂಚನೆ ಕಳುಹಿಸಲಾಗಿದೆ. ಸರ್ವರ್ ಪುಶ್ ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿಲ್ಲ.';

  @override
  String get seerrTestNotificationFailed =>
      'ಪರೀಕ್ಷಾ ಅಧಿಸೂಚನೆ ಕಳುಹಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get seerrPushServerStatus => 'ಸರ್ವರ್ ಪುಶ್';

  @override
  String get seerrPushDeviceStatus => 'ಸಾಧನದ ಪುಶ್';

  @override
  String get seerrPushDeviceRegistered => 'ನೋಂದಾಯಿಸಲಾಗಿದೆ';

  @override
  String get seerrPushDeviceNotRegistered => 'ನೋಂದಾಯಿಸಲಾಗಿಲ್ಲ';

  @override
  String get notificationsTitle => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get notificationsSettingsSubtitle =>
      'ನಿಮ್ಮ ಸರ್ವರ್‌ನ ಎಚ್ಚರಿಕೆಗಳು, ಶಾಂತ ಸಮಯ ಮತ್ತು ಇತಿಹಾಸ';

  @override
  String get notificationsSeerrLink =>
      'ನಿಮಗೆ ಯಾವ ವಿನಂತಿ, ಸಮಸ್ಯೆ ಮತ್ತು ಲೈಬ್ರರಿ ಎಚ್ಚರಿಕೆಗಳು ಬರಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get notificationsLibrarySection => 'ಲೈಬ್ರರಿ';

  @override
  String get notificationsNewEpisodes => 'ಹೊಸ ಸಂಚಿಕೆಗಳು';

  @override
  String get notificationsNewEpisodesDescription =>
      'ಚಲನಚಿತ್ರಗಳಿಗಾಗಿ ಯಾವಾಗಲೂ ಅಧಿಸೂಚನೆ ಬರುತ್ತದೆ. ನೀವು ಮೆಚ್ಚಿನವುಗಳಿಗೆ ಸೇರಿಸಿದ ಅಥವಾ ನೋಡಲು ಪ್ರಾರಂಭಿಸಿದ ಸರಣಿಗಳೇ ನೀವು ನೋಡುವ ಸರಣಿಗಳು.';

  @override
  String get notificationsNewEpisodesAll => 'ಎಲ್ಲಾ ಸರಣಿಗಳು';

  @override
  String get notificationsNewEpisodesWatching => 'ನಾನು ನೋಡುವ ಸರಣಿಗಳು ಮಾತ್ರ';

  @override
  String get notificationsRecordings => 'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get notificationsRecordingsSubtitle =>
      'ನೀವು ನಿಗದಿಪಡಿಸಿದ ರೆಕಾರ್ಡಿಂಗ್ ಪೂರ್ಣಗೊಂಡಾಗ ಅಥವಾ ವಿಫಲವಾದಾಗ';

  @override
  String get notificationsOtherSection => 'ಇತರೆ';

  @override
  String get quietHours => 'ಶಾಂತ ಸಮಯ';

  @override
  String get quietHoursSubtitle =>
      'ಫೋನ್ ಅಧಿಸೂಚನೆಗಳನ್ನು ತಡೆಹಿಡಿದು, ಅವಧಿ ಮುಗಿದಾಗ ಒಂದೇ ಸಾರಾಂಶವನ್ನು ಕಳುಹಿಸಿ';

  @override
  String get quietHoursStart => 'ಪ್ರಾರಂಭ';

  @override
  String get quietHoursEnd => 'ಮುಕ್ತಾಯ';

  @override
  String get notificationHistory => 'ಅಧಿಸೂಚನೆ ಇತಿಹಾಸ';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ಓದದ ಅಧಿಸೂಚನೆಗಳು',
      one: '1 ಓದದ ಅಧಿಸೂಚನೆ',
      zero: 'ಓದದವು ಯಾವುದೂ ಇಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'ಇನ್ನೂ ಯಾವುದೇ ಅಧಿಸೂಚನೆಗಳಿಲ್ಲ';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ಸಾಧನಗಳಿಗೆ',
      one: '1 ಸಾಧನಕ್ಕೆ',
    );
    return '$_temp0 ಕಳುಹಿಸಲಾಗಿದೆ.';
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
          '$countString ಸಾಧನಗಳು ಇನ್ನು ನೋಂದಾಯಿತವಾಗಿಲ್ಲ, ಅವುಗಳನ್ನು ತೆಗೆದುಹಾಕಲಾಗಿದೆ.',
      one: '1 ಸಾಧನ ಇನ್ನು ನೋಂದಾಯಿತವಾಗಿಲ್ಲ, ಅದನ್ನು ತೆಗೆದುಹಾಕಲಾಗಿದೆ.',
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
      other: '$countString ಸಾಧನಗಳನ್ನು ತಲುಪಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.',
      one: '1 ಸಾಧನವನ್ನು ತಲುಪಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'ಆ್ಯಪ್‌ನೊಳಗಿನ ಅಧಿಸೂಚನೆ ಕಳುಹಿಸಲಾಗಿದೆ. ಪುಶ್‌ಗಾಗಿ ಯಾವುದೇ ಸಾಧನಗಳು ನೋಂದಣಿಯಾಗಿಲ್ಲ.';

  @override
  String get notificationChannelGeneral => 'ಸಾಮಾನ್ಯ';

  @override
  String get notificationChannelRequests => 'ಹೊಸ ವಿನಂತಿಗಳು';

  @override
  String get notificationChannelRequestUpdates => 'ವಿನಂತಿ ಅಪ್‌ಡೇಟ್‌ಗಳು';

  @override
  String get notificationChannelIssues => 'ಸಮಸ್ಯೆಗಳು';

  @override
  String get notificationChannelNewMedia => 'ಹೊಸ ಮೀಡಿಯಾ';

  @override
  String get notificationChannelReminders => 'ಜ್ಞಾಪನೆಗಳು';

  @override
  String get notificationChannelMessages => 'ಸರ್ವರ್ ಸಂದೇಶಗಳು';

  @override
  String get notificationChannelWatchParty => 'ವಾಚ್ ಪಾರ್ಟಿಗಳು';

  @override
  String get notificationChannelRecordings => 'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String loggedInAs(String username) {
    return 'ಇವರಾಗಿ ಲಾಗಿನ್ ಆಗಿದ್ದೀರಿ: $username';
  }

  @override
  String get discoverRows => 'Seerr ಡಿಸ್ಕವರಿ ಪುಟ';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr ಮುಖಪುಟದಲ್ಲಿ ನೋಡಲು ಸಾಲುಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ. ಮರುಕ್ರಮಗೊಳಿಸಲು ಎಳೆಯಿರಿ. ಕಸ್ಟಮ್ ಕ್ರಮವು Moonbase ನೊಂದಿಗೆ ಸಿಂಕ್ ಆಗುತ್ತದೆ.';

  @override
  String get discoverRowsDescription =>
      'Seerr ಮುಖಪುಟದಲ್ಲಿ ನೋಡಲು ಸಾಲುಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ. ಮರುಕ್ರಮಗೊಳಿಸಲು ಎಳೆಯಿರಿ. ಕಸ್ಟಮ್ ಕ್ರಮವು Moonbase ನೊಂದಿಗೆ ಸಿಂಕ್ ಆಗುತ್ತದೆ.';

  @override
  String get enabled => 'ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get hidden => 'ಮರೆಮಾಡಲಾಗಿದೆ';

  @override
  String get aboutTitle => 'ಬಗ್ಗೆ';

  @override
  String versionValue(String version) {
    return 'ಆವೃತ್ತಿ $version';
  }

  @override
  String get openSourceLicenses => 'ಮುಕ್ತ ಮೂಲ ಪರವಾನಗಿಗಳು';

  @override
  String get sourceCode => 'ಮೂಲ ಕೋಡ್';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'ಇದೀಗ ನವೀಕರಣಗಳಿಗಾಗಿ ಪರಿಶೀಲಿಸಿ';

  @override
  String get checksLatestDesktopRelease =>
      'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ಗಾಗಿ ಇತ್ತೀಚಿನ ಡೆಸ್ಕ್‌ಟಾಪ್ ಬಿಡುಗಡೆಯನ್ನು ಪರಿಶೀಲಿಸುತ್ತದೆ';

  @override
  String get youAreUpToDate => 'ನೀವು ನವೀಕೃತವಾಗಿರುವಿರಿ.';

  @override
  String get couldNotCheckForUpdates => 'ಇದೀಗ ನವೀಕರಣಗಳಿಗಾಗಿ ಪರಿಶೀಲಿಸಲಾಗಲಿಲ್ಲ.';

  @override
  String get noCompatibleUpdate =>
      'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ಗಾಗಿ ಯಾವುದೇ ಹೊಂದಾಣಿಕೆಯ ಅಪ್‌ಡೇಟ್ ಪ್ಯಾಕೇಜ್ ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get updateChecksNotSupported =>
      'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ ನವೀಕರಣ ಪರಿಶೀಲನೆಗಳನ್ನು ಬೆಂಬಲಿಸುವುದಿಲ್ಲ.';

  @override
  String get updateNotificationsDisabled =>
      'ನವೀಕರಣ ಅಧಿಸೂಚನೆಗಳನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ.';

  @override
  String get pleaseWaitBeforeChecking =>
      'ಮತ್ತೊಮ್ಮೆ ಪರಿಶೀಲಿಸುವ ಮೊದಲು ದಯವಿಟ್ಟು ನಿರೀಕ್ಷಿಸಿ.';

  @override
  String get latestUpdateAlreadyShown =>
      'ಇತ್ತೀಚಿನ ನವೀಕರಣವನ್ನು ಈಗಾಗಲೇ ತೋರಿಸಲಾಗಿದೆ.';

  @override
  String get updateAvailable => 'ನವೀಕರಣ ಲಭ್ಯವಿದೆ.';

  @override
  String updateAvailableVersion(String version) {
    return 'ನವೀಕರಣ ಲಭ್ಯವಿದೆ: v$version';
  }

  @override
  String get updateNotifications => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ನವೀಕರಿಸಿ';

  @override
  String get showWhenUpdatesAvailable => 'ನವೀಕರಣಗಳು ಲಭ್ಯವಿದ್ದಾಗ ತೋರಿಸಿ';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version ಲಭ್ಯವಿದೆ';
  }

  @override
  String get readReleaseNotes => 'ಬಿಡುಗಡೆ ಟಿಪ್ಪಣಿಗಳನ್ನು ಓದಿ';

  @override
  String get downloadingUpdate => 'ನವೀಕರಣವನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get updateDownloadFailed =>
      'ಅಪ್‌ಡೇಟ್ ಡೌನ್‌ಲೋಡ್ ವಿಫಲವಾಗಿದೆ. ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get openReleasesPage => 'ಬಿಡುಗಡೆಯ ಪುಟವನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get navigation => 'ನ್ಯಾವಿಗೇಷನ್';

  @override
  String get watchedIndicatorsBackdrops =>
      'ಸೂಚಕಗಳು, ಹಿನ್ನೆಲೆಗಳನ್ನು ವೀಕ್ಷಿಸಲಾಗಿದೆ';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'ಫೋಕಸ್ ಬಣ್ಣ, ವೀಕ್ಷಿಸಿದ ಸೂಚಕಗಳು, ಬ್ಯಾಕ್‌ಡ್ರಾಪ್‌ಗಳು';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar ಶೈಲಿ, ಟೂಲ್‌ಬಾರ್ ಬಟನ್‌ಗಳು, ನೋಟ';

  @override
  String get featuredContentAppearance => 'ವೈಶಿಷ್ಟ್ಯಗೊಳಿಸಿದ ವಿಷಯ, ನೋಟ';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'ಚಿತ್ರ ಕ್ಯಾಶ್ ಮಿತಿ';

  @override
  String get clearImageCache => 'ಚಿತ್ರ ಕ್ಯಾಶ್ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get imageCacheCleared => 'ಚಿತ್ರ ಕ್ಯಾಶ್ ತೆರವುಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get clear => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get browse => 'ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get noResults => 'ಯಾವುದೇ ಫಲಿತಾಂಶಗಳಿಲ್ಲ';

  @override
  String get seerrAvailableStatus => 'ಲಭ್ಯವಿದೆ';

  @override
  String get seerrRequestedStatus => 'ಕೋರಲಾಗಿದೆ';

  @override
  String get seerrDownloading => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ · $done / $total';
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
    return 'ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ಆಮದು ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String get seerrWaitingForImport =>
      'ಡೌನ್‌ಲೋಡ್ ಆಗಿದೆ, ಇಂಪೋರ್ಟ್‌ಗಾಗಿ ಕಾಯುತ್ತಿದೆ';

  @override
  String get seerrDownloadStalled => 'ಸ್ಥಗಿತಗೊಂಡಿದೆ';

  @override
  String get seerrDownloadFailed => 'ಡೌನ್‌ಲೋಡ್ ವಿಫಲವಾಗಿದೆ';

  @override
  String get seerrImportBlocked => 'ಇಂಪೋರ್ಟ್ ನಿರ್ಬಂಧಿಸಲಾಗಿದೆ';

  @override
  String get seerrNotFoundYet => 'ಇನ್ನೂ ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get seerrSearchingIndexers => 'ಇಂಡೆಕ್ಸರ್‌ಗಳನ್ನು ಹುಡುಕಲಾಗುತ್ತಿದೆ';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'ಇನ್ನೂ ಕಂಡುಬಂದಿಲ್ಲ · ಹುಡುಕಿದ್ದು $when';
  }

  @override
  String get seerrNotAvailableYet => 'ಇನ್ನೂ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String seerrAvailableOn(String date) {
    return '$date ರಂದು ಲಭ್ಯ';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'ಮುಂದಿನ ಸಂಚಿಕೆ $date';
  }

  @override
  String get seerrGetDifferentRelease => 'ಬೇರೆ ರಿಲೀಸ್ ಪಡೆಯಿರಿ';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service ಡೌನ್‌ಲೋಡ್ ಕ್ಲೈಂಟ್‌ನಿಂದ $release ಅನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ, ಮತ್ತೆ ತೆಗೆದುಕೊಳ್ಳದಂತೆ ನಿರ್ಬಂಧಿಸುತ್ತದೆ ಮತ್ತು ಬೇರೆ ರಿಲೀಸ್ ಹುಡುಕುತ್ತದೆ.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'ತೆಗೆದುಹಾಕಲಾಗಿದೆ. $service ಬೇರೆ ರಿಲೀಸ್ ಹುಡುಕುತ್ತಿದೆ.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'ಡೌನ್‌ಲೋಡ್ ತೆಗೆದುಹಾಕಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String itemsCount(int count) {
    return '$count ಐಟಂಗಳು';
  }

  @override
  String get seerrSettings => 'Seerr ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get requestMore => 'ಇನ್ನಷ್ಟು ವಿನಂತಿಸಿ';

  @override
  String get requestMore4k => '4K ನಲ್ಲಿ ಇನ್ನಷ್ಟು ವಿನಂತಿಸಿ';

  @override
  String get request => 'ವಿನಂತಿ';

  @override
  String get request4k => '4K ವಿನಂತಿಸಿ';

  @override
  String get requested4k => '4K ವಿನಂತಿಸಲಾಗಿದೆ';

  @override
  String get cancelRequest => 'ವಿನಂತಿಯನ್ನು ರದ್ದುಮಾಡಿ';

  @override
  String get cancelRequest4k => '4K ವಿನಂತಿಯನ್ನು ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get playInMoonfin => 'Moonfin ನಲ್ಲಿ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get requestedByLabel => 'ವಿನಂತಿಸಿದವರು';

  @override
  String requestedByName(String name) {
    return '$name ವಿನಂತಿಸಿದ್ದಾರೆ';
  }

  @override
  String get manageRequests => 'ವಿನಂತಿಗಳನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String get watchlist => 'ವೀಕ್ಷಣಾ ಪಟ್ಟಿ';

  @override
  String get onWatchlist => 'ವೀಕ್ಷಣಾ ಪಟ್ಟಿಯಲ್ಲಿದೆ';

  @override
  String get approve => 'ಅನುಮೋದಿಸಿ';

  @override
  String get declineAction => 'ನಿರಾಕರಿಸು';

  @override
  String get similar => 'ಇದೇ';

  @override
  String get recommendations => 'ಶಿಫಾರಸುಗಳು';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" ಗಾಗಿ ವಿನಂತಿಯನ್ನು ರದ್ದುಮಾಡುವುದೇ?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" ಗಾಗಿ $count ವಿನಂತಿಗಳನ್ನು ರದ್ದುಮಾಡುವುದೇ?';
  }

  @override
  String get keep => 'ಇರಿಸಿಕೊಳ್ಳಿ';

  @override
  String get removeRequest => 'ವಿನಂತಿ ತೆಗೆದುಹಾಕಿ';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\" ಗಾಗಿ ನಿಮ್ಮ ವಿಫಲವಾದ ವಿನಂತಿಯನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ. ನೀವು ನಂತರ ಅದನ್ನು ಮತ್ತೆ ವಿನಂತಿಸಬಹುದು.';
  }

  @override
  String get removeFailedRequestRefused =>
      'ವಿನಂತಿಯನ್ನು ತೆಗೆದುಹಾಕಲಾಗಿಲ್ಲ. ಅದನ್ನು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಲಾಗಿದೆ, ಅಥವಾ ಅದರ ಒಂದು ಭಾಗ ಬಂದಿದೆ.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name ಅವರ \"$title\" ಗಾಗಿ ವಿಫಲವಾದ ವಿನಂತಿಯನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ. ಅವರು ನಂತರ ಅದನ್ನು ಮತ್ತೆ ವಿನಂತಿಸಬಹುದು.';
  }

  @override
  String get removeFailedRequestError =>
      'ವಿನಂತಿಯನ್ನು ತೆಗೆದುಹಾಕಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get itemNotFoundInLibrary =>
      'ನಿಮ್ಮ Moonfin ಲೈಬ್ರರಿಯಲ್ಲಿ ಐಟಂ ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get errorSearchingLibrary => 'ಲೈಬ್ರರಿಯನ್ನು ಹುಡುಕುವಲ್ಲಿ ದೋಷ';

  @override
  String budgetAmount(String amount) {
    return 'ಬಜೆಟ್: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'ಆದಾಯ: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type ವಿನಂತಿಸಿ';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type ವಿನಂತಿಸಿ';
  }

  @override
  String get submitRequest => 'ವಿನಂತಿಯನ್ನು ಸಲ್ಲಿಸಿ';

  @override
  String get allSeasons => 'ಎಲ್ಲಾ ಋತುಗಳು';

  @override
  String get seerrSeriesContinuing =>
      'ಸರಣಿ ಮುಂದುವರಿಯುತ್ತಿದೆ · ಮುಂದಿನ ಸೀಸನ್‌ಗಳಿಗೆ ವಿನಂತಿಸಬಹುದು';

  @override
  String get seerrSeriesMatchDescription =>
      'ಈ ಸರಣಿಯನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಹೊಂದಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಕೆಳಗೆ ಸರಿಯಾದುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get seerrSeriesNoMatch =>
      'ಈ ಸರಣಿಗೆ ಯಾವುದೇ ಹೊಂದಾಣಿಕೆ ಸಿಗಲಿಲ್ಲ, ಆದ್ದರಿಂದ ಇದನ್ನು ವಿನಂತಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get seerrSeriesMatchFailed =>
      'ಈ ಸರಣಿಗೆ Sonarr ನಲ್ಲಿ ಹೊಂದಾಣಿಕೆ ಸಿಗಲಿಲ್ಲ, ಅಥವಾ Sonarr ಅನ್ನು ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ Seerr ನಲ್ಲಿ ಸರಣಿಯನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get advancedOptions => 'ಸುಧಾರಿತ ಆಯ್ಕೆಗಳು';

  @override
  String get noServiceServersConfigured =>
      'ಯಾವುದೇ ಸೇವಾ ಸರ್ವರ್‌ಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get server => 'ಸರ್ವರ್';

  @override
  String get qualityProfile => 'ಗುಣಮಟ್ಟದ ಪ್ರೊಫೈಲ್';

  @override
  String get rootFolder => 'ರೂಟ್ ಫೋಲ್ಡರ್';

  @override
  String get showMore => 'ಇನ್ನಷ್ಟು ತೋರಿಸು';

  @override
  String get appearances => 'ಕಾಣಿಸಿಕೊಂಡ ಕೃತಿಗಳು';

  @override
  String get crewSection => 'ಸಿಬ್ಬಂದಿ';

  @override
  String get noRequests => 'ಯಾವುದೇ ವಿನಂತಿಗಳಿಲ್ಲ';

  @override
  String get pendingStatus => 'ಬಾಕಿಯಿದೆ';

  @override
  String get declinedStatus => 'ನಿರಾಕರಿಸಲಾಗಿದೆ';

  @override
  String get partiallyAvailable => 'ಭಾಗಶಃ ಲಭ್ಯವಿದೆ';

  @override
  String get downloadingStatus => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String get approvedStatus => 'ಅನುಮೋದಿಸಲಾಗಿದೆ';

  @override
  String get notRequestedStatus => 'ವಿನಂತಿಸಲಾಗಿಲ್ಲ';

  @override
  String get blocklistedStatus => 'ನಿರ್ಬಂಧಿಸಲಾಗಿದೆ';

  @override
  String get deletedStatus => 'ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get failedStatus => 'ವಿಫಲವಾಗಿದೆ';

  @override
  String get processingStatus => 'ಪ್ರಕ್ರಿಯೆಗೊಳ್ಳುತ್ತಿದೆ';

  @override
  String modifiedByName(String name) {
    return '$name ಮಾರ್ಪಡಿಸಿದ್ದಾರೆ';
  }

  @override
  String get completedStatus => 'ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get requestErrorDuplicate => 'ಈ ಶೀರ್ಷಿಕೆಯನ್ನು ಈಗಾಗಲೇ ವಿನಂತಿಸಲಾಗಿದೆ';

  @override
  String get requestErrorQuota => 'ವಿನಂತಿ ಮಿತಿ ತಲುಪಿದೆ';

  @override
  String get requestErrorBlocklisted => 'ಈ ಶೀರ್ಷಿಕೆ ನಿರ್ಬಂಧಿತ ಪಟ್ಟಿಯಲ್ಲಿದೆ';

  @override
  String get requestErrorNoSeasons => 'ವಿನಂತಿಸಲು ಯಾವುದೇ ಸೀಸನ್‌ಗಳು ಉಳಿದಿಲ್ಲ';

  @override
  String get requestErrorPermission => 'ಈ ವಿನಂತಿಯನ್ನು ಮಾಡಲು ನಿಮಗೆ ಅನುಮತಿ ಇಲ್ಲ';

  @override
  String get seerrRequestsTitle => 'ವಿನಂತಿಗಳು';

  @override
  String get seerrIssuesTitle => 'ಸಮಸ್ಯೆಗಳು';

  @override
  String get sortNewest => 'ಹೊಸದು';

  @override
  String get sortLastModified => 'ಕೊನೆಯದಾಗಿ ಮಾರ್ಪಡಿಸಿದ್ದು';

  @override
  String get noIssues => 'ಯಾವುದೇ ಸಮಸ್ಯೆಗಳಿಲ್ಲ';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit ಚಲನಚಿತ್ರ ವಿನಂತಿಗಳಲ್ಲಿ $remaining ಬಾಕಿ ಉಳಿದಿವೆ';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit ಸೀಸನ್ ವಿನಂತಿಗಳಲ್ಲಿ $remaining ಬಾಕಿ ಉಳಿದಿವೆ';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name ನ ಭಾಗ';
  }

  @override
  String get viewCollection => 'ಸಂಗ್ರಹಣೆಯನ್ನು ವೀಕ್ಷಿಸಿ';

  @override
  String get requestCollection => 'ಸಂಗ್ರಹಣೆಯನ್ನು ವಿನಂತಿಸಿ';

  @override
  String requestMoviesCount(int count) {
    return '$count ಚಲನಚಿತ್ರಗಳನ್ನು ವಿನಂತಿಸಿ';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total ರಲ್ಲಿ $current ವಿನಂತಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count ಚಲನಚಿತ್ರಗಳನ್ನು ವಿನಂತಿಸಲಾಗಿದೆ';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total ಚಲನಚಿತ್ರಗಳಲ್ಲಿ $ok ಅನ್ನು ವಿನಂತಿಸಲಾಗಿದೆ';
  }

  @override
  String get reportIssue => 'ಸಮಸ್ಯೆಯನ್ನು ವರದಿ ಮಾಡಿ';

  @override
  String get issueTypeVideo => 'ವಿಡಿಯೋ';

  @override
  String get issueTypeAudio => 'ಆಡಿಯೋ';

  @override
  String get issueTypeMetadata => 'ವಿವರಗಳು ಅಥವಾ ಚಿತ್ರಗಳು';

  @override
  String get issueTypeVersion => 'ತಪ್ಪಾದ ಆವೃತ್ತಿ ಅಥವಾ ಎಡಿಷನ್';

  @override
  String get issueDetailsOptional => 'ವಿವರಗಳು (ಐಚ್ಛಿಕ)';

  @override
  String get issueDetailsRequiredHint =>
      '\'ಇತರೆ\' ಅಡಿಯಲ್ಲಿ ವರದಿ ಮಾಡಲು ಸಮಸ್ಯೆಯನ್ನು ವಿವರಿಸಿ.';

  @override
  String issueDetailsTooLong(int max) {
    return '$max ಅಥವಾ ಅದಕ್ಕಿಂತ ಕಡಿಮೆ ಅಕ್ಷರಗಳನ್ನು ಬಳಸಿ.';
  }

  @override
  String get issueReportPrivate =>
      'ನಿಮ್ಮ ವರದಿಯನ್ನು ನೀವು ಮತ್ತು ನಿರ್ವಾಹಕರು ಮಾತ್ರ ನೋಡಬಹುದು.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo ದಲ್ಲಿ ನಿಮ್ಮ ವರದಿಯನ್ನು ನೀವು ಮತ್ತು ನಿರ್ವಾಹಕರು ಮಾತ್ರ ನೋಡಬಹುದು. ಇದನ್ನು ನಿಮ್ಮ ಹೆಸರಿನೊಂದಿಗೆ ನಿರ್ವಾಹಕರು ಬಳಸುವ ಸಮಸ್ಯೆ ಟ್ರ್ಯಾಕರ್‌ಗೂ ಕಳುಹಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get issueReported => 'ಸಮಸ್ಯೆಯನ್ನು ವರದಿ ಮಾಡಲಾಗಿದೆ';

  @override
  String get issueStatusDismissed => 'ವಜಾಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವರದಿಗಳು',
      one: '1 ವರದಿ',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name ಮತ್ತು ಇನ್ನೂ $count ಜನ ವರದಿ ಮಾಡಿದ್ದಾರೆ';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'ಕಾಮೆಂಟ್‌ಗಳು ನಿಮ್ಮ ಸರ್ವರ್ ನಿರ್ವಾಹಕರು ಬಳಸುವ ಸಮಸ್ಯೆ ಟ್ರ್ಯಾಕರ್‌ಗೂ ಹೋಗುತ್ತವೆ.';

  @override
  String get withdrawIssueAction => 'ಸಮಸ್ಯೆಯನ್ನು ಹಿಂಪಡೆಯಿರಿ';

  @override
  String get withdrawIssueConfirm =>
      'ಈ ಸಮಸ್ಯೆಯನ್ನು ಹಿಂಪಡೆಯುವುದೇ? ನಿಮ್ಮ ವರದಿ ಮತ್ತು ಕಾಮೆಂಟ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get deleteSiloIssueConfirm =>
      'ಈ ಸಮಸ್ಯೆಯನ್ನು ಅಳಿಸುವುದೇ? ಇದರ ವರದಿಗಳು ಮತ್ತು ಟೈಮ್‌ಲೈನ್ ಅನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ. ಇಶ್ಯೂ ಟ್ರ್ಯಾಕರ್‌ನಲ್ಲಿರುವ ಯಾವುದೇ ಪ್ರತಿ ಹಾಗೆಯೇ ಇರುತ್ತದೆ.';

  @override
  String get issueReportDisabled =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಸಮಸ್ಯೆ ವರದಿಗಳನ್ನು ಆಫ್ ಮಾಡಲಾಗಿದೆ.';

  @override
  String get issueReportUnavailable =>
      'ಈ ಶೀರ್ಷಿಕೆ ನಿಮಗೆ ಇನ್ನು ಮುಂದೆ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get issueReportQuota =>
      'ನಿಮ್ಮಲ್ಲಿ ಹಲವು ತೆರೆದ ಸಮಸ್ಯೆಗಳಿವೆ. ಕೆಲವು ಬಗೆಹರಿದ ನಂತರ ನೀವು ಇನ್ನಷ್ಟು ವರದಿ ಮಾಡಬಹುದು.';

  @override
  String get issueReportLater =>
      'ನೀವು ಈಗ ಇನ್ನಷ್ಟು ಸಮಸ್ಯೆಗಳನ್ನು ವರದಿ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ. ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get issueReportFailed =>
      'ಈ ಸಮಸ್ಯೆಯನ್ನು ವರದಿ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get issueActionFailed =>
      'ಈ ಸಮಸ್ಯೆಯನ್ನು ಅಪ್‌ಡೇಟ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get whatsWrong => 'ಏನು ತಪ್ಪಾಗಿದೆ?';

  @override
  String get allEpisodes => 'ಎಲ್ಲಾ ಸಂಚಿಕೆಗಳು';

  @override
  String get episode => 'ಸಂಚಿಕೆ';

  @override
  String get openStatus => 'ತೆರೆದಿದೆ';

  @override
  String get resolvedStatus => 'ಪರಿಹರಿಸಲಾಗಿದೆ';

  @override
  String get resolveAction => 'ಪರಿಹರಿಸಿ';

  @override
  String get reopenAction => 'ಮತ್ತೆ ತೆರೆಯಿರಿ';

  @override
  String reportedByName(String name) {
    return '$name ವರದಿ ಮಾಡಿದ್ದಾರೆ';
  }

  @override
  String commentsCount(int count) {
    return '$count ಕಾಮೆಂಟ್‌ಗಳು';
  }

  @override
  String get addComment => 'ಕಾಮೆಂಟ್ ಸೇರಿಸಿ';

  @override
  String get deleteIssueConfirm => 'ಈ ಸಮಸ್ಯೆಯನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String get submitReport => 'ವರದಿಯನ್ನು ಸಲ್ಲಿಸಿ';

  @override
  String get tmdbScore => 'TMDB ಸ್ಕೋರ್';

  @override
  String get releaseDateLabel => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ';

  @override
  String get firstAirDateLabel => 'ಮೊದಲ ಪ್ರಸಾರ ದಿನಾಂಕ';

  @override
  String get revenueLabel => 'ಆದಾಯ';

  @override
  String get runtimeLabel => 'ಚಾಲನಾಸಮಯ';

  @override
  String get budgetLabel => 'ಬಜೆಟ್';

  @override
  String get originalLanguageLabel => 'ಮೂಲ ಭಾಷೆ';

  @override
  String get seasonsLabel => 'ಸೀಸನ್‌ಗಳು';

  @override
  String get episodesLabel => 'ಸಂಚಿಕೆಗಳು';

  @override
  String get access => 'ಪ್ರವೇಶ';

  @override
  String get add => 'ಸೇರಿಸಿ';

  @override
  String get address => 'ವಿಳಾಸ';

  @override
  String get analytics => 'ಅನಾಲಿಟಿಕ್ಸ್';

  @override
  String get catalog => 'ಕ್ಯಾಟಲಾಗ್';

  @override
  String get content => 'ವಿಷಯ';

  @override
  String get copy => 'ನಕಲು ಮಾಡಿ';

  @override
  String get create => 'ರಚಿಸಿ';

  @override
  String get disable => 'ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get done => 'ಮುಗಿದಿದೆ';

  @override
  String get edit => 'ಸಂಪಾದಿಸಿ';

  @override
  String get encoding => 'ಎನ್ಕೋಡಿಂಗ್';

  @override
  String get error => 'ದೋಷ';

  @override
  String get forward => 'ಮುಂದಕ್ಕೆ';

  @override
  String get general => 'ಸಾಮಾನ್ಯ';

  @override
  String get go => 'ಹೋಗು';

  @override
  String get install => 'ಸ್ಥಾಪಿಸಿ';

  @override
  String get installed => 'ಸ್ಥಾಪಿಸಲಾಗಿದೆ';

  @override
  String get interval => 'ಮಧ್ಯಂತರ';

  @override
  String get name => 'ಹೆಸರು';

  @override
  String get networking => 'ನೆಟ್ವರ್ಕಿಂಗ್';

  @override
  String get next => 'ಮುಂದೆ';

  @override
  String get path => 'ಮಾರ್ಗ';

  @override
  String get paused => 'ವಿರಾಮಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get permissions => 'ಅನುಮತಿಗಳು';

  @override
  String get processing => 'ಸಂಸ್ಕರಣೆ';

  @override
  String get profile => 'ಪ್ರೊಫೈಲ್';

  @override
  String get provider => 'ಒದಗಿಸುವವರು';

  @override
  String get refresh => 'ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get remote => 'ರಿಮೋಟ್';

  @override
  String get rename => 'ಮರುಹೆಸರಿಸು';

  @override
  String get revoke => 'ಹಿಂತೆಗೆದುಕೊಳ್ಳಿ';

  @override
  String get role => 'ಪಾತ್ರ';

  @override
  String get root => 'ರೂಟ್';

  @override
  String get run => 'ಓಡು';

  @override
  String get search => 'ಹುಡುಕಿ';

  @override
  String get select => 'ಆಯ್ಕೆ ಮಾಡಿ';

  @override
  String get send => 'ಕಳುಹಿಸು';

  @override
  String get sessions => 'ಸೆಷನ್ಸ್';

  @override
  String get set => 'ಹೊಂದಿಸಿ';

  @override
  String get status => 'ಸ್ಥಿತಿ';

  @override
  String get stop => 'ನಿಲ್ಲಿಸಿ';

  @override
  String get streaming => 'ಸ್ಟ್ರೀಮಿಂಗ್';

  @override
  String get time => 'ಸಮಯ';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'ಅನ್‌ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿ';

  @override
  String get up => 'ಮೇಲಕ್ಕೆ';

  @override
  String get update => 'ನವೀಕರಿಸಿ';

  @override
  String get upload => 'ಅಪ್ಲೋಡ್ ಮಾಡಿ';

  @override
  String get unmute => 'ಅನ್‌ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get mute => 'ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get branding => 'ಬ್ರ್ಯಾಂಡಿಂಗ್';

  @override
  String get adminDrawerDashboard => 'ಡ್ಯಾಶ್‌ಬೋರ್ಡ್';

  @override
  String get adminDrawerAnalytics => 'ಅನಾಲಿಟಿಕ್ಸ್';

  @override
  String get adminDrawerSettings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminDrawerBranding => 'ಬ್ರ್ಯಾಂಡಿಂಗ್';

  @override
  String get adminDrawerUsers => 'ಬಳಕೆದಾರರು';

  @override
  String get adminDrawerLibraries => 'ಲೈಬ್ರರಿಗಳು';

  @override
  String get adminDrawerDisplay => 'ಪ್ರದರ್ಶನ';

  @override
  String get adminDrawerMetadata => 'ಮೆಟಾಡೇಟಾ';

  @override
  String get adminDrawerNfo => 'NFO ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminDrawerTranscoding => 'ಟ್ರಾನ್ಸ್ಕೋಡಿಂಗ್';

  @override
  String get adminDrawerResume => 'ಮುಂದುವರಿಸಿ';

  @override
  String get adminDrawerStreaming => 'ಸ್ಟ್ರೀಮಿಂಗ್';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'ಸಾಧನಗಳು';

  @override
  String get adminDrawerActivity => 'ಚಟುವಟಿಕೆ';

  @override
  String get adminDrawerNetworking => 'ನೆಟ್ವರ್ಕಿಂಗ್';

  @override
  String get adminDrawerApiKeys => 'API ಕೀಗಳು';

  @override
  String get adminDrawerBackups => 'ಬ್ಯಾಕಪ್‌ಗಳು';

  @override
  String get adminDrawerLogs => 'ದಾಖಲೆಗಳು';

  @override
  String get adminDrawerScheduledTasks => 'ನಿಗದಿತ ಕಾರ್ಯಗಳು';

  @override
  String get adminDrawerPlugins => 'ಪ್ಲಗಿನ್‌ಗಳು';

  @override
  String get adminDrawerRepositories => 'ರೆಪೊಸಿಟರಿಗಳು';

  @override
  String get adminDrawerLiveTv => 'ಲೈವ್ ಟಿವಿ';

  @override
  String get adminExitTooltip => 'ನಿರ್ವಾಹಕರಿಂದ ನಿರ್ಗಮಿಸಿ';

  @override
  String get adminPremiereNoteLiveTv =>
      'ಲೈವ್ ಟಿವಿಗೆ Emby Premiere ಅಗತ್ಯವಿದೆ. ಅದು ಇಲ್ಲದೆ ಸರ್ವರ್ ಚಾನೆಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿಕೊಳ್ಳುವುದಿಲ್ಲ ಅಥವಾ ಏನನ್ನೂ ರೆಕಾರ್ಡ್ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get adminPremiereNoteBackups =>
      'ಪ್ರಾಯೋಗಿಕ ಅವಧಿ ಮುಗಿದ ನಂತರ Backup & Restore ಗೆ Emby Premiere ಅಗತ್ಯವಿದೆ.';

  @override
  String get adminGeneralRunAtStartup => 'ಪ್ರಾರಂಭದಲ್ಲಿ ಸರ್ವರ್ ಚಲಾಯಿಸಿ';

  @override
  String get adminGeneralLaunchWebApp =>
      'ಸರ್ವರ್ ಪ್ರಾರಂಭವಾದಾಗ ಬ್ರೌಸರ್‌ನಲ್ಲಿ ವೆಬ್ ಆಪ್ ತೆರೆಯಿರಿ';

  @override
  String get adminGeneralBannerText => 'ಮುಖಪುಟ ಬ್ಯಾನರ್ ಪಠ್ಯ';

  @override
  String get adminGeneralBannerTextHelp =>
      'ಪ್ರತಿಯೊಬ್ಬ ಬಳಕೆದಾರರಿಗೂ ಅವರ ಮುಖಪುಟದಲ್ಲಿ ತೋರಿಸಲಾಗುತ್ತದೆ';

  @override
  String get adminGeneralSectionMaintenance => 'ನಿರ್ವಹಣಾ ಮೋಡ್';

  @override
  String get adminGeneralMaintenanceMode =>
      'ಸರ್ವರ್ ಅನ್ನು ನಿರ್ವಹಣಾ ಮೋಡ್‌ನಲ್ಲಿ ಇರಿಸಿ';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'ಬಳಕೆದಾರರಿಗೆ ನಿರ್ವಹಣಾ ಸಂದೇಶ ಮಾತ್ರ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get adminGeneralMaintenanceMessage => 'ನಿರ್ವಹಣಾ ಸಂದೇಶ';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'ಪ್ರತಿಯೊಬ್ಬ ಬಳಕೆದಾರರ ಭಾಷೆಯಲ್ಲಿ ಸಾಮಾನ್ಯ ಸಂದೇಶ ಕಾಣಿಸಲು ಇದನ್ನು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get adminGeneralSectionUpdates => 'ಸ್ವಯಂಚಾಲಿತ ಅಪ್‌ಡೇಟ್‌ಗಳು';

  @override
  String get adminGeneralAutoUpdate =>
      'ಸರ್ವರ್ ಅನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ';

  @override
  String get adminGeneralAutoRestart =>
      'ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಅನ್ವಯಿಸಲು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಮರುಪ್ರಾರಂಭಿಸಿ';

  @override
  String get adminGeneralAutoRestartHelp =>
      'ಯಾವುದೇ ಬಳಕೆದಾರರು ಸಕ್ರಿಯವಾಗಿಲ್ಲದಿದ್ದಾಗ ಮಾತ್ರ ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭವಾಗುತ್ತದೆ.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'ಸಿಸ್ಟಂ ಈವೆಂಟ್‌ನ ನಂತರ ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 ದಿನಗಳ ಉಚಿತ ಪ್ರಾಯೋಗಿಕ ಅವಧಿಯ ನಂತರ Emby Premiere ಅಗತ್ಯವಿದೆ';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby ತನ್ನ Backup & Restore ಪ್ಲಗಿನ್ ಮೂಲಕ ಬ್ಯಾಕಪ್ ಮಾಡುತ್ತದೆ.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Backup & Restore ಪ್ಲಗಿನ್ ಇನ್‌ಸ್ಟಾಲ್ ಆಗಿಲ್ಲ. ಈ ಸರ್ವರ್ ಅನ್ನು ಬ್ಯಾಕಪ್ ಮಾಡಲು ಪ್ಲಗಿನ್ ಕ್ಯಾಟಲಾಗ್‌ನಿಂದ ಅದನ್ನು ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿ.';

  @override
  String get adminEmbyBackupNow => 'ಈಗ ಬ್ಯಾಕಪ್ ಮಾಡಿ';

  @override
  String get adminEmbyFullBackup => 'ಪೂರ್ಣ ಬ್ಯಾಕಪ್';

  @override
  String get adminEmbyLightBackups => 'ಡೇಟಾಬೇಸ್ ಬ್ಯಾಕಪ್‌ಗಳು';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name ಅನ್ನು ಮರುಸ್ಥಾಪಿಸುವುದೇ? ಇದು ಈ ಸರ್ವರ್‌ನ ಲೈಬ್ರರಿಗಳು, ಸೆಟ್ಟಿಂಗ್‌ಗಳು, ಬಳಕೆದಾರರು ಮತ್ತು ಪಾಸ್ವರ್ಡ್‌ಗಳನ್ನು ಬದಲಾಯಿಸುತ್ತದೆ, ಮತ್ತು ಮುಗಿದ ನಂತರ ಸರ್ವರ್ ಸ್ಥಗಿತಗೊಳ್ಳುತ್ತದೆ. ನೀವೇ ಅದನ್ನು ಮತ್ತೆ ಪ್ರಾರಂಭಿಸಬೇಕಾಗಬಹುದು.';
  }

  @override
  String get adminEmbyRestoreServerId => 'ಸರ್ವರ್ ID ಅನ್ನು ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'ಒಂದಕ್ಕಿಂತ ಹೆಚ್ಚು ಸರ್ವರ್‌ಗಳಲ್ಲಿ ಒಂದೇ ಬ್ಯಾಕಪ್ ಅನ್ನು ಮರುಸ್ಥಾಪಿಸುವಾಗ ಇದನ್ನು ಆಫ್ ಮಾಡಿ.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'ಮರುಸ್ಥಾಪನೆ ಪೂರ್ಣಗೊಂಡಿದೆ ಮತ್ತು ಸರ್ವರ್ ಸ್ಥಗಿತಗೊಳ್ಳುತ್ತಿದೆ. ಅದು ತನ್ನಷ್ಟಕ್ಕೆ ಮರುಪ್ರಾರಂಭವಾಗದಿದ್ದರೆ, ನೀವೇ ಮತ್ತೆ ಪ್ರಾರಂಭಿಸಿ.';

  @override
  String get adminHiddenRemotely =>
      'ದೂರದಿಂದ ಸಂಪರ್ಕಗೊಂಡಾಗ ಲಾಗಿನ್ ಪರದೆಗಳಿಂದ ಮರೆಮಾಡಿ';

  @override
  String get adminHiddenFromUnusedDevices =>
      'ಇದುವರೆಗೆ ಸೈನ್ ಇನ್ ಮಾಡದ ಸಾಧನಗಳ ಲಾಗಿನ್ ಪರದೆಗಳಿಂದ ಮರೆಮಾಡಿ';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'ಈ ಬಳಕೆದಾರರು ಒಂದೇ ಬಾರಿಗೆ ಎಷ್ಟು ವೀಡಿಯೊಗಳನ್ನು ಪ್ಲೇ ಮಾಡಬಹುದು ಎಂಬುದನ್ನು ಮಿತಿಗೊಳಿಸುತ್ತದೆ.';

  @override
  String get adminUnlimited => 'ಅನಿಯಮಿತ';

  @override
  String get adminAutoRemoteQuality => 'ಸ್ವಯಂಚಾಲಿತ ರಿಮೋಟ್ ಗುಣಮಟ್ಟ (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'ಪ್ಲೇಯರ್ ಅನ್ನು ಸ್ವಯಂ ಗುಣಮಟ್ಟಕ್ಕೆ ಹೊಂದಿಸಿದಾಗ ರಿಮೋಟ್ ಆಗಿ ಬಳಸಲಾಗುತ್ತದೆ. ಅದನ್ನು ಪತ್ತೆಹಚ್ಚಲು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get adminAllowCameraUpload => 'ಕ್ಯಾಮೆರಾ ಅಪ್‌ಲೋಡ್ ಅನುಮತಿಸಿ';

  @override
  String get adminAllowSubtitleDownloading => 'ಉಪಶೀರ್ಷಿಕೆ ಡೌನ್‌ಲೋಡ್ ಅನುಮತಿಸಿ';

  @override
  String get adminAllowMediaConversion => 'ಮೀಡಿಯಾ ಪರಿವರ್ತನೆ ಅನುಮತಿಸಿ';

  @override
  String get adminAllowSyncTranscoding =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅಗತ್ಯವಿರುವ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowSharingPersonalItems =>
      'ಇತರ ಬಳಕೆದಾರರೊಂದಿಗೆ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳನ್ನು ಹಂಚಿಕೊಳ್ಳಲು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowPreferenceAccess =>
      'ತಮ್ಮದೇ ಪಾಸ್ವರ್ಡ್ ಮತ್ತು ಪ್ರೊಫೈಲ್ ಚಿತ್ರವನ್ನು ಬದಲಾಯಿಸಲು ಅನುಮತಿಸಿ';

  @override
  String get adminTagMode => 'ಟ್ಯಾಗ್ ಮೋಡ್';

  @override
  String get adminEmbyConnect => 'Emby ಸಂಪರ್ಕಿಸಿ';

  @override
  String get adminEmbyConnectUser => 'Emby Connect ಬಳಕೆದಾರಹೆಸರು ಅಥವಾ ಇಮೇಲ್';

  @override
  String get adminEmbyConnectHelp =>
      'ಸರ್ವರ್ ವಿಳಾಸ ತಿಳಿಯದೆಯೇ ಯಾವುದೇ Emby ಅಪ್ಲಿಕೇಶನ್‌ನಿಂದ ಸೈನ್ ಇನ್ ಮಾಡಲು ಈ ಬಳಕೆದಾರರಿಗೆ ಅನುಮತಿಸುತ್ತದೆ.';

  @override
  String get adminEmbyConnectLink => 'ಲಿಂಕ್ ಮಾಡಿ';

  @override
  String get adminEmbyConnectUnlink => 'ಲಿಂಕ್ ತೆಗೆದುಹಾಕಿ';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect ಗೆ ಲಿಂಕ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get adminEmbyConnectPending =>
      'ಆಹ್ವಾನ ಕಳುಹಿಸಲಾಗಿದೆ. ಅವರು ಸ್ವೀಕರಿಸಿದ ನಂತರ ಲಿಂಕ್ ಆಗುತ್ತದೆ.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect ಲಿಂಕ್ ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String get adminEmbyConnectNotFound =>
      'ಆ ಬಳಕೆದಾರಹೆಸರು ಅಥವಾ ಇಮೇಲ್ ಹೊಂದಿರುವ ಯಾವುದೇ Emby Connect ಖಾತೆ ಇಲ್ಲ.';

  @override
  String get adminLibImportPlaylists => 'ಪ್ಲೇಲಿಸ್ಟ್ ಫೈಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿ';

  @override
  String get adminLibExcludeFromSearch => 'ಜಾಗತಿಕ ಹುಡುಕಾಟದಿಂದ ಹೊರತುಪಡಿಸಿ';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'ಫೋರ್ಸ್‌ಡ್ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಮಾತ್ರ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get adminLibImportCollections =>
      'ಮೆಟಾಡೇಟಾ ಡೌನ್‌ಲೋಡರ್‌ಗಳಿಂದ ಸಂಗ್ರಹಗಳನ್ನು ಆಮದು ಮಾಡಿ';

  @override
  String get adminLibThumbnailInterval => 'ಮುನ್ನೋಟ ಥಂಬ್‌ನೇಲ್ ಅಂತರ';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'ಪ್ರತಿ $count ಸೆಕೆಂಡುಗಳಿಗೆ';
  }

  @override
  String get adminLibThumbnailAtChapters => 'ಅಧ್ಯಾಯ ಗುರುತುಗಳಲ್ಲಿ';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'ಮುನ್ನೋಟ ಥಂಬ್‌ನೇಲ್‌ಗಳನ್ನು ಮೀಡಿಯಾ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಉಳಿಸಿ';

  @override
  String get adminLibrarySectionMarkers => 'ಇಂಟ್ರೋ ಗುರುತುಗಳು';

  @override
  String get adminLibIntroDetection => 'ಇಂಟ್ರೋಗಳನ್ನು ಪತ್ತೆಹಚ್ಚಿ';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'ಲೈಬ್ರರಿ ಸ್ಕ್ಯಾನ್ ಸಮಯದಲ್ಲಿ ಇಂಟ್ರೋಗಳನ್ನು ಪತ್ತೆಹಚ್ಚಿ';

  @override
  String get adminProviderEmbyGuide => 'Emby ಮಾರ್ಗದರ್ಶಿ ಡೇಟಾ';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'ಲೈನ್‌ಅಪ್ ಆಯ್ಕೆಮಾಡಿ. ಯಾವುದೂ ಪಟ್ಟಿಯಲ್ಲಿ ಇಲ್ಲದಿದ್ದರೆ, ಅಂಚೆ ಕೋಡ್ ಪರಿಶೀಲಿಸಿ. ಲೈನ್‌ಅಪ್‌ಗಳಿಗೆ Emby Premiere ಅಗತ್ಯವಿದೆ.';

  @override
  String get adminLiveTvWakeServer =>
      'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳಿಗಾಗಿ ಸರ್ವರ್ ಅನ್ನು ಎಚ್ಚರಗೊಳಿಸಿ';

  @override
  String get adminDrawerLiveTvChannels => 'ಲೈವ್ ಟಿವಿ ಚಾನೆಲ್‌ಗಳು';

  @override
  String get adminPageDescLiveTvChannels =>
      'ಚಾನೆಲ್‌ಗಳನ್ನು ಆನ್ ಮತ್ತು ಆಫ್ ಮಾಡಿ ಹಾಗೂ ಅವುಗಳ ಕ್ರಮವನ್ನು ಹೊಂದಿಸಿ';

  @override
  String get adminLiveTvChannelsEmpty =>
      'ಇನ್ನೂ ಯಾವುದೇ ಚಾನೆಲ್‌ಗಳಿಲ್ಲ. ಟ್ಯೂನರ್ ಅನ್ನು ಹೊಂದಿಸಿದ ನಂತರ ಮತ್ತು ಸರ್ವರ್ ಅದರ ಚಾನೆಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿಕೊಂಡ ನಂತರ ಅವು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get adminTranscodingHwaAdvanced => 'ಸುಧಾರಿತ';

  @override
  String get adminTranscodingHwaHelp =>
      'ಸುಧಾರಿತ ಆಯ್ಕೆಯು ಹಾರ್ಡ್‌ವೇರ್ ಕೋಡೆಕ್‌ಗಳನ್ನು ಆಯ್ಕೆಮಾಡಲು ಮತ್ತು ಕ್ರಮಬದ್ಧಗೊಳಿಸಲು ನಿಮಗೆ ಅನುಮತಿಸುತ್ತದೆ.';

  @override
  String get adminTranscodingHwDecoders => 'ಆದ್ಯತೆಯ ಹಾರ್ಡ್‌ವೇರ್ ಡಿಕೋಡರ್‌ಗಳು';

  @override
  String get adminTranscodingHwEncoders => 'ಆದ್ಯತೆಯ ಹಾರ್ಡ್‌ವೇರ್ ಎನ್‌ಕೋಡರ್‌ಗಳು';

  @override
  String get adminTranscodingTempPathHelp =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡರ್ ತನ್ನ ಕಾರ್ಯ ಫೈಲ್‌ಗಳನ್ನು ಇರಿಸುವ ಸ್ಥಳ. ಸರ್ವರ್‌ನ ಡೇಟಾ ಫೋಲ್ಡರ್ ಬಳಸಲು ಇದನ್ನು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU ಬಳಕೆಯನ್ನು ಕಡಿಮೆ ಮಾಡಲು, ಸಾಕಷ್ಟು ಬಫರ್ ಆದ ನಂತರ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ನಿಧಾನಗೊಳಿಸುತ್ತದೆ.';

  @override
  String get adminTranscodingDownmixHelp =>
      'ಆಡಿಯೋ ಡೌನ್‌ಮಿಕ್ಸ್ ಆದಾಗ ವಾಲ್ಯೂಮ್ ಅನ್ನು ಹೆಚ್ಚಿಸುತ್ತದೆ. 1 ಎಂದರೆ ಮೂಲ ವಾಲ್ಯೂಮ್ ಉಳಿಯುತ್ತದೆ.';

  @override
  String get adminTranscodingFontExtraction =>
      'ಅಗತ್ಯವಿದ್ದಾಗ ತಕ್ಷಣ ಫಾಂಟ್ ಹೊರತೆಗೆಯಲು ಅನುಮತಿಸಿ';

  @override
  String get adminTranscodingMaxResolution =>
      'ಗರಿಷ್ಠ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ರೆಸಲ್ಯೂಶನ್';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'ಅಪ್ಲಿಕೇಶನ್ ಯಾವ ಗುಣಮಟ್ಟವನ್ನು ಕೇಳಿದರೂ, ಪ್ರತಿ ಟ್ರಾನ್ಸ್‌ಕೋಡ್‌ಗೆ ಅನ್ವಯಿಸುವ ಮಿತಿ.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'ಸಾಫ್ಟ್‌ವೇರ್ ಟ್ರಾನ್ಸ್‌ಕೋಡ್‌ಗಳಲ್ಲಿ ಟೋನ್ ಮ್ಯಾಪಿಂಗ್';

  @override
  String get adminTranscodingToneMapHardware =>
      'ಹಾರ್ಡ್‌ವೇರ್ ಟ್ರಾನ್ಸ್‌ಕೋಡ್‌ಗಳಲ್ಲಿ ಟೋನ್ ಮ್ಯಾಪಿಂಗ್';

  @override
  String get adminTranscodingToneMapHelp =>
      'HDR ವೀಡಿಯೋ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಆದಾಗ ಮಂದವಾಗಿ ಮತ್ತು ಬಣ್ಣಗೆಟ್ಟಂತೆ ಕಾಣುವುದನ್ನು ತಡೆಯುತ್ತದೆ.';

  @override
  String get adminNetworkingLocalAddress => 'ಸ್ಥಳೀಯ IP ವಿಳಾಸ';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'ಸರ್ವರ್ ಅಪ್ಲಿಕೇಶನ್‌ಗಳಿಗೆ ನೀಡುವ ಸ್ಥಳೀಯ ವಿಳಾಸ. ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಪತ್ತೆಹಚ್ಚಲು ಇದನ್ನು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS ಅನ್ನು ರಿವರ್ಸ್ ಪ್ರಾಕ್ಸಿ ನಿರ್ವಹಿಸುತ್ತದೆ';

  @override
  String get adminNetworkingExternalDomain => 'ಬಾಹ್ಯ ಡೊಮೇನ್';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'ಪ್ರೋಟೋಕಾಲ್ ಅಥವಾ ಪೋರ್ಟ್ ಇಲ್ಲದೆ, ರಿಮೋಟ್ ಸಂಪರ್ಕಗಳಿಗಾಗಿ ಡೊಮೇನ್ ಅಥವಾ ಡೈನಾಮಿಕ್ DNS ಹೆಸರು. ಕಸ್ಟಮ್ ಪ್ರಮಾಣಪತ್ರಕ್ಕೆ ಇದು ಅಗತ್ಯವಿದೆ.';

  @override
  String get adminNetworkingUpnp => 'ಸ್ವಯಂಚಾಲಿತ ಪೋರ್ಟ್ ಮ್ಯಾಪಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP ಬಳಸಿ ಸಾರ್ವಜನಿಕ ಪೋರ್ಟ್ ಅನ್ನು ಸ್ಥಳೀಯ ಪೋರ್ಟ್‌ಗೆ ಮ್ಯಾಪ್ ಮಾಡಲು ಪ್ರಯತ್ನಿಸುತ್ತದೆ. ಕೆಲವು ರೂಟರ್‌ಗಳು ಇದನ್ನು ಬೆಂಬಲಿಸುವುದಿಲ್ಲ.';

  @override
  String get adminNetworkingProxyHeaders =>
      'ಕ್ಲೈಂಟ್ ವಿಳಾಸಗಳಿಗಾಗಿ ಪ್ರಾಕ್ಸಿ ಹೆಡರ್‌ಗಳನ್ನು ಓದಿ';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'ಪ್ರತಿ ಕ್ಲೈಂಟ್‌ನ ವಿಳಾಸವನ್ನು ಪತ್ತೆಹಚ್ಚಲು X-Forwarded-For ನಂತಹ ಹೆಡರ್‌ಗಳನ್ನು ಬಳಸುತ್ತದೆ. ರಿವರ್ಸ್ ಪ್ರಾಕ್ಸಿ ಹಿಂದೆ ಇದ್ದಾಗ ಮಾತ್ರ ಇದನ್ನು ಆನ್ ಮಾಡಿ.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'ಅವು ರಿಮೋಟ್ ವಿಳಾಸಗಳನ್ನು ಹೊಂದಿರುವಾಗ ಮಾತ್ರ';

  @override
  String get adminNetworkingIpv4Only => 'ಹೊರಹೋಗುವ ವಿನಂತಿಗಳಿಗಾಗಿ IPv4 ಬಳಸಿ';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'IPv6 ಮೂಲಕ ಮೆಟಾಡೇಟಾ ಪೂರೈಕೆದಾರರು ಮತ್ತು ಇತರ ಸೇವೆಗಳನ್ನು ತಲುಪಲು ಸಾಧ್ಯವಾಗದಿದ್ದಾಗ.';

  @override
  String get adminOnePerLine => 'ಪ್ರತಿ ಸಾಲಿಗೆ ಒಂದು';

  @override
  String get adminStreamingStreamLimit => 'ಗರಿಷ್ಠ ಏಕಕಾಲೀನ ವೀಡಿಯೋ ಸ್ಟ್ರೀಮ್‌ಗಳು';

  @override
  String get adminStreamingStreamLimitHelp =>
      'ಸರ್ವರ್‌ನಲ್ಲಿ ಒಂದೇ ಸಮಯದಲ್ಲಿ ಎಷ್ಟು ವೀಡಿಯೋಗಳು ಪ್ಲೇ ಆಗಬಹುದು. 0 ಎಂದರೆ ಯಾವುದೇ ಮಿತಿಯಿಲ್ಲ.';

  @override
  String get adminSyncJobsConversions => 'ಪರಿವರ್ತನೆ ಕಾರ್ಯಗಳು';

  @override
  String get adminSyncJobsDownloads => 'ಡೌನ್‌ಲೋಡ್ ಕಾರ್ಯಗಳು';

  @override
  String get adminSyncJobsEmpty => 'ಯಾವುದೇ ಕಾರ್ಯಗಳಿಲ್ಲ';

  @override
  String get adminSyncJobCancel => 'ಕಾರ್ಯ ರದ್ದುಗೊಳಿಸಿ';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name ಅನ್ನು ರದ್ದುಗೊಳಿಸಿ ಪಟ್ಟಿಯಿಂದ ತೆಗೆದುಹಾಕಬೇಕೇ?';
  }

  @override
  String get adminSyncJobConverting => 'ಪರಿವರ್ತಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get adminSyncJobReady => 'ವರ್ಗಾಯಿಸಲು ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String get adminSyncJobTransferring => 'ವರ್ಗಾಯಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get adminSyncJobCompletedWithError => 'ದೋಷಗಳೊಂದಿಗೆ ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಐಟಂಗಳು',
      one: '1 ಐಟಂ',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'ಡೇಟಾಬೇಸ್';

  @override
  String get adminPageDescDatabase => 'ಕ್ಯಾಶ್ ಗಾತ್ರ ಮತ್ತು ನಿರ್ವಹಣೆ';

  @override
  String get adminDatabaseWarning =>
      'ಇವು ಸುಧಾರಿತ ಆಯ್ಕೆಗಳು. ಬದಲಾಯಿಸಲು ಕಾರಣವಿಲ್ಲದಿದ್ದರೆ ಅವುಗಳನ್ನು ಡೀಫಾಲ್ಟ್ ಆಗಿಯೇ ಬಿಡಿ.';

  @override
  String get adminDatabaseCacheSize => 'ಡೇಟಾಬೇಸ್ ಕ್ಯಾಶ್ ಗಾತ್ರ (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'ಪ್ರತಿ ಡೇಟಾಬೇಸ್ ಫೈಲ್‌ನ ಎಷ್ಟು ಭಾಗವನ್ನು ಸರ್ವರ್ ಮೆಮೊರಿಯಲ್ಲಿ ಇರಿಸುತ್ತದೆ. ಹೆಚ್ಚು ಇಟ್ಟರೆ ಸರ್ವರ್ ವೇಗವಾಗಬಹುದು. ಮರುಪ್ರಾರಂಭದ ನಂತರ ಇದು ಜಾರಿಗೆ ಬರುತ್ತದೆ.';

  @override
  String get adminDatabaseOptimize =>
      'ಸರ್ವರ್ ಶಟ್ ಡೌನ್ ಆಗುವಾಗ ಡೇಟಾಬೇಸ್ ಅನ್ನು ಆಪ್ಟಿಮೈಜ್ ಮಾಡಿ';

  @override
  String get adminDatabaseOptimizeHelp =>
      'ಸಾಮಾನ್ಯವಾಗಿ ಇದು ಏನನ್ನೂ ಮಾಡುವುದಿಲ್ಲ, ಆದರೆ ಆಗೊಮ್ಮೆ ಈಗೊಮ್ಮೆ ಸರ್ವರ್‌ನ ಕ್ವೆರಿಗಳಿಗೆ ಸಹಾಯ ಮಾಡುವ ವಿಶ್ಲೇಷಣೆಯನ್ನು ನಡೆಸುತ್ತದೆ. ಶಟ್ ಡೌನ್ ಆಗಲು ಹೆಚ್ಚು ಸಮಯ ತೆಗೆದುಕೊಳ್ಳಬಹುದು.';

  @override
  String get adminDatabaseAnalysisLimit => 'ವಿಶ್ಲೇಷಣೆಯ ಸಾಲುಗಳ ಮಿತಿ';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'ಆಪ್ಟಿಮೈಜ್ ಹಂತವು ಪ್ರತಿ ಇಂಡೆಕ್ಸ್‌ನ ಸುಮಾರು ಎಷ್ಟು ಸಾಲುಗಳನ್ನು ಓದುತ್ತದೆ. ಹೆಚ್ಚು ಸಾಲುಗಳು ಉತ್ತಮವಾಗಿ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತವೆ, ಆದರೆ ಶಟ್ ಡೌನ್ ನಿಧಾನವಾಗಬಹುದು.';

  @override
  String get adminDatabaseVacuum =>
      'ಮುಂದಿನ ಸ್ಟಾರ್ಟ್‌ಅಪ್‌ನಲ್ಲಿ ಡೇಟಾಬೇಸ್ ಅನ್ನು ವ್ಯಾಕ್ಯೂಮ್ ಮಾಡಿ';

  @override
  String get adminDatabaseVacuumHelp =>
      'ಕನಿಷ್ಠ ಜಾಗವನ್ನು ತೆಗೆದುಕೊಳ್ಳುವಂತೆ ಡೇಟಾಬೇಸ್ ಫೈಲ್ ಅನ್ನು ಮರುನಿರ್ಮಿಸುತ್ತದೆ, ಇದು ಕಾರ್ಯಕ್ಷಮತೆಯನ್ನು ಸುಧಾರಿಸಬಹುದು. ಇದು ನಡೆಯುವಾಗ ಸರ್ವರ್ ಅನ್ನು ಬಳಸಲು ಸಾಧ್ಯವಿಲ್ಲ ಮತ್ತು ಯಾವುದೇ ಪ್ರಗತಿಯನ್ನು ತೋರಿಸುವುದಿಲ್ಲ, ಆದ್ದರಿಂದ ಇದನ್ನು ಬಲವಂತವಾಗಿ ಮುಚ್ಚಬೇಡಿ. ಆ ಸ್ಟಾರ್ಟ್‌ಅಪ್ ನಂತರ ಇದು ತಾನಾಗಿಯೇ ಆಫ್ ಆಗುತ್ತದೆ.';

  @override
  String get adminDrawerCinemaIntros => 'ಸಿನಿಮಾ ಇಂಟ್ರೋಗಳು';

  @override
  String get adminPageDescCinemaIntros =>
      'ಪ್ಲೇಬ್ಯಾಕ್‌ಗೆ ಮೊದಲು ಟ್ರೇಲರ್‌ಗಳು ಮತ್ತು ಇಂಟ್ರೋಗಳು';

  @override
  String get adminCinemaIntrosPlayBefore =>
      'ಇವುಗಳಿಗೆ ಮೊದಲು ಇಂಟ್ರೋಗಳನ್ನು ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get adminCinemaIntrosUpcoming =>
      'ಹೊಸ ಮತ್ತು ಮುಂಬರುವ ಚಲನಚಿತ್ರಗಳ ಟ್ರೇಲರ್‌ಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminCinemaIntrosOlder => 'ಹಳೆಯ ಚಲನಚಿತ್ರಗಳ ಟ್ರೇಲರ್‌ಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminCinemaIntrosLibrary =>
      'ನನ್ನ ಲೈಬ್ರರಿಗಳಲ್ಲಿರುವ ಚಲನಚಿತ್ರಗಳ ಟ್ರೇಲರ್‌ಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'ಸ್ಥಳೀಯ ಟ್ರೇಲರ್‌ಗಳ ಸೆಟಪ್ ಅಗತ್ಯವಿದೆ.';

  @override
  String get adminCinemaIntrosCount => 'ಪ್ಲೇ ಮಾಡಬೇಕಾದ ಟ್ರೇಲರ್‌ಗಳ ಸಂಖ್ಯೆ';

  @override
  String get adminCinemaIntrosParental => 'ಸ್ಮಾರ್ಟ್ ಪೋಷಕರ ನಿಯಂತ್ರಣ';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'ನೋಡುತ್ತಿರುವ ವಿಷಯದಷ್ಟೇ ಅಥವಾ ಅದಕ್ಕಿಂತ ಕಡಿಮೆ ರೇಟಿಂಗ್ ಹೊಂದಿರುವ ಟ್ರೇಲರ್‌ಗಳನ್ನು ಮಾತ್ರ ಆಯ್ಕೆಮಾಡುತ್ತದೆ.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'ನೋಡದ ವಿಷಯಗಳಿಗೆ ಮೊದಲು ಮಾತ್ರ ಇಂಟ್ರೋಗಳನ್ನು ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'ನೋಡುತ್ತಿರುವ ವಿಷಯಕ್ಕೆ ಹೋಲುವ ಟ್ರೇಲರ್‌ಗಳನ್ನು ಮಾತ್ರ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'ಸಮಾನ ಪ್ರಕಾರಗಳು, ಟ್ಯಾಗ್‌ಗಳು, ಸ್ಟುಡಿಯೋಗಳು ಇತ್ಯಾದಿಗಳ ಆಧಾರದ ಮೇಲೆ.';

  @override
  String get adminCinemaIntrosCustom => 'ಕಸ್ಟಮ್ ಇಂಟ್ರೋಗಳು';

  @override
  String get adminCinemaIntrosCustomPath => 'ಕಸ್ಟಮ್ ಇಂಟ್ರೋಗಳ ಫೋಲ್ಡರ್';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'ವೀಡಿಯೋಗಳ ಫೋಲ್ಡರ್. ಒಂದನ್ನು ಯಾದೃಚ್ಛಿಕವಾಗಿ ಆಯ್ಕೆಮಾಡಿ ಟ್ರೇಲರ್‌ಗಳ ನಂತರ ಪ್ಲೇ ಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String get adminCinemaIntrosCodecPath => 'ಕೋಡೆಕ್ ಇಂಟ್ರೋಗಳ ಫೋಲ್ಡರ್';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'ವೀಡಿಯೋಗಳ ಫೋಲ್ಡರ್. ಫೈಲ್ ಹೆಸರು ವೀಡಿಯೋ ಕೋಡೆಕ್, ಆಡಿಯೋ ಕೋಡೆಕ್, ಆಡಿಯೋ ಪ್ರೊಫೈಲ್ ಅಥವಾ ಟ್ಯಾಗ್‌ಗೆ ಹೊಂದಿಕೆಯಾಗುವ ಒಂದನ್ನು ಮುಖ್ಯ ವೀಡಿಯೋಗೆ ಮೊದಲು ಪ್ಲೇ ಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To ಮತ್ತು DLNA ಸರ್ವರ್';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby ನಿಮ್ಮ ನೆಟ್‌ವರ್ಕ್‌ನಲ್ಲಿರುವ ಸಾಧನಗಳನ್ನು ಹುಡುಕಬಹುದು ಮತ್ತು ಅವುಗಳನ್ನು ರಿಮೋಟ್ ಆಗಿ ನಿಯಂತ್ರಿಸಬಹುದು.';

  @override
  String get adminDlnaServer => 'DLNA ಸರ್ವರ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminDlnaServerHelp =>
      'DLNA ಸಾಧನಗಳಿಗೆ ಮೀಡಿಯಾವನ್ನು ಸ್ಟ್ರೀಮ್ ಮಾಡಲು ಸರ್ವರ್‌ಗೆ ಅನುಮತಿಸುತ್ತದೆ.';

  @override
  String get adminDlnaDefaultUser => 'ಡೀಫಾಲ್ಟ್ ಬಳಕೆದಾರ';

  @override
  String get adminDlnaDefaultUserHelp =>
      'ಸಂಪರ್ಕಗೊಂಡ ಸಾಧನಗಳಿಗೆ ಯಾರ ಲೈಬ್ರರಿಗಳು ಕಾಣಿಸುತ್ತವೆ ಎಂಬುದು. ಸಾಧನದ ಪ್ರೊಫೈಲ್ ಇದನ್ನು ಬದಲಾಯಿಸಬಹುದು.';

  @override
  String get adminDlnaDebugLog => 'DLNA ಡೀಬಗ್ ಲಾಗಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminDlnaDebugLogHelp =>
      'ದೊಡ್ಡ ಲಾಗ್ ಫೈಲ್‌ಗಳನ್ನು ರಚಿಸುತ್ತದೆ. ಸಮಸ್ಯೆಗಳನ್ನು ಪರಿಹರಿಸುವಾಗ ಮಾತ್ರ ಇದನ್ನು ಆನ್ ಮಾಡಿ.';

  @override
  String get adminDrawerCameraUpload => 'ಕ್ಯಾಮೆರಾ ಅಪ್‌ಲೋಡ್';

  @override
  String get adminPageDescCameraUpload =>
      'ಫೋನ್‌ಗಳಿಂದ ಬಂದ ಫೋಟೋಗಳನ್ನು ಉಳಿಸುವ ಸ್ಥಳ';

  @override
  String get adminCameraUploadPath => 'ಕ್ಯಾಮೆರಾ ಅಪ್‌ಲೋಡ್ ಫೋಲ್ಡರ್';

  @override
  String get adminCameraUploadPathHelp =>
      'ಡೀಫಾಲ್ಟ್ ಫೋಲ್ಡರ್ ಬಳಸಲು ಇದನ್ನು ಖಾಲಿ ಬಿಡಿ. ಕಸ್ಟಮ್ ಫೋಲ್ಡರ್ ಅನ್ನು ಲೈಬ್ರರಿಯಾಗಿಯೂ ಸೇರಿಸಬೇಕು.';

  @override
  String get adminCameraUploadSubfolders => 'ಪ್ರತಿ ಸಾಧನಕ್ಕೂ ಉಪಫೋಲ್ಡರ್ ರಚಿಸಿ';

  @override
  String get adminDrawerConversions => 'ಪರಿವರ್ತನೆಗಳು';

  @override
  String get adminPageDescConversions => 'ಪರಿವರ್ತಿತ ಮೀಡಿಯಾ ಮತ್ತು ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get adminConversionsTempPath => 'ತಾತ್ಕಾಲಿಕ ಫೈಲ್ ಫೋಲ್ಡರ್';

  @override
  String get adminConversionsTempPathHelp =>
      'ಮೀಡಿಯಾ ಪರಿವರ್ತನೆಯಾಗುತ್ತಿರುವಾಗ ಅದನ್ನು ಇರಿಸುವ ಸ್ಥಳ.';

  @override
  String get adminConversionsFullSpeed => 'ಪೂರ್ಣ ವೇಗದಲ್ಲಿ ಪರಿವರ್ತಿಸಿ';

  @override
  String get adminConversionsFullSpeedHelp =>
      'ಲೋಡ್ ಕಡಿಮೆ ಇರಿಸಲು ಡೀಫಾಲ್ಟ್ ಆಗಿ ಪರಿವರ್ತನೆಗಳು ನಿಧಾನವಾಗಿ ನಡೆಯುತ್ತವೆ.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'ಪರವಾನಗಿ ಸ್ಥಿತಿ ಮತ್ತು ಕೀ';

  @override
  String get adminPremiereActive => 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ Premiere ಸಕ್ರಿಯವಾಗಿದೆ.';

  @override
  String get adminPremiereInactive => 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಯಾವುದೇ Premiere ಕೀ ಇಲ್ಲ.';

  @override
  String get adminPremiereKeyInvalid =>
      'ಕೀ ಹೊಂದಿಸಲಾಗಿದೆ, ಆದರೆ ಅದು ಸಕ್ರಿಯವಾಗಿಲ್ಲ. ಅದು ತಪ್ಪಾಗಿ ಟೈಪ್ ಆಗಿರಬಹುದು ಅಥವಾ ಅವಧಿ ಮುಗಿದಿರಬಹುದು.';

  @override
  String get adminPremiereCurrentKey => 'ಪ್ರಸ್ತುತ ಕೀ';

  @override
  String get adminPremiereNewKey => 'ಹೊಸ ಕೀ';

  @override
  String get adminPremiereNewKeyHint =>
      'ನಿಮ್ಮ Emby Premiere ಇಮೇಲ್‌ನಲ್ಲಿರುವ ಕೀಯನ್ನು ಪೇಸ್ಟ್ ಮಾಡಿ.';

  @override
  String get adminPremiereSaveKey => 'ಕೀ ಉಳಿಸಿ';

  @override
  String get adminPremiereRemoveKey => 'ಕೀ ತೆಗೆದುಹಾಕಿ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby ಕೀಯನ್ನು ಉಳಿಸಿದೆ, ಆದರೆ ಅದನ್ನು ಸ್ವೀಕರಿಸಲಿಲ್ಲ.';

  @override
  String get adminPremiereLoadFailed =>
      'Premiere ಸ್ಥಿತಿಯನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere ಅಗತ್ಯವಿದೆ';

  @override
  String get embyPremiereRequiredBody =>
      'ಇದಕ್ಕೆ ಸರ್ವರ್‌ನಲ್ಲಿ ಸಕ್ರಿಯ Emby Premiere ಚಂದಾದಾರಿಕೆ ಅಗತ್ಯವಿದೆ.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'ಇದಕ್ಕೆ ಸಕ್ರಿಯ Emby Premiere ಚಂದಾದಾರಿಕೆ ಅಗತ್ಯವಿದೆ. Emby ಈ ಸೆಟ್ಟಿಂಗ್ ಅನ್ನು ಉಳಿಸಿಕೊಳ್ಳುತ್ತದೆ, ಆದರೆ Premiere ಸಕ್ರಿಯವಾಗುವವರೆಗೆ ಬಳಸುವುದಿಲ್ಲ.';

  @override
  String get embyPremiereLearnMore => 'ಇನ್ನಷ್ಟು ತಿಳಿಯಿರಿ';

  @override
  String get embyPremiereSaveAnyway => 'ಹೇಗಾದರೂ ಉಳಿಸಿ';

  @override
  String get embyPremiereEnterKey => 'ಕೀ ನಮೂದಿಸಿ';

  @override
  String get adminPremiereNote =>
      'Emby Premiere ಅಗತ್ಯವಿದೆ. ಸರ್ವರ್ ಈ ಸೆಟ್ಟಿಂಗ್ ಅನ್ನು ಉಳಿಸಿಕೊಳ್ಳುತ್ತದೆ, ಆದರೆ Premiere ಸಕ್ರಿಯವಾಗುವವರೆಗೆ ಬಳಸುವುದಿಲ್ಲ.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name Id';
  }

  @override
  String get adminExternalIdTypePerson => 'ವ್ಯಕ್ತಿ';

  @override
  String get adminExternalIdTypeArtist => 'ಕಲಾವಿದರು';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ಆಲ್ಬಮ್ ಕಲಾವಿದ';

  @override
  String get adminExternalIdTypeOtherArtist => 'ಇತರ ಕಲಾವಿದ';

  @override
  String get adminExternalIdTypeReleaseGroup => 'ಬಿಡುಗಡೆ ಗುಂಪು';

  @override
  String get adminExternalIdTypeBook => 'ಪುಸ್ತಕ';

  @override
  String get adminPlaybackHwAccelWarning =>
      'ಕೆಲವು ಸಿಸ್ಟಂಗಳಲ್ಲಿ ಹಾರ್ಡ್‌ವೇರ್ ವೇಗವರ್ಧನೆ ಅಸ್ಥಿರವಾಗಿರಬಹುದು. ಆಪರೇಟಿಂಗ್ ಸಿಸ್ಟಂ ಮತ್ತು ವೀಡಿಯೊ ಡ್ರೈವರ್‌ಗಳನ್ನು ಅಪ್‌ಡೇಟ್ ಮಾಡಿ ಇಟ್ಟುಕೊಳ್ಳಿ ಮತ್ತು ವೀಡಿಯೊ ಪ್ಲೇ ಆಗುವುದು ನಿಂತರೆ ಇದನ್ನು ಮತ್ತೆ \'ಯಾವುದೂ ಇಲ್ಲ\' ಎಂದು ಹೊಂದಿಸಿ.';

  @override
  String get adminLibMetadataChangeHelp =>
      'ಮೆಟಾಡೇಟಾ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿನ ಬದಲಾವಣೆಗಳು ಹೊಸ ಕಂಟೆಂಟ್‌ಗೆ ಅನ್ವಯಿಸುತ್ತವೆ. ಈಗಿರುವ ಕಂಟೆಂಟ್ ಅನ್ನು ಅಪ್‌ಡೇಟ್ ಮಾಡಲು, ಅದರ ವಿವರ ಪುಟದಿಂದ ರಿಫ್ರೆಶ್ ಮಾಡಿ ಅಥವಾ ಲೈಬ್ರರಿಯನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ.';

  @override
  String get adminLibFetcherSettings => 'ಫೆಚರ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type ಗಾಗಿ ಚಿತ್ರ ಆಯ್ಕೆಗಳು';
  }

  @override
  String get adminLibFetchImages => 'ಚಿತ್ರಗಳನ್ನು ಪಡೆಯಿರಿ';

  @override
  String get adminLibMaxBackdrops =>
      'ಪ್ರತಿ ಐಟಂಗೆ ಗರಿಷ್ಠ ಹಿನ್ನೆಲೆ ಚಿತ್ರಗಳ ಸಂಖ್ಯೆ';

  @override
  String get adminLibMinBackdropWidth =>
      'ಹಿನ್ನೆಲೆ ಚಿತ್ರ ಡೌನ್‌ಲೋಡ್‌ನ ಕನಿಷ್ಠ ಅಗಲ';

  @override
  String get adminImageTypeArt => 'ಕ್ಲಿಯರ್‌ಆರ್ಟ್';

  @override
  String get adminImageTypeBox => 'ಬಾಕ್ಸ್';

  @override
  String get adminImageTypeBoxRear => 'ಬಾಕ್ಸ್ (ಹಿಂಭಾಗ)';

  @override
  String get adminImageTypeDisc => 'ಡಿಸ್ಕ್';

  @override
  String get adminImageTypeMenu => 'ಮೆನು';

  @override
  String get adminActivityMediaDetails => 'ಮೀಡಿಯಾ ವಿವರಗಳು';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'ಉದಾ. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'ಮೂಲ ಭಾಷೆ';

  @override
  String get adminMetadataFieldDateAdded => 'ಸೇರಿಸಿದ ದಿನಾಂಕ';

  @override
  String get adminMetadataFieldArtists => 'ಕಲಾವಿದರು';

  @override
  String get adminMetadataFieldAlbumArtists => 'ಆಲ್ಬಮ್ ಕಲಾವಿದರು';

  @override
  String get adminMetadataFieldAlbum => 'ಆಲ್ಬಮ್';

  @override
  String get adminMetadataFieldSeriesName => 'ಸರಣಿಯ ಹೆಸರು';

  @override
  String get adminMetadataFieldEpisodeNumber => 'ಸಂಚಿಕೆ ಸಂಖ್ಯೆ';

  @override
  String get adminMetadataFieldSeasonNumber => 'ಸೀಸನ್ ಸಂಖ್ಯೆ';

  @override
  String get adminMetadataFieldTrackNumber => 'ಟ್ರ್ಯಾಕ್ ಸಂಖ್ಯೆ';

  @override
  String get adminMetadataFieldDiscNumber => 'ಡಿಸ್ಕ್ ಸಂಖ್ಯೆ';

  @override
  String get adminMetadataFieldAirTime => 'ಪ್ರಸಾರ ಸಮಯ';

  @override
  String get adminMetadataFieldRuntime => 'ಅವಧಿ (ನಿಮಿಷಗಳಲ್ಲಿ)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'ಜನ್ಮ ಸ್ಥಳ';

  @override
  String get adminMetadataFieldBirthDate => 'ಜನ್ಮ ದಿನಾಂಕ';

  @override
  String get adminMetadataFieldBirthYear => 'ಜನ್ಮ ವರ್ಷ';

  @override
  String get adminMetadataFieldDeathDate => 'ನಿಧನ ದಿನಾಂಕ';

  @override
  String get adminMetadataFieldAspectRatio => 'ಮೂಲ ಆಕಾರ ಅನುಪಾತ';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'ಸೀಸನ್‌ಗೆ ಮೊದಲು ಪ್ರಸಾರ';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'ಸೀಸನ್ ನಂತರ ಪ್ರಸಾರ';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'ಸಂಚಿಕೆಗೆ ಮೊದಲು ಪ್ರಸಾರ';

  @override
  String get adminMetadataNamesHelp =>
      'ಹಲವು ಹೆಸರುಗಳನ್ನು ಸೆಮಿಕೋಲನ್‌ನಿಂದ ಪ್ರತ್ಯೇಕಿಸಿ.';

  @override
  String get adminMetadataSectionRatings => 'ರೇಟಿಂಗ್‌ಗಳು';

  @override
  String get adminMetadataItemLocked =>
      'ಈ ಐಟಂನ ಮೆಟಾಡೇಟಾ ಲಾಕ್ ಆಗಿದೆ. ಗುರುತಿಸುವ ಮೊದಲು ಅದನ್ನು ಅನ್‌ಲಾಕ್ ಮಾಡಿ.';

  @override
  String get adminMetadataNameOrIdRequired => 'ಹೆಸರು ಅಥವಾ ಬಾಹ್ಯ ID ನಮೂದಿಸಿ.';

  @override
  String get adminLibMetadataReaders => 'ಮೆಟಾಡೇಟಾ ರೀಡರ್‌ಗಳು';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ಇದೇ ರೀತಿಯ ಐಟಂ ಪೂರೈಕೆದಾರರು: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'ಮೀಡಿಯಾ ವಿಭಾಗ ಪೂರೈಕೆದಾರರು';

  @override
  String get adminLibEnableLibrary => 'ಲೈಬ್ರರಿಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminLibEnableLibraryHelp =>
      'ಲೈಬ್ರರಿಯನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿದರೆ ಅದು ಎಲ್ಲಾ ಬಳಕೆದಾರರ ವೀಕ್ಷಣೆಗಳಿಂದ ಮರೆಯಾಗುತ್ತದೆ.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'ಸಾಹಿತ್ಯವನ್ನು ಮೀಡಿಯಾ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಉಳಿಸಿ';

  @override
  String get adminLibUseCustomTagDelimiters => 'ಕಸ್ಟಮ್ ಟ್ಯಾಗ್ ವಿಭಜಕ ಬಳಸಿ';

  @override
  String get adminLibCustomTagDelimiters => 'ಕಸ್ಟಮ್ ಟ್ಯಾಗ್ ವಿಭಜಕ';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'ಟ್ಯಾಗ್‌ಗಳನ್ನು ಪ್ರತ್ಯೇಕಿಸುವ ವಿಭಜಕಗಳಾಗಿ ಪರಿಗಣಿಸಬೇಕಾದ ಅಕ್ಷರಗಳು.';

  @override
  String get adminLibDelimiterWhitelist => 'ವಿಭಜಕ ವೈಟ್‌ಲಿಸ್ಟ್';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'ಟ್ಯಾಗ್ ವಿಭಜನೆಯಿಂದ ಹೊರಗಿಡಬೇಕಾದ ಐಟಂಗಳು, ಪ್ರತಿ ಸಾಲಿಗೆ ಒಂದು.';

  @override
  String get adminLibDownloadLanguages => 'ಡೌನ್‌ಲೋಡ್ ಭಾಷೆಗಳು';

  @override
  String get adminLibraryFolderRequired =>
      'ಈ ಲೈಬ್ರರಿಗೆ ಕನಿಷ್ಠ ಒಂದು ಫೋಲ್ಡರ್ ಸೇರಿಸಿ.';

  @override
  String get adminRenameLibraryWarning =>
      'ಲೈಬ್ರರಿಯ ಹೆಸರನ್ನು ಬದಲಾಯಿಸಿದರೆ ಅದರ ಎಲ್ಲಾ ಮೆಟಾಡೇಟಾ ಕಳೆದುಹೋಗುತ್ತದೆ. ಎಚ್ಚರಿಕೆಯಿಂದ ಮುಂದುವರಿಯಿರಿ.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return '\"$name\" ಲೈಬ್ರರಿಯನ್ನು ತೆಗೆದುಹಾಕಬೇಕೇ? ಡಿಸ್ಕ್‌ನಲ್ಲಿರುವ ಫೈಲ್‌ಗಳನ್ನು ಅಳಿಸಲಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'ಈ ಮೀಡಿಯಾ ಸ್ಥಳಗಳನ್ನು ಲೈಬ್ರರಿಯಿಂದ ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ:';

  @override
  String get adminRefreshMode => 'ರಿಫ್ರೆಶ್ ಮೋಡ್';

  @override
  String get adminRefreshModeScan =>
      'ಹೊಸ ಮತ್ತು ಅಪ್‌ಡೇಟ್ ಆದ ಫೈಲ್‌ಗಳಿಗಾಗಿ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get adminRefreshModeMissing => 'ಕಾಣೆಯಾದ ಮೆಟಾಡೇಟಾಗಾಗಿ ಹುಡುಕಿ';

  @override
  String get adminReplaceTrickplayImages =>
      'ಈಗಿರುವ ಟ್ರಿಕ್‌ಪ್ಲೇ ಚಿತ್ರಗಳನ್ನು ಬದಲಿಸಿ';

  @override
  String get adminRefreshDialogHelp =>
      'ಡ್ಯಾಶ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿ ಸಕ್ರಿಯಗೊಳಿಸಿದ ಸೆಟ್ಟಿಂಗ್‌ಗಳು ಮತ್ತು ಇಂಟರ್‌ನೆಟ್ ಸೇವೆಗಳ ಆಧಾರದ ಮೇಲೆ ಮೆಟಾಡೇಟಾವನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total ರಲ್ಲಿ $shown';
  }

  @override
  String get adminLiveTvTabSources => 'ಟ್ಯೂನರ್‌ಗಳು ಮತ್ತು ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get adminLiveTvTabRecordings => 'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get adminLiveTvAddTuner => 'ಟ್ಯೂನರ್ ಸಾಧನ ಸೇರಿಸಿ';

  @override
  String get adminLiveTvEditTuner => 'ಟ್ಯೂನರ್ ಸಾಧನ ಸಂಪಾದಿಸಿ';

  @override
  String get adminLiveTvTunerType => 'ಟ್ಯೂನರ್ ಪ್ರಕಾರ';

  @override
  String get adminLiveTvDetectDevices => 'ನನ್ನ ಸಾಧನಗಳನ್ನು ಪತ್ತೆಹಚ್ಚಿ';

  @override
  String get adminLiveTvNoNewDevices => 'ಯಾವುದೇ ಹೊಸ ಸಾಧನಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminLiveTvDrmNote =>
      'DRM ಹೊಂದಿರುವ ಚಾನೆಲ್‌ಗಳನ್ನು ಆಮದು ಮಾಡಿಕೊಳ್ಳಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get adminLiveTvTunerSaved => 'ಟ್ಯೂನರ್ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get adminLiveTvDeleteTuner => 'ಟ್ಯೂನರ್ ಸಾಧನ ಅಳಿಸಿ';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'ಈ ಟ್ಯೂನರ್ ಸಾಧನವನ್ನು ಅಳಿಸಲು ನೀವು ಖಚಿತವಾಗಿದ್ದೀರಾ?';

  @override
  String get adminLiveTvDeleteProvider => 'ಮಾರ್ಗದರ್ಶಿ ಪೂರೈಕೆದಾರರನ್ನು ಅಳಿಸಿ';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'ಈ ಮಾರ್ಗದರ್ಶಿ ಪೂರೈಕೆದಾರರನ್ನು ಅಳಿಸಲು ನೀವು ಖಚಿತವಾಗಿದ್ದೀರಾ?';

  @override
  String get adminLiveTvProviderSaved => 'ಮಾರ್ಗದರ್ಶಿ ಪೂರೈಕೆದಾರರನ್ನು ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get adminLiveTvAddProvider => 'ಪೂರೈಕೆದಾರರನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminLiveTvRefreshGuide => 'ಮಾರ್ಗದರ್ಶಿ ಡೇಟಾ ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get adminLiveTvMapChannels => 'ಚಾನೆಲ್‌ಗಳನ್ನು ಮ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get adminLiveTvNoTunerChannels =>
      'ಯಾವುದೇ ಟ್ಯೂನರ್ ಚಾನೆಲ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV ಫೈಲ್‌ನ ಪಾತ್ ಅಥವಾ URL. ಸರ್ವರ್ ಅದನ್ನು ಓದಿ ಅಪ್‌ಡೇಟ್‌ಗಳಿಗಾಗಿ ಪರಿಶೀಲಿಸುತ್ತದೆ. ಆ ಫೈಲ್ ಅನ್ನು ರಚಿಸುವುದು ಮತ್ತು ಅಪ್‌ಡೇಟ್ ಮಾಡುವುದು ನಿಮ್ಮ ಜವಾಬ್ದಾರಿ.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url ನಲ್ಲಿ ಖಾತೆಯನ್ನು ರಚಿಸಿ';
  }

  @override
  String get adminLiveTvSdSignIn => 'ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get adminLiveTvSdLineup => 'ಲೈನ್‌ಅಪ್';

  @override
  String get adminLiveTvSdSelectLineup =>
      'ಲೈನ್‌ಅಪ್ ಆಯ್ಕೆಮಾಡಿ. ಯಾವುದೂ ಪಟ್ಟಿಯಲ್ಲಿಲ್ಲದಿದ್ದರೆ, ನಿಮ್ಮ ಬಳಕೆದಾರ ಹೆಸರು, ಪಾಸ್ವರ್ಡ್ ಮತ್ತು ಅಂಚೆ ಕೋಡ್ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get adminLiveTvGuideDays =>
      'ಡೌನ್‌ಲೋಡ್ ಮಾಡಬೇಕಾದ ಮಾರ್ಗದರ್ಶಿ ಡೇಟಾದ ದಿನಗಳ ಸಂಖ್ಯೆ';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'ಹೆಚ್ಚಿನ ದಿನಗಳನ್ನು ಆರಿಸಿದರೆ ಮುಂದಿನ ವೇಳಾಪಟ್ಟಿಗಳನ್ನು ನಿಗದಿಪಡಿಸಬಹುದು ಮತ್ತು ಹೆಚ್ಚಿನ ಪಟ್ಟಿಗಳನ್ನು ನೋಡಬಹುದು, ಆದರೆ ಡೌನ್‌ಲೋಡ್‌ಗೆ ಹೆಚ್ಚು ಸಮಯ ಬೇಕಾಗುತ್ತದೆ. ಸ್ವಯಂಚಾಲಿತವು ಚಾನೆಲ್‌ಗಳ ಸಂಖ್ಯೆಯನ್ನು ಆಧರಿಸಿ ಮೌಲ್ಯವನ್ನು ಆರಿಸುತ್ತದೆ.';

  @override
  String get adminLiveTvRecordingPath => 'ಡೀಫಾಲ್ಟ್ ರೆಕಾರ್ಡಿಂಗ್ ಪಾತ್';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳನ್ನು ಎಲ್ಲಿ ಉಳಿಸಲಾಗುತ್ತದೆ. ಖಾಲಿಯಾಗಿದ್ದರೆ, ಸರ್ವರ್‌ನ ಪ್ರೋಗ್ರಾಂ ಡೇಟಾ ಫೋಲ್ಡರ್ ಬಳಸಲಾಗುತ್ತದೆ.';

  @override
  String get adminLiveTvStartWhenPossible => 'ಸಾಧ್ಯವಾದಾಗ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get adminLiveTvStopWhenPossible => 'ಸಾಧ್ಯವಾದಾಗ ನಿಲ್ಲಿಸಿ';

  @override
  String get adminLiveTvMinutesBefore => 'ನಿಮಿಷಗಳ ಮೊದಲು';

  @override
  String get adminLiveTvMinutesAfter => 'ನಿಮಿಷಗಳ ನಂತರ';

  @override
  String get adminLiveTvSectionGuide => 'ಮಾರ್ಗದರ್ಶಿ ಡೇಟಾ';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'ಡೀಫಾಲ್ಟ್ ರೆಕಾರ್ಡಿಂಗ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminLiveTvSectionMetadata => 'ರೆಕಾರ್ಡಿಂಗ್ ಮೆಟಾಡೇಟಾ';

  @override
  String adminUserLastActivity(String time) {
    return 'ಕೊನೆಯ ಚಟುವಟಿಕೆ $time';
  }

  @override
  String get adminCurrentPassword => 'ಪ್ರಸ್ತುತ ಪಾಸ್ವರ್ಡ್';

  @override
  String get adminChannelAccess => 'ಚಾನೆಲ್ ಪ್ರವೇಶ';

  @override
  String get adminDeviceAccess => 'ಸಾಧನ ಪ್ರವೇಶ';

  @override
  String get adminDeleteFromAllLibraries => 'ಎಲ್ಲಾ ಲೈಬ್ರರಿಗಳು';

  @override
  String get adminUserDisabledBanner =>
      'ಈ ಬಳಕೆದಾರರನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ. ಅವರು ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಲು ಅನುಮತಿಗಳ ಅಡಿಯಲ್ಲಿ \'ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ\' ಆಯ್ಕೆಯನ್ನು ಆಫ್ ಮಾಡಿ.';

  @override
  String get adminNewPasswordEmpty => 'ಹೊಸ ಪಾಸ್ವರ್ಡ್ ಖಾಲಿಯಾಗಿರಬಾರದು';

  @override
  String get adminScheduleStartBeforeEnd =>
      'ಪ್ರಾರಂಭ ಸಮಯವು ಅಂತ್ಯದ ಸಮಯಕ್ಕಿಂತ ಮೊದಲು ಇರಬೇಕು';

  @override
  String get adminDashboardAlerts => 'ಎಚ್ಚರಿಕೆಗಳು';

  @override
  String get adminSessionGoHome => 'ಮುಖಪುಟ ಪರದೆಗೆ ಹೋಗಿ';

  @override
  String get adminPlayMethodRemux => 'ರಿಮಕ್ಸ್ ಆಗುತ್ತಿದೆ';

  @override
  String get adminPlayMethodDirectStream => 'ಡೈರೆಕ್ಟ್ ಸ್ಟ್ರೀಮ್ ಆಗುತ್ತಿದೆ';

  @override
  String get adminPlayMethodDirectPlay => 'ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ಆಗುತ್ತಿದೆ';

  @override
  String get adminLogLevelTrace => 'ಟ್ರೇಸ್';

  @override
  String get adminLogLevelDebug => 'ಡೀಬಗ್';

  @override
  String get adminLogLevelInformation => 'ಮಾಹಿತಿ';

  @override
  String get adminLogLevelWarning => 'ಎಚ್ಚರಿಕೆ';

  @override
  String get adminLogLevelError => 'ದೋಷ';

  @override
  String get adminLogLevelCritical => 'ಗಂಭೀರ';

  @override
  String get adminLogLevelNone => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get adminActivityAllUsers => 'ಎಲ್ಲಾ ಬಳಕೆದಾರರು';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'ಕೊನೆಯದಾಗಿ $time ಚಾಲನೆಗೊಂಡಿದೆ, $duration ಸಮಯ ತೆಗೆದುಕೊಂಡಿದೆ.';
  }

  @override
  String get adminTaskResultFailed => 'ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminTaskResultCancelled => 'ರದ್ದುಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get adminTaskResultAborted => 'ಸರ್ವರ್ ಸ್ಥಗಿತಗೊಂಡ ಕಾರಣ ನಿಲ್ಲಿಸಲಾಗಿದೆ';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds ಸೆ';
  }

  @override
  String get adminDeleteTaskTrigger => 'ಕಾರ್ಯದ ಟ್ರಿಗರ್ ಅಳಿಸಿ';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'ಈ ಕಾರ್ಯದ ಟ್ರಿಗರ್ ಅನ್ನು ಖಚಿತವಾಗಿ ಅಳಿಸಬೇಕೇ?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'ಪ್ರತಿ $minutes ನಿಮಿಷಗಳಿಗೊಮ್ಮೆ';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'ಪ್ರತಿ $hours ಗಂಟೆಗಳಿಗೊಮ್ಮೆ';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes ನಿಮಿಷಗಳು';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ಗಂಟೆಗಳು';
  }

  @override
  String get adminTimeLimitHours => 'ಸಮಯದ ಮಿತಿ (ಗಂಟೆಗಳು)';

  @override
  String get adminTranscodingDecodingFor =>
      'ಇವುಗಳಿಗೆ ಹಾರ್ಡ್‌ವೇರ್ ಡೀಕೋಡಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminTranscodingThreadCountHelp =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಬಳಸಬಹುದಾದ ಗರಿಷ್ಠ ಥ್ರೆಡ್‌ಗಳು. ಕಡಿಮೆ ಥ್ರೆಡ್‌ಗಳು CPU ಬಳಕೆಯನ್ನು ತಗ್ಗಿಸುತ್ತವೆ, ಆದರೆ ಸುಗಮ ಪ್ಲೇಬ್ಯಾಕ್‌ಗೆ ವೇಗ ಸಾಕಾಗದಿರಬಹುದು.';

  @override
  String get adminTranscodingThreadMax => 'ಗರಿಷ್ಠ';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg ಮಾರ್ಗ';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'ಸರ್ವರ್ ಬಳಸುವ FFmpeg. ಇದನ್ನು ಇಲ್ಲಿ ಅಲ್ಲ, ಸರ್ವರ್‌ನಲ್ಲಿ ಹೊಂದಿಸಲಾಗಿದೆ.';

  @override
  String get adminTranscodingAudioSeek => 'ಆಡಿಯೋ ಸೀಕ್ ವಿಧಾನ';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS ಸ್ಟ್ರೀಮ್‌ನಲ್ಲಿ ಸೀಕ್ ಮಾಡುವಾಗ ಸರ್ವರ್ ಆಡಿಯೋವನ್ನು ನಿರ್ವಹಿಸುವ ವಿಧಾನ.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'ನಕಲಿಸಿದ ಆಡಿಯೋ ಟ್ರಿಮ್ ಮಾಡಿ';

  @override
  String get adminTranscodingTranscodeAudio => 'ಆಡಿಯೋ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಿ';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ಆಡಿಯೋಬುಕ್ ಪುನರಾರಂಭಕ್ಕೆ ಕನಿಷ್ಠ ಸಮಯ (ನಿಮಿಷಗಳು)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'ಈ ಸಮಯಕ್ಕಿಂತ ಮೊದಲು ನಿಲ್ಲಿಸಿದ ಆಡಿಯೋಬುಕ್‌ಗಳನ್ನು ಪ್ಲೇ ಮಾಡಿಲ್ಲ ಎಂದು ಪರಿಗಣಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get adminResumeAudiobookRemaining =>
      'ಆಡಿಯೋಬುಕ್ ಪುನರಾರಂಭಿಸಲು ಬಾಕಿ ನಿಮಿಷಗಳು';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'ಇದಕ್ಕಿಂತ ಕಡಿಮೆ ನಿಮಿಷಗಳು ಬಾಕಿ ಇರುವಾಗ ನಿಲ್ಲಿಸಿದ ಆಡಿಯೋಬುಕ್‌ಗಳನ್ನು ಪ್ಲೇ ಮಾಡಲಾಗಿದೆ ಎಂದು ಪರಿಗಣಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get adminBrandingSplashSection => 'ಸ್ಪ್ಲ್ಯಾಶ್ ಸ್ಕ್ರೀನ್';

  @override
  String get adminBrandingSectionWebClient => 'ವೆಬ್ ಕ್ಲೈಂಟ್';

  @override
  String get adminBrandingSplashSizeHint =>
      'ಕಸ್ಟಮ್ ಚಿತ್ರಗಳು 16x9 ಆಕಾರ ಅನುಪಾತದಲ್ಲಿ ಮತ್ತು ಕನಿಷ್ಠ 1920x1080 ಗಾತ್ರದಲ್ಲಿರಬೇಕು.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'ಸರ್ವರ್ ವಿಳಾಸದ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'ರಿಮೋಟ್ ಪ್ರವೇಶ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP ಪ್ರೋಟೋಕಾಲ್‌ಗಳು';

  @override
  String get adminNetworkingSectionDiscovery => 'ನೆಟ್‌ವರ್ಕ್ ಪತ್ತೆ';

  @override
  String get adminNetworkingSectionFirewall =>
      'ಫೈರ್‌ವಾಲ್ ಮತ್ತು ಪ್ರಾಕ್ಸಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminNetworkingLocalHttpPort => 'ಸ್ಥಳೀಯ HTTP ಪೋರ್ಟ್ ಸಂಖ್ಯೆ';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP ಸರ್ವರ್‌ನ TCP ಪೋರ್ಟ್ ಸಂಖ್ಯೆ.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS ಪೋರ್ಟ್‌ನಲ್ಲಿ ಸಂಪರ್ಕಗಳನ್ನು ಸ್ವೀಕರಿಸಿ. ಇದು ಕಾರ್ಯನಿರ್ವಹಿಸಲು ಮಾನ್ಯವಾದ ಪ್ರಮಾಣಪತ್ರವನ್ನೂ ಹೊಂದಿಸಿರಬೇಕು.';

  @override
  String get adminNetworkingLocalHttpsPort => 'ಸ್ಥಳೀಯ HTTPS ಪೋರ್ಟ್ ಸಂಖ್ಯೆ';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS ಸರ್ವರ್‌ನ TCP ಪೋರ್ಟ್ ಸಂಖ್ಯೆ.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'ಸರ್ವರ್ URL ಗೆ ಸಬ್‌ಡೈರೆಕ್ಟರಿಯನ್ನು ಸೇರಿಸುತ್ತದೆ, ಉದಾಹರಣೆಗೆ https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress =>
      'ಸ್ಥಳೀಯ ನೆಟ್‌ವರ್ಕ್ ವಿಳಾಸಕ್ಕೆ ಬೈಂಡ್ ಮಾಡಿ';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP ಸರ್ವರ್‌ನ ಸ್ಥಳೀಯ IP ವಿಳಾಸವನ್ನು ಬದಲಾಯಿಸುತ್ತದೆ. ಎಲ್ಲಾ ವಿಳಾಸಗಳಿಗೆ ಬೈಂಡ್ ಮಾಡಲು ಖಾಲಿ ಬಿಡಿ. ಬದಲಾವಣೆಗೆ ಮರುಪ್ರಾರಂಭ ಅಗತ್ಯ.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'ಬ್ಯಾಂಡ್‌ವಿಡ್ತ್ ಮತ್ತು ರಿಮೋಟ್ ಪ್ರವೇಶ ಮಿತಿಗಳಿಗಾಗಿ ಸ್ಥಳೀಯ ಎಂದು ಪರಿಗಣಿಸಲಾಗುವ ನೆಟ್‌ವರ್ಕ್‌ಗಳ IP ವಿಳಾಸಗಳು ಅಥವಾ IP/ನೆಟ್‌ಮಾಸ್ಕ್ ನಮೂದುಗಳು. ಎಲ್ಲಾ RFC1918 ವಿಳಾಸಗಳನ್ನು ಸ್ಥಳೀಯ ಎಂದು ಪರಿಗಣಿಸಲು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'ಈ ಸರ್ವರ್‌ನ ಮುಂದಿರುವ ಪ್ರಾಕ್ಸಿಗಳ IP ವಿಳಾಸಗಳು ಅಥವಾ ಹೋಸ್ಟ್ ಹೆಸರುಗಳು. X-Forwarded-For ಹೆಡರ್‌ಗಳನ್ನು ಓದಲು ಇದು ಅಗತ್ಯವಿದೆ. ಬದಲಾವಣೆಗೆ ಮರುಪ್ರಾರಂಭ ಅಗತ್ಯ.';

  @override
  String get adminNetworkingCustomCertPath => 'ಕಸ್ಟಮ್ SSL ಪ್ರಮಾಣಪತ್ರದ ಮಾರ್ಗ';

  @override
  String get adminNetworkingCertPathHelp =>
      'ಕಸ್ಟಮ್ ಡೊಮೇನ್‌ನಲ್ಲಿ TLS ಗಾಗಿ ಪ್ರಮಾಣಪತ್ರ ಮತ್ತು ಖಾಸಗಿ ಕೀ ಹೊಂದಿರುವ PKCS #12 ಫೈಲ್‌ನ ಮಾರ್ಗ.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'ನಿಮ್ಮ ಪ್ರಮಾಣಪತ್ರಕ್ಕೆ ಪಾಸ್ವರ್ಡ್ ಅಗತ್ಯವಿದ್ದರೆ ಅದನ್ನು ನಮೂದಿಸಿ.';

  @override
  String get adminNetworkingAllowRemote =>
      'ಈ ಸರ್ವರ್‌ಗೆ ರಿಮೋಟ್ ಸಂಪರ್ಕಗಳನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'ಆಫ್ ಆಗಿದ್ದಾಗ, ಎಲ್ಲಾ ರಿಮೋಟ್ ಸಂಪರ್ಕಗಳನ್ನು ನಿರ್ಬಂಧಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'ರಿಮೋಟ್ ನೆಟ್‌ವರ್ಕ್‌ಗಳ IP ವಿಳಾಸಗಳು ಅಥವಾ IP/ನೆಟ್‌ಮಾಸ್ಕ್ ನಮೂದುಗಳು. ಎಲ್ಲಾ ರಿಮೋಟ್ ವಿಳಾಸಗಳನ್ನು ಅನುಮತಿಸಲು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'ರಿಮೋಟ್ IP ವಿಳಾಸ ಫಿಲ್ಟರ್ ಮೋಡ್';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'ಸ್ಥಳೀಯ HTTP ಪೋರ್ಟ್‌ಗೆ ಮ್ಯಾಪ್ ಮಾಡಲಾದ ಸಾರ್ವಜನಿಕ ಪೋರ್ಟ್.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'ಸ್ಥಳೀಯ HTTPS ಪೋರ್ಟ್‌ಗೆ ಮ್ಯಾಪ್ ಮಾಡಲಾದ ಸಾರ್ವಜನಿಕ ಪೋರ್ಟ್.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'ಸ್ವಯಂ ಪತ್ತೆ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'UDP ಪೋರ್ಟ್ 7359 ನಲ್ಲಿ ಈ ಸರ್ವರ್ ಅನ್ನು ಹುಡುಕಲು ಅಪ್ಲಿಕೇಶನ್‌ಗಳಿಗೆ ಅನುಮತಿಸುತ್ತದೆ.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'ಆಂತರಿಕ ಮತ್ತು ಬಾಹ್ಯ ಪ್ರವೇಶಕ್ಕಾಗಿ ಒಂದೇ ಪ್ರಕಟಿತ ಸರ್ವರ್ URI ಬಳಸಿ';

  @override
  String get adminNetworkingPublishedUri => 'ಪ್ರಕಟಿತ ಸರ್ವರ್ URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'ಇಂಟರ್‌ಫೇಸ್ ಅಥವಾ ಕ್ಲೈಂಟ್ IP ವಿಳಾಸದ ಆಧಾರದ ಮೇಲೆ ಸರ್ವರ್ ನೀಡುವ URI ಅನ್ನು ಬದಲಾಯಿಸುತ್ತದೆ.';

  @override
  String get adminNetworkingInternalUri => 'ಆಂತರಿಕ URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'ಆಂತರಿಕ ಪ್ರವೇಶಕ್ಕಾಗಿ ಪ್ರಕಟಿತ ಸರ್ವರ್ URI.';

  @override
  String get adminNetworkingExternalUri => 'ಬಾಹ್ಯ URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'ಬಾಹ್ಯ ಪ್ರವೇಶಕ್ಕಾಗಿ ಪ್ರಕಟಿತ ಸರ್ವರ್ URI.';

  @override
  String get adminNetworkingOtherPublishedUris => 'ಇತರ ಪ್ರಕಟಿತ URI ಗಳು';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'ಒಂದು ಸಬ್‌ನೆಟ್ ಅಥವಾ ಇಂಟರ್‌ಫೇಸ್‌ಗಾಗಿ URI ಗಳು, subnet=URI ರೂಪದಲ್ಲಿ ನಮೂದಿಸಿ.';

  @override
  String get adminBackupsHelp =>
      'ನಿಮ್ಮ ಸರ್ವರ್‌ನ ಸ್ನ್ಯಾಪ್‌ಶಾಟ್‌ಗಳನ್ನು ರಚಿಸಿ ಮತ್ತು ಮರುಸ್ಥಾಪಿಸಿ. ಇವುಗಳಲ್ಲಿ ಡೇಟಾಬೇಸ್, ಮೆಟಾಡೇಟಾ, ಉಪಶೀರ್ಷಿಕೆಗಳು ಮತ್ತು ಟ್ರಿಕ್‌ಪ್ಲೇ ಚಿತ್ರಗಳು ಇರಬಹುದು.';

  @override
  String get adminBackupDisclaimer =>
      'ನಿಮ್ಮ ಲೈಬ್ರರಿಯ ಗಾತ್ರಕ್ಕೆ ಅನುಗುಣವಾಗಿ, ಬ್ಯಾಕಪ್ ಮಾಡಲು ಸ್ವಲ್ಪ ಸಮಯ ತೆಗೆದುಕೊಳ್ಳಬಹುದು.';

  @override
  String get adminBackupTasksWarningTitle => 'ನಿಗದಿತ ಕಾರ್ಯಗಳು ಚಾಲನೆಯಲ್ಲಿವೆ';

  @override
  String get adminBackupTasksWarning =>
      'ಬ್ಯಾಕಪ್ ರಚಿಸುವ ಮೊದಲು ಈ ಕಾರ್ಯಗಳನ್ನು ನಿಲ್ಲಿಸಿ ಅಥವಾ ಅವು ಪೂರ್ಣಗೊಳ್ಳುವವರೆಗೆ ಕಾಯಿರಿ.';

  @override
  String get adminBackupArchiveNotFound =>
      'ಸರ್ವರ್‌ಗೆ ಈ ಬ್ಯಾಕಪ್ ಆರ್ಕೈವ್ ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get adminRestoreInProgress => 'ಮರುಸ್ಥಾಪನೆ ಪ್ರಗತಿಯಲ್ಲಿದೆ';

  @override
  String get adminRestoreWaitingForServer =>
      'ಸರ್ವರ್ ಮರಳಿ ಸಕ್ರಿಯಗೊಳ್ಳಲು ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ.';

  @override
  String get adminRestoreSucceeded => 'ಮರುಸ್ಥಾಪನೆ ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get adminLogWatch => 'ವೀಕ್ಷಿಸಿ';

  @override
  String get adminLogStopWatching => 'ನೋಡುವುದನ್ನು ನಿಲ್ಲಿಸಿ';

  @override
  String get adminPluginInstallConfirmTitle =>
      'ಪ್ಲಗಿನ್ ಇನ್‌ಸ್ಟಾಲೇಶನ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get adminPluginInstallDisclaimer =>
      'ಮೂರನೇ ವ್ಯಕ್ತಿಯ ಪ್ಲಗಿನ್ ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡುವುದರಿಂದ ಅಪಾಯವಿದೆ. ಇದರಲ್ಲಿ ಅಸ್ಥಿರ ಅಥವಾ ಹಾನಿಕಾರಕ ಕೋಡ್ ಇರಬಹುದು ಮತ್ತು ಇದು ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಾಗಬಹುದು. ನೀವು ನಂಬುವ ಡೆವಲಪರ್‌ಗಳ ಪ್ಲಗಿನ್‌ಗಳನ್ನು ಮಾತ್ರ ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿ; ಬಾಹ್ಯ ಸೇವೆಗಳನ್ನು ಸಂಪರ್ಕಿಸುವುದು, ಲೈಬ್ರರಿ ಸ್ಕ್ಯಾನ್‌ಗಳನ್ನು ನಿಧಾನಗೊಳಿಸುವುದು ಅಥವಾ ಹಿನ್ನೆಲೆ ಕಾರ್ಯಗಳನ್ನು ಸೇರಿಸುವಂತಹ ಕೆಲಸಗಳನ್ನು ಅವು ಮಾಡಬಹುದು ಎಂಬುದನ್ನು ತಿಳಿದಿರಿ.';

  @override
  String get adminGroupOverview => 'ಅವಲೋಕನ';

  @override
  String get adminGroupLibrary => 'ಲೈಬ್ರರಿ';

  @override
  String get adminGroupPlayback => 'ಪ್ಲೇಬ್ಯಾಕ್';

  @override
  String get adminGroupPeople => 'ಜನರು';

  @override
  String get adminGroupSystem => 'ಸಿಸ್ಟಂ';

  @override
  String get adminAreasLabel => 'ನಿರ್ವಹಣಾ ವಿಭಾಗಗಳು';

  @override
  String get adminPagesLabel => 'ಪುಟಗಳು';

  @override
  String get adminPageDescDashboard =>
      'ಸರ್ವರ್ ಸ್ಥಿತಿ, ಸೆಷನ್‌ಗಳು ಮತ್ತು ಇತ್ತೀಚಿನ ಚಟುವಟಿಕೆ';

  @override
  String get adminPageDescAnalytics =>
      'ಲೈಬ್ರರಿ ಗಾತ್ರಗಳು, ಕೋಡೆಕ್‌ಗಳು ಮತ್ತು ಫಾರ್ಮ್ಯಾಟ್‌ಗಳು';

  @override
  String get adminPageDescActivity => 'ಸರ್ವರ್‌ನಲ್ಲಿ ನಡೆದ ಎಲ್ಲಾ ಘಟನೆಗಳು';

  @override
  String get adminPageDescTasks =>
      'ಸ್ಕ್ಯಾನ್‌ಗಳು, ಶುಚಿಗೊಳಿಸುವಿಕೆ ಮತ್ತು ಅವುಗಳ ಟ್ರಿಗರ್‌ಗಳು';

  @override
  String get adminPageDescLibraries =>
      'ಫೋಲ್ಡರ್‌ಗಳು, ಸ್ಕ್ಯಾನರ್‌ಗಳು ಮತ್ತು ಮೆಟಾಡೇಟಾ ಫೆಚರ್‌ಗಳು';

  @override
  String get adminPageDescDisplay => 'ಬಳಕೆದಾರರಿಗೆ ಲೈಬ್ರರಿಗಳು ಕಾಣಿಸುವ ರೀತಿ';

  @override
  String get adminPageDescMetadata => 'ಡೀಫಾಲ್ಟ್ ಭಾಷೆ, ದೇಶ ಮತ್ತು ಚಿತ್ರಗಳು';

  @override
  String get adminPageDescNfo => 'Kodi NFO ಓದುವಿಕೆ ಮತ್ತು ಉಳಿಸುವಿಕೆ';

  @override
  String get adminPageDescLiveTv =>
      'ಟ್ಯೂನರ್‌ಗಳು, ಮಾರ್ಗದರ್ಶಿ ಡೇಟಾ ಮತ್ತು ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get adminPageDescTranscoding =>
      'ಹಾರ್ಡ್‌ವೇರ್ ವೇಗವರ್ಧನೆ, ಎನ್‌ಕೋಡರ್‌ಗಳು, ಟೋನ್ ಮ್ಯಾಪಿಂಗ್';

  @override
  String get adminPageDescResume =>
      'ಐಟಂಗಳನ್ನು ಪ್ರಾರಂಭಿಸಿದವು ಅಥವಾ ಪ್ಲೇ ಮಾಡಿದವು ಎಂದು ಪರಿಗಣಿಸುವ ಸಮಯ';

  @override
  String get adminPageDescStreaming => 'ರಿಮೋಟ್ ಬಿಟ್‌ರೇಟ್ ಮಿತಿ';

  @override
  String get adminPageDescTrickplay => 'ಸೀಕ್ ಪೂರ್ವವೀಕ್ಷಣೆ ಥಂಬ್‌ನೇಲ್‌ಗಳು';

  @override
  String get adminPageDescUsers => 'ಖಾತೆಗಳು, ಪ್ರವೇಶ ಮತ್ತು ಪೋಷಕರ ನಿಯಂತ್ರಣ';

  @override
  String get adminPageDescDevices =>
      'ಸೈನ್ ಇನ್ ಮಾಡಿದ ಸಾಧನಗಳು ಮತ್ತು ಅವುಗಳ ಹೆಸರುಗಳು';

  @override
  String get adminPageDescApiKeys =>
      'ಅಪ್ಲಿಕೇಶನ್‌ಗಳು ಮತ್ತು ಸ್ಕ್ರಿಪ್ಟ್‌ಗಳಿಗಾಗಿ ಕೀಗಳು';

  @override
  String get adminPageDescSettings =>
      'ಸರ್ವರ್ ಹೆಸರು, ಭಾಷೆ, ಮಾರ್ಗಗಳು, ಕಾರ್ಯಕ್ಷಮತೆ';

  @override
  String get adminPageDescBranding =>
      'ಲಾಗಿನ್ ಸಂದೇಶ, ಕಸ್ಟಮ್ CSS, ಸ್ಪ್ಲ್ಯಾಶ್ ಸ್ಕ್ರೀನ್';

  @override
  String get adminPageDescNetworking =>
      'ಪೋರ್ಟ್‌ಗಳು, HTTPS, LAN ಮತ್ತು ರಿಮೋಟ್ ಪ್ರವೇಶ';

  @override
  String get adminPageDescPlugins =>
      'ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿದ ಪ್ಲಗಿನ್‌ಗಳು ಮತ್ತು ಕ್ಯಾಟಲಾಗ್';

  @override
  String get adminPageDescRepositories => 'ಪ್ಲಗಿನ್‌ಗಳ ಮೂಲಗಳು';

  @override
  String get adminPageDescBackups =>
      'ಸರ್ವರ್ ಬ್ಯಾಕಪ್‌ಗಳನ್ನು ರಚಿಸಿ ಮತ್ತು ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get adminPageDescLogs => 'ಸರ್ವರ್ ಲಾಗ್ ಫೈಲ್‌ಗಳು';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಹುಡುಕಿ';
  }

  @override
  String get adminSearchNoResults => 'ಯಾವುದೇ ಸೆಟ್ಟಿಂಗ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗಲಿಲ್ಲ';

  @override
  String get adminSearchClear => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get adminUnsavedChanges => 'ಉಳಿಸದ ಬದಲಾವಣೆಗಳು';

  @override
  String get adminDiscard => 'ತ್ಯಜಿಸಿ';

  @override
  String get adminLeaveTitle => 'ಉಳಿಸದ ಬದಲಾವಣೆಗಳನ್ನು ತ್ಯಜಿಸಬೇಕೇ?';

  @override
  String get adminLeaveMessage =>
      'ಈ ಪುಟದಲ್ಲಿನ ಬದಲಾವಣೆಗಳನ್ನು ಇನ್ನೂ ಉಳಿಸಲಾಗಿಲ್ಲ.';

  @override
  String get adminKeepEditing => 'ಸಂಪಾದಿಸುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get adminDashboardLoadFailed => 'ಡ್ಯಾಶ್‌ಬೋರ್ಡ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminMediaOverview => 'ಮಾಧ್ಯಮ ಅವಲೋಕನ';

  @override
  String get adminMediaTotalsError =>
      'ಸರ್ವರ್ ಮೀಡಿಯಾ ಮೊತ್ತವನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get adminMediaOverviewSubtitle =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಎಷ್ಟು ವಿಷಯವಿದೆ ಎಂಬುದರ ಕುರಿತು ತ್ವರಿತ ಓದುವಿಕೆ.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'ಪ್ಲಗಿನ್ ನವೀಕರಣಗಳು ಲಭ್ಯವಿವೆ: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'ಮರುಪ್ರಾರಂಭ ಅಗತ್ಯವಿರುವ ಪ್ಲಗಿನ್‌ಗಳು: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'ವಿಫಲವಾದ ನಿಗದಿತ ಕಾರ್ಯಗಳು: $count';
  }

  @override
  String get analyticsMediaDistribution => 'ಮಾಧ್ಯಮ ವಿತರಣೆ';

  @override
  String get analyticsVideoCodecs => 'ವೀಡಿಯೊ ಕೋಡೆಕ್‌ಗಳು';

  @override
  String get analyticsAudioCodecs => 'ಆಡಿಯೋ ಕೋಡೆಕ್‌ಗಳು';

  @override
  String get analyticsContainers => 'ಕಂಟೈನರ್ಗಳು';

  @override
  String get analyticsTopGenres => 'ಉನ್ನತ ಪ್ರಕಾರಗಳು';

  @override
  String get analyticsReleaseYears => 'ಬಿಡುಗಡೆಯ ವರ್ಷಗಳು';

  @override
  String get analyticsContentRatings => 'ವಿಷಯ ರೇಟಿಂಗ್‌ಗಳು';

  @override
  String get analyticsRuntimeBuckets => 'ರನ್ಟೈಮ್ ಬಕೆಟ್ಗಳು';

  @override
  String get analyticsFileFormats => 'ಫೈಲ್ ಸ್ವರೂಪಗಳು';

  @override
  String get analyticsNoData => 'ಯಾವುದೇ ಡೇಟಾ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get adminServerInfo => 'ಸರ್ವರ್ ಮಾಹಿತಿ';

  @override
  String get adminRestartPending => 'ಮರುಪ್ರಾರಂಭಿಸಲು ಬಾಕಿಯಿದೆ';

  @override
  String get adminServerPaths => 'ಸರ್ವರ್ ಮಾರ್ಗಗಳು';

  @override
  String get adminServerActions => 'ಸರ್ವರ್ ಕ್ರಿಯೆಗಳು';

  @override
  String get adminRestartServer => 'ಸರ್ವರ್ ಅನ್ನು ಮರುಪ್ರಾರಂಭಿಸಿ';

  @override
  String get adminShutdownServer => 'ಸ್ಥಗಿತಗೊಳಿಸುವ ಸರ್ವರ್';

  @override
  String get adminLibraryScanStarted => 'ಲೈಬ್ರರಿ ಸ್ಕ್ಯಾನ್ ಪ್ರಾರಂಭಿಸಲಾಗಿದೆ';

  @override
  String errorGeneric(String error) {
    return 'ದೋಷ: $error';
  }

  @override
  String get adminServerRebootInProgress => 'ಸರ್ವರ್ ರೀಬೂಟ್ ಪ್ರಗತಿಯಲ್ಲಿದೆ';

  @override
  String get adminServerRebootMessage =>
      'ಸರ್ವರ್ ರೀಬೂಟ್ ಪ್ರಗತಿಯಲ್ಲಿದೆ, ದಯವಿಟ್ಟು ಮರುಪ್ರಾರಂಭಿಸಿ Moonfin';

  @override
  String get adminActiveSessions => 'ಸಕ್ರಿಯ ಅವಧಿಗಳು';

  @override
  String get adminSessionsLoadFailed => 'ಸೆಶನ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminNoActiveSessions => 'ಯಾವುದೇ ಸಕ್ರಿಯ ಅವಧಿಗಳಿಲ್ಲ';

  @override
  String get adminRecentActivity => 'ಇತ್ತೀಚಿನ ಚಟುವಟಿಕೆ';

  @override
  String get adminNoRecentActivity => 'ಯಾವುದೇ ಇತ್ತೀಚಿನ ಚಟುವಟಿಕೆ ಇಲ್ಲ';

  @override
  String adminCommandFailed(String error) {
    return 'ಆದೇಶ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminSendMessage => 'ಸಂದೇಶ ಕಳುಹಿಸಿ';

  @override
  String get adminMessageTextHint => 'ಸಂದೇಶ ಪಠ್ಯ';

  @override
  String get adminSetVolume => 'ವಾಲ್ಯೂಮ್ ಹೊಂದಿಸಿ';

  @override
  String get sessionPrev => 'ಹಿಂದಿನ';

  @override
  String get sessionRewind => 'ರಿವೈಂಡ್';

  @override
  String get sessionForward => 'ಮುಂದಕ್ಕೆ';

  @override
  String get sessionNext => 'ಮುಂದೆ';

  @override
  String get sessionVolumeDown => 'ಸಂಪುಟ -';

  @override
  String get sessionVolumeUp => 'ಸಂಪುಟ +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'ಈಗ ಪ್ಲೇ ಆಗುತ್ತಿದೆ';

  @override
  String get volume => 'ವಾಲ್ಯೂಮ್';

  @override
  String get actions => 'ಕ್ರಿಯೆಗಳು';

  @override
  String get videoCodec => 'ವೀಡಿಯೊ ಕೋಡೆಕ್';

  @override
  String get audioCodec => 'ಆಡಿಯೋ ಕೋಡೆಕ್';

  @override
  String get hwAccel => 'HW ವೇಗವರ್ಧನೆ';

  @override
  String get completion => 'ಪೂರ್ಣಗೊಳಿಸುವಿಕೆ';

  @override
  String get adminClearDates => 'ದಿನಾಂಕಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get adminActivitySeverityAll => 'ಎಲ್ಲಾ ತೀವ್ರತೆಗಳು';

  @override
  String get adminActivityDateRange => 'ದಿನಾಂಕ ವ್ಯಾಪ್ತಿ';

  @override
  String adminActivityLoadFailed(String error) {
    return 'ಚಟುವಟಿಕೆ ಲಾಗ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminNoActivityEntries => 'ಯಾವುದೇ ಚಟುವಟಿಕೆ ನಮೂದುಗಳಿಲ್ಲ';

  @override
  String get adminEditDeviceName => 'ಸಾಧನದ ಹೆಸರನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get adminCustomName => 'ಕಸ್ಟಮ್ ಹೆಸರು';

  @override
  String get adminDeviceNameUpdated => 'ಸಾಧನದ ಹೆಸರನ್ನು ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ಸಾಧನವನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminDeleteDevice => 'ಸಾಧನವನ್ನು ಅಳಿಸಿ';

  @override
  String get adminDeviceDeleted => 'ಸಾಧನವನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ಸಾಧನವನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\"$name\" ಸಾಧನವನ್ನು ತೆಗೆದುಹಾಕುವುದೇ? ಬಳಕೆದಾರರು ಈ ಸಾಧನದಲ್ಲಿ ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಬೇಕಾಗುತ್ತದೆ.';
  }

  @override
  String get adminDeleteAllDevices => 'ಎಲ್ಲಾ ಸಾಧನಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count ಸಾಧನಗಳನ್ನು ತೆಗೆದುಹಾಕುವುದೇ? ಪ್ರಭಾವಿತ ಬಳಕೆದಾರರು ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಬೇಕಾಗುತ್ತದೆ. ನಿಮ್ಮ ಪ್ರಸ್ತುತ ಸಾಧನಕ್ಕೆ ಇದು ಪರಿಣಾಮ ಬೀರುವುದಿಲ್ಲ.';
  }

  @override
  String get adminDevicesDeletedAll => 'ಸಾಧನಗಳನ್ನು ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'ಕೆಲವು ಸಾಧನಗಳನ್ನು ತೆಗೆದುಹಾಕಲಾಗಿದೆ; $count ಅನ್ನು ತೆಗೆದುಹಾಕಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';
  }

  @override
  String get adminDevicesLoadFailed => 'ಸಾಧನಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminSearchDevices => 'ಸಾಧನಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get adminThisDevice => 'ಈ ಸಾಧನ';

  @override
  String get adminEditName => 'ಹೆಸರು ಸಂಪಾದಿಸಿ';

  @override
  String get adminLibrariesLoadFailed => 'ಲೈಬ್ರರಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminNoLibraries => 'ಯಾವುದೇ ಗ್ರಂಥಾಲಯಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get adminScanAllLibraries => 'ಎಲ್ಲಾ ಲೈಬ್ರರಿಗಳನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get adminAddLibrary => 'ಲೈಬ್ರರಿ ಸೇರಿಸಿ';

  @override
  String adminScanFailed(String error) {
    return 'ಸ್ಕ್ಯಾನ್ ಪ್ರಾರಂಭಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminRenameLibrary => 'ಲೈಬ್ರರಿಯನ್ನು ಮರುಹೆಸರಿಸಿ';

  @override
  String get adminNewName => 'ಹೊಸ ಹೆಸರು';

  @override
  String adminLibraryRenamed(String name) {
    return 'ಲೈಬ್ರರಿಯನ್ನು \"$name\" ಎಂದು ಮರುಹೆಸರಿಸಲಾಗಿದೆ';
  }

  @override
  String adminRenameFailed(String error) {
    return 'ಮರುಹೆಸರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminDeleteLibrary => 'ಲೈಬ್ರರಿ ಅಳಿಸಿ';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" ಲೈಬ್ರರಿಯನ್ನು ಅಳಿಸಲಾಗಿದೆ';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'ಲೈಬ್ರರಿಯನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'ಪಥವನ್ನು ಸೇರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminRemovePath => 'ಮಾರ್ಗವನ್ನು ತೆಗೆದುಹಾಕಿ';

  @override
  String adminRemovePathConfirm(String path) {
    return 'ಈ ಲೈಬ್ರರಿಯಿಂದ \"$path\" ಅನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'ಪಥವನ್ನು ತೆಗೆದುಹಾಕಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'ಲೈಬ್ರರಿಯನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminNoMediaPaths =>
      'ಯಾವುದೇ ಮಾಧ್ಯಮ ಮಾರ್ಗಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get adminAddPath => 'ಮಾರ್ಗವನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminBrowseFilesystem => 'ಸರ್ವರ್ ಫೈಲ್ ಸಿಸ್ಟಮ್ ಅನ್ನು ಬ್ರೌಸ್ ಮಾಡಿ:';

  @override
  String get adminPreferredMetadataLanguage => 'ಆದ್ಯತೆಯ ಮೆಟಾಡೇಟಾ ಭಾಷೆ';

  @override
  String get adminMetadataLanguageHint => 'ಉದಾ. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'ಮೆಟಾಡೇಟಾ ದೇಶದ ಕೋಡ್';

  @override
  String get adminMetadataCountryHint => 'ಉದಾ. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'ಪಥಗಳು';

  @override
  String get adminLibraryTabOptions => 'ಆಯ್ಕೆಗಳು';

  @override
  String get adminLibraryTabDownloaders => 'ಡೌನ್‌ಲೋಡರ್‌ಗಳು';

  @override
  String get adminLibMetadataSavers => 'ಮೆಟಾಡೇಟಾ ಸೇವರ್‌ಗಳು';

  @override
  String get adminLibSubtitleDownloaders => 'ಉಪಶೀರ್ಷಿಕೆ ಡೌನ್‌ಲೋಡರ್‌ಗಳು';

  @override
  String get adminLibLyricDownloaders => 'ಸಾಹಿತ್ಯ ಡೌನ್‌ಲೋಡರ್‌ಗಳು';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'ಮೆಟಾಡೇಟಾ ಡೌನ್‌ಲೋಡರ್‌ಗಳು: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'ಚಿತ್ರ ಫೆಚರ್‌ಗಳು: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'ಈ ಸರ್ವರ್ ಈ ಲೈಬ್ರರಿ ಪ್ರಕಾರಕ್ಕೆ ಯಾವುದೇ ಡೌನ್‌ಲೋಡರ್‌ಗಳನ್ನು ಒದಗಿಸುವುದಿಲ್ಲ.';

  @override
  String get adminLibrarySectionGeneral => 'ಸಾಮಾನ್ಯ';

  @override
  String get adminLibrarySectionMetadata => 'ಮೆಟಾಡೇಟಾ';

  @override
  String get adminLibrarySectionEmbedded => 'ಎಂಬೆಡೆಡ್ ಮಾಹಿತಿ';

  @override
  String get adminLibrarySectionSubtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get adminLibrarySectionImages => 'ಚಿತ್ರಗಳು';

  @override
  String get adminLibrarySectionSeries => 'ಸರಣಿಗಳು';

  @override
  String get adminLibrarySectionMusic => 'ಸಂಗೀತ';

  @override
  String get adminLibrarySectionMovies => 'ಚಲನಚಿತ್ರಗಳು';

  @override
  String get adminLibRealtimeMonitor =>
      'ನೈಜ-ಸಮಯದ ಮೇಲ್ವಿಚಾರಣೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ಫೈಲ್ ಬದಲಾವಣೆಗಳನ್ನು ಪತ್ತೆ ಮಾಡಿ ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಿ.';

  @override
  String get adminLibEnablePhotos => 'ಫೋಟೋಗಳನ್ನು ಪ್ರದರ್ಶಿಸಿ';

  @override
  String get adminLibSaveLocalMetadata =>
      'ಕಲಾಕೃತಿಯನ್ನು ಮಾಧ್ಯಮ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಉಳಿಸಿ';

  @override
  String get adminLibRefreshInterval => 'ಸ್ವಯಂಚಾಲಿತ ಮೆಟಾಡೇಟಾ ರಿಫ್ರೆಶ್';

  @override
  String get adminLibRefreshNever => 'ಎಂದಿಗೂ ಇಲ್ಲ';

  @override
  String get adminLibDefault => 'ಡೀಫಾಲ್ಟ್';

  @override
  String get adminLibDisplayTitle => 'ಪ್ರದರ್ಶನ';

  @override
  String get adminLibDisplaySection => 'ಲೈಬ್ರರಿ ಪ್ರದರ್ಶನ';

  @override
  String get adminLibFolderView =>
      'ಸರಳ ಮಾಧ್ಯಮ ಫೋಲ್ಡರ್‌ಗಳನ್ನು ತೋರಿಸಲು ಫೋಲ್ಡರ್ ವೀಕ್ಷಣೆಯನ್ನು ಪ್ರದರ್ಶಿಸಿ';

  @override
  String get adminLibSpecialsInSeasons =>
      'ವಿಶೇಷ ಸಂಚಿಕೆಗಳನ್ನು ಅವು ಪ್ರಸಾರವಾದ ಸೀಸನ್‌ಗಳಲ್ಲಿ ಪ್ರದರ್ಶಿಸಿ';

  @override
  String get adminLibGroupMovies => 'ಚಲನಚಿತ್ರಗಳನ್ನು ಸಂಗ್ರಹಣೆಗಳಾಗಿ ಗುಂಪು ಮಾಡಿ';

  @override
  String get adminLibGroupShows => 'ಶೋಗಳನ್ನು ಸಂಗ್ರಹಣೆಗಳಾಗಿ ಗುಂಪು ಮಾಡಿ';

  @override
  String get adminLibExternalSuggestions => 'ಸಲಹೆಗಳಲ್ಲಿ ಬಾಹ್ಯ ವಿಷಯವನ್ನು ತೋರಿಸಿ';

  @override
  String get adminLibDateAddedSection => 'ಸೇರಿಸಿದ ದಿನಾಂಕದ ವರ್ತನೆ';

  @override
  String get adminLibDateAddedLabel => 'ಸೇರಿಸಿದ ದಿನಾಂಕವನ್ನು ಇಲ್ಲಿಂದ ಬಳಸಿ';

  @override
  String get adminLibDateAddedImport => 'ಲೈಬ್ರರಿಗೆ ಸ್ಕ್ಯಾನ್ ಮಾಡಿದ ದಿನಾಂಕ';

  @override
  String get adminLibDateAddedFile => 'ಫೈಲ್ ರಚಿಸಲಾದ ದಿನಾಂಕ';

  @override
  String get adminLibMetadataTitle => 'ಮೆಟಾಡೇಟಾ ಮತ್ತು ಚಿತ್ರಗಳು';

  @override
  String get adminLibMetadataLangSection => 'ಆದ್ಯತೆಯ ಮೆಟಾಡೇಟಾ ಭಾಷೆ';

  @override
  String get adminLibChaptersSection => 'ಅಧ್ಯಾಯಗಳು';

  @override
  String get adminLibDummyChapterDuration => 'ಡಮ್ಮಿ ಅಧ್ಯಾಯದ ಅವಧಿ (ಸೆಕೆಂಡುಗಳು)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'ಅಧ್ಯಾಯಗಳಿಲ್ಲದ ಮಾಧ್ಯಮಕ್ಕಾಗಿ ರಚಿಸಲಾದ ಅಧ್ಯಾಯಗಳ ಉದ್ದ. ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲು 0 ಗೆ ಹೊಂದಿಸಿ.';

  @override
  String get adminLibChapterImageResolution => 'ಅಧ್ಯಾಯ ಚಿತ್ರದ ರೆಸಲ್ಯೂಶನ್';

  @override
  String get adminLibNfoTitle => 'NFO ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminLibNfoHelp =>
      'NFO ಮೆಟಾಡೇಟಾ Kodi ಮತ್ತು ಅಂತಹುದೇ ಕ್ಲೈಂಟ್‌ಗಳೊಂದಿಗೆ ಹೊಂದಿಕೊಳ್ಳುತ್ತದೆ. ಈ ಸೆಟ್ಟಿಂಗ್‌ಗಳು NFO ಮೆಟಾಡೇಟಾವನ್ನು ಉಳಿಸುವ ಎಲ್ಲಾ ಲೈಬ್ರರಿಗಳಿಗೆ ಅನ್ವಯಿಸುತ್ತವೆ.';

  @override
  String get adminLibKodiUser =>
      'NFO ಫೈಲ್‌ಗಳಲ್ಲಿ ವೀಕ್ಷಣಾ ಡೇಟಾವನ್ನು ಸಂಗ್ರಹಿಸಬೇಕಾದ ಬಳಕೆದಾರ';

  @override
  String get adminLibSaveImagePaths => 'NFO ಫೈಲ್‌ಗಳಲ್ಲಿ ಚಿತ್ರ ಪಥಗಳನ್ನು ಉಳಿಸಿ';

  @override
  String get adminLibPathSubstitution =>
      'NFO ಚಿತ್ರ ಪಥಗಳಿಗೆ ಪಥ ಬದಲಿಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart ಚಿತ್ರಗಳನ್ನು extrathumbs ಫೋಲ್ಡರ್‌ಗೆ ನಕಲಿಸಿ';

  @override
  String get adminLibNone => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ದಿನಗಳು';
  }

  @override
  String get adminLibEmbeddedTitles => 'ಎಂಬೆಡೆಡ್ ಶೀರ್ಷಿಕೆಗಳನ್ನು ಬಳಸಿ';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'ಹೆಚ್ಚುವರಿಗಳಿಗೆ ಎಂಬೆಡೆಡ್ ಶೀರ್ಷಿಕೆಗಳನ್ನು ಬಳಸಿ';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'ಎಂಬೆಡೆಡ್ ಸಂಚಿಕೆ ಮಾಹಿತಿಯನ್ನು ಬಳಸಿ';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'ಎಂಬೆಡೆಡ್ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminLibEmbeddedAllowAll => 'ಎಲ್ಲವನ್ನೂ ಅನುಮತಿಸಿ';

  @override
  String get adminLibEmbeddedAllowText => 'ಪಠ್ಯ ಮಾತ್ರ';

  @override
  String get adminLibEmbeddedAllowImage => 'ಚಿತ್ರ ಮಾತ್ರ';

  @override
  String get adminLibEmbeddedAllowNone => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'ಎಂಬೆಡೆಡ್ ಉಪಶೀರ್ಷಿಕೆಗಳಿದ್ದರೆ ಡೌನ್‌ಲೋಡ್ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್ ಡೌನ್‌ಲೋಡ್ ಭಾಷೆಗೆ ಹೊಂದಿಕೆಯಾದರೆ ಡೌನ್‌ಲೋಡ್ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get adminLibRequirePerfectMatch =>
      'ನಿಖರವಾದ ಉಪಶೀರ್ಷಿಕೆ ಹೊಂದಾಣಿಕೆ ಅಗತ್ಯವಿದೆ';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಮಾಧ್ಯಮ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಉಳಿಸಿ';

  @override
  String get adminLibChapterImageExtraction => 'ಅಧ್ಯಾಯ ಚಿತ್ರಗಳನ್ನು ಹೊರತೆಗೆಯಿರಿ';

  @override
  String get adminLibChapterImagesDuringScan =>
      'ಲೈಬ್ರರಿ ಸ್ಕ್ಯಾನ್ ಸಮಯದಲ್ಲಿ ಅಧ್ಯಾಯ ಚಿತ್ರಗಳನ್ನು ಹೊರತೆಗೆಯಿರಿ';

  @override
  String get adminLibTrickplayExtraction =>
      'trickplay ಚಿತ್ರ ಹೊರತೆಗೆಯುವಿಕೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminLibTrickplayDuringScan =>
      'ಲೈಬ್ರರಿ ಸ್ಕ್ಯಾನ್ ಸಮಯದಲ್ಲಿ trickplay ಚಿತ್ರಗಳನ್ನು ಹೊರತೆಗೆಯಿರಿ';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'trickplay ಚಿತ್ರಗಳನ್ನು ಮಾಧ್ಯಮ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಉಳಿಸಿ';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'ಬಹು ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಹರಡಿರುವ ಸರಣಿಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ವಿಲೀನಗೊಳಿಸಿ';

  @override
  String get adminLibSeasonZeroName => 'ಸೀಸನ್ ಶೂನ್ಯದ ಪ್ರದರ್ಶನ ಹೆಸರು';

  @override
  String get adminLibLufsScan =>
      'ಆಡಿಯೋ ನಾರ್ಮಲೈಸೇಶನ್‌ಗಾಗಿ LUFS ಸ್ಕ್ಯಾನ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminLibPreferNonstandardArtist =>
      'ಪ್ರಮಾಣಿತವಲ್ಲದ ಕಲಾವಿದರ ಟ್ಯಾಗ್‌ಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get adminLibAutoAddToCollection =>
      'ಚಲನಚಿತ್ರಗಳನ್ನು ಸಂಗ್ರಹಣೆಗಳಿಗೆ ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಸೇರಿಸಿ';

  @override
  String get adminLibraryNameRequired => 'ಗ್ರಂಥಾಲಯದ ಹೆಸರು ಅಗತ್ಯವಿದೆ';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'ಲೈಬ್ರರಿ ರಚಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminLibraryName => 'ಗ್ರಂಥಾಲಯದ ಹೆಸರು';

  @override
  String get adminSelectedPaths => 'ಆಯ್ದ ಮಾರ್ಗಗಳು:';

  @override
  String get adminCreateLibrary => 'ಲೈಬ್ರರಿ ರಚಿಸಿ';

  @override
  String get paths => 'ಮಾರ್ಗಗಳು:';

  @override
  String get adminDisableUser => 'ಬಳಕೆದಾರರನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminEnableUser => 'ಬಳಕೆದಾರರನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name ಅವರನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸುವುದೇ? ಅವರಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name ಅವರನ್ನು ಸಕ್ರಿಯಗೊಳಿಸುವುದೇ? ಅವರು ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಬಹುದು.';
  }

  @override
  String adminUserDisabled(String name) {
    return '\"$name\" ಬಳಕೆದಾರರನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
  }

  @override
  String adminUserEnabled(String name) {
    return '\"$name\" ಬಳಕೆದಾರರನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ಬಳಕೆದಾರ ನೀತಿಯನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminUsersLoadFailed => 'ಬಳಕೆದಾರರನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminSearchUsers => 'ಬಳಕೆದಾರರನ್ನು ಹುಡುಕಿ';

  @override
  String get adminEditUser => 'ಬಳಕೆದಾರರನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get adminAddUser => 'ಬಳಕೆದಾರರನ್ನು ಸೇರಿಸಿ';

  @override
  String adminUserCreateFailed(String error) {
    return 'ಬಳಕೆದಾರರನ್ನು ರಚಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminCreateUser => 'ಬಳಕೆದಾರರನ್ನು ರಚಿಸಿ';

  @override
  String get adminPasswordOptional => 'ಪಾಸ್ವರ್ಡ್ (ಐಚ್ಛಿಕ)';

  @override
  String get adminUsernameRequired => 'ಬಳಕೆದಾರ ಹೆಸರು ಖಾಲಿ ಇರುವಂತಿಲ್ಲ';

  @override
  String adminSaveFailed(String error) {
    return 'ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminPasswordsMismatch => 'ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ';

  @override
  String adminFailed(String error) {
    return 'ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminUserLoadFailed => 'ಬಳಕೆದಾರರನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminDeleteUser => 'ಬಳಕೆದಾರರನ್ನು ಅಳಿಸಿ';

  @override
  String get admin => 'ನಿರ್ವಾಹಕ';

  @override
  String get adminFullAccessWarning =>
      'ನಿರ್ವಾಹಕರು ಸರ್ವರ್‌ಗೆ ಸಂಪೂರ್ಣ ಪ್ರವೇಶವನ್ನು ಹೊಂದಿರುತ್ತಾರೆ. ಎಚ್ಚರಿಕೆಯಿಂದ ಅನುದಾನ ನೀಡಿ.';

  @override
  String get administrator => 'ನಿರ್ವಾಹಕ';

  @override
  String get adminHiddenUser => 'ಗುಪ್ತ ಬಳಕೆದಾರ';

  @override
  String get adminAllowMediaPlayback => 'ಮಾಧ್ಯಮ ಪ್ಲೇಬ್ಯಾಕ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowAudioTranscoding =>
      'ಆಡಿಯೋ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowVideoTranscoding =>
      'ವೀಡಿಯೊ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowRemuxing => 'ರೀಮಕ್ಸಿಂಗ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminForceRemoteTranscoding =>
      'ರಿಮೋಟ್ ಸೋರ್ಸ್ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಒತ್ತಾಯಿಸಿ';

  @override
  String get adminAllowContentDownloading =>
      'ವಿಷಯವನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowPublicSharing => 'ಸಾರ್ವಜನಿಕ ಹಂಚಿಕೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowRemoteControl =>
      'ಇತರ ಬಳಕೆದಾರರ ರಿಮೋಟ್ ಕಂಟ್ರೋಲ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowSharedDeviceControl =>
      'ಹಂಚಿದ ಸಾಧನ ನಿಯಂತ್ರಣವನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowRemoteAccess => 'ರಿಮೋಟ್ ಪ್ರವೇಶವನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminLeaveEmptyNoLimit => 'ಯಾವುದೇ ಮಿತಿಯಿಲ್ಲದೆ ಖಾಲಿ ಬಿಡಿ';

  @override
  String get adminMaxActiveSessions => 'ಗರಿಷ್ಠ ಸಕ್ರಿಯ ಅವಧಿಗಳು';

  @override
  String get adminAllowLiveTvAccess => 'ಲೈವ್ ಟಿವಿ ಪ್ರವೇಶವನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowLiveTvManagement => 'ಲೈವ್ ಟಿವಿ ನಿರ್ವಹಣೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowCollectionManagement => 'ಸಂಗ್ರಹ ನಿರ್ವಹಣೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowSubtitleManagement =>
      'ಉಪಶೀರ್ಷಿಕೆ ನಿರ್ವಹಣೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminAllowLyricManagement => 'ಸಾಹಿತ್ಯ ನಿರ್ವಹಣೆಗೆ ಅವಕಾಶ ನೀಡಿ';

  @override
  String get adminEnableAllLibraryAccess =>
      'ಎಲ್ಲಾ ಲೈಬ್ರರಿಗಳಿಗೆ ಪ್ರವೇಶವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminChangePassword => 'ಪಾಸ್ವರ್ಡ್ ಬದಲಾಯಿಸಿ';

  @override
  String get adminNewPassword => 'ಹೊಸ ಪಾಸ್ವರ್ಡ್';

  @override
  String get adminConfirmPassword => 'ಪಾಸ್ವರ್ಡ್ ಅನ್ನು ದೃಢೀಕರಿಸಿ';

  @override
  String get adminSetPassword => 'ಪಾಸ್ವರ್ಡ್ ಹೊಂದಿಸಿ';

  @override
  String get adminResetPassword => 'ಪಾಸ್ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ';

  @override
  String get adminPasswordReset => 'ಪಾಸ್ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ';

  @override
  String get adminPasswordUpdated => 'ಪಾಸ್ವರ್ಡ್ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get adminUserSettings => 'ಬಳಕೆದಾರರ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminLibraryAccess => 'ಗ್ರಂಥಾಲಯ ಪ್ರವೇಶ';

  @override
  String get adminEnableAllDevices =>
      'ಎಲ್ಲಾ ಸಾಧನಗಳಿಗೆ ಪ್ರವೇಶವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminEnableAllChannels =>
      'ಎಲ್ಲಾ ಚಾನಲ್‌ಗಳಿಗೆ ಪ್ರವೇಶವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminParentalControl => 'ಪೋಷಕರ ನಿಯಂತ್ರಣ';

  @override
  String get adminMaxParentalRating => 'ಗರಿಷ್ಠ ಅನುಮತಿಸಲಾದ ಪೋಷಕರ ರೇಟಿಂಗ್';

  @override
  String get adminMaxParentalRatingHint =>
      'ಹೆಚ್ಚಿನ ರೇಟಿಂಗ್ ಇರುವ ವಿಷಯವನ್ನು ಈ ಬಳಕೆದಾರರಿಂದ ಮರೆಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String get adminParentalRatingNone => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get adminBlockUnratedItems =>
      'ರೇಟಿಂಗ್ ಮಾಹಿತಿ ಇಲ್ಲದ ಅಥವಾ ಗುರುತಿಸಲಾಗದ ಐಟಂಗಳನ್ನು ನಿರ್ಬಂಧಿಸಿ';

  @override
  String get adminUnratedBook => 'ಪುಸ್ತಕಗಳು';

  @override
  String get adminUnratedChannelContent => 'ಚಾನೆಲ್‌ಗಳು';

  @override
  String get adminUnratedLiveTvChannel => 'ಲೈವ್ ಟಿವಿ';

  @override
  String get adminUnratedMovie => 'ಚಲನಚಿತ್ರಗಳು';

  @override
  String get adminUnratedMusic => 'ಸಂಗೀತ';

  @override
  String get adminUnratedTrailer => 'ಟ್ರೇಲರ್‌ಗಳು';

  @override
  String get adminUnratedSeries => 'ಶೋಗಳು';

  @override
  String get adminAccessSchedules => 'ಪ್ರವೇಶ ವೇಳಾಪಟ್ಟಿಗಳು';

  @override
  String get adminAccessSchedulesHint =>
      'ಕೆಳಗಿನ ನಿಗದಿತ ಸಮಯದಲ್ಲಿ ಮಾತ್ರ ಪ್ರವೇಶವನ್ನು ಅನುಮತಿಸಿ. ಯಾವುದೇ ವೇಳಾಪಟ್ಟಿ ಹೊಂದಿಸದಿದ್ದಾಗ ಇಡೀ ದಿನ ಪ್ರವೇಶವನ್ನು ಅನುಮತಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get adminAddSchedule => 'ವೇಳಾಪಟ್ಟಿ ಸೇರಿಸಿ';

  @override
  String get adminScheduleDay => 'ದಿನ';

  @override
  String get adminScheduleStart => 'ಪ್ರಾರಂಭ';

  @override
  String get adminScheduleEnd => 'ಅಂತ್ಯ';

  @override
  String get adminDayEveryday => 'ಪ್ರತಿದಿನ';

  @override
  String get adminDayWeekday => 'ವಾರದ ದಿನ';

  @override
  String get adminDayWeekend => 'ವಾರಾಂತ್ಯ';

  @override
  String get adminDaySunday => 'ಭಾನುವಾರ';

  @override
  String get adminDayMonday => 'ಸೋಮವಾರ';

  @override
  String get adminDayTuesday => 'ಮಂಗಳವಾರ';

  @override
  String get adminDayWednesday => 'ಬುಧವಾರ';

  @override
  String get adminDayThursday => 'ಗುರುವಾರ';

  @override
  String get adminDayFriday => 'ಶುಕ್ರವಾರ';

  @override
  String get adminDaySaturday => 'ಶನಿವಾರ';

  @override
  String get adminAllowedTags => 'ಅನುಮತಿಸಲಾದ ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get adminAllowedTagsHint =>
      'ಈ ಟ್ಯಾಗ್‌ಗಳಿರುವ ವಿಷಯವನ್ನು ಮಾತ್ರ ತೋರಿಸಲಾಗುತ್ತದೆ. ಎಲ್ಲವನ್ನೂ ಅನುಮತಿಸಲು ಖಾಲಿ ಬಿಡಿ.';

  @override
  String get adminBlockedTags => 'ನಿರ್ಬಂಧಿಸಿದ ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get adminBlockedTagsHint =>
      'ಈ ಟ್ಯಾಗ್‌ಗಳಿರುವ ವಿಷಯವನ್ನು ಈ ಬಳಕೆದಾರರಿಂದ ಮರೆಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String get adminAddTag => 'ಟ್ಯಾಗ್ ಸೇರಿಸಿ';

  @override
  String get adminAuthProvider => 'ದೃಢೀಕರಣ ಪೂರೈಕೆದಾರ';

  @override
  String get adminPasswordResetProvider => 'ಪಾಸ್‌ವರ್ಡ್ ಮರುಹೊಂದಿಸುವ ಪೂರೈಕೆದಾರ';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'ಲಾಕ್‌ಔಟ್‌ಗೂ ಮೊದಲು ಗರಿಷ್ಠ ವಿಫಲ ಲಾಗಿನ್ ಪ್ರಯತ್ನಗಳು';

  @override
  String get adminLoginAttemptsHint =>
      'ಡೀಫಾಲ್ಟ್‌ಗಾಗಿ 0 ಗೆ ಹೊಂದಿಸಿ, ಅಥವಾ ಲಾಕ್‌ಔಟ್ ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲು -1 ಗೆ ಹೊಂದಿಸಿ.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay ಪ್ರವೇಶ';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'ಗುಂಪುಗಳನ್ನು ರಚಿಸಲು ಮತ್ತು ಸೇರಲು ಅನುಮತಿಸಿ';

  @override
  String get adminSyncPlayJoin => 'ಗುಂಪುಗಳಿಗೆ ಸೇರಲು ಅನುಮತಿಸಿ';

  @override
  String get adminSyncPlayNone => 'ಪ್ರವೇಶವಿಲ್ಲ';

  @override
  String get adminContentDeletionFolders =>
      'ಇಲ್ಲಿಂದ ವಿಷಯ ಅಳಿಸುವಿಕೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminResetPasswordWarning =>
      'ಇದು ಪಾಸ್ವರ್ಡ್ ಅನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ. ಬಳಕೆದಾರರು ಪಾಸ್‌ವರ್ಡ್ ಇಲ್ಲದೆ ಲಾಗ್ ಇನ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗುತ್ತದೆ.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'ಸರ್ವರ್ HTTP $status ಅನ್ನು ಹಿಂತಿರುಗಿಸಿದೆ';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name ಅವರನ್ನು ಅಳಿಸಲು ನಿಮಗೆ ಖಚಿತವೇ?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" ಬಳಕೆದಾರರನ್ನು ಅಳಿಸಲಾಗಿದೆ';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ಬಳಕೆದಾರರನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminCreateApiKey => 'API ಕೀಯನ್ನು ರಚಿಸಿ';

  @override
  String get adminAppName => 'ಅಪ್ಲಿಕೇಶನ್ ಹೆಸರು';

  @override
  String get adminApiKeyCreated => 'API ಕೀಯನ್ನು ರಚಿಸಲಾಗಿದೆ';

  @override
  String get adminApiKeyCreatedNoToken =>
      'ಕೀಲಿಯನ್ನು ಯಶಸ್ವಿಯಾಗಿ ರಚಿಸಲಾಗಿದೆ. ಸರ್ವರ್ ಟೋಕನ್ ಹಿಂತಿರುಗಿಸಲಿಲ್ಲ. ಸರ್ವರ್ API ಕೀಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get adminKeyCopied => 'ಕೀಲಿಯನ್ನು ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'ಕೀ ರಚಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'ಸರ್ವರ್ ಪ್ರತಿಕ್ರಿಯೆಯಿಂದ ಕೀ ಟೋಕನ್ ಕಾಣೆಯಾಗಿದೆ';

  @override
  String get adminRevokeApiKey => 'API ಕೀ ಹಿಂತೆಗೆದುಕೊಳ್ಳಿ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name ಗಾಗಿ ಕೀಯನ್ನು ರದ್ದುಗೊಳಿಸುವುದೇ?';
  }

  @override
  String get adminApiKeyRevoked => 'API ಕೀ ಹಿಂತೆಗೆದುಕೊಳ್ಳಲಾಗಿದೆ';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'ಕೀಯನ್ನು ರದ್ದುಗೊಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API ಕೀಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminApiKeysTitle => 'API ಕೀಗಳು';

  @override
  String get adminCreateKey => 'ಕೀಲಿಯನ್ನು ರಚಿಸಿ';

  @override
  String get adminNoApiKeys => 'ಯಾವುದೇ API ಕೀಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminUnknownApp => 'ಅಜ್ಞಾತ ಅಪ್ಲಿಕೇಶನ್';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'ಟೋಕನ್: $token\\nರಚಿಸಲಾಗಿದೆ: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'ಬ್ಯಾಕಪ್ ರಚಿಸಿ';

  @override
  String get adminBackupDatabase => 'ಡೇಟಾಬೇಸ್';

  @override
  String get adminBackupDatabaseAlways => 'ಯಾವಾಗಲೂ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String get adminBackupMetadata => 'ಮೆಟಾಡೇಟಾ';

  @override
  String get adminBackupSubtitles => 'ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get adminBackupTrickplay => 'Trickplay ಚಿತ್ರಗಳು';

  @override
  String get adminCreatingBackup => 'ಬ್ಯಾಕಪ್ ರಚಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get adminBackupCreated => 'ಬ್ಯಾಕಪ್ ಅನ್ನು ಯಶಸ್ವಿಯಾಗಿ ರಚಿಸಲಾಗಿದೆ';

  @override
  String adminBackupCreateFailed(String error) {
    return 'ಬ್ಯಾಕಪ್ ರಚಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'ಸರ್ವರ್ ಪ್ರತಿಕ್ರಿಯೆಯಲ್ಲಿ ಬ್ಯಾಕಪ್ ಮಾರ್ಗ ಕಾಣೆಯಾಗಿದೆ';

  @override
  String adminBackupManifest(String name) {
    return 'ಮ್ಯಾನಿಫೆಸ್ಟ್: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'ಮ್ಯಾನಿಫೆಸ್ಟ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminConfirmRestore => 'ಮರುಸ್ಥಾಪನೆಯನ್ನು ದೃಢೀಕರಿಸಿ';

  @override
  String get adminRestoringBackup => 'ಬ್ಯಾಕಪ್ ಅನ್ನು ಮರುಸ್ಥಾಪಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String adminRestoreFailed(String error) {
    return 'ಬ್ಯಾಕಪ್ ಮರುಸ್ಥಾಪಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'ಬ್ಯಾಕಪ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminCreateBackup => 'ಬ್ಯಾಕಪ್ ರಚಿಸಿ';

  @override
  String get adminNoBackups => 'ಯಾವುದೇ ಬ್ಯಾಕ್‌ಅಪ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminViewDetails => 'ವಿವರಗಳನ್ನು ವೀಕ್ಷಿಸಿ';

  @override
  String get restore => 'ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get adminLogsLoadFailed => 'ಸರ್ವರ್ ಲಾಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminNoLogFiles => 'ಯಾವುದೇ ಲಾಗ್ ಫೈಲ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminLogCopied => 'ಲಾಗ್ ಅನ್ನು ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get adminSaveLogFile => 'ಲಾಗ್ ಫೈಲ್ ಅನ್ನು ಉಳಿಸಿ';

  @override
  String adminSavedTo(String path) {
    return '$path ಗೆ ಉಳಿಸಲಾಗಿದೆ';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ಫೈಲ್ ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';
  }

  @override
  String get adminSearchInLog => 'ಲಾಗ್‌ನಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get adminNoMatchingLines => 'ಹೊಂದಾಣಿಕೆಯ ಸಾಲುಗಳಿಲ್ಲ';

  @override
  String adminTasksLoadFailed(String error) {
    return 'ಕಾರ್ಯಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminNoScheduledTasks => 'ಯಾವುದೇ ನಿಗದಿತ ಕಾರ್ಯಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminNoTasksMatchFilter =>
      'ಪ್ರಸ್ತುತ ಫಿಲ್ಟರ್‌ಗೆ ಯಾವುದೇ ಕಾರ್ಯಗಳು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String adminTaskStartFailed(String error) {
    return 'ಕಾರ್ಯವನ್ನು ಪ್ರಾರಂಭಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'ಕಾರ್ಯವನ್ನು ನಿಲ್ಲಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'ಕಾರ್ಯವನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminRunNow => 'ಈಗ ರನ್ ಮಾಡಿ';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ಟ್ರಿಗರ್ ತೆಗೆದುಹಾಕಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ಟ್ರಿಗರ್ ಸೇರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminLastExecution => 'ಕೊನೆಯ ಮರಣದಂಡನೆ';

  @override
  String get adminTriggers => 'ಪ್ರಚೋದಿಸುತ್ತದೆ';

  @override
  String get adminAddTrigger => 'ಪ್ರಚೋದಕವನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminNoTriggers => 'ಯಾವುದೇ ಟ್ರಿಗ್ಗರ್‌ಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get adminTriggerType => 'ಪ್ರಚೋದಕ ಪ್ರಕಾರ';

  @override
  String get adminNoLimit => 'ಮಿತಿ ಇಲ್ಲ';

  @override
  String adminHours(String hours) {
    return '$hours ಗಂಟೆ(ಗಳು)';
  }

  @override
  String get adminDayOfWeek => 'ವಾರದ ದಿನ';

  @override
  String get adminSearchPlugins => 'ಪ್ಲಗಿನ್‌ಗಳನ್ನು ಹುಡುಕಿ...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'ಪ್ಲಗಿನ್ ಟಾಗಲ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminUninstallPlugin => 'ಅಸ್ಥಾಪಿಸು ಪ್ಲಗಿನ್';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '\"$name\" ಅನ್ನು ಅಸ್ಥಾಪಿಸಲು ನಿಮಗೆ ಖಚಿತವೇ?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'ಪ್ಲಗಿನ್ ಅಸ್ಥಾಪಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'ಪ್ಯಾಕೇಜ್ ಸ್ಥಾಪಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'ನವೀಕರಣವನ್ನು ಸ್ಥಾಪಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'ಪ್ಲಗಿನ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'ನಿಮ್ಮ ಹುಡುಕಾಟಕ್ಕೆ ಯಾವುದೇ ಪ್ಲಗಿನ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String get adminNoPluginsInstalled => 'ಯಾವುದೇ ಪ್ಲಗಿನ್‌ಗಳನ್ನು ಸ್ಥಾಪಿಸಲಾಗಿಲ್ಲ';

  @override
  String adminInstallUpdate(String version) {
    return 'ನವೀಕರಣವನ್ನು ಸ್ಥಾಪಿಸಿ (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'ಕ್ಯಾಟಲಾಗ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'ನಿಮ್ಮ ಹುಡುಕಾಟಕ್ಕೆ ಯಾವುದೇ ಪ್ಯಾಕೇಜ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String get adminNoPackagesAvailable => 'ಯಾವುದೇ ಪ್ಯಾಕೇಜ್‌ಗಳು ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get adminExperimentalIntegration => 'ಪ್ರಾಯೋಗಿಕ ಏಕೀಕರಣ';

  @override
  String get adminExperimentalWarning =>
      'ಪ್ಲಗಿನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಏಕೀಕರಣವು ಇನ್ನೂ ಪ್ರಾಯೋಗಿಕವಾಗಿದೆ. ಕೆಲವು ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಪುಟಗಳು ಸರಿಯಾಗಿ ರೆಂಡರ್ ಆಗದೇ ಇರಬಹುದು.';

  @override
  String get continueAction => 'ಮುಂದುವರಿಸಿ';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭದ ನಂತರ \"$name\" ಅನ್ನು ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'ಅಸ್ಥಾಪಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" ಅನ್ನು v$version ಗೆ ನವೀಕರಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'ಪ್ಲಗಿನ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminPluginNotFound => 'ಪ್ಲಗಿನ್ ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String adminPluginVersion(String version) {
    return 'ಆವೃತ್ತಿ $version';
  }

  @override
  String get adminEnablePlugin => 'ಪ್ಲಗಿನ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPluginSettingsPage => 'ಪ್ಲಗಿನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಪುಟ';

  @override
  String get adminRevisionHistory => 'ಪರಿಷ್ಕರಣೆ ಇತಿಹಾಸ';

  @override
  String get adminNoChangelog => 'ಯಾವುದೇ ಚೇಂಜ್ಲಾಗ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get adminRemoveRepository => 'ರೆಪೊಸಿಟರಿಯನ್ನು ತೆಗೆದುಹಾಕಿ';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '\"$name\" ಅನ್ನು ತೆಗೆದುಹಾಕಲು ನಿಮಗೆ ಖಚಿತವೇ?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'ರೆಪೊಸಿಟರಿಗಳನ್ನು ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'ರೆಪೊಸಿಟರಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminRepositoryNameHint => 'ಉದಾ. Jellyfin ಸ್ಥಿರ';

  @override
  String get adminRepositoryUrl => 'ರೆಪೊಸಿಟರಿ URL';

  @override
  String get adminAddEntry => 'ನಮೂದನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminInvalidUrl => 'ಅಮಾನ್ಯ URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'ಪ್ಲಗಿನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ಅನ್ನು ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';
  }

  @override
  String get adminOpenInBrowser => 'ಬ್ರೌಸರ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get adminOpenExternally => 'ಬಾಹ್ಯವಾಗಿ ತೆರೆಯಿರಿ';

  @override
  String get adminGeneralSettings => 'ಸಾಮಾನ್ಯ ಸೆಟ್ಟಿಂಗ್ಗಳು';

  @override
  String get adminServerName => 'ಸರ್ವರ್ ಹೆಸರು';

  @override
  String get adminPreferredMetadataCountry => 'ಆದ್ಯತೆಯ ಮೆಟಾಡೇಟಾ ದೇಶ';

  @override
  String get adminCachePath => 'ಸಂಗ್ರಹ ಮಾರ್ಗ';

  @override
  String get adminMetadataPath => 'ಮೆಟಾಡೇಟಾ ಮಾರ್ಗ';

  @override
  String get adminLibraryScanConcurrency => 'ಲೈಬ್ರರಿ ಸ್ಕ್ಯಾನ್ ಏಕಕಾಲಿಕತೆ';

  @override
  String get adminParallelImageEncodingLimit =>
      'ಸಮಾನಾಂತರ ಚಿತ್ರ ಎನ್ಕೋಡಿಂಗ್ ಮಿತಿ';

  @override
  String get adminSlowResponseThreshold => 'ನಿಧಾನ ಪ್ರತಿಕ್ರಿಯೆ ಮಿತಿ (ಮಿಸೆ)';

  @override
  String get adminBrandingLoadFailed =>
      'ಬ್ರ್ಯಾಂಡಿಂಗ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminLoginDisclaimer => 'ಲಾಗಿನ್ ಹಕ್ಕು ನಿರಾಕರಣೆ';

  @override
  String get adminLoginDisclaimerHint =>
      'ಲಾಗಿನ್ ಫಾರ್ಮ್‌ನ ಕೆಳಗೆ HTML ಅನ್ನು ಪ್ರದರ್ಶಿಸಲಾಗುತ್ತದೆ';

  @override
  String get adminCustomCss => 'ಕಸ್ಟಮ್ CSS';

  @override
  String get adminCustomCssHint => 'ವೆಬ್ ಇಂಟರ್ಫೇಸ್‌ಗೆ ಕಸ್ಟಮ್ CSS ಅನ್ವಯಿಸಲಾಗಿದೆ';

  @override
  String get adminEnableSplashScreen => 'ಸ್ಪ್ಲಾಶ್ ಪರದೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminStreamingLoadFailed =>
      'ಸ್ಟ್ರೀಮಿಂಗ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminStreamingDescription =>
      'ರಿಮೋಟ್ ಸಂಪರ್ಕಗಳಿಗಾಗಿ ಜಾಗತಿಕ ಸ್ಟ್ರೀಮಿಂಗ್ ಬಿಟ್ರೇಟ್ ಮಿತಿಗಳನ್ನು ಹೊಂದಿಸಿ.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'ರಿಮೋಟ್ ಕ್ಲೈಂಟ್ ಬಿಟ್ರೇಟ್ ಮಿತಿ (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'ಅನಿಯಮಿತಕ್ಕೆ ಖಾಲಿ ಅಥವಾ 0 ಅನ್ನು ಬಿಡಿ';

  @override
  String get adminPlaybackLoadFailed =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminHardwareAcceleration => 'ಯಂತ್ರಾಂಶ ವೇಗವರ್ಧನೆ';

  @override
  String get adminVaapiDevice => 'VA-API ಸಾಧನ';

  @override
  String get adminEnableHardwareEncoding =>
      'ಹಾರ್ಡ್‌ವೇರ್ ಎನ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminEnableHardwareDecoding =>
      'ಇದಕ್ಕಾಗಿ ಹಾರ್ಡ್‌ವೇರ್ ಡಿಕೋಡಿಂಗ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ:';

  @override
  String get adminEncodingThreads => 'ಎನ್ಕೋಡಿಂಗ್ ಥ್ರೆಡ್ಗಳು';

  @override
  String get adminAutomatic => '0 = ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get adminTranscodingTempPath => 'ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ತಾಪ ಮಾರ್ಗ';

  @override
  String get adminEnableFallbackFont => 'ಫಾಲ್ಬ್ಯಾಕ್ ಫಾಂಟ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminFallbackFontPath => 'ಫಾಲ್ಬ್ಯಾಕ್ ಫಾಂಟ್ ಮಾರ್ಗ';

  @override
  String get adminAllowSegmentDeletion => 'ವಿಭಾಗ ಅಳಿಸುವಿಕೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminSegmentKeepSeconds => 'ಸೆಗ್ಮೆಂಟ್ ಕೀಪ್ (ಸೆಕೆಂಡ್)';

  @override
  String get adminThrottleBuffering => 'ಥ್ರೊಟಲ್ ಬಫರಿಂಗ್';

  @override
  String get adminTrickplayLoadFailed =>
      'trickplay ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminEnableHardwareAcceleration =>
      'ಹಾರ್ಡ್‌ವೇರ್ ವೇಗವರ್ಧನೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminEnableKeyFrameExtraction =>
      'ಕೀ ಫ್ರೇಮ್ ಮಾತ್ರ ಹೊರತೆಗೆಯುವಿಕೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminKeyFrameSubtitle => 'ವೇಗವಾಗಿ ಆದರೆ ಕಡಿಮೆ ನಿಖರತೆ';

  @override
  String get adminScanBehavior => 'ನಡವಳಿಕೆಯನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get adminProcessPriority => 'ಪ್ರಕ್ರಿಯೆಯ ಆದ್ಯತೆ';

  @override
  String get adminImageSettings => 'ಚಿತ್ರ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminIntervalMs => 'ಮಧ್ಯಂತರ (ಮಿಸೆ)';

  @override
  String get adminCaptureFrameSubtitle =>
      'ಚೌಕಟ್ಟುಗಳನ್ನು ಸೆರೆಹಿಡಿಯಲು ಎಷ್ಟು ಬಾರಿ';

  @override
  String get adminWidthResolutions => 'ಅಗಲ ನಿರ್ಣಯಗಳು';

  @override
  String get adminTileWidth => 'ಟೈಲ್ ಅಗಲ';

  @override
  String get adminTileHeight => 'ಟೈಲ್ ಎತ್ತರ';

  @override
  String get adminQualitySubtitle =>
      'ಕಡಿಮೆ ಮೌಲ್ಯಗಳು = ಉತ್ತಮ ಗುಣಮಟ್ಟ, ದೊಡ್ಡ ಫೈಲ್‌ಗಳು';

  @override
  String get adminProcessThreads => 'ಪ್ರಕ್ರಿಯೆ ಎಳೆಗಳು';

  @override
  String get adminResumeLoadFailed =>
      'ರೆಸ್ಯೂಮ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminResumeDescription =>
      'ವಿಷಯವನ್ನು ಯಾವಾಗ ಭಾಗಶಃ ಪ್ಲೇ ಮಾಡಲಾಗಿದೆ ಅಥವಾ ಸಂಪೂರ್ಣವಾಗಿ ಪ್ಲೇ ಮಾಡಲಾಗಿದೆ ಎಂದು ಗುರುತಿಸಬೇಕು ಎಂದು ಕಾನ್ಫಿಗರ್ ಮಾಡಿ.';

  @override
  String get adminMinResumePercentage => 'ಕನಿಷ್ಠ ಪುನರಾರಂಭದ ಶೇಕಡಾವಾರು';

  @override
  String get adminMinResumeSubtitle =>
      'ಪ್ರಗತಿಯನ್ನು ಉಳಿಸಲು ಈ ಶೇಕಡಾವಾರು ಪ್ರಮಾಣವನ್ನು ಮೀರಿ ವಿಷಯವನ್ನು ಪ್ಲೇ ಮಾಡಬೇಕು';

  @override
  String get adminMaxResumePercentage => 'ಗರಿಷ್ಠ ಪುನರಾರಂಭದ ಶೇಕಡಾವಾರು';

  @override
  String get adminMaxResumeSubtitle =>
      'ಈ ಶೇಕಡಾವಾರು ನಂತರ ವಿಷಯವನ್ನು ಸಂಪೂರ್ಣವಾಗಿ ಪ್ಲೇ ಮಾಡಲಾಗಿದೆ ಎಂದು ಪರಿಗಣಿಸಲಾಗುತ್ತದೆ';

  @override
  String get adminMinResumeDuration => 'ಕನಿಷ್ಠ ಪುನರಾರಂಭದ ಅವಧಿ (ಸೆಕೆಂಡ್‌ಗಳು)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'ಇದಕ್ಕಿಂತ ಚಿಕ್ಕದಾದ ಐಟಂಗಳನ್ನು ಪುನರಾರಂಭಿಸಲಾಗುವುದಿಲ್ಲ';

  @override
  String get adminMinAudiobookResume => 'ಕನಿಷ್ಠ ಆಡಿಯೊಬುಕ್ ಪುನರಾರಂಭದ ಶೇಕಡಾವಾರು';

  @override
  String get adminMaxAudiobookResume => 'ಗರಿಷ್ಠ ಆಡಿಯೊಬುಕ್ ಪುನರಾರಂಭದ ಶೇಕಡಾವಾರು';

  @override
  String get adminNetworkingLoadFailed =>
      'ನೆಟ್‌ವರ್ಕಿಂಗ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminNetworkingWarning =>
      'ನೆಟ್‌ವರ್ಕಿಂಗ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಗೆ ಬದಲಾವಣೆಗಳಿಗೆ ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭದ ಅಗತ್ಯವಿರಬಹುದು.';

  @override
  String get adminEnableRemoteAccess => 'ರಿಮೋಟ್ ಪ್ರವೇಶವನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get ports => 'ಬಂದರುಗಳು';

  @override
  String get adminHttpPort => 'HTTP ಪೋರ್ಟ್';

  @override
  String get adminHttpsPort => 'HTTPS ಪೋರ್ಟ್';

  @override
  String get adminPublicHttpsPort => 'ಸಾರ್ವಜನಿಕ HTTPS ಪೋರ್ಟ್';

  @override
  String get adminBaseUrl => 'ಮೂಲ URL';

  @override
  String get adminBaseUrlHint => 'ಉದಾ. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminLocalNetwork => 'ಸ್ಥಳೀಯ ನೆಟ್ವರ್ಕ್';

  @override
  String get adminLocalNetworkAddresses => 'ಸ್ಥಳೀಯ ನೆಟ್ವರ್ಕ್ ವಿಳಾಸಗಳು';

  @override
  String get adminKnownProxies => 'ತಿಳಿದಿರುವ ಪ್ರಾಕ್ಸಿಗಳು';

  @override
  String get adminRemoteIpFilter => 'ರಿಮೋಟ್ ಐಪಿ ಫಿಲ್ಟರ್';

  @override
  String get adminRemoteIpFilterEntries => 'ರಿಮೋಟ್ ಐಪಿ ಫಿಲ್ಟರ್';

  @override
  String get adminCertificatePath => 'ಪ್ರಮಾಣಪತ್ರ ಮಾರ್ಗ';

  @override
  String get whitelist => 'ಶ್ವೇತಪಟ್ಟಿ';

  @override
  String get blacklist => 'ಕಪ್ಪುಪಟ್ಟಿ';

  @override
  String get notSet => 'ಹೊಂದಿಸಿಲ್ಲ';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'ಮೆಟಾಡೇಟಾ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminRefreshMetadata => 'ಮೆಟಾಡೇಟಾವನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get recursive => 'ಪುನರಾವರ್ತಿತ';

  @override
  String get adminReplaceAllMetadata => 'ಎಲ್ಲಾ ಮೆಟಾಡೇಟಾವನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get adminMetadataRefreshRequested =>
      'ಮೆಟಾಡೇಟಾ ರಿಫ್ರೆಶ್ ಮಾಡಲು ವಿನಂತಿಸಲಾಗಿದೆ';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'ಮೆಟಾಡೇಟಾ ರಿಫ್ರೆಶ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminNoRemoteMatches => 'ಯಾವುದೇ ರಿಮೋಟ್ ಹೊಂದಾಣಿಕೆಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminRemoteResults => 'ರಿಮೋಟ್ ಫಲಿತಾಂಶಗಳು';

  @override
  String get adminRemoteMetadataApplied => 'ರಿಮೋಟ್ ಮೆಟಾಡೇಟಾ ಅನ್ವಯಿಸಲಾಗಿದೆ';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'ರಿಮೋಟ್ ಹುಡುಕಾಟ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminUpdateContentType => 'ವಿಷಯ ಪ್ರಕಾರವನ್ನು ನವೀಕರಿಸಿ';

  @override
  String get adminContentType => 'ವಿಷಯ ಪ್ರಕಾರ';

  @override
  String get adminContentTypeUpdated => 'ವಿಷಯ ಪ್ರಕಾರವನ್ನು ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'ವಿಷಯ ಪ್ರಕಾರವನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'ಮೆಟಾಡೇಟಾ ಸಂಪಾದಕವನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminNoPeopleEntries => 'ಯಾವುದೇ ಜನರ ನಮೂದುಗಳಿಲ್ಲ';

  @override
  String get adminNoExternalIds => 'ಯಾವುದೇ ಬಾಹ್ಯ ID ಗಳು ಲಭ್ಯವಿಲ್ಲ';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ನವೀಕರಿಸಲಾಗಿದೆ';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'ಬೆಂಬಲವಿಲ್ಲದ ಚಿತ್ರ ಸ್ವರೂಪ';

  @override
  String get adminImageReadFailed => 'ಆಯ್ಕೆಮಾಡಿದ ಚಿತ್ರವನ್ನು ಓದಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ಅಳಿಸಿ';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ಅಳಿಸಲಾಗಿದೆ';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminAllProviders => 'ಎಲ್ಲಾ ಪೂರೈಕೆದಾರರು';

  @override
  String get adminNoRemoteImages => 'ಯಾವುದೇ ದೂರಸ್ಥ ಚಿತ್ರಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'ಟ್ಯೂನರ್ ಅನ್ವೇಷಣೆ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U ಟ್ಯೂನರ್';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ಫೈಲ್ ಅಥವಾ URL';

  @override
  String get adminTunerIpAddress => 'ಟ್ಯೂನರ್ IP ವಿಳಾಸ';

  @override
  String get adminTunerFriendlyName => 'ಪ್ರದರ್ಶನ ಹೆಸರು';

  @override
  String get adminTunerUserAgent => 'ಬಳಕೆದಾರ ಏಜೆಂಟ್';

  @override
  String get adminTunerCount => 'ಏಕಕಾಲಿಕ ಸಂಪರ್ಕ ಮಿತಿ';

  @override
  String get adminTunerCountHelp =>
      'ಟ್ಯೂನರ್ ಒಂದೇ ಬಾರಿಗೆ ಅನುಮತಿಸುವ ಗರಿಷ್ಠ ಸ್ಟ್ರೀಮ್‌ಗಳ ಸಂಖ್ಯೆ. ಅನಿಯಮಿತಕ್ಕೆ 0 ಗೆ ಹೊಂದಿಸಿ.';

  @override
  String get adminTunerFallbackBitrate => 'ಪರ್ಯಾಯ ಗರಿಷ್ಠ ಸ್ಟ್ರೀಮಿಂಗ್ ಬಿಟ್‌ರೇಟ್';

  @override
  String get adminTunerImportFavoritesOnly =>
      'ಮೆಚ್ಚಿನ ಚಾನೆಲ್‌ಗಳನ್ನು ಮಾತ್ರ ಆಮದು ಮಾಡಿ';

  @override
  String get adminTunerAllowHwTranscoding =>
      'ಹಾರ್ಡ್‌ವೇರ್ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminTunerAllowFmp4 =>
      'fMP4 ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಕಂಟೇನರ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminTunerAllowStreamSharing => 'ಸ್ಟ್ರೀಮ್ ಹಂಚಿಕೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminTunerEnableStreamLooping => 'ಸ್ಟ್ರೀಮ್ ಲೂಪಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminTunerIgnoreDts => 'DTS ಅನ್ನು ನಿರ್ಲಕ್ಷಿಸಿ';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'ಸ್ಥಳೀಯ ಫ್ರೇಮ್ ದರದಲ್ಲಿ ಇನ್‌ಪುಟ್ ಓದಿ';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ಫೈಲ್ ಅಥವಾ URL';

  @override
  String get adminXmltvMoviePrefix => 'ಚಲನಚಿತ್ರ ಪೂರ್ವಪ್ರತ್ಯಯ';

  @override
  String get adminXmltvMovieCategories => 'ಚಲನಚಿತ್ರ ವರ್ಗಗಳು';

  @override
  String get adminXmltvCategoriesHelp =>
      'ಬಹು ವರ್ಗಗಳನ್ನು ಲಂಬ ಗೆರೆಯಿಂದ ಬೇರ್ಪಡಿಸಿ.';

  @override
  String get adminXmltvKidsCategories => 'ಮಕ್ಕಳ ವರ್ಗಗಳು';

  @override
  String get adminXmltvNewsCategories => 'ಸುದ್ದಿ ವರ್ಗಗಳು';

  @override
  String get adminXmltvSportsCategories => 'ಕ್ರೀಡಾ ವರ್ಗಗಳು';

  @override
  String get adminSdUsername => 'ಬಳಕೆದಾರ ಹೆಸರು';

  @override
  String get adminSdPassword => 'ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get adminSdCountry => 'ದೇಶ';

  @override
  String get adminSdCountrySelect => 'ದೇಶವನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get adminSdPostalCode => 'ಅಂಚೆ ಕೋಡ್';

  @override
  String get adminEnableAllTuners => 'ಎಲ್ಲಾ ಟ್ಯೂನರ್‌ಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ಟ್ಯೂನರ್ ತೆಗೆದುಹಾಕಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'ಪೂರೈಕೆದಾರರನ್ನು ತೆಗೆದುಹಾಕಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'ಸರಣಿ ರೆಕಾರ್ಡಿಂಗ್ ಮಾರ್ಗ';

  @override
  String get adminMovieRecordingPath => 'ಚಲನಚಿತ್ರ ರೆಕಾರ್ಡಿಂಗ್ ಪಥ';

  @override
  String get adminGuideDaysAuto => 'ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get adminRecordingPostProcessor => 'ನಂತರದ-ಸಂಸ್ಕರಣೆ ಅಪ್ಲಿಕೇಶನ್ ಪಥ';

  @override
  String get adminRecordingPostProcessorArgs =>
      'ನಂತರದ-ಸಂಸ್ಕಾರಕ ಆರ್ಗ್ಯುಮೆಂಟ್‌ಗಳು';

  @override
  String get adminSaveRecordingNfo => 'ರೆಕಾರ್ಡಿಂಗ್ NFO ಮೆಟಾಡೇಟಾವನ್ನು ಉಳಿಸಿ';

  @override
  String get adminSaveRecordingImages => 'ರೆಕಾರ್ಡಿಂಗ್ ಚಿತ್ರಗಳನ್ನು ಉಳಿಸಿ';

  @override
  String get adminLiveTvSectionPaths => 'ರೆಕಾರ್ಡಿಂಗ್ ಪಥಗಳು';

  @override
  String get adminLiveTvSectionPostProcessing => 'ನಂತರದ-ಸಂಸ್ಕರಣೆ';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'ಲೈವ್ ಟಿವಿ ಆಡಳಿತವನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminTunerDevices => 'ಟ್ಯೂನರ್ ಸಾಧನಗಳು';

  @override
  String get adminNoTunerHosts =>
      'ಯಾವುದೇ ಟ್ಯೂನರ್ ಹೋಸ್ಟ್‌ಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get adminGuideProviders => 'ಮಾರ್ಗದರ್ಶಿ ಪೂರೈಕೆದಾರರು';

  @override
  String get adminGuideRefreshStarted => 'ಗೈಡ್ ಡೇಟಾ ರಿಫ್ರೆಶ್ ಪ್ರಾರಂಭವಾಗಿದೆ';

  @override
  String get adminGuideRefreshUnavailable =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಗೈಡ್ ರಿಫ್ರೆಶ್ ಕಾರ್ಯ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get adminNoListingProviders =>
      'ಯಾವುದೇ ಪಟ್ಟಿ ಒದಗಿಸುವವರನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get adminSettingsSaved => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get adminBackupsNotAvailable =>
      'ಈ ಸರ್ವರ್ ಬಿಲ್ಡ್‌ನಲ್ಲಿ ಬ್ಯಾಕಪ್‌ಗಳು ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get adminRestoreWarning1 =>
      'ಮರುಸ್ಥಾಪನೆಯು ಎಲ್ಲಾ ಪ್ರಸ್ತುತ ಸರ್ವರ್ ಡೇಟಾವನ್ನು ಬ್ಯಾಕಪ್ ಡೇಟಾದೊಂದಿಗೆ ಬದಲಾಯಿಸುತ್ತದೆ.';

  @override
  String get adminRestoreWarning2 =>
      'ಪ್ರಸ್ತುತ ಸರ್ವರ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು, ಬಳಕೆದಾರರು ಮತ್ತು ಲೈಬ್ರರಿ ಡೇಟಾವನ್ನು ತಿದ್ದಿ ಬರೆಯಲಾಗುತ್ತದೆ.';

  @override
  String get adminRestoreWarning3 =>
      'ಮರುಸ್ಥಾಪನೆಯ ನಂತರ ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭಗೊಳ್ಳುತ್ತದೆ.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name ಬ್ಯಾಕಪ್ ಅನ್ನು ಈಗ ಮರುಸ್ಥಾಪಿಸುವುದೇ?';
  }

  @override
  String get adminBackupsTitle => 'ಬ್ಯಾಕಪ್‌ಗಳು';

  @override
  String get adminUnknownDate => 'ಅಜ್ಞಾತ ದಿನಾಂಕ';

  @override
  String get adminUnnamedBackup => 'ಹೆಸರಿಸದ ಬ್ಯಾಕಪ್';

  @override
  String get adminApply => 'ಅನ್ವಯಿಸಿ';

  @override
  String get adminLogsTitle => 'ಸರ್ವರ್ ಲಾಗ್‌ಗಳು';

  @override
  String get adminLogsNewestFirst => 'ಹೊಸದು ಮೊದಲನೆಯದು';

  @override
  String get adminLogsOldestFirst => 'ಅತ್ಯಂತ ಹಳೆಯ ಮೊದಲ';

  @override
  String get adminLogsJustNow => 'ಈಗಷ್ಟೇ';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutesನಿ ಹಿಂದೆ';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hoursಗಂ ಹಿಂದೆ';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$daysದಿ ಹಿಂದೆ';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count ಹೊಂದಾಣಿಕೆಗಳು';
  }

  @override
  String get adminLogViewerNoMatches => 'ಹೊಂದಾಣಿಕೆಯ ಸಾಲುಗಳಿಲ್ಲ';

  @override
  String get adminMetadataEditorTitle => 'ಮೆಟಾಡೇಟಾ ಸಂಪಾದಕ';

  @override
  String get adminMetadataIdentify => 'ಗುರುತಿಸಿ';

  @override
  String get adminMetadataType => 'ಟೈಪ್ ಮಾಡಿ';

  @override
  String get adminMetadataDetails => 'ವಿವರಗಳು';

  @override
  String get adminMetadataExternalIds => 'ಬಾಹ್ಯ ID ಗಳು';

  @override
  String get adminMetadataImages => 'ಚಿತ್ರಗಳು';

  @override
  String get adminMetadataFieldTitle => 'ಶೀರ್ಷಿಕೆ';

  @override
  String get adminMetadataFieldSortTitle => 'ಶೀರ್ಷಿಕೆಯನ್ನು ವಿಂಗಡಿಸಿ';

  @override
  String get adminMetadataFieldOriginalTitle => 'ಮೂಲ ಶೀರ್ಷಿಕೆ';

  @override
  String get adminMetadataFieldPremiereDate => 'ಪ್ರೀಮಿಯರ್ ದಿನಾಂಕ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'ಅಂತಿಮ ದಿನಾಂಕ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'ಉತ್ಪಾದನಾ ವರ್ಷ';

  @override
  String get adminMetadataFieldOfficialRating => 'ಅಧಿಕೃತ ರೇಟಿಂಗ್';

  @override
  String get adminMetadataFieldCommunityRating => 'ಸಮುದಾಯ ರೇಟಿಂಗ್';

  @override
  String get adminMetadataFieldCriticRating => 'ವಿಮರ್ಶಕ ರೇಟಿಂಗ್';

  @override
  String get adminMetadataFieldCustomRating => 'ಕಸ್ಟಮ್ ರೇಟಿಂಗ್';

  @override
  String get adminMetadataFieldTagline => 'ಅಡಿಬರಹ';

  @override
  String get adminMetadataFieldOverview => 'ಅವಲೋಕನ';

  @override
  String get adminMetadataFieldDisplayOrder => 'ಪ್ರದರ್ಶನ ಕ್ರಮ';

  @override
  String get adminMetadataDisplayOrderAired => 'ಪ್ರಸಾರ ಕ್ರಮ';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'ಮೂಲ ಪ್ರಸಾರ ದಿನಾಂಕ';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'ನಿರಪೇಕ್ಷ';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'ಡಿಜಿಟಲ್';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'ಕಥಾಹಂದರ';

  @override
  String get adminMetadataDisplayOrderProduction => 'ನಿರ್ಮಾಣ';

  @override
  String get adminMetadataDisplayOrderTv => 'ಟಿ.ವಿ';

  @override
  String get adminMetadataDisplayOrderAlternate => 'ಪರ್ಯಾಯ';

  @override
  String get adminMetadataDisplayOrderRegional => 'ಪ್ರಾದೇಶಿಕ';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'ಪರ್ಯಾಯ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'ಮಾರ್ಪಡಿಸಿದ ದಿನಾಂಕ';

  @override
  String get adminMetadataDisplayOrderSortName => 'ವಿಂಗಡಣೆ ಹೆಸರು';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ';

  @override
  String get adminMetadataSettings => 'ಮೆಟಾಡೇಟಾ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminMetadataDownloadLanguage => 'ಆದ್ಯತೆಯ ಡೌನ್‌ಲೋಡ್ ಭಾಷೆ';

  @override
  String get adminMetadataCountryRegion => 'ದೇಶ/ಪ್ರದೇಶ';

  @override
  String get adminMetadataInheritHelp =>
      'ಮೂಲ ಐಟಂ ಅಥವಾ ಸರ್ವರ್ ಡೀಫಾಲ್ಟ್‌ನಿಂದ ಸೆಟ್ಟಿಂಗ್ ಅನ್ನು ಪಡೆಯಲು ಇದನ್ನು ಡೀಫಾಲ್ಟ್‌ನಲ್ಲಿಯೇ ಇರಿಸಿ.';

  @override
  String get adminMetadataField3DFormat => '3D ಫಾರ್ಮ್ಯಾಟ್';

  @override
  String get adminMetadataPersonKindActor => 'ನಟ';

  @override
  String get adminMetadataPersonKindDirector => 'ನಿರ್ದೇಶಕ';

  @override
  String get adminMetadataPersonKindComposer => 'ಸಂಗೀತ ಸಂಯೋಜಕ';

  @override
  String get adminMetadataPersonKindWriter => 'ಬರಹಗಾರ';

  @override
  String get adminMetadataPersonKindGuestStar => 'ಅತಿಥಿ ಕಲಾವಿದ';

  @override
  String get adminMetadataPersonKindProducer => 'ನಿರ್ಮಾಪಕ';

  @override
  String get adminMetadataPersonKindConductor => 'ವಾದ್ಯವೃಂದ ನಿರ್ದೇಶಕ';

  @override
  String get adminMetadataPersonKindLyricist => 'ಗೀತರಚನೆಕಾರ';

  @override
  String get adminMetadataPersonKindArranger => 'ಸಂಗೀತ ವ್ಯವಸ್ಥಾಪಕ';

  @override
  String get adminMetadataPersonKindEngineer => 'ಇಂಜಿನಿಯರ್';

  @override
  String get adminMetadataPersonKindMixer => 'ಮಿಕ್ಸರ್';

  @override
  String get adminMetadataPersonKindRemixer => 'ರಿಮಿಕ್ಸರ್';

  @override
  String get adminMetadataPersonKindCreator => 'ಸೃಷ್ಟಿಕರ್ತ';

  @override
  String get adminMetadataPersonKindArtist => 'ಕಲಾವಿದರು';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ಆಲ್ಬಮ್ ಕಲಾವಿದ';

  @override
  String get adminMetadataPersonKindAuthor => 'ಲೇಖಕ';

  @override
  String get adminMetadataPersonKindIllustrator => 'ಚಿತ್ರಕಾರ';

  @override
  String get adminMetadataPersonKindPenciller => 'ಪೆನ್ಸಿಲ್ ಕಲಾವಿದ';

  @override
  String get adminMetadataPersonKindInker => 'ಶಾಯಿ ಕಲಾವಿದ';

  @override
  String get adminMetadataPersonKindColorist => 'ಬಣ್ಣ ಕಲಾವಿದ';

  @override
  String get adminMetadataPersonKindLetterer => 'ಅಕ್ಷರ ವಿನ್ಯಾಸಕ';

  @override
  String get adminMetadataPersonKindCoverArtist => 'ಕವರ್ ಕಲಾವಿದ';

  @override
  String get adminMetadataPersonKindEditor => 'ಸಂಪಾದಕ';

  @override
  String get adminMetadataPersonKindTranslator => 'ಅನುವಾದಕ';

  @override
  String get adminMetadataPersonKindNarrator => 'ನಿರೂಪಕ';

  @override
  String get adminMetadataAirDays => 'ಪ್ರಸಾರದ ದಿನಗಳು';

  @override
  String get adminMetadataLockItem =>
      'ಮುಂದಿನ ಮೆಟಾಡೇಟಾ ಬದಲಾವಣೆಗಳನ್ನು ತಡೆಯಲು ಈ ಐಟಂ ಅನ್ನು ಲಾಕ್ ಮಾಡಿ';

  @override
  String get adminMetadataEnabledFields => 'ಸಕ್ರಿಯಗೊಳಿಸಿದ ಫೀಲ್ಡ್‌ಗಳು';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ಫೀಲ್ಡ್ ಅನ್ನು ಲಾಕ್ ಮಾಡಿ ಅದರ ಡೇಟಾ ಬದಲಾಗದಂತೆ ತಡೆಯಲು ಅದರ ಗುರುತು ತೆಗೆಯಿರಿ.';

  @override
  String get adminMetadataLockFieldName => 'ಹೆಸರು';

  @override
  String get adminMetadataLockFieldOverview => 'ಅವಲೋಕನ';

  @override
  String get adminMetadataLockFieldGenres => 'ಪ್ರಕಾರಗಳು';

  @override
  String get adminMetadataLockFieldOfficialRating => 'ಪೋಷಕರ ರೇಟಿಂಗ್';

  @override
  String get adminMetadataLockFieldCast => 'ಜನರು';

  @override
  String get adminMetadataLockFieldProductionLocations => 'ನಿರ್ಮಾಣ ಸ್ಥಳಗಳು';

  @override
  String get adminMetadataLockFieldBirthLocation => 'ಜನ್ಮಸ್ಥಳ';

  @override
  String get adminMetadataLockFieldRuntime => 'ಚಾಲನಾಸಮಯ';

  @override
  String get adminMetadataLockFieldStudios => 'ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get adminMetadataLockFieldTags => 'ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get adminMetadataGenres => 'ಪ್ರಕಾರಗಳು';

  @override
  String get adminMetadataTags => 'ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get adminMetadataStudios => 'ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get adminMetadataPeople => 'ಜನರು';

  @override
  String get adminMetadataAddGenre => 'ಪ್ರಕಾರವನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminMetadataAddTag => 'ಟ್ಯಾಗ್ ಸೇರಿಸಿ';

  @override
  String get adminMetadataAddStudio => 'ಸ್ಟುಡಿಯೋ ಸೇರಿಸಿ';

  @override
  String get adminMetadataAddPerson => 'ವ್ಯಕ್ತಿಯನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminMetadataEditPerson => 'ವ್ಯಕ್ತಿಯನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get adminMetadataRole => 'ಪಾತ್ರ';

  @override
  String get adminMetadataImagePrimary => 'ಪ್ರಾಥಮಿಕ';

  @override
  String get adminMetadataImageBackdrop => 'ಹಿನ್ನೆಲೆ';

  @override
  String get adminMetadataImageLogo => 'ಲೋಗೋ';

  @override
  String get adminMetadataImageBanner => 'ಬ್ಯಾನರ್';

  @override
  String get adminMetadataImageThumb => 'ಹೆಬ್ಬೆರಳು';

  @override
  String get adminMetadataProvider => 'ಒದಗಿಸುವವರು';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ನವೀಕರಿಸಲಾಗಿದೆ';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ಅಳಿಸಲಾಗಿದೆ';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'ಆಯ್ಕೆಮಾಡಿದ ಚಿತ್ರವನ್ನು ಓದಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ಅಳಿಸಿ';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'ಇದು ಐಟಂನಿಂದ ಪ್ರಸ್ತುತ ಚಿತ್ರವನ್ನು ತೆಗೆದುಹಾಕುತ್ತದೆ.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType ಚಿತ್ರವನ್ನು ಆಯ್ಕೆಮಾಡಿ';
  }

  @override
  String get adminMetadataUpload => 'ಅಪ್ಲೋಡ್ ಮಾಡಿ';

  @override
  String get adminMetadataUpdate => 'ನವೀಕರಿಸಿ';

  @override
  String get adminMetadataRemoteImage => 'ದೂರಸ್ಥ ಚಿತ್ರ';

  @override
  String get adminPluginsInstalled => 'ಸ್ಥಾಪಿಸಲಾಗಿದೆ';

  @override
  String get adminPluginsCatalog => 'ಕ್ಯಾಟಲಾಗ್';

  @override
  String get adminPluginsActive => 'ಸಕ್ರಿಯ';

  @override
  String get adminPluginsRestart => 'ಮರುಪ್ರಾರಂಭಿಸಿ';

  @override
  String get adminPluginsRestartRequired => 'ಮರುಪ್ರಾರಂಭ ಅಗತ್ಯವಿದೆ';

  @override
  String get adminPluginsNoSearchResults =>
      'ನಿಮ್ಮ ಹುಡುಕಾಟಕ್ಕೆ ಯಾವುದೇ ಪ್ಲಗಿನ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String get adminPluginsNoneInstalled =>
      'ಯಾವುದೇ ಪ್ಲಗಿನ್‌ಗಳನ್ನು ಸ್ಥಾಪಿಸಲಾಗಿಲ್ಲ';

  @override
  String get adminPluginsNoneActive => 'ಯಾವುದೇ ಸಕ್ರಿಯ ಪ್ಲಗಿನ್‌ಗಳಿಲ್ಲ';

  @override
  String get adminPluginsNoneRequireRestart =>
      'ಯಾವುದೇ ಪ್ಲಗಿನ್‌ಗಳಿಗೆ ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭದ ಅಗತ್ಯವಿಲ್ಲ';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'ನವೀಕರಣ ಲಭ್ಯವಿದೆ: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'ನವೀಕರಣ ಲಭ್ಯವಿದೆ';

  @override
  String get adminPluginsPendingRemoval =>
      'ಮರುಪ್ರಾರಂಭಿಸಿದ ನಂತರ ತೆಗೆಯುವಿಕೆ ಬಾಕಿಯಿದೆ';

  @override
  String get adminPluginsChangesPending => 'ಬಾಕಿ ಉಳಿದಿರುವ ಬದಲಾವಣೆಗಳು ಪುನರಾರಂಭ';

  @override
  String get adminPluginsEnable => 'ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPluginsDisable => 'ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPluginsInstallUpdate => 'ನವೀಕರಣವನ್ನು ಸ್ಥಾಪಿಸಿ';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'ನವೀಕರಣವನ್ನು ಸ್ಥಾಪಿಸಿ (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'ನಿಮ್ಮ ಹುಡುಕಾಟಕ್ಕೆ ಯಾವುದೇ ಪ್ಯಾಕೇಜ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String get adminPluginsCatalogEmpty => 'ಯಾವುದೇ ಪ್ಯಾಕೇಜ್‌ಗಳು ಲಭ್ಯವಿಲ್ಲ';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ಅನ್ನು ಸ್ಥಾಪಿಸಲಾಗುತ್ತಿದೆ...';
  }

  @override
  String get adminPluginDetailExperimental => 'ಪ್ರಾಯೋಗಿಕ ಏಕೀಕರಣ';

  @override
  String get adminPluginDetailExperimentalContent =>
      'ಪ್ಲಗಿನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಏಕೀಕರಣವು ಇನ್ನೂ ಪ್ರಾಯೋಗಿಕವಾಗಿದೆ. ಕೆಲವು ಕ್ಷೇತ್ರಗಳು ಅಥವಾ ಲೇಔಟ್‌ಗಳು ಇನ್ನೂ ಸರಿಯಾಗಿ ರೆಂಡರ್ ಆಗದೇ ಇರಬಹುದು.';

  @override
  String get adminPluginDetailToggle404 =>
      'ಪ್ಲಗಿನ್ ಅನ್ನು ಟಾಗಲ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ. ಸರ್ವರ್‌ಗೆ ಈ ಪ್ಲಗಿನ್ ಆವೃತ್ತಿಯನ್ನು ಹುಡುಕಲಾಗಲಿಲ್ಲ. ಪ್ಲಗಿನ್‌ಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಲು ಪ್ರಯತ್ನಿಸಿ, ನಂತರ ಮರುಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get adminPluginDetailToggleDioError =>
      'ಪ್ಲಗಿನ್ ಅನ್ನು ಟಾಗಲ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ. ವಿವರಗಳಿಗಾಗಿ ದಯವಿಟ್ಟು ಸರ್ವರ್ ಲಾಗ್‌ಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name ಸೆಟ್ಟಿಂಗ್‌ಗಳು';
  }

  @override
  String get adminPluginDetailDetails => 'ವಿವರಗಳು';

  @override
  String get adminPluginDetailDeveloper => 'ಡೆವಲಪರ್';

  @override
  String get adminPluginDetailRepository => 'ಭಂಡಾರ';

  @override
  String get adminPluginDetailBundled => 'ಬಂಡಲ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get adminPluginDetailEnablePlugin => 'ಪ್ಲಗಿನ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPluginDetailRestartRequired =>
      'ಬದಲಾವಣೆಗಳು ಕಾರ್ಯರೂಪಕ್ಕೆ ಬರಲು ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭದ ಅಗತ್ಯವಿದೆ.';

  @override
  String get adminPluginDetailRemovalPending =>
      'ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭಿಸಿದ ನಂತರ ಈ ಪ್ಲಗಿನ್ ಅನ್ನು ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'ಈ ಪ್ಲಗಿನ್ ಅಸಮರ್ಪಕವಾಗಿದೆ ಮತ್ತು ಸರಿಯಾಗಿ ಕಾರ್ಯನಿರ್ವಹಿಸದೇ ಇರಬಹುದು.';

  @override
  String get adminPluginDetailNotSupported =>
      'ಈ ಪ್ಲಗಿನ್ ಪ್ರಸ್ತುತ ಸರ್ವರ್ ಆವೃತ್ತಿಯಿಂದ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get adminPluginDetailSuperseded =>
      'ಈ ಪ್ಲಗಿನ್ ಅನ್ನು ಹೊಸ ಆವೃತ್ತಿಯಿಂದ ಬದಲಾಯಿಸಲಾಗಿದೆ.';

  @override
  String adminReposLoadFailed(String error) {
    return 'ರೆಪೊಸಿಟರಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminReposRemoveTitle => 'ರೆಪೊಸಿಟರಿಯನ್ನು ತೆಗೆದುಹಾಕಿ';

  @override
  String adminReposRemoveConfirm(String name) {
    return '\"$name\" ಅನ್ನು ತೆಗೆದುಹಾಕಲು ನಿಮಗೆ ಖಚಿತವೇ?';
  }

  @override
  String get adminReposRemove => 'ತೆಗೆದುಹಾಕಿ';

  @override
  String adminReposSaveFailed(String error) {
    return 'ರೆಪೊಸಿಟರಿಗಳನ್ನು ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminReposEmpty => 'ಯಾವುದೇ ರೆಪೊಸಿಟರಿಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿಲ್ಲ';

  @override
  String get adminReposEmptySubtitle =>
      'ಲಭ್ಯವಿರುವ ಪ್ಲಗಿನ್‌ಗಳನ್ನು ಬ್ರೌಸ್ ಮಾಡಲು ರೆಪೊಸಿಟರಿಯನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminReposUnnamed => '(ಹೆಸರಿಲ್ಲದ)';

  @override
  String get adminReposEditTitle => 'ರೆಪೊಸಿಟರಿಯನ್ನು ಸಂಪಾದಿಸಿ';

  @override
  String get adminReposAddTitle => 'ರೆಪೊಸಿಟರಿಯನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminReposUrl => 'ರೆಪೊಸಿಟರಿ URL';

  @override
  String get adminReposNameHint => 'ಉದಾ. Jellyfin ಸ್ಥಿರ';

  @override
  String get adminPluginSettingsInvalidUrl => 'ಅಮಾನ್ಯ URL';

  @override
  String get adminGeneralSettingsTitle => 'ಸಾಮಾನ್ಯ ಸೆಟ್ಟಿಂಗ್ಗಳು';

  @override
  String get adminGeneralMetadataLanguage => 'ಆದ್ಯತೆಯ ಮೆಟಾಡೇಟಾ ಭಾಷೆ';

  @override
  String get adminGeneralMetadataLanguageHint => 'ಉದಾ. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'ಆದ್ಯತೆಯ ಮೆಟಾಡೇಟಾ ದೇಶ';

  @override
  String get adminGeneralMetadataCountryHint => 'ಉದಾ. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'ಲೈಬ್ರರಿ ಸ್ಕ್ಯಾನ್ ಏಕಕಾಲಿಕತೆ';

  @override
  String get adminGeneralImageEncodingLimit => 'ಸಮಾನಾಂತರ ಚಿತ್ರ ಎನ್ಕೋಡಿಂಗ್ ಮಿತಿ';

  @override
  String get adminUnknownError => 'ಅಜ್ಞಾತ ದೋಷ';

  @override
  String get adminBrowse => 'ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get adminCloseBrowser => 'ಬ್ರೌಸರ್ ಅನ್ನು ಮುಚ್ಚಿ';

  @override
  String get adminNetworkingTitle => 'ನೆಟ್ವರ್ಕಿಂಗ್';

  @override
  String get adminNetworkingRestartWarning =>
      'ನೆಟ್‌ವರ್ಕಿಂಗ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಗೆ ಬದಲಾವಣೆಗಳಿಗೆ ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭದ ಅಗತ್ಯವಿರಬಹುದು.';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminNetworkingAddressHint => 'ಉದಾ. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'ತಿಳಿದಿರುವ ಪ್ರಾಕ್ಸಿಗಳು';

  @override
  String get adminNetworkingProxyHint => 'ಉದಾ. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ಶ್ವೇತಪಟ್ಟಿ';

  @override
  String get adminNetworkingBlacklist => 'ಕಪ್ಪುಪಟ್ಟಿ';

  @override
  String get adminNetworkingAddEntry => 'ನಮೂದನ್ನು ಸೇರಿಸಿ';

  @override
  String get adminBrandingTitle => 'ಬ್ರ್ಯಾಂಡಿಂಗ್';

  @override
  String get adminBrandingLoginDisclaimer => 'ಲಾಗಿನ್ ಹಕ್ಕು ನಿರಾಕರಣೆ';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'ಲಾಗಿನ್ ಫಾರ್ಮ್‌ನ ಕೆಳಗೆ HTML ಅನ್ನು ಪ್ರದರ್ಶಿಸಲಾಗುತ್ತದೆ';

  @override
  String get adminBrandingCustomCss => 'ಕಸ್ಟಮ್ CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'ವೆಬ್ ಇಂಟರ್ಫೇಸ್‌ಗೆ ಕಸ್ಟಮ್ CSS ಅನ್ವಯಿಸಲಾಗಿದೆ';

  @override
  String get adminBrandingEnableSplash => 'ಸ್ಪ್ಲಾಶ್ ಪರದೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminBrandingSplashUpload => 'ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get adminBrandingSplashUploaded => 'ಸ್ಪ್ಲಾಶ್‌ಸ್ಕ್ರೀನ್ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get adminBrandingSplashUploadFailed =>
      'ಸ್ಪ್ಲಾಶ್‌ಸ್ಕ್ರೀನ್ ಅಪ್‌ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get adminBrandingSplashDeleted => 'ಸ್ಪ್ಲಾಶ್‌ಸ್ಕ್ರೀನ್ ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String get adminBrandingNoSplash => 'ಕಸ್ಟಮ್ ಸ್ಪ್ಲಾಶ್‌ಸ್ಕ್ರೀನ್ ಇಲ್ಲ';

  @override
  String get adminPlaybackHwAccel => 'ಯಂತ್ರಾಂಶ ವೇಗವರ್ಧನೆ';

  @override
  String get adminPlaybackHwAccelLabel => 'ಯಂತ್ರಾಂಶ ವೇಗವರ್ಧನೆ';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'ಹಾರ್ಡ್‌ವೇರ್ ಎನ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackQsvDevice => 'QSV ಸಾಧನ';

  @override
  String get adminPlaybackEnhancedNvdec => 'ವರ್ಧಿತ NVDEC ಡಿಕೋಡರ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'ಸಿಸ್ಟಂ ಸ್ಥಳೀಯ ಹಾರ್ಡ್‌ವೇರ್ ಡಿಕೋಡರ್‌ಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC ಡಿಕೋಡಿಂಗ್';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 ಡಿಕೋಡಿಂಗ್';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bit ಡಿಕೋಡಿಂಗ್';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit ಡಿಕೋಡಿಂಗ್';

  @override
  String get adminPlaybackHwEncodingSection => 'ಹಾರ್ಡ್‌ವೇರ್ ಎನ್‌ಕೋಡಿಂಗ್';

  @override
  String get adminPlaybackAllowHevcEncoding =>
      'HEVC ಎನ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 ಎನ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel ಕಡಿಮೆ-ಶಕ್ತಿಯ H.264 ಎನ್‌ಕೋಡರ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel ಕಡಿಮೆ-ಶಕ್ತಿಯ HEVC ಎನ್‌ಕೋಡರ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackToneMapping => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್';

  @override
  String get adminPlaybackEnableTonemapping => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಅಲ್ಗಾರಿದಮ್';

  @override
  String get adminPlaybackTonemappingMode => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಮೋಡ್';

  @override
  String get adminPlaybackTonemappingRange => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ರೇಂಜ್';

  @override
  String get adminPlaybackTonemappingDesat => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಡಿಸ್ಯಾಚುರೇಶನ್';

  @override
  String get adminPlaybackTonemappingPeak => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಪೀಕ್';

  @override
  String get adminPlaybackTonemappingParam => 'ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಪ್ಯಾರಾಮೀಟರ್';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಹೊಳಪು';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP ಟೋನ್ ಮ್ಯಾಪಿಂಗ್ ಕಾಂಟ್ರಾಸ್ಟ್';

  @override
  String get adminPlaybackEncoderPreset => 'ಎನ್‌ಕೋಡರ್ ಪ್ರಿಸೆಟ್';

  @override
  String get adminPlaybackH264Crf => 'H.264 ಎನ್‌ಕೋಡಿಂಗ್ CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) ಎನ್‌ಕೋಡಿಂಗ್ CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'ಡಿಇಂಟರ್‌ಲೇಸ್ ವಿಧಾನ';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ಡಿಇಂಟರ್‌ಲೇಸ್ ಮಾಡುವಾಗ ಫ್ರೇಮ್ ದರವನ್ನು ದ್ವಿಗುಣಗೊಳಿಸಿ';

  @override
  String get adminPlaybackAudioSection => 'ಆಡಿಯೋ';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'ಆಡಿಯೋ VBR ಎನ್‌ಕೋಡಿಂಗ್ ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackDownmixBoost => 'ಆಡಿಯೋ ಡೌನ್‌ಮಿಕ್ಸ್ ಬೂಸ್ಟ್';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ಸ್ಟೀರಿಯೋ ಡೌನ್‌ಮಿಕ್ಸ್ ಅಲ್ಗಾರಿದಮ್';

  @override
  String get adminPlaybackMaxMuxingQueue => 'ಗರಿಷ್ಠ ಮಕ್ಸಿಂಗ್ ಕ್ಯೂ ಗಾತ್ರ';

  @override
  String get adminPlaybackAutoOption => 'ಆಟೋ';

  @override
  String get adminPlaybackEncoding => 'ಎನ್ಕೋಡಿಂಗ್';

  @override
  String get adminPlaybackEncodingThreads => 'ಎನ್ಕೋಡಿಂಗ್ ಥ್ರೆಡ್ಗಳು';

  @override
  String get adminPlaybackFallbackFont => 'ಫಾಲ್ಬ್ಯಾಕ್ ಫಾಂಟ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminPlaybackFallbackFontPath => 'ಫಾಲ್ಬ್ಯಾಕ್ ಫಾಂಟ್ ಮಾರ್ಗ';

  @override
  String get adminPlaybackStreaming => 'ಸ್ಟ್ರೀಮಿಂಗ್';

  @override
  String get adminResumeVideo => 'ವೀಡಿಯೊ';

  @override
  String get adminResumeAudiobooks => 'ಆಡಿಯೋಬುಕ್‌ಗಳು';

  @override
  String get adminStreamingBitrateLimit =>
      'ರಿಮೋಟ್ ಕ್ಲೈಂಟ್ ಬಿಟ್ರೇಟ್ ಮಿತಿ (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'ಅನಿಯಮಿತಕ್ಕೆ ಖಾಲಿ ಅಥವಾ 0 ಅನ್ನು ಬಿಡಿ';

  @override
  String get adminTrickplayHwAccel => 'ಹಾರ್ಡ್‌ವೇರ್ ವೇಗವರ್ಧನೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminTrickplayHwEncoding =>
      'ಹಾರ್ಡ್‌ವೇರ್ ಎನ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'ಕೀ ಫ್ರೇಮ್ ಮಾತ್ರ ಹೊರತೆಗೆಯುವಿಕೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'ವೇಗವಾಗಿ ಆದರೆ ಕಡಿಮೆ ನಿಖರತೆ';

  @override
  String get adminTrickplayNonBlocking => 'ನಾನ್-ಬ್ಲಾಕಿಂಗ್';

  @override
  String get adminTrickplayBlocking => 'ತಡೆಯುವುದು';

  @override
  String get adminTrickplayPriorityHigh => 'ಹೆಚ್ಚು';

  @override
  String get adminTrickplayPriorityAboveNormal => 'ಸಾಮಾನ್ಯಕ್ಕಿಂತ ಹೆಚ್ಚು';

  @override
  String get adminTrickplayPriorityNormal => 'ಸಾಮಾನ್ಯ';

  @override
  String get adminTrickplayPriorityBelowNormal => 'ಸಾಮಾನ್ಯಕ್ಕಿಂತ ಕೆಳಗೆ';

  @override
  String get adminTrickplayPriorityIdle => 'ಐಡಲ್';

  @override
  String get adminTrickplayImageSettings => 'ಚಿತ್ರ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get adminTrickplayInterval => 'ಮಧ್ಯಂತರ (ಮಿಸೆ)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'ಚೌಕಟ್ಟುಗಳನ್ನು ಸೆರೆಹಿಡಿಯಲು ಎಷ್ಟು ಬಾರಿ';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'ಅಲ್ಪವಿರಾಮದಿಂದ ಬೇರ್ಪಡಿಸಿದ ಪಿಕ್ಸೆಲ್ ಅಗಲಗಳು (ಉದಾ. 320)';

  @override
  String get adminTrickplayQuality => 'ಗುಣಮಟ್ಟ';

  @override
  String get adminTrickplayQScale => 'ಗುಣಮಟ್ಟದ ಪ್ರಮಾಣ';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'ಕಡಿಮೆ ಮೌಲ್ಯಗಳು = ಉತ್ತಮ ಗುಣಮಟ್ಟ, ದೊಡ್ಡ ಫೈಲ್‌ಗಳು';

  @override
  String get adminTrickplayJpegQuality => 'JPEG ಗುಣಮಟ್ಟ';

  @override
  String get adminTrickplayProcessing => 'ಸಂಸ್ಕರಣೆ';

  @override
  String get adminTasksEmpty => 'ಯಾವುದೇ ನಿಗದಿತ ಕಾರ್ಯಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminTasksNoFilterMatch =>
      'ಪ್ರಸ್ತುತ ಫಿಲ್ಟರ್‌ಗೆ ಯಾವುದೇ ಕಾರ್ಯಗಳು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String get adminTaskCancelling => 'ರದ್ದುಗೊಳಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get adminTaskRunning => 'ಚಾಲನೆಯಲ್ಲಿದೆ...';

  @override
  String get adminTaskNeverRun => 'ಎಂದಿಗೂ ಓಡುವುದಿಲ್ಲ';

  @override
  String get adminTaskStop => 'ನಿಲ್ಲಿಸಿ';

  @override
  String get adminRunningTasks => 'ಚಾಲನೆಯಲ್ಲಿರುವ ಕಾರ್ಯಗಳು';

  @override
  String get adminTaskRun => 'ಓಡು';

  @override
  String get adminTaskDetailLastExecution => 'ಕೊನೆಯ ಮರಣದಂಡನೆ';

  @override
  String get adminTaskDetailStarted => 'ಪ್ರಾರಂಭಿಸಲಾಗಿದೆ';

  @override
  String get adminTaskDetailEnded => 'ಕೊನೆಗೊಂಡಿದೆ';

  @override
  String get adminTaskDetailDuration => 'ಅವಧಿ';

  @override
  String get adminTaskDetailErrorLabel => 'ದೋಷ:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'ಪ್ರತಿದಿನ $time ಕ್ಕೆ';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ಪ್ರತಿ $day $time ಕ್ಕೆ';
  }

  @override
  String get adminTaskTriggerStartup => 'ಅಪ್ಲಿಕೇಶನ್ ಪ್ರಾರಂಭದಲ್ಲಿ';

  @override
  String get adminTaskTriggerTypeDaily => 'ಪ್ರತಿದಿನ';

  @override
  String get adminTaskTriggerTypeWeekly => 'ಸಾಪ್ತಾಹಿಕ';

  @override
  String get adminTaskTriggerTypeInterval => 'ಮಧ್ಯಂತರದಲ್ಲಿ';

  @override
  String get adminTaskTriggerIntervalLabel => 'ಮಧ್ಯಂತರ';

  @override
  String get adminTaskTriggerEveryHour => 'ಪ್ರತಿ ಗಂಟೆಗೆ';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಗಂಟೆಗಳು',
      one: '1 ಗಂಟೆ',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'ಸಮಯ';

  @override
  String get adminActivityJustNow => 'ಈಗಷ್ಟೇ';

  @override
  String get adminActivityLastHour => 'ಕೊನೆಯ ಗಂಟೆ';

  @override
  String get adminActivityToday => 'ಇಂದು';

  @override
  String get adminActivityYesterday => 'ನಿನ್ನೆ';

  @override
  String get adminActivityOlder => 'ಹಳೆಯದು';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysದಿ ಹಿಂದೆ';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursಗಂ ಹಿಂದೆ';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesನಿ ಹಿಂದೆ';
  }

  @override
  String get adminActivityNow => 'ಈಗ';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesನಿ';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursಗಂ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysದಿ';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'ಸೀಕ್ ಪೂರ್ವವೀಕ್ಷಣೆ ಥಂಬ್‌ನೇಲ್‌ಗಳಿಗಾಗಿ trickplay ಚಿತ್ರ ರಚನೆಯನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಿ.';

  @override
  String get adminNetworkingPublicHttpsPort => 'ಸಾರ್ವಜನಿಕ HTTPS ಪೋರ್ಟ್';

  @override
  String get adminNetworkingBaseUrl => 'ಮೂಲ URL';

  @override
  String get adminNetworkingBaseUrlHint => 'ಉದಾ. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'ಸಾರ್ವಜನಿಕ HTTP ಪೋರ್ಟ್';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS ಅಗತ್ಯವಿದೆ';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'ಎಲ್ಲಾ ರಿಮೋಟ್ ವಿನಂತಿಗಳನ್ನು HTTPS ಗೆ ಮರುನಿರ್ದೇಶಿಸಿ. ಸರ್ವರ್‌ಗೆ ಮಾನ್ಯ ಪ್ರಮಾಣಪತ್ರ ಇಲ್ಲದಿದ್ದರೆ ಇದು ಯಾವುದೇ ಪರಿಣಾಮ ಬೀರುವುದಿಲ್ಲ.';

  @override
  String get adminNetworkingCertPassword => 'ಪ್ರಮಾಣಪತ್ರ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminNetworkingLocalSubnets => 'LAN ನೆಟ್‌ವರ್ಕ್‌ಗಳು';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'ರಿಮೋಟ್ ಐಪಿ ಫಿಲ್ಟರ್';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ಸಾಧನ';

  @override
  String get adminPlaybackAutomatic => '0 = ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get adminPlaybackTranscodeTempPath => 'ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ತಾಪ ಮಾರ್ಗ';

  @override
  String get adminPlaybackSegmentDeletion => 'ವಿಭಾಗ ಅಳಿಸುವಿಕೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminPlaybackSegmentKeep => 'ಸೆಗ್ಮೆಂಟ್ ಕೀಪ್ (ಸೆಕೆಂಡ್)';

  @override
  String get adminPlaybackThrottleBuffering => 'ಥ್ರೊಟಲ್ ಬಫರಿಂಗ್';

  @override
  String get adminPlaybackThrottleDelay => 'ಥ್ರಾಟಲ್ ವಿಳಂಬ (ಸೆಕೆಂಡುಗಳು)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'ತಕ್ಷಣದ ಉಪಶೀರ್ಷಿಕೆ ಹೊರತೆಗೆಯುವಿಕೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get adminResumeMinPct => 'ಕನಿಷ್ಠ ಪುನರಾರಂಭದ ಶೇಕಡಾವಾರು';

  @override
  String get adminResumeMinPctSubtitle =>
      'ಪ್ರಗತಿಯನ್ನು ಉಳಿಸಲು ಈ ಶೇಕಡಾವಾರು ಪ್ರಮಾಣವನ್ನು ಮೀರಿ ವಿಷಯವನ್ನು ಪ್ಲೇ ಮಾಡಬೇಕು';

  @override
  String get adminResumeMaxPct => 'ಗರಿಷ್ಠ ಪುನರಾರಂಭದ ಶೇಕಡಾವಾರು';

  @override
  String get adminResumeMaxPctSubtitle =>
      'ಈ ಶೇಕಡಾವಾರು ನಂತರ ವಿಷಯವನ್ನು ಸಂಪೂರ್ಣವಾಗಿ ಪ್ಲೇ ಮಾಡಲಾಗಿದೆ ಎಂದು ಪರಿಗಣಿಸಲಾಗುತ್ತದೆ';

  @override
  String get adminResumeMinDuration => 'ಕನಿಷ್ಠ ಪುನರಾರಂಭದ ಅವಧಿ (ಸೆಕೆಂಡ್‌ಗಳು)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'ಇದಕ್ಕಿಂತ ಚಿಕ್ಕದಾದ ಐಟಂಗಳನ್ನು ಪುನರಾರಂಭಿಸಲಾಗುವುದಿಲ್ಲ';

  @override
  String get adminTrickplayScanBehavior => 'ನಡವಳಿಕೆಯನ್ನು ಸ್ಕ್ಯಾನ್ ಮಾಡಿ';

  @override
  String get adminTrickplayProcessPriority => 'ಪ್ರಕ್ರಿಯೆಯ ಆದ್ಯತೆ';

  @override
  String get adminTrickplayTileWidth => 'ಟೈಲ್ ಅಗಲ';

  @override
  String get adminTrickplayTileHeight => 'ಟೈಲ್ ಎತ್ತರ';

  @override
  String get adminTrickplayProcessThreads => 'ಪ್ರಕ್ರಿಯೆ ಎಳೆಗಳು';

  @override
  String get adminTrickplayWidthResolutions => 'ಅಗಲ ನಿರ್ಣಯಗಳು';

  @override
  String get adminMetadataDefault => 'ಡೀಫಾಲ್ಟ್';

  @override
  String get adminMetadataContentTypeUpdated =>
      'ವಿಷಯ ಪ್ರಕಾರವನ್ನು ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'ವಿಷಯ ಪ್ರಕಾರವನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'ನಿಧಾನ ಪ್ರತಿಕ್ರಿಯೆ ಮಿತಿ (ಮಿಸೆ)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'ನಿಧಾನ ಪ್ರತಿಕ್ರಿಯೆ ಎಚ್ಚರಿಕೆಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get adminGeneralSectionServer => 'ಸರ್ವರ್';

  @override
  String get adminGeneralSectionMetadata => 'ಮೆಟಾಡೇಟಾ';

  @override
  String get adminGeneralSectionPaths => 'ಪಥಗಳು';

  @override
  String get adminGeneralSectionPerformance => 'ಕಾರ್ಯಕ್ಷಮತೆ';

  @override
  String get adminGeneralCachePath => 'ಸಂಗ್ರಹ ಮಾರ್ಗ';

  @override
  String get adminGeneralMetadataPath => 'ಮೆಟಾಡೇಟಾ ಮಾರ್ಗ';

  @override
  String get adminGeneralServerName => 'ಸರ್ವರ್ ಹೆಸರು';

  @override
  String get adminGeneralDisplayLanguage => 'ಆದ್ಯತೆಯ ಪ್ರದರ್ಶನ ಭಾಷೆ';

  @override
  String get adminSettingsLoadFailed =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'ಮ್ಯಾಪಿಂಗ್‌ಗಳನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'ಸಮಯ ಮಿತಿ: $duration';
  }

  @override
  String get folders => 'ಫೋಲ್ಡರ್‌ಗಳು';

  @override
  String get libraries => 'ಲೈಬ್ರರಿಗಳು';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get syncPlayDisabledMessage =>
      'ಸಿಂಕ್ರೊನೈಸ್ ಮಾಡಿದ ಪ್ಲೇಬ್ಯಾಕ್ ಅನ್ನು ಬಳಸಲು ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ SyncPlay ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get syncPlayServerUnsupportedTitle => 'ಸರ್ವರ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay ಗೆ Jellyfin ಸರ್ವರ್ ಅಗತ್ಯವಿದೆ. ಪ್ರಸ್ತುತ ಸರ್ವರ್ ಇದನ್ನು ಬೆಂಬಲಿಸುವುದಿಲ್ಲ.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay ಗುಂಪು';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay ಗುಂಪು';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ಭಾಗವಹಿಸುವವರು',
      one: '# ಭಾಗವಹಿಸುವವರು',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'ಕಾಯುವುದನ್ನು ನಿರ್ಲಕ್ಷಿಸಿ';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'ಈ ಸಾಧನವು ಬಫರ್ ಆಗಿರುವಾಗ ಗುಂಪನ್ನು ಹಿಡಿದಿಟ್ಟುಕೊಳ್ಳಬೇಡಿ';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'ನಿಧಾನಗತಿಯ ಸದಸ್ಯರಿಗೆ ಕಾಯದೆ ಸ್ಥಳೀಯವಾಗಿ ಮುಂದುವರಿಯಿರಿ';

  @override
  String get syncPlayRepeat => 'ಪುನರಾವರ್ತಿಸಿ';

  @override
  String get syncPlayRepeatSubtitle =>
      'ಒಂದು ಐಟಂ ಅಥವಾ ಇಡೀ ಸರತಿಯನ್ನು ಮತ್ತೆ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get syncPlayRepeatOne => 'ಒಂದು';

  @override
  String get syncPlayShuffleSubtitle =>
      'ಸರತಿಯನ್ನು ಕ್ರಮದಲ್ಲಿ ಅಥವಾ ಶಫಲ್‌ನಲ್ಲಿ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get syncPlayShuffleModeShuffled => 'ಷಫಲ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get syncPlayShuffleModeSorted => 'ವಿಂಗಡಿಸಲಾಗಿದೆ';

  @override
  String get syncPlayParticipantYou => 'ನೀವು';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'ಸರತಿಯಲ್ಲಿ ಇನ್ನೂ ಏನೂ ಇಲ್ಲ';

  @override
  String get syncPlayOthersCanJoinHint =>
      'ಈ ಗುಂಪು ಇರುವವರೆಗೆ ಇತರರು ತಮ್ಮ SyncPlay ಪರದೆಯಿಂದ ಸೇರಬಹುದು.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'ಪ್ರಸ್ತುತ ಪ್ಲೇಬ್ಯಾಕ್ ಕ್ಯೂ ಅನ್ನು ಸಿಂಕ್ ಮಾಡಿ';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'ಗುಂಪಿನ ಸರದಿಯನ್ನು ಸ್ಥಳೀಯವಾಗಿ ಪ್ಲೇ ಮಾಡುವುದರೊಂದಿಗೆ ಬದಲಾಯಿಸಿ';

  @override
  String get syncPlayLeaveGroup => 'ಗುಂಪನ್ನು ತೊರೆಯಿರಿ';

  @override
  String get syncPlayGroupQueue => 'ಗುಂಪು ಸರದಿ';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'ಐಟಂ $index';
  }

  @override
  String get syncPlayPlayNow => 'ಈಗ ಆಟವಾಡಿ';

  @override
  String get syncPlayCreateNewGroup => 'ಹೊಸ ಗುಂಪನ್ನು ರಚಿಸಿ';

  @override
  String get syncPlayCreateGroupSubtitle => 'ಸೇರುವ ಎಲ್ಲರೊಂದಿಗೆ ಒಟ್ಟಿಗೆ ನೋಡಿ';

  @override
  String get syncPlayGroupName => 'ಗುಂಪಿನ ಹೆಸರು';

  @override
  String get syncPlayDefaultGroupName => 'ನನ್ನ SyncPlay ಗುಂಪು';

  @override
  String get syncPlayCreateGroup => 'ಗುಂಪನ್ನು ರಚಿಸಿ';

  @override
  String get syncPlayAvailableGroups => 'ಲಭ್ಯವಿರುವ ಗುಂಪುಗಳು';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'ಲಭ್ಯವಿರುವ ಗುಂಪುಗಳು · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'ಯಾವುದೇ ಗುಂಪುಗಳು ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಇತರರು ರಚಿಸುವ ಗುಂಪುಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay ಗುಂಪಿಗೆ ಸೇರುವುದೇ?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay ಗುಂಪಿಗೆ ಸೇರುವುದರಿಂದ ನಿಮ್ಮ ಪ್ರಸ್ತುತ ಪ್ಲೇಬ್ಯಾಕ್ ಸರದಿಯನ್ನು ಬದಲಾಯಿಸಬಹುದು. ಮುಂದುವರಿಸುವುದೇ?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'ಗುಂಪಿಗೆ ಸೇರುವುದರಿಂದ ನಿಮ್ಮ ಪ್ರಸ್ತುತ ಪ್ಲೇಬ್ಯಾಕ್ ಸರತಿ ಬದಲಾಗಬಹುದು.';

  @override
  String get syncPlayJoin => 'ಸೇರಿಕೊಳ್ಳಿ';

  @override
  String get syncPlayStateIdle => 'ಐಡಲ್';

  @override
  String get syncPlayStateWaiting => 'ಕಾಯುತ್ತಿದೆ';

  @override
  String get syncPlayStatePaused => 'ವಿರಾಮಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get syncPlayStatePlaying => 'ನುಡಿಸುತ್ತಿದೆ';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay ಗುಂಪಿಗೆ ಸೇರಿದರು';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay ಗುಂಪಿನಿಂದ ಹೊರಟರು';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay ಪ್ರವೇಶವನ್ನು ನಿರಾಕರಿಸಲಾಗಿದೆ';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ಈ SyncPlay ಗುಂಪಿನಲ್ಲಿ ನೀವು ಒಂದು ಅಥವಾ ಹೆಚ್ಚಿನ ಐಟಂಗಳಿಗೆ ಪ್ರವೇಶವನ್ನು ಹೊಂದಿಲ್ಲ. ಲೈಬ್ರರಿ ಅನುಮತಿಗಳನ್ನು ಪರಿಶೀಲಿಸಲು ಅಥವಾ ಬೇರೆ ಸರತಿಯನ್ನು ಆಯ್ಕೆ ಮಾಡಲು ಗುಂಪಿನ ಮಾಲೀಕರನ್ನು ಕೇಳಿ.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName ಗೆ ಪ್ಲೇಬ್ಯಾಕ್ ಸಿಂಕ್ ಮಾಡಲಾಗುತ್ತಿದೆ';
  }

  @override
  String get voiceSearchUnavailable => 'ಧ್ವನಿ ಹುಡುಕಾಟ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ವಿಫಲವಾಗಿದೆ';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'ಈ Dolby Vision ಸ್ಟ್ರೀಮ್‌ಗಾಗಿ ನೇರವಾದ ಪ್ಲೇ ಪ್ರಾರಂಭಿಸಲು ವಿಫಲವಾಗಿದೆ. ಸರ್ವರ್ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಬಳಸಿ ಮರುಪ್ರಯತ್ನಿಸುವುದೇ?';

  @override
  String get retryWithTranscode => 'ಟ್ರಾನ್ಸ್‌ಕೋಡ್‌ನೊಂದಿಗೆ ಮರುಪ್ರಯತ್ನಿಸಿ';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision ಬೆಂಬಲಿತವಾಗಿಲ್ಲ';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'ಈ ಸಾಧನವು ನೇರವಾಗಿ Dolby Vision ವಿಷಯವನ್ನು ಡಿಕೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ. HDR10 ಫಾಲ್‌ಬ್ಯಾಕ್ ಬಳಸಿ ಅಥವಾ ಸರ್ವರ್ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅನ್ನು ವಿನಂತಿಸಿ.';

  @override
  String get rememberMyChoice => 'ನನ್ನ ಆಯ್ಕೆಯನ್ನು ನೆನಪಿಡಿ';

  @override
  String get playHdr10Fallback => 'HDR10 ಫಾಲ್ಬ್ಯಾಕ್ ಅನ್ನು ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get requestTranscode => 'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಅನ್ನು ವಿನಂತಿಸಿ';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ಸಾಲುಗಳು ಪತ್ತೆಯಾಗಿವೆ',
      one: '# ಸಾಲು ಪತ್ತೆಯಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'ಎಲ್ಲವನ್ನೂ ನೋಡಿ';

  @override
  String get noItems => 'ಯಾವುದೇ ಐಟಂಗಳಿಲ್ಲ';

  @override
  String get switchUser => 'ಬಳಕೆದಾರರನ್ನು ಬದಲಿಸಿ';

  @override
  String get remoteControl => 'ರಿಮೋಟ್ ಕಂಟ್ರೋಲ್';

  @override
  String get mediaBarLoading => 'ಮೀಡಿಯಾ ಬಾರ್ ಲೋಡ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get mediaBarError => 'ಮೀಡಿಯಾ ಬಾರ್ ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get offlineServerUnavailable =>
      'ಇಂಟರ್ನೆಟ್‌ಗೆ ಸಂಪರ್ಕಗೊಂಡಿದೆ, ಆದರೆ ಪ್ರಸ್ತುತ ಸರ್ವರ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get offlineNoInternet =>
      'ನೀವು ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿರುವಿರಿ. ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ವಿಷಯ ಮಾತ್ರ ಲಭ್ಯವಿದೆ.';

  @override
  String get offlineFileNotAvailable => 'ಫೈಲ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get offlineSwitchServer => 'ಸರ್ವರ್ ಬದಲಿಸಿ';

  @override
  String get offlineSavedMedia => 'ಉಳಿಸಿದ ಮಾಧ್ಯಮ';

  @override
  String get offlineBannerTitle => 'ನೀವು ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿದ್ದೀರಿ';

  @override
  String get offlineBannerSubtitle => 'ನಿಮ್ಮ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ತೋರಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get serverUnreachableBannerTitle =>
      'ನಿಮ್ಮ ಸರ್ವರ್ ಅನ್ನು ತಲುಪಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ';

  @override
  String get serverUnreachableBannerSubtitle =>
      'ಅದು ಮರಳುವವರೆಗೆ ಡೌನ್‌ಲೋಡ್‌ಗಳಿಂದ ಪ್ಲೇ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'ರಿಮೋಟ್ ಪ್ಲೇಬ್ಯಾಕ್';

  @override
  String castControlFailed(String error) {
    return 'ಕಾಸ್ಟ್ ನಿಯಂತ್ರಣ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind ನಿಯಂತ್ರಣಗಳು';
  }

  @override
  String get castDeviceVolume => 'ಸಾಧನದ ಪರಿಮಾಣ';

  @override
  String get castVolumeUnavailable => 'ಲಭ್ಯವಿಲ್ಲ';

  @override
  String castStopKind(String kind) {
    return '$kind ನಿಲ್ಲಿಸಿ';
  }

  @override
  String get audioLabel => 'ಆಡಿಯೋ';

  @override
  String get subtitlesLabel => 'ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get pinConfirmTitle => 'ಪಿನ್ ಅನ್ನು ದೃಢೀಕರಿಸಿ';

  @override
  String get pinSetTitle => 'ಪಿನ್ ಹೊಂದಿಸಿ';

  @override
  String get pinEnterTitle => 'ಪಿನ್ ನಮೂದಿಸಿ';

  @override
  String get pinReenterToConfirm => 'ಖಚಿತಪಡಿಸಲು ನಿಮ್ಮ ಪಿನ್ ಅನ್ನು ಮರು-ನಮೂದಿಸಿ';

  @override
  String pinEnterNDigit(int length) {
    return '$length-ಅಂಕಿಯ PIN ನಮೂದಿಸಿ';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'ನಿಮ್ಮ $length-ಅಂಕಿಯ PIN ನಮೂದಿಸಿ';
  }

  @override
  String get kidsMode => 'ಮಕ್ಕಳ ಮೋಡ್';

  @override
  String get kidsModeSubtitle =>
      'ಆ್ಯಪ್ ಅನ್ನು ಸರಳಗೊಳಿಸಿ ಮತ್ತು ಹೊರಬರುವುದನ್ನು PIN ಮೂಲಕ ಲಾಕ್ ಮಾಡಿ';

  @override
  String get kidsModeExit => 'ಮಕ್ಕಳ ಮೋಡ್‌ನಿಂದ ನಿರ್ಗಮಿಸಿ';

  @override
  String get kidsModeExitSubtitle => 'ಪೂರ್ಣ ಆಪ್ ಮರುಸ್ಥಾಪಿಸಲು ನಿಮ್ಮ PIN ನಮೂದಿಸಿ';

  @override
  String get kidsModeNoPin =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಕಿಡ್ಸ್ ಮೋಡ್ PIN ಇಲ್ಲ, ಆದ್ದರಿಂದ ಕಿಡ್ಸ್ ಮೋಡ್ ಆನ್ ಆಗಿಯೇ ಇರುತ್ತದೆ. ಆಪ್‌ನ ಡೇಟಾವನ್ನು ತೆರವುಗೊಳಿಸಿದರೆ ಅದು ಆಫ್ ಆಗುತ್ತದೆ.';

  @override
  String get kidsShowsTitle => 'ನನ್ನ ಸರಣಿಗಳು';

  @override
  String get kidsShowsSayIt => 'ಹೇಳಿ';

  @override
  String get kidsShowsSpellIt => 'ಅಕ್ಷರ ಜೋಡಿಸಿ';

  @override
  String get kidsShowsEmpty => 'ಇಲ್ಲಿ ಇನ್ನೂ ಯಾವುದೇ ಸರಣಿಗಳಿಲ್ಲ';

  @override
  String get kidsSpellPickLetter => 'ಒಂದು ಅಕ್ಷರ ಆರಿಸಿ';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” ಎಂಬ ಹೆಸರಿನಲ್ಲಿ ಏನೂ ಇಲ್ಲ';
  }

  @override
  String get kidsSpellTryAnother =>
      'ಬೇರೆ ಅಕ್ಷರವನ್ನು ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ಇವುಗಳಲ್ಲಿ ಒಂದನ್ನು ಆರಿಸಿ';

  @override
  String get kidsMoviesTitle => 'ನನ್ನ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get kidsMoviesEmpty => 'ಇಲ್ಲಿ ಇನ್ನೂ ಯಾವುದೇ ಚಲನಚಿತ್ರಗಳಿಲ್ಲ';

  @override
  String get kidsGamesTitle => 'ನನ್ನ ಆಟಗಳು';

  @override
  String get kidsGamesEmpty => 'ಇಲ್ಲಿ ಇನ್ನೂ ಯಾವುದೇ ಆಟಗಳಿಲ್ಲ';

  @override
  String kidsHomeGreeting(String name) {
    return 'ಹಾಯ್, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names ಅವರನ್ನು ಕೇಳಿ';
  }

  @override
  String get kidsModeAskSubtitle =>
      'ಕಿಡ್ಸ್ ಮೋಡ್ ಆಫ್ ಮಾಡಲು ಅವರಿಗೆ ಸಂದೇಶ ಕಳುಹಿಸುತ್ತದೆ';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ಅಥವಾ $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names ಅವರ ಉತ್ತರಕ್ಕಾಗಿ ಕಾಯಲಾಗುತ್ತಿದೆ';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title ಸರಿ ಎಂದಿದ್ದಾರೆ';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ಈಗ ಬೇಡ ಎಂದಿದ್ದಾರೆ';
  }

  @override
  String get kidsModeAskEnded => 'ಯಾರೂ ಉತ್ತರಿಸಲಿಲ್ಲ. ನೀವು ನಂತರ ಮತ್ತೆ ಕೇಳಬಹುದು.';

  @override
  String get kidsModeAskFailed => 'ಸಂದೇಶ ತಲುಪಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String kidsAskTitle(String name) {
    return '$name ಮಕ್ಕಳ ಮೋಡ್‌ನಿಂದ ಹೊರಬರಲು ಬಯಸುತ್ತಿದ್ದಾರೆ';
  }

  @override
  String kidsAskBody(String name) {
    return 'ಅನುಮೋದಿಸಿದರೆ $name ಬಳಸುತ್ತಿರುವ ಸಾಧನದಲ್ಲಿ ಮಕ್ಕಳ ಮೋಡ್ ಆಫ್ ಆಗುತ್ತದೆ.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name ಅವರಿಗಾಗಿ ಮಕ್ಕಳ ಮೋಡ್ ಆಫ್ ಆಗುತ್ತಿದೆ';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name ಅವರಿಗಾಗಿ ಮಕ್ಕಳ ಮೋಡ್ ಆನ್‌ನಲ್ಲಿಯೇ ಇರುತ್ತದೆ';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ಈಗಾಗಲೇ ಉತ್ತರಿಸಿದ್ದಾರೆ';
  }

  @override
  String get kidsAskGone => 'ಈ ವಿನಂತಿ ಮುಗಿದಿದೆ';

  @override
  String get kidsAskInKidsMode =>
      'ಈ ಸಾಧನ ಮಕ್ಕಳ ಮೋಡ್‌ನಲ್ಲಿದೆ, ಆದ್ದರಿಂದ ಪೋಷಕರು ತಮ್ಮದೇ ಸಾಧನದಿಂದ ಉತ್ತರಿಸಬೇಕು.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name ಗೆ ಬದಲಾಯಿಸಲು ಮಕ್ಕಳ ಮೋಡ್ PIN ನಮೂದಿಸಿ';
  }

  @override
  String get kidsPlayerWords => 'ಪರದೆಯ ಮೇಲಿನ ಪದಗಳು';

  @override
  String get kidsPlayerAlmostDone => 'ಇನ್ನೇನು ಮುಗಿಯಿತು!';

  @override
  String get pinIncorrect => 'ತಪ್ಪಾದ ಪಿನ್';

  @override
  String pinTryAgainIn(String wait) {
    return 'ತುಂಬಾ ಬಾರಿ ಪ್ರಯತ್ನಿಸಲಾಗಿದೆ. $wait ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get pinMismatch => 'ಪಿನ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ';

  @override
  String get pinForgot => 'ಪಿನ್ ಮರೆತಿರುವಿರಾ?';

  @override
  String get pinClear => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get pinBackspace => 'ಬ್ಯಾಕ್‌ಸ್ಪೇಸ್';

  @override
  String get quickConnectAuthorized =>
      'Quick Connect ವಿನಂತಿಯನ್ನು ಅಧಿಕೃತಗೊಳಿಸಲಾಗಿದೆ.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect ಕೋಡ್ ಅಮಾನ್ಯವಾಗಿದೆ ಅಥವಾ ಅವಧಿ ಮೀರಿದೆ.';

  @override
  String get quickConnectNotSupported =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ Quick Connect ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect ಕೋಡ್ ಅನ್ನು ಅಧಿಕೃತಗೊಳಿಸಲು ವಿಫಲವಾಗಿದೆ.';

  @override
  String get quickConnectDisabled =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ Quick Connect ನಿಷ್ಕ್ರಿಯಗೊಂಡಿದೆ.';

  @override
  String get quickConnectForbidden =>
      'ನಿಮ್ಮ ಖಾತೆಯು ಈ Quick Connect ವಿನಂತಿಯನ್ನು ಅಧಿಕೃತಗೊಳಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect ಕೋಡ್ ಕಂಡುಬಂದಿಲ್ಲ. ಹೊಸ ಕೋಡ್ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ವಿಫಲವಾಗಿದೆ: $message';
  }

  @override
  String get quickConnectEnterCode => 'ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get quickConnectAuthorize => 'ಅಧಿಕಾರ ನೀಡಿ';

  @override
  String remoteCommandFailed(String error) {
    return 'ಆದೇಶ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get remoteControlTitle => 'ರಿಮೋಟ್ ಕಂಟ್ರೋಲ್';

  @override
  String get remoteFailedToLoadSessions => 'ಸೆಶನ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get remoteNoSessions => 'ನಿಯಂತ್ರಿಸಬಹುದಾದ ಸೆಷನ್‌ಗಳಿಲ್ಲ';

  @override
  String get remoteStartPlayback => 'ಮತ್ತೊಂದು ಸಾಧನದಲ್ಲಿ ಪ್ಲೇಬ್ಯಾಕ್ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get unknownUser => 'ಅಜ್ಞಾತ';

  @override
  String get unknownItem => 'ಅಜ್ಞಾತ';

  @override
  String get remoteNothingPlaying => 'ಈ ಅಧಿವೇಶನದಲ್ಲಿ ಏನೂ ಪ್ಲೇ ಆಗುತ್ತಿಲ್ಲ';

  @override
  String get castingStarted =>
      'ಆಯ್ಕೆಮಾಡಿದ ಸಾಧನದಲ್ಲಿ ಬಿತ್ತರಿಸುವಿಕೆ ಪ್ರಾರಂಭವಾಗಿದೆ';

  @override
  String castingFailed(String error) {
    return 'ಕಾಸ್ಟಿಂಗ್ ಪ್ರಾರಂಭಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get noRemoteDevices => 'ಯಾವುದೇ ರಿಮೋಟ್ ಪ್ಲೇಬ್ಯಾಕ್ ಸಾಧನಗಳು ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get noRemoteDevicesIos =>
      'ಯಾವುದೇ ರಿಮೋಟ್ ಪ್ಲೇಬ್ಯಾಕ್ ಸಾಧನಗಳು ಲಭ್ಯವಿಲ್ಲ.\n\niOS ನಲ್ಲಿ, AirPlay ಗುರಿಗಳು ಸಿಮ್ಯುಲೇಟರ್‌ನಲ್ಲಿ ಲಭ್ಯವಿಲ್ಲದಿರಬಹುದು.';

  @override
  String get trackActionPlayNext => 'ಮುಂದೆ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get trackActionViewDetails => 'ವಿವರಗಳನ್ನು ವೀಕ್ಷಿಸಿ';

  @override
  String get trackActionAddToQueue => 'ಕ್ಯೂಗೆ ಸೇರಿಸಿ';

  @override
  String get trackActionAddToPlaylist => 'ಪ್ಲೇಪಟ್ಟಿಗೆ ಸೇರಿಸಿ';

  @override
  String get trackActionCancelDownload => 'ಡೌನ್‌ಲೋಡ್ ರದ್ದುಮಾಡಿ';

  @override
  String get trackActionDeleteFromPlaylist => 'ಪ್ಲೇಪಟ್ಟಿಯಿಂದ ಅಳಿಸಿ';

  @override
  String get trackActionMoveUp => 'ಮೇಲಕ್ಕೆ ಸರಿಸಿ';

  @override
  String get trackActionMoveDown => 'ಕೆಳಗೆ ಸರಿಸಿ';

  @override
  String get trackActionRemoveFromFavorites => 'ಮೆಚ್ಚಿನವುಗಳಿಂದ ತೆಗೆದುಹಾಕಿ';

  @override
  String get trackActionAddToFavorites => 'ಮೆಚ್ಚಿನವುಗಳಿಗೆ ಸೇರಿಸಿ';

  @override
  String get trackActionGoToAlbum => 'ಆಲ್ಬಮ್‌ಗೆ ಹೋಗಿ';

  @override
  String get trackActionGoToArtist => 'ಕಲಾವಿದರ ಬಳಿಗೆ ಹೋಗಿ';

  @override
  String trackActionDownloading(String name) {
    return '$name ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ...';
  }

  @override
  String get trackActionDeletedFile => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಫೈಲ್ ಅನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get trackActionDeleteFileFailed =>
      'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಫೈಲ್ ಅನ್ನು ಅಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get shuffleBy => 'ಷಫಲ್ ಮೂಲಕ';

  @override
  String get shuffleLibrary => 'ಲೈಬ್ರರಿ';

  @override
  String get shuffleGenre => 'ಪ್ರಕಾರ';

  @override
  String get posterDisplayTitle => 'ಪ್ರದರ್ಶನ';

  @override
  String get posterImageType => 'ಚಿತ್ರದ ಪ್ರಕಾರ';

  @override
  String get imageTypePoster => 'ಪೋಸ್ಟರ್';

  @override
  String get imageTypeThumbnail => 'ಥಂಬ್‌ನೇಲ್';

  @override
  String get imageTypeBanner => 'ಬ್ಯಾನರ್';

  @override
  String get playlistAddFailed => 'ಪ್ಲೇಪಟ್ಟಿಗೆ ಸೇರಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get playlistCreateFailed => 'ಪ್ಲೇಪಟ್ಟಿ ರಚಿಸಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get playlistNew => 'ಹೊಸ ಪ್ಲೇಪಟ್ಟಿ';

  @override
  String get playlistCreate => 'ರಚಿಸಿ';

  @override
  String get playlistCreateNew => 'ಹೊಸ ಪ್ಲೇಪಟ್ಟಿಯನ್ನು ರಚಿಸಿ';

  @override
  String get playlistNoneFound => 'ಯಾವುದೇ ಪ್ಲೇಪಟ್ಟಿಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get addToPlaylist => 'ಪ್ಲೇಪಟ್ಟಿಗೆ ಸೇರಿಸಿ';

  @override
  String get removeFromPlaylist => 'ಪ್ಲೇಲಿಸ್ಟ್‌ನಿಂದ ತೆಗೆದುಹಾಕಿ';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$playlist ನಿಂದ $item ಅನ್ನು ತೆಗೆದುಹಾಕಬೇಕೆ?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'ಪ್ಲೇಲಿಸ್ಟ್‌ನಿಂದ ತೆಗೆದುಹಾಕಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get lyricsNotAvailable => 'ಯಾವುದೇ ಸಾಹಿತ್ಯ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get upNext => 'ಮುಂದೆ';

  @override
  String get playNext => 'ಮುಂದೆ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get stillWatchingContent =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಅನ್ನು ವಿರಾಮಗೊಳಿಸಲಾಗಿದೆ. ನೀವು ಇನ್ನೂ ನೋಡುತ್ತಿದ್ದೀರಾ?';

  @override
  String get stillWatchingStop => 'ನಿಲ್ಲಿಸಿ';

  @override
  String get stillWatchingContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String skipSegment(String segment) {
    return '$segment ಬಿಟ್ಟುಬಿಡಿ';
  }

  @override
  String get liveTv => 'ಲೈವ್ ಟಿವಿ';

  @override
  String get continueWatchingAndNextUp =>
      'ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ ಮತ್ತು ಮುಂದಿನದು';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ';
  }

  @override
  String get nextEpisode => 'ಮುಂದಿನ ಸಂಚಿಕೆ';

  @override
  String get moreFromThisSeason => 'ಈ ಸೀಸನ್‌ನಿಂದ ಇನ್ನಷ್ಟು';

  @override
  String get playerTooltipPlaybackSpeed => 'ಪ್ಲೇಬ್ಯಾಕ್ ವೇಗ';

  @override
  String get playerTooltipCastControls => 'ಎರಕಹೊಯ್ದ ನಿಯಂತ್ರಣಗಳು';

  @override
  String get playerTooltipPlaybackQuality => 'ಬಿಟ್ರೇಟ್';

  @override
  String get playerTooltipEnterFullscreen => 'ಪೂರ್ಣಪರದೆಯನ್ನು ನಮೂದಿಸಿ';

  @override
  String get playerTooltipExitFullscreen => 'ಪೂರ್ಣಪರದೆಯಿಂದ ನಿರ್ಗಮಿಸಿ';

  @override
  String get playerTooltipFloatOnTop => 'ಮೇಲೆ ತೇಲುತ್ತದೆ';

  @override
  String get playerTooltipExitFloatOnTop =>
      'ಮೇಲ್ಭಾಗದಲ್ಲಿ ಫ್ಲೋಟ್ ಅನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get playerTooltipPictureInPicture => 'ಪಿಕ್ಚರ್-ಇನ್-ಪಿಕ್ಚರ್';

  @override
  String get playerTooltipExitPictureInPicture =>
      'ಪಿಕ್ಚರ್-ಇನ್-ಪಿಕ್ಚರ್‌ನಿಂದ ಹೊರಬನ್ನಿ';

  @override
  String get playerPlayingInPictureInPicture =>
      'ಪಿಕ್ಚರ್-ಇನ್-ಪಿಕ್ಚರ್‌ನಲ್ಲಿ ಪ್ಲೇ ಆಗುತ್ತಿದೆ';

  @override
  String get playerTooltipLockLandscape => 'ಭೂದೃಶ್ಯವನ್ನು ಲಾಕ್ ಮಾಡಿ';

  @override
  String get playerTooltipUnlockOrientation => 'ತಿರುಗುವಿಕೆಯನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get playerTooltipPrevious => 'ಹಿಂದಿನದು';

  @override
  String get playerTooltipSeekBack => 'ಹಿಂತಿರುಗಿ ನೋಡಿ';

  @override
  String get playerTooltipSeekForward => 'ಮುಂದೆ ಹುಡುಕು';

  @override
  String get playerTooltipMinimize => 'ಪ್ಲೇಯರ್ ಚಿಕ್ಕದಾಗಿಸಿ';

  @override
  String get miniPlayerOpenPlayer => 'ಪ್ಲೇಯರ್ ತೆರೆಯಿರಿ';

  @override
  String get contextMenuMarkWatched => 'ವೀಕ್ಷಿಸಲಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get contextMenuMarkUnwatched => 'ವೀಕ್ಷಿಸಲಾಗಿಲ್ಲ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get contextMenuAddToFavorites => 'ಮೆಚ್ಚಿನವುಗಳಿಗೆ ಸೇರಿಸಿ';

  @override
  String get contextMenuRemoveFromFavorites => 'ಮೆಚ್ಚಿನವುಗಳಿಂದ ತೆಗೆದುಹಾಕಿ';

  @override
  String get contextMenuGoToSeason => 'ಸೀಸನ್‌ಗೆ ಹೋಗಿ';

  @override
  String get contextMenuGoToSeries => 'ಸರಣಿಗೆ ಹೋಗಿ';

  @override
  String get contextMenuHideFromContinueWatching =>
      '\"ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ\" ವಿಭಾಗದಿಂದ ಮರೆಮಾಡಿ';

  @override
  String get contextMenuHideFromNextUp => '\"ಮುಂದಿನದು\" ವಿಭಾಗದಿಂದ ಮರೆಮಾಡಿ';

  @override
  String get contextMenuAddToCollection => 'ಸಂಗ್ರಹಣೆಗೆ ಸೇರಿಸಿ';

  @override
  String get contextMenuRemoveFromCollection => 'ಸಂಗ್ರಹದಿಂದ ತೆಗೆದುಹಾಕಿ';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$collection ನಿಂದ $item ಅನ್ನು ತೆಗೆದುಹಾಕಬೇಕೆ? ಇದು ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿ ಉಳಿಯುತ್ತದೆ.';
  }

  @override
  String get removeFromCollectionFailed => 'ಸಂಗ್ರಹದಿಂದ ತೆಗೆದುಹಾಕಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get settingsAdministrationSubtitle =>
      'ಸರ್ವರ್ ಆಡಳಿತ ಫಲಕವನ್ನು ಪ್ರವೇಶಿಸಿ';

  @override
  String get settingsDynamicContent => 'ಡೈನಾಮಿಕ್ ವಿಷಯ';

  @override
  String get settingsDynamicContentSubtitle =>
      'ಮೀಡಿಯಾ ಬಾರ್ ಮತ್ತು ದೃಶ್ಯ ಮೇಲ್ಪದರಗಳು';

  @override
  String get settingsAboutSubtitle =>
      'ಅಪ್ಲಿಕೇಶನ್ ಆವೃತ್ತಿ, ಕಾನೂನು ಮಾಹಿತಿ ಮತ್ತು ಕ್ರೆಡಿಟ್‌ಗಳು';

  @override
  String get settingsSortServersBy => 'ಮೂಲಕ ಸರ್ವರ್‌ಗಳನ್ನು ವಿಂಗಡಿಸಿ';

  @override
  String get settingsLastUsed => 'ಕೊನೆಯದಾಗಿ ಬಳಸಲಾಗಿದೆ';

  @override
  String get settingsAlphabetical => 'ವರ್ಣಮಾಲೆಯ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'ಸ್ವಯಂ-ಸಹಿ ಮಾಡಿದ ಪ್ರಮಾಣಪತ್ರಗಳನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'ಸ್ವಯಂ-ಸಹಿ ಮಾಡಿದ ಅಥವಾ ಖಾಸಗಿ-CA TLS ಪ್ರಮಾಣಪತ್ರಗಳನ್ನು ಬಳಸುವ ಸರ್ವರ್‌ಗಳನ್ನು ನಂಬಿರಿ. ನೀವು ನಿಯಂತ್ರಿಸುವ ಸರ್ವರ್‌ಗಳಿಗೆ ಮಾತ್ರ ಸಕ್ರಿಯಗೊಳಿಸಿ. ಇದು ಎಲ್ಲಾ ಸಂಪರ್ಕಗಳಿಗೆ ಪ್ರಮಾಣಪತ್ರ ಮೌಲ್ಯೀಕರಣವನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸುತ್ತದೆ.';

  @override
  String get untrustedServerCertificate =>
      'ಈ ಸರ್ವರ್‌ನ ಸರ್ಟಿಫಿಕೇಟ್ ವಿಶ್ವಾಸಾರ್ಹವಾಗಿಲ್ಲ. ಇದು ನಿಮ್ಮದೇ ಸರ್ವರ್ ಆಗಿದ್ದು ಸ್ವಯಂ-ಸಹಿ ಮಾಡಿದ ಅಥವಾ ಖಾಸಗಿ ಸರ್ಟಿಫಿಕೇಟ್ ಬಳಸುತ್ತಿದ್ದರೆ, ಇಲ್ಲಿ ಅನುಮತಿಸಬಹುದು.';

  @override
  String get clientCertTitle => 'ಕ್ಲೈಂಟ್ ಸರ್ಟಿಫಿಕೇಟ್';

  @override
  String clientCertHost(String host) {
    return '$host ಗಾಗಿ ಸರ್ಟಿಫಿಕೇಟ್';
  }

  @override
  String get clientCertChooseFile => 'ಫೈಲ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get clientCertPassword => 'ಪ್ರಮಾಣಪತ್ರ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get clientCertStartUpload => 'ಫೋನ್‌ನಿಂದ ಕಳುಹಿಸಿ';

  @override
  String get clientCertUploadHint =>
      'ಈ ಕೋಡ್ ಅನ್ನು ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ ಅಥವಾ ಬ್ರೌಸರ್‌ನಲ್ಲಿ ವಿಳಾಸವನ್ನು ತೆರೆಯಿರಿ, ನಂತರ ಫೈಲ್ ಆಯ್ಕೆಮಾಡಿ ಅದರ ಪಾಸ್ವರ್ಡ್ ನಮೂದಿಸಿ.';

  @override
  String get clientCertStopUpload => 'ನಿರೀಕ್ಷಿಸುವುದನ್ನು ನಿಲ್ಲಿಸಿ';

  @override
  String get clientCertNoFileData =>
      'ಫೈಲ್ ಓದಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get clientCertPickFailed => 'ಫೈಲ್ ಪಿಕರ್ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get clientCertUploadFailed =>
      'ಅಪ್‌ಲೋಡ್ ಪುಟವನ್ನು ಪ್ರಾರಂಭಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get clientCertNoSecureStorage =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಸುರಕ್ಷಿತ ಸಂಗ್ರಹಣೆಯಿಲ್ಲ, ಆದ್ದರಿಂದ ಸರ್ಟಿಫಿಕೇಟ್ ಉಳಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. Linux ನಲ್ಲಿ, libsecret ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get clientCertDecodeFailed =>
      'ಆ ಫೈಲ್ ಅನ್ನು ಸರ್ಟಿಫಿಕೇಟ್ ಆಗಿ ಓದಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಅದು .p12 ಅಥವಾ .pfx ಫೈಲ್ ಆಗಿದೆಯೇ ಎಂದು ಖಚಿತಪಡಿಸಿಕೊಳ್ಳಿ.';

  @override
  String get clientCertWrongPassword =>
      'ಆ ಪಾಸ್ವರ್ಡ್‌ನಿಂದ ಈ ಸರ್ಟಿಫಿಕೇಟ್ ಅನ್‌ಲಾಕ್ ಆಗುವುದಿಲ್ಲ.';

  @override
  String get clientCertRequired =>
      'ಈ ಸರ್ವರ್‌ಗೆ ಕ್ಲೈಂಟ್ ಸರ್ಟಿಫಿಕೇಟ್ (mTLS) ಅಗತ್ಯವಿದೆ. ಮುಂದುವರಿಯಲು ಈ ಹೋಸ್ಟ್‌ಗಾಗಿ ಒಂದನ್ನು ಸೇರಿಸಿ.';

  @override
  String clientCertExpired(String date) {
    return 'ಈ ಸರ್ವರ್‌ನ ಸರ್ಟಿಫಿಕೇಟ್ $date ರಂದು ಅವಧಿ ಮೀರಿದೆ. ಮುಂದುವರಿಯಲು ಅದನ್ನು ಬದಲಾಯಿಸಿ.';
  }

  @override
  String get clientCertAddButton => 'ಕ್ಲೈಂಟ್ ಸರ್ಟಿಫಿಕೇಟ್ ಸೇರಿಸಿ';

  @override
  String get settingsClientCertificates => 'ಕ್ಲೈಂಟ್ ಸರ್ಟಿಫಿಕೇಟ್‌ಗಳು';

  @override
  String get settingsClientCertificatesSubtitle =>
      'ಅಗತ್ಯವಿರುವ ಸರ್ವರ್‌ಗಳಿಗೆ (mTLS) ಈ ಆ್ಯಪ್ ಸಲ್ಲಿಸುವ ಸರ್ಟಿಫಿಕೇಟ್‌ಗಳು';

  @override
  String get clientCertSubject => 'ವಿಷಯ';

  @override
  String clientCertExpires(String date) {
    return '$date ರಂದು ಅವಧಿ ಮುಗಿಯುತ್ತದೆ';
  }

  @override
  String get clientCertReplace => 'ಬದಲಾಯಿಸಿ';

  @override
  String get clientCertAdd => 'ಸರ್ಟಿಫಿಕೇಟ್ ಸೇರಿಸಿ';

  @override
  String get clientCertAddHostPrompt =>
      'ಯಾವ ಸರ್ವರ್ ಹೋಸ್ಟ್‌ಗೆ ಸರ್ಟಿಫಿಕೇಟ್ ಅಗತ್ಯವಿದೆ?';

  @override
  String get itemBlockedByParentalControls => 'ಇದು ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get blockedRatingsCeilingHint =>
      'ಒಂದು ರೇಟಿಂಗ್ ಅನ್ನು ನಿರ್ಬಂಧಿಸಿದರೆ, ಅದಕ್ಕಿಂತ ತೀವ್ರವಾದ ಎಲ್ಲಾ ರೇಟಿಂಗ್‌ಗಳೂ ನಿರ್ಬಂಧಗೊಳ್ಳುತ್ತವೆ.';

  @override
  String get blockedRatingsUnrankedSection => 'ತನ್ನನ್ನು ಮಾತ್ರ ನಿರ್ಬಂಧಿಸುತ್ತದೆ';

  @override
  String get settingsHomePage => 'ಮುಖಪುಟ';

  @override
  String get settingsTwentyFourHourClock => '24-ಗಂಟೆಯ ಗಡಿಯಾರ';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ಗಡಿಯಾರವನ್ನು ತೋರಿಸಿರುವಲ್ಲೆಲ್ಲಾ 24-ಗಂಟೆಗಳ ಸಮಯದ ಫಾರ್ಮ್ಯಾಟಿಂಗ್ ಅನ್ನು ಬಳಸಿ';

  @override
  String get settingsDateFormat => 'ದಿನಾಂಕ ಸ್ವರೂಪ';

  @override
  String get settingsDateFormatDescription =>
      'ಕ್ಯಾಲೆಂಡರ್ ಮತ್ತು ಬಿಡುಗಡೆ ದಿನಾಂಕಗಳಿಗಾಗಿ ತಿಂಗಳು-ದಿನ, ದಿನ-ತಿಂಗಳು ಅಥವಾ ಸ್ಥಳೀಯ ಡೀಫಾಲ್ಟ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get dateFormatSystem => 'ಸ್ಥಳೀಯ ಡೀಫಾಲ್ಟ್';

  @override
  String get dateFormatMonthDay => 'ತಿಂಗಳು / ದಿನ (ನವೆಂ 10)';

  @override
  String get dateFormatDayMonth => 'ದಿನ / ತಿಂಗಳು (10 ನವೆಂ)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'ನ್ಯಾವಿಗೇಷನ್ ಬಾರ್‌ನಲ್ಲಿ ಷಫಲ್ ಬಟನ್ ಅನ್ನು ತೋರಿಸಿ';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'ನ್ಯಾವಿಗೇಷನ್ ಬಾರ್‌ನಲ್ಲಿ ಪ್ರಕಾರಗಳ ಬಟನ್ ಅನ್ನು ತೋರಿಸಿ';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'ನ್ಯಾವಿಗೇಶನ್ ಬಾರ್‌ನಲ್ಲಿ ಮೆಚ್ಚಿನವುಗಳ ಬಟನ್ ಅನ್ನು ತೋರಿಸಿ';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'ಸರ್ವರ್‌ನಲ್ಲಿ ಲೈವ್ ಟಿವಿ ಲೈಬ್ರರಿ ಇದ್ದಾಗ ನ್ಯಾವಿಗೇಷನ್ ಬಾರ್‌ನಲ್ಲಿ ಲೈವ್ ಟಿವಿ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'ನ್ಯಾವಿಗೇಶನ್ ಬಾರ್‌ನಲ್ಲಿ ಲೈಬ್ರರೀಸ್ ಬಟನ್ ಅನ್ನು ತೋರಿಸಿ';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'ನ್ಯಾವಿಗೇಶನ್ ಬಾರ್‌ನಲ್ಲಿ Seerr ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'ಮೇಲಿನ ನ್ಯಾವಿಗೇಶನ್ ಬಾರ್‌ನಲ್ಲಿ ಪಠ್ಯ ಲೇಬಲ್‌ಗಳನ್ನು ಯಾವಾಗಲೂ ತೋರಿಸಿ';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ಪ್ರತಿ ಲೈಬ್ರರಿಗೆ ಮುಖಪುಟದ ಗೋಚರತೆಯನ್ನು ಟಾಗಲ್ ಮಾಡಿ. ಬದಲಾವಣೆಗಳು ಕಾರ್ಯರೂಪಕ್ಕೆ ಬರಲು Moonfin ಅನ್ನು ಮರುಪ್ರಾರಂಭಿಸಿ.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'ಮೀಡಿಯಾ ಬಾರ್ ಮತ್ತು ಸ್ಥಳೀಯ ಪೂರ್ವವೀಕ್ಷಣೆಗಳು';

  @override
  String get settingsVisualOverlays => 'ದೃಶ್ಯ ಮೇಲ್ಪದರಗಳು';

  @override
  String get settingsSeasonalSurprise => 'ಕಾಲೋಚಿತ ಆಶ್ಚರ್ಯ';

  @override
  String get useNativeEmulator => 'ನೇಟಿವ್ ಎಮ್ಯುಲೇಶನ್';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS ವೆಬ್ ಪ್ಲೇಯರ್ ಬದಲಿಗೆ ನೇಟಿವ್ ಕೋರ್‌ಗಳೊಂದಿಗೆ ಆಟಗಳನ್ನು ಆಡಿ';

  @override
  String get emulatorCores => 'ಎಮ್ಯುಲೇಟರ್ ಕೋರ್‌ಗಳು';

  @override
  String get emulatorCoresSubtitle =>
      'ಆಟಗಳನ್ನು ನೇಟಿವ್ ಆಗಿ ಆಡಲು ಸಿಸ್ಟಂಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get emulatorCoresDescription =>
      'ಯಾವ ಸಿಸ್ಟಂಗಳನ್ನು ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಬೇಕೆಂದು ಆಯ್ಕೆಮಾಡಿ. ಕೋರ್‌ಗಳನ್ನು libretro ಯೋಜನೆಯು ಒದಗಿಸುತ್ತದೆ ಮತ್ತು ಇವು ಬ್ರೌಸರ್ ವೀಕ್ಷಣೆಯ ಬದಲಿಗೆ ಆಟಗಳನ್ನು ನೇಟಿವ್ ಆಗಿ ಚಲಾಯಿಸಲು ಸಹಾಯ ಮಾಡುತ್ತವೆ.';

  @override
  String get emulatorCoreDownloading => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String get emulatorCoreUnavailable => 'ಈ ಸಾಧನಕ್ಕೆ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get emulatorCoreDownloadFailed =>
      'ಕೋರ್ ಡೌನ್‌ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕವನ್ನು ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಡೀಫಾಲ್ಟ್‌ಗೆ ಮರುಹೊಂದಿಸಿ';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಡೀಫಾಲ್ಟ್‌ಗೆ ಮರುಹೊಂದಿಸಲಾಗಿದೆ.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಮರುಹೊಂದಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕವನ್ನು ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get downloadedGames => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಆಟಗಳು';

  @override
  String get downloadedGamesSubtitle =>
      'ಆಟದ ಫೈಲ್‌ಗಳು ಬಳಸುತ್ತಿರುವ ಸ್ಥಳವನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get downloadedGamesDescription =>
      'ಆಡುವ ಮೊದಲು ಆಟಗಳನ್ನು ಈ ಸಾಧನಕ್ಕೆ ನಕಲಿಸಲಾಗುತ್ತದೆ. ಸ್ಥಳವನ್ನು ತೆರವುಗೊಳಿಸಲು ನೀವು ಮುಗಿಸಿದ ಆಟಗಳನ್ನು ತೆಗೆದುಹಾಕಿ. ಸೇವ್‌ಗಳನ್ನು ಸರ್ವರ್‌ನಲ್ಲಿ ಇರಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ಅಳಿಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get downloadedGamesEmpty =>
      'ಈ ಸಾಧನಕ್ಕೆ ಇನ್ನೂ ಯಾವುದೇ ಆಟಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗಿಲ್ಲ.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count ಆಟಗಳು, $size';
  }

  @override
  String get removeAllDownloadedGames => 'ಎಲ್ಲವನ್ನೂ ತೆಗೆದುಹಾಕಿ';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'ಈ ಸಾಧನದಿಂದ $title ಅನ್ನು ತೆಗೆದುಹಾಕಬೇಕೆ? ಮುಂದಿನ ಬಾರಿ ನೀವು ಅದನ್ನು ಆಡುವಾಗ ಮತ್ತೆ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತದೆ.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'ಈ ಸಾಧನದಿಂದ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಎಲ್ಲಾ ಆಟಗಳನ್ನು ತೆಗೆದುಹಾಕಬೇಕೆ? ಮುಂದಿನ ಬಾರಿ ನೀವು ಅವುಗಳನ್ನು ಆಡುವಾಗ ಅವು ಮತ್ತೆ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತವೆ.';

  @override
  String get settingsHigh => 'ಹೆಚ್ಚು';

  @override
  String get settingsLow => 'ಕಡಿಮೆ';

  @override
  String get settingsCustomPath => 'ಕಸ್ಟಮ್ ಮಾರ್ಗ';

  @override
  String get settingsEnterDownloadFolderPath =>
      'ಡೌನ್‌ಲೋಡ್ ಫೋಲ್ಡರ್ ಮಾರ್ಗವನ್ನು ನಮೂದಿಸಿ';

  @override
  String get settingsConcurrentDownloads => 'ಏಕಕಾಲಿಕ ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'ಒಮ್ಮೆ ಡೌನ್‌ಲೋಡ್ ಮಾಡಲು ಗರಿಷ್ಠ ಸಂಖ್ಯೆಯ ಐಟಂಗಳು.';

  @override
  String get settingsAppInfo => 'ಅಪ್ಲಿಕೇಶನ್ ಮಾಹಿತಿ';

  @override
  String get settingsReportAnIssue => 'ಸಮಸ್ಯೆಯನ್ನು ವರದಿ ಮಾಡಿ';

  @override
  String get settingsReportAnIssueSubtitle =>
      'GitHub ನಲ್ಲಿ ಸಮಸ್ಯೆ ಟ್ರ್ಯಾಕರ್ ತೆರೆಯಿರಿ';

  @override
  String get settingsJoinDiscord => 'Discord ಸೇರಿ';

  @override
  String get settingsJoinDiscordSubtitle => 'ಸಮುದಾಯದೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ';

  @override
  String get settingsJoinTheDiscord => 'Discord ಸೇರಿ';

  @override
  String get settingsSupportMoonfin => 'ಬೆಂಬಲ Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'ಡೆವಲಪರ್‌ಗೆ ಒಂದು ಕಾಫಿ ದಾನ ಮಾಡಿ';

  @override
  String get settingsLegal => 'ಕಾನೂನುಬದ್ಧ';

  @override
  String get settingsLicenses => 'ಪರವಾನಗಿಗಳು';

  @override
  String get settingsOpenSourceLicenseNotices => 'ಓಪನ್ ಸೋರ್ಸ್ ಪರವಾನಗಿ ಸೂಚನೆಗಳು';

  @override
  String get settingsPrivacyPolicy => 'ಗೌಪ್ಯತೆ ನೀತಿ';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin ನಿಮ್ಮ ಡೇಟಾವನ್ನು ಹೇಗೆ ನಿರ್ವಹಿಸುತ್ತದೆ';

  @override
  String get settingsCheckForUpdates => 'ನವೀಕರಣಗಳಿಗಾಗಿ ಪರಿಶೀಲಿಸಿ';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'ಇತ್ತೀಚಿನ Moonfin ಬಿಡುಗಡೆಗಾಗಿ ಪರಿಶೀಲಿಸಿ';

  @override
  String get settingsBoth => 'ಎರಡೂ';

  @override
  String get settingsShuffleContentTypeFilter => 'ಷಫಲ್ ವಿಷಯದ ಪ್ರಕಾರದ ಫಿಲ್ಟರ್';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್‌ಗಳು, ಸಂಸ್ಕರಣೆ ಮತ್ತು ಪಾಸ್‌ಥ್ರೂ ಆಯ್ಕೆಗಳು';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'ಸ್ವಯಂಚಾಲಿತ ಪ್ಲೇಬ್ಯಾಕ್ ಮತ್ತು ಅನುಕ್ರಮ';

  @override
  String get settingsSyncplaySubtitle =>
      'ಗುಂಪು ಅವಧಿಗಳಿಗಾಗಿ ಸಿಂಕ್ರೊನೈಸೇಶನ್ ಲಾಜಿಕ್';

  @override
  String get settingsSkipIntrosAndOutros =>
      'ಪರಿಚಯಗಳು ಮತ್ತು ಔಟ್ರೊಗಳನ್ನು ಬಿಟ್ಟುಬಿಡುವುದೇ?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment ಭಾಗಗಳು';
  }

  @override
  String get settingsMediaSegmentCountdown => 'ಮಾಧ್ಯಮ ವಿಭಾಗ ಕೌಂಟ್‌ಡೌನ್';

  @override
  String get settingsProgressBar => 'ಪ್ರಗತಿ ಪಟ್ಟಿ';

  @override
  String get settingsTimer => 'ಟೈಮರ್';

  @override
  String get settingsNone => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get settingsSkipButtonAutoHide => 'ಬಿಟ್ಟುಬಿಡುವ ಬಟನ್ ಸ್ವಯಂ ಮರೆಮಾಡಿ';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'ಕೆಲವು ಸೆಕೆಂಡುಗಳ ನಂತರ ಇಂಟ್ರೋ ಮತ್ತು ಔಟ್ರೋ ಬಿಟ್ಟುಬಿಡುವ ಬಟನ್ ಅನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಮರೆಮಾಡಿ.';

  @override
  String get settingsPromptUser => 'ಪ್ರಾಂಪ್ಟ್ ಬಳಕೆದಾರ';

  @override
  String get settingsSkip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get settingsDoNothing => 'ಏನೂ ಮಾಡಬೇಡಿ';

  @override
  String get settingsMaxBitrateDescription =>
      'ಸ್ಟ್ರೀಮಿಂಗ್ ಬಿಟ್ರೇಟ್ ಅನ್ನು ಕ್ಯಾಪ್ ಮಾಡಿ. ಈ ಮಿತಿಯ ಮೇಲಿರುವ ವಿಷಯವನ್ನು ಸರಿಹೊಂದುವಂತೆ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String get settingsMaxResolutionDescription =>
      'ಆಟಗಾರನು ವಿನಂತಿಸುವ ಗರಿಷ್ಠ ರೆಸಲ್ಯೂಶನ್ ಅನ್ನು ಮಿತಿಗೊಳಿಸಿ. ಹೆಚ್ಚಿನ ರೆಸಲ್ಯೂಶನ್ ವಿಷಯವನ್ನು ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಡೌನ್ ಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String get settingsPlayerZoomDescription =>
      'ಪರದೆಗೆ ಸರಿಹೊಂದುವಂತೆ ವೀಡಿಯೊವನ್ನು ಹೇಗೆ ಅಳೆಯಬೇಕು.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಎಂಜಿನ್ (ಆಂಡ್ರಾಯ್ಡ್ ಟಿವಿ)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV ಸಾಧನಗಳಲ್ಲಿ ಡೀಫಾಲ್ಟ್ ಪ್ಲೇಬ್ಯಾಕ್ ಎಂಜಿನ್ ಆಯ್ಕೆಮಾಡಿ. ಬದಲಾವಣೆಗಳು ಮುಂದಿನ ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಶನ್‌ಗೆ ಅನ್ವಯಿಸುತ್ತವೆ.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (ಶಿಫಾರಸು ಮಾಡಲಾಗಿದೆ)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (ಪರಂಪರೆ)';

  @override
  String get settingsRedetectDisplay => 'ಡಿಸ್‌ಪ್ಲೇಯನ್ನು ಮತ್ತೆ ಪತ್ತೆಹಚ್ಚಿ';

  @override
  String get settingsRedetectDisplayDescription =>
      'ಯಾವ HDR ಫಾರ್ಮ್ಯಾಟ್‌ಗಳನ್ನು ಬೆಂಬಲಿಸುತ್ತದೆ ಎಂದು ಟಿವಿಯನ್ನು ಮತ್ತೆ ಪರಿಶೀಲಿಸಿ. ಟಿವಿ ಅಥವಾ ರಿಸೀವರ್ ತಡವಾಗಿ ಆನ್ ಆದ ನಂತರ Dolby Vision ಅಥವಾ HDR10 ಶೀರ್ಷಿಕೆಗಳು ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಆಗುತ್ತಿದ್ದರೆ ಇದನ್ನು ಬಳಸಿ.';

  @override
  String get settingsDisplayIsSdr => 'ನನ್ನ ಟಿವಿ HDR ಅಲ್ಲ';

  @override
  String get settingsDisplayIsSdrDescription =>
      'ಈ ಡಿಸ್‌ಪ್ಲೇ HDR ಬೆಂಬಲಿಸುತ್ತದೆ ಎಂದು ಸೂಚಿಸುವುದನ್ನು ನಿಲ್ಲಿಸಿ. ನಿಮ್ಮ ಟಿವಿ ನಿಜವಾಗಿಯೂ ತೋರಿಸಲು ಸಾಧ್ಯವಾಗದ HDR ಅನ್ನು ಪತ್ತೆಹಚ್ಚುವಿಕೆ ಪದೇ ಪದೇ ವರದಿ ಮಾಡುತ್ತಿದ್ದರೆ ಮಾತ್ರ ಇದನ್ನು ಬಳಸಿ.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'ಡಿಸ್‌ಪ್ಲೇ ಮತ್ತೆ ಪತ್ತೆಯಾಗಿದೆ: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected =>
      'ಯಾವುದೇ HDR ಫಾರ್ಮ್ಯಾಟ್‌ಗಳು ಪತ್ತೆಯಾಗಿಲ್ಲ';

  @override
  String get settingsDisplayMarkedSdr => 'ಡಿಸ್‌ಪ್ಲೇಯನ್ನು SDR ಎಂದು ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision ಫಾಲ್‌ಬ್ಯಾಕ್';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision ಡಿಕೋಡಿಂಗ್ ಇಲ್ಲದ ಸಾಧನಗಳಲ್ಲಿ Dolby Vision ಶೀರ್ಷಿಕೆಗಳ ವರ್ತನೆ.';

  @override
  String get settingsAskEachTime => 'ಪ್ರತಿ ಬಾರಿಯೂ ಕೇಳಿ';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 ಫಾಲ್ಬ್ಯಾಕ್ಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get settingsPreferServerTranscode =>
      'ಸರ್ವರ್ ಟ್ರಾನ್ಸ್‌ಕೋಡ್‌ಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision ಪ್ರೊಫೈಲ್ 7 ಡೈರೆಕ್ಟ್ ಪ್ಲೇ';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision ಪ್ರೊಫೈಲ್ 7 ವರ್ಧನೆ-ಪದರದ ಸ್ಟ್ರೀಮ್‌ಗಳು ನೇರವಾಗಿ ಪ್ಲೇ ಮಾಡಬೇಕೆ ಎಂಬುದನ್ನು ನಿಯಂತ್ರಿಸುತ್ತದೆ.';

  @override
  String get settingsAutoAftkrtEnabled => 'ಆಟೋ';

  @override
  String get settingsEnabledOnThisDevice => 'ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get settingsDisabledPreferTranscode => 'ಆಫ್';

  @override
  String get settingsResumeRewindDescription =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಅನ್ನು ಪುನರಾರಂಭಿಸುವಾಗ (ವೀಕ್ಷಿಸುವುದನ್ನು ಮುಂದುವರಿಸಿ ಅಥವಾ ಮಾಧ್ಯಮ ಐಟಂ ಪುಟದಿಂದ), ಎಷ್ಟು ಸೆಕೆಂಡುಗಳು ರಿವೈಂಡ್ ಮಾಡಬೇಕು?';

  @override
  String get settingsUnpauseRewindDescription =>
      'ವಿರಾಮ ಬಟನ್ ಒತ್ತಿದ ನಂತರ ಪ್ಲೇಬ್ಯಾಕ್ ಅನ್ನು ಪುನರಾರಂಭಿಸುವಾಗ, ಎಷ್ಟು ಸೆಕೆಂಡುಗಳು ರಿವೈಂಡ್ ಮಾಡಬೇಕು?';

  @override
  String get settingsSkipBackLengthDescription =>
      'ರಿವೈಂಡ್ ಬಟನ್ ಒತ್ತಿದ ನಂತರ ಎಷ್ಟು ಸೆಕೆಂಡುಗಳು ಹಿಂದಕ್ಕೆ ಹೋಗಬೇಕು.';

  @override
  String get settingsOneSecond => '1 ಸೆಕೆಂಡ್';

  @override
  String get settingsThreeSeconds => '3 ಸೆಕೆಂಡುಗಳು';

  @override
  String get settingsFortyFiveSeconds => '45 ಸೆಕೆಂಡುಗಳು';

  @override
  String get settingsSixtySeconds => '60 ಸೆಕೆಂಡುಗಳು';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ಫಾಸ್ಟ್ ಫಾರ್ವರ್ಡ್ ಬಟನ್ ಒತ್ತಿದ ನಂತರ ಎಷ್ಟು ಸೆಕೆಂಡುಗಳು ಮುಂದಕ್ಕೆ ಹೋಗಬೇಕು.';

  @override
  String get settingsHideControlsAfter => 'ನಿಯಂತ್ರಣಗಳನ್ನು ಮರೆಮಾಡುವ ಸಮಯ';

  @override
  String get settingsHideControlsAfterDescription =>
      'ನಿಮ್ಮ ಕೊನೆಯ ಬಟನ್ ಒತ್ತುವಿಕೆ, ಟ್ಯಾಪ್ ಅಥವಾ ಮೌಸ್ ಚಲನೆಯ ನಂತರ ಪ್ಲೇಯರ್ ನಿಯಂತ್ರಣಗಳು ಪರದೆಯ ಮೇಲೆ ಎಷ್ಟು ಹೊತ್ತು ಇರುತ್ತವೆ.';

  @override
  String get settingsHdrControlsDimming => 'HDR ನಲ್ಲಿ ನಿಯಂತ್ರಣಗಳನ್ನು ಮಂದಗೊಳಿಸಿ';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR ವೀಡಿಯೊ ಪಕ್ಕದಲ್ಲಿ ಬಿಳಿ ಬಣ್ಣ ಬಹಳ ಪ್ರಕಾಶಮಾನವಾಗಿ ಕಾಣುತ್ತದೆ, ಆದ್ದರಿಂದ ಪ್ಲೇ ಆಗುವಾಗ ನಿಯಂತ್ರಣಗಳು ಇಷ್ಟು ಮಂದವಾಗುತ್ತವೆ.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'ಬಿಟ್‌ಸ್ಟ್ರೀಮ್ AC3 ಬಾಹ್ಯ ಡಿಕೋಡರ್‌ಗೆ';

  @override
  String get settingsCinemaMode => 'ಸಿನಿಮಾ ಮೋಡ್';

  @override
  String get settingsCinemaModeSubtitle =>
      'ಮುಖ್ಯ ವೈಶಿಷ್ಟ್ಯದ ಮೊದಲು ಟ್ರೇಲರ್‌ಗಳು/ಪ್ರಿರೋಲ್‌ಗಳನ್ನು ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get settingsCinemaModeEpisodes => 'ಸಂಚಿಕೆಗಳಿಗೆ Cinema Mode';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'ಟಿವಿ ಸಂಚಿಕೆಗಳ ಮೊದಲು ಪ್ರೀರೋಲ್‌ಗಳನ್ನೂ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get settingsNextUpDisplayDescription =>
      'ವಿಸ್ತೃತವು ಸಂಚಿಕೆ ಕಲಾಕೃತಿ ಮತ್ತು ವಿವರಣೆಯೊಂದಿಗೆ ಪೂರ್ಣ ಕಾರ್ಡ್ ಅನ್ನು ತೋರಿಸುತ್ತದೆ. ಮಿನಿಮಲ್ ಕಾಂಪ್ಯಾಕ್ಟ್ ಕೌಂಟ್‌ಡೌನ್ ಓವರ್‌ಲೇ ಅನ್ನು ತೋರಿಸುತ್ತದೆ. ನಿಷ್ಕ್ರಿಯಗೊಳಿಸುವಿಕೆಯು ಪ್ರಾಂಪ್ಟ್ ಅನ್ನು ಸಂಪೂರ್ಣವಾಗಿ ಮರೆಮಾಡುತ್ತದೆ.';

  @override
  String get settingsShort => 'ಚಿಕ್ಕದು';

  @override
  String get settingsLong => 'ಉದ್ದ';

  @override
  String get settingsVeryLong => 'ಬಹಳ ಉದ್ದವಾಗಿದೆ';

  @override
  String get settingsVideoStartDelay => 'ವೀಡಿಯೊ ಪ್ರಾರಂಭ ವಿಳಂಬ';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'ಲೈವ್ ಟಿವಿ ನೇರ';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'ಲೈವ್ ಟಿವಿಗಾಗಿ ನೇರ ಪ್ಲೇ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get settingsOpenGroups => 'ಗುಂಪುಗಳನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay ಗುಂಪುಗಳನ್ನು ರಚಿಸಿ, ಸೇರಿಕೊಳ್ಳಿ ಅಥವಾ ನಿರ್ವಹಿಸಿ';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'ಗುಂಪು ವೀಕ್ಷಣೆ ವೈಶಿಷ್ಟ್ಯಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get settingsSyncplayButton => 'SyncPlay ಬಟನ್';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'ನ್ಯಾವಿಗೇಶನ್ ಬಾರ್‌ನಲ್ಲಿ SyncPlay ಬಟನ್ ಅನ್ನು ತೋರಿಸಿ';

  @override
  String get settingsSyncplayAdvancedCorrection => 'ಸುಧಾರಿತ ತಿದ್ದುಪಡಿ';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'ಸೂಕ್ಷ್ಮವಾದ ಸಿಂಕ್ ಲಾಜಿಕ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get settingsSyncplaySyncCorrection => 'ಸಿಂಕ್ ತಿದ್ದುಪಡಿ';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ಸಿಂಕ್‌ನಲ್ಲಿ ಉಳಿಯಲು ಪ್ಲೇಬ್ಯಾಕ್ ಅನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಹೊಂದಿಸಿ';

  @override
  String get settingsSyncplaySpeedToSync => 'ಸಿಂಕ್ ಮಾಡಲು ವೇಗ';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'ಸಿಂಕ್ ಮಾಡಲು ಪ್ಲೇಬ್ಯಾಕ್ ವೇಗ ಹೊಂದಾಣಿಕೆಯನ್ನು ಬಳಸಿ';

  @override
  String get settingsSyncplaySkipToSync => 'ಸಿಂಕ್‌ಗೆ ತೆರಳಿ';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'ಸಿಂಕ್ ಮಾಡಲು ಹುಡುಕುವುದನ್ನು ಬಳಸಿ';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'ಕನಿಷ್ಠ ವೇಗ ವಿಳಂಬ';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'ಗರಿಷ್ಠ ವೇಗ ವಿಳಂಬ';

  @override
  String get settingsSyncplaySpeedDuration => 'ವೇಗದ ಅವಧಿ';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'ಕನಿಷ್ಠ ಸ್ಕಿಪ್ ವಿಳಂಬ';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay ಹೆಚ್ಚುವರಿ ಆಫ್‌ಸೆಟ್';

  @override
  String get onNow => 'ಈಗ';

  @override
  String get collections => 'ಸಂಗ್ರಹಣೆಗಳು';

  @override
  String get lastPlayed => 'ಕೊನೆಯದಾಗಿ ಆಡಿದ್ದು';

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
    return 'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'ಮುಂದಿನ ಸಂಚಿಕೆಯನ್ನು ಸ್ವಯಂ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'ಲಭ್ಯವಿದ್ದಾಗ ಮುಂದಿನ ಸಂಚಿಕೆಯನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಪ್ಲೇ ಮಾಡಿ.';

  @override
  String get skipSilenceTitle => 'ಮೌನವನ್ನು ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get skipSilenceSubtitle =>
      'ಸ್ಟ್ರೀಮ್ ಬೆಂಬಲಿಸಿದಾಗ ಮೌನ ಆಡಿಯೋ ವಿಭಾಗಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಬಿಟ್ಟುಬಿಡಿ.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'ಬಾಹ್ಯ ಆಡಿಯೋ ಪರಿಣಾಮಗಳನ್ನು ಅನುಮತಿಸಿ';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'ಈಕ್ವಲೈಜರ್ ಮತ್ತು ಪರಿಣಾಮಗಳ ಆ್ಯಪ್‌ಗಳು (ಉದಾ. Wavelet) Media3 ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಷನ್‌ಗಳಿಗೆ ಲಗತ್ತಿಸಲು ಅನುಮತಿಸಿ.';

  @override
  String get disableTunnelingTitle => 'ಟನೆಲಿಂಗ್ ಅನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get disableTunnelingSubtitle =>
      'ಟನೆಲ್ ಮಾಡದ ಪ್ಲೇಬ್ಯಾಕ್ ಅನ್ನು ಒತ್ತಾಯಿಸಿ. ಟನೆಲಿಂಗ್ ಆಡಿಯೋ/ವಿಡಿಯೋ ಅಸಂಗತತೆ ಇರುವ ಸಾಧನಗಳಲ್ಲಿ ಉಪಯುಕ್ತ.';

  @override
  String get enableTunnelingTitle => 'ಟನೆಲಿಂಗ್ ಅನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get enableTunnelingSubtitle =>
      'ಸುಧಾರಿತ. ಆಡಿಯೋ ಮತ್ತು ವಿಡಿಯೋವನ್ನು ಜೋಡಿಸಿದ ಹಾರ್ಡ್‌ವೇರ್ ಮಾರ್ಗದ ಮೂಲಕ ರೂಟ್ ಮಾಡುತ್ತದೆ. ಕೆಲವು ಸಾಧನಗಳಲ್ಲಿ ಆಡಿಯೋ/ವಿಡಿಯೋ ಡ್ರಾಪ್‌ಔಟ್‌ಗಳಿಗೆ ಕಾರಣವಾಗುವುದರಿಂದ ಪೂರ್ವನಿಯೋಜಿತವಾಗಿ ಆಫ್ ಆಗಿದೆ.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision ಪ್ರೊಫೈಲ್ 7 ಅನ್ನು HEVC ಗೆ ಮ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'DV ಅಲ್ಲದ ಸಾಧನಗಳಲ್ಲಿ Dolby Vision ಪ್ರೊಫೈಲ್ 7 ಸ್ಟ್ರೀಮ್‌ಗಳನ್ನು HDR10-ಹೊಂದಾಣಿಕೆಯ HEVC ಆಗಿ ಪ್ಲೇ ಮಾಡಿ.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'HDR10+ ಹೊಂದಿರುವ Dolby Vision ವೀಡಿಯೊಗಳನ್ನು HDR10+ ಆಗಿ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'HDR10+ ಸಹ ಇರುವ ವೀಡಿಯೊಗಳಿಂದ Dolby Vision ಲೇಯರ್ ಅನ್ನು ಕೈಬಿಡಿ. ಅಂತಹ ವೀಡಿಯೊಗಳಲ್ಲಿ ಕೇವಲ ಧ್ವನಿ ಬಂದು ಪರದೆ ಕಪ್ಪಾಗಿದ್ದರೆ ಇದನ್ನು ಆನ್ ಮಾಡಿ.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'ಎಂಬೆಡೆಡ್ ಉಪಶೀರ್ಷಿಕೆ ಶೈಲಿಗಳನ್ನು ಬಳಸಿ';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'ಉಪಶೀರ್ಷಿಕೆ ಟ್ರ್ಯಾಕ್‌ನಲ್ಲಿ ಎಂಬೆಡ್ ಮಾಡಿದ ಬಣ್ಣಗಳು, ಫಾಂಟ್‌ಗಳು ಮತ್ತು ಸ್ಥಾನೀಕರಣವನ್ನು ಅನ್ವಯಿಸಿ. ಬದಲಿಗೆ ನಿಮ್ಮ ಶೀರ್ಷಿಕೆ ಶೈಲಿ ಆದ್ಯತೆಗಳನ್ನು ಬಳಸಲು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'ಎಂಬೆಡೆಡ್ ಉಪಶೀರ್ಷಿಕೆ ಫಾಂಟ್ ಗಾತ್ರಗಳನ್ನು ಬಳಸಿ';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'ಉಪಶೀರ್ಷಿಕೆ ಟ್ರ್ಯಾಕ್‌ನಲ್ಲಿ ಎಂಬೆಡ್ ಮಾಡಿದ ಫಾಂಟ್-ಗಾತ್ರ ಸೂಚನೆಗಳನ್ನು ಅನ್ವಯಿಸಿ. ನಿಮ್ಮ ಶೈಲಿ ಆದ್ಯತೆಗಳಿಂದ ಉಪಶೀರ್ಷಿಕೆ ಗಾತ್ರವನ್ನು ಬಳಸಲು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get showMediaDetailsOnLibraryPage => 'ಮಾಧ್ಯಮ ವಿವರಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'ಲೈಬ್ರರಿ ಪುಟಗಳ ಮೇಲ್ಭಾಗದಲ್ಲಿ ಆಯ್ಕೆಮಾಡಿದ ಐಟಂನ ವಿವರಗಳನ್ನು ತೋರಿಸಿ.';

  @override
  String get libraryCardTitles => 'ಪೋಸ್ಟರ್‌ಗಳ ಕೆಳಗೆ ಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get libraryCardTitlesDescription =>
      'ಲೈಬ್ರರಿ ಗ್ರಿಡ್‌ಗಳಲ್ಲಿ ಪ್ರತಿಯೊಂದು ಐಟಂನ ಶೀರ್ಷಿಕೆ ಮತ್ತು ವಿವರಗಳನ್ನು ಅದರ ಚಿತ್ರದ ಕೆಳಗೆ ತೋರಿಸಿ.';

  @override
  String get useDetailedSubHeadings => 'ವಿವರವಾದ ಉಪ-ಶೀರ್ಷಿಕೆಗಳನ್ನು ಬಳಸಿ';

  @override
  String get useDetailedSubHeadingsDescription =>
      'ಲೈಬ್ರರಿ ಪುಟಗಳಲ್ಲಿ ವಿವರವಾದ ಅಥವಾ ಕನಿಷ್ಠ ಉಪಸಾಲನ್ನು ತೋರಿಸಿ.';

  @override
  String get savedThemesDeleteDialogTitle => 'ಉಳಿಸಿದ ಥೀಮ್ ಅನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'ಈ ಸಾಧನ ಕ್ಯಾಶ್‌ನಿಂದ \"$themeName\" ಅನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';
  }

  @override
  String get themeStore => 'ಥೀಮ್ ಸ್ಟೋರ್';

  @override
  String get themeStoreSubtitle => 'ಸಮುದಾಯ ಥೀಮ್‌ಗಳನ್ನು ಬ್ರೌಸ್ ಮಾಡಿ ಮತ್ತು ಉಳಿಸಿ';

  @override
  String get themeStoreDescription =>
      'ನಿಮ್ಮ ಇತರ ಉಳಿಸಿದ ಥೀಮ್‌ಗಳಂತೆ ಬಳಸಲು ಥೀಮ್ ಅನ್ನು ಉಳಿಸಿ.';

  @override
  String get themeStoreEmpty => 'ಸದ್ಯಕ್ಕೆ ಯಾವುದೇ ಥೀಮ್‌ಗಳು ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get themeStoreLoadFailed =>
      'ಥೀಮ್ ಸ್ಟೋರ್ ಅನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕವನ್ನು ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get themeStoreSave => 'ಉಳಿಸಿ';

  @override
  String get themeStoreSaveAndApply => 'ಉಳಿಸಿ ಮತ್ತು ಅನ್ವಯಿಸಿ';

  @override
  String get themeStoreSaved => 'ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get themeStoreInvalidMessage =>
      'ಈ ಥೀಮ್ ಅನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'ಈ ಥೀಮ್ ಅನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕವನ್ನು ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" ಉಳಿಸಲಾಗಿದೆ.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'ಈ ಸಾಧನದಿಂದ \"$themeName\" ಅಳಿಸಲಾಗಿದೆ.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" ಅನ್ನು ಅಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';
  }

  @override
  String get savedThemesTitle => 'ಉಳಿಸಿದ ಥೀಮ್‌ಗಳು';

  @override
  String get savedThemesEmpty =>
      'ಈ ಸರ್ವರ್‌ಗಾಗಿ ಯಾವುದೇ ಉಳಿಸಿದ ಥೀಮ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get savedThemesListDescription =>
      'ನಿಮ್ಮ ಸರ್ವರ್‌ನಿಂದ ಬಂದ ಥೀಮ್‌ಗಳು ಮತ್ತು ಥೀಮ್ ಸ್ಟೋರ್‌ನಿಂದ ನೀವು ಉಳಿಸಿದ ಥೀಮ್‌ಗಳು. ಇಲ್ಲಿ ಥೀಮ್ ಸ್ಟೋರ್ ಥೀಮ್‌ಗಳನ್ನು ಮಾತ್ರ ಅಳಿಸಬಹುದು.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • ಪ್ರಸ್ತುತ ಸಕ್ರಿಯ';
  }

  @override
  String get savedThemesDeleteTooltip => 'ಉಳಿಸಿದ ಥೀಮ್ ಅನ್ನು ಅಳಿಸಿ';

  @override
  String get savedThemesManageSubtitle =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಪ್ಲಗಿನ್ ಥೀಮ್‌ಗಳನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String get themePreview => 'ಪೂರ್ವವೀಕ್ಷಣೆ';

  @override
  String get themePreviewKeep => 'ಇರಿಸಿಕೊಳ್ಳಿ';

  @override
  String get themePreviewRevert => 'ಪೂರ್ವಸ್ಥಿತಿಗೆ ತನ್ನಿ';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName ತನ್ನದೇ ಆದ ವಿನ್ಯಾಸವನ್ನು ಹೊಂದಿದೆ';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'ಈ ಸಾಧನದಲ್ಲಿಯೂ ಇದರ ವಿನ್ಯಾಸವನ್ನು ಬಳಸಬೇಕೆ? ಇದು ಇವುಗಳನ್ನು ಬದಲಾಯಿಸುತ್ತದೆ: $settings.';
  }

  @override
  String get themeLayoutUse => 'ಇದರ ವಿನ್ಯಾಸವನ್ನು ಬಳಸಿ';

  @override
  String get themeLayoutKeepMine => 'ನನ್ನದನ್ನೇ ಉಳಿಸಿಕೊಳ್ಳಿ';

  @override
  String get themeLayoutRestore => 'ನನ್ನ ಹಿಂದಿನ ಲೇಔಟ್ ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get themeLayoutScreens => 'ವಿವರಗಳ ಪುಟದ ವಿನ್ಯಾಸ';

  @override
  String get themeLayoutMediaBar => 'ಮೀಡಿಯಾ ಬಾರ್ ವಿನ್ಯಾಸ';

  @override
  String get themeScreenLayouts => 'ಥೀಮ್‌ನ ವಿನ್ಯಾಸವನ್ನು ಬಳಸಿ';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName ಮೇಲಿನ ಮೋಡ್ ಬದಲಿಗೆ ಮೀಡಿಯಾ ಬಾರ್ ಅನ್ನು ತನ್ನದೇ ರೀತಿಯಲ್ಲಿ ವಿನ್ಯಾಸಗೊಳಿಸುತ್ತದೆ';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName ಮೇಲಿನ ಶೈಲಿಯ ಬದಲಿಗೆ ಈ ಪುಟವನ್ನು ತನ್ನದೇ ರೀತಿಯಲ್ಲಿ ವಿನ್ಯಾಸಗೊಳಿಸುತ್ತದೆ';
  }

  @override
  String get themeEditor => 'ಥೀಮ್ ಎಡಿಟರ್';

  @override
  String get themeEditorSubtitle =>
      'ನಿಮ್ಮ ಬ್ರೌಸರ್‌ನಲ್ಲಿ Moonfin ಥೀಮ್ ಎಡಿಟರ್ ತೆರೆಯಿರಿ';

  @override
  String get homeScreen => 'ಹೋಮ್ ಪರದೆ';

  @override
  String get bottomBar => 'ಕೆಳಗಿನ ಪಟ್ಟಿ';

  @override
  String get homeRowsStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get homeRowsStyleModern => 'ಮಾಡರ್ನ್';

  @override
  String get homeRowsStyleCarousel => 'ಕ್ಯಾರೌಸೆಲ್';

  @override
  String get homeRowsSection => 'ಹೋಮ್ ಸಾಲುಗಳು';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'ಕ್ಲಾಸಿಕ್ ಪ್ರತಿ-ಸಾಲಿನ ಚಿತ್ರ ಪ್ರಕಾರ ಮತ್ತು ಮಾಹಿತಿ ಓವರ್‌ಲೇ ಅನ್ನು ಉಳಿಸಿಕೊಳ್ಳುತ್ತದೆ. ಮಾಡರ್ನ್ ಪೋರ್ಟ್ರೇಟ್-ನಿಂದ-ಬ್ಯಾಕ್‌ಡ್ರಾಪ್ ಸಾಲುಗಳನ್ನು ಬಳಸುತ್ತದೆ.';

  @override
  String get modernCardsOnMyMediaRow =>
      'ನನ್ನ ಮೀಡಿಯಾ ಸಾಲಿನಲ್ಲಿ ಆಧುನಿಕ ಕಾರ್ಡ್‌ಗಳು';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'ಫೋಕಸ್ ಮಾಡಿದಾಗ ವಿಸ್ತರಿಸುವ ಕಸ್ಟಮೈಸ್ ಮಾಡಬಹುದಾದ ಪೋಸ್ಟರ್‌ಗಳನ್ನು ತೋರಿಸಿ. ಯಾವಾಗಲೂ ಲ್ಯಾಂಡ್‌ಸ್ಕೇಪ್ ಥಂಬ್‌ನೇಲ್ ತೋರಿಸಲು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get homeRowsAllRows => 'ಎಲ್ಲಾ ಸಾಲುಗಳು';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '\'ಎಲ್ಲಾ ಸಾಲುಗಳನ್ನು ಅನುಸರಿಸಿ\' ಎಂದು ಹೊಂದಿಸಲಾದ ಸಾಲುಗಳು ಇದನ್ನು ಬಳಸುತ್ತವೆ';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '\'ಎಲ್ಲಾ ಸಾಲುಗಳನ್ನು ಅನುಸರಿಸಿ\' ಎಂದು ಹೊಂದಿಸಲಾದ ಸಾಲುಗಳಿಗೆ ಕಾರ್ಡ್ ಚಿತ್ರ';

  @override
  String get homeRowTypeCarouselDescription => 'ಸಾಲಿನ ಕೆಳಗೆ ವಿವರಗಳ ಪ್ಯಾನೆಲ್';

  @override
  String get homeRowTypeModernDescription =>
      'ಕಾರ್ಡ್ ಕೆಳಗೆ ಸಂಕ್ಷಿಪ್ತ ಮಾಹಿತಿ ಸಾಲು';

  @override
  String get homeRowTypeClassicDescription =>
      'ಚಿತ್ರದ ಪ್ರಕಾರವನ್ನು ಆರಿಸಿ, ಮುಖಪುಟದ ಮೇಲ್ಭಾಗದಲ್ಲಿ ವಿವರಗಳು';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'ಕಾರ್ಡ್‌ಗಳು ತಮ್ಮ ಆಕಾರ ಉಳಿಸಿಕೊಳ್ಳುತ್ತವೆ, ವಿವರಗಳಿಲ್ಲ';

  @override
  String get homeRowFollowAllRows => 'ಎಲ್ಲಾ ಸಾಲುಗಳನ್ನು ಅನುಸರಿಸಿ';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'ಪ್ರಸ್ತುತ $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'ಎಲ್ಲಾ ಸಾಲುಗಳನ್ನು ಅನುಸರಿಸಿ ($type)';
  }

  @override
  String get homeRowDetailsOn => 'ವಿವರಗಳು ಆನ್';

  @override
  String get homeRowDetailsOff => 'ವಿವರಗಳು ಆಫ್';

  @override
  String get homeRowDetailsCarouselDescription =>
      'ಸಾಲಿನ ಕೆಳಗಿನ ಪ್ಯಾನೆಲ್‌ನಲ್ಲಿ ಫೋಕಸ್ ಆಗಿರುವ ಐಟಂನ ವಿವರಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get homeRowDetailsModernDescription =>
      'ಕಾರ್ಡ್ ಕೆಳಗೆ ಫೋಕಸ್ ಆಗಿರುವ ಐಟಂನ ರೇಟಿಂಗ್‌ಗಳು ಮತ್ತು ಸಾರಾಂಶವನ್ನು ತೋರಿಸಿ';

  @override
  String get homeRowDetailsClassicDescription =>
      'ಮುಖಪುಟದ ಮೇಲ್ಭಾಗದಲ್ಲಿ ಫೋಕಸ್ ಆಗಿರುವ ಐಟಂನ ವಿವರಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get homeRowImageTypeDescription => 'ಈ ಸಾಲಿಗೆ ಕಾರ್ಡ್ ಚಿತ್ರ';

  @override
  String get homeRowOptions => 'ಆಯ್ಕೆಗಳು';

  @override
  String get homeRowShowOnHome => 'ಮುಖಪುಟದಲ್ಲಿ ತೋರಿಸಿ';

  @override
  String get homeRowMusicNote =>
      'ಸಂಗೀತ ಸಾಲುಗಳು ಚೌಕಾಕಾರದ ಕವರ್‌ಗಳನ್ನು ಹೊಂದಿರುತ್ತವೆ ಮತ್ತು ವಿವರಗಳನ್ನು ತೋರಿಸುವುದಿಲ್ಲ; ಆದ್ದರಿಂದ ಕ್ಯಾರೌಸೆಲ್, ಚಿತ್ರದ ಪ್ರಕಾರ ಮತ್ತು ವಿವರಗಳು ಇಲ್ಲಿ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get homeRowMyMediaNote =>
      'ನನ್ನ ಮೀಡಿಯಾ ತನ್ನ ಲೈಬ್ರರಿ ಟೈಲ್‌ಗಳನ್ನು ಉಳಿಸಿಕೊಳ್ಳುತ್ತದೆ ಮತ್ತು ವಿವರಗಳನ್ನು ತೋರಿಸುವುದಿಲ್ಲ; ಆದ್ದರಿಂದ ಕ್ಯಾರೌಸೆಲ್, ಚಿತ್ರದ ಪ್ರಕಾರ ಮತ್ತು ವಿವರಗಳು ಇಲ್ಲಿ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get homeRowMergedNextUpNote =>
      '\'ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ\' ಸಾಲಿನೊಂದಿಗೆ ವಿಲೀನಗೊಳಿಸಲಾಗಿದೆ; ಅದೇ ಈ ಸಾಲಿನ ವಿನ್ಯಾಸವನ್ನು ನಿರ್ಧರಿಸುತ್ತದೆ.';

  @override
  String get sortOrder => 'ವಿಂಗಡಣೆ ಕ್ರಮ';

  @override
  String get ascending => 'ಏರಿಕೆ ಕ್ರಮ';

  @override
  String get descending => 'ಇಳಿಕೆ ಕ್ರಮ';

  @override
  String get displayFavoritesRows => 'ಮೆಚ್ಚಿನವುಗಳ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get displayFavoritesRowsSubtitle =>
      'ಹೋಮ್ ವಿಭಾಗಗಳಲ್ಲಿ ಮೆಚ್ಚಿನ ಚಲನಚಿತ್ರಗಳು, ಸರಣಿ ಮತ್ತು ಇತರ ಮೆಚ್ಚಿನ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ.';

  @override
  String get favoritesRowSorting => 'ಮೆಚ್ಚಿನವುಗಳ ಸಾಲಿನ ವಿಂಗಡಣೆ';

  @override
  String get favoritesRowSortingDescription =>
      'ಮೆಚ್ಚಿನವುಗಳ ಸಾಲುಗಳನ್ನು ಸೇರಿಸಿದ ದಿನಾಂಕ, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ ಮತ್ತು ಇನ್ನಷ್ಟು ವಿಂಗಡಿಸಿ.';

  @override
  String get favoritesRowSortOrderDescription =>
      'ಮೆಚ್ಚಿನವುಗಳ ಸಾಲುಗಳನ್ನು ಆರೋಹಣ ಅಥವಾ ಅವರೋಹಣ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get displayCollectionsRows => 'ಸಂಗ್ರಹಣೆಗಳ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get displayCollectionsRowsSubtitle =>
      'ಹೋಮ್ ವಿಭಾಗಗಳಲ್ಲಿ ಸಂಗ್ರಹಣೆಗಳ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ.';

  @override
  String get collectionsRowSorting => 'ಸಂಗ್ರಹಣೆಗಳ ಸಾಲಿನ ವಿಂಗಡಣೆ';

  @override
  String get collectionsRowSortingDescription =>
      'ಸಂಗ್ರಹಣೆಗಳ ಸಾಲುಗಳನ್ನು ಸೇರಿಸಿದ ದಿನಾಂಕ, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ ಮತ್ತು ಇನ್ನಷ್ಟು ವಿಂಗಡಿಸಿ.';

  @override
  String get collectionsRowSortOrderDescription =>
      'ಸಂಗ್ರಹಗಳ ಸಾಲುಗಳನ್ನು ಆರೋಹಣ ಅಥವಾ ಅವರೋಹಣ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get collectionsRowShowEpisodes => 'ಪ್ರತ್ಯೇಕ ಸಂಚಿಕೆಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'ಪ್ರತಿ ಸಂಚಿಕೆಯನ್ನು ಪ್ರತ್ಯೇಕವಾಗಿ ತೋರಿಸಲು ಟಿವಿ ಸರಣಿಗಳನ್ನು ವಿಸ್ತರಿಸಿ.';

  @override
  String get displayGenresRows => 'ಪ್ರಕಾರಗಳ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get displayGenresRowsSubtitle =>
      'ಹೋಮ್ ವಿಭಾಗಗಳಲ್ಲಿ ಪ್ರಕಾರಗಳ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ.';

  @override
  String get genresRowSorting => 'ಪ್ರಕಾರಗಳ ಸಾಲಿನ ವಿಂಗಡಣೆ';

  @override
  String get genresRowSortingDescription =>
      'ಪ್ರಕಾರಗಳ ಸಾಲುಗಳನ್ನು ಸೇರಿಸಿದ ದಿನಾಂಕ, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ ಮತ್ತು ಇನ್ನಷ್ಟು ವಿಂಗಡಿಸಿ.';

  @override
  String get genresRowSortOrderDescription =>
      'ಪ್ರಕಾರಗಳ ಸಾಲುಗಳನ್ನು ಆರೋಹಣ ಅಥವಾ ಅವರೋಹಣ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get genresRowItems => 'ಪ್ರಕಾರಗಳ ಸಾಲಿನ ಐಟಂಗಳು';

  @override
  String get genresRowItemsDescription =>
      'ಪ್ರಕಾರಗಳ ಸಾಲುಗಳಲ್ಲಿ ಚಲನಚಿತ್ರಗಳು, ಸರಣಿ ಅಥವಾ ಎರಡನ್ನೂ ತೋರಿಸಿ.';

  @override
  String get displayStudiosRows => 'ಸ್ಟುಡಿಯೋ ಸಾಲು ತೋರಿಸಿ';

  @override
  String get displayStudiosRowsSubtitle =>
      'ಮುಖಪುಟ ವಿಭಾಗಗಳಲ್ಲಿ ಸ್ಟುಡಿಯೋ ಸಾಲನ್ನು ತೋರಿಸಿ.';

  @override
  String get sinceYouWatched => 'ನೀವು ನೋಡಿದ್ದರಿಂದ';

  @override
  String get sinceYouWatchedRowTitle => 'ನೀವು ನೋಡಿದ್ದನ್ನು ಆಧರಿಸಿ';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'ನೀವು \"$title\" ನೋಡಿದ್ದರಿಂದ';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'ನೀವು ನೋಡಿದ್ದರಿಂದ ಸಾಲು $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'ನೀವು ನೋಡಿದ್ದರಿಂದ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'ಮುಖಪುಟ ವಿಭಾಗಗಳಲ್ಲಿ \'ನೀವು ನೋಡಿದ್ದರಿಂದ\' ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ ಮತ್ತು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ.';

  @override
  String get sinceYouWatchedSource => 'ಶಿಫಾರಸು ಮೂಲ';

  @override
  String get sinceYouWatchedSourceDescription =>
      'ಶಿಫಾರಸು ಮೂಲವನ್ನು ಆಯ್ಕೆಮಾಡಿ (Moonfin ಶಿಫಾರಸುಗಳ ಕಸ್ಟಮ್ ಸ್ಥಳೀಯ ಅಲ್ಗಾರಿದಮ್, ನಿಮ್ಮ ಮೀಡಿಯಾ ಸರ್ವರ್‌ನಿಂದ ಸರ್ವರ್ ಶಿಫಾರಸುಗಳು ಅಥವಾ TMDb ನ ಸಾಮ್ಯತೆ ಮಾಪನಗಳು. ಗಮನಿಸಿ: ಆನ್‌ಲೈನ್ ಶಿಫಾರಸುಗಳಿಗೆ Seerr ಏಕೀಕರಣ ಅಗತ್ಯವಿದೆ).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'ಸರ್ವರ್ ಶಿಫಾರಸುಗಳು';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb ಸಾಮ್ಯತೆ';

  @override
  String get sinceYouWatchedSourceType => 'ಮೂಲ ಪ್ರಕಾರ';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'ಶಿಫಾರಸು ಮಾಡಬೇಕಾದ ಐಟಂಗಳ ಪ್ರಕಾರವನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get sinceYouWatchedSourceItem => 'ಮೂಲ ಐಟಂ';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'ಯಾವ ಮೂಲ ಐಟಂ ಆಧರಿಸಿ ಶಿಫಾರಸುಗಳನ್ನು ನೀಡಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get sinceYouWatchedRecentlyWatched => 'ಇತ್ತೀಚೆಗೆ ನೋಡಿದವು';

  @override
  String get sinceYouWatchedNumRows => 'ಸೇರಿಸಬೇಕಾದ ಸಾಲುಗಳ ಸಂಖ್ಯೆ';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'ಎಷ್ಟು \'ನೀವು ನೋಡಿದ್ದರಿಂದ\' ಸಾಲುಗಳನ್ನು ತೋರಿಸಬೇಕು ಎಂದು ಆಯ್ಕೆಮಾಡಿ (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched =>
      'ಈ ಹಿಂದೆ ವೀಕ್ಷಿಸಿದವುಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'ಶಿಫಾರಸುಗಳಲ್ಲಿ ವೀಕ್ಷಿಸಿದ ಐಟಂಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get studiosRowSorting => 'ಸ್ಟುಡಿಯೋ ಸಾಲಿನ ವಿಂಗಡಣೆ';

  @override
  String get studiosRowSortingDescription =>
      'ಹೆಸರು, ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದವು ಮತ್ತು ಇನ್ನಷ್ಟರ ಆಧಾರದ ಮೇಲೆ ಸ್ಟುಡಿಯೋ ಸಾಲು.';

  @override
  String get studiosRowSortOrderDescription =>
      'ಆರೋಹಣ ಅಥವಾ ಅವರೋಹಣ ವಿಂಗಡಣಾ ಕ್ರಮವನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get selectStudiosToInclude => 'ಸೇರಿಸಬೇಕಾದ ಸ್ಟುಡಿಯೋಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get selectStudiosToIncludeDescription =>
      'ಮುಖಪುಟದ ಸಾಲಿನಲ್ಲಿ ಯಾವ ಸ್ಟುಡಿಯೋಗಳನ್ನು ಸೇರಿಸಬೇಕು ಎಂದು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get selectAllStudios => 'ಎಲ್ಲವನ್ನೂ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get deselectAllStudios => 'ಎಲ್ಲಾ ಆಯ್ಕೆ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get tvStudiosFilter => 'ಟಿವಿ ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get movieStudiosFilter => 'ಚಲನಚಿತ್ರ ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get selectedStudiosFilter => 'ಆಯ್ಕೆಮಾಡಿದ ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get unselectedStudiosFilter => 'ಆಯ್ಕೆಮಾಡದ ಸ್ಟುಡಿಯೋಗಳು';

  @override
  String get filtersHeader => 'ಶೋಧಕಗಳು';

  @override
  String get showHeader => 'ತೋರಿಸಿ';

  @override
  String get displayPlaylistsRows => 'ಪ್ಲೇಪಟ್ಟಿ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'ಹೋಮ್ ವಿಭಾಗಗಳಲ್ಲಿ ಪ್ಲೇಪಟ್ಟಿ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ.';

  @override
  String get playlistsRowSorting => 'ಪ್ಲೇಪಟ್ಟಿ ಸಾಲಿನ ವಿಂಗಡಣೆ';

  @override
  String get playlistsRowSortingDescription =>
      'ಪ್ಲೇಪಟ್ಟಿ ಸಾಲುಗಳನ್ನು ಸೇರಿಸಿದ ದಿನಾಂಕ, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ ಮತ್ತು ಇನ್ನಷ್ಟು ವಿಂಗಡಿಸಿ.';

  @override
  String get playlistsRowSortOrderDescription =>
      'ಪ್ಲೇಲಿಸ್ಟ್ ಸಾಲುಗಳನ್ನು ಆರೋಹಣ ಅಥವಾ ಅವರೋಹಣ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get playlistsRowShowEpisodes => 'ಪ್ರತ್ಯೇಕ ಸಂಚಿಕೆಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'ಪ್ರತಿ ಸಂಚಿಕೆಯನ್ನು ಪ್ರತ್ಯೇಕವಾಗಿ ತೋರಿಸಲು ಟಿವಿ ಸರಣಿಗಳನ್ನು ವಿಸ್ತರಿಸಿ.';

  @override
  String get displayAudioRows => 'ಆಡಿಯೋ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get displayAudioRowsSubtitle =>
      'ಹೋಮ್ ವಿಭಾಗಗಳಲ್ಲಿ ಆಡಿಯೋ ಸಾಲುಗಳನ್ನು ತೋರಿಸಿ.';

  @override
  String get audioRowsSorting => 'ಆಡಿಯೋ ಸಾಲುಗಳ ವಿಂಗಡಣೆ';

  @override
  String get audioRowsSortingDescription =>
      'ಆಡಿಯೋ ಸಾಲುಗಳನ್ನು ಸೇರಿಸಿದ ದಿನಾಂಕ, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ ಮತ್ತು ಇನ್ನಷ್ಟು ವಿಂಗಡಿಸಿ.';

  @override
  String get audioRowsSortOrderDescription =>
      'ಆಡಿಯೋ ಸಾಲುಗಳನ್ನು ಆರೋಹಣ ಅಥವಾ ಅವರೋಹಣ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get sorting => 'ವಿಂಗಡಣೆ';

  @override
  String get imdbRowsSorting => 'IMDb ಸಾಲಿನ ವಿಂಗಡಣೆ';

  @override
  String get imdbRowsSortingDescription =>
      'ಹೆಸರು, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ರೇಟಿಂಗ್ ಮುಂತಾದವುಗಳ ಆಧಾರದ ಮೇಲೆ IMDb ಸಾಲುಗಳನ್ನು ವಿಂಗಡಿಸಿ.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb ಸಾಲುಗಳನ್ನು ಏರಿಕೆ ಅಥವಾ ಇಳಿಕೆ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get tmdbRowsSorting => 'TMDB ಸಾಲು ವಿಂಗಡಣೆ';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB ಸಾಲುಗಳನ್ನು ಹೆಸರು, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ರೇಟಿಂಗ್ ಮುಂತಾದವುಗಳ ಆಧಾರದ ಮೇಲೆ ವಿಂಗಡಿಸಿ.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB ಸಾಲುಗಳನ್ನು ಏರಿಕೆ ಅಥವಾ ಇಳಿಕೆ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get seerrRowsSorting => 'Seerr ಸಾಲಿನ ವಿಂಗಡಣೆ';

  @override
  String get seerrRowsSortingDescription =>
      'ಹೆಸರು, ಬಿಡುಗಡೆ ದಿನಾಂಕ, ರೇಟಿಂಗ್ ಮುಂತಾದವುಗಳ ಆಧಾರದ ಮೇಲೆ Seerr ಸಾಲುಗಳನ್ನು ವಿಂಗಡಿಸಿ.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr ಸಾಲುಗಳನ್ನು ಏರಿಕೆ ಅಥವಾ ಇಳಿಕೆ ಕ್ರಮದಲ್ಲಿ ವಿಂಗಡಿಸಿ.';

  @override
  String get externalRowSortDefault => 'ಡೀಫಾಲ್ಟ್ (ಪಟ್ಟಿಯ ಕ್ರಮ)';

  @override
  String get externalRowSortName => 'ಹೆಸರು';

  @override
  String get externalRowSortReleaseDate => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ';

  @override
  String get externalRowSortRating => 'ರೇಟಿಂಗ್';

  @override
  String get externalRowSortPopularity => 'ಜನಪ್ರಿಯತೆ';

  @override
  String get externalRowSortShuffle => 'ಷಫಲ್';

  @override
  String get audioPlaylists => 'ಆಡಿಯೋ ಪ್ಲೇಪಟ್ಟಿಗಳು';

  @override
  String get appearance => 'ಗೋಚರತೆ';

  @override
  String get layout => 'ವಿನ್ಯಾಸ';

  @override
  String get theme => 'ಥೀಮ್';

  @override
  String get keyboard => 'ಕೀಬೋರ್ಡ್';

  @override
  String get navButtons => 'ಬಟನ್‌ಗಳು';

  @override
  String get rendering => 'ರೆಂಡರಿಂಗ್';

  @override
  String get mpvConfiguration => 'MPV ಕಾನ್ಫಿಗರೇಶನ್';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'ಬಾಹ್ಯ ಪ್ಲೇಯರ್ ಆ್ಯಪ್';

  @override
  String get externalPlayerAppDescription =>
      'ದೀರ್ಘ-ಒತ್ತಿ ಪ್ಲೇ ಆಯ್ಕೆಯನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಲು ಬಾಹ್ಯ ಪ್ಲೇಯರ್ ಅನ್ನು ಹೊಂದಿಸಿ';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಪ್ರಾರಂಭವಾದಾಗ ಆ್ಯಪ್ ಆಯ್ಕೆದಾರವನ್ನು ತೋರಿಸಿ.';

  @override
  String get loadingInstalledPlayers =>
      'ಸ್ಥಾಪಿಸಿದ ಪ್ಲೇಯರ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get connection => 'ಸಂಪರ್ಕ';

  @override
  String get locallyDecodedCodecs => 'ಸ್ಥಳೀಯವಾಗಿ ಡೀಕೋಡ್ ಮಾಡಲಾದ ಕೋಡೆಕ್‌ಗಳು';

  @override
  String get transcodeTargetCodecs => 'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಗುರಿ ಕೋಡೆಕ್‌ಗಳು';

  @override
  String get passthrough => 'ಪಾಸ್‌ಥ್ರೂ';

  @override
  String get supportedOnThisDevice => 'ಈ ಸಾಧನದಲ್ಲಿ ಬೆಂಬಲಿತ';

  @override
  String get notSupportedOnThisDevice => 'ಈ ಸಾಧನದಲ್ಲಿ ಬೆಂಬಲಿತವಿಲ್ಲ';

  @override
  String get mediaPlayerBehavior => 'ಮೀಡಿಯಾ ಪ್ಲೇಯರ್ ವರ್ತನೆ';

  @override
  String get playbackEnhancements => 'ಪ್ಲೇಬ್ಯಾಕ್ ವರ್ಧನೆಗಳು';

  @override
  String get alwaysOn => 'ಯಾವಾಗಲೂ ಆನ್.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'ಸ್ಕಿಪ್ ಔಟ್ರೊ ಬದಲಿಗೆ ಮುಂದಿನದು ಪ್ರದರ್ಶನ';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'ಸ್ಕಿಪ್ ಔಟ್ರೊ ಬಟನ್ ಬದಲಿಗೆ ಮುಂದಿನದು ಓವರ್‌ಲೇ ತೋರಿಸಿ.';

  @override
  String get playerRouting => 'ಪ್ಲೇಯರ್ ರೂಟಿಂಗ್';

  @override
  String get preferSoftwareDecoders => 'ಸಾಫ್ಟ್‌ವೇರ್ ಡಿಕೋಡರ್‌ಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'ಹಾರ್ಡ್‌ವೇರ್ ಡಿಕೋಡರ್‌ಗಳಿಗಿಂತ ಮೊದಲು FFmpeg (ಆಡಿಯೋ) ಮತ್ತು libgav1 (AV1) ಬಳಸಿ. HDMI ಆಡಿಯೋ ಪಾಸ್‌ಥ್ರೂ ಮುರಿದರೆ ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC ಡೈರೆಕ್ಟ್ ಪ್ಲೇ (ಸಾಫ್ಟ್‌ವೇರ್ ಡೀಕೋಡ್)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'ಸರ್ವರ್‌ಗೆ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಲು ಹೇಳುವ ಬದಲು ಮೂಲ ಫೈಲ್‌ನಿಂದ 1080p ವರೆಗಿನ HEVC ಅನ್ನು ಪ್ಲೇ ಮಾಡಿ. ಈ Apple TV ಅದನ್ನು ಸಾಫ್ಟ್‌ವೇರ್‌ನಲ್ಲಿ ಡೀಕೋಡ್ ಮಾಡುತ್ತದೆ, ಆದ್ದರಿಂದ ಭಾರೀ 10-bit ಅಥವಾ ಹೆಚ್ಚಿನ ಬಿಟ್‌ರೇಟ್ ಫೈಲ್‌ಗಳು ತಡೆದು ತಡೆದು ಪ್ಲೇ ಆಗಬಹುದು.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 ಡೈರೆಕ್ಟ್ ಪ್ಲೇ (ಸಾಫ್ಟ್‌ವೇರ್ ಡೀಕೋಡ್)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'ಸರ್ವರ್‌ಗೆ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಲು ಹೇಳುವ ಬದಲು ಮೂಲ ಫೈಲ್‌ನಿಂದ HDR10 ಸೇರಿದಂತೆ 1080p ಗಿಂತ ಹೆಚ್ಚಿನ AV1 ಅನ್ನು ಪ್ಲೇ ಮಾಡಿ. ಈ ಸಾಧನವು AV1 ಅನ್ನು ಸಾಫ್ಟ್‌ವೇರ್‌ನಲ್ಲಿ ಡೀಕೋಡ್ ಮಾಡುತ್ತದೆ, ಆದ್ದರಿಂದ ಭಾರೀ 4K ಅಥವಾ ಹೆಚ್ಚಿನ ಬಿಟ್‌ರೇಟ್ ಫೈಲ್‌ಗಳು ತಡೆದು ತಡೆದು ಪ್ಲೇ ಆಗಬಹುದು.';

  @override
  String get cadenceSlowdown => '60 Hz ಟಿವಿಯಲ್ಲಿ ಸುಗಮ 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'ಫ್ರೇಮ್ ರೇಟ್ ಹೊಂದಾಣಿಕೆ ಆಫ್ ಆಗಿರುವಾಗ, ಫ್ರೇಮ್‌ಗಳು ತಪ್ಪಿಹೋಗದೆ ಟಿವಿಗೆ ಹೊಂದಿಕೊಳ್ಳಲು 24 fps ವೀಡಿಯೊವನ್ನು 0.1% ನಿಧಾನವಾಗಿ ಪ್ಲೇ ಮಾಡಿ. ಆಡಿಯೋವನ್ನು ರಿಸೀವರ್‌ಗೆ ಪಾಸ್‌ಥ್ರೂ ಮಾಡಿದಾಗ ಇದನ್ನು ಬಳಸಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get upscaleLowResolutionVideo =>
      '1080p ಗಿಂತ ಕಡಿಮೆ ವೀಡಿಯೊವನ್ನು ಅಪ್‌ಸ್ಕೇಲ್ ಮಾಡಿ';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'ನಿಮ್ಮ ಪರದೆಗೆ ಹೊಂದಿಕೊಳ್ಳುವಂತೆ SD ಮತ್ತು 720p ವೀಡಿಯೊವನ್ನು ತೀಕ್ಷ್ಣಗೊಳಿಸುತ್ತದೆ. ಇದಕ್ಕೆ iOS, tvOS ಅಥವಾ macOS 26 ಅಗತ್ಯವಿದೆ ಮತ್ತು ಹೆಚ್ಚು ವಿದ್ಯುತ್ ಬಳಸುತ್ತದೆ. HDR ಮತ್ತು Dolby Vision ಎಂದಿನಂತೆ ಪ್ಲೇ ಆಗುತ್ತವೆ.';

  @override
  String get upscaleFullHdVideo => '1080p ವೀಡಿಯೊವನ್ನು ಅಪ್‌ಸ್ಕೇಲ್ ಮಾಡಿ';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K ಟಿವಿಯಂತಹ 1080p ಗಿಂತ ಹೆಚ್ಚಿನ ರೆಸಲ್ಯೂಶನ್ ಪರದೆಗಳಲ್ಲಿ 1080p ವೀಡಿಯೊವನ್ನು ತೀಕ್ಷ್ಣಗೊಳಿಸುತ್ತದೆ. ಇದಕ್ಕೆ iOS, tvOS ಅಥವಾ macOS 26 ಅಗತ್ಯವಿದೆ ಮತ್ತು ಹೆಚ್ಚು ವಿದ್ಯುತ್ ಬಳಸುತ್ತದೆ. Apple TV ಯಲ್ಲಿ, Dolby Digital Plus ನಲ್ಲಿರುವ Dolby Atmos ಸಾಮಾನ್ಯ ಸರೌಂಡ್ ಆಗಿ ಪ್ಲೇ ಆಗುತ್ತದೆ.';

  @override
  String get upscaleAnimationLineArt =>
      'ಲೈನ್ ಆರ್ಟ್‌ನೊಂದಿಗೆ ಅನಿಮೆ ಅಪ್‌ಸ್ಕೇಲ್ ಮಾಡಿ';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'ಅನಿಮೇಟೆಡ್ ಶೋಗಳು ಮತ್ತು Anime ಪ್ರಕಾರದ ಯಾವುದೇ ಕಂಟೆಂಟ್‌ಗೆ 1080p ವರೆಗೆ ಕೈಯಿಂದ ಬಿಡಿಸಿದ ಅನಿಮೇಷನ್‌ಗಾಗಿ ಮಾಡಿದ ಸ್ಕೇಲರ್ ಬಳಸುತ್ತದೆ. ಇದಕ್ಕೆ iOS, tvOS ಅಥವಾ macOS 26 ಅಗತ್ಯವಿದೆ ಮತ್ತು ಹೆಚ್ಚು ವಿದ್ಯುತ್ ಬಳಸುತ್ತದೆ.';

  @override
  String get hdrToneMapping => 'HDR ಟೋನ್ ಮ್ಯಾಪಿಂಗ್';

  @override
  String get hdrToneMappingDescription =>
      'ಇದನ್ನು ನಿಮ್ಮ ಪರದೆಯ ಗರಿಷ್ಠ ಬ್ರೈಟ್‌ನೆಸ್‌ಗೆ ಸೆಟ್ ಮಾಡಿ; ಅದಕ್ಕಿಂತ ಹೆಚ್ಚು ಪ್ರಕಾಶಮಾನವಾದ HDR10 ಶೀರ್ಷಿಕೆಗಳನ್ನು ಪರದೆಯ ಬದಲು Moonfin ನಲ್ಲೇ ಟೋನ್ ಮ್ಯಾಪ್ ಮಾಡಲಾಗುತ್ತದೆ. ಇದಕ್ಕೆ tvOS ಅಥವಾ macOS 26 ಅಗತ್ಯವಿದೆ. Dolby Vision ಮತ್ತು HDR10+ ಎಂದಿನಂತೆ ಪ್ಲೇ ಆಗುತ್ತವೆ. Apple TV ಯಲ್ಲಿ, Dolby Digital Plus ನಲ್ಲಿರುವ Dolby Atmos ಸಾಮಾನ್ಯ ಸರೌಂಡ್ ಆಗಿ ಪ್ಲೇ ಆಗುತ್ತದೆ.';

  @override
  String get binauralHeadphones => 'ಹೆಡ್‌ಫೋನ್‌ಗಳಿಗಾಗಿ ಬೈನೌರಲ್ ಆಡಿಯೋ';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 ಮತ್ತು 7.1 ಆಡಿಯೋವನ್ನು 3D ಸ್ಟೀರಿಯೊ ಆಗಿ ಪ್ಲೇ ಮಾಡುತ್ತದೆ, ಇದರಿಂದ ಸರೌಂಡ್ ಸೌಂಡ್ ನಿಮ್ಮ ಸುತ್ತಲೂ ಕೇಳಿಬರುತ್ತದೆ. ಹೆಡ್‌ಫೋನ್‌ಗಳನ್ನು ಸಂಪರ್ಕಿಸಿದಾಗ ಮಾತ್ರ ಬಳಸಲಾಗುತ್ತದೆ.';

  @override
  String get atmosSpeakerLayout => 'Atmos ಸ್ಪೀಕರ್ ಲೇಔಟ್';

  @override
  String get atmosSpeakerLayoutDescription =>
      'AV1 ನಂತಹ Apple TV ತಾನೇ ಡೀಕೋಡ್ ಮಾಡುವ ವೀಡಿಯೊಗಳಲ್ಲಿ Dolby Atmos ಅನ್ನು ಉಳಿಸಿಕೊಳ್ಳುತ್ತದೆ. ನಿಮ್ಮ ರಿಸೀವರ್ ಅಥವಾ ಸೌಂಡ್‌ಬಾರ್‌ನ ಸ್ಪೀಕರ್ ಲೇಔಟ್ ಆಯ್ಕೆಮಾಡಿ, ಅಥವಾ ಅದರಲ್ಲಿ Atmos ಇಲ್ಲದಿದ್ದರೆ ಆಫ್ ಇರಿಸಿ.';

  @override
  String get loudnessTarget => 'ಲೌಡ್‌ನೆಸ್ ಗುರಿ';

  @override
  String get loudnessTargetDescription =>
      'ಕಡಿಮೆ ಧ್ವನಿಯಲ್ಲಿ ಮಿಕ್ಸ್ ಮಾಡಲಾದ ಚಲನಚಿತ್ರಗಳು ಮತ್ತು ಶೋಗಳನ್ನು ಸಮಾನ ಲೌಡ್‌ನೆಸ್‌ಗೆ ಹೆಚ್ಚಿಸುತ್ತದೆ. ಇದು ಯಾವುದನ್ನೂ ಕಡಿಮೆ ಮಾಡುವುದಿಲ್ಲ. ಇದು ಆನ್ ಆಗಿರುವಾಗ, Atmos ಸಾಮಾನ್ಯ ಸರೌಂಡ್ ಆಗಿ ಪ್ಲೇ ಆಗುತ್ತದೆ ಮತ್ತು ಪಾಸ್‌ಥ್ರೂ ಆಫ್ ಆಗಿರುತ್ತದೆ.';

  @override
  String get loudnessTargetStandard => 'ಸ್ಟ್ಯಾಂಡರ್ಡ್ (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'ಹೆಚ್ಚು ಧ್ವನಿ (-16 LUFS)';

  @override
  String get bufferAhead => 'ಮುಂಗಡ ಬಫರ್';

  @override
  String get bufferAheadDescription =>
      'ವೀಡಿಯೊ ಪ್ಲೇ ಆಗುವಾಗ ಎಷ್ಟು ಮುಂದಕ್ಕೆ ಲೋಡ್ ಆಗಬೇಕು. ದುರ್ಬಲ ಸಂಪರ್ಕದಲ್ಲಿ ಹೆಚ್ಚಿನ ಮಟ್ಟ ಸಹಾಯ ಮಾಡುತ್ತದೆ, ಆದರೆ ಹೆಚ್ಚು ಸ್ಟೋರೇಜ್ ಬಳಸುತ್ತದೆ. ಲೈವ್ ಟಿವಿ ಮತ್ತು ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಿದ ವೀಡಿಯೊಗಳ ಮೇಲೆ ಇದು ಪರಿಣಾಮ ಬೀರುವುದಿಲ್ಲ.';

  @override
  String get bufferAheadWholeVideo => 'ಪೂರ್ಣ ವೀಡಿಯೊ';

  @override
  String get cadenceTipTitle => 'ಫ್ರೇಮ್ ರೇಟ್ ಹೊಂದಾಣಿಕೆ ಆನ್ ಮಾಡಿ';

  @override
  String get cadenceTipMessage =>
      'ನಿಮ್ಮ ಟಿವಿಯ ಪ್ರಸ್ತುತ ರಿಫ್ರೆಶ್ ರೇಟ್‌ನಲ್ಲಿ ಈ ವೀಡಿಯೊ ಸುಗಮವಾಗಿ ಪ್ಲೇ ಆಗಲು ಸಾಧ್ಯವಿಲ್ಲ. ನಿಮ್ಮ Apple TV ಯಲ್ಲಿ, ಸೆಟ್ಟಿಂಗ್‌ಗಳು > ವೀಡಿಯೊ ಮತ್ತು ಆಡಿಯೋ > ಕಂಟೆಂಟ್ ಹೊಂದಾಣಿಕೆ ತೆರೆದು \'ಫ್ರೇಮ್ ರೇಟ್ ಹೊಂದಾಣಿಕೆ\' ಆನ್ ಮಾಡಿ.';

  @override
  String get cadenceTipSlowdownHint =>
      'ಅಥವಾ Moonfin ನಲ್ಲಿ ಪ್ಲೇಬ್ಯಾಕ್ > ಗುಣಮಟ್ಟ ಮತ್ತು ಡೀಕೋಡಿಂಗ್ ಅಡಿಯಲ್ಲಿ \'60 Hz ಟಿವಿಯಲ್ಲಿ ಸುಗಮ 24 fps\' ಆನ್ ಮಾಡಿ.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV ನಲ್ಲಿ ನೀವು ಆಯ್ಕೆಮಾಡಿದ ಬಾಹ್ಯ ಆ್ಯಪ್‌ನಲ್ಲಿ ವಿಡಿಯೋ ಪ್ಲೇಬ್ಯಾಕ್ ತೆರೆಯಿರಿ.';

  @override
  String get externalPlayerLiveTvOnly => 'ಲೈವ್ ಟಿವಿ ಮಾತ್ರ';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'ಲೈವ್ ಟಿವಿಗಾಗಿ ಬಾಹ್ಯ ಪ್ಲೇಯರ್ ಬಳಸಿ ಮತ್ತು ಉಳಿದ ಎಲ್ಲವನ್ನೂ ಆಂತರಿಕ ಪ್ಲೇಯರ್‌ನಲ್ಲಿಯೇ ಇರಿಸಿ.';

  @override
  String get automaticQueuing => 'ಸ್ವಯಂಚಾಲಿತ ಕ್ಯೂಯಿಂಗ್';

  @override
  String get preferSdhSubtitles => 'SDH ಉಪಶೀರ್ಷಿಕೆಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'ಸ್ವಯಂ-ಆಯ್ಕೆ ಮಾಡುವಾಗ SDH/CC ಉಪಶೀರ್ಷಿಕೆ ಟ್ರ್ಯಾಕ್‌ಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ.';

  @override
  String get preferTextSubtitles => 'ಪಠ್ಯ ಉಪಶೀರ್ಷಿಕೆಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get preferTextSubtitlesSubtitle =>
      'ಚಿತ್ರ-ಆಧಾರಿತ ಫಾರ್ಮ್ಯಾಟ್‌ಗಳಿಗಿಂತ (PGS, VobSub) ಪಠ್ಯ-ಆಧಾರಿತ ಉಪಶೀರ್ಷಿಕೆಗಳಿಗೆ (SRT, VTT) ಆದ್ಯತೆ ನೀಡಿ.';

  @override
  String get preferExternalSubtitles => 'ಬಾಹ್ಯ ಉಪಶೀರ್ಷಿಕೆಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'ಅಂತರ್ನಿರ್ಮಿತ ಟ್ರ್ಯಾಕ್‌ಗಳಿಗಿಂತ ಬಾಹ್ಯ ಉಪಶೀರ್ಷಿಕೆ ಫೈಲ್‌ಗಳಿಗೆ ಆದ್ಯತೆ ನೀಡಿ.';

  @override
  String get rewindSubtitles => 'ಸಣ್ಣ ರಿವೈಂಡ್‌ನಲ್ಲಿ ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get rewindSubtitlesDescription =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳು ಆಫ್ ಆಗಿರುವಾಗ, 30 ಸೆಕೆಂಡುಗಳು ಅಥವಾ ಅದಕ್ಕಿಂತ ಕಡಿಮೆ ಹಿಂದಕ್ಕೆ ಹೋದರೆ ಪ್ಲೇಬ್ಯಾಕ್ ಆ ಹಂತವನ್ನು ತಲುಪುವವರೆಗೆ ಅವು ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get quickSubtitleToggle => 'ತ್ವರಿತ ಉಪಶೀರ್ಷಿಕೆ ಟಾಗಲ್';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'ನಿಯಂತ್ರಣಗಳು ಮರೆಯಾಗಿರುವಾಗ ಮೇಲಿನ ಬಟನ್ ಒತ್ತಿ ಅಥವಾ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಆನ್ ಮತ್ತು ಆಫ್ ಮಾಡಲು ರಿಮೋಟ್‌ನ CC ಬಟನ್ ಅನ್ನು ಒಮ್ಮೆ ಒತ್ತಿ. ಟ್ರ್ಯಾಕ್ ಆಯ್ಕೆಮಾಡಲು CC ಅನ್ನು ಹೆಚ್ಚು ಹೊತ್ತು ಒತ್ತಿ.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಆನ್ ಮತ್ತು ಆಫ್ ಮಾಡಲು ಉಪಶೀರ್ಷಿಕೆ ಬಟನ್ ಟ್ಯಾಪ್ ಮಾಡಿ. ಟ್ರ್ಯಾಕ್ ಆಯ್ಕೆಮಾಡಲು ಅದನ್ನು ಹೆಚ್ಚು ಹೊತ್ತು ಒತ್ತಿ.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಆನ್ ಮತ್ತು ಆಫ್ ಮಾಡಲು C ಒತ್ತಿ ಅಥವಾ ಉಪಶೀರ್ಷಿಕೆ ಬಟನ್ ಕ್ಲಿಕ್ ಮಾಡಿ. ಟ್ರ್ಯಾಕ್ ಆಯ್ಕೆಮಾಡಲು ಬಟನ್ ಅನ್ನು ಹೆಚ್ಚು ಹೊತ್ತು ಒತ್ತಿ.';

  @override
  String get quickSubtitleToggleToast => 'ಉಪಶೀರ್ಷಿಕೆ ಟಾಗಲ್ ಅಧಿಸೂಚನೆ';

  @override
  String get quickSubtitleToggleToastDescription =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ತ್ವರಿತವಾಗಿ ಟಾಗಲ್ ಮಾಡಿದಾಗ ಸಂಕ್ಷಿಪ್ತ ಅಧಿಸೂಚನೆ ತೋರಿಸಿ.';

  @override
  String get playerSubtitlesOff => 'ಉಪಶೀರ್ಷಿಕೆಗಳು: ಆಫ್';

  @override
  String playerSubtitlesOn(String track) {
    return 'ಉಪಶೀರ್ಷಿಕೆಗಳು: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'ಯಾವುದೇ ಉಪಶೀರ್ಷಿಕೆಗಳು ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get webDiagnostics => 'ವೆಬ್ ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್';

  @override
  String get webDiagnosticsTitle => 'Moonfin ವೆಬ್ ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್';

  @override
  String get webDiagnosticsIntro =>
      'ಬ್ರೌಸರ್ ಸಂಪರ್ಕ ಸಮಸ್ಯೆಗಳನ್ನು (CORS, ಮಿಶ್ರ ವಿಷಯ ಮತ್ತು ಅನ್ವೇಷಣಾ ಸೆಟ್ಟಿಂಗ್‌ಗಳು) ಪತ್ತೆಹಚ್ಚಲು ಈ ಪುಟವನ್ನು ಬಳಸಿ.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'ಮಿಶ್ರ-ವಿಷಯ ವೈಫಲ್ಯ ಪತ್ತೆಯಾಗಿದೆ';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight ವೈಫಲ್ಯ ಪತ್ತೆಯಾಗಿದೆ';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'HTTPS ಪುಟವು HTTP ಸರ್ವರ್ URL ಅನ್ನು ಕರೆಯಲು ಪ್ರಯತ್ನಿಸುತ್ತಿರುವುದನ್ನು Moonfin ಪತ್ತೆ ಮಾಡಿದೆ. ಬ್ರೌಸರ್‌ಗಳು ಈ ವಿನಂತಿಯನ್ನು ನಿಮ್ಮ ಸರ್ವರ್ ತಲುಪುವ ಮೊದಲೇ ನಿರ್ಬಂಧಿಸುತ್ತವೆ.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'ಮಾಧ್ಯಮ ಸರ್ವರ್‌ನಲ್ಲಿ CORS ಅಥವಾ preflight ಹೆಡರ್‌ಗಳ ಕೊರತೆಯಿಂದ ಸಾಮಾನ್ಯವಾಗಿ ಉಂಟಾಗುವ ಬ್ರೌಸರ್-ಮಟ್ಟದ ವಿನಂತಿ ವೈಫಲ್ಯವನ್ನು Moonfin ಪತ್ತೆ ಮಾಡಿದೆ.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'ಗುರಿ URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'ವಿವರ: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'ಪ್ರಸ್ತುತ ರನ್‌ಟೈಮ್ ಸಂದರ್ಭ';

  @override
  String get webDiagnosticsOrigin => 'ಮೂಲ';

  @override
  String get webDiagnosticsScheme => 'ಸ್ಕೀಮ್';

  @override
  String get webDiagnosticsPluginMode => 'ಪ್ಲಗಿನ್ ಮೋಡ್';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC ಸ್ಕ್ಯಾನ್';

  @override
  String get webDiagnosticsForcedServerUrl => 'ಒತ್ತಾಯಿಸಿದ ಸರ್ವರ್ URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'ಡೀಫಾಲ್ಟ್ ಸರ್ವರ್ URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'ಅನ್ವೇಷಣಾ ಪ್ರಾಕ್ಸಿ URL';

  @override
  String get notConfigured => 'ಕಾನ್ಫಿಗರ್ ಮಾಡಿಲ್ಲ';

  @override
  String get webDiagnosticsMixedContent => 'ಮಿಶ್ರ ವಿಷಯ';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'ಈ ಪುಟವನ್ನು HTTPS ಮೂಲಕ ಲೋಡ್ ಮಾಡಲಾಗಿದೆ, ಆದರೆ ಕಾನ್ಫಿಗರ್ ಮಾಡಿದ ಒಂದು ಅಥವಾ ಹೆಚ್ಚು URL ಗಳು HTTP ಆಗಿವೆ. ಬ್ರೌಸರ್‌ಗಳು HTTPS ಪುಟಗಳು HTTP API ಗಳನ್ನು ಕರೆಯುವುದನ್ನು ನಿರ್ಬಂಧಿಸುತ್ತವೆ.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'ಪರಿಹಾರ: ನಿಮ್ಮ ಮಾಧ್ಯಮ ಸರ್ವರ್ ಅಥವಾ ಪ್ರಾಕ್ಸಿ ಎಂಡ್‌ಪಾಯಿಂಟ್ ಅನ್ನು HTTPS ಮೂಲಕ ಒದಗಿಸಿ, ಅಥವಾ ವಿಶ್ವಾಸಾರ್ಹ ಸ್ಥಳೀಯ ನೆಟ್‌ವರ್ಕ್‌ಗಳಲ್ಲಿ ಮಾತ್ರ HTTP ಮೂಲಕ Moonfin ಲೋಡ್ ಮಾಡಿ.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'ಪ್ರಸ್ತುತ ರನ್‌ಟೈಮ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಂದ ಯಾವುದೇ ಸ್ಪಷ್ಟ ಮಿಶ್ರ-ವಿಷಯ ಕಾನ್ಫಿಗರೇಶನ್ ಪತ್ತೆಯಾಗಿಲ್ಲ.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS ಪರಿಶೀಲನಾ ಪಟ್ಟಿ';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin ನಲ್ಲಿ ಬ್ರೌಸರ್ ಮೂಲವನ್ನು ಅನುಮತಿಸಿ.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers ನಲ್ಲಿ Authorization, X-Emby-Authorization ಮತ್ತು X-Emby-Token ಅನ್ನು ಸೇರಿಸಿ.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ಸ್ಟ್ರೀಮಿಂಗ್ ಮತ್ತು ಸೀಕ್ ವರ್ತನೆಗಾಗಿ Content-Range ಮತ್ತು Accept-Ranges ಅನ್ನು ಬಹಿರಂಗಪಡಿಸಿ.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight ವಿನಂತಿಗಳಿಗೆ 204 ಅನ್ನು ಹಿಂತಿರುಗಿಸಿ.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'ಉದಾಹರಣೆ ಹೆಡರ್ ಸ್ನಿಪೆಟ್ (nginx-ಶೈಲಿ)';

  @override
  String get note => 'ಗಮನಿಸಿ';

  @override
  String get webDiagnosticsNonWebNote =>
      'ಈ ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್ ಮಾರ್ಗವು ವೆಬ್ ಬಿಲ್ಡ್‌ಗಳಿಗಾಗಿ ಉದ್ದೇಶಿಸಲಾಗಿದೆ. ನೀವು ಇದನ್ನು ಬೇರೆ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ ನೋಡುತ್ತಿದ್ದರೆ, ಈ ಪರಿಶೀಲನೆಗಳು ಅನ್ವಯಿಸದೇ ಇರಬಹುದು.';

  @override
  String get backToServerSelect => 'ಸರ್ವರ್ ಆಯ್ಕೆಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get signOutAllUsers => 'ಎಲ್ಲಾ ಬಳಕೆದಾರರನ್ನು ಸೈನ್ ಔಟ್ ಮಾಡಿ';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'ಮೈಕ್ರೊಫೋನ್ ಅನುಮತಿ ಶಾಶ್ವತವಾಗಿ ನಿರಾಕರಿಸಲಾಗಿದೆ. ಸಿಸ್ಟಂ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಇದನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get voiceSearchPermissionRequired =>
      'ಧ್ವನಿ ಹುಡುಕಾಟಕ್ಕೆ ಮೈಕ್ರೊಫೋನ್ ಅನುಮತಿ ಅಗತ್ಯವಿದೆ.';

  @override
  String get voiceSearchNoMatch => 'ಅದು ಅರ್ಥವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get voiceSearchNoSpeechDetected => 'ಯಾವುದೇ ಮಾತು ಪತ್ತೆಯಾಗಿಲ್ಲ.';

  @override
  String get voiceSearchMicrophoneError => 'ಮೈಕ್ರೊಫೋನ್ ದೋಷ.';

  @override
  String get voiceSearchNeedsInternet =>
      'ಧ್ವನಿ ಹುಡುಕಾಟಕ್ಕೆ ಇಂಟರ್ನೆಟ್ ಅಗತ್ಯವಿದೆ.';

  @override
  String get voiceSearchServiceBusy =>
      'ಧ್ವನಿ ಸೇವೆ ಕಾರ್ಯನಿರತವಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'ಮೈಕ್ರೊಫೋನ್ ಅನುಮತಿ ಶಾಶ್ವತವಾಗಿ ನಿರಾಕರಿಸಲಾಗಿದೆ.';

  @override
  String get microphonePermissionDenied => 'ಮೈಕ್ರೊಫೋನ್ ಅನುಮತಿ ನಿರಾಕರಿಸಲಾಗಿದೆ.';

  @override
  String get speechRecognitionUnavailable =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಮಾತು ಗುರುತಿಸುವಿಕೆ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get openIosRoutePicker => 'iOS ಮಾರ್ಗ ಆಯ್ಕೆದಾರವನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get airPlayRoutePickerUnavailable =>
      'ಈ ಸಾಧನದಲ್ಲಿ AirPlay ಮಾರ್ಗ ಆಯ್ಕೆದಾರ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get videos => 'ವಿಡಿಯೋಗಳು';

  @override
  String get programs => 'ಪ್ರೋಗ್ರಾಂಗಳು';

  @override
  String get songs => 'ಹಾಡುಗಳು';

  @override
  String get photoAlbums => 'ಫೋಟೋ ಆಲ್ಬಮ್‌ಗಳು';

  @override
  String get photos => 'ಫೋಟೋಗಳು';

  @override
  String get people => 'ಜನರು';

  @override
  String get recentlyReleasedEpisodes => 'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಸಂಚಿಕೆಗಳು';

  @override
  String get watchAgain => 'ಮತ್ತೆ ವೀಕ್ಷಿಸಿ';

  @override
  String get guestAppearances => 'ಅತಿಥಿ ಪಾತ್ರಗಳು';

  @override
  String get appearancesSeerr => 'ಪಾತ್ರಗಳು (Seerr)';

  @override
  String get crewContributionsSeerr => 'ಸಿಬ್ಬಂದಿ ಕೊಡುಗೆಗಳು (Seerr)';

  @override
  String get personWebsite => 'ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್';

  @override
  String get watchWithGroup => 'ಗುಂಪಿನೊಂದಿಗೆ ವೀಕ್ಷಿಸಿ';

  @override
  String get watchPartyGroupSubtitles => 'ಎಲ್ಲರಿಗೂ ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get watchPartyOwnSubtitles => 'ಪ್ರತಿಯೊಬ್ಬರ ಆಯ್ಕೆ';

  @override
  String get watchPartyLobby => 'ಲಾಬಿಯಲ್ಲಿ';

  @override
  String get watchPartyUpNextLabel => 'ಮುಂದಿನದು';

  @override
  String get watchPartyRoomSettings => 'ರೂಮ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get watchPartyCodeOrLink => 'ರೂಮ್ ಕೋಡ್ ಅಥವಾ ಆಹ್ವಾನ ಲಿಂಕ್';

  @override
  String get watchPartyCopyInvite => 'ಆಹ್ವಾನ ಲಿಂಕ್ ನಕಲಿಸಿ';

  @override
  String get watchPartyInviteCopied => 'ಆಹ್ವಾನ ಲಿಂಕ್ ನಕಲಿಸಲಾಗಿದೆ';

  @override
  String get watchPartyLetEveryoneVote =>
      'ಎಲ್ಲರೂ ಚಲನಚಿತ್ರಗಳಿಗೆ ಮತ ಹಾಕಲು ಅವಕಾಶ ನೀಡಿ';

  @override
  String get watchPartyVoteHelp =>
      'ಎಲ್ಲರೂ ಮತ ಹಾಕಲು ಚಲನಚಿತ್ರಗಳನ್ನು ಸೇರಿಸಿ, ನಂತರ ನಿಮಗಿಷ್ಟವಾದುದನ್ನು ಪ್ಲೇ ಮಾಡಿ. ಟಿವಿ ಸಂಚಿಕೆಗಳು ಎಂದಿನಂತೆ ನಿಮ್ಮ ಆಯ್ಕೆಯೇ.';

  @override
  String get watchPartyGuestVoteHelp =>
      'ನೀವು ನೋಡಬಯಸುವುದಕ್ಕೆ ಮತ ಹಾಕಿ. ಹೋಸ್ಟ್ ಒಂದನ್ನು ಪ್ಲೇ ಮಾಡುತ್ತಾರೆ.';

  @override
  String get watchPartySearchMovies => 'ಚಲನಚಿತ್ರಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get watchPartyNoSuggestions => 'ಮತ ಹಾಕಲು ಇನ್ನೂ ಯಾವುದೇ ಚಲನಚಿತ್ರಗಳಿಲ್ಲ.';

  @override
  String get watchPartySuggested => 'ವಾಚ್ ಪಾರ್ಟಿ ಮತದಾನಕ್ಕೆ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಮತಗಳು',
      one: '$count ಮತ',
      zero: '$count ಮತಗಳು',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'ವಾಚ್ ಪಾರ್ಟಿ';

  @override
  String get watchPartyUnavailable => 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ವಾಚ್ ಪಾರ್ಟಿ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get watchPartyRoomCode => 'ರೂಮ್ ಕೋಡ್';

  @override
  String get watchPartyStart => 'ವಾಚ್ ಪಾರ್ಟಿ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get watchPartyPickTitle =>
      'ಎಲ್ಲರೂ ಏನನ್ನು ನೋಡಬೇಕೆಂದು ನಿರ್ಧರಿಸಲು, ಒಂದು ಶೀರ್ಷಿಕೆ ತೆರೆದು ‘ಗುಂಪಿನೊಂದಿಗೆ ನೋಡಿ’ ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get watchPartyWaitingForHost =>
      'ಹೋಸ್ಟ್ ಏನಾದರೂ ಆಯ್ಕೆಮಾಡುವುದಕ್ಕಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ.';

  @override
  String get watchPartyShareCode =>
      'ಇತರರು ತಮ್ಮ ವಾಚ್ ಪಾರ್ಟಿ ಪರದೆಯಿಂದ ಈ ಕೋಡ್ ಬಳಸಿ ಸೇರಿಕೊಳ್ಳಬಹುದು.';

  @override
  String get watchPartyReconnecting => 'ಮರುಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get watchPartyOffline => 'ಆಫ್‌ಲೈನ್';

  @override
  String get watchPartyStartForEveryone => 'ಎಲ್ಲರಿಗೂ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String watchPartyResumeAt(String time) {
    return '$time ನಿಂದ ಪುನರಾರಂಭಿಸಿ';
  }

  @override
  String get watchPartyStartFromBeginning => 'ಆರಂಭದಿಂದ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String watchPartyResumeWhere(String name) {
    return '$name ನಿಲ್ಲಿಸಿದ ಸ್ಥಳದಿಂದ, ಇಲ್ಲಿರುವವರು ತಲುಪಿದ ಅತ್ಯಂತ ಆರಂಭಿಕ ಹಂತ.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'ಇಲ್ಲಿರುವ ಸದಸ್ಯರು ತಲುಪಿದ ಅತ್ಯಂತ ಆರಂಭಿಕ ಹಂತ.';

  @override
  String get watchPartyResumeYours =>
      'ನೀವು ನಿಲ್ಲಿಸಿದ ಸ್ಥಳದಿಂದಲೇ. ಎಲ್ಲರೂ ಅಲ್ಲಿಂದಲೇ ಪ್ರಾರಂಭಿಸುತ್ತಾರೆ.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಜನರು ಇದನ್ನು ಇನ್ನೂ ಪ್ರಾರಂಭಿಸಿಲ್ಲ.',
      one: '1 ವ್ಯಕ್ತಿ ಇದನ್ನು ಇನ್ನೂ ಪ್ರಾರಂಭಿಸಿಲ್ಲ.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'ಲಾಬಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get watchPartyGuestsCanPause => 'ಅತಿಥಿಗಳು ಪ್ಲೇ ಮತ್ತು ವಿರಾಮಗೊಳಿಸಬಹುದು';

  @override
  String get watchPartyEnd => 'ಎಲ್ಲರಿಗೂ ಕೊನೆಗೊಳಿಸಿ';

  @override
  String get watchPartyEnded => 'ವಾಚ್ ಪಾರ್ಟಿ ಮುಕ್ತಾಯಗೊಂಡಿದೆ.';

  @override
  String get watchPartyStaged => 'ವಾಚ್ ಪಾರ್ಟಿಗಾಗಿ ಆಯ್ಕೆಮಾಡಲಾಗಿದೆ';

  @override
  String watchPartyUpNext(String title) {
    return 'ಮುಂದಿನದು: $title';
  }

  @override
  String get watchParties => 'SyncPlay ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get watchPartyStartWith => 'ಇದರೊಂದಿಗೆ ಪಾರ್ಟಿಗಳನ್ನು ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'ಚಾಟ್, ಪ್ರತಿಕ್ರಿಯೆಗಳು ಮತ್ತು ಮತದಾನ. Moonbase ನಲ್ಲಿ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತದೆ.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin ನ ಸ್ವಂತ ವೈಶಿಷ್ಟ್ಯ. ಇತರ Jellyfin ಆ್ಯಪ್‌ಗಳಲ್ಲಿರುವ ಸ್ನೇಹಿತರೂ ಸೇರಬಹುದು.';

  @override
  String get watchPartyServiceNote =>
      'ನೀವು ಎರಡೂ ರೀತಿಯ ರೂಮ್‌ಗಳಿಗೆ ಸೇರಬಹುದು. ನೀವು ಪ್ರಾರಂಭಿಸುವುದನ್ನು ಮಾತ್ರ ಇದು ಆಯ್ಕೆಮಾಡುತ್ತದೆ.';

  @override
  String get watchPartyDuringParty => 'ಪಾರ್ಟಿಯ ಸಮಯದಲ್ಲಿ';

  @override
  String get watchPartyChatOverlay => 'ವೀಡಿಯೋ ಮೇಲೆ ಚಾಟ್ ತೋರಿಸಿ';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'ಹೊಸ ಸಂದೇಶಗಳು ಕೆಲವು ಸೆಕೆಂಡುಗಳ ಕಾಲ ಕಾಣಿಸುತ್ತವೆ';

  @override
  String get watchPartyAlerts => 'ಪಾರ್ಟಿ ಸೂಚನೆಗಳು';

  @override
  String get watchPartyAlertsSubtitle =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಯಾರಾದರೂ ಪಾರ್ಟಿ ಪ್ರಾರಂಭಿಸಿದಾಗ ನನಗೆ ತಿಳಿಸಿ';

  @override
  String get watchPartyJoinWithCode => 'ಕೋಡ್ ಮೂಲಕ ಸೇರಿಕೊಳ್ಳಿ';

  @override
  String get watchPartyOnThisServer => 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ';

  @override
  String watchPartyCountOnServer(int count) {
    return 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'ಸೇರಲು ನಿಮಗೆ ಆ ಐಟಂಗೆ ಪ್ರವೇಶವಿರಬೇಕು. ಕೊನೆಯ ವ್ಯಕ್ತಿ ಹೊರಟಾಗ ರೂಮ್ ಮುಚ್ಚುತ್ತದೆ.';

  @override
  String get watchPartyRoomsEmpty =>
      'ನೀವು ವೀಕ್ಷಿಸಬಹುದಾದ ಪಾರ್ಟಿಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ. ಯಾರಿಂದಲಾದರೂ ಕೋಡ್ ಸಿಕ್ಕಿದೆಯೇ? ಕೋಡ್ ಮೂಲಕ ಸೇರಿ ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get watchPartyPasteHint =>
      'ಇಲ್ಲಿ ಆಹ್ವಾನ ಲಿಂಕ್ ಪೇಸ್ಟ್ ಮಾಡಿದರೂ ಕೆಲಸ ಮಾಡುತ್ತದೆ. ಫೋನ್‌ನಲ್ಲಿ, ಆ ಲಿಂಕ್ ನೇರವಾಗಿ Moonfin ಪಾರ್ಟಿಯನ್ನು ತೆರೆಯುತ್ತದೆ.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ನೋಡುತ್ತಿದ್ದಾರೆ',
      one: '$count ನೋಡುತ್ತಿದ್ದಾರೆ',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name ಅವರ ಪಾರ್ಟಿ';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'ಎಲ್ಲರ ನಿಯಂತ್ರಣ';

  @override
  String get watchPartyVotingNow => 'ಏನು ನೋಡಬೇಕೆಂದು ಮತದಾನ ನಡೆಯುತ್ತಿದೆ';

  @override
  String get watchPartyNeedsMoonbase =>
      'ವಾಚ್ ಪಾರ್ಟಿಗಳಿಗಾಗಿ ಈ ಸರ್ವರ್‌ನಲ್ಲಿ Moonbase ಅಗತ್ಯವಿದೆ';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Moonbase ಪ್ಲಗಿನ್ ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಲು ಸರ್ವರ್ ನಿರ್ವಹಿಸುವವರನ್ನು ಕೇಳಿ. Jellyfin ನಲ್ಲಿ ಅದು ಇಲ್ಲದೆಯೂ SyncPlay ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get watchPartyWrongPin => 'ಆ PIN ಸರಿಯಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get watchPartyTooManyTries =>
      'ತುಂಬಾ ಪ್ರಯತ್ನಗಳಾಗಿವೆ. ಒಂದು ನಿಮಿಷ ಕಾಯಿರಿ.';

  @override
  String get watchPartyFull => 'ಈ ಪಾರ್ಟಿ ಭರ್ತಿಯಾಗಿದೆ.';

  @override
  String get watchPartyNoSuchCode => 'ಆ ಕೋಡ್ ಹೊಂದಿರುವ ಯಾವುದೇ ರೂಮ್ ಇಲ್ಲ.';

  @override
  String get watchPartyNoAccess =>
      'ಅವರು ನೋಡುತ್ತಿರುವುದನ್ನು ವೀಕ್ಷಿಸಲು ನಿಮಗೆ ಅನುಮತಿಯಿಲ್ಲ.';

  @override
  String get watchPartyRemoved =>
      'ಹೋಸ್ಟ್ ನಿಮ್ಮನ್ನು ಪಾರ್ಟಿಯಿಂದ ತೆಗೆದುಹಾಕಿದ್ದಾರೆ.';

  @override
  String get watchPartyYours => 'ನಿಮ್ಮ ವಾಚ್ ಪಾರ್ಟಿ';

  @override
  String get watchPartyInviteHint =>
      'ಇದನ್ನು ಯಾವುದೇ ಚಾಟ್‌ನಲ್ಲಿ ಪೇಸ್ಟ್ ಮಾಡಿ. ಇದು ಈ ಸರ್ವರ್‌ನಲ್ಲಿ \'Moonfin ನಲ್ಲಿ ತೆರೆಯಿರಿ\' ಬಟನ್ ಇರುವ ಪುಟವನ್ನು ತೆರೆಯುತ್ತದೆ.';

  @override
  String get watchPartySendInvite => 'ಆಹ್ವಾನವನ್ನು ಕಳುಹಿಸಿ';

  @override
  String get watchPartyScanInvite =>
      'ಆಹ್ವಾನ ಲಿಂಕ್ ಪಡೆಯಲು ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ, ನಂತರ ಅಲ್ಲಿಂದ ಕಳುಹಿಸಿ. ಅಥವಾ ಕೋಡ್ ಅನ್ನು ಮಾತ್ರ ಹಂಚಿಕೊಳ್ಳಿ.';

  @override
  String get watchPartyStartsTogether =>
      'ಪ್ಲೇ ಎಲ್ಲರ ಪ್ಲೇಯರ್‌ಗಾಗಿ ಗರಿಷ್ಠ 10 ಸೆಕೆಂಡುಗಳವರೆಗೆ ಕಾಯುತ್ತದೆ, ನಂತರ 3, 2, 1 ಎಂದು ಎಣಿಸುತ್ತದೆ.';

  @override
  String get watchPartyStatusInSync => 'ಸಿಂಕ್ ಆಗಿದೆ';

  @override
  String get watchPartyStatusCatchingUp => 'ಸರಿಸಮವಾಗುತ್ತಿದೆ';

  @override
  String get watchPartyStatusBuffering => 'ಬಫರ್ ಆಗುತ್ತಿದೆ';

  @override
  String get watchPartyStatusNotWatching => 'ನೋಡುತ್ತಿಲ್ಲ';

  @override
  String get watchPartyStatusReady => 'ಸಿದ್ಧ';

  @override
  String get watchPartyStatusJoining => 'ಸೇರಿಕೊಳ್ಳುತ್ತಿದ್ದಾರೆ';

  @override
  String get watchPartyHost => 'ಹೋಸ್ಟ್';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name ಅವರ ಪ್ಲೇಯರ್‌ಗಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪ್ಲೇಯರ್‌ಗಳಿಗಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ',
      one: '$count ಪ್ಲೇಯರ್‌ಗಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ',
      zero: '$count ಪ್ಲೇಯರ್‌ಗಳಿಗಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return '$seconds ಸೆಕೆಂಡುಗಳಲ್ಲಿ ಹಾಗೆಯೇ ಪ್ರಾರಂಭವಾಗುತ್ತಿದೆ';
  }

  @override
  String get watchPartyStartingTogether => 'ಒಟ್ಟಾಗಿ ಪ್ರಾರಂಭವಾಗುತ್ತಿದೆ';

  @override
  String watchPartyToastPaused(String name) {
    return '$name ವಿರಾಮಗೊಳಿಸಿದ್ದಾರೆ';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name ಪುನರಾರಂಭಿಸಿದ್ದಾರೆ';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name $time ಗೆ ಸ್ಕಿಪ್ ಮಾಡಿದ್ದಾರೆ';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name ಸೇರಿದ್ದಾರೆ';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name ನಿರ್ಗಮಿಸಿದ್ದಾರೆ';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name ಅವರು $title ಗೆ ಬದಲಾಯಿಸಿದ್ದಾರೆ';
  }

  @override
  String get watchPartyToastYouAreHost => 'ಈಗ ನೀವೇ ಹೋಸ್ಟ್';

  @override
  String watchPartyToastNewHost(String name) {
    return 'ಈಗ $name ಹೋಸ್ಟ್ ಆಗಿದ್ದಾರೆ';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'ಈಗ ಎಲ್ಲರೂ ಪ್ಲೇಬ್ಯಾಕ್ ನಿಯಂತ್ರಿಸಬಹುದು';

  @override
  String get watchPartyToastHostControls =>
      'ಈಗ ಹೋಸ್ಟ್ ಮಾತ್ರ ಪ್ಲೇಬ್ಯಾಕ್ ನಿಯಂತ್ರಿಸುತ್ತಾರೆ';

  @override
  String get watchPartyOnlyHostControls =>
      'ಹೋಸ್ಟ್ ಮಾತ್ರ ಪ್ಲೇಬ್ಯಾಕ್ ನಿಯಂತ್ರಿಸಬಹುದು.';

  @override
  String get watchPartyToastReconnecting => 'ಪಾರ್ಟಿಗೆ ಮರುಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get watchPartyToastReconnected => 'ಮತ್ತೆ ಪಾರ್ಟಿಗೆ ಸೇರಿದ್ದೀರಿ';

  @override
  String watchPartyToastEnded(String name) {
    return '$name ಪಾರ್ಟಿಯನ್ನು ಮುಕ್ತಾಯಗೊಳಿಸಿದರು';
  }

  @override
  String get watchPartyChat => 'ಚಾಟ್';

  @override
  String get watchPartySendToParty => 'ಪಾರ್ಟಿಗೆ ಕಳುಹಿಸಿ';

  @override
  String get watchPartyBackToClose => 'ಮುಚ್ಚಲು ಹಿಂದೆ ಒತ್ತಿ';

  @override
  String get watchPartyType => 'ಟೈಪ್ ಮಾಡಿ';

  @override
  String get watchPartyReplyHaha => 'ಹಹಾ';

  @override
  String get watchPartyReplyNoWay => 'ಸಾಧ್ಯವೇ ಇಲ್ಲ';

  @override
  String get watchPartyReplyPausePlease => 'ದಯವಿಟ್ಟು ವಿರಾಮಗೊಳಿಸಿ';

  @override
  String get watchPartyReplyBrb => 'ಈಗಲೇ ಬರುತ್ತೇನೆ';

  @override
  String get watchPartyReplyAgain => 'ಮತ್ತೊಮ್ಮೆ!';

  @override
  String get watchPartyReactionLove => 'ಪ್ರೀತಿ';

  @override
  String get watchPartyReactionHaha => 'ಹಹಾ';

  @override
  String get watchPartyReactionWow => 'ವಾವ್';

  @override
  String get watchPartyReactionSad => 'ದುಃಖ';

  @override
  String get watchPartyReactionFire => 'ಬೆಂಕಿ';

  @override
  String get watchPartyReactionPopcorn => 'ಪಾಪ್‌ಕಾರ್ನ್';

  @override
  String get watchPartyMakeHost => 'ಹೋಸ್ಟ್ ಮಾಡಿ';

  @override
  String get watchPartyEveryoneControls => 'ಎಲ್ಲರೂ ಪ್ಲೇಬ್ಯಾಕ್ ನಿಯಂತ್ರಿಸಬಹುದು';

  @override
  String get watchPartyEveryoneControlsHint =>
      'ಯಾರು ಬೇಕಾದರೂ ಪ್ಲೇ, ವಿರಾಮ ಮತ್ತು ಸ್ಕಿಪ್ ಮಾಡಬಹುದು';

  @override
  String get watchPartyRoomPin => 'ರೂಮ್ PIN';

  @override
  String get watchPartyRoomPinHint => 'ಯಾರಾದರೂ ಸೇರುವ ಮೊದಲು PIN ಕೇಳಿ';

  @override
  String get watchPartyPinDigits => '4 ರಿಂದ 8 ಅಂಕಿಗಳು';

  @override
  String get watchPartyLeave => 'ಹೊರಬನ್ನಿ';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'ನಿರ್ಗಮಿಸಿ · $name ಹೋಸ್ಟ್ ಮಾಡುತ್ತಾರೆ';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name ವಾಚ್ ಪಾರ್ಟಿಯನ್ನು ಪ್ರಾರಂಭಿಸಿದ್ದಾರೆ';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · ಲಾಬಿಯಲ್ಲಿ $count',
      one: '$title · ಲಾಬಿಯಲ್ಲಿ $count',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'ಮುಖಪುಟದ ವಾಚ್ ಪಾರ್ಟಿಗಳಲ್ಲಿ ಇದು ಮೊದಲನೆಯದಾಗಿದೆ';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'ಈ ಆಹ್ವಾನವು ನೀವು ಇನ್ನೂ ಸೇರಿಸದ $address ಸರ್ವರ್‌ಗೆ ಸಂಬಂಧಿಸಿದೆ. ಪಾರ್ಟಿಗೆ ಸೇರಲು ಅದನ್ನು ಸೇರಿಸಿ ಮತ್ತು ಸೈನ್ ಇನ್ ಮಾಡಿ.';
  }

  @override
  String get disk => 'ಡಿಸ್ಕ್';

  @override
  String get openInBrowser => 'ಬ್ರೌಸರ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get achievementBadges => 'ಸಾಧನೆ ಬ್ಯಾಡ್ಜ್‌ಗಳು';

  @override
  String get achievementBadgesSubtitle =>
      'ನೀವು ನೋಡುವ ವಿಷಯಗಳಿಂದ ಗಳಿಸುವ ಬ್ಯಾಡ್ಜ್‌ಗಳು, ಶ್ರೇಣಿಗಳು ಮತ್ತು ಕ್ವೆಸ್ಟ್‌ಗಳು';

  @override
  String get achievementsBadges => 'ಬ್ಯಾಡ್ಜ್‌ಗಳು';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total ರಲ್ಲಿ $unlocked ಬ್ಯಾಡ್ಜ್‌ಗಳು';
  }

  @override
  String get achievementsUnlockToasts => 'ಅನ್‌ಲಾಕ್ ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'ನೀವು ಬ್ಯಾಡ್ಜ್ ಅನ್‌ಲಾಕ್ ಮಾಡಿದಾಗ ಅಧಿಸೂಚನೆ ತೋರಿಸಿ';

  @override
  String get achievementsUnlockedNotification => 'ಸಾಧನೆ ಅನ್‌ಲಾಕ್ ಆಗಿದೆ';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಾಧನೆಗಳು ಅನ್‌ಲಾಕ್ ಆಗಿವೆ',
      one: '$count ಸಾಧನೆ ಅನ್‌ಲಾಕ್ ಆಗಿದೆ',
      zero: '$count ಸಾಧನೆಗಳು ಅನ್‌ಲಾಕ್ ಆಗಿವೆ',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count ಇನ್ನಷ್ಟು';
  }

  @override
  String get achievementsQuests => 'ಕ್ವೆಸ್ಟ್‌ಗಳು';

  @override
  String achievementsQuestCount(int count) {
    return '$count ಪೂರ್ಣಗೊಂಡಿವೆ';
  }

  @override
  String get achievementsLeaderboard => 'ಲೀಡರ್‌ಬೋರ್ಡ್';

  @override
  String get achievementsLeaderboardSubtitle =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿರುವ ಇತರ ಬಳಕೆದಾರರೊಂದಿಗೆ ನಿಮ್ಮ ಹೋಲಿಕೆ';

  @override
  String get achievementsRecap => 'ಸಾರಾಂಶ';

  @override
  String get achievementsRecapSubtitle => 'ನೀವು ಇತ್ತೀಚೆಗೆ ನೋಡಿದವು';

  @override
  String get achievementsLibraryCompletion => 'ಲೈಬ್ರರಿ ಪೂರ್ಣಗೊಳಿಸುವಿಕೆ';

  @override
  String achievementsLibraryCount(int count) {
    return '$count ಲೈಬ್ರರಿಗಳು';
  }

  @override
  String achievementsScore(int score) {
    return '$score ಪಾಯಿಂಟ್‌ಗಳು';
  }

  @override
  String get achievementsScoreLabel => 'ಸ್ಕೋರ್';

  @override
  String get achievementsTopRank => 'ಅತ್ಯುನ್ನತ ಶ್ರೇಣಿ ತಲುಪಲಾಗಿದೆ';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier ತಲುಪಲು $points ಅಂಕಗಳು';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days ದಿನಗಳ ಸ್ಟ್ರೀಕ್';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'ಅತ್ಯುತ್ತಮ: $days ದಿನಗಳು';
  }

  @override
  String get achievementsShowcase => 'ಶೋಕೇಸ್';

  @override
  String get achievementsUnlocked => 'ಅನ್‌ಲಾಕ್ ಆದವು';

  @override
  String get achievementsLocked => 'ಲಾಕ್ ಆದವು';

  @override
  String get achievementsNothingHere => 'ಇಲ್ಲಿ ಇನ್ನೂ ಏನೂ ಇಲ್ಲ.';

  @override
  String get achievementsHiddenBadge => 'ಗುಪ್ತ ಸಾಧನೆ';

  @override
  String achievementsUnlockedOn(String date) {
    return '$date ರಂದು ಅನ್‌ಲಾಕ್ ಆಗಿದೆ';
  }

  @override
  String achievementsPoints(int points) {
    return '$points ಅಂಕಗಳು';
  }

  @override
  String get achievementsDailyQuests => 'ಪ್ರತಿದಿನ';

  @override
  String get achievementsWeeklyQuests => 'ಸಾಪ್ತಾಹಿಕ';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'ದೈನಂದಿನ ಕ್ವೆಸ್ಟ್‌ಗಳನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get achievementsRerollWeekly => 'ಸಾಪ್ತಾಹಿಕ ಕ್ವೆಸ್ಟ್‌ಗಳನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get achievementsRerollOffer =>
      'ಈ ಸೆಟ್ ಅನ್ನು ಬೇರೆ ಸೆಟ್‌ನೊಂದಿಗೆ ಬದಲಾಯಿಸಿ';

  @override
  String get achievementsRerollSpentDaily =>
      'ಇಂದು ಬಳಸಲಾಗಿದೆ, ಮಧ್ಯರಾತ್ರಿ UTC ಗೆ ಮರಳಿ ಲಭ್ಯವಿರುತ್ತದೆ';

  @override
  String get achievementsRerollSpentWeekly =>
      'ಈ ವಾರ ಬಳಸಲಾಗಿದೆ, ಸೋಮವಾರ UTC ಗೆ ಮರಳಿ ಲಭ್ಯವಿರುತ್ತದೆ';

  @override
  String get achievementsRerollConfirm => 'ಈ ಕ್ವೆಸ್ಟ್‌ಗಳನ್ನು ಬದಲಾಯಿಸುವುದೇ?';

  @override
  String get achievementsRerollConfirmBody =>
      'ನಿಮಗೆ ದಿನಕ್ಕೆ ಒಂದು ಮತ್ತು ವಾರಕ್ಕೆ ಒಂದು ರೀರೋಲ್ ಸಿಗುತ್ತದೆ, ಇದು ಅದನ್ನು ಬಳಸುತ್ತದೆ.';

  @override
  String get achievementsRerollFailed =>
      'ಆ ಕ್ವೆಸ್ಟ್‌ಗಳನ್ನು ರೀರೋಲ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get achievementsSuggested => 'ನೋಡಲು ಸೂಚಿಸಲಾದವು';

  @override
  String get achievementsNoSuggestions => 'ಈ ಬ್ಯಾಡ್ಜ್‌ಗೆ ಸೂಚಿಸಲು ಏನೂ ಇಲ್ಲ.';

  @override
  String get achievementsProgressLabel => 'ಪ್ರಗತಿ';

  @override
  String get achievementsLoadout => 'ಲೋಡ್‌ಔಟ್';

  @override
  String get achievementsLoadoutSubtitle =>
      'ಖರ್ಚು ಮಾಡಲು ಲಭ್ಯವಿರುವ ಸ್ಕೋರ್ ಮತ್ತು ನಿಮ್ಮ ಬಳಿಯಿರುವ ಬೂಸ್ಟ್‌ಗಳು';

  @override
  String get achievementsAppearance => 'ಗೋಚರತೆ';

  @override
  String get achievementsAppearanceSubtitle =>
      'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್‌ನಲ್ಲಿರುವ ಅವತಾರ್ ಮತ್ತು ಶೀರ್ಷಿಕೆ';

  @override
  String get achievementsAvatars => 'ಅವತಾರ್‌ಗಳು';

  @override
  String get achievementsTitles => 'ಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get achievementsEquipped => 'ಬಳಕೆಯಲ್ಲಿದೆ';

  @override
  String get achievementsOwned => 'ನಿಮ್ಮಲ್ಲಿದೆ';

  @override
  String achievementsEarnedAt(int score) {
    return '$score ಜೀವಮಾನದ ಸ್ಕೋರ್‌ನಲ್ಲಿ ಗಳಿಸಬಹುದು';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಬಳಸಲು ಯಾವುದೇ ಅವತಾರ್‌ಗಳು ಅಥವಾ ಶೀರ್ಷಿಕೆಗಳಿಲ್ಲ.';

  @override
  String get achievementsAppearanceFailed =>
      'ಪ್ರೊಫೈಲ್ ನೋಟವನ್ನು ಬದಲಾಯಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get achievementsPowerUps => 'ಪವರ್-ಅಪ್‌ಗಳು';

  @override
  String get achievementsStats => 'ಅಂಕಿಅಂಶಗಳು';

  @override
  String get achievementsStatsSubtitle =>
      'ನಿಮ್ಮ ದಾಖಲೆಗಳು ಮತ್ತು ಸರ್ವರ್ ಸ್ಥಿತಿಗತಿ';

  @override
  String get achievementsStatsWatched => 'ವೀಕ್ಷಿಸಲಾಗಿದೆ';

  @override
  String get achievementsStatsBests => 'ಅತ್ಯುತ್ತಮ ದಾಖಲೆಗಳು';

  @override
  String get achievementsStatsHabits => 'ಅಭ್ಯಾಸಗಳು';

  @override
  String get achievementsStatsVariety => 'ವೈವಿಧ್ಯ';

  @override
  String get achievementsStatsServer => 'ಈ ಸರ್ವರ್';

  @override
  String get achievementsStatsClock => 'ನೀವು ನೋಡುವ ಸಮಯ';

  @override
  String get achievementsStatItems => 'ವೀಕ್ಷಿಸಿದ ಐಟಂಗಳು';

  @override
  String get achievementsStatMovies => 'ನೋಡಿದ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get achievementsStatSeries => 'ಪೂರ್ಣಗೊಂಡ ಸರಣಿಗಳು';

  @override
  String get achievementsStatHours => 'ವೀಕ್ಷಿಸಿದ ಗಂಟೆಗಳು';

  @override
  String get achievementsStatDays => 'ನೋಡಿದ ದಿನಗಳು';

  @override
  String get achievementsStatRewatches => 'ಮರುವೀಕ್ಷಣೆಗಳು';

  @override
  String get achievementsStatBestWatchStreak => 'ಅತ್ಯುತ್ತಮ ವೀಕ್ಷಣಾ ಸ್ಟ್ರೀಕ್';

  @override
  String get achievementsStatBestLoginStreak => 'ಅತ್ಯುತ್ತಮ ಲಾಗಿನ್ ಸ್ಟ್ರೀಕ್';

  @override
  String get achievementsStatMostEpisodes =>
      'ಒಂದೇ ದಿನದಲ್ಲಿ ಅತಿ ಹೆಚ್ಚು ಸಂಚಿಕೆಗಳು';

  @override
  String get achievementsStatMostMovies =>
      'ಒಂದೇ ದಿನದಲ್ಲಿ ಅತಿ ಹೆಚ್ಚು ಚಲನಚಿತ್ರಗಳು';

  @override
  String get achievementsStatLongestItem => 'ಅತಿ ದೀರ್ಘವಾದ ಒಂದೇ ಐಟಂ';

  @override
  String get achievementsStatBestCombo => 'ಅತ್ಯುತ್ತಮ ಕಾಂಬೋ';

  @override
  String get achievementsStatLateNight => 'ತಡರಾತ್ರಿಯ ವೀಕ್ಷಣೆಗಳು';

  @override
  String get achievementsStatEarlyMorning => 'ಮುಂಜಾನೆಯ ಸೆಷನ್‌ಗಳು';

  @override
  String get achievementsStatWeekend => 'ವಾರಾಂತ್ಯದ ಸೆಷನ್‌ಗಳು';

  @override
  String get achievementsStatDaysSignedIn => 'ಸೈನ್ ಇನ್ ಆದ ದಿನಗಳು';

  @override
  String get achievementsStatLibraries => 'ಭೇಟಿ ನೀಡಿದ ಲೈಬ್ರರಿಗಳು';

  @override
  String get achievementsStatGenres => 'ವೀಕ್ಷಿಸಿದ ಪ್ರಕಾರಗಳು';

  @override
  String get achievementsStatDecades => 'ನೋಡಿದ ದಶಕಗಳು';

  @override
  String get achievementsStatCountries => 'ನೋಡಿದ ದೇಶಗಳು';

  @override
  String get achievementsStatLanguages => 'ವೀಕ್ಷಿಸಿದ ಭಾಷೆಗಳು';

  @override
  String get achievementsStatUsers => 'ಬಳಕೆದಾರರು';

  @override
  String get achievementsStatBadgesUnlocked => 'ಅನ್‌ಲಾಕ್ ಮಾಡಿದ ಬ್ಯಾಡ್ಜ್‌ಗಳು';

  @override
  String get achievementsStatScoreEarned => 'ಗಳಿಸಿದ ಸ್ಕೋರ್';

  @override
  String get achievementsStatCommonBadge => 'ಅತ್ಯಂತ ಸಾಮಾನ್ಯ ಬ್ಯಾಡ್ಜ್';

  @override
  String get achievementsActivity => 'ಚಟುವಟಿಕೆ';

  @override
  String get achievementsActivitySubtitle =>
      'ಸರ್ವರ್ ಇತ್ತೀಚೆಗೆ ಅನ್‌ಲಾಕ್ ಮಾಡಿರುವುದು';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user ಅವರು $badge ಅನ್‌ಲಾಕ್ ಮಾಡಿದ್ದಾರೆ';
  }

  @override
  String get achievementsShop => 'ಶಾಪ್';

  @override
  String get achievementsShopSubtitle => 'ಹೆಚ್ಚಿನ ಬೂಸ್ಟ್‌ಗಳಿಗಾಗಿ ಸ್ಕೋರ್ ಬಳಸಿ';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'ಸದ್ಯಕ್ಕೆ ಮಾರಾಟಕ್ಕೆ ಏನೂ ಇಲ್ಲ.';

  @override
  String get achievementsBuyConfirm => 'ಇದನ್ನು ಖರೀದಿಸುವುದೇ?';

  @override
  String get achievementsBuyConfirmBody =>
      'ಇದು ನೇರವಾಗಿ ನಿಮ್ಮ ಸ್ಕೋರ್ ಬ್ಯಾಂಕ್‌ನಿಂದ ಕಡಿತವಾಗುತ್ತದೆ.';

  @override
  String get achievementsBuyFailed => 'ಅದನ್ನು ಖರೀದಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get achievementsScoreBank => 'ಸ್ಕೋರ್ ಬ್ಯಾಂಕ್';

  @override
  String get achievementsBoost => 'XP ಬೂಸ್ಟ್';

  @override
  String get achievementsBoostBody =>
      'ಒಂದು ಗಂಟೆ ಸ್ಕೋರ್ ದ್ವಿಗುಣಗೊಳಿಸುತ್ತದೆ. ಮತ್ತೆ ಬಳಸಿದರೆ ಸಮಯ ಮರುಪ್ರಾರಂಭವಾಗುತ್ತದೆ.';

  @override
  String get achievementsDoubleCredit => 'ಡಬಲ್ ಕ್ರೆಡಿಟ್';

  @override
  String get achievementsDoubleCreditBody =>
      'ನೀವು ಮುಂದೆ ಪೂರ್ಣಗೊಳಿಸುವುದು ಬ್ಯಾಡ್ಜ್‌ಗಳಿಗೆ ಎರಡು ಬಾರಿ ಎಣಿಕೆಯಾಗುತ್ತದೆ.';

  @override
  String get achievementsStreakFreeze => 'ಸ್ಟ್ರೀಕ್ ಫ್ರೀಜ್';

  @override
  String get achievementsStreakFreezeBody =>
      'ತಪ್ಪಿದ ಒಂದು ದಿನವನ್ನು ಸರಿದೂಗಿಸುತ್ತದೆ. ಒಮ್ಮೆಗೆ ಒಂದನ್ನು ಮಾತ್ರ ಉಳಿಸಿಕೊಳ್ಳಬಹುದು.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ನಿಮ್ಮಲ್ಲಿವೆ',
      one: '1 ನಿಮ್ಮಲ್ಲಿದೆ',
      zero: 'ಯಾವುದೂ ಇಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'ಈಗ ಚಾಲನೆಯಲ್ಲಿದೆ';

  @override
  String get achievementsUsePowerUp => 'ಈ ಪವರ್-ಅಪ್ ಬಳಸುವುದೇ?';

  @override
  String get achievementsUsePowerUpBody =>
      'ನೀವು ದೃಢೀಕರಿಸಿದ ತಕ್ಷಣ ಇದು ಖರ್ಚಾಗುತ್ತದೆ.';

  @override
  String get achievementsPowerUpFailed => 'ಆ ಪವರ್-ಅಪ್ ಬಳಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get achievementsHours => 'ಗಂಟೆಗಳು';

  @override
  String get achievementsStreak => 'ಸ್ಟ್ರೀಕ್';

  @override
  String get achievementsPeriodWeek => 'ವಾರ';

  @override
  String get achievementsPeriodMonth => 'ತಿಂಗಳು';

  @override
  String get achievementsPeriodYear => 'ವರ್ಷ';

  @override
  String achievementsDaysWatched(int count) {
    return '$count ದಿನಗಳು ನೋಡಲಾಗಿದೆ';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count ಬ್ಯಾಡ್ಜ್‌ಗಳನ್ನು ಗಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get achievementsTopDirectors => 'ಅಗ್ರ ನಿರ್ದೇಶಕರು';

  @override
  String get achievementsTopActors => 'ಅಗ್ರ ನಟರು';

  @override
  String get achievementsLoadFailed =>
      'ನಿಮ್ಮ ಸಾಧನೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get friends => 'ಸ್ನೇಹಿತರು';

  @override
  String get friendsSubtitle =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಯಾರು ಆನ್‌ಲೈನ್‌ನಲ್ಲಿದ್ದಾರೆ ಎಂದು ನೋಡಿ ಮತ್ತು ಜನರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ';

  @override
  String get friendsShowButton => 'ಸ್ನೇಹಿತರ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges ಪ್ಲಗಿನ್‌ನಿಂದ ಸ್ನೇಹಿತರು ಮತ್ತು ಚಾಟ್';

  @override
  String get friendsMessages => 'ಸಂದೇಶಗಳು';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಓದದ ಸಂದೇಶಗಳು',
      one: '1 ಓದದ ಸಂದೇಶ',
      zero: 'ಓದದ ಸಂದೇಶಗಳಿಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'ಸ್ನೇಹಿತರ ವಿನಂತಿಗಳು';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ನಿಮಗಾಗಿ ಕಾಯುತ್ತಿವೆ',
      one: '1 ನಿಮಗಾಗಿ ಕಾಯುತ್ತಿದೆ',
      zero: 'ಯಾವುದೂ ಬಾಕಿಯಿಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'ಸ್ನೇಹಿತರನ್ನು ಸೇರಿಸಿ';

  @override
  String get friendsAddSubtitle => 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಜನರನ್ನು ಹುಡುಕಿ';

  @override
  String get friendsPrivacy => 'ಗೌಪ್ಯತೆ';

  @override
  String get friendsPrivacySubtitle => 'ನಿಮ್ಮ ಸ್ನೇಹಿತರು ಏನನ್ನು ನೋಡಬಹುದು';

  @override
  String get friendsOnline => 'ಆನ್‌ಲೈನ್';

  @override
  String get friendsOffline => 'ಆಫ್‌ಲೈನ್';

  @override
  String get friendsNone =>
      'ಇನ್ನೂ ಯಾವುದೇ ಸ್ನೇಹಿತರಿಲ್ಲ. ಅವರನ್ನು ಇಲ್ಲಿ ನೋಡಲು ಈ ಸರ್ವರ್‌ನಿಂದ ಜನರನ್ನು ಸೇರಿಸಿ.';

  @override
  String friendsWatching(String title) {
    return '$title ನೋಡುತ್ತಿದ್ದಾರೆ';
  }

  @override
  String friendsLastWatched(String title) {
    return 'ಕೊನೆಯದಾಗಿ ನೋಡಿದ್ದು $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'ಕೊನೆಯದಾಗಿ ಕಂಡದ್ದು $time';
  }

  @override
  String get friendsLoadFailed =>
      'ಇದನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕವನ್ನು ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get friendsActionFailed =>
      'ಅದು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get friendsIncoming => 'ನಿಮಗಾಗಿ ಕಾಯುತ್ತಿವೆ';

  @override
  String get friendsOutgoing => 'ನೀವು ಕಳುಹಿಸಿದವು';

  @override
  String get friendsNoRequests => 'ಯಾವುದೇ ಸ್ನೇಹಿತರ ವಿನಂತಿಗಳಿಲ್ಲ.';

  @override
  String get friendsAccept => 'ಸ್ವೀಕರಿಸಿ';

  @override
  String get friendsDecline => 'ನಿರಾಕರಿಸು';

  @override
  String get friendsCancelRequest => 'ವಿನಂತಿಯನ್ನು ರದ್ದುಗೊಳಿಸಿ';

  @override
  String friendsRequestFrom(String name) {
    return '$name ಸ್ನೇಹಿತರಾಗಲು ಬಯಸುತ್ತಾರೆ';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return '$name ಅವರಿಗೆ ಕಳುಹಿಸಿದ ವಿನಂತಿಯನ್ನು ಹಿಂಪಡೆಯಬೇಕೇ?';
  }

  @override
  String get friendsSearchHint => 'ಜನರನ್ನು ಹುಡುಕಿ';

  @override
  String get friendsNoMatches => 'ಆ ಹೆಸರಿಗೆ ಹೊಂದಿಕೆಯಾಗುವವರು ಯಾರೂ ಇಲ್ಲ.';

  @override
  String friendsRequestSent(String name) {
    return '$name ಅವರಿಗೆ ವಿನಂತಿ ಕಳುಹಿಸಲಾಗಿದೆ';
  }

  @override
  String get friendsSendRequest => 'ಸ್ನೇಹಿತರಾಗಿ ಸೇರಿಸಿ';

  @override
  String get friendsSendMessage => 'ಸಂದೇಶ ಕಳುಹಿಸಿ';

  @override
  String friendsOpenItem(String title) {
    return '$title ತೆರೆಯಿರಿ';
  }

  @override
  String get friendsRemove => 'ಸ್ನೇಹಿತರನ್ನು ತೆಗೆದುಹಾಕಿ';

  @override
  String friendsRemoveBody(String name) {
    return '$name ಅವರನ್ನು ನಿಮ್ಮ ಸ್ನೇಹಿತರಿಂದ ತೆಗೆದುಹಾಕಬೇಕೆ? ನೀವು ನಂತರ ಮತ್ತೆ ಸೇರಿಸಬಹುದು.';
  }

  @override
  String get friendsBlock => 'ನಿರ್ಬಂಧಿಸಿ';

  @override
  String get friendsUnblock => 'ಅನ್‌ಬ್ಲಾಕ್ ಮಾಡಿ';

  @override
  String friendsBlockBody(String name) {
    return '$name ಅವರನ್ನು ನಿರ್ಬಂಧಿಸುವುದೇ? ನಿಮ್ಮಿಬ್ಬರಿಗೂ ಪರಸ್ಪರ ನೇರವಾಗಿ ಸಂದೇಶ ಕಳುಹಿಸಲು ಸಾಧ್ಯವಾಗುವುದಿಲ್ಲ. ನೀವು ಹಂಚಿಕೊಂಡಿರುವ ಗುಂಪು ಚಾಟ್‌ಗಳು ತೆರೆದಿರುತ್ತವೆ.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name ಅವರನ್ನು ಅನ್‌ಬ್ಲಾಕ್ ಮಾಡಬೇಕೇ?';
  }

  @override
  String get friendsBlocked => 'ನಿರ್ಬಂಧಿತ ಬಳಕೆದಾರರು';

  @override
  String friendsProfileHidden(String name) {
    return '$name ತಮ್ಮ ಪ್ರೊಫೈಲ್ ಅನ್ನು ಖಾಸಗಿಯಾಗಿ ಇರಿಸಿದ್ದಾರೆ.';
  }

  @override
  String get friendsAppearOffline => 'ಆಫ್‌ಲೈನ್ ಆಗಿ ಕಾಣಿಸಿ';

  @override
  String get friendsAppearOfflineSubtitle =>
      'ಸ್ನೇಹಿತರಿಗೆ ನೀವು ಯಾವಾಗಲೂ ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಕಾಣಿಸುತ್ತೀರಿ';

  @override
  String get friendsHideNowPlaying => 'ನಾನು ನೋಡುತ್ತಿರುವುದನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'ನೀವು ಆನ್‌ಲೈನ್‌ನಲ್ಲಿರುವುದು ಸ್ನೇಹಿತರಿಗೆ ಕಾಣಿಸುತ್ತದೆ, ಆದರೆ ಏನು ಪ್ಲೇ ಆಗುತ್ತಿದೆ ಎಂಬುದು ಕಾಣುವುದಿಲ್ಲ';

  @override
  String get friendsHideLastWatched => 'ನಾನು ಕೊನೆಯದಾಗಿ ನೋಡಿದ್ದನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'ನೀವು ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿರುವಾಗ ಕೊನೆಯದಾಗಿ ಏನು ನೋಡಿದಿರಿ ಎಂದು ಸ್ನೇಹಿತರಿಗೆ ಕಾಣುವುದಿಲ್ಲ';

  @override
  String get friendsMessageNotifications => 'ಸಂದೇಶ ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'ಸ್ನೇಹಿತರು ನಿಮಗೆ ಸಂದೇಶ ಕಳುಹಿಸಿದಾಗ ಬ್ಯಾನರ್ ತೋರಿಸಿ';

  @override
  String get friendsMuteDuringPlayback => 'ಪ್ಲೇಬ್ಯಾಕ್ ಸಮಯದಲ್ಲಿ ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'ವೀಡಿಯೊ ಅಥವಾ ಗೇಮ್ ಪ್ಲೇ ಆಗುತ್ತಿರುವಾಗ ಯಾವುದೇ ಸಂದೇಶ ಬ್ಯಾನರ್‌ಗಳು ಬರುವುದಿಲ್ಲ';

  @override
  String get friendsSaveFailed =>
      'ನಿಮ್ಮ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get chatNew => 'ಹೊಸ ಸಂದೇಶ';

  @override
  String get chatNewSubtitle => 'ಸ್ನೇಹಿತರೊಂದಿಗೆ ಚಾಟ್ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get chatNewGroup => 'ಹೊಸ ಗುಂಪು';

  @override
  String get chatNewGroupSubtitle =>
      'ಒಂದೇ ಬಾರಿಗೆ ಹಲವು ಸ್ನೇಹಿತರೊಂದಿಗೆ ಚಾಟ್ ಮಾಡಿ';

  @override
  String get chatNone => 'ಇನ್ನೂ ಯಾವುದೇ ಸಂದೇಶಗಳಿಲ್ಲ.';

  @override
  String get chatYou => 'ನೀವು';

  @override
  String chatYouSaid(String text) {
    return 'ನೀವು: $text';
  }

  @override
  String get chatPhoto => 'ಫೋಟೋ';

  @override
  String get chatEmoji => 'ಎಮೋಜಿ';

  @override
  String get chatEmojiSearch => 'ಎಮೋಜಿ ಹುಡುಕಿ';

  @override
  String get chatNoRecentEmoji => 'ಇತ್ತೀಚಿನ ಎಮೋಜಿಗಳಿಲ್ಲ';

  @override
  String get chatViewPhoto => 'ಫೋಟೋ ನೋಡಿ';

  @override
  String get chatHint => 'ಸಂದೇಶ ಬರೆಯಿರಿ';

  @override
  String get chatAttach => 'ಫೋಟೋ ಕಳುಹಿಸಿ';

  @override
  String get chatEdited => 'ಸಂಪಾದಿಸಲಾಗಿದೆ';

  @override
  String get chatSeen => 'ನೋಡಲಾಗಿದೆ';

  @override
  String get chatSent => 'ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String get chatEditing => 'ಸಂದೇಶವನ್ನು ಸಂಪಾದಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get chatMessageOptions => 'ಸಂದೇಶದ ಆಯ್ಕೆಗಳು';

  @override
  String get chatDeleteBody => 'ಎಲ್ಲರಿಗೂ ಈ ಸಂದೇಶವನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String get chatClear => 'ಸಂಭಾಷಣೆ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get chatClearBody =>
      'ಈ ಚಾಟ್‌ನಲ್ಲಿರುವ ಪ್ರತಿಯೊಬ್ಬರಿಗೂ ಎಲ್ಲಾ ಸಂದೇಶಗಳನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String get chatGroupInfo => 'ಗುಂಪಿನ ಮಾಹಿತಿ';

  @override
  String get chatGroupName => 'ಗುಂಪಿನ ಹೆಸರು';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸದಸ್ಯರು',
      one: '1 ಸದಸ್ಯ',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'ಮಾಲೀಕರು';

  @override
  String get chatAdmin => 'ನಿರ್ವಾಹಕ';

  @override
  String get chatMakeAdmin => 'ಅಡ್ಮಿನ್ ಮಾಡಿ';

  @override
  String get chatRemoveAdmin => 'ನಿರ್ವಾಹಕ ಹಕ್ಕು ತೆಗೆದುಹಾಕಿ';

  @override
  String get chatRemoveMember => 'ಗುಂಪಿನಿಂದ ತೆಗೆದುಹಾಕಿ';

  @override
  String get chatAddMember => 'ಜನರನ್ನು ಸೇರಿಸಿ';

  @override
  String get chatNobodyToAdd => 'ಸೇರಿಸಲು ಇನ್ಯಾರೂ ಉಳಿದಿಲ್ಲ.';

  @override
  String get chatLeave => 'ಗುಂಪನ್ನು ತೊರೆಯಿರಿ';

  @override
  String get chatLeaveBody =>
      'ಈ ಗುಂಪಿನಿಂದ ಹೊರಬರಬೇಕೆ? ಮತ್ತೆ ಸೇರಲು ಯಾರಾದರೂ ನಿಮ್ಮನ್ನು ಸೇರಿಸಬೇಕಾಗುತ್ತದೆ.';

  @override
  String get chatCreate => 'ಗುಂಪನ್ನು ರಚಿಸಿ';

  @override
  String get chatPickMembers => 'ಕನಿಷ್ಠ ಇಬ್ಬರು ಸ್ನೇಹಿತರನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String chatNewMessageFrom(String name) {
    return '$name ಅವರಿಂದ ಹೊಸ ಸಂದೇಶ';
  }

  @override
  String get chatImageTooLarge => 'ಆ ಚಿತ್ರವು 8 MB ಗಿಂತ ದೊಡ್ಡದಾಗಿದೆ.';

  @override
  String get chatImageUnsupported =>
      'PNG, JPEG, GIF ಮತ್ತು WebP ಚಿತ್ರಗಳನ್ನು ಮಾತ್ರ ಕಳುಹಿಸಬಹುದು.';

  @override
  String get embeddedBrowserNotAvailable =>
      'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ ಎಂಬೆಡೆಡ್ ಬ್ರೌಸರ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get adminRestartServerConfirmation =>
      'ಸರ್ವರ್ ಅನ್ನು ಮರುಪ್ರಾರಂಭಿಸಲು ನಿಮಗೆ ಖಚಿತವೇ?';

  @override
  String get adminShutdownServerConfirmation =>
      'ಸರ್ವರ್ ಅನ್ನು ಸ್ಥಗಿತಗೊಳಿಸಲು ನಿಮಗೆ ಖಚಿತವೇ? ನೀವು ಅದನ್ನು ಹಸ್ತಚಾಲಿತವಾಗಿ ಮರುಪ್ರಾರಂಭಿಸಬೇಕಾಗುತ್ತದೆ.';

  @override
  String get internal => 'ಆಂತರಿಕ';

  @override
  String get idle => 'ನಿಷ್ಕ್ರಿಯ';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'ಯಾವುದೇ ಬಳಕೆದಾರರು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminNoUsersMatchSearch =>
      'ನಿಮ್ಮ ಹುಡುಕಾಟಕ್ಕೆ ಯಾವುದೇ ಬಳಕೆದಾರರು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String get adminNoDevicesFound => 'ಯಾವುದೇ ಸಾಧನಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'ಪ್ರಸ್ತುತ ಫಿಲ್ಟರ್‌ಗಳಿಗೆ ಯಾವುದೇ ಸಾಧನಗಳು ಹೊಂದಿಕೆಯಾಗುವುದಿಲ್ಲ';

  @override
  String get remoteAccess => 'ರಿಮೋಟ್ ಪ್ರವೇಶ';

  @override
  String get localOnly => 'ಸ್ಥಳೀಯ ಮಾತ್ರ';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'ಮಾಧ್ಯಮ ವಿಶ್ಲೇಷಣೆಯನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'ಎಲ್ಲಾ ಮಾಧ್ಯಮ ಲೈಬ್ರರಿಗಳ ಸಂಯೋಜಿತ ವಿಶ್ಲೇಷಣೆ.';

  @override
  String get analyticsTopArtists => 'ಪ್ರಮುಖ ಕಲಾವಿದರು';

  @override
  String get analyticsTopAuthors => 'ಪ್ರಮುಖ ಲೇಖಕರು';

  @override
  String get analyticsTopContributors => 'ಪ್ರಮುಖ ಕೊಡುಗೆದಾರರು';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಲೈಬ್ರರಿಗಳು',
      one: '1 ಲೈಬ್ರರಿ',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'ಈ ಆಯ್ಕೆಗಾಗಿ ಇನ್ನೂ ಯಾವುದೇ ಇಂಡೆಕ್ಸ್ ಮಾಡಿದ ಮಾಧ್ಯಮ ಒಟ್ಟುಗಳು ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get analyticsLibraryDetails => 'ಲೈಬ್ರರಿ ವಿವರಗಳು';

  @override
  String get analyticsLibraryBreakdown => 'ಲೈಬ್ರರಿ ವಿಭಜನೆ';

  @override
  String get analyticsNoLibrariesAvailable => 'ಯಾವುದೇ ಲೈಬ್ರರಿಗಳು ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get analyticsLibraryShare => 'ಪ್ರತಿ ಲೈಬ್ರರಿಯ ಐಟಂಗಳ ಪಾಲು';

  @override
  String get analyticsTopRating => 'ಅತ್ಯಂತ ಸಾಮಾನ್ಯ ರೇಟಿಂಗ್';

  @override
  String get analyticsTypicalRuntime => 'ಸಾಮಾನ್ಯ ಅವಧಿ';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ಐಟಂಗಳು';
  }

  @override
  String get adminServerAdministrationTitle => 'ಸರ್ವರ್ ಆಡಳಿತ';

  @override
  String get adminServerPathData => 'ಡೇಟಾ';

  @override
  String get adminServerPathImageCache => 'ಚಿತ್ರ ಕ್ಯಾಶ್';

  @override
  String get adminServerPathCache => 'ಕ್ಯಾಶ್';

  @override
  String get adminServerPathLogs => 'ಲಾಗ್‌ಗಳು';

  @override
  String get adminServerPathMetadata => 'ಮೆಟಾಡೇಟಾ';

  @override
  String get adminServerPathTranscode => 'ಟ್ರಾನ್ಸ್‌ಕೋಡ್';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'ಈ ಸರ್ವರ್ ಯಾವುದೇ ಸರ್ವರ್ ಪಥಗಳನ್ನು ಹಿಂತಿರುಗಿಸಲಿಲ್ಲ.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ಬಳಸಲಾಗಿದೆ';
  }

  @override
  String get userActivity => 'ಬಳಕೆದಾರ ಚಟುವಟಿಕೆ';

  @override
  String get systemEvents => 'ಸಿಸ್ಟಂ ಈವೆಂಟ್‌ಗಳು';

  @override
  String get needsAttention => 'ಗಮನ ಅಗತ್ಯವಿದೆ';

  @override
  String get homeVideos => 'ಹೋಮ್ ವಿಡಿಯೋಗಳು';

  @override
  String get mixedContent => 'ಮಿಶ್ರ ವಿಷಯ';

  @override
  String get homeVideosAndPhotos => 'ಹೋಮ್ ವಿಡಿಯೋಗಳು ಮತ್ತು ಫೋಟೋಗಳು';

  @override
  String get mixedMoviesAndShows => 'ಮಿಶ್ರ ಚಲನಚಿತ್ರಗಳು ಮತ್ತು ಶೋಗಳು';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'ಯಾವುದೇ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension ಆರ್ಕೈವ್ ಒಳಗೆ ಯಾವುದೇ ಚಿತ್ರ ಪುಟಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'ಎಂಬೆಡೆಡ್ ರೆಂಡರರ್ ವಿಫಲವಾಗಿದೆ ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB ರೆಂಡರರ್ ವಿಫಲವಾಗಿದೆ ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'ರೀಡರ್‌ಗೆ ಸ್ಥಳೀಯ ಫೈಲ್ ಕಾಣೆಯಾಗಿದೆ: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri ನಿಂದ ಪುಸ್ತಕ ಡೇಟಾ ತೆರೆಯುವಾಗ HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'ಯಾವುದೇ ಓದಬಹುದಾದ ಪುಸ್ತಕ ಎಂಡ್‌ಪಾಯಿಂಟ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'ಬೆಂಬಲಿಸದ ಕಾಮಿಕ್ ಆರ್ಕೈವ್ ಸ್ವರೂಪ: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ CBR ಹೊರತೆಗೆಯುವಿಕೆ ಪ್ಲಗಿನ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr ಆರ್ಕೈವ್ ಅನ್ನು ಹೊರತೆಗೆಯಲು ವಿಫಲವಾಗಿದೆ.';

  @override
  String get cb7ExtractionUnavailable =>
      'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ CB7 ಹೊರತೆಗೆಯುವಿಕೆ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'ಈ ಪ್ಲಾಟ್‌ಫಾರ್ಮ್‌ನಲ್ಲಿ CB7 ಹೊರತೆಗೆಯುವಿಕೆ ಪ್ಲಗಿನ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get autoHdrSwitching => 'ಸ್ವಯಂ HDR ಬದಲಾವಣೆ';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR ವಿಡಿಯೋ ಪ್ಲೇಬ್ಯಾಕ್‌ಗಾಗಿ HDR ಅನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಸಕ್ರಿಯಗೊಳಿಸಿ ಮತ್ತು ನಿರ್ಗಮಿಸಿದಾಗ ಪ್ರದರ್ಶನ ಮೋಡ್ ಅನ್ನು ಮರುಸ್ಥಾಪಿಸಿ.';

  @override
  String get whenFullscreen => 'ಪೂರ್ಣಪರದೆಯಲ್ಲಿದ್ದಾಗ';

  @override
  String get changeArtwork => 'ಕಲಾಕೃತಿಯನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get missing => 'ಕಾಣೆಯಾಗಿದೆ';

  @override
  String get clearAllArtworkButton => 'ಎಲ್ಲಾ ಕಲಾಕೃತಿಯನ್ನು ತೆರವುಗೊಳಿಸುವುದೇ?';

  @override
  String get clearAllArtworkWarning =>
      'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಎಲ್ಲಾ ಕಲಾಕೃತಿಯನ್ನು ತೆರವುಗೊಳಿಸಲು ನಿಮಗೆ ಖಚಿತವೇ?';

  @override
  String get confirmClear => 'ತೆರವುಗೊಳಿಸುವಿಕೆಯನ್ನು ದೃಢೀಕರಿಸಿ';

  @override
  String confirmClearMessage(String itemType) {
    return 'ಈ $itemType ಅನ್ನು ತೆರವುಗೊಳಿಸಲು ನಿಮಗೆ ಖಚಿತವೇ?';
  }

  @override
  String get uploadButton => 'ಅಪ್‌ಲೋಡ್ ಮಾಡುವುದೇ?';

  @override
  String get resolutionLabel => 'ರೆಸಲ್ಯೂಶನ್: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'ಇಂಟರ್‌ಫೇಸ್ ಭಾಷೆಯಲ್ಲಿ ಮಾತ್ರ ಕಲಾಕೃತಿಯನ್ನು ತೋರಿಸಿ';

  @override
  String get confirmClearAll => 'ಎಲ್ಲವನ್ನೂ ತೆರವುಗೊಳಿಸುವುದನ್ನು ದೃಢೀಕರಿಸಿ';

  @override
  String get imageUploadSuccess => 'ಚಿತ್ರವನ್ನು ಯಶಸ್ವಿಯಾಗಿ ಅಪ್‌ಲೋಡ್ ಮಾಡಲಾಗಿದೆ!';

  @override
  String imageUploadFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಹೊಂದಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'ಚಿತ್ರವನ್ನು ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'ಎಲ್ಲಾ ಕಲಾಕೃತಿಯನ್ನು ತೆರವುಗೊಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get yes => 'ಹೌದು';

  @override
  String get posterCategory => 'ಪೋಸ್ಟರ್';

  @override
  String get backdropsCategory => 'ಬ್ಯಾಕ್‌ಡ್ರಾಪ್‌ಗಳು';

  @override
  String get bannerCategory => 'ಬ್ಯಾನರ್';

  @override
  String get logoCategory => 'ಲೋಗೋ';

  @override
  String get thumbnailCategory => 'ಥಂಬ್‌ನೇಲ್';

  @override
  String get artCategory => 'ಆರ್ಟ್';

  @override
  String get discArtCategory => 'ಡಿಸ್ಕ್ ಆರ್ಟ್';

  @override
  String get screenshotCategory => 'ಸ್ಕ್ರೀನ್‌ಶಾಟ್';

  @override
  String get boxCoverCategory => 'ಬಾಕ್ಸ್ ಕವರ್';

  @override
  String get boxRearCoverCategory => 'ಬಾಕ್ಸ್ ಹಿಂಬದಿ ಕವರ್';

  @override
  String get menuArtCategory => 'ಮೆನು ಆರ್ಟ್';

  @override
  String get confirmItemPoster => 'ಪೋಸ್ಟರ್';

  @override
  String get confirmItemBackdrop => 'ಬ್ಯಾಕ್‌ಡ್ರಾಪ್';

  @override
  String get confirmItemBanner => 'ಬ್ಯಾನರ್';

  @override
  String get confirmItemLogo => 'ಲೋಗೋ';

  @override
  String get confirmItemThumbnail => 'ಥಂಬ್‌ನೇಲ್';

  @override
  String get confirmItemArt => 'ಆರ್ಟ್';

  @override
  String get confirmItemDiscArt => 'ಡಿಸ್ಕ್ ಆರ್ಟ್';

  @override
  String get confirmItemScreenshot => 'ಸ್ಕ್ರೀನ್‌ಶಾಟ್';

  @override
  String get confirmItemBoxCover => 'ಬಾಕ್ಸ್ ಕವರ್';

  @override
  String get confirmItemBoxRearCover => 'ಬಾಕ್ಸ್ ಹಿಂಬದಿ ಕವರ್';

  @override
  String get confirmItemMenuArt => 'ಮೆನು ಆರ್ಟ್';

  @override
  String get resolutionAll => 'ಎಲ್ಲಾ';

  @override
  String get resolutionHigh => 'ಹೆಚ್ಚು (1080p+)';

  @override
  String get resolutionMedium => 'ಮಧ್ಯಮ (720p)';

  @override
  String get resolutionLow => 'ಕಡಿಮೆ (<720p)';

  @override
  String get sources => 'ಮೂಲಗಳು';

  @override
  String get audiobookChapters => 'ಅಧ್ಯಾಯಗಳು';

  @override
  String get audiobookBookmarks => 'ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳು';

  @override
  String get audiobookNotes => 'ಟಿಪ್ಪಣಿಗಳು';

  @override
  String get audiobookQueue => 'ಸರತಿ';

  @override
  String get audiobookTimeline => 'ಟೈಮ್‌ಲೈನ್';

  @override
  String get audiobookTimelineEmpty => 'ಟೈಮ್‌ಲೈನ್ ಖಾಲಿಯಾಗಿದೆ';

  @override
  String get audiobookFocusedTimeline => 'ಕೇಂದ್ರೀಕೃತ ಟೈಮ್‌ಲೈನ್';

  @override
  String get audiobookFullTimeline => 'ಸಂಪೂರ್ಣ ಟೈಮ್‌ಲೈನ್';

  @override
  String get audiobookExportBookmarks => 'ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳನ್ನು ರಫ್ತು ಮಾಡಿ';

  @override
  String get audiobookExportNotes => 'ಟಿಪ್ಪಣಿಗಳನ್ನು ರಫ್ತು ಮಾಡಿ';

  @override
  String get audiobookExportAll => 'ಎಲ್ಲವನ್ನೂ ರಫ್ತು ಮಾಡಿ';

  @override
  String audiobookExportSuccess(String path) {
    return '$path ಗೆ ರಫ್ತು ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'ರಫ್ತು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get audiobookLyrics => 'ಸಾಹಿತ್ಯ';

  @override
  String get audiobookAddBookmark => 'ಬುಕ್‌ಮಾರ್ಕ್ ಸೇರಿಸಿ';

  @override
  String get audiobookAddNote => 'ಟಿಪ್ಪಣಿ ಸೇರಿಸಿ';

  @override
  String get audiobookEditNote => 'ಟಿಪ್ಪಣಿ ಸಂಪಾದಿಸಿ';

  @override
  String get audiobookNoteHint => 'ಈ ಕ್ಷಣಕ್ಕಾಗಿ ಟಿಪ್ಪಣಿ ಬರೆಯಿರಿ';

  @override
  String get audiobookSleepTimer => 'ಸ್ಲೀಪ್ ಟೈಮರ್';

  @override
  String get audiobookSleepOff => 'ಆಫ್';

  @override
  String get audiobookSleepEndOfChapter => 'ಅಧ್ಯಾಯದ ಕೊನೆ';

  @override
  String get audiobookSleepCustom => 'ಕಸ್ಟಮ್';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining ಬಾಕಿ';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ನಿಮಿ',
      one: '1 ನಿಮಿ',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'ಪ್ಲೇಬ್ಯಾಕ್ ವೇಗ';

  @override
  String get audiobookRemainingTime => 'ಬಾಕಿ';

  @override
  String get audiobookElapsedTime => 'ಕಳೆದದ್ದು';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$secondsಸೆ ಹಿಂದೆ';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$secondsಸೆ ಮುಂದೆ';
  }

  @override
  String get audiobookPreviousChapter => 'ಹಿಂದಿನ ಅಧ್ಯಾಯ';

  @override
  String get audiobookNextChapter => 'ಮುಂದಿನ ಅಧ್ಯಾಯ';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total ರಲ್ಲಿ ಅಧ್ಯಾಯ $current';
  }

  @override
  String get audiobookNoChapters => 'ಯಾವುದೇ ಅಧ್ಯಾಯಗಳಿಲ್ಲ';

  @override
  String get audiobookNoBookmarks => 'ಇನ್ನೂ ಯಾವುದೇ ಬುಕ್‌ಮಾರ್ಕ್‌ಗಳಿಲ್ಲ';

  @override
  String get audiobookNoNotes => 'ಇನ್ನೂ ಯಾವುದೇ ಟಿಪ್ಪಣಿಗಳಿಲ್ಲ';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position ನಲ್ಲಿ ಬುಕ್‌ಮಾರ್ಕ್ ಸೇರಿಸಲಾಗಿದೆ';
  }

  @override
  String get audiobookSpeedReset => '1.0x ಗೆ ಮರುಹೊಂದಿಸಿ';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'ಉಳಿಸಿ';

  @override
  String get audiobookCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get audiobookDelete => 'ಅಳಿಸಿ';

  @override
  String get subtitlePreferencesDescription =>
      'ಉಪಶೀರ್ಷಿಕೆ ಮೋಡ್‌ಗಳು, ಡೀಫಾಲ್ಟ್ ಭಾಷೆಗಳು, ಗೋಚರತೆ ಮತ್ತು ರೆಂಡರಿಂಗ್ ಆಯ್ಕೆಗಳನ್ನು ಬದಲಾಯಿಸಿ.';

  @override
  String get subtitleRendering => 'ಉಪಶೀರ್ಷಿಕೆ ರೆಂಡರಿಂಗ್';

  @override
  String get displayOptions => 'ಪ್ರದರ್ಶನ ಆಯ್ಕೆಗಳು';

  @override
  String get releaseDateAscending => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ (ಆರೋಹಣ)';

  @override
  String get releaseDateDescending => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ (ಅವರೋಹಣ)';

  @override
  String get groupContributions => 'ಕೊಡುಗೆಗಳನ್ನು ಗುಂಪು ಮಾಡಿ';

  @override
  String get groupMultipleRoles => 'ಬಹು ಪಾತ್ರಗಳನ್ನು ಗುಂಪು ಮಾಡಿ';

  @override
  String get libraryWriteAccessWarningTitle => 'ಲೈಬ್ರರಿ ಬರೆಯುವ ಪ್ರವೇಶ ಎಚ್ಚರಿಕೆ';

  @override
  String get libraryWriteAccessHowToFix => 'ಇದನ್ನು ಸರಿಪಡಿಸುವುದು ಹೇಗೆ:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. ಸರ್ವರ್‌ನಲ್ಲಿ ನಿಮ್ಮ ಮಾಧ್ಯಮ ಲೈಬ್ರರಿ ಫೋಲ್ಡರ್‌ಗಳಿಗಾಗಿ Jellyfin ಸೇವಾ ಬಳಕೆದಾರರಿಗೆ (ಉದಾ. jellyfin ಅಥವಾ Docker PUID/PGID) ಬರೆಯುವ ಅನುಮತಿಗಳನ್ನು ನೀಡಿ.\n\n2. ಅಥವಾ, ನಿಮ್ಮ Jellyfin ಡ್ಯಾಶ್‌ಬೋರ್ಡ್ -> Libraries ಗೆ ಹೋಗಿ, ಈ ಲೈಬ್ರರಿಯನ್ನು ಸಂಪಾದಿಸಿ, ಮತ್ತು Jellyfin ನ ಆಂತರಿಕ ಡೇಟಾಬೇಸ್‌ನಲ್ಲಿ ಕಲಾಕೃತಿಯನ್ನು ಸಂಗ್ರಹಿಸಲು \'Save artwork into media folders\' ಅನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get dismiss => 'ವಜಾಗೊಳಿಸಿ';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'ನಿಮ್ಮ \"$libraryName\" ಲೈಬ್ರರಿಯನ್ನು ಕಲಾಕೃತಿಯನ್ನು ನೇರವಾಗಿ ಮಾಧ್ಯಮ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಉಳಿಸಲು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿದೆ (\'Save artwork into media folders\' ಸಕ್ರಿಯಗೊಂಡಿದೆ). ಆದಾಗ್ಯೂ, Jellyfin ಬರೆಯುವ ಪ್ರವೇಶವನ್ನು ಪರೀಕ್ಷಿಸಿದೆ ಮತ್ತು ಈ ಡೈರೆಕ್ಟರಿಗೆ ಫೈಲ್‌ಗಳನ್ನು ಬರೆಯಲು ಅನುಮತಿ ಇಲ್ಲ:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin ಕಲಾಕೃತಿಯನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾದಂತೆ ಕಾಣುತ್ತದೆ. ನಿಮ್ಮ ಲೈಬ್ರರಿಯನ್ನು ಕಲಾಕೃತಿಯನ್ನು ನೇರವಾಗಿ ಮಾಧ್ಯಮ ಫೋಲ್ಡರ್‌ಗಳಲ್ಲಿ ಉಳಿಸಲು ಕಾನ್ಫಿಗರ್ ಮಾಡಲಾಗಿದೆ (\'Save artwork into media folders\' ಸಕ್ರಿಯಗೊಂಡಿದೆ). Jellyfin ಸರ್ವರ್ ಪ್ರಕ್ರಿಯೆಗೆ ನಿಮ್ಮ ಮಾಧ್ಯಮ ಡೈರೆಕ್ಟರಿಗಳಿಗೆ ಫೈಲ್‌ಗಳನ್ನು ಬರೆಯಲು ಅನುಮತಿ ಇಲ್ಲದಿದ್ದಾಗ ಈ ದೋಷ ಸಾಮಾನ್ಯವಾಗಿ ಸಂಭವಿಸುತ್ತದೆ.';

  @override
  String get replay => 'ಮತ್ತೆ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get fileInformation => 'ಫೈಲ್ ಮಾಹಿತಿ';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'ಗಾತ್ರ: $size  •  ಸ್ವರೂಪ: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'ಸೇರಿಸಿದ ದಿನಾಂಕ: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'ಎಲ್ಲಾ ($count) ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್‌ಗಳನ್ನು ತೋರಿಸಿ';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'ಎಲ್ಲಾ ($count) ಉಪಶೀರ್ಷಿಕೆ ಟ್ರ್ಯಾಕ್‌ಗಳನ್ನು ತೋರಿಸಿ';
  }

  @override
  String get checkingDirectPlay =>
      'ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ಸಾಮರ್ಥ್ಯವನ್ನು ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get directPlayCapabilityLabel => 'ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ಸಾಮರ್ಥ್ಯ: ';

  @override
  String get forced => 'ಫೋರ್ಸ್ಡ್';

  @override
  String get transcodeContainerNotSupported =>
      'ಕಂಟೇನರ್ ಸ್ವರೂಪವನ್ನು ಪ್ಲೇಯರ್ ಬೆಂಬಲಿಸುವುದಿಲ್ಲ.';

  @override
  String get transcodeVideoCodecNotSupported => 'ವಿಡಿಯೋ ಕೊಡೆಕ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeAudioCodecNotSupported => 'ಆಡಿಯೋ ಕೊಡೆಕ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'ಉಪಶೀರ್ಷಿಕೆ ಸ್ವರೂಪ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ (ಬರ್ನಿಂಗ್ ಅಗತ್ಯವಿದೆ).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ಆಡಿಯೋ ಪ್ರೊಫೈಲ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'ವಿಡಿಯೋ ಪ್ರೊಫೈಲ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeVideoLevelNotSupported => 'ವಿಡಿಯೋ ಲೆವೆಲ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'ಈ ಸಾಧನದಲ್ಲಿ ವಿಡಿಯೋ ರೆಸಲ್ಯೂಶನ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'ವಿಡಿಯೋ ಬಿಟ್ ಆಳ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'ವಿಡಿಯೋ ಫ್ರೇಮ್‌ರೇಟ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ಫೈಲ್ ಬಿಟ್‌ರೇಟ್ ಪ್ಲೇಯರ್ ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯನ್ನು ಮೀರಿದೆ.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'ವಿಡಿಯೋ ಬಿಟ್‌ರೇಟ್ ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯನ್ನು ಮೀರಿದೆ.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ಆಡಿಯೋ ಬಿಟ್‌ರೇಟ್ ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯನ್ನು ಮೀರಿದೆ.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ಆಡಿಯೋ ಚಾನೆಲ್‌ಗಳ ಸಂಖ್ಯೆ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'ಆಡಿಯೋ ಕೋಡೆಕ್ ($codec) ನೇರವಾಗಿ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'ಸಲಹೆ: ನಿಮ್ಮ ಆಡಿಯೋ ರಿಸೀವರ್ ಅಥವಾ ಸೌಂಡ್‌ಬಾರ್ $codec ಬೆಂಬಲಿಸಿದರೆ, ಆಡಿಯೋ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಆಡಿಯೋ ಪಾಸ್‌ಥ್ರೂ ಆನ್ ಮಾಡಿ.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ಆಡಿಯೋ ಚಾನೆಲ್ ಸಂಖ್ಯೆ (${channels}ch) ಪ್ಲೇಯರ್ ಮಿತಿಯನ್ನು ಮೀರಿದೆ.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'ಸಲಹೆ: ಆಡಿಯೋ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ \'ಗರಿಷ್ಠ ಆಡಿಯೋ ಚಾನೆಲ್‌ಗಳು\' ಅಥವಾ ಮಲ್ಟಿಚಾನೆಲ್ ಡೌನ್‌ಮಿಕ್ಸಿಂಗ್ ಅನ್ನು ಹೊಂದಿಸಿ.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ಆಫ್ ಮಾಡಿರುವುದರಿಂದ ASS/SSA ಉಪಶೀರ್ಷಿಕೆಗಳಿಗೆ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಅಗತ್ಯವಿದೆ.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'ಸಲಹೆ: ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡದೆ ನೇರವಾಗಿ ಪ್ಲೇ ಮಾಡಲು ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ \'ASS/SSA ಡೈರೆಕ್ಟ್ ಪ್ಲೇ\' ಆನ್ ಮಾಡಿ.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ಆಫ್ ಆಗಿರುವುದರಿಂದ PGS ಉಪಶೀರ್ಷಿಕೆಗಳಿಗೆ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಅಗತ್ಯವಿದೆ.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'ಸಲಹೆ: ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡದೆ ನೇರವಾಗಿ ಪ್ಲೇ ಮಾಡಲು ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ \'PGS ಡೈರೆಕ್ಟ್ ಪ್ಲೇ\' ಆನ್ ಮಾಡಿ.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'ಉಪಶೀರ್ಷಿಕೆ ಫಾರ್ಮ್ಯಾಟ್ ($codec) ನೇರವಾಗಿ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ ಮತ್ತು ಅದನ್ನು ವೀಡಿಯೋದಲ್ಲಿ ಬರ್ನ್ ಮಾಡಬೇಕಾಗುತ್ತದೆ.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ಫೈಲ್ ಬಿಟ್‌ರೇಟ್ ($fileBitrate) ನಿಗದಿತ ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯನ್ನು ($maxBitrate) ಮೀರಿದೆ.';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ಫೈಲ್ ಬಿಟ್‌ರೇಟ್ ($fileBitrate), ಸರ್ವರ್‌ನಲ್ಲಿ ನಿಗದಿಪಡಿಸಿದ ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯನ್ನು ($maxBitrate) ಮೀರಿದೆ.';
  }

  @override
  String get transcodeBitrateHint =>
      'ಸಲಹೆ: ಡೈರೆಕ್ಟ್ ಸ್ಟ್ರೀಮಿಂಗ್‌ಗೆ ಅನುಮತಿಸಲು ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ \'ಗರಿಷ್ಠ ಸ್ಟ್ರೀಮಿಂಗ್ ಬಿಟ್‌ರೇಟ್\' ಹೆಚ್ಚಿಸಿ.';

  @override
  String get transcodeResolutionHint =>
      'ಸಲಹೆ: ಡೈರೆಕ್ಟ್ ಸ್ಟ್ರೀಮಿಂಗ್‌ಗೆ ಅನುಮತಿಸಲು ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ \'ಗರಿಷ್ಠ ರೆಸಲ್ಯೂಶನ್\' ಹೆಚ್ಚಿಸಿ.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'ಈ ಡಿಸ್‌ಪ್ಲೇ ವೀಡಿಯೊ ಡೈನಾಮಿಕ್ ರೇಂಜ್ (ಉದಾ. Dolby Vision / HDR) ಅನ್ನು ಬೆಂಬಲಿಸುವುದಿಲ್ಲ.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 ಎನ್‌ಹ್ಯಾನ್ಸ್‌ಮೆಂಟ್ ಲೇಯರ್ ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ನಿಷ್ಕ್ರಿಯವಾಗಿದೆ.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'ಸಲಹೆ: ನಿಮ್ಮ ಡಿಸ್‌ಪ್ಲೇ ಇದನ್ನು ಬೆಂಬಲಿಸಿದರೆ ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ \'Dolby Vision Profile 7 ಡೈರೆಕ್ಟ್ ಪ್ಲೇ\' ಆನ್ ಮಾಡಿ.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'ಬಳಕೆದಾರರ ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಪ್ರಕಾರ Dolby Vision ಫಾಲ್‌ಬ್ಯಾಕ್‌ಗಾಗಿ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಆದ್ಯತೆಯಾಗಿದೆ.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'ಸಲಹೆ: ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ತಪ್ಪಿಸಲು ಪ್ಲೇಬ್ಯಾಕ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ \'Dolby Vision ಫಾಲ್‌ಬ್ಯಾಕ್\' ಅನ್ನು \'HDR10 ಆಗಿ ಪ್ಲೇ ಮಾಡಿ\' ಗೆ ಸೆಟ್ ಮಾಡಿ.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'ಸಂಪರ್ಕಿತ ಡಿಸ್‌ಪ್ಲೇ HDR ಅಥವಾ Dolby Vision ಬೆಂಬಲವನ್ನು ವರದಿ ಮಾಡುತ್ತಿಲ್ಲ.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Dolby Vision ಫಾಲ್‌ಬ್ಯಾಕ್‌ಗೆ ಅಗತ್ಯವಿರುವ HDR10 ಬೆಂಬಲ ಸಂಪರ್ಕಿತ ಡಿಸ್‌ಪ್ಲೇಯಲ್ಲಿ ಇಲ್ಲ.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ಆಡಿಯೋ ಸ್ಯಾಂಪಲ್ ರೇಟ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ಆಡಿಯೋ ಬಿಟ್ ಡೆಪ್ತ್ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeRefFramesNotSupported =>
      'ವೀಡಿಯೊ ರೆಫರೆನ್ಸ್ ಫ್ರೇಮ್‌ಗಳು ಪ್ಲೇಯರ್ ಮಿತಿಯನ್ನು ಮೀರಿವೆ.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'ಅನಾಮಾರ್ಫಿಕ್ ವೀಡಿಯೊ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'ಇಂಟರ್‌ಲೇಸ್ಡ್ ವೀಡಿಯೋ ಬೆಂಬಲಿತವಾಗಿಲ್ಲ.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'ದ್ವಿತೀಯ ಆಡಿಯೋ ಸ್ಟ್ರೀಮ್‌ಗೆ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಅಗತ್ಯವಿದೆ.';

  @override
  String get transcodeDirectPlayError =>
      'ಈ ಮೀಡಿಯಾ ಫಾರ್ಮ್ಯಾಟ್‌ಗೆ ಡೈರೆಕ್ಟ್ ಪ್ಲೇ ಬೆಂಬಲವಿಲ್ಲ.';

  @override
  String get sortServerOrder => 'ಸರ್ವರ್ ಕ್ರಮ';

  @override
  String get sortAlphabetical => 'ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ';

  @override
  String get sortReleaseAscending => 'ಬಿಡುಗಡೆ ಕ್ರಮ (ಆರೋಹಣ)';

  @override
  String get sortReleaseDescending => 'ಬಿಡುಗಡೆ ಕ್ರಮ (ಅವರೋಹಣ)';

  @override
  String get sortCustomDragDrop => 'ಕಸ್ಟಮ್ (ಎಳೆದು-ಬಿಡಿ)';

  @override
  String sortCurrent(String option) {
    return 'ವಿಂಗಡಣೆ: $option';
  }

  @override
  String get playlistSortOptions => 'ಪ್ಲೇಪಟ್ಟಿ ವಿಂಗಡಣೆ ಆಯ್ಕೆಗಳು';

  @override
  String playlistSortPill(String sort) {
    return 'ವಿಂಗಡಣೆ: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'ಫಿಲ್ಟರ್: $filter';
  }

  @override
  String get resetSort => 'ವಿಂಗಡಣೆಯನ್ನು ಮರುಹೊಂದಿಸಿ';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode ಅನ್ನು ಮತ್ತೆ ವೀಕ್ಷಿಸಿ';
  }

  @override
  String get rewatchPlaylist => 'ಪ್ಲೇಪಟ್ಟಿಯನ್ನು ಮತ್ತೆ ವೀಕ್ಷಿಸಿ';

  @override
  String get noSubtitlesFound => 'ಯಾವುದೇ ಉಪಶೀರ್ಷಿಕೆಗಳು ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String get adminControls => 'ನಿರ್ವಾಹಕ ನಿಯಂತ್ರಣಗಳು';

  @override
  String get impellerRendering => 'ರೆಂಡರಿಂಗ್ ಎಂಜಿನ್ (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller ಎಂಬುದು ಸುಗಮ ಅನಿಮೇಶನ್‌ಗಳು ಮತ್ತು ಕಡಿಮೆ ಸ್ಟಟರ್‌ಗಾಗಿ Flutter ನ ಆಧುನಿಕ GPU ರೆಂಡರರ್. ಕೆಲವು TV ಬಾಕ್ಸ್‌ಗಳು ಮತ್ತು ಹಳೆಯ GPU ಗಳಲ್ಲಿ ಇದು ಗ್ಲಿಚ್‌ಗಳು ಅಥವಾ ಕಪ್ಪು ವಿಡಿಯೋಗೆ ಕಾರಣವಾಗಬಹುದು; ಅವು ಕಂಡುಬಂದರೆ ಇದನ್ನು ಆಫ್ ಮಾಡಿ. ಸ್ವಯಂಚಾಲಿತವು ನಿಮ್ಮ ಸಾಧನಕ್ಕೆ ಅತ್ಯುತ್ತಮ ಡೀಫಾಲ್ಟ್ ಆಯ್ಕೆಮಾಡುತ್ತದೆ. ಅನ್ವಯಿಸಲು Moonfin ಅನ್ನು ಮರುಪ್ರಾರಂಭಿಸಿ.';

  @override
  String get impellerAuto => 'ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get impellerOn => 'ಆನ್';

  @override
  String get impellerOff => 'ಆಫ್';

  @override
  String get impellerRestartTitle => 'ಮರುಪ್ರಾರಂಭ ಅಗತ್ಯವಿದೆ';

  @override
  String get impellerRestartMessage =>
      'ರೆಂಡರಿಂಗ್ ಎಂಜಿನ್ ಬದಲಾಯಿಸಲು Moonfin ಮರುಪ್ರಾರಂಭಿಸಬೇಕಾಗಿದೆ. ಈಗ ಆ್ಯಪ್ ಮುಚ್ಚಿ, ನಂತರ ಅನ್ವಯಿಸಲು ಅದನ್ನು ಮತ್ತೆ ತೆರೆಯಿರಿ.';

  @override
  String get impellerCloseNow => 'ಈಗ ಆ್ಯಪ್ ಮುಚ್ಚಿ';

  @override
  String get adminRefreshLibrary => 'ಲೈಬ್ರರಿಯನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get adminRefreshAllLibraries => 'ಎಲ್ಲಾ ಲೈಬ್ರರಿಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get adminRepoSortDateOldest => 'ಸೇರಿಸಿದ ದಿನಾಂಕ (ಹಳೆಯದು ಮೊದಲು)';

  @override
  String get adminRepoSortDateNewest => 'ಸೇರಿಸಿದ ದಿನಾಂಕ (ಹೊಸದು ಮೊದಲು)';

  @override
  String get adminRepoSortNameAsc => 'ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ (A ಇಂದ Z)';

  @override
  String get adminRepoSortNameDesc => 'ವರ್ಣಮಾಲೆಯ ಪ್ರಕಾರ (Z ಇಂದ A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'ಸರ್ವರ್ ವಿಶ್ಲೇಷಣೆ ಲೋಡ್ ಆಗುತ್ತಿದೆ... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'ಮೂಲಕ್ಕೆ ಹೊಂದಿಸಿ';

  @override
  String get imdbTop250Movies => 'IMDb ಟಾಪ್ 250 ಚಲನಚಿತ್ರಗಳು';

  @override
  String get imdbTop250TvShows => 'IMDb ಟಾಪ್ 250 ಟಿವಿ ಶೋಗಳು';

  @override
  String get imdbMostPopularMovies => 'IMDb ಅತ್ಯಂತ ಜನಪ್ರಿಯ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get imdbMostPopularTvShows => 'IMDb ಅತ್ಯಂತ ಜನಪ್ರಿಯ ಟಿವಿ ಶೋಗಳು';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb ಅತ್ಯಂತ ಕಡಿಮೆ ರೇಟ್ ಮಾಡಿದ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb ಅತ್ಯುತ್ತಮ ರೇಟ್ ಮಾಡಿದ ಇಂಗ್ಲಿಷ್ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get addToWatchlist => 'ವೀಕ್ಷಣಾ ಪಟ್ಟಿಗೆ ಸೇರಿಸಿ';

  @override
  String get removeFromWatchlist => 'ವೀಕ್ಷಣಾ ಪಟ್ಟಿಯಿಂದ ತೆಗೆಯಿರಿ';

  @override
  String get watchlistUpdateFailed =>
      'ವೀಕ್ಷಣಾ ಪಟ್ಟಿಯನ್ನು ಅಪ್‌ಡೇಟ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get adminSearchParameters => 'ಹುಡುಕಾಟ ಮಾನದಂಡಗಳು';

  @override
  String get adminCurrentMetadata => 'ಪ್ರಸ್ತುತ ಮೆಟಾಡೇಟಾ';

  @override
  String get adminLabelYear => 'ವರ್ಷ';

  @override
  String get adminReplaceImages => 'ಈಗಿರುವ ಚಿತ್ರಗಳನ್ನು ಬದಲಿಸಿ';

  @override
  String get adminBackToSearch => 'ಹುಡುಕಾಟ ಮಾನದಂಡಗಳಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get grouping => 'ಗುಂಪೀಕರಣ';

  @override
  String get groupByType => 'ಪ್ರಕಾರದಂತೆ ಗುಂಪಾಗಿಸಿ';

  @override
  String get playlistTypes => 'ಪ್ಲೇಲಿಸ್ಟ್ ಪ್ರಕಾರಗಳು';

  @override
  String get playlistTypeVideo => 'ವೀಡಿಯೊ';

  @override
  String get playlistTypeMusicVideo => 'ಸಂಗೀತ ವೀಡಿಯೊ';

  @override
  String get playlistTypeAudio => 'ಆಡಿಯೋ (ಸಂಗೀತ)';

  @override
  String get playlistTypeAudiobook => 'ಆಡಿಯೋಬುಕ್';

  @override
  String get playlistTypeBook => 'ಪುಸ್ತಕ';

  @override
  String get playlistTypePhoto => 'ಫೋಟೋ';

  @override
  String get playlistTypeMixed => 'ಮಿಶ್ರಿತ';

  @override
  String get videoPlaylistsSection => 'ವೀಡಿಯೋ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು';

  @override
  String get musicVideoPlaylistsSection => 'ಸಂಗೀತ ವೀಡಿಯೊ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು';

  @override
  String get audioPlaylistsSection => 'ಆಡಿಯೋ ಪ್ಲೇಪಟ್ಟಿಗಳು';

  @override
  String get audiobookPlaylistsSection => 'ಆಡಿಯೋಬುಕ್ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು';

  @override
  String get bookPlaylistsSection => 'ಪುಸ್ತಕ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು';

  @override
  String get photoPlaylistsSection => 'ಫೋಟೋ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು';

  @override
  String get mixedPlaylistsSection => 'ಮಿಶ್ರ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು';

  @override
  String get currentTime => 'ಪ್ರಸ್ತುತ ಸಮಯ';

  @override
  String get playbackTimeDisplay => 'ಪ್ರಗತಿ ಪಟ್ಟಿಯ ಸಮಯ';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'ಪ್ಲೇಬ್ಯಾಕ್ ಪ್ರಗತಿ ಪಟ್ಟಿಯ ಸುತ್ತ ಯಾವ ಸಮಯದ ಲೇಬಲ್‌ಗಳು ಕಾಣಿಸಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get playbackTimeTotal => 'ಒಟ್ಟು ಅವಧಿ';

  @override
  String get playbackTimeRemaining => 'ಉಳಿದ ಸಮಯ';

  @override
  String get playbackTimeEndsAt => 'ಮುಗಿಯುವ ಸಮಯ';

  @override
  String get playbackTimeElapsed => 'ಕಳೆದ ಸಮಯ';

  @override
  String get playbackTimeVideoSection => 'ವೀಡಿಯೋ ಪ್ಲೇಯರ್';

  @override
  String get playbackTimeMusicSection => 'ಸಂಗೀತ ಪ್ಲೇಯರ್';

  @override
  String get playbackTimeSlotDescription =>
      'ಇಲ್ಲಿ ಏನು ತೋರಿಸಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ, ಅಥವಾ ಅದನ್ನು ಮರೆಮಾಡಿ.';

  @override
  String get playbackTimeAboveBarLeft => 'ಬಾರ್ ಮೇಲೆ, ಎಡ';

  @override
  String get playbackTimeAboveBarCenter => 'ಬಾರ್ ಮೇಲೆ, ಮಧ್ಯ';

  @override
  String get playbackTimeAboveBarRight => 'ಬಾರ್ ಮೇಲೆ, ಬಲ';

  @override
  String get playbackTimeBelowBarLeft => 'ಬಾರ್ ಕೆಳಗೆ, ಎಡ';

  @override
  String get playbackTimeBelowBarCenter => 'ಬಾರ್ ಕೆಳಗೆ, ಮಧ್ಯ';

  @override
  String get playbackTimeBelowBarRight => 'ಬಾರ್ ಕೆಳಗೆ, ಬಲ';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'ಸಂಗೀತ ಪ್ರಗತಿ ಪಟ್ಟಿಯ ಬಲಭಾಗದಲ್ಲಿ ಏನು ತೋರಿಸಬೇಕು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get groupByTitle => 'ಇದರಂತೆ ಗುಂಪಾಗಿಸಿ';

  @override
  String get groupByDecade => 'ದಶಕ (ವರ್ಷ)';

  @override
  String get groupByParentalRating => 'ಪೋಷಕರ ರೇಟಿಂಗ್';

  @override
  String get groupByStudio => 'ಸ್ಟುಡಿಯೋ';

  @override
  String get showAlphabeticalFilters => 'ಅಕ್ಷರಮಾಲೆ ತೋರಿಸಿ';

  @override
  String get libraryFolderView => 'ಫೋಲ್ಡರ್ ವೀಕ್ಷಣೆ';

  @override
  String get personalRatingStyle => 'ವೈಯಕ್ತಿಕ ರೇಟಿಂಗ್ ಶೈಲಿ';

  @override
  String get personalRatingThumbs => 'ಇಷ್ಟ / ಇಷ್ಟವಿಲ್ಲ';

  @override
  String get personalRatingStars => '5 ನಕ್ಷತ್ರಗಳು';

  @override
  String get personalRatingNumeric => '10 ರಲ್ಲಿ ಸಂಖ್ಯಾತ್ಮಕ ಸ್ಕೋರ್';

  @override
  String get personalRatingIntervals => 'ರೇಟಿಂಗ್ ಹಂತಗಳು';

  @override
  String get personalRatingIntervalWhole => 'ಪೂರ್ಣ (1)';

  @override
  String get personalRatingIntervalHalf => 'ಅರ್ಧ (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'ಕಾಲು (0.25)';

  @override
  String get rate => 'ರೇಟಿಂಗ್ ನೀಡಿ';

  @override
  String get like => 'ಇಷ್ಟ';

  @override
  String get dislike => 'ಇಷ್ಟವಿಲ್ಲ';

  @override
  String get personalRatingClear => 'ರೇಟಿಂಗ್ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get personalRatingRated => 'ರೇಟಿಂಗ್ ನೀಡಲಾಗಿದೆ';

  @override
  String get personalRatingMine => 'ನನ್ನ ರೇಟಿಂಗ್';

  @override
  String get personalRatingSaveFailed => 'ರೇಟಿಂಗ್ ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get increase => 'ಹೆಚ್ಚಿಸಿ';

  @override
  String get decrease => 'ಕಡಿಮೆ ಮಾಡಿ';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'ಪ್ರಗತಿಯಲ್ಲಿದೆ';

  @override
  String get filterUnreleased => 'ಬಿಡುಗಡೆಯಾಗಿಲ್ಲ';

  @override
  String get filterTrailers => 'ಟ್ರೇಲರ್‌ಗಳು';

  @override
  String get filterExtras => 'ಹೆಚ್ಚುವರಿಗಳು';

  @override
  String get filterThemeSongs => 'ಥೀಮ್ ಹಾಡುಗಳು';

  @override
  String get filterThemeVideos => 'ಥೀಮ್ ವೀಡಿಯೊಗಳು';

  @override
  String get source => 'ಮೂಲ';

  @override
  String get years => 'ವರ್ಷಗಳು';

  @override
  String get audioLanguage => 'ಆಡಿಯೋ ಭಾಷೆ';

  @override
  String get subtitleLanguage => 'ಉಪಶೀರ್ಷಿಕೆ ಭಾಷೆ';

  @override
  String get clearFilters => 'ಫಿಲ್ಟರ್‌ಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get seerrShortcutsRow => 'Seerr ಬ್ರೌಸ್';

  @override
  String get seerrReleased => 'ಬಿಡುಗಡೆಯಾದವು';

  @override
  String get seerrMinRating => 'ಕನಿಷ್ಠ ರೇಟಿಂಗ್';

  @override
  String get seerrMinVotes => 'ಕನಿಷ್ಠ ಮತಗಳು';

  @override
  String get seerrOriginalLanguage => 'ಮೂಲ ಭಾಷೆ';

  @override
  String get seerrRuntime => 'ಚಾಲನಾಸಮಯ';

  @override
  String get seerrStatusReturning => 'ಮರಳುತ್ತಿದೆ';

  @override
  String get seerrStatusPlanned => 'ಯೋಜಿಸಲಾಗಿದೆ';

  @override
  String get seerrStatusInProduction => 'ನಿರ್ಮಾಣದಲ್ಲಿದೆ';

  @override
  String get seerrStatusCanceled => 'ರದ್ದುಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get seerrStatusPilot => 'ಪೈಲಟ್';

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
  String get subtitleHdrSeparate => 'ಪ್ರತ್ಯೇಕ HDR ಶೈಲಿ';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'SDR ಗಿಂತ HDR ನಲ್ಲಿ ಬಿಳಿ ಬಣ್ಣ ಹೆಚ್ಚು ಪ್ರಕಾಶಮಾನವಾಗಿರುತ್ತದೆ, ಆದ್ದರಿಂದ ಇಲ್ಲಿ ಸ್ವಲ್ಪ ಮಂದ ಶೈಲಿಯನ್ನು ಬಳಸಿದರೆ ಕಣ್ಣಿಗೆ ಚುಚ್ಚುವ ಬೆಳಕನ್ನು ತಪ್ಪಿಸಬಹುದು';

  @override
  String get subtitleBold => 'ದಪ್ಪ ಪಠ್ಯ';

  @override
  String get subtitleStrokeWidth => 'ಪಠ್ಯ ಅಂಚಿನ ಅಗಲ';

  @override
  String get subtitleFont => 'ಫಾಂಟ್';

  @override
  String get subtitleFontDescription =>
      'ಮೊದಲ ಬಾರಿ ಆಯ್ಕೆಮಾಡಿದಾಗ Google Fonts ನಿಂದ ಫಾಂಟ್‌ಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗುತ್ತದೆ';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font ಡೌನ್‌ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';
  }

  @override
  String get subtitleShadow => 'ಪಠ್ಯದ ನೆರಳು';

  @override
  String get subtitleShadowIntensity => 'ನೆರಳಿನ ತೀವ್ರತೆ';

  @override
  String get subtitleShadowOffset => 'ನೆರಳಿನ ಅಂತರ';

  @override
  String get subtitleShadowBlur => 'ನೆರಳಿನ ಮಸುಕು';

  @override
  String get scrollSensitivity => 'ಸ್ಕ್ರೋಲ್ ಸಂವೇದನೆ';

  @override
  String get scrollSensitivitySubtitle =>
      'ಮೌಸ್ ವೀಲ್‌ನ ಒಂದು ಹಂತಕ್ಕೆ ಎಷ್ಟು ದೂರ ಸ್ಕ್ರೋಲ್ ಆಗುತ್ತದೆ';

  @override
  String get mediaDetailsAndSpoilers => 'ಮೀಡಿಯಾ ವಿವರಗಳು ಮತ್ತು ಸ್ಪಾಯ್ಲರ್‌ಗಳು';

  @override
  String get openTrailersExternally =>
      'ಬಾಹ್ಯ ಆಪ್‌ನಲ್ಲಿ ಟ್ರೇಲರ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get openTrailersExternallySubtitle =>
      'ಆಪ್‌ನೊಳಗಿನ ಪ್ಲೇಯರ್ ಬದಲಿಗೆ YouTube ಆಪ್ ಅಥವಾ ಬ್ರೌಸರ್‌ನಲ್ಲಿ ಟ್ರೇಲರ್‌ಗಳು ತೆರೆಯುತ್ತವೆ';

  @override
  String get hideDetailsMediaDescription => 'ಮಾಧ್ಯಮ ವಿವರಣೆಯನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'ಚಲನಚಿತ್ರ ಅಥವಾ ಸಂಚಿಕೆಯ ವಿವರಣೆಯನ್ನು ಮರೆಮಾಡಿ.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'ಮಾಧ್ಯಮ ವಿವರಣೆ ಗೋಚರತೆ ಬದಲಾಯಿಸಿ';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'ವಿವಿಧ ವಿವರಗಳ ಪುಟಗಳಿಂದ ಮಾಧ್ಯಮ ವಿವರಣೆಗಳನ್ನು ಮರೆಮಾಡಿ.';

  @override
  String get mediaDescriptionVisibilityTitle => 'ಮಾಧ್ಯಮ ವಿವರಣೆಯ ಗೋಚರತೆ';

  @override
  String get hideMediaDescriptionMovie => 'ಚಲನಚಿತ್ರ ಪುಟಗಳು';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'ಚಲನಚಿತ್ರದ ವಿವರ ಪುಟಗಳಲ್ಲಿ ವಿವರಣೆಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideMediaDescriptionShow => 'ಸರಣಿ ಪುಟಗಳು';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'ಟಿವಿ ಸರಣಿಯ ವಿವರ ಪುಟಗಳಲ್ಲಿ ವಿವರಣೆಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideMediaDescriptionSeason => 'ಸೀಸನ್ ಪುಟಗಳು';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'ಸೀಸನ್ ವಿವರ ಪುಟಗಳಲ್ಲಿ ವಿವರಣೆಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideMediaDescriptionEpisode => 'ಸಂಚಿಕೆ ಪುಟಗಳು';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'ಸಂಚಿಕೆಯ ವಿವರ ಪುಟಗಳು, ಸೀಸನ್ ಸಂಚಿಕೆ ಪಟ್ಟಿಗಳು ಮತ್ತು ಪ್ಲೇಯರ್ ಡ್ರಾಯರ್‌ನಲ್ಲಿ ವಿವರಣೆಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideMediaDescriptionBoxSet => 'ಸಂಗ್ರಹ ಪುಟಗಳು';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'ಸಂಗ್ರಹ ಮತ್ತು ಬಾಕ್ಸ್ ಸೆಟ್ ಪುಟಗಳಲ್ಲಿ ವಿವರಣೆಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get detailUseSeriesThumbnails => 'ಸರಣಿ ಥಂಬ್‌ನೇಲ್‌ಗಳನ್ನು ಬಳಸಿ';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'ಕ್ಲಾಸಿಕ್ ವಿವರಗಳ ಪುಟದಲ್ಲಿನ ಎಲ್ಲಾ ಥಂಬ್‌ನೇಲ್‌ಗಳನ್ನು ಸರಣಿಯ ಥಂಬ್‌ನೇಲ್‌ನೊಂದಿಗೆ ಬದಲಾಯಿಸಿ';

  @override
  String get minimalistEpisodeDetails => 'ಮಿನಿಮಲಿಸ್ಟ್ ಸಂಚಿಕೆ ವಿವರಗಳು';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'ಮಿನಿಮಲಿಸ್ಟ್ ಸಂಚಿಕೆ ಕಾರ್ಡ್‌ಗಳಲ್ಲಿ ಪ್ರತಿ ಸಂಚಿಕೆಯ ವಿವರಣೆ, ಅವಧಿ ಮತ್ತು ಪ್ರಗತಿಯನ್ನು ತೋರಿಸಿ.';

  @override
  String get hideHomeMediaDescription => 'ಮಾಧ್ಯಮ ವಿವರಣೆಯನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'ಚಲನಚಿತ್ರ ಅಥವಾ ಸಂಚಿಕೆಯ ವಿವರಣೆಯನ್ನು ಮರೆಮಾಡಿ.';

  @override
  String get hideHomeWatchProgress => 'ವೀಕ್ಷಣಾ ಪ್ರಗತಿ ಮರೆಮಾಡಿ';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'ನೀವು ನೋಡಲು ಆರಂಭಿಸಿದ ಪೋಸ್ಟರ್‌ಗಳ ಮೇಲಿನ ಪ್ರಗತಿ ಪಟ್ಟಿಯನ್ನು ಮರೆಮಾಡಿ.';

  @override
  String get hideHomeUnwatchedCount => 'ನೋಡದವುಗಳ ಸಂಖ್ಯೆ ಮರೆಮಾಡಿ';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'ನೋಡಲು ಎಷ್ಟು ಸಂಚಿಕೆಗಳು ಬಾಕಿಯಿವೆ ಎಂಬುದನ್ನು ತೋರಿಸುವ ಬ್ಯಾಡ್ಜ್ ಮರೆಮಾಡಿ.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ ಮತ್ತು ಮುಂದಿನದು';

  @override
  String get setupSkip => 'ಸೆಟಪ್ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get setupNavbarQuestion => 'ನ್ಯಾವಿಗೇಷನ್ ಎಲ್ಲಿರಬೇಕು?';

  @override
  String get setupMediaBarQuestion => 'ನಿಮ್ಮ ಮುಖಪುಟದ ಮೇಲ್ಭಾಗ ಹೇಗೆ ಕಾಣಿಸಬೇಕು?';

  @override
  String get setupHomeRowsQuestion => 'ನಿಮ್ಮ ಸಾಲುಗಳು ಹೇಗೆ ಕಾಣಿಸಬೇಕು?';

  @override
  String get setupDetailQuestion =>
      'ಚಲನಚಿತ್ರ ಅಥವಾ ಸರಣಿಯನ್ನು ತೆರೆದಾಗ ಅದು ಹೇಗೆ ಕಾಣಿಸಬೇಕು?';

  @override
  String get setupTourQuestion =>
      'ಎಲ್ಲವೂ ಸಿದ್ಧವಾಗಿದೆ. ಇಲ್ಲಿರುವ ಇತರ ವೈಶಿಷ್ಟ್ಯಗಳು ಇವು.';

  @override
  String get setupPlaybackLanguages => 'ಪ್ಲೇಬ್ಯಾಕ್ ಭಾಷೆಗಳು';

  @override
  String get setupOptional => 'ಐಚ್ಛಿಕ';

  @override
  String get setupStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get setupStyleModern => 'ಮಾಡರ್ನ್';

  @override
  String get setupRowsClassicHint =>
      'ಕಾಂಪ್ಯಾಕ್ಟ್. ಪರದೆಯ ಮೇಲೆ ಒಮ್ಮೆಲೇ ಹೆಚ್ಚು ಸಾಲುಗಳು.';

  @override
  String get setupRowsModernHint => 'ಕೆಳಗೆ ಶೀರ್ಷಿಕೆಗಳಿರುವ ದೊಡ್ಡ ಕಾರ್ಡ್‌ಗಳು.';

  @override
  String get setupRowsCarouselHint =>
      'ಕೆಳಗೆ ದೊಡ್ಡ ವಿವರಗಳ ಫಲಕವಿರುವ ಪೋಸ್ಟರ್‌ಗಳು.';

  @override
  String get setupDetailClassicHint =>
      'ಎಲ್ಲವೂ ಒಂದೇ ಸಾಲಿನಲ್ಲಿ ಮಧ್ಯದಲ್ಲಿರುತ್ತದೆ.';

  @override
  String get setupDetailModernHint =>
      'ಪಾತ್ರವರ್ಗ ಮತ್ತು ಹೆಚ್ಚುವರಿಗಳ ಟ್ಯಾಬ್‌ಗಳೊಂದಿಗೆ ಸಿನಿಮೀಯ ಶೈಲಿ.';

  @override
  String get setupStyleSpotlight => 'ಸ್ಪಾಟ್‌ಲೈಟ್';

  @override
  String get setupDetailSpotlightHint =>
      'ಪ್ರಮುಖ ಚಿತ್ರಕ್ಕೆ ಆದ್ಯತೆ, ಪಾತ್ರವರ್ಗ ಮತ್ತು ಹೆಚ್ಚುವರಿ ವಿಷಯಗಳಿಗೆ ಪಾಪ್-ಅಪ್ ಕಾರ್ಡ್‌ಗಳು.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'ಪೂರ್ಣ ಪರದೆ, ಟ್ಯಾಬ್‌ಗಳ ಬದಲಿಗೆ ವಿಭಾಗಗಳು ಒಂದರ ಕೆಳಗೆ ಒಂದರಂತೆ ಇರುತ್ತವೆ.';

  @override
  String get setupStyleMinimalist => 'ಮಿನಿಮಲಿಸ್ಟ್';

  @override
  String get setupDetailMinimalistHint =>
      'ಆರ್ಟ್‌ವರ್ಕ್, ಒಂದು ಪ್ಲೇ ಬಟನ್ ಮತ್ತು ಸಂಚಿಕೆಗಳು.';

  @override
  String get setupStyleStage => 'ಸ್ಟೇಜ್';

  @override
  String get setupDetailStageHint =>
      'ಮುಂಭಾಗದಲ್ಲಿ ಪೋಸ್ಟರ್, ಅದರ ಕೆಳಗೆ ಪ್ಲೇ ಬಟನ್ ಮತ್ತು ಪಕ್ಕದಲ್ಲಿ ವಿವರಗಳು.';

  @override
  String get setupStylePremiere => 'ಪ್ರಥಮ ಪ್ರದರ್ಶನ';

  @override
  String get setupDetailPremiereHint =>
      'ಪೂರ್ಣ ಪರದೆಯ ಹಿನ್ನೆಲೆ ಚಿತ್ರದ ಮಧ್ಯದಲ್ಲಿ ಶೀರ್ಷಿಕೆ ಮತ್ತು ಉಳಿದೆಲ್ಲವೂ ಪುಟದ ಕೆಳಭಾಗದಲ್ಲಿ.';

  @override
  String get setupStyleQuickLook => 'ತ್ವರಿತ ನೋಟ';

  @override
  String get setupDetailQuickLookHint =>
      'ನೀವಿದ್ದ ಪರದೆಯ ಮೇಲೆಯೇ ಪ್ಲೇ ಮತ್ತು ಮೂಲ ಆಯ್ಕೆಗಳೊಂದಿಗೆ ತೆರೆಯುವ ಡ್ರಾಯರ್; ಒಮ್ಮೆ ಒತ್ತಿದರೆ ಪೂರ್ಣ ಪುಟ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get setupStyleFrost => 'ಫ್ರಾಸ್ಟ್';

  @override
  String get setupDetailFrostHint =>
      'ಮಸುಕಾದ ಚಿತ್ರದ ಮೇಲಿನ ಗಾಜಿನಂತಹ ವಿಂಡೋದಲ್ಲಿ ಶೀರ್ಷಿಕೆ ಮತ್ತು ಬಟನ್‌ಗಳ ಕೆಳಗೆ ಟ್ಯಾಬ್‌ಗಳು.';

  @override
  String get setupStyleMarquee => 'ಮಾರ್ಕಿ';

  @override
  String get setupDetailMarqueeHint =>
      'ಶೀರ್ಷಿಕೆಯ ಮೇಲೆ ಬೆಳಗುವ ಟ್ಯಾಬ್‌ಗಳು, ಪ್ಲೇ ಮಾಡಲು ಟಿಕೆಟ್ ಮತ್ತು ಪುಟದ ಪ್ರತಿಯೊಂದು ಭಾಗಕ್ಕೂ ಪ್ರತ್ಯೇಕ ಟ್ಯಾಬ್.';

  @override
  String get marqueeNowShowing => 'ಈಗ ಪ್ರದರ್ಶನದಲ್ಲಿ';

  @override
  String get marqueeDirectorsWriters => 'ನಿರ್ದೇಶಕರು ಮತ್ತು ಬರಹಗಾರರು';

  @override
  String get marqueePartOf => 'ಇದರ ಭಾಗ';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'ಸಂಚಿಕೆ $episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'ಈ ಸಾಧನದಲ್ಲಿ ಡೈರೆಕ್ಟ್ ಪ್ಲೇ';

  @override
  String get marqueeEpisodeDetails => 'ಸಂಚಿಕೆ ವಿವರಗಳು';

  @override
  String get marqueeOpenSeason => 'ಸೀಸನ್ ತೆರೆಯಿರಿ';

  @override
  String get marqueeNowReading => 'ಈಗ ಓದುತ್ತಿರುವುದು';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, ಪುಸ್ತಕ $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$count ರಲ್ಲಿ ಅಧ್ಯಾಯ $number';
  }

  @override
  String get marqueePerson => 'ವ್ಯಕ್ತಿ';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಶೀರ್ಷಿಕೆಗಳಲ್ಲಿ',
      one: '1 ಶೀರ್ಷಿಕೆಯಲ್ಲಿ',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'ಶೀಘ್ರದಲ್ಲೇ ಬರಲಿದೆ';

  @override
  String get marqueeNotInLibrary => 'ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿ ಇಲ್ಲ';

  @override
  String marqueeRequestedOn(String date) {
    return '$date ರಂದು ವಿನಂತಿಸಲಾಗಿದೆ';
  }

  @override
  String get marqueeArtist => 'ಕಲಾವಿದರು';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಐಟಂಗಳು',
      one: '1 ಐಟಂ',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಚಲನಚಿತ್ರಗಳು',
      one: '1 ಚಲನಚಿತ್ರ',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$count ರಲ್ಲಿ $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿ $count';
  }

  @override
  String get marqueeDirectPlayNo => 'ಈ ಸಾಧನದಲ್ಲಿ ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಆಗುತ್ತದೆ';

  @override
  String get setupNavbarStyleQuestion => 'ಕೆಳಗಿನ ಬಾರ್ ಹೇಗೆ ಕಾಣಿಸಬೇಕು?';

  @override
  String get setupTopNavbarStyleQuestion => 'ಮೇಲಿನ ಬಾರ್ ಹೇಗೆ ಕಾಣಿಸಬೇಕು?';

  @override
  String get setupSidebarStyleQuestion => 'ಸೈಡ್‌ಬಾರ್ ಹೇಗೆ ಕಾಣಿಸಬೇಕು?';

  @override
  String get setupNavbarStyleDockHint =>
      'ಪ್ರತಿ ಟ್ಯಾಬ್ ಕೆಳಗೆ ಲೇಬಲ್‌ಗಳಿರುವ ಫ್ಲೋಟಿಂಗ್ ಪಿಲ್.';

  @override
  String get setupNavbarStyleSplitHint =>
      'ಹುಡುಕಾಟಕ್ಕೆ ಪ್ರತ್ಯೇಕ ಬಟನ್ ಇರುತ್ತದೆ, ಮತ್ತು ನೀವು ಸ್ಕ್ರೋಲ್ ಮಾಡುವಾಗ ಬಾರ್ ಚಿಕ್ಕದಾಗುತ್ತದೆ.';

  @override
  String get setupNavbarStyleStripHint =>
      'ಕೆಳಗಿನ ಅಂಚಿನುದ್ದಕ್ಕೂ ಇರುವ ಪೂರ್ಣ-ಅಗಲದ ಬಾರ್.';

  @override
  String get setupPickALook => 'ನೋಟವನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get setupTourMoreHeader =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಇನ್ನೂ ಹೆಚ್ಚಿನವು ಕಾಯುತ್ತಿವೆ';

  @override
  String get setupTourBulletRequests => 'Seerr ವಿನಂತಿಗಳು';

  @override
  String get setupTourBulletThemes => 'ಕಸ್ಟಮ್ ಥೀಮ್‌ಗಳು';

  @override
  String get setupTourBulletDownloads => 'ಆಫ್‌ಲೈನ್ ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get setupTourBulletMore => 'ಮತ್ತು ಇನ್ನೂ ಹಲವಾರು';

  @override
  String setupStepOf(int current, int total) {
    return '$total ರಲ್ಲಿ ಹಂತ $current';
  }

  @override
  String get setupCurrent => 'ಪ್ರಸ್ತುತ';

  @override
  String get setupMoonbaseTitle => 'ನಿಮ್ಮ ಸರ್ವರ್‌ಗೆ Moonbase ಸೇರಿಸಿ';

  @override
  String get setupMoonbaseHint =>
      'Moonfin ನ ಇನ್ನಷ್ಟು ವೈಶಿಷ್ಟ್ಯಗಳನ್ನು ತೆರೆಯುವ ಉಚಿತ ಸರ್ವರ್ ಪ್ಲಗಿನ್';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase ಉಚಿತವಾಗಿದ್ದು, ನಿಮ್ಮ ಸರ್ವರ್‌ನಲ್ಲಿ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತದೆ. ಇದರಿಂದ Moonfin ಗೆ ಈ ಕೆಳಗಿನವು ಲಭ್ಯವಾಗುತ್ತವೆ:';

  @override
  String get setupMoonbaseAskAdmin =>
      'ಸರ್ವರ್ ಅಡ್ಮಿನ್ ಮಾತ್ರ ಇದನ್ನು ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಬಹುದು. ಅವರಿಗೆ ಈ ಲಿಂಕ್ ಕಳುಹಿಸಿ.';

  @override
  String get setupMoonbaseManualSteps =>
      'ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಲು ನಿಮ್ಮ ಸರ್ವರ್‌ನಲ್ಲಿ ಕೆಲವು ಹಂತಗಳು ಬೇಕಾಗುತ್ತವೆ. ಅವೆಲ್ಲವೂ ಈ ಲಿಂಕ್‌ನಲ್ಲಿವೆ.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಲಾಗುತ್ತಿದೆ...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase ಇನ್‌ಸ್ಟಾಲ್ ಆಗಿದೆ. ಸರ್ವರ್ ರೀಸ್ಟಾರ್ಟ್ ಆದಾಗ ಇದು ಸಕ್ರಿಯವಾಗುತ್ತದೆ, ಇದರಿಂದ ಈಗ ಪ್ಲೇ ಆಗುತ್ತಿರುವುದು ನಿಲ್ಲುತ್ತದೆ.';

  @override
  String get setupMoonbaseRestarting =>
      'ಸರ್ವರ್ ಮರುಪ್ರಾರಂಭವಾಗುತ್ತಿದೆ. ಅದು ಮರಳಿ ಬಂದ ನಂತರ Moonbase ಆನ್ ಆಗುತ್ತದೆ.';

  @override
  String get moonbaseFeatureSync => 'ನಿಮ್ಮ ಸಾಧನಗಳ ನಡುವೆ ಸಿಂಕ್ ಆದ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get moonbaseFeatureRatings =>
      'ಹೆಚ್ಚುವರಿ ರೇಟಿಂಗ್‌ಗಳು ಮತ್ತು TMDB ವಿಮರ್ಶೆಗಳು';

  @override
  String get moonbaseFeatureRows => 'ನಿಮ್ಮ ಮೆಚ್ಚಿನ ಪಟ್ಟಿಗಳಿಂದ ಕಸ್ಟಮ್ ಸಾಲುಗಳು';

  @override
  String get moonbaseFeatureGames =>
      'ಸಿಂಕ್ ಮಾಡಿದ ಸೇವ್‌ಗಳೊಂದಿಗೆ ರೆಟ್ರೋ ಗೇಮ್‌ಗಳು';

  @override
  String get moonbaseFeatureCalendar => 'ಮುಂಬರುವವುಗಳ ಕ್ಯಾಲೆಂಡರ್';

  @override
  String get moonbaseFeatureCollections => 'ಪ್ರತಿ ಸಂಗ್ರಹಕ್ಕೆ ನಿಮ್ಮದೇ ಆದ ಕ್ರಮ';

  @override
  String get moonbaseFeatureMessages => 'ನಿಮ್ಮ ಸರ್ವರ್ ಅಡ್ಮಿನ್‌ನಿಂದ ಸಂದೇಶಗಳು';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. $error';
  }

  @override
  String get setupTvHint =>
      'ಪೂರ್ವವೀಕ್ಷಣೆಗೆ ಮೇಲಕ್ಕೆ ಮತ್ತು ಕೆಳಕ್ಕೆ · ಆಯ್ಕೆಮಾಡಲು OK · ಬಿಟ್ಟುಬಿಡಲು ಎರಡು ಬಾರಿ ಹಿಂದೆ ಒತ್ತಿ';

  @override
  String get setupNavbarTopHint => 'ಪರದೆಯ ಮೇಲ್ಭಾಗದಲ್ಲಿ ಟ್ಯಾಬ್‌ಗಳು.';

  @override
  String get setupNavbarLeftHint => 'ಎಡಭಾಗದಲ್ಲಿ ಐಕಾನ್‌ಗಳ ತೆಳುವಾದ ಪಟ್ಟಿ.';

  @override
  String get setupNavbarBottomHint =>
      'ನಿಮ್ಮ ಹೆಬ್ಬೆರಳಿಗೆ ಸುಲಭವಾಗಿ ಸಿಗುವಂತೆ, ಕೆಳಗಿನ ಅಂಚಿನಲ್ಲಿರುವ ಟ್ಯಾಬ್‌ಗಳು.';

  @override
  String get setupMediaBarMoonfinHint =>
      'ಮೇಲೆ ಶೀರ್ಷಿಕೆ, ವಿವರಗಳು ಮತ್ತು ಸಾರಾಂಶ ಇರುವ ವಿಶಾಲ ಚಿತ್ರ.';

  @override
  String get setupMediaBarMakdHint => 'ದೊಡ್ಡ ಶೀರ್ಷಿಕೆ ಲೋಗೋ ಇರುವ ವಿಶಾಲ ಚಿತ್ರ.';

  @override
  String get setupMediaBarBookshelfHint =>
      'ಪುಸ್ತಕಗಳಂತೆ ಶೆಲ್ಫ್‌ನಲ್ಲಿ ಜೋಡಿಸಿದ ಶೀರ್ಷಿಕೆಗಳು, ಪ್ರಮುಖ ಶೀರ್ಷಿಕೆಯು ಮುಂಭಾಗಕ್ಕೆ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get setupMediaBarGalleryHint =>
      'ಪ್ರಮುಖ ಶೀರ್ಷಿಕೆಯು ತೆರೆದಂತೆ ಕಾಣುತ್ತದೆ, ಅದರ ಪಕ್ಕದಲ್ಲಿ ಮುಂದಿನ ಕೆಲವು ಶೀರ್ಷಿಕೆಗಳು ಸಾಲಾಗಿ ಇರುತ್ತವೆ.';

  @override
  String get setupMediaBarBannerHint =>
      'ನಿಮ್ಮ ಸಾಲುಗಳ ಮೇಲೆ ಚಿಕ್ಕ ಬ್ಯಾನರ್ ಇರುತ್ತದೆ, ಇದರಿಂದ ಪರದೆಯ ಮೇಲೆ ಇನ್ನಷ್ಟು ಸಾಲುಗಳು ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get setupMediaBarAyaHint =>
      'ಫ್ರೇಮ್ ಮಾಡಿದ ಪ್ಯಾನೆಲ್‌ನಲ್ಲಿ ಮೊದಲು ಆರ್ಟ್‌ವರ್ಕ್, ಅದರ ಕೆಳಗೆಯೇ ನಿಮ್ಮ ಸಾಲುಗಳು.';

  @override
  String get setupMediaBarOffHint =>
      'ವಿಶೇಷ ವಿಭಾಗವಿಲ್ಲ. ಮುಖಪುಟ ನೇರವಾಗಿ ನಿಮ್ಮ ಸಾಲುಗಳೊಂದಿಗೆ ತೆರೆಯುತ್ತದೆ.';

  @override
  String get runSetupAgain => 'ಸೆಟಪ್ ಮತ್ತೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get serverMessages => 'ಸಂದೇಶಗಳು';

  @override
  String get serverMessagesEmpty =>
      'ನಿಮ್ಮ ಸರ್ವರ್‌ನಿಂದ ಇನ್ನೂ ಯಾವುದೇ ಸಂದೇಶಗಳಿಲ್ಲ';

  @override
  String get serverMessagesMarkAllRead => 'ಎಲ್ಲವನ್ನೂ ಓದಲಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get serverMessagesShowButton => 'ಸಂದೇಶಗಳ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'ನಿಮ್ಮ ಸರ್ವರ್ ನಿರ್ವಾಹಕರು ಕಳುಹಿಸಿದ ಸಂದೇಶಗಳಿಗಾಗಿ ಮೆನುವಿಗೆ ಬಟನ್ ಸೇರಿಸುತ್ತದೆ';

  @override
  String get showBookDiscoverTab => 'ಪುಸ್ತಕ ಲೈಬ್ರರಿ ಅನ್ವೇಷಣೆ ತೋರಿಸಿ';

  @override
  String get showBookDiscoverTabDescription =>
      'ನಿಮ್ಮ ಪುಸ್ತಕ ಮತ್ತು ಆಡಿಯೋಬುಕ್ ಲೈಬ್ರರಿಗಳಲ್ಲಿ Open Library ಮತ್ತು LibriVox ಶೀರ್ಷಿಕೆಗಳನ್ನು ಬ್ರೌಸ್ ಮಾಡಿ';

  @override
  String get bookFoldersAsSeries => 'ಪುಸ್ತಕ ಫೋಲ್ಡರ್‌ಗಳನ್ನು ಸರಣಿಗಳೆಂದು ಪರಿಗಣಿಸಿ';

  @override
  String get bookFoldersAsSeriesDescription =>
      'ಪ್ರತ್ಯೇಕ ಪುಸ್ತಕಗಳ ಮೆಟಾಡೇಟಾ ಬದಲಿಗೆ ಪುಸ್ತಕಗಳಿರುವ ಫೋಲ್ಡರ್‌ಗಳನ್ನು ಸರಣಿಯಾಗಿ ಪರಿಗಣಿಸಿ';

  @override
  String get autoDownloadNewEpisodes => 'ಹೊಸ ಸಂಚಿಕೆಗಳನ್ನು ಸ್ವಯಂ-ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get autoDownloadStop => 'ಸ್ವಯಂ-ಡೌನ್‌ಲೋಡ್ ನಿಲ್ಲಿಸಿ';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ಒಮ್ಮೆಗೆ ಗರಿಷ್ಠ $count ನೋಡದ ಸಂಚಿಕೆಗಳು ಇರುವಂತೆ ಹೊಸ ಸಂಚಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡುತ್ತದೆ',
      one: 'ಒಮ್ಮೆಗೆ ಗರಿಷ್ಠ 1 ನೋಡದ ಸಂಚಿಕೆ ಇರುವಂತೆ ಹೊಸ ಸಂಚಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡುತ್ತದೆ',
      zero: 'ಪ್ರತಿ ಹೊಸ ಸಂಚಿಕೆಯನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡುತ್ತದೆ',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'ಆನ್ • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಿದ ಗುಣಮಟ್ಟಗಳು Moonfin ತೆರೆದಿರುವಾಗ ಮಾತ್ರ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತವೆ. ಮೂಲ ಗುಣಮಟ್ಟ ಹಿನ್ನೆಲೆಯಲ್ಲಿಯೂ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತದೆ.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಮಾಡಿದ ಡೌನ್‌ಲೋಡ್‌ಗಳಿಗೆ ಅಡೆತಡೆಯಾದರೆ ಪುನರಾರಂಭಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ, ಅವು ಮೊದಲಿನಿಂದ ಪ್ರಾರಂಭವಾಗುತ್ತವೆ. ಮೂಲ ಗುಣಮಟ್ಟವನ್ನು ಪುನರಾರಂಭಿಸಬಹುದು.';

  @override
  String get autoDownloadForegroundOnly =>
      'Moonfin ತೆರೆದಿರುವಾಗ ಮಾತ್ರ ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತದೆ';

  @override
  String get autoDownloadQualityTitle => 'ಸ್ವಯಂ-ಡೌನ್‌ಲೋಡ್ ಗುಣಮಟ್ಟ';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title ಗಾಗಿ ಸ್ವಯಂ-ಡೌನ್‌ಲೋಡ್ ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title ಗಾಗಿ ಸ್ವಯಂ-ಡೌನ್‌ಲೋಡ್ ನಿಲ್ಲಿಸಲಾಗಿದೆ';
  }

  @override
  String get smartDownloadsSection => 'ಸ್ಮಾರ್ಟ್ ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get smartDownloadsEnable => 'ಮುಂದಿನ ಸಂಚಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get smartDownloadsEnableDescription =>
      'ಯಾವುದೇ ಸಾಧನದಲ್ಲಿ ನೀವು ಒಂದು ಸಂಚಿಕೆಯನ್ನು ನೋಡಿ ಮುಗಿಸಿದಾಗ, Moonfin ಮುಂದಿನ ಸಂಚಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡುತ್ತದೆ. ಅದು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಸಂಚಿಕೆಗಳನ್ನು ನೋಡಿದ ನಂತರ ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get smartDownloadsKeepReady =>
      'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ ಇರಿಸಿಕೊಳ್ಳಬೇಕಾದ ಸಂಚಿಕೆಗಳು';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಮುಂದಿನ $count ಸಂಚಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ ಇರಿಸುತ್ತದೆ',
      one: 'ಮುಂದಿನ ಸಂಚಿಕೆಯನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ ಇರಿಸುತ್ತದೆ',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'ಈಗಾಗಲೇ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಸಂಚಿಕೆಗಳು ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿಯೇ ಇರುತ್ತವೆ. ಹೊಸ ಸಂಖ್ಯೆಯು ಮುಂದಿನ ಡೌನ್‌ಲೋಡ್‌ಗಳಿಗೆ ಅನ್ವಯಿಸುತ್ತದೆ.';

  @override
  String get autoDownloadSection => 'ಸ್ವಯಂಚಾಲಿತ ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get autoDownloadEnable => 'ಸ್ವಯಂಚಾಲಿತ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';

  @override
  String get autoDownloadEnableSubtitle =>
      'ನೀವು ಅನುಸರಿಸುವ ಸರಣಿಗಳ ಹೊಸ ಸಂಚಿಕೆಗಳನ್ನು ಡೌನ್‌ಲೋಡ್ ಮಾಡುತ್ತದೆ. ಈಗಿರುವ ಸಂಚಿಕೆಗಳನ್ನು ನೀವೇ ಸ್ವತಃ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿಕೊಳ್ಳಬಹುದು.';

  @override
  String get autoDownloadKeepUnwatched => 'ನೋಡದ ಸಂಚಿಕೆಗಳನ್ನು ಉಳಿಸಿಕೊಳ್ಳಿ';

  @override
  String get autoDownloadKeepAll => 'ಎಲ್ಲಾ';

  @override
  String get autoDownloadDelete => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಸಂಚಿಕೆಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'ನೀವು ಅನುಸರಿಸುವ ಸರಣಿಗಳಿಗಾಗಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಸಂಚಿಕೆಗಳನ್ನು ನೋಡಿದ ನಂತರ ಯಾವಾಗ ತೆಗೆದುಹಾಕಬೇಕು';

  @override
  String get removeWatchedDownloads => 'ನೋಡಿದ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ತೆಗೆದುಹಾಕಿ';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'ನೀವೇ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಸಂಚಿಕೆಗಳು ಮತ್ತು ಚಲನಚಿತ್ರಗಳನ್ನು ಯಾವಾಗ ತೆಗೆದುಹಾಕಬೇಕು. ಇದನ್ನು ಆನ್ ಮಾಡಿದ ನಂತರ ನೋಡುವವುಗಳನ್ನು ಮಾತ್ರ ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ';

  @override
  String get removeWatchedAsk => 'ನನ್ನನ್ನು ಕೇಳಿ';

  @override
  String get deleteFinishedDownloadTitle => 'ಈ ಡೌನ್‌ಲೋಡ್ ಅನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'ನೀವು $title ನೋಡಿ ಮುಗಿಸಿದ್ದೀರಿ. ಸ್ಥಳ ಖಾಲಿ ಮಾಡಲು ಇದರ ಡೌನ್‌ಲೋಡ್ ಅನ್ನು ಅಳಿಸಿ, ಅಥವಾ ಉಳಿಸಿಕೊಂಡು ಮತ್ತೆ ಕೇಳುವುದನ್ನು ನಿಲ್ಲಿಸಿ.';
  }

  @override
  String get notNow => 'ಈಗ ಬೇಡ';

  @override
  String get keepDownloaded => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ ಉಳಿಸಿಕೊಳ್ಳಿ';

  @override
  String get keepDownloadedSubtitle =>
      'ನೋಡಿದ ನಂತರ ಇದನ್ನು ಎಂದಿಗೂ ಸ್ವಯಂಚಾಲಿತವಾಗಿ ತೆಗೆದುಹಾಕಬೇಡಿ';

  @override
  String get autoDownloadDeleteNever => 'ಎಂದಿಗೂ ಇಲ್ಲ';

  @override
  String get autoDownloadDeleteImmediately => 'ನೋಡಿದ ತಕ್ಷಣ';

  @override
  String get autoDownloadDeleteAfterDay => 'ನೋಡಿದ 1 ದಿನದ ನಂತರ';

  @override
  String get autoDownloadDeleteAfterWeek => 'ನೋಡಿದ 1 ವಾರದ ನಂತರ';

  @override
  String get autoDownloadBackgroundRefresh => 'ಹಿನ್ನೆಲೆಯಲ್ಲಿ ಪರಿಶೀಲಿಸಿ';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin ಮುಚ್ಚಿರುವಾಗ ನಿಯತಕಾಲಿಕವಾಗಿ ಹೊಸ ಸಂಚಿಕೆಗಳಿಗಾಗಿ ಪರಿಶೀಲಿಸಲು ಸಿಸ್ಟಂಗೆ ಅನುಮತಿಸಿ';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin ಗಾಗಿ ಹಿನ್ನೆಲೆ ಆಪ್ ರಿಫ್ರೆಶ್ ನಿಷ್ಕ್ರಿಯಗೊಂಡಿದೆ. ಇದನ್ನು iOS ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಸಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ Moonfin ಗಾಗಿ ಹಿನ್ನೆಲೆ ಬಳಕೆಯನ್ನು ನಿರ್ಬಂಧಿಸಲಾಗಿದೆ.';

  @override
  String get autoDownloadCheckNow => 'ಈಗಲೇ ಪರಿಶೀಲಿಸಿ';

  @override
  String get autoDownloadChecking => 'ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get autoDownloadNeverChecked => 'ಇನ್ನೂ ಪರಿಶೀಲಿಸಿಲ್ಲ';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued ಸಂಚಿಕೆಗಳು ಸರತಿಯಲ್ಲಿವೆ',
      one: '1 ಸಂಚಿಕೆ ಸರತಿಯಲ್ಲಿದೆ',
      zero: 'ಹೊಸದೇನೂ ಇಲ್ಲ',
    );
    return 'ಕೊನೆಯ ಪರಿಶೀಲನೆ $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'ಕೊನೆಯ ಪರಿಶೀಲನೆ $when ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'ಅನುಸರಿಸುತ್ತಿರುವ ಸರಣಿಗಳು';

  @override
  String get autoDownloadNoSubscriptions =>
      'ಸರಣಿಯನ್ನು ತೆರೆಯಿರಿ ಮತ್ತು ಅದರ ಡೌನ್‌ಲೋಡ್ ಮೆನುವಿನಿಂದ \"ಹೊಸ ಸಂಚಿಕೆಗಳನ್ನು ಸ್ವಯಂ-ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ\" ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get autoDownloadRemove => 'ಅನುಸರಿಸುವುದನ್ನು ನಿಲ್ಲಿಸಿ';

  @override
  String get autoDownloadStorageFull => 'ಸಾಕಷ್ಟು ಸ್ಟೋರೇಜ್ ಇಲ್ಲ';

  @override
  String get autoDownloadWaitingForWifi => 'ವೈ-ಫೈಗಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get downloadNotificationRunning => 'ಡೌನ್‌ಲೋಡ್ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ ($done/$total)';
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
      other: 'ಡೌನ್‌ಲೋಡ್‌ಗಳು ಪೂರ್ಣಗೊಂಡಿವೆ',
      one: 'ಡೌನ್‌ಲೋಡ್ ಪೂರ್ಣಗೊಂಡಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name ಆಫ್‌ಲೈನ್‌ಗಾಗಿ ಉಳಿಸಲಾಗಿದೆ';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಆಫ್‌ಲೈನ್‌ಗಾಗಿ $count ಐಟಂಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ',
      one: 'ಆಫ್‌ಲೈನ್‌ಗಾಗಿ 1 ಐಟಂ ಉಳಿಸಲಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಂಚಿಕೆಗಳು',
      one: '1 ಸಂಚಿಕೆ',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'ಡೌನ್‌ಲೋಡ್ ವಿಫಲವಾಗಿದೆ';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'ರಿಮೋಟ್ ಸಂದೇಶ';

  @override
  String get serverMessagesNotificationReceived => 'ಸಂದೇಶ ಸ್ವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get downloadStorageLimitReached =>
      'ಸ್ಟೋರೇಜ್ ಮಿತಿ ತಲುಪಿದೆ. ಸ್ಥಳ ಖಾಲಿ ಮಾಡಿ ಅಥವಾ ಮಿತಿಯನ್ನು ಹೆಚ್ಚಿಸಿ.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'ಸಾಕಷ್ಟು ಸ್ಟೋರೇಜ್ ಇಲ್ಲ: $needed ಅಗತ್ಯವಿದೆ, $free ಖಾಲಿಯಿದೆ';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'ಹೊಸ ಸಂಚಿಕೆಗಳಿಗೆ ಸಾಕಷ್ಟು ಸ್ಟೋರೇಜ್ ಇಲ್ಲ';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಂಚಿಕೆಗಳು ಸ್ಥಳಾವಕಾಶಕ್ಕಾಗಿ ಕಾಯುತ್ತಿವೆ.',
      one: '$name ಗೆ $size ಅಗತ್ಯವಿದೆ.',
    );
    return '$_temp0 ಸ್ಥಳಾವಕಾಶ ತೆರವುಗೊಳಿಸಿ ಅಥವಾ ಡೌನ್‌ಲೋಡ್ ಮಿತಿಯನ್ನು ಹೆಚ್ಚಿಸಿ.';
  }

  @override
  String get pageTransitions => 'ಪುಟ ಪರಿವರ್ತನೆಗಳು';

  @override
  String get pageTransitionsSubtitle =>
      'ಪುಟಗಳ ನಡುವೆ ಬದಲಾಯಿಸುವಾಗ ಫೇಡ್ ಆಗುವ ಸಮಯವನ್ನು ಹೊಂದಿಸುತ್ತದೆ';

  @override
  String get navigationSpeed => 'ನ್ಯಾವಿಗೇಷನ್ ವೇಗ';

  @override
  String get navigationSpeedSubtitle =>
      'ಐಟಂಗಳು ಮತ್ತು ಸಾಲುಗಳ ನಡುವೆ ಫೋಕಸ್ ಸೂಚಕ ಎಷ್ಟು ವೇಗವಾಗಿ ಚಲಿಸುತ್ತದೆ ಎಂಬುದನ್ನು ಹೊಂದಿಸುತ್ತದೆ';

  @override
  String get modernCardsTransitionSpeed => 'ಆಧುನಿಕ ಕಾರ್ಡ್‌ಗಳ ಪರಿವರ್ತನೆ ವೇಗ';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'ಫೋಕಸ್ ಆದ ಆಧುನಿಕ ಕಾರ್ಡ್‌ಗಳು ವಿಸ್ತರಿಸುವಾಗಿನ ಅನಿಮೇಷನ್ ವೇಗವನ್ನು ಸರಿಹೊಂದಿಸುತ್ತದೆ';

  @override
  String get animationSpeedExtraSlow => 'ಅತಿ ನಿಧಾನ';

  @override
  String get animationSpeedSlow => 'ನಿಧಾನ';

  @override
  String get animationSpeedMedium => 'ಮಧ್ಯಮ';

  @override
  String get animationSpeedFast => 'ವೇಗ';

  @override
  String get animationSpeedOff => 'ಆಫ್';

  @override
  String get pageTransitionFadeNone => 'ಫೇಡ್ ಇಲ್ಲ';

  @override
  String get pageTransitionFadeShort => 'ಸಣ್ಣ ಫೇಡ್';

  @override
  String get pageTransitionFadeMedium => 'ಮಧ್ಯಮ ಫೇಡ್';

  @override
  String get pageTransitionFadeLong => 'ದೀರ್ಘ ಫೇಡ್';

  @override
  String get siriRemoteSwipeSensitivity => 'ಟಚ್‌ಪ್ಯಾಡ್ ಸ್ವೈಪ್ ಸಂವೇದನೆ';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote ಟಚ್‌ಪ್ಯಾಡ್‌ನಲ್ಲಿ ಪ್ರತಿ ಸ್ವೈಪ್‌ಗೆ ಫೋಕಸ್ ಎಷ್ಟು ದೂರ ಚಲಿಸುತ್ತದೆ';

  @override
  String get appleTvHomeScreen => 'Apple TV ಮುಖಪುಟ';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Apple TV ಮುಖಪುಟದಲ್ಲಿ Moonfin ಐಕಾನ್ ಆಯ್ಕೆಮಾಡಿದಾಗ, ಅದರ ಮೇಲೆ ಏನು ತೋರಿಸಬೇಕು ಎಂಬುದನ್ನು ನಿರ್ಧರಿಸುತ್ತದೆ. ಈ ಸೆಟ್ಟಿಂಗ್ ಈ ಸಾಧನದಲ್ಲಿಯೇ ಉಳಿಯುತ್ತದೆ.';

  @override
  String get topShelfLatestMedia => 'ಇತ್ತೀಚಿನ ಮಾಧ್ಯಮ';

  @override
  String get topShelfAppBanner => 'Moonfin ಬ್ಯಾನರ್';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'ವೀಡಿಯೊವನ್ನು Dynamic Island ನಿಂದ ದೂರವಿಡಿ';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'ಲ್ಯಾಂಡ್‌ಸ್ಕೇಪ್‌ನಲ್ಲಿ ಕ್ಯಾಮೆರಾ ಭಾಗವು ಪರದೆಯ ಒಂದು ಅಂಚನ್ನು ಮುಚ್ಚುತ್ತದೆ. ಇದು ಚಿತ್ರವನ್ನು ಅದರಿಂದ ದೂರವಿಡುತ್ತದೆ; ಅಷ್ಟು ಅಗಲವಾದ ವೀಡಿಯೊಗಳಿಗೆ ಮಾತ್ರ ಇದು ಬದಲಾವಣೆ ತರುತ್ತದೆ.';

  @override
  String get bottomNavbarStyle => 'ಕೆಳಗಿನ ಬಾರ್ ಶೈಲಿ';

  @override
  String get bottomNavbarStyleDock => 'ಡಾಕ್';

  @override
  String get bottomNavbarStyleSplit => 'ಸ್ಪ್ಲಿಟ್';

  @override
  String get bottomNavbarStyleStrip => 'ಸ್ಟ್ರಿಪ್';

  @override
  String get bottomNavbarTabs => 'ಕೆಳಗಿನ ಬಾರ್ ಟ್ಯಾಬ್‌ಗಳು';

  @override
  String get bottomNavbarTabsDescription =>
      '\'ಮುಖಪುಟ\' ಮತ್ತು \'ನೀವು\' ನಡುವೆ ಗರಿಷ್ಠ 3 ಟ್ಯಾಬ್‌ಗಳನ್ನು ಪಿನ್ ಮಾಡಿ. ಉಳಿದವೆಲ್ಲವೂ ಕೆಳಗಿನ ನ್ಯಾವ್‌ಬಾರ್ ಹಬ್‌ನಲ್ಲಿರುತ್ತವೆ.';

  @override
  String get bottomNavbarTabsAutomatic => 'ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get bottomNavbarTabsPinned => 'ಪಿನ್ ಮಾಡಿದವು';

  @override
  String get bottomNavbarTabsAvailable => 'ಲಭ್ಯವಿದೆ';

  @override
  String get bottomNavbarTabsReset => 'ಸ್ವಯಂಚಾಲಿತಕ್ಕೆ ಮರುಹೊಂದಿಸಿ';

  @override
  String get bottomNavbarTabsLimit =>
      'ನೀವು ಗರಿಷ್ಠ 3 ಟ್ಯಾಬ್‌ಗಳನ್ನು ಪಿನ್ ಮಾಡಬಹುದು. ಇನ್ನೊಂದನ್ನು ಪಿನ್ ಮಾಡಲು ಒಂದನ್ನು ತೆಗೆದುಹಾಕಿ.';

  @override
  String get bottomNavbarTabTurnedOff => 'ಬಟನ್‌ಗಳು ವಿಭಾಗದಲ್ಲಿ ಆಫ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get bottomNavbarSplitSearchNote =>
      'ಸ್ಪ್ಲಿಟ್ ಶೈಲಿಯಲ್ಲಿ, ಹುಡುಕಾಟಕ್ಕೆ ಯಾವಾಗಲೂ ಪ್ರತ್ಯೇಕ ಬಟನ್ ಇರುತ್ತದೆ.';

  @override
  String get bottomNavbarButtonsNote =>
      'ಕೆಳಗಿನ ನ್ಯಾವ್‌ಬಾರ್ ಹಬ್‌ನಲ್ಲಿ ಏನು ಕಾಣಿಸಬೇಕು ಮತ್ತು ಕೆಳಗಿನ ಬಾರ್‌ಗೆ ಯಾವ ಟ್ಯಾಬ್‌ಗಳನ್ನು ಪಿನ್ ಮಾಡಬಹುದು ಎಂಬುದನ್ನು ಇವು ನಿರ್ಧರಿಸುತ್ತವೆ. ಈಗಾಗಲೇ ಬಾರ್‌ನಲ್ಲಿರುವ ಟ್ಯಾಬ್‌ಗಳನ್ನು ಇಲ್ಲಿ ಪಟ್ಟಿ ಮಾಡಲಾಗಿಲ್ಲ.';

  @override
  String get navYou => 'ನೀವು';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode ಬಿಟ್ಟುಬಿಡುವ ಬಟನ್';

  @override
  String get cinemaSkipPrerollsDescription =>
      'ಸಿನಿಮಾ ಮೋಡ್ ಟ್ರೇಲರ್‌ಗಳು, ಜಾಹೀರಾತುಗಳು ಮತ್ತು ಇತರ ಆರಂಭಿಕ ಕ್ಲಿಪ್‌ಗಳ ಸಮಯದಲ್ಲಿ ಬಿಟ್ಟುಬಿಡಿ ಬಟನ್ ತೋರಿಸಿ.';

  @override
  String get detailsPage => 'ವಿವರಗಳ ಪುಟ';

  @override
  String get storageAndDownloads => 'ಸ್ಟೋರೇಜ್ ಮತ್ತು ಡೌನ್‌ಲೋಡ್‌ಗಳು';

  @override
  String get integrations => 'ಏಕೀಕರಣಗಳು';

  @override
  String get settingsSync => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಸಿಂಕ್';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase ಪ್ಲಗಿನ್ ಸಿಂಕ್ ಮತ್ತು ಕಸ್ಟಮೈಸೇಶನ್ ಪ್ರೊಫೈಲ್‌ಗಳು';

  @override
  String get navigationBar => 'ನ್ಯಾವಿಗೇಶನ್ ಬಾರ್';

  @override
  String get homeRows => 'ಸಾಲುಗಳು';

  @override
  String get arrangeRows => 'ಸಾಲುಗಳನ್ನು ಜೋಡಿಸಿ';

  @override
  String get arrangeRowsSubtitle =>
      'ಸಾಲುಗಳನ್ನು ಆನ್/ಆಫ್ ಮಾಡಿ ಮತ್ತು ಎಡ-ಬಲ ಬಳಸಿ ಅವುಗಳನ್ನು ಸರಿಸಿ';

  @override
  String get homeRowsSubtitle =>
      'ಸಾಲುಗಳನ್ನು ಆನ್ ಅಥವಾ ಆಫ್ ಮಾಡಿ ಮತ್ತು ಅವುಗಳ ಕ್ರಮವನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get rowOptions => 'ಸಾಲಿನ ಆಯ್ಕೆಗಳು';

  @override
  String get rowOptionsSubtitle => 'ಪ್ರತಿ ಸಾಲಿನ ವಿಂಗಡಣೆ ಮತ್ತು ವಿಷಯ';

  @override
  String get imageTypePerRow => 'ಪ್ರತಿ ಸಾಲಿಗೆ ಚಿತ್ರದ ಪ್ರಕಾರ';

  @override
  String get externalSources => 'ಬಾಹ್ಯ ಮೂಲಗಳು';

  @override
  String get qualityAndDecoding => 'ಗುಣಮಟ್ಟ ಮತ್ತು ಡಿಕೋಡಿಂಗ್';

  @override
  String get qualityAndDecodingSubtitle =>
      'ಬಿಟ್‌ರೇಟ್, ರೆಸಲ್ಯೂಶನ್, ಡಿಕೋಡಿಂಗ್, HDR ಮತ್ತು Dolby Vision';

  @override
  String get skippingAndAutoplay => 'ಬಿಟ್ಟುಬಿಡುವುದು ಮತ್ತು ಆಟೋಪ್ಲೇ';

  @override
  String get advancedPlayback => 'ಸುಧಾರಿತ ಪ್ಲೇಬ್ಯಾಕ್';

  @override
  String get advancedPlaybackSubtitle =>
      'ಪ್ಲೇಯರ್ ರೂಟಿಂಗ್, ಬಾಹ್ಯ ಪ್ಲೇಯರ್‌ಗಳು ಮತ್ತು mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'ಬಾಹ್ಯ ಪ್ಲೇಯರ್‌ನಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಸ್ಟ್ರೀಮ್: ಹೆಚ್ಚಿನ ಗುಣಮಟ್ಟ (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಸ್ಟ್ರೀಮ್: ಮಧ್ಯಮ ಗುಣಮಟ್ಟ (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'ಟ್ರಾನ್ಸ್‌ಕೋಡ್ ಸ್ಟ್ರೀಮ್: ಕಡಿಮೆ ಗುಣಮಟ್ಟ (480p)';

  @override
  String get settingsAccountSubtitle =>
      'ಸೈನ್ ಇನ್, PIN ಕೋಡ್, ಮಕ್ಕಳ ಮೋಡ್, ಪೋಷಕರ ನಿಯಂತ್ರಣಗಳು ಮತ್ತು ಸೆಟ್ಟಿಂಗ್‌ಗಳ ಸಿಂಕ್';

  @override
  String get settingsGeneralSubtitle =>
      'ಭಾಷೆ, ಗಡಿಯಾರ, ಇನ್‌ಪುಟ್ ಮತ್ತು ಕಾರ್ಯಕ್ಷಮತೆ';

  @override
  String get settingsAppearanceSubtitle =>
      'ನ್ಯಾವಿಗೇಶನ್, ಮುಖಪುಟ, ಲೈಬ್ರರಿಗಳು, ವಿವರಗಳ ಪುಟ ಮತ್ತು ಥೀಮ್‌ಗಳು';

  @override
  String get settingsHomeScreenSubtitle =>
      'ಸಾಲುಗಳು, ಮೀಡಿಯಾ ಬಾರ್, ನೋಟ ಮತ್ತು ಬಾಹ್ಯ ಮೂಲಗಳು';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'ಲೈಬ್ರರಿ ಗೋಚರತೆ, ಕ್ರಮ ಮತ್ತು ಲೈಬ್ರರಿ ಪುಟಗಳು';

  @override
  String get settingsDetailsPageSubtitle =>
      'ವಿನ್ಯಾಸ, ಬಟನ್‌ಗಳು, ವಿಭಾಗಗಳು, ರೇಟಿಂಗ್‌ಗಳು ಮತ್ತು ಥೀಮ್ ಸಂಗೀತ';

  @override
  String get settingsPlaybackSubtitle =>
      'ಪ್ಲೇಯರ್, ಗುಣಮಟ್ಟ, ಆಡಿಯೋ, ಉಪಶೀರ್ಷಿಕೆಗಳು, ಸ್ಕಿಪ್ಪಿಂಗ್ ಮತ್ತು ವಾಚ್ ಪಾರ್ಟಿಗಳು';

  @override
  String get settingsStorageSubtitle =>
      'ಡೌನ್‌ಲೋಡ್‌ಗಳು, ಸ್ಟೋರೇಜ್ ಸ್ಥಳ ಮತ್ತು ಚಿತ್ರದ ಕ್ಯಾಶ್';

  @override
  String get settingsServicesSubtitle => 'Seerr ಮತ್ತು ಸಾಧನೆ ಬ್ಯಾಡ್ಜ್‌ಗಳು';

  @override
  String get settingsSignInSection => 'ಸೈನ್ ಇನ್';

  @override
  String get settingsFamilySection => 'ಕುಟುಂಬ';

  @override
  String get settingsServersSection => 'ಸರ್ವರ್‌ಗಳು';

  @override
  String get settingsLanguageSection => 'ಭಾಷೆ';

  @override
  String get settingsInputSection => 'ಇನ್‌ಪುಟ್';

  @override
  String get settingsMotionSection => 'ಚಲನೆ';

  @override
  String get settingsContentsSection => 'ವಿಷಯಗಳು';

  @override
  String get settingsLooksSection => 'ನೋಟ';

  @override
  String get settingsAudioAndSubtitlesSection => 'ಆಡಿಯೋ ಮತ್ತು ಉಪಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get settingsSkippingAndQueueSection => 'ಬಿಟ್ಟುಬಿಡುವುದು ಮತ್ತು ಸರತಿ';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay ಸಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get settingsAdvancedSection => 'ಸುಧಾರಿತ';

  @override
  String get settingsDecodingAndRenderingSection => 'ಡಿಕೋಡಿಂಗ್ ಮತ್ತು ರೆಂಡರಿಂಗ್';

  @override
  String get settingsAudioStreamSection => 'ಆಡಿಯೋ ಸ್ಟ್ರೀಮ್';

  @override
  String get settingsAudioOutputSection => 'ಆಡಿಯೋ ಔಟ್‌ಪುಟ್';

  @override
  String get settingsPassthroughSettingsSection => 'ಪಾಸ್‌ಥ್ರೂ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr ಮುಖಪುಟ ಸಾಲುಗಳು';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'ಉಳಿಸಿದ ಕಸ್ಟಮ್ ಮುಖಪುಟ ಸಾಲುಗಳು';

  @override
  String get settingsRewatchSection => 'ಮತ್ತೆ ನೋಡಿ';

  @override
  String get favoritesSwitchViewSection => 'ವೀಕ್ಷಣೆ ಬದಲಿಸಿ';

  @override
  String get playerSettingsSubtitle =>
      'ನಿಯಂತ್ರಣಗಳು, ಸೀಕಿಂಗ್, ಪ್ಲೇಯರ್ ಬಟನ್‌ಗಳು ಮತ್ತು ಟ್ರಿಕ್ ಪ್ಲೇ';

  @override
  String get siloPasswordChangeTitle => 'ಹೊಸ ಪಾಸ್ವರ್ಡ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get siloPasswordChangeMessage =>
      'ಈ ಖಾತೆಗೆ ತಾತ್ಕಾಲಿಕ ಪಾಸ್ವರ್ಡ್ ಇದೆ. ಸೈನ್ ಇನ್ ಪೂರ್ಣಗೊಳಿಸಲು ಹೊಸ ಪಾಸ್ವರ್ಡ್ ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get siloPasswordChangeNew => 'ಹೊಸ ಪಾಸ್ವರ್ಡ್';

  @override
  String get siloPasswordChangeConfirm => 'ಹೊಸ ಪಾಸ್ವರ್ಡ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get siloPasswordChangeSubmit => 'ಪಾಸ್ವರ್ಡ್ ಬದಲಿಸಿ';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಕನಿಷ್ಠ $count ಅಕ್ಷರಗಳನ್ನು ಬಳಸಿ',
      one: 'ಕನಿಷ್ಠ 1 ಅಕ್ಷರ ಬಳಸಿ',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'ಆ ಪಾಸ್ವರ್ಡ್ ತುಂಬಾ ಉದ್ದವಾಗಿದೆ';

  @override
  String get siloPasswordChangeMismatch => 'ಪಾಸ್ವರ್ಡ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'ತಾತ್ಕಾಲಿಕ ಪಾಸ್ವರ್ಡ್‌ಗಿಂತ ಭಿನ್ನವಾದ ಪಾಸ್ವರ್ಡ್ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get siloPasswordChangeFailed =>
      'ಪಾಸ್ವರ್ಡ್ ಬದಲಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get siloPasswordChangeUnavailable =>
      'ಈ ಖಾತೆಗೆ ತಾತ್ಕಾಲಿಕ ಪಾಸ್ವರ್ಡ್ ಇದೆ, ಆದರೆ ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಅದನ್ನು ಇಲ್ಲಿ ಬದಲಿಸಲು ಅನುಮತಿಯಿಲ್ಲ. Silo ವೆಬ್ ಆಪ್‌ನಲ್ಲಿ ಅದನ್ನು ಬದಲಿಸಿ, ನಂತರ ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'ನಿಮ್ಮ ಪಾಸ್ವರ್ಡ್ ಬದಲಾಯಿಸಲಾಗಿದೆ. ಹೊಸ ಪಾಸ್ವರ್ಡ್‌ನೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get siloServerRowSubtitle => 'ನಿಮ್ಮ ಸರ್ವರ್‌ನಿಂದ';

  @override
  String get playlistSortReleaseDate => 'ಬಿಡುಗಡೆ ದಿನಾಂಕ';

  @override
  String get playlistSortCriticRating => 'ವಿಮರ್ಶಕರ ರೇಟಿಂಗ್';

  @override
  String get playlistSortRuntime => 'ಚಾಲನಾಸಮಯ';

  @override
  String get playlistSortLastPlayed => 'ಕೊನೆಯದಾಗಿ ಆಡಿದ್ದು';

  @override
  String get playlistSortPlayCount => 'ಪ್ಲೇ ಸಂಖ್ಯೆ';

  @override
  String get playlistSortRandom => 'ಯಾದೃಚ್ಛಿಕ';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸಕ್ರಿಯ',
      one: '1 ಸಕ್ರಿಯ',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'ಸಕ್ರಿಯ ಫಿಲ್ಟರ್‌ಗಳಿಗೆ ಯಾವುದೇ ಟ್ರ್ಯಾಕ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ';

  @override
  String get librarySortPlaylistOrder => 'ಪ್ಲೇಲಿಸ್ಟ್ ಕ್ರಮ';

  @override
  String get librarySortDateAdded => 'ಸೇರಿಸಿದ ದಿನಾಂಕ';

  @override
  String get librarySortDateEpisodeAdded => 'ಸಂಚಿಕೆ ಸೇರಿಸಿದ ದಿನಾಂಕ';

  @override
  String get librarySortParentalRating => 'ಪೋಷಕರ ರೇಟಿಂಗ್';

  @override
  String get librarySortMyRating => 'ನನ್ನ ರೇಟಿಂಗ್';

  @override
  String get librarySortAlbumArtist => 'ಆಲ್ಬಮ್ ಕಲಾವಿದ';

  @override
  String get librarySortAlbum => 'ಆಲ್ಬಮ್';

  @override
  String get librarySortArtist => 'ಕಲಾವಿದರು';

  @override
  String get librarySortTrackNumber => 'ಟ್ರ್ಯಾಕ್ ಸಂಖ್ಯೆ';

  @override
  String get librarySortGenre => 'ಪ್ರಕಾರ';

  @override
  String get librarySortFoldersFirst => 'ಮೊದಲು ಫೋಲ್ಡರ್‌ಗಳು';

  @override
  String get librarySortLength => 'ಅವಧಿ';

  @override
  String get homeScreenBackdrop => 'ಮುಖಪುಟದ ಹಿನ್ನೆಲೆ ಚಿತ್ರ';

  @override
  String get homeScreenBackdropFullScreen => 'ಪೂರ್ಣ ಪರದೆ';

  @override
  String get homeScreenBackdropCorner => 'ಮೂಲೆ';

  @override
  String get homeScreenBackdropTop => 'ಮೇಲ್ಭಾಗ';

  @override
  String get detailsScreenBackdrop => 'ವಿವರಗಳ ಪರದೆಯ ಹಿನ್ನೆಲೆ ಚಿತ್ರ';

  @override
  String get shuffleBackdrops => 'ಹಿನ್ನೆಲೆ ಚಿತ್ರಗಳನ್ನು ಶಫಲ್ ಮಾಡಿ';

  @override
  String get shuffleBackdropsDescription =>
      'ಹಿನ್ನೆಲೆ ಚಿತ್ರಗಳನ್ನು ಸರ್ವರ್ ಅಥವಾ ಶಫಲ್ ಕ್ರಮದಲ್ಲಿ ತೋರಿಸಿ';

  @override
  String get backdropDuration => 'ಹಿನ್ನೆಲೆ ಚಿತ್ರದ ಅವಧಿ';

  @override
  String get detailsBackdropSize => 'ಹಿನ್ನೆಲೆ ಚಿತ್ರದ ಗಾತ್ರ';

  @override
  String get detailsBackdropFullScreen => 'ಪೂರ್ಣ ಪರದೆ';

  @override
  String get detailsBackdropFit => 'ಫಿಟ್';

  @override
  String get libraryBackdrops => 'ಲೈಬ್ರರಿ ಹಿನ್ನೆಲೆ ಚಿತ್ರಗಳು';

  @override
  String get playbackInfoChannel => 'ಚಾನೆಲ್';

  @override
  String get playbackInfoProgram => 'ಕಾರ್ಯಕ್ರಮ';

  @override
  String get playbackInfoWhy => 'ಕಾರಣ';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'ಸರ್ವರ್ ಹೊಂದಾಣಿಕೆ ಪರಿಶೀಲನೆ';

  @override
  String get playbackInfoBitrateUnavailable => 'ಬಿಟ್‌ರೇಟ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get playbackInfoQualityLimit => 'ಗುಣಮಟ್ಟದ ಮಿತಿ';

  @override
  String get playbackInfoFrameRate => 'ಫ್ರೇಮ್ ದರ';

  @override
  String get playbackInfoDelivery => 'ವಿತರಣೆ';

  @override
  String get playbackInfoFile => 'ಫೈಲ್';

  @override
  String get playbackInfoTechnical => 'ತಾಂತ್ರಿಕ';

  @override
  String get playbackInfoDevice => 'ಸಾಧನ';

  @override
  String get playbackInfoAudioRoute => 'ಆಡಿಯೋ ಮಾರ್ಗ';

  @override
  String get playbackInfoSurround51 => '5.1 ಸರೌಂಡ್';

  @override
  String get playbackInfoSurround71 => '7.1 ಸರೌಂಡ್';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count ಚಾನೆಲ್‌ಗಳು';
  }

  @override
  String get playbackInfoBurnedIn => 'ಸರ್ವರ್‌ನಿಂದ ವೀಡಿಯೊದಲ್ಲಿ ಅಳವಡಿಸಲಾಗಿದೆ';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (ಮೂಲ $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source ನಿಂದ ಪರಿವರ್ತಿಸಲಾಗಿದೆ)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source ನಿಂದ ಪರಿವರ್ತಿಸಲಾಗಿದೆ)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'ಮೂಲ ಫೈಲ್ ಅನ್ನು ಹಾಗೆಯೇ ಪ್ಲೇ ಮಾಡಲಾಗುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteDirectStream =>
      'ಸರ್ವರ್ ಫೈಲ್ ಅನ್ನು ಪರಿವರ್ತಿಸದೆ ಮರುಪ್ಯಾಕೇಜ್ ಮಾಡುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'ಸರ್ವರ್ ಚಾನೆಲ್ ಅನ್ನು ಪರಿವರ್ತಿಸದೆ ನೇರವಾಗಿ ತಲುಪಿಸುತ್ತಿದೆ.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ಸ್ಟ್ರೀಮ್ ಹೆಡರ್';

  @override
  String get playbackInfoRateSourceMeasured => 'ಅಳೆಯಲಾದ';

  @override
  String get playbackInfoRateSourceServer => 'ಸರ್ವರ್';

  @override
  String get playbackInfoServerFrameRate => 'ಸರ್ವರ್ ಫ್ರೇಮ್ ರೇಟ್';

  @override
  String get playbackInfoScan => 'ಸ್ಕ್ಯಾನ್';

  @override
  String get playbackInfoProgressive => 'ಪ್ರೋಗ್ರೆಸಿವ್';

  @override
  String get playbackInfoInterlaced => 'ಇಂಟರ್‌ಲೇಸ್ಡ್';

  @override
  String get playbackInfoRepeatedFields => 'ಟೆಲಿಸೈನ್ಡ್ (ಮರುಕಳಿಸುವ ಫೀಲ್ಡ್‌ಗಳು)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI ಔಟ್‌ಪುಟ್';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'ರೇಟ್ ತಿದ್ದುಪಡಿಗಳು';

  @override
  String get playbackInfoAudioOutput => 'ಔಟ್‌ಪುಟ್';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'ಪಾಸ್‌ಥ್ರೂ ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'ಡಿಕೋಡ್ ಮಾಡಲಾಗಿದೆ ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಪ್ಲೇ ಆಗುವಂತೆ ಸರ್ವರ್ ವೀಡಿಯೊವನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಪ್ಲೇ ಆಗುವಂತೆ ಸರ್ವರ್ ಆಡಿಯೋವನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಪ್ಲೇ ಆಗುವಂತೆ ಸರ್ವರ್ ವೀಡಿಯೊ ಮತ್ತು ಆಡಿಯೋವನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಪ್ಲೇ ಆಗುವಂತೆ ಸರ್ವರ್ ಈ ಫೈಲ್ ಅನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯ ಒಳಗೆ ಇರಿಸಲು ಸರ್ವರ್ ವೀಡಿಯೋವನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯ ಒಳಗೆ ಇರಿಸಲು ಸರ್ವರ್ ಆಡಿಯೋವನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯ ಒಳಗೆ ಇರಿಸಲು ಸರ್ವರ್ ವೀಡಿಯೋ ಮತ್ತು ಆಡಿಯೋವನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಯ ಒಳಗೆ ಇರಿಸಲು ಸರ್ವರ್ ಈ ಫೈಲ್ ಅನ್ನು ಪರಿವರ್ತಿಸುತ್ತಿದೆ.';

  @override
  String get playbackInfoNoteOffline =>
      'ಡೌನ್‌ಲೋಡ್ ಮಾಡಿದ ಪ್ರತಿಯನ್ನು ಪ್ಲೇ ಮಾಡಲಾಗುತ್ತಿದೆ.';

  @override
  String get playbackInfoWhyForced =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಟ್ರಾನ್ಸ್‌ಕೋಡಿಂಗ್ ಕಡ್ಡಾಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get playbackInfoWhyBitrate =>
      'ಬಿಟ್‌ರೇಟ್ ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಗಿಂತ ಹೆಚ್ಚಾಗಿದೆ';

  @override
  String get playbackInfoWhyContainer =>
      'ಈ ಫೈಲ್ ಪ್ರಕಾರವನ್ನು ಈ ಸಾಧನದಲ್ಲಿ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';

  @override
  String get playbackInfoWhyVideo =>
      'ಈ ವೀಡಿಯೊ ಫಾರ್ಮ್ಯಾಟ್ ಅನ್ನು ಈ ಸಾಧನದಲ್ಲಿ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';

  @override
  String get playbackInfoWhyHdr =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಈ HDR ಫಾರ್ಮ್ಯಾಟ್ ಅನ್ನು ಪ್ರದರ್ಶಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ';

  @override
  String get playbackInfoWhyAudio =>
      'ಈ ಆಡಿಯೋ ಫಾರ್ಮ್ಯಾಟ್ ಅನ್ನು ಈ ಸಾಧನದಲ್ಲಿ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';

  @override
  String get playbackInfoWhySubtitles =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ವೀಡಿಯೊದಲ್ಲಿ ನೇರವಾಗಿ ಮೂಡಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get playbackInfoWhyOther =>
      'ಫೈಲ್ ಅನ್ನು ನೇರವಾಗಿ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate ಎಂಬುದು $limit ಸ್ಟ್ರೀಮಿಂಗ್ ಮಿತಿಗಿಂತ ಹೆಚ್ಚಾಗಿದೆ';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $container ಫೈಲ್‌ಗಳನ್ನು ತೆರೆಯಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $codec ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'ಸರ್ವರ್‌ಗೆ ಈ ಸ್ಟ್ರೀಮ್‌ನ $codec ಪ್ರೊಫೈಲ್ ಪರಿಶೀಲಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $codec $profile ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $codec ಲೆವೆಲ್ $level ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $bits-ಬಿಟ್ ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $resolution ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $fps fps ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಇಂಟರ್‌ಲೇಸ್ಡ್ ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';

  @override
  String get playbackInfoWhyAnamorphic =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಅನಾಮಾರ್ಫಿಕ್ ವೀಡಿಯೊ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $range ಅನ್ನು ಪ್ರದರ್ಶಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $format ಆಡಿಯೋ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $fullFormat ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $channels ಆಡಿಯೋ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $rate kHz ಆಡಿಯೋ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'ಈ ಸಾಧನದಲ್ಲಿ $bits-ಬಿಟ್ ಆಡಿಯೋ ಪ್ಲೇ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್ ಪ್ರತ್ಯೇಕ ಫೈಲ್‌ನಲ್ಲಿದೆ';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'ಈ ಸಾಧನವು ಮೊದಲ ಆಡಿಯೋ ಟ್ರ್ಯಾಕ್ ಅನ್ನು ಮಾತ್ರ ಪ್ಲೇ ಮಾಡಬಲ್ಲದು';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ವೀಡಿಯೋಗೆ ಬರ್ನ್ ಮಾಡಲಾಗುತ್ತಿದೆ';
  }

  @override
  String get playbackInfoDroppedFrames => 'ಬಿಟ್ಟುಹೋದ ಫ್ರೇಮ್‌ಗಳು';

  @override
  String get playFromServer => 'ಸರ್ವರ್‌ನಿಂದ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get settingsApplePlayerUi => 'ವೀಡಿಯೋ ಪ್ಲೇಯರ್';

  @override
  String get settingsApplePlayerUiStandard => 'ಸಾಮಾನ್ಯ';

  @override
  String get settingsApplePlayerUiNative => 'ನೇಟಿವ್ Apple ಶೈಲಿ';

  @override
  String get playerTransportPosition => 'ಪ್ಲೇ ಬಟನ್‌ಗಳು';

  @override
  String get playerTransportPositionDescription =>
      'ವೀಡಿಯೊದ ಮಧ್ಯದಲ್ಲಿ ಅಥವಾ ಕೆಳಗಿನ ಬಾರ್‌ನಲ್ಲಿ ಪ್ಲೇ, ಸ್ಕಿಪ್ ಮತ್ತು ಸೀಕ್ ಬಟನ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get playerTransportOnScreen => 'ಪರದೆಯ ಮೇಲೆ';

  @override
  String get playerTransportDocked => 'ಡಾಕ್';

  @override
  String get incompleteRecording => 'ಅಪೂರ್ಣ';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expected ರಲ್ಲಿ $recorded ನಿಮಿಷ';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'ಪೂರ್ಣ ಪ್ರಸಾರ $dateTime ರಂದು ನಿಗದಿಯಾಗಿದೆ';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'ಪೂರ್ಣ ಪ್ರತಿ $dateTime ರಂದು ರೆಕಾರ್ಡ್ ಆಗಿದೆ';
  }

  @override
  String get noCompleteShowingFound => 'ಯಾವುದೇ ಪೂರ್ಣ ಪ್ರಸಾರ ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get keepAsComplete => 'ಪೂರ್ಣ ಎಂದು ಇರಿಸಿ';

  @override
  String get keptAsComplete => 'ಪೂರ್ಣಗೊಂಡಿದೆ ಎಂದು ಗುರುತಿಸಲಾಗಿದೆ';

  @override
  String get unableToKeepAsComplete =>
      'ಪೂರ್ಣಗೊಂಡಿದೆ ಎಂದು ಗುರುತಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String recordPromptTitle(String name) {
    return '$name ರೆಕಾರ್ಡ್ ಮಾಡಿ';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'ಈ ಪ್ರಸಾರ $minutes ನಿಮಿಷಗಳ ಹಿಂದೆ ಪ್ರಾರಂಭವಾಗಿದೆ, ಆದ್ದರಿಂದ ರೆಕಾರ್ಡಿಂಗ್‌ನಲ್ಲಿ ಆರಂಭದ ಭಾಗ ತಪ್ಪಿಹೋಗುತ್ತದೆ.',
      one: 'ಈ ಪ್ರಸಾರ 1 ನಿಮಿಷದ ಹಿಂದೆ ಪ್ರಾರಂಭವಾಗಿದೆ, ಆದ್ದರಿಂದ ರೆಕಾರ್ಡಿಂಗ್‌ನಲ್ಲಿ ಆರಂಭದ ಭಾಗ ತಪ್ಪಿಹೋಗುತ್ತದೆ.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'ಸಂಪೂರ್ಣ ರೆಕಾರ್ಡಿಂಗ್ ಪಡೆಯಲು ಮುಂದಿನ ಪ್ರಸಾರವನ್ನೂ ರೆಕಾರ್ಡ್ ಮಾಡಬೇಕೆ?';

  @override
  String get recordPromptSearchLater =>
      'ಪೂರ್ಣ ರೆಕಾರ್ಡಿಂಗ್ ಪಡೆಯಲು, ಮುಂದಿನ ಪ್ರಸಾರ ಕಂಡುಬಂದ ತಕ್ಷಣ ಅದನ್ನೂ ಸ್ವಯಂಚಾಲಿತವಾಗಿ ರೆಕಾರ್ಡ್ ಮಾಡಬೇಕೇ?';

  @override
  String get recordPromptNow => 'ಈಗ';

  @override
  String get recordPromptLater => 'ಮುಂದಿನ ಪ್ರಸಾರ';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ಈಗಾಗಲೇ $minutes ನಿಮಿಷಗಳು ಪ್ರಸಾರವಾಗಿವೆ',
      one: 'ಈಗಾಗಲೇ 1 ನಿಮಿಷ ಪ್ರಸಾರವಾಗಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'ಶೀರ್ಷಿಕೆ ಮತ್ತು ವಿವರಣೆಯಿಂದ ಮಾತ್ರ ಹೊಂದಿಸಲಾಗಿದೆ. ಇದು ಅದೇ ಕಾರ್ಯಕ್ರಮವೇ ಎಂದು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'ವಿವರಣೆಗಳು ವಿಭಿನ್ನವಾಗಿರುವುದರಿಂದ, ಇದು ಬೇರೆ ಕಾರ್ಯಕ್ರಮವಾಗಿರಬಹುದು.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'ಅದೇ ಸಂಚಿಕೆ (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled =>
      'ಈಗಾಗಲೇ ರೆಕಾರ್ಡ್ ಮಾಡಲು ನಿಗದಿಪಡಿಸಲಾಗಿದೆ';

  @override
  String get recordPromptTomorrow => 'ನಾಳೆ';

  @override
  String get recordNowOnly => 'ಈಗ ಮಾತ್ರ ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String recordNowAnd(String when) {
    return 'ಈಗ ಮತ್ತು $when ರೆಕಾರ್ಡ್ ಮಾಡಿ';
  }

  @override
  String get recordNowAndLater => 'ಈಗ ಮತ್ತು ಮುಂದಿನ ಪ್ರಸಾರವನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String recordOnlyLater(String when) {
    return '$when ಮಾತ್ರ ರೆಕಾರ್ಡ್ ಮಾಡಿ';
  }

  @override
  String get recordLaterShowingOnly => 'ಮುಂದಿನ ಪ್ರಸಾರವನ್ನು ಮಾತ್ರ ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String get laterShowingOnlyRequested =>
      'ಮುಂದಿನ ಪ್ರಸಾರವನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡಲಾಗುತ್ತದೆ.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'ಮುಂಬರುವ ಪ್ರಸಾರಕ್ಕಾಗಿ ವಿನಂತಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ, ಆದ್ದರಿಂದ ಯಾವುದನ್ನೂ ರೆಕಾರ್ಡ್ ಮಾಡಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get laterShowingRequested =>
      'ರೆಕಾರ್ಡಿಂಗ್ ಪ್ರಾರಂಭವಾಗಿದೆ. ಮುಂದಿನ ಪ್ರಸಾರವೂ ರೆಕಾರ್ಡ್ ಆಗಲಿದೆ.';

  @override
  String get unableToRequestLaterShowing =>
      'ರೆಕಾರ್ಡಿಂಗ್ ಪ್ರಾರಂಭವಾಗಿದೆ, ಆದರೆ ಮುಂದಿನ ಪ್ರಸಾರಕ್ಕೆ ವಿನಂತಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get siloCodeSignIn => 'ಕೋಡ್ ಮೂಲಕ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ QR ಕೋಡ್ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ, ಅಥವಾ ಸೈನ್ ಇನ್ ಆಗಿರುವ ಯಾವುದೇ ಸಾಧನದಲ್ಲಿ $address ಗೆ ಹೋಗಿ ಈ ಕೋಡ್ ನಮೂದಿಸಿ:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'ನೀವು ಸೈನ್ ಇನ್ ಆಗಿರುವ ಸಾಧನದಲ್ಲಿ Silo ತೆರೆದು ಈ ಕೋಡ್ ನಮೂದಿಸಿ:';

  @override
  String get siloCodeSignInOpened =>
      'ಕೋಡ್ ಪತ್ತೆಯಾಗಿದೆ. ನಿಮ್ಮ ಇನ್ನೊಂದು ಸಾಧನದಲ್ಲಿ ಸೈನ್ ಇನ್ ಅನುಮೋದಿಸಿ.';

  @override
  String get siloCodeSignInDenied => 'ಈ ಸೈನ್ ಇನ್ ನಿರಾಕರಿಸಲಾಗಿದೆ.';

  @override
  String get siloCodeSignInNewCode => 'ಹೊಸ ಕೋಡ್ ಪಡೆಯಿರಿ';

  @override
  String get siloCodeSignInOff =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಕೋಡ್ ಮೂಲಕ ಸೈನ್ ಇನ್ ಮಾಡುವ ಆಯ್ಕೆಯನ್ನು ಆಫ್ ಮಾಡಲಾಗಿದೆ.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'ಈ ಖಾತೆಗೆ ತಾತ್ಕಾಲಿಕ ಪಾಸ್ವರ್ಡ್ ಇದೆ. ಅದನ್ನು ಬದಲಿಸಲು ಒಮ್ಮೆ ಪಾಸ್ವರ್ಡ್‌ನೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get siloApproveSignIn => 'ಸೈನ್ ಇನ್ ಅನುಮೋದಿಸಿ';

  @override
  String get siloApproveSignInHint => 'ಇನ್ನೊಂದು ಸಾಧನದಲ್ಲಿ ಕಾಣಿಸುವ ಕೋಡ್';

  @override
  String get siloApproveSignInApprove => 'ಅನುಮೋದಿಸಿ';

  @override
  String get siloApproveSignInDone =>
      'ಅನುಮೋದಿಸಲಾಗಿದೆ. ಇನ್ನೊಂದು ಸಾಧನ ಸೈನ್ ಇನ್ ಆಗುತ್ತಿದೆ.';

  @override
  String get siloApproveSignInNoRequest =>
      'ಆ ಕೋಡ್‌ಗೆ ಯಾವುದೇ ಸೈನ್ ಇನ್ ಬಾಕಿಯಿಲ್ಲ. ಅದನ್ನು ಪರಿಶೀಲಿಸಿ, ಅಥವಾ ಇನ್ನೊಂದು ಸಾಧನದಲ್ಲಿ ಹೊಸ ಕೋಡ್ ಪಡೆಯಿರಿ.';

  @override
  String get siloNativeOfferTitle => 'Silo ಗೆ ನೇರವಾಗಿ ಸಂಪರ್ಕಿಸಬೇಕೇ?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'ಈ ವಿಳಾಸವು $serverName ನ Jellyfin-ಹೊಂದಾಣಿಕೆಯ ಸೇವೆಯಾಗಿದೆ. Silo ದ ಸ್ವಂತ ವೈಶಿಷ್ಟ್ಯಗಳೊಂದಿಗೆ Moonfin ನೇರವಾಗಿ $address ನಲ್ಲಿ Silo ಗೆ ಸಂಪರ್ಕಿಸಬಹುದು.';
  }

  @override
  String get siloNativeOfferUse => 'Silo ಬಳಸಿ';

  @override
  String get siloNativeOfferKeep => 'Jellyfin ಉಳಿಸಿಕೊಳ್ಳಿ';

  @override
  String get siloAppUpdateRequired =>
      'ಈ Silo ಸರ್ವರ್‌ಗೆ Moonfin ನ ಹೊಸ ಆವೃತ್ತಿಯ ಅಗತ್ಯವಿದೆ. ಇದನ್ನು ಬಳಸಲು Moonfin ಅನ್ನು ಅಪ್‌ಡೇಟ್ ಮಾಡಿ.';

  @override
  String get siloServerUpdateRequired =>
      'Moonfin ನ ಈ ಆವೃತ್ತಿಗೆ ಈ Silo ಸರ್ವರ್ ತುಂಬಾ ಹಳೆಯದಾಗಿದೆ. ಇದನ್ನು ಬಳಸಲು Silo ಅನ್ನು ಅಪ್‌ಡೇಟ್ ಮಾಡಿ.';

  @override
  String get siloTooManyAttempts =>
      'ಹೆಚ್ಚು ಪ್ರಯತ್ನಗಳಾಗಿವೆ. ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'ತುಂಬಾ ಬಾರಿ ಪ್ರಯತ್ನಿಸಲಾಗಿದೆ. $wait ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get siloServerBusy =>
      'ಸರ್ವರ್ ಕಾರ್ಯನಿರತವಾಗಿದೆ ಅಥವಾ ಇನ್ನೂ ಪ್ರಾರಂಭವಾಗುತ್ತಿದೆ. ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String siloServerBusyWait(String wait) {
    return 'ಸರ್ವರ್ ಕಾರ್ಯನಿರತವಾಗಿದೆ ಅಥವಾ ಇನ್ನೂ ಪ್ರಾರಂಭವಾಗುತ್ತಿದೆ. $wait ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೆಕೆಂಡುಗಳು',
      one: '1 ಸೆಕೆಂಡ್',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ನಿಮಿಷಗಳು',
      one: '1 ನಿಮಿಷ',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'ಈ Silo ಸರ್ವರ್‌ನಲ್ಲಿ ಪ್ಲೇಬ್ಯಾಕ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get siloPlaybackUpdateRequired =>
      'ಪ್ಲೇ ಮಾಡಲು ಈ Silo ಸರ್ವರ್‌ಗೆ Moonfin ನ ಹೊಸ ಆವೃತ್ತಿಯ ಅಗತ್ಯವಿದೆ.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo ಸರ್ವರ್‌ನಲ್ಲಿ ಪ್ಲೇಬ್ಯಾಕ್ ಮುಕ್ತಾಯಗೊಳಿಸಲಾಗಿದೆ.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo ಸರ್ವರ್‌ನಲ್ಲಿ ಪ್ಲೇಬ್ಯಾಕ್ ನಿಲ್ಲಿಸಲಾಗಿದೆ.';

  @override
  String siloPinTitle(String name) {
    return '$name ಗೆ PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'ಅನ್‌ಲಾಕ್ ಮಾಡಿ';

  @override
  String get siloPinRemember => 'ಈ ಸಾಧನದಲ್ಲಿ PIN ನೆನಪಿಡಿ';

  @override
  String get siloPinWrong => 'ಆ PIN ಸರಿಯಿಲ್ಲ.';

  @override
  String get siloPinLocked =>
      'ಹೆಚ್ಚು ಬಾರಿ ತಪ್ಪು PIN ನಮೂದಿಸಲಾಗಿದೆ. ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String siloPinLockedWait(String wait) {
    return 'ಹೆಚ್ಚು ಬಾರಿ ತಪ್ಪು PIN ನಮೂದಿಸಲಾಗಿದೆ. $wait ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get siloPinFailed => 'PIN ಪರಿಶೀಲಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಟ್ರೇಲರ್‌ಗಳು',
      one: '1 ಟ್ರೇಲರ್',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'ಟ್ರೇಲರ್ $number';
  }

  @override
  String get subtitled => 'ಉಪಶೀರ್ಷಿಕೆ ಸಹಿತ';

  @override
  String get rommAccount => 'RomM ಖಾತೆ';

  @override
  String get rommAccountIntro =>
      'ನಿಮ್ಮ ಸ್ವಂತ RomM ಲೈಬ್ರರಿಯಿಂದ ಆಡಲು ಮತ್ತು ನಿಮ್ಮ ಸೇವ್‌ಗಳನ್ನು RomM ನಲ್ಲಿ ಉಳಿಸಲು ನಿಮ್ಮ RomM ಖಾತೆಯನ್ನು ಲಿಂಕ್ ಮಾಡಿ.';

  @override
  String get rommLinkAccount => 'RomM ಖಾತೆ ಲಿಂಕ್ ಮಾಡಿ';

  @override
  String get rommLinkInstructions =>
      'ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಲಿಂಕ್ ಮಾಡಲು RomM ಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ ಮತ್ತು ಈ ಕೋಡ್ ನಮೂದಿಸಿ.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ QR ಕೋಡ್ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ, ಅಥವಾ $url ಗೆ ಹೋಗಿ';
  }

  @override
  String get rommOpen => 'RomM ತೆರೆಯಿರಿ';

  @override
  String get rommWaitingForApproval =>
      'RomM ನಲ್ಲಿ ನೀವು ಕೋಡ್ ಅನುಮೋದಿಸುವುದಕ್ಕಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String rommLinkedAs(String username) {
    return '$username ಆಗಿ ಲಿಂಕ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String get rommLinked => 'ನಿಮ್ಮ RomM ಖಾತೆ ಲಿಂಕ್ ಆಗಿದೆ.';

  @override
  String get rommUnlinkNote =>
      'ಅನ್‌ಲಿಂಕ್ ಮಾಡುವುದರಿಂದ Moonfin ನಿಮ್ಮ RomM ಕೀಯನ್ನು ಬಳಸುವುದನ್ನು ನಿಲ್ಲಿಸುತ್ತದೆ. ನೀವು ಅಲ್ಲಿನ ನಿಮ್ಮ API ಟೋಕನ್‌ಗಳಿಂದ ತೆಗೆದುಹಾಕುವವರೆಗೆ ಕೀ RomM ನಲ್ಲೇ ಇರುತ್ತದೆ.';

  @override
  String get rommUnlink => 'ಲಿಂಕ್ ತೆಗೆದುಹಾಕಿ';

  @override
  String get rommLinkExpired =>
      'ಅನುಮೋದಿಸುವ ಮೊದಲೇ ಕೋಡ್ ಅವಧಿ ಮುಗಿದಿದೆ. ಹೊಸ ಕೋಡ್ ಪಡೆಯಲು ಮತ್ತೆ ಲಿಂಕ್ ಮಾಡಿ.';

  @override
  String get rommLinkDenied => 'RomM ನಲ್ಲಿ ಲಿಂಕ್ ಅನ್ನು ತಿರಸ್ಕರಿಸಲಾಗಿದೆ.';

  @override
  String get rommUnreachable =>
      'Moonfin ಗೆ RomM ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get rommNotAvailable => 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಯಾವುದೇ RomM ಲೈಬ್ರರಿಯಿಲ್ಲ.';

  @override
  String get rommAccountLoadFailed =>
      'ನಿಮ್ಮ RomM ಖಾತೆಯನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get reviews => 'ವಿಮರ್ಶೆಗಳು';

  @override
  String get detailSectionReviews => 'ವಿಮರ್ಶೆಗಳು';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವಿಮರ್ಶೆಗಳು',
      one: '1 ವಿಮರ್ಶೆ',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB ನಲ್ಲಿ ಓದಿ';

  @override
  String get addServerButtonSubtitle =>
      'ವಿಳಾಸ, ಅಥವಾ Plex ಅಥವಾ Emby Connect ಖಾತೆಯ ಮೂಲಕ';

  @override
  String get addServerChooseHow =>
      'ನೀವು ಹೇಗೆ ಸಂಪರ್ಕಿಸಲು ಬಯಸುತ್ತೀರಿ ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get addServerAddressChoice =>
      'ನಿಮ್ಮ ನೆಟ್‌ವರ್ಕ್ ಅಥವಾ ಆನ್‌ಲೈನ್‌ನಲ್ಲಿರುವ Jellyfin, Emby ಅಥವಾ Silo';

  @override
  String get addServerPlexChoice =>
      'ನಿಮ್ಮ Plex ಖಾತೆಯ ಮೂಲಕ ಅದರ ಸರ್ವರ್‌ಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get addServerAddressHelp =>
      'ಪೋರ್ಟ್ ಸೇರಿದಂತೆ, ಬ್ರೌಸರ್‌ನಲ್ಲಿ ನೀವು ತೆರೆಯುವ ಅದೇ ವಿಳಾಸ.';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby ಮತ್ತು Silo ಜೊತೆಗೆ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತದೆ. Plex ವಿಳಾಸ ನೀಡಿದರೆ Plex ಸೈನ್ ಇನ್ ತೆರೆಯುತ್ತದೆ.';

  @override
  String addServerChecking(String address) {
    return '$address ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ';
  }

  @override
  String get addServerUnreachableDetail =>
      'ವಿಳಾಸ ಮತ್ತು ಪೋರ್ಟ್ ಪರಿಶೀಲಿಸಿ, ಹಾಗೆಯೇ ಸರ್ವರ್ ಚಾಲನೆಯಲ್ಲಿದೆ ಎಂದು ಖಚಿತಪಡಿಸಿಕೊಳ್ಳಿ.';

  @override
  String get addServerFound => 'ಸರ್ವರ್ ಕಂಡುಬಂದಿದೆ';

  @override
  String get addServerFoundNote =>
      'ಯಾರು ಸೈನ್ ಇನ್ ಮಾಡುತ್ತಿದ್ದಾರೆಂದು ಆಯ್ಕೆಮಾಡಲು ಮುಂದುವರಿಯಿರಿ.';

  @override
  String get addServerUseDifferentAddress => 'ಬೇರೆ ವಿಳಾಸ ಬಳಸಿ';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಕಲಾವಿದರು',
      one: '1 ಕಲಾವಿದ',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಹಾಡುಗಳು',
      one: '1 ಹಾಡು',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು',
      one: '1 ಪ್ಲೇಲಿಸ್ಟ್',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪ್ಲೇಗಳು',
      one: '1 ಪ್ಲೇ',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'ಎಲ್ಲಾ ಕಲಾವಿದರು';

  @override
  String get libraryZToA => 'Z ನಿಂದ A';

  @override
  String get musicSortYear => 'ವರ್ಷ';

  @override
  String get musicFilter => 'ಫಿಲ್ಟರ್';

  @override
  String get musicGenreFilterTitle => 'ಪ್ರಕಾರದಿಂದ ಫಿಲ್ಟರ್ ಮಾಡಿ';

  @override
  String get openAlbum => 'ಆಲ್ಬಮ್ ತೆರೆಯಿರಿ';

  @override
  String get openPlaylist => 'ಪ್ಲೇಲಿಸ್ಟ್ ತೆರೆಯಿರಿ';

  @override
  String get allSongsAToZ => 'ಎಲ್ಲಾ ಹಾಡುಗಳು (A ಇಂದ Z)';

  @override
  String get musicMix => 'ಮಿಕ್ಸ್';

  @override
  String get musicMixEverything => 'ಎಲ್ಲವೂ';

  @override
  String get musicMixEverythingSubtitle => 'ಯಾದೃಚ್ಛಿಕವಾಗಿ 300 ಹಾಡುಗಳು';

  @override
  String get mostPlayed => 'ಅತಿ ಹೆಚ್ಚು ಪ್ಲೇ ಆದವು';

  @override
  String get musicMixMostPlayedSubtitle => 'ನಿಮ್ಮ ಟಾಪ್ 100';

  @override
  String get musicMixFreshArrivals => 'ತಾಜಾ ಸೇರ್ಪಡೆಗಳು';

  @override
  String get musicMixFreshArrivalsSubtitle => 'ಇತ್ತೀಚಿನ 100 ಹಾಡುಗಳು';

  @override
  String get musicMixRediscover => 'ಮತ್ತೆ ಅನ್ವೇಷಿಸಿ';

  @override
  String get musicMixRediscoverSubtitle =>
      'ಇತ್ತೀಚೆಗೆ ನೀವು ಪ್ಲೇ ಮಾಡದ ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String get musicSortMostAlbums => 'ಅತಿ ಹೆಚ್ಚು ಆಲ್ಬಮ್‌ಗಳು';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'ಪುಸ್ತಕ $index / $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಮೆಚ್ಚಿನವು',
      one: '1 ಮೆಚ್ಚಿನದು',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z ನಿಂದ A';

  @override
  String get bookSortMostTitles => 'ಅತಿ ಹೆಚ್ಚು ಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get bookSurpriseMe => 'ಆಶ್ಚರ್ಯಗೊಳಿಸಿ';

  @override
  String get bookShuffleAudiobooks => 'ಆಡಿಯೋಬುಕ್‌ಗಳನ್ನು ಶಫಲ್ ಮಾಡಿ';

  @override
  String get bookStartReading => 'ಓದುವುದನ್ನು ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get bookOtherBooks => 'ಇತರ ಪುಸ್ತಕಗಳು';

  @override
  String get bookDiscoverSearchBooks => 'Open Library ನಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox ನಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get bookDiscoverFeatured => 'ಪ್ರಮುಖ';

  @override
  String get bookReaderControlsAutoHide =>
      'ನಿಯಂತ್ರಣಗಳು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಮರೆಯಾಗುತ್ತವೆ';

  @override
  String get bookReaderControlsStayVisible =>
      'ನಿಯಂತ್ರಣಗಳು ಕಾಣಿಸುತ್ತಲೇ ಇರುತ್ತವೆ';

  @override
  String get settingsLivePreview => 'ಲೈವ್ ಪೂರ್ವವೀಕ್ಷಣೆ';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen ಪೂರ್ವವೀಕ್ಷಣೆಯಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ';
  }

  @override
  String get settingsPreviewNotShown => 'ಪೂರ್ವವೀಕ್ಷಣೆಯಲ್ಲಿ ಕಾಣಿಸುವುದಿಲ್ಲ';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'ಆಲ್ಬಮ್‌ಗಳು, ಕಲಾವಿದರು ಮತ್ತು ಆಡಿಯೋ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳು ಎಲ್ಲವನ್ನೂ ಆಫ್ ಮಾಡಲಾಗಿದೆ. ಅವುಗಳಲ್ಲಿ ಒಂದನ್ನು ತೋರಿಸಲು, ಸಾಲುಗಳು ವಿಭಾಗಕ್ಕೆ ಹೋಗಿ, $disabled ಅಡಿಯಲ್ಲಿ $group ತೆರೆಯಿರಿ ಮತ್ತು ಅದನ್ನು ಆನ್ ಮಾಡಿ.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ಮುಖಪುಟದಲ್ಲಿ ಆಲ್ಬಮ್‌ಗಳು, ಕಲಾವಿದರು ಅಥವಾ ಆಡಿಯೋ ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳನ್ನು ನೋಡಲು, ಮೊದಲು $setting ಆನ್ ಮಾಡಿ. ನಂತರ ಸಾಲುಗಳು ವಿಭಾಗಕ್ಕೆ ಹೋಗಿ, $disabled ಅಡಿಯಲ್ಲಿ $group ತೆರೆಯಿರಿ ಮತ್ತು ಅವುಗಳಲ್ಲಿ ಒಂದನ್ನು ಆನ್ ಮಾಡಿ.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'ಸಂಗ್ರಹಗಳ ಸಾಲು ಆಫ್ ಆಗಿದೆ. ಅದನ್ನು ತೋರಿಸಲು, \'ಸಾಲುಗಳು\' ಗೆ ಹೋಗಿ, $disabled ಅಡಿಯಲ್ಲಿ $group ತೆರೆಯಿರಿ ಮತ್ತು ಅದನ್ನು ಆನ್ ಮಾಡಿ.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ಮುಖಪುಟದಲ್ಲಿ ಸಂಗ್ರಹಗಳ ಸಾಲನ್ನು ನೋಡಲು, ಮೊದಲು $setting ಆನ್ ಮಾಡಿ. ನಂತರ \'ಸಾಲುಗಳು\' ಗೆ ಹೋಗಿ, $disabled ಅಡಿಯಲ್ಲಿ $group ತೆರೆಯಿರಿ ಮತ್ತು ಅದನ್ನು ಆನ್ ಮಾಡಿ.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'ಮಕ್ಕಳ ಮೋಡ್ ಈ ಸಾಲುಗಳನ್ನು ಮುಖಪುಟದಿಂದ ದೂರವಿಡುತ್ತದೆ, ಆದ್ದರಿಂದ ಈ ಸೆಟ್ಟಿಂಗ್‌ಗಳು ಅದನ್ನು ಬದಲಾಯಿಸುವುದಿಲ್ಲ.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return '$disabled ಅಡಿಯಲ್ಲಿ, ಸಾಲುಗಳು ವಿಭಾಗದಲ್ಲಿ ಒಂದು ಸಾಲನ್ನು ಆನ್ ಮಾಡಿ';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting ಆನ್ ಮಾಡಿ, ನಂತರ ಸಾಲುಗಳು ವಿಭಾಗದಲ್ಲಿ ಒಂದು ಸಾಲನ್ನು ಆನ್ ಮಾಡಿ';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'ಮಕ್ಕಳ ಮೋಡ್ ಇದನ್ನು ಮುಖಪುಟದಿಂದ ದೂರವಿಡುತ್ತದೆ';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'ತೋರಿಸಲು ಯಾವುದೇ ಸಂಗೀತವಿಲ್ಲ, ಆದ್ದರಿಂದ ಮುಖಪುಟದಲ್ಲಿ ಈ ಸಾಲುಗಳನ್ನು ಬಿಟ್ಟುಬಿಡಲಾಗುತ್ತದೆ.';

  @override
  String get settingsPreviewRowsEmpty =>
      'ಈ ಸಾಲುಗಳಲ್ಲಿ ತೋರಿಸಲು ಏನೂ ಇಲ್ಲ, ಆದ್ದರಿಂದ ಮುಖಪುಟ ಅವುಗಳನ್ನು ಬಿಟ್ಟುಬಿಡುತ್ತದೆ.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'ತೋರಿಸಲು ಯಾವುದೇ ಸಂಗ್ರಹಗಳಿಲ್ಲ, ಆದ್ದರಿಂದ ಮುಖಪುಟದಲ್ಲಿ ಈ ಸಾಲನ್ನು ಬಿಟ್ಟುಬಿಡಲಾಗುತ್ತದೆ.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'ಇದು \'ಸಾಲುಗಳು\' ನಲ್ಲಿ ಸೇರಿಸಲಾದ ಒಂದೇ ಸಂಗ್ರಹದ ಸಾಲುಗಳನ್ನು ಮಾತ್ರ ಬದಲಾಯಿಸುತ್ತದೆ. ಸಂಗ್ರಹಗಳ ಸಾಲು ಹಾಗೆಯೇ ಇರುತ್ತದೆ.';

  @override
  String get settingsPreviewSaved => 'ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get smartSearch => 'ಸ್ಮಾರ್ಟ್ ಹುಡುಕಾಟ';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr ನಲ್ಲಿ ಸ್ಮಾರ್ಟ್ ಹುಡುಕಾಟ';
  }

  @override
  String get calendar => 'ಕ್ಯಾಲೆಂಡರ್';

  @override
  String get showCalendarButton => 'ಕ್ಯಾಲೆಂಡರ್ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get showCalendarButtonSubtitle =>
      'ನ್ಯಾವಿಗೇಷನ್ ಬಾರ್‌ನಲ್ಲಿ ಮುಂಬರುವ ಸಂಚಿಕೆಗಳು ಮತ್ತು ಚಲನಚಿತ್ರಗಳ ಕ್ಯಾಲೆಂಡರ್ ತೋರಿಸಿ';

  @override
  String get calendarFullCalendar => 'ಪೂರ್ಣ ಕ್ಯಾಲೆಂಡರ್';

  @override
  String get calendarUpcoming => 'ಮುಂಬರುವವು';

  @override
  String get calendarRecentlyAired => 'ಇತ್ತೀಚೆಗೆ ಪ್ರಸಾರವಾದವು';

  @override
  String get calendarRemindMe => 'ನೆನಪಿಸಿ';

  @override
  String get calendarReminderSet => 'ಜ್ಞಾಪನೆ ಹೊಂದಿಸಲಾಗಿದೆ';

  @override
  String get calendarReminderFailed => 'ಜ್ಞಾಪನೆ ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get calendarReadyToWatch => 'ನೋಡಲು ಸಿದ್ಧ';

  @override
  String get calendarComingUpThisWeek => 'ಈ ವಾರ ಬರಲಿರುವವು';

  @override
  String get calendarNothingUpcoming => 'ಮುಂಬರುವುದೇನೂ ಇಲ್ಲ';

  @override
  String get calendarNothingRecent => 'ಇತ್ತೀಚೆಗೆ ಏನೂ ಪ್ರಸಾರವಾಗಿಲ್ಲ';

  @override
  String get calendarEmptyDay => 'ಈ ದಿನ ಏನೂ ಇಲ್ಲ';

  @override
  String get calendarStartsIn => 'ಪ್ರಾರಂಭವಾಗಲು';

  @override
  String get calendarUnitDays => 'ದಿನಗಳು';

  @override
  String get calendarUnitHours => 'ಗಂ';

  @override
  String get calendarUnitMinutes => 'ನಿ';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $time ಕ್ಕೆ';
  }

  @override
  String get calendarAllDay => 'ಇಡೀ ದಿನ';

  @override
  String get calendarBadgeSeriesPremiere => 'ಸರಣಿಯ ಮೊದಲ ಸಂಚಿಕೆ';

  @override
  String get calendarBadgeSeasonPremiere => 'ಹೊಸ ಸೀಸನ್';

  @override
  String get calendarBadgeSeasonFinale => 'ಅಂತಿಮ ಸಂಚಿಕೆ';

  @override
  String get calendarBadgeMidseasonFinale => 'ಸೀಸನ್ ಮಧ್ಯದ ಅಂತಿಮ ಸಂಚಿಕೆ';

  @override
  String get calendarBadgeSeriesFinale => 'ಸರಣಿಯ ಕೊನೆಯ ಸಂಚಿಕೆ';

  @override
  String get calendarBadgeNew => 'ಹೊಸದು';

  @override
  String get calendarStatusInLibrary => 'ಲೈಬ್ರರಿಯಲ್ಲಿದೆ';

  @override
  String get calendarNotMonitored => 'ಮೇಲ್ವಿಚಾರಣೆಯಲ್ಲಿಲ್ಲ';

  @override
  String get calendarMovieDetails => 'ಚಲನಚಿತ್ರದ ವಿವರಗಳು';

  @override
  String get calendarProblemAdminsOnly =>
      'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಕ್ಯಾಲೆಂಡರ್ ನಿರ್ವಾಹಕರಿಗೆ ಮಾತ್ರ ಸೀಮಿತವಾಗಿದೆ.';

  @override
  String get calendarProblemNeedsSeerr =>
      'ಕ್ಯಾಲೆಂಡರ್ ಲೋಡ್ ಆಗುವ ಮೊದಲು ನಿರ್ವಾಹಕರು Moonfin ನಲ್ಲಿ Seerr ಗೆ ಸೈನ್ ಇನ್ ಮಾಡಬೇಕು.';

  @override
  String get calendarProblemNotConfigured =>
      'ಇನ್ನೂ ಯಾವುದೇ Sonarr ಅಥವಾ Radarr ಸರ್ವರ್ ಲಿಂಕ್ ಆಗಿಲ್ಲ.';

  @override
  String get calendarProblemFailed => 'ಕ್ಯಾಲೆಂಡರ್ ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get calendarSettingsSubtitle =>
      'ಕ್ಯಾಲೆಂಡರ್ ಶೈಲಿ, ಫಿಲ್ಟರ್‌ಗಳು ಮತ್ತು ಕ್ರಿಯೆಗಳು';

  @override
  String get calendarSettingsView => 'ವೀಕ್ಷಿಸಿ';

  @override
  String get calendarSettingsStyle => 'ಕ್ಯಾಲೆಂಡರ್ ಶೈಲಿ';

  @override
  String get calendarSettingsStyleDescription =>
      'ಕ್ಯಾಲೆಂಡರ್ ಬಟನ್ ಏನನ್ನು ತೆರೆಯುತ್ತದೆ. ಎರಡರಲ್ಲೂ ಪೂರ್ಣ ತಿಂಗಳ ನೋಟ ಒಂದೇ ಬಟನ್ ದೂರದಲ್ಲಿದೆ.';

  @override
  String get calendarSettingsStyleAgenda => 'ಕಾರ್ಯಸೂಚಿ';

  @override
  String get calendarSettingsStyleCountdown => 'ಕೌಂಟ್‌ಡೌನ್';

  @override
  String get calendarSettingsWeekStart => 'ವಾರ ಪ್ರಾರಂಭವಾಗುವ ದಿನ';

  @override
  String get calendarSettingsWhatShows => 'ಏನು ತೋರಿಸಬೇಕು';

  @override
  String get calendarSettingsScope => 'ತೋರಿಸಿ';

  @override
  String get calendarSettingsScopeDescription =>
      'ನನ್ನ ಸರಣಿಗಳು ನೀವು ಮೆಚ್ಚಿನವುಗಳಿಗೆ ಸೇರಿಸಿದ ಅಥವಾ ನೋಡಲು ಪ್ರಾರಂಭಿಸಿದ ಸರಣಿಗಳನ್ನು ಮಾತ್ರ ತೋರಿಸುತ್ತದೆ';

  @override
  String get calendarSettingsScopeEverything => 'ಎಲ್ಲವೂ';

  @override
  String get calendarSettingsScopeMyShows => 'ನನ್ನ ಸರಣಿಗಳು';

  @override
  String get calendarSettingsUnmonitored => 'ನಿಗಾವಹಿಸದವುಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Sonarr ಮತ್ತು Radarr ಡೌನ್‌ಲೋಡ್‌ಗೆ ಹೊಂದಿಸದ ಸಂಚಿಕೆಗಳು ಮತ್ತು ಚಲನಚಿತ್ರಗಳನ್ನೂ ಪಟ್ಟಿಮಾಡುತ್ತದೆ';

  @override
  String get calendarSettingsSpecials => 'ವಿಶೇಷತೆಗಳು';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'ಎಕ್ಸ್‌ಟ್ರಾಗಳು ಮತ್ತು ರಜಾದಿನದ ವಿಶೇಷಗಳಂತಹ ಸೀಸನ್ 0 ಸಂಚಿಕೆಗಳು';

  @override
  String get calendarSettingsBadges => 'ಪ್ರೀಮಿಯರ್ ಮತ್ತು ಫಿನಾಲೆ ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'ಪ್ರೀಮಿಯರ್‌ಗಳು, ಅಂತಿಮ ಸಂಚಿಕೆಗಳು ಮತ್ತು ಹೊಸ ಸೀಸನ್‌ಗಳನ್ನು ಗುರುತಿಸಿ';

  @override
  String get calendarSettingsColorBy => 'ಬಣ್ಣದ ಆಧಾರ';

  @override
  String get calendarSettingsColorByDescription =>
      'ವಿಧವು ಸಂಚಿಕೆಗಳು ಮತ್ತು ಚಲನಚಿತ್ರಗಳನ್ನು ಪ್ರತ್ಯೇಕಿಸಿ ತೋರಿಸುತ್ತದೆ. ಸ್ಥಿತಿಯು ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿರುವವು, ಮುಂದೆ ಬರಲಿರುವವು ಅಥವಾ ಲಭ್ಯವಿಲ್ಲದವುಗಳನ್ನು ತೋರಿಸುತ್ತದೆ.';

  @override
  String get calendarSettingsColorByType => 'ಟೈಪ್ ಮಾಡಿ';

  @override
  String get calendarSettingsImageType => 'ಕಾರ್ಡ್ ಚಿತ್ರ';

  @override
  String get calendarSettingsImageTypeDescription =>
      'ಕೌಂಟ್‌ಡೌನ್ ಸಾಲುಗಳ ಮೇಲಿನ ಚಿತ್ರ';

  @override
  String get calendarSettingsSpoilerSafe => 'ಸ್ಪಾಯ್ಲರ್ ಸುರಕ್ಷಿತ';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'ನೀವು ಇನ್ನೂ ನೋಡದ ಸರಣಿಗಳ ಸಂಚಿಕೆ ಶೀರ್ಷಿಕೆಗಳು ಮತ್ತು ಚಿತ್ರಗಳನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get calendarSettingsActions => 'ಕ್ರಿಯೆಗಳು';

  @override
  String get calendarSettingsSelectAction => 'ಐಟಂ ಆಯ್ಕೆಮಾಡುವಾಗ';

  @override
  String get calendarSettingsSelectActionDescription =>
      'ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿ ಈಗಾಗಲೇ ಇರುವ ಐಟಂ ಮೇಲೆ OK ಒತ್ತಿದರೆ ಅಥವಾ ಟ್ಯಾಪ್ ಮಾಡಿದರೆ ಏನಾಗುತ್ತದೆ';

  @override
  String get calendarSettingsSelectDetails => 'ವಿವರಗಳನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get calendarSettingsSelectPlay => 'ಲೈಬ್ರರಿಯಲ್ಲಿರುವಾಗ ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get calendarSettingsRequestButton => 'ವಿನಂತಿ ಬಟನ್';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'ಲಭ್ಯವಿಲ್ಲದ ಚಲನಚಿತ್ರಗಳು ಮತ್ತು ಸೀಸನ್‌ಗಳಲ್ಲಿ Seerr ವಿನಂತಿ ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get calendarSettingsReminders => 'ಜ್ಞಾಪನೆಗಳು';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'ನಿಮ್ಮ ಲೈಬ್ರರಿಗೆ ಹೊಸ ಶೀರ್ಷಿಕೆ ಬಂದಾಗ ಅಧಿಸೂಚನೆ ಕಳುಹಿಸುವ \'ನೆನಪಿಸಿ\' ಬಟನ್ ತೋರಿಸಿ';

  @override
  String get calendarRowSeeAll => 'ಎಲ್ಲವನ್ನೂ ನೋಡಿ ಕಾರ್ಡ್';

  @override
  String get calendarRowSeeAllSubtitle =>
      'ಕ್ಯಾಲೆಂಡರ್ ತೆರೆಯುವ ಕಾರ್ಡ್‌ನೊಂದಿಗೆ ಮುಂಬರುವ ಸಾಲುಗಳನ್ನು ಕೊನೆಗೊಳಿಸಿ';

  @override
  String get showNextAirDate => 'ಕೊನೆಯಲ್ಲಿ ಮುಂದಿನ ಪ್ರಸಾರದ ದಿನಾಂಕ';

  @override
  String get showNextAirDateSubtitle =>
      'ಮುಂದಿನ ಸಂಚಿಕೆ ಇನ್ನೂ ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿ ಇಲ್ಲದಿದ್ದಾಗ, ಸಂಚಿಕೆ ಮುಗಿದ ಕಾರ್ಡ್‌ನಲ್ಲಿ ಅದು ಯಾವಾಗ ಪ್ರಸಾರವಾಗುತ್ತದೆ ಎಂದು ತೋರಿಸುತ್ತದೆ';

  @override
  String get afterHoursTitle => 'ಆಫ್ಟರ್ ಅವರ್ಸ್';

  @override
  String get afterHoursUnlocked => 'ಆಫ್ಟರ್ ಅವರ್ಸ್ ಅನ್‌ಲಾಕ್ ಆಗಿದೆ';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇನ್ನೂ $count ಬಾರಿ ಒತ್ತಿ',
      one: 'ಇನ್ನೂ 1 ಬಾರಿ ಒತ್ತಿ',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇನ್ನೂ $count ಬಾರಿ ಟ್ಯಾಪ್ ಮಾಡಿ',
      one: 'ಇನ್ನೂ 1 ಬಾರಿ ಟ್ಯಾಪ್ ಮಾಡಿ',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'ಪ್ಲೇ ಮಾಡಿ';

  @override
  String get afterHoursLeaderboards => 'ಲೀಡರ್‌ಬೋರ್ಡ್‌ಗಳು';

  @override
  String get afterHoursTop3 => 'ಟಾಪ್ 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server ನ ಸ್ಕೋರ್‌ಗಳು';
  }

  @override
  String get afterHoursScoresOnDevice => 'ಈ ಸಾಧನದಲ್ಲಿನ ಸ್ಕೋರ್‌ಗಳು';

  @override
  String get afterHoursGameOver => 'ಆಟ ಮುಗಿಯಿತು';

  @override
  String afterHoursNewRank(int rank) {
    return 'ಲೀಡರ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿ ಹೊಸ #$rank ಸ್ಥಾನ';
  }

  @override
  String get afterHoursPlayAgain => 'ಮತ್ತೆ ಆಡಿ';

  @override
  String get afterHoursBackToArcade => 'ಆರ್ಕೇಡ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get afterHoursArcade => 'ಆರ್ಕೇಡ್';

  @override
  String get afterHoursLandscapeNote =>
      'ಆಡುವಾಗ ಲ್ಯಾಂಡ್‌ಸ್ಕೇಪ್ ಮೋಡ್‌ಗೆ ತಿರುಗುತ್ತದೆ';

  @override
  String get afterHoursTouch => 'ಟಚ್';

  @override
  String get afterHoursNewTag => 'ಹೊಸದು';

  @override
  String get afterHoursNoScores => 'ಇನ್ನೂ ಯಾವುದೇ ಸ್ಕೋರ್‌ಗಳಿಲ್ಲ';

  @override
  String get afterHoursPerfect => 'ಪರ್ಫೆಕ್ಟ್';

  @override
  String get afterHoursBoxSet => 'ಬಾಕ್ಸ್ ಸೆಟ್';

  @override
  String get afterHoursBufferRun => 'ಬಫರ್ ರನ್';

  @override
  String get afterHoursBufferRunGenre =>
      'ಗುರುತ್ವಾಕರ್ಷಣೆ ಬದಲಾಗುವ ಎಂಡ್‌ಲೆಸ್ ರನ್ನರ್';

  @override
  String get afterHoursBufferRunPitch =>
      'ಲೋಡಿಂಗ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿರುವ ರನ್ನರ್‌ಗೆ ಕೊನೆಗೂ ಓಡಲು ಜಾಗ ಸಿಕ್ಕಿದೆ. ಡಬಲ್ ಜಂಪ್ ಮಾಡಿದರೆ ಗುರುತ್ವಾಕರ್ಷಣೆ ಅದನ್ನು ಮೇಲ್ಛಾವಣಿಗೆ ತಿರುಗಿಸುತ್ತದೆ.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK ಜಿಗಿಯಲು, ಗಾಳಿಯಲ್ಲಿ ಮತ್ತೊಮ್ಮೆ ಬದಿ ಬದಲಿಸಲು. ಕೆಳಗೆ ಸ್ಲೈಡ್ ಮಾಡಲು. ಛಾವಣಿಯಲ್ಲಿ ಮೇಲೆ-ಕೆಳಗೆ ಅದಲುಬದಲಾಗುತ್ತವೆ.';

  @override
  String get afterHoursBufferRunTouch =>
      'ಹಾರಲು ಟ್ಯಾಪ್, ತಿರುಗಲು ಗಾಳಿಯಲ್ಲಿ ಮತ್ತೆ ಟ್ಯಾಪ್ ಮಾಡಿ. ಜಾರಲು ಓಡುವ ಬದಿಗೆ ಸ್ವೈಪ್ ಮಾಡಿ.';

  @override
  String get afterHoursFastForward => 'ಫಾಸ್ಟ್ ಫಾರ್ವರ್ಡ್';

  @override
  String get afterHoursFastForwardGenre => 'ಮೂರು ಲೇನ್‌ಗಳ ರನ್ನರ್';

  @override
  String get afterHoursFastForwardPitch =>
      'ಮೂರು ಲಾಬಿ ಸಾಲುಗಳಲ್ಲಿ ವೇಗದ ಓಟ. ಕೆಳಗಿನ ಅಡೆತಡೆಗಳನ್ನು ಹಾರಿ, ಪಾಪ್‌ಕಾರ್ನ್ ಬಂಡಿಗಳು ಯಾರಿಗೂ ದಾರಿ ಬಿಡುವುದಿಲ್ಲ ಎಂಬುದು ನೆನಪಿರಲಿ.';

  @override
  String get afterHoursFastForwardRemote =>
      'ಮೇಲೆ ಮತ್ತು ಕೆಳಗೆ ಒತ್ತಿದರೆ ಲೇನ್ ಬದಲಾಗುತ್ತದೆ. OK ಒತ್ತಿದರೆ ಹಾರಬಹುದು.';

  @override
  String get afterHoursFastForwardTouch =>
      'ಸಾಲು ಬದಲಿಸಲು ಮೇಲೆ ಅಥವಾ ಕೆಳಗೆ ಸ್ವೈಪ್ ಮಾಡಿ. ಹಾರಲು ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get afterHoursCableCrawl => 'ಕೇಬಲ್ ಕ್ರಾಲ್';

  @override
  String get afterHoursCableCrawlGenre => 'ಗ್ರಿಡ್ ಕ್ರಾಲರ್';

  @override
  String get afterHoursCableCrawlPitch =>
      'ಟಿವಿ ಕ್ಯಾಬಿನೆಟ್ ಹಿಂದೆ HDMI ಕೇಬಲ್ ತಿರುಗಿಸಿ ಸಿಗ್ನಲ್‌ಗೆ ಜೋಡಿಸಿ. ಪ್ರತಿ ಸಿಗ್ನಲ್ ಬಾರ್‌ಗೆ ಅದು ಇನ್ನಷ್ಟು ಉದ್ದವಾಗುತ್ತದೆ.';

  @override
  String get afterHoursCableCrawlRemote =>
      'ಬಾಣದ ಬಟನ್‌ಗಳು ದಿಕ್ಕು ತಿರುಗಿಸುತ್ತವೆ. ಕೇಬಲ್ ನಿಲ್ಲುವುದಿಲ್ಲ.';

  @override
  String get afterHoursCableCrawlTouch => 'ತಿರುಗಲು ಸ್ವೈಪ್ ಮಾಡಿ.';

  @override
  String get afterHoursCaseStack => 'ಕೇಸ್ ಸ್ಟ್ಯಾಕ್';

  @override
  String get afterHoursCaseStackGenre => 'ಒಂದೇ ಬಟನ್‌ನ ಸ್ಟ್ಯಾಕರ್';

  @override
  String get afterHoursCaseStackPitch =>
      'ನಿಮ್ಮದೇ ಲೈಬ್ರರಿಯ ಶೀರ್ಷಿಕೆಗಳಿರುವ Blu-ray ಕೇಸ್‌ಗಳಿಂದ ಶೆಲ್ಫ್ ಎತ್ತರದ ಗೋಪುರ ಕಟ್ಟಿ. ಅಂಚಿನಿಂದ ಹೊರಗೆ ಚಾಚಿದ್ದನ್ನು ಕತ್ತರಿಸಲಾಗುತ್ತದೆ, ಆದ್ದರಿಂದ ಸರಿಯಾಗಿ ಜೋಡಿಸಿ.';

  @override
  String get afterHoursCaseStackRemote => 'OK ಒತ್ತಿದರೆ ಕೇಸ್ ಬೀಳುತ್ತದೆ.';

  @override
  String get afterHoursCaseStackTouch => 'ಕೆಳಗೆ ಬಿಡಲು ಎಲ್ಲಾದರೂ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get afterHoursPixelPurge => 'ಪಿಕ್ಸೆಲ್ ಪರ್ಜ್';

  @override
  String get afterHoursPixelPurgeGenre => 'ಪ್ಯಾಡಲ್ ಬ್ರೇಕರ್';

  @override
  String get afterHoursPixelPurgePitch =>
      'ಕೆಟ್ಟ ಎನ್‌ಕೋಡ್‌ನಿಂದ ಚಿತ್ರದ ತುಂಬ ಚೌಕಾಕಾರದ ಬ್ಲಾಕ್‌ಗಳು ಸೇರಿವೆ, ಅವು ಪ್ರತಿ ಸೆಕೆಂಡಿಗೂ ಸ್ವಲ್ಪ ಕೆಳಗೆ ಇಳಿಯುತ್ತವೆ. ಅವು ಸೀಕ್ ಬಾರ್ ತಲುಪುವ ಮುನ್ನ, ಸೀಕ್ ಬಾರ್‌ನಿಂದ ಪ್ಲೇ ಬಟನ್ ಅನ್ನು ಚಿಮ್ಮಿಸಿ ಅವುಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'ಸ್ಕ್ರಬ್ಬರ್ ಸರಿಸಲು ಎಡ ಮತ್ತು ಬಲ ಒತ್ತಿ. ಚೆಂಡು ತಾನಾಗಿಯೇ ಹೊರಡುತ್ತದೆ.';

  @override
  String get afterHoursPixelPurgeTouch => 'ಸ್ಕ್ರಬ್ಬರ್ ಸರಿಸಲು ಎಳೆಯಿರಿ.';

  @override
  String get afterHoursHowToPlay => 'ಆಡುವುದು ಹೇಗೆ';

  @override
  String get afterHoursStart => 'ಪ್ರಾರಂಭ';

  @override
  String get afterHoursBackToGame => 'ಆಟಕ್ಕೆ ಹಿಂತಿರುಗಿ';

  @override
  String get afterHoursEnemies => 'ಶತ್ರುಗಳು';

  @override
  String get afterHoursObstacles => 'ಅಡೆತಡೆಗಳು';

  @override
  String get afterHoursPowerups => 'ಪವರ್‌ಅಪ್‌ಗಳು';

  @override
  String get afterHoursCastShieldLine => 'ಒಂದು ಪೆಟ್ಟನ್ನು ತಡೆಯುವ ಗುರಾಣಿ.';

  @override
  String get afterHoursCastPointsLine => 'ಪ್ರತಿಯೊಂದಕ್ಕೆ 25 ಅಂಕಗಳು.';

  @override
  String get afterHoursCastLagBat => 'ಲ್ಯಾಗ್ ಬ್ಯಾಟ್';

  @override
  String get afterHoursCastLagBatLine =>
      'ತಲೆಯ ಎತ್ತರದಲ್ಲಿ ಹಾರಿ ಬರುತ್ತದೆ. ಕೆಳಗೆ ಜಾರಿ.';

  @override
  String get afterHoursCastGremlin => 'ಸ್ಟ್ಯಾಟಿಕ್ ಗ್ರೆಮ್ಲಿನ್';

  @override
  String get afterHoursCastGremlinLine =>
      'ನೆಲ ಅಥವಾ ಛಾವಣಿಯಲ್ಲಿ ಜಿಗಿಯುತ್ತಾ ಬರುತ್ತದೆ. ಹಾರಿ.';

  @override
  String get afterHoursCastCable => 'ಕೇಬಲ್ ಸುರುಳಿ';

  @override
  String get afterHoursCastCableLine =>
      'ನೆಲ ಅಥವಾ ಛಾವಣಿಗೆ ತಾಗಿರುತ್ತದೆ. ಹಾರಿ ತಪ್ಪಿಸಿ.';

  @override
  String get afterHoursCastBanner => 'ಬಫರಿಂಗ್ ಬ್ಯಾನರ್';

  @override
  String get afterHoursCastBannerLine =>
      'ಬೋರ್ಡ್ ಕೆಳಗೆ ಸ್ಲೈಡ್ ಮಾಡಿ. ಅದರ ಕಂಬ ಆ ಬದಿ ಗೋಡೆಯಂತಿದೆ.';

  @override
  String get afterHoursCastSkipIntro => 'ಇಂಟ್ರೋ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get afterHoursCastSkipIntroLine =>
      'ಮೂರು ಸೆಕೆಂಡ್ ವೇಗವಾಗಿ ನುಗ್ಗಿ ಎಲ್ಲವನ್ನೂ ಒಡೆಯುತ್ತದೆ.';

  @override
  String get afterHoursCastPopcorn => 'ಪಾಪ್‌ಕಾರ್ನ್';

  @override
  String get afterHoursCastRollingReel => 'ಸಡಿಲ ರೀಲ್';

  @override
  String get afterHoursCastRollingReelLine =>
      'ನಿಮ್ಮ ಓಟಕ್ಕಿಂತ ವೇಗವಾಗಿ ಲೇನ್‌ನಲ್ಲಿ ಉರುಳುತ್ತದೆ. ಜಿಗಿಯಿರಿ.';

  @override
  String get afterHoursCastUsher => 'ಥಿಯೇಟರ್ ಸಿಬ್ಬಂದಿ';

  @override
  String get afterHoursCastUsherLine =>
      'ನಿಮ್ಮತ್ತ ನಡೆದು ಬಂದು ಒಮ್ಮೆ ಲೇನ್ ಬದಲಾಯಿಸುತ್ತಾರೆ.';

  @override
  String get afterHoursCastVelvetRope => 'ವೆಲ್ವೆಟ್ ಹಗ್ಗ';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'ಕೆಳಗಿದೆ. ಜಿಗಿಯಿರಿ ಅಥವಾ ಲೇನ್ ಬದಲಾಯಿಸಿ.';

  @override
  String get afterHoursCastPopcornCart => 'ಪಾಪ್‌ಕಾರ್ನ್ ಗಾಡಿ';

  @override
  String get afterHoursCastPopcornCartLine =>
      'ಜಿಗಿಯಲು ಆಗದಷ್ಟು ಎತ್ತರವಿದೆ. ಲೇನ್ ಬದಲಾಯಿಸಿ.';

  @override
  String get afterHoursCastFrontRowPass => 'ಮುಂದಿನ ಸಾಲಿನ ಪಾಸ್';

  @override
  String get afterHoursCastMagnet => 'ಆಯಸ್ಕಾಂತ';

  @override
  String get afterHoursCastMagnetLine =>
      '8 ಸೆಕೆಂಡುಗಳ ಕಾಲ ಎಲ್ಲಾ ಲೇನ್‌ಗಳ ಟಿಕೆಟ್‌ಗಳನ್ನು ಸೆಳೆಯುತ್ತದೆ.';

  @override
  String get afterHoursCastTicket => 'ಟಿಕೆಟ್';

  @override
  String get afterHoursCastBug => 'ಅಡಚಣೆ ಹುಳ';

  @override
  String get afterHoursCastBugLine => 'ಮನಬಂದಂತೆ ಅಲೆಯುತ್ತದೆ.';

  @override
  String get afterHoursCastTangle => 'ಸಿಕ್ಕು';

  @override
  String get afterHoursCastTangleLine =>
      'ನಿಮ್ಮ ಪ್ಲಗ್ ಅನ್ನು ನಿಧಾನವಾಗಿ ಬೆನ್ನಟ್ಟುತ್ತದೆ.';

  @override
  String get afterHoursCastStatic => 'ಸ್ಥಿರ';

  @override
  String get afterHoursCastStaticLine =>
      'ನಿಷ್ಕ್ರಿಯ ಸೆಲ್. ಪ್ರತಿ ಮೂರನೇ ಸಿಗ್ನಲ್‌ಗೆ ಒಂದು ಮೂಡುತ್ತದೆ.';

  @override
  String get afterHoursCastBrick => 'ಪವರ್ ಬ್ರಿಕ್';

  @override
  String get afterHoursCastBrickLine => 'ಪ್ರತಿ ಐದನೇ ಸಿಗ್ನಲ್‌ಗೆ 2×2 ಬ್ಲಾಕ್.';

  @override
  String get afterHoursCastGhost => 'ಭೂತ';

  @override
  String get afterHoursCastGhostLine =>
      '5 ಸೆಕೆಂಡುಗಳ ಕಾಲ ಅಂಚು ಬಿಟ್ಟು ಎಲ್ಲದರ ಮೂಲಕ ಸಾಗಬಹುದು.';

  @override
  String get afterHoursCastSnip => 'ಕತ್ತರಿ';

  @override
  String get afterHoursCastSnipLine =>
      'ಬೋನಸ್ ಅಂಕಗಳಿಗಾಗಿ ಕೇಬಲ್ ಅನ್ನು ಅರ್ಧಕ್ಕೆ ಕತ್ತರಿಸುತ್ತದೆ.';

  @override
  String get afterHoursCastSignal => 'ಸಿಗ್ನಲ್';

  @override
  String get afterHoursCastSignalLine => 'ಅಂಕಗಳು ಮತ್ತು ಇನ್ನೂ 2 ಭಾಗಗಳು.';

  @override
  String get afterHoursCastShelfCat => 'ಶೆಲ್ಫ್ ಬೆಕ್ಕು';

  @override
  String get afterHoursCastShelfCatLine =>
      'ಬರುವ ಕೇಸ್ ಅನ್ನು ಹೊಡೆಯುತ್ತದೆ, ಆದ್ದರಿಂದ ಅದು ವೇಗವಾಗಿ ಜಾರುತ್ತದೆ.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray ಕೇಸ್';

  @override
  String get afterHoursCastBluCaseLine =>
      'ನಿಮ್ಮ ಲೈಬ್ರರಿಯ ಒಂದು ಶೀರ್ಷಿಕೆ. ಹೊರಚಾಚಿದ ಭಾಗ ಕತ್ತರಿಸಲ್ಪಡುತ್ತದೆ.';

  @override
  String get afterHoursCastSteelbook => 'ಸ್ಟೀಲ್‌ಬುಕ್';

  @override
  String get afterHoursCastSteelbookLine =>
      'ಪ್ರತಿ ಹತ್ತನೇ ಕೇಸ್. ಬಹಳ ವೇಗವಾಗಿ ಜಾರುತ್ತದೆ.';

  @override
  String get afterHoursCastPerfect => 'ನಿಖರ ಡ್ರಾಪ್';

  @override
  String get afterHoursCastPerfectLine =>
      'ಸರಿಯಾಗಿ ಮೇಲೆ ಇರಿಸಿದರೆ ಸ್ಟ್ಯಾಕ್ ಸ್ವಲ್ಪ ಅಗಲವಾಗುತ್ತದೆ.';

  @override
  String get afterHoursCastBoxSet => 'ಬಾಕ್ಸ್ ಸೆಟ್';

  @override
  String get afterHoursCastBoxSetLine =>
      'ಸತತ 3 ನಿಖರ ಡ್ರಾಪ್‌ಗಳು ಅದನ್ನು ತುಂಬಾ ಅಗಲವಾಗಿಸುತ್ತವೆ.';

  @override
  String get afterHoursCastDeadPixel => 'ಡೆಡ್ ಪಿಕ್ಸೆಲ್';

  @override
  String get afterHoursCastDeadPixelLine =>
      'ತೆರವಾದ ಬ್ಲಾಕ್‌ಗಳಿಂದ ಬೀಳುತ್ತದೆ. ಹಿಡಿದರೆ ಸ್ಕ್ರಬ್ಬರ್ ಚಿಕ್ಕದಾಗುತ್ತದೆ.';

  @override
  String get afterHoursCastMacroblock => 'ಮ್ಯಾಕ್ರೋಬ್ಲಾಕ್';

  @override
  String get afterHoursCastMacroblockLine => 'ಒಂದೇ ಹೊಡೆತಕ್ಕೆ ತೆರವಾಗುತ್ತದೆ.';

  @override
  String get afterHoursCastKeyframe => 'ಕೀಫ್ರೇಮ್';

  @override
  String get afterHoursCastKeyframeLine =>
      '3 ಹೊಡೆತಗಳಲ್ಲಿ ಒಡೆದು ಪವರ್‌ಅಪ್ ನೀಡುತ್ತದೆ.';

  @override
  String get afterHoursCastHdrLine =>
      '8 ಸೆಕೆಂಡುಗಳ ಕಾಲ ದುಪ್ಪಟ್ಟು ಅಗಲದ ಸ್ಕ್ರಬ್ಬರ್.';

  @override
  String get afterHoursCastBufferNet => 'ಬಫರ್';

  @override
  String get afterHoursCastBufferNetLine =>
      'ಸ್ಕ್ರಬ್ಬರ್ ಕೆಳಗೆ ಒಂದು ಮಿಸ್‌ನಿಂದ ರಕ್ಷಿಸುವ ಬಲೆ.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'ಹಾರಲು ಟ್ಯಾಪ್, ಬದಿ ತಿರುಗಲು ಗಾಳಿಯಲ್ಲೇ ಮತ್ತೆ ಟ್ಯಾಪ್ ಮಾಡಿ. ಜಾರಲು ನಿಮ್ಮ ಬದಿಗೆ ಸ್ವೈಪ್ ಮಾಡಿ.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'ಎಡ ಮತ್ತು ಬಲ ಸ್ಕ್ರಬ್ಬರ್ ಅನ್ನು ಸರಿಸುತ್ತವೆ.';

  @override
  String get remoteMediaNotificationTitle => 'ರಿಮೋಟ್ ಪ್ಲೇಬ್ಯಾಕ್ ಅಧಿಸೂಚನೆ';

  @override
  String get remoteMediaNotificationSubtitle =>
      'ಇನ್ನೊಂದು ಸಾಧನದಲ್ಲಿ ವೀಕ್ಷಿಸುತ್ತಿರುವಾಗ ಸಿಸ್ಟಂ ಮೀಡಿಯಾ ನಿಯಂತ್ರಣಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get remoteActivityWatching => 'Moonfin ನಲ್ಲಿ ವೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get remoteActivityListening => 'Moonfin ನಲ್ಲಿ ಕೇಳಲಾಗುತ್ತಿದೆ';

  @override
  String get clickpadSeeking => 'ಕ್ಲಿಕ್‌ಪ್ಯಾಡ್ ಸೀಕಿಂಗ್ ಅನುಮತಿಸಿ';

  @override
  String get clickpadSeekingDescription =>
      'ಎಡ, ಬಲ ಮತ್ತು ಟಚ್‌ಪ್ಯಾಡ್ ಸ್ವೈಪ್‌ಗಳು ಯಾವಾಗ ಸೀಕ್ ಮಾಡಬಹುದು ಎಂಬುದನ್ನು ಆಯ್ಕೆಮಾಡಿ. ಇಲ್ಲದಿದ್ದರೆ ಮೊದಲ ಒತ್ತುವಿಕೆ ಅಥವಾ ಸ್ವೈಪ್ ನಿಯಂತ್ರಣಗಳನ್ನು ತೋರಿಸುತ್ತದೆ.';

  @override
  String get clickpadSeekingControlsVisible => 'ನಿಯಂತ್ರಣಗಳು ಕಾಣಿಸುತ್ತಿರುವಾಗ';

  @override
  String get clickpadSeekingPausedOnly => 'ವಿರಾಮದಲ್ಲಿರುವಾಗ ಮಾತ್ರ';

  @override
  String get topNavbarStyle => 'ಮೇಲಿನ ಬಾರ್ ಶೈಲಿ';

  @override
  String get topNavbarStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get topNavbarStyleTabline => 'ಟ್ಯಾಬ್‌ಲೈನ್';

  @override
  String get topNavbarStyleAtlas => 'ಅಟ್ಲಾಸ್';

  @override
  String get topNavbarStyleClassicHint => 'ಸಾಮಾನ್ಯ ಬಾರ್';

  @override
  String get topNavbarStyleTablineHint =>
      'ಪಿಲ್ ಇಲ್ಲದೆ, ಅಡಿಗೆರೆಯಿರುವ ಪಠ್ಯ ಟ್ಯಾಬ್‌ಗಳು';

  @override
  String get topNavbarStyleAtlasHint =>
      'ಶಾರ್ಟ್‌ಕಟ್‌ಗಳು ಮತ್ತು ಚಿತ್ರಗಳಿರುವ ಪ್ಯಾನೆಲ್ ತೆರೆಯುವ ಟ್ಯಾಬ್‌ಗಳು';

  @override
  String get sidebarStyle => 'ಸೈಡ್‌ಬಾರ್ ಶೈಲಿ';

  @override
  String get sidebarStyleClassic => 'ಕ್ಲಾಸಿಕ್';

  @override
  String get sidebarStyleReel => 'ರೀಲ್';

  @override
  String get sidebarStyleMosaic => 'ಮೊಸಾಯಿಕ್';

  @override
  String get sidebarStyleClassicHint => 'ಸಾಮಾನ್ಯ ಸೈಡ್‌ಬಾರ್';

  @override
  String get sidebarStyleReelHint => 'ವಿಭಾಗಗಳ ನಡುವೆ ತಿರುಗುವ ಚಕ್ರ';

  @override
  String get sidebarStyleMosaicHint => 'ಲೈಬ್ರರಿ ಚಿತ್ರಗಳಿರುವ ಟೈಲ್‌ಗಳ ಪ್ಯಾನೆಲ್';

  @override
  String navContinueIn(String section) {
    return '$section ನಲ್ಲಿ ಮುಂದುವರಿಸಿ';
  }

  @override
  String navFeatured(String title) {
    return 'ವಿಶೇಷ: $title';
  }

  @override
  String get navOpenMenu => 'ಮೆನು ತೆರೆಯಿರಿ';

  @override
  String get navReelSwipeHint =>
      'ತಿರುಗಿಸಲು ಸ್ವೈಪ್ ಮಾಡಿ, ಹೋಗಲು ಮಧ್ಯದಲ್ಲಿ ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'ನಿಮಗೆ $genres ಇಷ್ಟವಾದ ಕಾರಣ';
  }

  @override
  String get siloSectionBecauseYouWatched => 'ನೀವು ನೋಡಿದ ಕಾರಣ';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'ನೀವು $title ನೋಡಿದ ಕಾರಣ';
  }

  @override
  String get siloSectionForYou => 'ನಿಮಗಾಗಿ';

  @override
  String get siloSectionHiddenGems => 'ಅಪರೂಪದ ರತ್ನಗಳು';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'ನಿಮ್ಮ ಲೈಬ್ರರಿಯಲ್ಲಿ ಹೆಚ್ಚು ರೇಟಿಂಗ್ ಪಡೆದವು';

  @override
  String get siloSectionNextInYourSeries => 'ನಿಮ್ಮ ಸರಣಿಗಳಲ್ಲಿ ಮುಂದಿನದು';

  @override
  String get siloSectionPickedFromYourHistory =>
      'ನಿಮ್ಮ ಇತಿಹಾಸದಿಂದ ಆಯ್ಕೆಮಾಡಿದವು';

  @override
  String get siloSectionPopularOnServer => 'ಈ ಸರ್ವರ್‌ನಲ್ಲಿ ಜನಪ್ರಿಯ';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'ನಿಮ್ಮಂತಹ ಪ್ರೊಫೈಲ್‌ಗಳು ಮೆಚ್ಚಿದವು';

  @override
  String get siloSectionRandomPicks => 'ಯಾದೃಚ್ಛಿಕ ಆಯ್ಕೆಗಳು';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದ ಆಡಿಯೋಬುಕ್‌ಗಳು';

  @override
  String get siloSectionRecentlyAddedEbooks => 'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದ ಇಬುಕ್‌ಗಳು';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library ನಲ್ಲಿ ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದವು';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದ ಮಂಗಾ';

  @override
  String get siloSectionRecentlyAddedMovies => 'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionRecentlyAddedTv => 'ಇತ್ತೀಚೆಗೆ ಸೇರಿಸಿದ ಟಿವಿ ಸರಣಿಗಳು';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಆಡಿಯೋಬುಕ್‌ಗಳು';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಇಬುಕ್‌ಗಳು';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library ನಲ್ಲಿ ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಸಂಚಿಕೆಗಳು';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library ನಲ್ಲಿ ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದವು';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಮಂಗಾ';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'ಇತ್ತೀಚೆಗೆ ಬಿಡುಗಡೆಯಾದ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionRecommendedForYou => 'ನಿಮಗಾಗಿ ಶಿಫಾರಸುಗಳು';

  @override
  String get siloSectionReturningShows => 'ಮರಳುತ್ತಿರುವ ಸರಣಿಗಳು';

  @override
  String get siloSectionSeasonalChristmasClassics => 'ಕ್ರಿಸ್‌ಮಸ್ ಕ್ಲಾಸಿಕ್‌ಗಳು';

  @override
  String get siloSectionSeasonalChristmasComedies =>
      'ಕ್ರಿಸ್‌ಮಸ್ ಹಾಸ್ಯ ಚಿತ್ರಗಳು';

  @override
  String get siloSectionSeasonalChristmasFamily => 'ಕೌಟುಂಬಿಕ ಕ್ರಿಸ್‌ಮಸ್';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'ಕ್ರಿಸ್‌ಮಸ್ ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark ಕ್ರಿಸ್ಮಸ್';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'ಕ್ರಿಸ್‌ಮಸ್ ರೊಮ್ಯಾಂಟಿಕ್ ಕಾಮಿಡಿಗಳು';

  @override
  String get siloSectionSeasonalEasterFaith => 'ಈಸ್ಟರ್ ಕಥೆಗಳು';

  @override
  String get siloSectionSeasonalEasterFamily => 'ಈಸ್ಟರ್ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'ಕುಟುಂಬದ ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'ಕುಟುಂಬದ ಚಲನಚಿತ್ರ ರಾತ್ರಿ';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'ಅನಿಮೇಟೆಡ್ ಹ್ಯಾಲೋವೀನ್';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'ಕೌಟುಂಬಿಕ ಹ್ಯಾಲೋವೀನ್';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'ಹ್ಯಾಲೋವೀನ್ ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'ಹ್ಯಾಲೋವೀನ್ ಹಾರರ್';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ಹ್ಯಾಲೋವೀನ್ ಟಿವಿ';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'ಹೊಸ ವರ್ಷದ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'ಶನಿವಾರ ಬೆಳಗಿನ ಕಾರ್ಟೂನ್‌ಗಳು';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'ಶನಿವಾರ ಬೆಳಗಿನ ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90ರ ದಶಕದ ಶನಿವಾರದ ಬೆಳಗು';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'ಐರಿಶ್ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'ಐರಿಶ್ ಟಿವಿ';

  @override
  String get siloSectionSeasonalSummerBlockbusters =>
      'ಬೇಸಿಗೆಯ ಬ್ಲಾಕ್‌ಬಸ್ಟರ್‌ಗಳು';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'ಕ್ಲಾಸಿಕ್ ಬೇಸಿಗೆ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'ಬೇಸಿಗೆಯ ಹಳೆಯ ನೆನಪುಗಳು';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'ಥ್ಯಾಂಕ್ಸ್‌ಗಿವಿಂಗ್ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'ಸಂತೋಷ ನೀಡುವ ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'ಪ್ರೇಮಿಗಳ ದಿನದ ಮೆಚ್ಚಿನವುಗಳು';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'ಕ್ಲಾಸಿಕ್ ಪ್ರೇಮಕಥೆಗಳು';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'ರೊಮ್ಯಾಂಟಿಕ್ ಡ್ರಾಮಾಗಳು';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'ಪ್ರೇಮಿಗಳ ದಿನದ ರೊಮ್ಯಾಂಟಿಕ್ ಕಾಮಿಡಿಗಳು';

  @override
  String get siloSectionSeasonalPicks => 'ಕಾಲೋಚಿತ ಆಯ್ಕೆಗಳು';

  @override
  String siloSectionTopGenre(String genre) {
    return 'ಅತ್ಯುತ್ತಮ $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'ಇಂದಿನ ಅತ್ಯುತ್ತಮ ಆಯ್ಕೆಗಳು';

  @override
  String get siloSectionTopRated => 'ಅತಿ ಹೆಚ್ಚು ರೇಟಿಂಗ್ ಪಡೆದವು';

  @override
  String get siloSectionTopRatedMovies => 'ಅತ್ಯಧಿಕ ರೇಟಿಂಗ್ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get siloSectionTopRatedTv => 'ಅತ್ಯಧಿಕ ರೇಟಿಂಗ್ ಟಿವಿ ಸರಣಿಗಳು';

  @override
  String get siloSectionTrendingOnServer => 'ಸರ್ವರ್‌ನಲ್ಲಿ ಟ್ರೆಂಡಿಂಗ್';

  @override
  String get siloSectionTrendingThisWeek => 'ಈ ವಾರದ ಟ್ರೆಂಡಿಂಗ್';

  @override
  String get recordingsScopeMine => 'ನನ್ನವು';

  @override
  String get recordingsScopeEveryone => 'ಎಲ್ಲರವು';

  @override
  String get myRecordings => 'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get myRecordingsEmpty =>
      'ನೀವು ನಿಗದಿಪಡಿಸಿದ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get addToMyRecordings => 'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳಿಗೆ ಸೇರಿಸಿ';

  @override
  String get addedToMyRecordings => 'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳಿಗೆ ಸೇರಿಸಲಾಗಿದೆ';

  @override
  String get addSeriesToMyRecordings => 'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳಿಗೆ ಸರಣಿ ಸೇರಿಸಿ';

  @override
  String ownerRecordingOne(String name) {
    return '$name ಇದನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡುತ್ತಿದ್ದಾರೆ';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first ಮತ್ತು $second ಇದನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡುತ್ತಿದ್ದಾರೆ';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇತರ $count ಬಳಕೆದಾರರು ಇದನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡುತ್ತಿದ್ದಾರೆ',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name ಸಹ ಇದಕ್ಕಾಗಿ ಕಾಯುತ್ತಿದ್ದಾರೆ';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first ಮತ್ತು $second ಸಹ ಇದಕ್ಕಾಗಿ ಕಾಯುತ್ತಿದ್ದಾರೆ';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇತರ $count ಬಳಕೆದಾರರೂ ಇದಕ್ಕಾಗಿ ಕಾಯುತ್ತಿದ್ದಾರೆ',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name ಅವರ ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು ಪಟ್ಟಿಯಲ್ಲೂ ಇದು ಇದೆ. ರದ್ದುಗೊಳಿಸಿದರೆ ಎಲ್ಲರಿಗೂ ಇದು ನಿಲ್ಲುತ್ತದೆ.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first ಮತ್ತು $second ಅವರ ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು ಪಟ್ಟಿಯಲ್ಲೂ ಇದು ಇದೆ. ರದ್ದುಗೊಳಿಸಿದರೆ ಎಲ್ಲರಿಗೂ ಇದು ನಿಲ್ಲುತ್ತದೆ.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ಇತರ $count ಬಳಕೆದಾರರಲ್ಲೂ ಇದು \'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು\' ವಿಭಾಗದಲ್ಲಿದೆ. ರದ್ದುಗೊಳಿಸಿದರೆ ಎಲ್ಲರಿಗೂ ಇದು ನಿಂತುಹೋಗುತ್ತದೆ.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'ಇದು $name ಅವರ \'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು\' ಪಟ್ಟಿಯಲ್ಲೂ ಇದೆ. ಅಳಿಸಿದರೆ ಎಲ್ಲರಿಗೂ ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'ಇದು $first ಮತ್ತು $second ಅವರ \'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು\' ಪಟ್ಟಿಯಲ್ಲೂ ಇದೆ. ಅಳಿಸಿದರೆ ಎಲ್ಲರಿಗೂ ತೆಗೆದುಹಾಕಲಾಗುತ್ತದೆ.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ಇತರ $count ಬಳಕೆದಾರರಲ್ಲೂ ಇದು \'ನನ್ನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು\' ವಿಭಾಗದಲ್ಲಿದೆ. ಅಳಿಸಿದರೆ ಎಲ್ಲರಿಗೂ ಇದು ಅಳಿಸಿಹೋಗುತ್ತದೆ.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'ಇರಿಸಿಕೊಳ್ಳಿ';

  @override
  String get sharedCancelForEveryone => 'ಎಲ್ಲರಿಗೂ ರದ್ದುಗೊಳಿಸಿ';

  @override
  String get sharedDeleteForEveryone => 'ಎಲ್ಲರಿಗೂ ಅಳಿಸಿ';

  @override
  String get sharedSeriesChange =>
      'ಇತರ ಬಳಕೆದಾರರೂ ಈ ಸರಣಿಯನ್ನು ರೆಕಾರ್ಡ್ ಮಾಡುತ್ತಿದ್ದಾರೆ. ಬದಲಾವಣೆಗಳು ಎಲ್ಲರಿಗೂ ಅನ್ವಯಿಸುತ್ತವೆ.';

  @override
  String get sharedKeepAsIs => 'ಹಾಗೆಯೇ ಇರಿಸಿ';

  @override
  String get sharedChangeForEveryone => 'ಎಲ್ಲರಿಗೂ ಬದಲಾಯಿಸಿ';

  @override
  String get showOriginalTitle => 'ಮೂಲ ಶೀರ್ಷಿಕೆಯನ್ನು ತೋರಿಸಿ';

  @override
  String get showOriginalTitleDetailsDescription =>
      'ಸ್ಥಳೀಕರಿಸಿದ ಶೀರ್ಷಿಕೆಗಿಂತ ಭಿನ್ನವಾಗಿದ್ದಾಗ ವಿವರಗಳ ಪುಟಗಳಲ್ಲಿ ಮೂಲ ಶೀರ್ಷಿಕೆಯನ್ನು ತೋರಿಸಿ';

  @override
  String get showOriginalTitleLibraryDescription =>
      'ಸ್ಥಳೀಕರಿಸಿದ ಶೀರ್ಷಿಕೆಗಿಂತ ಭಿನ್ನವಾಗಿದ್ದಾಗ ಲೈಬ್ರರಿ ಐಟಂಗಳಲ್ಲಿ ಮೂಲ ಶೀರ್ಷಿಕೆಯನ್ನು ತೋರಿಸಿ';

  @override
  String get originalTitleModeOff => 'ಆಫ್';

  @override
  String get originalTitleModeReplace => 'ಮೂಲ ಶೀರ್ಷಿಕೆಯನ್ನು ತೋರಿಸಿ';

  @override
  String get originalTitleModeSubtitle => 'ಉಪ-ಶೀರ್ಷಿಕೆಯಾಗಿ ತೋರಿಸಿ';

  @override
  String get originalTitleModeParentheses => 'ಆವರಣದಲ್ಲಿ ತೋರಿಸಿ';

  @override
  String get readerLayoutSingle => 'ಒಂದು ಪುಟ';

  @override
  String get readerLayoutTwoPage => 'ಎರಡು ಪುಟ';

  @override
  String get readerLayoutVertical => 'ಲಂಬ';

  @override
  String get readerRightToLeft => 'ಬಲದಿಂದ ಎಡಕ್ಕೆ (ಮಂಗಾ)';

  @override
  String get readerLeftToRight => 'ಎಡದಿಂದ ಬಲಕ್ಕೆ';

  @override
  String get readerThumbnails => 'ಥಂಬ್‌ನೇಲ್‌ಗಳು';

  @override
  String get readerHighlight => 'ಹೈಲೈಟ್ ಮಾಡಿ';

  @override
  String get readerHighlightSaved => 'ಹೈಲೈಟ್ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get readerTextSelected => 'ಪಠ್ಯ ಆಯ್ಕೆಮಾಡಲಾಗಿದೆ';

  @override
  String get readerSearchInDocument => 'ದಾಖಲೆಯಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get readerContents => 'ವಿಷಯಗಳು';

  @override
  String get readerHighlights => 'ಹೈಲೈಟ್‌ಗಳು';

  @override
  String get readerNoHighlights => 'ಇನ್ನೂ ಯಾವುದೇ ಹೈಲೈಟ್‌ಗಳಿಲ್ಲ';

  @override
  String get readerSettings => 'ಓದುವ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get readerThemeOriginal => 'ಮೂಲ';

  @override
  String get readerThemePaper => 'ಕಾಗದ';

  @override
  String get readerThemeQuiet => 'ಶಾಂತ';

  @override
  String get readerThemeCalm => 'ಶಾಂತ';

  @override
  String get readerThemeNight => 'ರಾತ್ರಿ';

  @override
  String get readerFontSystem => 'ಸಿಸ್ಟಂ';

  @override
  String get readerFontSerif => 'ಸೆರಿಫ್';

  @override
  String get readerFontSans => 'ಸ್ಯಾನ್ಸ್';

  @override
  String get readerFontMono => 'ಮೊನೊ';

  @override
  String get readerJustify => 'ಜಸ್ಟಿಫೈ';

  @override
  String get readerBold => 'ದಪ್ಪ';

  @override
  String get readerScroll => 'ಸ್ಕ್ರೋಲ್';

  @override
  String get readerInvertColors => 'ಬಣ್ಣಗಳನ್ನು ವಿಲೋಮಗೊಳಿಸಿ';

  @override
  String get readerMarkRead => 'ಓದಲಾಗಿದೆ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get readerReload => 'ಮರುಲೋಡ್ ಮಾಡಿ';

  @override
  String get readerFontBook => 'ಪುಸ್ತಕ';

  @override
  String get readerLinkFailed => 'ಈ ಲಿಂಕ್ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get readerFitPage => 'ಪುಟಕ್ಕೆ ಹೊಂದಿಸಿ';

  @override
  String get readerFitWidth => 'ಅಗಲಕ್ಕೆ ಹೊಂದಿಸಿ';

  @override
  String get readerFitHeight => 'ಎತ್ತರಕ್ಕೆ ಹೊಂದಿಸಿ';

  @override
  String get readerZoom => 'ಜೂಮ್';

  @override
  String get readerReadNextIssue => 'ಮುಂದಿನ ಸಂಚಿಕೆ ಓದಿ';

  @override
  String get readerPdfWrongPassword => 'ಈ PDF ತೆರೆಯಲು ಆ ಪಾಸ್ವರ್ಡ್ ಸರಿಯಲ್ಲ';

  @override
  String get shufflePickBadge => 'ಆಯ್ಕೆ ಮಾಡಲು ಸಹಾಯ';

  @override
  String shufflePickProgress(int current, int total) {
    return '$total ರಲ್ಲಿ $current ನೇ ಪ್ರಶ್ನೆ';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$total ರಲ್ಲಿ $current';
  }

  @override
  String get shufflePickYourAnswers => 'ನಿಮ್ಮ ಉತ್ತರಗಳು';

  @override
  String get shufflePickChange => 'ಬದಲಾಯಿಸಿ';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ಪ್ರಶ್ನೆ $number';
  }

  @override
  String get shufflePickTypeTitle => 'ಚಲನಚಿತ್ರವೇ ಅಥವಾ ಸರಣಿಯೇ?';

  @override
  String get shufflePickTypeSub => 'ಒಂದನ್ನು ಆಯ್ಕೆಮಾಡಿ, ಅಥವಾ ಯಾವುದಾದರೂ ಇರಲಿ.';

  @override
  String get shufflePickMovie => 'ಚಲನಚಿತ್ರ';

  @override
  String get shufflePickShow => 'ಸರಣಿ';

  @override
  String get shufflePickEither => 'ಯಾವುದಾದರೂ';

  @override
  String get shufflePickAnythingGoes => 'ಯಾವುದಾದರೂ ನಡೆಯುತ್ತದೆ';

  @override
  String get shufflePickMovieOrShow => 'ಚಲನಚಿತ್ರ ಅಥವಾ ಸರಣಿ';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ಚಲನಚಿತ್ರಗಳು',
      one: '1 ಚಲನಚಿತ್ರ',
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
      other: '$countString ಸರಣಿಗಳು',
      one: '1 ಸರಣಿ',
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
      other: '$countString ಶೀರ್ಷಿಕೆಗಳು',
      one: '1 ಶೀರ್ಷಿಕೆ',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'ಯಾವ ಲೈಬ್ರರಿ?';

  @override
  String get shufflePickLibrarySubMovies =>
      'ಚಲನಚಿತ್ರಗಳಿರುವ ಲೈಬ್ರರಿಗಳನ್ನು ಮಾತ್ರ ಪಟ್ಟಿ ಮಾಡಲಾಗಿದೆ.';

  @override
  String get shufflePickLibrarySubShows =>
      'ಸರಣಿಗಳಿರುವ ಲೈಬ್ರರಿಗಳನ್ನು ಮಾತ್ರ ಪಟ್ಟಿ ಮಾಡಲಾಗಿದೆ.';

  @override
  String get shufflePickLibrarySubBoth =>
      'ಚಲನಚಿತ್ರಗಳು ಅಥವಾ ಸರಣಿಗಳಿರುವ ಲೈಬ್ರರಿಗಳನ್ನು ಮಾತ್ರ ಪಟ್ಟಿ ಮಾಡಲಾಗಿದೆ.';

  @override
  String get shufflePickAllLibraries => 'ಎಲ್ಲಾ ಲೈಬ್ರರಿಗಳು';

  @override
  String get shufflePickGenreTitle => 'ಮನಸ್ಸಿನಲ್ಲಿ ಯಾವುದಾದರೂ ಪ್ರಕಾರವಿದೆಯೇ?';

  @override
  String get shufflePickGenreSub => 'ಒಂದನ್ನು ಆಯ್ಕೆಮಾಡಿ, ಅಥವಾ ಹಾಗೆಯೇ ಬಿಡಿ.';

  @override
  String get shufflePickAnyGenre => 'ಯಾವುದೇ ಪ್ರಕಾರ';

  @override
  String get shufflePickTimeTitle => 'ನಿಮ್ಮ ಬಳಿ ಎಷ್ಟು ಸಮಯವಿದೆ?';

  @override
  String get shufflePickTimeSub =>
      'ಸರಿಹೊಂದುವ ಚಲನಚಿತ್ರಗಳನ್ನು ಮಾತ್ರ ನಾವು ಆಯ್ಕೆ ಮಾಡುತ್ತೇವೆ.';

  @override
  String get shufflePickTimeShort => '90 ನಿಮಿಷಗಳಿಗಿಂತ ಕಡಿಮೆ';

  @override
  String get shufflePickTimeShortHint => 'ಬೇಗ ಮುಗಿಯುವಂತಹದ್ದು';

  @override
  String get shufflePickTimeNormal => 'ಸುಮಾರು 2 ಗಂಟೆಗಳು';

  @override
  String get shufflePickTimeNormalHint => 'ಸಾಮಾನ್ಯ ಚಲನಚಿತ್ರ ರಾತ್ರಿ';

  @override
  String get shufflePickTimeLong => 'ಮಹಾಕಾವ್ಯ';

  @override
  String get shufflePickTimeLongHint => 'ದೀರ್ಘವಾದವುಗಳಿಗೂ ಸ್ವಾಗತ';

  @override
  String get shufflePickDoesntMatter => 'ಮುಖ್ಯವಲ್ಲ';

  @override
  String get shufflePickAnyLength => 'ಯಾವುದೇ ಅವಧಿ';

  @override
  String get shufflePickSeenTitle => 'ಮೊದಲೇ ನೋಡಿದ್ದೀರಾ?';

  @override
  String get shufflePickSeenSub =>
      'ಹೊಸದನ್ನೇ ನೋಡಿ, ಅಥವಾ ಹಳೆಯ ಮೆಚ್ಚಿನದಕ್ಕೆ ಮರಳಿ.';

  @override
  String get shufflePickSomethingNew => 'ಹೊಸದು';

  @override
  String get shufflePickSomethingNewHint => 'ಇನ್ನೂ ನೋಡಿಲ್ಲ';

  @override
  String get shufflePickRewatch => 'ಮರು ವೀಕ್ಷಣೆ';

  @override
  String get shufflePickRewatchHint => 'ಹಳೆಯ ಮೆಚ್ಚಿನದು';

  @override
  String get shufflePickSeenOrNot => 'ನೋಡಿದ್ದು ಅಥವಾ ನೋಡದಿದ್ದು';

  @override
  String get shufflePickProgressTitle =>
      'ಹೊಸದೇನಾದರೂ ಅಥವಾ ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸುವಿರಾ?';

  @override
  String get shufflePickProgressSub =>
      'ಹೊಸ ಸರಣಿಯನ್ನು ಪ್ರಾರಂಭಿಸಿ ಅಥವಾ ಬಿಟ್ಟಲ್ಲಿಂದ ಮುಂದುವರಿಸಿ.';

  @override
  String get shufflePickStartNew => 'ಹೊಸದನ್ನು ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get shufflePickStartNewHint => 'ನೀವು ಇನ್ನೂ ಪ್ರಾರಂಭಿಸದ ಸರಣಿಗಳು';

  @override
  String get shufflePickKeepWatching => 'ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ';

  @override
  String get shufflePickKeepWatchingHint => 'ಬಿಟ್ಟಲ್ಲಿಂದ ಮುಂದುವರಿಸಿ';

  @override
  String get shufflePickNewOrStarted => 'ಹೊಸದು ಅಥವಾ ಪ್ರಾರಂಭಿಸಿದ್ದು';

  @override
  String get shufflePickSurprise => 'ಅಚ್ಚರಿಗೊಳಿಸಿ';

  @override
  String get shufflePickPicked => 'ನಿಮಗಾಗಿ ಆಯ್ಕೆಮಾಡಲಾಗಿದೆ';

  @override
  String get shufflePickClosest => 'ಹತ್ತಿರದ ಹೊಂದಿಕೆ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ಎಲ್ಲಾ ಉತ್ತರಗಳಿಗೆ ಯಾವುದೂ ಹೊಂದಿಕೆಯಾಗಲಿಲ್ಲ, ಆದ್ದರಿಂದ ಈ ಆಯ್ಕೆ ನಿಮ್ಮ $answers ಉತ್ತರಗಳನ್ನು ಪರಿಗಣಿಸಿಲ್ಲ.',
      one:
          'ಎಲ್ಲಾ ಉತ್ತರಗಳಿಗೆ ಯಾವುದೂ ಹೊಂದಿಕೆಯಾಗಲಿಲ್ಲ, ಆದ್ದರಿಂದ ಈ ಆಯ್ಕೆ ನಿಮ್ಮ $answers ಉತ್ತರವನ್ನು ಪರಿಗಣಿಸಿಲ್ಲ.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'ನೋಡಿದ್ದು';

  @override
  String get shufflePickRelaxProgress => 'ಹೊಸದು ಅಥವಾ ಪ್ರಾರಂಭಿಸಿದ್ದು';

  @override
  String get shufflePickRelaxTime => 'ಸಮಯ';

  @override
  String get shufflePickRelaxGenre => 'ಪ್ರಕಾರ';

  @override
  String get shufflePickRelaxLibrary => 'ಲೈಬ್ರರಿ';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ಮತ್ತು $second';
  }

  @override
  String get shufflePickMoreInfo => 'ಹೆಚ್ಚಿನ ಮಾಹಿತಿ';

  @override
  String get shufflePickNotThisOne => 'ಇದು ಬೇಡ';

  @override
  String get shufflePickShuffleAgain => 'ಮತ್ತೆ ಶಫಲ್ ಮಾಡಿ';

  @override
  String get shufflePickStartOver => 'ಮೊದಲಿನಿಂದ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString ಹೊಂದಾಣಿಕೆಗಳಲ್ಲಿ ಆಯ್ಕೆ $current',
      one: '1 ಹೊಂದಾಣಿಕೆಯಲ್ಲಿ ಆಯ್ಕೆ $current',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ಇವೂ ಸರಿಹೊಂದುತ್ತವೆ';

  @override
  String get shufflePickInProgress => 'ಪ್ರಗತಿಯಲ್ಲಿದೆ';

  @override
  String get shufflePickNothing => 'ಆಯ್ಕೆ ಮಾಡಲು ಏನೂ ಇಲ್ಲ';

  @override
  String get shufflePickLoadFailed => 'ಸರ್ವರ್‌ನಿಂದ ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get subtitleSyncTitle => 'ಆಡಿಯೋಗೆ ಸಿಂಕ್ ಮಾಡಿ';

  @override
  String get subtitleSyncAction => 'ಸಿಂಕ್ ಮಾಡಿ';

  @override
  String get subtitleSyncReset => 'ಸಮಯ ಮರುಹೊಂದಿಸಿ';

  @override
  String get subtitleSyncOriginalTiming => 'ಮೂಲ ಸಮಯ';

  @override
  String get subtitleSyncHint =>
      'ಸರ್ವರ್ ಆಡಿಯೋವನ್ನು ಆಲಿಸಿ, ಅದಕ್ಕೆ ಹೊಂದುವಂತೆ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಸರಿಹೊಂದಿಸುತ್ತದೆ. ಉದ್ದನೆಯ ವೀಡಿಯೋದಲ್ಲಿ ಇದಕ್ಕೆ ಕೆಲವು ನಿಮಿಷಗಳು ಬೇಕಾಗಬಹುದು.';

  @override
  String get subtitleSyncQueued => 'ಸರ್ವರ್‌ಗಾಗಿ ನಿರೀಕ್ಷಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get subtitleSyncAnalyzing => 'ಆಡಿಯೋವನ್ನು ಆಲಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get subtitleSyncMatching => 'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಹೊಂದಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get subtitleSyncAlreadySynced =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳು ಈಗಾಗಲೇ ಆಡಿಯೋಗೆ ಹೊಂದಿಕೆಯಾಗುತ್ತವೆ.';

  @override
  String get subtitleSyncNoMatch =>
      'ಈ ಉಪಶೀರ್ಷಿಕೆಗಳು ಆಡಿಯೋಗೆ ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ. ಇವು ಬಹುಶಃ ಬೇರೆ ಆವೃತ್ತಿಗಾಗಿರಬಹುದು.';

  @override
  String get subtitleSyncNoAudio =>
      'ಸರ್ವರ್‌ಗೆ ಈ ವೀಡಿಯೋದ ಆಡಿಯೋವನ್ನು ಓದಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ.';

  @override
  String get subtitleSyncUnavailable =>
      'ಸರ್ವರ್‌ಗೆ ಸದ್ಯಕ್ಕೆ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಸಿಂಕ್ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ. ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get subtitleSyncChanged =>
      'ಸಿಂಕ್ ಮಾಡುತ್ತಿರುವಾಗ ಉಪಶೀರ್ಷಿಕೆಗಳು ಬದಲಾಗಿವೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get subtitleSyncFailed =>
      'ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಸಿಂಕ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get subtitleSyncResetDone => 'ಮೂಲ ಸಮಯ ಮರುಸ್ಥಾಪಿಸಲಾಗಿದೆ.';

  @override
  String get subtitleSyncError =>
      'ಸರ್ವರ್‌ನ ಉಪಶೀರ್ಷಿಕೆ ಸಿಂಕ್ ಅನ್ನು ಸಂಪರ್ಕಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get subtitleSyncForbidden =>
      'ಈ ಖಾತೆಯಿಂದ ಉಪಶೀರ್ಷಿಕೆಗಳನ್ನು ಸಿಂಕ್ ಮಾಡಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'ಸಿಂಕ್ ಮಾಡಲಾಗಿದೆ ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'ಸರ್ವರ್ ಇನ್ನೂ ಸಿಂಕ್ ಮಾಡುತ್ತಿದೆ. ಮುಂದಿನ ಬಾರಿ ಉಪಶೀರ್ಷಿಕೆಗಳು ಲೋಡ್ ಆದಾಗ ಹೊಸ ಸಮಯ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get favoriteMoviesRow => 'ಮೆಚ್ಚಿನ ಚಲನಚಿತ್ರಗಳು';

  @override
  String get favoriteSeriesRow => 'ಮೆಚ್ಚಿನ ಸರಣಿಗಳು';

  @override
  String get favoriteEpisodesRow => 'ಮೆಚ್ಚಿನ ಸಂಚಿಕೆಗಳು';

  @override
  String get favoritePeopleRow => 'ಮೆಚ್ಚಿನ ಜನರು';

  @override
  String get favoriteArtistsRow => 'ಮೆಚ್ಚಿನ ಕಲಾವಿದರು';

  @override
  String get favoriteMusicVideosRow => 'ಮೆಚ್ಚಿನ ಸಂಗೀತ ವೀಡಿಯೊಗಳು';

  @override
  String get favoriteAlbumsRow => 'ಮೆಚ್ಚಿನ ಆಲ್ಬಮ್‌ಗಳು';

  @override
  String get favoriteSongsRow => 'ಮೆಚ್ಚಿನ ಹಾಡುಗಳು';

  @override
  String get imdbListsTitle => 'IMDb ಪಟ್ಟಿಗಳು';

  @override
  String get imdbListsSubtitle => 'IMDb ಚಾರ್ಟ್ ಸಾಲುಗಳನ್ನು ವಿಂಗಡಿಸಿ.';

  @override
  String get tmdbListsTitle => 'TMDB ಪಟ್ಟಿಗಳು';

  @override
  String get tmdbListsSubtitle => 'TMDB ಚಾರ್ಟ್ ಸಾಲುಗಳನ್ನು ವಿಂಗಡಿಸಿ.';

  @override
  String get tmdbListsNeedsKey =>
      'ಈ ವೈಶಿಷ್ಟ್ಯವನ್ನು ಬಳಸಲು Moonbase ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ TMDB API ಕೀಯನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಿರಬೇಕು.';

  @override
  String get seerrRowsTitle => 'Seerr ಸಾಲುಗಳು';

  @override
  String get seerrRowsSubtitle => 'Seerr ಅನ್ವೇಷಣಾ ಸಾಲುಗಳನ್ನು ಕಾನ್ಫಿಗರ್ ಮಾಡಿ.';

  @override
  String get customRowsTitle => 'ಕಸ್ಟಮ್ ಸಾಲುಗಳು';

  @override
  String get customRowsSubtitle =>
      'ಸುಧಾರಿತ: ವಿವಿಧ ಮೂಲಗಳಿಂದ ಕಸ್ಟಮೈಸ್ ಮಾಡಿದ ಮುಖಪುಟ ಸಾಲುಗಳನ್ನು ಹೊಂದಿಸಿ.';

  @override
  String get mediaTypeBadgesTitle => 'ಮಾಧ್ಯಮ ಪ್ರಕಾರದ ಬ್ಯಾಡ್ಜ್‌ಗಳು';

  @override
  String get mediaTypeBadgesSubtitle =>
      'ಬಾಹ್ಯ ಮುಖಪುಟ ಸಾಲಿನ ಕಾರ್ಡ್‌ಗಳಲ್ಲಿ MOVIE / SERIES ಲೇಬಲ್‌ಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get refreshCustomRowsTitle => 'ಕಸ್ಟಮ್ ಸಾಲುಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get refreshCustomRowsSubtitle =>
      'ಕಸ್ಟಮ್ ಸಾಲುಗಳ ಕ್ಯಾಶ್‌ಗಳನ್ನು ಸಂಪೂರ್ಣವಾಗಿ ನವೀಕರಿಸಿ.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'ಕಸ್ಟಮ್ ಸಾಲುಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಲಾಗುತ್ತಿದೆ';

  @override
  String get refreshCustomRowsProgressBody =>
      'ನಿಮ್ಮ ಕಸ್ಟಮ್ ಸಾಲುಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ, ಅವುಗಳ ಕ್ಯಾಶ್‌ಗಳನ್ನು ನವೀಕರಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get refreshCustomRowsDone =>
      'ನಿಮ್ಮ ಕಸ್ಟಮ್ ಸಾಲುಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಲಾಗಿದೆ.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'ಕಸ್ಟಮ್ ಸಾಲುಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $detail';
  }

  @override
  String get rewatchRowTitle => 'ಮತ್ತೆ ನೋಡಿ';

  @override
  String get displayRewatchRow => 'ಪುನರ್ವೀಕ್ಷಣಾ ಸಾಲು ತೋರಿಸಿ';

  @override
  String get displayRewatchRowSubtitle =>
      'ಮುಖಪುಟ ವಿಭಾಗಗಳಲ್ಲಿ ಮರುವೀಕ್ಷಣೆ ಸಾಲನ್ನು ತೋರಿಸಿ.';

  @override
  String get rewatchSortDescription =>
      'ಪೂರ್ಣಗೊಂಡ ಐಟಂಗಳ ವಿಂಗಡಣಾ ವಿಧಾನವನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get rewatchSortRecentlyWatched => 'ಇತ್ತೀಚೆಗೆ ನೋಡಿದವು';

  @override
  String get rewatchSortRandom => 'ಯಾದೃಚ್ಛಿಕ';

  @override
  String get rewatchIncludeMovies => 'ಚಲನಚಿತ್ರಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'ಮರುವೀಕ್ಷಣೆ ಸಾಲಿನಲ್ಲಿ ನೋಡಿದ ಚಲನಚಿತ್ರಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get rewatchIncludeShows => 'ಸರಣಿಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'ಮರುವೀಕ್ಷಣೆ ಸಾಲಿನಲ್ಲಿ ನೋಡಿದ ಟಿವಿ ಸರಣಿಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get rewatchIncludeCollections => 'ಸಂಗ್ರಹಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'ಮರುವೀಕ್ಷಣೆ ಸಾಲಿನಲ್ಲಿ ನೋಡಿದ ಸಂಗ್ರಹಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get homeRowKindCollections => 'ಸಂಗ್ರಹಗಳ ಸಾಲು';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server ನಿಂದ ಸಂಗ್ರಹಗಳ ಸಾಲು';
  }

  @override
  String get homeRowKindGenres => 'ಪ್ರಕಾರಗಳ ಸಾಲು';

  @override
  String get homeRowKindPlaylists => 'ಪ್ಲೇಲಿಸ್ಟ್‌ಗಳ ಸಾಲು';

  @override
  String get homeRowKindAudio => 'ಆಡಿಯೋ ಸಾಲು';

  @override
  String get stillWatchingPromptDescription =>
      'ಸತತ X ಸಂಚಿಕೆಗಳ ನಂತರ \'ನೋಡುವುದನ್ನು ಮುಂದುವರಿಸಿ\' ಎಂದು ಕೇಳುತ್ತದೆ.';

  @override
  String get audioRedetectTitle =>
      'ಮತ್ತೆ ಪತ್ತೆಹಚ್ಚಿ, ಶಿಫಾರಸು ಮಾಡಿದವುಗಳನ್ನು ಅನ್ವಯಿಸಿ';

  @override
  String get audioRedetectSubtitle =>
      'ಆಡಿಯೋ ಪತ್ತೆಯನ್ನು ಮತ್ತೆ ನಡೆಸಿ, ಶಿಫಾರಸು ಮಾಡಿದ ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಗೆ ಮರುಹೊಂದಿಸಿ.';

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
