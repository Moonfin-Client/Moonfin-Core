// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'ਫਿਲਰ';

  @override
  String get animeMarkerMixed => 'ਮਿਕਸਡ';

  @override
  String get animeMarkerAnimeCanon => 'ਐਨੀਮੇ ਕੈਨਨ';

  @override
  String get animeMarkerMangaCanon => 'ਮਾਂਗਾ ਕੈਨਨ';

  @override
  String get animeMarkerSubbed => 'ਸਬਡ';

  @override
  String get animeMarkerDubbed => 'ਡਬਡ';

  @override
  String get animeMarkerSubbedAndDubbed => 'ਸਬਡ/ਡਬਡ';

  @override
  String get animeMarkerSubbedShort => 'ਸਬ';

  @override
  String get animeMarkerDubbedShort => 'ਡਬ';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'ਸਬ/ਡਬ';

  @override
  String get animeMarkerPending => 'ਬਕਾਇਆ';

  @override
  String get animeMarkerRecap => 'ਸਾਰ';

  @override
  String get interfaceLanguage => 'ਇੰਟਰਫੇਸ ਭਾਸ਼ਾ';

  @override
  String get systemLanguageDefault => 'ਸਿਸਟਮ ਡਿਫਾਲਟ';

  @override
  String get signIn => 'ਸਾਈਨ - ਇਨ';

  @override
  String get signingIn => 'ਸਾਈਨ ਇਨ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get empty => 'ਖਾਲੀ';

  @override
  String connectingToServer(String serverName) {
    return '$serverName ਨਾਲ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'ਪਾਸਵਰਡ';

  @override
  String get username => 'ਯੂਜ਼ਰਨੇਮ';

  @override
  String get email => 'ਈਮੇਲ';

  @override
  String get quickConnectInstruction =>
      'ਆਪਣੇ ਸਰਵਰ ਦੇ ਵੈੱਬ ਡੈਸ਼ਬੋਰਡ \'ਤੇ ਇਹ ਕੋਡ ਦਰਜ ਕਰੋ:';

  @override
  String get quickConnectScanHint =>
      'ਜਾਂ ਇਸ ਨੂੰ ਅਜਿਹੇ ਫੋਨ ਨਾਲ ਸਕੈਨ ਕਰੋ ਜੋ ਤੁਹਾਡੇ ਸਰਵਰ ਵਿੱਚ ਸਾਈਨ ਇਨ ਹੋਵੇ';

  @override
  String get quickConnectTapOrScanHint =>
      'ਆਪਣੇ ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਮਨਜ਼ੂਰ ਕਰਨ ਲਈ ਟੈਪ ਕਰੋ, ਜਾਂ ਕਿਸੇ ਹੋਰ ਡਿਵਾਈਸ ਨਾਲ ਇਸਨੂੰ ਸਕੈਨ ਕਰੋ';

  @override
  String get timesUpTitle => 'ਸਮਾਂ ਖਤਮ';

  @override
  String get timesUpMessage => 'ਇਹ ਅਕਾਊਂਟ ਇਸ ਵੇਲੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name ਦਾ ਖਾਤਾ ਇਸ ਵੇਲੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ਮਿੰਟਾਂ ਵਿੱਚ ਵਾਪਸ',
      one: '1 ਮਿੰਟ ਵਿੱਚ ਵਾਪਸ',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'ਤੁਸੀਂ ਇਸ ਨੂੰ ਅੱਜ $time ਵਜੇ ਦੁਬਾਰਾ ਵਰਤ ਸਕਦੇ ਹੋ.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'ਤੁਸੀਂ ਇਸ ਨੂੰ ਕੱਲ੍ਹ $time ਵਜੇ ਦੁਬਾਰਾ ਵਰਤ ਸਕਦੇ ਹੋ.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'ਤੁਸੀਂ ਇਸ ਨੂੰ ਦੁਬਾਰਾ $day ਨੂੰ $time ਵਜੇ ਵਰਤ ਸਕਦੇ ਹੋ.';
  }

  @override
  String get waitingForAuthorization => 'ਅਧਿਕਾਰ ਦੀ ਉਡੀਕ ਕਰ ਰਿਹਾ ਹੈ...';

  @override
  String get back => 'ਪਿੱਛੇ';

  @override
  String get serverUnavailable => 'ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get loginFailed => 'ਲਾਗਿਨ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get loginForbidden =>
      'ਇਹ ਖਾਤਾ ਹੁਣ ਸਾਈਨ ਇਨ ਨਹੀਂ ਕਰ ਸਕਦਾ. ਹੋ ਸਕਦਾ ਹੈ ਕਿ ਇਹ ਇਜਾਜ਼ਤ ਦਿੱਤੇ ਸਮੇਂ ਤੋਂ ਬਾਹਰ ਹੋਵੇ, ਲਾਕ ਹੋਵੇ ਜਾਂ ਬੰਦ ਕੀਤਾ ਗਿਆ ਹੋਵੇ. ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਪ੍ਰਸ਼ਾਸਕ ਨੂੰ ਪੁੱਛੋ.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect ਉਪਲਬਧ ਨਹੀਂ: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect ਉਪਲਬਧ ਨਹੀਂ ($status): $detail';
  }

  @override
  String get whosWatching => 'ਕੌਣ ਦੇਖ ਰਿਹਾ ਹੈ?';

  @override
  String get signedInOnThisDevice => 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਸਾਈਨ ਇਨ ਹੈ';

  @override
  String get pinRequired => 'PIN ਲੋੜੀਂਦਾ ਹੈ';

  @override
  String get passwordRequired => 'ਪਾਸਵਰਡ ਲੋੜੀਂਦਾ ਹੈ';

  @override
  String continueAsUser(String name) {
    return '$name ਵਜੋਂ ਜਾਰੀ ਰੱਖੋ';
  }

  @override
  String switchToUser(String name) {
    return '$name \'ਤੇ ਸਵਿੱਚ ਕਰੋ';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return '$server \'ਤੇ $user ਵਜੋਂ ਸਾਈਨ ਇਨ';
  }

  @override
  String get accountActive => 'ਕਿਰਿਆਸ਼ੀਲ';

  @override
  String get profilePictureChange => 'ਤਸਵੀਰ ਬਦਲੋ';

  @override
  String get profilePictureRemove => 'ਤਸਵੀਰ ਹਟਾਓ';

  @override
  String get profilePictureEditHint => 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਬਦਲੋ';

  @override
  String profilePictureUnsupported(String server) {
    return 'ਇਹ ਤਸਵੀਰ $server \'ਤੇ ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਵਜੋਂ ਨਹੀਂ ਵਰਤੀ ਜਾ ਸਕਦੀ';
  }

  @override
  String get profilePictureFailed => 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਅੱਪਡੇਟ ਨਹੀਂ ਹੋ ਸਕੀ';

  @override
  String get avatarPickerTitle => 'ਅਵਤਾਰ ਚੁਣੋ';

  @override
  String get avatarPickerSubtitle =>
      'ਇਹ ਇਸ ਸਰਵਰ \'ਤੇ ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਬਣ ਜਾਵੇਗੀ।';

  @override
  String get avatarPickerPeople => 'ਲੋਕ';

  @override
  String get avatarPickerAnimals => 'ਜਾਨਵਰ';

  @override
  String get avatarPickerUse => 'ਇਹ ਅਵਤਾਰ ਵਰਤੋ';

  @override
  String get avatarPickerUpdated => 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਅੱਪਡੇਟ ਹੋ ਗਈ';

  @override
  String get avatarPickerUploadPhoto => 'ਫੋਟੋ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get avatarPickerNow => 'ਹੁਣ';

  @override
  String get avatarPickerNew => 'ਨਵਾਂ';

  @override
  String get avatarPickerYourPicture => 'ਤੁਹਾਡੀ ਮੌਜੂਦਾ ਤਸਵੀਰ';

  @override
  String get avatarPickerKeepCurrent => 'ਆਪਣੀ ਮੌਜੂਦਾ ਤਸਵੀਰ ਰੱਖੋ';

  @override
  String get addUser => 'ਉਪਭੋਗਤਾ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get selectServer => 'ਸਰਵਰ ਚੁਣੋ';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin ਸੰਸਕਰਣ $version';
  }

  @override
  String get savedServers => 'ਸੁਰੱਖਿਅਤ ਸਰਵਰ';

  @override
  String get discoveredServers => 'ਖੋਜਿਆ ਸਰਵਰ';

  @override
  String get noneFound => 'ਕੋਈ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get unableToConnectToServer => 'ਸਰਵਰ ਨਾਲ ਜੁੜਨ ਵਿੱਚ ਅਸਮਰੱਥ';

  @override
  String get addServer => 'ਸਰਵਰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get embyConnect => 'Emby ਕਨੈਕਟ';

  @override
  String get removeServer => 'ਸਰਵਰ ਹਟਾਓ';

  @override
  String removeServerConfirmation(String serverName) {
    return 'ਆਪਣੇ ਸਰਵਰਾਂ ਵਿੱਚੋਂ \"$serverName\" ਹਟਾਉਣਾ ਹੈ?';
  }

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get remove => 'ਹਟਾਓ';

  @override
  String get connectToServer => 'ਸਰਵਰ ਨਾਲ ਜੁੜੋ';

  @override
  String get serverAddress => 'ਸਰਵਰ ਪਤਾ';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'ਜੁੜੋ';

  @override
  String get secureStorageUnavailable => 'ਸੁਰੱਖਿਅਤ ਸਟੋਰੇਜ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin ਤੁਹਾਡੀ ਸਿਸਟਮ ਕੀਰਿੰਗ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਕਰ ਸਕਿਆ। ਲੌਗਇਨ ਜਾਰੀ ਰਹਿ ਸਕਦਾ ਹੈ, ਪਰ ਕੀਰਿੰਗ ਅਨਲੌਕ ਹੋਣ ਤੱਕ ਸੁਰੱਖਿਅਤ ਟੋਕਨ ਸਟੋਰੇਜ ਉਪਲਬਧ ਨਹੀਂ ਹੋ ਸਕਦੀ ਹੈ।';

  @override
  String get ok => 'ਠੀਕ ਹੈ';

  @override
  String get settingsAppearanceTheme => 'ਐਪ ਥੀਮ';

  @override
  String get detailScreenStyle => 'ਵੇਰਵਾ ਸਕ੍ਰੀਨ ਸ਼ੈਲੀ';

  @override
  String get detailScreenStyleSubtitle =>
      'ਕਲਾਸਿਕ ਅਸਲ ਕੇਂਦਰਿਤ Moonfin ਲੇਆਉਟ ਹੈ। ਮਾਡਰਨ ਇੱਕ ਜਵਾਬਦੇਹ ਸਿਨੇਮੈਟਿਕ ਲੇਆਉਟ ਹੈ।';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return '$themeName ਦਾ ਲੇਆਊਟ ਚਾਲੂ ਹੋਣ \'ਤੇ ਸੰਗੀਤ, ਕਿਤਾਬਾਂ ਅਤੇ ਪਲੇਲਿਸਟਾਂ ਲਈ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ';
  }

  @override
  String get detailScreenStyleMoonfin => 'ਕਲਾਸਿਕ';

  @override
  String get detailScreenStyleModern => 'ਮਾਡਰਨ';

  @override
  String get detailScreenStyleSpotlight => 'ਸਪੌਟਲਾਈਟ';

  @override
  String get spotlightMoreActions => 'ਹੋਰ ਕਾਰਵਾਈਆਂ';

  @override
  String get spotlightCastCrewStudios => 'ਕਲਾਕਾਰ, ਕ੍ਰੂ ਅਤੇ ਸਟੂਡੀਓ';

  @override
  String get spotlightChaptersExtras => 'ਚੈਪਟਰ ਅਤੇ ਵਾਧੂ ਸਮੱਗਰੀ';

  @override
  String get spotlightFileDetails => 'ਫਾਈਲ ਵੇਰਵੇ';

  @override
  String get spotlightSimilarRecommendations => 'ਮਿਲਦੇ-ਜੁਲਦੇ ਅਤੇ ਸਿਫਾਰਸ਼ਾਂ';

  @override
  String get spotlightSeasonsEpisodes => 'ਸੀਜ਼ਨ ਅਤੇ ਐਪੀਸੋਡ';

  @override
  String get spotlightMoreEpisodes => 'ਹੋਰ ਐਪੀਸੋਡ';

  @override
  String get spotlightFilmography => 'ਫਿਲਮੋਗ੍ਰਾਫੀ';

  @override
  String get spotlightCollectionsCard => 'ਸੰਗ੍ਰਹਿ';

  @override
  String get spotlightPlaylistOrder => 'ਪਲੇਲਿਸਟ ਕ੍ਰਮ';

  @override
  String get spotlightMoviesAndShows => 'ਫਿਲਮਾਂ ਅਤੇ ਸ਼ੋਅ';

  @override
  String get spotlightSimilarSeerr => 'ਮਿਲਦੇ-ਜੁਲਦੇ (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'ਸਿਫਾਰਸ਼ਾਂ (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਲੋਕ',
      one: '1 ਵਿਅਕਤੀ',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਤੱਥ',
      one: '1 ਤੱਥ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਟੈਗ',
      one: '1 ਟੈਗ',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸਟੂਡੀਓ',
      one: '1 ਸਟੂਡੀਓ',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਚੈਪਟਰ',
      one: '1 ਚੈਪਟਰ',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਐਕਸਟ੍ਰਾ',
      one: '1 ਐਕਸਟ੍ਰਾ',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸੀਜ਼ਨ',
      one: '1 ਸੀਜ਼ਨ',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਐਪੀਸੋਡ',
      one: '1 ਐਪੀਸੋਡ',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫਿਲਮਾਂ',
      one: '1 ਫਿਲਮ',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸ਼ੋਅ',
      one: '1 ਸ਼ੋਅ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਟਰੈਕ',
      one: '1 ਟਰੈਕ',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਈਟਮਾਂ',
      one: '1 ਆਈਟਮ',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਐਲਬਮਾਂ',
      one: '1 ਐਲਬਮ',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸੰਗ੍ਰਹਿ',
      one: '1 ਸੰਗ੍ਰਹਿ',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਟਾਈਟਲ',
      one: '1 ਟਾਈਟਲ',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'ਮਿਨੀਮਲਿਸਟ';

  @override
  String get detailScreenStyleStage => 'ਸਟੇਜ';

  @override
  String get detailScreenStylePremiere => 'ਪ੍ਰੀਮੀਅਰ';

  @override
  String get detailScreenStyleQuickLook => 'ਤੁਰੰਤ ਝਲਕ';

  @override
  String get detailScreenStyleFrost => 'ਫਰੌਸਟ';

  @override
  String get detailScreenStyleMarquee => 'ਮਾਰਕੀ';

  @override
  String get quickLookOpenFullPage => 'ਪੂਰਾ ਪੰਨਾ ਖੋਲ੍ਹੋ';

  @override
  String get quickLookBackToClose => 'ਬੰਦ ਕਰਨ ਲਈ ਪਿੱਛੇ ਦਬਾਓ';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$total ਵਿੱਚੋਂ $played';
  }

  @override
  String get expandedTabs => 'ਵਿਸਤ੍ਰਿਤ ਟੈਬਾਂ';

  @override
  String get expandedTabsSubtitle =>
      'ਟੈਬਾਂ ਬ੍ਰਾਊਜ਼ ਕਰਦੇ ਸਮੇਂ ਟੈਬ ਸਮੱਗਰੀ ਆਪਣੇ-ਆਪ ਦਿਖਾਓ। ਹਰ ਟੈਬ ਨੂੰ ਹੱਥੀਂ ਖੋਲ੍ਹਣ ਅਤੇ ਬੰਦ ਕਰਨ ਲਈ ਬੰਦ ਕਰੋ।';

  @override
  String get showTechnicalDetails => 'ਤਕਨੀਕੀ ਵੇਰਵੇ ਦਿਖਾਉਣੇ ਹਨ?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'ਬੈਨਰ ਸੰਖੇਪ ਵਿੱਚ ਕੋਡੇਕ, ਰੈਜ਼ੋਲਿਊਸ਼ਨ ਅਤੇ ਸਟ੍ਰੀਮ ਜਾਣਕਾਰੀ ਦਿਖਾਓ';

  @override
  String get detailShowFullDate => 'ਪੂਰੀ ਤਾਰੀਖ ਦਿਖਾਓ';

  @override
  String get detailShowFullDateSubtitle =>
      'ਵੇਰਵੇ ਵਾਲੇ ਪੰਨਿਆਂ \'ਤੇ ਸਿਰਫ ਸਾਲ ਦੀ ਬਜਾਏ ਪੂਰੀ ਰਿਲੀਜ਼ ਜਾਂ ਪ੍ਰਸਾਰਣ ਤਾਰੀਖ ਦਿਖਾਓ';

  @override
  String get recommendationSystem => 'ਸਿਫਾਰਸ਼ ਸਿਸਟਮ';

  @override
  String get recommendationSystemSubtitle =>
      'Moonfin Recommends ਲੋਕਲ-ਲਾਇਬ੍ਰੇਰੀ ਐਲਗੋਰਿਦਮ ਜਾਂ ਆਨਲਾਈਨ TMDb ਦੇ ਸਮਾਨਤਾ ਮੈਟ੍ਰਿਕਸ ਵਰਤੋ। ਨੋਟ: ਆਨਲਾਈਨ ਸਿਫਾਰਸ਼ਾਂ ਲਈ Seerr ਏਕੀਕਰਨ ਦੀ ਲੋੜ ਹੈ।';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'ਸਰਵਰ ਦੀਆਂ ਸਿਫਾਰਸ਼ਾਂ';

  @override
  String get recommendationSystemTmdb => 'TMDb ਸਮਾਨਤਾ';

  @override
  String get recommendationSystemHybrid => 'ਹਾਈਬ੍ਰਿਡ';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'ਮਾਪਾ ਰੇਟਿੰਗ ਸੀਮਾ ਲਾਗੂ ਕਰਨੀ ਹੈ?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'ਟਾਰਗੇਟ ਮੀਡੀਆ ਦੀ ਮਾਪਾ ਰੇਟਿੰਗ ਅਨੁਸਾਰ Moonfin Recommends ਸੁਝਾਅ ਸੀਮਿਤ ਕਰੋ';

  @override
  String get interfaceStyle => 'ਇੰਟਰਫੇਸ ਸ਼ੈਲੀ';

  @override
  String get interfaceStyleSubtitle =>
      'ਆਟੋਮੈਟਿਕ ਤੁਹਾਡੇ ਡਿਵਾਈਸ ਨਾਲ ਮੇਲ ਖਾਂਦਾ ਹੈ। ਕੋਈ ਦਿੱਖ ਲਾਗੂ ਕਰਨ ਲਈ Apple ਜਾਂ Material ਚੁਣੋ।';

  @override
  String get appIcon => 'ਐਪ ਆਈਕਨ';

  @override
  String get appIconClassic => 'ਕਲਾਸਿਕ';

  @override
  String get appIconDeepSea => 'ਡੂੰਘਾ ਸਮੁੰਦਰ';

  @override
  String get appIconPearl => 'ਮੋਤੀ';

  @override
  String get appIconAurora => 'ਔਰੋਰਾ';

  @override
  String get appIconDusk => 'ਸੰਝ';

  @override
  String get appIconEmber => 'ਅੰਗਿਆਰਾ';

  @override
  String get appIconLagoon => 'ਲੈਗੂਨ';

  @override
  String get appIconGilded => 'ਸੁਨਹਿਰੀ';

  @override
  String get appIconNeon => 'ਨਿਓਨ';

  @override
  String get appIconGraphite => 'ਗ੍ਰੈਫਾਈਟ';

  @override
  String get appIconBlossom => 'ਪੰਖੁੜੀ';

  @override
  String get appIconStarlight => 'ਤਾਰਿਆਂ ਦੀ ਲੋਅ';

  @override
  String get appIconAndroidCloses =>
      'ਆਪਣਾ ਆਈਕਨ ਬਦਲਣ ਲਈ Moonfin ਬੰਦ ਹੋ ਜਾਵੇਗੀ। ਇਸਨੂੰ ਨਵੇਂ ਆਈਕਨ ਤੋਂ ਦੁਬਾਰਾ ਖੋਲ੍ਹੋ।';

  @override
  String get interfaceStyleAutomatic => 'ਆਟੋਮੈਟਿਕ';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'ਇੰਟਰਫੇਸ ਲੇਆਊਟ';

  @override
  String get interfaceLayoutSubtitle =>
      'ਜੇ ਇਸ ਡਿਵਾਈਸ ਦੀ ਪਛਾਣ ਗਲਤ ਹੋਵੇ ਤਾਂ ਖੋਜੇ ਗਏ ਲੇਆਊਟ ਨੂੰ ਬਦਲੋ। ਬਦਲਾਅ ਲਾਗੂ ਹੋਣ ਲਈ Moonfin ਨੂੰ ਮੁੜ ਚਾਲੂ ਕਰੋ।';

  @override
  String get interfaceLayoutAutomatic => 'ਆਟੋਮੈਟਿਕ';

  @override
  String get interfaceLayoutTv => 'ਟੀ.ਵੀ';

  @override
  String get interfaceLayoutDesktop => 'ਡੈਸਕਟਾਪ';

  @override
  String get interfaceLayoutPhone => 'ਫੋਨ';

  @override
  String get glassQuality => 'ਗਲਾਸ ਗੁਣਵੱਤਾ';

  @override
  String get oledMode => 'OLED ਮੋਡ';

  @override
  String get oledModeSubtitle =>
      'ਕਾਲੇ ਰੰਗਾਂ ਨੂੰ ਹੋਰ ਗੂੜ੍ਹਾ ਅਤੇ ਆਰਟਵਰਕ ਨੂੰ ਵਧੇਰੇ ਨਿਖਾਰਦਾ ਹੈ. OLED ਡਿਸਪਲੇਅ \'ਤੇ ਸਭ ਤੋਂ ਵਧੀਆ.';

  @override
  String get oledModeSubtle => 'ਹਲਕਾ';

  @override
  String get oledModeVivid => 'ਜੀਵੰਤ';

  @override
  String get glassQualitySubtitle =>
      'ਆਟੋ ਇਸ ਡਿਵਾਈਸ ਲਈ ਸਭ ਤੋਂ ਵਧੀਆ ਗਲਾਸ ਪ੍ਰਭਾਵ ਚੁਣਦਾ ਹੈ। ਫੁੱਲ ਅਸਲ ਧੁੰਦਲਾਪਣ ਲਾਗੂ ਕਰਦਾ ਹੈ; ਘਟਾਇਆ ਹੋਇਆ ਇੱਕ ਹਲਕਾ ਗਲਾਸ ਵਰਤਦਾ ਹੈ ਜੋ GPU ਊਰਜਾ ਬਚਾਉਂਦਾ ਹੈ।';

  @override
  String get glassQualityAuto => 'ਆਟੋ';

  @override
  String get glassQualityFull => 'ਫੁੱਲ';

  @override
  String get glassQualityReduced => 'ਘਟਾਇਆ';

  @override
  String get performanceMode => 'ਪ੍ਰਦਰਸ਼ਨ';

  @override
  String get performanceModeSubtitle =>
      'ਆਟੋ ਇਸ ਡਿਵਾਈਸ ਦੀ ਜਾਂਚ ਕਰਦਾ ਹੈ ਅਤੇ ਘੱਟ ਮੈਮੋਰੀ ਵਾਲੇ ਡਿਵਾਈਸਾਂ \'ਤੇ ਭਾਰ ਘਟਾਉਂਦਾ ਹੈ, ਜਿਸ ਨਾਲ ਮੈਮੋਰੀ ਵਿੱਚ ਘੱਟ ਤਸਵੀਰਾਂ ਰਹਿੰਦੀਆਂ ਹਨ ਅਤੇ ਟ੍ਰੇਲਰ ਸਥਿਰ ਤਸਵੀਰਾਂ ਵਜੋਂ ਦਿਖਦੇ ਹਨ। ਅਗਲੀ ਵਾਰ ਚਾਲੂ ਹੋਣ \'ਤੇ ਪੂਰੀ ਤਰ੍ਹਾਂ ਲਾਗੂ ਹੁੰਦਾ ਹੈ।';

  @override
  String get performanceModeAuto => 'ਆਟੋ';

  @override
  String get performanceModeStandard => 'ਸਟੈਂਡਰਡ';

  @override
  String get performanceModeReduced => 'ਘਟਾਇਆ';

  @override
  String get rendererMode => 'ਰੈਂਡਰਰ';

  @override
  String get rendererModeSubtitle =>
      'ਆਟੋ ਉਨ੍ਹਾਂ ਡਿਵਾਈਸਾਂ \'ਤੇ Impeller ਵਰਤਦਾ ਹੈ ਜਿਨ੍ਹਾਂ ਦੇ ਗ੍ਰਾਫਿਕਸ ਇਸਨੂੰ ਸੁਚਾਰੂ ਢੰਗ ਨਾਲ ਚਲਾਉਂਦੇ ਹਨ ਅਤੇ ਬਾਕੀ ਸਭ ਥਾਵਾਂ \'ਤੇ Skia ਵਰਤਦਾ ਹੈ। ਜੇ ਐਨੀਮੇਸ਼ਨ ਜਾਂ ਵੀਡੀਓ ਸਹੀ ਨਾ ਦਿਖਣ ਤਾਂ Skia ਚੁਣੋ। ਅਗਲੀ ਵਾਰ ਚਾਲੂ ਹੋਣ \'ਤੇ ਲਾਗੂ ਹੁੰਦਾ ਹੈ।';

  @override
  String get rendererModeAuto => 'ਆਟੋ';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'ਬੰਦ ਹੈ ਕਿਉਂਕਿ ਇਸ ਡਿਵਾਈਸ ਲਈ ਕਾਰਗੁਜ਼ਾਰੀ \'ਘਟਾਈ ਹੋਈ\' \'ਤੇ ਸੈੱਟ ਹੈ';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'ਐਪ ਨੂੰ ਰੀਸਟਾਰਟ ਕੀਤੇ ਬਿਨਾਂ Moonfin ਅਤੇ Neon Pulse ਵਿਚਕਾਰ ਸਵਿਚ ਕਰੋ';

  @override
  String get customThemeTitle => 'ਕਸਟਮ ਥੀਮ';

  @override
  String get customThemeSubtitle =>
      'ਕਸਟਮ ਥੀਮ Moonfin ਵਿੱਚ ਦ੍ਰਿਸ਼ ਤੱਤ ਬਦਲਦੇ ਹਨ। ਆਪਣੀ ਸ਼ੈਲੀ ਦੇ ਅਨੁਕੂਲ ਇਹਨਾਂ ਵਿੱਚੋਂ ਇੱਕ ਵਿਕਲਪ ਚੁਣੋ।';

  @override
  String get keyboardStyle => 'ਕੀਬੋਰਡ ਸਟਾਈਲ';

  @override
  String get keyboardStyleDescription =>
      'ਨੇਟਿਵ ਤੁਹਾਡੇ ਟੀਵੀ ਦੇ ਆਪਣੇ ਕੀਬੋਰਡ ਦੀ ਵਰਤੋਂ ਕਰਦਾ ਹੈ। ਕਲਾਸਿਕ ਮੂਲ Moonfin ਕੀਬੋਰਡ ਹੈ। ਗਲਾਸ ਵੱਡੀਆਂ ਕੁੰਜੀਆਂ ਵਾਲਾ ਫਰੌਸਟਡ ਪੈਨਲ ਹੈ। ਡੌਕਡ ਸਕ੍ਰੀਨ ਦੇ ਹੇਠਲੇ ਹਿੱਸੇ ਨੂੰ ਭਰਦਾ ਹੈ ਅਤੇ ਜੋ ਤੁਸੀਂ ਟਾਈਪ ਕਰਦੇ ਹੋ ਉਹ ਕੁੰਜੀਆਂ ਦੇ ਉੱਪਰ ਦਿਖਾਉਂਦਾ ਹੈ।';

  @override
  String get keyboardStyleNative => 'ਨੇਟਿਵ';

  @override
  String get keyboardStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get keyboardStyleGlass => 'ਗਲਾਸ';

  @override
  String get keyboardStyleDocked => 'ਡੌਕ ਕੀਤਾ';

  @override
  String get keyboardSpace => 'ਸਪੇਸ';

  @override
  String get keyboardHoldForAccents => 'ਐਕਸੈਂਟ ਲਈ ਦਬਾ ਕੇ ਰੱਖੋ';

  @override
  String get keyboardClose => 'ਬੰਦ ਕਰੋ';

  @override
  String get controller => 'ਕੰਟਰੋਲਰ';

  @override
  String get gamepadNavigation => 'ਗੇਮਪੈਡ ਨੈਵੀਗੇਸ਼ਨ';

  @override
  String get gamepadNavigationDescription =>
      'ਕਨੈਕਟ ਕੀਤੇ ਗੇਮ ਕੰਟਰੋਲਰ ਨੂੰ ਫੋਕਸ ਹਿਲਾਉਣ ਅਤੇ ਆਈਟਮਾਂ ਚੁਣਨ ਦਿਓ';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'ਮੌਜੂਦਾ Moonfin ਦਿੱਖ ਤੁਹਾਨੂੰ ਸਭ ਨੂੰ ਪਿਆਰ ਹੋ ਗਈ ਹੈ';

  @override
  String get themeNeonPulse => 'ਨਿਓਨ ਪਲਸ';

  @override
  String get themeNeonPulseSubtitle =>
      'ਮੈਜੈਂਟਾ ਗਲੋ, ਸਿਆਨ ਟੈਕਸਟ, ਅਤੇ ਮਜ਼ਬੂਤ ​​ਕ੍ਰੋਮ ਕੰਟ੍ਰਾਸਟ ਦੇ ਨਾਲ ਸਿੰਥਵੇਵ ਸਟਾਈਲਿੰਗ';

  @override
  String get themeGlass => 'ਗਲਾਸ';

  @override
  String get themeGlassSubtitle =>
      'ਇੱਕ ਵਹਿੰਦੇ ਗ੍ਰੇਡੀਐਂਟ ਪਿਛੋਕੜ, ਧੁੰਦਲੀਆਂ ਸਤਹਾਂ ਅਤੇ Apple-ਨੀਲੇ ਲਹਿਜੇ ਨਾਲ ਲਿਕੁਇਡ-ਗਲਾਸ ਸ਼ੈਲੀ';

  @override
  String get theme8BitHero => '8-bit ਹੀਰੋ';

  @override
  String get theme8BitHeroSubtitle =>
      'ਮੋਟੇ ਪੈਲੇਟ, ਬਲਾਕੀ ਕਿਨਾਰਿਆਂ, ਸਖ਼ਤ ਪਰਛਾਵੇਂ ਅਤੇ ਪਿਕਸਲ ਫੌਂਟ ਨਾਲ ਰੈਟਰੋ ਪਿਕਸਲ-ਆਰਟ ਸ਼ੈਲੀ';

  @override
  String get embyConnectSignInSubtitle =>
      'ਆਪਣੇ Emby ਕਨੈਕਟ ਖਾਤੇ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get emailOrUsername => 'ਈਮੇਲ ਜਾਂ ਉਪਭੋਗਤਾ ਨਾਮ';

  @override
  String get selectAServer => 'ਇੱਕ ਸਰਵਰ ਚੁਣੋ';

  @override
  String get tryAgain => 'ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get noLinkedServers => 'ਇਸ Emby ਕਨੈਕਟ ਖਾਤੇ ਨਾਲ ਕੋਈ ਸਰਵਰ ਲਿੰਕ ਨਹੀਂ ਹੈ';

  @override
  String get invalidEmbyConnectCredentials => 'ਅਵੈਧ Emby ਕਨੈਕਟ ਪ੍ਰਮਾਣ ਪੱਤਰ';

  @override
  String get invalidEmbyConnectLogin =>
      'ਅਵੈਧ Emby ਕਨੈਕਟ ਉਪਭੋਗਤਾ ਨਾਮ ਜਾਂ ਪਾਸਵਰਡ';

  @override
  String get embyConnectExchangeNotSupported =>
      'ਸਰਵਰ Emby ਕਨੈਕਟ ਐਕਸਚੇਂਜ ਦਾ ਸਮਰਥਨ ਨਹੀਂ ਕਰਦਾ ਹੈ';

  @override
  String get embyConnectNetworkError =>
      'Emby ਕਨੈਕਟ ਜਾਂ ਚੁਣੇ ਹੋਏ ਸਰਵਰ ਨਾਲ ਸੰਪਰਕ ਕਰਨ ਦੌਰਾਨ ਨੈੱਟਵਰਕ ਗੜਬੜ';

  @override
  String get signInWithPlex => 'Plex ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get plexLinkInstructions =>
      'ਕਿਸੇ ਵੀ ਡਿਵਾਈਸ ਤੋਂ plex.tv/link ਖੋਲ੍ਹੋ ਅਤੇ ਇਹ ਕੋਡ ਦਰਜ ਕਰੋ';

  @override
  String get plexOpenLink => 'plex.tv/link ਖੋਲ੍ਹੋ';

  @override
  String get plexWaitingForApproval =>
      'ਤੁਹਾਡੇ ਵੱਲੋਂ ਕੋਡ ਮਨਜ਼ੂਰ ਕੀਤੇ ਜਾਣ ਦੀ ਉਡੀਕ ਹੈ...';

  @override
  String get plexSignInWithPassword => 'ਪਾਸਵਰਡ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get plexVerificationCode => 'ਪੁਸ਼ਟੀਕਰਨ ਕੋਡ';

  @override
  String get plexNoServers => 'ਇਸ ਖਾਤੇ \'ਤੇ ਕੋਈ Plex ਸਰਵਰ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get loadingLinkedServers =>
      'ਲਿੰਕ ਕੀਤੇ ਸਰਵਰਾਂ ਨੂੰ ਲੋਡ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get connectingToServerEllipsis => 'ਸਰਵਰ ਨਾਲ ਕਨੈਕਟ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get noReachableAddress => 'ਕੋਈ ਪਹੁੰਚਯੋਗ ਪਤਾ ਨਹੀਂ ਦਿੱਤਾ ਗਿਆ';

  @override
  String get invalidServerExchangeResponse =>
      'ਸਰਵਰ ਐਕਸਚੇਂਜ ਐਂਡਪੁਆਇੰਟ ਤੋਂ ਅਵੈਧ ਜਵਾਬ';

  @override
  String unableToConnectTo(String target) {
    return '$target ਨਾਲ ਕਨੈਕਟ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ';
  }

  @override
  String get exitApp => 'Moonfin ਤੋਂ ਬਾਹਰ ਜਾਣਾ?';

  @override
  String get exitAppConfirmation =>
      'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਬਾਹਰ ਜਾਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get exit => 'ਨਿਕਾਸ';

  @override
  String get gameMenu => 'ਮੀਨੂ';

  @override
  String get gamePaused => 'ਰੋਕਿਆ ਗਿਆ';

  @override
  String get gameSaveState => 'ਸਟੇਟ ਸੇਵ ਕਰੋ';

  @override
  String get games => 'ਖੇਡਾਂ';

  @override
  String get gameLoadState => 'ਸਟੇਟ ਲੋਡ ਕਰੋ';

  @override
  String get gameFastForward => 'ਤੇਜ਼-ਅੱਗੇ';

  @override
  String get gameOrientation => 'ਗੇਮ ਓਰੀਐਂਟੇਸ਼ਨ';

  @override
  String get gameOrientationSubtitle => 'ਗੇਮਾਂ ਖੇਡਦੇ ਸਮੇਂ ਸਕ੍ਰੀਨ ਓਰੀਐਂਟੇਸ਼ਨ';

  @override
  String get landscape => 'ਲੈਂਡਸਕੇਪ';

  @override
  String get portrait => 'ਪੋਰਟਰੇਟ';

  @override
  String get gameEmulatorSettings => 'ਐਮੂਲੇਟਰ ਸੈਟਿੰਗਾਂ';

  @override
  String get gameNoCoreOptions =>
      'ਇਸ ਕੋਰ ਦੇ ਕੋਈ ਵਿਵਸਥਿਤ ਹੋਣ ਯੋਗ ਵਿਕਲਪ ਨਹੀਂ ਹਨ।';

  @override
  String get gameHoldToOpenMenu => 'ਮੀਨੂ ਖੋਲ੍ਹਣ ਲਈ ਦਬਾ ਕੇ ਰੱਖੋ';

  @override
  String get gameKeepPlaying => 'ਖੇਡਣਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get gameSaveAndExit => 'ਸੁਰੱਖਿਅਤ ਕਰਕੇ ਬਾਹਰ ਜਾਓ';

  @override
  String get gameExitGame => 'ਗੇਮ ਤੋਂ ਬਾਹਰ ਜਾਓ';

  @override
  String get gameSavingBeforeExit => 'ਸੁਰੱਖਿਅਤ ਹੋ ਰਿਹਾ ਹੈ…';

  @override
  String get gameSaveFailedStillPlaying =>
      'ਸਥਿਤੀ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ। ਗੇਮ ਜਾਰੀ ਹੈ।';

  @override
  String get gamePlaybackUnsupported =>
      'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਗੇਮ ਪਲੇਬੈਕ ਅਜੇ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get noHomeRowsLoaded => 'ਕੋਈ ਘਰੇਲੂ ਕਤਾਰਾਂ ਨੂੰ ਲੋਡ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ';

  @override
  String get noHomeRowsHint =>
      'ਕਿਰਿਆਸ਼ੀਲ ਘਰੇਲੂ ਭਾਗਾਂ ਨੂੰ ਤਾਜ਼ਾ ਕਰਨ ਜਾਂ ਘਟਾਉਣ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get retryHomeRows => 'ਘਰ ਦੀਆਂ ਕਤਾਰਾਂ ਦੀ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get guide => 'ਗਾਈਡ';

  @override
  String get recordings => 'ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String get schedule => 'ਤਹਿ';

  @override
  String get series => 'ਸੀਰੀਜ਼';

  @override
  String get noItemsFound => 'ਕੋਈ ਆਈਟਮਾਂ ਨਹੀਂ ਮਿਲੀਆਂ';

  @override
  String get home => 'ਹੋਮ';

  @override
  String get browseAll => 'ਸਭ ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get genres => 'ਸ਼ੈਲੀਆਂ';

  @override
  String get collectionPlaceholder => 'ਸੰਗ੍ਰਹਿ ਆਈਟਮਾਂ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੀਆਂ';

  @override
  String get browseByLetter => 'ਅੱਖਰ ਦੁਆਰਾ ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'ਵਰਣਮਾਲਾ ਬ੍ਰਾਊਜ਼ ਇੱਥੇ ਦਿਖਾਈ ਦੇਵੇਗਾ';

  @override
  String get suggestions => 'ਸੁਝਾਅ';

  @override
  String get suggestionsPlaceholder => 'ਸੁਝਾਈਆਂ ਗਈਆਂ ਆਈਟਮਾਂ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੀਆਂ';

  @override
  String get failedToLoadLibraries => 'ਲਾਇਬ੍ਰੇਰੀਆਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get noLibrariesFound => 'ਕੋਈ ਲਾਇਬ੍ਰੇਰੀਆਂ ਨਹੀਂ ਮਿਲੀਆਂ';

  @override
  String get library => 'ਲਾਇਬ੍ਰੇਰੀ';

  @override
  String get displaySettings => 'ਡਿਸਪਲੇ ਸੈਟਿੰਗਜ਼';

  @override
  String get allGenres => 'ਸਾਰੀਆਂ ਸ਼ੈਲੀਆਂ';

  @override
  String get noGenresFound => 'ਕੋਈ ਸ਼ੈਲੀਆਂ ਨਹੀਂ ਲੱਭੀਆਂ';

  @override
  String failedToLoadFolderError(String error) {
    return 'ਫੋਲਡਰ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get thisFolderIsEmpty => 'ਇਹ ਫੋਲਡਰ ਖਾਲੀ ਹੈ';

  @override
  String itemCountLabel(int count) {
    return '$count ਆਈਟਮਾਂ';
  }

  @override
  String get failedToLoadFavorites => 'ਮਨਪਸੰਦ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get retry => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get noFavoritesYet => 'ਅਜੇ ਤੱਕ ਕੋਈ ਮਨਪਸੰਦ ਨਹੀਂ';

  @override
  String get favorites => 'ਮਨਪਸੰਦ';

  @override
  String totalCountItems(int count) {
    return '$count ਆਈਟਮਾਂ';
  }

  @override
  String get continuing => 'ਜਾਰੀ ਹੈ';

  @override
  String get ended => 'ਖਤਮ ਹੋ ਗਿਆ';

  @override
  String get seriesStatusUnreleased => 'ਅਜੇ ਰਿਲੀਜ਼ ਨਹੀਂ';

  @override
  String get sortAndFilter => 'ਕ੍ਰਮਬੱਧ ਅਤੇ ਫਿਲਟਰ';

  @override
  String get type => 'ਟਾਈਪ ਕਰੋ';

  @override
  String get sortBy => 'ਦੇ ਨਾਲ ਕ੍ਰਮਬੱਧ';

  @override
  String get display => 'ਡਿਸਪਲੇ';

  @override
  String get imageType => 'ਚਿੱਤਰ ਦੀ ਕਿਸਮ';

  @override
  String get posterSize => 'ਪੋਸਟਰ ਦਾ ਆਕਾਰ';

  @override
  String get small => 'ਛੋਟਾ';

  @override
  String get medium => 'ਦਰਮਿਆਨਾ';

  @override
  String get large => 'ਵੱਡਾ';

  @override
  String get extraLarge => 'ਵਾਧੂ ਵੱਡਾ';

  @override
  String get uiScaleGrandparents => 'ਬਜ਼ੁਰਗਾਂ ਲਈ';

  @override
  String get uiScaleGreatGrandparents => 'ਪੜਦਾਦਾ-ਪੜਦਾਦੀ';

  @override
  String get scrollDirection => 'ਸਕ੍ਰੋਲ ਦਿਸ਼ਾ';

  @override
  String get scrollDirectionVertical => 'ਲੰਬਕਾਰੀ';

  @override
  String get scrollDirectionHorizontal => 'ਲੇਟਵਾਂ';

  @override
  String libraryGenresTitle(String name) {
    return '$name — ਸ਼ੈਲੀਆਂ';
  }

  @override
  String get views => 'ਦ੍ਰਿਸ਼';

  @override
  String get albums => 'ਐਲਬਮਾਂ';

  @override
  String get albumArtists => 'ਐਲਬਮ ਕਲਾਕਾਰ';

  @override
  String get artists => 'ਕਲਾਕਾਰ';

  @override
  String get bookmarks => 'ਬੁੱਕਮਾਰਕਸ';

  @override
  String get noSavedBookmarks =>
      'ਇਸ ਸਿਰਲੇਖ ਲਈ ਅਜੇ ਤੱਕ ਕੋਈ ਸੁਰੱਖਿਅਤ ਕੀਤੇ ਬੁੱਕਮਾਰਕ ਨਹੀਂ ਹਨ।';

  @override
  String get openBook => 'ਕਿਤਾਬ ਖੋਲ੍ਹੋ';

  @override
  String get chapter => 'ਅਧਿਆਇ';

  @override
  String get page => 'ਪੰਨਾ';

  @override
  String get bookmark => 'ਬੁੱਕਮਾਰਕ';

  @override
  String get justNow => 'ਹੁਣੇ';

  @override
  String minutesAgo(int count) {
    return '$countਮਿੰਟ ਪਹਿਲਾਂ';
  }

  @override
  String hoursAgo(int count) {
    return '$countਘੰਟੇ ਪਹਿਲਾਂ';
  }

  @override
  String daysAgo(int count) {
    return '$countਦਿਨ ਪਹਿਲਾਂ';
  }

  @override
  String get discoverySubjects => 'ਖੋਜ ਵਿਸ਼ੇ';

  @override
  String get apply => 'ਲਾਗੂ ਕਰੋ';

  @override
  String get openLink => 'ਲਿੰਕ ਖੋਲ੍ਹੋ';

  @override
  String get scanWithYourPhone => 'ਆਪਣੇ ਫ਼ੋਨ ਨਾਲ ਸਕੈਨ ਕਰੋ';

  @override
  String get audiobookGenres => 'ਆਡੀਓਬੁੱਕ ਸ਼ੈਲੀਆਂ';

  @override
  String get scrollLeft => 'ਖੱਬੇ ਪਾਸੇ ਸਕ੍ਰੋਲ ਕਰੋ';

  @override
  String get scrollRight => 'ਸੱਜੇ ਸਕ੍ਰੋਲ ਕਰੋ';

  @override
  String get scrollToTop => 'ਸਿਖਰ \'ਤੇ ਸਕ੍ਰੋਲ ਕਰੋ';

  @override
  String get couldNotLoadGenre => 'ਇਸ ਸ਼ੈਲੀ ਨੂੰ ਹੁਣੇ ਲੋਡ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ।';

  @override
  String get continueReading => 'ਪੜ੍ਹਨਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get savedHighlights => 'ਸੁਰੱਖਿਅਤ ਕੀਤੀਆਂ ਹਾਈਲਾਈਟਸ';

  @override
  String get continueListening => 'ਸੁਣਨਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get listen => 'ਸੁਣੋ';

  @override
  String get resume => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get failedToLoadLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get popularNow => 'ਹੁਣ ਪ੍ਰਸਿੱਧ';

  @override
  String get savedForLater => 'ਬਾਅਦ ਲਈ ਸੁਰੱਖਿਅਤ ਕੀਤਾ ਗਿਆ';

  @override
  String get topListens => 'ਚੋਟੀ ਦੀਆਂ ਸੁਣੀਆਂ';

  @override
  String get unreadDiscoveries => 'ਅਣਪੜ੍ਹੀਆਂ ਖੋਜਾਂ';

  @override
  String get pickUpAgain => 'ਦੁਬਾਰਾ ਚੁੱਕੋ';

  @override
  String get bookHighlightsDescription =>
      'ਹਾਈਲਾਈਟਸ, ਮਨਪਸੰਦ, ਜਾਂ ਪੜ੍ਹਨ ਦੀ ਪ੍ਰਗਤੀ ਨਾਲ ਤੁਹਾਡੀਆਂ ਕਿਤਾਬਾਂ।';

  @override
  String get handPickedFromLibrary => 'ਤੁਹਾਡੀ ਲਾਇਬ੍ਰੇਰੀ ਤੋਂ ਹੱਥੀਂ ਚੁਣਿਆ ਗਿਆ।';

  @override
  String get handPickedFromListeningQueue =>
      'ਤੁਹਾਡੀ ਸੁਣਨ ਵਾਲੀ ਕਤਾਰ ਵਿੱਚੋਂ ਹੱਥੀਂ ਚੁਣਿਆ ਗਿਆ।';

  @override
  String get booksWithHighlights =>
      'ਹਾਈਲਾਈਟਸ, ਮਨਪਸੰਦ, ਜਾਂ ਪੜ੍ਹਨ ਦੀ ਪ੍ਰਗਤੀ ਵਾਲੀਆਂ ਕਿਤਾਬਾਂ।';

  @override
  String get jumpBackNarration =>
      'ਆਪਣੀ ਜਗ੍ਹਾ ਦਾ ਸ਼ਿਕਾਰ ਕੀਤੇ ਬਿਨਾਂ ਕਥਾ ਵਿੱਚ ਵਾਪਸ ਜਾਓ।';

  @override
  String get unreadBooksReady =>
      'ਅਣਪੜ੍ਹੀਆਂ ਕਿਤਾਬਾਂ ਅਗਲੇ ਸ਼ਾਂਤ ਘੰਟੇ ਲਈ ਤਿਆਰ ਹਨ।';

  @override
  String get quickAccessFavorites =>
      'ਉਹਨਾਂ ਕਿਤਾਬਾਂ ਤੱਕ ਤੁਰੰਤ ਪਹੁੰਚ ਜੋ ਤੁਸੀਂ ਵਾਪਸ ਆਉਂਦੇ ਰਹਿੰਦੇ ਹੋ।';

  @override
  String get searchAudiobooks => 'ਆਡੀਓਬੁੱਕ ਖੋਜੋ';

  @override
  String get searchYourLibrary => 'ਆਪਣੀ ਲਾਇਬ੍ਰੇਰੀ ਖੋਜੋ';

  @override
  String get pickUpStory => 'ਉਹ ਕਹਾਣੀ ਚੁੱਕੋ ਜਿੱਥੇ ਤੁਸੀਂ ਛੱਡੀ ਸੀ';

  @override
  String get savedPlacesChapters =>
      'ਤੁਹਾਡੀਆਂ ਸੁਰੱਖਿਅਤ ਕੀਤੀਆਂ ਥਾਵਾਂ ਅਤੇ ਅਧੂਰੇ ਅਧਿਆਏ';

  @override
  String authorsCount(int count) {
    return '$count ਲੇਖਕ';
  }

  @override
  String genresCount(int count) {
    return '$count ਸ਼ੈਲੀਆਂ';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% ਪੂਰਾ ਹੋਇਆ';
  }

  @override
  String get readyWhenYouAre => 'ਜਦੋਂ ਤੁਸੀਂ ਹੋ ਤਾਂ ਤਿਆਰ ਰਹੋ';

  @override
  String get details => 'ਵੇਰਵੇ';

  @override
  String get listeningRoom => 'ਸੁਣਨ ਵਾਲਾ ਕਮਰਾ';

  @override
  String get bookmarksAndProgress => 'ਬੁੱਕਮਾਰਕ ਅਤੇ ਤਰੱਕੀ';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'ਪੜ੍ਹਨ-ਪਹਿਲਾਂ ਬ੍ਰਾਊਜ਼ਿੰਗ ਲਈ ਵਿਵਸਥਿਤ $count ਸਿਰਲੇਖ।';
  }

  @override
  String get titles => 'ਟਾਈਟਲ';

  @override
  String get allTitles => 'ਸਾਰੇ ਸਿਰਲੇਖ';

  @override
  String get authors => 'ਲੇਖਕ';

  @override
  String get browseByAuthor => 'ਲੇਖਕ ਦੁਆਰਾ ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get browseByGenre => 'ਸ਼ੈਲੀ ਦੁਆਰਾ ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get discover => 'ਖੋਜੋ';

  @override
  String get noBookmarkedItems => 'ਅਜੇ ਤੱਕ ਕੋਈ ਬੁੱਕਮਾਰਕ ਆਈਟਮਾਂ ਨਹੀਂ ਹਨ';

  @override
  String get nothingMatchesSection =>
      'ਅਜੇ ਤੱਕ ਇਸ ਸੈਕਸ਼ਨ ਨਾਲ ਕੁਝ ਵੀ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ। ਕੋਈ ਹੋਰ ਟੈਬ ਅਜ਼ਮਾਓ ਜਾਂ ਲਾਇਬ੍ਰੇਰੀ ਸਿੰਕ ਪੂਰਾ ਹੋਣ ਤੋਂ ਬਾਅਦ ਵਾਪਸ ਆਓ।';

  @override
  String get audiobooks => 'ਆਡੀਓਬੁੱਕਸ';

  @override
  String noLabelFound(String label) {
    return 'ਕੋਈ $label ਨਹੀਂ ਮਿਲੇ';
  }

  @override
  String get folder => 'ਫੋਲਡਰ';

  @override
  String get filters => 'ਫਿਲਟਰ';

  @override
  String get readingStatus => 'ਪੜ੍ਹਨ ਦੀ ਸਥਿਤੀ';

  @override
  String get playedStatus => 'ਖੇਡੀ ਗਈ ਸਥਿਤੀ';

  @override
  String get readStatus => 'ਪੜ੍ਹੋ';

  @override
  String get watched => 'ਦੇਖੇ ਹੋਏ';

  @override
  String get unread => 'ਨਾ ਪੜ੍ਹਿਆ';

  @override
  String get unwatched => 'ਅਣਦੇਖੇ';

  @override
  String get seriesStatus => 'ਸੀਰੀਜ਼ ਸਥਿਤੀ';

  @override
  String get allLibraries => 'ਸਾਰੀਆਂ ਲਾਇਬ੍ਰੇਰੀਆਂ';

  @override
  String get books => 'ਕਿਤਾਬਾਂ';

  @override
  String get latestBooks => 'ਨਵੀਨਤਮ ਕਿਤਾਬਾਂ';

  @override
  String get latestAudiobooks => 'ਨਵੀਨਤਮ ਆਡੀਓਬੁੱਕਸ';

  @override
  String get latestComics => 'ਤਾਜ਼ਾ ਕੌਮਿਕਸ';

  @override
  String get comics => 'ਕਾਮਿਕਸ';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਕਿਤਾਬਾਂ',
      one: '1 ਕਿਤਾਬ',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'ਕਿਤਾਬ';

  @override
  String get bookFormatAudiobook => 'ਆਡੀਓਬੁੱਕ';

  @override
  String get bookFormatComic => 'ਕਾਮਿਕ';

  @override
  String get noBooksFound => 'ਇਸ ਲੇਖਕ ਲਈ ਕੋਈ ਕਿਤਾਬ ਨਹੀਂ ਮਿਲੀ।';

  @override
  String get noBooksFoundDescription =>
      'ਇਸ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਅਜੇ ਕੋਈ ਕਿਤਾਬ, ਆਡੀਓਬੁੱਕ ਜਾਂ ਕਾਮਿਕ ਨਹੀਂ ਹੈ.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% ਪੜ੍ਹੀ';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time ਬਾਕੀ';
  }

  @override
  String get bookHeroRead => 'ਪੜ੍ਹੋ';

  @override
  String get bookHeroListen => 'ਸੁਣੋ';

  @override
  String get author => 'ਲੇਖਕ';

  @override
  String get unknownAuthor => 'ਅਗਿਆਤ ਲੇਖਕ';

  @override
  String get uncategorized => 'ਅਨਸ਼੍ਰੇਣੀਯ';

  @override
  String get overview => 'ਸੰਖੇਪ ਜਾਣਕਾਰੀ';

  @override
  String get noLibrivoxDescription =>
      'ਇਸ ਸਿਰਲੇਖ ਲਈ ਅਜੇ ਤੱਕ LibriVox ਦੁਆਰਾ ਕੋਈ ਵੇਰਵਾ ਨਹੀਂ ਦਿੱਤਾ ਗਿਆ ਹੈ।';

  @override
  String get readers => 'ਪਾਠਕ';

  @override
  String get openLinks => 'ਲਿੰਕ ਖੋਲ੍ਹੋ';

  @override
  String get librivoxPage => 'LibriVox ਪੰਨਾ';

  @override
  String get internetArchive => 'ਇੰਟਰਨੈੱਟ ਆਰਕਾਈਵ';

  @override
  String get rssFeed => 'RSS ਫੀਡ';

  @override
  String get downloadZip => 'Zip ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String sectionCountLabel(int count) {
    return '$count ਭਾਗ';
  }

  @override
  String firstPublished(int year) {
    return 'ਪਹਿਲੀ ਵਾਰ ਪ੍ਰਕਾਸ਼ਿਤ $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'ਇਸ ਸਿਰਲੇਖ ਲਈ ਅਜੇ ਤੱਕ Open Library ਤੋਂ ਕੋਈ ਸੰਖੇਪ ਜਾਣਕਾਰੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get subjects => 'ਵਿਸ਼ੇ';

  @override
  String get all => 'ਸਾਰੇ';

  @override
  String booksCount(int count) {
    return '$count ਕਿਤਾਬਾਂ';
  }

  @override
  String get couldNotLoadSubject => 'ਇਸ ਵਿਸ਼ੇ ਨੂੰ ਹੁਣੇ ਲੋਡ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ।';

  @override
  String get audiobookDetails => 'ਆਡੀਓਬੁੱਕ ਵੇਰਵੇ';

  @override
  String authorsCountTitle(int count) {
    return '$count ਲੇਖਕ';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਡੀਓਬੁੱਕਸ',
      one: '1 ਆਡੀਓਬੁੱਕ',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'ਟਰੈਕ ਸੂਚੀ';

  @override
  String get itemListPlaceholder => 'ਆਈਟਮ ਸੂਚੀ ਇੱਥੇ ਦਿਖਾਈ ਦੇਵੇਗੀ';

  @override
  String get failedToLoad => 'ਲੋਡ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get delete => 'ਮਿਟਾਓ';

  @override
  String get save => 'ਸੇਵ ਕਰੋ';

  @override
  String get moreLikeThis => 'ਇਸੇ ਤਰਾਂ ਦੇ ਹੋਰ';

  @override
  String get castAndCrew => 'ਕਾਸਟ ਅਤੇ ਕਰੂ';

  @override
  String get collection => 'ਸੰਗ੍ਰਹਿ';

  @override
  String get episodes => 'ਐਪੀਸੋਡ';

  @override
  String get nextUp => 'ਅਗਲਾ ਉੱਪਰ';

  @override
  String get seasons => 'ਸੀਜ਼ਨ';

  @override
  String get chapters => 'ਅਧਿਆਏ';

  @override
  String get features => 'ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ';

  @override
  String get movies => 'ਫਿਲਮਾਂ';

  @override
  String get musicVideos => 'ਸੰਗੀਤ ਵੀਡੀਓ';

  @override
  String get other => 'ਹੋਰ';

  @override
  String get discography => 'ਡਿਸਕੋਗ੍ਰਾਫੀ';

  @override
  String get similarArtists => 'ਮਿਲਦੇ-ਜੁਲਦੇ ਕਲਾਕਾਰ';

  @override
  String get tableOfContents => 'ਵਿਸ਼ਾ - ਸੂਚੀ';

  @override
  String get tracklist => 'ਟਰੈਕਲਿਸਟ';

  @override
  String discNumber(int number) {
    return 'ਡਿਸਕ $number';
  }

  @override
  String get biography => 'ਜੀਵਨੀ';

  @override
  String get authorDetails => 'ਲੇਖਕ ਦੇ ਵੇਰਵੇ';

  @override
  String get noOverviewAvailable =>
      'ਇਸ ਸਿਰਲੇਖ ਲਈ ਅਜੇ ਤੱਕ ਕੋਈ ਸੰਖੇਪ ਜਾਣਕਾਰੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get noBiographyAvailable => 'ਇਸ ਲੇਖਕ ਲਈ ਕੋਈ ਜੀਵਨੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get unableToLoadAuthorDetails =>
      'ਇਸ ਸਮੇਂ ਲੇਖਕ ਦੇ ਵੇਰਵੇ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਮਰੱਥ।';

  @override
  String published(int year) {
    return 'ਪ੍ਰਕਾਸ਼ਿਤ $year';
  }

  @override
  String get publicationDateUnknown => 'ਪ੍ਰਕਾਸ਼ਨ ਮਿਤੀ ਅਗਿਆਤ';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸੀਜ਼ਨ',
      one: '1 ਸੀਜ਼ਨ',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return '$time \'ਤੇ ਖਤਮ ਹੁੰਦਾ ਹੈ';
  }

  @override
  String get items => 'ਆਈਟਮਾਂ';

  @override
  String get extras => 'ਵਾਧੂ';

  @override
  String get additionalParts => 'ਵਾਧੂ ਭਾਗ';

  @override
  String get behindTheScenes => 'ਪਰਦੇ ਪਿੱਛੇ';

  @override
  String get deletedScenes => 'ਹਟਾਏ ਗਏ ਦ੍ਰਿਸ਼';

  @override
  String get featurettes => 'ਫੀਚਰੈੱਟ';

  @override
  String get interviews => 'ਇੰਟਰਵਿਊ';

  @override
  String get scenes => 'ਦ੍ਰਿਸ਼';

  @override
  String get shorts => 'ਸ਼ਾਰਟਸ';

  @override
  String get trailers => 'ਟ੍ਰੇਲਰ';

  @override
  String timeRemaining(String time) {
    return '$time ਬਾਕੀ';
  }

  @override
  String endsIn(String time) {
    return '$time ਵਿੱਚ ਖਤਮ ਹੁੰਦਾ ਹੈ';
  }

  @override
  String get view => 'ਦੇਖੋ';

  @override
  String get resumeReading => 'ਪੜ੍ਹਨਾ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get read => 'ਪੜ੍ਹੋ';

  @override
  String resumeFrom(String position) {
    return '$position ਤੋਂ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';
  }

  @override
  String get play => 'ਚਲਾਓ';

  @override
  String get startOver => 'ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get restart => 'ਰੀਸਟਾਰਟ ਕਰੋ';

  @override
  String get readOffline => 'ਔਫਲਾਈਨ ਪੜ੍ਹੋ';

  @override
  String get playOffline => 'ਔਫਲਾਈਨ ਖੇਡੋ';

  @override
  String get audio => 'ਆਡੀਓ';

  @override
  String get subtitles => 'ਉਪਸਿਰਲੇਖ';

  @override
  String get version => 'ਸੰਸਕਰਣ';

  @override
  String get cast => 'ਕਾਸਟ ਕਰੋ';

  @override
  String get castMembers => 'ਕਾਸਟ ਕਰੋ';

  @override
  String get trailer => 'ਟ੍ਰੇਲਰ';

  @override
  String get finished => 'ਸਮਾਪਤ';

  @override
  String get favorited => 'ਮਨਪਸੰਦ';

  @override
  String get favorite => 'ਮਨਪਸੰਦ';

  @override
  String get playlist => 'ਪਲੇਲਿਸਟ';

  @override
  String get downloaded => 'ਡਾਊਨਲੋਡ ਕੀਤਾ';

  @override
  String get finalizingDownload => 'ਅੰਤਿਮ ਰੂਪ ਦਿੱਤਾ ਜਾ ਰਿਹਾ ਹੈ…';

  @override
  String get queuedDownload => 'ਕਤਾਰ ਵਿੱਚ';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਕਤਾਰ ਵਿੱਚ $count ਹੋਰ',
      one: 'ਕਤਾਰ ਵਿੱਚ 1 ਹੋਰ',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'ਸਾਰੇ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get download => 'ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get deleteDownloaded => 'ਡਾਊਨਲੋਡ ਕੀਤਾ ਮਿਟਾਓ';

  @override
  String get goToSeries => 'ਸੀਰੀਜ਼ \'ਤੇ ਜਾਓ';

  @override
  String get goToAlbum => 'ਐਲਬਮ \'ਤੇ ਜਾਓ';

  @override
  String get goToArtist => 'ਕਲਾਕਾਰ \'ਤੇ ਜਾਓ';

  @override
  String get goToAlbumOrArtist => 'ਐਲਬਮ ਜਾਂ ਕਲਾਕਾਰ \'ਤੇ ਜਾਓ';

  @override
  String get editMetadata => 'ਮੈਟਾਡੇਟਾ ਦਾ ਸੰਪਾਦਨ ਕਰੋ';

  @override
  String get less => 'ਘੱਟ';

  @override
  String get more => 'ਹੋਰ';

  @override
  String get deleteItem => 'ਆਈਟਮ ਮਿਟਾਓ';

  @override
  String get deletePlaylist => 'ਪਲੇਲਿਸਟ ਮਿਟਾਓ';

  @override
  String get deletePlaylistMessage => 'ਕੀ ਸਰਵਰ ਤੋਂ ਇਸ ਪਲੇਲਿਸਟ ਨੂੰ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String get deleteItemMessage => 'ਕੀ ਇਸ ਆਈਟਮ ਨੂੰ ਸਰਵਰ ਤੋਂ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String get failedToDeletePlaylist => 'ਪਲੇਲਿਸਟ ਨੂੰ ਮਿਟਾਉਣਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get failedToDeleteItem => 'ਆਈਟਮ ਨੂੰ ਮਿਟਾਉਣਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'ਮਿਟਾਉਣ ਦੀ ਕਾਰਵਾਈ ਹੇਠ ਲਿਖੀ ਗਲਤੀ ਕਾਰਨ ਅਸਫਲ ਰਹੀ: $error';
  }

  @override
  String get renamePlaylist => 'ਪਲੇਲਿਸਟ ਦਾ ਨਾਮ ਬਦਲੋ';

  @override
  String get playlistName => 'ਪਲੇਲਿਸਟ ਦਾ ਨਾਮ';

  @override
  String get deleteDownloadedAlbum => 'ਡਾਊਨਲੋਡ ਕੀਤੀ ਐਲਬਮ ਮਿਟਾਓ';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" ਲਈ ਡਾਊਨਲੋਡ ਕੀਤੇ ਟਰੈਕ ਮਿਟਾਉਣੇ ਹਨ?';
  }

  @override
  String get downloadedTracksDeleted => 'ਡਾਊਨਲੋਡ ਕੀਤੇ ਟਰੈਕ ਮਿਟਾਏ ਗਏ';

  @override
  String get downloadedTracksDeleteFailed =>
      'ਕੁਝ ਡਾਊਨਲੋਡ ਕੀਤੇ ਟਰੈਕਾਂ ਨੂੰ ਮਿਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ';

  @override
  String get noTracksLoaded => 'ਕੋਈ ਟਰੈਕ ਲੋਡ ਨਹੀਂ ਕੀਤੇ ਗਏ';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'ਕੋਈ $itemLabel ਲੋਡ ਨਹੀਂ ਹੋਏ';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ ($count ਆਈਟਮਾਂ)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'ਕੀ ਤੁਸੀਂ ਪੱਕਾ \"$name\" ਨੂੰ ਸਰਵਰ ਤੋਂ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ? ਇਹ ਕਾਰਵਾਈ ਵਾਪਸ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕਦੀ।';
  }

  @override
  String get itemDeleted => 'ਆਈਟਮ ਮਿਟਾਈ ਗਈ';

  @override
  String get noPlayableTrailerFound => 'ਕੋਈ ਚਲਾਉਣ ਯੋਗ ਟ੍ਰੇਲਰ ਨਹੀਂ ਮਿਲਿਆ।';

  @override
  String unsupportedBookFormat(String extension) {
    return 'ਅਸਮਰਥਿਤ ਕਿਤਾਬ ਫਾਰਮੈਟ: .$extension';
  }

  @override
  String get audioTrack => 'ਆਡੀਓ ਟਰੈਕ';

  @override
  String get noOtherAudioTracks => 'ਕੋਈ ਹੋਰ ਆਡੀਓ ਟ੍ਰੈਕ ਨਹੀਂ';

  @override
  String get subtitleTrack => 'ਉਪਸਿਰਲੇਖ ਟਰੈਕ';

  @override
  String get none => 'ਕੋਈ ਨਹੀਂ';

  @override
  String get downloadSubtitlesLabel => 'ਉਪਸਿਰਲੇਖ ਡਾਊਨਲੋਡ ਕਰੋ...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles ਪਲੱਗਇਨ ਦੀ ਵਰਤੋਂ ਕਰਕੇ ਖੋਜ ਕਰੋ';

  @override
  String get downloadSubtitles => 'ਉਪਸਿਰਲੇਖ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get searchingSubtitles => 'ਸਬਟਾਈਟਲ ਖੋਜੇ ਜਾ ਰਹੇ ਹਨ…';

  @override
  String get fetchingSubtitles => 'ਸਬਟਾਈਟਲ ਲੋਡ ਹੋ ਰਹੇ ਹਨ';

  @override
  String get downloadingSubtitle => 'ਸਬਟਾਈਟਲ ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ…';

  @override
  String get selectedSubtitleInvalid => 'ਚੁਣਿਆ ਉਪਸਿਰਲੇਖ ਅਵੈਧ ਹੈ।';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'ਉਪਸਿਰਲੇਖ ਡਾਊਨਲੋਡ ਕੀਤਾ ਅਤੇ ਚੁਣਿਆ ਗਿਆ: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'ਉਪਸਿਰਲੇਖ ਡਾਊਨਲੋਡ ਕੀਤਾ ਗਿਆ। ਜਦੋਂ Jellyfin ਆਈਟਮ ਨੂੰ ਰਿਫ੍ਰੈਸ਼ ਕਰਦਾ ਹੈ ਤਾਂ ਇਸ ਨੂੰ ਦਿਖਾਈ ਦੇਣ ਵਿੱਚ ਕੁਝ ਸਮਾਂ ਲੱਗ ਸਕਦਾ ਹੈ।';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language ਲਈ ਕੋਈ ਰਿਮੋਟ ਉਪਸਿਰਲੇਖ ਨਹੀਂ ਮਿਲੇ।';
  }

  @override
  String get selectVersion => 'ਸੰਸਕਰਣ ਚੁਣੋ';

  @override
  String versionNumber(int number) {
    return 'ਸੰਸਕਰਣ $number';
  }

  @override
  String get downloadAllQuality => 'ਸਭ ਨੂੰ ਡਾਊਨਲੋਡ ਕਰੋ — ਗੁਣਵੱਤਾ';

  @override
  String get downloadQuality => 'ਡਾਊਨਲੋਡ ਗੁਣਵੱਤਾ';

  @override
  String get downloadQualityHigh => 'ਉੱਚ';

  @override
  String get downloadQualityMedium => 'ਦਰਮਿਆਨਾ';

  @override
  String get downloadQualityLow => 'ਘੱਟ';

  @override
  String get downloadQualityMobile => 'ਮੋਬਾਈਲ';

  @override
  String get originalFileNoReencoding => 'ਮੂਲ ਫ਼ਾਈਲ, ਕੋਈ ਰੀ-ਏਨਕੋਡਿੰਗ ਨਹੀਂ';

  @override
  String get originalFilesNoReencoding => 'ਅਸਲ ਫ਼ਾਈਲਾਂ, ਕੋਈ ਰੀ-ਏਨਕੋਡਿੰਗ ਨਹੀਂ';

  @override
  String get noEpisodesLoaded => 'ਕੋਈ ਐਪੀਸੋਡ ਲੋਡ ਨਹੀਂ ਕੀਤੇ ਗਏ';

  @override
  String get downloadScopeTitle => 'ਕੀ ਡਾਊਨਲੋਡ ਕਰਨਾ ਹੈ';

  @override
  String get downloadAllEpisodes => 'ਸਾਰੇ ਐਪੀਸੋਡ';

  @override
  String get downloadUnwatchedEpisodes => 'ਸਾਰੇ ਅਣਦੇਖੇ ਐਪੀਸੋਡ';

  @override
  String get downloadAllMovies => 'ਸਾਰੀਆਂ ਫਿਲਮਾਂ';

  @override
  String get downloadUnwatchedMovies => 'ਸਾਰੀਆਂ ਅਣਦੇਖੀਆਂ ਫਿਲਮਾਂ';

  @override
  String get downloadAllItems => 'ਸਾਰੀਆਂ ਆਈਟਮਾਂ';

  @override
  String get downloadUnwatchedItems => 'ਸਾਰੀਆਂ ਅਣਦੇਖੀਆਂ ਆਈਟਮਾਂ';

  @override
  String get downloadScopeLoading => 'ਆਈਟਮਾਂ ਲੋਡ ਹੋ ਰਹੀਆਂ ਹਨ...';

  @override
  String get downloadScopeLoadFailed =>
      'ਡਾਊਨਲੋਡ ਕਰਨ ਲਈ ਆਈਟਮਾਂ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀਆਂ';

  @override
  String downloadEstimateTotal(String size) {
    return 'ਕੁੱਲ ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$total ਵਿੱਚੋਂ $received';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'ਕੁੱਲ $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count ਅਣਜਾਣ';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਫ਼ਾਈਲਾਂ ਨੂੰ ਮਿਟਾਓ';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel ਲਈ ਲੋਕਲ ਫਾਈਲਾਂ ਮਿਟਾਉਣੀਆਂ ਹਨ?\n\nਇਸ ਨਾਲ ਸਟੋਰੇਜ ਥਾਂ ਖਾਲੀ ਹੋਵੇਗੀ। ਤੁਸੀਂ ਬਾਅਦ ਵਿੱਚ ਮੁੜ-ਡਾਊਨਲੋਡ ਕਰ ਸਕਦੇ ਹੋ।';
  }

  @override
  String get downloadedFilesDeleted =>
      'ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਫ਼ਾਈਲਾਂ ਮਿਟਾ ਦਿੱਤੀਆਂ ਗਈਆਂ';

  @override
  String get failedToDeleteFiles => 'ਫ਼ਾਈਲਾਂ ਨੂੰ ਮਿਟਾਉਣਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get deleteFiles => 'ਫਾਈਲਾਂ ਮਿਟਾਓ';

  @override
  String get director => 'ਡਾਇਰੈਕਟਰ';

  @override
  String get starring => 'ਮੁੱਖ ਕਲਾਕਾਰ';

  @override
  String get directors => 'ਡਾਇਰੈਕਟਰ';

  @override
  String get writer => 'ਲੇਖਕ';

  @override
  String get writers => 'ਲੇਖਕ';

  @override
  String get episodeDirector => 'ਐਪੀਸੋਡ ਨਿਰਦੇਸ਼ਕ';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (ਐਪੀਸੋਡ ਨਿਰਦੇਸ਼ਕ)';
  }

  @override
  String get episodeWriter => 'ਐਪੀਸੋਡ ਲੇਖਕ';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (ਐਪੀਸੋਡ ਲੇਖਕ)';
  }

  @override
  String get guestStar => 'ਮਹਿਮਾਨ ਕਲਾਕਾਰ';

  @override
  String guestStarWithRole(String role) {
    return '$role (ਮਹਿਮਾਨ ਕਲਾਕਾਰ)';
  }

  @override
  String get studio => 'ਸਟੂਡੀਓ';

  @override
  String studioMoreCount(int count) {
    return '+$count ਹੋਰ';
  }

  @override
  String totalEpisodes(int count) {
    return '$count ਐਪੀਸੋਡ';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'ਐਪੀਸੋਡ $number';
  }

  @override
  String chapterNumber(int number) {
    return 'ਅਧਿਆਏ $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਟਰੈਕ',
      one: '1 ਟਰੈਕ',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਅਧਿਆਏ',
      one: '1 ਅਧਿਆਏ',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'ਜਨਮ $date';
  }

  @override
  String died(String date) {
    return 'ਮੌਤ $date';
  }

  @override
  String age(int age) {
    return 'ਉਮਰ $age';
  }

  @override
  String get showLess => 'ਘੱਟ ਦਿਖਾਓ';

  @override
  String get readMore => 'ਹੋਰ ਪੜ੍ਹੋ';

  @override
  String get shuffle => 'ਸ਼ਫਲ';

  @override
  String get shuffleAll => 'ਸਭ ਸ਼ਫਲ ਕਰੋ';

  @override
  String get shuffleAllMusic => 'ਸਾਰਾ ਸੰਗੀਤ ਸ਼ਫਲ ਕਰੋ';

  @override
  String get carSignInPrompt => 'ਆਪਣੇ ਫੋਨ \'ਤੇ Moonfin ਵਿੱਚ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String get carServerUnreachable => 'ਤੁਹਾਡੇ ਸਰਵਰ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਹੋ ਸਕਦੀ';

  @override
  String get carListenNow => 'ਹੁਣੇ ਸੁਣੋ';

  @override
  String get carRecentlyPlayed => 'ਹਾਲ ਹੀ ਵਿੱਚ ਚਲਾਏ ਗਏ';

  @override
  String get carInstantMix => 'ਤੁਰੰਤ ਮਿਕਸ';

  @override
  String downloadsCount(int count) {
    return '$count ਡਾਊਨਲੋਡ';
  }

  @override
  String get perfectMatch => 'ਸੰਪੂਰਣ ਮੈਚ';

  @override
  String get aiTranslated => 'AI ਰਾਹੀਂ ਅਨੁਵਾਦਿਤ';

  @override
  String get machineTranslated => 'ਮਸ਼ੀਨੀ ਅਨੁਵਾਦ';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'ਮੋਨੋ';

  @override
  String get stereo => 'ਸਟੀਰੀਓ';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'ਰਿਮੋਟ ਉਪਸਿਰਲੇਖ $action ਲਈ ਇਸ ਯੂਜ਼ਰ ਵਾਸਤੇ Jellyfin ਉਪਸਿਰਲੇਖ ਪ੍ਰਬੰਧਨ ਅਨੁਮਤੀ ਦੀ ਲੋੜ ਹੈ।';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'ਰਿਮੋਟ ਉਪਸਿਰਲੇਖ $action ਲਈ ਇਹ ਆਈਟਮ ਸਰਵਰ \'ਤੇ ਨਹੀਂ ਮਿਲ ਸਕੀ।';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'ਰਿਮੋਟ ਉਪਸਿਰਲੇਖ $action ਅਸਫਲ: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'ਰਿਮੋਟ ਉਪਸਿਰਲੇਖ $action ਅਸਫਲ (HTTP $status)।';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'ਰਿਮੋਟ ਉਪਸਿਰਲੇਖ $action ਕਰਨ ਵਿੱਚ ਅਸਫਲ।';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" ਲਈ ਸਾਰੇ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ';
  }

  @override
  String get deleteSeasonFiles => 'ਇਸ ਸੀਜ਼ਨ ਵਿੱਚ ਸਾਰੇ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ';

  @override
  String get stillWatching => 'ਅਜੇ ਵੀ ਦੇਖ ਰਹੇ ਹੋ?';

  @override
  String get unableToLoadTrailerStream =>
      'ਟ੍ਰੇਲਰ ਸਟ੍ਰੀਮ ਨੂੰ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਮਰੱਥ।';

  @override
  String get trailerTimedOut => 'ਲੋਡ ਕਰਨ ਦੌਰਾਨ ਟ੍ਰੇਲਰ ਦਾ ਸਮਾਂ ਸਮਾਪਤ ਹੋਇਆ।';

  @override
  String get playbackFailedForTrailer => 'ਇਸ ਟ੍ਰੇਲਰ ਲਈ ਪਲੇਬੈਕ ਅਸਫਲ ਰਿਹਾ।';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'ਔਫਲਾਈਨ ਪਲੇਬੈਕ ਦੌਰਾਨ ਕਾਸਟਿੰਗ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String castActionFailed(String label, String error) {
    return '$label ਕਾਰਵਾਈ ਅਸਫਲ: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'ਕਾਸਟ ਵਾਲੀਅਮ ਸੈੱਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label ਕੰਟਰੋਲ';
  }

  @override
  String get deviceVolume => 'ਡਿਵਾਈਸ ਵਾਲੀਅਮ';

  @override
  String get unavailable => 'ਅਣਉਪਲਬਧ';

  @override
  String get pause => 'ਵਿਰਾਮ';

  @override
  String get syncPosition => 'ਸਿੰਕ ਸਥਿਤੀ';

  @override
  String stopCast(String label) {
    return '$label ਰੋਕੋ';
  }

  @override
  String get playerQueue => 'ਪਲੇਬੈਕ ਕਤਾਰ';

  @override
  String get playerPreviousQueueItem => 'ਕਤਾਰ ਦੀ ਪਿਛਲੀ ਆਈਟਮ';

  @override
  String get playerNextQueueItem => 'ਕਤਾਰ ਦੀ ਅਗਲੀ ਆਈਟਮ';

  @override
  String get queueIsEmpty => 'ਕਤਾਰ ਖਾਲੀ ਹੈ';

  @override
  String trackNumber(int number) {
    return 'ਟਰੈਕ $number';
  }

  @override
  String get remotePlayback => 'ਰਿਮੋਟ ਪਲੇਬੈਕ';

  @override
  String get castingToGoogleCast => 'Google Cast \'ਤੇ ਕਾਸਟ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get castingViaAirPlay => 'AirPlay ਦੁਆਰਾ ਕਾਸਟਿੰਗ';

  @override
  String get castingViaDlna => 'DLNA ਰਾਹੀਂ ਕਾਸਟਿੰਗ';

  @override
  String secondsCount(int seconds) {
    return '$seconds ਸਕਿੰਟ';
  }

  @override
  String get longPressToUnlock => 'ਅਨਲੌਕ ਕਰਨ ਲਈ ਦੇਰ ਤੱਕ ਦਬਾਓ';

  @override
  String get off => 'ਬੰਦ';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'ਆਟੋ';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'ਆਡੀਓ ਦੇਰੀ';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'ਉਪਸਿਰਲੇਖ ਦੇਰੀ';

  @override
  String get reset => 'ਰੀਸੈੱਟ ਕਰੋ';

  @override
  String get unknown => 'ਅਗਿਆਤ';

  @override
  String get unknownSize => 'ਅਣਜਾਣ ਸਾਈਜ਼';

  @override
  String get unknownCodec => 'ਅਣਜਾਣ ਕੋਡੈਕ';

  @override
  String get playbackInformation => 'ਪਲੇਬੈਕ ਜਾਣਕਾਰੀ';

  @override
  String get showMpvStats => 'mpv ਅੰਕੜੇ ਦਿਖਾਓ (Shift+I)';

  @override
  String get hideMpvStats => 'mpv ਅੰਕੜੇ ਲੁਕਾਓ (Shift+I)';

  @override
  String get showPlaybackStats => 'ਪਲੇਬੈਕ ਅੰਕੜੇ ਦਿਖਾਓ';

  @override
  String get hidePlaybackStats => 'ਪਲੇਬੈਕ ਅੰਕੜੇ ਲੁਕਾਓ';

  @override
  String get playbackStatsNetworkActivity => 'ਨੈੱਟਵਰਕ ਗਤੀਵਿਧੀ';

  @override
  String get playbackStatsBufferHealth => 'ਬਫਰ ਸਥਿਤੀ';

  @override
  String get playbackStatsBufferMemory => 'ਬਫਰ ਮੈਮੋਰੀ';

  @override
  String get playbackStatsRebuffers => 'ਰੀਬਫਰ';

  @override
  String get keyboardShortcutsTitle => 'ਕੀਬੋਰਡ ਸ਼ਾਰਟਕੱਟ';

  @override
  String get keyboardShortcutsSubtitle => 'ਐਪ, ਵੀਡੀਓ ਪਲੇਅਰ ਅਤੇ ਰੀਡਰ ਲਈ ਕੁੰਜੀਆਂ';

  @override
  String get keyboardShortcutsPlayerHint =>
      'ਪਲੇਅਰ ਛੱਡੇ ਬਿਨਾਂ ਇਹ ਸੂਚੀ ਦੇਖਣ ਲਈ ਵੀਡੀਓ ਚੱਲਦੇ ਸਮੇਂ ? ਜਾਂ F1 ਦਬਾਓ।';

  @override
  String get keyboardShortcutsSectionApp => 'ਹਰ ਥਾਂ';

  @override
  String get keyboardShortcutsSectionAppScope => 'ਕਿਸੇ ਵੀ ਸਕ੍ਰੀਨ \'ਤੇ';

  @override
  String get keyboardShortcutsSectionPlayer => 'ਵੀਡੀਓ ਪਲੇਅਰ';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'ਜਦੋਂ ਕੋਈ ਵੀਡੀਓ ਖੁੱਲ੍ਹਾ ਹੋਵੇ, ਚੱਲ ਰਿਹਾ ਹੋਵੇ ਜਾਂ ਰੁਕਿਆ ਹੋਵੇ';

  @override
  String get keyboardShortcutsSectionReader => 'ਕਿਤਾਬ ਅਤੇ ਕਾਮਿਕ ਰੀਡਰ';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'ਕਿਤਾਬ ਜਾਂ ਕਾਮਿਕ ਪੜ੍ਹਦੇ ਸਮੇਂ';

  @override
  String get keyNameArrowKeys => 'ਤੀਰ ਕੁੰਜੀਆਂ';

  @override
  String get keyNameSpace => 'ਸਪੇਸ';

  @override
  String get keyNameEnter => 'ਐਂਟਰ';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'ਬੈਕਸਪੇਸ';

  @override
  String get keyNameDelete => 'ਮਿਟਾਓ';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'ਹੋਮ';

  @override
  String get keyNameEnd => 'ਅੰਤ';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'ਸਕ੍ਰੋਲ ਵ੍ਹੀਲ';

  @override
  String get shortcutMoveFocus => 'ਆਈਟਮਾਂ ਵਿਚਕਾਰ ਜਾਓ';

  @override
  String get shortcutActivate => 'ਚੁਣੀ ਹੋਈ ਆਈਟਮ ਖੋਲ੍ਹੋ';

  @override
  String get shortcutGoBack => 'ਪਿੱਛੇ ਜਾਓ';

  @override
  String get shortcutToggleFullscreen => 'ਫੁੱਲਸਕ੍ਰੀਨ ਚਾਲੂ ਜਾਂ ਬੰਦ ਕਰੋ';

  @override
  String get shortcutQuit => 'Moonfin ਬੰਦ ਕਰੋ';

  @override
  String get shortcutPlayPause => 'ਚਲਾਓ ਜਾਂ ਰੋਕੋ';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'ਕੰਟਰੋਲ ਦਿਖਾਓ, ਜਾਂ ਦਿਖਾਈ ਦੇ ਰਹੇ ਹੋਣ ਤਾਂ ਚਲਾਓ/ਰੋਕੋ';

  @override
  String get shortcutSeekBack => 'ਪਿੱਛੇ ਸਕਿੱਪ ਕਰੋ (ਵੱਡੇ ਜੰਪ ਲਈ ਦਬਾ ਕੇ ਰੱਖੋ)';

  @override
  String get shortcutSeekForward => 'ਅੱਗੇ ਸਕਿੱਪ ਕਰੋ (ਵੱਡੇ ਜੰਪ ਲਈ ਦਬਾ ਕੇ ਰੱਖੋ)';

  @override
  String get shortcutVolumeUp => 'ਆਵਾਜ਼ ਵਧਾਓ';

  @override
  String get shortcutVolumeDown => 'ਆਵਾਜ਼ ਘਟਾਓ';

  @override
  String get shortcutMute => 'ਮਿਊਟ ਜਾਂ ਅਨਮਿਊਟ ਕਰੋ';

  @override
  String get shortcutToggleSubtitles => 'ਸਬਟਾਈਟਲ ਚਾਲੂ ਜਾਂ ਬੰਦ ਕਰੋ';

  @override
  String get shortcutSlower => 'ਗਤੀ ਘਟਾਓ';

  @override
  String get shortcutFaster => 'ਗਤੀ ਵਧਾਓ';

  @override
  String get shortcutPlaybackInfo => 'ਪਲੇਬੈਕ ਜਾਣਕਾਰੀ ਦਿਖਾਓ';

  @override
  String get shortcutMpvStats => 'mpv ਅੰਕੜੇ ਚਾਲੂ ਜਾਂ ਬੰਦ ਕਰੋ';

  @override
  String get shortcutRecropBlackBars => 'ਕਾਲੀਆਂ ਪੱਟੀਆਂ ਮੁੜ ਕ੍ਰੌਪ ਕਰੋ';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'ਫੁੱਲਸਕ੍ਰੀਨ ਤੋਂ ਬਾਹਰ ਆਓ, ਜਾਂ ਫੁੱਲਸਕ੍ਰੀਨ ਨਾ ਹੋਣ \'ਤੇ ਪਲੇਬੈਕ ਬੰਦ ਕਰੋ';

  @override
  String get shortcutHideControls => 'ਕੰਟਰੋਲ ਲੁਕਾਓ';

  @override
  String get shortcutStopPlayback => 'ਪਲੇਬੈਕ ਬੰਦ ਕਰੋ';

  @override
  String get shortcutNextItem => 'ਅਗਲੀ ਆਈਟਮ';

  @override
  String get shortcutPreviousItem => 'ਪਿਛਲੀ ਆਈਟਮ';

  @override
  String get shortcutSkipSegment => 'ਦਿਖਾਈ ਦੇਣ \'ਤੇ ਇੰਟਰੋ ਜਾਂ ਕ੍ਰੈਡਿਟਸ ਛੱਡੋ';

  @override
  String get shortcutShowShortcuts => 'ਇਹ ਸੂਚੀ ਦਿਖਾਓ';

  @override
  String get shortcutNextPage => 'ਅਗਲਾ ਪੰਨਾ';

  @override
  String get shortcutPreviousPage => 'ਪਿਛਲਾ ਪੰਨਾ';

  @override
  String get shortcutScrollPage => 'ਪੰਨਾ ਸਕ੍ਰੋਲ ਕਰੋ (ਈ-ਬੁੱਕਸ)';

  @override
  String get shortcutFirstPage => 'ਪਹਿਲਾ ਪੰਨਾ, ਜਾਂ ਚੈਪਟਰ ਦੀ ਸ਼ੁਰੂਆਤ';

  @override
  String get shortcutLastPage => 'ਆਖਰੀ ਪੰਨਾ, ਜਾਂ ਚੈਪਟਰ ਦਾ ਅੰਤ';

  @override
  String get shortcutZoom => 'ਜ਼ੂਮ ਇਨ ਜਾਂ ਆਊਟ ਕਰੋ (ਕਾਮਿਕਸ)';

  @override
  String get shortcutResetZoom => 'ਜ਼ੂਮ ਰੀਸੈਟ ਕਰੋ (ਕਾਮਿਕਸ)';

  @override
  String get playback => 'ਪਲੇਬੈਕ';

  @override
  String get playMethod => 'ਪਲੇ ਵਿਧੀ';

  @override
  String get directPlay => 'ਡਾਇਰੈਕਟ ਪਲੇ';

  @override
  String get directStream => 'ਸਿੱਧੀ ਸਟ੍ਰੀਮ';

  @override
  String get transcoding => 'ਟ੍ਰਾਂਸਕੋਡਿੰਗ';

  @override
  String get transcodeReasons => 'ਟ੍ਰਾਂਸਕੋਡ ਕਾਰਨ';

  @override
  String get player => 'ਪਲੇਅਰ';

  @override
  String get container => 'ਕੰਟੇਨਰ';

  @override
  String get bitrate => 'ਬਿੱਟਰੇਟ';

  @override
  String get video => 'ਵੀਡੀਓ';

  @override
  String get resolution => 'ਮਤਾ';

  @override
  String get hdr => 'ਐਚ.ਡੀ.ਆਰ';

  @override
  String get videoRenderer => 'ਵੀਡੀਓ ਰੈਂਡਰਰ';

  @override
  String get videoRendererDescription =>
      'ਨੇਟਿਵ ਵਿੰਡੋ ਸਭ ਤੋਂ ਨਿਰਵਿਘਨ ਮੋਸ਼ਨ ਦਿੰਦੀ ਹੈ ਅਤੇ HDR ਨੂੰ ਬਿਨਾਂ ਕਿਸੇ ਬਦਲਾਅ ਦੇ ਡਿਸਪਲੇ \'ਤੇ ਭੇਜਦੀ ਹੈ. ਜੇ ਵੀਡੀਓ ਸਹੀ ਤਰ੍ਹਾਂ ਨਾ ਚੱਲੇ ਤਾਂ ਕੋਈ ਹੋਰ ਵਿਕਲਪ ਅਜ਼ਮਾਓ.';

  @override
  String get videoRendererNativeWindow => 'ਨੇਟਿਵ ਵਿੰਡੋ (ਸਿਫਾਰਸ਼ੀ)';

  @override
  String get videoRendererNativeHdrOnly => 'ਸਿਰਫ HDR ਲਈ ਨੇਟਿਵ ਵਿੰਡੋ';

  @override
  String get videoRendererInApp => 'ਐਪ ਦੇ ਅੰਦਰ (ਪੁਰਾਣਾ)';

  @override
  String get track => 'ਟਰੈਕ';

  @override
  String get channels => 'ਚੈਨਲ';

  @override
  String get format => 'ਫਾਰਮੈਟ';

  @override
  String get external => 'ਬਾਹਰੀ';

  @override
  String get embedded => 'ਏਮਬੇਡ ਕੀਤਾ';

  @override
  String castSessionError(String protocol) {
    return '$protocol ਸੈਸ਼ਨ ਗਲਤੀ';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'ਕਿਤਾਬ ਵੇਰਵੇ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB ਰੈਂਡਰਿੰਗ ਇਨ-ਐਪ ਅਜੇ ਇਸ ਪਲੇਟਫਾਰਮ \'ਤੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get bookReadingUnavailableTitle =>
      'Apple TV \'ਤੇ ਕਿਤਾਬਾਂ ਨਹੀਂ ਪੜ੍ਹੀਆਂ ਜਾ ਸਕਦੀਆਂ';

  @override
  String get bookReadingUnavailableMessage =>
      'ਇਸਨੂੰ ਪੜ੍ਹਨ ਲਈ ਫੋਨ, ਟੈਬਲੇਟ ਜਾਂ ਕੰਪਿਊਟਰ \'ਤੇ Moonfin ਵਿੱਚ ਖੋਲ੍ਹੋ. ਆਡੀਓਬੁੱਕਸ ਇੱਥੇ ਅਜੇ ਵੀ ਚੱਲਦੀਆਂ ਹਨ.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'ਇਹ ਫਾਰਮੈਟ (.$extension) ਅਜੇ ਐਪ ਵਿੱਚ ਰੈਂਡਰ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ।';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'ਏਮਬੈਡਡ ਦਸਤਾਵੇਜ਼ ਰੈਂਡਰਿੰਗ ਇਸ ਪਲੇਟਫਾਰਮ \'ਤੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get couldNotOpenExternalViewer => 'ਬਾਹਰੀ ਦਰਸ਼ਕ ਖੋਲ੍ਹਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ।';

  @override
  String failedToOpenInAppReader(String error) {
    return 'ਐਪ ਵਿੱਚ ਰੀਡਰ ਖੋਲ੍ਹਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label \'ਤੇ ਬੁੱਕਮਾਰਕ ਪਹਿਲਾਂ ਹੀ ਸੇਵ ਹੈ।';
  }

  @override
  String bookmarkAdded(String label) {
    return 'ਬੁੱਕਮਾਰਕ ਸ਼ਾਮਲ ਕੀਤਾ: $label';
  }

  @override
  String get noBookmarksYet =>
      'ਅਜੇ ਤੱਕ ਕੋਈ ਬੁੱਕਮਾਰਕ ਨਹੀਂ ਹਨ।\nਆਪਣੀ ਸਥਿਤੀ ਨੂੰ ਸੁਰੱਖਿਅਤ ਕਰਨ ਲਈ ਪੜ੍ਹਦੇ ਸਮੇਂ ਬੁੱਕਮਾਰਕ ਆਈਕਨ \'ਤੇ ਟੈਪ ਕਰੋ।';

  @override
  String get noTableOfContentsAvailable => 'ਸਮੱਗਰੀ ਦੀ ਕੋਈ ਸਾਰਣੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String pageLabel(int number) {
    return 'ਪੰਨਾ $number';
  }

  @override
  String get position => 'ਸਥਿਤੀ';

  @override
  String get bookReader => 'ਬੁੱਕ ਰੀਡਰ';

  @override
  String formatExtension(String extension) {
    return 'ਫਾਰਮੈਟ: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% ਪੜ੍ਹੀ';
  }

  @override
  String get updating => 'ਅੱਪਡੇਟ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get markUnread => 'ਨਾ-ਪੜ੍ਹੇ ਦੀ ਨਿਸ਼ਾਨਦੇਹੀ ਕਰੋ';

  @override
  String get markAsRead => 'ਪੜ੍ਹੇ ਵਜੋਂ ਚਿੰਨ੍ਹਿਤ ਕਰੋ';

  @override
  String get reloadReader => 'ਰੀਡਰ ਰੀਲੋਡ ਕਰੋ';

  @override
  String get noPagesFound => 'ਕੋਈ ਪੰਨੇ ਨਹੀਂ ਮਿਲੇ।';

  @override
  String get failedToDecodePageImage => 'ਪੰਨਾ ਚਿੱਤਰ ਨੂੰ ਡੀਕੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ।';

  @override
  String resetZoom(String zoom) {
    return 'ਜ਼ੂਮ ਰੀਸੈਟ ਕਰੋ (${zoom}x)';
  }

  @override
  String get singlePage => 'ਸਿੰਗਲ ਪੰਨਾ';

  @override
  String get twoPageSpread => 'ਦੋ-ਪੰਨਿਆਂ ਦਾ ਫੈਲਾਅ';

  @override
  String get addBookmark => 'ਬੁੱਕਮਾਰਕ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get bookmarksEllipsis => 'ਬੁੱਕਮਾਰਕਸ...';

  @override
  String get markedAsRead => 'ਪੜ੍ਹੀ ਗਈ ਵਜੋਂ ਨਿਸ਼ਾਨਦੇਹੀ ਕੀਤੀ ਗਈ';

  @override
  String get markedAsUnread => 'ਨਾ-ਪੜ੍ਹੇ ਵਜੋਂ ਚਿੰਨ੍ਹਿਤ ਕੀਤਾ ਗਿਆ';

  @override
  String failedToUpdateReadState(String error) {
    return 'ਪੜ੍ਹਨ ਸਥਿਤੀ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get themeSystem => 'ਥੀਮ: ਸਿਸਟਮ';

  @override
  String get themeLight => 'ਥੀਮ: ਚਾਨਣ';

  @override
  String get themeDark => 'ਥੀਮ: ਹਨੇਰਾ';

  @override
  String get themeSepia => 'ਥੀਮ: ਸੇਪੀਆ';

  @override
  String get invertColorsFixedLayout => 'ਉਲਟਾ ਰੰਗ (ਸਥਿਰ ਖਾਕਾ)';

  @override
  String get invertColorsPdf => 'ਉਲਟਾ ਰੰਗ (PDF)';

  @override
  String get preparingInAppReader => 'ਇਨ-ਐਪ ਰੀਡਰ ਤਿਆਰ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get pdfDataNotAvailable => 'PDF ਡਾਟਾ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get readerFallbackModeActive => 'ਰੀਡਰ ਫਾਲਬੈਕ ਮੋਡ ਕਿਰਿਆਸ਼ੀਲ ਹੈ';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'ਇਹ ਪਲੇਟਫਾਰਮ $extension ਫਾਈਲਾਂ ਲਈ ਏਮਬੈੱਡਡ ਦਸਤਾਵੇਜ਼ ਇੰਜਣ ਹੋਸਟ ਨਹੀਂ ਕਰ ਸਕਦਾ।';
  }

  @override
  String get reloadReaderPlatformHint =>
      'ਇੱਕ ਸਮਰਥਿਤ ਪਲੇਟਫਾਰਮ ਟਾਰਗਿਟ (Android, iOS, macOS) \'ਤੇ ਸਵਿਚ ਕਰਨ ਤੋਂ ਬਾਅਦ ਰੀਲੋਡ ਰੀਡਰ ਦੀ ਵਰਤੋਂ ਕਰੋ।';

  @override
  String get openExternally => 'ਬਾਹਰੋਂ ਖੋਲ੍ਹੋ';

  @override
  String get noEpubChaptersFound => 'ਕੋਈ EPUB ਚੈਪਟਰ ਨਹੀਂ ਮਿਲੇ।';

  @override
  String get readerNotReady => 'ਪਾਠਕ ਤਿਆਰ ਨਹੀਂ।';

  @override
  String get seriesRecordings => 'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗਜ਼';

  @override
  String get now => 'ਹੁਣ';

  @override
  String get sports => 'ਖੇਡਾਂ';

  @override
  String get news => 'ਖ਼ਬਰਾਂ';

  @override
  String get kids => 'ਬੱਚੇ';

  @override
  String get premiere => 'ਪ੍ਰੀਮੀਅਰ';

  @override
  String get guideRepeatBadge => 'ਦੁਹਰਾਓ';

  @override
  String get guideTimeline => 'ਗਾਈਡ ਟਾਈਮਲਾਈਨ';

  @override
  String failedToLoadGuide(String error) {
    return 'ਗਾਈਡ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get noChannelsFound => 'ਕੋਈ ਚੈਨਲ ਨਹੀਂ ਮਿਲੇ';

  @override
  String get noProgramData => 'ਕੋਈ ਪ੍ਰੋਗਰਾਮ ਡੇਟਾ ਨਹੀਂ';

  @override
  String get liveBadge => 'ਲਾਈਵ';

  @override
  String get liveTvJumpToLive => 'ਲਾਈਵ \'ਤੇ ਜਾਓ';

  @override
  String guideNextProgram(String time, String title) {
    return 'ਅਗਲਾ: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutesਮਿੰਟ ਬਾਕੀ';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hoursਘੰਟੇ ਬਾਕੀ';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hoursਘੰਟੇ $minutesਮਿੰਟ ਬਾਕੀ';
  }

  @override
  String get movie => 'ਮੂਵੀ';

  @override
  String get removedFromFavoriteChannels => 'ਮਨਪਸੰਦ ਚੈਨਲਾਂ ਤੋਂ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get addedToFavoriteChannels => 'ਮਨਪਸੰਦ ਚੈਨਲਾਂ ਵਿੱਚ ਸ਼ਾਮਲ ਕੀਤਾ ਗਿਆ';

  @override
  String get failedToUpdateFavoriteChannel =>
      'ਮਨਪਸੰਦ ਚੈਨਲ ਨੂੰ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get unfavoriteChannel => 'ਮਨਪਸੰਦ ਚੈਨਲ';

  @override
  String get favoriteChannel => 'ਮਨਪਸੰਦ ਚੈਨਲ';

  @override
  String get record => 'ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'ਅਗਲੀ ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਨਿਰਧਾਰਤ ਹੈ, ਪਰ ਗਾਈਡ ਵਿੱਚ ਕੋਈ ਆਉਣ ਵਾਲਾ ਐਪੀਸੋਡ ਨਹੀਂ ਹੈ';

  @override
  String get seriesRecordingSkipsShowing =>
      'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਇਸ ਪ੍ਰਸਾਰਣ ਨੂੰ ਛੱਡ ਦੇਵੇਗੀ';

  @override
  String get seriesRecordingEpisodesQuestion => 'ਕਿਹੜੇ ਐਪੀਸੋਡ ਰਿਕਾਰਡ ਕੀਤੇ ਜਾਣ?';

  @override
  String get seriesRecordingAllEpisodes => 'ਸਾਰੇ ਐਪੀਸੋਡ';

  @override
  String get seriesRecordingAllEpisodesDescription => 'ਹਰ ਪ੍ਰਸਾਰਣ, ਦੁਹਰਾਓ ਸਮੇਤ';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'ਪਹਿਲਾਂ ਰਿਕਾਰਡ ਨਾ ਹੋਏ ਐਪੀਸੋਡ';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਪਹਿਲਾਂ ਤੋਂ ਮੌਜੂਦ ਐਪੀਸੋਡ ਛੱਡਦਾ ਹੈ ਅਤੇ ਹਰੇਕ ਐਪੀਸੋਡ ਨੂੰ ਇੱਕ ਵਾਰ ਰਿਕਾਰਡ ਕਰਦਾ ਹੈ';

  @override
  String get seriesRecordingNewEpisodesOnly => 'ਸਿਰਫ ਨਵੇਂ ਐਪੀਸੋਡ';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'ਸਿਰਫ ਪਹਿਲਾ ਪ੍ਰਸਾਰਣ, ਕੋਈ ਦੁਹਰਾਓ ਨਹੀਂ';

  @override
  String get seriesRecordingSettings => 'ਸੀਰੀਜ਼ ਸੈਟਿੰਗਾਂ';

  @override
  String get seriesRecordingUpdated => 'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਅੱਪਡੇਟ ਕੀਤੀ ਗਈ';

  @override
  String get failedToUpdateSeriesRecording =>
      'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਅੱਪਡੇਟ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ';

  @override
  String get recordCurrentEpisode => 'ਇਹ ਐਪੀਸੋਡ ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String get recordCurrentProgram => 'ਇਹ ਪ੍ਰੋਗਰਾਮ ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String get cancelCurrentRecording => 'ਇਹ ਰਿਕਾਰਡਿੰਗ ਰੱਦ ਕਰੋ';

  @override
  String get cancelRecordingAction => 'ਰਿਕਾਰਡਿੰਗ ਰੱਦ ਕਰੋ';

  @override
  String get programSetToRecord => 'ਪ੍ਰੋਗਰਾਮ ਰਿਕਾਰਡ ਕਰਨ ਲਈ ਸੈੱਟ ਕੀਤਾ ਗਿਆ';

  @override
  String get recordingCancelled => 'ਰਿਕਾਰਡਿੰਗ ਰੱਦ ਕੀਤੀ ਗਈ';

  @override
  String get unableToCreateRecording => 'ਰਿਕਾਰਡਿੰਗ ਬਣਾਈ ਨਹੀਂ ਜਾ ਸਕੀ';

  @override
  String get recordSeries => 'ਸੀਰੀਜ਼ ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String get seriesSetToRecord => 'ਸੀਰੀਜ਼ ਦੀ ਰਿਕਾਰਡਿੰਗ ਸੈੱਟ ਕੀਤੀ ਗਈ';

  @override
  String get seriesRecordingCancelled => 'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਰੱਦ ਕੀਤੀ ਗਈ';

  @override
  String get unableToCreateSeriesRecording =>
      'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਨਹੀਂ ਬਣਾਈ ਜਾ ਸਕੀ';

  @override
  String get watch => 'ਦੇਖੋ';

  @override
  String get watchChannelLive => 'ਚੈਨਲ ਲਾਈਵ ਦੇਖੋ';

  @override
  String get liveTvWatchFromStart => 'ਸ਼ੁਰੂ ਤੋਂ ਦੇਖੋ';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'ਇਹ ਪ੍ਰੋਗਰਾਮ ਰਿਕਾਰਡ ਹੋ ਰਿਹਾ ਹੈ, ਇਸ ਲਈ ਤੁਸੀਂ ਇਸ ਨੂੰ ਸ਼ੁਰੂ ਤੋਂ ਦੇਖ ਸਕਦੇ ਹੋ.';

  @override
  String get close => 'ਬੰਦ ਕਰੋ';

  @override
  String failedToPlayChannel(String name) {
    return '$name ਚਲਾਉਣ ਵਿੱਚ ਅਸਫਲ';
  }

  @override
  String get playbackStreamLost => 'ਪਲੇਬੈਕ ਰੁਕ ਗਿਆ ਅਤੇ ਮੁੜ ਚਾਲੂ ਨਹੀਂ ਹੋ ਸਕਿਆ.';

  @override
  String get playbackVideoUnsupported =>
      'ਇਹ ਡਿਵਾਈਸ ਇਸ ਵੀਡੀਓ ਦਾ ਫਾਰਮੈਟ ਨਹੀਂ ਚਲਾ ਸਕਦਾ. ਕੋਈ ਬਾਹਰੀ ਪਲੇਅਰ ਅਜ਼ਮਾਓ.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'ਮੁੜ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ… ($total ਵਿੱਚੋਂ $attempt)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'ਡਿਸਪਲੇ ਨੂੰ $fps fps ਨਾਲ ਮਿਲਾਇਆ ਜਾ ਰਿਹਾ ਹੈ…';
  }

  @override
  String get playerLoadingStream => 'ਸਟ੍ਰੀਮ ਲੋਡ ਹੋ ਰਹੀ ਹੈ...';

  @override
  String get playerStoppingPrevious => 'ਪਿਛਲਾ ਪਲੇਬੈਕ ਬੰਦ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get playerRestoringPosition => 'ਸਥਿਤੀ ਬਹਾਲ ਕੀਤੀ ਜਾ ਰਹੀ ਹੈ...';

  @override
  String get failedToLoadRecordings => 'ਰਿਕਾਰਡਿੰਗ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get scheduledInNext24Hours => 'ਅਗਲੇ 24 ਘੰਟਿਆਂ ਵਿੱਚ ਨਿਯਤ ਕੀਤਾ ਗਿਆ';

  @override
  String get recentRecordings => 'ਹਾਲੀਆ ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String get tvSeries => 'ਟੀਵੀ ਲੜੀ';

  @override
  String get failedToLoadSchedule => 'ਸਮਾਂ-ਸਾਰਣੀ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get noScheduledRecordings => 'ਕੋਈ ਅਨੁਸੂਚਿਤ ਰਿਕਾਰਡਿੰਗ ਨਹੀਂ';

  @override
  String get cancelRecording => 'ਕੀ ਰਿਕਾਰਡਿੰਗ ਰੱਦ ਕਰਨੀ ਹੈ?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" ਦੀ ਨਿਰਧਾਰਿਤ ਰਿਕਾਰਡਿੰਗ ਰੱਦ ਕਰਨੀ ਹੈ?';
  }

  @override
  String get no => 'ਨਹੀਂ';

  @override
  String get yesCancel => 'ਹਾਂ, ਰੱਦ ਕਰੋ';

  @override
  String get failedToCancelRecording => 'ਰਿਕਾਰਡਿੰਗ ਨੂੰ ਰੱਦ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get failedToLoadSeriesRecordings =>
      'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗਾਂ ਨੂੰ ਲੋਡ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get noSeriesRecordings => 'ਕੋਈ ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਨਹੀਂ';

  @override
  String get cancelSeriesRecording => 'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਰੱਦ ਕਰੋ';

  @override
  String get cancelSeriesRecordingQuestion =>
      'ਕੀ ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਨੂੰ ਰੱਦ ਕਰਨਾ ਹੈ?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" ਦੀ ਰਿਕਾਰਡਿੰਗ ਰੋਕਣੀ ਹੈ?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਨੂੰ ਰੱਦ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get searchThisLibrary => 'ਇਸ ਲਾਇਬ੍ਰੇਰੀ ਨੂੰ ਖੋਜੋ...';

  @override
  String get searchEllipsis => 'ਖੋਜ...';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" ਲਈ ਕੋਈ ਨਤੀਜੇ ਨਹੀਂ';
  }

  @override
  String searchFailedError(String error) {
    return 'ਖੋਜ ਅਸਫਲ: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return '$sources ਵਿੱਚ ਅਜੇ ਵੀ ਖੋਜ ਜਾਰੀ ਹੈ';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr ਖਾਤਾ ਕਿਸਮ';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'ਸਥਾਨਕ';

  @override
  String get savedMedia => 'ਸੁਰੱਖਿਅਤ ਕੀਤਾ ਮੀਡੀਆ';

  @override
  String get tvShows => 'ਟੀਵੀ ਸ਼ੋਅ';

  @override
  String get music => 'ਸੰਗੀਤ';

  @override
  String get musicAlbums => 'ਸੰਗੀਤ ਐਲਬਮਾਂ';

  @override
  String get noMediaInFilter => 'ਇਸ ਫਿਲਟਰ ਵਿੱਚ ਕੋਈ ਮੀਡੀਆ ਨਹੀਂ ਹੈ';

  @override
  String get noDownloadedMediaYet => 'ਹਾਲੇ ਤੱਕ ਕੋਈ ਡਾਊਨਲੋਡ ਕੀਤਾ ਮੀਡੀਆ ਨਹੀਂ ਹੈ';

  @override
  String get browseLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get deleteDownload => 'ਡਾਊਨਲੋਡ ਮਿਟਾਓ';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" ਅਤੇ ਇਸ ਦੀਆਂ ਫਾਈਲਾਂ ਹਟਾਉਣੀਆਂ ਹਨ?';
  }

  @override
  String tracksCount(int count) {
    return '$count ਟਰੈਕ';
  }

  @override
  String get album => 'ਐਲਬਮ';

  @override
  String get playAlbum => 'ਐਲਬਮ ਚਲਾਓ';

  @override
  String failedToLoadAlbum(String error) {
    return 'ਐਲਬਮ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name ਲਈ ਕੋਈ ਡਾਊਨਲੋਡ ਕੀਤੇ ਟਰੈਕ ਨਹੀਂ ਮਿਲੇ।';
  }

  @override
  String get season => 'ਸੀਜ਼ਨ';

  @override
  String get errorLoadingEpisodes => 'ਐਪੀਸੋਡ ਲੋਡ ਕਰਨ ਵਿੱਚ ਤਰੁੱਟੀ';

  @override
  String get noDownloadedEpisodes => 'ਕੋਈ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ ਨਹੀਂ ਹਨ';

  @override
  String get deleteEpisode => 'ਐਪੀਸੋਡ ਮਿਟਾਓ';

  @override
  String removeName(String name) {
    return '\"$name\" ਹਟਾਉਣਾ ਹੈ?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes ਮਿੰਟ';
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
    return 'ਐਪੀਸੋਡ $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'ਐਪੀਸੋਡ $first-$last';
  }

  @override
  String get seriesNotFound => 'ਲੜੀ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get errorLoadingSeries => 'ਲੜੀ ਲੋਡ ਕਰਨ ਵਿੱਚ ਤਰੁੱਟੀ';

  @override
  String get downloadedEpisodes => 'ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ';

  @override
  String seasonNumber(int number) {
    return 'ਸੀਜ਼ਨ $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'ਵਿਸ਼ੇਸ਼';

  @override
  String get deleteSeason => 'ਸੀਜ਼ਨ ਮਿਟਾਓ';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season ਵਿੱਚ ਸਾਰੇ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ ਮਿਟਾਉਣੇ ਹਨ?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਐਪੀਸੋਡ',
      one: '1 ਐਪੀਸੋਡ',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'ਸਟੋਰੇਜ਼ ਪ੍ਰਬੰਧਨ';

  @override
  String get storageBreakdown => 'ਸਟੋਰੇਜ ਬਰੇਕਡਾਊਨ';

  @override
  String get downloadedItems => 'ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਆਈਟਮਾਂ';

  @override
  String get activeDownloads => 'ਕਿਰਿਆਸ਼ੀਲ ਡਾਊਨਲੋਡ';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਈਟਮਾਂ',
      one: '1 ਆਈਟਮ',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$limit ਵਿੱਚੋਂ $used';
  }

  @override
  String get savedMediaSelectItems => 'ਆਈਟਮਾਂ ਚੁਣੋ';

  @override
  String get savedMediaNoDownloads => 'ਅਜੇ ਕੁਝ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਹੈ';

  @override
  String get savedMediaNoDownloadsDetail =>
      'ਤੁਹਾਡੇ ਵੱਲੋਂ ਸ਼ੁਰੂ ਕੀਤੇ ਡਾਊਨਲੋਡ ਇੱਥੇ ਦਿਖਾਈ ਦਿੰਦੇ ਹਨ ਅਤੇ ਬਿਨਾਂ ਕਨੈਕਸ਼ਨ ਦੇ ਚੱਲਦੇ ਹਨ.';

  @override
  String get savedMediaNoActiveDownloads =>
      'ਇਸ ਵੇਲੇ ਕੁਝ ਵੀ ਡਾਊਨਲੋਡ ਨਹੀਂ ਹੋ ਰਿਹਾ';

  @override
  String get savedMediaNoResults => 'ਉਸ ਖੋਜ ਨਾਲ ਕੋਈ ਡਾਊਨਲੋਡ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String get savedMediaPlayFromStart => 'ਸ਼ੁਰੂ ਤੋਂ ਚਲਾਓ';

  @override
  String get savedMediaGoToDetails => 'ਵੇਰਵੇ ਦੇਖੋ';

  @override
  String get savedMediaDeleteDownload => 'ਡਾਊਨਲੋਡ ਮਿਟਾਓ';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season ਮਿਟਾਓ';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਐਪੀਸੋਡ ਮਿਟਾਓ',
      one: '1 ਐਪੀਸੋਡ ਮਿਟਾਓ',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'ਸ਼ੋਅ ਖੋਲ੍ਹੋ';

  @override
  String get savedMediaPlayNextUnwatched => 'ਅਗਲਾ ਅਣਦੇਖਿਆ ਚਲਾਓ';

  @override
  String get savedMediaRead => 'ਪੜ੍ਹੋ';

  @override
  String get savedMediaCancelDownload => 'ਡਾਊਨਲੋਡ ਰੱਦ ਕਰੋ';

  @override
  String get sortBySize => 'ਆਕਾਰ';

  @override
  String get sortByName => 'ਨਾਮ';

  @override
  String get sortByDateAdded => 'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ';

  @override
  String get storageLimit => 'ਸਟੋਰੇਜ ਸੀਮਾ';

  @override
  String get noLimit => 'ਕੋਈ ਸੀਮਾ ਨਹੀਂ';

  @override
  String get deleteAllDownloads => 'ਸਾਰੇ ਡਾਊਨਲੋਡ ਮਿਟਾਓ';

  @override
  String get deleteAllDownloadsWarning =>
      'ਇਹ ਸਾਰੀਆਂ ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਮੀਡੀਆ ਫ਼ਾਈਲਾਂ ਨੂੰ ਹਟਾ ਦੇਵੇਗਾ ਅਤੇ ਇਸਨੂੰ ਅਣਕੀਤਾ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ।';

  @override
  String get deleteAll => 'ਸਭ ਮਿਟਾਓ';

  @override
  String get deleteSelected => 'ਚੁਣਿਆ ਮਿਟਾਓ';

  @override
  String deleteSelectedCount(int count) {
    return '$count ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਆਈਟਮਾਂ ਮਿਟਾਉਣੀਆਂ ਹਨ?';
  }

  @override
  String get musicAndAudiobooks => 'ਸੰਗੀਤ ਅਤੇ ਆਡੀਓਬੁੱਕਸ';

  @override
  String get images => 'ਚਿੱਤਰ';

  @override
  String get database => 'ਡਾਟਾਬੇਸ';

  @override
  String ofStorageLimit(String limit) {
    return '$limit ਸੀਮਾ ਵਿੱਚੋਂ';
  }

  @override
  String get settings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get settingsSearchHint => 'ਸੈਟਿੰਗਾਂ ਖੋਜੋ';

  @override
  String get authentication => 'ਪ੍ਰਮਾਣਿਕਤਾ';

  @override
  String get autoLoginServerManagement => 'ਆਟੋ ਲੌਗਇਨ, ਸਰਵਰ ਪ੍ਰਬੰਧਨ';

  @override
  String get pinCode => 'ਪਿੰਨ ਕੋਡ';

  @override
  String get setUpPinCodeProtection => 'ਪਿੰਨ ਕੋਡ ਸੁਰੱਖਿਆ ਸੈਟ ਅਪ ਕਰੋ';

  @override
  String get parentalControls => 'ਮਾਪਿਆਂ ਦੇ ਨਿਯੰਤਰਣ';

  @override
  String get contentRatingRestrictions => 'ਸਮੱਗਰੀ ਰੇਟਿੰਗ ਪਾਬੰਦੀਆਂ';

  @override
  String get bitRateResolutionBehavior => 'ਬਿੱਟਰੇਟ, ਰੈਜ਼ੋਲਿਊਸ਼ਨ, ਵਿਹਾਰ';

  @override
  String get languageSizeAppearance => 'ਭਾਸ਼ਾ, ਆਕਾਰ, ਦਿੱਖ';

  @override
  String get qualityStorage => 'ਗੁਣਵੱਤਾ, ਸਟੋਰੇਜ਼';

  @override
  String get mediaRequestIntegration => 'ਮੀਡੀਆ ਬੇਨਤੀ ਏਕੀਕਰਣ';

  @override
  String get switchServer => 'ਸਰਵਰ ਬਦਲੋ';

  @override
  String get signOut => 'ਸਾਇਨ ਆਉਟ';

  @override
  String get versionLicenses => 'ਸੰਸਕਰਣ, ਲਾਇਸੰਸ';

  @override
  String get account => 'ਖਾਤਾ';

  @override
  String get signInAndSecurity => 'ਸਾਈਨ-ਇਨ ਅਤੇ ਸੁਰੱਖਿਆ';

  @override
  String get administration => 'ਪ੍ਰਸ਼ਾਸਨ';

  @override
  String get serverSettingsUsersLibraries =>
      'ਸਰਵਰ ਸੈਟਿੰਗਾਂ, ਉਪਭੋਗਤਾ, ਲਾਇਬ੍ਰੇਰੀਆਂ';

  @override
  String get customization => 'ਕਸਟਮਾਈਜ਼ੇਸ਼ਨ';

  @override
  String get themeAndLayout => 'ਥੀਮ ਅਤੇ ਖਾਕਾ';

  @override
  String get videoAndSubtitles => 'ਵੀਡੀਓ ਅਤੇ ਉਪਸਿਰਲੇਖ';

  @override
  String get pluginAndRequests => 'ਪਲੱਗਇਨ ਅਤੇ ਬੇਨਤੀਆਂ';

  @override
  String get customizeAccountPlaybackInterface =>
      'ਖਾਤਾ, ਪਲੇਬੈਕ, ਅਤੇ ਇੰਟਰਫੇਸ ਵਿਵਹਾਰ ਨੂੰ ਅਨੁਕੂਲਿਤ ਕਰੋ';

  @override
  String optionsCount(int count) {
    return '$count ਵਿਕਲਪ';
  }

  @override
  String get themeAndAppearance => 'ਥੀਮ ਅਤੇ ਦਿੱਖ';

  @override
  String get focusBorderColor => 'ਫੋਕਸ ਬਾਰਡਰ ਰੰਗ';

  @override
  String get focusColorThemeDefault => 'ਥੀਮ ਡਿਫਾਲਟ';

  @override
  String get watchedIndicators => 'ਸੂਚਕਾਂ ਨੂੰ ਦੇਖਿਆ';

  @override
  String get showPosterLabels => 'ਪੋਸਟਰ ਲੇਬਲ';

  @override
  String get showPosterLabelsSubtitle =>
      'ਪੋਸਟਰਾਂ \'ਤੇ ਲੇਬਲ ਦਿਖਾਓ, ਜਿਵੇਂ ਕਿ 4K ਜਾਂ HDR.';

  @override
  String get always => 'ਹਮੇਸ਼ਾ';

  @override
  String get mixedRowsOnly => 'ਸਿਰਫ ਮਿਲੀਆਂ-ਜੁਲੀਆਂ ਕਤਾਰਾਂ';

  @override
  String get hideUnwatched => 'ਅਣਦੇਖਿਆ ਲੁਕਾਓ';

  @override
  String get episodesOnly => 'ਸਿਰਫ਼ ਐਪੀਸੋਡ';

  @override
  String get never => 'ਕਦੇ ਨਹੀਂ';

  @override
  String get focusExpansionAnimation => 'ਫੋਕਸ ਐਕਸਪੈਂਸ਼ਨ ਐਨੀਮੇਸ਼ਨ';

  @override
  String get desktopUiScale => 'ਡੈਸਕਟਾਪ UI ਸਕੇਲ';

  @override
  String get scaleFocusedCards => 'ਸਕੇਲ ਫੋਕਸ ਜਾਂ ਹੋਵਰਡ ਕਾਰਡ ਅਤੇ ਟਾਈਲਾਂ';

  @override
  String get seriesThumbnails => 'ਲੜੀ ਥੰਬਨੇਲ';

  @override
  String get seriesThumbnailsDescription =>
      'ਸਿਰਫ਼ ਐਪੀਸੋਡ: ਲੜੀਵਾਰ ਕਲਾਕਾਰੀ ਦੀ ਵਰਤੋਂ ਕਰੋ ਜੋ ਹਰੇਕ ਕਤਾਰ ਚਿੱਤਰ ਦੀ ਕਿਸਮ ਨਾਲ ਮੇਲ ਖਾਂਦੀ ਹੈ';

  @override
  String get homeRowInfoOverlay => 'ਹੋਮ ਰੋਅ ਜਾਣਕਾਰੀ ਓਵਰਲੇ';

  @override
  String get showTitleMetadataOnHomeRows =>
      'ਘਰ ਦੀਆਂ ਕਤਾਰਾਂ ਨੂੰ ਬ੍ਰਾਊਜ਼ ਕਰਨ ਵੇਲੇ ਸਿਰਲੇਖ ਅਤੇ ਮੈਟਾਡੇਟਾ ਦਿਖਾਓ';

  @override
  String get clockDisplay => 'ਘੜੀ ਡਿਸਪਲੇ';

  @override
  String get inMenus => 'ਮੇਨੂ ਵਿੱਚ';

  @override
  String get inVideo => 'ਵੀਡੀਓ ਵਿੱਚ';

  @override
  String get seasonalEffects => 'ਮੌਸਮੀ ਪ੍ਰਭਾਵ';

  @override
  String get seasonalEffectsDescription => 'ਵਿਜ਼ੂਅਲ ਪ੍ਰਭਾਵ ਅਤੇ ਮੌਸਮੀ ਸਜਾਵਟ';

  @override
  String get loadingAnimation => 'ਲੋਡਿੰਗ ਐਨੀਮੇਸ਼ਨ';

  @override
  String get loadingAnimationDescription =>
      'ਪੂਰੇ Moonfin ਵਿੱਚ ਵਰਤੀਆਂ ਜਾਣ ਵਾਲੀਆਂ ਲੋਡਿੰਗ ਐਨੀਮੇਸ਼ਨਾਂ ਨੂੰ ਆਪਣੇ ਅਨੁਸਾਰ ਬਦਲੋ';

  @override
  String get loadingAnimationConfiguration => 'ਲੋਡਿੰਗ ਐਨੀਮੇਸ਼ਨ ਕੌਨਫਿਗਰੇਸ਼ਨ';

  @override
  String get loadingAnimationImage => 'ਤਸਵੀਰ';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin ਲੋਗੋ';

  @override
  String get loadingAnimationImageSpinner => 'ਸਪਿਨਰ';

  @override
  String get loadingAnimationImageRunner => 'ਦੌੜਾਕ';

  @override
  String get loadingAnimationImageMoonPhases => 'ਚੰਦਰਮਾ ਦੀਆਂ ਕਲਾਵਾਂ';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin ਫੇਜ਼';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin ਫੇਜ਼';

  @override
  String get loadingAnimationSize => 'ਐਨੀਮੇਸ਼ਨ ਆਕਾਰ';

  @override
  String get loadingAnimationSizeThumbnail => 'ਥੰਬਨੇਲ';

  @override
  String get loadingAnimationSizeSmall => 'ਛੋਟਾ';

  @override
  String get loadingAnimationSizeMedium => 'ਦਰਮਿਆਨਾ';

  @override
  String get loadingAnimationSizeLarge => 'ਵੱਡਾ';

  @override
  String get loadingAnimationPosition => 'ਐਨੀਮੇਸ਼ਨ ਸਥਿਤੀ';

  @override
  String get loadingAnimationPositionTopLeft => 'ਉੱਪਰ-ਖੱਬੇ';

  @override
  String get loadingAnimationPositionTopCenter => 'ਉੱਪਰ-ਵਿਚਕਾਰ';

  @override
  String get loadingAnimationPositionTopRight => 'ਉੱਪਰ-ਸੱਜੇ';

  @override
  String get loadingAnimationPositionMiddleLeft => 'ਵਿਚਕਾਰ-ਖੱਬੇ';

  @override
  String get loadingAnimationPositionMiddle => 'ਵਿਚਕਾਰ';

  @override
  String get loadingAnimationPositionMiddleRight => 'ਵਿਚਕਾਰ-ਸੱਜੇ';

  @override
  String get loadingAnimationPositionBottomLeft => 'ਹੇਠਾਂ-ਖੱਬੇ';

  @override
  String get loadingAnimationPositionBottomCenter => 'ਹੇਠਾਂ-ਵਿਚਕਾਰ';

  @override
  String get loadingAnimationPositionBottomRight => 'ਹੇਠਾਂ-ਸੱਜੇ';

  @override
  String get loadingAnimationPositionBouncing => 'ਉਛਲਦਾ';

  @override
  String get loadingAnimationSpeed => 'ਐਨੀਮੇਸ਼ਨ ਗਤੀ';

  @override
  String get loadingAnimationSpeedSlow => 'ਹੌਲੀ';

  @override
  String get loadingAnimationSpeedModerate => 'ਮੱਧਮ';

  @override
  String get loadingAnimationSpeedFast => 'ਤੇਜ਼';

  @override
  String get loadingAnimationSpeedUltra => 'ਅਲਟਰਾ';

  @override
  String get showLoadingAnimationText => 'ਟੈਕਸਟ ਦਿਖਾਓ';

  @override
  String get loadingAnimationPreview => 'ਪ੍ਰੀਵਿਊ';

  @override
  String get snow => 'ਬਰਫ਼';

  @override
  String get fireworks => 'ਆਤਿਸ਼ਬਾਜ਼ੀ';

  @override
  String get confetti => 'ਕੰਫੇਟੀ';

  @override
  String get fallingLeaves => 'ਡਿੱਗਦੇ ਪੱਤੇ';

  @override
  String get seasonalChristmas => 'ਕ੍ਰਿਸਮਸ';

  @override
  String get seasonalPetals => 'ਬਸੰਤ ਦੀਆਂ ਪੰਖੜੀਆਂ';

  @override
  String get seasonalFireflies => 'ਜੁਗਨੂੰ';

  @override
  String get seasonalHalloween => 'ਹੈਲੋਵੀਨ';

  @override
  String get seasonalDensity => 'ਘਣਤਾ';

  @override
  String get seasonalDensityLight => 'ਹਲਕਾ';

  @override
  String get seasonalDensityNormal => 'ਸਧਾਰਣ';

  @override
  String get seasonalDensityHeavy => 'ਸੰਘਣਾ';

  @override
  String get seasonalFollower => 'ਫੋਕਸ ਫਾਲੋਅਰ';

  @override
  String get seasonalFollowerDescription =>
      'ਇੱਕ ਤਿਉਹਾਰੀ ਚਿੰਨ੍ਹ, ਜਿਵੇਂ ਹੈਲੋਵੀਨ ਦਾ ਪਲੈਂਸ਼ੈੱਟ, ਹੋਮ \'ਤੇ ਤੁਹਾਡੀ ਚੁਣੀ ਆਈਟਮ ਦੇ ਨਾਲ-ਨਾਲ ਚੱਲਦਾ ਹੈ';

  @override
  String get seasonalFollowerPointerDescription =>
      'ਤਿਉਹਾਰੀ ਆਈਕਨ, ਜਿਵੇਂ ਹੈਲੋਵੀਨ ਦਾ ਪਲੈਂਸ਼ੇਟ, ਹੋਮ \'ਤੇ ਮਾਊਸ ਪੁਆਇੰਟਰ ਦੀ ਥਾਂ ਲੈਂਦਾ ਹੈ';

  @override
  String get seasonalRow => 'ਮੌਸਮੀ ਕਤਾਰ';

  @override
  String get seasonalRowDescription =>
      'ਆਪਣੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚੋਂ ਛੁੱਟੀਆਂ ਦੀਆਂ ਫਿਲਮਾਂ ਦੀ ਕਤਾਰ ਦਿਖਾਓ, ਉਪਲਬਧ ਹੋਣ \'ਤੇ Seerr ਦੇ ਸੁਝਾਵਾਂ ਸਮੇਤ.';

  @override
  String get seasonalRowSubtitle => 'ਮੌਸਮੀ';

  @override
  String get seasonalRowCountry => 'ਦੇਸ਼';

  @override
  String get seasonalRowCountryAuto => 'ਆਟੋਮੈਟਿਕ';

  @override
  String get countryUnitedStates => 'ਸੰਯੁਕਤ ਰਾਜ';

  @override
  String get countryCanada => 'ਕੈਨੇਡਾ';

  @override
  String get seasonalRowCountryOther => 'ਹੋਰ';

  @override
  String get seasonalRowHolidays => 'ਤਿਉਹਾਰ';

  @override
  String get seasonalRowHolidaysHint =>
      'ਕਿਸੇ ਛੁੱਟੀ ਦੀ ਕਤਾਰ ਲੁਕਾਉਣ ਲਈ ਉਸ ਤੋਂ ਟਿੱਕ ਹਟਾਓ.';

  @override
  String get seasonalRowAllYear => 'ਸਾਰਾ ਸਾਲ ਦਿਖਾਓ';

  @override
  String get seasonalRowAllYearDescription =>
      'ਛੁੱਟੀ ਦੀਆਂ ਤਾਰੀਖਾਂ ਤੋਂ ਬਾਹਰ ਵੀ ਇੱਕ ਛੁੱਟੀ ਵਾਲੀ ਕਤਾਰ ਦਿਖਾਓ, ਹਰ ਰੋਜ਼ ਇੱਕ ਵੱਖਰੀ ਚੁਣੀ ਹੋਈ ਛੁੱਟੀ.';

  @override
  String get holidayNewYear => 'ਨਵਾਂ ਸਾਲ';

  @override
  String get holidayValentines => 'ਵੈਲੇਨਟਾਈਨ ਡੇਅ';

  @override
  String get holidayEaster => 'ਈਸਟਰ';

  @override
  String get holidayPride => 'ਪ੍ਰਾਈਡ';

  @override
  String get holidayHalloween => 'ਹੈਲੋਵੀਨ';

  @override
  String get holidayThanksgiving => 'ਥੈਂਕਸਗਿਵਿੰਗ';

  @override
  String get holidayChristmas => 'ਕ੍ਰਿਸਮਸ ਫਿਲਮਾਂ';

  @override
  String get holidayLunarNewYear => 'ਚੰਦਰ ਨਵਾਂ ਸਾਲ';

  @override
  String get holidayDiwali => 'ਦੀਵਾਲੀ';

  @override
  String get themeMusic => 'ਥੀਮ ਸੰਗੀਤ';

  @override
  String get playThemeMusicOnDetailPages =>
      'ਵੇਰਵੇ ਵਾਲੇ ਪੰਨਿਆਂ \'ਤੇ ਥੀਮ ਸੰਗੀਤ ਚਲਾਓ';

  @override
  String get themeMusicVolume => 'ਥੀਮ ਸੰਗੀਤ ਵਾਲੀਅਮ';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'ਘਰੇਲੂ ਕਤਾਰਾਂ \'ਤੇ ਥੀਮ ਸੰਗੀਤ';

  @override
  String get playWhenBrowsingHomeScreen => 'ਹੋਮ ਸਕ੍ਰੀਨ ਬ੍ਰਾਊਜ਼ ਕਰਨ ਵੇਲੇ ਚਲਾਓ';

  @override
  String get loopThemeMusic => 'ਥੀਮ ਸੰਗੀਤ ਲੂਪ ਕਰੋ';

  @override
  String get loopThemeMusicSubtitle => 'ਟਰੈਕ ਨੂੰ ਇੱਕ ਵਾਰ ਚਲਾਉਣ ਦੀ ਬਜਾਏ ਦੁਹਰਾਓ';

  @override
  String get detailsBackgroundBlur => 'ਵੇਰਵੇ ਬੈਕਗ੍ਰਾਊਂਡ ਬਲਰ';

  @override
  String get detailsBackgroundOpacity => 'ਪਿਛੋਕੜ ਅਪਾਰਦਰਸ਼ਤਾ';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'ਬ੍ਰਾਊਜ਼ਿੰਗ ਬੈਕਗ੍ਰਾਊਂਡ ਬਲਰ';

  @override
  String get maxStreamingBitrate => 'ਅਧਿਕਤਮ ਸਟ੍ਰੀਮਿੰਗ ਬਿੱਟਰੇਟ';

  @override
  String get maxResolution => 'ਅਧਿਕਤਮ ਰੈਜ਼ੋਲਿਊਸ਼ਨ';

  @override
  String get playerZoomMode => 'ਪਲੇਅਰ ਜ਼ੂਮ ਮੋਡ';

  @override
  String get settingsScrollWheelAction => 'ਮਾਊਸ ਸਕ੍ਰੋਲ ਵ੍ਹੀਲ';

  @override
  String get settingsScrollWheelActionDescription =>
      'ਪਲੇਬੈਕ ਦੌਰਾਨ ਵੀਡੀਓ ਉੱਤੇ ਮਾਊਸ ਵ੍ਹੀਲ ਸਕ੍ਰੋਲ ਕਰਨ ਨਾਲ ਕੀ ਹੋਵੇ ਚੁਣੋ।';

  @override
  String get scrollWheelActionOff => 'ਬੰਦ';

  @override
  String get scrollWheelActionSeek => 'ਸੀਕ (ਅੱਗੇ / ਪਿੱਛੇ)';

  @override
  String get scrollWheelActionVolume => 'ਵਾਲੀਅਮ';

  @override
  String get playerTooltipVolume => 'ਵਾਲੀਅਮ';

  @override
  String get fit => 'ਫਿੱਟ';

  @override
  String get autoCrop => 'ਆਟੋ ਕ੍ਰੌਪ';

  @override
  String get cropBlackBars => 'ਕਾਲੀਆਂ ਪੱਟੀਆਂ ਕ੍ਰੌਪ ਕਰੋ';

  @override
  String get settingsCropBlackBarsDescription =>
      'ਪਲੇਬੈਕ ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਐਨਕੋਡ ਕੀਤੀਆਂ ਲੈਟਰਬੌਕਸ ਪੱਟੀਆਂ ਦਾ ਪਤਾ ਲਗਾ ਕੇ ਉਨ੍ਹਾਂ ਨੂੰ ਕ੍ਰੌਪ ਕਰੋ ਅਤੇ ਫਿਰ ਸਕ੍ਰੀਨ ਭਰੋ. ਪਲੇਅਰ ਦੇ ਜ਼ੂਮ ਬਟਨ ਤੋਂ ਮੁੜ ਕ੍ਰੌਪ ਕਰੋ.';

  @override
  String get cropBlackBarsRecropInterval => 'ਮੁੜ ਕ੍ਰੌਪ ਅੰਤਰਾਲ';

  @override
  String get cropBlackBarsOnce => 'ਸ਼ੁਰੂ ਵਿੱਚ ਇੱਕ ਵਾਰ';

  @override
  String get cropBlackBarsEverySecond => 'ਹਰ ਸਕਿੰਟ';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'ਪਲੇਬੈਕ ਦੌਰਾਨ ਐਸਪੈਕਟ ਰੇਸ਼ੋ ਵਿੱਚ ਹੋਣ ਵਾਲੇ ਬਦਲਾਵਾਂ ਦੇ ਨਾਲ ਬਦਲਦਾ ਹੈ.';

  @override
  String get playerRecroppingBlackBars =>
      'ਕਾਲੀਆਂ ਪੱਟੀਆਂ ਮੁੜ ਕ੍ਰੌਪ ਕੀਤੀਆਂ ਜਾ ਰਹੀਆਂ ਹਨ';

  @override
  String get playerBlackBarsCropped => 'ਕਾਲੀਆਂ ਪੱਟੀਆਂ ਕ੍ਰੌਪ ਕੀਤੀਆਂ ਗਈਆਂ';

  @override
  String get playerNoBlackBarsFound => 'ਕੋਈ ਕਾਲੀਆਂ ਪੱਟੀਆਂ ਨਹੀਂ ਮਿਲੀਆਂ';

  @override
  String get playerBlackBarsNotDetected =>
      'ਕਾਲੀਆਂ ਪੱਟੀਆਂ ਦਾ ਪਤਾ ਨਹੀਂ ਲੱਗ ਸਕਿਆ. ਕਿਸੇ ਚਮਕਦਾਰ ਦ੍ਰਿਸ਼ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get stretch => 'ਖਿੱਚੋ';

  @override
  String get refreshRateSwitching => 'ਰਿਫ੍ਰੈਸ਼ ਰੇਟ ਸਵਿਚ ਕਰਨਾ';

  @override
  String get disabled => 'ਅਸਮਰੱਥ';

  @override
  String get manual => 'ਮੈਨੂਅਲ';

  @override
  String get autoDetect => 'ਆਟੋ ਪਛਾਣ';

  @override
  String get scaleOnTv => 'ਟੀਵੀ \'ਤੇ ਸਕੇਲ';

  @override
  String get scaleOnDevice => 'ਡਿਵਾਈਸ \'ਤੇ ਸਕੇਲ';

  @override
  String get trickPlay => 'ਟ੍ਰਿਕ ਪਲੇ';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'ਮੰਗਣ ਵੇਲੇ ਝਲਕ ਦੇ ਥੰਬਨੇਲ ਦਿਖਾਓ';

  @override
  String get trickplayDisplayStyleSingle => 'ਸਿੰਗਲ ਥੰਬਨੇਲ';

  @override
  String get trickplayDisplayStyleStrip => 'ਫਿਲਮਸਟ੍ਰਿਪ';

  @override
  String get trickplayModeFull => 'ਪੂਰੀ ਸਕ੍ਰੀਨ';

  @override
  String get trickplaySettingsPreviewHint =>
      'ਸਕ੍ਰਬਿੰਗ ਦਾ ਪ੍ਰੀਵਿਊ ਦੇਖਣ ਲਈ ਸਲਾਈਡਰ ਖਿੱਚੋ';

  @override
  String get trickplayPreviewScale => 'ਪ੍ਰੀਵਿਊ ਆਕਾਰ';

  @override
  String get trickplayVerticalOffset => 'ਸੀਕਬਾਰ ਤੋਂ ਦੂਰੀ';

  @override
  String get trickplayFollowScrubPosition => 'ਸਕ੍ਰਬ ਸਥਿਤੀ ਦੇ ਨਾਲ ਚੱਲੋ';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'ਸਕ੍ਰਬ ਕਰਨ \'ਤੇ ਪ੍ਰੀਵਿਊ ਵਿਚਕਾਰ ਰਹਿਣ ਦੀ ਬਜਾਏ ਸੀਕਬਾਰ ਦੇ ਨਾਲ-ਨਾਲ ਖਿਸਕਦਾ ਹੈ';

  @override
  String get trickplayPauseWhileScrubbing => 'ਅੱਗੇ-ਪਿੱਛੇ ਕਰਨ ਵੇਲੇ ਰੋਕੋ';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'ਅੱਗੇ-ਪਿੱਛੇ ਕਰਨ ਵੇਲੇ ਪਲੇਬੈਕ ਰੁਕ ਜਾਂਦਾ ਹੈ ਅਤੇ ਚਲਾਓ ਬਟਨ ਦਬਾਉਣ \'ਤੇ ਜਾਰੀ ਰਹਿੰਦਾ ਹੈ. ਲਗਾਤਾਰ ਚਲਾਉਂਦੇ ਰਹਿਣ ਅਤੇ ਸਿੱਧਾ ਨਵੀਂ ਥਾਂ \'ਤੇ ਜਾਣ ਲਈ ਇਸ ਨੂੰ ਬੰਦ ਕਰੋ';

  @override
  String get showDescriptionOnPause => 'ਵਿਰਾਮ \'ਤੇ ਵਰਣਨ ਦਿਖਾਓ';

  @override
  String get dimVideoShowOverview =>
      'ਵਿਡਿਓ ਨੂੰ ਮੱਧਮ ਕਰੋ ਅਤੇ ਵਿਰਾਮ ਦੇ ਦੌਰਾਨ ਓਵਰਵਿਊ ਟੈਕਸਟ ਦਿਖਾਓ';

  @override
  String get showChapterMarkers => 'ਚੈਪਟਰ ਨਿਸ਼ਾਨ';

  @override
  String get showChapterMarkersDescription =>
      'ਸੀਕ ਬਾਰ \'ਤੇ ਹਰੇਕ ਚੈਪਟਰ ਦੀ ਸ਼ੁਰੂਆਤ ਦਾ ਨਿਸ਼ਾਨ ਲਗਾਓ';

  @override
  String get osdLockButton => 'OSD ਲਾਕ ਬਟਨ';

  @override
  String get osdLockButtonDescription =>
      'ਇੱਕ ਲੌਕ ਬਟਨ ਦਿਖਾਓ ਜੋ ਲੰਬੇ ਸਮੇਂ ਤੱਕ ਦਬਾਏ ਜਾਣ ਤੱਕ ਟੱਚ ਇਨਪੁਟ ਨੂੰ ਰੋਕਦਾ ਹੈ';

  @override
  String get playerSwipeGestures => 'ਆਵਾਜ਼ ਅਤੇ ਚਮਕ ਸਵਾਈਪ';

  @override
  String get playerSwipeGesturesDescription =>
      'ਖੱਬੇ ਪਾਸੇ ਚਮਕ ਅਤੇ ਸੱਜੇ ਪਾਸੇ ਆਵਾਜ਼ ਬਦਲਣ ਲਈ ਪਲੇਅਰ \'ਤੇ ਉੱਪਰ ਜਾਂ ਹੇਠਾਂ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get playerSwipeSeek => 'ਸੀਕ ਕਰਨ ਲਈ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get playerSwipeSeekDescription =>
      'ਕੰਟਰੋਲ ਲੁਕੇ ਹੋਣ ਦੌਰਾਨ ਪਿੱਛੇ ਜਾਂ ਅੱਗੇ ਜਾਣ ਲਈ ਪਲੇਅਰ \'ਤੇ ਖੱਬੇ ਜਾਂ ਸੱਜੇ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get invertGestureIndicators => 'ਜੈਸਚਰ ਸੂਚਕ ਉਲਟਾਓ';

  @override
  String get invertGestureIndicatorsDescription =>
      'ਚਮਕ ਅਤੇ ਆਵਾਜ਼ ਦੇ ਵਿਜ਼ੂਅਲ ਸੂਚਕ ਸਵਾਈਪ ਵਾਲੇ ਪਾਸੇ ਜਾਂ ਸਕ੍ਰੀਨ ਦੇ ਉਲਟ ਪਾਸੇ ਦਿਖਾਓ';

  @override
  String get gestureIndicatorSame => 'ਉਹੀ ਪਾਸਾ';

  @override
  String get gestureIndicatorInverted => 'ਉਲਟ ਪਾਸਾ';

  @override
  String get osdButtons => 'ਪਲੇਅਰ ਬਟਨ';

  @override
  String get osdButtonsDescription => 'ਚੁਣੋ ਕਿ ਪਲੇਅਰ \'ਤੇ ਕਿਹੜੇ ਬਟਨ ਦਿਖਾਈ ਦੇਣ';

  @override
  String get osdButtonsSectionDescription =>
      'ਪਲੇਬੈਕ ਕੰਟਰੋਲ ਹਮੇਸ਼ਾ ਦਿਖਾਈ ਦਿੰਦੇ ਹਨ. ਹੇਠਾਂ ਦਿੱਤਾ ਸਭ ਕੁਝ ਤੁਹਾਡੀ ਮਰਜ਼ੀ \'ਤੇ ਹੈ, ਅਤੇ ਹਰ ਤਰ੍ਹਾਂ ਦੇ ਡਿਵਾਈਸ ਦੀ ਆਪਣੀ ਵੱਖਰੀ ਸੂਚੀ ਹੁੰਦੀ ਹੈ.';

  @override
  String get detailButtons => 'ਐਕਸ਼ਨ ਬਟਨ';

  @override
  String get detailButtonsDescription =>
      'ਚੁਣੋ ਕਿ ਵੇਰਵਾ ਸਕ੍ਰੀਨ \'ਤੇ ਕਿਹੜੇ ਬਟਨ ਦਿਖਾਈ ਦੇਣ';

  @override
  String get detailButtonsSectionDescription =>
      'ਚਲਾਓ ਬਟਨ ਹਮੇਸ਼ਾ ਪਹਿਲਾਂ ਹੁੰਦਾ ਹੈ ਅਤੇ ਲੌਕ ਕੀਤੇ ਬਟਨ ਹਮੇਸ਼ਾ ਦਿਖਾਈ ਦਿੰਦੇ ਹਨ. ਬਾਕੀ ਸਭ ਕੁਝ ਤੁਹਾਡੀ ਮਰਜ਼ੀ \'ਤੇ ਹੈ, ਅਤੇ ਹਰ ਤਰ੍ਹਾਂ ਦੇ ਡਿਵਾਈਸ ਦੀ ਆਪਣੀ ਵੱਖਰੀ ਸੂਚੀ ਹੁੰਦੀ ਹੈ.';

  @override
  String get actionButtonsOnScreen => 'ਸਕ੍ਰੀਨ \'ਤੇ ਐਕਸ਼ਨ ਬਟਨ';

  @override
  String get actionButtonsOnScreenDescription =>
      'ਤੈਅ ਕਰੋ ਕਿ \'ਹੋਰ ਕਾਰਵਾਈਆਂ\' ਮੀਨੂ ਵਿੱਚ ਜਾਣ ਤੋਂ ਪਹਿਲਾਂ ਕਿੰਨੇ ਐਕਸ਼ਨ ਬਟਨ ਦਿਖਾਈ ਦੇਣਗੇ.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage ਵੱਧ ਤੋਂ ਵੱਧ 5 ਬਟਨ ਦਿਖਾਉਂਦਾ ਹੈ, Quick Look 6, ਅਤੇ Frost ਸਕ੍ਰੀਨ ਦੇ ਅਨੁਸਾਰ 5 ਜਾਂ 6. ਬਾਕੀ \'ਹੋਰ\' ਵਿੱਚ ਹੁੰਦੇ ਹਨ.';

  @override
  String get actionButtonsOnScreenAuto => 'ਆਟੋ (ਥੀਮ ਡਿਫਾਲਟ)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (ਸਿਰਫ ਚਲਾਓ)';

  @override
  String get actionButtonsOnScreenAll => 'ਸਾਰੇ (ਲੇਟਵਾਂ ਸਕ੍ਰੋਲ)';

  @override
  String get detailMetadata => 'ਮੈਟਾਡੇਟਾ ਕਤਾਰ';

  @override
  String get detailMetadataDescription =>
      'ਚੁਣੋ ਅਤੇ ਮੁੜ-ਕ੍ਰਮਬੱਧ ਕਰੋ ਕਿ ਵੇਰਵਾ ਸਕ੍ਰੀਨ \'ਤੇ ਕਿਹੜਾ ਮੈਟਾਡੇਟਾ ਦਿਖਾਈ ਦੇਵੇ';

  @override
  String get detailMetadataSectionDescription =>
      'ਮੈਟਾਡੇਟਾ ਆਈਟਮਾਂ ਨੂੰ ਚਾਲੂ ਜਾਂ ਬੰਦ ਕਰੋ, ਅਤੇ ਵੇਰਵੇ ਵਾਲੀ ਸਕ੍ਰੀਨ \'ਤੇ ਉਨ੍ਹਾਂ ਦਾ ਕ੍ਰਮ ਤੈਅ ਕਰੋ. ਹਰ ਤਰ੍ਹਾਂ ਦੇ ਡਿਵਾਈਸ ਦੀ ਆਪਣੀ ਵੱਖਰੀ ਸੂਚੀ ਹੁੰਦੀ ਹੈ.';

  @override
  String get detailMetadataYear => 'ਰਿਲੀਜ਼ ਸਾਲ';

  @override
  String get detailMetadataParentalRating => 'ਮਾਪਿਆਂ ਦੀ ਰੇਟਿੰਗ';

  @override
  String get detailMetadataRuntimeAndSeasons => 'ਮਿਆਦ ਅਤੇ ਸੀਜ਼ਨ';

  @override
  String get detailMetadataStatus => 'ਸੀਰੀਜ਼ ਸਥਿਤੀ';

  @override
  String get detailMetadataStatusSubtitle =>
      'ਦਿਖਾਉਂਦਾ ਹੈ ਕਿ ਸੀਰੀਜ਼ ਜਾਰੀ ਹੈ, ਖਤਮ ਹੋ ਗਈ ਹੈ, ਜਾਂ ਵਾਪਸ ਆ ਰਹੀ ਹੈ';

  @override
  String get detailMetadataGenres => 'ਸ਼ੈਲੀਆਂ';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr ਉਪਲਬਧਤਾ';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Seerr ਤੋਂ ਬੇਨਤੀ ਅਤੇ ਮੀਡੀਆ ਉਪਲਬਧਤਾ ਦੀ ਸਥਿਤੀ ਦਿਖਾਉਂਦਾ ਹੈ';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'ਆਉਣ ਵਾਲੇ ਐਪੀਸੋਡ';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'ਆਉਣ ਵਾਲੀਆਂ ਰਿਲੀਜ਼ ਤਾਰੀਖਾਂ ਦਿਖਾਉਣ ਲਈ Sonarr ਅਤੇ TMDB ਦੀ ਵਰਤੋਂ ਕਰਦਾ ਹੈ';

  @override
  String get detailSections => 'ਭਾਗ';

  @override
  String get detailSectionsDescription =>
      'ਚੁਣੋ ਕਿ ਵੇਰਵਾ ਸਕ੍ਰੀਨ ਦੇ ਕਿਹੜੇ ਹਿੱਸੇ ਦਿਖਾਉਣੇ ਹਨ';

  @override
  String get detailSectionsScreenDescription =>
      'ਸਿਰਫ ਉਹੀ ਭਾਗ ਸੂਚੀਬੱਧ ਹਨ ਜੋ ਮੌਜੂਦਾ ਵੇਰਵੇ ਸਕ੍ਰੀਨ ਸ਼ੈਲੀ ਦਿਖਾ ਸਕਦੀ ਹੈ। ਕਿਸੇ ਨੂੰ ਲੁਕਾਉਣ ਨਾਲ ਇਹ ਹਰ ਉਸ ਸ਼ੈਲੀ ਵਿੱਚ ਲੁਕ ਜਾਂਦਾ ਹੈ ਜਿਸ ਵਿੱਚ ਇਹ ਹੈ।';

  @override
  String get detailSectionGroupHeader => 'ਹੈਡਰ';

  @override
  String get detailSectionGroupSections => 'ਭਾਗ';

  @override
  String get detailSectionGroupPerson => 'ਵਿਅਕਤੀ ਪੰਨੇ';

  @override
  String get detailSectionGroupCollection => 'ਸੰਗ੍ਰਹਿ ਪੰਨੇ';

  @override
  String get detailSectionGroupOther => 'ਹੋਰ';

  @override
  String get detailSectionLogo => 'ਲੋਗੋ';

  @override
  String get detailSectionLogoSubtitle =>
      'ਬੰਦ ਹੋਣ \'ਤੇ ਸਿਰਲੇਖ ਟੈਕਸਟ ਵਜੋਂ ਦਿਖਾਉਂਦਾ ਹੈ';

  @override
  String get detailSectionTagline => 'ਟੈਗਲਾਈਨ';

  @override
  String get detailSectionPoster => 'ਪੋਸਟਰ';

  @override
  String get detailSectionVersionBadge => 'ਵਰਜ਼ਨ ਬੈਜ';

  @override
  String get detailSectionUpNext => 'ਅਗਲਾ ਉੱਪਰ';

  @override
  String get detailSectionLyrics => 'ਬੋਲ';

  @override
  String get detailSectionCast => 'ਕਾਸਟ ਕਰੋ';

  @override
  String get detailSectionCastSubtitle => 'ਸੰਗ੍ਰਹਿ ਪੰਨਿਆਂ \'ਤੇ ਵੀ';

  @override
  String get detailSectionCrew => 'ਨਿਰਦੇਸ਼ਕ ਅਤੇ ਲੇਖਕ';

  @override
  String get detailSectionStudios => 'ਸਟੂਡੀਓਜ਼';

  @override
  String get detailSectionChapters => 'ਅਧਿਆਏ';

  @override
  String get detailSectionExtras => 'ਵਾਧੂ';

  @override
  String get detailSectionCollections => 'ਸੰਗ੍ਰਹਿ';

  @override
  String get detailSectionMoreLikeThis => 'ਇਸੇ ਤਰਾਂ ਦੇ ਹੋਰ';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'ਮਿਲਦੀਆਂ-ਜੁਲਦੀਆਂ ਐਲਬਮਾਂ ਅਤੇ ਕਲਾਕਾਰ ਵੀ';

  @override
  String get detailSectionMoreEpisodes => 'ਹੋਰ ਐਪੀਸੋਡ';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'ਐਪੀਸੋਡ ਪੰਨਿਆਂ \'ਤੇ';

  @override
  String get detailSectionMediaInfo => 'ਮੀਡੀਆ ਜਾਣਕਾਰੀ';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'ਫਾਈਲ, ਸਟ੍ਰੀਮਾਂ ਅਤੇ ਡਾਇਰੈਕਟ ਪਲੇਅ ਜਾਂਚ';

  @override
  String get detailSectionSeerrGenresTags => 'ਸ਼ੈਲੀਆਂ ਅਤੇ ਟੈਗ';

  @override
  String get detailSectionSeerrStats => 'ਅੰਕੜੇ';

  @override
  String get detailSectionSeerrStreaming => 'ਸਟ੍ਰੀਮਿੰਗ ਸੇਵਾਵਾਂ';

  @override
  String get seerrStreamingOn => 'ਇੱਥੇ ਸਟ੍ਰੀਮਿੰਗ';

  @override
  String get detailSectionSeerrRecommendations => 'ਸਿਫ਼ਾਰਿਸ਼ਾਂ';

  @override
  String get detailSectionSeerrSimilar => 'ਮਿਲਦੇ-ਜੁਲਦੇ ਸਿਰਲੇਖ';

  @override
  String get detailSectionSeerrCollection => 'ਸੰਗ੍ਰਹਿ ਬੈਨਰ';

  @override
  String get detailSectionSeerrPersonAppearances => 'ਪੇਸ਼ਕਾਰੀਆਂ';

  @override
  String get detailSectionSeerrPersonCrew => 'ਕ੍ਰੂ ਕ੍ਰੈਡਿਟਸ';

  @override
  String get detailSectionPersonPagesSubtitle => 'ਵਿਅਕਤੀ ਪੰਨਿਆਂ \'ਤੇ';

  @override
  String get detailSectionBiography => 'ਜੀਵਨੀ';

  @override
  String get detailSectionBirthplace => 'ਜਨਮ ਸਥਾਨ';

  @override
  String get detailSectionPersonLinks => 'ਲਿੰਕ';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB ਅਤੇ ਸੋਸ਼ਲ ਮੀਡੀਆ';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'ਉਨ੍ਹਾਂ ਪੰਨਿਆਂ \'ਤੇ ਦਿਖਾਈ ਦਿੰਦਾ ਹੈ ਜਿਨ੍ਹਾਂ ਨੂੰ Minimalist ਸਟਾਈਲ Spotlight ਨੂੰ ਸੌਂਪਦਾ ਹੈ';

  @override
  String get detailSectionGuestAppearances => 'ਮਹਿਮਾਨ ਭੂਮਿਕਾਵਾਂ';

  @override
  String get detailSectionMusicVideos => 'ਸੰਗੀਤ ਵੀਡੀਓ';

  @override
  String get detailSectionPlaylistOrder => 'ਪਲੇਲਿਸਟ ਕ੍ਰਮ';

  @override
  String get detailSectionBookGenres => 'ਕਿਤਾਬਾਂ ਦੀਆਂ ਸ਼ੈਲੀਆਂ';

  @override
  String get detailSectionPhotoExif => 'ਫੋਟੋ ਦੇ ਵੇਰਵੇ';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'ਅਗਲਾ: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'ਅੱਜ';

  @override
  String get upcomingEpisodeTomorrow => 'ਭਲਕੇ';

  @override
  String get radarrCalendarRow => 'ਆਉਣ ਵਾਲੀਆਂ ਫਿਲਮਾਂ (Radarr)';

  @override
  String get sonarrCalendarRow => 'ਆਉਣ ਵਾਲੇ ਟੀਵੀ ਸ਼ੋਅ (Sonarr)';

  @override
  String get mergedCalendarRow => 'ਆਉਣ ਵਾਲੀਆਂ ਰਿਲੀਜ਼ਾਂ';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr ਅਤੇ Sonarr ਕੈਲੰਡਰ';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr ਕੈਲੰਡਰ';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr ਕੈਲੰਡਰ';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ਦਿਨਾਂ ਵਿੱਚ',
      one: 'ਕੱਲ੍ਹ',
      zero: 'ਅੱਜ',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'ਸਿਨੇਮਾ';

  @override
  String get calendarReleaseDigital => 'ਡਿਜੀਟਲ';

  @override
  String get calendarReleasePhysical => 'ਫਿਜ਼ੀਕਲ';

  @override
  String get upcomingCalendars => 'ਆਉਣ ਵਾਲੇ ਕੈਲੰਡਰ';

  @override
  String get upcomingCalendarsDescription =>
      'ਚੁਣੋ ਕਿ Radarr ਅਤੇ Sonarr ਕਤਾਰਾਂ ਵਿੱਚ ਕੀ ਦਿਖਾਈ ਦੇਵੇ.';

  @override
  String get radarrCalendarShowCinema => 'ਆਉਣ ਵਾਲੀਆਂ ਸਿਨੇਮਾ ਰਿਲੀਜ਼ਾਂ ਦਿਖਾਓ';

  @override
  String get radarrCalendarShowDigital => 'ਆਉਣ ਵਾਲੀਆਂ ਡਿਜੀਟਲ ਰਿਲੀਜ਼ਾਂ ਦਿਖਾਓ';

  @override
  String get radarrCalendarShowPhysical => 'ਆਉਣ ਵਾਲੀਆਂ ਫਿਜ਼ੀਕਲ ਰਿਲੀਜ਼ਾਂ ਦਿਖਾਓ';

  @override
  String get calendarShowReleaseDate => 'ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਰਿਲੀਜ਼ ਮਿਤੀ ਦਿਖਾਓ';

  @override
  String get radarrCalendarHideDownloaded =>
      'ਸਰਵਰ \'ਤੇ ਪਹਿਲਾਂ ਤੋਂ ਮੌਜੂਦ ਫਿਲਮਾਂ ਲੁਕਾਓ';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'ਐਪੀਸੋਡ ਜਾਣਕਾਰੀ ਦਿਖਾਓ';

  @override
  String get sonarrCalendarHideDownloaded =>
      'ਸਰਵਰ \'ਤੇ ਪਹਿਲਾਂ ਤੋਂ ਮੌਜੂਦ ਐਪੀਸੋਡ ਲੁਕਾਓ';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr ਅਤੇ Radarr ਕੈਲੰਡਰਾਂ ਨੂੰ ਮਿਲਾਓ';

  @override
  String get moveUp => 'ਉੱਪਰ ਜਾਓ';

  @override
  String get moveDown => 'ਹੇਠਾਂ ਜਾਓ';

  @override
  String get buttonOrderHint =>
      'ਕ੍ਰਮ ਬਦਲਣ ਲਈ ਤੀਰਾਂ ਦੀ ਵਰਤੋਂ ਕਰੋ. ਰਿਮੋਟ \'ਤੇ, ਖੱਬੇ ਅਤੇ ਸੱਜੇ ਬਟਨ ਹਾਈਲਾਈਟ ਕੀਤੇ ਬਟਨ ਦੀ ਥਾਂ ਬਦਲਦੇ ਹਨ. ਕਿਸੇ ਨੂੰ ਬੰਦ ਕਰਨ ਨਾਲ ਉਹ ਬਾਕੀਆਂ ਤੋਂ ਹੇਠਾਂ ਚਲਾ ਜਾਂਦਾ ਹੈ.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'ਸਿਰਫ ਉਦੋਂ ਦਿਖਾਈ ਦਿੰਦਾ ਹੈ ਜਦੋਂ ਤੁਸੀਂ ਵਾਚ ਪਾਰਟੀ ਵਿੱਚ ਹੁੰਦੇ ਹੋ';

  @override
  String get orientationLock => 'ਓਰੀਐਂਟੇਸ਼ਨ ਲੌਕ';

  @override
  String get fullscreen => 'ਫੁੱਲਸਕ੍ਰੀਨ';

  @override
  String get audioBehavior => 'ਆਡੀਓ ਵਿਵਹਾਰ';

  @override
  String get downmixToStereo => 'ਡਾਊਨਮਿਕਸ ਤੋਂ ਸਟੀਰੀਓ';

  @override
  String get defaultAudioLanguage => 'ਡਿਫੌਲਟ ਆਡੀਓ ਭਾਸ਼ਾ';

  @override
  String get fallbackAudioLanguage => 'ਬੈਕਅੱਪ ਆਡੀਓ ਭਾਸ਼ਾ';

  @override
  String get preferDefaultAudioTrack => 'ਡਿਫਾਲਟ ਆਡੀਓ ਟਰੈਕ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'ਭਾਸ਼ਾਵਾਂ ਮਿਲਾਉਣ ਤੋਂ ਪਹਿਲਾਂ ਉਹ ਟਰੈਕ ਚੁਣੋ ਜਿਸ ਨੂੰ ਫਾਈਲ ਵਿੱਚ ਡਿਫਾਲਟ ਵਜੋਂ ਮਾਰਕ ਕੀਤਾ ਗਿਆ ਹੈ.';

  @override
  String get preferAudioDescription => 'ਆਡੀਓ ਵਰਣਨ ਟਰੈਕਾਂ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get preferAudioDescriptionDescription =>
      'ਆਮ ਟਰੈਕਾਂ ਦੀ ਬਜਾਏ ਆਡੀਓ ਵਰਣਨ ਟਰੈਕਾਂ ਨੂੰ ਤਰਜੀਹ ਦਿਓ।';

  @override
  String get autoServerDefault => 'ਆਟੋ (ਸਰਵਰ ਡਿਫੌਲਟ)';

  @override
  String get english => 'ਅੰਗਰੇਜ਼ੀ';

  @override
  String get spanish => 'ਸਪੇਨੀ';

  @override
  String get french => 'ਫ੍ਰੈਂਚ';

  @override
  String get german => 'ਜਰਮਨ';

  @override
  String get italian => 'ਇਤਾਲਵੀ';

  @override
  String get portuguese => 'ਪੁਰਤਗਾਲੀ';

  @override
  String get japanese => 'ਜਾਪਾਨੀ';

  @override
  String get korean => 'ਕੋਰੀਅਨ';

  @override
  String get chinese => 'ਚੀਨੀ';

  @override
  String get russian => 'ਰੂਸੀ';

  @override
  String get arabic => 'ਅਰਬੀ';

  @override
  String get hindi => 'ਹਿੰਦੀ';

  @override
  String get dutch => 'ਡੱਚ';

  @override
  String get swedish => 'ਸਵੀਡਿਸ਼';

  @override
  String get norwegian => 'ਨਾਰਵੇਜਿਅਨ';

  @override
  String get danish => 'ਡੈਨਿਸ਼';

  @override
  String get finnish => 'ਫਿਨਿਸ਼';

  @override
  String get polish => 'ਪੋਲਿਸ਼';

  @override
  String get ac3Passthrough => 'AC3 ਪਾਸਥਰੂ';

  @override
  String get dtsPassthrough => 'DTS ਪਾਸਥਰੂ';

  @override
  String get trueHdSupport => 'TrueHD ਸਪੋਰਟ';

  @override
  String get enableDtsPassthrough =>
      'ਬਿੱਟਸਟ੍ਰੀਮ ਡੀਟੀਐਸ ਆਡੀਓ ਸਿਰਫ AVR ਲਈ; ਪ੍ਰਾਪਤਕਰਤਾ ਸਮਰਥਨ ਅਤੇ DTS ਸਰੋਤ ਟਰੈਕ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get settingsAudioFallbackCodec => 'ਆਡੀਓ ਬੈਕਅੱਪ ਕੋਡੇਕ';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'ਜਦੋਂ ਸਰੋਤ ਸਟ੍ਰੀਮ ਸਿੱਧੀ-ਚਲਾਈ ਜਾਂ ਪਾਸ ਨਹੀਂ ਹੋ ਸਕਦੀ, ਤਾਂ ਮਲਟੀ-ਚੈਨਲ ਆਡੀਓ ਟ੍ਰਾਂਸਕੋਡ ਕਰਨ ਲਈ ਟਾਰਗੇਟ ਫਾਰਮੈਟ ਚੁਣੋ।';

  @override
  String get transcodeAudioCodecs => 'ਟ੍ਰਾਂਸਕੋਡ ਆਡੀਓ ਕੋਡੈਕ';

  @override
  String get transcodeAudioCodecsDescription =>
      'ਸਰਵਰ ਇਨ੍ਹਾਂ ਫਾਰਮੈਟਾਂ ਵਿੱਚ ਆਡੀਓ ਨੂੰ ਜਿਉਂ ਦਾ ਤਿਉਂ ਭੇਜਣ ਦੀ ਬਜਾਏ ਬਦਲ ਦਿੰਦਾ ਹੈ.';

  @override
  String get settingsAudioFallbackCodecAuto => 'ਆਟੋ ਖੋਜ\n(ਸਿਫਾਰਸ਼ੀ)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(ਡਿਫਾਲਟ)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ਸਿਰਫ ਸਟੀਰੀਓ)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(ਕੁਸ਼ਲ)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(ਨੁਕਸਾਨ-ਰਹਿਤ)';

  @override
  String get settingsMaxAudioChannels => 'ਵੱਧ ਤੋਂ ਵੱਧ ਆਡੀਓ ਚੈਨਲ';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'ਆਪਣੇ ਆਡੀਓ ਸੈੱਟਅੱਪ ਦੇ ਵੱਧ ਤੋਂ ਵੱਧ ਚੈਨਲ ਸੰਰਚਿਤ ਕਰੋ। ਇਸ ਸੀਮਾ ਤੋਂ ਵੱਧ ਮਲਟੀ-ਚੈਨਲ ਸਟ੍ਰੀਮਾਂ ਡਾਊਨਮਿਕਸ ਜਾਂ ਟ੍ਰਾਂਸਕੋਡ ਹੋਣਗੀਆਂ।';

  @override
  String get settingsMaxAudioChannelsAuto => 'ਆਟੋ ਖੋਜ\n(ਹਾਰਡਵੇਅਰ ਡਿਫਾਲਟ)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 ਮੋਨੋ';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 ਸਟੀਰੀਓ';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 ਸਰਾਊਂਡ';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 ਕਵਾਡ੍ਰਾਫੋਨਿਕ';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 ਸਰਾਊਂਡ';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 ਸਰਾਊਂਡ';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 ਸਰਾਊਂਡ';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 ਸਰਾਊਂਡ';

  @override
  String get settingsAudioPassthroughAdvanced => 'ਪਾਸਥਰੂ (ਉੱਨਤ)';

  @override
  String get settingsAudioCodecPassthrough => 'ਕੋਡੇਕ ਪਾਸਥਰੂ';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'ਸਿਰਫ ਉਹ ਫਾਰਮੈਟ ਸਮਰੱਥ ਕਰੋ ਜੋ ਤੁਹਾਡਾ AVR ਜਾਂ HDMI ਸਿੰਕ ਸਮਰਥਨ ਕਰਦਾ ਹੈ।';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 ਪਾਸਥਰੂ';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core ਪਾਸਥਰੂ';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA ਪਾਸਥਰੂ';

  @override
  String get settingsAudioPassthroughMode => 'ਪਾਸਥਰੂ';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'ਕੰਪ੍ਰੈਸਡ ਸਰਾਊਂਡ ਸਾਊਂਡ ਤੁਹਾਡੇ ਟੀਵੀ ਜਾਂ ਰਿਸੀਵਰ ਤੱਕ ਕਿਵੇਂ ਪਹੁੰਚਦਾ ਹੈ।';

  @override
  String get settingsAudioDelayDecoded => 'ਆਡੀਓ ਦੇਰੀ (ਡੀਕੋਡ ਕੀਤਾ)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'ਜਦੋਂ ਇਹ ਡਿਵਾਈਸ ਆਡੀਓ ਡੀਕੋਡ ਕਰਦਾ ਹੈ ਤਾਂ ਹਰ ਵੀਡੀਓ \'ਤੇ ਲਾਗੂ ਹੁੰਦਾ ਹੈ. ਨੈਗੇਟਿਵ ਮੁੱਲ ਨਾਲ ਆਵਾਜ਼ ਪਹਿਲਾਂ ਚੱਲਦੀ ਹੈ.';

  @override
  String get settingsAudioDelayPassthrough => 'ਆਡੀਓ ਦੇਰੀ (ਪਾਸਥਰੂ)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'ਜਦੋਂ ਆਡੀਓ ਤੁਹਾਡੇ ਟੀਵੀ ਜਾਂ ਰਿਸੀਵਰ ਨੂੰ ਪਾਸਥਰੂ ਕੀਤਾ ਜਾਂਦਾ ਹੈ ਤਾਂ ਹਰ ਵੀਡੀਓ \'ਤੇ ਲਾਗੂ ਹੁੰਦਾ ਹੈ. ਨੈਗੇਟਿਵ ਮੁੱਲ ਨਾਲ ਆਵਾਜ਼ ਪਹਿਲਾਂ ਚੱਲਦੀ ਹੈ.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'ਅਸਮਰੱਥ (ਹਮੇਸ਼ਾ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਡੀਕੋਡ ਕਰੋ)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'ਆਟੋ (ਪਛਾਣੇ ਗਏ ਡਿਵਾਈਸ ਸਮਰਥਨ ਮੁਤਾਬਕ)';

  @override
  String get settingsAudioPassthroughModeManual => 'ਮੈਨੂਅਲ (ਹੇਠਾਂ ਫੋਰਮੈਟ ਚੁਣੋ)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'ਤੁਹਾਡਾ Apple ਡਿਵਾਈਸ ਖੁਦ ਤੈਅ ਕਰਦਾ ਹੈ ਕਿ ਕਿਹੜਾ ਆਡੀਓ ਤੁਹਾਡੇ ਰਿਸੀਵਰ ਤੱਕ ਬਿਨਾਂ ਕਿਸੇ ਬਦਲਾਅ ਦੇ ਪਹੁੰਚੇਗਾ. DTS ਅਤੇ TrueHD ਹਮੇਸ਼ਾ ਪਹਿਲਾਂ ਡਿਵਾਈਸ \'ਤੇ ਹੀ ਡੀਕੋਡ ਹੁੰਦੇ ਹਨ.';

  @override
  String get settingsAudioPassthroughOutput => 'ਪਾਸਥਰੂ ਆਉਟਪੁੱਟ';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'HDMI ਲਿੰਕ ਲਈ ਬਿਟਸਟ੍ਰੀਮ ਕੌਣ ਪੈਕ ਕਰਦਾ ਹੈ। ਜੇ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਪਾਸਥਰੂ ਵਿੱਚ ਆਵਾਜ਼ ਨਹੀਂ ਆ ਰਹੀ ਜਾਂ ਰੁਕਾਵਟ ਆ ਰਹੀ ਹੈ, ਤਾਂ ਐਪ ਪੈਕਰ ਅਜ਼ਮਾਓ।';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'ਆਟੋਮੈਟਿਕ, ਸਿਸਟਮ ਪੈਕਰ (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec => 'ਐਪ ਪੈਕਰ (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'ਐਪ (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'ਸਿਰਫ TrueHD ਲਈ ਐਪ ਪੈਕਰ';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel => 'ਐਪ (ਸਿਰਫ TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'ਜ਼ਿਆਦਾਤਰ ਟੀਵੀ ਅਤੇ ਰਿਸੀਵਰਾਂ ਨਾਲ ਕੰਮ ਕਰਦਾ ਹੈ। ਇੱਥੋਂ ਸ਼ੁਰੂ ਕਰੋ।';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'ਜੇ ਆਟੋਮੈਟਿਕ ਨਾਲ ਪਾਸਥਰੂ ਵਿੱਚ ਆਵਾਜ਼ ਨਹੀਂ ਆਉਂਦੀ ਜਾਂ ਰੁਕਾਵਟ ਆਉਂਦੀ ਹੈ, ਤਾਂ ਇਹ ਅਜ਼ਮਾਓ।';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'ਜੇ ਆਟੋਮੈਟਿਕ \'ਤੇ TrueHD ਬਿਨਾਂ Atmos ਦੇ ਚੱਲਦਾ ਹੈ, ਪਰ ਹੋਰ ਫਾਰਮੈਟ ਐਪ ਪੈਕਰ ਨਾਲ ਸ਼ੁਰੂ ਨਹੀਂ ਹੁੰਦੇ, ਤਾਂ ਇਹ ਅਜ਼ਮਾਓ।';

  @override
  String get settingsAudioPassthroughFallback => 'ਸਾਈਲੈਂਟ ਪਾਸਥਰੂ ਡੀਕੋਡ ਕਰੋ';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'ਜੇ ਆਉਟਪੁੱਟ ਪਾਸਥਰੂ ਟ੍ਰੈਕ ਨਹੀਂ ਚਲਾ ਸਕਦਾ ਅਤੇ ਕੋਈ ਆਵਾਜ਼ ਨਹੀਂ ਆਉਂਦੀ, ਤਾਂ ਇਸਦੀ ਬਜਾਏ ਇਸਨੂੰ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਡੀਕੋਡ ਕਰੋ।';

  @override
  String get settingsDownmixToStereoDescription =>
      'ਸਾਰੇ ਡੀਕੋਡ ਕੀਤੇ ਆਡੀਓ ਨੂੰ ਦੋ ਚੈਨਲਾਂ ਵਿੱਚ ਮਿਕਸ ਕਰੋ।';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Dolby Atmos (JOC) ਸਮੇਤ E-AC-3 ਬਿਟਸਟ੍ਰੀਮ ਕਰੋ.';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'DTS:X ਸਮੇਤ DTS-HD ਬਿਟਸਟ੍ਰੀਮ ਕਰੋ.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Dolby Atmos ਸਮੇਤ TrueHD ਬਿਟਸਟ੍ਰੀਮ ਕਰੋ.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD ਪਾਸਥਰੂ';

  @override
  String get settingsDetectedAudioCapabilities => 'ਖੋਜੀਆਂ ਗਈਆਂ ਆਡੀਓ ਸਮਰੱਥਾਵਾਂ';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'ਅਜੇ ਕੋਈ ਰਨਟਾਈਮ ਸਮਰੱਥਾ ਸਨੈਪਸ਼ਾਟ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get settingsAudioRouteLabel => 'ਰੂਟ';

  @override
  String get settingsAudioDecodeLabel => 'ਡੀਕੋਡ';

  @override
  String get settingsAudioPassthroughLabel => 'ਪਾਸਥਰੂ';

  @override
  String get settingsAudioHdRoute => 'HD ਆਡੀਓ ਰੂਟ';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'ਸਪੀਕਰ';

  @override
  String get settingsAudioRouteHeadphones => 'ਹੈੱਡਫੋਨ';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'ਨਾਈਟ ਮੋਡ';

  @override
  String get compressDynamicRange => 'ਗਤੀਸ਼ੀਲ ਰੇਂਜ ਨੂੰ ਸੰਕੁਚਿਤ ਕਰੋ';

  @override
  String get advancedMpv => 'ਉੱਨਤ mpv';

  @override
  String get enableCustomMpvConf => 'ਕਸਟਮ mpv.conf ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get applyMpvConfBeforePlayback =>
      'ਪਲੇਬੈਕ ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਉਪਭੋਗਤਾ ਦੁਆਰਾ ਨਿਰਧਾਰਤ mpv.conf ਲਾਗੂ ਕਰੋ';

  @override
  String get unsafeAdvancedMpvOptions => 'ਅਸੁਰੱਖਿਅਤ ਉੱਨਤ mpv ਵਿਕਲਪ';

  @override
  String get unsafeMpvOptionsDescription =>
      'mpv ਵਿਕਲਪਾਂ ਦੇ ਇੱਕ ਵਿਸ਼ਾਲ ਸਮੂਹ ਦੀ ਆਗਿਆ ਦਿਓ। ਪਲੇਬੈਕ ਵਿਵਹਾਰ ਨੂੰ ਤੋੜ ਸਕਦਾ ਹੈ।';

  @override
  String get hardwareDecoding => 'ਹਾਰਡਵੇਅਰ ਡੀਕੋਡਿੰਗ';

  @override
  String get hardwareDecodingSubtitle =>
      'ਪ੍ਰਦਰਸ਼ਨ ਨੂੰ ਬਿਹਤਰ ਬਣਾ ਸਕਦਾ ਹੈ ਪਰ ਕੁਝ ਡਿਵਾਈਸਾਂ \'ਤੇ ਪਲੇਬੈਕ ਸਮੱਸਿਆਵਾਂ ਪੈਦਾ ਕਰ ਸਕਦਾ ਹੈ।';

  @override
  String get nextUpAndQueuing => 'ਅੱਗੇ ਅਤੇ ਕਤਾਰਬੱਧ';

  @override
  String get nextUpDisplay => 'ਅਗਲਾ ਉੱਪਰ ਡਿਸਪਲੇ';

  @override
  String get extended => 'ਵਿਸਤ੍ਰਿਤ';

  @override
  String get minimal => 'ਨਿਊਨਤਮ';

  @override
  String get nextUpTimeout => 'ਅੱਗੇ ਦਾ ਸਮਾਂ ਸਮਾਪਤ';

  @override
  String secondsValue(int value) {
    return '$valueਸ';
  }

  @override
  String get mediaQueuing => 'ਮੀਡੀਆ ਕਤਾਰਬੰਦੀ';

  @override
  String get autoQueueNextEpisodes => 'ਅਗਲੇ ਐਪੀਸੋਡਾਂ ਨੂੰ ਆਟੋ-ਕਤਾਰ ਕਰੋ';

  @override
  String get stillWatchingPrompt => 'ਅਜੇ ਵੀ ਪ੍ਰੋਂਪਟ ਦੇਖ ਰਿਹਾ ਹੈ';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes ਐਪੀਸੋਡ / $hoursਘੰਟੇ ਬਾਅਦ';
  }

  @override
  String get resumeAndSkip => 'ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ ਅਤੇ ਛੱਡੋ';

  @override
  String get resumeRewind => 'ਰੀਵਾਈਂਡ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get unpauseRewind => 'ਰੀਵਾਈਂਡ ਨੂੰ ਰੋਕੋ';

  @override
  String get fiveSeconds => '5 ਸਕਿੰਟ';

  @override
  String get tenSeconds => '10 ਸਕਿੰਟ';

  @override
  String get fifteenSeconds => '15 ਸਕਿੰਟ';

  @override
  String get thirtySeconds => '30 ਸਕਿੰਟ';

  @override
  String get skipBackLength => 'ਪਿੱਛੇ ਦੀ ਲੰਬਾਈ ਛੱਡੋ';

  @override
  String get skipForwardLength => 'ਅੱਗੇ ਦੀ ਲੰਬਾਈ ਛੱਡੋ';

  @override
  String get customMpvConfPath => 'ਕਸਟਮ mpv.conf ਮਾਰਗ';

  @override
  String get notSetMpvConf =>
      'ਸੈੱਟ ਨਹੀਂ ਹੈ। Moonfin ਐਪ/ਡਾਟਾ ਫੋਲਡਰਾਂ ਵਿੱਚ ਇੱਕ ਡਿਫੌਲਟ mpv.conf ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੇਗਾ।';

  @override
  String get selectMpvConf => 'mpv.conf ਚੁਣੋ';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'ਸ਼ੈਲੀ ਸੈਟਿੰਗਾਂ (ਆਕਾਰ, ਰੰਗ, ਆਫਸੈੱਟ) ਟੈਕਸਟ-ਅਧਾਰਿਤ ਉਪਸਿਰਲੇਖਾਂ (SRT, VTT, TTML) \'ਤੇ ਲਾਗੂ ਹੁੰਦੀਆਂ ਹਨ। ASS/SSA ਉਪਸਿਰਲੇਖ ਆਪਣੀ ਖੁਦ ਦੀ ਏਮਬੈਡਡ ਸਟਾਈਲ ਦੀ ਵਰਤੋਂ ਕਰਦੇ ਹਨ ਜਦੋਂ ਤੱਕ \"ASS/SSA ਡਾਇਰੈਕਟ ਪਲੇ\" ਨੂੰ ਬੰਦ ਨਹੀਂ ਕੀਤਾ ਜਾਂਦਾ ਹੈ। ਬਿਟਮੈਪ ਉਪਸਿਰਲੇਖਾਂ (PGS, DVB, VobSub) ਨੂੰ ਰੀਸਟਾਇਲ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ ਹੈ।';

  @override
  String get defaultSubtitleLanguage => 'ਪੂਰਵ-ਨਿਰਧਾਰਤ ਉਪਸਿਰਲੇਖ ਭਾਸ਼ਾ';

  @override
  String get subtitleDownloadLanguages => 'ਸਬਟਾਈਟਲ ਡਾਊਨਲੋਡ ਭਾਸ਼ਾਵਾਂ';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'ਸਬਟਾਈਟਲ ਡਾਊਨਲੋਡ ਕਰਦੇ ਸਮੇਂ ਖੋਜਣ ਲਈ ਭਾਸ਼ਾਵਾਂ, ਵੱਧ ਤੋਂ ਵੱਧ 5। ਆਟੋ ਤੁਹਾਡੀ ਡਿਫਾਲਟ ਸਬਟਾਈਟਲ ਭਾਸ਼ਾ ਜਾਂ ਵੀਡੀਓ ਤੋਂ ਚੁਣੀ ਗਈ ਇੱਕ ਭਾਸ਼ਾ ਖੋਜਦਾ ਹੈ।';

  @override
  String get preferredSecondarySubtitleLanguage => 'ਤਰਜੀਹੀ ਦੂਜੀ ਸਬਟਾਈਟਲ ਭਾਸ਼ਾ';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'ਇੱਕੋ ਸਮੇਂ ਦੂਜਾ ਸਬਟਾਈਟਲ ਟ੍ਰੈਕ ਦਿਖਾਓ. ਫਿਰ ਸਬਟਾਈਟਲ ਮੀਨੂ ਪਹਿਲਾਂ ਮੁੱਖ ਜਾਂ ਦੂਜੇ ਟ੍ਰੈਕ ਬਾਰੇ ਪੁੱਛੇਗਾ';

  @override
  String get defaultToNoSubtitles => 'ਪੂਰਵ-ਨਿਰਧਾਰਤ ਕੋਈ ਉਪਸਿਰਲੇਖ ਨਹੀਂ';

  @override
  String get turnOffSubtitlesByDefault => 'ਮੂਲ ਰੂਪ ਵਿੱਚ ਉਪਸਿਰਲੇਖਾਂ ਨੂੰ ਬੰਦ ਕਰੋ';

  @override
  String get subtitleSize => 'ਉਪਸਿਰਲੇਖ ਦਾ ਆਕਾਰ';

  @override
  String get primarySubtitleSlot => 'ਪ੍ਰਾਇਮਰੀ ਟ੍ਰੈਕ';

  @override
  String get secondarySubtitleSlot => 'ਸੈਕੰਡਰੀ ਟ੍ਰੈਕ';

  @override
  String get secondarySubtitleTrack => 'ਦੂਜੇ ਸਬਟਾਈਟਲ';

  @override
  String get secondaryDelayAdjustment => 'ਸੈਕੰਡਰੀ ਦੇਰੀ ਐਡਜਸਟਮੈਂਟ';

  @override
  String decreaseValue(String setting) {
    return '$setting ਘਟਾਓ';
  }

  @override
  String increaseValue(String setting) {
    return '$setting ਵਧਾਓ';
  }

  @override
  String get textFillColor => 'ਟੈਕਸਟ ਫਿਲ ਰੰਗ';

  @override
  String get backgroundColor => 'ਬੈਕਗ੍ਰਾਊਂਡ ਦਾ ਰੰਗ';

  @override
  String get textStrokeColor => 'ਟੈਕਸਟ ਸਟ੍ਰੋਕ ਰੰਗ';

  @override
  String get subtitleCustomization => 'ਉਪਸਿਰਲੇਖ ਕਸਟਮਾਈਜ਼ੇਸ਼ਨ';

  @override
  String get subtitleCustomizationDescription =>
      'ਉਪਸਿਰਲੇਖ ਦਿੱਖ ਨੂੰ ਅਨੁਕੂਲਿਤ ਕਰੋ';

  @override
  String get subtitleMode => 'ਉਪਸਿਰਲੇਖ ਮੋਡ';

  @override
  String get subtitleModeFlagged => 'ਫਲੈਗ ਕੀਤੇ';

  @override
  String get subtitleModeAlways => 'ਹਮੇਸ਼ਾ';

  @override
  String get subtitleModeForeign => 'ਵਿਦੇਸ਼ੀ';

  @override
  String get subtitleModeForced => 'ਲਾਜ਼ਮੀ';

  @override
  String get subtitleModeFlaggedDescription =>
      'ਮੀਡੀਆ ਫਾਈਲ ਦੇ ਮੈਟਾਡਾਟਾ ਵਿੱਚ \"default\" ਜਾਂ \"forced\" ਵਜੋਂ ਅੰਦਰੂਨੀ ਤੌਰ \'ਤੇ ਫਲੈਗ ਕੀਤੇ ਟਰੈਕ ਚਲਾਉਂਦਾ ਹੈ।';

  @override
  String get subtitleModeAlwaysDescription =>
      'ਹਰ ਵਾਰ ਵੀਡੀਓ ਸ਼ੁਰੂ ਹੋਣ \'ਤੇ ਆਪਣੇ-ਆਪ ਉਪਸਿਰਲੇਖ ਲੋਡ ਕਰਕੇ ਦਿਖਾਉਂਦਾ ਹੈ।';

  @override
  String get subtitleModeForeignDescription =>
      'ਜੇ ਡਿਫਾਲਟ ਆਡੀਓ ਟਰੈਕ ਵਿਦੇਸ਼ੀ ਭਾਸ਼ਾ ਵਿੱਚ ਹੈ ਤਾਂ ਆਪਣੇ-ਆਪ ਉਪਸਿਰਲੇਖ ਚਾਲੂ ਕਰਦਾ ਹੈ।';

  @override
  String get subtitleModeForcedDescription =>
      'ਸਿਰਫ forced ਮੈਟਾਡਾਟਾ ਫਲੈਗ ਨਾਲ ਸਪੱਸ਼ਟ ਤੌਰ \'ਤੇ ਟੈਗ ਕੀਤੇ ਉਪਸਿਰਲੇਖ ਲੋਡ ਕਰਦਾ ਹੈ।';

  @override
  String get subtitleModeNoneDescription =>
      'ਆਪਣੇ-ਆਪ ਉਪਸਿਰਲੇਖ ਲੋਡਿੰਗ ਪੂਰੀ ਤਰ੍ਹਾਂ ਅਯੋਗ ਕਰਦਾ ਹੈ।';

  @override
  String get fallbackSubtitleLanguage => 'ਬੈਕਅੱਪ ਉਪਸਿਰਲੇਖ ਭਾਸ਼ਾ';

  @override
  String get subtitleStream => 'ਉਪਸਿਰਲੇਖ ਸਟ੍ਰੀਮ';

  @override
  String get subtitlePreviewText =>
      'ਤੇਜ਼ ਭੂਰੀ ਲੂੰਬੜੀ ਆਲਸੀ ਕੁੱਤੇ ਦੇ ਉੱਪਰ ਛਾਲ ਮਾਰਦੀ ਹੈ';

  @override
  String get verticalOffset => 'ਵਰਟੀਕਲ ਆਫਸੈੱਟ';

  @override
  String get pgsDirectPlay => 'PGS ਡਾਇਰੈਕਟ ਪਲੇ';

  @override
  String get directPlayPgsSubtitles => 'ਡਾਇਰੈਕਟ ਪਲੇ PGS ਉਪਸਿਰਲੇਖ';

  @override
  String get assSsaDirectPlay => 'ASS/SSA ਡਾਇਰੈਕਟ ਪਲੇ';

  @override
  String get directPlayAssSsaSubtitles => 'ਡਾਇਰੈਕਟ ਪਲੇ ASS/SSA ਉਪਸਿਰਲੇਖ';

  @override
  String get white => 'ਚਿੱਟਾ';

  @override
  String get black => 'ਕਾਲਾ';

  @override
  String get yellow => 'ਪੀਲਾ';

  @override
  String get green => 'ਹਰਾ';

  @override
  String get cyan => 'ਸਿਆਨ';

  @override
  String get red => 'ਲਾਲ';

  @override
  String get transparent => 'ਪਾਰਦਰਸ਼ੀ';

  @override
  String get semiTransparentBlack => 'ਅਰਧ-ਪਾਰਦਰਸ਼ੀ ਕਾਲਾ';

  @override
  String get semiTransparentWhite => 'ਅਰਧ-ਪਾਰਦਰਸ਼ੀ ਚਿੱਟਾ';

  @override
  String get lightGray => 'ਹਲਕਾ ਸਲੇਟੀ';

  @override
  String get darkGray => 'ਗੂੜ੍ਹਾ ਸਲੇਟੀ';

  @override
  String get blue => 'ਨੀਲਾ';

  @override
  String get magenta => 'ਮੈਜੈਂਟਾ';

  @override
  String get global => 'ਗਲੋਬਲ';

  @override
  String get desktop => 'ਡੈਸਕਟਾਪ';

  @override
  String get mobile => 'ਮੋਬਾਈਲ';

  @override
  String get tv => 'ਟੀ.ਵੀ';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile ਪ੍ਰੋਫਾਈਲ ਸੈਟਿੰਗਾਂ ਲੋਡ ਕੀਤੀਆਂ।';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile ਪ੍ਰੋਫਾਈਲ ਸੈਟਿੰਗਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ।';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'ਲੋਕਲ ਸੈਟਿੰਗਾਂ $profile ਪ੍ਰੋਫਾਈਲ ਨਾਲ ਸਿੰਕ ਕੀਤੀਆਂ।';
  }

  @override
  String get syncing => 'ਸਿੰਕ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String resetProfileTitle(String profile) {
    return '$profile ਰੀਸੈਟ ਕਰਨਾ ਹੈ?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'ਇਹ ਸਰਵਰ ਤੋਂ $profile ਪ੍ਰੋਫਾਈਲ ਨੂੰ ਮਿਟਾ ਦਿੰਦਾ ਹੈ ਅਤੇ ਇਸ ਡਿਵਾਈਸ ਦੀਆਂ ਸਾਰੀਆਂ ਸਿੰਕ ਕੀਤੀਆਂ ਸੈਟਿੰਗਾਂ ਨੂੰ ਵਾਪਸ ਡਿਫਾਲਟ \'ਤੇ ਕਰ ਦਿੰਦਾ ਹੈ।';
  }

  @override
  String get resetGlobalProfileDescription =>
      'ਇਹ ਸਰਵਰ ਤੋਂ ਸਾਰੀਆਂ ਸੁਰੱਖਿਅਤ ਪ੍ਰੋਫਾਈਲਾਂ ਨੂੰ ਮਿਟਾ ਦਿੰਦਾ ਹੈ ਅਤੇ ਇਸ ਡਿਵਾਈਸ ਦੀਆਂ ਸਾਰੀਆਂ ਸਿੰਕ ਕੀਤੀਆਂ ਸੈਟਿੰਗਾਂ ਨੂੰ ਵਾਪਸ ਡਿਫਾਲਟ \'ਤੇ ਕਰ ਦਿੰਦਾ ਹੈ।';

  @override
  String profileReset(String profile) {
    return '$profile ਪ੍ਰੋਫਾਈਲ ਨੂੰ ਡਿਫਾਲਟ \'ਤੇ ਰੀਸੈਟ ਕਰ ਦਿੱਤਾ ਗਿਆ।';
  }

  @override
  String get resetRatingsTitle => 'ਰੇਟਿੰਗਾਂ ਰੀਸੈਟ ਕਰਨੀਆਂ ਹਨ?';

  @override
  String get resetRatingsDescription =>
      'ਇਹ ਰੇਟਿੰਗਾਂ ਦੀਆਂ ਸਾਰੀਆਂ ਸੈਟਿੰਗਾਂ ਨੂੰ ਵਾਪਸ ਡਿਫਾਲਟ \'ਤੇ ਕਰ ਦਿੰਦਾ ਹੈ, ਜਿਸ ਵਿੱਚ ਇਹ ਵੀ ਸ਼ਾਮਲ ਹੈ ਕਿ ਕਿਹੜੇ ਸਰੋਤ ਦਿਖਾਏ ਜਾਣ ਅਤੇ ਉਹ ਕਿਸ ਕ੍ਰਮ ਵਿੱਚ ਦਿਸਣ।';

  @override
  String get ratingsReset => 'ਰੇਟਿੰਗਾਂ ਨੂੰ ਡਿਫਾਲਟ \'ਤੇ ਰੀਸੈਟ ਕਰ ਦਿੱਤਾ ਗਿਆ।';

  @override
  String failedToResetProfile(String profile) {
    return '$profile ਪ੍ਰੋਫਾਈਲ ਰੀਸੈਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ ਰਿਹਾ।';
  }

  @override
  String get profileSyncHidden => 'ਪ੍ਰੋਫਾਈਲ ਸਿੰਕ ਲੁਕਿਆ ਹੋਇਆ ਹੈ';

  @override
  String get enablePluginSyncDescription =>
      'ਇੱਥੇ ਪ੍ਰੋਫਾਈਲ ਨਿਯੰਤਰਣ ਦਿਖਾਉਣ ਲਈ ਪਲੱਗਇਨ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸਰਵਰ ਪਲੱਗਇਨ ਸਿੰਕ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ।';

  @override
  String get quality => 'ਗੁਣਵੱਤਾ';

  @override
  String get defaultDownloadQuality => 'ਪੂਰਵ-ਨਿਰਧਾਰਤ ਡਾਊਨਲੋਡ ਗੁਣਵੱਤਾ';

  @override
  String get network => 'ਨੈੱਟਵਰਕ';

  @override
  String get wifiOnlyDownloads => 'WiFi-ਸਿਰਫ਼ ਡਾਊਨਲੋਡਸ';

  @override
  String get tvOfflineDownloads => 'ਆਫਲਾਈਨ ਡਾਊਨਲੋਡ ਚਾਲੂ ਕਰੋ';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'ਆਈਟਮ ਪੰਨਿਆਂ \'ਤੇ ਡਾਊਨਲੋਡ ਵਿਕਲਪ ਦਿਖਾਓ';

  @override
  String get reportDownloadsActivity => 'ਸਰਵਰ \'ਤੇ ਡਾਊਨਲੋਡ ਦਿਖਾਓ';

  @override
  String get reportDownloadsActivitySubtitle =>
      'ਸਰਵਰ ਐਡਮਿਨ ਨੂੰ ਡੈਸ਼ਬੋਰਡ ਵਿੱਚ ਤੁਹਾਡੇ ਟ੍ਰਾਂਸਕੋਡ ਕੀਤੇ ਡਾਊਨਲੋਡ ਦੇਖਣ ਦਿਓ';

  @override
  String get onlyDownloadOnWifi => 'WiFi ਨਾਲ ਕਨੈਕਟ ਹੋਣ \'ਤੇ ਹੀ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get storage => 'ਸਟੋਰੇਜ';

  @override
  String get storageUsed => 'ਸਟੋਰੇਜ ਵਰਤੀ ਗਈ';

  @override
  String get manage => 'ਪ੍ਰਬੰਧਿਤ ਕਰੋ';

  @override
  String get calculating => 'ਗਣਨਾ ਕੀਤੀ ਜਾ ਰਹੀ ਹੈ...';

  @override
  String get downloadLocation => 'ਟਿਕਾਣਾ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get defaultLabel => 'ਡਿਫਾਲਟ';

  @override
  String get sdCard => 'SD ਕਾਰਡ';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android Moonfin ਨੂੰ ਸਿਰਫ ਇਸਦੇ ਆਪਣੇ ਫੋਲਡਰਾਂ ਵਿੱਚ ਲਿਖਣ ਦਿੰਦਾ ਹੈ, ਅਤੇ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਕੋਈ ਰਿਮੂਵੇਬਲ ਸਟੋਰੇਜ ਨਹੀਂ ਹੈ। ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਫਾਈਲਾਂ ਨੂੰ ਅਜਿਹੀ ਥਾਂ ਰੱਖਣ ਲਈ ਜਿੱਥੇ ਹੋਰ ਐਪਾਂ ਪਹੁੰਚ ਸਕਣ, ਉੱਪਰ ਡਾਊਨਲੋਡਜ਼ ਫੋਲਡਰ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕਰੋ ਵਿਕਲਪ ਚਾਲੂ ਕਰੋ।';

  @override
  String get saveToDownloadsFolder => 'ਡਾਊਨਲੋਡ ਫੋਲਡਰ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕਰੋ';

  @override
  String get downloadsVisibleToOtherApps =>
      'ਡਾਉਨਲੋਡਸ/Moonfin — ਹੋਰ ਐਪਾਂ ਨੂੰ ਦਿਖਣਯੋਗ';

  @override
  String get dangerZone => 'ਖ਼ਤਰਾ ਜ਼ੋਨ';

  @override
  String get clearAllDownloads => 'ਸਾਰੇ ਡਾਊਨਲੋਡ ਕਲੀਅਰ ਕਰੋ';

  @override
  String get original => 'ਮੂਲ';

  @override
  String get changeDownloadLocation => 'ਡਾਊਨਲੋਡ ਟਿਕਾਣਾ ਬਦਲੋ';

  @override
  String get changeDownloadLocationDescription =>
      'ਨਵੇਂ ਡਾਊਨਲੋਡ ਚੁਣੇ ਹੋਏ ਫੋਲਡਰ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕੀਤੇ ਜਾਣਗੇ। ਮੌਜੂਦਾ ਡਾਊਨਲੋਡ ਉਹਨਾਂ ਦੇ ਮੌਜੂਦਾ ਟਿਕਾਣੇ ਵਿੱਚ ਰਹਿਣਗੇ ਅਤੇ ਸਟੋਰੇਜ ਸੈਟਿੰਗਾਂ ਤੋਂ ਪ੍ਰਬੰਧਿਤ ਕੀਤੇ ਜਾ ਸਕਦੇ ਹਨ।';

  @override
  String get confirm => 'ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get cannotWriteToFolder =>
      'ਚੁਣੇ ਫੋਲਡਰ ਵਿੱਚ ਨਹੀਂ ਲਿਖਿਆ ਜਾ ਸਕਦਾ। ਕਿਰਪਾ ਕਰਕੇ ਕੋਈ ਵੱਖਰਾ ਟਿਕਾਣਾ ਚੁਣੋ ਜਾਂ ਸਟੋਰੇਜ ਅਨੁਮਤੀਆਂ ਦਿਓ।';

  @override
  String get saveToDownloadsFolderQuestion =>
      'ਕੀ ਡਾਊਨਲੋਡ ਫੋਲਡਰ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕਰਨਾ ਹੈ?';

  @override
  String get saveToDownloadsFolderDescription =>
      'ਡਾਊਨਲੋਡ ਕੀਤਾ ਮੀਡੀਆ ਤੁਹਾਡੀ ਡਿਵਾਈਸ \'ਤੇ ਡਾਊਨਲੋਡ/Moonfin ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕੀਤਾ ਜਾਵੇਗਾ। ਇਹ ਫ਼ਾਈਲਾਂ ਤੁਹਾਡੀ ਗੈਲਰੀ ਜਾਂ ਸੰਗੀਤ ਪਲੇਅਰ ਵਰਗੀਆਂ ਹੋਰ ਐਪਾਂ ਲਈ ਦਿਖਾਈ ਦੇਣਗੀਆਂ।\n\nਮੌਜੂਦਾ ਡਾਊਨਲੋਡ ਆਪਣੇ ਮੌਜੂਦਾ ਟਿਕਾਣੇ \'ਤੇ ਹੀ ਰਹਿਣਗੇ।';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'ਟ੍ਰਾਂਸਕੋਡਿੰਗ: ਬਾਕੀ ਸਮਾਂ ਉਪਲਬਧ ਨਹੀਂ';

  @override
  String get enable => 'ਯੋਗ ਕਰੋ';

  @override
  String get clearAllDownloadsWarning =>
      'ਇਹ ਸਾਰੇ ਡਾਊਨਲੋਡ ਕੀਤੇ ਮੀਡੀਆ ਨੂੰ ਮਿਟਾ ਦੇਵੇਗਾ ਅਤੇ ਇਸਨੂੰ ਅਣਕੀਤਾ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ।';

  @override
  String get clearAll => 'ਸਭ ਸਾਫ਼ ਕਰੋ';

  @override
  String get navigationStyle => 'ਨੈਵੀਗੇਸ਼ਨ ਸ਼ੈਲੀ';

  @override
  String get topBar => 'ਸਿਖਰ ਪੱਟੀ';

  @override
  String get leftSidebar => 'ਖੱਬਾ ਸਾਈਡਬਾਰ';

  @override
  String get showShuffleButton => 'ਸ਼ਫਲ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get showGenresButton => 'ਸ਼ੈਲੀਆਂ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get showFavoritesButton => 'ਮਨਪਸੰਦ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get showLiveTvButton => 'ਲਾਈਵ ਟੀਵੀ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get showDownloadsButton => 'ਡਾਊਨਲੋਡ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get showLibrariesInButton => 'ਟੂਲਬਾਰ ਵਿੱਚ ਲਾਇਬ੍ਰੇਰੀਆਂ ਦਿਖਾਓ';

  @override
  String get showLibrariesIndividually =>
      'ਲਾਈਬ੍ਰੇਰੀਆਂ ਨੂੰ ਵੱਖਰੇ ਤੌਰ \'ਤੇ ਦਿਖਾਓ';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'ਲਾਈਬ੍ਰੇਰੀਆਂ ਮੀਨੂ ਦੀ ਬਜਾਏ ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ ਵਿੱਚ ਹਰੇਕ ਲਾਈਬ੍ਰੇਰੀ ਨੂੰ ਵੱਖਰੇ ਬਟਨ ਵਜੋਂ ਦਿਖਾਓ';

  @override
  String get navbarAlwaysExpanded => 'ਨੈਵਬਾਰ ਲੇਬਲ ਹਮੇਸ਼ਾ ਵਿਸਤ੍ਰਿਤ ਕਰੋ';

  @override
  String get showSeerrButton => 'Seerr ਬਟਨ ਦਿਖਾਓ';

  @override
  String get navbarOpacity => 'ਨਵਬਾਰ ਧੁੰਦਲਾਪਨ';

  @override
  String get navbarColor => 'ਨਵਬਾਰ ਰੰਗ';

  @override
  String get mediaBarOverlayColor => 'ਓਵਰਲੇਅ ਰੰਗ';

  @override
  String get mediaBarOverlayOpacity => 'ਓਵਰਲੇਅ ਅਪਾਰਦਰਸ਼ਤਾ';

  @override
  String get gray => 'ਸਲੇਟੀ';

  @override
  String get darkBlue => 'ਗੂੜ੍ਹਾ ਨੀਲਾ';

  @override
  String get purple => 'ਜਾਮਨੀ';

  @override
  String get teal => 'ਟੀਲ';

  @override
  String get navy => 'ਨੇਵੀ';

  @override
  String get charcoal => 'ਚਾਰਕੋਲ';

  @override
  String get brown => 'ਭੂਰਾ';

  @override
  String get darkRed => 'ਗੂੜ੍ਹਾ ਲਾਲ';

  @override
  String get darkGreen => 'ਗੂੜ੍ਹਾ ਹਰਾ';

  @override
  String get slate => 'ਸਲੇਟ';

  @override
  String get indigo => 'ਇੰਡੀਗੋ';

  @override
  String get libraryDisplay => 'ਲਾਇਬ੍ਰੇਰੀ ਡਿਸਪਲੇ';

  @override
  String get posterLabel => 'ਪੋਸਟਰ';

  @override
  String get thumbnailLabel => 'ਥੰਬਨੇਲ';

  @override
  String get bannerLabel => 'ਬੈਨਰ';

  @override
  String get overridePerLibrarySettings =>
      'ਪ੍ਰਤੀ-ਲਾਇਬ੍ਰੇਰੀ ਸੈਟਿੰਗਾਂ ਨੂੰ ਓਵਰਰਾਈਡ ਕਰੋ';

  @override
  String get applyImageTypeToAllLibraries =>
      'ਸਾਰੀਆਂ ਲਾਇਬ੍ਰੇਰੀਆਂ \'ਤੇ ਚਿੱਤਰ ਦੀ ਕਿਸਮ ਲਾਗੂ ਕਰੋ';

  @override
  String get multiServerLibraries => 'ਮਲਟੀ-ਸਰਵਰ ਲਾਇਬ੍ਰੇਰੀਆਂ';

  @override
  String get showLibrariesFromAllServers =>
      'ਸਾਰੇ ਕਨੈਕਟ ਕੀਤੇ ਸਰਵਰਾਂ ਤੋਂ ਲਾਇਬ੍ਰੇਰੀਆਂ ਦਿਖਾਓ';

  @override
  String get mergeLibrariesByType => 'ਫਿਲਮ ਅਤੇ ਟੀਵੀ ਸ਼ੋਅ ਲਾਈਬ੍ਰੇਰੀਆਂ ਮਿਲਾਓ';

  @override
  String get mergeLibrariesByTypeDescription =>
      'ਮਲਟੀ-ਸਰਵਰ ਲਾਈਬ੍ਰੇਰੀਆਂ ਚਾਲੂ ਹੋਣ \'ਤੇ, ਸਾਰੇ ਸਰਵਰਾਂ ਲਈ ਇੱਕ ਫਿਲਮਾਂ ਲਾਈਬ੍ਰੇਰੀ ਅਤੇ ਇੱਕ ਟੀਵੀ ਸ਼ੋਅ ਲਾਈਬ੍ਰੇਰੀ ਦਿਖਾਓ। ਜੋ ਟਾਈਟਲ ਕਈ ਸਰਵਰਾਂ \'ਤੇ ਮੌਜੂਦ ਹੋਵੇ, ਉਹ ਸਿਰਫ ਇੱਕ ਵਾਰ ਦਿਖਾਇਆ ਜਾਂਦਾ ਹੈ।';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸਰਵਰਾਂ ਉੱਤੇ',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return '$servers \'ਤੇ ਬਦਲਾਅ ਨਹੀਂ ਹੋਇਆ';
  }

  @override
  String get recentlyAddedAndReleased => 'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਅਤੇ ਰਿਲੀਜ਼ ਕੀਤੇ';

  @override
  String get hideWatchedInRecentRows => 'ਦੇਖੇ ਹੋਏ ਲੁਕਾਓ';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਅਤੇ ਰਿਲੀਜ਼ ਹੋਈਆਂ ਹੋਮ ਕਤਾਰਾਂ ਵਿੱਚੋਂ ਦੇਖੀ ਹੋਈ ਸਮੱਗਰੀ ਲੁਕਾਓ.';

  @override
  String get mergeRecentRowsByType => 'ਹਾਲੀਆ ਕਤਾਰਾਂ ਨੂੰ ਕਿਸਮ ਅਨੁਸਾਰ ਮਿਲਾਓ';

  @override
  String get mergeRecentRowsByTypeDescription =>
      '\'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ\' ਅਤੇ \'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼\' ਹੋਮ ਕਤਾਰਾਂ ਲਈ ਇੱਕੋ ਕਿਸਮ ਦੀਆਂ ਵੱਖ-ਵੱਖ ਲਾਈਬ੍ਰੇਰੀਆਂ ਨੂੰ ਜੋੜੋ.';

  @override
  String get libraryView => 'ਲਾਈਬ੍ਰੇਰੀ ਵਿਊ';

  @override
  String get libraryStyle => 'ਵੀਡੀਓ ਲਾਈਬ੍ਰੇਰੀ ਸਟਾਈਲ';

  @override
  String get libraryStyleDescription =>
      'ਕਲਾਸਿਕ ਆਈਕਨ ਬਟਨਾਂ ਵਾਲਾ ਮੂਲ ਹੈਡਰ ਹੈ। ਆਧੁਨਿਕ ਖੋਜ ਅਤੇ ਲੇਬਲ ਵਾਲੇ ਕ੍ਰਮਬੱਧ, ਗਰੁੱਪ ਅਤੇ ਫਿਲਟਰ ਬਟਨਾਂ ਨੂੰ ਇੱਕੋ ਬਾਰ ਵਿੱਚ ਰੱਖਦਾ ਹੈ। ਡੌਕਡ ਕੰਟਰੋਲਾਂ ਅਤੇ ਅੱਖਰਾਂ ਨੂੰ ਸਾਈਡ ਪੈਨਲ ਵਿੱਚ ਲੈ ਜਾਂਦਾ ਹੈ।';

  @override
  String get libraryStyleDescriptionPhone =>
      'ਕਲਾਸਿਕ ਆਈਕਨ ਬਟਨਾਂ ਵਾਲਾ ਮੂਲ ਹੈਡਰ ਹੈ। ਆਧੁਨਿਕ ਖੋਜ ਦੇ ਹੇਠਾਂ ਲੇਬਲ ਵਾਲੇ ਕ੍ਰਮਬੱਧ, ਗਰੁੱਪ ਅਤੇ ਫਿਲਟਰ ਚਿਪਸ ਜੋੜਦਾ ਹੈ। ਡੌਕਡ ਕੰਟਰੋਲਾਂ ਨੂੰ ਸਕ੍ਰੀਨ ਦੇ ਹੇਠਾਂ ਇੱਕ ਬਾਰ ਵਿੱਚ ਰੱਖਦਾ ਹੈ।';

  @override
  String get libraryStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get libraryStyleModern => 'ਮਾਡਰਨ';

  @override
  String get libraryStyleDocked => 'ਡੌਕ ਕੀਤਾ';

  @override
  String get bookLibraryStyle => 'ਕਿਤਾਬ ਲਾਈਬ੍ਰੇਰੀ ਸਟਾਈਲ';

  @override
  String get bookLibraryStyleDescription =>
      'ਕਲਾਸਿਕ ਪ੍ਰਮੁੱਖ ਸਿਰਲੇਖ ਦੇ ਹੇਠਾਂ ਮੂਲ ਸ਼ੈਲਫਾਂ ਵਾਲਾ ਸਟਾਈਲ ਹੈ. ਰੀਡਿੰਗ ਰੂਮ ਵੱਡੇ ਕਾਰਡਾਂ \'ਤੇ ਉਹ ਦਿਖਾਉਂਦਾ ਹੈ ਜੋ ਤੁਸੀਂ ਪੜ੍ਹ ਰਹੇ ਹੋ. ਬੁੱਕਸਟੋਰ ਪੂਰੀ ਲਾਈਬ੍ਰੇਰੀ ਨੂੰ ਗ੍ਰਿੱਡ ਵਿੱਚ ਬ੍ਰਾਊਜ਼ ਕਰਦਾ ਹੈ.';

  @override
  String get bookLibraryStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get bookLibraryStyleReadingRoom => 'ਰੀਡਿੰਗ ਰੂਮ';

  @override
  String get bookLibraryStyleBookstore => 'ਬੁੱਕਸਟੋਰ';

  @override
  String get musicLibraryStyle => 'ਸੰਗੀਤ ਲਾਈਬ੍ਰੇਰੀ ਸ਼ੈਲੀ';

  @override
  String get musicLibraryStyleDescription =>
      'ਕਲਾਸਿਕ \'ਫਿਰ ਤੋਂ ਸੁਣੋ\' ਕਾਰਡ ਦੇ ਹੇਠਾਂ ਮੂਲ ਕਤਾਰਾਂ ਵਾਲਾ ਸਟਾਈਲ ਹੈ. ਤੇਜ਼ ਪਹੁੰਚ ਤੁਹਾਡੀਆਂ ਹਾਲੀਆ ਐਲਬਮਾਂ ਅਤੇ ਪਲੇਲਿਸਟਾਂ ਦੇ ਗ੍ਰਿੱਡ ਨਾਲ ਸ਼ੁਰੂ ਹੁੰਦੀ ਹੈ. ਇਮਰਸਿਵ ਉਸ ਐਲਬਮ ਨਾਲ ਸ਼ੁਰੂ ਹੁੰਦਾ ਹੈ ਜੋ ਤੁਸੀਂ ਸੁਣ ਰਹੇ ਹੋ.';

  @override
  String get musicLibraryStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get musicLibraryStyleQuickAccess => 'ਤੁਰੰਤ ਪਹੁੰਚ';

  @override
  String get musicLibraryStyleImmersive => 'ਇਮਰਸਿਵ';

  @override
  String get jumpBackIn => 'ਮੁੜ ਸੁਣੋ';

  @override
  String get yourPlaylists => 'ਤੁਹਾਡੀਆਂ ਪਲੇਲਿਸਟਾਂ';

  @override
  String get fromThisAlbum => 'ਇਸ ਐਲਬਮ ਤੋਂ';

  @override
  String get searchMusic => 'ਸੰਗੀਤ ਖੋਜੋ';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸੀਰੀਜ਼',
      one: '1 ਸੀਰੀਜ਼',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count ਜਾਰੀ ਹਨ';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਸਾਰੇ $count ਟਾਈਟਲ ਬ੍ਰਾਊਜ਼ ਕਰੋ',
      one: '1 ਟਾਈਟਲ ਬ੍ਰਾਊਜ਼ ਕਰੋ',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'ਕਿਤਾਬਾਂ ਖੋਜੋ';

  @override
  String get libraryShowLabel => 'ਦਿਖਾਓ';

  @override
  String get libraryAToZ => 'A ਤੋਂ Z';

  @override
  String get libraryJumpToLetter => 'ਅੱਖਰ \'ਤੇ ਜਾਓ';

  @override
  String get groupItemsIntoCollections => 'ਆਈਟਮਾਂ ਨੂੰ ਸੰਗ੍ਰਹਿ ਵਿੱਚ ਸਮੂਹ ਕਰੋ';

  @override
  String get hideCollectionAssociatedItems =>
      'ਲਾਇਬ੍ਰੇਰੀਆਂ ਬ੍ਰਾਊਜ਼ ਕਰਦੇ ਸਮੇਂ ਸੰਗ੍ਰਹਿ ਨਾਲ ਜੁੜੀਆਂ ਲਾਇਬ੍ਰੇਰੀ ਆਈਟਮਾਂ ਲੁਕਾਓ';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'ਲਾਇਬ੍ਰੇਰੀ ਸਮੂਹੀਕਰਨ ਸੂਚਨਾ';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'ਇਸ ਸੈਟਿੰਗ ਨੂੰ ਵਰਤਣ ਲਈ, ਕਿਰਪਾ ਕਰਕੇ ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਤੁਹਾਡੇ Jellyfin ਜਾਂ Emby ਸਰਵਰ \'ਤੇ ਤੁਹਾਡੀ ਲਾਇਬ੍ਰੇਰੀ ਦੀਆਂ Display ਸੈਟਿੰਗਾਂ ਹੇਠ \"Group movies into collections\" ਅਤੇ/ਜਾਂ \"Group shows into collections\" ਲਾਇਬ੍ਰੇਰੀ ਸੈਟਿੰਗਾਂ ਸਮਰੱਥ ਹਨ।';

  @override
  String get libraryVisibility => 'ਲਾਇਬ੍ਰੇਰੀ ਦਰਿਸ਼ਗੋਚਰਤਾ';

  @override
  String get libraryVisibilityDescription =>
      'ਪ੍ਰਤੀ ਲਾਇਬ੍ਰੇਰੀ ਹੋਮ ਪੇਜ ਦੀ ਦਿੱਖ ਨੂੰ ਟੌਗਲ ਕਰੋ। ਤਬਦੀਲੀਆਂ ਨੂੰ ਲਾਗੂ ਕਰਨ ਲਈ Moonfin ਨੂੰ ਮੁੜ ਚਾਲੂ ਕਰੋ।';

  @override
  String get showInNavigation => 'ਨੈਵੀਗੇਸ਼ਨ ਵਿੱਚ ਦਿਖਾਓ';

  @override
  String get showInLatestMedia => 'ਨਵੀਨਤਮ ਮੀਡੀਆ ਵਿੱਚ ਦਿਖਾਓ';

  @override
  String get libraryOrder => 'ਲਾਈਬ੍ਰੇਰੀ ਕ੍ਰਮ';

  @override
  String get libraryOrderSubtitle => 'ਆਪਣੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ ਦਾ ਕ੍ਰਮ ਚੁਣੋ';

  @override
  String get libraryOrderDescription =>
      'ਤੁਹਾਡੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ \'ਮੇਰਾ ਮੀਡੀਆ\', ਹਾਲ ਹੀ ਵਿੱਚ ਜੋੜੀਆਂ ਕਤਾਰਾਂ ਅਤੇ ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ ਵਿੱਚ ਇਸ ਕ੍ਰਮ ਵਿੱਚ ਦਿਖਾਈ ਦਿੰਦੀਆਂ ਹਨ. ਇਹ ਕ੍ਰਮ ਤੁਹਾਡੇ ਸਰਵਰ ਖਾਤੇ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਹੁੰਦਾ ਹੈ, ਤਾਂ ਜੋ ਤੁਸੀਂ ਜਿਨ੍ਹਾਂ ਹੋਰ ਐਪਾਂ ਵਿੱਚ ਸਾਈਨ ਇਨ ਕਰਦੇ ਹੋ, ਉੱਥੇ ਵੀ ਇਹੀ ਵਰਤਿਆ ਜਾਵੇ.';

  @override
  String get libraryOrderTvHint =>
      'ਹਾਈਲਾਈਟ ਕੀਤੀ ਲਾਈਬ੍ਰੇਰੀ ਨੂੰ ਹਿਲਾਉਣ ਲਈ ਖੱਬੇ ਜਾਂ ਸੱਜੇ ਦਬਾਓ।';

  @override
  String get libraryOrderSaveFailed =>
      'ਲਾਈਬ੍ਰੇਰੀ ਕ੍ਰਮ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ';

  @override
  String get sourceLibraries => 'ਸਰੋਤ ਲਾਇਬ੍ਰੇਰੀਆਂ';

  @override
  String get sourceCollections => 'ਸਰੋਤ ਸੰਗ੍ਰਹਿ';

  @override
  String get excludedGenres => 'ਵੱਖ ਕੀਤੀਆਂ ਸ਼ੈਲੀਆਂ';

  @override
  String get selectAll => 'ਸਭ ਚੁਣੋ';

  @override
  String itemsSelected(int count) {
    return '$count ਚੁਣੇ ਗਏ';
  }

  @override
  String get mediaBar => 'ਮੀਡੀਆ ਬਾਰ';

  @override
  String get mediaSources => 'ਮੀਡੀਆ ਸਰੋਤ';

  @override
  String get behavior => 'ਵਿਵਹਾਰ';

  @override
  String get seconds => 'ਸਕਿੰਟ';

  @override
  String get mediaBarMode => 'ਮੀਡੀਆ ਬਾਰ ਸਟਾਈਲ';

  @override
  String get mediaBarModeDescription =>
      'Moonfin, MakD ਵਿੱਚੋਂ ਚੁਣੋ, ਜਾਂ ਮੀਡੀਆ ਬਾਰ ਨੂੰ ਬੰਦ ਕਰੋ';

  @override
  String get peekHomeRows => 'ਹੋਮ ਕਤਾਰਾਂ ਦੀ ਝਲਕ';

  @override
  String get peekHomeRowsDescription =>
      'ਮੀਡੀਆ ਬਾਰ ਦੇ ਹੇਠਾਂ ਪਹਿਲੀ ਕਤਾਰ ਦਾ ਉੱਪਰਲਾ ਅੱਧਾ ਹਿੱਸਾ ਦਿਖਾਓ';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'ਮਾਕਡੀ';

  @override
  String get mediaBarModeOff => 'ਬੰਦ';

  @override
  String get mediaBarModeBookshelf => 'ਬੁੱਕਸ਼ੈਲਫ';

  @override
  String get mediaBarModeGallery => 'ਗੈਲਰੀ';

  @override
  String get mediaBarModeBanner => 'ਬੈਨਰ';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'ਮੀਡੀਆ ਬਾਰ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get showFeaturedContentSlideshow =>
      'ਘਰ \'ਤੇ ਵਿਸ਼ੇਸ਼ ਸਮੱਗਰੀ ਸਲਾਈਡਸ਼ੋ ਦਿਖਾਓ';

  @override
  String get contentType => 'ਸਮੱਗਰੀ ਦੀ ਕਿਸਮ';

  @override
  String get mediaBarSourceType => 'ਸਰੋਤ';

  @override
  String get mediaBarSourceRandom => 'ਬੇਤਰਤੀਬ';

  @override
  String get mediaBarSortOrder => 'ਕ੍ਰਮਬੱਧ ਕਰਨ ਦੀ ਤਰਤੀਬ';

  @override
  String get mediaBarSortOrderDescription =>
      'ਉਹ ਕ੍ਰਮ ਜਿਸ ਵਿੱਚ ਚੁਣੀਆਂ ਗਈਆਂ ਮੀਡੀਆ ਬਾਰ ਸਲਾਈਡਾਂ ਦਿਖਾਈਆਂ ਜਾਂਦੀਆਂ ਹਨ';

  @override
  String get mediaBarSortDefault => 'ਸਰੋਤ ਡਿਫਾਲਟ';

  @override
  String get mediaBarSortRandom => 'ਬੇਤਰਤੀਬ';

  @override
  String get mediaBarSortDateAddedNewest =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ (ਸਭ ਤੋਂ ਨਵੀਂ ਪਹਿਲਾਂ)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ (ਸਭ ਤੋਂ ਪੁਰਾਣੀ ਪਹਿਲਾਂ)';

  @override
  String get mediaBarSortReleaseDateNewest => 'ਰਿਲੀਜ਼ ਮਿਤੀ (ਨਵੇਂ ਪਹਿਲਾਂ)';

  @override
  String get mediaBarSortReleaseDateOldest => 'ਰਿਲੀਜ਼ ਮਿਤੀ (ਪੁਰਾਣੇ ਪਹਿਲਾਂ)';

  @override
  String get mediaBarNewReleaseBanner => 'ਨਵੀਂ ਰਿਲੀਜ਼ ਬੈਨਰ';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'ਐਪੀਸੋਡ ਪ੍ਰਸਾਰਿਤ ਹੋਣ ਤੋਂ ਕਿੰਨਾ ਸਮਾਂ ਬਾਅਦ ਤੱਕ ਉਹ ਨਵਾਂ ਮੰਨਿਆ ਜਾਵੇਗਾ.';

  @override
  String get mediaBarNewSeries => 'ਨਵੀਂ ਸੀਰੀਜ਼';

  @override
  String get mediaBarNewSeason => 'ਨਵਾਂ ਸੀਜ਼ਨ';

  @override
  String get mediaBarNewEpisode => 'ਨਵਾਂ ਐਪੀਸੋਡ';

  @override
  String get mediaBarNewEpisodes => 'ਨਵੇਂ ਐਪੀਸੋਡ';

  @override
  String get mediaBarNewMovie => 'ਨਵੀਂ ਫਿਲਮ';

  @override
  String get mediaBarNewReleasesSection => 'ਨਵੀਆਂ ਰਿਲੀਜ਼ਾਂ';

  @override
  String get mediaBarSourceNewReleasesAll => 'ਨਵੀਆਂ ਰਿਲੀਜ਼ਾਂ';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'ਨਵੀਆਂ ਸੀਰੀਜ਼, ਸੀਜ਼ਨ, ਐਪੀਸੋਡ ਅਤੇ ਫਿਲਮਾਂ \'ਤੇ ਲੇਬਲ ਲਗਾਓ।';

  @override
  String get mediaBarNewReleaseKinds => 'ਲੇਬਲ';

  @override
  String get mediaBarNewEpisodeDays => 'ਨਵੇਂ ਐਪੀਸੋਡ ਦੀ ਮਿਆਦ';

  @override
  String get mediaBarNewMovieDays => 'ਨਵੀਂ ਫਿਲਮ ਦੀ ਮਿਆਦ';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'ਰਿਲੀਜ਼ ਹੋਣ ਤੋਂ ਬਾਅਦ ਕੋਈ ਫਿਲਮ ਕਿੰਨੀ ਦੇਰ ਨਵੀਂ ਰਹਿੰਦੀ ਹੈ। ਸਿਨੇਮਾਘਰਾਂ ਦੀਆਂ ਫਿਲਮਾਂ ਅਕਸਰ ਰਿਲੀਜ਼ ਤੋਂ ਕੁਝ ਸਮੇਂ ਬਾਅਦ ਸਰਵਰਾਂ \'ਤੇ ਆਉਂਦੀਆਂ ਹਨ, ਇਸ ਲਈ ਇਸਨੂੰ ਐਪੀਸੋਡਾਂ ਨਾਲੋਂ ਵੱਧ ਸਮਾਂ ਦਿਓ।';

  @override
  String get mediaBarNewMovieDetail => 'ਟੈਗਲਾਈਨ ਦਿਖਾਓ';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'ਨਵੀਂ ਫਿਲਮ ਦੇ ਹੇਠਾਂ ਫਿਲਮ ਦੀ ਟੈਗਲਾਈਨ ਦਿਖਾਓ। ਜੇ ਕੋਈ ਟੈਗਲਾਈਨ ਨਹੀਂ ਹੈ, ਤਾਂ ਸਿਰਫ ਲੇਬਲ ਹੀ ਦਿਖਾਇਆ ਜਾਵੇਗਾ।';

  @override
  String get mediaBarFollowedFirst => 'ਫਾਲੋ ਕੀਤੀਆਂ ਸੀਰੀਜ਼ ਪਹਿਲਾਂ';

  @override
  String get mediaBarFollowedFirstDescription =>
      'ਤੁਹਾਡੇ ਵੱਲੋਂ ਸ਼ੁਰੂ ਕੀਤੀਆਂ ਜਾਂ ਮਨਪਸੰਦ ਵਜੋਂ ਮਾਰਕ ਕੀਤੀਆਂ ਸੀਰੀਜ਼ ਪਹਿਲਾਂ ਆਉਂਦੀਆਂ ਹਨ.';

  @override
  String get moviesAndTvShows => 'ਫਿਲਮਾਂ ਅਤੇ ਟੀਵੀ ਸ਼ੋਅ';

  @override
  String get moviesOnly => 'ਸਿਰਫ਼ ਫ਼ਿਲਮਾਂ';

  @override
  String get tvShowsOnly => 'ਸਿਰਫ਼ ਟੀਵੀ ਸ਼ੋਅ';

  @override
  String get itemCount => 'ਆਈਟਮ ਦੀ ਗਿਣਤੀ';

  @override
  String get noneSelected => 'ਕੋਈ ਵੀ ਨਹੀਂ ਚੁਣਿਆ ਗਿਆ';

  @override
  String get noneExcluded => 'ਕੋਈ ਵੀ ਬਾਹਰ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';

  @override
  String get autoAdvance => 'ਆਟੋ ਐਡਵਾਂਸ';

  @override
  String get autoAdvanceSlides => 'ਅਗਲੀ ਸਲਾਈਡ \'ਤੇ ਆਟੋਮੈਟਿਕਲੀ ਅੱਗੇ ਵਧੋ';

  @override
  String get autoAdvanceInterval => 'ਆਟੋ ਐਡਵਾਂਸ ਅੰਤਰਾਲ';

  @override
  String get trailerPreview => 'ਟ੍ਰੇਲਰ ਦੀ ਝਲਕ';

  @override
  String get autoPlayTrailers => '3 ਸਕਿੰਟਾਂ ਬਾਅਦ ਮੀਡੀਆ ਬਾਰ ਵਿੱਚ ਆਟੋ-ਪਲੇ ਟ੍ਰੇਲਰ';

  @override
  String get trailerAudio => 'ਟ੍ਰੇਲਰ ਆਡੀਓ';

  @override
  String get enableTrailerAudio => 'ਮੀਡੀਆ ਬਾਰ ਵਿੱਚ ਟ੍ਰੇਲਰਾਂ ਲਈ ਆਡੀਓ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get trailerVolume => 'ਟ੍ਰੇਲਰ ਵਾਲੀਅਮ';

  @override
  String get trailerVolumeDescription =>
      'ਮੀਡੀਆ ਬਾਰ ਦੇ ਟ੍ਰੇਲਰ ਕਿੰਨੀ ਉੱਚੀ ਆਵਾਜ਼ ਵਿੱਚ ਚੱਲਦੇ ਹਨ';

  @override
  String get trailerCaptions => 'ਟ੍ਰੇਲਰ ਕੈਪਸ਼ਨ';

  @override
  String get trailerCaptionsDescription => 'YouTube ਟ੍ਰੇਲਰਾਂ \'ਤੇ ਕੈਪਸ਼ਨ ਦਿਖਾਓ';

  @override
  String get episodePreview => 'ਐਪੀਸੋਡ ਪੂਰਵ-ਝਲਕ';

  @override
  String get mediaPreview => 'ਮੀਡੀਆ ਪ੍ਰੀਵਿਊ';

  @override
  String get episodePreviewDescription =>
      'ਫੋਕਸਡ, ਹੋਵਰਡ, ਜਾਂ ਲੰਬੇ-ਦਬਾਏ ਕਾਰਡਾਂ \'ਤੇ 30-ਸਕਿੰਟ ਦੀ ਇਨਲਾਈਨ ਪੂਰਵਦਰਸ਼ਨ ਚਲਾਓ';

  @override
  String get mediaPreviewDescription =>
      'ਫੋਕਸਡ, ਹੋਵਰਡ, ਜਾਂ ਲੰਬੇ-ਦਬਾਏ ਕਾਰਡਾਂ \'ਤੇ 30-ਸਕਿੰਟ ਦੀ ਇਨਲਾਈਨ ਪੂਰਵਦਰਸ਼ਨ ਚਲਾਓ';

  @override
  String get previewAudio => 'ਪੂਰਵਦਰਸ਼ਨ ਆਡੀਓ';

  @override
  String get enablePreviewAudio =>
      'ਟ੍ਰੇਲਰ ਅਤੇ ਐਪੀਸੋਡ ਪੂਰਵ-ਝਲਕ ਲਈ ਆਡੀਓ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get previewVolume => 'ਪ੍ਰੀਵਿਊ ਵਾਲੀਅਮ';

  @override
  String get previewVolumeDescription =>
      'ਕਾਰਡਾਂ \'ਤੇ ਮੀਡੀਆ ਪ੍ਰੀਵਿਊ ਦੀ ਆਵਾਜ਼ ਕਿੰਨੀ ਉੱਚੀ ਹੋਵੇ';

  @override
  String get latestMedia => 'ਨਵੀਨਤਮ ਮੀਡੀਆ';

  @override
  String get recentlyReleased => 'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਹੋਈ';

  @override
  String get recentlyReleasedSeriesType =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਸੀਰੀਜ਼ ਇਸ ਅਨੁਸਾਰ ਕ੍ਰਮਬੱਧ ਕਰੋ';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਹੋਈਆਂ ਸੀਰੀਜ਼ ਦੀਆਂ ਹੋਮ ਕਤਾਰਾਂ ਨੂੰ ਸੀਰੀਜ਼, ਨਵੀਨਤਮ ਸੀਜ਼ਨ ਜਾਂ ਨਵੀਨਤਮ ਐਪੀਸੋਡ ਦੀ ਪ੍ਰਸਾਰਣ ਤਾਰੀਖ ਅਨੁਸਾਰ ਕ੍ਰਮਬੱਧ ਕਰੋ';

  @override
  String get myMedia => 'ਮੇਰਾ ਮੀਡੀਆ';

  @override
  String get myMediaSmall => 'ਮੇਰਾ ਮੀਡੀਆ (ਛੋਟਾ)';

  @override
  String get continueWatching => 'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get resumeAudio => 'ਆਡੀਓ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get resumeBooks => 'ਕਿਤਾਬਾਂ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get activeRecordings => 'ਕਿਰਿਆਸ਼ੀਲ ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String get playlists => 'ਪਲੇਲਿਸਟਸ';

  @override
  String get liveTV => 'ਲਾਈਵ ਟੀ.ਵੀ';

  @override
  String get favoriteChannels => 'ਮਨਪਸੰਦ ਚੈਨਲ';

  @override
  String get resetToDefaults => 'ਪੂਰਵ-ਨਿਰਧਾਰਤ \'ਤੇ ਰੀਸੈਟ ਕਰੋ';

  @override
  String get homeRowPosterSize => 'ਹੋਮ ਰੋਅ ਪੋਸਟਰ ਦਾ ਆਕਾਰ';

  @override
  String get configureImageTypeForEachRow =>
      'ਹਰੇਕ ਸਮਰਥਿਤ ਹੋਮ ਕਤਾਰ ਲਈ ਚਿੱਤਰ ਕਿਸਮ ਨੂੰ ਕੌਂਫਿਗਰ ਕਰੋ';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ ਅਤੇ ਅੱਗੇ ਨੂੰ ਮਿਲਾਓ';

  @override
  String get combineBothRows =>
      'ਦੋਵਾਂ ਕਤਾਰਾਂ ਨੂੰ ਇੱਕ ਸਿੰਗਲ ਹੋਮ ਸੈਕਸ਼ਨ ਵਿੱਚ ਜੋੜੋ';

  @override
  String get continueWatchingDefaultAction => 'ਡਿਫਾਲਟ ਕਾਰਵਾਈ';

  @override
  String get continueWatchingDefaultActionDescription =>
      'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ ਜਾਂ ਅੱਗੇ ਦੇਖੋ ਦੀ ਕਿਸੇ ਆਈਟਮ ਨੂੰ ਚੁਣਨ \'ਤੇ ਕੀ ਹੁੰਦਾ ਹੈ';

  @override
  String get goToDetailsScreen => 'ਵੇਰਵਿਆਂ \'ਤੇ ਜਾਓ';

  @override
  String get playImmediately => 'ਤੁਰੰਤ ਚਲਾਓ';

  @override
  String get nextUpMaxDays => 'ਅੱਗੇ ਦੇਖੋ ਵਿੱਚ ਵੱਧ ਤੋਂ ਵੱਧ ਦਿਨ';

  @override
  String get nextUpMaxDaysDescription =>
      'ਆਖਰੀ ਵਾਰ ਦੇਖਣ ਤੋਂ ਬਾਅਦ ਕੋਈ ਸ਼ੋਅ ਕਿੰਨਾ ਸਮਾਂ \'ਅੱਗੇ ਦੇਖੋ\' ਵਿੱਚ ਰਹੇਗਾ';

  @override
  String daysValue(int days) {
    return '$days ਦਿਨ';
  }

  @override
  String get fullScreenRows => 'ਵਿਸਤ੍ਰਿਤ ਹੋਮ ਕਤਾਰਾਂ';

  @override
  String get fullScreenRowsDescription =>
      'ਹੋਮ ਕਤਾਰਾਂ ਨੂੰ ਪ੍ਰਤੀ ਸਕ੍ਰੀਨ 1 ਕਤਾਰ ਤੱਕ ਸੀਮਿਤ ਕਰੋ';

  @override
  String get homeRowsPadding => 'ਕਤਾਰ ਪੈਡਿੰਗ';

  @override
  String get homeRowsPaddingDescription =>
      'ਹੋਮ ਕਤਾਰਾਂ ਵਿਚਕਾਰ ਖਾਲੀ ਥਾਂ ਆਪਣੇ ਅਨੁਸਾਰ ਸੈੱਟ ਕਰੋ';

  @override
  String get homeRowsPaddingClassic => 'ਕਲਾਸਿਕ ਕਤਾਰ ਪੈਡਿੰਗ';

  @override
  String get homeRowsPaddingModern => 'ਆਧੁਨਿਕ ਕਤਾਰ ਪੈਡਿੰਗ';

  @override
  String get homeRowsGenresAndStudios => 'ਸ਼ੈਲੀਆਂ ਅਤੇ ਸਟੂਡੀਓ';

  @override
  String get homeRowsExternalLists => 'ਬਾਹਰੀ ਸੂਚੀਆਂ';

  @override
  String get homeRowsStreamingServices => 'ਸਟ੍ਰੀਮਿੰਗ ਸੇਵਾਵਾਂ';

  @override
  String get perRowSettings => 'ਪ੍ਰਤੀ-ਕਤਾਰ ਸੈਟਿੰਗਾਂ';

  @override
  String get autoLogin => 'ਆਟੋ ਲੌਗਇਨ';

  @override
  String get lastUser => 'ਆਖਰੀ ਉਪਭੋਗਤਾ';

  @override
  String get currentUser => 'ਮੌਜੂਦਾ ਯੂਜ਼ਰ';

  @override
  String get alwaysAuthenticate => 'ਹਮੇਸ਼ਾ ਪ੍ਰਮਾਣਿਤ ਕਰੋ';

  @override
  String get requirePasswordWithToken =>
      'ਸਟੋਰ ਕੀਤੇ ਟੋਕਨ ਦੇ ਨਾਲ ਵੀ ਪਾਸਵਰਡ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get confirmExit => 'ਬਾਹਰ ਨਿਕਲਣ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get showConfirmationBeforeExiting =>
      'ਬਾਹਰ ਜਾਣ ਤੋਂ ਪਹਿਲਾਂ ਪੁਸ਼ਟੀ ਦਿਖਾਓ';

  @override
  String get blockContentWithRatings =>
      'ਹੇਠ ਲਿਖੀਆਂ ਰੇਟਿੰਗਾਂ ਵਾਲੀ ਸਮੱਗਰੀ ਨੂੰ ਬਲੌਕ ਕਰੋ:';

  @override
  String get noContentRatingsFound =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਅਜੇ ਤੱਕ ਕੋਈ ਸਮੱਗਰੀ ਰੇਟਿੰਗ ਨਹੀਂ ਮਿਲੀ।';

  @override
  String get couldNotLoadServerRatings =>
      'ਸਰਵਰ ਰੇਟਿੰਗਾਂ ਨੂੰ ਲੋਡ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ। ਸਿਰਫ਼ ਰੱਖਿਅਤ ਰੇਟਿੰਗ ਦਿਖਾ ਰਿਹਾ ਹੈ।';

  @override
  String get couldNotRefreshRatings =>
      'ਸਰਵਰ ਤੋਂ ਰੇਟਿੰਗਾਂ ਨੂੰ ਤਾਜ਼ਾ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ। ਰੱਖਿਅਤ ਰੇਟਿੰਗ ਦਿਖਾ ਰਿਹਾ ਹੈ।';

  @override
  String get enablePinCode => 'ਪਿੰਨ ਕੋਡ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get pinSynced => 'PIN ਸਿੰਕ ਹੋ ਗਿਆ';

  @override
  String get pinResetFailed =>
      'ਸਰਵਰ \'ਤੇ ਮੌਜੂਦ PIN ਸਾਫ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ। ਜੇ ਇਹ ਅਜੇ ਵੀ ਸੈੱਟ ਹੈ, ਤਾਂ ਕਿਸੇ ਸਰਵਰ ਐਡਮਿਨਿਸਟ੍ਰੇਟਰ ਨੂੰ ਇਸਨੂੰ ਹਟਾਉਣ ਲਈ ਕਹੋ।';

  @override
  String get requirePinToAccess =>
      'ਤੁਹਾਡੇ ਖਾਤੇ ਤੱਕ ਪਹੁੰਚ ਕਰਨ ਲਈ ਇੱਕ ਪਿੰਨ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get changePin => 'ਪਿੰਨ ਬਦਲੋ';

  @override
  String get setNewPinCode => 'ਇੱਕ ਨਵਾਂ ਪਿੰਨ ਕੋਡ ਸੈੱਟ ਕਰੋ';

  @override
  String get removePin => 'ਪਿੰਨ ਹਟਾਓ';

  @override
  String get removePinProtection => 'ਪਿੰਨ ਕੋਡ ਸੁਰੱਖਿਆ ਹਟਾਓ';

  @override
  String get screensaver => 'ਸਕਰੀਨ ਸੇਵਰ';

  @override
  String get inAppScreensaver => 'ਇਨ-ਐਪ ਸਕ੍ਰੀਨਸੇਵਰ';

  @override
  String get enableBuiltInScreensaver => 'ਬਿਲਟ-ਇਨ ਸਕ੍ਰੀਨਸੇਵਰ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get mode => 'ਮੋਡ';

  @override
  String get libraryArt => 'ਲਾਇਬ੍ਰੇਰੀ ਕਲਾ';

  @override
  String get logo => 'ਲੋਗੋ';

  @override
  String get clock => 'ਘੜੀ';

  @override
  String get timeout => 'ਸਮਾਂ ਖ਼ਤਮ';

  @override
  String minutesShort(int minutes) {
    return '$minutes ਮਿੰਟ';
  }

  @override
  String get dimmingLevel => 'ਮੱਧਮ ਪੱਧਰ';

  @override
  String get screensaverDuringAudio => 'ਸੰਗੀਤ ਅਤੇ ਆਡੀਓਬੁੱਕਸ ਦੌਰਾਨ ਦਿਖਾਓ';

  @override
  String get screensaverDuringAudioDescription =>
      'ਆਡੀਓ ਚੱਲਦੇ ਸਮੇਂ ਸਕ੍ਰੀਨਸੇਵਰ ਨੂੰ ਸ਼ੁਰੂ ਹੋਣ ਦਿਓ, ਤਾਂ ਜੋ ਕਵਰ ਆਰਟ ਘੰਟਿਆਂ ਤੱਕ ਸਕ੍ਰੀਨ \'ਤੇ ਨਾ ਰਹੇ.';

  @override
  String get sleepAfterIdle => 'ਇਸ ਤੋਂ ਬਾਅਦ ਟੀਵੀ ਸਲੀਪ ਹੋਣ ਦਿਓ';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'ਇੰਨੇ ਸਮੇਂ ਤੱਕ ਕੋਈ ਬਟਨ ਨਾ ਦਬਾਉਣ \'ਤੇ Moonfin ਨੂੰ ਬੰਦ ਕਰ ਦਿਓ ਤਾਂ ਜੋ ਤੁਹਾਡੇ ਟੀਵੀ ਦਾ ਆਪਣਾ ਸਕ੍ਰੀਨਸੇਵਰ ਅਤੇ ਸਲੀਪ ਟਾਈਮਰ ਕੰਮ ਕਰ ਸਕਣ. ਰੋਕੀ ਗਈ ਕੋਈ ਵੀ ਚੀਜ਼ ਪਹਿਲਾਂ ਸਟਾਪ ਕੀਤੀ ਜਾਂਦੀ ਹੈ, ਤਾਂ ਜੋ ਜਾਰੀ ਰੱਖਣ ਦਾ ਸਮਾਂ ਸੁਰੱਖਿਅਤ ਰਹੇ.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'ਬਿਨਾਂ ਕੋਈ ਬਟਨ ਦਬਾਏ ਇੰਨੇ ਸਮੇਂ ਬਾਅਦ, ਸਕ੍ਰੀਨ ਨੂੰ ਵਾਪਸ ਤੁਹਾਡੇ Apple TV ਦੇ ਆਪਣੇ ਸਕ੍ਰੀਨਸੇਵਰ ਅਤੇ ਸਲੀਪ ਸੈਟਿੰਗ ਦੇ ਹਵਾਲੇ ਕਰ ਦਿਓ। Moonfin ਖੁੱਲ੍ਹਾ ਰਹੇਗਾ, ਤਾਂ ਜੋ ਤੁਸੀਂ ਬਿਲਕੁਲ ਉੱਥੋਂ ਹੀ ਜਾਰੀ ਰੱਖ ਸਕੋ ਜਿੱਥੇ ਛੱਡਿਆ ਸੀ।';

  @override
  String get maxAgeRating => 'ਅਧਿਕਤਮ ਉਮਰ ਰੇਟਿੰਗ';

  @override
  String get any => 'ਕੋਈ ਵੀ';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'ਉਮਰ ਰੇਟਿੰਗ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get onlyShowRatedContent => 'ਸਿਰਫ਼ ਰੇਟ ਕੀਤੀ ਸਮੱਗਰੀ ਦਿਖਾਓ';

  @override
  String get displayClockDuringScreensaver => 'ਸਕ੍ਰੀਨਸੇਵਰ ਦੌਰਾਨ ਘੜੀ ਡਿਸਪਲੇ ਕਰੋ';

  @override
  String get clockModeStatic => 'ਸਥਿਰ';

  @override
  String get clockModeBouncing => 'ਉਛਲਦਾ';

  @override
  String get screensaverGeneralSettings => 'ਆਮ ਸੈਟਿੰਗਾਂ';

  @override
  String get screensaverVisualComponents => 'ਵਿਜ਼ੂਅਲ ਹਿੱਸੇ';

  @override
  String get screensaverLibraryContent => 'ਲਾਈਬ੍ਰੇਰੀ ਸਮੱਗਰੀ';

  @override
  String get screensaverBackdrop => 'ਬੈਕਡ੍ਰੌਪ';

  @override
  String get screensaverBackdropBlack => 'ਕਾਲਾ';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'ਸ਼ਾਂਤ';

  @override
  String get screensaverBackdropNeonPulse => 'ਨਿਓਨ ਪਲਸ';

  @override
  String get screensaverBackdropAurora => 'ਔਰੋਰਾ';

  @override
  String get screensaverAdditionalComponent => 'ਵਾਧੂ ਹਿੱਸਾ';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin ਲੋਗੋ';

  @override
  String get screensaverComponentRunner => 'ਦੌੜਾਕ';

  @override
  String get screensaverComponentMovement => 'ਕੰਪੋਨੈਂਟ ਗਤੀ';

  @override
  String get screensaverComponentPosition => 'ਕੰਪੋਨੈਂਟ ਸਥਿਤੀ';

  @override
  String get screensaverComponentSize => 'ਕੰਪੋਨੈਂਟ ਆਕਾਰ';

  @override
  String get screensaverSourceLibrariesDefault => 'ਸਾਰੇ (ਡਿਫਾਲਟ)';

  @override
  String get rottenTomatoesCritics => 'ਸੜੇ ਹੋਏ ਟਮਾਟਰ (ਆਲੋਚਕ)';

  @override
  String get rottenTomatoesAudience => 'ਸੜੇ ਹੋਏ ਟਮਾਟਰ (ਦਰਸ਼ਕ)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'ਮੈਟਾਕ੍ਰਿਟਿਕ';

  @override
  String get metacriticUser => 'ਮੈਟਾਕ੍ਰਿਟਿਕ (ਉਪਭੋਗਤਾ)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'ਲੈਟਰਬਾਕਸਡੀ';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'ਐਨੀਲਿਸਟ';

  @override
  String get communityRating => 'ਕਮਿਊਨਿਟੀ ਰੇਟਿੰਗ';

  @override
  String get ratings => 'ਰੇਟਿੰਗ';

  @override
  String get additionalRatings => 'ਵਧੀਕ ਰੇਟਿੰਗਾਂ';

  @override
  String get mdblistWatchingNow => 'MDBList \'ਤੇ ਦੇਖ ਰਹੇ ਹਨ';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count ਦੇਖ ਰਹੇ ਹਨ';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users ਹੁਣ ਦੇਖ ਰਹੇ ਹਨ · $movies ਫਿਲਮਾਂ · $shows ਸ਼ੋਅ';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users ਨੇ ਅੱਜ ਦੇਖਿਆ · $movies ਫਿਲਮਾਂ · $shows ਸ਼ੋਅ';
  }

  @override
  String get showMdbListAndTmdbRatings => 'MDBList ਅਤੇ TMDB ਰੇਟਿੰਗ ਦਿਖਾਓ';

  @override
  String get ratingLabels => 'ਰੇਟਿੰਗ ਲੇਬਲ';

  @override
  String get showLabelsNextToIcons => 'ਰੇਟਿੰਗ ਆਈਕਨਾਂ ਦੇ ਅੱਗੇ ਲੇਬਲ ਦਿਖਾਓ';

  @override
  String get ratingBadges => 'ਰੇਟਿੰਗ ਬੈਜ';

  @override
  String get showDecorativeBadges => 'ਰੇਟਿੰਗਾਂ ਦੇ ਪਿੱਛੇ ਸਜਾਵਟੀ ਬੈਜ ਦਿਖਾਓ';

  @override
  String get episodeRatings => 'ਐਪੀਸੋਡ ਰੇਟਿੰਗ';

  @override
  String get showRatingsOnEpisodes => 'ਵਿਅਕਤੀਗਤ ਐਪੀਸੋਡਾਂ \'ਤੇ ਰੇਟਿੰਗ ਦਿਖਾਓ';

  @override
  String get ratingSources => 'ਰੇਟਿੰਗ ਸਰੋਤ';

  @override
  String get ratingSourcesDescription =>
      'ਪੂਰੇ ਐਪ ਵਿੱਚ ਦਰਸਾਏ ਗਏ ਰੇਟਿੰਗ ਸਰੋਤਾਂ ਨੂੰ ਸਮਰੱਥ ਅਤੇ ਮੁੜ ਕ੍ਰਮਬੱਧ ਕਰੋ';

  @override
  String get pluginDetected => 'ਪਲੱਗਇਨ ਖੋਜਿਆ ਗਿਆ';

  @override
  String get pluginNotDetected => 'ਪਲੱਗਇਨ ਖੋਜਿਆ ਨਹੀਂ ਗਿਆ';

  @override
  String get pluginNotDetectedDescription =>
      'ਸਰਵਰ ਪਲੱਗਇਨ ਇਸ ਵੇਲੇ ਖੋਜਿਆ ਨਹੀਂ ਗਿਆ ਹੈ। ਸਥਾਨਕ ਸੈਟਿੰਗਾਂ ਅਜੇ ਵੀ ਉਹਨਾਂ ਦੇ ਸੁਰੱਖਿਅਤ ਕੀਤੇ ਮੁੱਲ ਜਾਂ ਬਿਲਟ-ਇਨ ਡਿਫੌਲਟ ਵਰਤਦੀਆਂ ਹਨ।';

  @override
  String get moonbaseAddress => 'Moonbase ਪਤਾ';

  @override
  String get pluginConnected => 'ਕਨੈਕਟ ਹੈ';

  @override
  String pluginConnectedVersion(String version) {
    return 'ਕਨੈਕਟ ਹੈ, ਵਰਜ਼ਨ $version';
  }

  @override
  String get pluginSyncOn => 'ਸਿੰਕ ਚਾਲੂ';

  @override
  String get pluginSyncOff => 'ਸਿੰਕ ਬੰਦ';

  @override
  String get syncProfileDescription =>
      'ਜਦੋਂ ਤੱਕ ਤੁਸੀਂ ਕੋਈ ਹੋਰ ਪ੍ਰੋਫਾਈਲ ਨਹੀਂ ਚੁਣਦੇ, ਇਹ ਡਿਵਾਈਸ ਤੁਹਾਡੇ ਚੁਣੇ ਹੋਏ ਪ੍ਰੋਫਾਈਲ ਨਾਲ ਸਿੰਕ ਹੁੰਦਾ ਰਹੇਗਾ.';

  @override
  String get profileAppliesEverywhere => 'ਹਰ ਥਾਂ ਲਾਗੂ ਹੁੰਦਾ ਹੈ';

  @override
  String get profileOverridesGlobal => 'ਗਲੋਬਲ ਦੀ ਥਾਂ ਲੈਂਦਾ ਹੈ';

  @override
  String get profileThisDevice => 'ਇਹ ਡਿਵਾਈਸ';

  @override
  String get profileLoad => 'ਲੋਡ ਕਰੋ';

  @override
  String get profileLoadSubtitle => 'ਸਰਵਰ ਤੋਂ ਇਸ ਡਿਵਾਈਸ \'ਤੇ';

  @override
  String get profileSaveSubtitle => 'ਇਸ ਡਿਵਾਈਸ ਤੋਂ ਸਰਵਰ ਵੱਲ';

  @override
  String resetNamedProfile(String profile) {
    return '$profile ਪ੍ਰੋਫਾਈਲ ਰੀਸੈਟ ਕਰੋ';
  }

  @override
  String get recentRequests => 'ਹਾਲੀਆ ਬੇਨਤੀਆਂ';

  @override
  String get recentlyAdded => 'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਕੀਤਾ ਗਿਆ';

  @override
  String get trending => 'ਪ੍ਰਚਲਿਤ';

  @override
  String get popularMovies => 'ਪ੍ਰਸਿੱਧ ਫ਼ਿਲਮਾਂ';

  @override
  String get movieGenres => 'ਮੂਵੀ ਸ਼ੈਲੀਆਂ';

  @override
  String get upcomingMovies => 'ਆਗਾਮੀ ਫਿਲਮਾਂ';

  @override
  String get studios => 'ਸਟੂਡੀਓਜ਼';

  @override
  String get popularSeries => 'ਪ੍ਰਸਿੱਧ ਲੜੀ';

  @override
  String get seriesGenres => 'ਲੜੀ ਦੀਆਂ ਸ਼ੈਲੀਆਂ';

  @override
  String get upcomingSeries => 'ਆਗਾਮੀ ਸੀਰੀਜ਼';

  @override
  String get networks => 'ਨੈੱਟਵਰਕ';

  @override
  String get tags => 'ਟੈਗਸ';

  @override
  String get genresAndTags => 'ਸ਼ੈਲੀਆਂ ਅਤੇ ਟੈਗ';

  @override
  String get seerrDiscoveryRows => 'Seerr ਖੋਜ ਕਤਾਰਾਂ';

  @override
  String get seerrDiscoverSliders => 'Seerr ਪੜਚੋਲ ਸਲਾਈਡਰ';

  @override
  String get yourWatchlist => 'ਤੁਹਾਡੀ ਵਾਚਲਿਸਟ';

  @override
  String get resetRowsToDefaults => 'ਕਤਾਰਾਂ ਨੂੰ ਪੂਰਵ-ਨਿਰਧਾਰਤ \'ਤੇ ਰੀਸੈਟ ਕਰੋ';

  @override
  String get enableSeerr => 'Seerr ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get showSeerrInNavigation =>
      'ਨੇਵੀਗੇਸ਼ਨ ਵਿੱਚ Seerr ਦਿਖਾਓ (ਸਰਵਰ ਪਲੱਗਇਨ ਦੀ ਲੋੜ ਹੈ)';

  @override
  String get seerrUnavailable =>
      'ਅਣਉਪਲਬਧ ਕਿਉਂਕਿ ਸਰਵਰ ਪਲੱਗਇਨ Seerr ਸਮਰਥਨ ਅਯੋਗ ਹੈ।';

  @override
  String get nsfwFilter => 'NSFW ਫਿਲਟਰ';

  @override
  String get hideAdultContent => 'ਨਤੀਜਿਆਂ ਵਿੱਚ ਬਾਲਗ ਸਮੱਗਰੀ ਨੂੰ ਲੁਕਾਓ';

  @override
  String get showMissingCollectionItems =>
      'ਸੰਗ੍ਰਹਿ ਦੀਆਂ ਗੈਰ-ਮੌਜੂਦ ਆਈਟਮਾਂ ਦਿਖਾਓ';

  @override
  String get showMissingCollectionItemsDesc =>
      'ਸੰਗ੍ਰਹਿ ਪੰਨਿਆਂ \'ਤੇ ਗੈਰ-ਮੌਜੂਦ ਆਈਟਮਾਂ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get showSeerrAvailabilityBadges => 'Seerr ਉਪਲਬਧਤਾ ਬੈਜ ਦਿਖਾਓ';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'ਪੂਰੀ ਐਪ ਵਿੱਚ ਪੋਸਟਰਾਂ ਅਤੇ ਸੀਜ਼ਨਾਂ \'ਤੇ Seerr ਸਥਿਤੀ ਦਿਖਾਓ';

  @override
  String get seerrBadgeStyle => 'ਬੈਜ ਸਟਾਈਲ';

  @override
  String get seerrBadgeStyleDescription =>
      'ਬੈਜ Seerr ਦਾ ਬਿੰਦੂ ਕੋਨੇ ਵਿੱਚ ਦਿਖਾਉਂਦਾ ਹੈ. ਬੈਨਰ ਪੋਸਟਰ ਦੇ ਉੱਪਰ ਸਥਿਤੀ ਦਿਖਾਉਂਦਾ ਹੈ.';

  @override
  String get seerrBadgeStyleBadge => 'ਬੈਜ';

  @override
  String get seerrNotificationsSection => 'ਸੂਚਨਾਵਾਂ';

  @override
  String get seerrNotifyNewRequestsTitle => 'ਨਵੀਂ ਬੇਨਤੀ ਸੂਚਨਾਵਾਂ';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'ਜਦੋਂ ਕੋਈ ਬੇਨਤੀ ਭੇਜੇ ਤਾਂ ਮੈਨੂੰ ਸੁਚੇਤ ਕਰੋ';

  @override
  String get seerrNotifyLibraryAddedTitle => 'ਬੇਨਤੀ ਅੱਪਡੇਟ';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'ਮਨਜ਼ੂਰ, ਅਸਵੀਕਾਰ ਅਤੇ ਤੁਹਾਡੀ ਲਾਇਬ੍ਰੇਰੀ ਵਿੱਚ ਸ਼ਾਮਲ ਕੀਤਾ';

  @override
  String get seerrNotifyIssuesTitle => 'ਮੁੱਦਾ ਅੱਪਡੇਟ';

  @override
  String get seerrNotifyIssuesSubtitle => 'ਨਵੇਂ ਮੁੱਦੇ, ਜਵਾਬ ਅਤੇ ਹੱਲ';

  @override
  String get seerrNotifyNewMediaTitle => 'ਨਵਾਂ ਮੀਡੀਆ ਸ਼ਾਮਲ ਹੋਇਆ';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'ਸਰਵਰ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਸ਼ਾਮਲ ਕੀਤਾ ਗਿਆ ਕੋਈ ਵੀ ਨਵਾਂ ਮੀਡੀਆ';

  @override
  String get seerrTestNotification => 'ਟੈਸਟ ਸੂਚਨਾ ਭੇਜੋ';

  @override
  String get seerrTestNotificationDesc =>
      'ਇਨ-ਐਪ ਅਤੇ ਬੈਕਗ੍ਰਾਊਂਡ ਪੁਸ਼ ਡਿਲਿਵਰੀ ਦੀ ਜਾਂਚ ਕਰੋ';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ਡਿਵਾਈਸਾਂ',
      one: '1 ਡਿਵਾਈਸ',
    );
    return '$_temp0 ਨੂੰ ਭੇਜ ਦਿੱਤਾ ਗਿਆ.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'ਇਨ-ਐਪ ਸੂਚਨਾ ਭੇਜੀ ਗਈ. ਸਰਵਰ ਪੁਸ਼ ਚਾਲੂ ਨਹੀਂ ਹੈ.';

  @override
  String get seerrTestNotificationFailed => 'ਟੈਸਟ ਸੂਚਨਾ ਭੇਜੀ ਨਹੀਂ ਜਾ ਸਕੀ';

  @override
  String get seerrPushServerStatus => 'ਸਰਵਰ ਪੁਸ਼';

  @override
  String get seerrPushDeviceStatus => 'ਡਿਵਾਈਸ ਪੁਸ਼';

  @override
  String get seerrPushDeviceRegistered => 'ਰਜਿਸਟਰਡ';

  @override
  String get seerrPushDeviceNotRegistered => 'ਰਜਿਸਟਰਡ ਨਹੀਂ';

  @override
  String get notificationsTitle => 'ਸੂਚਨਾਵਾਂ';

  @override
  String get notificationsSettingsSubtitle =>
      'ਤੁਹਾਡੇ ਸਰਵਰ ਦੇ ਅਲਰਟ, ਸ਼ਾਂਤ ਘੰਟੇ ਅਤੇ ਇਤਿਹਾਸ';

  @override
  String get notificationsSeerrLink =>
      'ਚੁਣੋ ਕਿ ਤੁਹਾਨੂੰ ਬੇਨਤੀ, ਸਮੱਸਿਆ ਅਤੇ ਲਾਈਬ੍ਰੇਰੀ ਦੇ ਕਿਹੜੇ ਅਲਰਟ ਮਿਲਣ';

  @override
  String get notificationsLibrarySection => 'ਲਾਇਬ੍ਰੇਰੀ';

  @override
  String get notificationsNewEpisodes => 'ਨਵੇਂ ਐਪੀਸੋਡ';

  @override
  String get notificationsNewEpisodesDescription =>
      'ਫਿਲਮਾਂ ਦੀਆਂ ਸੂਚਨਾਵਾਂ ਹਮੇਸ਼ਾ ਮਿਲਦੀਆਂ ਹਨ. ਤੁਸੀਂ ਜੋ ਸ਼ੋਅ ਦੇਖਦੇ ਹੋ, ਉਹ ਉਹੀ ਹਨ ਜਿਨ੍ਹਾਂ ਨੂੰ ਤੁਸੀਂ ਮਨਪਸੰਦ ਕੀਤਾ ਹੈ ਜਾਂ ਸ਼ੁਰੂ ਕੀਤਾ ਹੈ.';

  @override
  String get notificationsNewEpisodesAll => 'ਸਾਰੇ ਸ਼ੋਅ';

  @override
  String get notificationsNewEpisodesWatching =>
      'ਸਿਰਫ ਉਹ ਸ਼ੋਅ ਜੋ ਮੈਂ ਦੇਖਦਾ ਹਾਂ';

  @override
  String get notificationsRecordings => 'ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String get notificationsRecordingsSubtitle =>
      'ਜਦੋਂ ਤੁਹਾਡੇ ਵੱਲੋਂ ਤੈਅ ਕੀਤੀ ਰਿਕਾਰਡਿੰਗ ਪੂਰੀ ਹੁੰਦੀ ਹੈ ਜਾਂ ਅਸਫਲ ਹੋ ਜਾਂਦੀ ਹੈ';

  @override
  String get notificationsOtherSection => 'ਹੋਰ';

  @override
  String get quietHours => 'ਸ਼ਾਂਤ ਘੰਟੇ';

  @override
  String get quietHoursSubtitle =>
      'ਫੋਨ ਸੂਚਨਾਵਾਂ ਨੂੰ ਰੋਕ ਕੇ ਰੱਖੋ ਅਤੇ ਸ਼ਾਂਤ ਘੰਟੇ ਖਤਮ ਹੋਣ \'ਤੇ ਇੱਕ ਸਾਰਾਂਸ਼ ਭੇਜੋ';

  @override
  String get quietHoursStart => 'ਸ਼ੁਰੂ';

  @override
  String get quietHoursEnd => 'ਖਤਮ';

  @override
  String get notificationHistory => 'ਸੂਚਨਾ ਇਤਿਹਾਸ';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ਅਣਪੜ੍ਹੇ',
      one: '1 ਅਣਪੜ੍ਹਿਆ',
      zero: 'ਕੁਝ ਅਣਪੜ੍ਹਿਆ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'ਅਜੇ ਕੋਈ ਸੂਚਨਾ ਨਹੀਂ';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ਡਿਵਾਈਸਾਂ',
      one: '1 ਡਿਵਾਈਸ',
    );
    return '$_temp0 ਨੂੰ ਭੇਜਿਆ ਗਿਆ.';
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
      other: '$countString ਡਿਵਾਈਸ ਹੁਣ ਰਜਿਸਟਰਡ ਨਹੀਂ ਹਨ ਅਤੇ ਹਟਾ ਦਿੱਤੇ ਗਏ ਹਨ.',
      one: '1 ਡਿਵਾਈਸ ਹੁਣ ਰਜਿਸਟਰਡ ਨਹੀਂ ਹੈ ਅਤੇ ਹਟਾ ਦਿੱਤਾ ਗਿਆ ਹੈ.',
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
      other: '$countString ਡਿਵਾਈਸਾਂ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਹੋ ਸਕੀ.',
      one: '1 ਡਿਵਾਈਸ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਹੋ ਸਕੀ.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'ਇਨ-ਐਪ ਸੂਚਨਾ ਭੇਜੀ ਗਈ. ਪੁਸ਼ ਲਈ ਕੋਈ ਡਿਵਾਈਸ ਰਜਿਸਟਰ ਨਹੀਂ ਹੈ.';

  @override
  String get notificationChannelGeneral => 'ਆਮ';

  @override
  String get notificationChannelRequests => 'ਨਵੀਆਂ ਬੇਨਤੀਆਂ';

  @override
  String get notificationChannelRequestUpdates => 'ਬੇਨਤੀ ਅੱਪਡੇਟ';

  @override
  String get notificationChannelIssues => 'ਮੁੱਦੇ';

  @override
  String get notificationChannelNewMedia => 'ਨਵਾਂ ਮੀਡੀਆ';

  @override
  String get notificationChannelReminders => 'ਰਿਮਾਈਂਡਰ';

  @override
  String get notificationChannelMessages => 'ਸਰਵਰ ਸੁਨੇਹੇ';

  @override
  String get notificationChannelWatchParty => 'ਵਾਚ ਪਾਰਟੀਆਂ';

  @override
  String get notificationChannelRecordings => 'ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String loggedInAs(String username) {
    return 'ਇਸ ਵਜੋਂ ਲੌਗ ਇਨ: $username';
  }

  @override
  String get discoverRows => 'Seerr ਖੋਜ ਪੰਨਾ';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Seerr ਮੇਨਪੇਜ \'ਤੇ ਦੇਖਣ ਲਈ ਕਤਾਰਾਂ ਸਮਰੱਥ ਕਰੋ। ਮੁੜ-ਕ੍ਰਮਬੱਧ ਕਰਨ ਲਈ ਖਿੱਚੋ। ਕਸਟਮ ਕ੍ਰਮ Moonbase ਨਾਲ ਸਿੰਕ ਹੁੰਦਾ ਹੈ।';

  @override
  String get discoverRowsDescription =>
      'Seerr ਮੇਨਪੇਜ \'ਤੇ ਦੇਖਣ ਲਈ ਕਤਾਰਾਂ ਸਮਰੱਥ ਕਰੋ। ਮੁੜ-ਕ੍ਰਮਬੱਧ ਕਰਨ ਲਈ ਖਿੱਚੋ। ਕਸਟਮ ਕ੍ਰਮ Moonbase ਨਾਲ ਸਿੰਕ ਹੁੰਦਾ ਹੈ।';

  @override
  String get enabled => 'ਸਮਰੱਥ';

  @override
  String get hidden => 'ਲੁਕਿਆ ਹੋਇਆ';

  @override
  String get aboutTitle => 'ਬਾਰੇ';

  @override
  String versionValue(String version) {
    return 'ਸੰਸਕਰਣ $version';
  }

  @override
  String get openSourceLicenses => 'ਓਪਨ ਸੋਰਸ ਲਾਇਸੰਸ';

  @override
  String get sourceCode => 'ਸਰੋਤ ਕੋਡ';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'ਹੁਣੇ ਅੱਪਡੇਟਾਂ ਦੀ ਜਾਂਚ ਕਰੋ';

  @override
  String get checksLatestDesktopRelease =>
      'ਇਸ ਪਲੇਟਫਾਰਮ ਲਈ ਨਵੀਨਤਮ ਡੈਸਕਟਾਪ ਰੀਲੀਜ਼ ਦੀ ਜਾਂਚ ਕਰਦਾ ਹੈ';

  @override
  String get youAreUpToDate => 'ਤੁਸੀਂ ਅੱਪ ਟੂ ਡੇਟ ਹੋ।';

  @override
  String get couldNotCheckForUpdates =>
      'ਇਸ ਵੇਲੇ ਅੱਪਡੇਟਾਂ ਦੀ ਜਾਂਚ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ।';

  @override
  String get noCompatibleUpdate =>
      'ਇਸ ਪਲੇਟਫਾਰਮ ਲਈ ਕੋਈ ਅਨੁਕੂਲ ਅੱਪਡੇਟ ਪੈਕੇਜ ਨਹੀਂ ਮਿਲਿਆ।';

  @override
  String get updateChecksNotSupported =>
      'ਇਸ ਪਲੇਟਫਾਰਮ \'ਤੇ ਅੱਪਡੇਟ ਜਾਂਚਾਂ ਸਮਰਥਿਤ ਨਹੀਂ ਹਨ।';

  @override
  String get updateNotificationsDisabled => 'ਅੱਪਡੇਟ ਸੂਚਨਾਵਾਂ ਅਯੋਗ ਹਨ।';

  @override
  String get pleaseWaitBeforeChecking =>
      'ਕਿਰਪਾ ਕਰਕੇ ਦੁਬਾਰਾ ਜਾਂਚ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਉਡੀਕ ਕਰੋ।';

  @override
  String get latestUpdateAlreadyShown =>
      'ਨਵੀਨਤਮ ਅਪਡੇਟ ਪਹਿਲਾਂ ਹੀ ਦਿਖਾਇਆ ਗਿਆ ਸੀ।';

  @override
  String get updateAvailable => 'ਅੱਪਡੇਟ ਉਪਲਬਧ ਹੈ।';

  @override
  String updateAvailableVersion(String version) {
    return 'ਅੱਪਡੇਟ ਉਪਲਬਧ: v$version';
  }

  @override
  String get updateNotifications => 'ਸੂਚਨਾਵਾਂ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get showWhenUpdatesAvailable => 'ਅੱਪਡੇਟ ਉਪਲਬਧ ਹੋਣ \'ਤੇ ਦਿਖਾਓ';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version ਉਪਲਬਧ';
  }

  @override
  String get readReleaseNotes => 'ਰੀਲੀਜ਼ ਨੋਟਸ ਪੜ੍ਹੋ';

  @override
  String get downloadingUpdate => 'ਅੱਪਡੇਟ ਡਾਊਨਲੋਡ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get updateDownloadFailed =>
      'ਅੱਪਡੇਟ ਡਾਊਨਲੋਡ ਅਸਫਲ ਰਿਹਾ। ਕਿਰਪਾ ਕਰਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get openReleasesPage => 'ਰੀਲੀਜ਼ ਪੰਨਾ ਖੋਲ੍ਹੋ';

  @override
  String get navigation => 'ਨੈਵੀਗੇਸ਼ਨ';

  @override
  String get watchedIndicatorsBackdrops => 'ਦੇਖੇ ਗਏ ਸੂਚਕਾਂ, ਬੈਕਡ੍ਰੌਪ';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'ਫੋਕਸ ਰੰਗ, ਦੇਖੇ ਗਏ ਸੂਚਕਾਂ, ਬੈਕਡ੍ਰੌਪਸ';

  @override
  String get navbarStyleToolbarAppearance => 'ਨਵਬਾਰ ਸ਼ੈਲੀ, ਟੂਲਬਾਰ ਬਟਨ, ਦਿੱਖ';

  @override
  String get featuredContentAppearance => 'ਵਿਸ਼ੇਸ਼ ਸਮੱਗਰੀ, ਦਿੱਖ';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'ਚਿੱਤਰ ਕੈਸ਼ ਸੀਮਾ';

  @override
  String get clearImageCache => 'ਚਿੱਤਰ ਕੈਸ਼ ਸਾਫ਼ ਕਰੋ';

  @override
  String get imageCacheCleared => 'ਚਿੱਤਰ ਕੈਸ਼ ਸਾਫ਼ ਕੀਤਾ';

  @override
  String get clear => 'ਸਾਫ਼ ਕਰੋ';

  @override
  String get browse => 'ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get noResults => 'ਕੋਈ ਨਤੀਜਾ ਨਹੀਂ';

  @override
  String get seerrAvailableStatus => 'ਉਪਲਬਧ ਹੈ';

  @override
  String get seerrRequestedStatus => 'ਬੇਨਤੀ ਕੀਤੀ';

  @override
  String get seerrDownloading => 'ਡਾਊਨਲੋਡ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'ਡਾਊਨਲੋਡਿੰਗ · $done / $total';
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
    return 'ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ · $percent%';
  }

  @override
  String get seerrImportingStatus => 'ਆਯਾਤ ਹੋ ਰਿਹਾ';

  @override
  String get seerrWaitingForImport => 'ਡਾਊਨਲੋਡ ਹੋ ਗਿਆ, ਇੰਪੋਰਟ ਦੀ ਉਡੀਕ ਵਿੱਚ';

  @override
  String get seerrDownloadStalled => 'ਅਟਕਿਆ ਹੋਇਆ';

  @override
  String get seerrDownloadFailed => 'ਡਾਊਨਲੋਡ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get seerrImportBlocked => 'ਇੰਪੋਰਟ ਬਲਾਕ';

  @override
  String get seerrNotFoundYet => 'ਅਜੇ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get seerrSearchingIndexers => 'ਇੰਡੈਕਸਰਾਂ ਵਿੱਚ ਖੋਜ ਜਾਰੀ ਹੈ';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'ਅਜੇ ਨਹੀਂ ਮਿਲਿਆ · $when ਖੋਜਿਆ ਗਿਆ';
  }

  @override
  String get seerrNotAvailableYet => 'ਅਜੇ ਉਪਲਬਧ ਨਹੀਂ';

  @override
  String seerrAvailableOn(String date) {
    return '$date ਨੂੰ ਉਪਲਬਧ';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'ਅਗਲਾ ਐਪੀਸੋਡ $date';
  }

  @override
  String get seerrGetDifferentRelease => 'ਦੂਜੀ ਰਿਲੀਜ਼ ਲੱਭੋ';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service ਡਾਊਨਲੋਡ ਕਲਾਇੰਟ ਤੋਂ $release ਨੂੰ ਹਟਾ ਦੇਵੇਗਾ, ਇਸਨੂੰ ਬਲਾਕ ਕਰੇਗਾ ਤਾਂ ਜੋ ਇਹ ਦੁਬਾਰਾ ਨਾ ਲਈ ਜਾਵੇ, ਅਤੇ ਦੂਜੀ ਰਿਲੀਜ਼ ਲੱਭੇਗਾ.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'ਹਟਾ ਦਿੱਤਾ ਗਿਆ. $service ਦੂਜੀ ਰਿਲੀਜ਼ ਲੱਭ ਰਿਹਾ ਹੈ.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'ਡਾਊਨਲੋਡ ਹਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ';

  @override
  String itemsCount(int count) {
    return '$count ਆਈਟਮਾਂ';
  }

  @override
  String get seerrSettings => 'Seerr ਸੈਟਿੰਗਾਂ';

  @override
  String get requestMore => 'ਹੋਰ ਬੇਨਤੀ ਕਰੋ';

  @override
  String get requestMore4k => '4K ਵਿੱਚ ਹੋਰ ਬੇਨਤੀ ਕਰੋ';

  @override
  String get request => 'ਬੇਨਤੀ';

  @override
  String get request4k => '4K ਲਈ ਬੇਨਤੀ ਕਰੋ';

  @override
  String get requested4k => '4K ਬੇਨਤੀ ਕੀਤੀ';

  @override
  String get cancelRequest => 'ਬੇਨਤੀ ਰੱਦ ਕਰੋ';

  @override
  String get cancelRequest4k => '4K ਬੇਨਤੀ ਰੱਦ ਕਰੋ';

  @override
  String get playInMoonfin => 'Moonfin ਵਿੱਚ ਚਲਾਓ';

  @override
  String get requestedByLabel => 'ਬੇਨਤੀਕਰਤਾ';

  @override
  String requestedByName(String name) {
    return '$name ਦੁਆਰਾ ਬੇਨਤੀ ਕੀਤੀ';
  }

  @override
  String get manageRequests => 'ਬੇਨਤੀਆਂ ਦਾ ਪ੍ਰਬੰਧ ਕਰੋ';

  @override
  String get watchlist => 'ਵਾਚਲਿਸਟ';

  @override
  String get onWatchlist => 'ਵਾਚਲਿਸਟ ਵਿੱਚ';

  @override
  String get approve => 'ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get declineAction => 'ਅਸਵੀਕਾਰ ਕਰੋ';

  @override
  String get similar => 'ਸਮਾਨ';

  @override
  String get recommendations => 'ਸਿਫ਼ਾਰਿਸ਼ਾਂ';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" ਲਈ ਬੇਨਤੀ ਰੱਦ ਕਰਨੀ ਹੈ?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" ਲਈ $count ਬੇਨਤੀਆਂ ਰੱਦ ਕਰਨੀਆਂ ਹਨ?';
  }

  @override
  String get keep => 'ਰੱਖੋ';

  @override
  String get removeRequest => 'ਬੇਨਤੀ ਹਟਾਓ';

  @override
  String removeFailedRequestForTitle(String title) {
    return '\"$title\" ਲਈ ਤੁਹਾਡੀ ਅਸਫਲ ਬੇਨਤੀ ਮਿਟਾ ਦਿੱਤੀ ਜਾਵੇਗੀ. ਤੁਸੀਂ ਬਾਅਦ ਵਿੱਚ ਇਸ ਲਈ ਦੁਬਾਰਾ ਬੇਨਤੀ ਕਰ ਸਕਦੇ ਹੋ.';
  }

  @override
  String get removeFailedRequestRefused =>
      'ਬੇਨਤੀ ਹਟਾਈ ਨਹੀਂ ਗਈ। ਇਸਦੀ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕੀਤੀ ਗਈ ਸੀ, ਜਾਂ ਇਸਦਾ ਕੁਝ ਹਿੱਸਾ ਆ ਗਿਆ ਹੈ।';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return '$name ਵੱਲੋਂ \"$title\" ਲਈ ਕੀਤੀ ਗਈ ਅਸਫਲ ਬੇਨਤੀ ਮਿਟਾ ਦਿੱਤੀ ਜਾਵੇਗੀ. ਉਹ ਬਾਅਦ ਵਿੱਚ ਇਸ ਲਈ ਦੁਬਾਰਾ ਬੇਨਤੀ ਕਰ ਸਕਦੇ ਹਨ.';
  }

  @override
  String get removeFailedRequestError =>
      'ਬੇਨਤੀ ਹਟਾਈ ਨਹੀਂ ਜਾ ਸਕੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get itemNotFoundInLibrary =>
      'ਤੁਹਾਡੀ Moonfin ਲਾਇਬ੍ਰੇਰੀ ਵਿੱਚ ਆਈਟਮ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get errorSearchingLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਖੋਜਣ ਵਿੱਚ ਤਰੁੱਟੀ';

  @override
  String budgetAmount(String amount) {
    return 'ਬਜਟ: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'ਆਮਦਨ: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type ਦੀ ਬੇਨਤੀ ਕਰੋ';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type ਦੀ ਬੇਨਤੀ ਕਰੋ';
  }

  @override
  String get submitRequest => 'ਬੇਨਤੀ ਦਰਜ ਕਰੋ';

  @override
  String get allSeasons => 'ਸਾਰੇ ਸੀਜ਼ਨ';

  @override
  String get seerrSeriesContinuing =>
      'ਸੀਰੀਜ਼ ਜਾਰੀ ਹੈ · ਆਉਣ ਵਾਲੇ ਸੀਜ਼ਨਾਂ ਦੀ ਬੇਨਤੀ ਕੀਤੀ ਜਾ ਸਕਦੀ ਹੈ';

  @override
  String get seerrSeriesMatchDescription =>
      'ਅਸੀਂ ਇਸ ਸੀਰੀਜ਼ ਦਾ ਆਪਣੇ ਆਪ ਮੇਲ ਨਹੀਂ ਕਰ ਸਕੇ. ਹੇਠਾਂ ਦਿੱਤੀਆਂ ਵਿੱਚੋਂ ਸਹੀ ਸੀਰੀਜ਼ ਚੁਣੋ.';

  @override
  String get seerrSeriesNoMatch =>
      'ਸਾਨੂੰ ਇਸ ਸੀਰੀਜ਼ ਲਈ ਕੋਈ ਮੇਲ ਨਹੀਂ ਮਿਲਿਆ, ਇਸ ਲਈ ਇਸਦੀ ਬੇਨਤੀ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕਦੀ.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr ਇਸ ਸੀਰੀਜ਼ ਲਈ ਕੋਈ ਮੇਲ ਨਹੀਂ ਲੱਭ ਸਕਿਆ, ਜਾਂ ਇਸ ਨਾਲ ਸੰਪਰਕ ਨਹੀਂ ਹੋ ਸਕਿਆ. ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ Seerr \'ਤੇ ਸੀਰੀਜ਼ ਦੀ ਜਾਂਚ ਕਰੋ.';

  @override
  String get advancedOptions => 'ਉੱਨਤ ਵਿਕਲਪ';

  @override
  String get noServiceServersConfigured =>
      'ਕੋਈ ਸੇਵਾ ਸਰਵਰ ਕੌਂਫਿਗਰ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';

  @override
  String get server => 'ਸਰਵਰ';

  @override
  String get qualityProfile => 'ਗੁਣਵੱਤਾ ਪ੍ਰੋਫ਼ਾਈਲ';

  @override
  String get rootFolder => 'ਰੂਟ ਫੋਲਡਰ';

  @override
  String get showMore => 'ਹੋਰ ਦਿਖਾਓ';

  @override
  String get appearances => 'ਪੇਸ਼ਕਾਰੀਆਂ';

  @override
  String get crewSection => 'ਚਾਲਕ ਦਲ';

  @override
  String get noRequests => 'ਕੋਈ ਬੇਨਤੀ ਨਹੀਂ';

  @override
  String get pendingStatus => 'ਬਕਾਇਆ';

  @override
  String get declinedStatus => 'ਅਸਵੀਕਾਰ ਕੀਤਾ';

  @override
  String get partiallyAvailable => 'ਅੰਸ਼ਕ ਤੌਰ \'ਤੇ ਉਪਲਬਧ';

  @override
  String get downloadingStatus => 'ਡਾਊਨਲੋਡ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get approvedStatus => 'ਨੂੰ ਮਨਜ਼ੂਰੀ ਦਿੱਤੀ';

  @override
  String get notRequestedStatus => 'ਬੇਨਤੀ ਨਹੀਂ ਕੀਤੀ ਗਈ';

  @override
  String get blocklistedStatus => 'ਬਲਾਕ ਸੂਚੀਬੱਧ';

  @override
  String get deletedStatus => 'ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String get failedStatus => 'ਅਸਫਲ';

  @override
  String get processingStatus => 'ਪ੍ਰੋਸੈਸਿੰਗ';

  @override
  String modifiedByName(String name) {
    return '$name ਦੁਆਰਾ ਸੋਧਿਆ';
  }

  @override
  String get completedStatus => 'ਪੂਰਾ ਹੋਇਆ';

  @override
  String get requestErrorDuplicate => 'ਇਸ ਸਿਰਲੇਖ ਦੀ ਪਹਿਲਾਂ ਹੀ ਬੇਨਤੀ ਕੀਤੀ ਗਈ ਸੀ';

  @override
  String get requestErrorQuota => 'ਬੇਨਤੀ ਸੀਮਾ ਪੂਰੀ ਹੋ ਗਈ';

  @override
  String get requestErrorBlocklisted => 'ਇਹ ਸਿਰਲੇਖ ਬਲਾਕਸੂਚੀ ਵਿੱਚ ਹੈ';

  @override
  String get requestErrorNoSeasons => 'ਬੇਨਤੀ ਕਰਨ ਲਈ ਕੋਈ ਸੀਜ਼ਨ ਬਾਕੀ ਨਹੀਂ';

  @override
  String get requestErrorPermission => 'ਤੁਹਾਨੂੰ ਇਹ ਬੇਨਤੀ ਕਰਨ ਦੀ ਅਨੁਮਤੀ ਨਹੀਂ ਹੈ';

  @override
  String get seerrRequestsTitle => 'ਬੇਨਤੀਆਂ';

  @override
  String get seerrIssuesTitle => 'ਮੁੱਦੇ';

  @override
  String get sortNewest => 'ਨਵੀਨਤਮ';

  @override
  String get sortLastModified => 'ਆਖਰੀ ਵਾਰ ਸੋਧਿਆ';

  @override
  String get noIssues => 'ਕੋਈ ਮੁੱਦੇ ਨਹੀਂ';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$limit ਫਿਲਮ ਬੇਨਤੀਆਂ ਵਿੱਚੋਂ $remaining ਬਾਕੀ';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$limit ਸੀਜ਼ਨ ਬੇਨਤੀਆਂ ਵਿੱਚੋਂ $remaining ਬਾਕੀ';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name ਦਾ ਹਿੱਸਾ';
  }

  @override
  String get viewCollection => 'ਸੰਗ੍ਰਹਿ ਦੇਖੋ';

  @override
  String get requestCollection => 'ਸੰਗ੍ਰਹਿ ਦੀ ਬੇਨਤੀ ਕਰੋ';

  @override
  String requestMoviesCount(int count) {
    return '$count ਫਿਲਮਾਂ ਦੀ ਬੇਨਤੀ ਕਰੋ';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$total ਵਿੱਚੋਂ $current ਦੀ ਬੇਨਤੀ ਹੋ ਰਹੀ ਹੈ...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count ਫਿਲਮਾਂ ਦੀ ਬੇਨਤੀ ਕੀਤੀ';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$total ਵਿੱਚੋਂ $ok ਫਿਲਮਾਂ ਦੀ ਬੇਨਤੀ ਕੀਤੀ';
  }

  @override
  String get reportIssue => 'ਮੁੱਦਾ ਰਿਪੋਰਟ ਕਰੋ';

  @override
  String get issueTypeVideo => 'ਵੀਡੀਓ';

  @override
  String get issueTypeAudio => 'ਆਡੀਓ';

  @override
  String get issueTypeMetadata => 'ਵੇਰਵੇ ਜਾਂ ਆਰਟਵਰਕ';

  @override
  String get issueTypeVersion => 'ਗਲਤ ਵਰਜ਼ਨ ਜਾਂ ਐਡੀਸ਼ਨ';

  @override
  String get issueDetailsOptional => 'ਵੇਰਵੇ (ਵਿਕਲਪਿਕ)';

  @override
  String get issueDetailsRequiredHint =>
      '\'ਹੋਰ\' ਹੇਠ ਰਿਪੋਰਟ ਕਰਨ ਲਈ ਸਮੱਸਿਆ ਦਾ ਵਰਣਨ ਕਰੋ.';

  @override
  String issueDetailsTooLong(int max) {
    return '$max ਜਾਂ ਇਸ ਤੋਂ ਘੱਟ ਅੱਖਰ ਵਰਤੋ।';
  }

  @override
  String get issueReportPrivate =>
      'ਤੁਹਾਡੀ ਰਿਪੋਰਟ ਸਿਰਫ ਤੁਸੀਂ ਅਤੇ ਐਡਮਿਨ ਹੀ ਦੇਖ ਸਕਦੇ ਹੋ.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo ਵਿੱਚ ਤੁਹਾਡੀ ਰਿਪੋਰਟ ਸਿਰਫ ਤੁਸੀਂ ਅਤੇ ਐਡਮਿਨ ਹੀ ਦੇਖ ਸਕਦੇ ਹੋ. ਇਹ ਤੁਹਾਡੇ ਨਾਮ ਸਮੇਤ ਉਸ ਸਮੱਸਿਆ ਟਰੈਕਰ ਨੂੰ ਵੀ ਭੇਜੀ ਜਾਂਦੀ ਹੈ ਜਿਸ ਦੀ ਵਰਤੋਂ ਐਡਮਿਨ ਕਰਦੇ ਹਨ.';

  @override
  String get issueReported => 'ਸਮੱਸਿਆ ਦੀ ਰਿਪੋਰਟ ਕੀਤੀ ਗਈ';

  @override
  String get issueStatusDismissed => 'ਖਾਰਜ';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਰਿਪੋਰਟਾਂ',
      one: '1 ਰਿਪੋਰਟ',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return '$name ਅਤੇ $count ਹੋਰਾਂ ਵੱਲੋਂ ਰਿਪੋਰਟ ਕੀਤੀ ਗਈ';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'ਟਿੱਪਣੀਆਂ ਤੁਹਾਡੇ ਸਰਵਰ ਦੇ ਐਡਮਿਨਾਂ ਵੱਲੋਂ ਵਰਤੇ ਜਾਣ ਵਾਲੇ ਸਮੱਸਿਆ ਟਰੈਕਰ \'ਤੇ ਵੀ ਜਾਂਦੀਆਂ ਹਨ.';

  @override
  String get withdrawIssueAction => 'ਸਮੱਸਿਆ ਵਾਪਸ ਲਓ';

  @override
  String get withdrawIssueConfirm =>
      'ਇਹ ਸਮੱਸਿਆ ਵਾਪਸ ਲੈਣੀ ਹੈ? ਤੁਹਾਡੀ ਰਿਪੋਰਟ ਅਤੇ ਟਿੱਪਣੀਆਂ ਮਿਟਾ ਦਿੱਤੀਆਂ ਜਾਣਗੀਆਂ।';

  @override
  String get deleteSiloIssueConfirm =>
      'ਇਹ ਸਮੱਸਿਆ ਮਿਟਾਉਣੀ ਹੈ? ਇਸ ਦੀਆਂ ਰਿਪੋਰਟਾਂ ਅਤੇ ਟਾਈਮਲਾਈਨ ਮਿਟਾ ਦਿੱਤੀਆਂ ਜਾਣਗੀਆਂ। ਇਸ਼ੂ ਟ੍ਰੈਕਰ ਵਿੱਚ ਮੌਜੂਦ ਕੋਈ ਵੀ ਕਾਪੀ ਬਣੀ ਰਹੇਗੀ।';

  @override
  String get issueReportDisabled => 'ਇਸ ਸਰਵਰ \'ਤੇ ਸਮੱਸਿਆ ਰਿਪੋਰਟਾਂ ਬੰਦ ਹਨ.';

  @override
  String get issueReportUnavailable => 'ਇਹ ਸਿਰਲੇਖ ਹੁਣ ਤੁਹਾਡੇ ਲਈ ਉਪਲਬਧ ਨਹੀਂ ਹੈ.';

  @override
  String get issueReportQuota =>
      'ਤੁਹਾਡੀਆਂ ਬਹੁਤ ਸਾਰੀਆਂ ਸਮੱਸਿਆਵਾਂ ਖੁੱਲ੍ਹੀਆਂ ਹਨ. ਕੁਝ ਹੱਲ ਹੋਣ \'ਤੇ ਤੁਸੀਂ ਹੋਰ ਰਿਪੋਰਟ ਕਰ ਸਕਦੇ ਹੋ.';

  @override
  String get issueReportLater =>
      'ਤੁਸੀਂ ਇਸ ਵੇਲੇ ਹੋਰ ਸਮੱਸਿਆਵਾਂ ਦੀ ਰਿਪੋਰਟ ਨਹੀਂ ਕਰ ਸਕਦੇ. ਬਾਅਦ ਵਿੱਚ ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get issueReportFailed =>
      'ਇਸ ਸਮੱਸਿਆ ਦੀ ਰਿਪੋਰਟ ਨਹੀਂ ਹੋ ਸਕੀ. ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get issueActionFailed =>
      'ਇਸ ਸਮੱਸਿਆ ਨੂੰ ਅੱਪਡੇਟ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ. ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get whatsWrong => 'ਕੀ ਗਲਤ ਹੈ?';

  @override
  String get allEpisodes => 'ਸਾਰੇ ਐਪੀਸੋਡ';

  @override
  String get episode => 'ਐਪੀਸੋਡ';

  @override
  String get openStatus => 'ਖੁੱਲ੍ਹਾ';

  @override
  String get resolvedStatus => 'ਹੱਲ ਕੀਤਾ';

  @override
  String get resolveAction => 'ਹੱਲ ਕਰੋ';

  @override
  String get reopenAction => 'ਮੁੜ ਖੋਲ੍ਹੋ';

  @override
  String reportedByName(String name) {
    return '$name ਦੁਆਰਾ ਰਿਪੋਰਟ ਕੀਤਾ';
  }

  @override
  String commentsCount(int count) {
    return '$count ਟਿੱਪਣੀਆਂ';
  }

  @override
  String get addComment => 'ਇੱਕ ਟਿੱਪਣੀ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get deleteIssueConfirm => 'ਇਹ ਮੁੱਦਾ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String get submitReport => 'ਰਿਪੋਰਟ ਭੇਜੋ';

  @override
  String get tmdbScore => 'TMDB ਸਕੋਰ';

  @override
  String get releaseDateLabel => 'ਰਿਹਾਈ ਤਾਰੀਖ';

  @override
  String get firstAirDateLabel => 'ਪਹਿਲੀ ਏਅਰ ਡੇਟ';

  @override
  String get revenueLabel => 'ਮਾਲੀਆ';

  @override
  String get runtimeLabel => 'ਰਨਟਾਈਮ';

  @override
  String get budgetLabel => 'ਬਜਟ';

  @override
  String get originalLanguageLabel => 'ਮੂਲ ਭਾਸ਼ਾ';

  @override
  String get seasonsLabel => 'ਸੀਜ਼ਨ';

  @override
  String get episodesLabel => 'ਐਪੀਸੋਡ';

  @override
  String get access => 'ਪਹੁੰਚ';

  @override
  String get add => 'ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get address => 'ਪਤਾ';

  @override
  String get analytics => 'ਵਿਸ਼ਲੇਸ਼ਣ';

  @override
  String get catalog => 'ਕੈਟਾਲਾਗ';

  @override
  String get content => 'ਸਮੱਗਰੀ';

  @override
  String get copy => 'ਕਾਪੀ ਕਰੋ';

  @override
  String get create => 'ਬਣਾਓ';

  @override
  String get disable => 'ਅਸਮਰੱਥ';

  @override
  String get done => 'ਹੋ ਗਿਆ';

  @override
  String get edit => 'ਸੋਧੋ';

  @override
  String get encoding => 'ਏਨਕੋਡਿੰਗ';

  @override
  String get error => 'ਗਲਤੀ';

  @override
  String get forward => 'ਅੱਗੇ';

  @override
  String get general => 'ਆਮ';

  @override
  String get go => 'ਜਾਓ';

  @override
  String get install => 'ਇੰਸਟਾਲ ਕਰੋ';

  @override
  String get installed => 'ਸਥਾਪਿਤ ਕੀਤਾ';

  @override
  String get interval => 'ਅੰਤਰਾਲ';

  @override
  String get name => 'ਨਾਮ';

  @override
  String get networking => 'ਨੈੱਟਵਰਕਿੰਗ';

  @override
  String get next => 'ਅਗਲਾ';

  @override
  String get path => 'ਮਾਰਗ';

  @override
  String get paused => 'ਰੋਕਿਆ ਗਿਆ';

  @override
  String get permissions => 'ਇਜਾਜ਼ਤਾਂ';

  @override
  String get processing => 'ਪ੍ਰੋਸੈਸਿੰਗ';

  @override
  String get profile => 'ਪ੍ਰੋਫਾਈਲ';

  @override
  String get provider => 'ਪ੍ਰਦਾਤਾ';

  @override
  String get refresh => 'ਤਾਜ਼ਾ ਕਰੋ';

  @override
  String get remote => 'ਰਿਮੋਟ';

  @override
  String get rename => 'ਨਾਮ ਬਦਲੋ';

  @override
  String get revoke => 'ਰੱਦ ਕਰੋ';

  @override
  String get role => 'ਭੂਮਿਕਾ';

  @override
  String get root => 'ਰੂਟ';

  @override
  String get run => 'ਚਲਾਓ';

  @override
  String get search => 'ਖੋਜੋ';

  @override
  String get select => 'ਚੁਣੋ';

  @override
  String get send => 'ਭੇਜੋ';

  @override
  String get sessions => 'ਸੈਸ਼ਨ';

  @override
  String get set => 'ਸੈੱਟ ਕਰੋ';

  @override
  String get status => 'ਸਥਿਤੀ';

  @override
  String get stop => 'ਰੋਕੋ';

  @override
  String get streaming => 'ਸਟ੍ਰੀਮਿੰਗ';

  @override
  String get time => 'ਸਮਾਂ';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'ਅਣਇੰਸਟੌਲ ਕਰੋ';

  @override
  String get up => 'ਉੱਪਰ';

  @override
  String get update => 'ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get upload => 'ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get unmute => 'ਅਣਮਿਊਟ ਕਰੋ';

  @override
  String get mute => 'ਮਿਊਟ ਕਰੋ';

  @override
  String get branding => 'ਬ੍ਰਾਂਡਿੰਗ';

  @override
  String get adminDrawerDashboard => 'ਡੈਸ਼ਬੋਰਡ';

  @override
  String get adminDrawerAnalytics => 'ਵਿਸ਼ਲੇਸ਼ਣ';

  @override
  String get adminDrawerSettings => 'ਸੈਟਿੰਗਾਂ';

  @override
  String get adminDrawerBranding => 'ਬ੍ਰਾਂਡਿੰਗ';

  @override
  String get adminDrawerUsers => 'ਉਪਭੋਗਤਾ';

  @override
  String get adminDrawerLibraries => 'ਲਾਇਬ੍ਰੇਰੀਆਂ';

  @override
  String get adminDrawerDisplay => 'ਡਿਸਪਲੇ';

  @override
  String get adminDrawerMetadata => 'ਮੈਟਾਡਾਟਾ';

  @override
  String get adminDrawerNfo => 'NFO ਸੈਟਿੰਗਾਂ';

  @override
  String get adminDrawerTranscoding => 'ਟ੍ਰਾਂਸਕੋਡਿੰਗ';

  @override
  String get adminDrawerResume => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get adminDrawerStreaming => 'ਸਟ੍ਰੀਮਿੰਗ';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'ਡਿਵਾਈਸਾਂ';

  @override
  String get adminDrawerActivity => 'ਗਤੀਵਿਧੀ';

  @override
  String get adminDrawerNetworking => 'ਨੈੱਟਵਰਕਿੰਗ';

  @override
  String get adminDrawerApiKeys => 'API ਕੁੰਜੀਆਂ';

  @override
  String get adminDrawerBackups => 'ਬੈਕਅੱਪ';

  @override
  String get adminDrawerLogs => 'ਲਾਗ';

  @override
  String get adminDrawerScheduledTasks => 'ਤਹਿ ਕੀਤੇ ਕਾਰਜ';

  @override
  String get adminDrawerPlugins => 'ਪਲੱਗਇਨ';

  @override
  String get adminDrawerRepositories => 'ਰਿਪੋਜ਼ਟਰੀਆਂ';

  @override
  String get adminDrawerLiveTv => 'ਲਾਈਵ ਟੀ.ਵੀ';

  @override
  String get adminExitTooltip => 'ਐਡਮਿਨ ਤੋਂ ਬਾਹਰ ਜਾਓ';

  @override
  String get adminPremiereNoteLiveTv =>
      'ਲਾਈਵ ਟੀਵੀ ਲਈ Emby Premiere ਦੀ ਲੋੜ ਹੈ। ਇਸ ਤੋਂ ਬਿਨਾਂ ਸਰਵਰ ਚੈਨਲ ਇੰਪੋਰਟ ਨਹੀਂ ਕਰਦਾ ਅਤੇ ਨਾ ਹੀ ਕੁਝ ਰਿਕਾਰਡ ਕਰਦਾ ਹੈ।';

  @override
  String get adminPremiereNoteBackups =>
      'ਟ੍ਰਾਇਲ ਖਤਮ ਹੋਣ ਤੋਂ ਬਾਅਦ ਬੈਕਅੱਪ ਅਤੇ ਰੀਸਟੋਰ ਲਈ Emby Premiere ਦੀ ਲੋੜ ਹੁੰਦੀ ਹੈ।';

  @override
  String get adminGeneralRunAtStartup => 'ਸਟਾਰਟਅੱਪ \'ਤੇ ਸਰਵਰ ਚਲਾਓ';

  @override
  String get adminGeneralLaunchWebApp =>
      'ਸਰਵਰ ਸ਼ੁਰੂ ਹੋਣ \'ਤੇ ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਵੈੱਬ ਐਪ ਖੋਲ੍ਹੋ';

  @override
  String get adminGeneralBannerText => 'ਹੋਮ ਸਕ੍ਰੀਨ ਬੈਨਰ ਟੈਕਸਟ';

  @override
  String get adminGeneralBannerTextHelp =>
      'ਹਰ ਯੂਜ਼ਰ ਨੂੰ ਉਸਦੀ ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਦਿਖਾਇਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get adminGeneralSectionMaintenance => 'ਰੱਖ-ਰਖਾਅ ਮੋਡ';

  @override
  String get adminGeneralMaintenanceMode => 'ਸਰਵਰ ਨੂੰ ਰੱਖ-ਰਖਾਅ ਮੋਡ ਵਿੱਚ ਪਾਓ';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'ਯੂਜ਼ਰਾਂ ਨੂੰ ਸਿਰਫ ਰੱਖ-ਰਖਾਅ ਸੁਨੇਹਾ ਦਿਖਾਈ ਦਿੰਦਾ ਹੈ।';

  @override
  String get adminGeneralMaintenanceMessage => 'ਰੱਖ-ਰਖਾਅ ਸੁਨੇਹਾ';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'ਹਰ ਯੂਜ਼ਰ ਦੀ ਭਾਸ਼ਾ ਵਿੱਚ ਇੱਕ ਆਮ ਸੁਨੇਹੇ ਲਈ ਇਸਨੂੰ ਖਾਲੀ ਛੱਡੋ।';

  @override
  String get adminGeneralSectionUpdates => 'ਆਟੋਮੈਟਿਕ ਅੱਪਡੇਟ';

  @override
  String get adminGeneralAutoUpdate => 'ਸਰਵਰ ਨੂੰ ਆਟੋਮੈਟਿਕ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get adminGeneralAutoRestart =>
      'ਅੱਪਡੇਟ ਲਾਗੂ ਕਰਨ ਲਈ ਆਟੋਮੈਟਿਕ ਰੀਸਟਾਰਟ ਕਰੋ';

  @override
  String get adminGeneralAutoRestartHelp =>
      'ਸਰਵਰ ਸਿਰਫ ਉਦੋਂ ਹੀ ਰੀਸਟਾਰਟ ਹੁੰਦਾ ਹੈ ਜਦੋਂ ਕੋਈ ਯੂਜ਼ਰ ਕਿਰਿਆਸ਼ੀਲ ਨਾ ਹੋਵੇ।';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'ਸਿਸਟਮ ਇਵੈਂਟ ਤੋਂ ਬਾਅਦ ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      '14 ਦਿਨਾਂ ਦੇ ਫ੍ਰੀ ਟ੍ਰਾਇਲ ਤੋਂ ਬਾਅਦ Emby Premiere ਦੀ ਲੋੜ ਹੈ';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby ਆਪਣੇ ਬੈਕਅੱਪ ਅਤੇ ਰੀਸਟੋਰ ਪਲੱਗਇਨ ਰਾਹੀਂ ਬੈਕਅੱਪ ਲੈਂਦਾ ਹੈ।';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'ਬੈਕਅੱਪ ਅਤੇ ਰੀਸਟੋਰ ਪਲੱਗਇਨ ਇੰਸਟਾਲ ਨਹੀਂ ਹੈ। ਇਸ ਸਰਵਰ ਦਾ ਬੈਕਅੱਪ ਲੈਣ ਲਈ ਇਸਨੂੰ ਪਲੱਗਇਨ ਕੈਟਾਲਾਗ ਤੋਂ ਇੰਸਟਾਲ ਕਰੋ।';

  @override
  String get adminEmbyBackupNow => 'ਹੁਣੇ ਬੈਕਅੱਪ ਲਓ';

  @override
  String get adminEmbyFullBackup => 'ਪੂਰਾ ਬੈਕਅੱਪ';

  @override
  String get adminEmbyLightBackups => 'ਡੇਟਾਬੇਸ ਬੈਕਅੱਪ';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name ਰੀਸਟੋਰ ਕਰਨਾ ਹੈ? ਇਹ ਇਸ ਸਰਵਰ ਦੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ, ਸੈਟਿੰਗਾਂ, ਯੂਜ਼ਰਾਂ ਅਤੇ ਪਾਸਵਰਡਾਂ ਨੂੰ ਬਦਲ ਦਿੰਦਾ ਹੈ, ਅਤੇ ਪੂਰਾ ਹੋਣ \'ਤੇ ਸਰਵਰ ਬੰਦ ਹੋ ਜਾਂਦਾ ਹੈ। ਤੁਹਾਨੂੰ ਇਸਨੂੰ ਖੁਦ ਦੁਬਾਰਾ ਸ਼ੁਰੂ ਕਰਨਾ ਪੈ ਸਕਦਾ ਹੈ।';
  }

  @override
  String get adminEmbyRestoreServerId => 'ਸਰਵਰ ID ਰੀਸਟੋਰ ਕਰੋ';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'ਜਦੋਂ ਤੁਸੀਂ ਇੱਕੋ ਬੈਕਅੱਪ ਨੂੰ ਇੱਕ ਤੋਂ ਵੱਧ ਸਰਵਰਾਂ \'ਤੇ ਰੀਸਟੋਰ ਕਰਦੇ ਹੋ, ਤਾਂ ਇਸਨੂੰ ਬੰਦ ਕਰੋ।';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'ਰੀਸਟੋਰ ਪੂਰਾ ਹੋ ਗਿਆ ਹੈ ਅਤੇ ਸਰਵਰ ਬੰਦ ਹੋ ਰਿਹਾ ਹੈ। ਜੇ ਇਹ ਆਪਣੇ ਆਪ ਰੀਸਟਾਰਟ ਨਾ ਹੋਵੇ, ਤਾਂ ਇਸਨੂੰ ਦੁਬਾਰਾ ਸ਼ੁਰੂ ਕਰੋ।';

  @override
  String get adminHiddenRemotely =>
      'ਰਿਮੋਟਲੀ ਕਨੈਕਟ ਹੋਣ \'ਤੇ ਲਾਗਿਨ ਸਕ੍ਰੀਨਾਂ ਤੋਂ ਲੁਕਾਓ';

  @override
  String get adminHiddenFromUnusedDevices =>
      'ਉਨ੍ਹਾਂ ਡਿਵਾਈਸਾਂ ਦੀਆਂ ਲਾਗਿਨ ਸਕ੍ਰੀਨਾਂ ਤੋਂ ਲੁਕਾਓ ਜਿਨ੍ਹਾਂ \'ਤੇ ਉਨ੍ਹਾਂ ਨੇ ਕਦੇ ਸਾਈਨ ਇਨ ਨਹੀਂ ਕੀਤਾ';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'ਇਹ ਸੀਮਾ ਤੈਅ ਕਰਦਾ ਹੈ ਕਿ ਇਹ ਯੂਜ਼ਰ ਇੱਕ ਸਮੇਂ ਵਿੱਚ ਕਿੰਨੀਆਂ ਵੀਡੀਓ ਚਲਾ ਸਕਦਾ ਹੈ।';

  @override
  String get adminUnlimited => 'ਅਸੀਮਿਤ';

  @override
  String get adminAutoRemoteQuality => 'ਆਟੋ ਰਿਮੋਟ ਗੁਣਵੱਤਾ (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'ਜਦੋਂ ਪਲੇਅਰ ਆਟੋ ਗੁਣਵੱਤਾ \'ਤੇ ਸੈੱਟ ਹੋਵੇ ਤਾਂ ਰਿਮੋਟ ਤੌਰ \'ਤੇ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ. ਇਸਦਾ ਪਤਾ ਲਗਾਉਣ ਲਈ ਖਾਲੀ ਛੱਡੋ.';

  @override
  String get adminAllowCameraUpload => 'ਕੈਮਰਾ ਅਪਲੋਡ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminAllowSubtitleDownloading =>
      'ਸਬਟਾਈਟਲ ਡਾਊਨਲੋਡ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminAllowMediaConversion => 'ਮੀਡੀਆ ਕਨਵਰਜ਼ਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminAllowSyncTranscoding =>
      'ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੀ ਲੋੜ ਵਾਲੇ ਡਾਊਨਲੋਡਾਂ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminAllowSharingPersonalItems =>
      'ਹੋਰ ਯੂਜ਼ਰਾਂ ਨਾਲ ਪਲੇਲਿਸਟਾਂ ਸਾਂਝੀਆਂ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminAllowPreferenceAccess =>
      'ਆਪਣਾ ਪਾਸਵਰਡ ਅਤੇ ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ ਬਦਲਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminTagMode => 'ਟੈਗ ਮੋਡ';

  @override
  String get adminEmbyConnect => 'Emby ਕਨੈਕਟ';

  @override
  String get adminEmbyConnectUser => 'Emby Connect ਯੂਜ਼ਰਨੇਮ ਜਾਂ ਈਮੇਲ';

  @override
  String get adminEmbyConnectHelp =>
      'ਇਸ ਨਾਲ ਇਹ ਯੂਜ਼ਰ ਸਰਵਰ ਦਾ ਪਤਾ ਜਾਣੇ ਬਿਨਾਂ ਕਿਸੇ ਵੀ Emby ਐਪ ਤੋਂ ਸਾਈਨ ਇਨ ਕਰ ਸਕਦਾ ਹੈ.';

  @override
  String get adminEmbyConnectLink => 'ਲਿੰਕ ਕਰੋ';

  @override
  String get adminEmbyConnectUnlink => 'ਅਣਲਿੰਕ ਕਰੋ';

  @override
  String get adminEmbyConnectLinked => 'Emby Connect ਨਾਲ ਲਿੰਕ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminEmbyConnectPending =>
      'ਸੱਦਾ ਭੇਜਿਆ ਗਿਆ. ਉਨ੍ਹਾਂ ਦੇ ਸਵੀਕਾਰ ਕਰਨ \'ਤੇ ਲਿੰਕ ਬਣ ਜਾਵੇਗਾ.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect ਲਿੰਕ ਹਟਾਇਆ ਗਿਆ';

  @override
  String get adminEmbyConnectNotFound =>
      'ਉਸ ਯੂਜ਼ਰਨੇਮ ਜਾਂ ਈਮੇਲ ਵਾਲਾ ਕੋਈ Emby Connect ਖਾਤਾ ਨਹੀਂ ਹੈ.';

  @override
  String get adminLibImportPlaylists => 'ਪਲੇਲਿਸਟ ਫਾਈਲਾਂ ਇੰਪੋਰਟ ਕਰੋ';

  @override
  String get adminLibExcludeFromSearch => 'ਗਲੋਬਲ ਖੋਜ ਤੋਂ ਬਾਹਰ ਰੱਖੋ';

  @override
  String get adminLibForcedSubtitlesOnly => 'ਸਿਰਫ ਫੋਰਸਡ ਸਬਟਾਈਟਲ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get adminLibImportCollections =>
      'ਮੈਟਾਡੇਟਾ ਡਾਊਨਲੋਡਰਾਂ ਤੋਂ ਸੰਗ੍ਰਹਿ ਇੰਪੋਰਟ ਕਰੋ';

  @override
  String get adminLibThumbnailInterval => 'ਪ੍ਰੀਵਿਊ ਥੰਬਨੇਲ ਅੰਤਰਾਲ';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'ਹਰ $count ਸਕਿੰਟ';
  }

  @override
  String get adminLibThumbnailAtChapters => 'ਚੈਪਟਰ ਮਾਰਕਰਾਂ \'ਤੇ';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'ਪ੍ਰੀਵਿਊ ਥੰਬਨੇਲ ਮੀਡੀਆ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕਰੋ';

  @override
  String get adminLibrarySectionMarkers => 'ਇੰਟਰੋ ਮਾਰਕਰ';

  @override
  String get adminLibIntroDetection => 'ਇੰਟਰੋ ਦਾ ਪਤਾ ਲਗਾਓ';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'ਲਾਈਬ੍ਰੇਰੀ ਸਕੈਨ ਦੌਰਾਨ ਇੰਟਰੋ ਦਾ ਪਤਾ ਲਗਾਓ';

  @override
  String get adminProviderEmbyGuide => 'Emby ਗਾਈਡ ਡੇਟਾ';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'ਕੋਈ ਲਾਈਨਅੱਪ ਚੁਣੋ. ਜੇਕਰ ਕੋਈ ਵੀ ਸੂਚੀਬੱਧ ਨਹੀਂ ਹੈ, ਤਾਂ ਪੋਸਟਲ ਕੋਡ ਦੀ ਜਾਂਚ ਕਰੋ. ਲਾਈਨਅੱਪਾਂ ਲਈ Emby Premiere ਦੀ ਲੋੜ ਹੈ.';

  @override
  String get adminLiveTvWakeServer => 'ਰਿਕਾਰਡਿੰਗਾਂ ਲਈ ਸਰਵਰ ਨੂੰ ਜਗਾਓ';

  @override
  String get adminDrawerLiveTvChannels => 'ਲਾਈਵ ਟੀਵੀ ਚੈਨਲ';

  @override
  String get adminPageDescLiveTvChannels =>
      'ਚੈਨਲਾਂ ਨੂੰ ਚਾਲੂ ਅਤੇ ਬੰਦ ਕਰੋ ਅਤੇ ਉਨ੍ਹਾਂ ਦਾ ਕ੍ਰਮ ਸੈੱਟ ਕਰੋ';

  @override
  String get adminLiveTvChannelsEmpty =>
      'ਅਜੇ ਕੋਈ ਚੈਨਲ ਨਹੀਂ ਹੈ. ਜਦੋਂ ਟਿਊਨਰ ਸੈੱਟਅੱਪ ਹੋ ਜਾਵੇਗਾ ਅਤੇ ਸਰਵਰ ਉਸਦੇ ਚੈਨਲ ਇੰਪੋਰਟ ਕਰ ਲਵੇਗਾ, ਤਾਂ ਉਹ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ.';

  @override
  String get adminTranscodingHwaAdvanced => 'ਉੱਨਤ';

  @override
  String get adminTranscodingHwaHelp =>
      'ਐਡਵਾਂਸਡ ਨਾਲ ਤੁਸੀਂ ਹਾਰਡਵੇਅਰ ਕੋਡੇਕ ਚੁਣ ਸਕਦੇ ਹੋ ਅਤੇ ਉਨ੍ਹਾਂ ਦਾ ਕ੍ਰਮ ਸੈੱਟ ਕਰ ਸਕਦੇ ਹੋ.';

  @override
  String get adminTranscodingHwDecoders => 'ਤਰਜੀਹੀ ਹਾਰਡਵੇਅਰ ਡੀਕੋਡਰ';

  @override
  String get adminTranscodingHwEncoders => 'ਤਰਜੀਹੀ ਹਾਰਡਵੇਅਰ ਐਨਕੋਡਰ';

  @override
  String get adminTranscodingTempPathHelp =>
      'ਉਹ ਥਾਂ ਜਿੱਥੇ ਟ੍ਰਾਂਸਕੋਡਰ ਆਪਣੀਆਂ ਕੰਮ ਵਾਲੀਆਂ ਫਾਈਲਾਂ ਰੱਖਦਾ ਹੈ. ਸਰਵਰ ਦਾ ਡੇਟਾ ਫੋਲਡਰ ਵਰਤਣ ਲਈ ਇਸਨੂੰ ਖਾਲੀ ਛੱਡੋ.';

  @override
  String get adminTranscodingThrottleHelp =>
      'CPU ਦੀ ਵਰਤੋਂ ਘਟਾਉਣ ਲਈ ਲੋੜੀਂਦਾ ਬਫਰ ਹੋਣ \'ਤੇ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਹੌਲੀ ਕਰ ਦਿੰਦਾ ਹੈ.';

  @override
  String get adminTranscodingDownmixHelp =>
      'ਆਡੀਓ ਡਾਊਨਮਿਕਸ ਹੋਣ \'ਤੇ ਆਵਾਜ਼ ਵਧਾਉਂਦਾ ਹੈ. 1 \'ਤੇ ਅਸਲ ਆਵਾਜ਼ ਰਹਿੰਦੀ ਹੈ.';

  @override
  String get adminTranscodingFontExtraction =>
      'ਮੌਕੇ \'ਤੇ ਫੋਂਟ ਕੱਢਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminTranscodingMaxResolution =>
      'ਵੱਧ ਤੋਂ ਵੱਧ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਰੈਜ਼ੋਲਿਊਸ਼ਨ';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'ਹਰ ਟ੍ਰਾਂਸਕੋਡ \'ਤੇ ਲਾਗੂ ਸੀਮਾ, ਭਾਵੇਂ ਐਪ ਕੋਈ ਵੀ ਗੁਣਵੱਤਾ ਮੰਗੇ.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'ਸਾਫਟਵੇਅਰ ਟ੍ਰਾਂਸਕੋਡਾਂ ਵਿੱਚ ਟੋਨ ਮੈਪਿੰਗ';

  @override
  String get adminTranscodingToneMapHardware =>
      'ਹਾਰਡਵੇਅਰ ਟ੍ਰਾਂਸਕੋਡਾਂ ਵਿੱਚ ਟੋਨ ਮੈਪਿੰਗ';

  @override
  String get adminTranscodingToneMapHelp =>
      'ਟ੍ਰਾਂਸਕੋਡ ਕਰਨ ਵੇਲੇ HDR ਵੀਡੀਓ ਨੂੰ ਮੱਧਮ ਅਤੇ ਫਿੱਕਾ ਦਿਖਣ ਤੋਂ ਬਚਾਉਂਦਾ ਹੈ.';

  @override
  String get adminNetworkingLocalAddress => 'ਲੋਕਲ IP ਪਤਾ';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'ਉਹ ਲੋਕਲ ਪਤਾ ਜੋ ਸਰਵਰ ਐਪਾਂ ਨੂੰ ਦਿੰਦਾ ਹੈ. ਆਟੋਮੈਟਿਕ ਪਤਾ ਲਗਾਉਣ ਲਈ ਇਸਨੂੰ ਖਾਲੀ ਛੱਡੋ.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS ਰਿਵਰਸ ਪ੍ਰੌਕਸੀ ਰਾਹੀਂ ਸੰਭਾਲਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get adminNetworkingExternalDomain => 'ਬਾਹਰੀ ਡੋਮੇਨ';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'ਰਿਮੋਟ ਕਨੈਕਸ਼ਨਾਂ ਲਈ ਪ੍ਰੋਟੋਕੋਲ ਜਾਂ ਪੋਰਟ ਤੋਂ ਬਿਨਾਂ ਕੋਈ ਡੋਮੇਨ ਜਾਂ ਡਾਇਨਾਮਿਕ DNS ਨਾਮ. ਕਸਟਮ ਸਰਟੀਫਿਕੇਟ ਲਈ ਇਸਦੀ ਲੋੜ ਹੁੰਦੀ ਹੈ.';

  @override
  String get adminNetworkingUpnp => 'ਆਟੋਮੈਟਿਕ ਪੋਰਟ ਮੈਪਿੰਗ ਚਾਲੂ ਕਰੋ';

  @override
  String get adminNetworkingUpnpHelp =>
      'UPnP ਨਾਲ ਪਬਲਿਕ ਪੋਰਟ ਨੂੰ ਲੋਕਲ ਪੋਰਟ ਨਾਲ ਮੈਪ ਕਰਨ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰਦਾ ਹੈ. ਕੁਝ ਰਾਊਟਰ ਇਸਦਾ ਸਮਰਥਨ ਨਹੀਂ ਕਰਦੇ.';

  @override
  String get adminNetworkingProxyHeaders =>
      'ਕਲਾਇੰਟ ਪਤਿਆਂ ਲਈ ਪ੍ਰੌਕਸੀ ਹੈੱਡਰ ਪੜ੍ਹੋ';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'ਹਰ ਕਲਾਇੰਟ ਦਾ ਪਤਾ ਲਗਾਉਣ ਲਈ X-Forwarded-For ਵਰਗੇ ਹੈੱਡਰਾਂ ਦੀ ਵਰਤੋਂ ਕਰਦਾ ਹੈ. ਇਸਨੂੰ ਸਿਰਫ ਰਿਵਰਸ ਪ੍ਰੌਕਸੀ ਦੇ ਪਿੱਛੇ ਹੋਣ \'ਤੇ ਹੀ ਚਾਲੂ ਕਰੋ.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'ਸਿਰਫ ਉਦੋਂ ਜਦੋਂ ਉਨ੍ਹਾਂ ਵਿੱਚ ਰਿਮੋਟ ਪਤੇ ਹੋਣ';

  @override
  String get adminNetworkingIpv4Only => 'ਬਾਹਰ ਜਾਣ ਵਾਲੀਆਂ ਬੇਨਤੀਆਂ ਲਈ IPv4 ਵਰਤੋ';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'ਉਸ ਸਮੇਂ ਲਈ ਜਦੋਂ ਮੈਟਾਡੇਟਾ ਪ੍ਰਦਾਤਾਵਾਂ ਅਤੇ ਹੋਰ ਸੇਵਾਵਾਂ ਤੱਕ IPv6 ਰਾਹੀਂ ਨਹੀਂ ਪਹੁੰਚਿਆ ਜਾ ਸਕਦਾ.';

  @override
  String get adminOnePerLine => 'ਹਰ ਲਾਈਨ ਵਿੱਚ ਇੱਕ';

  @override
  String get adminStreamingStreamLimit => 'ਵੱਧ ਤੋਂ ਵੱਧ ਇਕੱਠੀਆਂ ਵੀਡੀਓ ਸਟ੍ਰੀਮਾਂ';

  @override
  String get adminStreamingStreamLimitHelp =>
      'ਸਰਵਰ \'ਤੇ ਇੱਕੋ ਸਮੇਂ ਕਿੰਨੇ ਵੀਡੀਓ ਚੱਲ ਸਕਦੇ ਹਨ. 0 ਦਾ ਮਤਲਬ ਹੈ ਕੋਈ ਸੀਮਾ ਨਹੀਂ.';

  @override
  String get adminSyncJobsConversions => 'ਕਨਵਰਜ਼ਨ ਕੰਮ';

  @override
  String get adminSyncJobsDownloads => 'ਡਾਊਨਲੋਡ ਕੰਮ';

  @override
  String get adminSyncJobsEmpty => 'ਕੋਈ ਕੰਮ ਨਹੀਂ';

  @override
  String get adminSyncJobCancel => 'ਕੰਮ ਰੱਦ ਕਰੋ';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'ਕੀ $name ਨੂੰ ਰੱਦ ਕਰਕੇ ਸੂਚੀ ਵਿੱਚੋਂ ਹਟਾਉਣਾ ਹੈ?';
  }

  @override
  String get adminSyncJobConverting => 'ਕਨਵਰਟ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get adminSyncJobReady => 'ਟ੍ਰਾਂਸਫਰ ਲਈ ਤਿਆਰ';

  @override
  String get adminSyncJobTransferring => 'ਟ੍ਰਾਂਸਫਰ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get adminSyncJobCompletedWithError => 'ਗਲਤੀਆਂ ਨਾਲ ਪੂਰਾ ਹੋਇਆ';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਈਟਮਾਂ',
      one: '1 ਆਈਟਮ',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'ਡਾਟਾਬੇਸ';

  @override
  String get adminPageDescDatabase => 'ਕੈਸ਼ ਆਕਾਰ ਅਤੇ ਰੱਖ-ਰਖਾਅ';

  @override
  String get adminDatabaseWarning =>
      'ਇਹ ਐਡਵਾਂਸਡ ਵਿਕਲਪ ਹਨ. ਜਦੋਂ ਤੱਕ ਬਦਲਣ ਦਾ ਕੋਈ ਕਾਰਨ ਨਾ ਹੋਵੇ, ਇਨ੍ਹਾਂ ਨੂੰ ਡਿਫਾਲਟ \'ਤੇ ਹੀ ਰਹਿਣ ਦਿਓ.';

  @override
  String get adminDatabaseCacheSize => 'ਡੇਟਾਬੇਸ ਕੈਸ਼ ਆਕਾਰ (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'ਸਰਵਰ ਹਰ ਡੇਟਾਬੇਸ ਫਾਈਲ ਦਾ ਕਿੰਨਾ ਹਿੱਸਾ ਮੈਮਰੀ ਵਿੱਚ ਰੱਖਦਾ ਹੈ. ਵੱਧ ਰੱਖਣ ਨਾਲ ਸਰਵਰ ਤੇਜ਼ ਹੋ ਸਕਦਾ ਹੈ. ਇਹ ਮੁੜ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ ਲਾਗੂ ਹੁੰਦਾ ਹੈ.';

  @override
  String get adminDatabaseOptimize =>
      'ਸਰਵਰ ਬੰਦ ਹੋਣ \'ਤੇ ਡੇਟਾਬੇਸ ਨੂੰ ਔਪਟੀਮਾਈਜ਼ ਕਰੋ';

  @override
  String get adminDatabaseOptimizeHelp =>
      'ਆਮ ਤੌਰ \'ਤੇ ਇਹ ਕੁਝ ਨਹੀਂ ਕਰਦਾ, ਪਰ ਕਦੇ-ਕਦੇ ਅਜਿਹਾ ਵਿਸ਼ਲੇਸ਼ਣ ਚਲਾਉਂਦਾ ਹੈ ਜੋ ਸਰਵਰ ਦੀਆਂ ਕੁਐਰੀਆਂ ਵਿੱਚ ਮਦਦ ਕਰਦਾ ਹੈ. ਇਸ ਨਾਲ ਸਰਵਰ ਬੰਦ ਹੋਣ ਵਿੱਚ ਵੱਧ ਸਮਾਂ ਲੱਗ ਸਕਦਾ ਹੈ.';

  @override
  String get adminDatabaseAnalysisLimit => 'ਵਿਸ਼ਲੇਸ਼ਣ ਰੋਅ ਸੀਮਾ';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'ਔਪਟੀਮਾਈਜ਼ ਕਦਮ ਹਰ ਇੰਡੈਕਸ ਦੀਆਂ ਲਗਭਗ ਕਿੰਨੀਆਂ ਰੋਅ ਪੜ੍ਹਦਾ ਹੈ. ਵੱਧ ਰੋਅ ਬਿਹਤਰ ਕੰਮ ਕਰਦੀਆਂ ਹਨ, ਪਰ ਬੰਦ ਹੋਣ ਵਿੱਚ ਵੱਧ ਸਮਾਂ ਲੱਗ ਸਕਦਾ ਹੈ.';

  @override
  String get adminDatabaseVacuum =>
      'ਅਗਲੀ ਵਾਰ ਸ਼ੁਰੂ ਹੋਣ \'ਤੇ ਡੇਟਾਬੇਸ ਵੈਕਿਊਮ ਕਰੋ';

  @override
  String get adminDatabaseVacuumHelp =>
      'ਡੇਟਾਬੇਸ ਫਾਈਲ ਨੂੰ ਦੁਬਾਰਾ ਬਣਾਉਂਦਾ ਹੈ ਤਾਂ ਜੋ ਇਹ ਘੱਟੋ-ਘੱਟ ਥਾਂ ਲਵੇ, ਜਿਸ ਨਾਲ ਪ੍ਰਦਰਸ਼ਨ ਬਿਹਤਰ ਹੋ ਸਕਦਾ ਹੈ. ਇਸ ਦੌਰਾਨ ਸਰਵਰ ਦੀ ਵਰਤੋਂ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕਦੀ ਅਤੇ ਕੋਈ ਪ੍ਰਗਤੀ ਨਹੀਂ ਦਿਖਦੀ, ਇਸ ਲਈ ਇਸਨੂੰ ਜ਼ਬਰਦਸਤੀ ਬੰਦ ਨਾ ਕਰੋ. ਉਸ ਵਾਰ ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਇਹ ਆਪਣੇ ਆਪ ਮੁੜ ਬੰਦ ਹੋ ਜਾਂਦਾ ਹੈ.';

  @override
  String get adminDrawerCinemaIntros => 'ਸਿਨੇਮਾ ਇੰਟਰੋ';

  @override
  String get adminPageDescCinemaIntros => 'ਪਲੇਬੈਕ ਤੋਂ ਪਹਿਲਾਂ ਟ੍ਰੇਲਰ ਅਤੇ ਇੰਟਰੋ';

  @override
  String get adminCinemaIntrosPlayBefore => 'ਇਨ੍ਹਾਂ ਤੋਂ ਪਹਿਲਾਂ ਇੰਟਰੋ ਚਲਾਓ';

  @override
  String get adminCinemaIntrosUpcoming =>
      'ਨਵੀਆਂ ਅਤੇ ਆਉਣ ਵਾਲੀਆਂ ਫਿਲਮਾਂ ਦੇ ਟ੍ਰੇਲਰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminCinemaIntrosOlder => 'ਪੁਰਾਣੀਆਂ ਫਿਲਮਾਂ ਦੇ ਟ੍ਰੇਲਰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminCinemaIntrosLibrary =>
      'ਮੇਰੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ ਦੀਆਂ ਫਿਲਮਾਂ ਦੇ ਟ੍ਰੇਲਰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'ਇਸ ਲਈ ਲੋਕਲ ਟ੍ਰੇਲਰ ਸੈੱਟਅੱਪ ਕਰਨ ਦੀ ਲੋੜ ਹੈ.';

  @override
  String get adminCinemaIntrosCount => 'ਚਲਾਉਣ ਲਈ ਟ੍ਰੇਲਰਾਂ ਦੀ ਗਿਣਤੀ';

  @override
  String get adminCinemaIntrosParental => 'ਮਾਪਿਆਂ ਦਾ ਸਮਾਰਟ ਨਿਯੰਤਰਣ';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'ਸਿਰਫ ਉਹੀ ਟ੍ਰੇਲਰ ਚੁਣਦਾ ਹੈ ਜਿਨ੍ਹਾਂ ਦੀ ਰੇਟਿੰਗ ਦੇਖੀ ਜਾ ਰਹੀ ਸਮੱਗਰੀ ਦੇ ਬਰਾਬਰ ਜਾਂ ਉਸ ਤੋਂ ਘੱਟ ਹੋਵੇ.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'ਇੰਟਰੋ ਸਿਰਫ ਅਣਦੇਖੀ ਸਮੱਗਰੀ ਤੋਂ ਪਹਿਲਾਂ ਹੀ ਚਲਾਓ';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'ਸਿਰਫ ਦੇਖੀ ਜਾ ਰਹੀ ਸਮੱਗਰੀ ਨਾਲ ਮਿਲਦੇ-ਜੁਲਦੇ ਟ੍ਰੇਲਰ ਹੀ ਚਲਾਓ';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'ਸਾਂਝੀਆਂ ਸ਼ੈਲੀਆਂ, ਟੈਗਾਂ, ਸਟੂਡੀਓ ਅਤੇ ਹੋਰ ਜਾਣਕਾਰੀ ਦੇ ਆਧਾਰ \'ਤੇ.';

  @override
  String get adminCinemaIntrosCustom => 'ਕਸਟਮ ਇੰਟਰੋ';

  @override
  String get adminCinemaIntrosCustomPath => 'ਕਸਟਮ ਇੰਟਰੋ ਫੋਲਡਰ';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'ਵੀਡੀਓ ਵਾਲਾ ਇੱਕ ਫੋਲਡਰ. ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਇੱਕ ਬੇਤਰਤੀਬੇ ਢੰਗ ਨਾਲ ਚੁਣਿਆ ਜਾਂਦਾ ਹੈ ਅਤੇ ਟ੍ਰੇਲਰਾਂ ਤੋਂ ਬਾਅਦ ਚੱਲਦਾ ਹੈ.';

  @override
  String get adminCinemaIntrosCodecPath => 'ਕੋਡੇਕ ਇੰਟਰੋ ਫੋਲਡਰ';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'ਵੀਡੀਓ ਵਾਲਾ ਇੱਕ ਫੋਲਡਰ. ਜਿਸ ਵੀਡੀਓ ਦੇ ਫਾਈਲ ਨਾਮ ਨਾਲ ਵੀਡੀਓ ਕੋਡੇਕ, ਆਡੀਓ ਕੋਡੇਕ, ਆਡੀਓ ਪ੍ਰੋਫਾਈਲ ਜਾਂ ਕੋਈ ਟੈਗ ਮੇਲ ਖਾਂਦਾ ਹੈ, ਉਹ ਮੁੱਖ ਫੀਚਰ ਤੋਂ ਪਹਿਲਾਂ ਚੱਲਦਾ ਹੈ.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To ਅਤੇ DLNA ਸਰਵਰ';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To ਚਾਲੂ ਕਰੋ';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby ਤੁਹਾਡੇ ਨੈੱਟਵਰਕ \'ਤੇ ਡਿਵਾਈਸ ਲੱਭ ਸਕਦਾ ਹੈ ਅਤੇ ਉਨ੍ਹਾਂ ਨੂੰ ਰਿਮੋਟ ਤੌਰ \'ਤੇ ਕੰਟਰੋਲ ਕਰ ਸਕਦਾ ਹੈ.';

  @override
  String get adminDlnaServer => 'DLNA ਸਰਵਰ ਚਾਲੂ ਕਰੋ';

  @override
  String get adminDlnaServerHelp =>
      'ਇਸ ਨਾਲ ਸਰਵਰ DLNA ਡਿਵਾਈਸਾਂ \'ਤੇ ਮੀਡੀਆ ਸਟ੍ਰੀਮ ਕਰ ਸਕਦਾ ਹੈ.';

  @override
  String get adminDlnaDefaultUser => 'ਡਿਫਾਲਟ ਯੂਜ਼ਰ';

  @override
  String get adminDlnaDefaultUserHelp =>
      'ਕਨੈਕਟ ਕੀਤੇ ਡਿਵਾਈਸ ਕਿਸ ਦੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ ਦੇਖਣਗੇ. ਡਿਵਾਈਸ ਪ੍ਰੋਫਾਈਲ ਇਸਨੂੰ ਓਵਰਰਾਈਡ ਕਰ ਸਕਦਾ ਹੈ.';

  @override
  String get adminDlnaDebugLog => 'DLNA ਡੀਬੱਗ ਲੌਗਿੰਗ ਚਾਲੂ ਕਰੋ';

  @override
  String get adminDlnaDebugLogHelp =>
      'ਇਸ ਨਾਲ ਵੱਡੀਆਂ ਲੌਗ ਫਾਈਲਾਂ ਬਣਦੀਆਂ ਹਨ. ਇਸਨੂੰ ਸਿਰਫ ਸਮੱਸਿਆ ਦਾ ਹੱਲ ਕਰਦੇ ਸਮੇਂ ਹੀ ਚਾਲੂ ਕਰੋ.';

  @override
  String get adminDrawerCameraUpload => 'ਕੈਮਰਾ ਅਪਲੋਡ';

  @override
  String get adminPageDescCameraUpload =>
      'ਫੋਨਾਂ ਦੀਆਂ ਫੋਟੋਆਂ ਸੁਰੱਖਿਅਤ ਕਰਨ ਦੀ ਥਾਂ';

  @override
  String get adminCameraUploadPath => 'ਕੈਮਰਾ ਅਪਲੋਡ ਫੋਲਡਰ';

  @override
  String get adminCameraUploadPathHelp =>
      'ਡਿਫਾਲਟ ਫੋਲਡਰ ਵਰਤਣ ਲਈ ਇਸਨੂੰ ਖਾਲੀ ਛੱਡੋ. ਕਸਟਮ ਫੋਲਡਰ ਨੂੰ ਲਾਈਬ੍ਰੇਰੀ ਵਜੋਂ ਵੀ ਸ਼ਾਮਲ ਕਰਨਾ ਜ਼ਰੂਰੀ ਹੈ.';

  @override
  String get adminCameraUploadSubfolders => 'ਹਰ ਡਿਵਾਈਸ ਲਈ ਇੱਕ ਸਬ-ਫੋਲਡਰ ਬਣਾਓ';

  @override
  String get adminDrawerConversions => 'ਕਨਵਰਜ਼ਨ';

  @override
  String get adminPageDescConversions => 'ਕਨਵਰਟ ਕੀਤਾ ਮੀਡੀਆ ਅਤੇ ਡਾਊਨਲੋਡ';

  @override
  String get adminConversionsTempPath => 'ਅਸਥਾਈ ਫਾਈਲ ਫੋਲਡਰ';

  @override
  String get adminConversionsTempPathHelp =>
      'ਉਹ ਥਾਂ ਜਿੱਥੇ ਕਨਵਰਟ ਹੁੰਦੇ ਸਮੇਂ ਮੀਡੀਆ ਰੱਖਿਆ ਜਾਂਦਾ ਹੈ.';

  @override
  String get adminConversionsFullSpeed => 'ਪੂਰੀ ਗਤੀ \'ਤੇ ਕਨਵਰਟ ਕਰੋ';

  @override
  String get adminConversionsFullSpeedHelp =>
      'ਲੋਡ ਘੱਟ ਰੱਖਣ ਲਈ ਕਨਵਰਜ਼ਨ ਡਿਫਾਲਟ ਤੌਰ \'ਤੇ ਹੌਲੀ ਚਲਦੇ ਹਨ.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'ਲਾਇਸੰਸ ਸਥਿਤੀ ਅਤੇ ਕੁੰਜੀ';

  @override
  String get adminPremiereActive => 'ਇਸ ਸਰਵਰ \'ਤੇ Premiere ਕਿਰਿਆਸ਼ੀਲ ਹੈ.';

  @override
  String get adminPremiereInactive =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਕੋਈ Premiere ਕੁੰਜੀ ਨਹੀਂ ਹੈ.';

  @override
  String get adminPremiereKeyInvalid =>
      'ਇੱਕ ਕੁੰਜੀ ਸੈੱਟ ਹੈ ਪਰ ਕਿਰਿਆਸ਼ੀਲ ਨਹੀਂ ਹੈ. ਹੋ ਸਕਦਾ ਹੈ ਕਿ ਇਹ ਗਲਤ ਟਾਈਪ ਕੀਤੀ ਗਈ ਹੋਵੇ ਜਾਂ ਇਸ ਦੀ ਮਿਆਦ ਪੁੱਗ ਗਈ ਹੋਵੇ.';

  @override
  String get adminPremiereCurrentKey => 'ਮੌਜੂਦਾ ਕੁੰਜੀ';

  @override
  String get adminPremiereNewKey => 'ਨਵੀਂ ਕੁੰਜੀ';

  @override
  String get adminPremiereNewKeyHint =>
      'ਆਪਣੀ Emby Premiere ਈਮੇਲ ਤੋਂ ਕੁੰਜੀ ਪੇਸਟ ਕਰੋ.';

  @override
  String get adminPremiereSaveKey => 'ਕੁੰਜੀ ਸੁਰੱਖਿਅਤ ਕਰੋ';

  @override
  String get adminPremiereRemoveKey => 'ਕੁੰਜੀ ਹਟਾਓ';

  @override
  String get adminPremiereKeyRejected =>
      'Emby ਨੇ ਕੁੰਜੀ ਸੁਰੱਖਿਅਤ ਕਰ ਲਈ ਪਰ ਇਸ ਨੂੰ ਸਵੀਕਾਰ ਨਹੀਂ ਕੀਤਾ.';

  @override
  String get adminPremiereLoadFailed => 'Premiere ਸਥਿਤੀ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀ';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere ਲੋੜੀਂਦਾ ਹੈ';

  @override
  String get embyPremiereRequiredBody =>
      'ਇਸ ਲਈ ਸਰਵਰ \'ਤੇ ਕਿਰਿਆਸ਼ੀਲ Emby Premiere ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਦੀ ਲੋੜ ਹੈ.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'ਇਸ ਲਈ ਕਿਰਿਆਸ਼ੀਲ Emby Premiere ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਦੀ ਲੋੜ ਹੈ. Emby ਇਸ ਸੈਟਿੰਗ ਨੂੰ ਸੁਰੱਖਿਅਤ ਰੱਖਦਾ ਹੈ ਪਰ Premiere ਦੇ ਕਿਰਿਆਸ਼ੀਲ ਹੋਣ ਤੱਕ ਇਸ ਦੀ ਵਰਤੋਂ ਨਹੀਂ ਕਰੇਗਾ.';

  @override
  String get embyPremiereLearnMore => 'ਹੋਰ ਜਾਣੋ';

  @override
  String get embyPremiereSaveAnyway => 'ਫਿਰ ਵੀ ਸੁਰੱਖਿਅਤ ਕਰੋ';

  @override
  String get embyPremiereEnterKey => 'ਕੁੰਜੀ ਦਰਜ ਕਰੋ';

  @override
  String get adminPremiereNote =>
      'Emby Premiere ਦੀ ਲੋੜ ਹੈ. ਸਰਵਰ ਇਸ ਸੈਟਿੰਗ ਨੂੰ ਸੁਰੱਖਿਅਤ ਰੱਖਦਾ ਹੈ ਪਰ Premiere ਦੇ ਕਿਰਿਆਸ਼ੀਲ ਹੋਣ ਤੱਕ ਇਸ ਦੀ ਵਰਤੋਂ ਨਹੀਂ ਕਰੇਗਾ.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'ਵਿਅਕਤੀ';

  @override
  String get adminExternalIdTypeArtist => 'ਕਲਾਕਾਰ';

  @override
  String get adminExternalIdTypeAlbumArtist => 'ਐਲਬਮ ਕਲਾਕਾਰ';

  @override
  String get adminExternalIdTypeOtherArtist => 'ਹੋਰ ਕਲਾਕਾਰ';

  @override
  String get adminExternalIdTypeReleaseGroup => 'ਰਿਲੀਜ਼ ਗਰੁੱਪ';

  @override
  String get adminExternalIdTypeBook => 'ਕਿਤਾਬ';

  @override
  String get adminPlaybackHwAccelWarning =>
      'ਕੁਝ ਸਿਸਟਮਾਂ \'ਤੇ ਹਾਰਡਵੇਅਰ ਐਕਸਲਰੇਸ਼ਨ ਅਸਥਿਰ ਹੋ ਸਕਦੀ ਹੈ. ਆਪਰੇਟਿੰਗ ਸਿਸਟਮ ਅਤੇ ਵੀਡੀਓ ਡਰਾਈਵਰਾਂ ਨੂੰ ਅੱਪ ਟੂ ਡੇਟ ਰੱਖੋ, ਅਤੇ ਜੇ ਵੀਡੀਓ ਚੱਲਣਾ ਬੰਦ ਹੋ ਜਾਵੇ ਤਾਂ ਇਸ ਨੂੰ ਵਾਪਸ \"ਕੋਈ ਨਹੀਂ\" \'ਤੇ ਸੈੱਟ ਕਰੋ.';

  @override
  String get adminLibMetadataChangeHelp =>
      'ਮੈਟਾਡਾਟਾ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਬਦਲਾਅ ਨਵੀਂ ਸਮੱਗਰੀ \'ਤੇ ਲਾਗੂ ਹੁੰਦੇ ਹਨ. ਮੌਜੂਦਾ ਸਮੱਗਰੀ ਨੂੰ ਅੱਪਡੇਟ ਕਰਨ ਲਈ, ਇਸ ਨੂੰ ਇਸ ਦੇ ਵੇਰਵਾ ਪੰਨੇ ਤੋਂ ਤਾਜ਼ਾ ਕਰੋ ਜਾਂ ਲਾਈਬ੍ਰੇਰੀ ਨੂੰ ਤਾਜ਼ਾ ਕਰੋ.';

  @override
  String get adminLibFetcherSettings => 'ਫੈਚਰ ਸੈਟਿੰਗਾਂ';

  @override
  String adminLibImageOptionsTitle(String type) {
    return '$type ਲਈ ਚਿੱਤਰ ਵਿਕਲਪ';
  }

  @override
  String get adminLibFetchImages => 'ਚਿੱਤਰ ਪ੍ਰਾਪਤ ਕਰੋ';

  @override
  String get adminLibMaxBackdrops =>
      'ਪ੍ਰਤੀ ਆਈਟਮ ਬੈਕਡ੍ਰੌਪਾਂ ਦੀ ਵੱਧ ਤੋਂ ਵੱਧ ਗਿਣਤੀ';

  @override
  String get adminLibMinBackdropWidth => 'ਘੱਟੋ-ਘੱਟ ਬੈਕਡ੍ਰੌਪ ਡਾਊਨਲੋਡ ਚੌੜਾਈ';

  @override
  String get adminImageTypeArt => 'ਕਲੀਅਰਆਰਟ';

  @override
  String get adminImageTypeBox => 'ਬਾਕਸ';

  @override
  String get adminImageTypeBoxRear => 'ਬਾਕਸ (ਪਿੱਛੇ)';

  @override
  String get adminImageTypeDisc => 'ਡਿਸਕ';

  @override
  String get adminImageTypeMenu => 'ਮੀਨੂ';

  @override
  String get adminActivityMediaDetails => 'ਮੀਡੀਆ ਵੇਰਵੇ';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'ਜਿਵੇਂ 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'ਮੂਲ ਭਾਸ਼ਾ';

  @override
  String get adminMetadataFieldDateAdded => 'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ';

  @override
  String get adminMetadataFieldArtists => 'ਕਲਾਕਾਰ';

  @override
  String get adminMetadataFieldAlbumArtists => 'ਐਲਬਮ ਕਲਾਕਾਰ';

  @override
  String get adminMetadataFieldAlbum => 'ਐਲਬਮ';

  @override
  String get adminMetadataFieldSeriesName => 'ਸੀਰੀਜ਼ ਦਾ ਨਾਮ';

  @override
  String get adminMetadataFieldEpisodeNumber => 'ਐਪੀਸੋਡ ਨੰਬਰ';

  @override
  String get adminMetadataFieldSeasonNumber => 'ਸੀਜ਼ਨ ਨੰਬਰ';

  @override
  String get adminMetadataFieldTrackNumber => 'ਟ੍ਰੈਕ ਨੰਬਰ';

  @override
  String get adminMetadataFieldDiscNumber => 'ਡਿਸਕ ਨੰਬਰ';

  @override
  String get adminMetadataFieldAirTime => 'ਪ੍ਰਸਾਰਣ ਸਮਾਂ';

  @override
  String get adminMetadataFieldRuntime => 'ਚੱਲਣ ਦਾ ਸਮਾਂ (ਮਿੰਟਾਂ ਵਿੱਚ)';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'ਜਨਮ ਸਥਾਨ';

  @override
  String get adminMetadataFieldBirthDate => 'ਜਨਮ ਮਿਤੀ';

  @override
  String get adminMetadataFieldBirthYear => 'ਜਨਮ ਸਾਲ';

  @override
  String get adminMetadataFieldDeathDate => 'ਮੌਤ ਦੀ ਮਿਤੀ';

  @override
  String get adminMetadataFieldAspectRatio => 'ਮੂਲ ਆਸਪੈਕਟ ਰੇਸ਼ੋ';

  @override
  String get adminMetadataFieldAirsBeforeSeason =>
      'ਇਸ ਸੀਜ਼ਨ ਤੋਂ ਪਹਿਲਾਂ ਪ੍ਰਸਾਰਿਤ';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'ਇਸ ਸੀਜ਼ਨ ਤੋਂ ਬਾਅਦ ਪ੍ਰਸਾਰਿਤ';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'ਇਸ ਐਪੀਸੋਡ ਤੋਂ ਪਹਿਲਾਂ ਪ੍ਰਸਾਰਿਤ';

  @override
  String get adminMetadataNamesHelp => 'ਕਈ ਨਾਮਾਂ ਨੂੰ ਸੈਮੀਕੋਲਨ ਨਾਲ ਵੱਖ ਕਰੋ.';

  @override
  String get adminMetadataSectionRatings => 'ਰੇਟਿੰਗ';

  @override
  String get adminMetadataItemLocked =>
      'ਇਸ ਆਈਟਮ ਦਾ ਮੈਟਾਡਾਟਾ ਲਾਕ ਹੈ. ਇਸ ਦੀ ਪਛਾਣ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ ਇਸ ਨੂੰ ਅਨਲਾਕ ਕਰੋ.';

  @override
  String get adminMetadataNameOrIdRequired => 'ਕੋਈ ਨਾਮ ਜਾਂ ਬਾਹਰੀ ID ਦਰਜ ਕਰੋ.';

  @override
  String get adminLibMetadataReaders => 'ਮੈਟਾਡਾਟਾ ਰੀਡਰ';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'ਮਿਲਦੀਆਂ-ਜੁਲਦੀਆਂ ਆਈਟਮਾਂ ਦੇ ਪ੍ਰਦਾਤਾ: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'ਮੀਡੀਆ ਸੈਗਮੈਂਟ ਪ੍ਰਦਾਤਾ';

  @override
  String get adminLibEnableLibrary => 'ਲਾਈਬ੍ਰੇਰੀ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminLibEnableLibraryHelp =>
      'ਲਾਈਬ੍ਰੇਰੀ ਨੂੰ ਅਸਮਰੱਥ ਕਰਨ ਨਾਲ ਇਹ ਸਾਰੇ ਯੂਜ਼ਰ ਦ੍ਰਿਸ਼ਾਂ ਤੋਂ ਲੁਕ ਜਾਂਦੀ ਹੈ.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'ਗੀਤਾਂ ਦੇ ਬੋਲ ਮੀਡੀਆ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕਰੋ';

  @override
  String get adminLibUseCustomTagDelimiters => 'ਕਸਟਮ ਟੈਗ ਡੀਲਿਮੀਟਰ ਵਰਤੋ';

  @override
  String get adminLibCustomTagDelimiters => 'ਕਸਟਮ ਟੈਗ ਡੀਲਿਮੀਟਰ';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'ਟੈਗਾਂ ਨੂੰ ਵੱਖ ਕਰਨ ਵਾਲੇ ਡੀਲਿਮੀਟਰ ਵਜੋਂ ਵਰਤੇ ਜਾਣ ਵਾਲੇ ਅੱਖਰ.';

  @override
  String get adminLibDelimiterWhitelist => 'ਡੀਲਿਮੀਟਰ ਵ੍ਹਾਈਟਲਿਸਟ';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'ਟੈਗ ਵੰਡ ਤੋਂ ਬਾਹਰ ਰੱਖੀਆਂ ਜਾਣ ਵਾਲੀਆਂ ਆਈਟਮਾਂ, ਹਰ ਲਾਈਨ ਵਿੱਚ ਇੱਕ.';

  @override
  String get adminLibDownloadLanguages => 'ਡਾਊਨਲੋਡ ਭਾਸ਼ਾਵਾਂ';

  @override
  String get adminLibraryFolderRequired =>
      'ਇਸ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਘੱਟੋ-ਘੱਟ ਇੱਕ ਫੋਲਡਰ ਸ਼ਾਮਲ ਕਰੋ.';

  @override
  String get adminRenameLibraryWarning =>
      'ਲਾਈਬ੍ਰੇਰੀ ਦਾ ਨਾਮ ਬਦਲਣ ਨਾਲ ਇਸ ਦਾ ਸਾਰਾ ਮੈਟਾਡਾਟਾ ਖਤਮ ਹੋ ਜਾਂਦਾ ਹੈ. ਸਾਵਧਾਨੀ ਨਾਲ ਅੱਗੇ ਵਧੋ.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'ਕੀ ਤੁਸੀਂ \"$name\" ਲਾਈਬ੍ਰੇਰੀ ਹਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ? ਡਿਸਕ \'ਤੇ ਮੌਜੂਦ ਫਾਈਲਾਂ ਮਿਟਾਈਆਂ ਨਹੀਂ ਜਾਂਦੀਆਂ.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'ਇਹ ਮੀਡੀਆ ਟਿਕਾਣੇ ਲਾਈਬ੍ਰੇਰੀ ਤੋਂ ਹਟਾ ਦਿੱਤੇ ਜਾਣਗੇ:';

  @override
  String get adminRefreshMode => 'ਤਾਜ਼ਾ ਕਰਨ ਦਾ ਮੋਡ';

  @override
  String get adminRefreshModeScan => 'ਨਵੀਆਂ ਅਤੇ ਅੱਪਡੇਟ ਹੋਈਆਂ ਫਾਈਲਾਂ ਸਕੈਨ ਕਰੋ';

  @override
  String get adminRefreshModeMissing => 'ਗੁੰਮ ਮੈਟਾਡਾਟਾ ਦੀ ਖੋਜ ਕਰੋ';

  @override
  String get adminReplaceTrickplayImages => 'ਮੌਜੂਦਾ ਟ੍ਰਿਕਪਲੇਅ ਚਿੱਤਰ ਬਦਲੋ';

  @override
  String get adminRefreshDialogHelp =>
      'ਮੈਟਾਡਾਟਾ ਡੈਸ਼ਬੋਰਡ ਵਿੱਚ ਸਮਰੱਥ ਸੈਟਿੰਗਾਂ ਅਤੇ ਇੰਟਰਨੈੱਟ ਸੇਵਾਵਾਂ ਦੇ ਆਧਾਰ \'ਤੇ ਤਾਜ਼ਾ ਕੀਤਾ ਜਾਂਦਾ ਹੈ.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$total ਵਿੱਚੋਂ $shown';
  }

  @override
  String get adminLiveTvTabSources => 'ਟਿਊਨਰ ਅਤੇ ਗਾਈਡ';

  @override
  String get adminLiveTvTabRecordings => 'ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String get adminLiveTvAddTuner => 'ਟਿਊਨਰ ਡਿਵਾਈਸ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminLiveTvEditTuner => 'ਟਿਊਨਰ ਡਿਵਾਈਸ ਸੰਪਾਦਿਤ ਕਰੋ';

  @override
  String get adminLiveTvTunerType => 'ਟਿਊਨਰ ਦੀ ਕਿਸਮ';

  @override
  String get adminLiveTvDetectDevices => 'ਮੇਰੇ ਡਿਵਾਈਸ ਲੱਭੋ';

  @override
  String get adminLiveTvNoNewDevices => 'ਕੋਈ ਨਵਾਂ ਡਿਵਾਈਸ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get adminLiveTvDrmNote => 'DRM ਵਾਲੇ ਚੈਨਲ ਇੰਪੋਰਟ ਨਹੀਂ ਕੀਤੇ ਜਾਣਗੇ.';

  @override
  String get adminLiveTvTunerSaved => 'ਟਿਊਨਰ ਸੁਰੱਖਿਅਤ ਹੋ ਗਿਆ';

  @override
  String get adminLiveTvDeleteTuner => 'ਟਿਊਨਰ ਡਿਵਾਈਸ ਮਿਟਾਓ';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਇਸ ਟਿਊਨਰ ਡਿਵਾਈਸ ਨੂੰ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get adminLiveTvDeleteProvider => 'ਗਾਈਡ ਪ੍ਰਦਾਤਾ ਮਿਟਾਓ';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਇਸ ਗਾਈਡ ਪ੍ਰਦਾਤਾ ਨੂੰ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get adminLiveTvProviderSaved => 'ਗਾਈਡ ਪ੍ਰਦਾਤਾ ਸੁਰੱਖਿਅਤ ਹੋ ਗਿਆ';

  @override
  String get adminLiveTvAddProvider => 'ਪ੍ਰਦਾਤਾ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminLiveTvRefreshGuide => 'ਗਾਈਡ ਡਾਟਾ ਤਾਜ਼ਾ ਕਰੋ';

  @override
  String get adminLiveTvMapChannels => 'ਚੈਨਲ ਮੈਪ ਕਰੋ';

  @override
  String get adminLiveTvNoTunerChannels => 'ਕੋਈ ਟਿਊਨਰ ਚੈਨਲ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV ਫਾਈਲ ਦਾ ਪਾਥ ਜਾਂ URL. ਸਰਵਰ ਇਸ ਨੂੰ ਪੜ੍ਹਦਾ ਹੈ ਅਤੇ ਅੱਪਡੇਟਾਂ ਲਈ ਇਸ ਦੀ ਜਾਂਚ ਕਰਦਾ ਹੈ. ਫਾਈਲ ਬਣਾਉਣ ਅਤੇ ਅੱਪਡੇਟ ਕਰਨ ਦੀ ਜ਼ਿੰਮੇਵਾਰੀ ਤੁਹਾਡੀ ਹੈ.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return '$url \'ਤੇ ਖਾਤਾ ਬਣਾਓ';
  }

  @override
  String get adminLiveTvSdSignIn => 'ਸਾਈਨ ਇਨ';

  @override
  String get adminLiveTvSdLineup => 'ਲਾਈਨਅੱਪ';

  @override
  String get adminLiveTvSdSelectLineup =>
      'ਇੱਕ ਲਾਈਨਅੱਪ ਚੁਣੋ. ਜੇ ਕੋਈ ਵੀ ਸੂਚੀਬੱਧ ਨਹੀਂ ਹੈ, ਤਾਂ ਆਪਣਾ ਯੂਜ਼ਰਨੇਮ, ਪਾਸਵਰਡ ਅਤੇ ਪੋਸਟਲ ਕੋਡ ਚੈੱਕ ਕਰੋ.';

  @override
  String get adminLiveTvGuideDays =>
      'ਡਾਊਨਲੋਡ ਕਰਨ ਲਈ ਗਾਈਡ ਡਾਟਾ ਦੇ ਦਿਨਾਂ ਦੀ ਗਿਣਤੀ';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'ਜ਼ਿਆਦਾ ਦਿਨ ਤੁਹਾਨੂੰ ਹੋਰ ਅੱਗੇ ਦੀ ਸਮਾਂ-ਸੂਚੀ ਬਣਾਉਣ ਅਤੇ ਵੱਧ ਸੂਚੀਆਂ ਦੇਖਣ ਦਿੰਦੇ ਹਨ, ਪਰ ਡਾਊਨਲੋਡ ਨੂੰ ਜ਼ਿਆਦਾ ਸਮਾਂ ਲੱਗਦਾ ਹੈ. \"ਆਟੋਮੈਟਿਕ\" ਚੈਨਲਾਂ ਦੀ ਗਿਣਤੀ ਦੇ ਆਧਾਰ \'ਤੇ ਇੱਕ ਮੁੱਲ ਚੁਣਦਾ ਹੈ.';

  @override
  String get adminLiveTvRecordingPath => 'ਡਿਫਾਲਟ ਰਿਕਾਰਡਿੰਗ ਪਾਥ';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'ਉਹ ਥਾਂ ਜਿੱਥੇ ਰਿਕਾਰਡਿੰਗਾਂ ਸੁਰੱਖਿਅਤ ਕੀਤੀਆਂ ਜਾਂਦੀਆਂ ਹਨ. ਜੇ ਖਾਲੀ ਹੋਵੇ, ਤਾਂ ਸਰਵਰ ਦਾ ਪ੍ਰੋਗਰਾਮ ਡਾਟਾ ਫੋਲਡਰ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ.';

  @override
  String get adminLiveTvStartWhenPossible => 'ਸੰਭਵ ਹੋਣ \'ਤੇ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get adminLiveTvStopWhenPossible => 'ਸੰਭਵ ਹੋਣ \'ਤੇ ਰੋਕੋ';

  @override
  String get adminLiveTvMinutesBefore => 'ਮਿੰਟ ਪਹਿਲਾਂ';

  @override
  String get adminLiveTvMinutesAfter => 'ਮਿੰਟ ਬਾਅਦ';

  @override
  String get adminLiveTvSectionGuide => 'ਗਾਈਡ ਡਾਟਾ';

  @override
  String get adminLiveTvSectionDefaultRecording => 'ਡਿਫਾਲਟ ਰਿਕਾਰਡਿੰਗ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminLiveTvSectionMetadata => 'ਰਿਕਾਰਡਿੰਗ ਮੈਟਾਡਾਟਾ';

  @override
  String adminUserLastActivity(String time) {
    return 'ਆਖਰੀ ਗਤੀਵਿਧੀ $time';
  }

  @override
  String get adminCurrentPassword => 'ਮੌਜੂਦਾ ਪਾਸਵਰਡ';

  @override
  String get adminChannelAccess => 'ਚੈਨਲ ਪਹੁੰਚ';

  @override
  String get adminDeviceAccess => 'ਡਿਵਾਈਸ ਪਹੁੰਚ';

  @override
  String get adminDeleteFromAllLibraries => 'ਸਾਰੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ';

  @override
  String get adminUserDisabledBanner =>
      'ਇਹ ਯੂਜ਼ਰ ਅਸਮਰੱਥ ਹੈ. ਉਸ ਨੂੰ ਦੁਬਾਰਾ ਸਾਈਨ ਇਨ ਕਰਨ ਦੇਣ ਲਈ ਇਜਾਜ਼ਤਾਂ ਹੇਠ \"ਅਸਮਰੱਥ\" ਬੰਦ ਕਰੋ.';

  @override
  String get adminNewPasswordEmpty => 'ਨਵਾਂ ਪਾਸਵਰਡ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';

  @override
  String get adminScheduleStartBeforeEnd =>
      'ਸ਼ੁਰੂਆਤੀ ਸਮਾਂ ਸਮਾਪਤੀ ਸਮੇਂ ਤੋਂ ਪਹਿਲਾਂ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get adminDashboardAlerts => 'ਚੇਤਾਵਨੀਆਂ';

  @override
  String get adminSessionGoHome => 'ਹੋਮ ਸਕ੍ਰੀਨ \'ਤੇ ਜਾਓ';

  @override
  String get adminPlayMethodRemux => 'ਰੀਮਕਸਿੰਗ';

  @override
  String get adminPlayMethodDirectStream => 'ਡਾਇਰੈਕਟ ਸਟ੍ਰੀਮਿੰਗ';

  @override
  String get adminPlayMethodDirectPlay => 'ਡਾਇਰੈਕਟ ਪਲੇਅ';

  @override
  String get adminLogLevelTrace => 'ਟ੍ਰੇਸ';

  @override
  String get adminLogLevelDebug => 'ਡੀਬੱਗ';

  @override
  String get adminLogLevelInformation => 'ਜਾਣਕਾਰੀ';

  @override
  String get adminLogLevelWarning => 'ਚੇਤਾਵਨੀ';

  @override
  String get adminLogLevelError => 'ਗਲਤੀ';

  @override
  String get adminLogLevelCritical => 'ਗੰਭੀਰ';

  @override
  String get adminLogLevelNone => 'ਕੋਈ ਨਹੀਂ';

  @override
  String get adminActivityAllUsers => 'ਸਾਰੇ ਯੂਜ਼ਰ';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'ਆਖਰੀ ਵਾਰ $time ਚੱਲਿਆ, $duration ਲੱਗੇ.';
  }

  @override
  String get adminTaskResultFailed => 'ਅਸਫਲ';

  @override
  String get adminTaskResultCancelled => 'ਰੱਦ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminTaskResultAborted => 'ਸਰਵਰ ਬੰਦ ਹੋਣ ਕਰਕੇ ਰੋਕਿਆ ਗਿਆ';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds ਸਕਿੰਟ';
  }

  @override
  String get adminDeleteTaskTrigger => 'ਟਾਸਕ ਟ੍ਰਿਗਰ ਮਿਟਾਓ';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਇਹ ਟਾਸਕ ਟ੍ਰਿਗਰ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'ਹਰ $minutes ਮਿੰਟ';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'ਹਰ $hours ਘੰਟੇ';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes ਮਿੰਟ';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours ਘੰਟੇ';
  }

  @override
  String get adminTimeLimitHours => 'ਸਮਾਂ ਸੀਮਾ (ਘੰਟੇ)';

  @override
  String get adminTranscodingDecodingFor =>
      'ਇਨ੍ਹਾਂ ਲਈ ਹਾਰਡਵੇਅਰ ਡੀਕੋਡਿੰਗ ਚਾਲੂ ਕਰੋ';

  @override
  String get adminTranscodingThreadCountHelp =>
      'ਟ੍ਰਾਂਸਕੋਡ ਲਈ ਵਰਤੇ ਜਾ ਸਕਣ ਵਾਲੇ ਵੱਧ ਤੋਂ ਵੱਧ ਥ੍ਰੈੱਡ. ਘੱਟ ਥ੍ਰੈੱਡ CPU ਦੀ ਵਰਤੋਂ ਘਟਾਉਂਦੇ ਹਨ, ਪਰ ਨਿਰਵਿਘਨ ਪਲੇਬੈਕ ਲਈ ਬਹੁਤ ਹੌਲੀ ਹੋ ਸਕਦੇ ਹਨ.';

  @override
  String get adminTranscodingThreadMax => 'ਵੱਧ ਤੋਂ ਵੱਧ';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg ਪਾਥ';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'ਉਹ FFmpeg ਜੋ ਸਰਵਰ ਚਲਾਉਂਦਾ ਹੈ. ਇਹ ਸਰਵਰ \'ਤੇ ਸੈੱਟ ਕੀਤਾ ਜਾਂਦਾ ਹੈ, ਇੱਥੇ ਨਹੀਂ.';

  @override
  String get adminTranscodingAudioSeek => 'ਆਡੀਓ ਸੀਕ ਰਣਨੀਤੀ';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'HLS ਸਟ੍ਰੀਮ ਵਿੱਚ ਅੱਗੇ-ਪਿੱਛੇ (ਸੀਕ) ਕਰਨ \'ਤੇ ਸਰਵਰ ਆਡੀਓ ਨੂੰ ਕਿਵੇਂ ਸੰਭਾਲਦਾ ਹੈ.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'ਕਾਪੀ ਕੀਤੇ ਆਡੀਓ ਨੂੰ ਟ੍ਰਿਮ ਕਰੋ';

  @override
  String get adminTranscodingTranscodeAudio => 'ਆਡੀਓ ਟ੍ਰਾਂਸਕੋਡ ਕਰੋ';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'ਆਡੀਓਬੁੱਕ ਜਾਰੀ ਰੱਖਣ ਲਈ ਘੱਟੋ-ਘੱਟ ਸਮਾਂ (ਮਿੰਟ)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'ਇਸ ਸਮੇਂ ਤੋਂ ਪਹਿਲਾਂ ਰੋਕੀਆਂ ਗਈਆਂ ਆਡੀਓਬੁੱਕਾਂ ਅਣਸੁਣੀਆਂ ਮੰਨੀਆਂ ਜਾਂਦੀਆਂ ਹਨ.';

  @override
  String get adminResumeAudiobookRemaining => 'ਆਡੀਓਬੁੱਕ ਜਾਰੀ ਰੱਖਣ ਲਈ ਬਾਕੀ ਮਿੰਟ';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'ਇਸ ਤੋਂ ਘੱਟ ਮਿੰਟ ਬਾਕੀ ਰਹਿਣ \'ਤੇ ਰੋਕੀਆਂ ਗਈਆਂ ਆਡੀਓਬੁੱਕਾਂ ਸੁਣੀਆਂ ਹੋਈਆਂ ਮੰਨੀਆਂ ਜਾਂਦੀਆਂ ਹਨ.';

  @override
  String get adminBrandingSplashSection => 'ਸਪਲੈਸ਼ ਸਕ੍ਰੀਨ';

  @override
  String get adminBrandingSectionWebClient => 'ਵੈੱਬ ਕਲਾਇੰਟ';

  @override
  String get adminBrandingSplashSizeHint =>
      'ਕਸਟਮ ਤਸਵੀਰਾਂ 16x9 ਅਨੁਪਾਤ ਵਿੱਚ ਅਤੇ ਘੱਟੋ-ਘੱਟ 1920x1080 ਆਕਾਰ ਦੀਆਂ ਹੋਣੀਆਂ ਚਾਹੀਦੀਆਂ ਹਨ.';

  @override
  String get adminNetworkingSectionServerAddress => 'ਸਰਵਰ ਪਤੇ ਦੀਆਂ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS ਸੈਟਿੰਗਾਂ';

  @override
  String get adminNetworkingSectionRemoteAccess => 'ਰਿਮੋਟ ਪਹੁੰਚ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP ਪ੍ਰੋਟੋਕੋਲ';

  @override
  String get adminNetworkingSectionDiscovery => 'ਨੈੱਟਵਰਕ ਡਿਸਕਵਰੀ';

  @override
  String get adminNetworkingSectionFirewall => 'ਫਾਇਰਵਾਲ ਅਤੇ ਪ੍ਰੌਕਸੀ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminNetworkingLocalHttpPort => 'ਸਥਾਨਕ HTTP ਪੋਰਟ ਨੰਬਰ';

  @override
  String get adminNetworkingLocalHttpPortHelp => 'HTTP ਸਰਵਰ ਲਈ TCP ਪੋਰਟ ਨੰਬਰ.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'HTTPS ਪੋਰਟ \'ਤੇ ਸੁਣੋ. ਇਸ ਦੇ ਲਾਗੂ ਹੋਣ ਲਈ ਇੱਕ ਵੈਧ ਸਰਟੀਫਿਕੇਟ ਸੈੱਟ ਹੋਣਾ ਵੀ ਜ਼ਰੂਰੀ ਹੈ.';

  @override
  String get adminNetworkingLocalHttpsPort => 'ਸਥਾਨਕ HTTPS ਪੋਰਟ ਨੰਬਰ';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS ਸਰਵਰ ਲਈ TCP ਪੋਰਟ ਨੰਬਰ.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'ਸਰਵਰ URL ਵਿੱਚ ਇੱਕ ਸਬਡਾਇਰੈਕਟਰੀ ਸ਼ਾਮਲ ਕਰਦਾ ਹੈ, ਉਦਾਹਰਨ ਲਈ https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'ਸਥਾਨਕ ਨੈੱਟਵਰਕ ਪਤੇ ਨਾਲ ਜੋੜੋ';

  @override
  String get adminNetworkingBindAddressHelp =>
      'HTTP ਸਰਵਰ ਦੇ ਸਥਾਨਕ IP ਪਤੇ ਨੂੰ ਬਦਲਦਾ ਹੈ. ਸਾਰੇ ਪਤਿਆਂ ਨਾਲ ਜੋੜਨ ਲਈ ਇਸ ਨੂੰ ਖਾਲੀ ਛੱਡੋ. ਬਦਲਾਅ ਲਈ ਰੀਸਟਾਰਟ ਕਰਨਾ ਪਵੇਗਾ.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'ਬੈਂਡਵਿਡਥ ਅਤੇ ਰਿਮੋਟ ਪਹੁੰਚ ਸੀਮਾਵਾਂ ਲਈ ਸਥਾਨਕ ਮੰਨੇ ਜਾਣ ਵਾਲੇ ਨੈੱਟਵਰਕਾਂ ਦੇ IP ਪਤੇ ਜਾਂ IP/netmask ਐਂਟਰੀਆਂ. ਸਾਰੇ RFC1918 ਪਤਿਆਂ ਨੂੰ ਸਥਾਨਕ ਮੰਨਣ ਲਈ ਇਸ ਨੂੰ ਖਾਲੀ ਛੱਡੋ.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'ਇਸ ਸਰਵਰ ਦੇ ਅੱਗੇ ਮੌਜੂਦ ਪ੍ਰੌਕਸੀਆਂ ਦੇ IP ਪਤੇ ਜਾਂ ਹੋਸਟ ਨਾਮ. X-Forwarded-For ਹੈਡਰ ਪੜ੍ਹਨ ਲਈ ਜ਼ਰੂਰੀ ਹੈ. ਬਦਲਾਅ ਲਈ ਰੀਸਟਾਰਟ ਕਰਨਾ ਪਵੇਗਾ.';

  @override
  String get adminNetworkingCustomCertPath => 'ਕਸਟਮ SSL ਸਰਟੀਫਿਕੇਟ ਪਾਥ';

  @override
  String get adminNetworkingCertPathHelp =>
      'ਕਸਟਮ ਡੋਮੇਨ \'ਤੇ TLS ਲਈ, ਸਰਟੀਫਿਕੇਟ ਅਤੇ ਨਿੱਜੀ ਕੁੰਜੀ ਵਾਲੀ PKCS #12 ਫਾਈਲ ਦਾ ਪਾਥ.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'ਜੇ ਤੁਹਾਡੇ ਸਰਟੀਫਿਕੇਟ ਨੂੰ ਪਾਸਵਰਡ ਦੀ ਲੋੜ ਹੈ ਤਾਂ ਇਸ ਨੂੰ ਦਰਜ ਕਰੋ.';

  @override
  String get adminNetworkingAllowRemote =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਰਿਮੋਟ ਕਨੈਕਸ਼ਨਾਂ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'ਬੰਦ ਹੋਣ \'ਤੇ, ਸਾਰੇ ਰਿਮੋਟ ਕਨੈਕਸ਼ਨ ਬਲੌਕ ਹੋ ਜਾਂਦੇ ਹਨ.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'ਰਿਮੋਟ ਨੈੱਟਵਰਕਾਂ ਦੇ IP ਪਤੇ ਜਾਂ IP/netmask ਐਂਟਰੀਆਂ. ਹਰ ਰਿਮੋਟ ਪਤੇ ਦੀ ਇਜਾਜ਼ਤ ਦੇਣ ਲਈ ਇਸ ਨੂੰ ਖਾਲੀ ਛੱਡੋ.';

  @override
  String get adminNetworkingRemoteIpFilterMode => 'ਰਿਮੋਟ IP ਪਤਾ ਫਿਲਟਰ ਮੋਡ';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'ਸਥਾਨਕ HTTP ਪੋਰਟ ਨਾਲ ਮੈਪ ਕੀਤਾ ਪਬਲਿਕ ਪੋਰਟ.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'ਸਥਾਨਕ HTTPS ਪੋਰਟ ਨਾਲ ਮੈਪ ਕੀਤਾ ਪਬਲਿਕ ਪੋਰਟ.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'ਆਟੋ ਡਿਸਕਵਰੀ ਚਾਲੂ ਕਰੋ';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'ਐਪਾਂ ਨੂੰ UDP ਪੋਰਟ 7359 \'ਤੇ ਇਹ ਸਰਵਰ ਲੱਭਣ ਦਿੰਦਾ ਹੈ.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'ਅੰਦਰੂਨੀ ਅਤੇ ਬਾਹਰੀ ਪਹੁੰਚ ਲਈ ਇੱਕੋ ਪ੍ਰਕਾਸ਼ਿਤ ਸਰਵਰ URI ਵਰਤੋ';

  @override
  String get adminNetworkingPublishedUri => 'ਪ੍ਰਕਾਸ਼ਿਤ ਸਰਵਰ URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'ਇੰਟਰਫੇਸ ਜਾਂ ਕਲਾਇੰਟ IP ਪਤੇ ਦੇ ਆਧਾਰ \'ਤੇ ਸਰਵਰ ਵੱਲੋਂ ਦਿੱਤੇ ਜਾਣ ਵਾਲੇ URI ਨੂੰ ਬਦਲਦਾ ਹੈ.';

  @override
  String get adminNetworkingInternalUri => 'ਅੰਦਰੂਨੀ URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'ਅੰਦਰੂਨੀ ਪਹੁੰਚ ਲਈ ਪ੍ਰਕਾਸ਼ਿਤ ਸਰਵਰ URI.';

  @override
  String get adminNetworkingExternalUri => 'ਬਾਹਰੀ URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'ਬਾਹਰੀ ਪਹੁੰਚ ਲਈ ਪ੍ਰਕਾਸ਼ਿਤ ਸਰਵਰ URI.';

  @override
  String get adminNetworkingOtherPublishedUris => 'ਹੋਰ ਪ੍ਰਕਾਸ਼ਿਤ URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'ਕਿਸੇ ਇੱਕ ਸਬਨੈੱਟ ਜਾਂ ਇੰਟਰਫੇਸ ਲਈ URI, subnet=URI ਦੇ ਰੂਪ ਵਿੱਚ ਲਿਖੇ.';

  @override
  String get adminBackupsHelp =>
      'ਆਪਣੇ ਸਰਵਰ ਦੇ ਸਨੈਪਸ਼ਾਟ ਬਣਾਓ ਅਤੇ ਰੀਸਟੋਰ ਕਰੋ. ਇਨ੍ਹਾਂ ਵਿੱਚ ਡੇਟਾਬੇਸ, ਮੈਟਾਡੇਟਾ, ਸਬਟਾਈਟਲ ਅਤੇ ਟ੍ਰਿਕਪਲੇਅ ਤਸਵੀਰਾਂ ਸ਼ਾਮਲ ਹੋ ਸਕਦੀਆਂ ਹਨ.';

  @override
  String get adminBackupDisclaimer =>
      'ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਦੇ ਆਕਾਰ ਦੇ ਹਿਸਾਬ ਨਾਲ, ਬੈਕਅੱਪ ਵਿੱਚ ਕੁਝ ਸਮਾਂ ਲੱਗ ਸਕਦਾ ਹੈ.';

  @override
  String get adminBackupTasksWarningTitle => 'ਨਿਰਧਾਰਤ ਟਾਸਕ ਚੱਲ ਰਹੇ ਹਨ';

  @override
  String get adminBackupTasksWarning =>
      'ਬੈਕਅੱਪ ਬਣਾਉਣ ਤੋਂ ਪਹਿਲਾਂ ਇਨ੍ਹਾਂ ਟਾਸਕਾਂ ਨੂੰ ਰੋਕੋ ਜਾਂ ਇਨ੍ਹਾਂ ਦੇ ਪੂਰੇ ਹੋਣ ਦੀ ਉਡੀਕ ਕਰੋ.';

  @override
  String get adminBackupArchiveNotFound =>
      'ਸਰਵਰ ਨੂੰ ਇਹ ਬੈਕਅੱਪ ਆਰਕਾਈਵ ਨਹੀਂ ਮਿਲਿਆ.';

  @override
  String get adminRestoreInProgress => 'ਰੀਸਟੋਰ ਜਾਰੀ ਹੈ';

  @override
  String get adminRestoreWaitingForServer =>
      'ਸਰਵਰ ਦੇ ਵਾਪਸ ਆਉਣ ਦੀ ਉਡੀਕ ਕੀਤੀ ਜਾ ਰਹੀ ਹੈ.';

  @override
  String get adminRestoreSucceeded => 'ਰੀਸਟੋਰ ਪੂਰਾ ਹੋਇਆ';

  @override
  String get adminLogWatch => 'ਦੇਖੋ';

  @override
  String get adminLogStopWatching => 'ਦੇਖਣਾ ਬੰਦ ਕਰੋ';

  @override
  String get adminPluginInstallConfirmTitle =>
      'ਪਲੱਗਇਨ ਇੰਸਟਾਲੇਸ਼ਨ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get adminPluginInstallDisclaimer =>
      'ਕਿਸੇ ਤੀਜੀ ਧਿਰ ਦਾ ਪਲੱਗਇਨ ਇੰਸਟਾਲ ਕਰਨਾ ਜੋਖਮ ਭਰਿਆ ਹੋ ਸਕਦਾ ਹੈ. ਇਸ ਵਿੱਚ ਅਸਥਿਰ ਜਾਂ ਨੁਕਸਾਨਦੇਹ ਕੋਡ ਹੋ ਸਕਦਾ ਹੈ, ਅਤੇ ਇਹ ਕਿਸੇ ਵੀ ਸਮੇਂ ਬਦਲ ਸਕਦਾ ਹੈ. ਸਿਰਫ ਉਨ੍ਹਾਂ ਲੇਖਕਾਂ ਦੇ ਪਲੱਗਇਨ ਹੀ ਇੰਸਟਾਲ ਕਰੋ ਜਿਨ੍ਹਾਂ \'ਤੇ ਤੁਸੀਂ ਭਰੋਸਾ ਕਰਦੇ ਹੋ, ਅਤੇ ਜਾਣੋ ਕਿ ਉਹ ਕੀ ਕਰ ਸਕਦੇ ਹਨ, ਜਿਵੇਂ ਕਿ ਬਾਹਰੀ ਸੇਵਾਵਾਂ ਨਾਲ ਸੰਪਰਕ ਕਰਨਾ, ਲਾਈਬ੍ਰੇਰੀ ਸਕੈਨ ਹੌਲੀ ਕਰਨਾ ਜਾਂ ਬੈਕਗ੍ਰਾਊਂਡ ਵਿੱਚ ਵਾਧੂ ਕੰਮ ਜੋੜਨਾ.';

  @override
  String get adminGroupOverview => 'ਸੰਖੇਪ ਜਾਣਕਾਰੀ';

  @override
  String get adminGroupLibrary => 'ਲਾਇਬ੍ਰੇਰੀ';

  @override
  String get adminGroupPlayback => 'ਪਲੇਬੈਕ';

  @override
  String get adminGroupPeople => 'ਲੋਕ';

  @override
  String get adminGroupSystem => 'ਸਿਸਟਮ';

  @override
  String get adminAreasLabel => 'ਐਡਮਿਨ ਖੇਤਰ';

  @override
  String get adminPagesLabel => 'ਪੰਨੇ';

  @override
  String get adminPageDescDashboard => 'ਸਰਵਰ ਸਥਿਤੀ, ਸੈਸ਼ਨ ਅਤੇ ਤਾਜ਼ਾ ਗਤੀਵਿਧੀ';

  @override
  String get adminPageDescAnalytics => 'ਲਾਈਬ੍ਰੇਰੀ ਆਕਾਰ, ਕੋਡੈਕ ਅਤੇ ਫਾਰਮੈਟ';

  @override
  String get adminPageDescActivity => 'ਸਰਵਰ \'ਤੇ ਹੋਈ ਹਰ ਗਤੀਵਿਧੀ';

  @override
  String get adminPageDescTasks => 'ਸਕੈਨ, ਸਫਾਈ ਅਤੇ ਉਨ੍ਹਾਂ ਦੇ ਟ੍ਰਿਗਰ';

  @override
  String get adminPageDescLibraries => 'ਫੋਲਡਰ, ਸਕੈਨਰ ਅਤੇ ਮੈਟਾਡੇਟਾ ਫੈਚਰ';

  @override
  String get adminPageDescDisplay =>
      'ਲਾਈਬ੍ਰੇਰੀਆਂ ਯੂਜ਼ਰਾਂ ਨੂੰ ਕਿਵੇਂ ਦਿਖਾਈ ਦਿੰਦੀਆਂ ਹਨ';

  @override
  String get adminPageDescMetadata => 'ਡਿਫਾਲਟ ਭਾਸ਼ਾ, ਦੇਸ਼ ਅਤੇ ਤਸਵੀਰਾਂ';

  @override
  String get adminPageDescNfo => 'Kodi NFO ਪੜ੍ਹਨਾ ਅਤੇ ਸੁਰੱਖਿਅਤ ਕਰਨਾ';

  @override
  String get adminPageDescLiveTv => 'ਟਿਊਨਰ, ਗਾਈਡ ਡੇਟਾ ਅਤੇ ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String get adminPageDescTranscoding =>
      'ਹਾਰਡਵੇਅਰ ਐਕਸਲਰੇਸ਼ਨ, ਐਨਕੋਡਰ, ਟੋਨ ਮੈਪਿੰਗ';

  @override
  String get adminPageDescResume =>
      'ਆਈਟਮਾਂ ਕਦੋਂ ਸ਼ੁਰੂ ਕੀਤੀਆਂ ਜਾਂ ਦੇਖੀਆਂ ਹੋਈਆਂ ਮੰਨੀਆਂ ਜਾਣ';

  @override
  String get adminPageDescStreaming => 'ਰਿਮੋਟ ਬਿਟਰੇਟ ਸੀਮਾ';

  @override
  String get adminPageDescTrickplay => 'ਸੀਕ ਝਲਕ ਥੰਬਨੇਲ';

  @override
  String get adminPageDescUsers => 'ਖਾਤੇ, ਪਹੁੰਚ ਅਤੇ ਮਾਪਿਆਂ ਦੇ ਨਿਯੰਤਰਣ';

  @override
  String get adminPageDescDevices => 'ਸਾਈਨ ਇਨ ਕੀਤੇ ਡਿਵਾਈਸ ਅਤੇ ਉਨ੍ਹਾਂ ਦੇ ਨਾਮ';

  @override
  String get adminPageDescApiKeys => 'ਐਪਾਂ ਅਤੇ ਸਕ੍ਰਿਪਟਾਂ ਲਈ ਕੁੰਜੀਆਂ';

  @override
  String get adminPageDescSettings => 'ਸਰਵਰ ਨਾਮ, ਭਾਸ਼ਾ, ਪਾਥ, ਪ੍ਰਦਰਸ਼ਨ';

  @override
  String get adminPageDescBranding => 'ਲਾਗਿਨ ਸੁਨੇਹਾ, ਕਸਟਮ CSS, ਸਪਲੈਸ਼ ਸਕ੍ਰੀਨ';

  @override
  String get adminPageDescNetworking => 'ਪੋਰਟ, HTTPS, LAN ਅਤੇ ਰਿਮੋਟ ਪਹੁੰਚ';

  @override
  String get adminPageDescPlugins => 'ਇੰਸਟਾਲ ਕੀਤੇ ਪਲੱਗਇਨ ਅਤੇ ਕੈਟਾਲਾਗ';

  @override
  String get adminPageDescRepositories => 'ਪਲੱਗਇਨ ਕਿੱਥੋਂ ਆਉਂਦੇ ਹਨ';

  @override
  String get adminPageDescBackups => 'ਸਰਵਰ ਬੈਕਅੱਪ ਬਣਾਓ ਅਤੇ ਰੀਸਟੋਰ ਕਰੋ';

  @override
  String get adminPageDescLogs => 'ਸਰਵਰ ਲੌਗ ਫਾਈਲਾਂ';

  @override
  String adminSearchSettingsHint(int count) {
    return '$count ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਖੋਜ ਕਰੋ';
  }

  @override
  String get adminSearchNoResults => 'ਕੋਈ ਸੈਟਿੰਗ ਮੇਲ ਨਹੀਂ ਖਾਂਦੀ';

  @override
  String get adminSearchClear => 'ਖੋਜ ਸਾਫ ਕਰੋ';

  @override
  String get adminUnsavedChanges => 'ਸੁਰੱਖਿਅਤ ਨਾ ਕੀਤੇ ਬਦਲਾਅ';

  @override
  String get adminDiscard => 'ਛੱਡ ਦਿਓ';

  @override
  String get adminLeaveTitle => 'ਸੁਰੱਖਿਅਤ ਨਾ ਕੀਤੇ ਬਦਲਾਅ ਛੱਡਣੇ ਹਨ?';

  @override
  String get adminLeaveMessage =>
      'ਇਸ ਪੰਨੇ \'ਤੇ ਕੀਤੇ ਬਦਲਾਅ ਅਜੇ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਕੀਤੇ ਗਏ.';

  @override
  String get adminKeepEditing => 'ਸੰਪਾਦਨ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get adminDashboardLoadFailed => 'ਡੈਸ਼ਬੋਰਡ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminMediaOverview => 'ਮੀਡੀਆ ਸੰਖੇਪ ਜਾਣਕਾਰੀ';

  @override
  String get adminMediaTotalsError => 'ਸਰਵਰ ਮੀਡੀਆ ਕੁੱਲ ਲੋਡ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ।';

  @override
  String get adminMediaOverviewSubtitle =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਕਿੰਨੀ ਸਮੱਗਰੀ ਹੈ ਇਸ ਬਾਰੇ ਤੁਰੰਤ ਪੜ੍ਹੋ।';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'ਪਲੱਗਇਨ ਅੱਪਡੇਟ ਉਪਲਬਧ: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'ਮੁੜ-ਚਾਲੂ ਦੀ ਲੋੜ ਵਾਲੇ ਪਲੱਗਇਨ: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'ਅਸਫਲ ਨਿਰਧਾਰਿਤ ਕਾਰਜ: $count';
  }

  @override
  String get analyticsMediaDistribution => 'ਮੀਡੀਆ ਵੰਡ';

  @override
  String get analyticsVideoCodecs => 'ਵੀਡੀਓ ਕੋਡੈਕਸ';

  @override
  String get analyticsAudioCodecs => 'ਆਡੀਓ ਕੋਡੈਕਸ';

  @override
  String get analyticsContainers => 'ਕੰਟੇਨਰ';

  @override
  String get analyticsTopGenres => 'ਪ੍ਰਮੁੱਖ ਸ਼ੈਲੀਆਂ';

  @override
  String get analyticsReleaseYears => 'ਰੀਲੀਜ਼ ਦੇ ਸਾਲ';

  @override
  String get analyticsContentRatings => 'ਸਮੱਗਰੀ ਰੇਟਿੰਗ';

  @override
  String get analyticsRuntimeBuckets => 'ਰਨਟਾਈਮ ਬਾਲਟੀਆਂ';

  @override
  String get analyticsFileFormats => 'ਫਾਈਲ ਫਾਰਮੈਟ';

  @override
  String get analyticsNoData => 'ਕੋਈ ਡਾਟਾ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get adminServerInfo => 'ਸਰਵਰ ਜਾਣਕਾਰੀ';

  @override
  String get adminRestartPending => 'ਬਕਾਇਆ ਮੁੜ-ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get adminServerPaths => 'ਸਰਵਰ ਮਾਰਗ';

  @override
  String get adminServerActions => 'ਸਰਵਰ ਕਾਰਵਾਈਆਂ';

  @override
  String get adminRestartServer => 'ਸਰਵਰ ਰੀਸਟਾਰਟ ਕਰੋ';

  @override
  String get adminShutdownServer => 'ਬੰਦ ਸਰਵਰ';

  @override
  String get adminLibraryScanStarted => 'ਲਾਇਬ੍ਰੇਰੀ ਸਕੈਨ ਸ਼ੁਰੂ ਹੋਇਆ';

  @override
  String errorGeneric(String error) {
    return 'ਗਲਤੀ: $error';
  }

  @override
  String get adminServerRebootInProgress => 'ਸਰਵਰ ਰੀਬੂਟ ਪ੍ਰਗਤੀ ਵਿੱਚ ਹੈ';

  @override
  String get adminServerRebootMessage =>
      'ਸਰਵਰ ਰੀਬੂਟ ਪ੍ਰਗਤੀ ਵਿੱਚ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਚਾਲੂ ਕਰੋ Moonfin';

  @override
  String get adminActiveSessions => 'ਕਿਰਿਆਸ਼ੀਲ ਸੈਸ਼ਨ';

  @override
  String get adminSessionsLoadFailed => 'ਸੈਸ਼ਨਾਂ ਨੂੰ ਲੋਡ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get adminNoActiveSessions => 'ਕੋਈ ਕਿਰਿਆਸ਼ੀਲ ਸੈਸ਼ਨ ਨਹੀਂ';

  @override
  String get adminRecentActivity => 'ਹਾਲੀਆ ਗਤੀਵਿਧੀ';

  @override
  String get adminNoRecentActivity => 'ਕੋਈ ਹਾਲੀਆ ਸਰਗਰਮੀ ਨਹੀਂ';

  @override
  String adminCommandFailed(String error) {
    return 'ਕਮਾਂਡ ਅਸਫਲ: $error';
  }

  @override
  String get adminSendMessage => 'ਸੁਨੇਹਾ ਭੇਜੋ';

  @override
  String get adminMessageTextHint => 'ਸੁਨੇਹਾ ਟੈਕਸਟ';

  @override
  String get adminSetVolume => 'ਵਾਲੀਅਮ ਸੈੱਟ ਕਰੋ';

  @override
  String get sessionPrev => 'ਪਿਛਲਾ';

  @override
  String get sessionRewind => 'ਰੀਵਾਈਂਡ';

  @override
  String get sessionForward => 'ਅੱਗੇ';

  @override
  String get sessionNext => 'ਅਗਲਾ';

  @override
  String get sessionVolumeDown => 'ਵੋਲ -';

  @override
  String get sessionVolumeUp => 'ਵੋਲ +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'ਹੁਣ ਚੱਲ ਰਿਹਾ ਹੈ';

  @override
  String get volume => 'ਵਾਲੀਅਮ';

  @override
  String get actions => 'ਕਾਰਵਾਈਆਂ';

  @override
  String get videoCodec => 'ਵੀਡੀਓ ਕੋਡੇਕ';

  @override
  String get audioCodec => 'ਆਡੀਓ ਕੋਡੇਕ';

  @override
  String get hwAccel => 'HW ਐਕਸਲ';

  @override
  String get completion => 'ਸੰਪੂਰਨਤਾ';

  @override
  String get adminClearDates => 'ਤਾਰੀਖਾਂ ਨੂੰ ਸਾਫ਼ ਕਰੋ';

  @override
  String get adminActivitySeverityAll => 'ਸਾਰੀਆਂ ਗੰਭੀਰਤਾਵਾਂ';

  @override
  String get adminActivityDateRange => 'ਮਿਤੀ ਰੇਂਜ';

  @override
  String adminActivityLoadFailed(String error) {
    return 'ਗਤੀਵਿਧੀ ਲੌਗ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminNoActivityEntries => 'ਕੋਈ ਗਤੀਵਿਧੀ ਇੰਦਰਾਜ਼ ਨਹੀਂ';

  @override
  String get adminEditDeviceName => 'ਡਿਵਾਈਸ ਦਾ ਨਾਮ ਸੰਪਾਦਿਤ ਕਰੋ';

  @override
  String get adminCustomName => 'ਕਸਟਮ ਨਾਮ';

  @override
  String get adminDeviceNameUpdated => 'ਡੀਵਾਈਸ ਦਾ ਨਾਮ ਅੱਪਡੇਟ ਕੀਤਾ ਗਿਆ';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'ਡਿਵਾਈਸ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminDeleteDevice => 'ਡਿਵਾਈਸ ਮਿਟਾਓ';

  @override
  String get adminDeviceDeleted => 'ਡੀਵਾਈਸ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'ਡਿਵਾਈਸ ਮਿਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'ਡਿਵਾਈਸ \"$name\" ਹਟਾਉਣਾ ਹੈ? ਯੂਜ਼ਰ ਨੂੰ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਮੁੜ ਸਾਈਨ ਇਨ ਕਰਨਾ ਪਵੇਗਾ।';
  }

  @override
  String get adminDeleteAllDevices => 'ਸਾਰੇ ਡਿਵਾਈਸ ਮਿਟਾਓ';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count ਡਿਵਾਈਸ ਹਟਾਉਣੇ ਹਨ? ਪ੍ਰਭਾਵਿਤ ਯੂਜ਼ਰਾਂ ਨੂੰ ਮੁੜ ਸਾਈਨ ਇਨ ਕਰਨਾ ਪਵੇਗਾ। ਤੁਹਾਡਾ ਮੌਜੂਦਾ ਡਿਵਾਈਸ ਪ੍ਰਭਾਵਿਤ ਨਹੀਂ ਹੁੰਦਾ।';
  }

  @override
  String get adminDevicesDeletedAll => 'ਡਿਵਾਈਸ ਹਟਾਏ ਗਏ';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'ਕੁਝ ਡਿਵਾਈਸ ਹਟਾਏ ਗਏ; $count ਨੂੰ ਹਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ।';
  }

  @override
  String get adminDevicesLoadFailed => 'ਡਿਵਾਈਸਾਂ ਨੂੰ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminSearchDevices => 'ਡਿਵਾਈਸਾਂ ਦੀ ਖੋਜ ਕਰੋ';

  @override
  String get adminThisDevice => 'ਇਹ ਡਿਵਾਈਸ';

  @override
  String get adminEditName => 'ਨਾਮ ਦਾ ਸੰਪਾਦਨ ਕਰੋ';

  @override
  String get adminLibrariesLoadFailed => 'ਲਾਇਬ੍ਰੇਰੀਆਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminNoLibraries => 'ਕੋਈ ਲਾਇਬ੍ਰੇਰੀਆਂ ਕੌਂਫਿਗਰ ਨਹੀਂ ਕੀਤੀਆਂ ਗਈਆਂ';

  @override
  String get adminScanAllLibraries => 'ਸਾਰੀਆਂ ਲਾਇਬ੍ਰੇਰੀਆਂ ਨੂੰ ਸਕੈਨ ਕਰੋ';

  @override
  String get adminAddLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String adminScanFailed(String error) {
    return 'ਸਕੈਨ ਸ਼ੁਰੂ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminRenameLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਦਾ ਨਾਮ ਬਦਲੋ';

  @override
  String get adminNewName => 'ਨਵਾਂ ਨਾਮ';

  @override
  String adminLibraryRenamed(String name) {
    return 'ਲਾਇਬ੍ਰੇਰੀ ਦਾ ਨਾਮ \"$name\" ਰੱਖਿਆ ਗਿਆ';
  }

  @override
  String adminRenameFailed(String error) {
    return 'ਨਾਮ ਬਦਲਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminDeleteLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਮਿਟਾਓ';

  @override
  String adminLibraryDeleted(String name) {
    return 'ਲਾਇਬ੍ਰੇਰੀ \"$name\" ਮਿਟਾਈ ਗਈ';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'ਲਾਇਬ੍ਰੇਰੀ ਮਿਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'ਪਾਥ ਸ਼ਾਮਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminRemovePath => 'ਮਾਰਗ ਹਟਾਓ';

  @override
  String adminRemovePathConfirm(String path) {
    return 'ਇਸ ਲਾਇਬ੍ਰੇਰੀ ਵਿੱਚੋਂ \"$path\" ਹਟਾਉਣਾ ਹੈ?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'ਪਾਥ ਹਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'ਲਾਇਬ੍ਰੇਰੀ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminNoMediaPaths => 'ਕੋਈ ਮੀਡੀਆ ਮਾਰਗ ਕੌਂਫਿਗਰ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminAddPath => 'ਮਾਰਗ ਜੋੜੋ';

  @override
  String get adminBrowseFilesystem => 'ਸਰਵਰ ਫਾਈਲ ਸਿਸਟਮ ਬ੍ਰਾਊਜ਼ ਕਰੋ:';

  @override
  String get adminPreferredMetadataLanguage => 'ਤਰਜੀਹੀ ਮੈਟਾਡੇਟਾ ਭਾਸ਼ਾ';

  @override
  String get adminMetadataLanguageHint => 'ਜਿਵੇਂ ਕਿ en, de, fr';

  @override
  String get adminMetadataCountryCode => 'ਮੈਟਾਡਾਟਾ ਦੇਸ਼ ਕੋਡ';

  @override
  String get adminMetadataCountryHint => 'ਜਿਵੇਂ ਕਿ US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'ਪਾਥ';

  @override
  String get adminLibraryTabOptions => 'ਵਿਕਲਪ';

  @override
  String get adminLibraryTabDownloaders => 'ਡਾਊਨਲੋਡਰ';

  @override
  String get adminLibMetadataSavers => 'ਮੈਟਾਡਾਟਾ ਸੇਵਰ';

  @override
  String get adminLibSubtitleDownloaders => 'ਉਪਸਿਰਲੇਖ ਡਾਊਨਲੋਡਰ';

  @override
  String get adminLibLyricDownloaders => 'ਬੋਲ ਡਾਊਨਲੋਡਰ';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'ਮੈਟਾਡਾਟਾ ਡਾਊਨਲੋਡਰ: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'ਚਿੱਤਰ ਫੈਚਰ: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'ਇਹ ਸਰਵਰ ਇਸ ਲਾਇਬ੍ਰੇਰੀ ਕਿਸਮ ਲਈ ਕੋਈ ਡਾਊਨਲੋਡਰ ਪੇਸ਼ ਨਹੀਂ ਕਰਦਾ।';

  @override
  String get adminLibrarySectionGeneral => 'ਆਮ';

  @override
  String get adminLibrarySectionMetadata => 'ਮੈਟਾਡਾਟਾ';

  @override
  String get adminLibrarySectionEmbedded => 'ਏਮਬੈੱਡਡ ਜਾਣਕਾਰੀ';

  @override
  String get adminLibrarySectionSubtitles => 'ਉਪਸਿਰਲੇਖ';

  @override
  String get adminLibrarySectionImages => 'ਚਿੱਤਰ';

  @override
  String get adminLibrarySectionSeries => 'ਸੀਰੀਜ਼';

  @override
  String get adminLibrarySectionMusic => 'ਸੰਗੀਤ';

  @override
  String get adminLibrarySectionMovies => 'ਫਿਲਮਾਂ';

  @override
  String get adminLibRealtimeMonitor => 'ਰੀਅਲ-ਟਾਈਮ ਨਿਗਰਾਨੀ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminLibRealtimeMonitorHint =>
      'ਫਾਈਲ ਬਦਲਾਵਾਂ ਦਾ ਪਤਾ ਲਗਾ ਕੇ ਉਹਨਾਂ ਨੂੰ ਆਪਣੇ-ਆਪ ਪ੍ਰੋਸੈਸ ਕਰੋ।';

  @override
  String get adminLibEnablePhotos => 'ਫੋਟੋ ਦਿਖਾਓ';

  @override
  String get adminLibSaveLocalMetadata => 'ਆਰਟਵਰਕ ਮੀਡੀਆ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸੇਵ ਕਰੋ';

  @override
  String get adminLibRefreshInterval => 'ਆਟੋਮੈਟਿਕ ਮੈਟਾਡਾਟਾ ਤਾਜ਼ਾ ਕਰਨਾ';

  @override
  String get adminLibRefreshNever => 'ਕਦੇ ਨਹੀਂ';

  @override
  String get adminLibDefault => 'ਡਿਫਾਲਟ';

  @override
  String get adminLibDisplayTitle => 'ਡਿਸਪਲੇ';

  @override
  String get adminLibDisplaySection => 'ਲਾਇਬ੍ਰੇਰੀ ਡਿਸਪਲੇ';

  @override
  String get adminLibFolderView =>
      'ਸਾਦੇ ਮੀਡੀਆ ਫੋਲਡਰ ਦਿਖਾਉਣ ਲਈ ਇੱਕ ਫੋਲਡਰ ਦ੍ਰਿਸ਼ ਦਿਖਾਓ';

  @override
  String get adminLibSpecialsInSeasons =>
      'ਵਿਸ਼ੇਸ਼ ਨੂੰ ਉਹਨਾਂ ਸੀਜ਼ਨਾਂ ਵਿੱਚ ਦਿਖਾਓ ਜਿਨ੍ਹਾਂ ਵਿੱਚ ਉਹ ਪ੍ਰਸਾਰਿਤ ਹੋਏ';

  @override
  String get adminLibGroupMovies => 'ਫਿਲਮਾਂ ਨੂੰ ਸੰਗ੍ਰਹਿ ਵਿੱਚ ਸਮੂਹ ਕਰੋ';

  @override
  String get adminLibGroupShows => 'ਸ਼ੋਅ ਨੂੰ ਸੰਗ੍ਰਹਿ ਵਿੱਚ ਸਮੂਹ ਕਰੋ';

  @override
  String get adminLibExternalSuggestions => 'ਸੁਝਾਵਾਂ ਵਿੱਚ ਬਾਹਰੀ ਸਮੱਗਰੀ ਦਿਖਾਓ';

  @override
  String get adminLibDateAddedSection => 'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ ਦਾ ਵਿਹਾਰ';

  @override
  String get adminLibDateAddedLabel => 'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ ਇੱਥੋਂ ਵਰਤੋ';

  @override
  String get adminLibDateAddedImport => 'ਲਾਇਬ੍ਰੇਰੀ ਵਿੱਚ ਸਕੈਨ ਕੀਤੀ ਮਿਤੀ';

  @override
  String get adminLibDateAddedFile => 'ਫਾਈਲ ਬਣਾਏ ਜਾਣ ਦੀ ਮਿਤੀ';

  @override
  String get adminLibMetadataTitle => 'ਮੈਟਾਡਾਟਾ ਅਤੇ ਚਿੱਤਰ';

  @override
  String get adminLibMetadataLangSection => 'ਤਰਜੀਹੀ ਮੈਟਾਡਾਟਾ ਭਾਸ਼ਾ';

  @override
  String get adminLibChaptersSection => 'ਅਧਿਆਏ';

  @override
  String get adminLibDummyChapterDuration => 'ਡਮੀ ਅਧਿਆਏ ਮਿਆਦ (ਸਕਿੰਟ)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'ਉਸ ਮੀਡੀਆ ਲਈ ਬਣਾਏ ਗਏ ਅਧਿਆਵਾਂ ਦੀ ਲੰਬਾਈ ਜਿਸ ਦੇ ਕੋਈ ਨਹੀਂ ਹਨ। ਅਯੋਗ ਕਰਨ ਲਈ 0 \'ਤੇ ਸੈੱਟ ਕਰੋ।';

  @override
  String get adminLibChapterImageResolution => 'ਅਧਿਆਏ ਚਿੱਤਰ ਰੈਜ਼ੋਲਿਊਸ਼ਨ';

  @override
  String get adminLibNfoTitle => 'NFO ਸੈਟਿੰਗਾਂ';

  @override
  String get adminLibNfoHelp =>
      'NFO ਮੈਟਾਡਾਟਾ Kodi ਅਤੇ ਸਮਾਨ ਕਲਾਇੰਟਾਂ ਨਾਲ ਅਨੁਕੂਲ ਹੈ। ਸੈਟਿੰਗਾਂ ਉਹਨਾਂ ਸਾਰੀਆਂ ਲਾਇਬ੍ਰੇਰੀਆਂ \'ਤੇ ਲਾਗੂ ਹੁੰਦੀਆਂ ਹਨ ਜੋ NFO ਮੈਟਾਡਾਟਾ ਸੇਵ ਕਰਦੀਆਂ ਹਨ।';

  @override
  String get adminLibKodiUser =>
      'NFO ਫਾਈਲਾਂ ਵਿੱਚ ਦੇਖਣ ਡੇਟਾ ਸਟੋਰ ਕਰਨ ਵਾਲਾ ਯੂਜ਼ਰ';

  @override
  String get adminLibSaveImagePaths => 'NFO ਫਾਈਲਾਂ ਵਿੱਚ ਚਿੱਤਰ ਪਾਥ ਸੇਵ ਕਰੋ';

  @override
  String get adminLibPathSubstitution =>
      'NFO ਚਿੱਤਰ ਪਾਥਾਂ ਲਈ ਪਾਥ ਬਦਲੀ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart ਚਿੱਤਰਾਂ ਨੂੰ extrathumbs ਫੋਲਡਰ ਵਿੱਚ ਕਾਪੀ ਕਰੋ';

  @override
  String get adminLibNone => 'ਕੋਈ ਨਹੀਂ';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ਦਿਨ';
  }

  @override
  String get adminLibEmbeddedTitles => 'ਏਮਬੈੱਡਡ ਸਿਰਲੇਖ ਵਰਤੋ';

  @override
  String get adminLibEmbeddedExtrasTitles => 'ਵਾਧੂ ਲਈ ਏਮਬੈੱਡਡ ਸਿਰਲੇਖ ਵਰਤੋ';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'ਏਮਬੈੱਡਡ ਐਪੀਸੋਡ ਜਾਣਕਾਰੀ ਵਰਤੋ';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'ਏਮਬੈੱਡਡ ਉਪਸਿਰਲੇਖ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminLibEmbeddedAllowAll => 'ਸਭ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminLibEmbeddedAllowText => 'ਸਿਰਫ ਟੈਕਸਟ';

  @override
  String get adminLibEmbeddedAllowImage => 'ਸਿਰਫ ਚਿੱਤਰ';

  @override
  String get adminLibEmbeddedAllowNone => 'ਕੋਈ ਨਹੀਂ';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'ਜੇ ਏਮਬੈੱਡਡ ਉਪਸਿਰਲੇਖ ਮੌਜੂਦ ਹਨ ਤਾਂ ਡਾਊਨਲੋਡ ਛੱਡੋ';

  @override
  String get adminLibSkipIfAudioMatches =>
      'ਜੇ ਆਡੀਓ ਟਰੈਕ ਡਾਊਨਲੋਡ ਭਾਸ਼ਾ ਨਾਲ ਮੇਲ ਖਾਂਦਾ ਹੈ ਤਾਂ ਡਾਊਨਲੋਡ ਛੱਡੋ';

  @override
  String get adminLibRequirePerfectMatch => 'ਸੰਪੂਰਨ ਉਪਸਿਰਲੇਖ ਮੇਲ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'ਉਪਸਿਰਲੇਖ ਮੀਡੀਆ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸੇਵ ਕਰੋ';

  @override
  String get adminLibChapterImageExtraction => 'ਅਧਿਆਏ ਚਿੱਤਰ ਕੱਢੋ';

  @override
  String get adminLibChapterImagesDuringScan =>
      'ਲਾਇਬ੍ਰੇਰੀ ਸਕੈਨ ਦੌਰਾਨ ਅਧਿਆਏ ਚਿੱਤਰ ਕੱਢੋ';

  @override
  String get adminLibTrickplayExtraction => 'Trickplay ਚਿੱਤਰ ਕੱਢਣਾ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminLibTrickplayDuringScan =>
      'ਲਾਇਬ੍ਰੇਰੀ ਸਕੈਨ ਦੌਰਾਨ Trickplay ਚਿੱਤਰ ਕੱਢੋ';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay ਚਿੱਤਰ ਮੀਡੀਆ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸੇਵ ਕਰੋ';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'ਕਈ ਫੋਲਡਰਾਂ ਵਿੱਚ ਫੈਲੀਆਂ ਲੜੀਆਂ ਨੂੰ ਆਪਣੇ-ਆਪ ਮਿਲਾਓ';

  @override
  String get adminLibSeasonZeroName => 'ਸੀਜ਼ਨ ਜ਼ੀਰੋ ਡਿਸਪਲੇ ਨਾਮ';

  @override
  String get adminLibLufsScan => 'ਆਡੀਓ ਸਧਾਰਨੀਕਰਨ ਲਈ LUFS ਸਕੈਨ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminLibPreferNonstandardArtist =>
      'ਗੈਰ-ਮਿਆਰੀ ਕਲਾਕਾਰ ਟੈਗ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get adminLibAutoAddToCollection =>
      'ਫਿਲਮਾਂ ਨੂੰ ਆਪਣੇ-ਆਪ ਸੰਗ੍ਰਹਿ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminLibraryNameRequired => 'ਲਾਇਬ੍ਰੇਰੀ ਦਾ ਨਾਮ ਲੋੜੀਂਦਾ ਹੈ';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'ਲਾਇਬ੍ਰੇਰੀ ਬਣਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminLibraryName => 'ਲਾਇਬ੍ਰੇਰੀ ਦਾ ਨਾਮ';

  @override
  String get adminSelectedPaths => 'ਚੁਣੇ ਗਏ ਮਾਰਗ:';

  @override
  String get adminCreateLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਬਣਾਓ';

  @override
  String get paths => 'ਮਾਰਗ:';

  @override
  String get adminDisableUser => 'ਉਪਭੋਗਤਾ ਨੂੰ ਅਯੋਗ ਕਰੋ';

  @override
  String get adminEnableUser => 'ਉਪਭੋਗਤਾ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name ਨੂੰ ਅਯੋਗ ਕਰਨਾ ਹੈ? ਉਹ ਸਾਈਨ ਇਨ ਨਹੀਂ ਕਰ ਸਕਣਗੇ।';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name ਨੂੰ ਯੋਗ ਕਰਨਾ ਹੈ? ਉਹ ਮੁੜ ਸਾਈਨ ਇਨ ਕਰ ਸਕਣਗੇ।';
  }

  @override
  String adminUserDisabled(String name) {
    return 'ਯੂਜ਼ਰ \"$name\" ਅਯੋਗ ਕੀਤਾ';
  }

  @override
  String adminUserEnabled(String name) {
    return 'ਯੂਜ਼ਰ \"$name\" ਯੋਗ ਕੀਤਾ';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'ਯੂਜ਼ਰ ਨੀਤੀ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminUsersLoadFailed => 'ਉਪਭੋਗਤਾਵਾਂ ਨੂੰ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminSearchUsers => 'ਉਪਭੋਗਤਾਵਾਂ ਦੀ ਖੋਜ ਕਰੋ';

  @override
  String get adminEditUser => 'ਉਪਭੋਗਤਾ ਦਾ ਸੰਪਾਦਨ ਕਰੋ';

  @override
  String get adminAddUser => 'ਉਪਭੋਗਤਾ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String adminUserCreateFailed(String error) {
    return 'ਯੂਜ਼ਰ ਬਣਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminCreateUser => 'ਯੂਜ਼ਰ ਬਣਾਓ';

  @override
  String get adminPasswordOptional => 'ਪਾਸਵਰਡ (ਵਿਕਲਪਿਕ)';

  @override
  String get adminUsernameRequired => 'ਉਪਭੋਗਤਾ ਨਾਮ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ ਹੈ';

  @override
  String adminSaveFailed(String error) {
    return 'ਸੇਵ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminPasswordsMismatch => 'ਪਾਸਵਰਡ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ';

  @override
  String adminFailed(String error) {
    return 'ਅਸਫਲ: $error';
  }

  @override
  String get adminUserLoadFailed => 'ਉਪਭੋਗਤਾ ਨੂੰ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminDeleteUser => 'ਉਪਭੋਗਤਾ ਨੂੰ ਮਿਟਾਓ';

  @override
  String get admin => 'ਐਡਮਿਨ';

  @override
  String get adminFullAccessWarning =>
      'ਪ੍ਰਬੰਧਕਾਂ ਕੋਲ ਸਰਵਰ ਤੱਕ ਪੂਰੀ ਪਹੁੰਚ ਹੈ। ਸਾਵਧਾਨੀ ਨਾਲ ਗਰਾਂਟ ਦਿਓ.';

  @override
  String get administrator => 'ਪ੍ਰਸ਼ਾਸਕ';

  @override
  String get adminHiddenUser => 'ਲੁਕਿਆ ਹੋਇਆ ਉਪਭੋਗਤਾ';

  @override
  String get adminAllowMediaPlayback => 'ਮੀਡੀਆ ਪਲੇਬੈਕ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowAudioTranscoding => 'ਆਡੀਓ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowVideoTranscoding => 'ਵੀਡੀਓ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowRemuxing => 'ਰੀਮਕਸਿੰਗ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminForceRemoteTranscoding =>
      'ਰਿਮੋਟ ਸਰੋਤ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਲਈ ਜ਼ੋਰ ਦਿਓ';

  @override
  String get adminAllowContentDownloading =>
      'ਸਮੱਗਰੀ ਨੂੰ ਡਾਊਨਲੋਡ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminAllowPublicSharing => 'ਜਨਤਕ ਸਾਂਝਾਕਰਨ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowRemoteControl =>
      'ਦੂਜੇ ਉਪਭੋਗਤਾਵਾਂ ਦੇ ਰਿਮੋਟ ਕੰਟਰੋਲ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowSharedDeviceControl =>
      'ਸ਼ੇਅਰਡ ਡਿਵਾਈਸ ਕੰਟਰੋਲ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowRemoteAccess => 'ਰਿਮੋਟ ਪਹੁੰਚ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminLeaveEmptyNoLimit => 'ਬਿਨਾਂ ਸੀਮਾ ਦੇ ਖਾਲੀ ਛੱਡੋ';

  @override
  String get adminMaxActiveSessions => 'ਅਧਿਕਤਮ ਕਿਰਿਆਸ਼ੀਲ ਸੈਸ਼ਨ';

  @override
  String get adminAllowLiveTvAccess => 'ਲਾਈਵ ਟੀਵੀ ਤੱਕ ਪਹੁੰਚ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowLiveTvManagement => 'ਲਾਈਵ ਟੀਵੀ ਪ੍ਰਬੰਧਨ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowCollectionManagement => 'ਸੰਗ੍ਰਹਿ ਪ੍ਰਬੰਧਨ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowSubtitleManagement => 'ਉਪਸਿਰਲੇਖ ਪ੍ਰਬੰਧਨ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminAllowLyricManagement => 'ਗੀਤ ਪ੍ਰਬੰਧਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get adminEnableAllLibraryAccess =>
      'ਸਾਰੀਆਂ ਲਾਇਬ੍ਰੇਰੀਆਂ ਤੱਕ ਪਹੁੰਚ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminChangePassword => 'ਪਾਸਵਰਡ ਬਦਲੋ';

  @override
  String get adminNewPassword => 'ਨਵਾਂ ਪਾਸਵਰਡ';

  @override
  String get adminConfirmPassword => 'ਪਾਸਵਰਡ ਪੱਕਾ ਕਰੋ';

  @override
  String get adminSetPassword => 'ਪਾਸਵਰਡ ਸੈੱਟ ਕਰੋ';

  @override
  String get adminResetPassword => 'ਪਾਸਵਰਡ ਰੀਸੈਟ ਕਰੋ';

  @override
  String get adminPasswordReset => 'ਪਾਸਵਰਡ ਰੀਸੈੱਟ';

  @override
  String get adminPasswordUpdated => 'ਪਾਸਵਰਡ ਅੱਪਡੇਟ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminUserSettings => 'ਉਪਭੋਗਤਾ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminLibraryAccess => 'ਲਾਇਬ੍ਰੇਰੀ ਪਹੁੰਚ';

  @override
  String get adminEnableAllDevices =>
      'ਸਾਰੀਆਂ ਡਿਵਾਈਸਾਂ ਤੱਕ ਪਹੁੰਚ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminEnableAllChannels => 'ਸਾਰੇ ਚੈਨਲਾਂ ਤੱਕ ਪਹੁੰਚ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminParentalControl => 'ਮਾਪਾ ਕੰਟਰੋਲ';

  @override
  String get adminMaxParentalRating => 'ਵੱਧ ਤੋਂ ਵੱਧ ਮਨਜ਼ੂਰ ਮਾਪਾ ਰੇਟਿੰਗ';

  @override
  String get adminMaxParentalRatingHint =>
      'ਉੱਚੀ ਰੇਟਿੰਗ ਵਾਲੀ ਸਮੱਗਰੀ ਇਸ ਯੂਜ਼ਰ ਤੋਂ ਲੁਕਾਈ ਜਾਵੇਗੀ।';

  @override
  String get adminParentalRatingNone => 'ਕੋਈ ਨਹੀਂ';

  @override
  String get adminBlockUnratedItems =>
      'ਬਿਨਾਂ ਜਾਂ ਅਣਪਛਾਤੀ ਰੇਟਿੰਗ ਜਾਣਕਾਰੀ ਵਾਲੀਆਂ ਆਈਟਮਾਂ ਬਲਾਕ ਕਰੋ';

  @override
  String get adminUnratedBook => 'ਕਿਤਾਬਾਂ';

  @override
  String get adminUnratedChannelContent => 'ਚੈਨਲ';

  @override
  String get adminUnratedLiveTvChannel => 'ਲਾਈਵ ਟੀਵੀ';

  @override
  String get adminUnratedMovie => 'ਫਿਲਮਾਂ';

  @override
  String get adminUnratedMusic => 'ਸੰਗੀਤ';

  @override
  String get adminUnratedTrailer => 'ਟ੍ਰੇਲਰ';

  @override
  String get adminUnratedSeries => 'ਸ਼ੋਅ';

  @override
  String get adminAccessSchedules => 'ਪਹੁੰਚ ਸਮਾਂ-ਸਾਰਣੀਆਂ';

  @override
  String get adminAccessSchedulesHint =>
      'ਸਿਰਫ ਹੇਠਾਂ ਦਿੱਤੇ ਨਿਰਧਾਰਿਤ ਸਮਿਆਂ ਦੌਰਾਨ ਪਹੁੰਚ ਦੀ ਆਗਿਆ ਦਿਓ। ਜਦੋਂ ਕੋਈ ਸਮਾਂ-ਸਾਰਣੀ ਸੈੱਟ ਨਹੀਂ ਹੁੰਦੀ ਤਾਂ ਸਾਰਾ ਦਿਨ ਪਹੁੰਚ ਦੀ ਆਗਿਆ ਹੁੰਦੀ ਹੈ।';

  @override
  String get adminAddSchedule => 'ਸਮਾਂ-ਸਾਰਣੀ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminScheduleDay => 'ਦਿਨ';

  @override
  String get adminScheduleStart => 'ਸ਼ੁਰੂ';

  @override
  String get adminScheduleEnd => 'ਅੰਤ';

  @override
  String get adminDayEveryday => 'ਹਰ ਦਿਨ';

  @override
  String get adminDayWeekday => 'ਹਫ਼ਤੇ ਦਾ ਦਿਨ';

  @override
  String get adminDayWeekend => 'ਹਫ਼ਤੇ ਦਾ ਅੰਤ';

  @override
  String get adminDaySunday => 'ਐਤਵਾਰ';

  @override
  String get adminDayMonday => 'ਸੋਮਵਾਰ';

  @override
  String get adminDayTuesday => 'ਮੰਗਲਵਾਰ';

  @override
  String get adminDayWednesday => 'ਬੁੱਧਵਾਰ';

  @override
  String get adminDayThursday => 'ਵੀਰਵਾਰ';

  @override
  String get adminDayFriday => 'ਸ਼ੁੱਕਰਵਾਰ';

  @override
  String get adminDaySaturday => 'ਸ਼ਨਿੱਚਰਵਾਰ';

  @override
  String get adminAllowedTags => 'ਮਨਜ਼ੂਰ ਟੈਗ';

  @override
  String get adminAllowedTagsHint =>
      'ਸਿਰਫ ਇਹਨਾਂ ਟੈਗਾਂ ਵਾਲੀ ਸਮੱਗਰੀ ਦਿਖਾਈ ਜਾਂਦੀ ਹੈ। ਸਭ ਦੀ ਆਗਿਆ ਦੇਣ ਲਈ ਖਾਲੀ ਛੱਡੋ।';

  @override
  String get adminBlockedTags => 'ਬਲਾਕ ਕੀਤੇ ਟੈਗ';

  @override
  String get adminBlockedTagsHint =>
      'ਇਹਨਾਂ ਟੈਗਾਂ ਵਾਲੀ ਸਮੱਗਰੀ ਇਸ ਯੂਜ਼ਰ ਤੋਂ ਲੁਕਾਈ ਜਾਂਦੀ ਹੈ।';

  @override
  String get adminAddTag => 'ਟੈਗ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminAuthProvider => 'ਪ੍ਰਮਾਣੀਕਰਨ ਪ੍ਰਦਾਤਾ';

  @override
  String get adminPasswordResetProvider => 'ਪਾਸਵਰਡ ਰੀਸੈਟ ਪ੍ਰਦਾਤਾ';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'ਲਾਕਆਉਟ ਤੋਂ ਪਹਿਲਾਂ ਵੱਧ ਤੋਂ ਵੱਧ ਅਸਫਲ ਲੌਗਇਨ ਕੋਸ਼ਿਸ਼ਾਂ';

  @override
  String get adminLoginAttemptsHint =>
      'ਡਿਫਾਲਟ ਲਈ 0, ਜਾਂ ਲਾਕਆਉਟ ਅਯੋਗ ਕਰਨ ਲਈ -1 \'ਤੇ ਸੈੱਟ ਕਰੋ।';

  @override
  String get adminSyncPlayAccess => 'SyncPlay ਪਹੁੰਚ';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'ਸਮੂਹ ਬਣਾਉਣ ਅਤੇ ਸ਼ਾਮਲ ਹੋਣ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminSyncPlayJoin => 'ਸਮੂਹਾਂ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਣ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminSyncPlayNone => 'ਕੋਈ ਪਹੁੰਚ ਨਹੀਂ';

  @override
  String get adminContentDeletionFolders => 'ਇੱਥੋਂ ਸਮੱਗਰੀ ਮਿਟਾਉਣ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminResetPasswordWarning =>
      'ਇਹ ਪਾਸਵਰਡ ਨੂੰ ਹਟਾ ਦੇਵੇਗਾ। ਉਪਭੋਗਤਾ ਬਿਨਾਂ ਪਾਸਵਰਡ ਦੇ ਲਾਗਇਨ ਕਰਨ ਦੇ ਯੋਗ ਹੋਵੇਗਾ।';

  @override
  String adminServerReturnedHttp(int status) {
    return 'ਸਰਵਰ ਨੇ HTTP $status ਵਾਪਸ ਕੀਤਾ';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'ਕੀ ਤੁਸੀਂ ਪੱਕਾ $name ਨੂੰ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'ਯੂਜ਼ਰ \"$name\" ਮਿਟਾਇਆ';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'ਯੂਜ਼ਰ ਮਿਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminCreateApiKey => 'API ਕੁੰਜੀ ਬਣਾਓ';

  @override
  String get adminAppName => 'ਐਪ ਦਾ ਨਾਮ';

  @override
  String get adminApiKeyCreated => 'API ਕੁੰਜੀ ਬਣਾਈ ਗਈ';

  @override
  String get adminApiKeyCreatedNoToken =>
      'ਕੁੰਜੀ ਸਫਲਤਾਪੂਰਵਕ ਬਣਾਈ ਗਈ। ਸਰਵਰ ਨੇ ਟੋਕਨ ਵਾਪਸ ਨਹੀਂ ਕੀਤਾ। ਸਰਵਰ API ਕੁੰਜੀਆਂ ਦੀ ਜਾਂਚ ਕਰੋ।';

  @override
  String get adminKeyCopied => 'ਕੁੰਜੀ ਨੂੰ ਕਲਿੱਪਬੋਰਡ \'ਤੇ ਕਾਪੀ ਕੀਤਾ ਗਿਆ';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'ਕੁੰਜੀ ਬਣਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminKeyTokenMissing => 'ਸਰਵਰ ਜਵਾਬ ਤੋਂ ਕੁੰਜੀ ਟੋਕਨ ਗੁੰਮ ਹੈ';

  @override
  String get adminRevokeApiKey => 'API ਕੁੰਜੀ ਨੂੰ ਰੱਦ ਕਰੋ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name ਲਈ ਕੁੰਜੀ ਰੱਦ ਕਰਨੀ ਹੈ?';
  }

  @override
  String get adminApiKeyRevoked => 'API ਕੁੰਜੀ ਰੱਦ ਕੀਤੀ ਗਈ';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'ਕੁੰਜੀ ਰੱਦ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API ਕੁੰਜੀਆਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminApiKeysTitle => 'API ਕੁੰਜੀਆਂ';

  @override
  String get adminCreateKey => 'ਕੁੰਜੀ ਬਣਾਓ';

  @override
  String get adminNoApiKeys => 'ਕੋਈ API ਕੁੰਜੀਆਂ ਨਹੀਂ ਮਿਲੀਆਂ';

  @override
  String get adminUnknownApp => 'ਅਗਿਆਤ ਐਪ';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'ਟੋਕਨ: $token\\nਬਣਾਇਆ: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'ਬੈਕਅੱਪ ਬਣਾਓ';

  @override
  String get adminBackupDatabase => 'ਡਾਟਾਬੇਸ';

  @override
  String get adminBackupDatabaseAlways => 'ਹਮੇਸ਼ਾ ਸ਼ਾਮਲ';

  @override
  String get adminBackupMetadata => 'ਮੈਟਾਡਾਟਾ';

  @override
  String get adminBackupSubtitles => 'ਉਪਸਿਰਲੇਖ';

  @override
  String get adminBackupTrickplay => 'Trickplay ਚਿੱਤਰ';

  @override
  String get adminCreatingBackup => 'ਬੈਕਅੱਪ ਬਣਾਇਆ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get adminBackupCreated => 'ਬੈਕਅੱਪ ਸਫਲਤਾਪੂਰਵਕ ਬਣਾਇਆ ਗਿਆ';

  @override
  String adminBackupCreateFailed(String error) {
    return 'ਬੈਕਅੱਪ ਬਣਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminBackupPathMissing => 'ਸਰਵਰ ਜਵਾਬ ਵਿੱਚ ਬੈਕਅੱਪ ਮਾਰਗ ਗੁੰਮ ਹੈ';

  @override
  String adminBackupManifest(String name) {
    return 'ਮੈਨੀਫੈਸਟ: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'ਮੈਨੀਫੈਸਟ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminConfirmRestore => 'ਰੀਸਟੋਰ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get adminRestoringBackup => 'ਬੈਕਅੱਪ ਰੀਸਟੋਰ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String adminRestoreFailed(String error) {
    return 'ਬੈਕਅੱਪ ਬਹਾਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'ਬੈਕਅੱਪ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminCreateBackup => 'ਬੈਕਅੱਪ ਬਣਾਓ';

  @override
  String get adminNoBackups => 'ਕੋਈ ਬੈਕਅੱਪ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get adminViewDetails => 'ਵੇਰਵੇ ਵੇਖੋ';

  @override
  String get restore => 'ਰੀਸਟੋਰ ਕਰੋ';

  @override
  String get adminLogsLoadFailed => 'ਸਰਵਰ ਲੌਗ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminNoLogFiles => 'ਕੋਈ ਲੌਗ ਫਾਈਲਾਂ ਨਹੀਂ ਲੱਭੀਆਂ';

  @override
  String get adminLogCopied => 'ਲੌਗ ਕਲਿੱਪਬੋਰਡ \'ਤੇ ਕਾਪੀ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminSaveLogFile => 'ਲੌਗ ਫਾਈਲ ਨੂੰ ਸੁਰੱਖਿਅਤ ਕਰੋ';

  @override
  String adminSavedTo(String path) {
    return '$path ਵਿੱਚ ਸੇਵ ਕੀਤਾ';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'ਫਾਈਲ ਸੇਵ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';
  }

  @override
  String get adminSearchInLog => 'ਲੌਗ ਵਿੱਚ ਖੋਜ ਕਰੋ';

  @override
  String get adminNoMatchingLines => 'ਕੋਈ ਮੇਲ ਖਾਂਦੀਆਂ ਲਾਈਨਾਂ ਨਹੀਂ ਹਨ';

  @override
  String adminTasksLoadFailed(String error) {
    return 'ਕਾਰਜ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminNoScheduledTasks => 'ਕੋਈ ਨਿਯਤ ਕਾਰਜ ਨਹੀਂ ਮਿਲੇ';

  @override
  String get adminNoTasksMatchFilter =>
      'ਕੋਈ ਵੀ ਕਾਰਜ ਮੌਜੂਦਾ ਫਿਲਟਰ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String adminTaskStartFailed(String error) {
    return 'ਕਾਰਜ ਸ਼ੁਰੂ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'ਕਾਰਜ ਰੋਕਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'ਕਾਰਜ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminRunNow => 'ਹੁਣੇ ਚਲਾਓ';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'ਟ੍ਰਿਗਰ ਹਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'ਟ੍ਰਿਗਰ ਸ਼ਾਮਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminLastExecution => 'ਆਖਰੀ ਐਗਜ਼ੀਕਿਊਸ਼ਨ';

  @override
  String get adminTriggers => 'ਟਰਿਗਰਜ਼';

  @override
  String get adminAddTrigger => 'ਟਰਿੱਗਰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminNoTriggers => 'ਕੋਈ ਟਰਿਗਰਸ ਕੌਂਫਿਗਰ ਨਹੀਂ ਕੀਤੇ ਗਏ';

  @override
  String get adminTriggerType => 'ਟਰਿੱਗਰ ਦੀ ਕਿਸਮ';

  @override
  String get adminNoLimit => 'ਕੋਈ ਸੀਮਾ ਨਹੀਂ';

  @override
  String adminHours(String hours) {
    return '$hours ਘੰਟੇ';
  }

  @override
  String get adminDayOfWeek => 'ਹਫ਼ਤੇ ਦਾ ਦਿਨ';

  @override
  String get adminSearchPlugins => 'ਪਲੱਗਇਨ ਖੋਜੋ...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'ਪਲੱਗਇਨ ਟੌਗਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminUninstallPlugin => 'ਪਲੱਗਇਨ ਨੂੰ ਅਣਇੰਸਟੌਲ ਕਰੋ';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'ਕੀ ਤੁਸੀਂ ਪੱਕਾ \"$name\" ਨੂੰ ਅਣਇੰਸਟਾਲ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'ਪਲੱਗਇਨ ਅਣਇੰਸਟਾਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'ਪੈਕੇਜ ਇੰਸਟਾਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'ਅੱਪਡੇਟ ਇੰਸਟਾਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'ਪਲੱਗਇਨ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'ਕੋਈ ਪਲੱਗਇਨ ਤੁਹਾਡੀ ਖੋਜ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String get adminNoPluginsInstalled => 'ਕੋਈ ਪਲੱਗਇਨ ਸਥਾਪਤ ਨਹੀਂ ਹਨ';

  @override
  String adminInstallUpdate(String version) {
    return 'ਅੱਪਡੇਟ ਇੰਸਟਾਲ ਕਰੋ (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'ਕੈਟਾਲਾਗ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'ਕੋਈ ਪੈਕੇਜ ਤੁਹਾਡੀ ਖੋਜ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String get adminNoPackagesAvailable => 'ਕੋਈ ਪੈਕੇਜ ਉਪਲਬਧ ਨਹੀਂ ਹਨ';

  @override
  String get adminExperimentalIntegration => 'ਪ੍ਰਯੋਗਾਤਮਕ ਏਕੀਕਰਣ';

  @override
  String get adminExperimentalWarning =>
      'ਪਲੱਗਇਨ ਸੈਟਿੰਗਾਂ ਏਕੀਕਰਣ ਅਜੇ ਵੀ ਪ੍ਰਯੋਗਾਤਮਕ ਹੈ। ਕੁਝ ਸੈਟਿੰਗਾਂ ਪੰਨੇ ਸਹੀ ਢੰਗ ਨਾਲ ਰੈਂਡਰ ਨਹੀਂ ਹੋ ਸਕਦੇ ਹਨ।';

  @override
  String get continueAction => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" ਸਰਵਰ ਮੁੜ-ਚਾਲੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਹਟਾਇਆ ਜਾਵੇਗਾ';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'ਅਣਇੰਸਟਾਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" ਨੂੰ v$version \'ਤੇ ਅੱਪਡੇਟ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'ਪਲੱਗਇਨ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminPluginNotFound => 'ਪਲੱਗਇਨ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String adminPluginVersion(String version) {
    return 'ਸੰਸਕਰਣ $version';
  }

  @override
  String get adminEnablePlugin => 'ਪਲੱਗਇਨ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminPluginSettingsPage => 'ਪਲੱਗਇਨ ਸੈਟਿੰਗਜ਼ ਪੰਨਾ';

  @override
  String get adminRevisionHistory => 'ਸੰਸ਼ੋਧਨ ਇਤਿਹਾਸ';

  @override
  String get adminNoChangelog => 'ਕੋਈ ਚੇਂਜਲੌਗ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get adminRemoveRepository => 'ਰਿਪੋਜ਼ਟਰੀ ਹਟਾਓ';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'ਕੀ ਤੁਸੀਂ ਪੱਕਾ \"$name\" ਨੂੰ ਹਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'ਰਿਪੋਜ਼ਟਰੀਆਂ ਸੇਵ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'ਰਿਪੋਜ਼ਟਰੀਆਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminRepositoryNameHint => 'ਜਿਵੇਂ ਕਿ Jellyfin ਸਥਿਰ';

  @override
  String get adminRepositoryUrl => 'ਰਿਪੋਜ਼ਟਰੀ URL';

  @override
  String get adminAddEntry => 'ਐਂਟਰੀ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminInvalidUrl => 'ਅਵੈਧ URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'ਪਲੱਗਇਨ ਸੈਟਿੰਗਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਮਰੱਥ: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ਨਹੀਂ ਖੋਲ੍ਹਿਆ ਜਾ ਸਕਿਆ';
  }

  @override
  String get adminOpenInBrowser => 'ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get adminOpenExternally => 'ਬਾਹਰੋਂ ਖੋਲ੍ਹੋ';

  @override
  String get adminGeneralSettings => 'ਆਮ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminServerName => 'ਸਰਵਰ ਦਾ ਨਾਮ';

  @override
  String get adminPreferredMetadataCountry => 'ਤਰਜੀਹੀ ਮੈਟਾਡੇਟਾ ਦੇਸ਼';

  @override
  String get adminCachePath => 'ਕੈਸ਼ ਮਾਰਗ';

  @override
  String get adminMetadataPath => 'ਮੈਟਾਡੇਟਾ ਮਾਰਗ';

  @override
  String get adminLibraryScanConcurrency => 'ਲਾਇਬ੍ਰੇਰੀ ਸਕੈਨ ਇਕਸਾਰਤਾ';

  @override
  String get adminParallelImageEncodingLimit => 'ਸਮਾਨਾਂਤਰ ਚਿੱਤਰ ਏਨਕੋਡਿੰਗ ਸੀਮਾ';

  @override
  String get adminSlowResponseThreshold => 'ਹੌਲੀ ਜਵਾਬ ਸੀਮਾ (ms)';

  @override
  String get adminBrandingLoadFailed => 'ਬ੍ਰਾਂਡਿੰਗ ਸੈਟਿੰਗਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminLoginDisclaimer => 'ਲੌਗਇਨ ਬੇਦਾਅਵਾ';

  @override
  String get adminLoginDisclaimerHint => 'ਲੌਗਇਨ ਫਾਰਮ ਦੇ ਹੇਠਾਂ ਪ੍ਰਦਰਸ਼ਿਤ HTML';

  @override
  String get adminCustomCss => 'ਕਸਟਮ CSS';

  @override
  String get adminCustomCssHint => 'ਵੈੱਬ ਇੰਟਰਫੇਸ \'ਤੇ ਕਸਟਮ CSS ਲਾਗੂ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminEnableSplashScreen => 'ਸਪਲੈਸ਼ ਸਕ੍ਰੀਨ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminStreamingLoadFailed =>
      'ਸਟ੍ਰੀਮਿੰਗ ਸੈਟਿੰਗਾਂ ਨੂੰ ਲੋਡ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get adminStreamingDescription =>
      'ਰਿਮੋਟ ਕਨੈਕਸ਼ਨਾਂ ਲਈ ਗਲੋਬਲ ਸਟ੍ਰੀਮਿੰਗ ਬਿੱਟਰੇਟ ਸੀਮਾਵਾਂ ਸੈੱਟ ਕਰੋ।';

  @override
  String get adminRemoteBitrateLimitMbps => 'ਰਿਮੋਟ ਕਲਾਇੰਟ ਬਿਟਰੇਟ ਸੀਮਾ (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'ਬੇਅੰਤ ਲਈ ਖਾਲੀ ਜਾਂ 0 ਛੱਡੋ';

  @override
  String get adminPlaybackLoadFailed => 'ਪਲੇਬੈਕ ਸੈਟਿੰਗਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminHardwareAcceleration => 'ਹਾਰਡਵੇਅਰ ਪ੍ਰਵੇਗ';

  @override
  String get adminVaapiDevice => 'VA-API ਡਿਵਾਈਸ';

  @override
  String get adminEnableHardwareEncoding => 'ਹਾਰਡਵੇਅਰ ਏਨਕੋਡਿੰਗ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminEnableHardwareDecoding =>
      'ਇਸ ਲਈ ਹਾਰਡਵੇਅਰ ਡੀਕੋਡਿੰਗ ਨੂੰ ਸਮਰੱਥ ਕਰੋ:';

  @override
  String get adminEncodingThreads => 'ਐਨਕੋਡਿੰਗ ਥ੍ਰੈੱਡਸ';

  @override
  String get adminAutomatic => '0 = ਆਟੋਮੈਟਿਕ';

  @override
  String get adminTranscodingTempPath => 'ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਤਾਪਮਾਨ ਮਾਰਗ';

  @override
  String get adminEnableFallbackFont => 'ਫਾਲਬੈਕ ਫੌਂਟ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminFallbackFontPath => 'ਫਾਲਬੈਕ ਫੌਂਟ ਮਾਰਗ';

  @override
  String get adminAllowSegmentDeletion => 'ਖੰਡ ਨੂੰ ਮਿਟਾਉਣ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminSegmentKeepSeconds => 'ਖੰਡ ਰੱਖੋ (ਸਕਿੰਟ)';

  @override
  String get adminThrottleBuffering => 'ਥ੍ਰੋਟਲ ਬਫਰਿੰਗ';

  @override
  String get adminTrickplayLoadFailed => 'Trickplay ਸੈਟਿੰਗਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminEnableHardwareAcceleration =>
      'ਹਾਰਡਵੇਅਰ ਪ੍ਰਵੇਗ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminEnableKeyFrameExtraction =>
      'ਸਿਰਫ਼ ਕੁੰਜੀ ਫ੍ਰੇਮ ਕੱਢਣ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminKeyFrameSubtitle => 'ਤੇਜ਼ ਪਰ ਘੱਟ ਸ਼ੁੱਧਤਾ';

  @override
  String get adminScanBehavior => 'ਸਕੈਨ ਵਿਵਹਾਰ';

  @override
  String get adminProcessPriority => 'ਪ੍ਰਕਿਰਿਆ ਨੂੰ ਤਰਜੀਹ';

  @override
  String get adminImageSettings => 'ਚਿੱਤਰ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminIntervalMs => 'ਅੰਤਰਾਲ (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'ਫਰੇਮਾਂ ਨੂੰ ਕਿੰਨੀ ਵਾਰ ਕੈਪਚਰ ਕਰਨਾ ਹੈ';

  @override
  String get adminWidthResolutions => 'ਚੌੜਾਈ ਰੈਜ਼ੋਲੂਸ਼ਨ';

  @override
  String get adminTileWidth => 'ਟਾਇਲ ਦੀ ਚੌੜਾਈ';

  @override
  String get adminTileHeight => 'ਟਾਇਲ ਦੀ ਉਚਾਈ';

  @override
  String get adminQualitySubtitle =>
      'ਹੇਠਲੇ ਮੁੱਲ = ਬਿਹਤਰ ਗੁਣਵੱਤਾ, ਵੱਡੀਆਂ ਫਾਈਲਾਂ';

  @override
  String get adminProcessThreads => 'ਪ੍ਰਕਿਰਿਆ ਥ੍ਰੈਡਸ';

  @override
  String get adminResumeLoadFailed =>
      'ਰੈਜ਼ਿਊਮੇ ਸੈਟਿੰਗਾਂ ਨੂੰ ਲੋਡ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get adminResumeDescription =>
      'ਕੌਂਫਿਗਰ ਕਰੋ ਕਿ ਸਮਗਰੀ ਨੂੰ ਅੰਸ਼ਕ ਤੌਰ \'ਤੇ ਚਲਾਏ ਜਾਂ ਪੂਰੀ ਤਰ੍ਹਾਂ ਚਲਾਏ ਗਏ ਵਜੋਂ ਚਿੰਨ੍ਹਿਤ ਕੀਤਾ ਜਾਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get adminMinResumePercentage => 'ਘੱਟੋ-ਘੱਟ ਰੈਜ਼ਿਊਮੇ ਪ੍ਰਤੀਸ਼ਤ';

  @override
  String get adminMinResumeSubtitle =>
      'ਪ੍ਰਗਤੀ ਨੂੰ ਬਚਾਉਣ ਲਈ ਸਮੱਗਰੀ ਨੂੰ ਇਸ ਪ੍ਰਤੀਸ਼ਤ ਤੋਂ ਅੱਗੇ ਚਲਾਇਆ ਜਾਣਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get adminMaxResumePercentage => 'ਅਧਿਕਤਮ ਰੈਜ਼ਿਊਮੇ ਪ੍ਰਤੀਸ਼ਤ';

  @override
  String get adminMaxResumeSubtitle =>
      'ਸਮੱਗਰੀ ਨੂੰ ਇਸ ਪ੍ਰਤੀਸ਼ਤ ਤੋਂ ਬਾਅਦ ਪੂਰੀ ਤਰ੍ਹਾਂ ਚਲਾਇਆ ਗਿਆ ਮੰਨਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get adminMinResumeDuration => 'ਘੱਟੋ-ਘੱਟ ਰੈਜ਼ਿਊਮੇ ਦੀ ਮਿਆਦ (ਸਕਿੰਟ)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'ਇਸ ਤੋਂ ਛੋਟੀਆਂ ਆਈਟਮਾਂ ਮੁੜ ਸ਼ੁਰੂ ਕਰਨ ਯੋਗ ਨਹੀਂ ਹਨ';

  @override
  String get adminMinAudiobookResume => 'ਨਿਊਨਤਮ ਆਡੀਓਬੁੱਕ ਰੈਜ਼ਿਊਮੇ ਪ੍ਰਤੀਸ਼ਤਤਾ';

  @override
  String get adminMaxAudiobookResume => 'ਅਧਿਕਤਮ ਆਡੀਓਬੁੱਕ ਰੈਜ਼ਿਊਮੇ ਪ੍ਰਤੀਸ਼ਤਤਾ';

  @override
  String get adminNetworkingLoadFailed =>
      'ਨੈੱਟਵਰਕਿੰਗ ਸੈਟਿੰਗਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminNetworkingWarning =>
      'ਨੈੱਟਵਰਕਿੰਗ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਤਬਦੀਲੀਆਂ ਲਈ ਸਰਵਰ ਨੂੰ ਮੁੜ ਚਾਲੂ ਕਰਨ ਦੀ ਲੋੜ ਹੋ ਸਕਦੀ ਹੈ।';

  @override
  String get adminEnableRemoteAccess => 'ਰਿਮੋਟ ਪਹੁੰਚ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get ports => 'ਬੰਦਰਗਾਹਾਂ';

  @override
  String get adminHttpPort => 'HTTP ਪੋਰਟ';

  @override
  String get adminHttpsPort => 'HTTPS ਪੋਰਟ';

  @override
  String get adminPublicHttpsPort => 'ਜਨਤਕ HTTPS ਪੋਰਟ';

  @override
  String get adminBaseUrl => 'ਬੇਸ URL';

  @override
  String get adminBaseUrlHint => 'ਜਿਵੇਂ /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminLocalNetwork => 'ਸਥਾਨਕ ਨੈੱਟਵਰਕ';

  @override
  String get adminLocalNetworkAddresses => 'ਸਥਾਨਕ ਨੈੱਟਵਰਕ ਪਤੇ';

  @override
  String get adminKnownProxies => 'ਜਾਣੇ-ਪਛਾਣੇ ਪ੍ਰੌਕਸੀ';

  @override
  String get adminRemoteIpFilter => 'ਰਿਮੋਟ IP ਫਿਲਟਰ';

  @override
  String get adminRemoteIpFilterEntries => 'ਰਿਮੋਟ IP ਫਿਲਟਰ';

  @override
  String get adminCertificatePath => 'ਸਰਟੀਫਿਕੇਟ ਮਾਰਗ';

  @override
  String get whitelist => 'ਵ੍ਹਾਈਟਲਿਸਟ';

  @override
  String get blacklist => 'ਬਲੈਕਲਿਸਟ';

  @override
  String get notSet => 'ਸੈੱਟ ਨਹੀਂ ਹੈ';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'ਮੈਟਾਡਾਟਾ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminRefreshMetadata => 'ਮੈਟਾਡੇਟਾ ਤਾਜ਼ਾ ਕਰੋ';

  @override
  String get recursive => 'ਆਵਰਤੀ';

  @override
  String get adminReplaceAllMetadata => 'ਸਾਰਾ ਮੈਟਾਡੇਟਾ ਬਦਲੋ';

  @override
  String get adminMetadataRefreshRequested =>
      'ਮੈਟਾਡੇਟਾ ਰਿਫ੍ਰੈਸ਼ ਦੀ ਬੇਨਤੀ ਕੀਤੀ ਗਈ';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'ਮੈਟਾਡਾਟਾ ਤਾਜ਼ਾ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminNoRemoteMatches => 'ਕੋਈ ਰਿਮੋਟ ਮੇਲ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get adminRemoteResults => 'ਰਿਮੋਟ ਨਤੀਜੇ';

  @override
  String get adminRemoteMetadataApplied => 'ਰਿਮੋਟ ਮੈਟਾਡੇਟਾ ਲਾਗੂ ਕੀਤਾ ਗਿਆ';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'ਰਿਮੋਟ ਖੋਜ ਅਸਫਲ: $error';
  }

  @override
  String get adminUpdateContentType => 'ਸਮੱਗਰੀ ਦੀ ਕਿਸਮ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get adminContentType => 'ਸਮੱਗਰੀ ਦੀ ਕਿਸਮ';

  @override
  String get adminContentTypeUpdated => 'ਸਮੱਗਰੀ ਦੀ ਕਿਸਮ ਅੱਪਡੇਟ ਕੀਤੀ ਗਈ';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'ਸਮੱਗਰੀ ਕਿਸਮ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'ਮੈਟਾਡੇਟਾ ਸੰਪਾਦਕ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminNoPeopleEntries => 'ਕੋਈ ਲੋਕ ਇੰਦਰਾਜ਼';

  @override
  String get adminNoExternalIds => 'ਕੋਈ ਬਾਹਰੀ ਆਈਡੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType ਚਿੱਤਰ ਅੱਪਡੇਟ ਕੀਤਾ';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'ਚਿੱਤਰ ਡਾਊਨਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'ਅਸਮਰਥਿਤ ਚਿੱਤਰ ਫਾਰਮੈਟ';

  @override
  String get adminImageReadFailed => 'ਚੁਣੇ ਗਏ ਚਿੱਤਰ ਨੂੰ ਪੜ੍ਹਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType ਚਿੱਤਰ ਅੱਪਲੋਡ ਕੀਤਾ';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'ਚਿੱਤਰ ਅੱਪਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType ਚਿੱਤਰ ਮਿਟਾਓ';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType ਚਿੱਤਰ ਮਿਟਾਇਆ';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'ਚਿੱਤਰ ਮਿਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminAllProviders => 'ਸਾਰੇ ਪ੍ਰਦਾਤਾ';

  @override
  String get adminNoRemoteImages => 'ਕੋਈ ਰਿਮੋਟ ਚਿੱਤਰ ਨਹੀਂ ਮਿਲੇ';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'ਟਿਊਨਰ ਖੋਜ ਅਸਫਲ: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U ਟਿਊਨਰ';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'ਫਾਈਲ ਜਾਂ URL';

  @override
  String get adminTunerIpAddress => 'ਟਿਊਨਰ IP ਪਤਾ';

  @override
  String get adminTunerFriendlyName => 'ਪਛਾਣ ਨਾਮ';

  @override
  String get adminTunerUserAgent => 'ਯੂਜ਼ਰ ਏਜੰਟ';

  @override
  String get adminTunerCount => 'ਇੱਕੋ ਸਮੇਂ ਕਨੈਕਸ਼ਨ ਸੀਮਾ';

  @override
  String get adminTunerCountHelp =>
      'ਟਿਊਨਰ ਇੱਕੋ ਵਾਰ ਜਿੰਨੀਆਂ ਸਟ੍ਰੀਮਾਂ ਦੀ ਆਗਿਆ ਦਿੰਦਾ ਹੈ ਉਹਨਾਂ ਦੀ ਵੱਧ ਤੋਂ ਵੱਧ ਗਿਣਤੀ। ਅਸੀਮਿਤ ਲਈ 0 \'ਤੇ ਸੈੱਟ ਕਰੋ।';

  @override
  String get adminTunerFallbackBitrate =>
      'ਬੈਕਅੱਪ ਵੱਧ ਤੋਂ ਵੱਧ ਸਟ੍ਰੀਮਿੰਗ ਬਿੱਟਰੇਟ';

  @override
  String get adminTunerImportFavoritesOnly => 'ਸਿਰਫ ਮਨਪਸੰਦ ਚੈਨਲ ਆਯਾਤ ਕਰੋ';

  @override
  String get adminTunerAllowHwTranscoding =>
      'ਹਾਰਡਵੇਅਰ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਕੰਟੇਨਰ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminTunerAllowStreamSharing => 'ਸਟ੍ਰੀਮ ਸਾਂਝਾਕਰਨ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminTunerEnableStreamLooping => 'ਸਟ੍ਰੀਮ ਲੂਪਿੰਗ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminTunerIgnoreDts => 'DTS ਨੂੰ ਨਜ਼ਰਅੰਦਾਜ਼ ਕਰੋ';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'ਇਨਪੁੱਟ ਨੂੰ ਮੂਲ ਫ੍ਰੇਮ ਰੇਟ \'ਤੇ ਪੜ੍ਹੋ';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'ਫਾਈਲ ਜਾਂ URL';

  @override
  String get adminXmltvMoviePrefix => 'ਫਿਲਮ ਅਗੇਤਰ';

  @override
  String get adminXmltvMovieCategories => 'ਫਿਲਮ ਸ਼੍ਰੇਣੀਆਂ';

  @override
  String get adminXmltvCategoriesHelp =>
      'ਕਈ ਸ਼੍ਰੇਣੀਆਂ ਨੂੰ ਲੰਬਕਾਰੀ ਲਾਈਨ ਨਾਲ ਵੱਖ ਕਰੋ।';

  @override
  String get adminXmltvKidsCategories => 'ਬੱਚਿਆਂ ਦੀਆਂ ਸ਼੍ਰੇਣੀਆਂ';

  @override
  String get adminXmltvNewsCategories => 'ਖ਼ਬਰਾਂ ਦੀਆਂ ਸ਼੍ਰੇਣੀਆਂ';

  @override
  String get adminXmltvSportsCategories => 'ਖੇਡ ਸ਼੍ਰੇਣੀਆਂ';

  @override
  String get adminSdUsername => 'ਯੂਜ਼ਰਨੇਮ';

  @override
  String get adminSdPassword => 'ਪਾਸਵਰਡ';

  @override
  String get adminSdCountry => 'ਦੇਸ਼';

  @override
  String get adminSdCountrySelect => 'ਇੱਕ ਦੇਸ਼ ਚੁਣੋ';

  @override
  String get adminSdPostalCode => 'ਡਾਕ ਕੋਡ';

  @override
  String get adminEnableAllTuners => 'ਸਾਰੇ ਟਿਊਨਰ ਸਮਰੱਥ ਕਰੋ';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'ਟਿਊਨਰ ਹਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'ਪ੍ਰਦਾਤਾ ਹਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'ਸੀਰੀਜ਼ ਰਿਕਾਰਡਿੰਗ ਮਾਰਗ';

  @override
  String get adminMovieRecordingPath => 'ਫਿਲਮ ਰਿਕਾਰਡਿੰਗ ਪਾਥ';

  @override
  String get adminGuideDaysAuto => 'ਆਟੋਮੈਟਿਕ';

  @override
  String get adminRecordingPostProcessor => 'ਪੋਸਟ-ਪ੍ਰੋਸੈਸਿੰਗ ਐਪਲੀਕੇਸ਼ਨ ਪਾਥ';

  @override
  String get adminRecordingPostProcessorArgs => 'ਪੋਸਟ-ਪ੍ਰੋਸੈਸਰ ਆਰਗੂਮੈਂਟ';

  @override
  String get adminSaveRecordingNfo => 'ਰਿਕਾਰਡਿੰਗ NFO ਮੈਟਾਡਾਟਾ ਸੇਵ ਕਰੋ';

  @override
  String get adminSaveRecordingImages => 'ਰਿਕਾਰਡਿੰਗ ਚਿੱਤਰ ਸੇਵ ਕਰੋ';

  @override
  String get adminLiveTvSectionPaths => 'ਰਿਕਾਰਡਿੰਗ ਪਾਥ';

  @override
  String get adminLiveTvSectionPostProcessing => 'ਪੋਸਟ-ਪ੍ਰੋਸੈਸਿੰਗ';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'ਸੈਟਿੰਗਾਂ ਸੇਵ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'ਲਾਈਵ ਟੀਵੀ ਪ੍ਰਸ਼ਾਸਨ ਨੂੰ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminTunerDevices => 'ਟਿਊਨਰ ਡਿਵਾਈਸਾਂ';

  @override
  String get adminNoTunerHosts => 'ਕੋਈ ਟਿਊਨਰ ਹੋਸਟ ਕੌਂਫਿਗਰ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminGuideProviders => 'ਗਾਈਡ ਪ੍ਰਦਾਤਾ';

  @override
  String get adminGuideRefreshStarted => 'ਗਾਈਡ ਡੇਟਾ ਤਾਜ਼ਾ ਕਰਨਾ ਸ਼ੁਰੂ ਹੋਇਆ';

  @override
  String get adminGuideRefreshUnavailable =>
      'ਗਾਈਡ ਤਾਜ਼ਾ ਕਰਨ ਦਾ ਕਾਰਜ ਇਸ ਸਰਵਰ \'ਤੇ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get adminNoListingProviders =>
      'ਕੋਈ ਸੂਚੀ ਪ੍ਰਦਾਤਾ ਕੌਂਫਿਗਰ ਨਹੀਂ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminSettingsSaved => 'ਸੈਟਿੰਗਾਂ ਰੱਖਿਅਤ ਕੀਤੀਆਂ ਗਈਆਂ';

  @override
  String get adminBackupsNotAvailable =>
      'ਇਸ ਸਰਵਰ ਬਿਲਡ \'ਤੇ ਬੈਕਅੱਪ ਉਪਲਬਧ ਨਹੀਂ ਹਨ।';

  @override
  String get adminRestoreWarning1 =>
      'ਰੀਸਟੋਰ ਕਰਨਾ ਸਾਰੇ ਮੌਜੂਦਾ ਸਰਵਰ ਡੇਟਾ ਨੂੰ ਬੈਕਅੱਪ ਡੇਟਾ ਨਾਲ ਬਦਲ ਦੇਵੇਗਾ।';

  @override
  String get adminRestoreWarning2 =>
      'ਮੌਜੂਦਾ ਸਰਵਰ ਸੈਟਿੰਗਾਂ, ਉਪਭੋਗਤਾਵਾਂ ਅਤੇ ਲਾਇਬ੍ਰੇਰੀ ਡੇਟਾ ਨੂੰ ਓਵਰਰਾਈਟ ਕੀਤਾ ਜਾਵੇਗਾ।';

  @override
  String get adminRestoreWarning3 => 'ਸਰਵਰ ਬਹਾਲੀ ਤੋਂ ਬਾਅਦ ਮੁੜ ਚਾਲੂ ਹੋ ਜਾਵੇਗਾ।';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'ਹੁਣ ਬੈਕਅੱਪ $name ਬਹਾਲ ਕਰਨਾ ਹੈ?';
  }

  @override
  String get adminBackupsTitle => 'ਬੈਕਅੱਪ';

  @override
  String get adminUnknownDate => 'ਅਗਿਆਤ ਮਿਤੀ';

  @override
  String get adminUnnamedBackup => 'ਬੇਨਾਮ ਬੈਕਅੱਪ';

  @override
  String get adminApply => 'ਲਾਗੂ ਕਰੋ';

  @override
  String get adminLogsTitle => 'ਸਰਵਰ ਲੌਗਸ';

  @override
  String get adminLogsNewestFirst => 'ਸਭ ਤੋਂ ਨਵਾਂ ਪਹਿਲਾ';

  @override
  String get adminLogsOldestFirst => 'ਸਭ ਤੋਂ ਪੁਰਾਣਾ ਪਹਿਲਾ';

  @override
  String get adminLogsJustNow => 'ਹੁਣੇ';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutesਮਿੰਟ ਪਹਿਲਾਂ';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hoursਘੰਟੇ ਪਹਿਲਾਂ';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$daysਦਿਨ ਪਹਿਲਾਂ';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count ਮੇਲ';
  }

  @override
  String get adminLogViewerNoMatches => 'ਕੋਈ ਮੇਲ ਖਾਂਦੀਆਂ ਲਾਈਨਾਂ ਨਹੀਂ ਹਨ';

  @override
  String get adminMetadataEditorTitle => 'ਮੈਟਾਡੇਟਾ ਸੰਪਾਦਕ';

  @override
  String get adminMetadataIdentify => 'ਪਛਾਣੋ';

  @override
  String get adminMetadataType => 'ਟਾਈਪ ਕਰੋ';

  @override
  String get adminMetadataDetails => 'ਵੇਰਵੇ';

  @override
  String get adminMetadataExternalIds => 'ਬਾਹਰੀ ਆਈ.ਡੀ';

  @override
  String get adminMetadataImages => 'ਚਿੱਤਰ';

  @override
  String get adminMetadataFieldTitle => 'ਸਿਰਲੇਖ';

  @override
  String get adminMetadataFieldSortTitle => 'ਕ੍ਰਮਬੱਧ ਸਿਰਲੇਖ';

  @override
  String get adminMetadataFieldOriginalTitle => 'ਮੂਲ ਸਿਰਲੇਖ';

  @override
  String get adminMetadataFieldPremiereDate => 'ਪ੍ਰੀਮੀਅਰ ਦੀ ਮਿਤੀ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'ਸਮਾਪਤੀ ਮਿਤੀ (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'ਉਤਪਾਦਨ ਸਾਲ';

  @override
  String get adminMetadataFieldOfficialRating => 'ਅਧਿਕਾਰਤ ਰੇਟਿੰਗ';

  @override
  String get adminMetadataFieldCommunityRating => 'ਕਮਿਊਨਿਟੀ ਰੇਟਿੰਗ';

  @override
  String get adminMetadataFieldCriticRating => 'ਆਲੋਚਕ ਰੇਟਿੰਗ';

  @override
  String get adminMetadataFieldCustomRating => 'ਕਸਟਮ ਰੇਟਿੰਗ';

  @override
  String get adminMetadataFieldTagline => 'ਟੈਗਲਾਈਨ';

  @override
  String get adminMetadataFieldOverview => 'ਸੰਖੇਪ ਜਾਣਕਾਰੀ';

  @override
  String get adminMetadataFieldDisplayOrder => 'ਦਿਖਾਉਣ ਦਾ ਕ੍ਰਮ';

  @override
  String get adminMetadataDisplayOrderAired => 'ਪ੍ਰਸਾਰਿਤ';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'ਮੂਲ ਪ੍ਰਸਾਰਣ ਮਿਤੀ';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'ਨਿਰਪੇਖ';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'ਡਿਜੀਟਲ';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'ਸਟੋਰੀ ਆਰਕ';

  @override
  String get adminMetadataDisplayOrderProduction => 'ਨਿਰਮਾਣ';

  @override
  String get adminMetadataDisplayOrderTv => 'ਟੀ.ਵੀ';

  @override
  String get adminMetadataDisplayOrderAlternate => 'ਵਿਕਲਪਿਕ';

  @override
  String get adminMetadataDisplayOrderRegional => 'ਖੇਤਰੀ';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'ਵਿਕਲਪਿਕ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'ਸੋਧ ਦੀ ਮਿਤੀ';

  @override
  String get adminMetadataDisplayOrderSortName => 'ਕ੍ਰਮਬੱਧ ਨਾਮ';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'ਰਿਲੀਜ਼ ਮਿਤੀ';

  @override
  String get adminMetadataSettings => 'ਮੈਟਾਡੇਟਾ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminMetadataDownloadLanguage => 'ਤਰਜੀਹੀ ਡਾਊਨਲੋਡ ਭਾਸ਼ਾ';

  @override
  String get adminMetadataCountryRegion => 'ਦੇਸ਼/ਖੇਤਰ';

  @override
  String get adminMetadataInheritHelp =>
      'ਇਸ ਨੂੰ ਡਿਫਾਲਟ \'ਤੇ ਰਹਿਣ ਦਿਓ ਤਾਂ ਜੋ ਪੇਰੈਂਟ ਆਈਟਮ ਜਾਂ ਸਰਵਰ ਡਿਫਾਲਟ ਦੀ ਸੈਟਿੰਗ ਲਾਗੂ ਹੋਵੇ.';

  @override
  String get adminMetadataField3DFormat => '3D ਫਾਰਮੈਟ';

  @override
  String get adminMetadataPersonKindActor => 'ਅਦਾਕਾਰ';

  @override
  String get adminMetadataPersonKindDirector => 'ਨਿਰਦੇਸ਼ਕ';

  @override
  String get adminMetadataPersonKindComposer => 'ਸੰਗੀਤਕਾਰ';

  @override
  String get adminMetadataPersonKindWriter => 'ਲੇਖਕ';

  @override
  String get adminMetadataPersonKindGuestStar => 'ਮਹਿਮਾਨ ਕਲਾਕਾਰ';

  @override
  String get adminMetadataPersonKindProducer => 'ਨਿਰਮਾਤਾ';

  @override
  String get adminMetadataPersonKindConductor => 'ਕੰਡਕਟਰ';

  @override
  String get adminMetadataPersonKindLyricist => 'ਗੀਤਕਾਰ';

  @override
  String get adminMetadataPersonKindArranger => 'ਅਰੇਂਜਰ';

  @override
  String get adminMetadataPersonKindEngineer => 'ਇੰਜੀਨੀਅਰ';

  @override
  String get adminMetadataPersonKindMixer => 'ਮਿਕਸਰ';

  @override
  String get adminMetadataPersonKindRemixer => 'ਰੀਮਿਕਸਰ';

  @override
  String get adminMetadataPersonKindCreator => 'ਸਿਰਜਣਹਾਰ';

  @override
  String get adminMetadataPersonKindArtist => 'ਕਲਾਕਾਰ';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'ਐਲਬਮ ਕਲਾਕਾਰ';

  @override
  String get adminMetadataPersonKindAuthor => 'ਲੇਖਕ';

  @override
  String get adminMetadataPersonKindIllustrator => 'ਚਿੱਤਰਕਾਰ';

  @override
  String get adminMetadataPersonKindPenciller => 'ਪੈਂਸਿਲਰ';

  @override
  String get adminMetadataPersonKindInker => 'ਇਨਕਰ';

  @override
  String get adminMetadataPersonKindColorist => 'ਕਲਰਿਸਟ';

  @override
  String get adminMetadataPersonKindLetterer => 'ਲੈਟਰਰ';

  @override
  String get adminMetadataPersonKindCoverArtist => 'ਕਵਰ ਕਲਾਕਾਰ';

  @override
  String get adminMetadataPersonKindEditor => 'ਸੰਪਾਦਕ';

  @override
  String get adminMetadataPersonKindTranslator => 'ਅਨੁਵਾਦਕ';

  @override
  String get adminMetadataPersonKindNarrator => 'ਨਰੇਟਰ';

  @override
  String get adminMetadataAirDays => 'ਪ੍ਰਸਾਰਣ ਦਿਨ';

  @override
  String get adminMetadataLockItem =>
      'ਭਵਿੱਖ ਵਿੱਚ ਮੈਟਾਡੇਟਾ ਬਦਲਾਅ ਰੋਕਣ ਲਈ ਇਸ ਆਈਟਮ ਨੂੰ ਲਾਕ ਕਰੋ';

  @override
  String get adminMetadataEnabledFields => 'ਚਾਲੂ ਫੀਲਡ';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'ਕਿਸੇ ਫੀਲਡ ਨੂੰ ਲਾਕ ਕਰਨ ਅਤੇ ਇਸ ਦਾ ਡੇਟਾ ਬਦਲਣ ਤੋਂ ਰੋਕਣ ਲਈ ਉਸ ਨੂੰ ਅਣਚੈੱਕ ਕਰੋ.';

  @override
  String get adminMetadataLockFieldName => 'ਨਾਮ';

  @override
  String get adminMetadataLockFieldOverview => 'ਸੰਖੇਪ ਜਾਣਕਾਰੀ';

  @override
  String get adminMetadataLockFieldGenres => 'ਸ਼ੈਲੀਆਂ';

  @override
  String get adminMetadataLockFieldOfficialRating => 'ਮਾਪਿਆਂ ਦੀ ਰੇਟਿੰਗ';

  @override
  String get adminMetadataLockFieldCast => 'ਲੋਕ';

  @override
  String get adminMetadataLockFieldProductionLocations => 'ਨਿਰਮਾਣ ਸਥਾਨ';

  @override
  String get adminMetadataLockFieldBirthLocation => 'ਜਨਮ ਸਥਾਨ';

  @override
  String get adminMetadataLockFieldRuntime => 'ਰਨਟਾਈਮ';

  @override
  String get adminMetadataLockFieldStudios => 'ਸਟੂਡੀਓਜ਼';

  @override
  String get adminMetadataLockFieldTags => 'ਟੈਗਸ';

  @override
  String get adminMetadataGenres => 'ਸ਼ੈਲੀਆਂ';

  @override
  String get adminMetadataTags => 'ਟੈਗਸ';

  @override
  String get adminMetadataStudios => 'ਸਟੂਡੀਓਜ਼';

  @override
  String get adminMetadataPeople => 'ਲੋਕ';

  @override
  String get adminMetadataAddGenre => 'ਸ਼ੈਲੀ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminMetadataAddTag => 'ਟੈਗ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminMetadataAddStudio => 'ਸਟੂਡੀਓ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminMetadataAddPerson => 'ਵਿਅਕਤੀ ਨੂੰ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminMetadataEditPerson => 'ਵਿਅਕਤੀ ਦਾ ਸੰਪਾਦਨ ਕਰੋ';

  @override
  String get adminMetadataRole => 'ਭੂਮਿਕਾ';

  @override
  String get adminMetadataImagePrimary => 'ਪ੍ਰਾਇਮਰੀ';

  @override
  String get adminMetadataImageBackdrop => 'ਬੈਕਡ੍ਰੌਪ';

  @override
  String get adminMetadataImageLogo => 'ਲੋਗੋ';

  @override
  String get adminMetadataImageBanner => 'ਬੈਨਰ';

  @override
  String get adminMetadataImageThumb => 'ਅੰਗੂਠਾ';

  @override
  String get adminMetadataProvider => 'ਪ੍ਰਦਾਤਾ';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType ਚਿੱਤਰ ਅੱਪਡੇਟ ਕੀਤਾ';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType ਚਿੱਤਰ ਅੱਪਲੋਡ ਕੀਤਾ';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType ਚਿੱਤਰ ਮਿਟਾਇਆ';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'ਚਿੱਤਰ ਡਾਊਨਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'ਚੁਣੇ ਗਏ ਚਿੱਤਰ ਨੂੰ ਪੜ੍ਹਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'ਚਿੱਤਰ ਅੱਪਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType ਚਿੱਤਰ ਮਿਟਾਓ';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'ਇਹ ਆਈਟਮ ਤੋਂ ਮੌਜੂਦਾ ਚਿੱਤਰ ਨੂੰ ਹਟਾਉਂਦਾ ਹੈ।';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'ਚਿੱਤਰ ਮਿਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType ਚਿੱਤਰ ਚੁਣੋ';
  }

  @override
  String get adminMetadataUpload => 'ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get adminMetadataUpdate => 'ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get adminMetadataRemoteImage => 'ਰਿਮੋਟ ਚਿੱਤਰ';

  @override
  String get adminPluginsInstalled => 'ਸਥਾਪਿਤ ਕੀਤਾ';

  @override
  String get adminPluginsCatalog => 'ਕੈਟਾਲਾਗ';

  @override
  String get adminPluginsActive => 'ਕਿਰਿਆਸ਼ੀਲ';

  @override
  String get adminPluginsRestart => 'ਰੀਸਟਾਰਟ ਕਰੋ';

  @override
  String get adminPluginsRestartRequired => 'ਮੁੜ-ਚਾਲੂ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get adminPluginsNoSearchResults =>
      'ਕੋਈ ਪਲੱਗਇਨ ਤੁਹਾਡੀ ਖੋਜ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String get adminPluginsNoneInstalled => 'ਕੋਈ ਪਲੱਗਇਨ ਸਥਾਪਤ ਨਹੀਂ ਹਨ';

  @override
  String get adminPluginsNoneActive => 'ਕੋਈ ਕਿਰਿਆਸ਼ੀਲ ਪਲੱਗਇਨ ਨਹੀਂ';

  @override
  String get adminPluginsNoneRequireRestart =>
      'ਕਿਸੇ ਪਲੱਗਇਨ ਲਈ ਸਰਵਰ ਰੀਸਟਾਰਟ ਕਰਨ ਦੀ ਲੋੜ ਨਹੀਂ';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'ਅੱਪਡੇਟ ਉਪਲਬਧ: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'ਅੱਪਡੇਟ ਉਪਲਬਧ ਹੈ';

  @override
  String get adminPluginsPendingRemoval =>
      'ਮੁੜ-ਚਾਲੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਹਟਾਉਣਾ ਬਾਕੀ ਹੈ';

  @override
  String get adminPluginsChangesPending => 'ਬਕਾਇਆ ਮੁੜ-ਚਾਲੂ ਤਬਦੀਲੀਆਂ';

  @override
  String get adminPluginsEnable => 'ਯੋਗ ਕਰੋ';

  @override
  String get adminPluginsDisable => 'ਅਸਮਰੱਥ';

  @override
  String get adminPluginsInstallUpdate => 'ਅੱਪਡੇਟ ਸਥਾਪਤ ਕਰੋ';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'ਅੱਪਡੇਟ ਇੰਸਟਾਲ ਕਰੋ (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'ਕੋਈ ਪੈਕੇਜ ਤੁਹਾਡੀ ਖੋਜ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String get adminPluginsCatalogEmpty => 'ਕੋਈ ਪੈਕੇਜ ਉਪਲਬਧ ਨਹੀਂ ਹਨ';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" ਇੰਸਟਾਲ ਹੋ ਰਿਹਾ ਹੈ...';
  }

  @override
  String get adminPluginDetailExperimental => 'ਪ੍ਰਯੋਗਾਤਮਕ ਏਕੀਕਰਣ';

  @override
  String get adminPluginDetailExperimentalContent =>
      'ਪਲੱਗਇਨ ਸੈਟਿੰਗਾਂ ਏਕੀਕਰਣ ਅਜੇ ਵੀ ਪ੍ਰਯੋਗਾਤਮਕ ਹੈ। ਹੋ ਸਕਦਾ ਹੈ ਕਿ ਕੁਝ ਖੇਤਰ ਜਾਂ ਲੇਆਉਟ ਅਜੇ ਸਹੀ ਢੰਗ ਨਾਲ ਰੈਂਡਰ ਨਾ ਹੋਣ।';

  @override
  String get adminPluginDetailToggle404 =>
      'ਪਲੱਗਇਨ ਨੂੰ ਟੌਗਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ। ਸਰਵਰ ਇਹ ਪਲੱਗਇਨ ਸੰਸਕਰਣ ਨਹੀਂ ਲੱਭ ਸਕਿਆ। ਪਲੱਗਇਨ ਨੂੰ ਤਾਜ਼ਾ ਕਰਨ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get adminPluginDetailToggleDioError =>
      'ਪਲੱਗਇਨ ਨੂੰ ਟੌਗਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ। ਕਿਰਪਾ ਕਰਕੇ ਵੇਰਵਿਆਂ ਲਈ ਸਰਵਰ ਲੌਗਸ ਦੀ ਜਾਂਚ ਕਰੋ।';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name ਸੈਟਿੰਗਾਂ';
  }

  @override
  String get adminPluginDetailDetails => 'ਵੇਰਵੇ';

  @override
  String get adminPluginDetailDeveloper => 'ਵਿਕਾਸਕਾਰ';

  @override
  String get adminPluginDetailRepository => 'ਰਿਪੋਜ਼ਟਰੀ';

  @override
  String get adminPluginDetailBundled => 'ਬੰਡਲ ਕੀਤਾ';

  @override
  String get adminPluginDetailEnablePlugin => 'ਪਲੱਗਇਨ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminPluginDetailRestartRequired =>
      'ਤਬਦੀਲੀਆਂ ਨੂੰ ਲਾਗੂ ਕਰਨ ਲਈ ਇੱਕ ਸਰਵਰ ਰੀਸਟਾਰਟ ਦੀ ਲੋੜ ਹੈ।';

  @override
  String get adminPluginDetailRemovalPending =>
      'ਇਸ ਪਲੱਗਇਨ ਨੂੰ ਸਰਵਰ ਰੀਸਟਾਰਟ ਕਰਨ ਤੋਂ ਬਾਅਦ ਹਟਾ ਦਿੱਤਾ ਜਾਵੇਗਾ।';

  @override
  String get adminPluginDetailMalfunctioned =>
      'ਇਹ ਪਲੱਗਇਨ ਖਰਾਬ ਹੋ ਗਈ ਹੈ ਅਤੇ ਹੋ ਸਕਦਾ ਹੈ ਕਿ ਸਹੀ ਢੰਗ ਨਾਲ ਕੰਮ ਨਾ ਕਰੇ।';

  @override
  String get adminPluginDetailNotSupported =>
      'ਇਹ ਪਲੱਗਇਨ ਮੌਜੂਦਾ ਸਰਵਰ ਸੰਸਕਰਣ ਦੁਆਰਾ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get adminPluginDetailSuperseded =>
      'ਇਸ ਪਲੱਗਇਨ ਨੂੰ ਇੱਕ ਨਵੇਂ ਸੰਸਕਰਣ ਦੁਆਰਾ ਬਦਲ ਦਿੱਤਾ ਗਿਆ ਹੈ।';

  @override
  String adminReposLoadFailed(String error) {
    return 'ਰਿਪੋਜ਼ਟਰੀਆਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminReposRemoveTitle => 'ਰਿਪੋਜ਼ਟਰੀ ਹਟਾਓ';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'ਕੀ ਤੁਸੀਂ ਪੱਕਾ \"$name\" ਨੂੰ ਹਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';
  }

  @override
  String get adminReposRemove => 'ਹਟਾਓ';

  @override
  String adminReposSaveFailed(String error) {
    return 'ਰਿਪੋਜ਼ਟਰੀਆਂ ਸੇਵ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminReposEmpty => 'ਕੋਈ ਰਿਪੋਜ਼ਟਰੀਆਂ ਕੌਂਫਿਗਰ ਨਹੀਂ ਕੀਤੀਆਂ ਗਈਆਂ';

  @override
  String get adminReposEmptySubtitle =>
      'ਉਪਲਬਧ ਪਲੱਗਇਨਾਂ ਨੂੰ ਬ੍ਰਾਊਜ਼ ਕਰਨ ਲਈ ਇੱਕ ਰਿਪੋਜ਼ਟਰੀ ਜੋੜੋ';

  @override
  String get adminReposUnnamed => '(ਬੇਨਾਮ)';

  @override
  String get adminReposEditTitle => 'ਰਿਪੋਜ਼ਟਰੀ ਦਾ ਸੰਪਾਦਨ ਕਰੋ';

  @override
  String get adminReposAddTitle => 'ਰਿਪੋਜ਼ਟਰੀ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminReposUrl => 'ਰਿਪੋਜ਼ਟਰੀ URL';

  @override
  String get adminReposNameHint => 'ਜਿਵੇਂ ਕਿ Jellyfin ਸਥਿਰ';

  @override
  String get adminPluginSettingsInvalidUrl => 'ਅਵੈਧ URL';

  @override
  String get adminGeneralSettingsTitle => 'ਆਮ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminGeneralMetadataLanguage => 'ਤਰਜੀਹੀ ਮੈਟਾਡੇਟਾ ਭਾਸ਼ਾ';

  @override
  String get adminGeneralMetadataLanguageHint => 'ਜਿਵੇਂ ਕਿ en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'ਤਰਜੀਹੀ ਮੈਟਾਡੇਟਾ ਦੇਸ਼';

  @override
  String get adminGeneralMetadataCountryHint => 'ਜਿਵੇਂ ਕਿ US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'ਲਾਇਬ੍ਰੇਰੀ ਸਕੈਨ ਇਕਸਾਰਤਾ';

  @override
  String get adminGeneralImageEncodingLimit => 'ਸਮਾਨਾਂਤਰ ਚਿੱਤਰ ਏਨਕੋਡਿੰਗ ਸੀਮਾ';

  @override
  String get adminUnknownError => 'ਅਗਿਆਤ ਤਰੁੱਟੀ';

  @override
  String get adminBrowse => 'ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get adminCloseBrowser => 'ਬ੍ਰਾਊਜ਼ਰ ਬੰਦ ਕਰੋ';

  @override
  String get adminNetworkingTitle => 'ਨੈੱਟਵਰਕਿੰਗ';

  @override
  String get adminNetworkingRestartWarning =>
      'ਨੈੱਟਵਰਕਿੰਗ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਤਬਦੀਲੀਆਂ ਲਈ ਸਰਵਰ ਨੂੰ ਮੁੜ ਚਾਲੂ ਕਰਨ ਦੀ ਲੋੜ ਹੋ ਸਕਦੀ ਹੈ।';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminNetworkingAddressHint => 'ਜਿਵੇਂ ਕਿ 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'ਜਾਣੇ-ਪਛਾਣੇ ਪ੍ਰੌਕਸੀ';

  @override
  String get adminNetworkingProxyHint => 'ਜਿਵੇਂ ਕਿ 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'ਵ੍ਹਾਈਟਲਿਸਟ';

  @override
  String get adminNetworkingBlacklist => 'ਬਲੈਕਲਿਸਟ';

  @override
  String get adminNetworkingAddEntry => 'ਐਂਟਰੀ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get adminBrandingTitle => 'ਬ੍ਰਾਂਡਿੰਗ';

  @override
  String get adminBrandingLoginDisclaimer => 'ਲੌਗਇਨ ਬੇਦਾਅਵਾ';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'ਲੌਗਇਨ ਫਾਰਮ ਦੇ ਹੇਠਾਂ ਪ੍ਰਦਰਸ਼ਿਤ HTML';

  @override
  String get adminBrandingCustomCss => 'ਕਸਟਮ CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'ਵੈੱਬ ਇੰਟਰਫੇਸ \'ਤੇ ਕਸਟਮ CSS ਲਾਗੂ ਕੀਤਾ ਗਿਆ';

  @override
  String get adminBrandingEnableSplash => 'ਸਪਲੈਸ਼ ਸਕ੍ਰੀਨ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminBrandingSplashUpload => 'ਚਿੱਤਰ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get adminBrandingSplashUploaded => 'ਸਪਲੈਸ਼ਸਕ੍ਰੀਨ ਅੱਪਡੇਟ ਕੀਤੀ';

  @override
  String get adminBrandingSplashUploadFailed =>
      'ਸਪਲੈਸ਼ਸਕ੍ਰੀਨ ਅੱਪਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get adminBrandingSplashDeleted => 'ਸਪਲੈਸ਼ਸਕ੍ਰੀਨ ਹਟਾਈ ਗਈ';

  @override
  String get adminBrandingNoSplash => 'ਕੋਈ ਕਸਟਮ ਸਪਲੈਸ਼ਸਕ੍ਰੀਨ ਨਹੀਂ';

  @override
  String get adminPlaybackHwAccel => 'ਹਾਰਡਵੇਅਰ ਪ੍ਰਵੇਗ';

  @override
  String get adminPlaybackHwAccelLabel => 'ਹਾਰਡਵੇਅਰ ਪ੍ਰਵੇਗ';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'ਹਾਰਡਵੇਅਰ ਏਨਕੋਡਿੰਗ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminPlaybackQsvDevice => 'QSV ਡਿਵਾਈਸ';

  @override
  String get adminPlaybackEnhancedNvdec => 'ਵਧਾਇਆ NVDEC ਡੀਕੋਡਰ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'ਸਿਸਟਮ ਮੂਲ ਹਾਰਡਵੇਅਰ ਡੀਕੋਡਰ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC ਡੀਕੋਡਿੰਗ';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 ਡੀਕੋਡਿੰਗ';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-bit ਡੀਕੋਡਿੰਗ';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit ਡੀਕੋਡਿੰਗ';

  @override
  String get adminPlaybackHwEncodingSection => 'ਹਾਰਡਵੇਅਰ ਏਨਕੋਡਿੰਗ';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC ਏਨਕੋਡਿੰਗ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 ਏਨਕੋਡਿੰਗ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel ਘੱਟ-ਪਾਵਰ H.264 ਏਨਕੋਡਰ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel ਘੱਟ-ਪਾਵਰ HEVC ਏਨਕੋਡਰ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminPlaybackToneMapping => 'ਟੋਨ ਮੈਪਿੰਗ';

  @override
  String get adminPlaybackEnableTonemapping => 'ਟੋਨ ਮੈਪਿੰਗ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP ਟੋਨ ਮੈਪਿੰਗ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox ਟੋਨ ਮੈਪਿੰਗ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'ਟੋਨ ਮੈਪਿੰਗ ਐਲਗੋਰਿਦਮ';

  @override
  String get adminPlaybackTonemappingMode => 'ਟੋਨ ਮੈਪਿੰਗ ਮੋਡ';

  @override
  String get adminPlaybackTonemappingRange => 'ਟੋਨ ਮੈਪਿੰਗ ਰੇਂਜ';

  @override
  String get adminPlaybackTonemappingDesat => 'ਟੋਨ ਮੈਪਿੰਗ ਡੀਸੈਚੁਰੇਸ਼ਨ';

  @override
  String get adminPlaybackTonemappingPeak => 'ਟੋਨ ਮੈਪਿੰਗ ਸਿਖਰ';

  @override
  String get adminPlaybackTonemappingParam => 'ਟੋਨ ਮੈਪਿੰਗ ਪੈਰਾਮੀਟਰ';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'VPP ਟੋਨ ਮੈਪਿੰਗ ਚਮਕ';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP ਟੋਨ ਮੈਪਿੰਗ ਕੰਟ੍ਰਾਸਟ';

  @override
  String get adminPlaybackEncoderPreset => 'ਏਨਕੋਡਰ ਪ੍ਰੀਸੈਟ';

  @override
  String get adminPlaybackH264Crf => 'H.264 ਏਨਕੋਡਿੰਗ CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) ਏਨਕੋਡਿੰਗ CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'ਡੀਇੰਟਰਲੇਸ ਵਿਧੀ';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'ਡੀਇੰਟਰਲੇਸ ਕਰਦੇ ਸਮੇਂ ਫ੍ਰੇਮ ਰੇਟ ਦੁੱਗਣਾ ਕਰੋ';

  @override
  String get adminPlaybackAudioSection => 'ਆਡੀਓ';

  @override
  String get adminPlaybackEnableAudioVbr => 'ਆਡੀਓ VBR ਏਨਕੋਡਿੰਗ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminPlaybackDownmixBoost => 'ਆਡੀਓ ਡਾਊਨਮਿਕਸ ਬੂਸਟ';

  @override
  String get adminPlaybackDownmixAlgorithm => 'ਸਟੀਰੀਓ ਡਾਊਨਮਿਕਸ ਐਲਗੋਰਿਦਮ';

  @override
  String get adminPlaybackMaxMuxingQueue => 'ਵੱਧ ਤੋਂ ਵੱਧ ਮਕਸਿੰਗ ਕਤਾਰ ਆਕਾਰ';

  @override
  String get adminPlaybackAutoOption => 'ਆਟੋ';

  @override
  String get adminPlaybackEncoding => 'ਏਨਕੋਡਿੰਗ';

  @override
  String get adminPlaybackEncodingThreads => 'ਐਨਕੋਡਿੰਗ ਥ੍ਰੈੱਡਸ';

  @override
  String get adminPlaybackFallbackFont => 'ਫਾਲਬੈਕ ਫੌਂਟ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminPlaybackFallbackFontPath => 'ਫਾਲਬੈਕ ਫੌਂਟ ਮਾਰਗ';

  @override
  String get adminPlaybackStreaming => 'ਸਟ੍ਰੀਮਿੰਗ';

  @override
  String get adminResumeVideo => 'ਵੀਡੀਓ';

  @override
  String get adminResumeAudiobooks => 'ਆਡੀਓਬੁੱਕਸ';

  @override
  String get adminStreamingBitrateLimit => 'ਰਿਮੋਟ ਕਲਾਇੰਟ ਬਿਟਰੇਟ ਸੀਮਾ (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'ਬੇਅੰਤ ਲਈ ਖਾਲੀ ਜਾਂ 0 ਛੱਡੋ';

  @override
  String get adminTrickplayHwAccel => 'ਹਾਰਡਵੇਅਰ ਪ੍ਰਵੇਗ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminTrickplayHwEncoding => 'ਹਾਰਡਵੇਅਰ ਏਨਕੋਡਿੰਗ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'ਸਿਰਫ਼ ਕੁੰਜੀ ਫ੍ਰੇਮ ਕੱਢਣ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'ਤੇਜ਼ ਪਰ ਘੱਟ ਸ਼ੁੱਧਤਾ';

  @override
  String get adminTrickplayNonBlocking => 'ਗੈਰ-ਬਲਾਕਿੰਗ';

  @override
  String get adminTrickplayBlocking => 'ਬਲਾਕਿੰਗ';

  @override
  String get adminTrickplayPriorityHigh => 'ਉੱਚ';

  @override
  String get adminTrickplayPriorityAboveNormal => 'ਆਮ ਤੋਂ ਉੱਪਰ';

  @override
  String get adminTrickplayPriorityNormal => 'ਸਧਾਰਣ';

  @override
  String get adminTrickplayPriorityBelowNormal => 'ਸਧਾਰਨ ਤੋਂ ਹੇਠਾਂ';

  @override
  String get adminTrickplayPriorityIdle => 'ਵਿਹਲਾ';

  @override
  String get adminTrickplayImageSettings => 'ਚਿੱਤਰ ਸੈਟਿੰਗਾਂ';

  @override
  String get adminTrickplayInterval => 'ਅੰਤਰਾਲ (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'ਫਰੇਮਾਂ ਨੂੰ ਕਿੰਨੀ ਵਾਰ ਕੈਪਚਰ ਕਰਨਾ ਹੈ';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'ਕਾਮੇ ਨਾਲ ਵੱਖ ਕੀਤੇ ਪਿਕਸਲ ਚੌੜਾਈ (ਉਦਾਹਰਨ ਲਈ 320)';

  @override
  String get adminTrickplayQuality => 'ਗੁਣਵੱਤਾ';

  @override
  String get adminTrickplayQScale => 'ਗੁਣਵੱਤਾ ਦਾ ਪੈਮਾਨਾ';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'ਹੇਠਲੇ ਮੁੱਲ = ਬਿਹਤਰ ਗੁਣਵੱਤਾ, ਵੱਡੀਆਂ ਫਾਈਲਾਂ';

  @override
  String get adminTrickplayJpegQuality => 'JPEG ਗੁਣਵੱਤਾ';

  @override
  String get adminTrickplayProcessing => 'ਪ੍ਰੋਸੈਸਿੰਗ';

  @override
  String get adminTasksEmpty => 'ਕੋਈ ਨਿਯਤ ਕਾਰਜ ਨਹੀਂ ਮਿਲੇ';

  @override
  String get adminTasksNoFilterMatch =>
      'ਕੋਈ ਵੀ ਕਾਰਜ ਮੌਜੂਦਾ ਫਿਲਟਰ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String get adminTaskCancelling => 'ਰੱਦ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get adminTaskRunning => 'ਚੱਲ ਰਿਹਾ ਹੈ...';

  @override
  String get adminTaskNeverRun => 'ਕਦੇ ਨਾ ਦੌੜੋ';

  @override
  String get adminTaskStop => 'ਰੋਕੋ';

  @override
  String get adminRunningTasks => 'ਚੱਲ ਰਹੇ ਕਾਰਜ';

  @override
  String get adminTaskRun => 'ਚਲਾਓ';

  @override
  String get adminTaskDetailLastExecution => 'ਆਖਰੀ ਐਗਜ਼ੀਕਿਊਸ਼ਨ';

  @override
  String get adminTaskDetailStarted => 'ਸ਼ੁਰੂ ਕੀਤਾ';

  @override
  String get adminTaskDetailEnded => 'ਖਤਮ ਹੋ ਗਿਆ';

  @override
  String get adminTaskDetailDuration => 'ਮਿਆਦ';

  @override
  String get adminTaskDetailErrorLabel => 'ਗਲਤੀ:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'ਰੋਜ਼ਾਨਾ $time \'ਤੇ';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'ਹਰ $day ਨੂੰ $time \'ਤੇ';
  }

  @override
  String get adminTaskTriggerStartup => 'ਐਪਲੀਕੇਸ਼ਨ ਸ਼ੁਰੂ ਹੋਣ \'ਤੇ';

  @override
  String get adminTaskTriggerTypeDaily => 'ਰੋਜ਼ਾਨਾ';

  @override
  String get adminTaskTriggerTypeWeekly => 'ਹਫਤਾਵਾਰੀ';

  @override
  String get adminTaskTriggerTypeInterval => 'ਇੱਕ ਅੰਤਰਾਲ \'ਤੇ';

  @override
  String get adminTaskTriggerIntervalLabel => 'ਅੰਤਰਾਲ';

  @override
  String get adminTaskTriggerEveryHour => 'ਹਰ ਘੰਟੇ';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਘੰਟੇ',
      one: '1 ਘੰਟਾ',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'ਸਮਾਂ';

  @override
  String get adminActivityJustNow => 'ਹੁਣੇ';

  @override
  String get adminActivityLastHour => 'ਪਿਛਲੇ ਘੰਟੇ';

  @override
  String get adminActivityToday => 'ਅੱਜ';

  @override
  String get adminActivityYesterday => 'ਕੱਲ੍ਹ';

  @override
  String get adminActivityOlder => 'ਪੁਰਾਣੀ';

  @override
  String adminActivityDaysAgo(int days) {
    return '$daysਦਿਨ ਪਹਿਲਾਂ';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hoursਘੰਟੇ ਪਹਿਲਾਂ';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutesਮਿੰਟ ਪਹਿਲਾਂ';
  }

  @override
  String get adminActivityNow => 'ਹੁਣ';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesਮਿੰਟ';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursਘੰਟੇ';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysਦਿਨ';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'ਸੀਕ ਪ੍ਰੀਵਿਊ ਥੰਬਨੇਲ ਲਈ Trickplay ਚਿੱਤਰ ਬਣਾਉਣਾ ਸੰਰਚਿਤ ਕਰੋ।';

  @override
  String get adminNetworkingPublicHttpsPort => 'ਜਨਤਕ HTTPS ਪੋਰਟ';

  @override
  String get adminNetworkingBaseUrl => 'ਬੇਸ URL';

  @override
  String get adminNetworkingBaseUrlHint => 'ਜਿਵੇਂ /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'ਪਬਲਿਕ HTTP ਪੋਰਟ';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS ਦੀ ਲੋੜ ਹੈ';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'ਸਾਰੀਆਂ ਰਿਮੋਟ ਬੇਨਤੀਆਂ ਨੂੰ HTTPS \'ਤੇ ਰੀਡਾਇਰੈਕਟ ਕਰੋ। ਜੇ ਸਰਵਰ ਕੋਲ ਕੋਈ ਵੈਧ ਸਰਟੀਫਿਕੇਟ ਨਹੀਂ ਹੈ ਤਾਂ ਕੋਈ ਪ੍ਰਭਾਵ ਨਹੀਂ ਹੁੰਦਾ।';

  @override
  String get adminNetworkingCertPassword => 'ਸਰਟੀਫਿਕੇਟ ਪਾਸਵਰਡ';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminNetworkingLocalSubnets => 'LAN ਨੈੱਟਵਰਕ';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'ਰਿਮੋਟ IP ਫਿਲਟਰ';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ਡਿਵਾਈਸ';

  @override
  String get adminPlaybackAutomatic => '0 = ਆਟੋਮੈਟਿਕ';

  @override
  String get adminPlaybackTranscodeTempPath => 'ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਤਾਪਮਾਨ ਮਾਰਗ';

  @override
  String get adminPlaybackSegmentDeletion => 'ਖੰਡ ਨੂੰ ਮਿਟਾਉਣ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminPlaybackSegmentKeep => 'ਖੰਡ ਰੱਖੋ (ਸਕਿੰਟ)';

  @override
  String get adminPlaybackThrottleBuffering => 'ਥ੍ਰੋਟਲ ਬਫਰਿੰਗ';

  @override
  String get adminPlaybackThrottleDelay => 'ਥ੍ਰੋਟਲ ਦੇਰੀ (ਸਕਿੰਟ)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'ਤੁਰੰਤ ਉਪਸਿਰਲੇਖ ਕੱਢਣ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get adminResumeMinPct => 'ਘੱਟੋ-ਘੱਟ ਰੈਜ਼ਿਊਮੇ ਪ੍ਰਤੀਸ਼ਤ';

  @override
  String get adminResumeMinPctSubtitle =>
      'ਪ੍ਰਗਤੀ ਨੂੰ ਬਚਾਉਣ ਲਈ ਸਮੱਗਰੀ ਨੂੰ ਇਸ ਪ੍ਰਤੀਸ਼ਤ ਤੋਂ ਅੱਗੇ ਚਲਾਇਆ ਜਾਣਾ ਚਾਹੀਦਾ ਹੈ';

  @override
  String get adminResumeMaxPct => 'ਅਧਿਕਤਮ ਰੈਜ਼ਿਊਮੇ ਪ੍ਰਤੀਸ਼ਤ';

  @override
  String get adminResumeMaxPctSubtitle =>
      'ਸਮੱਗਰੀ ਨੂੰ ਇਸ ਪ੍ਰਤੀਸ਼ਤ ਤੋਂ ਬਾਅਦ ਪੂਰੀ ਤਰ੍ਹਾਂ ਚਲਾਇਆ ਗਿਆ ਮੰਨਿਆ ਜਾਂਦਾ ਹੈ';

  @override
  String get adminResumeMinDuration => 'ਘੱਟੋ-ਘੱਟ ਰੈਜ਼ਿਊਮੇ ਦੀ ਮਿਆਦ (ਸਕਿੰਟ)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'ਇਸ ਤੋਂ ਛੋਟੀਆਂ ਆਈਟਮਾਂ ਮੁੜ ਸ਼ੁਰੂ ਕਰਨ ਯੋਗ ਨਹੀਂ ਹਨ';

  @override
  String get adminTrickplayScanBehavior => 'ਸਕੈਨ ਵਿਵਹਾਰ';

  @override
  String get adminTrickplayProcessPriority => 'ਪ੍ਰਕਿਰਿਆ ਨੂੰ ਤਰਜੀਹ';

  @override
  String get adminTrickplayTileWidth => 'ਟਾਇਲ ਦੀ ਚੌੜਾਈ';

  @override
  String get adminTrickplayTileHeight => 'ਟਾਇਲ ਦੀ ਉਚਾਈ';

  @override
  String get adminTrickplayProcessThreads => 'ਪ੍ਰਕਿਰਿਆ ਥ੍ਰੈਡਸ';

  @override
  String get adminTrickplayWidthResolutions => 'ਚੌੜਾਈ ਰੈਜ਼ੋਲੂਸ਼ਨ';

  @override
  String get adminMetadataDefault => 'ਡਿਫਾਲਟ';

  @override
  String get adminMetadataContentTypeUpdated => 'ਸਮੱਗਰੀ ਦੀ ਕਿਸਮ ਅੱਪਡੇਟ ਕੀਤੀ ਗਈ';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'ਸਮੱਗਰੀ ਕਿਸਮ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'ਹੌਲੀ ਜਵਾਬ ਸੀਮਾ (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'ਹੌਲੀ ਜਵਾਬ ਚੇਤਾਵਨੀਆਂ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect ਸਮਰੱਥ ਕਰੋ';

  @override
  String get adminGeneralSectionServer => 'ਸਰਵਰ';

  @override
  String get adminGeneralSectionMetadata => 'ਮੈਟਾਡਾਟਾ';

  @override
  String get adminGeneralSectionPaths => 'ਪਾਥ';

  @override
  String get adminGeneralSectionPerformance => 'ਪ੍ਰਦਰਸ਼ਨ';

  @override
  String get adminGeneralCachePath => 'ਕੈਸ਼ ਮਾਰਗ';

  @override
  String get adminGeneralMetadataPath => 'ਮੈਟਾਡੇਟਾ ਮਾਰਗ';

  @override
  String get adminGeneralServerName => 'ਸਰਵਰ ਦਾ ਨਾਮ';

  @override
  String get adminGeneralDisplayLanguage => 'ਤਰਜੀਹੀ ਡਿਸਪਲੇ ਭਾਸ਼ਾ';

  @override
  String get adminSettingsLoadFailed => 'ਸੈਟਿੰਗਾਂ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'ਮੈਪਿੰਗ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'ਸਮਾਂ ਸੀਮਾ: $duration';
  }

  @override
  String get folders => 'ਫੋਲਡਰ';

  @override
  String get libraries => 'ਲਾਇਬ੍ਰੇਰੀਆਂ';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay ਅਯੋਗ ਹੈ';

  @override
  String get syncPlayDisabledMessage =>
      'ਸਮਕਾਲੀ ਪਲੇਬੈਕ ਦੀ ਵਰਤੋਂ ਕਰਨ ਲਈ ਸੈਟਿੰਗਾਂ ਵਿੱਚ SyncPlay ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ।';

  @override
  String get syncPlayServerUnsupportedTitle => 'ਸਰਵਰ ਅਸਮਰਥਿਤ ਹੈ';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay ਨੂੰ ਇੱਕ Jellyfin ਸਰਵਰ ਦੀ ਲੋੜ ਹੈ। ਮੌਜੂਦਾ ਸਰਵਰ ਇਸਦਾ ਸਮਰਥਨ ਨਹੀਂ ਕਰਦਾ ਹੈ।';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay ਸਮੂਹ';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay ਸਮੂਹ';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ਭਾਗੀਦਾਰ',
      one: '# ਭਾਗੀਦਾਰ',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'ਉਡੀਕ ਨੂੰ ਅਣਡਿੱਠ ਕਰੋ';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'ਜਦੋਂ ਇਹ ਡਿਵਾਈਸ ਬਫਰ ਹੁੰਦੀ ਹੈ ਤਾਂ ਸਮੂਹ ਨੂੰ ਨਾ ਫੜੋ';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'ਹੌਲੀ ਮੈਂਬਰਾਂ ਦੀ ਉਡੀਕ ਕੀਤੇ ਬਿਨਾਂ ਸਥਾਨਕ ਤੌਰ \'ਤੇ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get syncPlayRepeat => 'ਦੁਹਰਾਓ';

  @override
  String get syncPlayRepeatSubtitle => 'ਇੱਕ ਆਈਟਮ ਜਾਂ ਪੂਰੀ ਕਤਾਰ ਦੁਹਰਾਓ';

  @override
  String get syncPlayRepeatOne => 'ਇੱਕ';

  @override
  String get syncPlayShuffleSubtitle =>
      'ਕਤਾਰ ਨੂੰ ਕ੍ਰਮ ਅਨੁਸਾਰ ਜਾਂ ਸ਼ਫਲ ਕਰਕੇ ਚਲਾਓ';

  @override
  String get syncPlayShuffleModeShuffled => 'ਸ਼ਫਲ ਕੀਤਾ';

  @override
  String get syncPlayShuffleModeSorted => 'ਕ੍ਰਮਬੱਧ';

  @override
  String get syncPlayParticipantYou => 'ਤੁਸੀਂ';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'ਅਜੇ ਕਤਾਰ ਵਿੱਚ ਕੁਝ ਨਹੀਂ';

  @override
  String get syncPlayOthersCanJoinHint =>
      'ਜਦੋਂ ਤੱਕ ਇਹ ਗਰੁੱਪ ਮੌਜੂਦ ਹੈ, ਹੋਰ ਲੋਕ ਆਪਣੀ SyncPlay ਸਕ੍ਰੀਨ ਤੋਂ ਸ਼ਾਮਲ ਹੋ ਸਕਦੇ ਹਨ.';

  @override
  String get syncPlaySyncCurrentQueue => 'ਮੌਜੂਦਾ ਪਲੇਬੈਕ ਕਤਾਰ ਨੂੰ ਸਿੰਕ ਕਰੋ';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'ਸਮੂਹ ਕਤਾਰ ਨੂੰ ਉਸ ਨਾਲ ਬਦਲੋ ਜੋ ਸਥਾਨਕ ਤੌਰ \'ਤੇ ਚੱਲ ਰਿਹਾ ਹੈ';

  @override
  String get syncPlayLeaveGroup => 'ਗਰੁੱਪ ਛੱਡੋ';

  @override
  String get syncPlayGroupQueue => 'ਸਮੂਹ ਕਤਾਰ';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'ਆਈਟਮ $index';
  }

  @override
  String get syncPlayPlayNow => 'ਹੁਣੇ ਚਲਾਓ';

  @override
  String get syncPlayCreateNewGroup => 'ਇੱਕ ਨਵਾਂ ਸਮੂਹ ਬਣਾਓ';

  @override
  String get syncPlayCreateGroupSubtitle => 'ਜੁੜਨ ਵਾਲੇ ਸਾਰਿਆਂ ਨਾਲ ਮਿਲ ਕੇ ਦੇਖੋ';

  @override
  String get syncPlayGroupName => 'ਸਮੂਹ ਦਾ ਨਾਮ';

  @override
  String get syncPlayDefaultGroupName => 'ਮੇਰਾ SyncPlay ਸਮੂਹ';

  @override
  String get syncPlayCreateGroup => 'ਗਰੁੱਪ ਬਣਾਓ';

  @override
  String get syncPlayAvailableGroups => 'ਉਪਲਬਧ ਸਮੂਹ';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'ਉਪਲਬਧ ਗਰੁੱਪ · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'ਕੋਈ ਸਮੂਹ ਉਪਲਬਧ ਨਹੀਂ ਹਨ';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਹੋਰ ਲੋਕਾਂ ਵੱਲੋਂ ਬਣਾਏ ਗਏ ਗਰੁੱਪ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੇ.';

  @override
  String get syncPlayJoinGroupQuestion => 'SyncPlay ਸਮੂਹ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ?';

  @override
  String get syncPlayJoinGroupWarning =>
      'ਇੱਕ SyncPlay ਸਮੂਹ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਣਾ ਤੁਹਾਡੀ ਮੌਜੂਦਾ ਪਲੇਬੈਕ ਕਤਾਰ ਨੂੰ ਬਦਲ ਸਕਦਾ ਹੈ। ਜਾਰੀ ਰੱਖਣਾ ਹੈ?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'ਕਿਸੇ ਗਰੁੱਪ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਣ ਨਾਲ ਤੁਹਾਡੀ ਮੌਜੂਦਾ ਪਲੇਬੈਕ ਕਤਾਰ ਬਦਲ ਸਕਦੀ ਹੈ.';

  @override
  String get syncPlayJoin => 'ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get syncPlayStateIdle => 'ਵਿਹਲਾ';

  @override
  String get syncPlayStateWaiting => 'ਉਡੀਕ ਕਰ ਰਿਹਾ ਹੈ';

  @override
  String get syncPlayStatePaused => 'ਰੋਕਿਆ ਗਿਆ';

  @override
  String get syncPlayStatePlaying => 'ਖੇਡ ਰਿਹਾ ਹੈ';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay ਸਮੂਹ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਇਆ';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay ਸਮੂਹ ਤੋਂ ਬਾਹਰ ਹੋਇਆ';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay ਪਹੁੰਚ ਅਸਵੀਕਾਰ ਕੀਤੀ ਗਈ';

  @override
  String get syncPlayAccessDeniedMessage =>
      'ਤੁਹਾਡੇ ਕੋਲ ਇਸ SyncPlay ਸਮੂਹ ਵਿੱਚ ਇੱਕ ਜਾਂ ਵੱਧ ਆਈਟਮਾਂ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਹੈ। ਗਰੁੱਪ ਮਾਲਕ ਨੂੰ ਲਾਇਬ੍ਰੇਰੀ ਅਨੁਮਤੀਆਂ ਦੀ ਪੁਸ਼ਟੀ ਕਰਨ ਲਈ ਕਹੋ ਜਾਂ ਕੋਈ ਵੱਖਰੀ ਕਤਾਰ ਚੁਣੋ।';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return '$groupName ਨਾਲ ਪਲੇਬੈਕ ਸਿੰਕ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String get voiceSearchUnavailable => 'ਵੌਇਸ ਖੋਜ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision ਡਾਇਰੈਕਟ ਪਲੇ ਅਸਫਲ';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'ਇਸ Dolby Vision ਸਟ੍ਰੀਮ ਲਈ ਡਾਇਰੈਕਟ ਪਲੇ ਸ਼ੁਰੂ ਕਰਨ ਵਿੱਚ ਅਸਫਲ ਰਿਹਾ। ਕੀ ਸਰਵਰ ਟ੍ਰਾਂਸਕੋਡ ਦੀ ਵਰਤੋਂ ਕਰਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰਨੀ ਹੈ?';

  @override
  String get retryWithTranscode => 'ਟ੍ਰਾਂਸਕੋਡ ਨਾਲ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'ਇਹ ਡਿਵਾਈਸ Dolby Vision ਸਮੱਗਰੀ ਨੂੰ ਸਿੱਧਾ ਡੀਕੋਡ ਨਹੀਂ ਕਰ ਸਕਦੀ। HDR10 ਫਾਲਬੈਕ ਦੀ ਵਰਤੋਂ ਕਰੋ ਜਾਂ ਸਰਵਰ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੀ ਬੇਨਤੀ ਕਰੋ।';

  @override
  String get rememberMyChoice => 'ਮੇਰੀ ਪਸੰਦ ਨੂੰ ਯਾਦ ਰੱਖੋ';

  @override
  String get playHdr10Fallback => 'HDR10 ਫਾਲਬੈਕ ਚਲਾਓ';

  @override
  String get requestTranscode => 'ਟ੍ਰਾਂਸਕੋਡ ਦੀ ਬੇਨਤੀ ਕਰੋ';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ਕਤਾਰਾਂ ਲੱਭੀਆਂ',
      one: '# ਕਤਾਰ ਲੱਭੀ',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'ਸਭ ਦੇਖੋ';

  @override
  String get noItems => 'ਕੋਈ ਆਈਟਮਾਂ ਨਹੀਂ';

  @override
  String get switchUser => 'ਯੂਜ਼ਰ ਬਦਲੋ';

  @override
  String get remoteControl => 'ਰਿਮੋਟ ਕੰਟਰੋਲ';

  @override
  String get mediaBarLoading => 'ਮੀਡੀਆ ਪੱਟੀ ਨੂੰ ਲੋਡ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get mediaBarError => 'ਮੀਡੀਆ ਪੱਟੀ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ ਰਹੀ';

  @override
  String get offlineServerUnavailable =>
      'ਇੰਟਰਨੈੱਟ ਨਾਲ ਕਨੈਕਟ ਕੀਤਾ ਗਿਆ ਹੈ, ਪਰ ਮੌਜੂਦਾ ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get offlineNoInternet =>
      'ਤੁਸੀਂ ਔਫਲਾਈਨ ਹੋ। ਸਿਰਫ਼ ਡਾਊਨਲੋਡ ਕੀਤੀ ਸਮੱਗਰੀ ਉਪਲਬਧ ਹੈ।';

  @override
  String get offlineFileNotAvailable => 'ਫ਼ਾਈਲ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get offlineSwitchServer => 'ਸਰਵਰ ਬਦਲੋ';

  @override
  String get offlineSavedMedia => 'ਸੁਰੱਖਿਅਤ ਕੀਤਾ ਮੀਡੀਆ';

  @override
  String get offlineBannerTitle => 'ਤੁਸੀਂ ਆਫਲਾਈਨ ਹੋ';

  @override
  String get offlineBannerSubtitle => 'ਤੁਹਾਡੇ ਡਾਊਨਲੋਡ ਦਿਖਾ ਰਹੇ ਹਾਂ';

  @override
  String get serverUnreachableBannerTitle =>
      'ਤੁਹਾਡੇ ਸਰਵਰ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਹੋ ਸਕਦੀ';

  @override
  String get serverUnreachableBannerSubtitle =>
      'ਵਾਪਸ ਆਉਣ ਤੱਕ ਡਾਊਨਲੋਡ ਤੋਂ ਚਲਾ ਰਹੇ ਹਾਂ';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'ਰਿਮੋਟ ਪਲੇਬੈਕ';

  @override
  String castControlFailed(String error) {
    return 'ਕਾਸਟ ਕੰਟਰੋਲ ਅਸਫਲ: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind ਕੰਟਰੋਲ';
  }

  @override
  String get castDeviceVolume => 'ਡਿਵਾਈਸ ਵਾਲੀਅਮ';

  @override
  String get castVolumeUnavailable => 'ਅਣਉਪਲਬਧ';

  @override
  String castStopKind(String kind) {
    return '$kind ਰੋਕੋ';
  }

  @override
  String get audioLabel => 'ਆਡੀਓ';

  @override
  String get subtitlesLabel => 'ਉਪਸਿਰਲੇਖ';

  @override
  String get pinConfirmTitle => 'ਪਿੰਨ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get pinSetTitle => 'ਪਿੰਨ ਸੈੱਟ ਕਰੋ';

  @override
  String get pinEnterTitle => 'ਪਿੰਨ ਦਾਖਲ ਕਰੋ';

  @override
  String get pinReenterToConfirm => 'ਪੁਸ਼ਟੀ ਕਰਨ ਲਈ ਆਪਣਾ ਪਿੰਨ ਦੁਬਾਰਾ ਦਾਖਲ ਕਰੋ';

  @override
  String pinEnterNDigit(int length) {
    return '$length-ਅੰਕ ਦਾ PIN ਦਾਖਲ ਕਰੋ';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'ਆਪਣਾ $length-ਅੰਕ ਦਾ PIN ਦਾਖਲ ਕਰੋ';
  }

  @override
  String get kidsMode => 'ਬੱਚਿਆਂ ਦਾ ਮੋਡ';

  @override
  String get kidsModeSubtitle =>
      'ਐਪ ਨੂੰ ਸਰਲ ਬਣਾਓ ਅਤੇ ਬਾਹਰ ਨਿਕਲਣ ਲਈ PIN ਲਾਕ ਲਗਾਓ';

  @override
  String get kidsModeExit => 'ਬੱਚਿਆਂ ਦੇ ਮੋਡ ਤੋਂ ਬਾਹਰ ਨਿਕਲੋ';

  @override
  String get kidsModeExitSubtitle => 'ਪੂਰੀ ਐਪ ਬਹਾਲ ਕਰਨ ਲਈ ਆਪਣਾ PIN ਦਾਖਲ ਕਰੋ';

  @override
  String get kidsModeNoPin =>
      'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਕੋਈ ਕਿਡਜ਼ ਮੋਡ PIN ਨਹੀਂ ਹੈ, ਇਸ ਲਈ ਕਿਡਜ਼ ਮੋਡ ਚਾਲੂ ਰਹੇਗਾ। ਐਪ ਦਾ ਡਾਟਾ ਸਾਫ ਕਰਨ ਨਾਲ ਇਹ ਬੰਦ ਹੋ ਜਾਵੇਗਾ।';

  @override
  String get kidsShowsTitle => 'ਮੇਰੇ ਸ਼ੋਅ';

  @override
  String get kidsShowsSayIt => 'ਬੋਲ ਕੇ ਦੱਸੋ';

  @override
  String get kidsShowsSpellIt => 'ਅੱਖਰ ਜੋੜੋ';

  @override
  String get kidsShowsEmpty => 'ਇੱਥੇ ਅਜੇ ਕੋਈ ਸ਼ੋਅ ਨਹੀਂ';

  @override
  String get kidsSpellPickLetter => 'ਇੱਕ ਅੱਖਰ ਚੁਣੋ';

  @override
  String kidsSpellNoMatch(String letters) {
    return '“$letters” ਨਾਮ ਦਾ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ';
  }

  @override
  String get kidsSpellTryAnother =>
      'ਕੋਈ ਹੋਰ ਅੱਖਰ ਅਜ਼ਮਾਓ, ਜਾਂ ਇਨ੍ਹਾਂ ਵਿੱਚੋਂ ਕੋਈ ਇੱਕ ਚੁਣੋ';

  @override
  String get kidsMoviesTitle => 'ਮੇਰੀਆਂ ਫਿਲਮਾਂ';

  @override
  String get kidsMoviesEmpty => 'ਇੱਥੇ ਅਜੇ ਕੋਈ ਫਿਲਮ ਨਹੀਂ';

  @override
  String get kidsGamesTitle => 'ਮੇਰੀਆਂ ਖੇਡਾਂ';

  @override
  String get kidsGamesEmpty => 'ਇੱਥੇ ਅਜੇ ਕੋਈ ਖੇਡ ਨਹੀਂ';

  @override
  String kidsHomeGreeting(String name) {
    return 'ਹੈਲੋ, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return '$names ਨੂੰ ਪੁੱਛੋ';
  }

  @override
  String get kidsModeAskSubtitle =>
      'ਕਿਡਜ਼ ਮੋਡ ਬੰਦ ਕਰਨ ਲਈ ਉਨ੍ਹਾਂ ਨੂੰ ਸੁਨੇਹਾ ਭੇਜਦਾ ਹੈ';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first ਜਾਂ $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return '$names ਦੇ ਜਵਾਬ ਦੀ ਉਡੀਕ ਹੈ';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title ਨੇ ਹਾਂ ਕਿਹਾ';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ਨੇ ਕਿਹਾ, ਹਾਲੇ ਨਹੀਂ';
  }

  @override
  String get kidsModeAskEnded =>
      'ਕਿਸੇ ਨੇ ਜਵਾਬ ਨਹੀਂ ਦਿੱਤਾ। ਤੁਸੀਂ ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਪੁੱਛ ਸਕਦੇ ਹੋ।';

  @override
  String get kidsModeAskFailed => 'ਸੁਨੇਹਾ ਨਹੀਂ ਪਹੁੰਚਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String kidsAskTitle(String name) {
    return '$name ਨੇ ਕਿਡਜ਼ ਮੋਡ ਛੱਡਣ ਦੀ ਬੇਨਤੀ ਕੀਤੀ ਹੈ';
  }

  @override
  String kidsAskBody(String name) {
    return 'ਮਨਜ਼ੂਰ ਕਰਨ ਨਾਲ $name ਵੱਲੋਂ ਵਰਤੇ ਜਾ ਰਹੇ ਡਿਵਾਈਸ \'ਤੇ ਕਿਡਜ਼ ਮੋਡ ਬੰਦ ਹੋ ਜਾਵੇਗਾ.';
  }

  @override
  String kidsAskApproved(String name) {
    return '$name ਲਈ ਕਿਡਜ਼ ਮੋਡ ਬੰਦ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String kidsAskDenied(String name) {
    return '$name ਲਈ ਕਿਡਜ਼ ਮੋਡ ਚਾਲੂ ਰਹੇਗਾ';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title ਨੇ ਪਹਿਲਾਂ ਹੀ ਜਵਾਬ ਦੇ ਦਿੱਤਾ ਹੈ';
  }

  @override
  String get kidsAskGone => 'ਇਹ ਬੇਨਤੀ ਸਮਾਪਤ ਹੋ ਗਈ ਹੈ';

  @override
  String get kidsAskInKidsMode =>
      'ਇਹ ਡਿਵਾਈਸ ਕਿਡਜ਼ ਮੋਡ ਵਿੱਚ ਹੈ, ਇਸ ਲਈ ਕਿਸੇ ਵੱਡੇ ਵਿਅਕਤੀ ਨੂੰ ਆਪਣੇ ਡਿਵਾਈਸ \'ਤੇ ਜਵਾਬ ਦੇਣਾ ਪਵੇਗਾ.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return '$name \'ਤੇ ਸਵਿੱਚ ਕਰਨ ਲਈ ਕਿਡਜ਼ ਮੋਡ PIN ਦਰਜ ਕਰੋ';
  }

  @override
  String get kidsPlayerWords => 'ਸਕ੍ਰੀਨ \'ਤੇ ਲਿਖਤ';

  @override
  String get kidsPlayerAlmostDone => 'ਲਗਭਗ ਪੂਰਾ ਹੋ ਗਿਆ!';

  @override
  String get pinIncorrect => 'ਗਲਤ ਪਿੰਨ';

  @override
  String pinTryAgainIn(String wait) {
    return 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਕੋਸ਼ਿਸ਼ਾਂ ਹੋ ਗਈਆਂ ਹਨ. $wait ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';
  }

  @override
  String get pinMismatch => 'ਪਿੰਨ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ';

  @override
  String get pinForgot => 'ਪਿੰਨ ਭੁੱਲ ਗਏ ਹੋ?';

  @override
  String get pinClear => 'ਸਾਫ਼ ਕਰੋ';

  @override
  String get pinBackspace => 'ਬੈਕਸਪੇਸ';

  @override
  String get quickConnectAuthorized => 'Quick Connect ਬੇਨਤੀ ਮਨਜ਼ੂਰ ਕੀਤੀ।';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect ਕੋਡ ਅਵੈਧ ਹੈ ਜਾਂ ਮਿਆਦ ਪੁੱਗ ਗਈ ਹੈ।';

  @override
  String get quickConnectNotSupported =>
      'ਇਸ ਸਰਵਰ \'ਤੇ Quick Connect ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect ਕੋਡ ਮਨਜ਼ੂਰ ਕਰਨ ਵਿੱਚ ਅਸਫਲ।';

  @override
  String get quickConnectDisabled => 'ਇਸ ਸਰਵਰ \'ਤੇ Quick Connect ਅਯੋਗ ਹੈ।';

  @override
  String get quickConnectForbidden =>
      'ਤੁਹਾਡਾ ਖਾਤਾ ਇਸ Quick Connect ਬੇਨਤੀ ਨੂੰ ਮਨਜ਼ੂਰ ਨਹੀਂ ਕਰ ਸਕਦਾ।';

  @override
  String get quickConnectNotFound =>
      'Quick Connect ਕੋਡ ਨਹੀਂ ਮਿਲਿਆ। ਨਵਾਂ ਕੋਡ ਅਜ਼ਮਾਓ।';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ਅਸਫਲ: $message';
  }

  @override
  String get quickConnectEnterCode => 'ਕੋਡ ਦਰਜ ਕਰੋ';

  @override
  String get quickConnectAuthorize => 'ਅਧਿਕਾਰਤ ਕਰੋ';

  @override
  String remoteCommandFailed(String error) {
    return 'ਕਮਾਂਡ ਅਸਫਲ: $error';
  }

  @override
  String get remoteControlTitle => 'ਰਿਮੋਟ ਕੰਟਰੋਲ';

  @override
  String get remoteFailedToLoadSessions => 'ਸੈਸ਼ਨਾਂ ਨੂੰ ਲੋਡ ਕਰਨਾ ਅਸਫਲ ਰਿਹਾ';

  @override
  String get remoteNoSessions => 'ਕੋਈ ਨਿਯੰਤਰਣਯੋਗ ਸੈਸ਼ਨ ਨਹੀਂ ਹਨ';

  @override
  String get remoteStartPlayback => 'ਕਿਸੇ ਹੋਰ ਡਿਵਾਈਸ \'ਤੇ ਪਲੇਬੈਕ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get unknownUser => 'ਅਗਿਆਤ';

  @override
  String get unknownItem => 'ਅਗਿਆਤ';

  @override
  String get remoteNothingPlaying => 'ਇਸ ਸੈਸ਼ਨ \'ਤੇ ਕੁਝ ਨਹੀਂ ਚੱਲ ਰਿਹਾ';

  @override
  String get castingStarted => 'ਚੁਣੀ ਗਈ ਡਿਵਾਈਸ \'ਤੇ ਕਾਸਟ ਕਰਨਾ ਸ਼ੁਰੂ ਹੋਇਆ';

  @override
  String castingFailed(String error) {
    return 'ਕਾਸਟਿੰਗ ਸ਼ੁਰੂ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get noRemoteDevices => 'ਕੋਈ ਰਿਮੋਟ ਪਲੇਬੈਕ ਡਿਵਾਈਸ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get noRemoteDevicesIos =>
      'ਕੋਈ ਰਿਮੋਟ ਪਲੇਬੈਕ ਡਿਵਾਈਸ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।\n\niOS \'ਤੇ, AirPlay ਟੀਚੇ ਸਿਮੂਲੇਟਰ ਵਿੱਚ ਅਣਉਪਲਬਧ ਹੋ ਸਕਦੇ ਹਨ।';

  @override
  String get trackActionPlayNext => 'ਅੱਗੇ ਚਲਾਓ';

  @override
  String get trackActionViewDetails => 'ਵੇਰਵੇ ਵੇਖੋ';

  @override
  String get trackActionAddToQueue => 'ਕਤਾਰ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get trackActionAddToPlaylist => 'ਪਲੇਲਿਸਟ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get trackActionCancelDownload => 'ਡਾਊਨਲੋਡ ਰੱਦ ਕਰੋ';

  @override
  String get trackActionDeleteFromPlaylist => 'ਪਲੇਲਿਸਟ ਤੋਂ ਮਿਟਾਓ';

  @override
  String get trackActionMoveUp => 'ਉੱਪਰ ਜਾਓ';

  @override
  String get trackActionMoveDown => 'ਹੇਠਾਂ ਜਾਓ';

  @override
  String get trackActionRemoveFromFavorites => 'ਮਨਪਸੰਦ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get trackActionAddToFavorites => 'ਮਨਪਸੰਦ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get trackActionGoToAlbum => 'ਐਲਬਮ \'ਤੇ ਜਾਓ';

  @override
  String get trackActionGoToArtist => 'ਕਲਾਕਾਰ \'ਤੇ ਜਾਓ';

  @override
  String trackActionDownloading(String name) {
    return '$name ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ...';
  }

  @override
  String get trackActionDeletedFile => 'ਡਾਊਨਲੋਡ ਕੀਤੀ ਫ਼ਾਈਲ ਨੂੰ ਮਿਟਾਇਆ ਗਿਆ';

  @override
  String get trackActionDeleteFileFailed =>
      'ਡਾਊਨਲੋਡ ਕੀਤੀ ਫ਼ਾਈਲ ਨੂੰ ਮਿਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ';

  @override
  String get shuffleBy => 'ਦੁਆਰਾ ਸ਼ਫਲ ਕਰੋ';

  @override
  String get shuffleLibrary => 'ਲਾਇਬ੍ਰੇਰੀ';

  @override
  String get shuffleGenre => 'ਸ਼ੈਲੀ';

  @override
  String get posterDisplayTitle => 'ਡਿਸਪਲੇ';

  @override
  String get posterImageType => 'ਚਿੱਤਰ ਦੀ ਕਿਸਮ';

  @override
  String get imageTypePoster => 'ਪੋਸਟਰ';

  @override
  String get imageTypeThumbnail => 'ਥੰਬਨੇਲ';

  @override
  String get imageTypeBanner => 'ਬੈਨਰ';

  @override
  String get playlistAddFailed => 'ਪਲੇਲਿਸਟ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get playlistCreateFailed => 'ਪਲੇਲਿਸਟ ਬਣਾਉਣ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get playlistNew => 'ਨਵੀਂ ਪਲੇਲਿਸਟ';

  @override
  String get playlistCreate => 'ਬਣਾਓ';

  @override
  String get playlistCreateNew => 'ਨਵੀਂ ਪਲੇਲਿਸਟ ਬਣਾਓ';

  @override
  String get playlistNoneFound => 'ਕੋਈ ਪਲੇਲਿਸਟ ਨਹੀਂ ਮਿਲੀ';

  @override
  String get addToPlaylist => 'ਪਲੇਲਿਸਟ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get removeFromPlaylist => 'ਪਲੇਲਿਸਟ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'ਕੀ $playlist ਵਿੱਚੋਂ $item ਨੂੰ ਹਟਾਉਣਾ ਹੈ?';
  }

  @override
  String get removeFromPlaylistFailed => 'ਪਲੇਲਿਸਟ ਵਿੱਚੋਂ ਹਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ';

  @override
  String get lyricsNotAvailable => 'ਕੋਈ ਬੋਲ ਉਪਲਬਧ ਨਹੀਂ ਹਨ';

  @override
  String get upNext => 'ਅੱਗੇ';

  @override
  String get playNext => 'ਅੱਗੇ ਚਲਾਓ';

  @override
  String get stillWatchingContent =>
      'ਪਲੇਬੈਕ ਨੂੰ ਰੋਕਿਆ ਗਿਆ ਹੈ। ਕੀ ਤੁਸੀਂ ਅਜੇ ਵੀ ਦੇਖ ਰਹੇ ਹੋ?';

  @override
  String get stillWatchingStop => 'ਰੋਕੋ';

  @override
  String get stillWatchingContinue => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String skipSegment(String segment) {
    return '$segment ਛੱਡੋ';
  }

  @override
  String get liveTv => 'ਲਾਈਵ ਟੀ.ਵੀ';

  @override
  String get continueWatchingAndNextUp => 'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ ਅਤੇ ਅੱਗੇ ਵਧੋ';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String get nextEpisode => 'ਅਗਲਾ ਐਪੀਸੋਡ';

  @override
  String get moreFromThisSeason => 'ਇਸ ਸੀਜ਼ਨ ਤੋਂ ਹੋਰ';

  @override
  String get playerTooltipPlaybackSpeed => 'ਪਲੇਬੈਕ ਗਤੀ';

  @override
  String get playerTooltipCastControls => 'ਕਾਸਟ ਕੰਟਰੋਲ';

  @override
  String get playerTooltipPlaybackQuality => 'ਬਿੱਟਰੇਟ';

  @override
  String get playerTooltipEnterFullscreen => 'ਪੂਰੀ ਸਕ੍ਰੀਨ ਵਿੱਚ ਦਾਖਲ ਹੋਵੋ';

  @override
  String get playerTooltipExitFullscreen => 'ਪੂਰੀ ਸਕ੍ਰੀਨ ਤੋਂ ਬਾਹਰ ਜਾਓ';

  @override
  String get playerTooltipFloatOnTop => 'ਸਿਖਰ \'ਤੇ ਫਲੋਟ';

  @override
  String get playerTooltipExitFloatOnTop => 'ਸਿਖਰ \'ਤੇ ਫਲੋਟ ਨੂੰ ਅਸਮਰੱਥ ਕਰੋ';

  @override
  String get playerTooltipPictureInPicture => 'ਪਿਕਚਰ-ਇਨ-ਪਿਕਚਰ';

  @override
  String get playerTooltipExitPictureInPicture =>
      'ਪਿਕਚਰ-ਇਨ-ਪਿਕਚਰ ਤੋਂ ਬਾਹਰ ਨਿਕਲੋ';

  @override
  String get playerPlayingInPictureInPicture =>
      'ਪਿਕਚਰ-ਇਨ-ਪਿਕਚਰ ਵਿੱਚ ਚੱਲ ਰਿਹਾ ਹੈ';

  @override
  String get playerTooltipLockLandscape => 'ਲੈਂਡਸਕੇਪ ਨੂੰ ਲਾਕ ਕਰੋ';

  @override
  String get playerTooltipUnlockOrientation => 'ਰੋਟੇਸ਼ਨ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get playerTooltipPrevious => 'ਪਿਛਲਾ';

  @override
  String get playerTooltipSeekBack => 'ਵਾਪਸ ਭਾਲੋ';

  @override
  String get playerTooltipSeekForward => 'ਅੱਗੇ ਭਾਲੋ';

  @override
  String get playerTooltipMinimize => 'ਪਲੇਅਰ ਛੋਟਾ ਕਰੋ';

  @override
  String get miniPlayerOpenPlayer => 'ਪਲੇਅਰ ਖੋਲ੍ਹੋ';

  @override
  String get contextMenuMarkWatched => 'ਦੇਖੇ ਗਏ ਵਜੋਂ ਨਿਸ਼ਾਨਦੇਹੀ ਕਰੋ';

  @override
  String get contextMenuMarkUnwatched => 'ਅਣਦੇਖੇ ਵਜੋਂ ਨਿਸ਼ਾਨਦੇਹੀ ਕਰੋ';

  @override
  String get contextMenuAddToFavorites => 'ਮਨਪਸੰਦ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get contextMenuRemoveFromFavorites => 'ਮਨਪਸੰਦ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get contextMenuGoToSeason => 'ਸੀਜ਼ਨ \'ਤੇ ਜਾਓ';

  @override
  String get contextMenuGoToSeries => 'ਸੀਰੀਜ਼ \'ਤੇ ਜਾਓ';

  @override
  String get contextMenuHideFromContinueWatching => 'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ ਤੋਂ ਲੁਕਾਓ';

  @override
  String get contextMenuHideFromNextUp => 'ਅਗਲਾ ਤੋਂ ਲੁਕਾਓ';

  @override
  String get contextMenuAddToCollection => 'ਸੰਗ੍ਰਹਿ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get contextMenuRemoveFromCollection => 'ਸੰਗ੍ਰਹਿ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'ਕੀ $collection ਵਿੱਚੋਂ $item ਹਟਾਉਣਾ ਹੈ? ਇਹ ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਰਹੇਗਾ.';
  }

  @override
  String get removeFromCollectionFailed => 'ਸੰਗ੍ਰਹਿ ਵਿੱਚੋਂ ਹਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ';

  @override
  String get settingsAdministrationSubtitle => 'ਸਰਵਰ ਪ੍ਰਸ਼ਾਸਨ ਪੈਨਲ ਤੱਕ ਪਹੁੰਚ';

  @override
  String get settingsDynamicContent => 'ਗਤੀਸ਼ੀਲ ਸਮੱਗਰੀ';

  @override
  String get settingsDynamicContentSubtitle => 'ਮੀਡੀਆ ਬਾਰ ਅਤੇ ਵਿਜ਼ੂਅਲ ਓਵਰਲੇਅ';

  @override
  String get settingsAboutSubtitle => 'ਐਪ ਸੰਸਕਰਣ, ਕਾਨੂੰਨੀ ਜਾਣਕਾਰੀ ਅਤੇ ਕ੍ਰੈਡਿਟ';

  @override
  String get settingsSortServersBy => 'ਸਰਵਰ ਦੁਆਰਾ ਛਾਂਟੋ';

  @override
  String get settingsLastUsed => 'ਆਖਰੀ ਵਾਰ ਵਰਤਿਆ ਗਿਆ';

  @override
  String get settingsAlphabetical => 'ਵਰਣਮਾਲਾ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'ਸਵੈ-ਹਸਤਾਖਰਿਤ ਸਰਟੀਫਿਕੇਟਾਂ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'ਸਵੈ-ਹਸਤਾਖਰਿਤ ਜਾਂ ਪ੍ਰਾਈਵੇਟ-CA TLS ਸਰਟੀਫਿਕੇਟ ਵਰਤਣ ਵਾਲੇ ਸਰਵਰਾਂ \'ਤੇ ਭਰੋਸਾ ਕਰੋ। ਸਿਰਫ ਉਹਨਾਂ ਸਰਵਰਾਂ ਲਈ ਸਮਰੱਥ ਕਰੋ ਜਿਨ੍ਹਾਂ ਨੂੰ ਤੁਸੀਂ ਕੰਟਰੋਲ ਕਰਦੇ ਹੋ। ਇਹ ਸਾਰੇ ਕਨੈਕਸ਼ਨਾਂ ਲਈ ਸਰਟੀਫਿਕੇਟ ਪ੍ਰਮਾਣਿਕਤਾ ਅਯੋਗ ਕਰਦਾ ਹੈ।';

  @override
  String get untrustedServerCertificate =>
      'ਇਸ ਸਰਵਰ ਦਾ ਸਰਟੀਫਿਕੇਟ ਭਰੋਸੇਯੋਗ ਨਹੀਂ ਹੈ. ਜੇ ਇਹ ਤੁਹਾਡਾ ਆਪਣਾ ਸਰਵਰ ਹੈ ਅਤੇ ਸੈਲਫ-ਸਾਈਨਡ ਜਾਂ ਨਿੱਜੀ ਸਰਟੀਫਿਕੇਟ ਵਰਤਦਾ ਹੈ, ਤਾਂ ਤੁਸੀਂ ਇੱਥੇ ਇਸ ਦੀ ਇਜਾਜ਼ਤ ਦੇ ਸਕਦੇ ਹੋ.';

  @override
  String get clientCertTitle => 'ਕਲਾਇੰਟ ਸਰਟੀਫਿਕੇਟ';

  @override
  String clientCertHost(String host) {
    return '$host ਲਈ ਸਰਟੀਫਿਕੇਟ';
  }

  @override
  String get clientCertChooseFile => 'ਫਾਈਲ ਚੁਣੋ';

  @override
  String get clientCertPassword => 'ਸਰਟੀਫਿਕੇਟ ਪਾਸਵਰਡ';

  @override
  String get clientCertStartUpload => 'ਫੋਨ ਤੋਂ ਭੇਜੋ';

  @override
  String get clientCertUploadHint =>
      'ਆਪਣੇ ਫੋਨ ਨਾਲ ਇਸ ਕੋਡ ਨੂੰ ਸਕੈਨ ਕਰੋ, ਜਾਂ ਇਸ ਦੇ ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਪਤਾ ਖੋਲ੍ਹੋ, ਫਿਰ ਫਾਈਲ ਚੁਣੋ ਅਤੇ ਉਸ ਦਾ ਪਾਸਵਰਡ ਦਰਜ ਕਰੋ.';

  @override
  String get clientCertStopUpload => 'ਉਡੀਕ ਬੰਦ ਕਰੋ';

  @override
  String get clientCertNoFileData =>
      'ਫਾਈਲ ਪੜ੍ਹੀ ਨਹੀਂ ਜਾ ਸਕੀ. ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get clientCertPickFailed => 'ਫਾਈਲ ਪਿਕਰ ਖੋਲ੍ਹਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ.';

  @override
  String get clientCertUploadFailed =>
      'ਅਪਲੋਡ ਪੰਨਾ ਸ਼ੁਰੂ ਨਹੀਂ ਹੋ ਸਕਿਆ. ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get clientCertNoSecureStorage =>
      'ਇਸ ਡਿਵਾਈਸ ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਸਟੋਰੇਜ ਨਹੀਂ ਹੈ, ਇਸ ਲਈ ਸਰਟੀਫਿਕੇਟ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਦਾ. Linux \'ਤੇ libsecret ਇੰਸਟਾਲ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get clientCertDecodeFailed =>
      'ਇਸ ਫਾਈਲ ਨੂੰ ਸਰਟੀਫਿਕੇਟ ਵਜੋਂ ਪੜ੍ਹਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ. ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਇਹ .p12 ਜਾਂ .pfx ਫਾਈਲ ਹੈ.';

  @override
  String get clientCertWrongPassword =>
      'ਉਸ ਪਾਸਵਰਡ ਨਾਲ ਇਹ ਸਰਟੀਫਿਕੇਟ ਅਨਲਾਕ ਨਹੀਂ ਹੁੰਦਾ.';

  @override
  String get clientCertRequired =>
      'ਇਸ ਸਰਵਰ ਨੂੰ ਕਲਾਇੰਟ ਸਰਟੀਫਿਕੇਟ (mTLS) ਦੀ ਲੋੜ ਹੈ. ਜਾਰੀ ਰੱਖਣ ਲਈ ਇਸ ਹੋਸਟ ਲਈ ਇੱਕ ਸਰਟੀਫਿਕੇਟ ਸ਼ਾਮਲ ਕਰੋ.';

  @override
  String clientCertExpired(String date) {
    return 'ਇਸ ਸਰਵਰ ਲਈ ਸਰਟੀਫਿਕੇਟ ਦੀ ਮਿਆਦ $date ਨੂੰ ਸਮਾਪਤ ਹੋ ਗਈ ਹੈ. ਜਾਰੀ ਰੱਖਣ ਲਈ ਇਸ ਨੂੰ ਬਦਲੋ.';
  }

  @override
  String get clientCertAddButton => 'ਕਲਾਇੰਟ ਸਰਟੀਫਿਕੇਟ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get settingsClientCertificates => 'ਕਲਾਇੰਟ ਸਰਟੀਫਿਕੇਟ';

  @override
  String get settingsClientCertificatesSubtitle =>
      'ਉਹ ਸਰਟੀਫਿਕੇਟ ਜੋ ਇਹ ਐਪ ਉਨ੍ਹਾਂ ਸਰਵਰਾਂ ਨੂੰ ਪੇਸ਼ ਕਰਦੀ ਹੈ ਜਿਨ੍ਹਾਂ ਨੂੰ ਇਸ ਦੀ ਲੋੜ ਹੈ (mTLS)';

  @override
  String get clientCertSubject => 'ਵਿਸ਼ਾ';

  @override
  String clientCertExpires(String date) {
    return '$date ਨੂੰ ਮਿਆਦ ਸਮਾਪਤ';
  }

  @override
  String get clientCertReplace => 'ਬਦਲੋ';

  @override
  String get clientCertAdd => 'ਸਰਟੀਫਿਕੇਟ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get clientCertAddHostPrompt =>
      'ਕਿਸ ਸਰਵਰ ਹੋਸਟ ਨੂੰ ਸਰਟੀਫਿਕੇਟ ਦੀ ਲੋੜ ਹੈ?';

  @override
  String get itemBlockedByParentalControls => 'ਇਹ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get blockedRatingsCeilingHint =>
      'ਕਿਸੇ ਰੇਟਿੰਗ ਨੂੰ ਬਲਾਕ ਕਰਨ ਨਾਲ ਉਸ ਤੋਂ ਉੱਪਰ ਦੀਆਂ ਸਾਰੀਆਂ ਰੇਟਿੰਗਾਂ ਵੀ ਬਲਾਕ ਹੋ ਜਾਂਦੀਆਂ ਹਨ.';

  @override
  String get blockedRatingsUnrankedSection => 'ਸਿਰਫ ਆਪਣੇ ਆਪ ਨੂੰ ਬਲਾਕ ਕਰਦਾ ਹੈ';

  @override
  String get settingsHomePage => 'ਮੁੱਖ ਪੰਨਾ';

  @override
  String get settingsTwentyFourHourClock => '24-ਘੰਟੇ ਦੀ ਘੜੀ';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'ਜਿੱਥੇ ਵੀ ਘੜੀ ਦਿਖਾਈ ਜਾਂਦੀ ਹੈ ਉੱਥੇ 24-ਘੰਟੇ ਦੇ ਸਮੇਂ ਦੀ ਫਾਰਮੈਟਿੰਗ ਦੀ ਵਰਤੋਂ ਕਰੋ';

  @override
  String get settingsDateFormat => 'ਮਿਤੀ ਫਾਰਮੈਟ';

  @override
  String get settingsDateFormatDescription =>
      'ਕੈਲੰਡਰ ਅਤੇ ਰਿਲੀਜ਼ ਮਿਤੀਆਂ ਲਈ ਮਹੀਨਾ-ਦਿਨ, ਦਿਨ-ਮਹੀਨਾ, ਜਾਂ ਲੋਕੇਲ ਡਿਫਾਲਟ ਵਿੱਚੋਂ ਚੁਣੋ';

  @override
  String get dateFormatSystem => 'ਲੋਕੇਲ ਡਿਫਾਲਟ';

  @override
  String get dateFormatMonthDay => 'ਮਹੀਨਾ / ਦਿਨ (ਨਵੰਬਰ 10)';

  @override
  String get dateFormatDayMonth => 'ਦਿਨ / ਮਹੀਨਾ (10 ਨਵੰਬਰ)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'ਨੈਵੀਗੇਸ਼ਨ ਪੱਟੀ ਵਿੱਚ ਸ਼ਫਲ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'ਨੈਵੀਗੇਸ਼ਨ ਪੱਟੀ ਵਿੱਚ ਸ਼ੈਲੀ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ ਵਿੱਚ ਮਨਪਸੰਦ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'ਜਦੋਂ ਸਰਵਰ ਵਿੱਚ ਲਾਈਵ ਟੀਵੀ ਲਾਈਬ੍ਰੇਰੀ ਹੋਵੇ ਤਾਂ ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ ਵਿੱਚ ਲਾਈਵ ਟੀਵੀ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'ਨੈਵੀਗੇਸ਼ਨ ਪੱਟੀ ਵਿੱਚ ਲਾਇਬ੍ਰੇਰੀਆਂ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ ਵਿੱਚ Seerr ਬਟਨ ਦਿਖਾਓ';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'ਉੱਪਰਲੀ ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ ਵਿੱਚ ਹਮੇਸ਼ਾ ਟੈਕਸਟ ਲੇਬਲ ਦਿਖਾਓ';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'ਪ੍ਰਤੀ ਲਾਇਬ੍ਰੇਰੀ ਹੋਮ ਪੇਜ ਦੀ ਦਿੱਖ ਨੂੰ ਟੌਗਲ ਕਰੋ। ਤਬਦੀਲੀਆਂ ਨੂੰ ਲਾਗੂ ਕਰਨ ਲਈ Moonfin ਨੂੰ ਮੁੜ ਚਾਲੂ ਕਰੋ।';

  @override
  String get settingsMediaBarAndLocalPreviews => 'ਮੀਡੀਆ ਬਾਰ ਅਤੇ ਸਥਾਨਕ ਝਲਕ';

  @override
  String get settingsVisualOverlays => 'ਵਿਜ਼ੂਅਲ ਓਵਰਲੇਅ';

  @override
  String get settingsSeasonalSurprise => 'ਮੌਸਮੀ ਹੈਰਾਨੀ';

  @override
  String get useNativeEmulator => 'ਨੇਟਿਵ ਇਮੂਲੇਸ਼ਨ';

  @override
  String get useNativeEmulatorSubtitle =>
      'EmulatorJS ਵੈੱਬ ਪਲੇਅਰ ਦੀ ਬਜਾਏ ਨੇਟਿਵ ਕੋਰਾਂ ਨਾਲ ਗੇਮਾਂ ਖੇਡੋ';

  @override
  String get emulatorCores => 'ਇਮੂਲੇਟਰ ਕੋਰ';

  @override
  String get emulatorCoresSubtitle =>
      'ਨੇਟਿਵ ਤੌਰ \'ਤੇ ਗੇਮਾਂ ਖੇਡਣ ਲਈ ਸਿਸਟਮ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get emulatorCoresDescription =>
      'ਚੁਣੋ ਕਿ ਕਿਹੜੇ ਸਿਸਟਮ ਇੰਸਟਾਲ ਕਰਨੇ ਹਨ. ਕੋਰ libretro ਪ੍ਰੋਜੈਕਟ ਵੱਲੋਂ ਪ੍ਰਦਾਨ ਕੀਤੇ ਜਾਂਦੇ ਹਨ ਅਤੇ ਗੇਮਾਂ ਨੂੰ ਬ੍ਰਾਊਜ਼ਰ ਵਿਊ ਦੀ ਬਜਾਏ ਨੇਟਿਵ ਤੌਰ \'ਤੇ ਚੱਲਣ ਦਿੰਦੇ ਹਨ.';

  @override
  String get emulatorCoreDownloading => 'ਡਾਊਨਲੋਡ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get emulatorCoreUnavailable => 'ਇਸ ਡਿਵਾਈਸ ਲਈ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';

  @override
  String get emulatorCoreDownloadFailed =>
      'ਕੋਰ ਡਾਊਨਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ. ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system ਸੈਟਿੰਗਾਂ ਨੂੰ ਡਿਫਾਲਟ \'ਤੇ ਰੀਸੈੱਟ ਕਰੋ';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'ਸੈਟਿੰਗਾਂ ਡਿਫਾਲਟ \'ਤੇ ਰੀਸੈੱਟ ਹੋ ਗਈਆਂ ਹਨ.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'ਸੈਟਿੰਗਾਂ ਰੀਸੈੱਟ ਨਹੀਂ ਹੋ ਸਕੀਆਂ. ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get downloadedGames => 'ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਗੇਮਾਂ';

  @override
  String get downloadedGamesSubtitle => 'ਗੇਮ ਫਾਈਲਾਂ ਵੱਲੋਂ ਵਰਤੀ ਗਈ ਥਾਂ ਖਾਲੀ ਕਰੋ';

  @override
  String get downloadedGamesDescription =>
      'ਗੇਮਾਂ ਖੇਡਣ ਤੋਂ ਪਹਿਲਾਂ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਕਾਪੀ ਕੀਤੀਆਂ ਜਾਂਦੀਆਂ ਹਨ. ਥਾਂ ਖਾਲੀ ਕਰਨ ਲਈ ਉਹ ਗੇਮਾਂ ਹਟਾ ਦਿਓ ਜੋ ਤੁਸੀਂ ਪੂਰੀਆਂ ਕਰ ਲਈਆਂ ਹਨ. ਸੇਵ ਡੇਟਾ ਸਰਵਰ \'ਤੇ ਰੱਖਿਆ ਜਾਂਦਾ ਹੈ ਅਤੇ ਮਿਟਾਇਆ ਨਹੀਂ ਜਾਂਦਾ.';

  @override
  String get downloadedGamesEmpty =>
      'ਹਾਲੇ ਤੱਕ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਕੋਈ ਗੇਮ ਡਾਊਨਲੋਡ ਨਹੀਂ ਕੀਤੀ ਗਈ ਹੈ.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count ਗੇਮਾਂ, $size';
  }

  @override
  String get removeAllDownloadedGames => 'ਸਭ ਹਟਾਓ';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'ਕੀ $title ਨੂੰ ਇਸ ਡਿਵਾਈਸ ਤੋਂ ਹਟਾਉਣਾ ਹੈ? ਅਗਲੀ ਵਾਰ ਜਦੋਂ ਤੁਸੀਂ ਇਸ ਨੂੰ ਖੇਡੋਗੇ ਤਾਂ ਇਹ ਦੁਬਾਰਾ ਡਾਊਨਲੋਡ ਹੋ ਜਾਵੇਗੀ.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'ਕੀ ਇਸ ਡਿਵਾਈਸ ਤੋਂ ਸਾਰੀਆਂ ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਗੇਮਾਂ ਹਟਾਉਣੀਆਂ ਹਨ? ਅਗਲੀ ਵਾਰ ਜਦੋਂ ਤੁਸੀਂ ਇਨ੍ਹਾਂ ਨੂੰ ਖੇਡੋਗੇ ਤਾਂ ਇਹ ਦੁਬਾਰਾ ਡਾਊਨਲੋਡ ਹੋ ਜਾਣਗੀਆਂ.';

  @override
  String get settingsHigh => 'ਉੱਚ';

  @override
  String get settingsLow => 'ਘੱਟ';

  @override
  String get settingsCustomPath => 'ਕਸਟਮ ਮਾਰਗ';

  @override
  String get settingsEnterDownloadFolderPath => 'ਡਾਊਨਲੋਡ ਫੋਲਡਰ ਮਾਰਗ ਦਰਜ ਕਰੋ';

  @override
  String get settingsConcurrentDownloads => 'ਸਮਕਾਲੀ ਡਾਊਨਲੋਡ';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'ਇੱਕ ਵਾਰ ਵਿੱਚ ਡਾਊਨਲੋਡ ਕਰਨ ਲਈ ਆਈਟਮਾਂ ਦੀ ਅਧਿਕਤਮ ਸੰਖਿਆ।';

  @override
  String get settingsAppInfo => 'ਐਪ ਜਾਣਕਾਰੀ';

  @override
  String get settingsReportAnIssue => 'ਕਿਸੇ ਮੁੱਦੇ ਦੀ ਰਿਪੋਰਟ ਕਰੋ';

  @override
  String get settingsReportAnIssueSubtitle => 'GitHub \'ਤੇ ਮੁੱਦਾ ਟਰੈਕਰ ਖੋਲ੍ਹੋ';

  @override
  String get settingsJoinDiscord => 'Discord ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get settingsJoinDiscordSubtitle => 'ਭਾਈਚਾਰੇ ਨਾਲ ਗੱਲਬਾਤ ਕਰੋ';

  @override
  String get settingsJoinTheDiscord => 'Discord ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get settingsSupportMoonfin => 'ਸਹਾਇਤਾ Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'ਡਿਵੈਲਪਰ ਨੂੰ ਇੱਕ ਕੌਫੀ ਦਾਨ ਕਰੋ';

  @override
  String get settingsLegal => 'ਕਾਨੂੰਨੀ';

  @override
  String get settingsLicenses => 'ਲਾਇਸੰਸ';

  @override
  String get settingsOpenSourceLicenseNotices => 'ਓਪਨ-ਸੋਰਸ ਲਾਇਸੰਸ ਨੋਟਿਸ';

  @override
  String get settingsPrivacyPolicy => 'ਪਰਾਈਵੇਟ ਨੀਤੀ';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moonfin ਤੁਹਾਡੇ ਡੇਟਾ ਨੂੰ ਕਿਵੇਂ ਸੰਭਾਲਦਾ ਹੈ';

  @override
  String get settingsCheckForUpdates => 'ਅੱਪਡੇਟਾਂ ਦੀ ਜਾਂਚ ਕਰੋ';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'ਨਵੀਨਤਮ Moonfin ਰੀਲੀਜ਼ ਦੀ ਜਾਂਚ ਕਰੋ';

  @override
  String get settingsBoth => 'ਦੋਵੇਂ';

  @override
  String get settingsShuffleContentTypeFilter =>
      'ਸਮਗਰੀ ਕਿਸਮ ਫਿਲਟਰ ਨੂੰ ਸ਼ਫਲ ਕਰੋ';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'ਆਡੀਓ ਟਰੈਕ, ਪ੍ਰੋਸੈਸਿੰਗ, ਅਤੇ ਪਾਸਥਰੂ ਵਿਕਲਪ';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'ਆਟੋਮੇਟਿਡ ਪਲੇਬੈਕ ਅਤੇ ਸੀਕਵੈਂਸਿੰਗ';

  @override
  String get settingsSyncplaySubtitle => 'ਸਮੂਹ ਸੈਸ਼ਨਾਂ ਲਈ ਸਮਕਾਲੀਕਰਨ ਤਰਕ';

  @override
  String get settingsSkipIntrosAndOutros => 'Intros ਅਤੇ Outros ਨੂੰ ਛੱਡਣਾ ਹੈ?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment ਹਿੱਸੇ';
  }

  @override
  String get settingsMediaSegmentCountdown => 'ਮੀਡੀਆ ਖੰਡ ਕਾਊਂਟਡਾਊਨ';

  @override
  String get settingsProgressBar => 'ਪ੍ਰਗਤੀ ਬਾਰ';

  @override
  String get settingsTimer => 'ਟਾਈਮਰ';

  @override
  String get settingsNone => 'ਕੋਈ ਨਹੀਂ';

  @override
  String get settingsSkipButtonAutoHide => 'ਛੱਡੋ ਬਟਨ ਆਪਣੇ-ਆਪ ਲੁਕਾਓ';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'ਕੁਝ ਸਕਿੰਟਾਂ ਬਾਅਦ ਇੰਟਰੋ ਅਤੇ ਆਊਟਰੋ ਛੱਡਣ ਵਾਲਾ ਬਟਨ ਆਪਣੇ-ਆਪ ਹਟਾਓ.';

  @override
  String get settingsPromptUser => 'ਪ੍ਰੋਂਪਟ ਯੂਜ਼ਰ';

  @override
  String get settingsSkip => 'ਛੱਡੋ';

  @override
  String get settingsDoNothing => 'ਕੁਝ ਨਾ ਕਰੋ';

  @override
  String get settingsMaxBitrateDescription =>
      'ਸਟ੍ਰੀਮਿੰਗ ਬਿੱਟਰੇਟ ਨੂੰ ਕੈਪ ਕਰੋ। ਇਸ ਥ੍ਰੈਸ਼ਹੋਲਡ ਤੋਂ ਉੱਪਰ ਦੀ ਸਮੱਗਰੀ ਨੂੰ ਫਿੱਟ ਕਰਨ ਲਈ ਟ੍ਰਾਂਸਕੋਡ ਕੀਤਾ ਜਾਵੇਗਾ।';

  @override
  String get settingsMaxResolutionDescription =>
      'ਵੱਧ ਤੋਂ ਵੱਧ ਰੈਜ਼ੋਲਿਊਸ਼ਨ ਨੂੰ ਸੀਮਿਤ ਕਰੋ ਜੋ ਖਿਡਾਰੀ ਬੇਨਤੀ ਕਰੇਗਾ। ਉੱਚ-ਰੈਜ਼ੋਲੂਸ਼ਨ ਸਮੱਗਰੀ ਨੂੰ ਹੇਠਾਂ ਟ੍ਰਾਂਸਕੋਡ ਕੀਤਾ ਜਾਵੇਗਾ।';

  @override
  String get settingsPlayerZoomDescription =>
      'ਸਕ੍ਰੀਨ ਨੂੰ ਫਿੱਟ ਕਰਨ ਲਈ ਵੀਡੀਓ ਨੂੰ ਕਿਵੇਂ ਸਕੇਲ ਕੀਤਾ ਜਾਣਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get settingsPlaybackEngineAndroidTv => 'ਪਲੇਬੈਕ ਇੰਜਣ (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV ਡੀਵਾਈਸਾਂ \'ਤੇ ਪੂਰਵ-ਨਿਰਧਾਰਤ ਪਲੇਬੈਕ ਇੰਜਣ ਚੁਣੋ। ਬਦਲਾਅ ਅਗਲੇ ਪਲੇਬੈਕ ਸੈਸ਼ਨ \'ਤੇ ਲਾਗੂ ਹੁੰਦੇ ਹਨ।';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (ਸਿਫ਼ਾਰਸ਼ੀ)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (ਵਿਰਾਸਤੀ)';

  @override
  String get settingsRedetectDisplay => 'ਡਿਸਪਲੇਅ ਦੀ ਮੁੜ ਪਛਾਣ ਕਰੋ';

  @override
  String get settingsRedetectDisplayDescription =>
      'ਟੀਵੀ ਤੋਂ ਦੁਬਾਰਾ ਪੁੱਛੋ ਕਿ ਇਹ ਕਿਹੜੇ HDR ਫਾਰਮੈਟਾਂ ਦਾ ਸਮਰਥਨ ਕਰਦਾ ਹੈ. ਜੇ ਟੀਵੀ ਜਾਂ ਰਿਸੀਵਰ ਦੇਰੀ ਨਾਲ ਚਾਲੂ ਹੋਣ ਤੋਂ ਬਾਅਦ Dolby Vision ਜਾਂ HDR10 ਟਾਈਟਲ ਟ੍ਰਾਂਸਕੋਡ ਹੋ ਰਹੇ ਹਨ, ਤਾਂ ਇਸ ਦੀ ਵਰਤੋਂ ਕਰੋ.';

  @override
  String get settingsDisplayIsSdr => 'ਮੇਰਾ ਟੀਵੀ HDR ਨਹੀਂ ਹੈ';

  @override
  String get settingsDisplayIsSdrDescription =>
      'ਇਸ ਡਿਸਪਲੇਅ ਲਈ HDR ਸਮਰਥਨ ਦੀ ਜਾਣਕਾਰੀ ਭੇਜਣੀ ਬੰਦ ਕਰੋ. ਇਸ ਦੀ ਵਰਤੋਂ ਸਿਰਫ ਉਦੋਂ ਕਰੋ ਜੇ ਪਛਾਣ ਲਗਾਤਾਰ ਅਜਿਹਾ HDR ਦਿਖਾ ਰਹੀ ਹੋਵੇ ਜੋ ਤੁਹਾਡਾ ਟੀਵੀ ਅਸਲ ਵਿੱਚ ਨਹੀਂ ਦਿਖਾ ਸਕਦਾ.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'ਡਿਸਪਲੇਅ ਦੀ ਮੁੜ ਪਛਾਣ ਹੋਈ: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'ਕੋਈ HDR ਫਾਰਮੈਟ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get settingsDisplayMarkedSdr => 'ਡਿਸਪਲੇਅ SDR ਵਜੋਂ ਸੁਰੱਖਿਅਤ ਹੋਇਆ';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision ਫਾਲਬੈਕ';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision ਡੀਕੋਡਿੰਗ ਤੋਂ ਬਿਨਾਂ ਡਿਵਾਈਸਾਂ \'ਤੇ Dolby Vision ਸਿਰਲੇਖਾਂ ਲਈ ਵਿਵਹਾਰ।';

  @override
  String get settingsAskEachTime => 'ਹਰ ਵਾਰ ਪੁੱਛੋ';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 ਫਾਲਬੈਕ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get settingsPreferServerTranscode => 'ਸਰਵਰ ਟ੍ਰਾਂਸਕੋਡ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision ਪ੍ਰੋਫਾਈਲ 7 ਡਾਇਰੈਕਟ ਪਲੇ';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'ਨਿਯੰਤਰਣ ਕਰਦਾ ਹੈ ਕਿ ਕੀ Dolby Vision ਪ੍ਰੋਫਾਈਲ 7 ਐਨਹਾਂਸਮੈਂਟ-ਲੇਅਰ ਸਟ੍ਰੀਮਾਂ ਨੂੰ ਨਿਰਦੇਸ਼ਿਤ ਕਰਨਾ ਚਾਹੀਦਾ ਹੈ।';

  @override
  String get settingsAutoAftkrtEnabled => 'ਆਟੋ';

  @override
  String get settingsEnabledOnThisDevice => 'ਸਮਰੱਥ';

  @override
  String get settingsDisabledPreferTranscode => 'ਬੰਦ';

  @override
  String get settingsResumeRewindDescription =>
      'ਪਲੇਬੈਕ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰਨ ਵੇਲੇ (ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ ਜਾਂ ਮੀਡੀਆ ਆਈਟਮ ਪੰਨੇ ਤੋਂ), ਕਿੰਨੇ ਸਕਿੰਟਾਂ ਨੂੰ ਮੁੜ ਚਾਲੂ ਕਰਨਾ ਚਾਹੀਦਾ ਹੈ?';

  @override
  String get settingsUnpauseRewindDescription =>
      'ਵਿਰਾਮ ਬਟਨ ਨੂੰ ਦਬਾਉਣ ਤੋਂ ਬਾਅਦ ਪਲੇਬੈਕ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰਨ ਵੇਲੇ, ਕਿੰਨੇ ਸਕਿੰਟਾਂ ਨੂੰ ਮੁੜ ਚਾਲੂ ਕਰਨਾ ਚਾਹੀਦਾ ਹੈ?';

  @override
  String get settingsSkipBackLengthDescription =>
      'ਰਿਵਾਈਂਡ ਬਟਨ ਦਬਾਉਣ ਤੋਂ ਬਾਅਦ ਕਿੰਨੇ ਸਕਿੰਟ ਪਿੱਛੇ ਛਾਲ ਮਾਰਨੀ ਹੈ।';

  @override
  String get settingsOneSecond => '1 ਸਕਿੰਟ';

  @override
  String get settingsThreeSeconds => '3 ਸਕਿੰਟ';

  @override
  String get settingsFortyFiveSeconds => '45 ਸਕਿੰਟ';

  @override
  String get settingsSixtySeconds => '60 ਸਕਿੰਟ';

  @override
  String get settingsSkipForwardLengthDescription =>
      'ਫਾਸਟ ਫਾਰਵਰਡ ਬਟਨ ਨੂੰ ਦਬਾਉਣ ਤੋਂ ਬਾਅਦ ਕਿੰਨੇ ਸਕਿੰਟ ਅੱਗੇ ਛਾਲ ਮਾਰਨੀ ਹੈ।';

  @override
  String get settingsHideControlsAfter => 'ਇਸ ਤੋਂ ਬਾਅਦ ਕੰਟਰੋਲ ਲੁਕਾਓ';

  @override
  String get settingsHideControlsAfterDescription =>
      'ਤੁਹਾਡੇ ਆਖਰੀ ਬਟਨ ਦਬਾਉਣ, ਟੈਪ ਕਰਨ ਜਾਂ ਮਾਊਸ ਹਿਲਾਉਣ ਤੋਂ ਬਾਅਦ ਪਲੇਅਰ ਕੰਟਰੋਲ ਕਿੰਨੀ ਦੇਰ ਤੱਕ ਸਕ੍ਰੀਨ \'ਤੇ ਰਹਿੰਦੇ ਹਨ.';

  @override
  String get settingsHdrControlsDimming => 'HDR ਵਿੱਚ ਕੰਟਰੋਲ ਮੱਧਮ ਕਰੋ';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'HDR ਵੀਡੀਓ ਦੇ ਨਾਲ ਚਿੱਟਾ ਰੰਗ ਕਾਫੀ ਤੇਜ਼ ਦਿਖਾਈ ਦਿੰਦਾ ਹੈ, ਇਸ ਲਈ ਚੱਲਦੇ ਸਮੇਂ ਪਲੇਅਰ ਕੰਟਰੋਲ ਇੰਨੇ ਮੱਧਮ ਹੋ ਜਾਂਦੇ ਹਨ.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 ਨੂੰ ਬਾਹਰੀ ਡੀਕੋਡਰ';

  @override
  String get settingsCinemaMode => 'ਸਿਨੇਮਾ ਮੋਡ';

  @override
  String get settingsCinemaModeSubtitle =>
      'ਮੁੱਖ ਵਿਸ਼ੇਸ਼ਤਾ ਤੋਂ ਪਹਿਲਾਂ ਟ੍ਰੇਲਰ/ਪ੍ਰੀਰੋਲ ਚਲਾਓ';

  @override
  String get settingsCinemaModeEpisodes => 'ਐਪੀਸੋਡਾਂ ਲਈ ਸਿਨੇਮਾ ਮੋਡ';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'ਟੀਵੀ ਐਪੀਸੋਡਾਂ ਤੋਂ ਪਹਿਲਾਂ ਪ੍ਰੀਰੋਲ ਵੀ ਚਲਾਓ';

  @override
  String get settingsNextUpDisplayDescription =>
      'ਵਿਸਤ੍ਰਿਤ ਐਪੀਸੋਡ ਆਰਟਵਰਕ ਅਤੇ ਵਰਣਨ ਦੇ ਨਾਲ ਇੱਕ ਪੂਰਾ ਕਾਰਡ ਦਿਖਾਉਂਦਾ ਹੈ। ਨਿਊਨਤਮ ਇੱਕ ਸੰਖੇਪ ਕਾਊਂਟਡਾਊਨ ਓਵਰਲੇ ਦਿਖਾਉਂਦਾ ਹੈ। ਅਯੋਗ ਪ੍ਰੋਂਪਟ ਨੂੰ ਪੂਰੀ ਤਰ੍ਹਾਂ ਲੁਕਾਉਂਦਾ ਹੈ।';

  @override
  String get settingsShort => 'ਛੋਟਾ';

  @override
  String get settingsLong => 'ਲੰਬੀ';

  @override
  String get settingsVeryLong => 'ਬਹੁਤ ਲੰਬਾ';

  @override
  String get settingsVideoStartDelay => 'ਵੀਡੀਓ ਸ਼ੁਰੂ ਕਰਨ ਵਿੱਚ ਦੇਰੀ';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'ਲਾਈਵ ਟੀਵੀ ਡਾਇਰੈਕਟ';

  @override
  String get settingsLiveTvDirectSubtitle => 'ਲਾਈਵ ਟੀਵੀ ਲਈ ਸਿੱਧਾ ਪਲੇ ਚਾਲੂ ਕਰੋ';

  @override
  String get settingsOpenGroups => 'ਗਰੁੱਪ ਖੋਲ੍ਹੋ';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay ਸਮੂਹ ਬਣਾਓ, ਸ਼ਾਮਲ ਹੋਵੋ ਜਾਂ ਪ੍ਰਬੰਧਿਤ ਕਰੋ';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay ਸਮਰਥਿਤ';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'ਸਮੂਹ ਦੇਖਣ ਦੀਆਂ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get settingsSyncplayButton => 'SyncPlay ਬਟਨ';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'ਨੈਵੀਗੇਸ਼ਨ ਪੱਟੀ \'ਤੇ SyncPlay ਬਟਨ ਦਿਖਾਓ';

  @override
  String get settingsSyncplayAdvancedCorrection => 'ਉੱਨਤ ਸੁਧਾਰ';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'ਵਧੀਆ ਸਮਕਾਲੀ ਤਰਕ ਨੂੰ ਸਮਰੱਥ ਬਣਾਓ';

  @override
  String get settingsSyncplaySyncCorrection => 'ਸਿੰਕ ਸੁਧਾਰ';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'ਸਿੰਕ ਵਿੱਚ ਰਹਿਣ ਲਈ ਪਲੇਬੈਕ ਨੂੰ ਆਟੋਮੈਟਿਕਲੀ ਵਿਵਸਥਿਤ ਕਰੋ';

  @override
  String get settingsSyncplaySpeedToSync => 'ਸਿੰਕ ਕਰਨ ਦੀ ਗਤੀ';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'ਸਿੰਕ ਕਰਨ ਲਈ ਪਲੇਬੈਕ ਸਪੀਡ ਐਡਜਸਟਮੈਂਟ ਦੀ ਵਰਤੋਂ ਕਰੋ';

  @override
  String get settingsSyncplaySkipToSync => 'ਸਿੰਕ \'ਤੇ ਜਾਓ';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'ਸਿੰਕ ਕਰਨ ਲਈ ਖੋਜ ਦੀ ਵਰਤੋਂ ਕਰੋ';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'ਘੱਟੋ-ਘੱਟ ਸਪੀਡ ਦੇਰੀ';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'ਅਧਿਕਤਮ ਸਪੀਡ ਦੇਰੀ';

  @override
  String get settingsSyncplaySpeedDuration => 'ਗਤੀ ਦੀ ਮਿਆਦ';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'ਘੱਟੋ-ਘੱਟ ਦੇਰੀ ਛੱਡੋ';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay ਵਾਧੂ ਔਫਸੈੱਟ';

  @override
  String get onNow => 'ਹੁਣ \'ਤੇ';

  @override
  String get collections => 'ਸੰਗ੍ਰਹਿ';

  @override
  String get lastPlayed => 'ਆਖਰੀ ਵਾਰ ਖੇਡਿਆ ਗਿਆ';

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
    return 'ਹਾਲ ਹੀ ਵਿੱਚ ਜਾਰੀ $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'ਅਗਲਾ ਐਪੀਸੋਡ ਆਟੋਪਲੇ ਕਰੋ';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'ਉਪਲਬਧ ਹੋਣ \'ਤੇ ਅਗਲਾ ਐਪੀਸੋਡ ਆਪਣੇ-ਆਪ ਚਲਾਓ।';

  @override
  String get skipSilenceTitle => 'ਚੁੱਪ ਛੱਡੋ';

  @override
  String get skipSilenceSubtitle =>
      'ਜਦੋਂ ਸਟ੍ਰੀਮ ਸਮਰਥਨ ਕਰਦੀ ਹੈ ਤਾਂ ਚੁੱਪ ਆਡੀਓ ਖੰਡ ਆਪਣੇ-ਆਪ ਛੱਡੋ।';

  @override
  String get allowExternalAudioEffectsTitle =>
      'ਬਾਹਰੀ ਆਡੀਓ ਪ੍ਰਭਾਵਾਂ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'ਇਕੁਅਲਾਈਜ਼ਰ ਅਤੇ ਪ੍ਰਭਾਵ ਐਪਾਂ (ਜਿਵੇਂ Wavelet) ਨੂੰ Media3 ਪਲੇਬੈਕ ਸੈਸ਼ਨਾਂ ਨਾਲ ਜੁੜਨ ਦੀ ਆਗਿਆ ਦਿਓ।';

  @override
  String get disableTunnelingTitle => 'ਟਨਲਿੰਗ ਅਯੋਗ ਕਰੋ';

  @override
  String get disableTunnelingSubtitle =>
      'ਗੈਰ-ਟਨਲਡ ਪਲੇਬੈਕ ਲਾਗੂ ਕਰੋ। ਟਨਲਿੰਗ ਆਡੀਓ/ਵੀਡੀਓ ਵਿਘਨ ਵਾਲੇ ਡਿਵਾਈਸਾਂ \'ਤੇ ਲਾਭਦਾਇਕ।';

  @override
  String get enableTunnelingTitle => 'ਟਨਲਿੰਗ ਸਮਰੱਥ ਕਰੋ';

  @override
  String get enableTunnelingSubtitle =>
      'ਉੱਨਤ। ਆਡੀਓ ਅਤੇ ਵੀਡੀਓ ਨੂੰ ਇੱਕ ਜੁੜੇ ਹੋਏ ਹਾਰਡਵੇਅਰ ਪਾਥ ਰਾਹੀਂ ਭੇਜਦਾ ਹੈ। ਡਿਫਾਲਟ ਰੂਪ ਵਿੱਚ ਬੰਦ ਕਿਉਂਕਿ ਇਹ ਕੁਝ ਡਿਵਾਈਸਾਂ \'ਤੇ ਆਡੀਓ/ਵੀਡੀਓ ਡ੍ਰੌਪਆਉਟ ਦਾ ਕਾਰਨ ਬਣਦਾ ਹੈ।';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision ਪ੍ਰੋਫਾਈਲ 7 ਨੂੰ HEVC ਨਾਲ ਮੈਪ ਕਰੋ';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'ਗੈਰ-DV ਡਿਵਾਈਸਾਂ \'ਤੇ Dolby Vision ਪ੍ਰੋਫਾਈਲ 7 ਸਟ੍ਰੀਮਾਂ ਨੂੰ HDR10-ਅਨੁਕੂਲ HEVC ਵਜੋਂ ਚਲਾਓ।';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'HDR10+ ਵਾਲੇ Dolby Vision ਨੂੰ HDR10+ ਵਜੋਂ ਚਲਾਓ';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'ਜਿਨ੍ਹਾਂ ਵੀਡੀਓਜ਼ ਵਿੱਚ HDR10+ ਵੀ ਹੈ, ਉਨ੍ਹਾਂ ਤੋਂ Dolby Vision ਲੇਅਰ ਹਟਾ ਦਿਓ. ਜੇ ਅਜਿਹੇ ਵੀਡੀਓਜ਼ ਵਿੱਚ ਆਵਾਜ਼ ਆਉਂਦੀ ਹੈ ਪਰ ਸਕ੍ਰੀਨ ਕਾਲੀ ਰਹਿੰਦੀ ਹੈ, ਤਾਂ ਇਸ ਨੂੰ ਚਾਲੂ ਕਰੋ.';

  @override
  String get subtitlesUseEmbeddedStyles => 'ਏਮਬੈੱਡਡ ਉਪਸਿਰਲੇਖ ਸ਼ੈਲੀਆਂ ਵਰਤੋ';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'ਉਪਸਿਰਲੇਖ ਟਰੈਕ ਵਿੱਚ ਏਮਬੈੱਡ ਕੀਤੇ ਰੰਗ, ਫੌਂਟ ਅਤੇ ਸਥਿਤੀ ਲਾਗੂ ਕਰੋ। ਇਸ ਦੀ ਬਜਾਏ ਆਪਣੀਆਂ ਕੈਪਸ਼ਨ ਸ਼ੈਲੀ ਤਰਜੀਹਾਂ ਵਰਤਣ ਲਈ ਅਯੋਗ ਕਰੋ।';

  @override
  String get subtitlesUseEmbeddedFontSizes => 'ਏਮਬੈੱਡਡ ਉਪਸਿਰਲੇਖ ਫੌਂਟ ਆਕਾਰ ਵਰਤੋ';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'ਉਪਸਿਰਲੇਖ ਟਰੈਕ ਵਿੱਚ ਏਮਬੈੱਡ ਕੀਤੇ ਫੌਂਟ-ਆਕਾਰ ਸੰਕੇਤ ਲਾਗੂ ਕਰੋ। ਆਪਣੀਆਂ ਸ਼ੈਲੀ ਤਰਜੀਹਾਂ ਤੋਂ ਉਪਸਿਰਲੇਖ ਆਕਾਰ ਵਰਤਣ ਲਈ ਅਯੋਗ ਕਰੋ।';

  @override
  String get showMediaDetailsOnLibraryPage => 'ਮੀਡੀਆ ਵੇਰਵੇ ਦਿਖਾਓ';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'ਲਾਇਬ੍ਰੇਰੀ ਪੰਨਿਆਂ ਦੇ ਉੱਪਰ ਚੁਣੀ ਆਈਟਮ ਦੇ ਵੇਰਵੇ ਦਿਖਾਓ।';

  @override
  String get libraryCardTitles => 'ਪੋਸਟਰਾਂ ਦੇ ਹੇਠਾਂ ਸਿਰਲੇਖ';

  @override
  String get libraryCardTitlesDescription =>
      'ਲਾਈਬ੍ਰੇਰੀ ਗ੍ਰਿੱਡਾਂ ਵਿੱਚ ਹਰੇਕ ਆਈਟਮ ਦਾ ਸਿਰਲੇਖ ਅਤੇ ਵੇਰਵੇ ਉਸ ਦੇ ਆਰਟਵਰਕ ਹੇਠਾਂ ਦਿਖਾਓ.';

  @override
  String get useDetailedSubHeadings => 'ਵਿਸਤ੍ਰਿਤ ਉਪ-ਸਿਰਲੇਖ ਵਰਤੋ';

  @override
  String get useDetailedSubHeadingsDescription =>
      'ਲਾਇਬ੍ਰੇਰੀ ਪੰਨਿਆਂ \'ਤੇ ਵਿਸਤ੍ਰਿਤ ਜਾਂ ਘੱਟੋ-ਘੱਟ ਉਪ-ਕਤਾਰ ਦਿਖਾਓ।';

  @override
  String get savedThemesDeleteDialogTitle => 'ਸੇਵ ਕੀਤੀ ਥੀਮ ਮਿਟਾਉਣੀ ਹੈ?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'ਇਸ ਡਿਵਾਈਸ ਕੈਸ਼ ਵਿੱਚੋਂ \"$themeName\" ਹਟਾਉਣਾ ਹੈ?';
  }

  @override
  String get themeStore => 'ਥੀਮ ਸਟੋਰ';

  @override
  String get themeStoreSubtitle => 'ਕਮਿਊਨਿਟੀ ਥੀਮ ਬ੍ਰਾਊਜ਼ ਅਤੇ ਸੇਵ ਕਰੋ';

  @override
  String get themeStoreDescription =>
      'ਕਿਸੇ ਥੀਮ ਨੂੰ ਆਪਣੀਆਂ ਹੋਰ ਸੇਵ ਕੀਤੀਆਂ ਥੀਮਾਂ ਵਾਂਗ ਵਰਤਣ ਲਈ ਸੇਵ ਕਰੋ।';

  @override
  String get themeStoreEmpty => 'ਇਸ ਵੇਲੇ ਕੋਈ ਥੀਮ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get themeStoreLoadFailed =>
      'ਥੀਮ ਸਟੋਰ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ। ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get themeStoreSave => 'ਸੇਵ ਕਰੋ';

  @override
  String get themeStoreSaveAndApply => 'ਸੇਵ ਕਰੋ ਅਤੇ ਲਾਗੂ ਕਰੋ';

  @override
  String get themeStoreSaved => 'ਸੇਵ ਕੀਤਾ';

  @override
  String get themeStoreInvalidMessage => 'ਇਹ ਥੀਮ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀ।';

  @override
  String get themeStoreNetworkErrorMessage =>
      'ਇਹ ਥੀਮ ਡਾਊਨਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ. ਆਪਣੇ ਕਨੈਕਸ਼ਨ ਦੀ ਜਾਂਚ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" ਸੇਵ ਕੀਤਾ।';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'ਇਸ ਡਿਵਾਈਸ ਤੋਂ \"$themeName\" ਮਿਟਾਇਆ।';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" ਮਿਟਾਇਆ ਨਹੀਂ ਜਾ ਸਕਿਆ।';
  }

  @override
  String get savedThemesTitle => 'ਸੇਵ ਕੀਤੀਆਂ ਥੀਮਾਂ';

  @override
  String get savedThemesEmpty => 'ਇਸ ਸਰਵਰ ਲਈ ਕੋਈ ਸੇਵ ਕੀਤੀਆਂ ਥੀਮਾਂ ਨਹੀਂ ਮਿਲੀਆਂ।';

  @override
  String get savedThemesListDescription =>
      'ਤੁਹਾਡੇ ਸਰਵਰ ਦੇ ਥੀਮ ਅਤੇ ਜੋ ਤੁਸੀਂ ਥੀਮ ਸਟੋਰ ਤੋਂ ਸੁਰੱਖਿਅਤ ਕੀਤੇ ਹਨ. ਇੱਥੋਂ ਸਿਰਫ ਥੀਮ ਸਟੋਰ ਵਾਲੇ ਥੀਮ ਹੀ ਮਿਟਾਏ ਜਾ ਸਕਦੇ ਹਨ.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • ਇਸ ਵੇਲੇ ਸਰਗਰਮ';
  }

  @override
  String get savedThemesDeleteTooltip => 'ਸੇਵ ਕੀਤੀ ਥੀਮ ਮਿਟਾਓ';

  @override
  String get savedThemesManageSubtitle =>
      'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਡਾਊਨਲੋਡ ਕੀਤੀਆਂ ਪਲੱਗਇਨ ਥੀਮਾਂ ਦਾ ਪ੍ਰਬੰਧ ਕਰੋ';

  @override
  String get themePreview => 'ਪ੍ਰੀਵਿਊ';

  @override
  String get themePreviewKeep => 'ਰੱਖੋ';

  @override
  String get themePreviewRevert => 'ਪਹਿਲਾਂ ਵਾਂਗ ਕਰੋ';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName ਦਾ ਆਪਣਾ ਲੇਆਊਟ ਹੈ';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'ਕੀ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਵੀ ਇਸ ਦਾ ਲੇਆਊਟ ਵਰਤਣਾ ਹੈ? ਇਸ ਨਾਲ ਇਹ ਬਦਲਾਅ ਹੋਣਗੇ: $settings.';
  }

  @override
  String get themeLayoutUse => 'ਇਸ ਦਾ ਲੇਆਊਟ ਵਰਤੋ';

  @override
  String get themeLayoutKeepMine => 'ਮੇਰੀਆਂ ਰੱਖੋ';

  @override
  String get themeLayoutRestore => 'ਮੇਰਾ ਪਿਛਲਾ ਲੇਆਊਟ ਬਹਾਲ ਕਰੋ';

  @override
  String get themeLayoutScreens => 'ਵੇਰਵਾ ਪੰਨਾ ਲੇਆਊਟ';

  @override
  String get themeLayoutMediaBar => 'ਮੀਡੀਆ ਬਾਰ ਲੇਆਊਟ';

  @override
  String get themeScreenLayouts => 'ਥੀਮ ਦਾ ਲੇਆਊਟ ਵਰਤੋ';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName ਉੱਪਰ ਦਿੱਤੇ ਮੋਡ ਦੀ ਥਾਂ ਮੀਡੀਆ ਬਾਰ ਨੂੰ ਆਪਣੇ ਲੇਆਊਟ ਵਿੱਚ ਦਿਖਾਉਂਦਾ ਹੈ';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName ਉੱਪਰ ਦਿੱਤੇ ਸਟਾਈਲ ਦੀ ਥਾਂ ਇਸ ਪੰਨੇ ਨੂੰ ਆਪਣੇ ਲੇਆਊਟ ਵਿੱਚ ਦਿਖਾਉਂਦਾ ਹੈ';
  }

  @override
  String get themeEditor => 'ਥੀਮ ਸੰਪਾਦਕ';

  @override
  String get themeEditorSubtitle =>
      'ਆਪਣੇ ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ Moonfin ਥੀਮ ਸੰਪਾਦਕ ਖੋਲ੍ਹੋ';

  @override
  String get homeScreen => 'ਹੋਮ ਸਕ੍ਰੀਨ';

  @override
  String get bottomBar => 'ਹੇਠਲੀ ਬਾਰ';

  @override
  String get homeRowsStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get homeRowsStyleModern => 'ਮਾਡਰਨ';

  @override
  String get homeRowsStyleCarousel => 'ਕੈਰੋਜ਼ਲ';

  @override
  String get homeRowsSection => 'ਹੋਮ ਕਤਾਰਾਂ';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'ਕਲਾਸਿਕ ਪ੍ਰਤੀ-ਕਤਾਰ ਚਿੱਤਰ ਕਿਸਮ ਅਤੇ ਜਾਣਕਾਰੀ ਓਵਰਲੇ ਰੱਖਦਾ ਹੈ। ਮਾਡਰਨ ਪੋਰਟਰੇਟ-ਤੋਂ-ਪਿਛੋਕੜ ਕਤਾਰਾਂ ਵਰਤਦਾ ਹੈ।';

  @override
  String get modernCardsOnMyMediaRow => 'ਮੇਰਾ ਮੀਡੀਆ ਪੰਕਤੀ \'ਤੇ ਆਧੁਨਿਕ ਕਾਰਡ';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'ਅਨੁਕੂਲਿਤ ਕਰਨ ਯੋਗ ਪੋਸਟਰ ਦਿਖਾਓ ਜੋ ਫੋਕਸ ਹੋਣ \'ਤੇ ਵੱਡੇ ਹੁੰਦੇ ਹਨ. ਹਮੇਸ਼ਾ ਲੈਂਡਸਕੇਪ ਥੰਬਨੇਲ ਦਿਖਾਉਣ ਲਈ ਇਸ ਨੂੰ ਬੰਦ ਕਰੋ.';

  @override
  String get homeRowsAllRows => 'ਸਾਰੀਆਂ ਕਤਾਰਾਂ';

  @override
  String get homeRowsAllRowsTypeDescription =>
      '\'ਸਾਰੀਆਂ ਕਤਾਰਾਂ ਅਨੁਸਾਰ\' ਵਜੋਂ ਸੈੱਟ ਕਤਾਰਾਂ ਇਸ ਦੀ ਵਰਤੋਂ ਕਰਦੀਆਂ ਹਨ';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      '\'ਸਾਰੀਆਂ ਕਤਾਰਾਂ ਅਨੁਸਾਰ\' ਵਜੋਂ ਸੈੱਟ ਕਤਾਰਾਂ ਲਈ ਕਾਰਡ ਚਿੱਤਰ';

  @override
  String get homeRowTypeCarouselDescription => 'ਕਤਾਰ ਦੇ ਹੇਠਾਂ ਵੇਰਵੇ ਪੈਨਲ';

  @override
  String get homeRowTypeModernDescription => 'ਕਾਰਡ ਦੇ ਹੇਠਾਂ ਸੰਖੇਪ ਜਾਣਕਾਰੀ ਲਾਈਨ';

  @override
  String get homeRowTypeClassicDescription =>
      'ਚਿੱਤਰ ਕਿਸਮ ਚੁਣੋ, ਵੇਰਵੇ ਹੋਮ ਦੇ ਸਿਖਰ \'ਤੇ';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'ਕਾਰਡ ਆਪਣਾ ਆਕਾਰ ਬਰਕਰਾਰ ਰੱਖਦੇ ਹਨ, ਕੋਈ ਵੇਰਵੇ ਨਹੀਂ';

  @override
  String get homeRowFollowAllRows => 'ਸਾਰੀਆਂ ਕਤਾਰਾਂ ਅਨੁਸਾਰ';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'ਇਸ ਵੇਲੇ $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'ਸਾਰੀਆਂ ਕਤਾਰਾਂ ਅਨੁਸਾਰ ($type)';
  }

  @override
  String get homeRowDetailsOn => 'ਵੇਰਵੇ ਚਾਲੂ';

  @override
  String get homeRowDetailsOff => 'ਵੇਰਵੇ ਬੰਦ';

  @override
  String get homeRowDetailsCarouselDescription =>
      'ਫੋਕਸ ਕੀਤੀ ਆਈਟਮ ਦੇ ਵੇਰਵੇ ਕਤਾਰ ਦੇ ਹੇਠਾਂ ਪੈਨਲ ਵਿੱਚ ਦਿਖਾਓ';

  @override
  String get homeRowDetailsModernDescription =>
      'ਫੋਕਸ ਕੀਤੀ ਆਈਟਮ ਦੀਆਂ ਰੇਟਿੰਗਾਂ ਅਤੇ ਸੰਖੇਪ ਜਾਣਕਾਰੀ ਇਸ ਦੇ ਕਾਰਡ ਹੇਠਾਂ ਦਿਖਾਓ';

  @override
  String get homeRowDetailsClassicDescription =>
      'ਫੋਕਸ ਕੀਤੀ ਆਈਟਮ ਦੇ ਵੇਰਵੇ ਹੋਮ ਦੇ ਸਿਖਰ \'ਤੇ ਦਿਖਾਓ';

  @override
  String get homeRowImageTypeDescription => 'ਇਸ ਕਤਾਰ ਲਈ ਕਾਰਡ ਚਿੱਤਰ';

  @override
  String get homeRowOptions => 'ਵਿਕਲਪ';

  @override
  String get homeRowShowOnHome => 'ਹੋਮ \'ਤੇ ਦਿਖਾਓ';

  @override
  String get homeRowMusicNote =>
      'ਸੰਗੀਤ ਕਤਾਰਾਂ ਵਰਗਾਕਾਰ ਕਵਰ ਰੱਖਦੀਆਂ ਹਨ ਅਤੇ ਕਦੇ ਵੇਰਵੇ ਨਹੀਂ ਦਿਖਾਉਂਦੀਆਂ, ਇਸ ਲਈ ਇੱਥੇ ਕੈਰੋਸਲ, ਚਿੱਤਰ ਕਿਸਮ ਅਤੇ ਵੇਰਵੇ ਉਪਲਬਧ ਨਹੀਂ ਹਨ.';

  @override
  String get homeRowMyMediaNote =>
      '\'ਮੇਰਾ ਮੀਡੀਆ\' ਆਪਣੀਆਂ ਲਾਈਬ੍ਰੇਰੀ ਟਾਈਲਾਂ ਰੱਖਦਾ ਹੈ ਅਤੇ ਕਦੇ ਵੇਰਵੇ ਨਹੀਂ ਦਿਖਾਉਂਦਾ, ਇਸ ਲਈ ਇੱਥੇ ਕੈਰੋਸਲ, ਚਿੱਤਰ ਕਿਸਮ ਅਤੇ ਵੇਰਵੇ ਉਪਲਬਧ ਨਹੀਂ ਹਨ.';

  @override
  String get homeRowMergedNextUpNote =>
      '\'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ\' ਨਾਲ ਮਿਲਾਇਆ ਗਿਆ, ਜੋ ਇਸ ਕਤਾਰ ਦੀ ਦਿੱਖ ਤੈਅ ਕਰਦਾ ਹੈ.';

  @override
  String get sortOrder => 'ਕ੍ਰਮਬੱਧ ਕਰਨ ਦੀ ਤਰਤੀਬ';

  @override
  String get ascending => 'ਵਧਦਾ ਕ੍ਰਮ';

  @override
  String get descending => 'ਘਟਦੇ ਕ੍ਰਮ ਵਿੱਚ';

  @override
  String get displayFavoritesRows => 'ਮਨਪਸੰਦ ਕਤਾਰਾਂ ਦਿਖਾਓ';

  @override
  String get displayFavoritesRowsSubtitle =>
      'ਹੋਮ ਭਾਗਾਂ ਵਿੱਚ ਮਨਪਸੰਦ ਫਿਲਮਾਂ, ਲੜੀ ਅਤੇ ਹੋਰ ਮਨਪਸੰਦ ਕਤਾਰਾਂ ਦਿਖਾਓ।';

  @override
  String get favoritesRowSorting => 'ਮਨਪਸੰਦ ਕਤਾਰ ਕ੍ਰਮਬੱਧੀ';

  @override
  String get favoritesRowSortingDescription =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ, ਰਿਲੀਜ਼ ਮਿਤੀ, ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ ਅਤੇ ਹੋਰ ਦੁਆਰਾ ਮਨਪਸੰਦ ਕਤਾਰਾਂ ਕ੍ਰਮਬੱਧ ਕਰੋ।';

  @override
  String get favoritesRowSortOrderDescription =>
      'ਮਨਪਸੰਦ ਕਤਾਰਾਂ ਨੂੰ ਚੜ੍ਹਦੇ ਜਾਂ ਉਤਰਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get displayCollectionsRows => 'ਸੰਗ੍ਰਹਿ ਕਤਾਰਾਂ ਦਿਖਾਓ';

  @override
  String get displayCollectionsRowsSubtitle =>
      'ਹੋਮ ਭਾਗਾਂ ਵਿੱਚ ਸੰਗ੍ਰਹਿ ਕਤਾਰਾਂ ਦਿਖਾਓ।';

  @override
  String get collectionsRowSorting => 'ਸੰਗ੍ਰਹਿ ਕਤਾਰ ਕ੍ਰਮਬੱਧੀ';

  @override
  String get collectionsRowSortingDescription =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ, ਰਿਲੀਜ਼ ਮਿਤੀ, ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ ਅਤੇ ਹੋਰ ਦੁਆਰਾ ਸੰਗ੍ਰਹਿ ਕਤਾਰਾਂ ਕ੍ਰਮਬੱਧ ਕਰੋ।';

  @override
  String get collectionsRowSortOrderDescription =>
      'ਸੰਗ੍ਰਹਿ ਕਤਾਰਾਂ ਨੂੰ ਚੜ੍ਹਦੇ ਜਾਂ ਉਤਰਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get collectionsRowShowEpisodes => 'ਵੱਖਰੇ ਐਪੀਸੋਡ ਦਿਖਾਓ';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'ਹਰ ਐਪੀਸੋਡ ਨੂੰ ਵੱਖਰੇ ਤੌਰ \'ਤੇ ਦਿਖਾਉਣ ਲਈ ਟੀਵੀ ਸ਼ੋਅ ਫੈਲਾਓ.';

  @override
  String get displayGenresRows => 'ਸ਼ੈਲੀ ਕਤਾਰਾਂ ਦਿਖਾਓ';

  @override
  String get displayGenresRowsSubtitle => 'ਹੋਮ ਭਾਗਾਂ ਵਿੱਚ ਸ਼ੈਲੀ ਕਤਾਰਾਂ ਦਿਖਾਓ।';

  @override
  String get genresRowSorting => 'ਸ਼ੈਲੀ ਕਤਾਰ ਕ੍ਰਮਬੱਧੀ';

  @override
  String get genresRowSortingDescription =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ, ਰਿਲੀਜ਼ ਮਿਤੀ, ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ ਅਤੇ ਹੋਰ ਦੁਆਰਾ ਸ਼ੈਲੀ ਕਤਾਰਾਂ ਕ੍ਰਮਬੱਧ ਕਰੋ।';

  @override
  String get genresRowSortOrderDescription =>
      'ਸ਼ੈਲੀ ਕਤਾਰਾਂ ਨੂੰ ਚੜ੍ਹਦੇ ਜਾਂ ਉਤਰਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get genresRowItems => 'ਸ਼ੈਲੀ ਕਤਾਰ ਆਈਟਮਾਂ';

  @override
  String get genresRowItemsDescription =>
      'ਸ਼ੈਲੀ ਕਤਾਰਾਂ ਵਿੱਚ ਫਿਲਮਾਂ, ਲੜੀ ਜਾਂ ਦੋਵੇਂ ਦਿਖਾਓ।';

  @override
  String get displayStudiosRows => 'ਸਟੂਡੀਓ ਕਤਾਰ ਦਿਖਾਓ';

  @override
  String get displayStudiosRowsSubtitle =>
      'ਹੋਮ ਸੈਕਸ਼ਨਾਂ ਵਿੱਚ ਸਟੂਡੀਓ ਕਤਾਰ ਦਿਖਾਓ.';

  @override
  String get sinceYouWatched => 'ਕਿਉਂਕਿ ਤੁਸੀਂ ਦੇਖਿਆ';

  @override
  String get sinceYouWatchedRowTitle => 'ਕਿਉਂਕਿ ਤੁਸੀਂ ਦੇਖਿਆ';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'ਕਿਉਂਕਿ ਤੁਸੀਂ \"$title\" ਦੇਖਿਆ';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return '\'ਕਿਉਂਕਿ ਤੁਸੀਂ ਦੇਖਿਆ\' ਕਤਾਰ $number';
  }

  @override
  String get displaySinceYouWatchedRows =>
      '\'ਕਿਉਂਕਿ ਤੁਸੀਂ ਦੇਖਿਆ\' ਕਤਾਰਾਂ ਦਿਖਾਓ';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'ਹੋਮ ਸੈਕਸ਼ਨਾਂ ਵਿੱਚ \'ਕਿਉਂਕਿ ਤੁਸੀਂ ਦੇਖਿਆ\' ਕਤਾਰਾਂ ਦਿਖਾਓ ਅਤੇ ਕਸਟਮਾਈਜ਼ ਕਰੋ.';

  @override
  String get sinceYouWatchedSource => 'ਸਿਫਾਰਸ਼ ਸਰੋਤ';

  @override
  String get sinceYouWatchedSourceDescription =>
      'ਸਿਫਾਰਸ਼ ਸਰੋਤ ਚੁਣੋ (Moonfin ਸਿਫਾਰਸ਼ਾਂ ਕਸਟਮ ਲੋਕਲ ਐਲਗੋਰਿਦਮ, ਤੁਹਾਡੇ ਮੀਡੀਆ ਸਰਵਰ ਤੋਂ ਸਰਵਰ ਸਿਫਾਰਸ਼ਾਂ, ਜਾਂ TMDb ਦੇ ਸਮਾਨਤਾ ਮਾਪਦੰਡ. ਨੋਟ: ਆਨਲਾਈਨ ਸਿਫਾਰਸ਼ਾਂ ਲਈ Seerr ਇੰਟੀਗ੍ਰੇਸ਼ਨ ਲੋੜੀਂਦਾ ਹੈ).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'ਸਰਵਰ ਦੀਆਂ ਸਿਫਾਰਸ਼ਾਂ';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb ਸਮਾਨਤਾ';

  @override
  String get sinceYouWatchedSourceType => 'ਸਰੋਤ ਕਿਸਮ';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'ਸਿਫਾਰਸ਼ ਕਰਨ ਲਈ ਆਈਟਮਾਂ ਦੀ ਕਿਸਮ ਚੁਣੋ';

  @override
  String get sinceYouWatchedSourceItem => 'ਸਰੋਤ ਆਈਟਮ';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'ਚੁਣੋ ਕਿ ਸਿਫਾਰਸ਼ਾਂ ਕਿਸ ਸਰੋਤ ਆਈਟਮ \'ਤੇ ਆਧਾਰਿਤ ਹੋਣ';

  @override
  String get sinceYouWatchedRecentlyWatched => 'ਹਾਲ ਹੀ ਵਿੱਚ ਦੇਖੇ ਗਏ';

  @override
  String get sinceYouWatchedNumRows => 'ਸ਼ਾਮਲ ਕਰਨ ਵਾਲੀਆਂ ਕਤਾਰਾਂ ਦੀ ਗਿਣਤੀ';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'ਦਿਖਾਉਣ ਲਈ \'ਕਿਉਂਕਿ ਤੁਸੀਂ ਦੇਖਿਆ\' ਕਤਾਰਾਂ ਦੀ ਗਿਣਤੀ ਚੁਣੋ (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'ਪਹਿਲਾਂ ਦੇਖੇ ਗਏ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'ਸਿਫਾਰਸ਼ਾਂ ਵਿੱਚ ਦੇਖੀਆਂ ਗਈਆਂ ਆਈਟਮਾਂ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get studiosRowSorting => 'ਸਟੂਡੀਓ ਕਤਾਰ ਦੀ ਤਰਤੀਬ';

  @override
  String get studiosRowSortingDescription =>
      'ਨਾਂ ਅਨੁਸਾਰ ਸਟੂਡੀਓ ਕਤਾਰ, ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਅਤੇ ਹੋਰ.';

  @override
  String get studiosRowSortOrderDescription => 'ਵਧਦਾ ਜਾਂ ਘਟਦਾ ਕ੍ਰਮ ਚੁਣੋ.';

  @override
  String get selectStudiosToInclude => 'ਸ਼ਾਮਲ ਕਰਨ ਲਈ ਸਟੂਡੀਓ ਚੁਣੋ';

  @override
  String get selectStudiosToIncludeDescription =>
      'ਚੁਣੋ ਕਿ ਹੋਮ ਕਤਾਰ ਵਿੱਚ ਕਿਹੜੇ ਸਟੂਡੀਓ ਸ਼ਾਮਲ ਕੀਤੇ ਜਾਣ.';

  @override
  String get selectAllStudios => 'ਸਭ ਚੁਣੋ';

  @override
  String get deselectAllStudios => 'ਸਭ ਦੀ ਚੋਣ ਹਟਾਓ';

  @override
  String get tvStudiosFilter => 'ਟੀਵੀ ਸਟੂਡੀਓ';

  @override
  String get movieStudiosFilter => 'ਫਿਲਮ ਸਟੂਡੀਓ';

  @override
  String get selectedStudiosFilter => 'ਚੁਣੇ ਗਏ ਸਟੂਡੀਓ';

  @override
  String get unselectedStudiosFilter => 'ਅਣਚੁਣੇ ਸਟੂਡੀਓ';

  @override
  String get filtersHeader => 'ਫਿਲਟਰ';

  @override
  String get showHeader => 'ਦਿਖਾਓ';

  @override
  String get displayPlaylistsRows => 'ਪਲੇਲਿਸਟ ਕਤਾਰਾਂ ਦਿਖਾਓ';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'ਹੋਮ ਭਾਗਾਂ ਵਿੱਚ ਪਲੇਲਿਸਟ ਕਤਾਰਾਂ ਦਿਖਾਓ।';

  @override
  String get playlistsRowSorting => 'ਪਲੇਲਿਸਟ ਕਤਾਰ ਕ੍ਰਮਬੱਧੀ';

  @override
  String get playlistsRowSortingDescription =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ, ਰਿਲੀਜ਼ ਮਿਤੀ, ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ ਅਤੇ ਹੋਰ ਦੁਆਰਾ ਪਲੇਲਿਸਟ ਕਤਾਰਾਂ ਕ੍ਰਮਬੱਧ ਕਰੋ।';

  @override
  String get playlistsRowSortOrderDescription =>
      'ਪਲੇਲਿਸਟ ਕਤਾਰਾਂ ਨੂੰ ਚੜ੍ਹਦੇ ਜਾਂ ਉਤਰਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get playlistsRowShowEpisodes => 'ਵੱਖਰੇ ਐਪੀਸੋਡ ਦਿਖਾਓ';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'ਹਰ ਐਪੀਸੋਡ ਨੂੰ ਵੱਖਰੇ ਤੌਰ \'ਤੇ ਦਿਖਾਉਣ ਲਈ ਟੀਵੀ ਸ਼ੋਅ ਫੈਲਾਓ.';

  @override
  String get displayAudioRows => 'ਆਡੀਓ ਕਤਾਰਾਂ ਦਿਖਾਓ';

  @override
  String get displayAudioRowsSubtitle => 'ਹੋਮ ਭਾਗਾਂ ਵਿੱਚ ਆਡੀਓ ਕਤਾਰਾਂ ਦਿਖਾਓ।';

  @override
  String get audioRowsSorting => 'ਆਡੀਓ ਕਤਾਰ ਕ੍ਰਮਬੱਧੀ';

  @override
  String get audioRowsSortingDescription =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ, ਰਿਲੀਜ਼ ਮਿਤੀ, ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ ਅਤੇ ਹੋਰ ਦੁਆਰਾ ਆਡੀਓ ਕਤਾਰਾਂ ਕ੍ਰਮਬੱਧ ਕਰੋ।';

  @override
  String get audioRowsSortOrderDescription =>
      'ਆਡੀਓ ਕਤਾਰਾਂ ਨੂੰ ਚੜ੍ਹਦੇ ਜਾਂ ਉਤਰਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get sorting => 'ਕ੍ਰਮਬੱਧ';

  @override
  String get imdbRowsSorting => 'IMDb ਕਤਾਰਾਂ ਦਾ ਕ੍ਰਮ';

  @override
  String get imdbRowsSortingDescription =>
      'IMDb ਕਤਾਰਾਂ ਨੂੰ ਨਾਮ, ਰਿਲੀਜ਼ ਤਾਰੀਖ, ਰੇਟਿੰਗ ਅਤੇ ਹੋਰ ਅਨੁਸਾਰ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get imdbRowsSortOrderDescription =>
      'IMDb ਕਤਾਰਾਂ ਨੂੰ ਵਧਦੇ ਜਾਂ ਘਟਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get tmdbRowsSorting => 'TMDB ਕਤਾਰਾਂ ਦਾ ਕ੍ਰਮ';

  @override
  String get tmdbRowsSortingDescription =>
      'TMDB ਕਤਾਰਾਂ ਨੂੰ ਨਾਮ, ਰਿਲੀਜ਼ ਮਿਤੀ, ਰੇਟਿੰਗ ਅਤੇ ਹੋਰ ਅਨੁਸਾਰ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'TMDB ਕਤਾਰਾਂ ਨੂੰ ਵਧਦੇ ਜਾਂ ਘਟਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get seerrRowsSorting => 'Seerr ਕਤਾਰਾਂ ਦਾ ਕ੍ਰਮ';

  @override
  String get seerrRowsSortingDescription =>
      'Seerr ਕਤਾਰਾਂ ਨੂੰ ਨਾਮ, ਰਿਲੀਜ਼ ਤਾਰੀਖ, ਰੇਟਿੰਗ ਅਤੇ ਹੋਰ ਅਨੁਸਾਰ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Seerr ਕਤਾਰਾਂ ਨੂੰ ਵਧਦੇ ਜਾਂ ਘਟਦੇ ਕ੍ਰਮ ਵਿੱਚ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get externalRowSortDefault => 'ਡਿਫਾਲਟ (ਸੂਚੀ ਕ੍ਰਮ)';

  @override
  String get externalRowSortName => 'ਨਾਮ';

  @override
  String get externalRowSortReleaseDate => 'ਰਿਹਾਈ ਤਾਰੀਖ';

  @override
  String get externalRowSortRating => 'ਰੇਟਿੰਗ';

  @override
  String get externalRowSortPopularity => 'ਲੋਕਪ੍ਰਿਅਤਾ';

  @override
  String get externalRowSortShuffle => 'ਸ਼ਫਲ';

  @override
  String get audioPlaylists => 'ਆਡੀਓ ਪਲੇਲਿਸਟਸ';

  @override
  String get appearance => 'ਦਿੱਖ';

  @override
  String get layout => 'ਲੇਆਉਟ';

  @override
  String get theme => 'ਥੀਮ';

  @override
  String get keyboard => 'ਕੀਬੋਰਡ';

  @override
  String get navButtons => 'ਬਟਨ';

  @override
  String get rendering => 'ਰੈਂਡਰਿੰਗ';

  @override
  String get mpvConfiguration => 'MPV ਸੰਰਚਨਾ';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'ਬਾਹਰੀ ਪਲੇਅਰ ਐਪ';

  @override
  String get externalPlayerAppDescription =>
      'ਲੰਬੀ-ਦਬਾਓ ਪਲੇ ਵਿਕਲਪ ਸਮਰੱਥ ਕਰਨ ਲਈ ਬਾਹਰੀ ਪਲੇਅਰ ਸੈੱਟ ਕਰੋ';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'ਪਲੇਬੈਕ ਸ਼ੁਰੂ ਹੋਣ \'ਤੇ ਐਪ ਚੋਣਕਾਰ ਦਿਖਾਓ।';

  @override
  String get loadingInstalledPlayers => 'ਇੰਸਟਾਲ ਕੀਤੇ ਪਲੇਅਰ ਲੋਡ ਹੋ ਰਹੇ ਹਨ...';

  @override
  String get connection => 'ਕਨੈਕਸ਼ਨ';

  @override
  String get locallyDecodedCodecs => 'ਲੋਕਲ ਤੌਰ \'ਤੇ ਡੀਕੋਡ ਕੀਤੇ ਕੋਡੈਕ';

  @override
  String get transcodeTargetCodecs => 'ਟ੍ਰਾਂਸਕੋਡ ਟਾਰਗੇਟ ਕੋਡੈਕ';

  @override
  String get passthrough => 'ਪਾਸਥਰੂ';

  @override
  String get supportedOnThisDevice => 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਸਮਰਥਿਤ';

  @override
  String get notSupportedOnThisDevice => 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਸਮਰਥਿਤ ਨਹੀਂ';

  @override
  String get mediaPlayerBehavior => 'ਮੀਡੀਆ ਪਲੇਅਰ ਵਿਹਾਰ';

  @override
  String get playbackEnhancements => 'ਪਲੇਬੈਕ ਸੁਧਾਰ';

  @override
  String get alwaysOn => 'ਹਮੇਸ਼ਾ ਚਾਲੂ।';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'ਸਕਿੱਪ ਆਊਟ੍ਰੋ ਨੂੰ ਅਗਲਾ ਡਿਸਪਲੇ ਨਾਲ ਬਦਲੋ';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'ਸਕਿੱਪ ਆਊਟ੍ਰੋ ਬਟਨ ਦੀ ਬਜਾਏ ਅਗਲਾ ਓਵਰਲੇ ਦਿਖਾਓ।';

  @override
  String get playerRouting => 'ਪਲੇਅਰ ਰੂਟਿੰਗ';

  @override
  String get preferSoftwareDecoders => 'ਸਾਫਟਵੇਅਰ ਡੀਕੋਡਰਾਂ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'ਹਾਰਡਵੇਅਰ ਡੀਕੋਡਰਾਂ ਤੋਂ ਪਹਿਲਾਂ FFmpeg (ਆਡੀਓ) ਅਤੇ libgav1 (AV1) ਵਰਤੋ। ਜੇ HDMI ਆਡੀਓ ਪਾਸਥਰੂ ਟੁੱਟਦਾ ਹੈ ਤਾਂ ਅਯੋਗ ਕਰੋ।';

  @override
  String get hevcSoftwareDirectPlay => 'HEVC ਡਾਇਰੈਕਟ ਪਲੇਅ (ਸਾਫਟਵੇਅਰ ਡੀਕੋਡ)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'ਸਰਵਰ ਨੂੰ ਟ੍ਰਾਂਸਕੋਡ ਕਰਨ ਲਈ ਕਹਿਣ ਦੀ ਬਜਾਏ ਅਸਲ ਫਾਇਲ ਤੋਂ 1080p ਤੱਕ HEVC ਚਲਾਓ. ਇਹ Apple TV ਇਸ ਨੂੰ ਸਾਫਟਵੇਅਰ ਵਿੱਚ ਡੀਕੋਡ ਕਰਦਾ ਹੈ, ਇਸ ਲਈ ਭਾਰੀ 10-ਬਿਟ ਜਾਂ ਉੱਚ ਬਿਟਰੇਟ ਵਾਲੀਆਂ ਫਾਇਲਾਂ ਅਟਕ ਸਕਦੀਆਂ ਹਨ.';

  @override
  String get av1SoftwareUhdDirectPlay => '4K AV1 ਡਾਇਰੈਕਟ ਪਲੇਅ (ਸਾਫਟਵੇਅਰ ਡੀਕੋਡ)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'ਸਰਵਰ ਨੂੰ ਟ੍ਰਾਂਸਕੋਡ ਕਰਨ ਲਈ ਕਹਿਣ ਦੀ ਬਜਾਏ ਅਸਲ ਫਾਇਲ ਤੋਂ HDR10 ਸਮੇਤ 1080p ਤੋਂ ਉੱਪਰ AV1 ਚਲਾਓ. ਇਹ ਡਿਵਾਈਸ ਸਾਫਟਵੇਅਰ ਵਿੱਚ AV1 ਡੀਕੋਡ ਕਰਦਾ ਹੈ, ਇਸ ਲਈ ਭਾਰੀ 4K ਜਾਂ ਉੱਚ ਬਿਟਰੇਟ ਵਾਲੀਆਂ ਫਾਇਲਾਂ ਅਟਕ ਸਕਦੀਆਂ ਹਨ.';

  @override
  String get cadenceSlowdown => '60 Hz ਟੀਵੀ \'ਤੇ ਨਿਰਵਿਘਨ 24 fps';

  @override
  String get cadenceSlowdownSubtitle =>
      'ਜਦੋਂ Match Frame Rate ਬੰਦ ਹੋਵੇ, ਤਾਂ 24 fps ਵੀਡੀਓ ਨੂੰ 0.1% ਹੌਲੀ ਚਲਾਓ ਤਾਂ ਜੋ ਬਿਨਾਂ ਫ੍ਰੇਮ ਡ੍ਰੌਪ ਹੋਏ ਇਹ ਟੀਵੀ \'ਤੇ ਠੀਕ ਚੱਲੇ. ਜਦੋਂ ਆਡੀਓ ਰਿਸੀਵਰ ਨੂੰ ਪਾਸਥਰੂ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੋਵੇ ਤਾਂ ਇਹ ਨਹੀਂ ਵਰਤਿਆ ਜਾਂਦਾ.';

  @override
  String get upscaleLowResolutionVideo => '1080p ਤੋਂ ਘੱਟ ਵੀਡੀਓ ਅਪਸਕੇਲ ਕਰੋ';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'SD ਅਤੇ 720p ਵੀਡੀਓ ਨੂੰ ਤੁਹਾਡੀ ਸਕ੍ਰੀਨ ਮੁਤਾਬਕ ਸ਼ਾਰਪ ਕਰਦਾ ਹੈ. ਇਸ ਲਈ iOS, tvOS ਜਾਂ macOS 26 ਲੋੜੀਂਦਾ ਹੈ ਅਤੇ ਇਹ ਜ਼ਿਆਦਾ ਪਾਵਰ ਵਰਤਦਾ ਹੈ. HDR ਅਤੇ Dolby Vision ਆਮ ਵਾਂਗ ਚੱਲਦੇ ਹਨ.';

  @override
  String get upscaleFullHdVideo => '1080p ਵੀਡੀਓ ਅਪਸਕੇਲ ਕਰੋ';

  @override
  String get upscaleFullHdVideoSubtitle =>
      '4K ਟੀਵੀ ਵਰਗੀਆਂ 1080p ਤੋਂ ਵੱਡੀਆਂ ਸਕ੍ਰੀਨਾਂ \'ਤੇ 1080p ਵੀਡੀਓ ਨੂੰ ਸ਼ਾਰਪ ਕਰਦਾ ਹੈ. ਇਸ ਲਈ iOS, tvOS ਜਾਂ macOS 26 ਲੋੜੀਂਦਾ ਹੈ ਅਤੇ ਇਹ ਜ਼ਿਆਦਾ ਪਾਵਰ ਵਰਤਦਾ ਹੈ. Apple TV \'ਤੇ, Dolby Digital Plus ਵਿੱਚ Dolby Atmos ਸਾਧਾਰਨ ਸਰਾਊਂਡ ਵਜੋਂ ਚੱਲਦਾ ਹੈ.';

  @override
  String get upscaleAnimationLineArt => 'ਲਾਈਨ ਆਰਟ ਨਾਲ ਐਨੀਮੇ ਅਪਸਕੇਲ ਕਰੋ';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'ਐਨੀਮੇਟਡ ਸ਼ੋਅ ਅਤੇ Anime ਸ਼ੈਲੀ ਦੀ ਕਿਸੇ ਵੀ ਸਮੱਗਰੀ \'ਤੇ 1080p ਤੱਕ ਡ੍ਰਾਅ ਕੀਤੇ ਐਨੀਮੇਸ਼ਨ ਲਈ ਬਣਿਆ ਸਕੇਲਰ ਵਰਤਦਾ ਹੈ. ਇਸ ਲਈ iOS, tvOS ਜਾਂ macOS 26 ਲੋੜੀਂਦਾ ਹੈ ਅਤੇ ਇਹ ਜ਼ਿਆਦਾ ਪਾਵਰ ਵਰਤਦਾ ਹੈ.';

  @override
  String get hdrToneMapping => 'HDR ਟੋਨ ਮੈਪਿੰਗ';

  @override
  String get hdrToneMappingDescription =>
      'ਇਸ ਨੂੰ ਆਪਣੀ ਸਕ੍ਰੀਨ ਦੀ ਵੱਧ ਤੋਂ ਵੱਧ ਚਮਕ \'ਤੇ ਸੈੱਟ ਕਰੋ, ਤਾਂ ਇਸ ਤੋਂ ਵੱਧ ਚਮਕ ਵਾਲੇ HDR10 ਟਾਈਟਲ ਸਕ੍ਰੀਨ ਦੀ ਬਜਾਏ Moonfin ਵਿੱਚ ਉਸੇ ਮੁਤਾਬਕ ਟੋਨ ਮੈਪ ਕੀਤੇ ਜਾਣਗੇ. ਇਸ ਲਈ tvOS ਜਾਂ macOS 26 ਲੋੜੀਂਦਾ ਹੈ. Dolby Vision ਅਤੇ HDR10+ ਆਮ ਵਾਂਗ ਚੱਲਦੇ ਹਨ. Apple TV \'ਤੇ, Dolby Digital Plus ਵਿੱਚ Dolby Atmos ਸਾਧਾਰਨ ਸਰਾਊਂਡ ਵਜੋਂ ਚੱਲਦਾ ਹੈ.';

  @override
  String get binauralHeadphones => 'ਹੈੱਡਫੋਨ ਲਈ ਬਾਈਨੌਰਲ ਆਡੀਓ';

  @override
  String get binauralHeadphonesSubtitle =>
      '5.1 ਅਤੇ 7.1 ਆਡੀਓ ਨੂੰ 3D ਸਟੀਰੀਓ ਵਜੋਂ ਚਲਾਉਂਦਾ ਹੈ, ਤਾਂ ਜੋ ਸਰਾਊਂਡ ਸਾਊਂਡ ਤੁਹਾਡੇ ਚਾਰੇ ਪਾਸਿਓਂ ਆਉਂਦੀ ਮਹਿਸੂਸ ਹੋਵੇ. ਸਿਰਫ ਉਦੋਂ ਵਰਤਿਆ ਜਾਂਦਾ ਹੈ ਜਦੋਂ ਹੈੱਡਫੋਨ ਕਨੈਕਟ ਹੋਣ.';

  @override
  String get atmosSpeakerLayout => 'Atmos ਸਪੀਕਰ ਲੇਆਊਟ';

  @override
  String get atmosSpeakerLayoutDescription =>
      'ਉਨ੍ਹਾਂ ਵੀਡੀਓਜ਼ \'ਤੇ Dolby Atmos ਬਰਕਰਾਰ ਰੱਖਦਾ ਹੈ ਜੋ Apple TV ਖੁਦ ਡੀਕੋਡ ਕਰਦਾ ਹੈ, ਜਿਵੇਂ AV1. ਆਪਣੇ ਰਿਸੀਵਰ ਜਾਂ ਸਾਊਂਡਬਾਰ ਦਾ ਸਪੀਕਰ ਲੇਆਊਟ ਚੁਣੋ, ਜਾਂ ਜੇ ਉਸ ਵਿੱਚ Atmos ਨਹੀਂ ਹੈ ਤਾਂ ਇਸ ਨੂੰ ਬੰਦ ਰਹਿਣ ਦਿਓ.';

  @override
  String get loudnessTarget => 'ਲਾਊਡਨੈੱਸ ਟਾਰਗੇਟ';

  @override
  String get loudnessTargetDescription =>
      'ਹੌਲੀ ਆਵਾਜ਼ ਵਿੱਚ ਮਿਕਸ ਕੀਤੀਆਂ ਫਿਲਮਾਂ ਅਤੇ ਸ਼ੋਅ ਦੀ ਆਵਾਜ਼ ਨੂੰ ਇਕਸਾਰ ਪੱਧਰ ਤੱਕ ਵਧਾਉਂਦਾ ਹੈ. ਇਹ ਕਦੇ ਵੀ ਕਿਸੇ ਚੀਜ਼ ਦੀ ਆਵਾਜ਼ ਘੱਟ ਨਹੀਂ ਕਰਦਾ. ਜਦੋਂ ਇਹ ਚਾਲੂ ਹੋਵੇ, ਤਾਂ Atmos ਸਾਧਾਰਨ ਸਰਾਊਂਡ ਵਜੋਂ ਚੱਲਦਾ ਹੈ ਅਤੇ ਪਾਸਥਰੂ ਬੰਦ ਰਹਿੰਦਾ ਹੈ.';

  @override
  String get loudnessTargetStandard => 'ਸਟੈਂਡਰਡ (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'ਉੱਚੀ ਆਵਾਜ਼ (-16 LUFS)';

  @override
  String get bufferAhead => 'ਅੱਗੇ ਦਾ ਬਫਰ';

  @override
  String get bufferAheadDescription =>
      'ਵੀਡੀਓ ਚੱਲਦੇ ਸਮੇਂ ਇਹ ਕਿੰਨਾ ਅੱਗੇ ਤੱਕ ਲੋਡ ਹੁੰਦਾ ਹੈ. ਜ਼ਿਆਦਾ ਰੱਖਣ ਨਾਲ ਕਮਜ਼ੋਰ ਕਨੈਕਸ਼ਨ \'ਤੇ ਮਦਦ ਮਿਲਦੀ ਹੈ, ਪਰ ਸਟੋਰੇਜ ਵੱਧ ਵਰਤੀ ਜਾਂਦੀ ਹੈ. ਲਾਈਵ ਟੀਵੀ ਅਤੇ ਟ੍ਰਾਂਸਕੋਡ ਕੀਤੇ ਵੀਡੀਓਜ਼ \'ਤੇ ਇਸ ਦਾ ਕੋਈ ਅਸਰ ਨਹੀਂ ਹੁੰਦਾ.';

  @override
  String get bufferAheadWholeVideo => 'ਪੂਰਾ ਵੀਡੀਓ';

  @override
  String get cadenceTipTitle => 'Match Frame Rate ਚਾਲੂ ਕਰੋ';

  @override
  String get cadenceTipMessage =>
      'ਇਹ ਵੀਡੀਓ ਤੁਹਾਡੇ ਟੀਵੀ ਦੀ ਮੌਜੂਦਾ ਰਿਫ੍ਰੈਸ਼ ਰੇਟ \'ਤੇ ਨਿਰਵਿਘਨ ਨਹੀਂ ਚੱਲ ਸਕਦਾ. ਆਪਣੇ Apple TV \'ਤੇ, Settings > Video and Audio > Match Content ਖੋਲ੍ਹੋ ਅਤੇ Match Frame Rate ਚਾਲੂ ਕਰੋ.';

  @override
  String get cadenceTipSlowdownHint =>
      'ਜਾਂ Moonfin ਵਿੱਚ ਪਲੇਬੈਕ > ਗੁਣਵੱਤਾ ਅਤੇ ਡੀਕੋਡਿੰਗ ਦੇ ਅਧੀਨ \"60 Hz ਟੀਵੀ \'ਤੇ ਨਿਰਵਿਘਨ 24 fps\" ਚਾਲੂ ਕਰੋ.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV \'ਤੇ ਆਪਣੀ ਚੁਣੀ ਬਾਹਰੀ ਐਪ ਵਿੱਚ ਵੀਡੀਓ ਪਲੇਬੈਕ ਖੋਲ੍ਹੋ।';

  @override
  String get externalPlayerLiveTvOnly => 'ਸਿਰਫ ਲਾਈਵ ਟੀਵੀ';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'ਲਾਈਵ ਟੀਵੀ ਲਈ ਬਾਹਰੀ ਪਲੇਅਰ ਵਰਤੋ ਅਤੇ ਬਾਕੀ ਸਭ ਕੁਝ ਬਿਲਟ-ਇਨ ਪਲੇਅਰ ਵਿੱਚ ਹੀ ਰੱਖੋ.';

  @override
  String get automaticQueuing => 'ਆਟੋਮੈਟਿਕ ਕਤਾਰਬੰਦੀ';

  @override
  String get preferSdhSubtitles => 'SDH ਉਪਸਿਰਲੇਖਾਂ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'ਆਪਣੇ-ਆਪ ਚੁਣਨ ਵੇਲੇ SDH/CC ਉਪਸਿਰਲੇਖ ਟਰੈਕਾਂ ਨੂੰ ਤਰਜੀਹ ਦਿਓ।';

  @override
  String get preferTextSubtitles => 'ਟੈਕਸਟ ਸਬਟਾਈਟਲ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get preferTextSubtitlesSubtitle =>
      'ਤਸਵੀਰ-ਆਧਾਰਿਤ ਫਾਰਮੈਟਾਂ (PGS, VobSub) ਦੀ ਬਜਾਏ ਟੈਕਸਟ-ਆਧਾਰਿਤ ਸਬਟਾਈਟਲ (SRT, VTT) ਨੂੰ ਤਰਜੀਹ ਦਿਓ.';

  @override
  String get preferExternalSubtitles => 'ਬਾਹਰੀ ਸਬਟਾਈਟਲ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'ਐਮਬੈੱਡ ਕੀਤੇ ਟ੍ਰੈਕਾਂ ਦੀ ਬਜਾਏ ਬਾਹਰੀ ਸਬਟਾਈਟਲ ਫਾਇਲਾਂ ਨੂੰ ਤਰਜੀਹ ਦਿਓ.';

  @override
  String get rewindSubtitles => 'ਥੋੜ੍ਹਾ ਪਿੱਛੇ ਜਾਣ \'ਤੇ ਸਬਟਾਈਟਲ';

  @override
  String get rewindSubtitlesDescription =>
      'ਸਬਟਾਈਟਲ ਬੰਦ ਹੋਣ \'ਤੇ, 30 ਸਕਿੰਟ ਜਾਂ ਘੱਟ ਪਿੱਛੇ ਜਾਣ ਨਾਲ ਪਲੇਬੈਕ ਵਾਪਸ ਉੱਥੇ ਪਹੁੰਚਣ ਤੱਕ ਸਬਟਾਈਟਲ ਦਿਖਾਈ ਦਿੰਦੇ ਹਨ.';

  @override
  String get quickSubtitleToggle => 'ਤੇਜ਼ ਸਬਟਾਈਟਲ ਟੌਗਲ';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'ਜਦੋਂ ਕੰਟਰੋਲ ਲੁਕੇ ਹੋਣ ਤਾਂ ਉੱਪਰ ਦਬਾਓ ਜਾਂ ਸਬਟਾਈਟਲ ਚਾਲੂ ਅਤੇ ਬੰਦ ਕਰਨ ਲਈ ਰਿਮੋਟ ਦਾ CC ਬਟਨ ਇੱਕ ਵਾਰ ਦਬਾਓ. ਟ੍ਰੈਕ ਚੁਣਨ ਲਈ CC ਨੂੰ ਦੇਰ ਤੱਕ ਦਬਾ ਕੇ ਰੱਖੋ.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'ਸਬਟਾਈਟਲ ਚਾਲੂ ਅਤੇ ਬੰਦ ਕਰਨ ਲਈ ਸਬਟਾਈਟਲ ਬਟਨ \'ਤੇ ਟੈਪ ਕਰੋ. ਟ੍ਰੈਕ ਚੁਣਨ ਲਈ ਇਸ ਨੂੰ ਦੇਰ ਤੱਕ ਦਬਾ ਕੇ ਰੱਖੋ.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'ਸਬਟਾਈਟਲ ਚਾਲੂ ਅਤੇ ਬੰਦ ਕਰਨ ਲਈ C ਦਬਾਓ ਜਾਂ ਸਬਟਾਈਟਲ ਬਟਨ \'ਤੇ ਕਲਿੱਕ ਕਰੋ. ਟ੍ਰੈਕ ਚੁਣਨ ਲਈ ਬਟਨ ਨੂੰ ਦੇਰ ਤੱਕ ਦਬਾ ਕੇ ਰੱਖੋ.';

  @override
  String get quickSubtitleToggleToast => 'ਸਬਟਾਈਟਲ ਟੌਗਲ ਸੂਚਨਾ';

  @override
  String get quickSubtitleToggleToastDescription =>
      'ਸਬਟਾਈਟਲ ਤੇਜ਼ੀ ਨਾਲ ਟੌਗਲ ਕਰਨ \'ਤੇ ਸੰਖੇਪ ਸੂਚਨਾ ਦਿਖਾਓ.';

  @override
  String get playerSubtitlesOff => 'ਸਬਟਾਈਟਲ: ਬੰਦ';

  @override
  String playerSubtitlesOn(String track) {
    return 'ਸਬਟਾਈਟਲ: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'ਕੋਈ ਸਬਟਾਈਟਲ ਉਪਲਬਧ ਨਹੀਂ';

  @override
  String get webDiagnostics => 'ਵੈੱਬ ਡਾਇਗਨੌਸਟਿਕਸ';

  @override
  String get webDiagnosticsTitle => 'Moonfin ਵੈੱਬ ਡਾਇਗਨੌਸਟਿਕਸ';

  @override
  String get webDiagnosticsIntro =>
      'ਬ੍ਰਾਊਜ਼ਰ ਕਨੈਕਟੀਵਿਟੀ ਮੁੱਦਿਆਂ (CORS, ਮਿਸ਼੍ਰਿਤ ਸਮੱਗਰੀ ਅਤੇ ਖੋਜ ਸੈਟਿੰਗਾਂ) ਦੀ ਜਾਂਚ ਕਰਨ ਲਈ ਇਸ ਪੰਨੇ ਦੀ ਵਰਤੋਂ ਕਰੋ।';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'ਮਿਸ਼੍ਰਿਤ-ਸਮੱਗਰੀ ਅਸਫਲਤਾ ਖੋਜੀ ਗਈ';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight ਅਸਫਲਤਾ ਖੋਜੀ ਗਈ';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin ਨੇ ਇੱਕ HTTPS ਪੰਨਾ ਖੋਜਿਆ ਜੋ ਇੱਕ HTTP ਸਰਵਰ URL ਨੂੰ ਕਾਲ ਕਰਨ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰ ਰਿਹਾ ਹੈ। ਬ੍ਰਾਊਜ਼ਰ ਇਸ ਬੇਨਤੀ ਨੂੰ ਤੁਹਾਡੇ ਸਰਵਰ ਤੱਕ ਪਹੁੰਚਣ ਤੋਂ ਪਹਿਲਾਂ ਬਲਾਕ ਕਰਦੇ ਹਨ।';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin ਨੇ ਬ੍ਰਾਊਜ਼ਰ-ਪੱਧਰ ਦੀ ਬੇਨਤੀ ਅਸਫਲਤਾ ਖੋਜੀ ਜੋ ਆਮ ਤੌਰ \'ਤੇ ਮੀਡੀਆ ਸਰਵਰ \'ਤੇ ਗਾਇਬ CORS ਜਾਂ preflight ਹੈੱਡਰਾਂ ਕਾਰਨ ਹੁੰਦੀ ਹੈ।';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'ਟਾਰਗੇਟ URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'ਵੇਰਵਾ: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'ਮੌਜੂਦਾ ਰਨਟਾਈਮ ਸੰਦਰਭ';

  @override
  String get webDiagnosticsOrigin => 'ਮੂਲ';

  @override
  String get webDiagnosticsScheme => 'ਸਕੀਮ';

  @override
  String get webDiagnosticsPluginMode => 'ਪਲੱਗਇਨ ਮੋਡ';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC ਸਕੈਨ';

  @override
  String get webDiagnosticsForcedServerUrl => 'ਜ਼ਬਰਦਸਤੀ ਸਰਵਰ URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'ਡਿਫਾਲਟ ਸਰਵਰ URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'ਖੋਜ ਪ੍ਰੌਕਸੀ URL';

  @override
  String get notConfigured => 'ਸੰਰਚਿਤ ਨਹੀਂ';

  @override
  String get webDiagnosticsMixedContent => 'ਮਿਸ਼੍ਰਿਤ ਸਮੱਗਰੀ';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'ਇਹ ਪੰਨਾ HTTPS ਉੱਤੇ ਲੋਡ ਹੋਇਆ ਹੈ, ਪਰ ਇੱਕ ਜਾਂ ਵੱਧ ਸੰਰਚਿਤ URL HTTP ਹਨ। ਬ੍ਰਾਊਜ਼ਰ HTTPS ਪੰਨਿਆਂ ਨੂੰ HTTP API ਕਾਲ ਕਰਨ ਤੋਂ ਬਲਾਕ ਕਰਦੇ ਹਨ।';

  @override
  String get webDiagnosticsMixedContentFix =>
      'ਹੱਲ: ਆਪਣੇ ਮੀਡੀਆ ਸਰਵਰ ਜਾਂ ਪ੍ਰੌਕਸੀ ਐਂਡਪੁਆਇੰਟ ਨੂੰ HTTPS ਰਾਹੀਂ ਪੇਸ਼ ਕਰੋ, ਜਾਂ Moonfin ਨੂੰ ਸਿਰਫ ਭਰੋਸੇਯੋਗ ਸਥਾਨਕ ਨੈੱਟਵਰਕਾਂ \'ਤੇ HTTP ਉੱਤੇ ਲੋਡ ਕਰੋ।';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'ਮੌਜੂਦਾ ਰਨਟਾਈਮ ਸੈਟਿੰਗਾਂ ਤੋਂ ਕੋਈ ਸਪੱਸ਼ਟ ਮਿਸ਼੍ਰਿਤ-ਸਮੱਗਰੀ ਸੰਰਚਨਾ ਨਹੀਂ ਖੋਜੀ ਗਈ।';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS ਜਾਂਚ-ਸੂਚੀ';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin ਵਿੱਚ ਬ੍ਰਾਊਜ਼ਰ ਮੂਲ ਦੀ ਆਗਿਆ ਦਿਓ।';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers ਵਿੱਚ Authorization, X-Emby-Authorization ਅਤੇ X-Emby-Token ਸ਼ਾਮਲ ਕਰੋ।';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• ਸਟ੍ਰੀਮਿੰਗ ਅਤੇ ਸੀਕ ਵਿਹਾਰ ਲਈ Content-Range ਅਤੇ Accept-Ranges ਪ੍ਰਗਟ ਕਰੋ।';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS preflight ਬੇਨਤੀਆਂ ਨੂੰ 204 ਵਾਪਸ ਕਰੋ।';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'ਉਦਾਹਰਨ ਹੈੱਡਰ ਸਨਿੱਪਟ (nginx-ਸ਼ੈਲੀ)';

  @override
  String get note => 'ਨੋਟ';

  @override
  String get webDiagnosticsNonWebNote =>
      'ਇਹ ਡਾਇਗਨੌਸਟਿਕਸ ਰੂਟ ਵੈੱਬ ਬਿਲਡਾਂ ਲਈ ਹੈ। ਜੇ ਤੁਸੀਂ ਇਸ ਨੂੰ ਕਿਸੇ ਹੋਰ ਪਲੇਟਫਾਰਮ \'ਤੇ ਦੇਖ ਰਹੇ ਹੋ, ਤਾਂ ਇਹ ਜਾਂਚਾਂ ਲਾਗੂ ਨਹੀਂ ਹੋ ਸਕਦੀਆਂ।';

  @override
  String get backToServerSelect => 'ਸਰਵਰ ਚੋਣ \'ਤੇ ਵਾਪਸ';

  @override
  String get signOutAllUsers => 'ਸਾਰੇ ਯੂਜ਼ਰ ਸਾਈਨ ਆਉਟ ਕਰੋ';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'ਮਾਈਕ੍ਰੋਫੋਨ ਅਨੁਮਤੀ ਸਥਾਈ ਤੌਰ \'ਤੇ ਇਨਕਾਰ ਕੀਤੀ ਗਈ ਹੈ। ਇਸ ਨੂੰ ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਸਮਰੱਥ ਕਰੋ।';

  @override
  String get voiceSearchPermissionRequired =>
      'ਵੌਇਸ ਖੋਜ ਲਈ ਮਾਈਕ੍ਰੋਫੋਨ ਅਨੁਮਤੀ ਦੀ ਲੋੜ ਹੈ।';

  @override
  String get voiceSearchNoMatch => 'ਇਹ ਸਮਝ ਨਹੀਂ ਆਇਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get voiceSearchNoSpeechDetected => 'ਕੋਈ ਭਾਸ਼ਣ ਨਹੀਂ ਖੋਜਿਆ।';

  @override
  String get voiceSearchMicrophoneError => 'ਮਾਈਕ੍ਰੋਫੋਨ ਗਲਤੀ।';

  @override
  String get voiceSearchNeedsInternet => 'ਵੌਇਸ ਖੋਜ ਨੂੰ ਇੰਟਰਨੈੱਟ ਦੀ ਲੋੜ ਹੈ।';

  @override
  String get voiceSearchServiceBusy =>
      'ਵੌਇਸ ਸੇਵਾ ਰੁੱਝੀ ਹੋਈ ਹੈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'ਮਾਈਕ੍ਰੋਫੋਨ ਅਨੁਮਤੀ ਸਥਾਈ ਤੌਰ \'ਤੇ ਇਨਕਾਰ ਕੀਤੀ ਗਈ ਹੈ।';

  @override
  String get microphonePermissionDenied =>
      'ਮਾਈਕ੍ਰੋਫੋਨ ਅਨੁਮਤੀ ਇਨਕਾਰ ਕੀਤੀ ਗਈ ਹੈ।';

  @override
  String get speechRecognitionUnavailable =>
      'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਭਾਸ਼ਣ ਪਛਾਣ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get openIosRoutePicker => 'iOS ਰੂਟ ਚੋਣਕਾਰ ਖੋਲ੍ਹੋ';

  @override
  String get airPlayRoutePickerUnavailable =>
      'ਇਸ ਡਿਵਾਈਸ \'ਤੇ AirPlay ਰੂਟ ਚੋਣਕਾਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get videos => 'ਵੀਡੀਓ';

  @override
  String get programs => 'ਪ੍ਰੋਗਰਾਮ';

  @override
  String get songs => 'ਗੀਤ';

  @override
  String get photoAlbums => 'ਫੋਟੋ ਐਲਬਮਾਂ';

  @override
  String get photos => 'ਫੋਟੋ';

  @override
  String get people => 'ਲੋਕ';

  @override
  String get recentlyReleasedEpisodes => 'ਹਾਲ ਹੀ ਵਿੱਚ ਜਾਰੀ ਐਪੀਸੋਡ';

  @override
  String get watchAgain => 'ਦੁਬਾਰਾ ਦੇਖੋ';

  @override
  String get guestAppearances => 'ਮਹਿਮਾਨ ਪੇਸ਼ਕਾਰੀਆਂ';

  @override
  String get appearancesSeerr => 'ਪੇਸ਼ਕਾਰੀਆਂ (Seerr)';

  @override
  String get crewContributionsSeerr => 'ਕਰੂ ਯੋਗਦਾਨ (Seerr)';

  @override
  String get personWebsite => 'ਅਧਿਕਾਰਤ ਵੈੱਬਸਾਈਟ';

  @override
  String get watchWithGroup => 'ਸਮੂਹ ਨਾਲ ਦੇਖੋ';

  @override
  String get watchPartyGroupSubtitles => 'ਸਾਰਿਆਂ ਲਈ ਸਬਟਾਈਟਲ';

  @override
  String get watchPartyOwnSubtitles => 'ਹਰ ਕਿਸੇ ਦੀ ਆਪਣੀ ਚੋਣ';

  @override
  String get watchPartyLobby => 'ਲੌਬੀ ਵਿੱਚ';

  @override
  String get watchPartyUpNextLabel => 'ਅੱਗੇ ਦੇਖੋ';

  @override
  String get watchPartyRoomSettings => 'ਰੂਮ ਸੈਟਿੰਗਾਂ';

  @override
  String get watchPartyCodeOrLink => 'ਰੂਮ ਕੋਡ ਜਾਂ ਸੱਦਾ ਲਿੰਕ';

  @override
  String get watchPartyCopyInvite => 'ਸੱਦਾ ਲਿੰਕ ਕਾਪੀ ਕਰੋ';

  @override
  String get watchPartyInviteCopied => 'ਸੱਦਾ ਲਿੰਕ ਕਾਪੀ ਹੋ ਗਿਆ';

  @override
  String get watchPartyLetEveryoneVote => 'ਸਾਰਿਆਂ ਨੂੰ ਫਿਲਮਾਂ \'ਤੇ ਵੋਟ ਕਰਨ ਦਿਓ';

  @override
  String get watchPartyVoteHelp =>
      'ਸਾਰਿਆਂ ਦੀ ਵੋਟਿੰਗ ਲਈ ਫਿਲਮਾਂ ਸ਼ਾਮਲ ਕਰੋ, ਫਿਰ ਜੋ ਚਾਹੋ ਉਹ ਚਲਾਓ. ਟੀਵੀ ਐਪੀਸੋਡ ਅਜੇ ਵੀ ਤੁਸੀਂ ਹੀ ਚੁਣੋਗੇ.';

  @override
  String get watchPartyGuestVoteHelp =>
      'ਜੋ ਦੇਖਣਾ ਚਾਹੁੰਦੇ ਹੋ, ਉਸ ਲਈ ਵੋਟ ਕਰੋ. ਹੋਸਟ ਕਿਸੇ ਇੱਕ ਨੂੰ ਚਲਾਏਗਾ.';

  @override
  String get watchPartySearchMovies => 'ਫਿਲਮਾਂ ਖੋਜੋ';

  @override
  String get watchPartyNoSuggestions => 'ਵੋਟ ਕਰਨ ਲਈ ਅਜੇ ਕੋਈ ਫਿਲਮ ਨਹੀਂ ਹੈ.';

  @override
  String get watchPartySuggested => 'ਵਾਚ ਪਾਰਟੀ ਵੋਟ ਵਿੱਚ ਸ਼ਾਮਲ ਕੀਤਾ ਗਿਆ';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਵੋਟਾਂ',
      one: '$count ਵੋਟ',
      zero: '$count ਵੋਟਾਂ',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'ਵਾਚ ਪਾਰਟੀ';

  @override
  String get watchPartyUnavailable => 'ਇਸ ਸਰਵਰ \'ਤੇ ਵਾਚ ਪਾਰਟੀ ਉਪਲਬਧ ਨਹੀਂ ਹੈ.';

  @override
  String get watchPartyRoomCode => 'ਰੂਮ ਕੋਡ';

  @override
  String get watchPartyStart => 'ਵਾਚ ਪਾਰਟੀ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get watchPartyPickTitle =>
      'ਸਾਰਿਆਂ ਨੇ ਕੀ ਦੇਖਣਾ ਹੈ, ਇਹ ਚੁਣਨ ਲਈ ਕੋਈ ਟਾਈਟਲ ਖੋਲ੍ਹੋ ਅਤੇ \'ਗਰੁੱਪ ਨਾਲ ਦੇਖੋ\' ਚੁਣੋ.';

  @override
  String get watchPartyWaitingForHost =>
      'ਹੋਸਟ ਵੱਲੋਂ ਕੁਝ ਚੁਣਨ ਦੀ ਉਡੀਕ ਹੋ ਰਹੀ ਹੈ.';

  @override
  String get watchPartyShareCode =>
      'ਬਾਕੀ ਲੋਕ ਆਪਣੀ ਵਾਚ ਪਾਰਟੀ ਸਕ੍ਰੀਨ ਤੋਂ ਇਸ ਕੋਡ ਨਾਲ ਸ਼ਾਮਲ ਹੋ ਸਕਦੇ ਹਨ.';

  @override
  String get watchPartyReconnecting => 'ਦੁਬਾਰਾ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get watchPartyOffline => 'ਆਫਲਾਈਨ';

  @override
  String get watchPartyStartForEveryone => 'ਸਾਰਿਆਂ ਲਈ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String watchPartyResumeAt(String time) {
    return '$time ਤੋਂ ਜਾਰੀ ਰੱਖੋ';
  }

  @override
  String get watchPartyStartFromBeginning => 'ਸ਼ੁਰੂ ਤੋਂ ਚਲਾਓ';

  @override
  String watchPartyResumeWhere(String name) {
    return 'ਜਿੱਥੇ $name ਨੇ ਛੱਡਿਆ ਸੀ, ਜੋ ਇੱਥੇ ਕਿਸੇ ਦੇ ਵੀ ਪਹੁੰਚਣ ਦੀ ਸਭ ਤੋਂ ਸ਼ੁਰੂਆਤੀ ਥਾਂ ਹੈ.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'ਇੱਥੇ ਮੌਜੂਦ ਕਿਸੇ ਵੀ ਮੈਂਬਰ ਵੱਲੋਂ ਪਹੁੰਚਿਆ ਗਿਆ ਸਭ ਤੋਂ ਸ਼ੁਰੂਆਤੀ ਬਿੰਦੂ.';

  @override
  String get watchPartyResumeYours =>
      'ਜਿੱਥੇ ਤੁਸੀਂ ਛੱਡਿਆ ਸੀ. ਹਰ ਕੋਈ ਉੱਥੋਂ ਹੀ ਸ਼ੁਰੂ ਕਰੇਗਾ.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਲੋਕਾਂ ਨੇ ਅਜੇ ਇਹ ਸ਼ੁਰੂ ਨਹੀਂ ਕੀਤਾ ਹੈ.',
      one: '1 ਵਿਅਕਤੀ ਨੇ ਅਜੇ ਇਹ ਸ਼ੁਰੂ ਨਹੀਂ ਕੀਤਾ ਹੈ.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'ਲੌਬੀ ਵਿੱਚ ਵਾਪਸ ਜਾਓ';

  @override
  String get watchPartyGuestsCanPause => 'ਮਹਿਮਾਨ ਚਲਾ ਅਤੇ ਰੋਕ ਸਕਦੇ ਹਨ';

  @override
  String get watchPartyEnd => 'ਸਭ ਲਈ ਸਮਾਪਤ ਕਰੋ';

  @override
  String get watchPartyEnded => 'ਵਾਚ ਪਾਰਟੀ ਸਮਾਪਤ ਹੋ ਗਈ ਹੈ.';

  @override
  String get watchPartyStaged => 'ਵਾਚ ਪਾਰਟੀ ਲਈ ਚੁਣਿਆ ਗਿਆ';

  @override
  String watchPartyUpNext(String title) {
    return 'ਅੱਗੇ: $title';
  }

  @override
  String get watchParties => 'SyncPlay ਸਮਰਥਿਤ';

  @override
  String get watchPartyStartWith => 'ਪਾਰਟੀਆਂ ਇਸ ਨਾਲ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'ਚੈਟ, ਪ੍ਰਤੀਕਿਰਿਆਵਾਂ ਅਤੇ ਵੋਟਿੰਗ. Moonbase \'ਤੇ ਚੱਲਦਾ ਹੈ.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin ਦਾ ਆਪਣਾ. ਹੋਰ Jellyfin ਐਪਾਂ \'ਤੇ ਮੌਜੂਦ ਦੋਸਤ ਸ਼ਾਮਲ ਹੋ ਸਕਦੇ ਹਨ.';

  @override
  String get watchPartyServiceNote =>
      'ਤੁਸੀਂ ਦੋਵਾਂ ਕਿਸਮਾਂ ਦੇ ਰੂਮਾਂ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋ ਸਕਦੇ ਹੋ. ਇਸ ਨਾਲ ਸਿਰਫ ਇਹ ਚੁਣਿਆ ਜਾਂਦਾ ਹੈ ਕਿ ਤੁਸੀਂ ਕਿਹੜਾ ਰੂਮ ਸ਼ੁਰੂ ਕਰੋਗੇ.';

  @override
  String get watchPartyDuringParty => 'ਪਾਰਟੀ ਦੌਰਾਨ';

  @override
  String get watchPartyChatOverlay => 'ਵੀਡੀਓ \'ਤੇ ਚੈਟ ਦਿਖਾਓ';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'ਨਵੇਂ ਸੁਨੇਹੇ ਕੁਝ ਸਕਿੰਟਾਂ ਲਈ ਦਿਖਦੇ ਹਨ';

  @override
  String get watchPartyAlerts => 'ਪਾਰਟੀ ਅਲਰਟ';

  @override
  String get watchPartyAlertsSubtitle =>
      'ਜਦੋਂ ਇਸ ਸਰਵਰ \'ਤੇ ਕੋਈ ਪਾਰਟੀ ਸ਼ੁਰੂ ਕਰੇ ਤਾਂ ਮੈਨੂੰ ਦੱਸੋ';

  @override
  String get watchPartyJoinWithCode => 'ਕੋਡ ਨਾਲ ਸ਼ਾਮਲ ਹੋਵੋ';

  @override
  String get watchPartyOnThisServer => 'ਇਸ ਸਰਵਰ \'ਤੇ';

  @override
  String watchPartyCountOnServer(int count) {
    return 'ਇਸ ਸਰਵਰ \'ਤੇ $count';
  }

  @override
  String get watchPartyRoomsHint =>
      'ਸ਼ਾਮਲ ਹੋਣ ਲਈ ਤੁਹਾਡੇ ਕੋਲ ਉਸ ਆਈਟਮ ਤੱਕ ਪਹੁੰਚ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ. ਜਦੋਂ ਆਖਰੀ ਵਿਅਕਤੀ ਬਾਹਰ ਨਿਕਲਦਾ ਹੈ, ਤਾਂ ਰੂਮ ਬੰਦ ਹੋ ਜਾਂਦਾ ਹੈ.';

  @override
  String get watchPartyRoomsEmpty =>
      'ਜਿਨ੍ਹਾਂ ਪਾਰਟੀਆਂ ਵਿੱਚ ਤੁਸੀਂ ਸ਼ਾਮਲ ਹੋ ਸਕਦੇ ਹੋ, ਉਹ ਇੱਥੇ ਦਿਖਾਈ ਦੇਣਗੀਆਂ। ਕੀ ਕਿਸੇ ਤੋਂ ਕੋਡ ਮਿਲਿਆ ਹੈ? ਕੋਡ ਨਾਲ ਸ਼ਾਮਲ ਹੋਵੋ ਚੁਣੋ।';

  @override
  String get watchPartyPasteHint =>
      'ਇੱਥੇ ਸੱਦਾ ਲਿੰਕ ਪੇਸਟ ਕਰਨਾ ਵੀ ਕੰਮ ਕਰਦਾ ਹੈ. ਫੋਨ \'ਤੇ, ਇਹ ਲਿੰਕ Moonfin ਨੂੰ ਸਿੱਧਾ ਪਾਰਟੀ ਵਿੱਚ ਖੋਲ੍ਹਦਾ ਹੈ.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਦੇਖ ਰਹੇ ਹਨ',
      one: '$count ਦੇਖ ਰਿਹਾ ਹੈ',
      zero: '$count ਦੇਖ ਰਹੇ ਹਨ',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name ਦੀ ਪਾਰਟੀ';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'ਸਭ ਦਾ ਕੰਟਰੋਲ';

  @override
  String get watchPartyVotingNow => 'ਕੀ ਦੇਖਣਾ ਹੈ ਇਸ \'ਤੇ ਵੋਟਿੰਗ';

  @override
  String get watchPartyNeedsMoonbase =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਵਾਚ ਪਾਰਟੀਆਂ ਲਈ Moonbase ਦੀ ਲੋੜ ਹੈ';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'ਸਰਵਰ ਚਲਾਉਣ ਵਾਲੇ ਨੂੰ Moonbase ਪਲੱਗਇਨ ਇੰਸਟਾਲ ਕਰਨ ਲਈ ਕਹੋ. Jellyfin \'ਤੇ, SyncPlay ਇਸ ਤੋਂ ਬਿਨਾਂ ਵੀ ਕੰਮ ਕਰਦਾ ਹੈ.';

  @override
  String get watchPartyWrongPin => 'ਇਹ PIN ਸਹੀ ਨਹੀਂ ਹੈ. ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get watchPartyTooManyTries =>
      'ਬਹੁਤ ਜ਼ਿਆਦਾ ਕੋਸ਼ਿਸ਼ਾਂ. ਇੱਕ ਮਿੰਟ ਉਡੀਕ ਕਰੋ.';

  @override
  String get watchPartyFull => 'ਇਹ ਪਾਰਟੀ ਭਰ ਚੁੱਕੀ ਹੈ.';

  @override
  String get watchPartyNoSuchCode => 'ਇਸ ਕੋਡ ਵਾਲਾ ਕੋਈ ਰੂਮ ਨਹੀਂ ਹੈ।';

  @override
  String get watchPartyNoAccess =>
      'ਉਹ ਜੋ ਦੇਖ ਰਹੇ ਹਨ, ਉਸ ਤੱਕ ਤੁਹਾਡੀ ਪਹੁੰਚ ਨਹੀਂ ਹੈ.';

  @override
  String get watchPartyRemoved =>
      'ਮੇਜ਼ਬਾਨ ਨੇ ਤੁਹਾਨੂੰ ਪਾਰਟੀ ਵਿੱਚੋਂ ਹਟਾ ਦਿੱਤਾ ਹੈ.';

  @override
  String get watchPartyYours => 'ਤੁਹਾਡੀ ਵਾਚ ਪਾਰਟੀ';

  @override
  String get watchPartyInviteHint =>
      'ਇਸ ਨੂੰ ਕਿਸੇ ਵੀ ਚੈਟ ਵਿੱਚ ਪੇਸਟ ਕਰੋ. ਇਹ ਇਸ ਸਰਵਰ \'ਤੇ ਇੱਕ ਪੰਨਾ ਖੋਲ੍ਹਦਾ ਹੈ ਜਿਸ ਵਿੱਚ \'Moonfin ਵਿੱਚ ਖੋਲ੍ਹੋ\' ਬਟਨ ਹੁੰਦਾ ਹੈ.';

  @override
  String get watchPartySendInvite => 'ਸੱਦਾ ਭੇਜੋ';

  @override
  String get watchPartyScanInvite =>
      'ਸੱਦਾ ਲਿੰਕ ਲੈਣ ਲਈ ਆਪਣੇ ਫੋਨ ਨਾਲ ਸਕੈਨ ਕਰੋ, ਫਿਰ ਉੱਥੋਂ ਭੇਜੋ. ਜਾਂ ਬੱਸ ਕੋਡ ਸਾਂਝਾ ਕਰੋ.';

  @override
  String get watchPartyStartsTogether =>
      'ਪਲੇਅ ਸਭ ਦੇ ਪਲੇਅਰ ਦੀ ਵੱਧ ਤੋਂ ਵੱਧ 10 ਸਕਿੰਟ ਉਡੀਕ ਕਰਦਾ ਹੈ, ਫਿਰ 3, 2, 1 ਦੀ ਉਲਟੀ ਗਿਣਤੀ ਹੁੰਦੀ ਹੈ।';

  @override
  String get watchPartyStatusInSync => 'ਸਿੰਕ ਵਿੱਚ';

  @override
  String get watchPartyStatusCatchingUp => 'ਬਰਾਬਰ ਆ ਰਿਹਾ ਹੈ';

  @override
  String get watchPartyStatusBuffering => 'ਬਫਰਿੰਗ';

  @override
  String get watchPartyStatusNotWatching => 'ਨਹੀਂ ਦੇਖ ਰਿਹਾ';

  @override
  String get watchPartyStatusReady => 'ਤਿਆਰ';

  @override
  String get watchPartyStatusJoining => 'ਸ਼ਾਮਲ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get watchPartyHost => 'ਹੋਸਟ';

  @override
  String watchPartyWaitingFor(String name) {
    return '$name ਦੇ ਪਲੇਅਰ ਦੀ ਉਡੀਕ ਹੈ';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪਲੇਅਰਾਂ ਦੀ ਉਡੀਕ ਹੋ ਰਹੀ ਹੈ',
      one: '$count ਪਲੇਅਰ ਦੀ ਉਡੀਕ ਹੋ ਰਹੀ ਹੈ',
      zero: '$count ਪਲੇਅਰਾਂ ਦੀ ਉਡੀਕ ਹੋ ਰਹੀ ਹੈ',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'ਫਿਰ ਵੀ $seconds ਸਕਿੰਟ ਵਿੱਚ ਸ਼ੁਰੂ ਹੋ ਰਿਹਾ ਹੈ';
  }

  @override
  String get watchPartyStartingTogether => 'ਇਕੱਠੇ ਸ਼ੁਰੂ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String watchPartyToastPaused(String name) {
    return '$name ਨੇ ਰੋਕਿਆ';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name ਨੇ ਜਾਰੀ ਰੱਖਿਆ';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name ਨੇ $time \'ਤੇ ਸਕਿੱਪ ਕੀਤਾ';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name ਸ਼ਾਮਲ ਹੋਇਆ';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name ਚਲਾ ਗਿਆ';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name ਨੇ $title \'ਤੇ ਸਵਿੱਚ ਕੀਤਾ';
  }

  @override
  String get watchPartyToastYouAreHost => 'ਹੁਣ ਤੁਸੀਂ ਹੋਸਟ ਹੋ';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name ਹੁਣ ਹੋਸਟ ਹੈ';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'ਹੁਣ ਹਰ ਕੋਈ ਪਲੇਬੈਕ ਕੰਟਰੋਲ ਕਰ ਸਕਦਾ ਹੈ';

  @override
  String get watchPartyToastHostControls =>
      'ਹੁਣ ਸਿਰਫ ਹੋਸਟ ਹੀ ਪਲੇਬੈਕ ਨੂੰ ਕੰਟਰੋਲ ਕਰਦਾ ਹੈ';

  @override
  String get watchPartyOnlyHostControls =>
      'ਸਿਰਫ ਹੋਸਟ ਹੀ ਪਲੇਬੈਕ ਨੂੰ ਕੰਟਰੋਲ ਕਰ ਸਕਦਾ ਹੈ।';

  @override
  String get watchPartyToastReconnecting => 'ਪਾਰਟੀ ਨਾਲ ਮੁੜ ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get watchPartyToastReconnected => 'ਪਾਰਟੀ ਵਿੱਚ ਵਾਪਸ ਆ ਗਏ';

  @override
  String watchPartyToastEnded(String name) {
    return '$name ਨੇ ਪਾਰਟੀ ਸਮਾਪਤ ਕਰ ਦਿੱਤੀ';
  }

  @override
  String get watchPartyChat => 'ਚੈਟ';

  @override
  String get watchPartySendToParty => 'ਪਾਰਟੀ ਨੂੰ ਭੇਜੋ';

  @override
  String get watchPartyBackToClose => 'ਬੰਦ ਕਰਨ ਲਈ ਪਿੱਛੇ ਦਬਾਓ';

  @override
  String get watchPartyType => 'ਟਾਈਪ ਕਰੋ';

  @override
  String get watchPartyReplyHaha => 'ਹਾਹਾ';

  @override
  String get watchPartyReplyNoWay => 'ਹੋ ਹੀ ਨਹੀਂ ਸਕਦਾ';

  @override
  String get watchPartyReplyPausePlease => 'ਕਿਰਪਾ ਕਰਕੇ ਰੋਕੋ';

  @override
  String get watchPartyReplyBrb => 'ਹੁਣੇ ਆਇਆ';

  @override
  String get watchPartyReplyAgain => 'ਫਿਰ ਤੋਂ!';

  @override
  String get watchPartyReactionLove => 'ਪਿਆਰ';

  @override
  String get watchPartyReactionHaha => 'ਹਾਹਾ';

  @override
  String get watchPartyReactionWow => 'ਵਾਹ';

  @override
  String get watchPartyReactionSad => 'ਉਦਾਸ';

  @override
  String get watchPartyReactionFire => 'ਫਾਇਰ';

  @override
  String get watchPartyReactionPopcorn => 'ਪੌਪਕੌਰਨ';

  @override
  String get watchPartyMakeHost => 'ਹੋਸਟ ਬਣਾਓ';

  @override
  String get watchPartyEveryoneControls => 'ਹਰ ਕੋਈ ਪਲੇਬੈਕ ਕੰਟਰੋਲ ਕਰ ਸਕਦਾ ਹੈ';

  @override
  String get watchPartyEveryoneControlsHint =>
      'ਕੋਈ ਵੀ ਚਲਾ, ਰੋਕ ਅਤੇ ਸਕਿੱਪ ਕਰ ਸਕਦਾ ਹੈ';

  @override
  String get watchPartyRoomPin => 'ਰੂਮ PIN';

  @override
  String get watchPartyRoomPinHint => 'ਕਿਸੇ ਦੇ ਸ਼ਾਮਲ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ PIN ਮੰਗੋ';

  @override
  String get watchPartyPinDigits => '4 ਤੋਂ 8 ਅੰਕ';

  @override
  String get watchPartyLeave => 'ਬਾਹਰ ਨਿਕਲੋ';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'ਛੱਡੋ · ਹੋਸਟ: $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name ਨੇ ਵਾਚ ਪਾਰਟੀ ਸ਼ੁਰੂ ਕੀਤੀ';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · ਲਾਬੀ ਵਿੱਚ $count',
      one: '$title · ਲਾਬੀ ਵਿੱਚ $count',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'ਇਹ ਹੋਮ \'ਤੇ ਵਾਚ ਪਾਰਟੀਆਂ ਵਿੱਚ ਸਭ ਤੋਂ ਪਹਿਲਾਂ ਹੈ';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'ਇਹ ਸੱਦਾ ਇੱਕ ਅਜਿਹੇ ਸਰਵਰ ਲਈ ਹੈ ਜੋ ਤੁਸੀਂ ਅਜੇ ਨਹੀਂ ਜੋੜਿਆ, $address. ਪਾਰਟੀ ਵਿੱਚ ਸ਼ਾਮਲ ਹੋਣ ਲਈ ਇਸ ਨੂੰ ਜੋੜੋ ਅਤੇ ਸਾਈਨ ਇਨ ਕਰੋ.';
  }

  @override
  String get disk => 'ਡਿਸਕ';

  @override
  String get openInBrowser => 'ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get achievementBadges => 'ਪ੍ਰਾਪਤੀ ਬੈਜ';

  @override
  String get achievementBadgesSubtitle =>
      'ਜੋ ਤੁਸੀਂ ਦੇਖਦੇ ਹੋ ਉਸ ਤੋਂ ਕਮਾਏ ਗਏ ਬੈਜ, ਰੈਂਕ ਅਤੇ ਮਿਸ਼ਨ';

  @override
  String get achievementsBadges => 'ਬੈਜ';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$total ਵਿੱਚੋਂ $unlocked ਬੈਜ';
  }

  @override
  String get achievementsUnlockToasts => 'ਅਨਲੌਕ ਨੋਟੀਫਿਕੇਸ਼ਨ';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'ਜਦੋਂ ਤੁਸੀਂ ਕੋਈ ਬੈਜ ਅਨਲਾਕ ਕਰੋ ਤਾਂ ਸੂਚਨਾ ਦਿਖਾਓ';

  @override
  String get achievementsUnlockedNotification => 'ਪ੍ਰਾਪਤੀ ਅਨਲੌਕ ਹੋਈ';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪ੍ਰਾਪਤੀਆਂ ਅਨਲੌਕ ਹੋਈਆਂ',
      one: '$count ਪ੍ਰਾਪਤੀ ਅਨਲੌਕ ਹੋਈ',
      zero: '$count ਪ੍ਰਾਪਤੀਆਂ ਅਨਲੌਕ ਹੋਈਆਂ',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count ਹੋਰ';
  }

  @override
  String get achievementsQuests => 'ਮਿਸ਼ਨ';

  @override
  String achievementsQuestCount(int count) {
    return '$count ਪੂਰੇ ਹੋਏ';
  }

  @override
  String get achievementsLeaderboard => 'ਲੀਡਰਬੋਰਡ';

  @override
  String get achievementsLeaderboardSubtitle =>
      'ਇਸ ਸਰਵਰ ਦੇ ਹੋਰ ਯੂਜ਼ਰਾਂ ਦੇ ਮੁਕਾਬਲੇ ਤੁਹਾਡੀ ਸਥਿਤੀ';

  @override
  String get achievementsRecap => 'ਸਾਰ';

  @override
  String get achievementsRecapSubtitle => 'ਜੋ ਤੁਸੀਂ ਹਾਲ ਹੀ ਵਿੱਚ ਦੇਖਿਆ';

  @override
  String get achievementsLibraryCompletion => 'ਲਾਈਬ੍ਰੇਰੀ ਪੂਰਤੀ';

  @override
  String achievementsLibraryCount(int count) {
    return '$count ਲਾਈਬ੍ਰੇਰੀਆਂ';
  }

  @override
  String achievementsScore(int score) {
    return '$score ਅੰਕ';
  }

  @override
  String get achievementsScoreLabel => 'ਸਕੋਰ';

  @override
  String get achievementsTopRank => 'ਸਿਖਰਲਾ ਰੈਂਕ ਹਾਸਲ ਹੋ ਗਿਆ';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$tier ਤੱਕ $points ਅੰਕ';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days ਦਿਨ ਦੀ ਸਟ੍ਰੀਕ';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'ਸਭ ਤੋਂ ਵਧੀਆ: $days ਦਿਨ';
  }

  @override
  String get achievementsShowcase => 'ਸ਼ੋਅਕੇਸ';

  @override
  String get achievementsUnlocked => 'ਅਣਲਾਕ ਕੀਤੇ';

  @override
  String get achievementsLocked => 'ਲਾਕ ਕੀਤਾ';

  @override
  String get achievementsNothingHere => 'ਇੱਥੇ ਅਜੇ ਕੁਝ ਨਹੀਂ ਹੈ.';

  @override
  String get achievementsHiddenBadge => 'ਲੁਕਵੀਂ ਪ੍ਰਾਪਤੀ';

  @override
  String achievementsUnlockedOn(String date) {
    return '$date ਨੂੰ ਅਣਲਾਕ ਹੋਇਆ';
  }

  @override
  String achievementsPoints(int points) {
    return '$points ਅੰਕ';
  }

  @override
  String get achievementsDailyQuests => 'ਰੋਜ਼ਾਨਾ';

  @override
  String get achievementsWeeklyQuests => 'ਹਫਤਾਵਾਰੀ';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'ਰੋਜ਼ਾਨਾ ਮਿਸ਼ਨ ਬਦਲੋ';

  @override
  String get achievementsRerollWeekly => 'ਹਫਤਾਵਾਰੀ ਮਿਸ਼ਨ ਬਦਲੋ';

  @override
  String get achievementsRerollOffer => 'ਇਸ ਸੈੱਟ ਨੂੰ ਕਿਸੇ ਹੋਰ ਸੈੱਟ ਨਾਲ ਬਦਲੋ';

  @override
  String get achievementsRerollSpentDaily =>
      'ਅੱਜ ਵਰਤਿਆ ਗਿਆ, ਅੱਧੀ ਰਾਤ UTC ਨੂੰ ਵਾਪਸ ਮਿਲੇਗਾ';

  @override
  String get achievementsRerollSpentWeekly =>
      'ਇਸ ਹਫਤੇ ਵਰਤਿਆ ਗਿਆ, ਸੋਮਵਾਰ UTC ਨੂੰ ਵਾਪਸ ਮਿਲੇਗਾ';

  @override
  String get achievementsRerollConfirm => 'ਕੀ ਇਹ ਮਿਸ਼ਨ ਬਦਲਣੇ ਹਨ?';

  @override
  String get achievementsRerollConfirmBody =>
      'ਤੁਹਾਨੂੰ ਦਿਨ ਵਿੱਚ ਇੱਕ ਅਤੇ ਹਫਤੇ ਵਿੱਚ ਇੱਕ ਰੀਰੋਲ ਮਿਲਦਾ ਹੈ, ਅਤੇ ਇਸ ਨਾਲ ਉਹ ਵਰਤਿਆ ਜਾਵੇਗਾ.';

  @override
  String get achievementsRerollFailed => 'ਉਹ ਮਿਸ਼ਨ ਦੁਬਾਰਾ ਨਹੀਂ ਬਦਲੇ ਜਾ ਸਕੇ.';

  @override
  String get achievementsSuggested => 'ਦੇਖਣ ਲਈ ਸੁਝਾਈਆਂ ਗਈਆਂ ਆਈਟਮਾਂ';

  @override
  String get achievementsNoSuggestions => 'ਇਸ ਬੈਜ ਲਈ ਕੋਈ ਸੁਝਾਅ ਨਹੀਂ ਹੈ.';

  @override
  String get achievementsProgressLabel => 'ਪ੍ਰਗਤੀ';

  @override
  String get achievementsLoadout => 'ਲੋਡਆਊਟ';

  @override
  String get achievementsLoadoutSubtitle => 'ਖਰਚਣ ਲਈ ਸਕੋਰ ਅਤੇ ਤੁਹਾਡੇ ਬੂਸਟ';

  @override
  String get achievementsAppearance => 'ਦਿੱਖ';

  @override
  String get achievementsAppearanceSubtitle =>
      'ਤੁਹਾਡੇ ਪ੍ਰੋਫਾਈਲ \'ਤੇ ਅਵਤਾਰ ਅਤੇ ਸਿਰਲੇਖ';

  @override
  String get achievementsAvatars => 'ਅਵਤਾਰ';

  @override
  String get achievementsTitles => 'ਟਾਈਟਲ';

  @override
  String get achievementsEquipped => 'ਲਾਗੂ';

  @override
  String get achievementsOwned => 'ਤੁਹਾਡੇ ਕੋਲ';

  @override
  String achievementsEarnedAt(int score) {
    return '$score ਕੁੱਲ ਸਕੋਰ \'ਤੇ ਪ੍ਰਾਪਤ';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਲਗਾਉਣ ਲਈ ਕੋਈ ਅਵਤਾਰ ਜਾਂ ਸਿਰਲੇਖ ਨਹੀਂ ਹੈ.';

  @override
  String get achievementsAppearanceFailed =>
      'ਪ੍ਰੋਫਾਈਲ ਦੀ ਦਿੱਖ ਬਦਲੀ ਨਹੀਂ ਜਾ ਸਕੀ.';

  @override
  String get achievementsPowerUps => 'ਪਾਵਰ-ਅੱਪ';

  @override
  String get achievementsStats => 'ਅੰਕੜੇ';

  @override
  String get achievementsStatsSubtitle =>
      'ਤੁਹਾਡੇ ਰਿਕਾਰਡ ਅਤੇ ਸਰਵਰ ਦੀ ਕਾਰਗੁਜ਼ਾਰੀ';

  @override
  String get achievementsStatsWatched => 'ਦੇਖੇ ਹੋਏ';

  @override
  String get achievementsStatsBests => 'ਸਭ ਤੋਂ ਵਧੀਆ ਰਿਕਾਰਡ';

  @override
  String get achievementsStatsHabits => 'ਆਦਤਾਂ';

  @override
  String get achievementsStatsVariety => 'ਵੰਨ-ਸੁਵੰਨਤਾ';

  @override
  String get achievementsStatsServer => 'ਇਹ ਸਰਵਰ';

  @override
  String get achievementsStatsClock => 'ਤੁਸੀਂ ਕਦੋਂ ਦੇਖਦੇ ਹੋ';

  @override
  String get achievementsStatItems => 'ਦੇਖੀਆਂ ਗਈਆਂ ਆਈਟਮਾਂ';

  @override
  String get achievementsStatMovies => 'ਦੇਖੀਆਂ ਗਈਆਂ ਫਿਲਮਾਂ';

  @override
  String get achievementsStatSeries => 'ਪੂਰੀਆਂ ਹੋਈਆਂ ਸੀਰੀਜ਼';

  @override
  String get achievementsStatHours => 'ਦੇਖੇ ਗਏ ਘੰਟੇ';

  @override
  String get achievementsStatDays => 'ਦੇਖਣ ਦੇ ਦਿਨ';

  @override
  String get achievementsStatRewatches => 'ਮੁੜ ਦੇਖਿਆ';

  @override
  String get achievementsStatBestWatchStreak => 'ਦੇਖਣ ਦੀ ਸਭ ਤੋਂ ਵਧੀਆ ਸਟ੍ਰੀਕ';

  @override
  String get achievementsStatBestLoginStreak => 'ਸਭ ਤੋਂ ਵਧੀਆ ਲਾਗਇਨ ਸਟ੍ਰੀਕ';

  @override
  String get achievementsStatMostEpisodes => 'ਇੱਕ ਦਿਨ ਵਿੱਚ ਸਭ ਤੋਂ ਵੱਧ ਐਪੀਸੋਡ';

  @override
  String get achievementsStatMostMovies => 'ਇੱਕ ਦਿਨ ਵਿੱਚ ਸਭ ਤੋਂ ਵੱਧ ਫਿਲਮਾਂ';

  @override
  String get achievementsStatLongestItem => 'ਸਭ ਤੋਂ ਲੰਬੀ ਸਿੰਗਲ ਆਈਟਮ';

  @override
  String get achievementsStatBestCombo => 'ਸਭ ਤੋਂ ਵਧੀਆ ਕੰਬੋ';

  @override
  String get achievementsStatLateNight => 'ਦੇਰ ਰਾਤ ਦੇ ਸੈਸ਼ਨ';

  @override
  String get achievementsStatEarlyMorning => 'ਸਵੇਰੇ ਤੜਕੇ ਦੇ ਸੈਸ਼ਨ';

  @override
  String get achievementsStatWeekend => 'ਵੀਕਐਂਡ ਸੈਸ਼ਨ';

  @override
  String get achievementsStatDaysSignedIn => 'ਸਾਈਨ ਇਨ ਦੇ ਦਿਨ';

  @override
  String get achievementsStatLibraries => 'ਖੋਲ੍ਹੀਆਂ ਗਈਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ';

  @override
  String get achievementsStatGenres => 'ਦੇਖੀਆਂ ਗਈਆਂ ਸ਼ੈਲੀਆਂ';

  @override
  String get achievementsStatDecades => 'ਦੇਖੇ ਗਏ ਦਹਾਕੇ';

  @override
  String get achievementsStatCountries => 'ਦੇਖੇ ਗਏ ਦੇਸ਼';

  @override
  String get achievementsStatLanguages => 'ਦੇਖੀਆਂ ਗਈਆਂ ਭਾਸ਼ਾਵਾਂ';

  @override
  String get achievementsStatUsers => 'ਉਪਭੋਗਤਾ';

  @override
  String get achievementsStatBadgesUnlocked => 'ਅਨਲੌਕ ਕੀਤੇ ਬੈਜ';

  @override
  String get achievementsStatScoreEarned => 'ਕਮਾਇਆ ਸਕੋਰ';

  @override
  String get achievementsStatCommonBadge => 'ਸਭ ਤੋਂ ਆਮ ਬੈਜ';

  @override
  String get achievementsActivity => 'ਗਤੀਵਿਧੀ';

  @override
  String get achievementsActivitySubtitle =>
      'ਸਰਵਰ \'ਤੇ ਹਾਲ ਹੀ ਵਿੱਚ ਕੀ ਅਣਲਾਕ ਹੋਇਆ ਹੈ';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user ਨੇ $badge ਅਣਲਾਕ ਕੀਤਾ';
  }

  @override
  String get achievementsShop => 'ਸ਼ੌਪ';

  @override
  String get achievementsShopSubtitle => 'ਹੋਰ ਬੂਸਟਾਂ ਲਈ ਸਕੋਰ ਖਰਚ ਕਰੋ';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'ਫਿਲਹਾਲ ਵਿਕਰੀ ਲਈ ਕੁਝ ਨਹੀਂ ਹੈ.';

  @override
  String get achievementsBuyConfirm => 'ਇਹ ਖਰੀਦਣਾ ਹੈ?';

  @override
  String get achievementsBuyConfirmBody =>
      'ਇਹ ਸਿੱਧਾ ਤੁਹਾਡੇ ਸਕੋਰ ਬੈਂਕ ਵਿੱਚੋਂ ਕੱਟਿਆ ਜਾਵੇਗਾ.';

  @override
  String get achievementsBuyFailed => 'ਉਹ ਖਰੀਦਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ.';

  @override
  String get achievementsScoreBank => 'ਸਕੋਰ ਬੈਂਕ';

  @override
  String get achievementsBoost => 'XP ਬੂਸਟ';

  @override
  String get achievementsBoostBody =>
      'ਇੱਕ ਘੰਟੇ ਲਈ ਸਕੋਰ ਦੁੱਗਣਾ ਕਰਦਾ ਹੈ. ਇਸ ਨੂੰ ਦੁਬਾਰਾ ਵਰਤਣ ਨਾਲ ਘੰਟਾ ਮੁੜ ਸ਼ੁਰੂ ਹੋ ਜਾਂਦਾ ਹੈ.';

  @override
  String get achievementsDoubleCredit => 'ਡਬਲ ਕ੍ਰੈਡਿਟ';

  @override
  String get achievementsDoubleCreditBody =>
      'ਅਗਲੀ ਚੀਜ਼ ਜੋ ਤੁਸੀਂ ਪੂਰੀ ਕਰੋਗੇ, ਉਹ ਬੈਜਾਂ ਲਈ ਦੁੱਗਣੀ ਗਿਣੀ ਜਾਵੇਗੀ.';

  @override
  String get achievementsStreakFreeze => 'ਸਟ੍ਰੀਕ ਫ੍ਰੀਜ਼';

  @override
  String get achievementsStreakFreezeBody =>
      'ਇੱਕ ਛੁੱਟੇ ਹੋਏ ਦਿਨ ਦੀ ਭਰਪਾਈ ਕਰਦਾ ਹੈ. ਸਿਰਫ ਇੱਕ ਹੀ ਜਮ੍ਹਾ ਰੱਖਿਆ ਜਾ ਸਕਦਾ ਹੈ.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮੌਜੂਦ',
      one: '1 ਮੌਜੂਦ',
      zero: 'ਕੋਈ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'ਹੁਣ ਚੱਲ ਰਿਹਾ ਹੈ';

  @override
  String get achievementsUsePowerUp => 'ਇਹ ਪਾਵਰ-ਅੱਪ ਵਰਤਣਾ ਹੈ?';

  @override
  String get achievementsUsePowerUpBody => 'ਪੁਸ਼ਟੀ ਕਰਦੇ ਹੀ ਇਹ ਵਰਤਿਆ ਜਾਵੇਗਾ.';

  @override
  String get achievementsPowerUpFailed => 'ਉਹ ਪਾਵਰ-ਅੱਪ ਵਰਤਿਆ ਨਹੀਂ ਜਾ ਸਕਿਆ.';

  @override
  String get achievementsHours => 'ਘੰਟੇ';

  @override
  String get achievementsStreak => 'ਸਟ੍ਰੀਕ';

  @override
  String get achievementsPeriodWeek => 'ਹਫਤਾ';

  @override
  String get achievementsPeriodMonth => 'ਮਹੀਨਾ';

  @override
  String get achievementsPeriodYear => 'ਸਾਲ';

  @override
  String achievementsDaysWatched(int count) {
    return '$count ਦਿਨ ਦੇਖਿਆ';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count ਬੈਜ ਪ੍ਰਾਪਤ ਕੀਤੇ';
  }

  @override
  String get achievementsTopDirectors => 'ਚੋਟੀ ਦੇ ਨਿਰਦੇਸ਼ਕ';

  @override
  String get achievementsTopActors => 'ਚੋਟੀ ਦੇ ਅਦਾਕਾਰ';

  @override
  String get achievementsLoadFailed => 'ਤੁਹਾਡੀਆਂ ਪ੍ਰਾਪਤੀਆਂ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕੀਆਂ.';

  @override
  String get friends => 'ਦੋਸਤ';

  @override
  String get friendsSubtitle =>
      'ਦੇਖੋ ਕੌਣ ਆਨਲਾਈਨ ਹੈ ਅਤੇ ਇਸ ਸਰਵਰ ਦੇ ਲੋਕਾਂ ਨਾਲ ਗੱਲਬਾਤ ਕਰੋ';

  @override
  String get friendsShowButton => 'ਦੋਸਤ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get friendsShowButtonSubtitle =>
      'Achievement Badges ਪਲੱਗਇਨ ਤੋਂ ਦੋਸਤ ਅਤੇ ਚੈਟ';

  @override
  String get friendsMessages => 'ਸੁਨੇਹੇ';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਅਣਪੜ੍ਹੇ ਸੁਨੇਹੇ',
      one: '1 ਅਣਪੜ੍ਹਿਆ ਸੁਨੇਹਾ',
      zero: 'ਕੋਈ ਅਣਪੜ੍ਹਿਆ ਸੁਨੇਹਾ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'ਦੋਸਤੀ ਦੀਆਂ ਬੇਨਤੀਆਂ';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਤੁਹਾਡੀ ਉਡੀਕ ਵਿੱਚ',
      one: '1 ਤੁਹਾਡੀ ਉਡੀਕ ਵਿੱਚ',
      zero: 'ਕੋਈ ਉਡੀਕ ਵਿੱਚ ਨਹੀਂ',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'ਦੋਸਤ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get friendsAddSubtitle => 'ਇਸ ਸਰਵਰ \'ਤੇ ਲੋਕਾਂ ਨੂੰ ਲੱਭੋ';

  @override
  String get friendsPrivacy => 'ਗੋਪਨੀਯਤਾ';

  @override
  String get friendsPrivacySubtitle => 'ਤੁਹਾਡੇ ਦੋਸਤ ਕੀ ਦੇਖ ਸਕਦੇ ਹਨ';

  @override
  String get friendsOnline => 'ਆਨਲਾਈਨ';

  @override
  String get friendsOffline => 'ਆਫਲਾਈਨ';

  @override
  String get friendsNone =>
      'ਅਜੇ ਕੋਈ ਦੋਸਤ ਨਹੀਂ ਹੈ। ਉਨ੍ਹਾਂ ਨੂੰ ਇੱਥੇ ਦੇਖਣ ਲਈ ਇਸ ਸਰਵਰ ਤੋਂ ਲੋਕ ਸ਼ਾਮਲ ਕਰੋ।';

  @override
  String friendsWatching(String title) {
    return '$title ਦੇਖ ਰਹੇ ਹਨ';
  }

  @override
  String friendsLastWatched(String title) {
    return 'ਆਖਰੀ ਵਾਰ ਦੇਖਿਆ: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'ਆਖਰੀ ਵਾਰ $time ਦੇਖਿਆ ਗਿਆ';
  }

  @override
  String get friendsLoadFailed =>
      'ਇਹ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ. ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਜਾਂਚੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get friendsActionFailed =>
      'ਇਹ ਕੰਮ ਨਹੀਂ ਹੋਇਆ. ਥੋੜ੍ਹੀ ਦੇਰ ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get friendsIncoming => 'ਤੁਹਾਡੀ ਉਡੀਕ ਵਿੱਚ';

  @override
  String get friendsOutgoing => 'ਤੁਹਾਡੇ ਵੱਲੋਂ ਭੇਜੀਆਂ ਗਈਆਂ';

  @override
  String get friendsNoRequests => 'ਕੋਈ ਦੋਸਤੀ ਬੇਨਤੀ ਨਹੀਂ ਹੈ।';

  @override
  String get friendsAccept => 'ਸਵੀਕਾਰ ਕਰੋ';

  @override
  String get friendsDecline => 'ਅਸਵੀਕਾਰ ਕਰੋ';

  @override
  String get friendsCancelRequest => 'ਬੇਨਤੀ ਰੱਦ ਕਰੋ';

  @override
  String friendsRequestFrom(String name) {
    return '$name ਦੋਸਤ ਬਣਨਾ ਚਾਹੁੰਦੇ ਹਨ';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'ਕੀ $name ਨੂੰ ਭੇਜੀ ਬੇਨਤੀ ਵਾਪਸ ਲੈਣੀ ਹੈ?';
  }

  @override
  String get friendsSearchHint => 'ਲੋਕ ਖੋਜੋ';

  @override
  String get friendsNoMatches => 'ਇਸ ਨਾਮ ਨਾਲ ਕੋਈ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ।';

  @override
  String friendsRequestSent(String name) {
    return '$name ਨੂੰ ਬੇਨਤੀ ਭੇਜੀ ਗਈ';
  }

  @override
  String get friendsSendRequest => 'ਦੋਸਤ ਵਜੋਂ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get friendsSendMessage => 'ਸੁਨੇਹਾ ਭੇਜੋ';

  @override
  String friendsOpenItem(String title) {
    return '$title ਖੋਲ੍ਹੋ';
  }

  @override
  String get friendsRemove => 'ਦੋਸਤ ਹਟਾਓ';

  @override
  String friendsRemoveBody(String name) {
    return 'ਕੀ $name ਨੂੰ ਆਪਣੇ ਦੋਸਤਾਂ ਵਿੱਚੋਂ ਹਟਾਉਣਾ ਹੈ? ਤੁਸੀਂ ਉਨ੍ਹਾਂ ਨੂੰ ਬਾਅਦ ਵਿੱਚ ਫਿਰ ਸ਼ਾਮਲ ਕਰ ਸਕਦੇ ਹੋ.';
  }

  @override
  String get friendsBlock => 'ਬਲਾਕ ਕਰੋ';

  @override
  String get friendsUnblock => 'ਅਨਬਲੌਕ ਕਰੋ';

  @override
  String friendsBlockBody(String name) {
    return '$name ਨੂੰ ਬਲਾਕ ਕਰੀਏ? ਤੁਸੀਂ ਦੋਵੇਂ ਇੱਕ-ਦੂਜੇ ਨੂੰ ਸਿੱਧਾ ਸੁਨੇਹਾ ਨਹੀਂ ਭੇਜ ਸਕੋਗੇ. ਤੁਹਾਡੀਆਂ ਸਾਂਝੀਆਂ ਗਰੁੱਪ ਚੈਟਾਂ ਖੁੱਲ੍ਹੀਆਂ ਰਹਿਣਗੀਆਂ.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'ਕੀ $name ਨੂੰ ਅਨਬਲੌਕ ਕਰਨਾ ਹੈ?';
  }

  @override
  String get friendsBlocked => 'ਬਲਾਕ ਕੀਤੇ ਯੂਜ਼ਰ';

  @override
  String friendsProfileHidden(String name) {
    return '$name ਨੇ ਆਪਣੀ ਪ੍ਰੋਫਾਈਲ ਨਿੱਜੀ ਰੱਖੀ ਹੈ.';
  }

  @override
  String get friendsAppearOffline => 'ਆਫਲਾਈਨ ਦਿਖਾਈ ਦਿਓ';

  @override
  String get friendsAppearOfflineSubtitle =>
      'ਦੋਸਤਾਂ ਨੂੰ ਤੁਸੀਂ ਹਮੇਸ਼ਾ ਆਫਲਾਈਨ ਦਿਖਾਈ ਦਿੰਦੇ ਹੋ';

  @override
  String get friendsHideNowPlaying => 'ਮੈਂ ਕੀ ਦੇਖ ਰਿਹਾ ਹਾਂ, ਲੁਕਾਓ';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'ਦੋਸਤਾਂ ਨੂੰ ਤੁਸੀਂ ਆਨਲਾਈਨ ਦਿਖਾਈ ਦਿੰਦੇ ਹੋ, ਪਰ ਇਹ ਨਹੀਂ ਕਿ ਕੀ ਚੱਲ ਰਿਹਾ ਹੈ';

  @override
  String get friendsHideLastWatched => 'ਮੇਰਾ ਆਖਰੀ ਵਾਰ ਦੇਖਿਆ ਲੁਕਾਓ';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'ਤੁਹਾਡੇ ਆਫਲਾਈਨ ਹੋਣ \'ਤੇ ਦੋਸਤ ਇਹ ਨਹੀਂ ਦੇਖ ਸਕਣਗੇ ਕਿ ਤੁਸੀਂ ਆਖਰੀ ਵਾਰ ਕੀ ਦੇਖਿਆ ਸੀ';

  @override
  String get friendsMessageNotifications => 'ਸੁਨੇਹਾ ਨੋਟੀਫਿਕੇਸ਼ਨ';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'ਜਦੋਂ ਕੋਈ ਦੋਸਤ ਤੁਹਾਨੂੰ ਸੁਨੇਹਾ ਭੇਜੇ ਤਾਂ ਬੈਨਰ ਦਿਖਾਓ';

  @override
  String get friendsMuteDuringPlayback => 'ਪਲੇਬੈਕ ਦੌਰਾਨ ਮਿਊਟ ਕਰੋ';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'ਵੀਡੀਓ ਜਾਂ ਗੇਮ ਚੱਲਦੇ ਸਮੇਂ ਕੋਈ ਸੁਨੇਹਾ ਬੈਨਰ ਨਹੀਂ';

  @override
  String get friendsSaveFailed =>
      'ਤੁਹਾਡੀਆਂ ਸੈਟਿੰਗਾਂ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਕੀਤੀਆਂ ਜਾ ਸਕੀਆਂ.';

  @override
  String get chatNew => 'ਨਵਾਂ ਸੁਨੇਹਾ';

  @override
  String get chatNewSubtitle => 'ਕਿਸੇ ਦੋਸਤ ਨਾਲ ਚੈਟ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get chatNewGroup => 'ਨਵਾਂ ਗਰੁੱਪ';

  @override
  String get chatNewGroupSubtitle => 'ਇੱਕੋ ਸਮੇਂ ਕਈ ਦੋਸਤਾਂ ਨਾਲ ਚੈਟ ਕਰੋ';

  @override
  String get chatNone => 'ਅਜੇ ਕੋਈ ਸੁਨੇਹਾ ਨਹੀਂ ਹੈ।';

  @override
  String get chatYou => 'ਤੁਸੀਂ';

  @override
  String chatYouSaid(String text) {
    return 'ਤੁਸੀਂ: $text';
  }

  @override
  String get chatPhoto => 'ਫੋਟੋ';

  @override
  String get chatEmoji => 'ਇਮੋਜੀ';

  @override
  String get chatEmojiSearch => 'ਇਮੋਜੀ ਖੋਜੋ';

  @override
  String get chatNoRecentEmoji => 'ਕੋਈ ਹਾਲੀਆ ਇਮੋਜੀ ਨਹੀਂ';

  @override
  String get chatViewPhoto => 'ਫੋਟੋ ਦੇਖੋ';

  @override
  String get chatHint => 'ਸੁਨੇਹਾ ਲਿਖੋ';

  @override
  String get chatAttach => 'ਫੋਟੋ ਭੇਜੋ';

  @override
  String get chatEdited => 'ਸੋਧਿਆ ਗਿਆ';

  @override
  String get chatSeen => 'ਦੇਖਿਆ';

  @override
  String get chatSent => 'ਭੇਜਿਆ';

  @override
  String get chatEditing => 'ਸੁਨੇਹਾ ਸੋਧਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get chatMessageOptions => 'ਸੁਨੇਹਾ ਵਿਕਲਪ';

  @override
  String get chatDeleteBody => 'ਕੀ ਇਹ ਸੁਨੇਹਾ ਸਭ ਲਈ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String get chatClear => 'ਗੱਲਬਾਤ ਸਾਫ ਕਰੋ';

  @override
  String get chatClearBody =>
      'ਕੀ ਇਸ ਚੈਟ ਵਿੱਚ ਸ਼ਾਮਲ ਹਰ ਕਿਸੇ ਲਈ ਸਾਰੇ ਸੁਨੇਹੇ ਮਿਟਾਉਣੇ ਹਨ?';

  @override
  String get chatGroupInfo => 'ਗਰੁੱਪ ਜਾਣਕਾਰੀ';

  @override
  String get chatGroupName => 'ਸਮੂਹ ਦਾ ਨਾਮ';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮੈਂਬਰ',
      one: '1 ਮੈਂਬਰ',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'ਮਾਲਕ';

  @override
  String get chatAdmin => 'ਐਡਮਿਨ';

  @override
  String get chatMakeAdmin => 'ਐਡਮਿਨ ਬਣਾਓ';

  @override
  String get chatRemoveAdmin => 'ਐਡਮਿਨ ਹਟਾਓ';

  @override
  String get chatRemoveMember => 'ਗਰੁੱਪ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get chatAddMember => 'ਲੋਕ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get chatNobodyToAdd => 'ਸ਼ਾਮਲ ਕਰਨ ਲਈ ਕੋਈ ਬਾਕੀ ਨਹੀਂ ਹੈ।';

  @override
  String get chatLeave => 'ਗਰੁੱਪ ਛੱਡੋ';

  @override
  String get chatLeaveBody =>
      'ਇਸ ਗਰੁੱਪ ਤੋਂ ਬਾਹਰ ਨਿਕਲਣਾ ਹੈ? ਦੁਬਾਰਾ ਸ਼ਾਮਲ ਹੋਣ ਲਈ ਕਿਸੇ ਨੂੰ ਤੁਹਾਨੂੰ ਵਾਪਸ ਜੋੜਨਾ ਪਵੇਗਾ।';

  @override
  String get chatCreate => 'ਗਰੁੱਪ ਬਣਾਓ';

  @override
  String get chatPickMembers => 'ਘੱਟੋ-ਘੱਟ ਦੋ ਦੋਸਤ ਚੁਣੋ';

  @override
  String chatNewMessageFrom(String name) {
    return '$name ਵੱਲੋਂ ਨਵਾਂ ਸੁਨੇਹਾ';
  }

  @override
  String get chatImageTooLarge => 'ਉਹ ਤਸਵੀਰ 8 MB ਤੋਂ ਵੱਡੀ ਹੈ.';

  @override
  String get chatImageUnsupported =>
      'ਸਿਰਫ PNG, JPEG, GIF ਅਤੇ WebP ਤਸਵੀਰਾਂ ਹੀ ਭੇਜੀਆਂ ਜਾ ਸਕਦੀਆਂ ਹਨ.';

  @override
  String get embeddedBrowserNotAvailable =>
      'ਇਸ ਪਲੇਟਫਾਰਮ \'ਤੇ ਏਮਬੈੱਡਡ ਬ੍ਰਾਊਜ਼ਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get adminRestartServerConfirmation =>
      'ਕੀ ਤੁਸੀਂ ਪੱਕਾ ਸਰਵਰ ਮੁੜ-ਚਾਲੂ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get adminShutdownServerConfirmation =>
      'ਕੀ ਤੁਸੀਂ ਪੱਕਾ ਸਰਵਰ ਬੰਦ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ? ਤੁਹਾਨੂੰ ਇਸ ਨੂੰ ਹੱਥੀਂ ਮੁੜ-ਚਾਲੂ ਕਰਨਾ ਪਵੇਗਾ।';

  @override
  String get internal => 'ਅੰਦਰੂਨੀ';

  @override
  String get idle => 'ਵਿਹਲਾ';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'ਕੋਈ ਯੂਜ਼ਰ ਨਹੀਂ ਮਿਲੇ';

  @override
  String get adminNoUsersMatchSearch =>
      'ਤੁਹਾਡੀ ਖੋਜ ਨਾਲ ਕੋਈ ਯੂਜ਼ਰ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ';

  @override
  String get adminNoDevicesFound => 'ਕੋਈ ਡਿਵਾਈਸ ਨਹੀਂ ਮਿਲੇ';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'ਮੌਜੂਦਾ ਫਿਲਟਰਾਂ ਨਾਲ ਕੋਈ ਡਿਵਾਈਸ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ';

  @override
  String get remoteAccess => 'ਰਿਮੋਟ ਪਹੁੰਚ';

  @override
  String get localOnly => 'ਸਿਰਫ ਲੋਕਲ';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'ਮੀਡੀਆ ਵਿਸ਼ਲੇਸ਼ਣ ਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'ਸਾਰੀਆਂ ਮੀਡੀਆ ਲਾਇਬ੍ਰੇਰੀਆਂ ਵਿੱਚ ਸੰਯੁਕਤ ਵਿਸ਼ਲੇਸ਼ਣ।';

  @override
  String get analyticsTopArtists => 'ਚੋਟੀ ਦੇ ਕਲਾਕਾਰ';

  @override
  String get analyticsTopAuthors => 'ਚੋਟੀ ਦੇ ਲੇਖਕ';

  @override
  String get analyticsTopContributors => 'ਚੋਟੀ ਦੇ ਯੋਗਦਾਨੀ';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਲਾਇਬ੍ਰੇਰੀਆਂ',
      one: '1 ਲਾਇਬ੍ਰੇਰੀ',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'ਇਸ ਚੋਣ ਲਈ ਅਜੇ ਕੋਈ ਸੂਚੀਬੱਧ ਮੀਡੀਆ ਕੁੱਲ ਉਪਲਬਧ ਨਹੀਂ ਹਨ।';

  @override
  String get analyticsLibraryDetails => 'ਲਾਇਬ੍ਰੇਰੀ ਵੇਰਵੇ';

  @override
  String get analyticsLibraryBreakdown => 'ਲਾਇਬ੍ਰੇਰੀ ਵੇਰਵਾ';

  @override
  String get analyticsNoLibrariesAvailable => 'ਕੋਈ ਲਾਇਬ੍ਰੇਰੀਆਂ ਉਪਲਬਧ ਨਹੀਂ ਹਨ।';

  @override
  String get analyticsLibraryShare => 'ਲਾਈਬ੍ਰੇਰੀ ਅਨੁਸਾਰ ਆਈਟਮਾਂ ਦਾ ਹਿੱਸਾ';

  @override
  String get analyticsTopRating => 'ਸਭ ਤੋਂ ਆਮ ਰੇਟਿੰਗ';

  @override
  String get analyticsTypicalRuntime => 'ਆਮ ਮਿਆਦ';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% ਆਈਟਮਾਂ';
  }

  @override
  String get adminServerAdministrationTitle => 'ਸਰਵਰ ਪ੍ਰਸ਼ਾਸਨ';

  @override
  String get adminServerPathData => 'ਡੇਟਾ';

  @override
  String get adminServerPathImageCache => 'ਚਿੱਤਰ ਕੈਸ਼';

  @override
  String get adminServerPathCache => 'ਕੈਸ਼';

  @override
  String get adminServerPathLogs => 'ਲੌਗ';

  @override
  String get adminServerPathMetadata => 'ਮੈਟਾਡਾਟਾ';

  @override
  String get adminServerPathTranscode => 'ਟ੍ਰਾਂਸਕੋਡ';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'ਇਸ ਸਰਵਰ ਦੁਆਰਾ ਕੋਈ ਸਰਵਰ ਪਾਥ ਵਾਪਸ ਨਹੀਂ ਕੀਤੇ ਗਏ।';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ਵਰਤਿਆ';
  }

  @override
  String get userActivity => 'ਯੂਜ਼ਰ ਗਤੀਵਿਧੀ';

  @override
  String get systemEvents => 'ਸਿਸਟਮ ਘਟਨਾਵਾਂ';

  @override
  String get needsAttention => 'ਧਿਆਨ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get homeVideos => 'ਹੋਮ ਵੀਡੀਓ';

  @override
  String get mixedContent => 'ਮਿਸ਼੍ਰਿਤ ਸਮੱਗਰੀ';

  @override
  String get homeVideosAndPhotos => 'ਹੋਮ ਵੀਡੀਓ ਅਤੇ ਫੋਟੋ';

  @override
  String get mixedMoviesAndShows => 'ਮਿਸ਼੍ਰਿਤ ਫਿਲਮਾਂ ਅਤੇ ਸ਼ੋਅ';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'ਕੋਈ ਰਿਕਾਰਡਿੰਗ ਨਹੀਂ ਮਿਲੀ';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension ਆਰਕਾਈਵ ਦੇ ਅੰਦਰ ਕੋਈ ਚਿੱਤਰ ਪੰਨੇ ਨਹੀਂ ਮਿਲੇ।';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'ਏਮਬੈੱਡਡ ਰੈਂਡਰਰ ਅਸਫਲ ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB ਰੈਂਡਰਰ ਅਸਫਲ ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'ਰੀਡਰ ਲਈ ਲੋਕਲ ਫਾਈਲ ਗਾਇਬ: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri ਤੋਂ ਕਿਤਾਬ ਡੇਟਾ ਖੋਲ੍ਹਦੇ ਸਮੇਂ HTTP $status';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'ਕੋਈ ਪੜ੍ਹਨਯੋਗ ਕਿਤਾਬ ਐਂਡਪੁਆਇੰਟ ਉਪਲਬਧ ਨਹੀਂ';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'ਅਸਮਰਥਿਤ ਕਾਮਿਕ ਆਰਕਾਈਵ ਫਾਰਮੈਟ: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'ਇਸ ਪਲੇਟਫਾਰਮ \'ਤੇ CBR ਕੱਢਣ ਵਾਲਾ ਪਲੱਗਇਨ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get failedToExtractCbrArchive => '.cbr ਆਰਕਾਈਵ ਕੱਢਣ ਵਿੱਚ ਅਸਫਲ।';

  @override
  String get cb7ExtractionUnavailable =>
      'ਇਸ ਪਲੇਟਫਾਰਮ \'ਤੇ CB7 ਕੱਢਣਾ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'ਇਸ ਪਲੇਟਫਾਰਮ \'ਤੇ CB7 ਕੱਢਣ ਵਾਲਾ ਪਲੱਗਇਨ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String get autoHdrSwitching => 'ਆਟੋ HDR ਸਵਿਚਿੰਗ';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR ਵੀਡੀਓ ਪਲੇਬੈਕ ਲਈ ਆਪਣੇ-ਆਪ HDR ਸਮਰੱਥ ਕਰੋ ਅਤੇ ਬਾਹਰ ਨਿਕਲਣ \'ਤੇ ਡਿਸਪਲੇ ਮੋਡ ਬਹਾਲ ਕਰੋ।';

  @override
  String get whenFullscreen => 'ਜਦੋਂ ਪੂਰੀ ਸਕ੍ਰੀਨ ਹੋਵੇ';

  @override
  String get changeArtwork => 'ਆਰਟਵਰਕ ਬਦਲੋ';

  @override
  String get missing => 'ਗਾਇਬ';

  @override
  String get clearAllArtworkButton => 'ਸਾਰਾ ਆਰਟਵਰਕ ਸਾਫ਼ ਕਰਨਾ ਹੈ?';

  @override
  String get clearAllArtworkWarning =>
      'ਕੀ ਤੁਸੀਂ ਪੱਕਾ ਸਾਰਾ ਡਾਊਨਲੋਡ ਕੀਤਾ ਆਰਟਵਰਕ ਸਾਫ਼ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get confirmClear => 'ਸਾਫ਼ ਕਰਨ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String confirmClearMessage(String itemType) {
    return 'ਕੀ ਤੁਸੀਂ ਪੱਕਾ ਇਹ $itemType ਸਾਫ਼ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';
  }

  @override
  String get uploadButton => 'ਅੱਪਲੋਡ ਕਰਨਾ ਹੈ?';

  @override
  String get resolutionLabel => 'ਰੈਜ਼ੋਲਿਊਸ਼ਨ: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'ਸਿਰਫ ਇੰਟਰਫੇਸ ਭਾਸ਼ਾ ਵਿੱਚ ਆਰਟਵਰਕ ਦਿਖਾਓ';

  @override
  String get confirmClearAll => 'ਸਭ ਸਾਫ਼ ਕਰਨ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get imageUploadSuccess => 'ਚਿੱਤਰ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਲੋਡ ਕੀਤਾ!';

  @override
  String imageUploadFailed(String error) {
    return 'ਚਿੱਤਰ ਅੱਪਲੋਡ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'ਚਿੱਤਰ ਸੈੱਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'ਚਿੱਤਰ ਮਿਟਾਉਣ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'ਸਾਰਾ ਆਰਟਵਰਕ ਸਾਫ਼ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $error';
  }

  @override
  String get yes => 'ਹਾਂ';

  @override
  String get posterCategory => 'ਪੋਸਟਰ';

  @override
  String get backdropsCategory => 'ਪਿਛੋਕੜ';

  @override
  String get bannerCategory => 'ਬੈਨਰ';

  @override
  String get logoCategory => 'ਲੋਗੋ';

  @override
  String get thumbnailCategory => 'ਥੰਬਨੇਲ';

  @override
  String get artCategory => 'ਕਲਾ';

  @override
  String get discArtCategory => 'ਡਿਸਕ ਕਲਾ';

  @override
  String get screenshotCategory => 'ਸਕ੍ਰੀਨਸ਼ਾਟ';

  @override
  String get boxCoverCategory => 'ਬਾਕਸ ਕਵਰ';

  @override
  String get boxRearCoverCategory => 'ਬਾਕਸ ਪਿਛਲਾ ਕਵਰ';

  @override
  String get menuArtCategory => 'ਮੀਨੂ ਕਲਾ';

  @override
  String get confirmItemPoster => 'ਪੋਸਟਰ';

  @override
  String get confirmItemBackdrop => 'ਪਿਛੋਕੜ';

  @override
  String get confirmItemBanner => 'ਬੈਨਰ';

  @override
  String get confirmItemLogo => 'ਲੋਗੋ';

  @override
  String get confirmItemThumbnail => 'ਥੰਬਨੇਲ';

  @override
  String get confirmItemArt => 'ਕਲਾ';

  @override
  String get confirmItemDiscArt => 'ਡਿਸਕ ਕਲਾ';

  @override
  String get confirmItemScreenshot => 'ਸਕ੍ਰੀਨਸ਼ਾਟ';

  @override
  String get confirmItemBoxCover => 'ਬਾਕਸ ਕਵਰ';

  @override
  String get confirmItemBoxRearCover => 'ਬਾਕਸ ਪਿਛਲਾ ਕਵਰ';

  @override
  String get confirmItemMenuArt => 'ਮੀਨੂ ਕਲਾ';

  @override
  String get resolutionAll => 'ਸਾਰੇ';

  @override
  String get resolutionHigh => 'ਉੱਚ (1080p+)';

  @override
  String get resolutionMedium => 'ਦਰਮਿਆਨਾ (720p)';

  @override
  String get resolutionLow => 'ਘੱਟ (<720p)';

  @override
  String get sources => 'ਸਰੋਤ';

  @override
  String get audiobookChapters => 'ਅਧਿਆਏ';

  @override
  String get audiobookBookmarks => 'ਬੁੱਕਮਾਰਕ';

  @override
  String get audiobookNotes => 'ਨੋਟਸ';

  @override
  String get audiobookQueue => 'ਕਤਾਰ';

  @override
  String get audiobookTimeline => 'ਟਾਈਮਲਾਈਨ';

  @override
  String get audiobookTimelineEmpty => 'ਟਾਈਮਲਾਈਨ ਖਾਲੀ ਹੈ';

  @override
  String get audiobookFocusedTimeline => 'ਕੇਂਦਰਿਤ ਟਾਈਮਲਾਈਨ';

  @override
  String get audiobookFullTimeline => 'ਪੂਰੀ ਟਾਈਮਲਾਈਨ';

  @override
  String get audiobookExportBookmarks => 'ਬੁੱਕਮਾਰਕ ਨਿਰਯਾਤ ਕਰੋ';

  @override
  String get audiobookExportNotes => 'ਨੋਟਸ ਨਿਰਯਾਤ ਕਰੋ';

  @override
  String get audiobookExportAll => 'ਸਭ ਨਿਰਯਾਤ ਕਰੋ';

  @override
  String audiobookExportSuccess(String path) {
    return '$path ਵਿੱਚ ਨਿਰਯਾਤ ਕੀਤਾ';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'ਨਿਰਯਾਤ ਅਸਫਲ: $error';
  }

  @override
  String get audiobookLyrics => 'ਬੋਲ';

  @override
  String get audiobookAddBookmark => 'ਬੁੱਕਮਾਰਕ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get audiobookAddNote => 'ਨੋਟ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get audiobookEditNote => 'ਨੋਟ ਸੰਪਾਦਿਤ ਕਰੋ';

  @override
  String get audiobookNoteHint => 'ਇਸ ਪਲ ਲਈ ਇੱਕ ਨੋਟ ਲਿਖੋ';

  @override
  String get audiobookSleepTimer => 'ਸਲੀਪ ਟਾਈਮਰ';

  @override
  String get audiobookSleepOff => 'ਬੰਦ';

  @override
  String get audiobookSleepEndOfChapter => 'ਅਧਿਆਏ ਦੇ ਅੰਤ';

  @override
  String get audiobookSleepCustom => 'ਕਸਟਮ';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining ਬਾਕੀ';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮਿੰਟ',
      one: '1 ਮਿੰਟ',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'ਪਲੇਬੈਕ ਗਤੀ';

  @override
  String get audiobookRemainingTime => 'ਬਾਕੀ';

  @override
  String get audiobookElapsedTime => 'ਬੀਤਿਆ';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$secondsਸ ਪਿੱਛੇ';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$secondsਸ ਅੱਗੇ';
  }

  @override
  String get audiobookPreviousChapter => 'ਪਿਛਲਾ ਅਧਿਆਏ';

  @override
  String get audiobookNextChapter => 'ਅਗਲਾ ਅਧਿਆਏ';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$total ਵਿੱਚੋਂ ਅਧਿਆਏ $current';
  }

  @override
  String get audiobookNoChapters => 'ਕੋਈ ਅਧਿਆਏ ਨਹੀਂ';

  @override
  String get audiobookNoBookmarks => 'ਅਜੇ ਕੋਈ ਬੁੱਕਮਾਰਕ ਨਹੀਂ';

  @override
  String get audiobookNoNotes => 'ਅਜੇ ਕੋਈ ਨੋਟਸ ਨਹੀਂ';

  @override
  String audiobookBookmarkAdded(String position) {
    return '$position \'ਤੇ ਬੁੱਕਮਾਰਕ ਸ਼ਾਮਲ ਕੀਤਾ';
  }

  @override
  String get audiobookSpeedReset => '1.0x \'ਤੇ ਰੀਸੈਟ ਕਰੋ';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'ਸੇਵ ਕਰੋ';

  @override
  String get audiobookCancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get audiobookDelete => 'ਮਿਟਾਓ';

  @override
  String get subtitlePreferencesDescription =>
      'ਉਪਸਿਰਲੇਖ ਮੋਡ, ਡਿਫਾਲਟ ਭਾਸ਼ਾਵਾਂ, ਦਿੱਖ ਅਤੇ ਰੈਂਡਰਿੰਗ ਵਿਕਲਪ ਬਦਲੋ।';

  @override
  String get subtitleRendering => 'ਉਪਸਿਰਲੇਖ ਰੈਂਡਰਿੰਗ';

  @override
  String get displayOptions => 'ਡਿਸਪਲੇ ਵਿਕਲਪ';

  @override
  String get releaseDateAscending => 'ਰਿਲੀਜ਼ ਮਿਤੀ (ਵਧਦੇ ਕ੍ਰਮ)';

  @override
  String get releaseDateDescending => 'ਰਿਲੀਜ਼ ਮਿਤੀ (ਘਟਦੇ ਕ੍ਰਮ)';

  @override
  String get groupContributions => 'ਯੋਗਦਾਨ ਸਮੂਹ ਕਰੋ';

  @override
  String get groupMultipleRoles => 'ਕਈ ਭੂਮਿਕਾਵਾਂ ਸਮੂਹ ਕਰੋ';

  @override
  String get libraryWriteAccessWarningTitle => 'ਲਾਇਬ੍ਰੇਰੀ ਲਿਖਣ ਪਹੁੰਚ ਚੇਤਾਵਨੀ';

  @override
  String get libraryWriteAccessHowToFix => 'ਇਸ ਨੂੰ ਕਿਵੇਂ ਠੀਕ ਕਰਨਾ ਹੈ:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. ਸਰਵਰ \'ਤੇ ਆਪਣੇ ਮੀਡੀਆ ਲਾਇਬ੍ਰੇਰੀ ਫੋਲਡਰਾਂ ਲਈ Jellyfin ਸੇਵਾ ਯੂਜ਼ਰ (ਜਿਵੇਂ, jellyfin ਜਾਂ Docker PUID/PGID) ਨੂੰ ਲਿਖਣ ਦੀਆਂ ਅਨੁਮਤੀਆਂ ਦਿਓ।\n\n2. ਜਾਂ, ਆਪਣੇ Jellyfin ਡੈਸ਼ਬੋਰਡ -> ਲਾਇਬ੍ਰੇਰੀਆਂ \'ਤੇ ਜਾਓ, ਇਸ ਲਾਇਬ੍ਰੇਰੀ ਨੂੰ ਸੰਪਾਦਿਤ ਕਰੋ, ਅਤੇ ਆਰਟਵਰਕ ਨੂੰ Jellyfin ਦੇ ਅੰਦਰੂਨੀ ਡਾਟਾਬੇਸ ਵਿੱਚ ਸਟੋਰ ਕਰਨ ਲਈ \'Save artwork into media folders\' ਨੂੰ ਅਯੋਗ ਕਰੋ।';

  @override
  String get dismiss => 'ਖਾਰਜ ਕਰੋ';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'ਤੁਹਾਡੀ \"$libraryName\" ਲਾਇਬ੍ਰੇਰੀ ਆਰਟਵਰਕ ਨੂੰ ਸਿੱਧਾ ਮੀਡੀਆ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸੇਵ ਕਰਨ ਲਈ ਸੰਰਚਿਤ ਹੈ (\'Save artwork into media folders\' ਸਮਰੱਥ ਹੈ)। ਹਾਲਾਂਕਿ, Jellyfin ਨੇ ਲਿਖਣ ਪਹੁੰਚ ਦੀ ਜਾਂਚ ਕੀਤੀ ਹੈ ਅਤੇ ਇਸ ਡਾਇਰੈਕਟਰੀ ਵਿੱਚ ਫਾਈਲਾਂ ਲਿਖਣ ਦੀ ਅਨੁਮਤੀ ਨਹੀਂ ਹੈ:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'ਇੰਝ ਲੱਗਦਾ ਹੈ ਕਿ Jellyfin ਆਰਟਵਰਕ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ ਰਿਹਾ। ਤੁਹਾਡੀ ਲਾਇਬ੍ਰੇਰੀ ਆਰਟਵਰਕ ਨੂੰ ਸਿੱਧਾ ਮੀਡੀਆ ਫੋਲਡਰਾਂ ਵਿੱਚ ਸੇਵ ਕਰਨ ਲਈ ਸੰਰਚਿਤ ਹੈ (\'Save artwork into media folders\' ਸਮਰੱਥ ਹੈ)। ਇਹ ਗਲਤੀ ਆਮ ਤੌਰ \'ਤੇ ਉਦੋਂ ਹੁੰਦੀ ਹੈ ਜਦੋਂ Jellyfin ਸਰਵਰ ਪ੍ਰਕਿਰਿਆ ਕੋਲ ਤੁਹਾਡੀਆਂ ਮੀਡੀਆ ਡਾਇਰੈਕਟਰੀਆਂ ਵਿੱਚ ਫਾਈਲਾਂ ਲਿਖਣ ਦੀ ਅਨੁਮਤੀ ਨਹੀਂ ਹੁੰਦੀ।';

  @override
  String get replay => 'ਦੁਬਾਰਾ ਚਲਾਓ';

  @override
  String get fileInformation => 'ਫਾਈਲ ਜਾਣਕਾਰੀ';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'ਆਕਾਰ: $size  •  ਫਾਰਮੈਟ: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'ਸਾਰੇ ($count) ਆਡੀਓ ਟਰੈਕ ਦਿਖਾਓ';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'ਸਾਰੇ ($count) ਉਪਸਿਰਲੇਖ ਟਰੈਕ ਦਿਖਾਓ';
  }

  @override
  String get checkingDirectPlay => 'ਡਾਇਰੈਕਟ ਪਲੇ ਸਮਰੱਥਾ ਜਾਂਚ ਰਹੇ ਹਾਂ...';

  @override
  String get directPlayCapabilityLabel => 'ਡਾਇਰੈਕਟ ਪਲੇ ਸਮਰੱਥਾ: ';

  @override
  String get forced => 'ਲਾਜ਼ਮੀ';

  @override
  String get transcodeContainerNotSupported =>
      'ਕੰਟੇਨਰ ਫਾਰਮੈਟ ਪਲੇਅਰ ਦੁਆਰਾ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeVideoCodecNotSupported => 'ਵੀਡੀਓ ਕੋਡੇਕ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeAudioCodecNotSupported => 'ਆਡੀਓ ਕੋਡੇਕ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'ਉਪਸਿਰਲੇਖ ਫਾਰਮੈਟ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ (ਬਰਨਿੰਗ ਦੀ ਲੋੜ ਹੈ)।';

  @override
  String get transcodeAudioProfileNotSupported =>
      'ਆਡੀਓ ਪ੍ਰੋਫਾਈਲ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeVideoProfileNotSupported =>
      'ਵੀਡੀਓ ਪ੍ਰੋਫਾਈਲ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeVideoLevelNotSupported => 'ਵੀਡੀਓ ਪੱਧਰ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'ਇਸ ਡਿਵਾਈਸ ਦੁਆਰਾ ਵੀਡੀਓ ਰੈਜ਼ੋਲਿਊਸ਼ਨ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'ਵੀਡੀਓ ਬਿੱਟ ਡੂੰਘਾਈ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'ਵੀਡੀਓ ਫ੍ਰੇਮਰੇਟ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'ਫਾਈਲ ਬਿੱਟਰੇਟ ਪਲੇਅਰ ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਤੋਂ ਵੱਧ ਹੈ।';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'ਵੀਡੀਓ ਬਿੱਟਰੇਟ ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਤੋਂ ਵੱਧ ਹੈ।';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'ਆਡੀਓ ਬਿੱਟਰੇਟ ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਤੋਂ ਵੱਧ ਹੈ।';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'ਆਡੀਓ ਚੈਨਲਾਂ ਦੀ ਗਿਣਤੀ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'ਆਡੀਓ ਕੋਡੈਕ ($codec) ਸਿੱਧੇ ਤੌਰ \'ਤੇ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'ਸੁਝਾਅ: ਜੇ ਤੁਹਾਡਾ ਆਡੀਓ ਰਿਸੀਵਰ ਜਾਂ ਸਾਊਂਡਬਾਰ $codec ਨੂੰ ਸਪੋਰਟ ਕਰਦਾ ਹੈ, ਤਾਂ ਆਡੀਓ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'ਆਡੀਓ ਪਾਸਥਰੂ\' ਚਾਲੂ ਕਰੋ.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'ਆਡੀਓ ਚੈਨਲਾਂ ਦੀ ਗਿਣਤੀ (${channels}ch) ਪਲੇਅਰ ਦੀ ਸੀਮਾ ਤੋਂ ਵੱਧ ਹੈ.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'ਸੁਝਾਅ: ਆਡੀਓ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'ਵੱਧ ਤੋਂ ਵੱਧ ਆਡੀਓ ਚੈਨਲ\' ਜਾਂ ਮਲਟੀਚੈਨਲ ਡਾਊਨਮਿਕਸਿੰਗ ਨੂੰ ਐਡਜਸਟ ਕਰੋ.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA ਸਬਟਾਈਟਲਾਂ ਲਈ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਲੋੜੀਂਦੀ ਹੈ ਕਿਉਂਕਿ ਡਾਇਰੈਕਟ ਪਲੇਅ ਬੰਦ ਹੈ.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'ਸੁਝਾਅ: ਬਿਨਾਂ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੇ ਸਿੱਧਾ ਚਲਾਉਣ ਲਈ ਪਲੇਬੈਕ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'ASS/SSA ਡਾਇਰੈਕਟ ਪਲੇਅ\' ਚਾਲੂ ਕਰੋ.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS ਸਬਟਾਈਟਲਾਂ ਲਈ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੀ ਲੋੜ ਹੈ ਕਿਉਂਕਿ ਡਾਇਰੈਕਟ ਪਲੇਅ ਬੰਦ ਹੈ।';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'ਸੁਝਾਅ: ਬਿਨਾਂ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੇ ਸਿੱਧਾ ਚਲਾਉਣ ਲਈ ਪਲੇਬੈਕ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'PGS ਡਾਇਰੈਕਟ ਪਲੇਅ\' ਚਾਲੂ ਕਰੋ.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'ਸਬਟਾਈਟਲ ਫਾਰਮੈਟ ($codec) ਸਿੱਧਾ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ ਅਤੇ ਇਸ ਨੂੰ ਵੀਡੀਓ ਵਿੱਚ ਬਰਨ-ਇਨ ਕਰਨਾ ਪਵੇਗਾ.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ਫਾਈਲ ਬਿਟਰੇਟ ($fileBitrate) ਸੈੱਟ ਕੀਤੀ ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ($maxBitrate) ਤੋਂ ਵੱਧ ਹੈ।';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'ਫਾਈਲ ਦਾ ਬਿਟਰੇਟ ($fileBitrate) ਸਰਵਰ \'ਤੇ ਸੈੱਟ ਕੀਤੀ ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ($maxBitrate) ਤੋਂ ਵੱਧ ਹੈ।';
  }

  @override
  String get transcodeBitrateHint =>
      'ਸੁਝਾਅ: ਡਾਇਰੈਕਟ ਸਟ੍ਰੀਮਿੰਗ ਦੀ ਇਜਾਜ਼ਤ ਦੇਣ ਲਈ ਪਲੇਬੈਕ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'ਵੱਧ ਤੋਂ ਵੱਧ ਸਟ੍ਰੀਮਿੰਗ ਬਿਟਰੇਟ\' ਵਧਾਓ.';

  @override
  String get transcodeResolutionHint =>
      'ਸੁਝਾਅ: ਡਾਇਰੈਕਟ ਸਟ੍ਰੀਮਿੰਗ ਦੀ ਇਜਾਜ਼ਤ ਦੇਣ ਲਈ ਪਲੇਬੈਕ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'ਵੱਧ ਤੋਂ ਵੱਧ ਰੈਜ਼ੋਲਿਊਸ਼ਨ\' ਵਧਾਓ.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'ਇਹ ਡਿਸਪਲੇਅ ਵੀਡੀਓ ਡਾਇਨਾਮਿਕ ਰੇਂਜ (ਜਿਵੇਂ ਕਿ Dolby Vision / HDR) ਨੂੰ ਸਪੋਰਟ ਨਹੀਂ ਕਰਦਾ.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision ਪ੍ਰੋਫਾਈਲ 7 ਐਨਹਾਂਸਮੈਂਟ ਲੇਅਰ ਡਾਇਰੈਕਟ ਪਲੇਅ ਬੰਦ ਹੈ.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'ਸੁਝਾਅ: ਜੇ ਤੁਹਾਡਾ ਡਿਸਪਲੇਅ ਇਸ ਨੂੰ ਸਪੋਰਟ ਕਰਦਾ ਹੈ, ਤਾਂ ਪਲੇਬੈਕ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'Dolby Vision ਪ੍ਰੋਫਾਈਲ 7 ਡਾਇਰੈਕਟ ਪਲੇਅ\' ਚਾਲੂ ਕਰੋ.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'ਯੂਜ਼ਰ ਸੈਟਿੰਗਾਂ ਅਨੁਸਾਰ Dolby Vision ਫਾਲਬੈਕ ਲਈ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਨੂੰ ਤਰਜੀਹ ਦਿੱਤੀ ਗਈ ਹੈ.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'ਸੁਝਾਅ: ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਤੋਂ ਬਚਣ ਲਈ ਪਲੇਬੈਕ ਸੈਟਿੰਗਾਂ ਵਿੱਚ \'Dolby Vision ਫਾਲਬੈਕ\' ਨੂੰ \'HDR10 ਵਜੋਂ ਚਲਾਓ\' \'ਤੇ ਸੈੱਟ ਕਰੋ.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'ਕਨੈਕਟ ਕੀਤਾ ਡਿਸਪਲੇਅ HDR ਜਾਂ Dolby Vision ਲਈ ਸਪੋਰਟ ਦੀ ਰਿਪੋਰਟ ਨਹੀਂ ਕਰਦਾ.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'ਕਨੈਕਟ ਕੀਤੇ ਡਿਸਪਲੇਅ ਵਿੱਚ Dolby Vision ਫਾਲਬੈਕ ਲਈ ਲੋੜੀਂਦਾ HDR10 ਸਪੋਰਟ ਨਹੀਂ ਹੈ.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'ਆਡੀਓ ਸੈਂਪਲ ਰੇਟ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'ਆਡੀਓ ਬਿਟ ਡੈਪਥ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ.';

  @override
  String get transcodeRefFramesNotSupported =>
      'ਵੀਡੀਓ ਰੈਫਰੈਂਸ ਫ੍ਰੇਮ ਪਲੇਅਰ ਦੀ ਸੀਮਾ ਤੋਂ ਵੱਧ ਹਨ.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'ਐਨਾਮੋਰਫਿਕ ਵੀਡੀਓ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'ਇੰਟਰਲੇਸਡ ਵੀਡੀਓ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ।';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'ਦੂਜੀ ਆਡੀਓ ਸਟ੍ਰੀਮ ਲਈ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਦੀ ਲੋੜ ਹੈ.';

  @override
  String get transcodeDirectPlayError =>
      'ਇਸ ਮੀਡੀਆ ਫਾਰਮੈਟ ਲਈ ਡਾਇਰੈਕਟ ਪਲੇਅ ਸਮਰਥਿਤ ਨਹੀਂ ਹੈ.';

  @override
  String get sortServerOrder => 'ਸਰਵਰ ਕ੍ਰਮ';

  @override
  String get sortAlphabetical => 'ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ';

  @override
  String get sortReleaseAscending => 'ਰਿਲੀਜ਼ ਕ੍ਰਮ (ਵਧਦੇ ਕ੍ਰਮ)';

  @override
  String get sortReleaseDescending => 'ਰਿਲੀਜ਼ ਕ੍ਰਮ (ਘਟਦੇ ਕ੍ਰਮ)';

  @override
  String get sortCustomDragDrop => 'ਕਸਟਮ (ਖਿੱਚੋ-ਅਤੇ-ਛੱਡੋ)';

  @override
  String sortCurrent(String option) {
    return 'ਕ੍ਰਮਬੱਧ: $option';
  }

  @override
  String get playlistSortOptions => 'ਪਲੇਲਿਸਟ ਕ੍ਰਮਬੱਧ ਵਿਕਲਪ';

  @override
  String playlistSortPill(String sort) {
    return 'ਕ੍ਰਮਬੱਧ: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'ਫਿਲਟਰ: $filter';
  }

  @override
  String get resetSort => 'ਕ੍ਰਮਬੱਧੀ ਰੀਸੈਟ ਕਰੋ';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode ਦੁਬਾਰਾ ਦੇਖੋ';
  }

  @override
  String get rewatchPlaylist => 'ਪਲੇਲਿਸਟ ਦੁਬਾਰਾ ਦੇਖੋ';

  @override
  String get noSubtitlesFound => 'ਕੋਈ ਉਪਸਿਰਲੇਖ ਨਹੀਂ ਮਿਲੇ।';

  @override
  String get adminControls => 'ਐਡਮਿਨ ਕੰਟਰੋਲ';

  @override
  String get impellerRendering => 'ਰੈਂਡਰਿੰਗ ਇੰਜਣ (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller ਸੁਚੱਜੀਆਂ ਐਨੀਮੇਸ਼ਨਾਂ ਅਤੇ ਘੱਟ ਲੜਖੜਾਹਟ ਲਈ Flutter ਦਾ ਆਧੁਨਿਕ GPU ਰੈਂਡਰਰ ਹੈ। ਕੁਝ TV ਬਾਕਸਾਂ ਅਤੇ ਪੁਰਾਣੇ GPU \'ਤੇ ਇਹ ਗੜਬੜ ਜਾਂ ਕਾਲੀ ਵੀਡੀਓ ਦਾ ਕਾਰਨ ਬਣ ਸਕਦਾ ਹੈ; ਜੇ ਤੁਸੀਂ ਇਹ ਦੇਖਦੇ ਹੋ ਤਾਂ ਇਸ ਨੂੰ ਬੰਦ ਕਰੋ। ਆਟੋਮੈਟਿਕ ਤੁਹਾਡੇ ਡਿਵਾਈਸ ਲਈ ਸਭ ਤੋਂ ਵਧੀਆ ਡਿਫਾਲਟ ਚੁਣਦਾ ਹੈ। ਲਾਗੂ ਕਰਨ ਲਈ Moonfin ਮੁੜ-ਚਾਲੂ ਕਰੋ।';

  @override
  String get impellerAuto => 'ਆਟੋਮੈਟਿਕ';

  @override
  String get impellerOn => 'ਚਾਲੂ';

  @override
  String get impellerOff => 'ਬੰਦ';

  @override
  String get impellerRestartTitle => 'ਮੁੜ-ਚਾਲੂ ਦੀ ਲੋੜ ਹੈ';

  @override
  String get impellerRestartMessage =>
      'ਰੈਂਡਰਿੰਗ ਇੰਜਣ ਬਦਲਣ ਲਈ Moonfin ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰਨ ਦੀ ਲੋੜ ਹੈ। ਹੁਣ ਐਪ ਬੰਦ ਕਰੋ, ਫਿਰ ਲਾਗੂ ਕਰਨ ਲਈ ਇਸ ਨੂੰ ਦੁਬਾਰਾ ਖੋਲ੍ਹੋ।';

  @override
  String get impellerCloseNow => 'ਹੁਣ ਐਪ ਬੰਦ ਕਰੋ';

  @override
  String get adminRefreshLibrary => 'ਲਾਇਬ੍ਰੇਰੀ ਤਾਜ਼ਾ ਕਰੋ';

  @override
  String get adminRefreshAllLibraries => 'ਸਾਰੀਆਂ ਲਾਇਬ੍ਰੇਰੀਆਂ ਤਾਜ਼ਾ ਕਰੋ';

  @override
  String get adminRepoSortDateOldest =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ (ਸਭ ਤੋਂ ਪੁਰਾਣੀ ਪਹਿਲਾਂ)';

  @override
  String get adminRepoSortDateNewest =>
      'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ (ਸਭ ਤੋਂ ਨਵੀਂ ਪਹਿਲਾਂ)';

  @override
  String get adminRepoSortNameAsc => 'ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ (A ਤੋਂ Z)';

  @override
  String get adminRepoSortNameDesc => 'ਵਰਣਮਾਲਾ ਅਨੁਸਾਰ (Z ਤੋਂ A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'ਸਰਵਰ ਵਿਸ਼ਲੇਸ਼ਣ ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'ਸਰੋਤ ਨਾਲ ਮੇਲ ਕਰੋ';

  @override
  String get imdbTop250Movies => 'IMDb ਚੋਟੀ ਦੀਆਂ 250 ਫਿਲਮਾਂ';

  @override
  String get imdbTop250TvShows => 'IMDb ਚੋਟੀ ਦੇ 250 ਟੀਵੀ ਸ਼ੋਅ';

  @override
  String get imdbMostPopularMovies => 'IMDb ਸਭ ਤੋਂ ਪ੍ਰਸਿੱਧ ਫਿਲਮਾਂ';

  @override
  String get imdbMostPopularTvShows => 'IMDb ਸਭ ਤੋਂ ਪ੍ਰਸਿੱਧ ਟੀਵੀ ਸ਼ੋਅ';

  @override
  String get imdbLowestRatedMovies => 'IMDb ਸਭ ਤੋਂ ਘੱਟ ਰੇਟਿੰਗ ਵਾਲੀਆਂ ਫਿਲਮਾਂ';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb ਚੋਟੀ ਦੀਆਂ ਰੇਟਿੰਗ ਵਾਲੀਆਂ ਅੰਗਰੇਜ਼ੀ ਫਿਲਮਾਂ';

  @override
  String get addToWatchlist => 'ਵਾਚਲਿਸਟ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get removeFromWatchlist => 'ਵਾਚਲਿਸਟ ਵਿੱਚੋਂ ਹਟਾਓ';

  @override
  String get watchlistUpdateFailed => 'ਵਾਚਲਿਸਟ ਅੱਪਡੇਟ ਨਹੀਂ ਹੋ ਸਕੀ';

  @override
  String get adminSearchParameters => 'ਖੋਜ ਪੈਰਾਮੀਟਰ';

  @override
  String get adminCurrentMetadata => 'ਮੌਜੂਦਾ ਮੈਟਾਡੇਟਾ';

  @override
  String get adminLabelYear => 'ਸਾਲ';

  @override
  String get adminReplaceImages => 'ਮੌਜੂਦਾ ਤਸਵੀਰਾਂ ਬਦਲੋ';

  @override
  String get adminBackToSearch => 'ਖੋਜ ਮਾਪਦੰਡਾਂ \'ਤੇ ਵਾਪਸ ਜਾਓ';

  @override
  String get grouping => 'ਗਰੁੱਪਿੰਗ';

  @override
  String get groupByType => 'ਕਿਸਮ ਅਨੁਸਾਰ ਸਮੂਹਬੱਧ ਕਰੋ';

  @override
  String get playlistTypes => 'ਪਲੇਲਿਸਟ ਕਿਸਮਾਂ';

  @override
  String get playlistTypeVideo => 'ਵੀਡੀਓ';

  @override
  String get playlistTypeMusicVideo => 'ਸੰਗੀਤ ਵੀਡੀਓ';

  @override
  String get playlistTypeAudio => 'ਆਡੀਓ (ਸੰਗੀਤ)';

  @override
  String get playlistTypeAudiobook => 'ਆਡੀਓਬੁੱਕ';

  @override
  String get playlistTypeBook => 'ਕਿਤਾਬ';

  @override
  String get playlistTypePhoto => 'ਫੋਟੋ';

  @override
  String get playlistTypeMixed => 'ਮਿਕਸਡ';

  @override
  String get videoPlaylistsSection => 'ਵੀਡੀਓ ਪਲੇਲਿਸਟਾਂ';

  @override
  String get musicVideoPlaylistsSection => 'ਸੰਗੀਤ ਵੀਡੀਓ ਪਲੇਲਿਸਟਾਂ';

  @override
  String get audioPlaylistsSection => 'ਆਡੀਓ ਪਲੇਲਿਸਟਸ';

  @override
  String get audiobookPlaylistsSection => 'ਆਡੀਓਬੁੱਕ ਪਲੇਲਿਸਟਾਂ';

  @override
  String get bookPlaylistsSection => 'ਕਿਤਾਬ ਪਲੇਲਿਸਟਾਂ';

  @override
  String get photoPlaylistsSection => 'ਫੋਟੋ ਪਲੇਲਿਸਟਾਂ';

  @override
  String get mixedPlaylistsSection => 'ਮਿਸ਼ਰਤ ਪਲੇਲਿਸਟਾਂ';

  @override
  String get currentTime => 'ਮੌਜੂਦਾ ਸਮਾਂ';

  @override
  String get playbackTimeDisplay => 'ਪ੍ਰਗਤੀ ਬਾਰ ਸਮਾਂ';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'ਚੁਣੋ ਕਿ ਪਲੇਬੈਕ ਪ੍ਰੋਗਰੈਸ ਬਾਰ ਦੇ ਆਲੇ-ਦੁਆਲੇ ਕਿਹੜੇ ਸਮੇਂ ਦੇ ਲੇਬਲ ਦਿਖਾਈ ਦੇਣ.';

  @override
  String get playbackTimeTotal => 'ਕੁੱਲ ਸਮਾਂ';

  @override
  String get playbackTimeRemaining => 'ਬਾਕੀ ਸਮਾਂ';

  @override
  String get playbackTimeEndsAt => 'ਸਮਾਪਤੀ ਸਮਾਂ';

  @override
  String get playbackTimeElapsed => 'ਬੀਤਿਆ ਸਮਾਂ';

  @override
  String get playbackTimeVideoSection => 'ਵੀਡੀਓ ਪਲੇਅਰ';

  @override
  String get playbackTimeMusicSection => 'ਸੰਗੀਤ ਪਲੇਅਰ';

  @override
  String get playbackTimeSlotDescription =>
      'ਚੁਣੋ ਕਿ ਇੱਥੇ ਕੀ ਦਿਖਾਇਆ ਜਾਵੇ, ਜਾਂ ਇਸ ਨੂੰ ਲੁਕਾਓ.';

  @override
  String get playbackTimeAboveBarLeft => 'ਬਾਰ ਦੇ ਉੱਪਰ, ਖੱਬੇ';

  @override
  String get playbackTimeAboveBarCenter => 'ਬਾਰ ਦੇ ਉੱਪਰ, ਵਿਚਕਾਰ';

  @override
  String get playbackTimeAboveBarRight => 'ਬਾਰ ਦੇ ਉੱਪਰ, ਸੱਜੇ';

  @override
  String get playbackTimeBelowBarLeft => 'ਬਾਰ ਦੇ ਹੇਠਾਂ, ਖੱਬੇ';

  @override
  String get playbackTimeBelowBarCenter => 'ਬਾਰ ਦੇ ਹੇਠਾਂ, ਵਿਚਕਾਰ';

  @override
  String get playbackTimeBelowBarRight => 'ਬਾਰ ਦੇ ਹੇਠਾਂ, ਸੱਜੇ';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'ਚੁਣੋ ਕਿ ਸੰਗੀਤ ਪ੍ਰੋਗਰੈਸ ਬਾਰ ਦੇ ਸੱਜੇ ਪਾਸੇ ਕੀ ਦਿਖਾਇਆ ਜਾਵੇ.';

  @override
  String get groupByTitle => 'ਇਸ ਅਨੁਸਾਰ ਸਮੂਹਬੱਧ ਕਰੋ';

  @override
  String get groupByDecade => 'ਦਹਾਕਾ (ਸਾਲ)';

  @override
  String get groupByParentalRating => 'ਮਾਪਿਆਂ ਦੀ ਰੇਟਿੰਗ';

  @override
  String get groupByStudio => 'ਸਟੂਡੀਓ';

  @override
  String get showAlphabeticalFilters => 'ਵਰਣਮਾਲਾ ਦਿਖਾਓ';

  @override
  String get libraryFolderView => 'ਫੋਲਡਰ ਦ੍ਰਿਸ਼';

  @override
  String get personalRatingStyle => 'ਨਿੱਜੀ ਰੇਟਿੰਗ ਸ਼ੈਲੀ';

  @override
  String get personalRatingThumbs => 'ਪਸੰਦ / ਨਾਪਸੰਦ';

  @override
  String get personalRatingStars => '5 ਸਿਤਾਰੇ';

  @override
  String get personalRatingNumeric => '10 ਵਿੱਚੋਂ ਅੰਕ ਸਕੋਰ';

  @override
  String get personalRatingIntervals => 'ਰੇਟਿੰਗ ਅੰਤਰਾਲ';

  @override
  String get personalRatingIntervalWhole => 'ਪੂਰਾ (1)';

  @override
  String get personalRatingIntervalHalf => 'ਅੱਧਾ (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'ਚੌਥਾਈ (0.25)';

  @override
  String get rate => 'ਰੇਟ ਕਰੋ';

  @override
  String get like => 'ਪਸੰਦ';

  @override
  String get dislike => 'ਨਾਪਸੰਦ';

  @override
  String get personalRatingClear => 'ਰੇਟਿੰਗ ਹਟਾਓ';

  @override
  String get personalRatingRated => 'ਰੇਟ ਕੀਤਾ';

  @override
  String get personalRatingMine => 'ਮੇਰੀ ਰੇਟਿੰਗ';

  @override
  String get personalRatingSaveFailed => 'ਰੇਟਿੰਗ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ';

  @override
  String get increase => 'ਵਧਾਓ';

  @override
  String get decrease => 'ਘਟਾਓ';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'ਜਾਰੀ ਹੈ';

  @override
  String get filterUnreleased => 'ਅਜੇ ਰਿਲੀਜ਼ ਨਹੀਂ';

  @override
  String get filterTrailers => 'ਟ੍ਰੇਲਰ';

  @override
  String get filterExtras => 'ਵਾਧੂ';

  @override
  String get filterThemeSongs => 'ਥੀਮ ਗੀਤ';

  @override
  String get filterThemeVideos => 'ਥੀਮ ਵੀਡੀਓ';

  @override
  String get source => 'ਸਰੋਤ';

  @override
  String get years => 'ਸਾਲ';

  @override
  String get audioLanguage => 'ਆਡੀਓ ਭਾਸ਼ਾ';

  @override
  String get subtitleLanguage => 'ਸਬਟਾਈਟਲ ਭਾਸ਼ਾ';

  @override
  String get clearFilters => 'ਫਿਲਟਰ ਸਾਫ ਕਰੋ';

  @override
  String get seerrShortcutsRow => 'Seerr ਬ੍ਰਾਊਜ਼';

  @override
  String get seerrReleased => 'ਰਿਲੀਜ਼ ਹੋਇਆ';

  @override
  String get seerrMinRating => 'ਘੱਟੋ-ਘੱਟ ਰੇਟਿੰਗ';

  @override
  String get seerrMinVotes => 'ਘੱਟੋ-ਘੱਟ ਵੋਟਾਂ';

  @override
  String get seerrOriginalLanguage => 'ਮੂਲ ਭਾਸ਼ਾ';

  @override
  String get seerrRuntime => 'ਰਨਟਾਈਮ';

  @override
  String get seerrStatusReturning => 'ਜਾਰੀ';

  @override
  String get seerrStatusPlanned => 'ਯੋਜਨਾਬੱਧ';

  @override
  String get seerrStatusInProduction => 'ਨਿਰਮਾਣ ਅਧੀਨ';

  @override
  String get seerrStatusCanceled => 'ਰੱਦ ਕੀਤਾ ਗਿਆ';

  @override
  String get seerrStatusPilot => 'ਪਾਇਲਟ';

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
  String get subtitleHdrSeparate => 'ਵੱਖਰਾ HDR ਸਟਾਈਲ';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR ਵਿੱਚ ਚਿੱਟਾ ਰੰਗ SDR ਨਾਲੋਂ ਬਹੁਤ ਜ਼ਿਆਦਾ ਚਮਕਦਾਰ ਹੁੰਦਾ ਹੈ, ਇਸ ਲਈ ਇੱਥੇ ਮੱਧਮ ਸਟਾਈਲ ਅੱਖਾਂ ਦੀ ਚਕਾਚੌਂਧ ਤੋਂ ਬਚਾਉਂਦਾ ਹੈ';

  @override
  String get subtitleBold => 'ਬੋਲਡ ਟੈਕਸਟ';

  @override
  String get subtitleStrokeWidth => 'ਟੈਕਸਟ ਆਊਟਲਾਈਨ ਮੋਟਾਈ';

  @override
  String get subtitleFont => 'ਫੌਂਟ';

  @override
  String get subtitleFontDescription =>
      'ਪਹਿਲੀ ਵਾਰ ਚੁਣਨ \'ਤੇ ਫੋਂਟ Google Fonts ਤੋਂ ਡਾਊਨਲੋਡ ਕੀਤੇ ਜਾਂਦੇ ਹਨ';

  @override
  String subtitleFontDownloadFailed(String font) {
    return '$font ਡਾਊਨਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ';
  }

  @override
  String get subtitleShadow => 'ਟੈਕਸਟ ਪਰਛਾਵਾਂ';

  @override
  String get subtitleShadowIntensity => 'ਪਰਛਾਵੇਂ ਦੀ ਗੂੜ੍ਹਤਾ';

  @override
  String get subtitleShadowOffset => 'ਪਰਛਾਵੇਂ ਦੀ ਦੂਰੀ';

  @override
  String get subtitleShadowBlur => 'ਪਰਛਾਵੇਂ ਦਾ ਧੁੰਦਲਾਪਣ';

  @override
  String get scrollSensitivity => 'ਸਕ੍ਰੌਲ ਸੰਵੇਦਨਸ਼ੀਲਤਾ';

  @override
  String get scrollSensitivitySubtitle =>
      'ਮਾਊਸ ਵ੍ਹੀਲ ਦੇ ਇੱਕ ਨੌਚ ਨਾਲ ਕਿੰਨਾ ਸਕ੍ਰੌਲ ਹੁੰਦਾ ਹੈ';

  @override
  String get mediaDetailsAndSpoilers => 'ਮੀਡੀਆ ਵੇਰਵੇ ਅਤੇ ਸਪੋਇਲਰ';

  @override
  String get openTrailersExternally => 'ਬਾਹਰੀ ਐਪ ਵਿੱਚ ਟ੍ਰੇਲਰ ਖੋਲ੍ਹੋ';

  @override
  String get openTrailersExternallySubtitle =>
      'ਟ੍ਰੇਲਰ ਬਿਲਟ-ਇਨ ਪਲੇਅਰ ਦੀ ਬਜਾਏ YouTube ਐਪ ਜਾਂ ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਖੁੱਲ੍ਹਦੇ ਹਨ';

  @override
  String get hideDetailsMediaDescription => 'ਮੀਡੀਆ ਵੇਰਵਾ ਲੁਕਾਓ';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'ਫਿਲਮ ਜਾਂ ਐਪੀਸੋਡ ਦਾ ਵੇਰਵਾ ਲੁਕਾਓ.';

  @override
  String get toggleMediaDescriptionVisibility => 'ਮੀਡੀਆ ਵੇਰਵੇ ਦਿਖਾਓ ਜਾਂ ਲੁਕਾਓ';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'ਵੱਖ-ਵੱਖ ਵੇਰਵੇ ਪੰਨਿਆਂ ਤੋਂ ਮੀਡੀਆ ਦਾ ਵੇਰਵਾ ਲੁਕਾਓ.';

  @override
  String get mediaDescriptionVisibilityTitle => 'ਮੀਡੀਆ ਵੇਰਵੇ ਦੀ ਦਿੱਖ';

  @override
  String get hideMediaDescriptionMovie => 'ਫਿਲਮ ਪੰਨੇ';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'ਫਿਲਮ ਦੇ ਵੇਰਵਾ ਪੰਨਿਆਂ \'ਤੇ ਵਰਣਨ ਲੁਕਾਓ';

  @override
  String get hideMediaDescriptionShow => 'ਸ਼ੋਅ ਪੰਨੇ';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'ਟੀਵੀ ਸ਼ੋਅ ਦੇ ਵੇਰਵਾ ਪੰਨਿਆਂ \'ਤੇ ਵਰਣਨ ਲੁਕਾਓ';

  @override
  String get hideMediaDescriptionSeason => 'ਸੀਜ਼ਨ ਪੰਨੇ';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'ਸੀਜ਼ਨ ਦੇ ਵੇਰਵਾ ਪੰਨਿਆਂ \'ਤੇ ਵਰਣਨ ਲੁਕਾਓ';

  @override
  String get hideMediaDescriptionEpisode => 'ਐਪੀਸੋਡ ਪੰਨੇ';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'ਐਪੀਸੋਡ ਦੇ ਵੇਰਵਾ ਪੰਨਿਆਂ, ਸੀਜ਼ਨ ਦੀਆਂ ਐਪੀਸੋਡ ਸੂਚੀਆਂ ਅਤੇ ਪਲੇਅਰ ਡ੍ਰਾਅਰ \'ਤੇ ਵਰਣਨ ਲੁਕਾਓ';

  @override
  String get hideMediaDescriptionBoxSet => 'ਸੰਗ੍ਰਹਿ ਪੰਨੇ';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'ਸੰਗ੍ਰਹਿ ਅਤੇ ਬਾਕਸ ਸੈੱਟ ਪੰਨਿਆਂ \'ਤੇ ਵਰਣਨ ਲੁਕਾਓ';

  @override
  String get detailUseSeriesThumbnails => 'ਸੀਰੀਜ਼ ਥੰਬਨੇਲ ਵਰਤੋ';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'ਕਲਾਸਿਕ ਵੇਰਵਾ ਪੰਨੇ \'ਤੇ ਸਾਰੇ ਥੰਬਨੇਲ ਸੀਰੀਜ਼ ਦੇ ਥੰਬਨੇਲ ਨਾਲ ਬਦਲੋ';

  @override
  String get minimalistEpisodeDetails => 'ਮਿਨੀਮਲਿਸਟ ਐਪੀਸੋਡ ਵੇਰਵੇ';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'ਮਿਨੀਮਲਿਸਟ ਦੇ ਐਪੀਸੋਡ ਕਾਰਡਾਂ \'ਤੇ ਹਰੇਕ ਐਪੀਸੋਡ ਦਾ ਵੇਰਵਾ, ਚੱਲਣ ਦਾ ਸਮਾਂ ਅਤੇ ਪ੍ਰਗਤੀ ਦਿਖਾਓ।';

  @override
  String get hideHomeMediaDescription => 'ਮੀਡੀਆ ਵੇਰਵਾ ਲੁਕਾਓ';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'ਫਿਲਮ ਜਾਂ ਐਪੀਸੋਡ ਦਾ ਵੇਰਵਾ ਲੁਕਾਓ.';

  @override
  String get hideHomeWatchProgress => 'ਦੇਖਣ ਦੀ ਪ੍ਰਗਤੀ ਲੁਕਾਓ';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'ਉਨ੍ਹਾਂ ਪੋਸਟਰਾਂ \'ਤੇ ਪ੍ਰਗਤੀ ਬਾਰ ਲੁਕਾਓ ਜੋ ਤੁਸੀਂ ਦੇਖਣੇ ਸ਼ੁਰੂ ਕਰ ਦਿੱਤੇ ਹਨ.';

  @override
  String get hideHomeUnwatchedCount => 'ਅਣਦੇਖੇ ਐਪੀਸੋਡਾਂ ਦੀ ਗਿਣਤੀ ਲੁਕਾਓ';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'ਉਹ ਬੈਜ ਲੁਕਾਓ ਜੋ ਦਿਖਾਉਂਦਾ ਹੈ ਕਿ ਕਿੰਨੇ ਐਪੀਸੋਡ ਦੇਖਣੇ ਬਾਕੀ ਹਨ.';

  @override
  String get continueWatchingAndNextUpHeader => 'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ ਅਤੇ ਅੱਗੇ ਦੇਖੋ';

  @override
  String get setupSkip => 'ਸੈੱਟਅੱਪ ਛੱਡੋ';

  @override
  String get setupNavbarQuestion => 'ਨੈਵੀਗੇਸ਼ਨ ਕਿੱਥੇ ਰੱਖੀ ਜਾਵੇ?';

  @override
  String get setupMediaBarQuestion =>
      'ਤੁਹਾਡੀ ਹੋਮ ਸਕ੍ਰੀਨ ਦਾ ਉੱਪਰਲਾ ਹਿੱਸਾ ਕਿਹੋ ਜਿਹਾ ਦਿਖਾਈ ਦੇਵੇ?';

  @override
  String get setupHomeRowsQuestion => 'ਤੁਹਾਡੀਆਂ ਕਤਾਰਾਂ ਕਿਹੋ ਜਿਹੀਆਂ ਦਿਖਾਈ ਦੇਣ?';

  @override
  String get setupDetailQuestion =>
      'ਖੋਲ੍ਹਣ \'ਤੇ ਫਿਲਮ ਜਾਂ ਸ਼ੋਅ ਕਿਹੋ ਜਿਹਾ ਦਿਖਾਈ ਦੇਵੇ?';

  @override
  String get setupTourQuestion => 'ਸਭ ਤਿਆਰ ਹੈ. ਦੇਖੋ ਇੱਥੇ ਹੋਰ ਕੀ-ਕੀ ਹੈ.';

  @override
  String get setupPlaybackLanguages => 'ਪਲੇਬੈਕ ਭਾਸ਼ਾਵਾਂ';

  @override
  String get setupOptional => 'ਵਿਕਲਪਿਕ';

  @override
  String get setupStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get setupStyleModern => 'ਮਾਡਰਨ';

  @override
  String get setupRowsClassicHint => 'ਸੰਖੇਪ. ਸਕ੍ਰੀਨ \'ਤੇ ਇੱਕੋ ਵੇਲੇ ਵੱਧ ਕਤਾਰਾਂ.';

  @override
  String get setupRowsModernHint => 'ਹੇਠਾਂ ਸਿਰਲੇਖਾਂ ਵਾਲੇ ਵੱਡੇ ਕਾਰਡ.';

  @override
  String get setupRowsCarouselHint => 'ਪੋਸਟਰ ਅਤੇ ਹੇਠਾਂ ਇੱਕ ਵੱਡਾ ਵੇਰਵਾ ਪੈਨਲ.';

  @override
  String get setupDetailClassicHint => 'ਸਭ ਕੁਝ ਵਿਚਕਾਰ ਇੱਕੋ ਲੜੀ ਵਿੱਚ ਸਜਿਆ.';

  @override
  String get setupDetailModernHint =>
      'ਸਿਨੇਮੈਟਿਕ, ਕਲਾਕਾਰਾਂ ਅਤੇ ਵਾਧੂ ਸਮੱਗਰੀ ਲਈ ਟੈਬਾਂ ਨਾਲ.';

  @override
  String get setupStyleSpotlight => 'ਸਪੌਟਲਾਈਟ';

  @override
  String get setupDetailSpotlightHint =>
      'ਪਹਿਲਾਂ ਹੀਰੋ ਦ੍ਰਿਸ਼, ਕਲਾਕਾਰਾਂ ਅਤੇ ਵਾਧੂ ਸਮੱਗਰੀ ਲਈ ਪੌਪ-ਅੱਪ ਕਾਰਡਾਂ ਸਮੇਤ।';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'ਪੂਰੀ ਸਕ੍ਰੀਨ, ਟੈਬਾਂ ਦੀ ਬਜਾਏ ਸੈਕਸ਼ਨ ਇੱਕ ਦੇ ਹੇਠਾਂ ਇੱਕ।';

  @override
  String get setupStyleMinimalist => 'ਮਿਨੀਮਲਿਸਟ';

  @override
  String get setupDetailMinimalistHint => 'ਆਰਟਵਰਕ, ਇੱਕ ਪਲੇਅ ਬਟਨ ਅਤੇ ਐਪੀਸੋਡ.';

  @override
  String get setupStyleStage => 'ਸਟੇਜ';

  @override
  String get setupDetailStageHint =>
      'ਪੋਸਟਰ ਸਾਹਮਣੇ, ਉਸ ਦੇ ਹੇਠਾਂ ਚਲਾਓ ਬਟਨ ਅਤੇ ਨਾਲ ਵੇਰਵੇ.';

  @override
  String get setupStylePremiere => 'ਪ੍ਰੀਮੀਅਰ';

  @override
  String get setupDetailPremiereHint =>
      'ਪੂਰੀ ਸਕ੍ਰੀਨ ਵਾਲੇ ਬੈਕਡ੍ਰੌਪ ਦੇ ਵਿਚਕਾਰ ਸਿਰਲੇਖ, ਅਤੇ ਬਾਕੀ ਸਭ ਕੁਝ ਪੰਨੇ ਦੇ ਹੇਠਾਂ.';

  @override
  String get setupStyleQuickLook => 'ਤੁਰੰਤ ਝਲਕ';

  @override
  String get setupDetailQuickLookHint =>
      'ਮੌਜੂਦਾ ਸਕ੍ਰੀਨ \'ਤੇ ਖੁੱਲ੍ਹਣ ਵਾਲਾ ਡ੍ਰਾਅਰ, ਜਿਸ ਵਿੱਚ ਚਲਾਓ ਬਟਨ ਅਤੇ ਮੁੱਖ ਜਾਣਕਾਰੀ ਹੁੰਦੀ ਹੈ, ਅਤੇ ਪੂਰਾ ਪੰਨਾ ਸਿਰਫ ਇੱਕ ਬਟਨ ਦੂਰ ਹੈ.';

  @override
  String get setupStyleFrost => 'ਫਰੌਸਟ';

  @override
  String get setupDetailFrostHint =>
      'ਧੁੰਦਲੇ ਆਰਟਵਰਕ ਉੱਤੇ ਕੱਚ ਦੀ ਖਿੜਕੀ ਵਿੱਚ ਸਿਰਲੇਖ, ਅਤੇ ਬਟਨਾਂ ਦੇ ਹੇਠਾਂ ਟੈਬਾਂ.';

  @override
  String get setupStyleMarquee => 'ਮਾਰਕੀ';

  @override
  String get setupDetailMarqueeHint =>
      'ਸਿਰਲੇਖ ਦੇ ਉੱਪਰ ਰੋਸ਼ਨ ਟੈਬਾਂ, ਚਲਾਉਣ ਲਈ ਟਿਕਟ ਅਤੇ ਪੰਨੇ ਦਾ ਹਰ ਹਿੱਸਾ ਆਪਣੀ ਟੈਬ ਪਿੱਛੇ.';

  @override
  String get marqueeNowShowing => 'ਹੁਣ ਚੱਲ ਰਿਹਾ ਹੈ';

  @override
  String get marqueeDirectorsWriters => 'ਨਿਰਦੇਸ਼ਕ ਅਤੇ ਲੇਖਕ';

  @override
  String get marqueePartOf => 'ਇਸ ਦਾ ਹਿੱਸਾ';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਡਾਇਰੈਕਟ ਪਲੇਅ';

  @override
  String get marqueeEpisodeDetails => 'ਐਪੀਸੋਡ ਵੇਰਵੇ';

  @override
  String get marqueeOpenSeason => 'ਸੀਜ਼ਨ ਖੋਲ੍ਹੋ';

  @override
  String get marqueeNowReading => 'ਹੁਣ ਪੜ੍ਹਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, ਕਿਤਾਬ $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$count ਵਿੱਚੋਂ ਚੈਪਟਰ $number';
  }

  @override
  String get marqueePerson => 'ਵਿਅਕਤੀ';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਟਾਈਟਲਾਂ ਵਿੱਚ',
      one: '1 ਟਾਈਟਲ ਵਿੱਚ',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'ਜਲਦੀ ਆ ਰਿਹਾ ਹੈ';

  @override
  String get marqueeNotInLibrary => 'ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਨਹੀਂ';

  @override
  String marqueeRequestedOn(String date) {
    return '$date ਨੂੰ ਬੇਨਤੀ ਕੀਤੀ';
  }

  @override
  String get marqueeArtist => 'ਕਲਾਕਾਰ';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਈਟਮਾਂ',
      one: '1 ਆਈਟਮ',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਫਿਲਮਾਂ',
      one: '1 ਫਿਲਮ',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$count ਵਿੱਚੋਂ $position';
  }

  @override
  String marqueeInLibrary(int count) {
    return 'ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ $count';
  }

  @override
  String get marqueeDirectPlayNo => 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਟ੍ਰਾਂਸਕੋਡ ਹੁੰਦਾ ਹੈ';

  @override
  String get setupNavbarStyleQuestion => 'ਹੇਠਲੀ ਬਾਰ ਕਿਹੋ ਜਿਹੀ ਦਿਖਣੀ ਚਾਹੀਦੀ ਹੈ?';

  @override
  String get setupTopNavbarStyleQuestion => 'ਉੱਪਰਲੀ ਬਾਰ ਕਿਹੋ ਜਿਹੀ ਦਿਖਾਈ ਦੇਵੇ?';

  @override
  String get setupSidebarStyleQuestion => 'ਸਾਈਡਬਾਰ ਕਿਹੋ ਜਿਹਾ ਦਿਖਾਈ ਦੇਵੇ?';

  @override
  String get setupNavbarStyleDockHint =>
      'ਹਰ ਟੈਬ ਦੇ ਹੇਠਾਂ ਲੇਬਲ ਵਾਲੀ ਫਲੋਟਿੰਗ ਪਿੱਲ.';

  @override
  String get setupNavbarStyleSplitHint =>
      'ਖੋਜ ਦਾ ਆਪਣਾ ਵੱਖਰਾ ਬਟਨ ਹੁੰਦਾ ਹੈ, ਅਤੇ ਸਕ੍ਰੌਲ ਕਰਨ ਵੇਲੇ ਬਾਰ ਸੁੰਗੜ ਜਾਂਦੀ ਹੈ.';

  @override
  String get setupNavbarStyleStripHint =>
      'ਹੇਠਲੇ ਕਿਨਾਰੇ ਦੇ ਨਾਲ ਪੂਰੀ ਚੌੜਾਈ ਵਾਲੀ ਬਾਰ.';

  @override
  String get setupPickALook => 'ਦਿੱਖ ਚੁਣੋ';

  @override
  String get setupTourMoreHeader =>
      'ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਹੋਰ ਵੀ ਬਹੁਤ ਕੁਝ ਉਡੀਕ ਰਿਹਾ ਹੈ';

  @override
  String get setupTourBulletRequests => 'Seerr ਬੇਨਤੀਆਂ';

  @override
  String get setupTourBulletThemes => 'ਕਸਟਮ ਥੀਮ';

  @override
  String get setupTourBulletDownloads => 'ਆਫਲਾਈਨ ਡਾਊਨਲੋਡ';

  @override
  String get setupTourBulletMore => 'ਅਤੇ ਹੋਰ ਵੀ ਬਹੁਤ ਕੁਝ';

  @override
  String setupStepOf(int current, int total) {
    return '$total ਵਿੱਚੋਂ ਕਦਮ $current';
  }

  @override
  String get setupCurrent => 'ਮੌਜੂਦਾ';

  @override
  String get setupMoonbaseTitle => 'ਆਪਣੇ ਸਰਵਰ ਵਿੱਚ Moonbase ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get setupMoonbaseHint =>
      'ਇੱਕ ਮੁਫਤ ਸਰਵਰ ਪਲੱਗਇਨ ਜੋ Moonfin ਦੀਆਂ ਹੋਰ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਖੋਲ੍ਹਦਾ ਹੈ';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase ਮੁਫਤ ਹੈ ਅਤੇ ਤੁਹਾਡੇ ਸਰਵਰ \'ਤੇ ਚੱਲਦਾ ਹੈ। ਇਸ ਨਾਲ Moonfin ਨੂੰ ਇਹ ਸਹੂਲਤਾਂ ਮਿਲਦੀਆਂ ਹਨ:';

  @override
  String get setupMoonbaseAskAdmin =>
      'ਇਸ ਨੂੰ ਸਿਰਫ ਸਰਵਰ ਐਡਮਿਨ ਹੀ ਇੰਸਟਾਲ ਕਰ ਸਕਦਾ ਹੈ। ਉਨ੍ਹਾਂ ਨੂੰ ਇਹ ਲਿੰਕ ਭੇਜੋ।';

  @override
  String get setupMoonbaseManualSteps =>
      'ਤੁਹਾਡੇ ਸਰਵਰ \'ਤੇ ਇਸ ਨੂੰ ਇੰਸਟਾਲ ਕਰਨ ਲਈ ਕੁਝ ਕਦਮ ਚੁੱਕਣੇ ਪੈਣਗੇ। ਉਹ ਸਾਰੇ ਇਸ ਲਿੰਕ \'ਤੇ ਹਨ।';

  @override
  String get setupMoonbaseInstalling => 'Moonbase ਇੰਸਟਾਲ ਹੋ ਰਿਹਾ ਹੈ...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase ਇੰਸਟਾਲ ਹੋ ਗਿਆ ਹੈ। ਇਹ ਸਰਵਰ ਦੇ ਰੀਸਟਾਰਟ ਹੋਣ \'ਤੇ ਚਾਲੂ ਹੋਵੇਗਾ, ਜਿਸ ਨਾਲ ਇਸ ਵੇਲੇ ਚੱਲ ਰਿਹਾ ਸਭ ਕੁਝ ਰੁਕ ਜਾਵੇਗਾ।';

  @override
  String get setupMoonbaseRestarting =>
      'ਸਰਵਰ ਮੁੜ ਸ਼ੁਰੂ ਹੋ ਰਿਹਾ ਹੈ. ਵਾਪਸ ਆਉਂਦੇ ਹੀ Moonbase ਚਾਲੂ ਹੋ ਜਾਵੇਗਾ.';

  @override
  String get moonbaseFeatureSync => 'ਤੁਹਾਡੇ ਡਿਵਾਈਸਾਂ \'ਤੇ ਸਿੰਕ ਕੀਤੀਆਂ ਸੈਟਿੰਗਾਂ';

  @override
  String get moonbaseFeatureRatings => 'ਵਾਧੂ ਰੇਟਿੰਗਾਂ ਅਤੇ TMDB ਸਮੀਖਿਆਵਾਂ';

  @override
  String get moonbaseFeatureRows => 'ਤੁਹਾਡੀਆਂ ਮਨਪਸੰਦ ਸੂਚੀਆਂ ਤੋਂ ਕਸਟਮ ਕਤਾਰਾਂ';

  @override
  String get moonbaseFeatureGames => 'ਸਿੰਕ ਕੀਤੀਆਂ ਸੇਵ ਫਾਈਲਾਂ ਨਾਲ ਰੈਟਰੋ ਗੇਮਾਂ';

  @override
  String get moonbaseFeatureCalendar =>
      'ਆਉਣ ਵਾਲੇ ਐਪੀਸੋਡਾਂ ਅਤੇ ਫਿਲਮਾਂ ਦਾ ਕੈਲੰਡਰ';

  @override
  String get moonbaseFeatureCollections => 'ਹਰੇਕ ਸੰਗ੍ਰਹਿ ਲਈ ਤੁਹਾਡਾ ਆਪਣਾ ਕ੍ਰਮ';

  @override
  String get moonbaseFeatureMessages => 'ਤੁਹਾਡੇ ਸਰਵਰ ਐਡਮਿਨ ਵੱਲੋਂ ਸੁਨੇਹੇ';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase ਇੰਸਟਾਲ ਨਹੀਂ ਹੋ ਸਕਿਆ। $error';
  }

  @override
  String get setupTvHint =>
      'ਪ੍ਰੀਵਿਊ ਲਈ ਉੱਪਰ ਅਤੇ ਹੇਠਾਂ · ਚੁਣਨ ਲਈ OK · ਛੱਡਣ ਲਈ ਦੋ ਵਾਰ ਪਿੱਛੇ';

  @override
  String get setupNavbarTopHint => 'ਸਕ੍ਰੀਨ ਦੇ ਸਿਖਰ \'ਤੇ ਟੈਬਾਂ.';

  @override
  String get setupNavbarLeftHint => 'ਖੱਬੇ ਪਾਸੇ ਆਈਕਨਾਂ ਦੀ ਇੱਕ ਪਤਲੀ ਪੱਟੀ.';

  @override
  String get setupNavbarBottomHint =>
      'ਹੇਠਲੇ ਕਿਨਾਰੇ \'ਤੇ ਟੈਬਾਂ, ਤੁਹਾਡੇ ਅੰਗੂਠੇ ਦੀ ਆਸਾਨ ਪਹੁੰਚ ਵਿੱਚ.';

  @override
  String get setupMediaBarMoonfinHint =>
      'ਵੱਡਾ ਆਰਟਵਰਕ, ਜਿਸ ਦੇ ਉੱਪਰ ਸਿਰਲੇਖ, ਵੇਰਵੇ ਅਤੇ ਸਾਰ ਹੁੰਦਾ ਹੈ।';

  @override
  String get setupMediaBarMakdHint => 'ਵੱਡੇ ਸਿਰਲੇਖ ਲੋਗੋ ਨਾਲ ਵੱਡਾ ਆਰਟਵਰਕ।';

  @override
  String get setupMediaBarBookshelfHint =>
      'ਸ਼ੈਲਫ ਵਿੱਚ ਕਿਤਾਬਾਂ ਦੇ ਪਾਸਿਆਂ ਵਾਂਗ ਲੱਗੇ ਸਿਰਲੇਖ, ਅਤੇ ਪ੍ਰਮੁੱਖ ਸਿਰਲੇਖ ਦਾ ਕਵਰ ਸਾਹਮਣੇ ਵੱਲ.';

  @override
  String get setupMediaBarGalleryHint =>
      'ਪ੍ਰਮੁੱਖ ਸਿਰਲੇਖ ਵੱਡਾ ਕਰਕੇ ਦਿਖਾਇਆ ਜਾਂਦਾ ਹੈ, ਅਤੇ ਅਗਲੇ ਕੁਝ ਇਸ ਦੇ ਨਾਲ ਕਤਾਰ ਵਿੱਚ ਹੁੰਦੇ ਹਨ.';

  @override
  String get setupMediaBarBannerHint =>
      'ਤੁਹਾਡੀਆਂ ਕਤਾਰਾਂ ਦੇ ਉੱਪਰ ਇੱਕ ਛੋਟਾ ਬੈਨਰ, ਤਾਂ ਜੋ ਸਕ੍ਰੀਨ \'ਤੇ ਹੋਰ ਕਤਾਰਾਂ ਸਮਾ ਸਕਣ.';

  @override
  String get setupMediaBarAyaHint =>
      'ਇੱਕ ਫ੍ਰੇਮ ਵਾਲੇ ਪੈਨਲ ਵਿੱਚ ਪਹਿਲਾਂ ਆਰਟਵਰਕ, ਅਤੇ ਬਿਲਕੁਲ ਹੇਠਾਂ ਤੁਹਾਡੀਆਂ ਕਤਾਰਾਂ.';

  @override
  String get setupMediaBarOffHint =>
      'ਕੋਈ ਫੀਚਰਡ ਖੇਤਰ ਨਹੀਂ। ਹੋਮ ਸਿੱਧਾ ਤੁਹਾਡੀਆਂ ਕਤਾਰਾਂ \'ਤੇ ਖੁੱਲ੍ਹਦਾ ਹੈ।';

  @override
  String get runSetupAgain => 'ਸੈੱਟਅੱਪ ਦੁਬਾਰਾ ਚਲਾਓ';

  @override
  String get serverMessages => 'ਸੁਨੇਹੇ';

  @override
  String get serverMessagesEmpty => 'ਤੁਹਾਡੇ ਸਰਵਰ ਤੋਂ ਅਜੇ ਕੋਈ ਸੁਨੇਹਾ ਨਹੀਂ ਆਇਆ';

  @override
  String get serverMessagesMarkAllRead => 'ਸਭ ਨੂੰ ਪੜ੍ਹੇ ਵਜੋਂ ਮਾਰਕ ਕਰੋ';

  @override
  String get serverMessagesShowButton => 'ਸੁਨੇਹੇ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'ਤੁਹਾਡੇ ਸਰਵਰ ਐਡਮਿਨ ਵੱਲੋਂ ਭੇਜੇ ਗਏ ਸੁਨੇਹਿਆਂ ਲਈ ਮੀਨੂ ਵਿੱਚ ਇੱਕ ਬਟਨ ਸ਼ਾਮਲ ਕਰਦਾ ਹੈ';

  @override
  String get showBookDiscoverTab => 'ਕਿਤਾਬ ਲਾਈਬ੍ਰੇਰੀ ਪੜਚੋਲ ਦਿਖਾਓ';

  @override
  String get showBookDiscoverTabDescription =>
      'ਆਪਣੀਆਂ ਕਿਤਾਬ ਅਤੇ ਆਡੀਓਬੁੱਕ ਲਾਈਬ੍ਰੇਰੀਆਂ ਵਿੱਚ Open Library ਅਤੇ LibriVox ਦੇ ਟਾਈਟਲ ਬ੍ਰਾਊਜ਼ ਕਰੋ';

  @override
  String get bookFoldersAsSeries => 'ਕਿਤਾਬਾਂ ਦੇ ਫੋਲਡਰਾਂ ਨੂੰ ਸੀਰੀਜ਼ ਵਜੋਂ ਮੰਨੋ';

  @override
  String get bookFoldersAsSeriesDescription =>
      'ਵੱਖ-ਵੱਖ ਕਿਤਾਬਾਂ ਦੇ ਮੈਟਾਡੇਟਾ \'ਤੇ ਨਿਰਭਰ ਕਰਨ ਦੀ ਬਜਾਏ, ਕਿਤਾਬਾਂ ਵਾਲੇ ਫੋਲਡਰਾਂ ਨੂੰ ਸੀਰੀਜ਼ ਵਜੋਂ ਮੰਨੋ';

  @override
  String get autoDownloadNewEpisodes => 'ਨਵੇਂ ਐਪੀਸੋਡ ਆਟੋ-ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get autoDownloadStop => 'ਆਟੋ-ਡਾਊਨਲੋਡ ਬੰਦ ਕਰੋ';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਨਵੇਂ ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਕਰਦਾ ਹੈ, ਇੱਕ ਸਮੇਂ ਵੱਧ ਤੋਂ ਵੱਧ $count ਅਣਦੇਖੇ',
      one: 'ਨਵੇਂ ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਕਰਦਾ ਹੈ, ਇੱਕ ਸਮੇਂ ਵੱਧ ਤੋਂ ਵੱਧ 1 ਅਣਦੇਖਿਆ',
      zero: 'ਹਰ ਨਵਾਂ ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਕਰਦਾ ਹੈ',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'ਚਾਲੂ • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'ਟ੍ਰਾਂਸਕੋਡ ਕੀਤੀ ਗੁਣਵੱਤਾ ਸਿਰਫ Moonfin ਖੁੱਲ੍ਹੇ ਹੋਣ \'ਤੇ ਹੀ ਡਾਊਨਲੋਡ ਹੁੰਦੀ ਹੈ. ਮੂਲ ਗੁਣਵੱਤਾ ਬੈਕਗ੍ਰਾਊਂਡ ਵਿੱਚ ਵੀ ਡਾਊਨਲੋਡ ਹੁੰਦੀ ਹੈ.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'ਟ੍ਰਾਂਸਕੋਡ ਕੀਤੇ ਡਾਊਨਲੋਡ ਰੁਕਾਵਟ ਤੋਂ ਬਾਅਦ ਅੱਗੇ ਤੋਂ ਜਾਰੀ ਨਹੀਂ ਰਹਿ ਸਕਦੇ ਅਤੇ ਸ਼ੁਰੂ ਤੋਂ ਮੁੜ ਡਾਊਨਲੋਡ ਹੁੰਦੇ ਹਨ. ਮੂਲ ਗੁਣਵੱਤਾ ਵਾਲੇ ਡਾਊਨਲੋਡ ਜਾਰੀ ਰੱਖੇ ਜਾ ਸਕਦੇ ਹਨ.';

  @override
  String get autoDownloadForegroundOnly =>
      'ਸਿਰਫ Moonfin ਖੁੱਲ੍ਹੇ ਹੋਣ \'ਤੇ ਹੀ ਡਾਊਨਲੋਡ ਹੁੰਦਾ ਹੈ';

  @override
  String get autoDownloadQualityTitle => 'ਆਟੋ-ਡਾਊਨਲੋਡ ਗੁਣਵੱਤਾ';

  @override
  String autoDownloadEnabledFor(String title) {
    return '$title ਲਈ ਆਟੋ-ਡਾਊਨਲੋਡ ਚਾਲੂ ਕੀਤਾ ਗਿਆ';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return '$title ਲਈ ਆਟੋ-ਡਾਊਨਲੋਡ ਬੰਦ ਕੀਤਾ ਗਿਆ';
  }

  @override
  String get smartDownloadsSection => 'ਸਮਾਰਟ ਡਾਊਨਲੋਡ';

  @override
  String get smartDownloadsEnable => 'ਅਗਲੇ ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਕਰੋ';

  @override
  String get smartDownloadsEnableDescription =>
      'ਜਦੋਂ ਤੁਸੀਂ ਕਿਸੇ ਵੀ ਡਿਵਾਈਸ \'ਤੇ ਕੋਈ ਐਪੀਸੋਡ ਦੇਖ ਲੈਂਦੇ ਹੋ, ਤਾਂ Moonfin ਅਗਲੇ ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਕਰ ਲੈਂਦਾ ਹੈ. ਇਸ ਤਰ੍ਹਾਂ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ ਦੇਖਣ ਤੋਂ ਬਾਅਦ ਮਿਟਾ ਦਿੱਤੇ ਜਾਂਦੇ ਹਨ.';

  @override
  String get smartDownloadsKeepReady => 'ਡਾਊਨਲੋਡ ਕਰਕੇ ਰੱਖਣ ਵਾਲੇ ਐਪੀਸੋਡ';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਅਗਲੇ $count ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਰੱਖਦਾ ਹੈ',
      one: 'ਅਗਲਾ ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਰੱਖਦਾ ਹੈ',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'ਪਹਿਲਾਂ ਤੋਂ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ ਤੁਹਾਡੇ ਡਿਵਾਈਸ \'ਤੇ ਰਹਿਣਗੇ. ਨਵੀਂ ਗਿਣਤੀ ਭਵਿੱਖ ਦੇ ਡਾਊਨਲੋਡਾਂ \'ਤੇ ਲਾਗੂ ਹੋਵੇਗੀ.';

  @override
  String get autoDownloadSection => 'ਆਟੋਮੈਟਿਕ ਡਾਊਨਲੋਡ';

  @override
  String get autoDownloadEnable => 'ਆਟੋਮੈਟਿਕ ਡਾਊਨਲੋਡ ਚਾਲੂ ਕਰੋ';

  @override
  String get autoDownloadEnableSubtitle =>
      'ਤੁਹਾਡੀਆਂ ਫਾਲੋ ਕੀਤੀਆਂ ਸੀਰੀਜ਼ ਦੇ ਨਵੇਂ ਐਪੀਸੋਡ ਡਾਊਨਲੋਡ ਕਰਦਾ ਹੈ. ਮੌਜੂਦਾ ਐਪੀਸੋਡ ਅਜੇ ਵੀ ਖੁਦ ਡਾਊਨਲੋਡ ਕੀਤੇ ਜਾ ਸਕਦੇ ਹਨ.';

  @override
  String get autoDownloadKeepUnwatched => 'ਅਣਦੇਖੇ ਐਪੀਸੋਡ ਰੱਖੋ';

  @override
  String get autoDownloadKeepAll => 'ਸਾਰੇ';

  @override
  String get autoDownloadDelete => 'ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ ਮਿਟਾਓ';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'ਫਾਲੋ ਕੀਤੀਆਂ ਸੀਰੀਜ਼ ਲਈ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ ਦੇਖਣ ਤੋਂ ਬਾਅਦ ਕਦੋਂ ਹਟਾਏ ਜਾਣ';

  @override
  String get removeWatchedDownloads => 'ਦੇਖੇ ਹੋਏ ਡਾਊਨਲੋਡ ਹਟਾਓ';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'ਖੁਦ ਡਾਊਨਲੋਡ ਕੀਤੇ ਐਪੀਸੋਡ ਅਤੇ ਫਿਲਮਾਂ ਕਦੋਂ ਹਟਾਈਆਂ ਜਾਣ. ਸਿਰਫ ਇਸ ਨੂੰ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ ਦੇਖੀਆਂ ਗਈਆਂ ਚੀਜ਼ਾਂ ਹੀ ਹਟਾਈਆਂ ਜਾਣਗੀਆਂ';

  @override
  String get removeWatchedAsk => 'ਮੈਨੂੰ ਪੁੱਛੋ';

  @override
  String get deleteFinishedDownloadTitle => 'ਇਹ ਡਾਊਨਲੋਡ ਮਿਟਾਉਣਾ ਹੈ?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'ਤੁਸੀਂ $title ਪੂਰਾ ਦੇਖ ਲਿਆ ਹੈ. ਜਗ੍ਹਾ ਖਾਲੀ ਕਰਨ ਲਈ ਇਸ ਦਾ ਡਾਊਨਲੋਡ ਮਿਟਾਓ, ਜਾਂ ਇਸ ਨੂੰ ਰੱਖੋ ਤਾਂ ਕਿ ਦੁਬਾਰਾ ਨਾ ਪੁੱਛਿਆ ਜਾਵੇ.';
  }

  @override
  String get notNow => 'ਹੁਣ ਨਹੀਂ';

  @override
  String get keepDownloaded => 'ਡਾਊਨਲੋਡ ਰੱਖੋ';

  @override
  String get keepDownloadedSubtitle =>
      'ਦੇਖਣ ਤੋਂ ਬਾਅਦ ਇਸ ਨੂੰ ਕਦੇ ਵੀ ਆਟੋਮੈਟਿਕ ਨਾ ਹਟਾਓ';

  @override
  String get autoDownloadDeleteNever => 'ਕਦੇ ਨਹੀਂ';

  @override
  String get autoDownloadDeleteImmediately => 'ਦੇਖਣ ਤੋਂ ਤੁਰੰਤ ਬਾਅਦ';

  @override
  String get autoDownloadDeleteAfterDay => 'ਦੇਖਣ ਤੋਂ 1 ਦਿਨ ਬਾਅਦ';

  @override
  String get autoDownloadDeleteAfterWeek => 'ਦੇਖਣ ਤੋਂ 1 ਹਫਤੇ ਬਾਅਦ';

  @override
  String get autoDownloadBackgroundRefresh => 'ਬੈਕਗ੍ਰਾਊਂਡ ਵਿੱਚ ਜਾਂਚ ਕਰੋ';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Moonfin ਬੰਦ ਹੋਣ ਦੌਰਾਨ ਸਿਸਟਮ ਨੂੰ ਸਮੇਂ-ਸਮੇਂ \'ਤੇ ਨਵੇਂ ਐਪੀਸੋਡਾਂ ਦੀ ਜਾਂਚ ਕਰਨ ਦੀ ਆਗਿਆ ਦਿਓ';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Moonfin ਲਈ Background App Refresh ਬੰਦ ਹੈ. ਇਸ ਨੂੰ iOS ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਚਾਲੂ ਕਰੋ.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Android ਸੈਟਿੰਗਾਂ ਵਿੱਚ Moonfin ਦੀ ਬੈਕਗ੍ਰਾਊਂਡ ਵਰਤੋਂ \'ਤੇ ਪਾਬੰਦੀ ਹੈ.';

  @override
  String get autoDownloadCheckNow => 'ਹੁਣੇ ਜਾਂਚ ਕਰੋ';

  @override
  String get autoDownloadChecking => 'ਜਾਂਚ ਹੋ ਰਹੀ ਹੈ...';

  @override
  String get autoDownloadNeverChecked => 'ਅਜੇ ਜਾਂਚ ਨਹੀਂ ਹੋਈ';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued ਐਪੀਸੋਡ ਕਤਾਰ ਵਿੱਚ',
      one: '1 ਐਪੀਸੋਡ ਕਤਾਰ ਵਿੱਚ',
      zero: 'ਕੁਝ ਨਵਾਂ ਨਹੀਂ',
    );
    return 'ਆਖਰੀ ਜਾਂਚ $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'ਆਖਰੀ ਜਾਂਚ ($when) ਅਸਫਲ ਰਹੀ: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'ਫਾਲੋ ਕੀਤੀਆਂ ਸੀਰੀਜ਼';

  @override
  String get autoDownloadNoSubscriptions =>
      'ਕੋਈ ਸੀਰੀਜ਼ ਖੋਲ੍ਹੋ ਅਤੇ ਉਸ ਦੇ ਡਾਊਨਲੋਡ ਮੀਨੂ ਵਿੱਚੋਂ \"ਨਵੇਂ ਐਪੀਸੋਡ ਆਟੋ-ਡਾਊਨਲੋਡ ਕਰੋ\" ਚੁਣੋ';

  @override
  String get autoDownloadRemove => 'ਫਾਲੋ ਕਰਨਾ ਬੰਦ ਕਰੋ';

  @override
  String get autoDownloadStorageFull => 'ਲੋੜੀਂਦੀ ਸਟੋਰੇਜ ਨਹੀਂ ਹੈ';

  @override
  String get autoDownloadWaitingForWifi => 'WiFi ਦੀ ਉਡੀਕ ਹੈ';

  @override
  String get downloadNotificationRunning => 'ਡਾਊਨਲੋਡ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ ($done/$total)';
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
      other: 'ਡਾਊਨਲੋਡ ਪੂਰੇ ਹੋਏ',
      one: 'ਡਾਊਨਲੋਡ ਪੂਰਾ ਹੋਇਆ',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name ਆਫਲਾਈਨ ਲਈ ਸੁਰੱਖਿਅਤ ਕੀਤਾ ਗਿਆ';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਆਈਟਮਾਂ ਆਫਲਾਈਨ ਲਈ ਸੁਰੱਖਿਅਤ ਕੀਤੀਆਂ ਗਈਆਂ',
      one: '1 ਆਈਟਮ ਆਫਲਾਈਨ ਲਈ ਸੁਰੱਖਿਅਤ ਕੀਤੀ ਗਈ',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਐਪੀਸੋਡ',
      one: '1 ਐਪੀਸੋਡ',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'ਡਾਊਨਲੋਡ ਅਸਫਲ ਰਿਹਾ';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'ਰਿਮੋਟ ਸੁਨੇਹਾ';

  @override
  String get serverMessagesNotificationReceived => 'ਸੁਨੇਹਾ ਮਿਲਿਆ';

  @override
  String get downloadStorageLimitReached =>
      'ਸਟੋਰੇਜ ਦੀ ਸੀਮਾ ਪੂਰੀ ਹੋ ਗਈ ਹੈ. ਜਗ੍ਹਾ ਖਾਲੀ ਕਰੋ ਜਾਂ ਸੀਮਾ ਵਧਾਓ.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'ਲੋੜੀਂਦੀ ਸਟੋਰੇਜ ਨਹੀਂ ਹੈ: $needed ਚਾਹੀਦੀ ਹੈ, $free ਖਾਲੀ ਹੈ';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'ਨਵੇਂ ਐਪੀਸੋਡਾਂ ਲਈ ਲੋੜੀਂਦੀ ਸਟੋਰੇਜ ਨਹੀਂ ਹੈ';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਐਪੀਸੋਡ ਥਾਂ ਦੀ ਉਡੀਕ ਵਿੱਚ ਹਨ.',
      one: '$name ਲਈ $size ਦੀ ਲੋੜ ਹੈ.',
    );
    return '$_temp0 ਥਾਂ ਖਾਲੀ ਕਰੋ ਜਾਂ ਡਾਊਨਲੋਡ ਸੀਮਾ ਵਧਾਓ.';
  }

  @override
  String get pageTransitions => 'ਪੇਜ ਟ੍ਰਾਂਜ਼ੀਸ਼ਨ';

  @override
  String get pageTransitionsSubtitle =>
      'ਪੇਜਾਂ ਵਿਚਕਾਰ ਜਾਣ ਵੇਲੇ ਫੇਡ ਸਮਾਂ ਐਡਜਸਟ ਕਰਦਾ ਹੈ';

  @override
  String get navigationSpeed => 'ਨੈਵੀਗੇਸ਼ਨ ਗਤੀ';

  @override
  String get navigationSpeedSubtitle =>
      'ਆਈਟਮਾਂ ਅਤੇ ਕਤਾਰਾਂ ਵਿਚਕਾਰ ਫੋਕਸ ਇੰਡੀਕੇਟਰ ਦੀ ਗਤੀ ਐਡਜਸਟ ਕਰਦਾ ਹੈ';

  @override
  String get modernCardsTransitionSpeed => 'ਮਾਡਰਨ ਕਾਰਡ ਟ੍ਰਾਂਜ਼ੀਸ਼ਨ ਗਤੀ';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'ਫੋਕਸ ਕੀਤੇ ਮਾਡਰਨ ਕਾਰਡ ਫੈਲਣ ਵੇਲੇ ਐਨੀਮੇਸ਼ਨ ਦੀ ਗਤੀ ਐਡਜਸਟ ਕਰਦਾ ਹੈ';

  @override
  String get animationSpeedExtraSlow => 'ਬਹੁਤ ਹੌਲੀ';

  @override
  String get animationSpeedSlow => 'ਹੌਲੀ';

  @override
  String get animationSpeedMedium => 'ਦਰਮਿਆਨਾ';

  @override
  String get animationSpeedFast => 'ਤੇਜ਼';

  @override
  String get animationSpeedOff => 'ਬੰਦ';

  @override
  String get pageTransitionFadeNone => 'ਕੋਈ ਫੇਡ ਨਹੀਂ';

  @override
  String get pageTransitionFadeShort => 'ਛੋਟਾ ਫੇਡ';

  @override
  String get pageTransitionFadeMedium => 'ਦਰਮਿਆਨਾ ਫੇਡ';

  @override
  String get pageTransitionFadeLong => 'ਲੰਬਾ ਫੇਡ';

  @override
  String get siriRemoteSwipeSensitivity => 'ਟਚਪੈਡ ਸਵਾਈਪ ਸੰਵੇਦਨਸ਼ੀਲਤਾ';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Siri Remote ਟਚਪੈਡ \'ਤੇ ਹਰ ਸਵਾਈਪ ਨਾਲ ਫੋਕਸ ਕਿੰਨਾ ਅੱਗੇ ਜਾਵੇ';

  @override
  String get appleTvHomeScreen => 'Apple TV ਹੋਮ ਸਕ੍ਰੀਨ';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'ਚੁਣੇ ਜਾਣ \'ਤੇ Apple TV ਹੋਮ ਸਕ੍ਰੀਨ Moonfin ਆਈਕਨ ਦੇ ਉੱਪਰ ਕੀ ਦਿਖਾਵੇ. ਇਹ ਸੈਟਿੰਗ ਸਿਰਫ ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਰਹਿੰਦੀ ਹੈ.';

  @override
  String get topShelfLatestMedia => 'ਨਵੀਨਤਮ ਮੀਡੀਆ';

  @override
  String get topShelfAppBanner => 'Moonfin ਬੈਨਰ';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'ਵੀਡੀਓ ਨੂੰ Dynamic Island ਤੋਂ ਦੂਰ ਰੱਖੋ';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'ਲੈਂਡਸਕੇਪ ਮੋਡ ਵਿੱਚ ਕੈਮਰਾ ਹਿੱਸਾ ਸਕ੍ਰੀਨ ਦੇ ਇੱਕ ਕਿਨਾਰੇ ਨੂੰ ਢੱਕ ਲੈਂਦਾ ਹੈ. ਇਹ ਤਸਵੀਰ ਨੂੰ ਉਸ ਤੋਂ ਦੂਰ ਰੱਖਦਾ ਹੈ, ਜਿਸ ਦਾ ਅਸਰ ਸਿਰਫ ਉੱਥੋਂ ਤੱਕ ਪਹੁੰਚਣ ਵਾਲੇ ਚੌੜੇ ਵੀਡੀਓ \'ਤੇ ਹੀ ਪੈਂਦਾ ਹੈ.';

  @override
  String get bottomNavbarStyle => 'ਹੇਠਲੀ ਬਾਰ ਦਾ ਸਟਾਈਲ';

  @override
  String get bottomNavbarStyleDock => 'ਡੌਕ';

  @override
  String get bottomNavbarStyleSplit => 'ਸਪਲਿਟ';

  @override
  String get bottomNavbarStyleStrip => 'ਸਟ੍ਰਿਪ';

  @override
  String get bottomNavbarTabs => 'ਹੇਠਲੀ ਬਾਰ ਟੈਬਾਂ';

  @override
  String get bottomNavbarTabsDescription =>
      'ਹੋਮ ਅਤੇ ਤੁਸੀਂ ਵਿਚਕਾਰ ਵੱਧ ਤੋਂ ਵੱਧ 3 ਟੈਬਾਂ ਪਿੰਨ ਕਰੋ. ਬਾਕੀ ਸਭ ਕੁਝ ਹੇਠਲੇ ਨੈਵਬਾਰ ਹੱਬ ਵਿੱਚ ਮਿਲਦਾ ਹੈ.';

  @override
  String get bottomNavbarTabsAutomatic => 'ਆਟੋਮੈਟਿਕ';

  @override
  String get bottomNavbarTabsPinned => 'ਪਿੰਨ ਕੀਤੀਆਂ';

  @override
  String get bottomNavbarTabsAvailable => 'ਉਪਲਬਧ ਹੈ';

  @override
  String get bottomNavbarTabsReset => 'ਆਟੋਮੈਟਿਕ \'ਤੇ ਰੀਸੈੱਟ ਕਰੋ';

  @override
  String get bottomNavbarTabsLimit =>
      'ਤੁਸੀਂ ਵੱਧ ਤੋਂ ਵੱਧ 3 ਟੈਬਾਂ ਪਿੰਨ ਕਰ ਸਕਦੇ ਹੋ. ਦੂਜੀ ਪਿੰਨ ਕਰਨ ਲਈ ਇੱਕ ਹਟਾਓ.';

  @override
  String get bottomNavbarTabTurnedOff => 'ਬਟਨਾਂ ਹੇਠਾਂ ਬੰਦ ਹੈ';

  @override
  String get bottomNavbarSplitSearchNote =>
      'ਸਪਲਿਟ ਸਟਾਈਲ ਵਿੱਚ, ਖੋਜ ਦਾ ਹਮੇਸ਼ਾ ਆਪਣਾ ਵੱਖਰਾ ਬਟਨ ਹੁੰਦਾ ਹੈ.';

  @override
  String get bottomNavbarButtonsNote =>
      'ਇਹ ਤੈਅ ਕਰਦੇ ਹਨ ਕਿ ਹੇਠਲੇ ਨੈਵਬਾਰ ਹੱਬ ਵਿੱਚ ਕੀ ਦਿਖੇਗਾ ਅਤੇ ਤੁਸੀਂ ਹੇਠਲੀ ਬਾਰ \'ਤੇ ਕਿਹੜੀਆਂ ਟੈਬਾਂ ਪਿੰਨ ਕਰ ਸਕਦੇ ਹੋ. ਜੋ ਟੈਬਾਂ ਪਹਿਲਾਂ ਹੀ ਬਾਰ \'ਤੇ ਹਨ, ਉਹ ਇੱਥੇ ਸੂਚੀਬੱਧ ਨਹੀਂ ਹਨ.';

  @override
  String get navYou => 'ਤੁਸੀਂ';

  @override
  String get cinemaSkipPrerolls => 'ਸਿਨੇਮਾ ਮੋਡ ਛੱਡਣ ਦਾ ਬਟਨ';

  @override
  String get cinemaSkipPrerollsDescription =>
      'ਸਿਨੇਮਾ ਮੋਡ ਟ੍ਰੇਲਰਾਂ, ਇਸ਼ਤਿਹਾਰਾਂ ਅਤੇ ਹੋਰ ਪ੍ਰੀ-ਰੋਲ ਦੌਰਾਨ ਛੱਡੋ ਬਟਨ ਦਿਖਾਓ.';

  @override
  String get detailsPage => 'ਵੇਰਵਾ ਪੰਨਾ';

  @override
  String get storageAndDownloads => 'ਸਟੋਰੇਜ ਅਤੇ ਡਾਊਨਲੋਡ';

  @override
  String get integrations => 'ਏਕੀਕਰਣ';

  @override
  String get settingsSync => 'ਸੈਟਿੰਗਾਂ ਸਿੰਕ';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase ਪਲੱਗਇਨ ਸਿੰਕ ਅਤੇ ਕਸਟਮਾਈਜ਼ੇਸ਼ਨ ਪ੍ਰੋਫਾਈਲ';

  @override
  String get navigationBar => 'ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ';

  @override
  String get homeRows => 'ਕਤਾਰਾਂ';

  @override
  String get arrangeRows => 'ਕਤਾਰਾਂ ਵਿਵਸਥਿਤ ਕਰੋ';

  @override
  String get arrangeRowsSubtitle =>
      'ਕਤਾਰਾਂ ਚਾਲੂ ਅਤੇ ਬੰਦ ਕਰੋ ਅਤੇ ਖੱਬੇ ਤੇ ਸੱਜੇ ਨਾਲ ਹਿਲਾਓ';

  @override
  String get homeRowsSubtitle =>
      'ਕਤਾਰਾਂ ਚਾਲੂ ਜਾਂ ਬੰਦ ਕਰੋ ਅਤੇ ਉਨ੍ਹਾਂ ਦਾ ਕ੍ਰਮ ਬਦਲੋ';

  @override
  String get rowOptions => 'ਕਤਾਰ ਵਿਕਲਪ';

  @override
  String get rowOptionsSubtitle => 'ਹਰੇਕ ਕਤਾਰ ਲਈ ਕ੍ਰਮ ਅਤੇ ਸਮੱਗਰੀ';

  @override
  String get imageTypePerRow => 'ਹਰ ਕਤਾਰ ਲਈ ਤਸਵੀਰ ਦੀ ਕਿਸਮ';

  @override
  String get externalSources => 'ਬਾਹਰੀ ਸਰੋਤ';

  @override
  String get qualityAndDecoding => 'ਗੁਣਵੱਤਾ ਅਤੇ ਡੀਕੋਡਿੰਗ';

  @override
  String get qualityAndDecodingSubtitle =>
      'ਬਿਟਰੇਟ, ਰੈਜ਼ੋਲਿਊਸ਼ਨ, ਡੀਕੋਡਿੰਗ, HDR, ਅਤੇ Dolby Vision';

  @override
  String get skippingAndAutoplay => 'ਸਕਿੱਪ ਅਤੇ ਆਟੋਪਲੇਅ';

  @override
  String get advancedPlayback => 'ਉੱਨਤ ਪਲੇਬੈਕ';

  @override
  String get advancedPlaybackSubtitle => 'ਪਲੇਅਰ ਰੂਟਿੰਗ, ਬਾਹਰੀ ਪਲੇਅਰ, ਅਤੇ mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'ਬਾਹਰੀ ਪਲੇਅਰ ਵਿੱਚ ਖੋਲ੍ਹੋ';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'ਟ੍ਰਾਂਸਕੋਡ ਸਟ੍ਰੀਮ: ਉੱਚ ਗੁਣਵੱਤਾ (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'ਟ੍ਰਾਂਸਕੋਡ ਸਟ੍ਰੀਮ: ਮੱਧਮ ਗੁਣਵੱਤਾ (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'ਟ੍ਰਾਂਸਕੋਡ ਸਟ੍ਰੀਮ: ਘੱਟ ਗੁਣਵੱਤਾ (480p)';

  @override
  String get settingsAccountSubtitle =>
      'ਸਾਈਨ ਇਨ, PIN ਕੋਡ, ਕਿਡਜ਼ ਮੋਡ, ਮਾਪਿਆਂ ਦੇ ਨਿਯੰਤਰਣ ਅਤੇ ਸੈਟਿੰਗਾਂ ਸਿੰਕ';

  @override
  String get settingsGeneralSubtitle => 'ਭਾਸ਼ਾ, ਘੜੀ, ਇਨਪੁੱਟ ਅਤੇ ਕਾਰਗੁਜ਼ਾਰੀ';

  @override
  String get settingsAppearanceSubtitle =>
      'ਨੈਵੀਗੇਸ਼ਨ, ਹੋਮ ਸਕ੍ਰੀਨ, ਲਾਈਬ੍ਰੇਰੀਆਂ, ਵੇਰਵਿਆਂ ਦਾ ਪੰਨਾ ਅਤੇ ਥੀਮ';

  @override
  String get settingsHomeScreenSubtitle =>
      'ਕਤਾਰਾਂ, ਮੀਡੀਆ ਬਾਰ, ਦਿੱਖ ਅਤੇ ਬਾਹਰੀ ਸਰੋਤ';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'ਲਾਈਬ੍ਰੇਰੀ ਦੀ ਦਿੱਖ, ਕ੍ਰਮ ਅਤੇ ਲਾਈਬ੍ਰੇਰੀ ਪੰਨੇ';

  @override
  String get settingsDetailsPageSubtitle =>
      'ਲੇਆਊਟ, ਬਟਨ, ਸੈਕਸ਼ਨ, ਰੇਟਿੰਗਾਂ ਅਤੇ ਥੀਮ ਸੰਗੀਤ';

  @override
  String get settingsPlaybackSubtitle =>
      'ਪਲੇਅਰ, ਗੁਣਵੱਤਾ, ਆਡੀਓ, ਸਬਟਾਈਟਲ, ਸਕਿੱਪਿੰਗ, ਅਤੇ ਵਾਚ ਪਾਰਟੀਆਂ';

  @override
  String get settingsStorageSubtitle =>
      'ਡਾਊਨਲੋਡ, ਸਟੋਰੇਜ ਟਿਕਾਣਾ, ਅਤੇ ਤਸਵੀਰ ਕੈਸ਼';

  @override
  String get settingsServicesSubtitle => 'Seerr ਅਤੇ ਪ੍ਰਾਪਤੀ ਬੈਜ';

  @override
  String get settingsSignInSection => 'ਸਾਈਨ ਇਨ';

  @override
  String get settingsFamilySection => 'ਪਰਿਵਾਰ';

  @override
  String get settingsServersSection => 'ਸਰਵਰ';

  @override
  String get settingsLanguageSection => 'ਭਾਸ਼ਾ';

  @override
  String get settingsInputSection => 'ਇਨਪੁੱਟ';

  @override
  String get settingsMotionSection => 'ਮੋਸ਼ਨ';

  @override
  String get settingsContentsSection => 'ਸਮੱਗਰੀ';

  @override
  String get settingsLooksSection => 'ਦਿੱਖ';

  @override
  String get settingsAudioAndSubtitlesSection => 'ਆਡੀਓ ਅਤੇ ਸਬਟਾਈਟਲ';

  @override
  String get settingsSkippingAndQueueSection => 'ਸਕਿੱਪ ਅਤੇ ਕਤਾਰ';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay ਸਮਰਥਿਤ';

  @override
  String get settingsAdvancedSection => 'ਉੱਨਤ';

  @override
  String get settingsDecodingAndRenderingSection => 'ਡੀਕੋਡਿੰਗ ਅਤੇ ਰੈਂਡਰਿੰਗ';

  @override
  String get settingsAudioStreamSection => 'ਆਡੀਓ ਸਟ੍ਰੀਮ';

  @override
  String get settingsAudioOutputSection => 'ਆਡੀਓ ਆਊਟਪੁੱਟ';

  @override
  String get settingsPassthroughSettingsSection => 'ਪਾਸਥਰੂ ਸੈਟਿੰਗਾਂ';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr ਹੋਮ ਪੇਜ ਕਤਾਰਾਂ';

  @override
  String get settingsSavedCustomHomeRowsSection => 'ਸੁਰੱਖਿਅਤ ਕਸਟਮ ਹੋਮ ਕਤਾਰਾਂ';

  @override
  String get settingsRewatchSection => 'ਮੁੜ ਦੇਖੋ';

  @override
  String get favoritesSwitchViewSection => 'ਵਿਊ ਬਦਲੋ';

  @override
  String get playerSettingsSubtitle =>
      'ਕੰਟਰੋਲ, ਸੀਕਿੰਗ, ਪਲੇਅਰ ਬਟਨ ਅਤੇ ਟ੍ਰਿਕ ਪਲੇਅ';

  @override
  String get siloPasswordChangeTitle => 'ਨਵਾਂ ਪਾਸਵਰਡ ਚੁਣੋ';

  @override
  String get siloPasswordChangeMessage =>
      'ਇਸ ਖਾਤੇ ਦਾ ਅਸਥਾਈ ਪਾਸਵਰਡ ਹੈ. ਸਾਈਨ ਇਨ ਪੂਰਾ ਕਰਨ ਲਈ ਨਵਾਂ ਪਾਸਵਰਡ ਚੁਣੋ.';

  @override
  String get siloPasswordChangeNew => 'ਨਵਾਂ ਪਾਸਵਰਡ';

  @override
  String get siloPasswordChangeConfirm => 'ਨਵੇਂ ਪਾਸਵਰਡ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get siloPasswordChangeSubmit => 'ਪਾਸਵਰਡ ਬਦਲੋ';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ਘੱਟੋ-ਘੱਟ $count ਅੱਖਰ ਵਰਤੋ',
      one: 'ਘੱਟੋ-ਘੱਟ 1 ਅੱਖਰ ਵਰਤੋ',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'ਇਹ ਪਾਸਵਰਡ ਬਹੁਤ ਲੰਬਾ ਹੈ';

  @override
  String get siloPasswordChangeMismatch => 'ਪਾਸਵਰਡ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'ਅਸਥਾਈ ਪਾਸਵਰਡ ਤੋਂ ਵੱਖਰਾ ਪਾਸਵਰਡ ਚੁਣੋ';

  @override
  String get siloPasswordChangeFailed =>
      'ਪਾਸਵਰਡ ਨਹੀਂ ਬਦਲਿਆ ਜਾ ਸਕਿਆ. ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get siloPasswordChangeUnavailable =>
      'ਇਸ ਖਾਤੇ ਦਾ ਅਸਥਾਈ ਪਾਸਵਰਡ ਹੈ, ਅਤੇ ਇਹ ਸਰਵਰ ਇਸ ਨੂੰ ਇੱਥੇ ਬਦਲਣ ਦੀ ਇਜਾਜ਼ਤ ਨਹੀਂ ਦਿੰਦਾ. ਇਸ ਨੂੰ Silo ਦੀ ਵੈੱਬ ਐਪ ਵਿੱਚ ਬਦਲੋ, ਫਿਰ ਦੁਬਾਰਾ ਸਾਈਨ ਇਨ ਕਰੋ.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'ਤੁਹਾਡਾ ਪਾਸਵਰਡ ਬਦਲ ਦਿੱਤਾ ਗਿਆ ਹੈ. ਨਵੇਂ ਪਾਸਵਰਡ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ.';

  @override
  String get siloServerRowSubtitle => 'ਤੁਹਾਡੇ ਸਰਵਰ ਤੋਂ';

  @override
  String get playlistSortReleaseDate => 'ਰਿਹਾਈ ਤਾਰੀਖ';

  @override
  String get playlistSortCriticRating => 'ਆਲੋਚਕ ਰੇਟਿੰਗ';

  @override
  String get playlistSortRuntime => 'ਰਨਟਾਈਮ';

  @override
  String get playlistSortLastPlayed => 'ਆਖਰੀ ਵਾਰ ਖੇਡਿਆ ਗਿਆ';

  @override
  String get playlistSortPlayCount => 'ਚੱਲਣ ਦੀ ਗਿਣਤੀ';

  @override
  String get playlistSortRandom => 'ਬੇਤਰਤੀਬ';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਕਿਰਿਆਸ਼ੀਲ',
      one: '1 ਕਿਰਿਆਸ਼ੀਲ',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'ਕੋਈ ਟ੍ਰੈਕ ਕਿਰਿਆਸ਼ੀਲ ਫਿਲਟਰਾਂ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ';

  @override
  String get librarySortPlaylistOrder => 'ਪਲੇਲਿਸਟ ਕ੍ਰਮ';

  @override
  String get librarySortDateAdded => 'ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ';

  @override
  String get librarySortDateEpisodeAdded => 'ਐਪੀਸੋਡ ਸ਼ਾਮਲ ਕਰਨ ਦੀ ਮਿਤੀ';

  @override
  String get librarySortParentalRating => 'ਮਾਪਿਆਂ ਦੀ ਰੇਟਿੰਗ';

  @override
  String get librarySortMyRating => 'ਮੇਰੀ ਰੇਟਿੰਗ';

  @override
  String get librarySortAlbumArtist => 'ਐਲਬਮ ਕਲਾਕਾਰ';

  @override
  String get librarySortAlbum => 'ਐਲਬਮ';

  @override
  String get librarySortArtist => 'ਕਲਾਕਾਰ';

  @override
  String get librarySortTrackNumber => 'ਟ੍ਰੈਕ ਨੰਬਰ';

  @override
  String get librarySortGenre => 'ਸ਼ੈਲੀ';

  @override
  String get librarySortFoldersFirst => 'ਫੋਲਡਰ ਪਹਿਲਾਂ';

  @override
  String get librarySortLength => 'ਲੰਬਾਈ';

  @override
  String get homeScreenBackdrop => 'ਹੋਮ ਸਕ੍ਰੀਨ ਬੈਕਡ੍ਰੌਪ';

  @override
  String get homeScreenBackdropFullScreen => 'ਪੂਰੀ ਸਕ੍ਰੀਨ';

  @override
  String get homeScreenBackdropCorner => 'ਕੋਨਾ';

  @override
  String get homeScreenBackdropTop => 'ਉੱਪਰ';

  @override
  String get detailsScreenBackdrop => 'ਵੇਰਵੇ ਸਕ੍ਰੀਨ ਬੈਕਡ੍ਰੌਪ';

  @override
  String get shuffleBackdrops => 'ਬੈਕਡ੍ਰੌਪ ਸ਼ਫਲ ਕਰੋ';

  @override
  String get shuffleBackdropsDescription =>
      'ਬੈਕਡ੍ਰੌਪ ਸਰਵਰ ਜਾਂ ਬੇਤਰਤੀਬ ਕ੍ਰਮ ਵਿੱਚ ਦਿਖਾਓ';

  @override
  String get backdropDuration => 'ਬੈਕਡ੍ਰੌਪ ਮਿਆਦ';

  @override
  String get detailsBackdropSize => 'ਬੈਕਡ੍ਰੌਪ ਆਕਾਰ';

  @override
  String get detailsBackdropFullScreen => 'ਪੂਰੀ ਸਕ੍ਰੀਨ';

  @override
  String get detailsBackdropFit => 'ਫਿੱਟ';

  @override
  String get libraryBackdrops => 'ਲਾਈਬ੍ਰੇਰੀ ਬੈਕਡ੍ਰੌਪ';

  @override
  String get playbackInfoChannel => 'ਚੈਨਲ';

  @override
  String get playbackInfoProgram => 'ਪ੍ਰੋਗਰਾਮ';

  @override
  String get playbackInfoWhy => 'ਕਿਉਂ';

  @override
  String get playbackInfoServerCompatibilityCheck => 'ਸਰਵਰ ਅਨੁਕੂਲਤਾ ਜਾਂਚ';

  @override
  String get playbackInfoBitrateUnavailable => 'ਬਿਟਰੇਟ ਉਪਲਬਧ ਨਹੀਂ';

  @override
  String get playbackInfoQualityLimit => 'ਗੁਣਵੱਤਾ ਸੀਮਾ';

  @override
  String get playbackInfoFrameRate => 'ਫਰੇਮ ਰੇਟ';

  @override
  String get playbackInfoDelivery => 'ਡਿਲੀਵਰੀ';

  @override
  String get playbackInfoFile => 'ਫਾਈਲ';

  @override
  String get playbackInfoTechnical => 'ਤਕਨੀਕੀ';

  @override
  String get playbackInfoDevice => 'ਡਿਵਾਈਸ';

  @override
  String get playbackInfoAudioRoute => 'ਆਡੀਓ ਰੂਟ';

  @override
  String get playbackInfoSurround51 => '5.1 ਸਰਾਊਂਡ';

  @override
  String get playbackInfoSurround71 => '7.1 ਸਰਾਊਂਡ';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count ਚੈਨਲ';
  }

  @override
  String get playbackInfoBurnedIn => 'ਸਰਵਰ ਵੱਲੋਂ ਵੀਡੀਓ ਵਿੱਚ ਸ਼ਾਮਲ';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (ਮੂਲ $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value ($source ਤੋਂ ਬਦਲਿਆ ਗਿਆ)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, $source ਤੋਂ ਬਦਲਿਆ ਗਿਆ)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'ਅਸਲੀ ਫਾਈਲ ਜਿਵੇਂ ਦੀ ਤਿਵੇਂ ਚੱਲ ਰਹੀ ਹੈ.';

  @override
  String get playbackInfoNoteDirectStream =>
      'ਸਰਵਰ ਫਾਈਲ ਨੂੰ ਬਿਨਾਂ ਕਨਵਰਟ ਕੀਤੇ ਰੀਪੈਕੇਜ ਕਰ ਰਿਹਾ ਹੈ.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'ਸਰਵਰ ਚੈਨਲ ਨੂੰ ਬਿਨਾਂ ਬਦਲੇ ਅੱਗੇ ਭੇਜ ਰਿਹਾ ਹੈ.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'ਸਟ੍ਰੀਮ ਹੈਡਰ';

  @override
  String get playbackInfoRateSourceMeasured => 'ਮਾਪਿਆ ਗਿਆ';

  @override
  String get playbackInfoRateSourceServer => 'ਸਰਵਰ';

  @override
  String get playbackInfoServerFrameRate => 'ਸਰਵਰ ਫਰੇਮ ਰੇਟ';

  @override
  String get playbackInfoScan => 'ਸਕੈਨ';

  @override
  String get playbackInfoProgressive => 'ਪ੍ਰੋਗ੍ਰੈਸਿਵ';

  @override
  String get playbackInfoInterlaced => 'ਇੰਟਰਲੇਸਡ';

  @override
  String get playbackInfoRepeatedFields => 'ਟੈਲੀਸੀਨਡ (ਦੁਹਰਾਏ ਗਏ ਫੀਲਡ)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI ਆਉਟਪੁੱਟ';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'ਰੇਟ ਸੁਧਾਰ';

  @override
  String get playbackInfoAudioOutput => 'ਆਊਟਪੁੱਟ';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'ਪਾਸਥਰੂ ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'ਡੀਕੋਡ ਕੀਤਾ ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'ਸਰਵਰ ਵੀਡੀਓ ਨੂੰ ਕਨਵਰਟ ਕਰ ਰਿਹਾ ਹੈ ਤਾਂ ਜੋ ਇਹ ਡਿਵਾਈਸ ਇਸ ਨੂੰ ਚਲਾ ਸਕੇ.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'ਸਰਵਰ ਆਡੀਓ ਨੂੰ ਕਨਵਰਟ ਕਰ ਰਿਹਾ ਹੈ ਤਾਂ ਜੋ ਇਹ ਡਿਵਾਈਸ ਇਸ ਨੂੰ ਚਲਾ ਸਕੇ.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'ਸਰਵਰ ਵੀਡੀਓ ਅਤੇ ਆਡੀਓ ਨੂੰ ਕਨਵਰਟ ਕਰ ਰਿਹਾ ਹੈ ਤਾਂ ਜੋ ਇਹ ਡਿਵਾਈਸ ਇਨ੍ਹਾਂ ਨੂੰ ਚਲਾ ਸਕੇ.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'ਸਰਵਰ ਇਸ ਫਾਈਲ ਨੂੰ ਕਨਵਰਟ ਕਰ ਰਿਹਾ ਹੈ ਤਾਂ ਜੋ ਇਹ ਡਿਵਾਈਸ ਇਸ ਨੂੰ ਚਲਾ ਸਕੇ.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਦੇ ਅੰਦਰ ਰੱਖਣ ਲਈ ਸਰਵਰ ਵੀਡੀਓ ਨੂੰ ਬਦਲ ਰਿਹਾ ਹੈ।';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਦੇ ਅੰਦਰ ਰੱਖਣ ਲਈ ਸਰਵਰ ਆਡੀਓ ਨੂੰ ਬਦਲ ਰਿਹਾ ਹੈ।';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਦੇ ਅੰਦਰ ਰੱਖਣ ਲਈ ਸਰਵਰ ਵੀਡੀਓ ਅਤੇ ਆਡੀਓ ਨੂੰ ਬਦਲ ਰਿਹਾ ਹੈ।';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਦੇ ਅੰਦਰ ਰੱਖਣ ਲਈ ਸਰਵਰ ਇਸ ਫਾਈਲ ਨੂੰ ਬਦਲ ਰਿਹਾ ਹੈ।';

  @override
  String get playbackInfoNoteOffline => 'ਡਾਊਨਲੋਡ ਕੀਤੀ ਕਾਪੀ ਚੱਲ ਰਹੀ ਹੈ.';

  @override
  String get playbackInfoWhyForced =>
      'ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਟ੍ਰਾਂਸਕੋਡਿੰਗ ਲਾਜ਼ਮੀ ਕੀਤੀ ਗਈ ਹੈ';

  @override
  String get playbackInfoWhyBitrate => 'ਬਿਟਰੇਟ ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਤੋਂ ਵੱਧ ਹੈ';

  @override
  String get playbackInfoWhyContainer =>
      'ਇਹ ਡਿਵਾਈਸ ਇਸ ਫਾਈਲ ਕਿਸਮ ਨੂੰ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';

  @override
  String get playbackInfoWhyVideo =>
      'ਇਹ ਡਿਵਾਈਸ ਇਸ ਵੀਡੀਓ ਫਾਰਮੈਟ ਨੂੰ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';

  @override
  String get playbackInfoWhyHdr => 'ਇਹ ਡਿਵਾਈਸ ਇਹ HDR ਫਾਰਮੈਟ ਨਹੀਂ ਦਿਖਾ ਸਕਦਾ';

  @override
  String get playbackInfoWhyAudio =>
      'ਇਹ ਡਿਵਾਈਸ ਇਸ ਆਡੀਓ ਫਾਰਮੈਟ ਨੂੰ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';

  @override
  String get playbackInfoWhySubtitles =>
      'ਸਬਟਾਈਟਲ ਵੀਡੀਓ ਵਿੱਚ ਬਰਨ ਕੀਤੇ ਜਾ ਰਹੇ ਹਨ';

  @override
  String get playbackInfoWhyOther => 'ਫਾਈਲ ਨੂੰ ਸਿੱਧਾ ਨਹੀਂ ਚਲਾਇਆ ਜਾ ਸਕਿਆ';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate, $limit ਦੀ ਸਟ੍ਰੀਮਿੰਗ ਸੀਮਾ ਤੋਂ ਵੱਧ ਹੈ';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'ਇਹ ਡਿਵਾਈਸ $container ਫਾਈਲਾਂ ਨਹੀਂ ਖੋਲ੍ਹ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'ਇਹ ਡਿਵਾਈਸ $codec ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'ਸਰਵਰ ਇਸ ਸਟ੍ਰੀਮ ਦੇ $codec ਪ੍ਰੋਫਾਈਲ ਦੀ ਪੁਸ਼ਟੀ ਨਹੀਂ ਕਰ ਸਕਿਆ.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'ਇਹ ਡਿਵਾਈਸ $codec $profile ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'ਇਹ ਡਿਵਾਈਸ $codec ਲੈਵਲ $level ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'ਇਹ ਡਿਵਾਈਸ $bits-ਬਿੱਟ ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'ਇਹ ਡਿਵਾਈਸ $resolution ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'ਇਹ ਡਿਵਾਈਸ $fps fps ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'ਇਹ ਡਿਵਾਈਸ ਇੰਟਰਲੇਸਡ ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';

  @override
  String get playbackInfoWhyAnamorphic =>
      'ਇਹ ਡਿਵਾਈਸ ਐਨਾਮੋਰਫਿਕ ਵੀਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'ਇਹ ਡਿਵਾਈਸ $range ਨਹੀਂ ਦਿਖਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'ਇਹ ਡਿਵਾਈਸ $format ਆਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'ਇਹ ਡਿਵਾਈਸ $fullFormat ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'ਇਹ ਡਿਵਾਈਸ $channels ਆਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'ਇਹ ਡਿਵਾਈਸ $rate kHz ਆਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'ਇਹ ਡਿਵਾਈਸ $bits-ਬਿੱਟ ਆਡੀਓ ਨਹੀਂ ਚਲਾ ਸਕਦਾ';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'ਆਡੀਓ ਟਰੈਕ ਇੱਕ ਵੱਖਰੀ ਫਾਈਲ ਵਿੱਚ ਹੈ';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'ਇਹ ਡਿਵਾਈਸ ਸਿਰਫ ਪਹਿਲਾ ਆਡੀਓ ਟਰੈਕ ਹੀ ਚਲਾ ਸਕਦਾ ਹੈ';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format ਸਬਟਾਈਟਲ ਵੀਡੀਓ ਵਿੱਚ ਸਥਾਈ ਤੌਰ \'ਤੇ ਜੋੜੇ ਜਾ ਰਹੇ ਹਨ';
  }

  @override
  String get playbackInfoDroppedFrames => 'ਛੱਡੇ ਗਏ ਫਰੇਮ';

  @override
  String get playFromServer => 'ਸਰਵਰ ਤੋਂ ਚਲਾਓ';

  @override
  String get settingsApplePlayerUi => 'ਵੀਡੀਓ ਪਲੇਅਰ';

  @override
  String get settingsApplePlayerUiStandard => 'ਸਟੈਂਡਰਡ';

  @override
  String get settingsApplePlayerUiNative => 'ਨੇਟਿਵ Apple ਸਟਾਈਲ';

  @override
  String get playerTransportPosition => 'ਪਲੇਅ ਬਟਨ';

  @override
  String get playerTransportPositionDescription =>
      'ਪਲੇਅ, ਸਕਿੱਪ ਅਤੇ ਸੀਕ ਬਟਨਾਂ ਨੂੰ ਵੀਡੀਓ ਦੇ ਵਿਚਕਾਰ ਜਾਂ ਹੇਠਲੀ ਬਾਰ ਵਿੱਚ ਦਿਖਾਓ';

  @override
  String get playerTransportOnScreen => 'ਸਕ੍ਰੀਨ \'ਤੇ';

  @override
  String get playerTransportDocked => 'ਡੌਕ ਕੀਤਾ';

  @override
  String get incompleteRecording => 'ਅਧੂਰਾ';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$expected ਵਿੱਚੋਂ $recorded ਮਿੰਟ';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'ਪੂਰਾ ਪ੍ਰਸਾਰਣ $dateTime ਲਈ ਤੈਅ ਹੈ';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'ਪੂਰੀ ਕਾਪੀ $dateTime ਨੂੰ ਰਿਕਾਰਡ ਹੋਈ';
  }

  @override
  String get noCompleteShowingFound => 'ਕੋਈ ਪੂਰਾ ਪ੍ਰਸਾਰਣ ਨਹੀਂ ਮਿਲਿਆ';

  @override
  String get keepAsComplete => 'ਮੁਕੰਮਲ ਵਜੋਂ ਰੱਖੋ';

  @override
  String get keptAsComplete => 'ਮੁਕੰਮਲ ਵਜੋਂ ਮਾਰਕ ਕੀਤਾ ਗਿਆ';

  @override
  String get unableToKeepAsComplete => 'ਪੂਰਾ ਵਜੋਂ ਮਾਰਕ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ';

  @override
  String recordPromptTitle(String name) {
    return '$name ਰਿਕਾਰਡ ਕਰੋ';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'ਇਹ ਪ੍ਰਸਾਰਣ $minutes ਮਿੰਟ ਪਹਿਲਾਂ ਸ਼ੁਰੂ ਹੋ ਗਿਆ ਸੀ, ਇਸ ਲਈ ਰਿਕਾਰਡਿੰਗ ਵਿੱਚ ਸ਼ੁਰੂਆਤ ਛੁੱਟ ਜਾਵੇਗੀ.',
      one: 'ਇਹ ਪ੍ਰਸਾਰਣ 1 ਮਿੰਟ ਪਹਿਲਾਂ ਸ਼ੁਰੂ ਹੋ ਗਿਆ ਸੀ, ਇਸ ਲਈ ਰਿਕਾਰਡਿੰਗ ਵਿੱਚ ਸ਼ੁਰੂਆਤ ਛੁੱਟ ਜਾਵੇਗੀ.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'ਕੀ ਪੂਰੀ ਰਿਕਾਰਡਿੰਗ ਲਈ ਆਉਣ ਵਾਲਾ ਪ੍ਰਸਾਰਣ ਵੀ ਰਿਕਾਰਡ ਕਰਨਾ ਹੈ?';

  @override
  String get recordPromptSearchLater =>
      'ਪੂਰੀ ਰਿਕਾਰਡਿੰਗ ਲਈ, ਕੋਈ ਆਉਣ ਵਾਲਾ ਪ੍ਰਸਾਰਣ ਮਿਲਣ \'ਤੇ ਕੀ ਉਸ ਨੂੰ ਵੀ ਆਪਣੇ-ਆਪ ਰਿਕਾਰਡ ਕੀਤਾ ਜਾਵੇ?';

  @override
  String get recordPromptNow => 'ਹੁਣ';

  @override
  String get recordPromptLater => 'ਆਉਣ ਵਾਲਾ ਪ੍ਰਸਾਰਣ';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ਮਿੰਟ ਪਹਿਲਾਂ ਹੀ ਪ੍ਰਸਾਰਿਤ ਹੋ ਚੁੱਕੇ',
      one: '1 ਮਿੰਟ ਪਹਿਲਾਂ ਹੀ ਪ੍ਰਸਾਰਿਤ ਹੋ ਚੁੱਕਾ',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'ਸਿਰਫ ਸਿਰਲੇਖ ਅਤੇ ਵੇਰਵੇ ਨਾਲ ਮਿਲਾਇਆ ਗਿਆ ਹੈ। ਜਾਂਚ ਲਓ ਕਿ ਇਹ ਉਹੀ ਪ੍ਰੋਗਰਾਮ ਹੈ।';

  @override
  String get recordPromptDescriptionsDiffer =>
      'ਵੇਰਵੇ ਵੱਖਰੇ ਹਨ, ਇਸ ਲਈ ਇਹ ਕੋਈ ਹੋਰ ਪ੍ਰੋਗਰਾਮ ਹੋ ਸਕਦਾ ਹੈ.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'ਉਹੀ ਐਪੀਸੋਡ (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'ਰਿਕਾਰਡ ਕਰਨ ਲਈ ਪਹਿਲਾਂ ਹੀ ਸੈੱਟ ਹੈ';

  @override
  String get recordPromptTomorrow => 'ਭਲਕੇ';

  @override
  String get recordNowOnly => 'ਸਿਰਫ ਹੁਣੇ ਵਾਲਾ ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String recordNowAnd(String when) {
    return 'ਹੁਣੇ ਅਤੇ $when ਵਾਲਾ ਰਿਕਾਰਡ ਕਰੋ';
  }

  @override
  String get recordNowAndLater => 'ਹੁਣੇ ਅਤੇ ਆਉਣ ਵਾਲਾ ਪ੍ਰਸਾਰਣ ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String recordOnlyLater(String when) {
    return 'ਸਿਰਫ $when ਵਾਲਾ ਰਿਕਾਰਡ ਕਰੋ';
  }

  @override
  String get recordLaterShowingOnly => 'ਸਿਰਫ ਆਉਣ ਵਾਲਾ ਪ੍ਰਸਾਰਣ ਰਿਕਾਰਡ ਕਰੋ';

  @override
  String get laterShowingOnlyRequested => 'ਅਗਲਾ ਪ੍ਰਸਾਰਣ ਰਿਕਾਰਡ ਕੀਤਾ ਜਾਵੇਗਾ.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'ਭਵਿੱਖ ਦੇ ਪ੍ਰਸਾਰਣ ਦੀ ਬੇਨਤੀ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ, ਇਸ ਲਈ ਕੁਝ ਵੀ ਰਿਕਾਰਡ ਨਹੀਂ ਹੋਵੇਗਾ.';

  @override
  String get laterShowingRequested =>
      'ਰਿਕਾਰਡਿੰਗ ਸ਼ੁਰੂ ਹੋ ਗਈ. ਆਉਣ ਵਾਲਾ ਪ੍ਰਸਾਰਣ ਵੀ ਰਿਕਾਰਡ ਕੀਤਾ ਜਾਵੇਗਾ.';

  @override
  String get unableToRequestLaterShowing =>
      'ਰਿਕਾਰਡਿੰਗ ਸ਼ੁਰੂ ਹੋ ਗਈ, ਪਰ ਆਉਣ ਵਾਲੇ ਪ੍ਰਸਾਰਣ ਦੀ ਬੇਨਤੀ ਨਹੀਂ ਹੋ ਸਕੀ.';

  @override
  String get siloCodeSignIn => 'ਕੋਡ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'ਆਪਣੇ ਫੋਨ ਨਾਲ QR ਕੋਡ ਸਕੈਨ ਕਰੋ, ਜਾਂ ਕਿਸੇ ਸਾਈਨ ਇਨ ਕੀਤੇ ਡਿਵਾਈਸ \'ਤੇ $address ਖੋਲ੍ਹੋ ਅਤੇ ਇਹ ਕੋਡ ਦਰਜ ਕਰੋ:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'ਕਿਸੇ ਅਜਿਹੇ ਡਿਵਾਈਸ \'ਤੇ Silo ਵਿੱਚ ਇਹ ਕੋਡ ਦਰਜ ਕਰੋ ਜਿੱਥੇ ਤੁਸੀਂ ਸਾਈਨ ਇਨ ਹੋ:';

  @override
  String get siloCodeSignInOpened =>
      'ਕੋਡ ਮਿਲ ਗਿਆ. ਆਪਣੇ ਦੂਜੇ ਡਿਵਾਈਸ \'ਤੇ ਸਾਈਨ ਇਨ ਨੂੰ ਮਨਜ਼ੂਰ ਕਰੋ.';

  @override
  String get siloCodeSignInDenied => 'ਇਹ ਸਾਈਨ ਇਨ ਨਾ-ਮਨਜ਼ੂਰ ਕਰ ਦਿੱਤਾ ਗਿਆ.';

  @override
  String get siloCodeSignInNewCode => 'ਨਵਾਂ ਕੋਡ ਲਓ';

  @override
  String get siloCodeSignInOff => 'ਇਸ ਸਰਵਰ \'ਤੇ ਕੋਡ ਨਾਲ ਸਾਈਨ ਇਨ ਬੰਦ ਹੈ.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'ਇਸ ਖਾਤੇ ਦਾ ਅਸਥਾਈ ਪਾਸਵਰਡ ਹੈ. ਇਸ ਨੂੰ ਬਦਲਣ ਲਈ ਇੱਕ ਵਾਰ ਪਾਸਵਰਡ ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ.';

  @override
  String get siloApproveSignIn => 'ਸਾਈਨ ਇਨ ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get siloApproveSignInHint => 'ਦੂਜੇ ਡਿਵਾਈਸ \'ਤੇ ਦਿਖਾਈ ਦੇਣ ਵਾਲਾ ਕੋਡ';

  @override
  String get siloApproveSignInApprove => 'ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String get siloApproveSignInDone =>
      'ਮਨਜ਼ੂਰ ਹੋ ਗਿਆ. ਦੂਜਾ ਡਿਵਾਈਸ ਸਾਈਨ ਇਨ ਕਰ ਰਿਹਾ ਹੈ.';

  @override
  String get siloApproveSignInNoRequest =>
      'ਇਸ ਕੋਡ ਨਾਲ ਕੋਈ ਸਾਈਨ ਇਨ ਉਡੀਕ ਵਿੱਚ ਨਹੀਂ ਹੈ. ਇਸ ਦੀ ਜਾਂਚ ਕਰੋ, ਜਾਂ ਦੂਜੇ ਡਿਵਾਈਸ \'ਤੇ ਨਵਾਂ ਕੋਡ ਲਓ.';

  @override
  String get siloNativeOfferTitle => 'Silo ਨਾਲ ਸਿੱਧਾ ਕਨੈਕਟ ਕਰਨਾ ਹੈ?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'ਇਹ ਪਤਾ $serverName ਦੀ Jellyfin-ਅਨੁਕੂਲ ਸੇਵਾ ਹੈ. Moonfin ਸਿੱਧਾ $address \'ਤੇ Silo ਨਾਲ ਕਨੈਕਟ ਕਰ ਸਕਦਾ ਹੈ, Silo ਦੀਆਂ ਆਪਣੀਆਂ ਵਿਸ਼ੇਸ਼ਤਾਵਾਂ ਦੇ ਨਾਲ.';
  }

  @override
  String get siloNativeOfferUse => 'Silo ਵਰਤੋ';

  @override
  String get siloNativeOfferKeep => 'Jellyfin ਰੱਖੋ';

  @override
  String get siloAppUpdateRequired =>
      'ਇਸ Silo ਸਰਵਰ ਲਈ Moonfin ਦਾ ਨਵਾਂ ਵਰਜ਼ਨ ਚਾਹੀਦਾ ਹੈ. ਇਸ ਦੀ ਵਰਤੋਂ ਕਰਨ ਲਈ Moonfin ਅੱਪਡੇਟ ਕਰੋ.';

  @override
  String get siloServerUpdateRequired =>
      'ਇਹ Silo ਸਰਵਰ Moonfin ਦੇ ਇਸ ਵਰਜ਼ਨ ਲਈ ਬਹੁਤ ਪੁਰਾਣਾ ਹੈ. ਇਸ ਦੀ ਵਰਤੋਂ ਕਰਨ ਲਈ Silo ਅੱਪਡੇਟ ਕਰੋ.';

  @override
  String get siloTooManyAttempts =>
      'ਬਹੁਤ ਜ਼ਿਆਦਾ ਕੋਸ਼ਿਸ਼ਾਂ ਹੋ ਗਈਆਂ. ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਕੋਸ਼ਿਸ਼ਾਂ ਹੋ ਗਈਆਂ ਹਨ. $wait ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';
  }

  @override
  String get siloServerBusy =>
      'ਸਰਵਰ ਰੁੱਝਿਆ ਹੋਇਆ ਹੈ ਜਾਂ ਅਜੇ ਸ਼ੁਰੂ ਹੋ ਰਿਹਾ ਹੈ. ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String siloServerBusyWait(String wait) {
    return 'ਸਰਵਰ ਰੁੱਝਿਆ ਹੋਇਆ ਹੈ ਜਾਂ ਅਜੇ ਸ਼ੁਰੂ ਹੋ ਰਿਹਾ ਹੈ. $wait ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸਕਿੰਟ',
      one: '1 ਸਕਿੰਟ',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮਿੰਟ',
      one: '1 ਮਿੰਟ',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'ਇਸ Silo ਸਰਵਰ \'ਤੇ ਪਲੇਬੈਕ ਉਪਲਬਧ ਨਹੀਂ ਹੈ.';

  @override
  String get siloPlaybackUpdateRequired =>
      'ਇਸ Silo ਸਰਵਰ \'ਤੇ ਚਲਾਉਣ ਲਈ Moonfin ਦਾ ਨਵਾਂ ਵਰਜ਼ਨ ਚਾਹੀਦਾ ਹੈ.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Silo ਸਰਵਰ \'ਤੇ ਪਲੇਬੈਕ ਸਮਾਪਤ ਕਰ ਦਿੱਤਾ ਗਿਆ ਸੀ.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Silo ਸਰਵਰ \'ਤੇ ਪਲੇਬੈਕ ਰੋਕਿਆ ਗਿਆ ਸੀ.';

  @override
  String siloPinTitle(String name) {
    return '$name ਲਈ PIN';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'ਅਨਲਾਕ ਕਰੋ';

  @override
  String get siloPinRemember => 'ਇਸ ਡਿਵਾਈਸ \'ਤੇ PIN ਯਾਦ ਰੱਖੋ';

  @override
  String get siloPinWrong => 'ਇਹ PIN ਸਹੀ ਨਹੀਂ ਹੈ.';

  @override
  String get siloPinLocked =>
      'ਬਹੁਤ ਵਾਰ ਗਲਤ PIN ਦਰਜ ਕੀਤਾ ਗਿਆ. ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String siloPinLockedWait(String wait) {
    return 'ਬਹੁਤ ਵਾਰ ਗਲਤ PIN ਦਰਜ ਕੀਤਾ ਗਿਆ. $wait ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';
  }

  @override
  String get siloPinFailed => 'PIN ਦੀ ਜਾਂਚ ਨਹੀਂ ਹੋ ਸਕੀ. ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਟ੍ਰੇਲਰ',
      one: '1 ਟ੍ਰੇਲਰ',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'ਟ੍ਰੇਲਰ $number';
  }

  @override
  String get subtitled => 'ਸਬਟਾਈਟਲ ਸਮੇਤ';

  @override
  String get rommAccount => 'RomM ਖਾਤਾ';

  @override
  String get rommAccountIntro =>
      'ਆਪਣੀ ਖੁਦ ਦੀ RomM ਲਾਈਬ੍ਰੇਰੀ ਤੋਂ ਗੇਮਾਂ ਖੇਡਣ ਅਤੇ ਆਪਣਾ ਸੇਵ ਡੇਟਾ RomM ਵਿੱਚ ਰੱਖਣ ਲਈ ਆਪਣਾ RomM ਖਾਤਾ ਲਿੰਕ ਕਰੋ.';

  @override
  String get rommLinkAccount => 'RomM ਖਾਤਾ ਲਿੰਕ ਕਰੋ';

  @override
  String get rommLinkInstructions =>
      'ਆਪਣਾ ਖਾਤਾ ਲਿੰਕ ਕਰਨ ਲਈ RomM ਵਿੱਚ ਸਾਈਨ ਇਨ ਕਰੋ ਅਤੇ ਇਹ ਕੋਡ ਦਰਜ ਕਰੋ.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'ਆਪਣੇ ਫੋਨ ਨਾਲ QR ਕੋਡ ਸਕੈਨ ਕਰੋ, ਜਾਂ $url \'ਤੇ ਜਾਓ';
  }

  @override
  String get rommOpen => 'RomM ਖੋਲ੍ਹੋ';

  @override
  String get rommWaitingForApproval =>
      'RomM ਵਿੱਚ ਤੁਹਾਡੇ ਵੱਲੋਂ ਕੋਡ ਮਨਜ਼ੂਰ ਕਰਨ ਦੀ ਉਡੀਕ ਕੀਤੀ ਜਾ ਰਹੀ ਹੈ...';

  @override
  String rommLinkedAs(String username) {
    return '$username ਵਜੋਂ ਲਿੰਕ ਕੀਤਾ ਗਿਆ';
  }

  @override
  String get rommLinked => 'ਤੁਹਾਡਾ RomM ਖਾਤਾ ਲਿੰਕ ਹੋ ਗਿਆ ਹੈ.';

  @override
  String get rommUnlinkNote =>
      'ਅਨਲਿੰਕ ਕਰਨ ਨਾਲ Moonfin ਤੁਹਾਡੀ RomM ਕੁੰਜੀ ਦੀ ਵਰਤੋਂ ਬੰਦ ਕਰ ਦੇਵੇਗਾ. ਇਹ ਕੁੰਜੀ RomM ਵਿੱਚ ਤਦ ਤੱਕ ਰਹੇਗੀ ਜਦੋਂ ਤੱਕ ਤੁਸੀਂ ਉੱਥੇ ਆਪਣੇ API ਟੋਕਨਾਂ ਵਿੱਚੋਂ ਇਸ ਨੂੰ ਹਟਾ ਨਹੀਂ ਦਿੰਦੇ.';

  @override
  String get rommUnlink => 'ਅਣਲਿੰਕ ਕਰੋ';

  @override
  String get rommLinkExpired =>
      'ਮਨਜ਼ੂਰ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਹੀ ਕੋਡ ਦੀ ਮਿਆਦ ਪੁੱਗ ਗਈ. ਨਵਾਂ ਕੋਡ ਲੈਣ ਲਈ ਦੁਬਾਰਾ ਲਿੰਕ ਕਰੋ.';

  @override
  String get rommLinkDenied => 'RomM ਵਿੱਚ ਲਿੰਕ ਨਾਮਨਜ਼ੂਰ ਕਰ ਦਿੱਤਾ ਗਿਆ.';

  @override
  String get rommUnreachable =>
      'Moonfin RomM ਤੱਕ ਨਹੀਂ ਪਹੁੰਚ ਸਕਿਆ. ਕੁਝ ਪਲਾਂ ਬਾਅਦ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get rommNotAvailable => 'ਇਸ ਸਰਵਰ ਵਿੱਚ ਕੋਈ RomM ਲਾਈਬ੍ਰੇਰੀ ਨਹੀਂ ਹੈ.';

  @override
  String get rommAccountLoadFailed => 'ਤੁਹਾਡਾ RomM ਖਾਤਾ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ.';

  @override
  String get reviews => 'ਸਮੀਖਿਆਵਾਂ';

  @override
  String get detailSectionReviews => 'ਸਮੀਖਿਆਵਾਂ';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਸਮੀਖਿਆਵਾਂ',
      one: '1 ਸਮੀਖਿਆ',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'TMDB \'ਤੇ ਪੜ੍ਹੋ';

  @override
  String get addServerButtonSubtitle =>
      'ਪਤੇ ਰਾਹੀਂ, ਜਾਂ Plex ਜਾਂ Emby Connect ਖਾਤੇ ਨਾਲ';

  @override
  String get addServerChooseHow => 'ਚੁਣੋ ਕਿ ਤੁਸੀਂ ਕਿਵੇਂ ਕਨੈਕਟ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ.';

  @override
  String get addServerAddressChoice =>
      'ਤੁਹਾਡੇ ਨੈੱਟਵਰਕ \'ਤੇ ਜਾਂ ਆਨਲਾਈਨ Jellyfin, Emby ਜਾਂ Silo';

  @override
  String get addServerPlexChoice => 'ਇਸ ਦੇ ਸਰਵਰ ਲੱਭਣ ਲਈ ਆਪਣਾ Plex ਖਾਤਾ ਵਰਤੋ';

  @override
  String get addServerAddressHelp =>
      'ਉਹੀ ਪਤਾ ਜੋ ਤੁਸੀਂ ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਖੋਲ੍ਹਦੇ ਹੋ, ਪੋਰਟ ਸਮੇਤ.';

  @override
  String get addServerDetectNote =>
      'Jellyfin, Emby ਅਤੇ Silo ਨਾਲ ਕੰਮ ਕਰਦਾ ਹੈ. Plex ਪਤਾ ਪਾਉਣ \'ਤੇ Plex ਸਾਈਨ ਇਨ ਖੁੱਲ੍ਹੇਗਾ.';

  @override
  String addServerChecking(String address) {
    return '$address ਦੀ ਜਾਂਚ ਹੋ ਰਹੀ ਹੈ';
  }

  @override
  String get addServerUnreachableDetail =>
      'ਪਤੇ ਅਤੇ ਪੋਰਟ ਦੀ ਜਾਂਚ ਕਰੋ, ਅਤੇ ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਸਰਵਰ ਚੱਲ ਰਿਹਾ ਹੈ.';

  @override
  String get addServerFound => 'ਸਰਵਰ ਮਿਲ ਗਿਆ';

  @override
  String get addServerFoundNote =>
      'ਇਹ ਚੁਣਨ ਲਈ ਅੱਗੇ ਵਧੋ ਕਿ ਕੌਣ ਸਾਈਨ ਇਨ ਕਰ ਰਿਹਾ ਹੈ.';

  @override
  String get addServerUseDifferentAddress => 'ਵੱਖਰਾ ਪਤਾ ਵਰਤੋ';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਕਲਾਕਾਰ',
      one: '1 ਕਲਾਕਾਰ',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਗੀਤ',
      one: '1 ਗੀਤ',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਪਲੇਲਿਸਟਾਂ',
      one: '1 ਪਲੇਲਿਸਟ',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਵਾਰ ਚਲਾਇਆ',
      one: '1 ਵਾਰ ਚਲਾਇਆ',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'ਸਾਰੇ ਕਲਾਕਾਰ';

  @override
  String get libraryZToA => 'Z ਤੋਂ A';

  @override
  String get musicSortYear => 'ਸਾਲ';

  @override
  String get musicFilter => 'ਫਿਲਟਰ';

  @override
  String get musicGenreFilterTitle => 'ਸ਼ੈਲੀ ਅਨੁਸਾਰ ਫਿਲਟਰ ਕਰੋ';

  @override
  String get openAlbum => 'ਐਲਬਮ ਖੋਲ੍ਹੋ';

  @override
  String get openPlaylist => 'ਪਲੇਲਿਸਟ ਖੋਲ੍ਹੋ';

  @override
  String get allSongsAToZ => 'ਸਾਰੇ ਗੀਤ A ਤੋਂ Z';

  @override
  String get musicMix => 'ਮਿਕਸ';

  @override
  String get musicMixEverything => 'ਸਭ ਕੁਝ';

  @override
  String get musicMixEverythingSubtitle => '300 ਬੇਤਰਤੀਬੇ ਗੀਤ';

  @override
  String get mostPlayed => 'ਸਭ ਤੋਂ ਵੱਧ ਚਲਾਏ ਗਏ';

  @override
  String get musicMixMostPlayedSubtitle => 'ਤੁਹਾਡੇ ਸਿਖਰਲੇ 100';

  @override
  String get musicMixFreshArrivals => 'ਤਾਜ਼ਾ ਗੀਤ';

  @override
  String get musicMixFreshArrivalsSubtitle => 'ਸਭ ਤੋਂ ਨਵੇਂ 100 ਗੀਤ';

  @override
  String get musicMixRediscover => 'ਮੁੜ ਪੜਚੋਲ';

  @override
  String get musicMixRediscoverSubtitle =>
      'ਤੁਹਾਡੇ ਮਨਪਸੰਦ ਜੋ ਤੁਸੀਂ ਹਾਲ ਹੀ ਵਿੱਚ ਨਹੀਂ ਚਲਾਏ';

  @override
  String get musicSortMostAlbums => 'ਸਭ ਤੋਂ ਵੱਧ ਐਲਬਮਾਂ';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$total ਵਿੱਚੋਂ ਕਿਤਾਬ $index';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਮਨਪਸੰਦ',
      one: '1 ਮਨਪਸੰਦ',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z ਤੋਂ A';

  @override
  String get bookSortMostTitles => 'ਸਭ ਤੋਂ ਵੱਧ ਸਿਰਲੇਖ';

  @override
  String get bookSurpriseMe => 'ਹੈਰਾਨ ਕਰ ਦਿਓ';

  @override
  String get bookShuffleAudiobooks => 'ਆਡੀਓਬੁੱਕਾਂ ਸ਼ਫਲ ਕਰੋ';

  @override
  String get bookStartReading => 'ਪੜ੍ਹਨਾ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get bookOtherBooks => 'ਹੋਰ ਕਿਤਾਬਾਂ';

  @override
  String get bookDiscoverSearchBooks => 'Open Library ਵਿੱਚ ਖੋਜ ਕਰੋ';

  @override
  String get bookDiscoverSearchAudiobooks => 'LibriVox ਵਿੱਚ ਖੋਜ ਕਰੋ';

  @override
  String get bookDiscoverFeatured => 'ਵਿਸ਼ੇਸ਼';

  @override
  String get bookReaderControlsAutoHide => 'ਕੰਟਰੋਲ ਆਪਣੇ ਆਪ ਲੁਕ ਜਾਂਦੇ ਹਨ';

  @override
  String get bookReaderControlsStayVisible => 'ਕੰਟਰੋਲ ਦਿਖਾਈ ਦਿੰਦੇ ਰਹਿੰਦੇ ਹਨ';

  @override
  String get settingsLivePreview => 'ਲਾਈਵ ਪ੍ਰੀਵਿਊ';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return '$screen ਪ੍ਰੀਵਿਊ \'ਤੇ ਦਿਖਾਈ ਦਿੰਦਾ ਹੈ';
  }

  @override
  String get settingsPreviewNotShown => 'ਪ੍ਰੀਵਿਊ ਵਿੱਚ ਨਹੀਂ ਦਿਖਾਇਆ ਜਾਂਦਾ';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'ਐਲਬਮਾਂ, ਕਲਾਕਾਰ ਅਤੇ ਆਡੀਓ ਪਲੇਲਿਸਟਾਂ ਸਾਰੇ ਬੰਦ ਹਨ. ਕਿਸੇ ਇੱਕ ਨੂੰ ਦਿਖਾਉਣ ਲਈ, ਕਤਾਰਾਂ \'ਤੇ ਜਾਓ, $disabled ਹੇਠਾਂ $group ਖੋਲ੍ਹੋ ਅਤੇ ਇਸ ਨੂੰ ਚਾਲੂ ਕਰੋ.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ਹੋਮ \'ਤੇ ਐਲਬਮਾਂ, ਕਲਾਕਾਰ ਜਾਂ ਆਡੀਓ ਪਲੇਲਿਸਟਾਂ ਦੇਖਣ ਲਈ, ਪਹਿਲਾਂ $setting ਨੂੰ ਚਾਲੂ ਕਰੋ. ਫਿਰ ਕਤਾਰਾਂ \'ਤੇ ਜਾਓ, $disabled ਹੇਠਾਂ $group ਖੋਲ੍ਹੋ ਅਤੇ ਕਿਸੇ ਇੱਕ ਨੂੰ ਚਾਲੂ ਕਰੋ.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'ਸੰਗ੍ਰਹਿ ਕਤਾਰ ਬੰਦ ਹੈ. ਇਸ ਨੂੰ ਦਿਖਾਉਣ ਲਈ, ਕਤਾਰਾਂ \'ਤੇ ਜਾਓ, $disabled ਦੇ ਅਧੀਨ $group ਖੋਲ੍ਹੋ, ਅਤੇ ਇਸ ਨੂੰ ਚਾਲੂ ਕਰੋ.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'ਹੋਮ \'ਤੇ ਸੰਗ੍ਰਹਿ ਕਤਾਰ ਦੇਖਣ ਲਈ, ਪਹਿਲਾਂ $setting ਚਾਲੂ ਕਰੋ. ਫਿਰ ਕਤਾਰਾਂ \'ਤੇ ਜਾਓ, $disabled ਦੇ ਅਧੀਨ $group ਖੋਲ੍ਹੋ, ਅਤੇ ਇਸ ਨੂੰ ਚਾਲੂ ਕਰੋ.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'ਕਿਡਜ਼ ਮੋਡ ਇਨ੍ਹਾਂ ਕਤਾਰਾਂ ਨੂੰ ਹੋਮ ਤੋਂ ਬਾਹਰ ਰੱਖਦਾ ਹੈ, ਇਸ ਲਈ ਇਨ੍ਹਾਂ ਸੈਟਿੰਗਾਂ ਨਾਲ ਹੋਮ ਨਹੀਂ ਬਦਲਦਾ।';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'ਕਤਾਰਾਂ ਵਿੱਚ, $disabled ਦੇ ਹੇਠਾਂ ਕੋਈ ਕਤਾਰ ਚਾਲੂ ਕਰੋ';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return '$setting ਚਾਲੂ ਕਰੋ, ਫਿਰ ਕਤਾਰਾਂ ਵਿੱਚ ਕੋਈ ਕਤਾਰ ਚਾਲੂ ਕਰੋ';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'ਕਿਡਜ਼ ਮੋਡ ਇਸ ਨੂੰ ਹੋਮ ਤੋਂ ਬਾਹਰ ਰੱਖਦਾ ਹੈ';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'ਦਿਖਾਉਣ ਲਈ ਕੋਈ ਸੰਗੀਤ ਨਹੀਂ ਹੈ, ਇਸ ਲਈ ਹੋਮ ਇਨ੍ਹਾਂ ਕਤਾਰਾਂ ਨੂੰ ਛੱਡ ਦਿੰਦਾ ਹੈ.';

  @override
  String get settingsPreviewRowsEmpty =>
      'ਇਹਨਾਂ ਕਤਾਰਾਂ ਵਿੱਚ ਦਿਖਾਉਣ ਲਈ ਕੁਝ ਨਹੀਂ ਹੈ, ਇਸ ਲਈ ਹੋਮ ਇਹਨਾਂ ਨੂੰ ਛੱਡ ਦਿੰਦਾ ਹੈ.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'ਦਿਖਾਉਣ ਲਈ ਕੋਈ ਸੰਗ੍ਰਹਿ ਨਹੀਂ ਹੈ, ਇਸ ਲਈ ਹੋਮ ਇਸ ਕਤਾਰ ਨੂੰ ਛੱਡ ਦਿੰਦਾ ਹੈ.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'ਇਹ ਸਿਰਫ ਕਤਾਰਾਂ ਵਿੱਚ ਸ਼ਾਮਲ ਕੀਤੇ ਗਏ ਕਿਸੇ ਇਕੱਲੇ ਸੰਗ੍ਰਹਿ ਦੀਆਂ ਕਤਾਰਾਂ ਨੂੰ ਬਦਲਦਾ ਹੈ. ਸੰਗ੍ਰਹਿ ਕਤਾਰ ਪਹਿਲਾਂ ਵਰਗੀ ਹੀ ਦਿਖਦੀ ਹੈ.';

  @override
  String get settingsPreviewSaved => 'ਸੇਵ ਕੀਤਾ';

  @override
  String get smartSearch => 'ਸਮਾਰਟ ਖੋਜ';

  @override
  String smartSearchOnSeerr(String seerr) {
    return '$seerr \'ਤੇ ਸਮਾਰਟ ਖੋਜ';
  }

  @override
  String get calendar => 'ਕੈਲੰਡਰ';

  @override
  String get showCalendarButton => 'ਕੈਲੰਡਰ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get showCalendarButtonSubtitle =>
      'ਨੈਵੀਗੇਸ਼ਨ ਬਾਰ ਵਿੱਚ ਆਉਣ ਵਾਲੇ ਐਪੀਸੋਡਾਂ ਅਤੇ ਫਿਲਮਾਂ ਦਾ ਕੈਲੰਡਰ ਦਿਖਾਓ';

  @override
  String get calendarFullCalendar => 'ਪੂਰਾ ਕੈਲੰਡਰ';

  @override
  String get calendarUpcoming => 'ਆਉਣ ਵਾਲੇ';

  @override
  String get calendarRecentlyAired => 'ਹਾਲ ਹੀ ਵਿੱਚ ਪ੍ਰਸਾਰਿਤ';

  @override
  String get calendarRemindMe => 'ਮੈਨੂੰ ਯਾਦ ਦਿਵਾਓ';

  @override
  String get calendarReminderSet => 'ਰਿਮਾਈਂਡਰ ਸੈੱਟ ਹੈ';

  @override
  String get calendarReminderFailed => 'ਰਿਮਾਈਂਡਰ ਸੁਰੱਖਿਅਤ ਨਹੀਂ ਹੋ ਸਕਿਆ';

  @override
  String get calendarReadyToWatch => 'ਦੇਖਣ ਲਈ ਤਿਆਰ';

  @override
  String get calendarComingUpThisWeek => 'ਇਸ ਹਫਤੇ ਆਉਣ ਵਾਲੇ';

  @override
  String get calendarNothingUpcoming => 'ਅੱਗੇ ਕੁਝ ਨਹੀਂ ਆ ਰਿਹਾ';

  @override
  String get calendarNothingRecent => 'ਹਾਲ ਹੀ ਵਿੱਚ ਕੁਝ ਪ੍ਰਸਾਰਿਤ ਨਹੀਂ ਹੋਇਆ';

  @override
  String get calendarEmptyDay => 'ਇਸ ਦਿਨ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get calendarStartsIn => 'ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ';

  @override
  String get calendarUnitDays => 'ਦਿਨ';

  @override
  String get calendarUnitHours => 'ਘੰਟੇ';

  @override
  String get calendarUnitMinutes => 'ਮਿੰਟ';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day $time ਵਜੇ';
  }

  @override
  String get calendarAllDay => 'ਸਾਰਾ ਦਿਨ';

  @override
  String get calendarBadgeSeriesPremiere => 'ਸੀਰੀਜ਼ ਪ੍ਰੀਮੀਅਰ';

  @override
  String get calendarBadgeSeasonPremiere => 'ਨਵਾਂ ਸੀਜ਼ਨ';

  @override
  String get calendarBadgeSeasonFinale => 'ਫਿਨਾਲੇ';

  @override
  String get calendarBadgeMidseasonFinale => 'ਮਿਡਸੀਜ਼ਨ ਫਿਨਾਲੇ';

  @override
  String get calendarBadgeSeriesFinale => 'ਸੀਰੀਜ਼ ਫਿਨਾਲੇ';

  @override
  String get calendarBadgeNew => 'ਨਵਾਂ';

  @override
  String get calendarStatusInLibrary => 'ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ';

  @override
  String get calendarNotMonitored => 'ਨਿਗਰਾਨੀ ਹੇਠ ਨਹੀਂ';

  @override
  String get calendarMovieDetails => 'ਫਿਲਮ ਦੇ ਵੇਰਵੇ';

  @override
  String get calendarProblemAdminsOnly =>
      'ਇਸ ਸਰਵਰ \'ਤੇ ਕੈਲੰਡਰ ਸਿਰਫ ਪ੍ਰਸ਼ਾਸਕਾਂ ਤੱਕ ਸੀਮਤ ਹੈ.';

  @override
  String get calendarProblemNeedsSeerr =>
      'ਕੈਲੰਡਰ ਲੋਡ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਕਿਸੇ ਐਡਮਿਨ ਨੂੰ Moonfin ਵਿੱਚ Seerr \'ਤੇ ਸਾਈਨ ਇਨ ਕਰਨਾ ਹੋਵੇਗਾ.';

  @override
  String get calendarProblemNotConfigured =>
      'ਅਜੇ ਕੋਈ Sonarr ਜਾਂ Radarr ਸਰਵਰ ਲਿੰਕ ਨਹੀਂ ਹੈ।';

  @override
  String get calendarProblemFailed => 'ਕੈਲੰਡਰ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ.';

  @override
  String get calendarSettingsSubtitle => 'ਕੈਲੰਡਰ ਲਈ ਸਟਾਈਲ, ਫਿਲਟਰ ਅਤੇ ਕਾਰਵਾਈਆਂ';

  @override
  String get calendarSettingsView => 'ਦੇਖੋ';

  @override
  String get calendarSettingsStyle => 'ਕੈਲੰਡਰ ਸਟਾਈਲ';

  @override
  String get calendarSettingsStyleDescription =>
      'ਕੈਲੰਡਰ ਬਟਨ ਨਾਲ ਕੀ ਖੁੱਲ੍ਹਦਾ ਹੈ. ਦੋਵਾਂ ਵਿੱਚ ਪੂਰਾ ਮਹੀਨਾ ਸਿਰਫ ਇੱਕ ਬਟਨ ਦੂਰ ਹੈ.';

  @override
  String get calendarSettingsStyleAgenda => 'ਏਜੰਡਾ';

  @override
  String get calendarSettingsStyleCountdown => 'ਕਾਊਂਟਡਾਊਨ';

  @override
  String get calendarSettingsWeekStart => 'ਹਫਤੇ ਦੀ ਸ਼ੁਰੂਆਤ';

  @override
  String get calendarSettingsWhatShows => 'ਕੀ ਦਿਖਾਉਣਾ ਹੈ';

  @override
  String get calendarSettingsScope => 'ਦਿਖਾਓ';

  @override
  String get calendarSettingsScopeDescription =>
      '\"ਮੇਰੇ ਸ਼ੋਅ\" ਸਿਰਫ ਉਹ ਸੀਰੀਜ਼ ਦਿਖਾਉਂਦਾ ਹੈ ਜੋ ਤੁਸੀਂ ਮਨਪਸੰਦ ਕੀਤੀਆਂ ਹਨ ਜਾਂ ਦੇਖਣੀਆਂ ਸ਼ੁਰੂ ਕੀਤੀਆਂ ਹਨ';

  @override
  String get calendarSettingsScopeEverything => 'ਸਭ ਕੁਝ';

  @override
  String get calendarSettingsScopeMyShows => 'ਮੇਰੇ ਸ਼ੋਅ';

  @override
  String get calendarSettingsUnmonitored => 'ਬਿਨਾਂ ਨਿਗਰਾਨੀ ਵਾਲੇ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'ਉਹ ਐਪੀਸੋਡ ਅਤੇ ਫਿਲਮਾਂ ਵੀ ਸੂਚੀ ਵਿੱਚ ਦਿਖਾਓ ਜਿਨ੍ਹਾਂ ਨੂੰ Sonarr ਅਤੇ Radarr ਨੇ ਡਾਊਨਲੋਡ ਕਰਨ ਲਈ ਸੈੱਟ ਨਹੀਂ ਕੀਤਾ';

  @override
  String get calendarSettingsSpecials => 'ਵਿਸ਼ੇਸ਼';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'ਸੀਜ਼ਨ 0 ਦੇ ਐਪੀਸੋਡ, ਜਿਵੇਂ ਵਾਧੂ ਸਮੱਗਰੀ ਅਤੇ ਛੁੱਟੀਆਂ ਦੇ ਸਪੈਸ਼ਲ';

  @override
  String get calendarSettingsBadges => 'ਪ੍ਰੀਮੀਅਰ ਅਤੇ ਫਿਨਾਲੇ ਟੈਗ';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'ਪ੍ਰੀਮੀਅਰ, ਫਿਨਾਲੇ ਅਤੇ ਨਵੇਂ ਸੀਜ਼ਨ ਮਾਰਕ ਕਰੋ';

  @override
  String get calendarSettingsColorBy => 'ਰੰਗ ਦਾ ਆਧਾਰ';

  @override
  String get calendarSettingsColorByDescription =>
      'ਕਿਸਮ ਐਪੀਸੋਡਾਂ ਅਤੇ ਫਿਲਮਾਂ ਵਿੱਚ ਫਰਕ ਦੱਸਦੀ ਹੈ. ਸਥਿਤੀ ਦਿਖਾਉਂਦੀ ਹੈ ਕਿ ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਕੀ ਹੈ, ਕੀ ਆਉਣ ਵਾਲਾ ਹੈ ਜਾਂ ਕੀ ਗਾਇਬ ਹੈ.';

  @override
  String get calendarSettingsColorByType => 'ਟਾਈਪ ਕਰੋ';

  @override
  String get calendarSettingsImageType => 'ਕਾਰਡ ਚਿੱਤਰ';

  @override
  String get calendarSettingsImageTypeDescription =>
      'ਕਾਊਂਟਡਾਊਨ ਕਤਾਰਾਂ \'ਤੇ ਆਰਟਵਰਕ';

  @override
  String get calendarSettingsSpoilerSafe => 'ਸਪੌਇਲਰ-ਮੁਕਤ';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'ਜਿਨ੍ਹਾਂ ਸ਼ੋਆਂ ਵਿੱਚ ਤੁਸੀਂ ਪਿੱਛੇ ਹੋ, ਉਨ੍ਹਾਂ ਦੇ ਐਪੀਸੋਡ ਸਿਰਲੇਖ ਅਤੇ ਤਸਵੀਰਾਂ ਲੁਕਾਓ';

  @override
  String get calendarSettingsActions => 'ਕਾਰਵਾਈਆਂ';

  @override
  String get calendarSettingsSelectAction => 'ਕੋਈ ਆਈਟਮ ਚੁਣਨ \'ਤੇ';

  @override
  String get calendarSettingsSelectActionDescription =>
      'ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਪਹਿਲਾਂ ਤੋਂ ਮੌਜੂਦ ਚੀਜ਼ \'ਤੇ OK ਦਬਾਉਣ ਜਾਂ ਟੈਪ ਕਰਨ ਨਾਲ ਕੀ ਹੁੰਦਾ ਹੈ';

  @override
  String get calendarSettingsSelectDetails => 'ਵੇਰਵੇ ਖੋਲ੍ਹੋ';

  @override
  String get calendarSettingsSelectPlay => 'ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਹੋਣ \'ਤੇ ਚਲਾਓ';

  @override
  String get calendarSettingsRequestButton => 'ਬੇਨਤੀ ਬਟਨ';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'ਗੈਰ-ਮੌਜੂਦ ਫਿਲਮਾਂ ਅਤੇ ਸੀਜ਼ਨਾਂ \'ਤੇ Seerr ਬੇਨਤੀ ਬਟਨ ਦਿਖਾਓ';

  @override
  String get calendarSettingsReminders => 'ਰਿਮਾਈਂਡਰ';

  @override
  String get calendarSettingsRemindersSubtitle =>
      '\"ਮੈਨੂੰ ਯਾਦ ਦਿਵਾਓ\" ਦਿਖਾਓ, ਜੋ ਕੋਈ ਟਾਈਟਲ ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਆਉਣ \'ਤੇ ਸੂਚਨਾ ਭੇਜਦਾ ਹੈ';

  @override
  String get calendarRowSeeAll => 'ਸਾਰੇ ਦੇਖੋ ਕਾਰਡ';

  @override
  String get calendarRowSeeAllSubtitle =>
      'ਆਉਣ ਵਾਲੀਆਂ ਕਤਾਰਾਂ ਦੇ ਅੰਤ ਵਿੱਚ ਇੱਕ ਕਾਰਡ ਜੋੜੋ ਜੋ ਕੈਲੰਡਰ ਖੋਲ੍ਹਦਾ ਹੈ';

  @override
  String get showNextAirDate => 'ਅੰਤ ਵਿੱਚ ਅਗਲੀ ਪ੍ਰਸਾਰਣ ਮਿਤੀ';

  @override
  String get showNextAirDateSubtitle =>
      'ਜਦੋਂ ਅਗਲਾ ਐਪੀਸੋਡ ਅਜੇ ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਨਹੀਂ ਹੁੰਦਾ, ਤਾਂ ਐਪੀਸੋਡ ਦੇ ਅੰਤ ਵਾਲਾ ਕਾਰਡ ਦੱਸਦਾ ਹੈ ਕਿ ਇਹ ਕਦੋਂ ਪ੍ਰਸਾਰਿਤ ਹੋਵੇਗਾ';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours ਅਨਲੌਕ ਹੋ ਗਿਆ';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਹੋਰ ਵਾਰ ਦਬਾਓ',
      one: '1 ਹੋਰ ਵਾਰ ਦਬਾਓ',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਹੋਰ ਵਾਰ ਟੈਪ ਕਰੋ',
      one: '1 ਹੋਰ ਵਾਰ ਟੈਪ ਕਰੋ',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'ਚਲਾਓ';

  @override
  String get afterHoursLeaderboards => 'ਲੀਡਰਬੋਰਡ';

  @override
  String get afterHoursTop3 => 'ਸਿਖਰਲੇ 3';

  @override
  String afterHoursScoresFrom(String server) {
    return '$server ਤੋਂ ਸਕੋਰ';
  }

  @override
  String get afterHoursScoresOnDevice => 'ਇਸ ਡਿਵਾਈਸ ਦੇ ਸਕੋਰ';

  @override
  String get afterHoursGameOver => 'ਗੇਮ ਖਤਮ';

  @override
  String afterHoursNewRank(int rank) {
    return 'ਬੋਰਡ \'ਤੇ ਨਵਾਂ #$rank ਸਥਾਨ';
  }

  @override
  String get afterHoursPlayAgain => 'ਦੁਬਾਰਾ ਖੇਡੋ';

  @override
  String get afterHoursBackToArcade => 'ਆਰਕੇਡ ਵਿੱਚ ਵਾਪਸ ਜਾਓ';

  @override
  String get afterHoursArcade => 'ਆਰਕੇਡ';

  @override
  String get afterHoursLandscapeNote => 'ਖੇਡਣ ਵੇਲੇ ਲੈਂਡਸਕੇਪ ਵਿੱਚ ਘੁੰਮ ਜਾਂਦਾ ਹੈ';

  @override
  String get afterHoursTouch => 'ਟੱਚ';

  @override
  String get afterHoursNewTag => 'ਨਵਾਂ';

  @override
  String get afterHoursNoScores => 'ਅਜੇ ਕੋਈ ਸਕੋਰ ਨਹੀਂ';

  @override
  String get afterHoursPerfect => 'ਪਰਫੈਕਟ';

  @override
  String get afterHoursBoxSet => 'ਬਾਕਸ ਸੈੱਟ';

  @override
  String get afterHoursBufferRun => 'ਬਫਰ ਰਨ';

  @override
  String get afterHoursBufferRunGenre => 'ਗ੍ਰੈਵਿਟੀ ਫਲਿਪ ਵਾਲਾ ਐਂਡਲੈੱਸ ਰਨਰ';

  @override
  String get afterHoursBufferRunPitch =>
      'ਲੋਡਿੰਗ ਸਕ੍ਰੀਨ ਵਾਲੇ ਦੌੜਾਕ ਨੂੰ ਆਖਿਰਕਾਰ ਜਾਣ ਲਈ ਕੋਈ ਥਾਂ ਮਿਲ ਹੀ ਗਈ. ਡਬਲ ਜੰਪ ਅਤੇ ਗਰੈਵਿਟੀ ਇਸ ਨੂੰ ਛੱਤ \'ਤੇ ਪਲਟ ਦਿੰਦੇ ਹਨ.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK: ਛਾਲ, ਹਵਾ ਵਿੱਚ ਫਿਰ ਦਬਾ ਕੇ ਪਾਸਾ ਪਲਟੋ. ਹੇਠਾਂ: ਸਲਾਈਡ. ਛੱਤ \'ਤੇ ਉੱਪਰ-ਹੇਠਾਂ ਉਲਟੇ.';

  @override
  String get afterHoursBufferRunTouch =>
      'ਛਾਲ ਲਈ ਟੈਪ ਕਰੋ, ਹਵਾ ਵਿੱਚ ਪਾਸਾ ਪਲਟਣ ਲਈ ਫਿਰ ਟੈਪ ਕਰੋ. ਸਲਾਈਡ ਲਈ ਦੌੜਨ ਵਾਲੇ ਪਾਸੇ ਸਵਾਈਪ ਕਰੋ.';

  @override
  String get afterHoursFastForward => 'ਫਾਸਟ ਫਾਰਵਰਡ';

  @override
  String get afterHoursFastForwardGenre => 'ਤਿੰਨ-ਲੇਨ ਰਨਰ';

  @override
  String get afterHoursFastForwardPitch =>
      'ਲਾਬੀ ਦੀਆਂ ਤਿੰਨ ਲਾਈਨਾਂ ਵਿੱਚ ਤੇਜ਼ ਦੌੜ. ਨੀਵੀਆਂ ਚੀਜ਼ਾਂ ਉੱਤੋਂ ਟੱਪੋ, ਅਤੇ ਯਾਦ ਰੱਖੋ ਕਿ ਪੌਪਕਾਰਨ ਕਾਰਟ ਕਿਸੇ ਲਈ ਨਹੀਂ ਹਟਦੇ.';

  @override
  String get afterHoursFastForwardRemote =>
      'ਉੱਪਰ ਅਤੇ ਹੇਠਾਂ ਬਟਨਾਂ ਨਾਲ ਲੇਨ ਬਦਲੋ. OK ਨਾਲ ਛਾਲ ਮਾਰੋ.';

  @override
  String get afterHoursFastForwardTouch =>
      'ਲੇਨ ਬਦਲਣ ਲਈ ਉੱਪਰ ਜਾਂ ਹੇਠਾਂ ਸਵਾਈਪ ਕਰੋ. ਛਾਲ ਮਾਰਨ ਲਈ ਟੈਪ ਕਰੋ.';

  @override
  String get afterHoursCableCrawl => 'ਕੇਬਲ ਕ੍ਰੌਲ';

  @override
  String get afterHoursCableCrawlGenre => 'ਗ੍ਰਿਡ ਕ੍ਰੌਲਰ';

  @override
  String get afterHoursCableCrawlPitch =>
      'ਟੀਵੀ ਕੈਬਨਿਟ ਦੇ ਪਿੱਛੇ HDMI ਕੇਬਲ ਨੂੰ ਘੁਮਾਓ ਅਤੇ ਸਿਗਨਲ ਵਿੱਚ ਪਲੱਗ ਕਰੋ. ਹਰ ਬਾਰ ਨਾਲ ਇਹ ਹੋਰ ਲੰਬੀ ਹੁੰਦੀ ਜਾਂਦੀ ਹੈ.';

  @override
  String get afterHoursCableCrawlRemote =>
      'ਤੀਰ ਬਟਨ ਦਿਸ਼ਾ ਬਦਲਦੇ ਹਨ. ਕੇਬਲ ਕਦੇ ਨਹੀਂ ਰੁਕਦੀ.';

  @override
  String get afterHoursCableCrawlTouch => 'ਮੁੜਨ ਲਈ ਸਵਾਈਪ ਕਰੋ.';

  @override
  String get afterHoursCaseStack => 'ਕੇਸ ਸਟੈਕ';

  @override
  String get afterHoursCaseStackGenre => 'ਇੱਕ-ਬਟਨ ਸਟੈਕਰ';

  @override
  String get afterHoursCaseStackPitch =>
      'ਆਪਣੀ ਲਾਈਬ੍ਰੇਰੀ ਦੇ ਟਾਈਟਲਾਂ ਵਾਲੇ Blu-ray ਕੇਸਾਂ ਦਾ ਸ਼ੈਲਫ ਜਿੰਨਾ ਉੱਚਾ ਟਾਵਰ ਬਣਾਓ. ਜੋ ਹਿੱਸਾ ਕਿਨਾਰੇ ਤੋਂ ਬਾਹਰ ਲਟਕੇਗਾ ਉਹ ਕੱਟਿਆ ਜਾਵੇਗਾ, ਇਸ ਲਈ ਬਿਲਕੁਲ ਸਹੀ ਥਾਂ \'ਤੇ ਟਿਕਾਓ.';

  @override
  String get afterHoursCaseStackRemote => 'OK ਕੇਸ ਨੂੰ ਹੇਠਾਂ ਛੱਡਦਾ ਹੈ.';

  @override
  String get afterHoursCaseStackTouch => 'ਛੱਡਣ ਲਈ ਕਿਤੇ ਵੀ ਟੈਪ ਕਰੋ.';

  @override
  String get afterHoursPixelPurge => 'ਪਿਕਸਲ ਪਰਜ';

  @override
  String get afterHoursPixelPurgeGenre => 'ਪੈਡਲ ਬ੍ਰੇਕਰ';

  @override
  String get afterHoursPixelPurgePitch =>
      'ਇੱਕ ਖਰਾਬ ਐਨਕੋਡ ਕਾਰਨ ਤਸਵੀਰ ਬਲਾਕੀ ਧੱਬਿਆਂ ਨਾਲ ਭਰ ਗਈ ਹੈ, ਅਤੇ ਇਹ ਹਰ ਸਕਿੰਟ ਥੋੜ੍ਹਾ ਹੇਠਾਂ ਖਿਸਕਦੇ ਹਨ. ਉਹਨਾਂ ਦੇ ਸੀਕ ਬਾਰ ਤੱਕ ਪਹੁੰਚਣ ਤੋਂ ਪਹਿਲਾਂ ਪਲੇਅ ਬਟਨ ਨੂੰ ਇਸ ਤੋਂ ਉਛਾਲ ਕੇ ਸਾਫ ਕਰੋ.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'ਖੱਬੇ ਤੇ ਸੱਜੇ ਨਾਲ ਸਕ੍ਰਬਰ ਖਿਸਕਾਓ. ਗੇਂਦ ਆਪਣੇ ਆਪ ਚੱਲ ਪਵੇਗੀ.';

  @override
  String get afterHoursPixelPurgeTouch => 'ਸਕ੍ਰਬਰ ਖਿਸਕਾਉਣ ਲਈ ਖਿੱਚੋ.';

  @override
  String get afterHoursHowToPlay => 'ਕਿਵੇਂ ਖੇਡਣਾ ਹੈ';

  @override
  String get afterHoursStart => 'ਸ਼ੁਰੂ';

  @override
  String get afterHoursBackToGame => 'ਗੇਮ \'ਤੇ ਵਾਪਸ ਜਾਓ';

  @override
  String get afterHoursEnemies => 'ਦੁਸ਼ਮਣ';

  @override
  String get afterHoursObstacles => 'ਰੁਕਾਵਟਾਂ';

  @override
  String get afterHoursPowerups => 'ਪਾਵਰਅੱਪ';

  @override
  String get afterHoursCastShieldLine => 'ਇੱਕ ਟੱਕਰ ਸਹਿਣ ਵਾਲੀ ਢਾਲ.';

  @override
  String get afterHoursCastPointsLine => 'ਹਰ ਇੱਕ ਦੇ 25 ਅੰਕ.';

  @override
  String get afterHoursCastLagBat => 'ਲੈਗ ਚਮਗਿੱਦੜ';

  @override
  String get afterHoursCastLagBatLine =>
      'ਸਿਰ ਦੀ ਉਚਾਈ \'ਤੇ ਝਪਟਦਾ ਹੈ. ਹੇਠੋਂ ਸਲਾਈਡ ਕਰੋ.';

  @override
  String get afterHoursCastGremlin => 'ਸਟੈਟਿਕ ਗ੍ਰੈਮਲਿਨ';

  @override
  String get afterHoursCastGremlinLine =>
      'ਫਰਸ਼ ਜਾਂ ਛੱਤ \'ਤੇ ਉਛਲ ਕੇ ਆਉਂਦਾ ਹੈ. ਛਾਲ ਮਾਰ ਕੇ ਟੱਪੋ.';

  @override
  String get afterHoursCastCable => 'ਕੇਬਲ ਕੋਇਲ';

  @override
  String get afterHoursCastCableLine =>
      'ਫਰਸ਼ ਜਾਂ ਛੱਤ \'ਤੇ ਨੀਵੀਂ ਹੁੰਦੀ ਹੈ. ਛਾਲ ਮਾਰ ਕੇ ਟੱਪੋ.';

  @override
  String get afterHoursCastBanner => 'ਬਫਰਿੰਗ ਬੈਨਰ';

  @override
  String get afterHoursCastBannerLine =>
      'ਸਾਈਨ ਦੇ ਹੇਠੋਂ ਸਲਾਈਡ ਕਰੋ. ਇਸਦਾ ਖੰਭਾ ਦੂਜੇ ਪਾਸੇ ਕੰਧ ਹੈ.';

  @override
  String get afterHoursCastSkipIntro => 'ਇੰਟਰੋ ਛੱਡੋ';

  @override
  String get afterHoursCastSkipIntroLine =>
      'ਤਿੰਨ ਸਕਿੰਟ ਦੀ ਤੇਜ਼ ਦੌੜ ਜੋ ਸਭ ਕੁਝ ਤੋੜ ਦਿੰਦੀ ਹੈ.';

  @override
  String get afterHoursCastPopcorn => 'ਪੌਪਕੌਰਨ';

  @override
  String get afterHoursCastRollingReel => 'ਖੁੱਲ੍ਹੀ ਰੀਲ';

  @override
  String get afterHoursCastRollingReelLine =>
      'ਤੁਹਾਡੇ ਨਾਲੋਂ ਤੇਜ਼ ਲੇਨ ਵਿੱਚ ਰਿੜ੍ਹਦੀ ਹੈ. ਛਾਲ ਮਾਰੋ.';

  @override
  String get afterHoursCastUsher => 'ਸਿਨੇਮਾ ਕਰਮੀ';

  @override
  String get afterHoursCastUsherLine =>
      'ਤੁਹਾਡੇ ਵੱਲ ਆਉਂਦਾ ਹੈ ਤੇ ਇੱਕ ਵਾਰ ਲੇਨ ਬਦਲਦਾ ਹੈ.';

  @override
  String get afterHoursCastVelvetRope => 'ਮਖਮਲੀ ਰੱਸੀ';

  @override
  String get afterHoursCastVelvetRopeLine => 'ਨੀਵੀਂ ਹੈ. ਛਾਲ ਮਾਰੋ ਜਾਂ ਲੇਨ ਬਦਲੋ.';

  @override
  String get afterHoursCastPopcornCart => 'ਪੌਪਕੌਰਨ ਕਾਰਟ';

  @override
  String get afterHoursCastPopcornCartLine =>
      'ਛਾਲ ਮਾਰਨ ਲਈ ਬਹੁਤ ਉੱਚੀ ਹੈ. ਲੇਨ ਬਦਲੋ.';

  @override
  String get afterHoursCastFrontRowPass => 'ਫਰੰਟ ਰੋ ਪਾਸ';

  @override
  String get afterHoursCastMagnet => 'ਚੁੰਬਕ';

  @override
  String get afterHoursCastMagnetLine =>
      '8 ਸਕਿੰਟਾਂ ਲਈ ਹਰ ਲੇਨ ਤੋਂ ਟਿਕਟਾਂ ਖਿੱਚਦਾ ਹੈ.';

  @override
  String get afterHoursCastTicket => 'ਟਿਕਟ';

  @override
  String get afterHoursCastBug => 'ਵਿਘਨ ਬੱਗ';

  @override
  String get afterHoursCastBugLine => 'ਬਿਨਾਂ ਦਿਸ਼ਾ ਘੁੰਮਦਾ ਰਹਿੰਦਾ ਹੈ.';

  @override
  String get afterHoursCastTangle => 'ਉਲਝੀ ਤਾਰ';

  @override
  String get afterHoursCastTangleLine =>
      'ਹੌਲੀ-ਹੌਲੀ ਤੁਹਾਡੇ ਪਲੱਗ ਦਾ ਪਿੱਛਾ ਕਰਦੀ ਹੈ.';

  @override
  String get afterHoursCastStatic => 'ਸਥਿਰ';

  @override
  String get afterHoursCastStaticLine =>
      'ਇੱਕ ਬੰਦ ਸੈੱਲ. ਹਰ ਤੀਜੇ ਸਿਗਨਲ \'ਤੇ ਇੱਕ ਆਉਂਦਾ ਹੈ.';

  @override
  String get afterHoursCastBrick => 'ਪਾਵਰ ਬ੍ਰਿਕ';

  @override
  String get afterHoursCastBrickLine => 'ਹਰ ਪੰਜਵੇਂ ਸਿਗਨਲ \'ਤੇ 2×2 ਬਲਾਕ.';

  @override
  String get afterHoursCastGhost => 'ਭੂਤ';

  @override
  String get afterHoursCastGhostLine =>
      '5 ਸਕਿੰਟਾਂ ਲਈ ਕਿਨਾਰੇ ਛੱਡ ਕੇ ਸਭ ਵਿੱਚੋਂ ਲੰਘੋ.';

  @override
  String get afterHoursCastSnip => 'ਕੈਂਚੀ ਕੱਟ';

  @override
  String get afterHoursCastSnipLine => 'ਬੋਨਸ ਅੰਕਾਂ ਲਈ ਕੇਬਲ ਅੱਧੀ ਕੱਟਦਾ ਹੈ.';

  @override
  String get afterHoursCastSignal => 'ਸਿਗਨਲ';

  @override
  String get afterHoursCastSignalLine => 'ਅੰਕ, ਅਤੇ ਦੋ ਹੋਰ ਹਿੱਸੇ.';

  @override
  String get afterHoursCastShelfCat => 'ਸ਼ੈਲਫ ਬਿੱਲੀ';

  @override
  String get afterHoursCastShelfCatLine =>
      'ਆਉਂਦੇ ਕੇਸ ਨੂੰ ਪੰਜਾ ਮਾਰਦੀ ਹੈ, ਤਾਂ ਉਹ ਤੇਜ਼ ਸਲਾਈਡ ਕਰਦਾ ਹੈ.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray ਕੇਸ';

  @override
  String get afterHoursCastBluCaseLine =>
      'ਲਾਈਬ੍ਰੇਰੀ ਦਾ ਇੱਕ ਸਿਰਲੇਖ. ਵਾਧੂ ਕਿਨਾਰਾ ਕੱਟਿਆ ਜਾਂਦਾ ਹੈ.';

  @override
  String get afterHoursCastSteelbook => 'ਸਟੀਲਬੁੱਕ';

  @override
  String get afterHoursCastSteelbookLine =>
      'ਹਰ ਦਸਵਾਂ ਕੇਸ. ਬਹੁਤ ਤੇਜ਼ ਸਲਾਈਡ ਕਰਦਾ ਹੈ.';

  @override
  String get afterHoursCastPerfect => 'ਪਰਫੈਕਟ ਡ੍ਰੌਪ';

  @override
  String get afterHoursCastPerfectLine =>
      'ਬਿਲਕੁਲ ਸਹੀ ਟਿਕਾਓ ਤੇ ਢੇਰ ਥੋੜ੍ਹਾ ਚੌੜਾ ਹੋ ਜਾਂਦਾ ਹੈ.';

  @override
  String get afterHoursCastBoxSet => 'ਬਾਕਸ ਸੈੱਟ';

  @override
  String get afterHoursCastBoxSetLine =>
      'ਲਗਾਤਾਰ 3 ਪਰਫੈਕਟ ਡ੍ਰੌਪ ਇਸਨੂੰ ਕਾਫੀ ਚੌੜਾ ਕਰਦੇ ਹਨ.';

  @override
  String get afterHoursCastDeadPixel => 'ਡੈੱਡ ਪਿਕਸਲ';

  @override
  String get afterHoursCastDeadPixelLine =>
      'ਸਾਫ ਬਲਾਕਾਂ ਤੋਂ ਡਿੱਗਦਾ ਹੈ. ਫੜਨ \'ਤੇ ਸਕ੍ਰਬਰ ਛੋਟਾ ਹੁੰਦਾ ਹੈ.';

  @override
  String get afterHoursCastMacroblock => 'ਮੈਕਰੋਬਲਾਕ';

  @override
  String get afterHoursCastMacroblockLine =>
      'ਇੱਕ ਵਾਰ ਮਾਰਨ \'ਤੇ ਸਾਫ ਹੋ ਜਾਂਦਾ ਹੈ.';

  @override
  String get afterHoursCastKeyframe => 'ਕੀਫ੍ਰੇਮ';

  @override
  String get afterHoursCastKeyframeLine => '3 ਵਾਰ ਮਾਰਨ \'ਤੇ ਪਾਵਰਅੱਪ ਛੱਡਦਾ ਹੈ.';

  @override
  String get afterHoursCastHdrLine => '8 ਸਕਿੰਟਾਂ ਲਈ ਦੁੱਗਣਾ ਚੌੜਾ ਸਕ੍ਰਬਰ.';

  @override
  String get afterHoursCastBufferNet => 'ਬਫਰ';

  @override
  String get afterHoursCastBufferNetLine =>
      'ਸਕ੍ਰਬਰ ਦੇ ਹੇਠਾਂ ਜਾਲ, ਜੋ ਇੱਕ ਵਾਰ ਖੁੰਝਣ ਤੋਂ ਬਚਾਉਂਦਾ ਹੈ.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'ਛਾਲ ਲਈ ਟੈਪ ਕਰੋ, ਹਵਾ ਵਿੱਚ ਪਾਸਾ ਪਲਟਣ ਲਈ ਫਿਰ ਟੈਪ ਕਰੋ. ਸਲਾਈਡ ਲਈ ਆਪਣੇ ਪਾਸੇ ਸਵਾਈਪ ਕਰੋ.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'ਖੱਬੇ ਤੇ ਸੱਜੇ ਸਕ੍ਰਬਰ ਸਲਾਈਡ ਕਰਦੇ ਹਨ.';

  @override
  String get remoteMediaNotificationTitle => 'ਰਿਮੋਟ ਪਲੇਬੈਕ ਸੂਚਨਾ';

  @override
  String get remoteMediaNotificationSubtitle =>
      'ਦੂਜੇ ਡਿਵਾਈਸ \'ਤੇ ਦੇਖਣ ਵੇਲੇ ਸਿਸਟਮ ਮੀਡੀਆ ਕੰਟਰੋਲ ਦਿਖਾਓ';

  @override
  String get remoteActivityWatching => 'Moonfin \'ਤੇ ਦੇਖ ਰਹੇ ਹੋ';

  @override
  String get remoteActivityListening => 'Moonfin \'ਤੇ ਸੁਣ ਰਹੇ ਹੋ';

  @override
  String get clickpadSeeking => 'ਕਲਿੱਕਪੈਡ ਸੀਕਿੰਗ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';

  @override
  String get clickpadSeekingDescription =>
      'ਖੱਬੇ, ਸੱਜੇ ਅਤੇ ਟੱਚਪੈਡ ਸਵਾਈਪ ਕਦੋਂ ਸੀਕ ਕਰ ਸਕਦੇ ਹਨ. ਨਹੀਂ ਤਾਂ ਪਹਿਲੀ ਵਾਰ ਸਿਰਫ ਕੰਟਰੋਲ ਖੁੱਲ੍ਹਦੇ ਹਨ.';

  @override
  String get clickpadSeekingControlsVisible => 'ਜਦੋਂ ਕੰਟਰੋਲ ਦਿਖਾਈ ਦੇ ਰਹੇ ਹੋਣ';

  @override
  String get clickpadSeekingPausedOnly => 'ਸਿਰਫ ਰੋਕੇ ਹੋਣ ਵੇਲੇ';

  @override
  String get topNavbarStyle => 'ਟੌਪ ਬਾਰ ਸਟਾਈਲ';

  @override
  String get topNavbarStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get topNavbarStyleTabline => 'ਟੈਬਲਾਈਨ';

  @override
  String get topNavbarStyleAtlas => 'ਐਟਲਸ';

  @override
  String get topNavbarStyleClassicHint => 'ਮਿਆਰੀ ਬਾਰ';

  @override
  String get topNavbarStyleTablineHint =>
      'ਅੰਡਰਲਾਈਨ ਵਾਲੇ ਟੈਕਸਟ ਟੈਬ, ਬਿਨਾਂ ਬਾਕਸ ਦੇ';

  @override
  String get topNavbarStyleAtlasHint =>
      'ਟੈਬਾਂ ਸ਼ਾਰਟਕੱਟ ਅਤੇ ਆਰਟਵਰਕ ਵਾਲਾ ਪੈਨਲ ਖੋਲ੍ਹਦੀਆਂ ਹਨ';

  @override
  String get sidebarStyle => 'ਸਾਈਡਬਾਰ ਸਟਾਈਲ';

  @override
  String get sidebarStyleClassic => 'ਕਲਾਸਿਕ';

  @override
  String get sidebarStyleReel => 'ਰੀਲ';

  @override
  String get sidebarStyleMosaic => 'ਮੋਜ਼ੇਕ';

  @override
  String get sidebarStyleClassicHint => 'ਮਿਆਰੀ ਸਾਈਡਬਾਰ';

  @override
  String get sidebarStyleReelHint => 'ਇੱਕ ਚੱਕਰ ਜੋ ਸੈਕਸ਼ਨਾਂ ਵਿਚਕਾਰ ਘੁੰਮਦਾ ਹੈ';

  @override
  String get sidebarStyleMosaicHint => 'ਲਾਈਬ੍ਰੇਰੀ ਆਰਟਵਰਕ ਵਾਲੀਆਂ ਟਾਈਲਾਂ ਦਾ ਪੈਨਲ';

  @override
  String navContinueIn(String section) {
    return '$section ਵਿੱਚ ਜਾਰੀ ਰੱਖੋ';
  }

  @override
  String navFeatured(String title) {
    return 'ਖਾਸ: $title';
  }

  @override
  String get navOpenMenu => 'ਮੀਨੂ ਖੋਲ੍ਹੋ';

  @override
  String get navReelSwipeHint => 'ਘੁਮਾਉਣ ਲਈ ਸਵਾਈਪ ਕਰੋ, ਜਾਣ ਲਈ ਵਿਚਕਾਰ ਟੈਪ ਕਰੋ';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'ਕਿਉਂਕਿ ਤੁਹਾਨੂੰ $genres ਪਸੰਦ ਹਨ';
  }

  @override
  String get siloSectionBecauseYouWatched => 'ਕਿਉਂਕਿ ਤੁਸੀਂ ਦੇਖਿਆ';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'ਕਿਉਂਕਿ ਤੁਸੀਂ $title ਦੇਖਿਆ';
  }

  @override
  String get siloSectionForYou => 'ਤੁਹਾਡੇ ਲਈ';

  @override
  String get siloSectionHiddenGems => 'ਲੁਕਵੇਂ ਹੀਰੇ';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'ਤੁਹਾਡੀ ਲਾਈਬ੍ਰੇਰੀ ਵਿੱਚ ਉੱਚ ਰੇਟਿੰਗ ਵਾਲੇ';

  @override
  String get siloSectionNextInYourSeries => 'ਤੁਹਾਡੀਆਂ ਸੀਰੀਜ਼ ਵਿੱਚ ਅੱਗੇ';

  @override
  String get siloSectionPickedFromYourHistory => 'ਤੁਹਾਡੇ ਇਤਿਹਾਸ ਵਿੱਚੋਂ ਚੁਣੇ ਗਏ';

  @override
  String get siloSectionPopularOnServer => 'ਇਸ ਸਰਵਰ \'ਤੇ ਪ੍ਰਸਿੱਧ';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'ਤੁਹਾਡੇ ਵਰਗੇ ਪ੍ਰੋਫਾਈਲਾਂ ਨੇ ਪਸੰਦ ਕੀਤਾ';

  @override
  String get siloSectionRandomPicks => 'ਬੇਤਰਤੀਬ ਚੋਣਾਂ';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਆਡੀਓਬੁੱਕਾਂ';

  @override
  String get siloSectionRecentlyAddedEbooks => 'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਈ-ਬੁੱਕਾਂ';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return '$library ਵਿੱਚ ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਮਾਂਗਾ';

  @override
  String get siloSectionRecentlyAddedMovies => 'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਫਿਲਮਾਂ';

  @override
  String get siloSectionRecentlyAddedTv => 'ਹਾਲ ਹੀ ਵਿੱਚ ਸ਼ਾਮਲ ਟੀਵੀ ਸ਼ੋਅ';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਹੋਈਆਂ ਆਡੀਓਬੁੱਕਾਂ';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਹੋਈਆਂ ਈ-ਬੁੱਕਾਂ';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return '$library ਵਿੱਚ ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਹੋਏ ਐਪੀਸੋਡ';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return '$library ਵਿੱਚ ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼';
  }

  @override
  String get siloSectionRecentlyReleasedManga =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਹੋਇਆ ਮਾਂਗਾ';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'ਹਾਲ ਹੀ ਵਿੱਚ ਰਿਲੀਜ਼ ਹੋਈਆਂ ਫਿਲਮਾਂ';

  @override
  String get siloSectionRecommendedForYou => 'ਤੁਹਾਡੇ ਲਈ ਸਿਫਾਰਸ਼ਾਂ';

  @override
  String get siloSectionReturningShows => 'ਵਾਪਸ ਆਉਣ ਵਾਲੇ ਸ਼ੋਅ';

  @override
  String get siloSectionSeasonalChristmasClassics => 'ਕ੍ਰਿਸਮਸ ਕਲਾਸਿਕਸ';

  @override
  String get siloSectionSeasonalChristmasComedies => 'ਕ੍ਰਿਸਮਸ ਕਾਮੇਡੀ ਫਿਲਮਾਂ';

  @override
  String get siloSectionSeasonalChristmasFamily => 'ਪਰਿਵਾਰਕ ਕ੍ਰਿਸਮਸ';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'ਕ੍ਰਿਸਮਸ ਮਨਪਸੰਦ';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark ਕ੍ਰਿਸਮਸ';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'ਕ੍ਰਿਸਮਸ ਰੋਮਾਂਟਿਕ ਕਾਮੇਡੀ';

  @override
  String get siloSectionSeasonalEasterFaith => 'ਈਸਟਰ ਕਹਾਣੀਆਂ';

  @override
  String get siloSectionSeasonalEasterFamily => 'ਈਸਟਰ ਫਿਲਮਾਂ';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'ਪਰਿਵਾਰਕ ਮਨਪਸੰਦ';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'ਪਰਿਵਾਰਕ ਫਿਲਮ ਨਾਈਟ';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'ਐਨੀਮੇਟਡ ਹੈਲੋਵੀਨ';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'ਪਰਿਵਾਰਕ ਹੈਲੋਵੀਨ';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'ਹੈਲੋਵੀਨ ਮਨਪਸੰਦ';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'ਹੈਲੋਵੀਨ ਹੌਰਰ';

  @override
  String get siloSectionSeasonalHalloweenTv => 'ਹੈਲੋਵੀਨ ਟੀਵੀ';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'ਨਵੇਂ ਸਾਲ ਦੀਆਂ ਫਿਲਮਾਂ';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'ਸ਼ਨੀਵਾਰ ਸਵੇਰ ਦੇ ਕਾਰਟੂਨ';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'ਸ਼ਨੀਵਾਰ ਸਵੇਰ ਦੇ ਮਨਪਸੰਦ';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90 ਦੇ ਦਹਾਕੇ ਦੀਆਂ ਸ਼ਨੀਵਾਰ ਸਵੇਰਾਂ';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'ਆਇਰਿਸ਼ ਫਿਲਮਾਂ';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'ਆਇਰਿਸ਼ ਟੀਵੀ';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'ਗਰਮੀਆਂ ਦੇ ਬਲਾਕਬਸਟਰ';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'ਗਰਮੀਆਂ ਦੀਆਂ ਕਲਾਸਿਕ ਫਿਲਮਾਂ';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'ਗਰਮੀਆਂ ਦੀਆਂ ਯਾਦਾਂ';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'ਥੈਂਕਸਗਿਵਿੰਗ ਫਿਲਮਾਂ';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'ਖੁਸ਼ਨੁਮਾ ਮਨਪਸੰਦ';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'ਵੈਲੇਨਟਾਈਨ ਦੇ ਮਨਪਸੰਦ';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'ਕਲਾਸਿਕ ਪ੍ਰੇਮ ਕਹਾਣੀਆਂ';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'ਰੋਮਾਂਟਿਕ ਡਰਾਮੇ';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'ਵੈਲੇਨਟਾਈਨ ਰੋਮ-ਕੌਮ';

  @override
  String get siloSectionSeasonalPicks => 'ਮੌਸਮੀ ਚੋਣਾਂ';

  @override
  String siloSectionTopGenre(String genre) {
    return 'ਸਿਖਰਲੇ $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'ਅੱਜ ਦੀਆਂ ਸਿਖਰਲੀਆਂ ਚੋਣਾਂ';

  @override
  String get siloSectionTopRated => 'ਸਿਖਰਲੀ ਰੇਟਿੰਗ';

  @override
  String get siloSectionTopRatedMovies => 'ਉੱਚ ਰੇਟਿੰਗ ਵਾਲੀਆਂ ਫਿਲਮਾਂ';

  @override
  String get siloSectionTopRatedTv => 'ਉੱਚ ਰੇਟਿੰਗ ਵਾਲੇ ਟੀਵੀ ਸ਼ੋਅ';

  @override
  String get siloSectionTrendingOnServer => 'ਸਰਵਰ \'ਤੇ ਟ੍ਰੈਂਡਿੰਗ';

  @override
  String get siloSectionTrendingThisWeek => 'ਇਸ ਹਫਤੇ ਟ੍ਰੈਂਡਿੰਗ';

  @override
  String get recordingsScopeMine => 'ਮੇਰੀਆਂ';

  @override
  String get recordingsScopeEveryone => 'ਸਭ';

  @override
  String get myRecordings => 'ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ';

  @override
  String get myRecordingsEmpty =>
      'ਤੁਹਾਡੇ ਵੱਲੋਂ ਤੈਅ ਕੀਤੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ ਇੱਥੇ ਦਿਖਣਗੀਆਂ.';

  @override
  String get addToMyRecordings => 'ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get addedToMyRecordings => 'ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ ਵਿੱਚ ਸ਼ਾਮਲ ਕੀਤਾ ਗਿਆ';

  @override
  String get addSeriesToMyRecordings =>
      'ਸੀਰੀਜ਼ ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ ਵਿੱਚ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String ownerRecordingOne(String name) {
    return '$name ਇਸ ਨੂੰ ਰਿਕਾਰਡ ਕਰ ਰਿਹਾ ਹੈ';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first ਅਤੇ $second ਇਸ ਨੂੰ ਰਿਕਾਰਡ ਕਰ ਰਹੇ ਹਨ';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਹੋਰ ਯੂਜ਼ਰ ਇਸ ਨੂੰ ਰਿਕਾਰਡ ਕਰ ਰਹੇ ਹਨ',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name ਵੀ ਇਸ ਦੀ ਉਡੀਕ ਕਰ ਰਿਹਾ ਹੈ';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first ਅਤੇ $second ਵੀ ਇਸ ਦੀ ਉਡੀਕ ਕਰ ਰਹੇ ਹਨ';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ਹੋਰ ਯੂਜ਼ਰ ਵੀ ਇਸ ਦੀ ਉਡੀਕ ਕਰ ਰਹੇ ਹਨ',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'ਇਹ $name ਦੀ \"ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ\" ਸੂਚੀ ਵਿੱਚ ਵੀ ਹੈ. ਰੱਦ ਕਰਨ ਨਾਲ ਇਹ ਸਭ ਲਈ ਰੁਕ ਜਾਵੇਗੀ.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'ਇਹ $first ਅਤੇ $second ਦੀ \"ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ\" ਸੂਚੀ ਵਿੱਚ ਵੀ ਹੈ. ਰੱਦ ਕਰਨ ਨਾਲ ਇਹ ਸਭ ਲਈ ਰੁਕ ਜਾਵੇਗੀ.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ਹੋਰ ਯੂਜ਼ਰਾਂ ਕੋਲ ਵੀ ਇਹ ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ ਵਿੱਚ ਹੈ. ਰੱਦ ਕਰਨ ਨਾਲ ਇਹ ਸਾਰਿਆਂ ਲਈ ਬੰਦ ਹੋ ਜਾਵੇਗਾ.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name ਕੋਲ ਵੀ ਇਹ \'ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ\' ਵਿੱਚ ਹੈ. ਮਿਟਾਉਣ ਨਾਲ ਇਹ ਸਾਰਿਆਂ ਲਈ ਹਟ ਜਾਵੇਗਾ.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first ਅਤੇ $second ਕੋਲ ਵੀ ਇਹ \'ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ\' ਵਿੱਚ ਹੈ. ਮਿਟਾਉਣ ਨਾਲ ਇਹ ਸਾਰਿਆਂ ਲਈ ਹਟ ਜਾਵੇਗਾ.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ਹੋਰ ਯੂਜ਼ਰਾਂ ਕੋਲ ਵੀ ਇਹ ਮੇਰੀਆਂ ਰਿਕਾਰਡਿੰਗਾਂ ਵਿੱਚ ਹੈ. ਮਿਟਾਉਣ ਨਾਲ ਇਹ ਸਾਰਿਆਂ ਲਈ ਹਟ ਜਾਵੇਗਾ.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'ਰੱਖੋ';

  @override
  String get sharedCancelForEveryone => 'ਸਾਰਿਆਂ ਲਈ ਰੱਦ ਕਰੋ';

  @override
  String get sharedDeleteForEveryone => 'ਸਾਰਿਆਂ ਲਈ ਮਿਟਾਓ';

  @override
  String get sharedSeriesChange =>
      'ਹੋਰ ਯੂਜ਼ਰ ਵੀ ਇਹ ਸੀਰੀਜ਼ ਰਿਕਾਰਡ ਕਰਦੇ ਹਨ. ਬਦਲਾਅ ਸਾਰਿਆਂ \'ਤੇ ਲਾਗੂ ਹੁੰਦੇ ਹਨ.';

  @override
  String get sharedKeepAsIs => 'ਇਵੇਂ ਹੀ ਰੱਖੋ';

  @override
  String get sharedChangeForEveryone => 'ਸਾਰਿਆਂ ਲਈ ਬਦਲੋ';

  @override
  String get showOriginalTitle => 'ਮੂਲ ਸਿਰਲੇਖ ਦਿਖਾਓ';

  @override
  String get showOriginalTitleDetailsDescription =>
      'ਜੇਕਰ ਮੂਲ ਸਿਰਲੇਖ ਸਥਾਨਕ ਸਿਰਲੇਖ ਤੋਂ ਵੱਖਰਾ ਹੋਵੇ, ਤਾਂ ਵੇਰਵੇ ਵਾਲੇ ਪੰਨਿਆਂ \'ਤੇ ਦਿਖਾਓ';

  @override
  String get showOriginalTitleLibraryDescription =>
      'ਜੇਕਰ ਮੂਲ ਸਿਰਲੇਖ ਸਥਾਨਕ ਸਿਰਲੇਖ ਤੋਂ ਵੱਖਰਾ ਹੋਵੇ, ਤਾਂ ਲਾਈਬ੍ਰੇਰੀ ਆਈਟਮਾਂ \'ਤੇ ਦਿਖਾਓ';

  @override
  String get originalTitleModeOff => 'ਬੰਦ';

  @override
  String get originalTitleModeReplace => 'ਮੂਲ ਸਿਰਲੇਖ ਦਿਖਾਓ';

  @override
  String get originalTitleModeSubtitle => 'ਉਪ-ਸਿਰਲੇਖ ਵਜੋਂ ਦਿਖਾਓ';

  @override
  String get originalTitleModeParentheses => 'ਬ੍ਰੈਕਟਾਂ ਵਿੱਚ ਦਿਖਾਓ';

  @override
  String get readerLayoutSingle => 'ਇੱਕ ਪੰਨਾ';

  @override
  String get readerLayoutTwoPage => 'ਦੋ ਪੰਨੇ';

  @override
  String get readerLayoutVertical => 'ਲੰਬਕਾਰੀ';

  @override
  String get readerRightToLeft => 'ਸੱਜੇ ਤੋਂ ਖੱਬੇ (ਮਾਂਗਾ)';

  @override
  String get readerLeftToRight => 'ਖੱਬੇ ਤੋਂ ਸੱਜੇ';

  @override
  String get readerThumbnails => 'ਥੰਬਨੇਲ';

  @override
  String get readerHighlight => 'ਹਾਈਲਾਈਟ ਕਰੋ';

  @override
  String get readerHighlightSaved => 'ਹਾਈਲਾਈਟ ਸੁਰੱਖਿਅਤ ਹੋ ਗਿਆ';

  @override
  String get readerTextSelected => 'ਟੈਕਸਟ ਚੁਣਿਆ ਗਿਆ';

  @override
  String get readerSearchInDocument => 'ਦਸਤਾਵੇਜ਼ ਵਿੱਚ ਖੋਜ ਕਰੋ';

  @override
  String get readerContents => 'ਸਮੱਗਰੀ';

  @override
  String get readerHighlights => 'ਹਾਈਲਾਈਟਸ';

  @override
  String get readerNoHighlights => 'ਅਜੇ ਕੋਈ ਹਾਈਲਾਈਟ ਨਹੀਂ';

  @override
  String get readerSettings => 'ਪੜ੍ਹਨ ਦੀਆਂ ਸੈਟਿੰਗਾਂ';

  @override
  String get readerThemeOriginal => 'ਮੂਲ';

  @override
  String get readerThemePaper => 'ਕਾਗਜ਼';

  @override
  String get readerThemeQuiet => 'ਸ਼ਾਂਤ';

  @override
  String get readerThemeCalm => 'ਸ਼ਾਂਤ';

  @override
  String get readerThemeNight => 'ਰਾਤ';

  @override
  String get readerFontSystem => 'ਸਿਸਟਮ';

  @override
  String get readerFontSerif => 'ਸੈਰਿਫ';

  @override
  String get readerFontSans => 'ਸੈਂਸ';

  @override
  String get readerFontMono => 'ਮੋਨੋ';

  @override
  String get readerJustify => 'ਦੋਵੇਂ ਪਾਸਿਓਂ ਬਰਾਬਰ';

  @override
  String get readerBold => 'ਬੋਲਡ';

  @override
  String get readerScroll => 'ਸਕ੍ਰੋਲ';

  @override
  String get readerInvertColors => 'ਰੰਗ ਉਲਟਾਓ';

  @override
  String get readerMarkRead => 'ਪੜ੍ਹਿਆ ਵਜੋਂ ਮਾਰਕ ਕਰੋ';

  @override
  String get readerReload => 'ਮੁੜ ਲੋਡ ਕਰੋ';

  @override
  String get readerFontBook => 'ਕਿਤਾਬ';

  @override
  String get readerLinkFailed => 'ਇਹ ਲਿੰਕ ਨਹੀਂ ਖੋਲ੍ਹਿਆ ਜਾ ਸਕਿਆ';

  @override
  String get readerFitPage => 'ਪੰਨਾ ਫਿਟ ਕਰੋ';

  @override
  String get readerFitWidth => 'ਚੌੜਾਈ ਫਿਟ ਕਰੋ';

  @override
  String get readerFitHeight => 'ਉਚਾਈ ਫਿਟ ਕਰੋ';

  @override
  String get readerZoom => 'ਜ਼ੂਮ';

  @override
  String get readerReadNextIssue => 'ਅਗਲਾ ਅੰਕ ਪੜ੍ਹੋ';

  @override
  String get readerPdfWrongPassword => 'ਇਸ ਪਾਸਵਰਡ ਨਾਲ ਇਹ PDF ਨਹੀਂ ਖੁੱਲ੍ਹਦਾ';

  @override
  String get shufflePickBadge => 'ਚੁਣਨ ਵਿੱਚ ਮਦਦ ਕਰੋ';

  @override
  String shufflePickProgress(int current, int total) {
    return '$total ਵਿੱਚੋਂ ਸਵਾਲ $current';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$total ਵਿੱਚੋਂ $current';
  }

  @override
  String get shufflePickYourAnswers => 'ਤੁਹਾਡੇ ਜਵਾਬ';

  @override
  String get shufflePickChange => 'ਬਦਲੋ';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'ਸਵਾਲ $number';
  }

  @override
  String get shufflePickTypeTitle => 'ਫਿਲਮ ਜਾਂ ਸ਼ੋਅ?';

  @override
  String get shufflePickTypeSub =>
      'ਇੱਕ ਚੁਣੋ, ਜਾਂ ਦੋਵਾਂ ਵਿੱਚੋਂ ਕੋਈ ਵੀ ਚੱਲਣ ਦਿਓ.';

  @override
  String get shufflePickMovie => 'ਇੱਕ ਫਿਲਮ';

  @override
  String get shufflePickShow => 'ਇੱਕ ਸ਼ੋਅ';

  @override
  String get shufflePickEither => 'ਕੋਈ ਵੀ';

  @override
  String get shufflePickAnythingGoes => 'ਸਭ ਕੁਝ ਚੱਲੇਗਾ';

  @override
  String get shufflePickMovieOrShow => 'ਫਿਲਮ ਜਾਂ ਸ਼ੋਅ';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ਫਿਲਮਾਂ',
      one: '1 ਫਿਲਮ',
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
      other: '$countString ਸ਼ੋਅ',
      one: '1 ਸ਼ੋਅ',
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
      other: '$countString ਟਾਈਟਲ',
      one: '1 ਟਾਈਟਲ',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'ਕਿਹੜੀ ਲਾਈਬ੍ਰੇਰੀ?';

  @override
  String get shufflePickLibrarySubMovies =>
      'ਸਿਰਫ ਫਿਲਮਾਂ ਵਾਲੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ ਦਿਖਾਈਆਂ ਗਈਆਂ ਹਨ.';

  @override
  String get shufflePickLibrarySubShows =>
      'ਸਿਰਫ ਸ਼ੋਅ ਵਾਲੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ ਦਿਖਾਈਆਂ ਗਈਆਂ ਹਨ.';

  @override
  String get shufflePickLibrarySubBoth =>
      'ਸਿਰਫ ਫਿਲਮਾਂ ਜਾਂ ਸ਼ੋਅ ਵਾਲੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ ਦਿਖਾਈਆਂ ਗਈਆਂ ਹਨ.';

  @override
  String get shufflePickAllLibraries => 'ਸਾਰੀਆਂ ਲਾਈਬ੍ਰੇਰੀਆਂ';

  @override
  String get shufflePickGenreTitle => 'ਕੋਈ ਖਾਸ ਸ਼ੈਲੀ ਪਸੰਦ ਹੈ?';

  @override
  String get shufflePickGenreSub => 'ਇੱਕ ਚੁਣੋ, ਜਾਂ ਕੋਈ ਵੀ ਰਹਿਣ ਦਿਓ.';

  @override
  String get shufflePickAnyGenre => 'ਕੋਈ ਵੀ ਸ਼ੈਲੀ';

  @override
  String get shufflePickTimeTitle => 'ਤੁਹਾਡੇ ਕੋਲ ਕਿੰਨਾ ਸਮਾਂ ਹੈ?';

  @override
  String get shufflePickTimeSub =>
      'ਅਸੀਂ ਸਿਰਫ ਉਹੀ ਫਿਲਮਾਂ ਚੁਣਾਂਗੇ ਜੋ ਇਸ ਸਮੇਂ ਵਿੱਚ ਫਿੱਟ ਆਉਣ.';

  @override
  String get shufflePickTimeShort => '90 ਮਿੰਟ ਤੋਂ ਘੱਟ';

  @override
  String get shufflePickTimeShortHint => 'ਕੁਝ ਛੋਟਾ ਜਿਹਾ';

  @override
  String get shufflePickTimeNormal => 'ਲਗਭਗ 2 ਘੰਟੇ';

  @override
  String get shufflePickTimeNormalHint => 'ਇੱਕ ਆਮ ਫਿਲਮੀ ਸ਼ਾਮ';

  @override
  String get shufflePickTimeLong => 'ਸ਼ਾਨਦਾਰ ਤੇ ਲੰਬੀ';

  @override
  String get shufflePickTimeLongHint => 'ਲੰਬੀਆਂ ਫਿਲਮਾਂ ਵੀ ਚੱਲਣਗੀਆਂ';

  @override
  String get shufflePickDoesntMatter => 'ਕੋਈ ਫਰਕ ਨਹੀਂ';

  @override
  String get shufflePickAnyLength => 'ਕੋਈ ਵੀ ਲੰਬਾਈ';

  @override
  String get shufflePickSeenTitle => 'ਪਹਿਲਾਂ ਦੇਖਿਆ ਹੈ?';

  @override
  String get shufflePickSeenSub =>
      'ਕੁਝ ਨਵਾਂ ਦੇਖੋ, ਜਾਂ ਕਿਸੇ ਪੁਰਾਣੇ ਮਨਪਸੰਦ ਨੂੰ ਦੁਬਾਰਾ ਦੇਖੋ.';

  @override
  String get shufflePickSomethingNew => 'ਕੁਝ ਨਵਾਂ';

  @override
  String get shufflePickSomethingNewHint => 'ਅਜੇ ਨਹੀਂ ਦੇਖਿਆ';

  @override
  String get shufflePickRewatch => 'ਇੱਕ ਵਾਰ ਫਿਰ';

  @override
  String get shufflePickRewatchHint => 'ਕੋਈ ਪੁਰਾਣਾ ਮਨਪਸੰਦ';

  @override
  String get shufflePickSeenOrNot => 'ਦੇਖਿਆ ਜਾਂ ਅਣਦੇਖਿਆ';

  @override
  String get shufflePickProgressTitle => 'ਕੁਝ ਨਵਾਂ ਜਾਂ ਦੇਖਣਾ ਜਾਰੀ ਰੱਖਣਾ ਹੈ?';

  @override
  String get shufflePickProgressSub =>
      'ਕੋਈ ਨਵਾਂ ਸ਼ੋਅ ਸ਼ੁਰੂ ਕਰੋ ਜਾਂ ਪਹਿਲਾਂ ਵਾਲਾ ਜਾਰੀ ਰੱਖੋ.';

  @override
  String get shufflePickStartNew => 'ਕੁਝ ਨਵਾਂ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get shufflePickStartNewHint => 'ਉਹ ਸ਼ੋਅ ਜੋ ਤੁਸੀਂ ਅਜੇ ਸ਼ੁਰੂ ਨਹੀਂ ਕੀਤੇ';

  @override
  String get shufflePickKeepWatching => 'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get shufflePickKeepWatchingHint =>
      'ਜਿੱਥੋਂ ਛੱਡਿਆ ਸੀ ਉੱਥੋਂ ਹੀ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get shufflePickNewOrStarted => 'ਨਵਾਂ ਜਾਂ ਸ਼ੁਰੂ ਕੀਤਾ';

  @override
  String get shufflePickSurprise => 'ਸਰਪ੍ਰਾਈਜ਼';

  @override
  String get shufflePickPicked => 'ਤੁਹਾਡੇ ਲਈ ਚੁਣਿਆ ਗਿਆ';

  @override
  String get shufflePickClosest => 'ਸਭ ਤੋਂ ਨੇੜਲਾ ਮੇਲ';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ਸਾਰੇ ਜਵਾਬਾਂ ਨਾਲ ਮੇਲ ਖਾਂਦਾ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ, ਇਸ ਲਈ ਇਹ ਚੋਣ ਤੁਹਾਡੇ $answers ਜਵਾਬਾਂ ਨੂੰ ਨਜ਼ਰਅੰਦਾਜ਼ ਕਰਦੀ ਹੈ.',
      one:
          'ਸਾਰੇ ਜਵਾਬਾਂ ਨਾਲ ਮੇਲ ਖਾਂਦਾ ਕੁਝ ਨਹੀਂ ਮਿਲਿਆ, ਇਸ ਲਈ ਇਹ ਚੋਣ ਤੁਹਾਡੇ $answers ਜਵਾਬ ਨੂੰ ਨਜ਼ਰਅੰਦਾਜ਼ ਕਰਦੀ ਹੈ.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'ਪਹਿਲਾਂ ਦੇਖਿਆ';

  @override
  String get shufflePickRelaxProgress => 'ਨਵਾਂ ਜਾਂ ਸ਼ੁਰੂ ਕੀਤਾ';

  @override
  String get shufflePickRelaxTime => 'ਸਮਾਂ';

  @override
  String get shufflePickRelaxGenre => 'ਸ਼ੈਲੀ';

  @override
  String get shufflePickRelaxLibrary => 'ਲਾਈਬ੍ਰੇਰੀ';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ਅਤੇ $second';
  }

  @override
  String get shufflePickMoreInfo => 'ਹੋਰ ਜਾਣਕਾਰੀ';

  @override
  String get shufflePickNotThisOne => 'ਇਹ ਨਹੀਂ';

  @override
  String get shufflePickShuffleAgain => 'ਦੁਬਾਰਾ ਸ਼ਫਲ ਕਰੋ';

  @override
  String get shufflePickStartOver => 'ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$totalString ਮੇਲਾਂ ਵਿੱਚੋਂ ਚੋਣ $current',
      one: '1 ਮੇਲ ਵਿੱਚੋਂ ਚੋਣ $current',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ਹੋਰ ਢੁਕਵੇਂ';

  @override
  String get shufflePickInProgress => 'ਜਾਰੀ ਹੈ';

  @override
  String get shufflePickNothing => 'ਚੁਣਨ ਲਈ ਕੁਝ ਨਹੀਂ ਹੈ';

  @override
  String get shufflePickLoadFailed => 'ਸਰਵਰ ਤੋਂ ਲੋਡ ਨਹੀਂ ਹੋ ਸਕਿਆ.';

  @override
  String get subtitleSyncTitle => 'ਆਡੀਓ ਨਾਲ ਸਿੰਕ ਕਰੋ';

  @override
  String get subtitleSyncAction => 'ਸਿੰਕ ਕਰੋ';

  @override
  String get subtitleSyncReset => 'ਟਾਈਮਿੰਗ ਰੀਸੈੱਟ ਕਰੋ';

  @override
  String get subtitleSyncOriginalTiming => 'ਮੂਲ ਟਾਈਮਿੰਗ';

  @override
  String get subtitleSyncHint =>
      'ਸਰਵਰ ਆਡੀਓ ਨੂੰ ਸੁਣਦਾ ਹੈ ਅਤੇ ਮਿਲਾਉਣ ਲਈ ਸਬਟਾਈਟਲਾਂ ਨੂੰ ਅੱਗੇ-ਪਿੱਛੇ ਕਰਦਾ ਹੈ. ਲੰਬੇ ਵੀਡੀਓ \'ਤੇ ਇਸ ਵਿੱਚ ਕੁਝ ਮਿੰਟ ਲੱਗ ਸਕਦੇ ਹਨ.';

  @override
  String get subtitleSyncQueued => 'ਸਰਵਰ ਦੀ ਉਡੀਕ ਹੈ';

  @override
  String get subtitleSyncAnalyzing => 'ਆਡੀਓ ਸੁਣਿਆ ਜਾ ਰਿਹਾ ਹੈ';

  @override
  String get subtitleSyncMatching => 'ਸਬਟਾਈਟਲ ਮਿਲਾਏ ਜਾ ਰਹੇ ਹਨ';

  @override
  String get subtitleSyncAlreadySynced =>
      'ਸਬਟਾਈਟਲ ਪਹਿਲਾਂ ਹੀ ਆਡੀਓ ਨਾਲ ਮੇਲ ਖਾਂਦੇ ਹਨ.';

  @override
  String get subtitleSyncNoMatch =>
      'ਇਹ ਸਬਟਾਈਟਲ ਆਡੀਓ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦੇ. ਇਹ ਸ਼ਾਇਦ ਕਿਸੇ ਹੋਰ ਰਿਲੀਜ਼ ਦੇ ਹਨ.';

  @override
  String get subtitleSyncNoAudio => 'ਸਰਵਰ ਇਸ ਵੀਡੀਓ ਦਾ ਆਡੀਓ ਨਹੀਂ ਪੜ੍ਹ ਸਕਦਾ.';

  @override
  String get subtitleSyncUnavailable =>
      'ਸਰਵਰ ਇਸ ਵੇਲੇ ਸਬਟਾਈਟਲ ਸਿੰਕ ਨਹੀਂ ਕਰ ਸਕਦਾ. ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get subtitleSyncChanged =>
      'ਸਿੰਕ ਹੋਣ ਦੌਰਾਨ ਸਬਟਾਈਟਲ ਬਦਲ ਗਏ. ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';

  @override
  String get subtitleSyncFailed => 'ਸਬਟਾਈਟਲ ਸਿੰਕ ਨਹੀਂ ਕੀਤੇ ਜਾ ਸਕੇ.';

  @override
  String get subtitleSyncResetDone => 'ਮੂਲ ਟਾਈਮਿੰਗ ਬਹਾਲ ਹੋ ਗਈ।';

  @override
  String get subtitleSyncError =>
      'ਸਰਵਰ ਦੇ ਸਬਟਾਈਟਲ ਸਿੰਕ ਨਾਲ ਸੰਪਰਕ ਨਹੀਂ ਹੋ ਸਕਿਆ.';

  @override
  String get subtitleSyncForbidden => 'ਇਹ ਅਕਾਊਂਟ ਸਬਟਾਈਟਲ ਸਿੰਕ ਨਹੀਂ ਕਰ ਸਕਦਾ.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'ਸਿੰਕ ਹੋ ਗਿਆ ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'ਸਰਵਰ ਅਜੇ ਵੀ ਸਿੰਕ ਕਰ ਰਿਹਾ ਹੈ. ਅਗਲੀ ਵਾਰ ਸਬਟਾਈਟਲ ਲੋਡ ਹੋਣ \'ਤੇ ਨਵੀਂ ਟਾਈਮਿੰਗ ਦਿਖਾਈ ਦੇਵੇਗੀ.';

  @override
  String get favoriteMoviesRow => 'ਮਨਪਸੰਦ ਫਿਲਮਾਂ';

  @override
  String get favoriteSeriesRow => 'ਮਨਪਸੰਦ ਸੀਰੀਜ਼';

  @override
  String get favoriteEpisodesRow => 'ਮਨਪਸੰਦ ਐਪੀਸੋਡ';

  @override
  String get favoritePeopleRow => 'ਮਨਪਸੰਦ ਲੋਕ';

  @override
  String get favoriteArtistsRow => 'ਮਨਪਸੰਦ ਕਲਾਕਾਰ';

  @override
  String get favoriteMusicVideosRow => 'ਮਨਪਸੰਦ ਸੰਗੀਤ ਵੀਡੀਓ';

  @override
  String get favoriteAlbumsRow => 'ਮਨਪਸੰਦ ਐਲਬਮਾਂ';

  @override
  String get favoriteSongsRow => 'ਮਨਪਸੰਦ ਗੀਤ';

  @override
  String get imdbListsTitle => 'IMDb ਸੂਚੀਆਂ';

  @override
  String get imdbListsSubtitle => 'IMDb ਚਾਰਟ ਕਤਾਰਾਂ ਨੂੰ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get tmdbListsTitle => 'TMDB ਸੂਚੀਆਂ';

  @override
  String get tmdbListsSubtitle => 'TMDB ਚਾਰਟ ਕਤਾਰਾਂ ਨੂੰ ਕ੍ਰਮਬੱਧ ਕਰੋ.';

  @override
  String get tmdbListsNeedsKey =>
      'ਇਸ ਫੀਚਰ ਨੂੰ ਵਰਤਣ ਲਈ Moonbase ਸੈਟਿੰਗਾਂ ਵਿੱਚ TMDB API ਕੁੰਜੀ ਕੌਂਫਿਗਰ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ.';

  @override
  String get seerrRowsTitle => 'Seerr ਕਤਾਰਾਂ';

  @override
  String get seerrRowsSubtitle => 'Seerr ਪੜਚੋਲ ਕਤਾਰਾਂ ਕੌਂਫਿਗਰ ਕਰੋ.';

  @override
  String get customRowsTitle => 'ਕਸਟਮ ਕਤਾਰਾਂ';

  @override
  String get customRowsSubtitle =>
      'ਉੱਨਤ: ਵੱਖ-ਵੱਖ ਸਰੋਤਾਂ ਤੋਂ ਕਸਟਮਾਈਜ਼ ਕੀਤੀਆਂ ਹੋਮ ਕਤਾਰਾਂ ਕੌਂਫਿਗਰ ਕਰੋ.';

  @override
  String get mediaTypeBadgesTitle => 'ਮੀਡੀਆ ਕਿਸਮ ਦੇ ਬੈਜ';

  @override
  String get mediaTypeBadgesSubtitle =>
      'ਬਾਹਰੀ ਹੋਮ ਕਤਾਰ ਕਾਰਡਾਂ \'ਤੇ ਫਿਲਮ / ਸੀਰੀਜ਼ ਲੇਬਲ ਦਿਖਾਓ';

  @override
  String get refreshCustomRowsTitle => 'ਕਸਟਮ ਕਤਾਰਾਂ ਤਾਜ਼ਾ ਕਰੋ';

  @override
  String get refreshCustomRowsSubtitle =>
      'ਕਸਟਮ ਕਤਾਰਾਂ ਦੇ ਕੈਸ਼ ਨੂੰ ਪੂਰੀ ਤਰ੍ਹਾਂ ਮੁੜ ਅਪਡੇਟ ਕਰੋ.';

  @override
  String get refreshCustomRowsProgressTitle => 'ਕਸਟਮ ਕਤਾਰਾਂ ਤਾਜ਼ਾ ਹੋ ਰਹੀਆਂ ਹਨ';

  @override
  String get refreshCustomRowsProgressBody =>
      'ਤੁਹਾਡੀਆਂ ਕਸਟਮ ਕਤਾਰਾਂ ਤਾਜ਼ਾ ਹੋ ਰਹੀਆਂ ਹਨ ਅਤੇ ਉਨ੍ਹਾਂ ਦੇ ਕੈਸ਼ ਅਪਡੇਟ ਹੋ ਰਹੇ ਹਨ...';

  @override
  String get refreshCustomRowsDone => 'ਤੁਹਾਡੀਆਂ ਕਸਟਮ ਕਤਾਰਾਂ ਤਾਜ਼ਾ ਹੋ ਗਈਆਂ ਹਨ.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'ਕਸਟਮ ਕਤਾਰਾਂ ਤਾਜ਼ਾ ਕਰਨ ਵਿੱਚ ਅਸਫਲ: $detail';
  }

  @override
  String get rewatchRowTitle => 'ਮੁੜ ਦੇਖੋ';

  @override
  String get displayRewatchRow => 'ਦੁਬਾਰਾ ਦੇਖਣ ਵਾਲੀ ਕਤਾਰ ਦਿਖਾਓ';

  @override
  String get displayRewatchRowSubtitle =>
      'ਹੋਮ ਸੈਕਸ਼ਨਾਂ ਵਿੱਚ ਦੁਬਾਰਾ ਦੇਖੋ ਕਤਾਰ ਦਿਖਾਓ.';

  @override
  String get rewatchSortDescription =>
      'ਪੂਰੀਆਂ ਹੋਈਆਂ ਆਈਟਮਾਂ ਨੂੰ ਕ੍ਰਮਬੱਧ ਕਰਨ ਦਾ ਤਰੀਕਾ ਚੁਣੋ';

  @override
  String get rewatchSortRecentlyWatched => 'ਹਾਲ ਹੀ ਵਿੱਚ ਦੇਖੇ ਗਏ';

  @override
  String get rewatchSortRandom => 'ਬੇਤਰਤੀਬ';

  @override
  String get rewatchIncludeMovies => 'ਫਿਲਮਾਂ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'ਦੁਬਾਰਾ ਦੇਖੋ ਕਤਾਰ ਵਿੱਚ ਦੇਖੀਆਂ ਗਈਆਂ ਫਿਲਮਾਂ ਦਿਖਾਓ';

  @override
  String get rewatchIncludeShows => 'ਸ਼ੋਅ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'ਦੁਬਾਰਾ ਦੇਖੋ ਕਤਾਰ ਵਿੱਚ ਦੇਖੇ ਗਏ ਟੀਵੀ ਸ਼ੋਅ ਦਿਖਾਓ';

  @override
  String get rewatchIncludeCollections => 'ਸੰਗ੍ਰਹਿ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'ਦੁਬਾਰਾ ਦੇਖੋ ਕਤਾਰ ਵਿੱਚ ਦੇਖੇ ਗਏ ਸੰਗ੍ਰਹਿ ਦਿਖਾਓ';

  @override
  String get homeRowKindCollections => 'ਸੰਗ੍ਰਹਿ ਕਤਾਰ';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return '$server ਤੋਂ ਸੰਗ੍ਰਹਿ ਕਤਾਰ';
  }

  @override
  String get homeRowKindGenres => 'ਸ਼ੈਲੀਆਂ ਦੀ ਕਤਾਰ';

  @override
  String get homeRowKindPlaylists => 'ਪਲੇਲਿਸਟਾਂ ਦੀ ਕਤਾਰ';

  @override
  String get homeRowKindAudio => 'ਆਡੀਓ ਕਤਾਰ';

  @override
  String get stillWatchingPromptDescription =>
      'ਲਗਾਤਾਰ X ਐਪੀਸੋਡਾਂ ਤੋਂ ਬਾਅਦ \'ਦੇਖਣਾ ਜਾਰੀ ਰੱਖੋ\' ਲਈ ਪੁੱਛੋ.';

  @override
  String get audioRedetectTitle =>
      'ਮੁੜ ਪਤਾ ਲਗਾਓ ਅਤੇ ਸਿਫਾਰਸ਼ੀ ਸੈਟਿੰਗਾਂ ਲਾਗੂ ਕਰੋ';

  @override
  String get audioRedetectSubtitle =>
      'ਆਡੀਓ ਦਾ ਮੁੜ ਪਤਾ ਲਗਾਓ ਅਤੇ ਸਿਫਾਰਸ਼ੀ ਸੈਟਿੰਗਾਂ \'ਤੇ ਰੀਸੈੱਟ ਕਰੋ.';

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
