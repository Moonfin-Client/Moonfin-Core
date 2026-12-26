// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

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
  String get animeMarkerPending => 'Εκκρεμής';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Γλώσσα περιβάλλοντος';

  @override
  String get systemLanguageDefault => 'Προεπιλογή συστήματος';

  @override
  String get signIn => 'Είσοδος';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Κενό';

  @override
  String connectingToServer(String serverName) {
    return 'Σύνδεση στο $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Σύνθημα';

  @override
  String get username => 'Όνομα χρήστη';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Εισαγάγετε αυτόν τον κωδικό στον πίνακα ελέγχου ιστού του διακομιστή σας:';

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
  String get waitingForAuthorization => 'Αναμονή για εξουσιοδότηση...';

  @override
  String get back => 'Πίσω';

  @override
  String get serverUnavailable => 'Ο διακομιστής δεν είναι διαθέσιμος';

  @override
  String get loginFailed => 'Η σύνδεση απέτυχε';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Το QuickConnect δεν είναι διαθέσιμο: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Το QuickConnect δεν είναι διαθέσιμο ($status): $detail';
  }

  @override
  String get whosWatching => 'Ποιος παρακολουθεί;';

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
  String get accountActive => 'Ενεργός';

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
  String get avatarPickerPeople => 'Ανθρωποι';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Τώρα';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Προσθήκη χρήστη';

  @override
  String get selectServer => 'Επιλογή Διακομιστή';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin έκδοση $version';
  }

  @override
  String get savedServers => 'Αποθηκευμένοι διακομιστές';

  @override
  String get discoveredServers => 'Διακομιστές που ανακαλύφθηκαν';

  @override
  String get noneFound => 'Δεν βρέθηκε κανένα';

  @override
  String get unableToConnectToServer =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή';

  @override
  String get addServer => 'Προσθήκη διακομιστή';

  @override
  String get embyConnect => 'Emby Συνδεθείτε';

  @override
  String get removeServer => 'Κατάργηση διακομιστή';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Κατάργηση του \"$serverName\" από τους διακομιστές σας;';
  }

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get remove => 'Αφαίρεση';

  @override
  String get connectToServer => 'Σύνδεση στον διακομιστή';

  @override
  String get serverAddress => 'Διεύθυνση διακομιστή';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Συνδέω';

  @override
  String get secureStorageUnavailable =>
      'Μη διαθέσιμος ασφαλής χώρος αποθήκευσης';

  @override
  String get secureStorageUnavailableMessage =>
      'Ο Moonfin δεν μπόρεσε να αποκτήσει πρόσβαση στο μπρελόκ του συστήματός σας. Η σύνδεση μπορεί να συνεχιστεί, αλλά η ασφαλής αποθήκευση διακριτικών ενδέχεται να μην είναι διαθέσιμη μέχρι να ξεκλειδωθεί το μπρελόκ.';

  @override
  String get ok => 'ΕΝΤΑΞΕΙ';

  @override
  String get settingsAppearanceTheme => 'Θέμα εφαρμογής';

  @override
  String get detailScreenStyle => 'Στυλ οθόνης λεπτομερειών';

  @override
  String get detailScreenStyleSubtitle =>
      'Το Κλασικό είναι η αρχική, κεντραρισμένη διάταξη του Moonfin. Το Μοντέρνο είναι μια προσαρμοστική, κινηματογραφική διάταξη.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Κλασικό';

  @override
  String get detailScreenStyleModern => 'Μοντέρνο';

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
  String get spotlightCollectionsCard => 'Συλλογές';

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
  String get detailScreenStylePremiere => 'Πρεμιέρα';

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
  String get expandedTabs => 'Αναπτυγμένες καρτέλες';

  @override
  String get expandedTabsSubtitle =>
      'Αυτόματη εμφάνιση του περιεχομένου των καρτελών κατά την περιήγηση. Απενεργοποιήστε το για να ανοίγετε και να κλείνετε κάθε καρτέλα χειροκίνητα.';

  @override
  String get showTechnicalDetails => 'Εμφάνιση τεχνικών λεπτομερειών;';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Εμφάνιση κωδικοποιητή, ανάλυσης και πληροφοριών ροής στη σύνοψη του banner';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Σύστημα προτάσεων';

  @override
  String get recommendationSystemSubtitle =>
      'Χρησιμοποιήστε τον αλγόριθμο τοπικής βιβλιοθήκης «Προτάσεις Moonfin» ή τις διαδικτυακές μετρήσεις ομοιότητας του TMDb. Σημείωση: οι διαδικτυακές προτάσεις απαιτούν ενσωμάτωση με το Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Προτάσεις Moonfin';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'Ομοιότητα TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Εφαρμογή ορίου γονικής διαβάθμισης;';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Περιορισμός των προτάσεων του Moonfin με βάση τη γονική διαβάθμιση του επιλεγμένου περιεχομένου';

  @override
  String get interfaceStyle => 'Στυλ περιβάλλοντος';

  @override
  String get interfaceStyleSubtitle =>
      'Το Αυτόματο προσαρμόζεται στη συσκευή σας. Επιλέξτε Apple ή Material για να επιβάλετε μια εμφάνιση.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Κλασικό';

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
  String get interfaceStyleAutomatic => 'Αυτόματο';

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
  String get interfaceLayoutAutomatic => 'Αυτόματο';

  @override
  String get interfaceLayoutTv => 'τηλεόραση';

  @override
  String get interfaceLayoutDesktop => 'Επιτραπέζιος υπολογιστής';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Ποιότητα γυαλιού';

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
      'Το Αυτόματο επιλέγει το καλύτερο εφέ γυαλιού για αυτήν τη συσκευή. Το Πλήρες επιβάλλει πραγματικό θόλωμα· το Μειωμένο χρησιμοποιεί ένα ελαφρύ γυαλί που εξοικονομεί ενέργεια GPU.';

  @override
  String get glassQualityAuto => 'Αυτόματο';

  @override
  String get glassQualityFull => 'Πλήρες';

  @override
  String get glassQualityReduced => 'Μειωμένο';

  @override
  String get performanceMode => 'Επιδόσεις';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Αυτόματο';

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
  String get rendererModeAuto => 'Αυτόματο';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Εφαρμόστε ένα πλήρως προσαρμοσμένο θέμα και επιλέξτε ανάμεσα σε περιβάλλον χρήστη εμπνευσμένο από την Apple ή το Material.';

  @override
  String get customThemeTitle => 'Προσαρμοσμένο θέμα';

  @override
  String get customThemeSubtitle =>
      'Τα προσαρμοσμένα θέματα αλλάζουν τα οπτικά στοιχεία σε όλο το Moonfin. Επιλέξτε μία από αυτές τις επιλογές που ταιριάζει στο στυλ σας.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Κλασικό';

  @override
  String get keyboardStyleGlass => 'Γυαλί';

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
      'Η τρέχουσα εμφάνιση Moonfin που όλοι έχετε αγαπήσει.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Στυλ Synthwave με ματζέντα λάμψη, κυανό κείμενο και ισχυρότερη αντίθεση χρωμίου';

  @override
  String get themeGlass => 'Γυαλί';

  @override
  String get themeGlassSubtitle =>
      'Στυλ υγρού γυαλιού με φόντο μεταβαλλόμενης διαβάθμισης, παγωμένες επιφάνειες και μπλε χρώμα τονισμού της Apple';

  @override
  String get theme8BitHero => 'Ήρωας 8-bit';

  @override
  String get theme8BitHeroSubtitle =>
      'Ρετρό στυλ pixel-art με χοντροκομμένη παλέτα, τετράγωνα περιγράμματα, έντονες σκιές και γραμματοσειρά pixel';

  @override
  String get embyConnectSignInSubtitle =>
      'Συνδεθείτε με τον λογαριασμό σας Emby Σύνδεση';

  @override
  String get emailOrUsername => 'email ή όνομα χρήστη';

  @override
  String get selectAServer => 'Επιλέξτε έναν διακομιστή';

  @override
  String get tryAgain => 'Δοκιμάστε ξανά';

  @override
  String get noLinkedServers =>
      'Δεν υπάρχουν διακομιστές συνδεδεμένοι σε αυτόν τον λογαριασμό Emby Σύνδεση';

  @override
  String get invalidEmbyConnectCredentials =>
      'Μη έγκυρα Emby Διαπιστευτήρια σύνδεσης';

  @override
  String get invalidEmbyConnectLogin =>
      'Μη έγκυρο Emby Σύνδεση ονόματος χρήστη ή κωδικού πρόσβασης';

  @override
  String get embyConnectExchangeNotSupported =>
      'Ο διακομιστής δεν υποστηρίζει Emby Συνδέστε την ανταλλαγή';

  @override
  String get embyConnectNetworkError =>
      'Σφάλμα δικτύου κατά την επικοινωνία με τον Emby Σύνδεση ή τον επιλεγμένο διακομιστή';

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
  String get loadingLinkedServers => 'Φόρτωση συνδεδεμένων διακομιστών...';

  @override
  String get connectingToServerEllipsis => 'Σύνδεση με διακομιστή...';

  @override
  String get noReachableAddress => 'Δεν παρέχεται προσβάσιμη διεύθυνση';

  @override
  String get invalidServerExchangeResponse =>
      'Μη έγκυρη απάντηση από το τελικό σημείο ανταλλαγής διακομιστή';

  @override
  String unableToConnectTo(String target) {
    return 'Δεν είναι δυνατή η σύνδεση στο $target';
  }

  @override
  String get exitApp => 'Έξοδος από Moonfin;';

  @override
  String get exitAppConfirmation => 'Είστε βέβαιοι ότι θέλετε να βγείτε;';

  @override
  String get exit => 'Εξοδος';

  @override
  String get gameMenu => 'Μενού';

  @override
  String get gamePaused => 'Σε παύση';

  @override
  String get gameSaveState => 'Αποθήκευση κατάστασης';

  @override
  String get games => 'Παιχνίδια';

  @override
  String get gameLoadState => 'Φόρτωση κατάστασης';

  @override
  String get gameFastForward => 'Γρήγορη προώθηση';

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
  String get gameEmulatorSettings => 'Ρυθμίσεις εξομοιωτή';

  @override
  String get gameNoCoreOptions =>
      'Αυτός ο πυρήνας δεν διαθέτει ρυθμιζόμενες επιλογές.';

  @override
  String get gameHoldToOpenMenu => 'Κρατήστε πατημένο για άνοιγμα του μενού';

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
      'Η αναπαραγωγή παιχνιδιών δεν υποστηρίζεται ακόμη σε αυτήν τη συσκευή.';

  @override
  String get noHomeRowsLoaded => 'Δεν ήταν δυνατή η φόρτωση των αρχικών σειρών';

  @override
  String get noHomeRowsHint =>
      'Δοκιμάστε να ανανεώσετε ή να μειώσετε τις ενεργές οικιακές ενότητες.';

  @override
  String get retryHomeRows => 'Δοκιμάστε ξανά τις αρχικές σειρές';

  @override
  String get guide => 'Οδηγός';

  @override
  String get recordings => 'Εγγραφές';

  @override
  String get schedule => 'Πρόγραμμα';

  @override
  String get series => 'Σειρές';

  @override
  String get noItemsFound => 'Δεν βρέθηκαν στοιχεία';

  @override
  String get home => 'Αρχική';

  @override
  String get browseAll => 'Περιήγηση σε όλα';

  @override
  String get genres => 'Είδη';

  @override
  String get collectionPlaceholder =>
      'Τα στοιχεία της συλλογής θα εμφανιστούν εδώ';

  @override
  String get browseByLetter => 'Περιήγηση κατά Letter';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Εδώ θα εμφανιστεί η αλφαβητική περιήγηση';

  @override
  String get suggestions => 'Προτάσεις';

  @override
  String get suggestionsPlaceholder =>
      'Τα προτεινόμενα στοιχεία θα εμφανιστούν εδώ';

  @override
  String get failedToLoadLibraries => 'Αποτυχία φόρτωσης βιβλιοθηκών';

  @override
  String get noLibrariesFound => 'Δεν βρέθηκαν βιβλιοθήκες';

  @override
  String get library => 'Βιβλιοθήκη';

  @override
  String get displaySettings => 'Ρυθμίσεις οθόνης';

  @override
  String get allGenres => 'Όλα τα είδη';

  @override
  String get noGenresFound => 'Δεν βρέθηκαν είδη';

  @override
  String failedToLoadFolderError(String error) {
    return 'Η φόρτωση του φακέλου απέτυχε: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Αυτός ο φάκελος είναι κενός';

  @override
  String itemCountLabel(int count) {
    return '$count αντικείμενα';
  }

  @override
  String get failedToLoadFavorites => 'Η φόρτωση των αγαπημένων απέτυχε';

  @override
  String get retry => 'Δοκιμάζω πάλι';

  @override
  String get noFavoritesYet => 'Δεν υπάρχουν ακόμα αγαπημένα';

  @override
  String get favorites => 'Αγαπημένα';

  @override
  String totalCountItems(int count) {
    return '$count Είδη';
  }

  @override
  String get continuing => 'Συνεχίζοντας';

  @override
  String get ended => 'Τελείωσε';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Ταξινόμηση & Φιλτράρισμα';

  @override
  String get type => 'Τύπος';

  @override
  String get sortBy => 'Ταξινόμηση κατά';

  @override
  String get display => 'Προβολή';

  @override
  String get imageType => 'Τύπος εικόνας';

  @override
  String get posterSize => 'Μέγεθος αφίσας';

  @override
  String get small => 'Μικρό';

  @override
  String get medium => 'Μέσον';

  @override
  String get large => 'Μεγάλο';

  @override
  String get extraLarge => 'Πολύ μεγάλο';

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
    return '$name — Είδη';
  }

  @override
  String get views => 'Απόψεις';

  @override
  String get albums => 'Άλμπουμ';

  @override
  String get albumArtists => 'Καλλιτέχνες άλμπουμ';

  @override
  String get artists => 'Καλλιτέχνες';

  @override
  String get bookmarks => 'Σελιδοδείκτες';

  @override
  String get noSavedBookmarks =>
      'Δεν υπάρχουν ακόμη αποθηκευμένοι σελιδοδείκτες για αυτόν τον τίτλο.';

  @override
  String get openBook => 'Ανοίξτε το βιβλίο';

  @override
  String get chapter => 'Κεφάλαιο';

  @override
  String get page => 'Σελίδα';

  @override
  String get bookmark => 'Σελιδοδείκτης';

  @override
  String get justNow => 'Μόλις τώρα';

  @override
  String minutesAgo(int count) {
    return '${count}m πριν';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h πριν';
  }

  @override
  String daysAgo(int count) {
    return '${count}d πριν';
  }

  @override
  String get discoverySubjects => 'Θέματα Ανακάλυψης';

  @override
  String get apply => 'Εφαρμογή';

  @override
  String get openLink => 'Ανοίξτε τον σύνδεσμο';

  @override
  String get scanWithYourPhone => 'Σάρωση με το τηλέφωνό σας';

  @override
  String get audiobookGenres => 'Είδη ακουστικών βιβλίων';

  @override
  String get scrollLeft => 'Κάντε κύλιση αριστερά';

  @override
  String get scrollRight => 'Κάντε κύλιση προς τα δεξιά';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του είδους αυτήν τη στιγμή.';

  @override
  String get continueReading => 'Συνεχίστε την ανάγνωση';

  @override
  String get savedHighlights => 'Αποθηκευμένα Κύρια σημεία';

  @override
  String get continueListening => 'Συνεχίστε να ακούτε';

  @override
  String get listen => 'Ακούω';

  @override
  String get resume => 'Συνέχεια';

  @override
  String get failedToLoadLibrary => 'Η φόρτωση της βιβλιοθήκης απέτυχε';

  @override
  String get popularNow => 'Δημοφιλές τώρα';

  @override
  String get savedForLater => 'Αποθηκεύτηκε για αργότερα';

  @override
  String get topListens => 'Κορυφαία ακούσματα';

  @override
  String get unreadDiscoveries => 'Μη αναγνωσμένες ανακαλύψεις';

  @override
  String get pickUpAgain => 'Σήκωσε ξανά';

  @override
  String get bookHighlightsDescription =>
      'Τα βιβλία σας με τις καλύτερες στιγμές, τα αγαπημένα ή την πρόοδο στην ανάγνωση.';

  @override
  String get handPickedFromLibrary => 'Διαλεγμένο από τη βιβλιοθήκη σας.';

  @override
  String get handPickedFromListeningQueue =>
      'Επιλεγμένα με το χέρι από την ουρά ακρόασης.';

  @override
  String get booksWithHighlights =>
      'Βιβλία με κορυφαίες στιγμές, αγαπημένα ή πρόοδο στην ανάγνωση.';

  @override
  String get jumpBackNarration =>
      'Μεταβείτε ξανά στην αφήγηση χωρίς να κυνηγήσετε τον τόπο σας.';

  @override
  String get unreadBooksReady =>
      'Αδιάβαστα βιβλία έτοιμα για την επόμενη ήσυχη ώρα.';

  @override
  String get quickAccessFavorites =>
      'Γρήγορη πρόσβαση στα βιβλία στα οποία επιστρέφετε συνεχώς.';

  @override
  String get searchAudiobooks => 'Αναζήτηση ηχητικών βιβλίων';

  @override
  String get searchYourLibrary => 'Αναζητήστε τη βιβλιοθήκη σας';

  @override
  String get pickUpStory => 'Συνεχίστε την ιστορία από εκεί που σταματήσατε';

  @override
  String get savedPlacesChapters =>
      'Τα αποθηκευμένα μέρη και τα ημιτελή κεφάλαιά σας';

  @override
  String authorsCount(int count) {
    return '$count συγγραφείς';
  }

  @override
  String genresCount(int count) {
    return '$count είδη';
  }

  @override
  String percentCompleted(int percent) {
    return 'Το $percent% ολοκληρώθηκε';
  }

  @override
  String get readyWhenYouAre => 'Έτοιμος όταν είσαι';

  @override
  String get details => 'Καθέκαστα';

  @override
  String get listeningRoom => 'Αίθουσα Ακρόασης';

  @override
  String get bookmarksAndProgress => 'Σελιδοδείκτες & Πρόοδος';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count οι τίτλοι είναι διατεταγμένοι για ανάγνωση-πρώτη περιήγηση.';
  }

  @override
  String get titles => 'Τίτλοι';

  @override
  String get allTitles => 'Όλοι οι τίτλοι';

  @override
  String get authors => 'Συγγραφείς';

  @override
  String get browseByAuthor => 'Περιήγηση κατά συγγραφέα';

  @override
  String get browseByGenre => 'Περιήγηση κατά είδος';

  @override
  String get discover => 'Ανακαλύπτω';

  @override
  String get noBookmarkedItems => 'Δεν υπάρχουν ακόμα στοιχεία σελιδοδείκτη';

  @override
  String get nothingMatchesSection =>
      'Τίποτα δεν ταιριάζει με αυτήν την ενότητα ακόμα. Δοκιμάστε μια άλλη καρτέλα ή επιστρέψτε μετά την ολοκλήρωση του συγχρονισμού της βιβλιοθήκης.';

  @override
  String get audiobooks => 'Ηχητικά βιβλία';

  @override
  String noLabelFound(String label) {
    return 'Δεν βρέθηκε $label';
  }

  @override
  String get folder => 'Ντοσιέ';

  @override
  String get filters => 'Φίλτρα';

  @override
  String get readingStatus => 'Κατάσταση ανάγνωσης';

  @override
  String get playedStatus => 'Κατάσταση αναπαραγωγής';

  @override
  String get readStatus => 'Ανάγνωση';

  @override
  String get watched => 'Παρακολουθημένα';

  @override
  String get unread => 'Αδιάβαστος';

  @override
  String get unwatched => 'Μη παρακολουθημένα';

  @override
  String get seriesStatus => 'Κατάσταση σειράς';

  @override
  String get allLibraries => 'Όλες οι Βιβλιοθήκες';

  @override
  String get books => 'Βιβλία';

  @override
  String get latestBooks => 'Πρόσφατα βιβλία';

  @override
  String get latestAudiobooks => 'Πρόσφατα ηχητικά βιβλία';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count βιβλία',
      one: '1 βιβλίο',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Βιβλίο';

  @override
  String get bookFormatAudiobook => 'Ηχητικό βιβλίο';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Δεν βρέθηκαν βιβλία για αυτόν τον συγγραφέα.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% αναγνωσμένο';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Απομένουν $time';
  }

  @override
  String get bookHeroRead => 'Ανάγνωση';

  @override
  String get bookHeroListen => 'Ακρόαση';

  @override
  String get author => 'Συγγραφέας';

  @override
  String get unknownAuthor => 'Άγνωστος συγγραφέας';

  @override
  String get uncategorized => 'Χωρίς κατηγοριοποίηση';

  @override
  String get overview => 'Επισκόπηση';

  @override
  String get noLibrivoxDescription =>
      'Δεν παρέχεται ακόμη περιγραφή από τον LibriVox για αυτόν τον τίτλο.';

  @override
  String get readers => 'Αναγνώστες';

  @override
  String get openLinks => 'Ανοίξτε τους συνδέσμους';

  @override
  String get librivoxPage => 'Σελίδα LibriVox';

  @override
  String get internetArchive => 'Αρχείο Διαδικτύου';

  @override
  String get rssFeed => 'Ροή RSS';

  @override
  String get downloadZip => 'Λήψη Zip';

  @override
  String sectionCountLabel(int count) {
    return 'ενότητες $count';
  }

  @override
  String firstPublished(int year) {
    return 'Πρώτη δημοσίευση $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Δεν διατίθεται ακόμη επισκόπηση από τον Open Library για αυτόν τον τίτλο.';

  @override
  String get subjects => 'Θέματα';

  @override
  String get all => 'Ολοι';

  @override
  String booksCount(int count) {
    return '$count βιβλία';
  }

  @override
  String get couldNotLoadSubject =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του θέματος αυτήν τη στιγμή.';

  @override
  String get audiobookDetails => 'Λεπτομέρειες ηχητικού βιβλίου';

  @override
  String authorsCountTitle(int count) {
    return '$count Συγγραφείς';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ηχητικά βιβλία',
      one: '1 ηχητικό βιβλίο',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Λίστα κομματιών';

  @override
  String get itemListPlaceholder => 'Η λίστα στοιχείων θα εμφανιστεί εδώ';

  @override
  String get failedToLoad => 'Αποτυχία φόρτωσης';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get moreLikeThis => 'Περισσότερα σαν αυτό';

  @override
  String get castAndCrew => 'Ηθοποιοί και συντελεστές';

  @override
  String get collection => 'Συλλογή';

  @override
  String get episodes => 'Επεισόδια';

  @override
  String get nextUp => 'Επόμενο';

  @override
  String get seasons => 'Κύκλοι';

  @override
  String get chapters => 'Κεφάλαια';

  @override
  String get features => 'Χαρακτηριστικά';

  @override
  String get movies => 'Κινηματογράφος';

  @override
  String get musicVideos => 'Μουσικά βίντεο';

  @override
  String get other => 'Αλλος';

  @override
  String get discography => 'Δισκογραφία';

  @override
  String get similarArtists => 'Παρόμοιοι Καλλιτέχνες';

  @override
  String get tableOfContents => 'Πίνακας περιεχομένων';

  @override
  String get tracklist => 'Λίστα κομματιών';

  @override
  String discNumber(int number) {
    return 'Δίσκος $number';
  }

  @override
  String get biography => 'Βιογραφία';

  @override
  String get authorDetails => 'Στοιχεία συγγραφέα';

  @override
  String get noOverviewAvailable =>
      'Δεν υπάρχει διαθέσιμη επισκόπηση για αυτόν τον τίτλο ακόμα.';

  @override
  String get noBiographyAvailable =>
      'Δεν υπάρχει διαθέσιμη βιογραφία για αυτόν τον συγγραφέα.';

  @override
  String get unableToLoadAuthorDetails =>
      'Δεν είναι δυνατή η φόρτωση των στοιχείων του συγγραφέα αυτήν τη στιγμή.';

  @override
  String published(int year) {
    return 'Δημοσιεύτηκε $year';
  }

  @override
  String get publicationDateUnknown => 'Άγνωστη ημερομηνία δημοσίευσης';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σεζόν',
      one: '1 σεζόν',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Τελειώνει στις $time';
  }

  @override
  String get items => 'Στοιχεία';

  @override
  String get extras => 'Πρόσθετα';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Παρασκήνια';

  @override
  String get deletedScenes => 'Διαγραμμένες σκηνές';

  @override
  String get featurettes => 'Αφιερώματα';

  @override
  String get interviews => 'Συνεντεύξεις';

  @override
  String get scenes => 'Σκηνές';

  @override
  String get shorts => 'Ταινίες μικρού μήκους';

  @override
  String get trailers => 'Τρέιλερ';

  @override
  String timeRemaining(String time) {
    return 'Απομένουν $time';
  }

  @override
  String endsIn(String time) {
    return 'Τελειώνει σε $time';
  }

  @override
  String get view => 'Θέα';

  @override
  String get resumeReading => 'Συνέχιση της ανάγνωσης';

  @override
  String get read => 'Ανάγνωση';

  @override
  String resumeFrom(String position) {
    return 'Βιογραφικό από $position';
  }

  @override
  String get play => 'Αναπαραγωγή';

  @override
  String get startOver => 'Ξεκινήστε από την αρχή';

  @override
  String get restart => 'Επανεκκίνηση';

  @override
  String get readOffline => 'Διαβάστε εκτός σύνδεσης';

  @override
  String get playOffline => 'Αναπαραγωγή εκτός σύνδεσης';

  @override
  String get audio => 'Ήχος';

  @override
  String get subtitles => 'Υπότιτλοι';

  @override
  String get version => 'Έκδοση';

  @override
  String get cast => 'Μετάδοση';

  @override
  String get castMembers => 'Διανομή ρόλων';

  @override
  String get trailer => 'Τρέιλερ';

  @override
  String get finished => 'Πεπερασμένος';

  @override
  String get favorited => 'Αγαπημένο';

  @override
  String get favorite => 'Αγαπημένα';

  @override
  String get playlist => 'Λίστα αναπαραγωγής';

  @override
  String get downloaded => 'Λήφθηκε';

  @override
  String get finalizingDownload => 'Ολοκλήρωση…';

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
  String get downloadAll => 'Λήψη όλων';

  @override
  String get download => 'Λήψη';

  @override
  String get deleteDownloaded => 'Διαγραφή Λήφθηκε';

  @override
  String get goToSeries => 'Μεταβείτε στη σειρά';

  @override
  String get goToAlbum => 'Μετάβαση στο Άλμπουμ';

  @override
  String get goToArtist => 'Μεταβείτε στον Καλλιτέχνη';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Επεξεργασία Μεταδεδομένων';

  @override
  String get less => 'Λιγότερα';

  @override
  String get more => 'Περισσότερα';

  @override
  String get deleteItem => 'Διαγραφή Αντικειμένου';

  @override
  String get deletePlaylist => 'Διαγραφή λίστας αναπαραγωγής';

  @override
  String get deletePlaylistMessage =>
      'Διαγραφή αυτής της λίστας αναπαραγωγής από τον διακομιστή;';

  @override
  String get deleteItemMessage =>
      'Διαγραφή αυτού του στοιχείου από τον διακομιστή;';

  @override
  String get failedToDeletePlaylist =>
      'Η διαγραφή της λίστας αναπαραγωγής απέτυχε';

  @override
  String get failedToDeleteItem => 'Η διαγραφή του στοιχείου απέτυχε';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Η διαδικασία διαγραφής απέτυχε με το ακόλουθο σφάλμα: $error';
  }

  @override
  String get renamePlaylist => 'Μετονομασία λίστας αναπαραγωγής';

  @override
  String get playlistName => 'Όνομα λίστας αναπαραγωγής';

  @override
  String get deleteDownloadedAlbum => 'Διαγραφή ληφθέντος άλμπουμ';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Να διαγραφούν τα ληφθέντα κομμάτια για το \"$title\";';
  }

  @override
  String get downloadedTracksDeleted => 'Τα ληφθέντα κομμάτια διαγράφηκαν';

  @override
  String get downloadedTracksDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή ορισμένων κομματιών που λήφθηκαν';

  @override
  String get noTracksLoaded => 'Δεν φορτώθηκαν κομμάτια';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Δεν έχει φορτωθεί το $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Λήψη $title ($count στοιχεία)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να διαγράψετε το \"$name\" από τον διακομιστή; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get itemDeleted => 'Το στοιχείο διαγράφηκε';

  @override
  String get noPlayableTrailerFound =>
      'Δεν βρέθηκε τρέιλερ με δυνατότητα αναπαραγωγής.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Μη υποστηριζόμενη μορφή βιβλίου: .$extension';
  }

  @override
  String get audioTrack => 'Κομμάτι ήχου';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Κομμάτι υπότιτλων';

  @override
  String get none => 'Κανένα';

  @override
  String get downloadSubtitlesLabel => 'Κατεβάστε υπότιτλους...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Αναζήτηση χρησιμοποιώντας την προσθήκη OpenSubtitles';

  @override
  String get downloadSubtitles => 'Κατεβάστε υπότιτλους';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'Ο επιλεγμένος υπότιτλος δεν είναι έγκυρος.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Έγινε λήψη και επιλεγμένος υπότιτλος: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Έγινε λήψη του υπότιτλου. Μπορεί να χρειαστεί λίγος χρόνος για να εμφανιστεί ενώ το Jellyfin ανανεώνει το στοιχείο.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Δεν βρέθηκαν απομακρυσμένοι υπότιτλοι για το $language.';
  }

  @override
  String get selectVersion => 'Επιλέξτε Έκδοση';

  @override
  String versionNumber(int number) {
    return 'Έκδοση $number';
  }

  @override
  String get downloadAllQuality => 'Λήψη όλων — Ποιότητα';

  @override
  String get downloadQuality => 'Ποιότητα λήψης';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Μέσον';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Κινητός';

  @override
  String get originalFileNoReencoding =>
      'Αρχικό αρχείο, χωρίς επανακωδικοποίηση';

  @override
  String get originalFilesNoReencoding =>
      'Αρχικά αρχεία, χωρίς επανακωδικοποίηση';

  @override
  String get noEpisodesLoaded => 'Δεν φορτώθηκαν επεισόδια';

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
    return 'Λήψη $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Διαγραφή ληφθέντων αρχείων';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Διαγραφή τοπικών αρχείων για $typeLabel;\n\nΑυτό θα ελευθερώσει χώρο αποθήκευσης. Μπορείτε να κάνετε ξανά λήψη αργότερα.';
  }

  @override
  String get downloadedFilesDeleted => 'Τα ληφθέντα αρχεία διαγράφηκαν';

  @override
  String get failedToDeleteFiles => 'Αποτυχία διαγραφής αρχείων';

  @override
  String get deleteFiles => 'Διαγραφή Αρχείων';

  @override
  String get director => 'ΔΙΕΥΘΥΝΤΗΣ';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'ΣΚΗΝΟΘΕΣΙΑ';

  @override
  String get writer => 'ΣΕΝΑΡΙΟ';

  @override
  String get writers => 'ΣΕΝΑΡΙΟΓΡΑΦΟΙ';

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
  String get studio => 'ΣΤΟΥΝΤΙΟ';

  @override
  String studioMoreCount(int count) {
    return '+$count περισσότερα';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Επεισόδια';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Επεισόδιο $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Κεφάλαιο $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κομμάτια',
      one: '1 κομμάτι',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κεφάλαια',
      one: '1 κεφάλαιο',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Γεννήθηκε $date';
  }

  @override
  String died(String date) {
    return 'Πέθανε $date';
  }

  @override
  String age(int age) {
    return 'Ηλικία $age';
  }

  @override
  String get showLess => 'Εμφάνιση Λιγότερο';

  @override
  String get readMore => 'Διαβάστε περισσότερα';

  @override
  String get shuffle => 'Τυχαία αναπαραγωγή';

  @override
  String get shuffleAll => 'Τυχαία Αναπαραγωγή';

  @override
  String get shuffleAllMusic => 'Τυχαία αναπαραγωγή όλης της μουσικής';

  @override
  String get carSignInPrompt => 'Συνδεθείτε στο Moonfin από το τηλέφωνό σας';

  @override
  String get carServerUnreachable =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή σας';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count λήψεις';
  }

  @override
  String get perfectMatch => 'Τέλειο ταίρι';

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
  String get mono => 'Μονοφωνικό';

  @override
  String get stereo => 'Στερεοφωνικό';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Ο απομακρυσμένος υπότιτλος $action απαιτεί την άδεια διαχείρισης υποτίτλων Jellyfin για αυτόν τον χρήστη.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Αυτό το στοιχείο δεν βρέθηκε στον διακομιστή για απομακρυσμένους υπότιτλους $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Ο απομακρυσμένος υπότιτλος $action απέτυχε: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Ο απομακρυσμένος υπότιτλος $action απέτυχε (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Απέτυχε ο απομακρυσμένος υπότιτλος $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'όλα τα ληφθέντα επεισόδια για το \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'όλα τα ληφθέντα επεισόδια αυτής της σεζόν';

  @override
  String get stillWatching => 'Ακόμα παρακολουθείτε;';

  @override
  String get unableToLoadTrailerStream =>
      'Δεν είναι δυνατή η φόρτωση της ροής τρέιλερ.';

  @override
  String get trailerTimedOut =>
      'Το χρονικό όριο του τρέιλερ έληξε κατά τη φόρτωση.';

  @override
  String get playbackFailedForTrailer =>
      'Η αναπαραγωγή απέτυχε για αυτό το τρέιλερ.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Η μετάδοση δεν είναι διαθέσιμη κατά την αναπαραγωγή εκτός σύνδεσης.';

  @override
  String castActionFailed(String label, String error) {
    return 'Η ενέργεια $label απέτυχε: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Αποτυχία ορισμού έντασης μετάδοσης: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Στοιχεία ελέγχου';
  }

  @override
  String get deviceVolume => 'Ένταση συσκευής';

  @override
  String get unavailable => 'Δυσεύρετος';

  @override
  String get pause => 'Παύση';

  @override
  String get syncPosition => 'Θέση συγχρονισμού';

  @override
  String stopCast(String label) {
    return 'Διακοπή $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Η ουρά είναι άδεια';

  @override
  String trackNumber(int number) {
    return 'Παρακολούθηση $number';
  }

  @override
  String get remotePlayback => 'Απομακρυσμένη αναπαραγωγή';

  @override
  String get castingToGoogleCast => 'Μετάδοση στο Google Cast';

  @override
  String get castingViaAirPlay => 'Μετάδοση μέσω AirPlay';

  @override
  String get castingViaDlna => 'Μετάδοση μέσω DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds δευτερόλεπτα';
  }

  @override
  String get longPressToUnlock => 'Πατήστε παρατεταμένα για ξεκλείδωμα';

  @override
  String get off => 'Ανενεργό';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Αυτο';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Καθυστέρηση ήχου';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Καθυστέρηση υπότιτλων';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get unknown => 'Αγνωστος';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Πληροφορίες αναπαραγωγής';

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
  String get keyNameDelete => 'Διαγραφή';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Αρχική';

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
  String get playback => 'Αναπαραγωγή';

  @override
  String get playMethod => 'Μέθοδος παιχνιδιού';

  @override
  String get directPlay => 'Απευθείας αναπαραγωγή';

  @override
  String get directStream => 'Απευθείας ροή';

  @override
  String get transcoding => 'Διακωδικοποίηση';

  @override
  String get transcodeReasons => 'Λόγοι διακωδικοποίησης';

  @override
  String get player => 'Πρόγραμμα αναπαραγωγής';

  @override
  String get container => 'Δοχείο';

  @override
  String get bitrate => 'Ρυθμός bit';

  @override
  String get video => 'Βίντεο';

  @override
  String get resolution => 'Ψήφισμα';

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
  String get track => 'Κομμάτι';

  @override
  String get channels => 'Κανάλια';

  @override
  String get format => 'Σχήμα και διάταξις βιβλίου';

  @override
  String get external => 'Εξωτερικός';

  @override
  String get embedded => 'Ενσωματωμένο';

  @override
  String castSessionError(String protocol) {
    return 'Σφάλμα συνεδρίας $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Η φόρτωση των λεπτομερειών του βιβλίου απέτυχε: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Η απόδοση EPUB εντός εφαρμογής δεν είναι ακόμη διαθέσιμη σε αυτήν την πλατφόρμα.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Αυτή η μορφή (.$extension) δεν μπορεί ακόμη να αποδοθεί εντός εφαρμογής.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Η απόδοση ενσωματωμένου εγγράφου δεν είναι διαθέσιμη σε αυτήν την πλατφόρμα.';

  @override
  String get couldNotOpenExternalViewer =>
      'Δεν ήταν δυνατό το άνοιγμα της εξωτερικής προβολής.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Απέτυχε το άνοιγμα του προγράμματος ανάγνωσης εντός εφαρμογής: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Ο σελιδοδείκτης έχει ήδη αποθηκευτεί στο $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Προστέθηκε σελιδοδείκτης: $label';
  }

  @override
  String get noBookmarksYet =>
      'Δεν υπάρχουν ακόμα σελιδοδείκτες.\nΠατήστε το εικονίδιο σελιδοδείκτη ενώ διαβάζετε για να αποθηκεύσετε τη θέση σας.';

  @override
  String get noTableOfContentsAvailable =>
      'Δεν υπάρχει διαθέσιμος πίνακας περιεχομένων';

  @override
  String pageLabel(int number) {
    return 'Σελίδα $number';
  }

  @override
  String get position => 'Θέση';

  @override
  String get bookReader => 'Αναγνώστης Βιβλίων';

  @override
  String formatExtension(String extension) {
    return 'Μορφή: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% διαβάστηκε';
  }

  @override
  String get updating => 'Ενημέρωση...';

  @override
  String get markUnread => 'Επισήμανση ως μη αναγνωσμένο';

  @override
  String get markAsRead => 'Επισήμανση ως αναγνωσμένο';

  @override
  String get reloadReader => 'Επαναφόρτωση προγράμματος ανάγνωσης';

  @override
  String get noPagesFound => 'Δεν βρέθηκαν σελίδες.';

  @override
  String get failedToDecodePageImage =>
      'Απέτυχε η αποκωδικοποίηση της εικόνας της σελίδας.';

  @override
  String resetZoom(String zoom) {
    return 'Επαναφορά ζουμ (${zoom}x)';
  }

  @override
  String get singlePage => 'Ενιαία Σελίδα';

  @override
  String get twoPageSpread => 'Διάδοση σε δύο σελίδες';

  @override
  String get addBookmark => 'Προσθήκη σελιδοδείκτη';

  @override
  String get bookmarksEllipsis => 'Σελιδοδείκτες...';

  @override
  String get markedAsRead => 'Επισημάνθηκε ως αναγνωσμένο';

  @override
  String get markedAsUnread => 'Επισημάνθηκε ως μη αναγνωσμένο';

  @override
  String failedToUpdateReadState(String error) {
    return 'Απέτυχε η ενημέρωση της κατάστασης ανάγνωσης: $error';
  }

  @override
  String get themeSystem => 'Θέμα: Σύστημα';

  @override
  String get themeLight => 'Θέμα: Φως';

  @override
  String get themeDark => 'Θέμα: Σκοτεινό';

  @override
  String get themeSepia => 'Θέμα: Σέπια';

  @override
  String get invertColorsFixedLayout => 'Αντιστροφή χρωμάτων (σταθερή διάταξη)';

  @override
  String get invertColorsPdf => 'Αντιστροφή χρωμάτων (PDF)';

  @override
  String get preparingInAppReader =>
      'Προετοιμασία προγράμματος ανάγνωσης εντός εφαρμογής...';

  @override
  String get pdfDataNotAvailable => 'Τα δεδομένα PDF δεν είναι διαθέσιμα.';

  @override
  String get readerFallbackModeActive =>
      'Ενεργή εναλλακτική λειτουργία αναγνώστη';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Αυτή η πλατφόρμα δεν μπορεί να φιλοξενήσει τη μηχανή ενσωματωμένων εγγράφων για αρχεία $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Χρησιμοποιήστε το Reload Reader μετά τη μετάβαση σε έναν υποστηριζόμενο στόχο πλατφόρμας (Android, iOS, macOS).';

  @override
  String get openExternally => 'Άνοιγμα Εξωτερικά';

  @override
  String get noEpubChaptersFound => 'Δεν βρέθηκαν κεφάλαια EPUB.';

  @override
  String get readerNotReady => 'Ο αναγνώστης δεν είναι έτοιμος.';

  @override
  String get seriesRecordings => 'Ηχογραφήσεις σειράς';

  @override
  String get now => 'Τώρα';

  @override
  String get sports => 'Αθλητισμός';

  @override
  String get news => 'Νέα';

  @override
  String get kids => 'Μικρόκοσμος';

  @override
  String get premiere => 'Πρεμιέρα';

  @override
  String get guideRepeatBadge => 'Επαναλαμβάνω';

  @override
  String get guideTimeline => 'Οδηγός Χρονοδιάγραμμα';

  @override
  String failedToLoadGuide(String error) {
    return 'Η φόρτωση του οδηγού απέτυχε: $error';
  }

  @override
  String get noChannelsFound => 'Δεν βρέθηκαν κανάλια';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'ΖΩ';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Επόμενο: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Απομένουν $minutesλ';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Απομένουν $hoursω';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Απομένουν $hoursω $minutesλ';
  }

  @override
  String get movie => 'Ταινία';

  @override
  String get removedFromFavoriteChannels =>
      'Καταργήθηκε από τα αγαπημένα κανάλια';

  @override
  String get addedToFavoriteChannels => 'Προστέθηκε στα αγαπημένα κανάλια';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Η ενημέρωση του αγαπημένου καναλιού απέτυχε';

  @override
  String get unfavoriteChannel => 'Μη αγαπημένο κανάλι';

  @override
  String get favoriteChannel => 'Αγαπημένο κανάλι';

  @override
  String get record => 'Εγγραφή';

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
  String get seriesRecordingAllEpisodes => 'Όλα τα επεισόδια';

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
  String get cancelRecordingAction => 'Ακύρωση εγγραφής';

  @override
  String get programSetToRecord => 'Το πρόγραμμα έχει ρυθμιστεί για εγγραφή';

  @override
  String get recordingCancelled => 'Η εγγραφή ακυρώθηκε';

  @override
  String get unableToCreateRecording =>
      'Δεν είναι δυνατή η δημιουργία εγγραφής';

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
  String get watch => 'Παρακολούθηση';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Κλείσιμο';

  @override
  String failedToPlayChannel(String name) {
    return 'Αποτυχία αναπαραγωγής $name';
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
  String get failedToLoadRecordings => 'Αποτυχία φόρτωσης εγγραφών';

  @override
  String get scheduledInNext24Hours => 'Προγραμματισμένο στις επόμενες 24 ώρες';

  @override
  String get recentRecordings => 'Πρόσφατες ηχογραφήσεις';

  @override
  String get tvSeries => 'Τηλεοπτική σειρά';

  @override
  String get failedToLoadSchedule => 'Η φόρτωση του προγράμματος απέτυχε';

  @override
  String get noScheduledRecordings => 'Δεν υπάρχουν προγραμματισμένες εγγραφές';

  @override
  String get cancelRecording => 'Ακύρωση εγγραφής;';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Να ακυρωθεί η προγραμματισμένη εγγραφή του \"$name\";';
  }

  @override
  String get no => 'Όχι';

  @override
  String get yesCancel => 'Ναι, Ακύρωση';

  @override
  String get failedToCancelRecording => 'Η ακύρωση της εγγραφής απέτυχε';

  @override
  String get failedToLoadSeriesRecordings =>
      'Αποτυχία φόρτωσης εγγραφών σειράς';

  @override
  String get noSeriesRecordings => 'Δεν υπάρχουν εγγραφές σειράς';

  @override
  String get cancelSeriesRecording => 'Ακύρωση εγγραφής σειράς';

  @override
  String get cancelSeriesRecordingQuestion => 'Ακύρωση εγγραφής σειράς;';

  @override
  String stopRecordingName(String name) {
    return 'Διακοπή εγγραφής \"$name\";';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Η ακύρωση της εγγραφής σειράς απέτυχε';

  @override
  String get searchThisLibrary => 'Αναζήτηση αυτής της βιβλιοθήκης...';

  @override
  String get searchEllipsis => 'Ερευνα...';

  @override
  String noResultsForQuery(String query) {
    return 'Δεν υπάρχουν αποτελέσματα για \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Η αναζήτηση απέτυχε: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Τύπος λογαριασμού Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Τοπικός';

  @override
  String get savedMedia => 'Αποθηκευμένα μέσα';

  @override
  String get tvShows => 'Τηλεοπτικές εκπομπές';

  @override
  String get music => 'Μουσική';

  @override
  String get musicAlbums => 'Μουσικά άλμπουμ';

  @override
  String get noMediaInFilter => 'Δεν υπάρχουν μέσα σε αυτό το φίλτρο';

  @override
  String get noDownloadedMediaYet => 'Δεν έχουν ληφθεί ακόμη πολυμέσα';

  @override
  String get browseLibrary => 'Περιήγηση στη βιβλιοθήκη';

  @override
  String get deleteDownload => 'Διαγραφή λήψης';

  @override
  String removeItemAndFiles(String name) {
    return 'Κατάργηση του \"$name\" και των αρχείων του;';
  }

  @override
  String tracksCount(int count) {
    return '$count κομμάτια';
  }

  @override
  String get album => 'Αλμπουμ';

  @override
  String get playAlbum => 'Αναπαραγωγή άλμπουμ';

  @override
  String failedToLoadAlbum(String error) {
    return 'Η φόρτωση του άλμπουμ απέτυχε: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Δεν βρέθηκαν ληφθέντα κομμάτια για $name.';
  }

  @override
  String get season => 'Κύκλος';

  @override
  String get errorLoadingEpisodes => 'Σφάλμα κατά τη φόρτωση επεισοδίων';

  @override
  String get noDownloadedEpisodes => 'Δεν υπάρχουν ληφθέντα επεισόδια';

  @override
  String get deleteEpisode => 'Διαγραφή επεισοδίου';

  @override
  String removeName(String name) {
    return 'Κατάργηση του \"$name\";';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes ελάχ';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'Σ$season Ε$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Επεισόδιο $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Η σειρά δεν βρέθηκε';

  @override
  String get errorLoadingSeries => 'Σφάλμα κατά τη φόρτωση της σειράς';

  @override
  String get downloadedEpisodes => 'Λήψη επεισοδίων';

  @override
  String seasonNumber(int number) {
    return 'Σεζόν $number';
  }

  @override
  String seasonChip(int number) {
    return 'Σ$number';
  }

  @override
  String get specials => 'Ειδικά';

  @override
  String get deleteSeason => 'Διαγραφή σεζόν';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Διαγραφή όλων των ληφθέντων επεισοδίων στο $season;';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επεισόδια',
      one: '1 επεισόδιο',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Διαχείριση αποθήκευσης';

  @override
  String get storageBreakdown => 'Ανάλυση αποθήκευσης';

  @override
  String get downloadedItems => 'Λήψη αντικειμένων';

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
  String get savedMediaRead => 'Ανάγνωση';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Ονομα';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Όριο αποθήκευσης';

  @override
  String get noLimit => 'Κανένα όριο';

  @override
  String get deleteAllDownloads => 'Διαγραφή όλων των λήψεων';

  @override
  String get deleteAllDownloadsWarning =>
      'Αυτό θα καταργήσει όλα τα ληφθέντα αρχεία πολυμέσων και δεν μπορεί να αναιρεθεί.';

  @override
  String get deleteAll => 'Διαγραφή όλων';

  @override
  String get deleteSelected => 'Διαγραφή επιλεγμένων';

  @override
  String deleteSelectedCount(int count) {
    return 'Διαγραφή $count ληφθέντων στοιχείων;';
  }

  @override
  String get musicAndAudiobooks => 'Μουσική και ηχητικά βιβλία';

  @override
  String get images => 'εικόνες';

  @override
  String get database => 'Βάση δεδομένων';

  @override
  String ofStorageLimit(String limit) {
    return 'του ορίου $limit';
  }

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get settingsSearchHint => 'Ρυθμίσεις αναζήτησης';

  @override
  String get authentication => 'Πιστοποίηση';

  @override
  String get autoLoginServerManagement =>
      'Αυτόματη σύνδεση, διαχείριση διακομιστή';

  @override
  String get pinCode => 'Κωδικός PIN';

  @override
  String get setUpPinCodeProtection => 'Ρύθμιση προστασίας κωδικού PIN';

  @override
  String get parentalControls => 'Γονικός έλεγχος';

  @override
  String get contentRatingRestrictions =>
      'Περιορισμοί αξιολόγησης περιεχομένου';

  @override
  String get bitRateResolutionBehavior => 'Ρυθμός bit, ανάλυση, συμπεριφορά';

  @override
  String get languageSizeAppearance => 'Γλώσσα, μέγεθος, εμφάνιση';

  @override
  String get qualityStorage => 'Ποιότητα, αποθήκευση';

  @override
  String get mediaRequestIntegration => 'Ενσωμάτωση αιτημάτων πολυμέσων';

  @override
  String get switchServer => 'Εναλλαγή διακομιστή';

  @override
  String get signOut => 'Αποσύνδεση';

  @override
  String get versionLicenses => 'Έκδοση, άδειες';

  @override
  String get account => 'Λογαριασμός';

  @override
  String get signInAndSecurity => 'Είσοδος και ασφάλεια';

  @override
  String get administration => 'Διαχείριση';

  @override
  String get serverSettingsUsersLibraries =>
      'Ρυθμίσεις διακομιστή, χρήστες, βιβλιοθήκες';

  @override
  String get customization => 'Προσαρμογή';

  @override
  String get themeAndLayout => 'Θέμα και διάταξη';

  @override
  String get videoAndSubtitles => 'Βίντεο και υπότιτλοι';

  @override
  String get pluginAndRequests => 'Πρόσθετο και αιτήματα';

  @override
  String get customizeAccountPlaybackInterface =>
      'Προσαρμόστε τη συμπεριφορά λογαριασμού, αναπαραγωγής και διεπαφής';

  @override
  String optionsCount(int count) {
    return 'Επιλογές $count';
  }

  @override
  String get themeAndAppearance => 'Θέμα & Εμφάνιση';

  @override
  String get focusBorderColor => 'Εστίαση χρώματος περιγράμματος';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Παρακολούθησαν δείκτες';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Πάντοτε';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Απόκρυψη Unwatched';

  @override
  String get episodesOnly => 'Μόνο επεισόδια';

  @override
  String get never => 'Ποτέ';

  @override
  String get focusExpansionAnimation => 'Κινούμενη εικόνα επέκτασης εστίασης';

  @override
  String get desktopUiScale => 'Κλίμακα διεπαφής επιφάνειας εργασίας';

  @override
  String get scaleFocusedCards =>
      'Κλίμακα εστιασμένες ή τοποθετημένες κάρτες και πλακίδια';

  @override
  String get seriesThumbnails => 'Μικρογραφίες σειράς';

  @override
  String get seriesThumbnailsDescription =>
      'Για τις τηλεοπτικές σειρές, χρησιμοποιήστε το κύριο εικαστικό της σειράς αντί για τη μικρογραφία του επεισοδίου.';

  @override
  String get homeRowInfoOverlay =>
      'Επικάλυψη πληροφοριών σειράς αρχικής σελίδας';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Εμφάνιση τίτλου και μεταδεδομένων κατά την περιήγηση σε αρχικές σειρές';

  @override
  String get clockDisplay => 'Οθόνη ρολογιού';

  @override
  String get inMenus => 'Στα Μενού';

  @override
  String get inVideo => 'Σε βίντεο';

  @override
  String get seasonalEffects => 'Εποχιακά Εφέ';

  @override
  String get seasonalEffectsDescription =>
      'Οπτικά εφέ και εποχιακές διακοσμήσεις';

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
  String get loadingAnimationSizeThumbnail => 'Μικρογραφία';

  @override
  String get loadingAnimationSizeSmall => 'Μικρό';

  @override
  String get loadingAnimationSizeMedium => 'Μέσον';

  @override
  String get loadingAnimationSizeLarge => 'Μεγάλο';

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
  String get loadingAnimationPositionBouncing => 'Αναπηδώμενο';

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
  String get snow => 'Χιόνι';

  @override
  String get fireworks => 'Πυροτεχνήματα';

  @override
  String get confetti => 'Κομφετί';

  @override
  String get fallingLeaves => 'Πτώση Φύλλων';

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
  String get seasonalDensityNormal => 'Κανονικός';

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
  String get seasonalRowCountry => 'Χώρα';

  @override
  String get seasonalRowCountryAuto => 'Αυτόματο';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Αλλος';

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
  String get themeMusic => 'Θεματική Μουσική';

  @override
  String get playThemeMusicOnDetailPages =>
      'Αναπαραγωγή θεματικής μουσικής σε σελίδες λεπτομερειών';

  @override
  String get themeMusicVolume => 'Τόμος μουσικής θέματος';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Θεματική μουσική στις αρχικές σειρές';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Αναπαραγωγή κατά την περιήγηση στην αρχική οθόνη';

  @override
  String get loopThemeMusic => 'Επανάληψη μουσικής θέματος';

  @override
  String get loopThemeMusicSubtitle =>
      'Επανάληψη του κομματιού αντί για μία μόνο αναπαραγωγή';

  @override
  String get detailsBackgroundBlur => 'Λεπτομέρειες Θάμπωμα φόντου';

  @override
  String get detailsBackgroundOpacity => 'Διαφάνεια Φόντου Λεπτομερειών';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Θάμπωμα φόντου περιήγησης';

  @override
  String get maxStreamingBitrate => 'Μέγιστος ρυθμός μετάδοσης bit ροής';

  @override
  String get maxResolution => 'Μέγιστη Ανάλυση';

  @override
  String get playerZoomMode =>
      'Λειτουργία Μεγέθυνσης Προγράμματος Αναπαραγωγής';

  @override
  String get settingsScrollWheelAction => 'Ροδέλα ποντικιού';

  @override
  String get settingsScrollWheelActionDescription =>
      'Επιλέξτε τι κάνει η κύλιση της ροδέλας του ποντικιού πάνω από το βίντεο κατά την αναπαραγωγή.';

  @override
  String get scrollWheelActionOff => 'Ανενεργό';

  @override
  String get scrollWheelActionSeek => 'Μετακίνηση (εμπρός / πίσω)';

  @override
  String get scrollWheelActionVolume => 'Ένταση';

  @override
  String get playerTooltipVolume => 'Ένταση';

  @override
  String get fit => 'Κατάλληλος';

  @override
  String get autoCrop => 'Αυτόματη περικοπή';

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
  String get stretch => 'Τέντωμα';

  @override
  String get refreshRateSwitching => 'Εναλλαγή ρυθμού ανανέωσης';

  @override
  String get disabled => 'Απενεργοποιημένο';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Κλίμακα στην τηλεόραση';

  @override
  String get scaleOnDevice => 'Κλίμακα στη συσκευή';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Εμφάνιση μικρογραφιών προεπισκόπησης κατά την αναζήτηση';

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
  String get showDescriptionOnPause => 'Εμφάνιση Περιγραφής σε Παύση';

  @override
  String get dimVideoShowOverview =>
      'Χαμηλώστε το βίντεο και εμφανίστε κείμενο επισκόπησης κατά την παύση';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Κουμπί κλειδώματος OSD';

  @override
  String get osdLockButtonDescription =>
      'Εμφάνιση ενός κουμπιού κλειδώματος που εμποδίζει την είσοδο αφής μέχρι να πατηθεί παρατεταμένα';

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
  String get osdButtons => 'Κουμπιά Αναπαραγωγής';

  @override
  String get osdButtonsDescription =>
      'Επιλέξτε ποια κουμπιά θα εμφανίζει το πρόγραμμα αναπαραγωγής';

  @override
  String get osdButtonsSectionDescription =>
      'Τα στοιχεία ελέγχου αναπαραγωγής εμφανίζονται πάντα. Όλα τα υπόλοιπα εξαρτώνται από εσάς, και κάθε τύπος συσκευής διατηρεί τη δική του λίστα.';

  @override
  String get detailButtons => 'Κουμπιά Λειτουργιών';

  @override
  String get detailButtonsDescription =>
      'Επιλέξτε ποια κουμπιά θα εμφανίζονται στην οθόνη λεπτομερειών';

  @override
  String get detailButtonsSectionDescription =>
      'Η αναπαραγωγή είναι πάντα στην πρώτη θέση και τα κλειδωμένα κουμπιά εμφανίζονται πάντα. Όλα τα υπόλοιπα εξαρτώνται από εσάς, και κάθε τύπος συσκευής διατηρεί τη δική της λίστα.';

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
  String get detailMetadataStatus => 'Κατάσταση σειράς';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Είδη';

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
  String get detailSectionGroupOther => 'Αλλος';

  @override
  String get detailSectionLogo => 'Λογότυπο';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Περιγραφή';

  @override
  String get detailSectionPoster => 'Αφίσα';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Επόμενο';

  @override
  String get detailSectionLyrics => 'Στίχοι';

  @override
  String get detailSectionCast => 'Μετάδοση';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Στούντιο';

  @override
  String get detailSectionChapters => 'Κεφάλαια';

  @override
  String get detailSectionExtras => 'Πρόσθετα';

  @override
  String get detailSectionCollections => 'Συλλογές';

  @override
  String get detailSectionMoreLikeThis => 'Περισσότερα σαν αυτό';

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
  String get detailSectionSeerrRecommendations => 'συστάσεις';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Εμφανίσεις';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Βιογραφία';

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
  String get upcomingEpisodeToday => 'Σήμερα';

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
  String get moveUp => 'Μετακίνηση προς τα πάνω';

  @override
  String get moveDown => 'Μετακίνηση προς τα κάτω';

  @override
  String get buttonOrderHint =>
      'Χρησιμοποιήστε τα βέλη για να αλλάξετε τη σειρά. Στο τηλεχειριστήριο, τα βέλη αριστερά και δεξιά μετακινούν το επιλεγμένο κουμπί. Αν απενεργοποιήσετε ένα κουμπί, αυτό μετακινείται κάτω από τα υπόλοιπα.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Only shows while you\'re in a watch party';

  @override
  String get orientationLock => 'Κλείδωμα Προσανατολισμού';

  @override
  String get fullscreen => 'Πλήρης Οθόνη';

  @override
  String get audioBehavior => 'Συμπεριφορά ήχου';

  @override
  String get downmixToStereo => 'Downmix σε Stereo';

  @override
  String get defaultAudioLanguage => 'Προεπιλεγμένη γλώσσα ήχου';

  @override
  String get fallbackAudioLanguage => 'Εφεδρική γλώσσα ήχου';

  @override
  String get preferDefaultAudioTrack =>
      'Προτίμηση προεπιλεγμένου κομματιού ήχου';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription =>
      'Προτίμηση κομματιών ακουστικής περιγραφής';

  @override
  String get preferAudioDescriptionDescription =>
      'Προτίμηση των κομματιών ακουστικής περιγραφής έναντι των κανονικών κομματιών.';

  @override
  String get autoServerDefault => 'Αυτόματο (Προεπιλογή διακομιστή)';

  @override
  String get english => 'αγγλικός';

  @override
  String get spanish => 'ισπανικά';

  @override
  String get french => 'Γάλλος';

  @override
  String get german => 'Γερμανός';

  @override
  String get italian => 'ιταλικά';

  @override
  String get portuguese => 'Πορτογάλος';

  @override
  String get japanese => 'Ιαπωνικά';

  @override
  String get korean => 'κορεάτης';

  @override
  String get chinese => 'κινέζικα';

  @override
  String get russian => 'ρωσικός';

  @override
  String get arabic => 'αραβικός';

  @override
  String get hindi => 'Χίντι';

  @override
  String get dutch => 'Ολλανδός';

  @override
  String get swedish => 'σουηδικά';

  @override
  String get norwegian => 'Νορβηγός';

  @override
  String get danish => 'δανικός';

  @override
  String get finnish => 'φινλανδικός';

  @override
  String get polish => 'Στίλβωση';

  @override
  String get ac3Passthrough => 'Διέλευση AC3';

  @override
  String get dtsPassthrough => 'Διέλευση DTS';

  @override
  String get trueHdSupport => 'Υποστήριξη TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Ήχος bitstream DTS μόνο σε AVR. απαιτεί υποστήριξη δέκτη και κομμάτι πηγής DTS';

  @override
  String get settingsAudioFallbackCodec => 'Εναλλακτικός κωδικοποιητής ήχου';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Επιλέξτε τη μορφή προορισμού για τη διακωδικοποίηση πολυκάναλου ήχου όταν η ροή προέλευσης δεν μπορεί να αναπαραχθεί απευθείας ή να περάσει με διέλευση.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Αυτόματος εντοπισμός\n(Συνιστάται)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Προεπιλογή)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Μόνο στερεοφωνικό)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Αποδοτικό)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Χωρίς απώλειες)';

  @override
  String get settingsMaxAudioChannels => 'Μέγιστα κανάλια ήχου';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Ρυθμίστε τον μέγιστο αριθμό καναλιών της ηχητικής σας εγκατάστασης. Οι πολυκάναλες ροές που υπερβαίνουν αυτό το όριο θα υποστούν μείξη ή διακωδικοποίηση.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Αυτόματος εντοπισμός\n(Προεπιλογή υλικού)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Μονοφωνικό';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Στερεοφωνικό';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Τετραφωνικό';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Περιβάλλων ήχος';

  @override
  String get settingsAudioPassthroughAdvanced =>
      'Passthrough (Για προχωρημένους)';

  @override
  String get settingsAudioCodecPassthrough => 'Διέλευση κωδικοποιητή';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Ενεργοποίηση μόνο μορφών που υποστηρίζει ο νεροχύτης AVR ή HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Διέλευση EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Διέλευση DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Διέλευση DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Διέλευση';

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
  String get settingsAudioTrueHdPassthrough => 'Διέλευση TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Εντοπισμένες δυνατότητες ήχου';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Δεν διατίθεται ακόμη στιγμιότυπο δυνατότητας χρόνου εκτέλεσης.';

  @override
  String get settingsAudioRouteLabel => 'Διαδρομή';

  @override
  String get settingsAudioDecodeLabel => 'Αποκρυπτογραφώ';

  @override
  String get settingsAudioPassthroughLabel => 'Διέλευση';

  @override
  String get settingsAudioHdRoute => 'Διαδρομή ήχου HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Ομιλητής';

  @override
  String get settingsAudioRouteHeadphones => 'Ακουστικά';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count καν. PCM';
  }

  @override
  String get nightMode => 'Νυχτερινή λειτουργία';

  @override
  String get compressDynamicRange => 'Συμπίεση δυναμικού εύρους';

  @override
  String get advancedMpv => 'Για προχωρημένους mpv';

  @override
  String get enableCustomMpvConf => 'Ενεργοποίηση Προσαρμοσμένης mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Εφαρμόστε ένα mpv.conf που καθορίζεται από το χρήστη πριν από την έναρξη της αναπαραγωγής';

  @override
  String get unsafeAdvancedMpvOptions => 'Μη ασφαλείς σύνθετες επιλογές mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Επιτρέψτε ένα ευρύτερο σύνολο επιλογών mpv. Μπορεί να διακόψει τη συμπεριφορά αναπαραγωγής.';

  @override
  String get hardwareDecoding => 'Αποκωδικοποίηση υλικού';

  @override
  String get hardwareDecodingSubtitle =>
      'Μπορεί να βελτιώσει την απόδοση, αλλά μπορεί να προκαλέσει προβλήματα αναπαραγωγής σε ορισμένες συσκευές.';

  @override
  String get nextUpAndQueuing => 'Επόμενο Up & ουρά';

  @override
  String get nextUpDisplay => 'Επόμενη Επόμενη Εμφάνιση';

  @override
  String get extended => 'Εκτεταμένη';

  @override
  String get minimal => 'Ελάχιστος';

  @override
  String get nextUpTimeout => 'Χρονικό όριο επόμενου χρόνου';

  @override
  String secondsValue(int value) {
    return '$valueδ';
  }

  @override
  String get mediaQueuing => 'Ουρά πολυμέσων';

  @override
  String get autoQueueNextEpisodes => 'Αυτόματη ουρά επόμενων επεισοδίων';

  @override
  String get stillWatchingPrompt => 'Εξακολουθεί να παρακολουθεί την προτροπή';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Μετά από $episodes επεισόδια / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Βιογραφικό & Παράλειψη';

  @override
  String get resumeRewind => 'Επαναφορά κατά τη συνέχιση';

  @override
  String get unpauseRewind => 'Κατάργηση παύσης επαναφοράς';

  @override
  String get fiveSeconds => '5 δευτερόλεπτα';

  @override
  String get tenSeconds => '10 δευτερόλεπτα';

  @override
  String get fifteenSeconds => '15 δευτερόλεπτα';

  @override
  String get thirtySeconds => '30 δευτερόλεπτα';

  @override
  String get skipBackLength => 'Παράλειψη πίσω μήκους';

  @override
  String get skipForwardLength => 'Παράλειψη μήκους προς τα εμπρός';

  @override
  String get customMpvConfPath => 'Προσαρμοσμένη διαδρομή mpv.conf';

  @override
  String get notSetMpvConf =>
      'Δεν έχει οριστεί. Το Moonfin θα δοκιμάσει ένα προεπιλεγμένο mpv.conf στους φακέλους εφαρμογής/δεδομένων.';

  @override
  String get selectMpvConf => 'Επιλέξτε mpv.conf';

  @override
  String get pathToMpvConf => '/διαδρομή/προς/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Οι ρυθμίσεις στυλ (μέγεθος, χρώμα, μετατόπιση) ισχύουν για υπότιτλους που βασίζονται σε κείμενο (SRT, VTT, TTML). Οι υπότιτλοι ASS/SSA χρησιμοποιούν το δικό τους ενσωματωμένο στυλ, εκτός εάν είναι απενεργοποιημένο το \"ASS/SSA Direct Play\". Οι υπότιτλοι Bitmap (PGS, DVB, VobSub) δεν μπορούν να επανασχεδιαστούν.';

  @override
  String get defaultSubtitleLanguage => 'Προεπιλεγμένη γλώσσα υπότιτλων';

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
  String get defaultToNoSubtitles => 'Προεπιλογή σε Χωρίς υπότιτλους';

  @override
  String get turnOffSubtitlesByDefault =>
      'Απενεργοποιήστε τους υπότιτλους από προεπιλογή';

  @override
  String get subtitleSize => 'Μέγεθος υπότιτλων';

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
  String get textFillColor => 'Χρώμα πλήρωσης κειμένου';

  @override
  String get backgroundColor => 'Χρώμα φόντου';

  @override
  String get textStrokeColor => 'Χρώμα περιγράμματος κειμένου';

  @override
  String get subtitleCustomization => 'Προσαρμογή υπότιτλων';

  @override
  String get subtitleCustomizationDescription =>
      'Προσαρμόστε την εμφάνιση των υπότιτλων';

  @override
  String get subtitleMode => 'Λειτουργία υπότιτλων';

  @override
  String get subtitleModeFlagged => 'Με σήμανση';

  @override
  String get subtitleModeAlways => 'Πάντα';

  @override
  String get subtitleModeForeign => 'Ξενόγλωσσα';

  @override
  String get subtitleModeForced => 'Εξαναγκασμένα';

  @override
  String get subtitleModeFlaggedDescription =>
      'Αναπαράγει τα κομμάτια που έχουν σήμανση «default» ή «forced» στα μεταδεδομένα του αρχείου πολυμέσων.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Φορτώνει και εμφανίζει αυτόματα τους υπότιτλους κάθε φορά που ξεκινά ένα βίντεο.';

  @override
  String get subtitleModeForeignDescription =>
      'Ενεργοποιεί αυτόματα τους υπότιτλους αν το προεπιλεγμένο κομμάτι ήχου είναι σε ξένη γλώσσα.';

  @override
  String get subtitleModeForcedDescription =>
      'Φορτώνει μόνο τους υπότιτλους που φέρουν ρητή σήμανση με την ένδειξη μεταδεδομένων «forced».';

  @override
  String get subtitleModeNoneDescription =>
      'Απενεργοποιεί εντελώς την αυτόματη φόρτωση υπότιτλων.';

  @override
  String get fallbackSubtitleLanguage => 'Εφεδρική γλώσσα υπότιτλων';

  @override
  String get subtitleStream => 'Ροή υπότιτλων';

  @override
  String get subtitlePreviewText =>
      'Η γρήγορη καφετιά αλεπού πηδά πάνω από το τεμπέλικο σκυλί';

  @override
  String get verticalOffset => 'Κάθετη μετατόπιση';

  @override
  String get pgsDirectPlay => 'Απευθείας αναπαραγωγή PGS';

  @override
  String get directPlayPgsSubtitles => 'Άμεση αναπαραγωγή υπότιτλων PGS';

  @override
  String get assSsaDirectPlay => 'Απευθείας αναπαραγωγή ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Απευθείας αναπαραγωγή υπότιτλων ASS/SSA';

  @override
  String get white => 'Λευκό';

  @override
  String get black => 'Μαύρος';

  @override
  String get yellow => 'Κίτρινος';

  @override
  String get green => 'Πράσινος';

  @override
  String get cyan => 'κυανό';

  @override
  String get red => 'Κόκκινος';

  @override
  String get transparent => 'Διαφανής';

  @override
  String get semiTransparentBlack => 'Ημιδιάφανο Μαύρο';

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
  String get global => 'Καθολικός';

  @override
  String get desktop => 'Επιτραπέζιος υπολογιστής';

  @override
  String get mobile => 'Κινητός';

  @override
  String get tv => 'τηλεόραση';

  @override
  String loadedProfileSettings(String profile) {
    return 'Φορτώθηκαν οι ρυθμίσεις προφίλ $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Η φόρτωση των ρυθμίσεων προφίλ $profile απέτυχε.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Συγχρονίστηκαν οι τοπικές ρυθμίσεις με το προφίλ $profile.';
  }

  @override
  String get syncing => 'Συγχρονισμός...';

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
  String get profileSyncHidden => 'Συγχρονισμός προφίλ κρυφός';

  @override
  String get enablePluginSyncDescription =>
      'Ενεργοποιήστε το Server Plugin Sync στις ρυθμίσεις Plugin για να εμφανίζονται τα στοιχεία ελέγχου προφίλ εδώ.';

  @override
  String get quality => 'Ποιότητα';

  @override
  String get defaultDownloadQuality => 'Προεπιλεγμένη ποιότητα λήψης';

  @override
  String get network => 'Δίκτυο';

  @override
  String get wifiOnlyDownloads => 'Λήψεις μόνο με WiFi';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Εμφάνιση λήψεων στον διακομιστή';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Επιτρέψτε στον διαχειριστή του διακομιστή να βλέπει τις διακωδικοποιημένες λήψεις σας στον πίνακα ελέγχου';

  @override
  String get onlyDownloadOnWifi => 'Λήψη μόνο όταν είναι συνδεδεμένο σε WiFi';

  @override
  String get storage => 'Αποθήκευση';

  @override
  String get storageUsed => 'Αποθήκευση που χρησιμοποιείται';

  @override
  String get manage => 'Διαχειρίζομαι';

  @override
  String get calculating => 'Υπολογιστικός...';

  @override
  String get downloadLocation => 'Λήψη τοποθεσίας';

  @override
  String get defaultLabel => 'Αθέτηση';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Αποθήκευση στο φάκελο Λήψεις';

  @override
  String get downloadsVisibleToOtherApps =>
      'Λήψεις/Moonfin — ορατές σε άλλες εφαρμογές';

  @override
  String get dangerZone => 'Επικίνδυνη Ζώνη';

  @override
  String get clearAllDownloads => 'Εκκαθάριση όλων των λήψεων';

  @override
  String get original => 'Πρωτότυπο';

  @override
  String get changeDownloadLocation => 'Αλλαγή τοποθεσίας λήψης';

  @override
  String get changeDownloadLocationDescription =>
      'Οι νέες λήψεις θα αποθηκευτούν στον επιλεγμένο φάκελο. Οι υπάρχουσες λήψεις θα παραμείνουν στην τρέχουσα θέση τους και η διαχείριση τους είναι δυνατή από τις ρυθμίσεις αποθήκευσης.';

  @override
  String get confirm => 'Επιβεβαιώνω';

  @override
  String get cannotWriteToFolder =>
      'Δεν είναι δυνατή η εγγραφή στον επιλεγμένο φάκελο. Επιλέξτε διαφορετική τοποθεσία ή παραχωρήστε δικαιώματα αποθήκευσης.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Αποθήκευση στο φάκελο \"Λήψεις\";';

  @override
  String get saveToDownloadsFolderDescription =>
      'Τα ληφθέντα πολυμέσα θα αποθηκευτούν στο Downloads/Moonfin στη συσκευή σας. Αυτά τα αρχεία θα είναι ορατά σε άλλες εφαρμογές, όπως η γκαλερί ή το πρόγραμμα αναπαραγωγής μουσικής.\n\nΟι υπάρχουσες λήψεις θα παραμείνουν στην τρέχουσα θέση τους.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Κωδικοποίηση: Ο εναπομένων χρόνος δεν είναι διαθέσιμος';

  @override
  String get enable => 'Καθιστώ ικανό';

  @override
  String get clearAllDownloadsWarning =>
      'Αυτό θα διαγράψει όλα τα ληφθέντα μέσα και δεν μπορεί να αναιρεθεί.';

  @override
  String get clearAll => 'Εκκαθάριση όλων';

  @override
  String get navigationStyle => 'Στυλ πλοήγησης';

  @override
  String get topBar => 'Επάνω γραμμή';

  @override
  String get leftSidebar => 'Αριστερή πλευρική γραμμή';

  @override
  String get showShuffleButton => 'Εμφάνιση κουμπιού τυχαίας αναπαραγωγής';

  @override
  String get showGenresButton => 'Κουμπί εμφάνισης ειδών';

  @override
  String get showFavoritesButton => 'Εμφάνιση κουμπιού αγαπημένων';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Εμφάνιση βιβλιοθηκών στο Toolbar';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Πάντα αναπτυγμένες ετικέτες πλοήγησης';

  @override
  String get showSeerrButton => 'Εμφάνιση κουμπιού Seerr';

  @override
  String get navbarOpacity => 'Αδιαφάνεια γραμμής πλοήγησης';

  @override
  String get navbarColor => 'Χρώμα γραμμής πλοήγησης';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Γκρί';

  @override
  String get darkBlue => 'Σκούρο Μπλε';

  @override
  String get purple => 'Μωβ';

  @override
  String get teal => 'Βάσκας';

  @override
  String get navy => 'Ναυτικό';

  @override
  String get charcoal => 'Ξυλάνθρακας';

  @override
  String get brown => 'Καστανός';

  @override
  String get darkRed => 'Σκούρο κόκκινο';

  @override
  String get darkGreen => 'Σκούρο Πράσινο';

  @override
  String get slate => 'Σχιστόλιθος';

  @override
  String get indigo => 'Ινδικό';

  @override
  String get libraryDisplay => 'Εμφάνιση βιβλιοθήκης';

  @override
  String get posterLabel => 'Αφίσα';

  @override
  String get thumbnailLabel => 'Μικρογραφία';

  @override
  String get bannerLabel => 'Σημαία';

  @override
  String get overridePerLibrarySettings =>
      'Παράκαμψη των ρυθμίσεων ανά βιβλιοθήκη';

  @override
  String get applyImageTypeToAllLibraries =>
      'Εφαρμογή τύπου εικόνας σε όλες τις βιβλιοθήκες';

  @override
  String get multiServerLibraries => 'Βιβλιοθήκες πολλών διακομιστών';

  @override
  String get showLibrariesFromAllServers =>
      'Εμφάνιση βιβλιοθηκών από όλους τους συνδεδεμένους διακομιστές';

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
  String get libraryStyleClassic => 'Κλασικό';

  @override
  String get libraryStyleModern => 'Μοντέρνο';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Κλασικό';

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
  String get musicLibraryStyleClassic => 'Κλασικό';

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
  String get groupItemsIntoCollections => 'Ομαδοποίηση στοιχείων σε συλλογές';

  @override
  String get hideCollectionAssociatedItems =>
      'Απόκρυψη των στοιχείων βιβλιοθήκης που ανήκουν σε συλλογή κατά την περιήγηση στις βιβλιοθήκες';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Ειδοποίηση ομαδοποίησης βιβλιοθήκης';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Για να χρησιμοποιήσετε αυτήν τη ρύθμιση, βεβαιωθείτε ότι οι ρυθμίσεις βιβλιοθήκης «Ομαδοποίηση ταινιών σε συλλογές» ή/και «Ομαδοποίηση σειρών σε συλλογές» είναι ενεργοποιημένες στις ρυθμίσεις Εμφάνισης της βιβλιοθήκης σας, στον διακομιστή Jellyfin ή Emby.';

  @override
  String get libraryVisibility => 'Βιβλιοθήκη Ορατότητα';

  @override
  String get libraryVisibilityDescription =>
      'Εναλλαγή ορατότητας αρχικής σελίδας ανά βιβλιοθήκη. Επανεκκινήστε το Moonfin για να τεθούν σε ισχύ οι αλλαγές.';

  @override
  String get showInNavigation => 'Εμφάνιση στην πλοήγηση';

  @override
  String get showInLatestMedia =>
      'Εμφάνιση στα πρόσφατα προστεθέντα/κυκλοφορηθέντα μέσα';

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
  String get sourceLibraries => 'Βιβλιοθήκες Πηγών';

  @override
  String get sourceCollections => 'Συλλογές Πηγών';

  @override
  String get excludedGenres => 'Εξαιρούμενα είδη';

  @override
  String get selectAll => 'Επιλέξτε Όλα';

  @override
  String itemsSelected(int count) {
    return 'Επιλέχτηκε το $count';
  }

  @override
  String get mediaBar => 'Γραμμή πολυμέσων';

  @override
  String get mediaSources => 'Πηγές Πολυμέσων';

  @override
  String get behavior => 'Συμπεριφορά';

  @override
  String get seconds => 'δευτερόλεπτα';

  @override
  String get mediaBarMode => 'Στυλ μπαρ πολυμέσων';

  @override
  String get mediaBarModeDescription =>
      'Επιλέξτε ανάμεσα σε διάφορα στυλ γραμμής πολυμέσων ή απενεργοποιήστε τη γραμμή πολυμέσων';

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
  String get mediaBarModeOff => 'Ανενεργό';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Σημαία';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Ενεργοποιήστε τη γραμμή πολυμέσων';

  @override
  String get showFeaturedContentSlideshow =>
      'Εμφάνιση παρουσίασης επιλεγμένου περιεχομένου στο σπίτι';

  @override
  String get contentType => 'Τύπος περιεχομένου';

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
  String get mediaBarSortDateAddedNewest =>
      'Ημερομηνία προσθήκης (νεότερα πρώτα)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Ημερομηνία προσθήκης (παλαιότερα πρώτα)';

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
  String get moviesAndTvShows => 'Ταινίες & τηλεοπτικές εκπομπές';

  @override
  String get moviesOnly => 'Μόνο ταινίες';

  @override
  String get tvShowsOnly => 'Μόνο τηλεοπτικές εκπομπές';

  @override
  String get itemCount => 'Πλήθος αντικειμένων';

  @override
  String get noneSelected => 'Καμία επιλεγμένη';

  @override
  String get noneExcluded => 'Δεν αποκλείεται κανένα';

  @override
  String get autoAdvance => 'Αυτόματη προώθηση';

  @override
  String get autoAdvanceSlides => 'Αυτόματη μετάβαση στην επόμενη διαφάνεια';

  @override
  String get autoAdvanceInterval => 'Διάστημα αυτόματης προώθησης';

  @override
  String get trailerPreview => 'Προεπισκόπηση τρέιλερ';

  @override
  String get autoPlayTrailers =>
      'Αυτόματη αναπαραγωγή τρέιλερ στη γραμμή πολυμέσων μετά από 3 δευτερόλεπτα';

  @override
  String get trailerAudio => 'Ήχος τρέιλερ';

  @override
  String get enableTrailerAudio =>
      'Ενεργοποίηση ήχου για τα τρέιλερ στη γραμμή πολυμέσων';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Υπότιτλοι Τρέιλερ';

  @override
  String get trailerCaptionsDescription =>
      'Εμφάνιση υπότιτλων στα τρέιλερ του YouTube στη γραμμή πολυμέσων';

  @override
  String get episodePreview => 'Προεπισκόπηση επεισοδίου';

  @override
  String get mediaPreview => 'Προεπισκόπηση πολυμέσων';

  @override
  String get episodePreviewDescription =>
      'Αναπαραγωγή ενσωματωμένης προεπισκόπησης 30 δευτερολέπτων σε κάρτες στις οποίες έχει γίνει εστίαση, στις οποίες έχει τοποθετηθεί ο δείκτης του ποντικιού ή στις οποίες έχει γίνει παρατεταμένο άγγιγμα';

  @override
  String get mediaPreviewDescription =>
      'Αναπαραγωγή ενσωματωμένης προεπισκόπησης 30 δευτερολέπτων σε κάρτες στις οποίες έχει γίνει εστίαση, στις οποίες έχει τοποθετηθεί ο δείκτης του ποντικιού ή στις οποίες έχει γίνει παρατεταμένο άγγιγμα';

  @override
  String get previewAudio => 'Προεπισκόπηση ήχου';

  @override
  String get enablePreviewAudio =>
      'Ενεργοποίηση ήχου για προεπισκοπήσεις πολυμέσων';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Πρόσφατα Προστεθέντα Πολυμέσα';

  @override
  String get recentlyReleased => 'Πρόσφατα κυκλοφόρησε';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Τα Μέσα μου';

  @override
  String get myMediaSmall => 'Τα πολυμέσα μου (μικρά)';

  @override
  String get continueWatching => 'Συνεχίστε την παρακολούθηση';

  @override
  String get resumeAudio => 'Συνέχιση ήχου';

  @override
  String get resumeBooks => 'Βιβλία βιογραφικών';

  @override
  String get activeRecordings => 'Ενεργές Ηχογραφήσεις';

  @override
  String get playlists => 'Λίστες αναπαραγωγής';

  @override
  String get liveTV => 'Ζωντανή τηλεόραση';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Επαναφορά στις προεπιλογές';

  @override
  String get homeRowPosterSize => 'Μέγεθος αφίσας αρχικής σειράς';

  @override
  String get configureImageTypeForEachRow =>
      'Διαμορφώστε τον τύπο εικόνας για κάθε ενεργοποιημένη αρχική σειρά';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Συγχώνευση Continue Watching και Next Up';

  @override
  String get combineBothRows =>
      'Συνδυάστε και τις δύο σειρές σε ένα ενιαίο αρχικό τμήμα';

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
  String get nextUpMaxDays => 'Μέγιστος αριθμός ημερών στο Next Up';

  @override
  String get nextUpMaxDaysDescription =>
      'Πόσο καιρό παραμένει μια εκπομπή στο Next Up μετά την τελευταία φορά που την παρακολουθήσατε';

  @override
  String daysValue(int days) {
    return '$days ημέρες';
  }

  @override
  String get fullScreenRows => 'Αναπτυγμένες σειρές αρχικής';

  @override
  String get fullScreenRowsDescription =>
      'Περιορισμός των σειρών της αρχικής σε 1 σειρά ανά οθόνη';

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
  String get homeRowsExternalLists => 'Εξωτερικές λίστες';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Ρυθμίσεις ανά σειρά';

  @override
  String get autoLogin => 'Αυτόματη σύνδεση';

  @override
  String get lastUser => 'Τελευταίος χρήστης';

  @override
  String get currentUser => 'Τρέχων χρήστης';

  @override
  String get alwaysAuthenticate => 'Πάντα έλεγχος ταυτότητας';

  @override
  String get requirePasswordWithToken =>
      'Απαιτείται κωδικός πρόσβασης ακόμη και με αποθηκευμένο διακριτικό';

  @override
  String get confirmExit => 'Επιβεβαιώστε την έξοδο';

  @override
  String get showConfirmationBeforeExiting =>
      'Εμφάνιση επιβεβαίωσης πριν από την έξοδο';

  @override
  String get blockContentWithRatings =>
      'Αποκλεισμός περιεχομένου με τις ακόλουθες αξιολογήσεις:';

  @override
  String get noContentRatingsFound =>
      'Δεν βρέθηκαν ακόμη αξιολογήσεις περιεχομένου σε αυτόν τον διακομιστή.';

  @override
  String get couldNotLoadServerRatings =>
      'Δεν ήταν δυνατή η φόρτωση των αξιολογήσεων διακομιστή. Εμφάνιση μόνο αποθηκευμένων αξιολογήσεων.';

  @override
  String get couldNotRefreshRatings =>
      'Δεν ήταν δυνατή η ανανέωση των αξιολογήσεων από τον διακομιστή. Εμφάνιση αποθηκευμένων αξιολογήσεων.';

  @override
  String get enablePinCode => 'Ενεργοποίηση κωδικού PIN';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'Απαιτείται PIN για πρόσβαση στον λογαριασμό σας';

  @override
  String get changePin => 'Αλλαγή PIN';

  @override
  String get setNewPinCode => 'Ορίστε έναν νέο κωδικό PIN';

  @override
  String get removePin => 'Αφαίρεση PIN';

  @override
  String get removePinProtection => 'Αφαιρέστε την προστασία κωδικού PIN';

  @override
  String get screensaver => 'Προφύλαξη οθόνης';

  @override
  String get inAppScreensaver => 'Προφύλαξη οθόνης εντός εφαρμογής';

  @override
  String get enableBuiltInScreensaver =>
      'Ενεργοποιήστε την ενσωματωμένη προφύλαξη οθόνης';

  @override
  String get mode => 'Λειτουργία';

  @override
  String get libraryArt => 'Τέχνη βιβλιοθήκης';

  @override
  String get logo => 'Λογότυπο';

  @override
  String get clock => 'Ρολόι';

  @override
  String get timeout => 'Χρονικό όριο';

  @override
  String minutesShort(int minutes) {
    return '$minutes ελάχ';
  }

  @override
  String get dimmingLevel => 'Επίπεδο θαμπώματος';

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
  String get maxAgeRating => 'Μέγιστη βαθμολογία ηλικίας';

  @override
  String get any => 'Κάθε';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Απαιτείται ηλικιακή αξιολόγηση';

  @override
  String get onlyShowRatedContent =>
      'Εμφάνιση μόνο βαθμολογημένου περιεχομένου';

  @override
  String get displayClockDuringScreensaver =>
      'Εμφάνιση ρολογιού κατά την προφύλαξη οθόνης';

  @override
  String get clockModeStatic => 'Στατικό';

  @override
  String get clockModeBouncing => 'Αναπηδώμενο';

  @override
  String get screensaverGeneralSettings => 'Γενικές Ρυθμίσεις';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'σκηνικό';

  @override
  String get screensaverBackdropBlack => 'Μαύρος';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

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
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Κριτικοί)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Κοινό)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Μετακριτικό';

  @override
  String get metacriticUser => 'Metacritic (Χρήστης)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Γραμματοκιβώτιο';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Βαθμολογία κοινότητας';

  @override
  String get ratings => 'Ακροαματικότητα';

  @override
  String get additionalRatings => 'Πρόσθετες αξιολογήσεις';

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
      'Εμφάνιση αξιολογήσεων MDBList και TMDB';

  @override
  String get ratingLabels => 'Ετικέτες αξιολόγησης';

  @override
  String get showLabelsNextToIcons =>
      'Εμφάνιση ετικετών δίπλα στα εικονίδια αξιολόγησης';

  @override
  String get ratingBadges => 'Σήματα αξιολόγησης';

  @override
  String get showDecorativeBadges =>
      'Εμφάνιση διακοσμητικών σημάτων πίσω από τις αξιολογήσεις';

  @override
  String get episodeRatings => 'Βαθμολογίες επεισοδίου';

  @override
  String get showRatingsOnEpisodes =>
      'Εμφάνιση αξιολογήσεων σε μεμονωμένα επεισόδια';

  @override
  String get ratingSources => 'Πηγές αξιολόγησης';

  @override
  String get ratingSourcesDescription =>
      'Ενεργοποιήστε και αναδιατάξτε τις πηγές αξιολόγησης που εμφανίζονται σε όλη την εφαρμογή';

  @override
  String get pluginDetected => 'Εντοπίστηκε πρόσθετο';

  @override
  String get pluginNotDetected => 'Το πρόσθετο δεν εντοπίστηκε';

  @override
  String get pluginNotDetectedDescription =>
      'Η προσθήκη διακομιστή δεν έχει εντοπιστεί αυτήν τη στιγμή. Οι τοπικές ρυθμίσεις εξακολουθούν να χρησιμοποιούν τις αποθηκευμένες τιμές ή τις ενσωματωμένες προεπιλογές τους.';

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
  String get recentRequests => 'Πρόσφατα αιτήματα';

  @override
  String get recentlyAdded => 'Προστέθηκε πρόσφατα';

  @override
  String get trending => 'Τάσεις';

  @override
  String get popularMovies => 'Δημοφιλείς ταινίες';

  @override
  String get movieGenres => 'Είδη ταινιών';

  @override
  String get upcomingMovies => 'Προσεχείς ταινίες';

  @override
  String get studios => 'Στούντιο';

  @override
  String get popularSeries => 'Δημοφιλείς σειρές';

  @override
  String get seriesGenres => 'Είδη σειράς';

  @override
  String get upcomingSeries => 'Ερχόμενη Σειρά';

  @override
  String get networks => 'Δίκτυα';

  @override
  String get tags => 'Ετικέτες';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Σειρές ανακάλυψης Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Η λίστα παρακολούθησής σας';

  @override
  String get resetRowsToDefaults => 'Επαναφέρετε τις σειρές στις προεπιλογές';

  @override
  String get enableSeerr => 'Ενεργοποίηση Seerr';

  @override
  String get showSeerrInNavigation =>
      'Εμφάνιση Seerr στην πλοήγηση (απαιτείται προσθήκη διακομιστή)';

  @override
  String get seerrUnavailable =>
      'Μη διαθέσιμο επειδή η υποστήριξη της προσθήκης διακομιστή Seerr είναι απενεργοποιημένη.';

  @override
  String get nsfwFilter => 'Φίλτρο NSFW';

  @override
  String get hideAdultContent =>
      'Απόκρυψη περιεχομένου για ενηλίκους στα αποτελέσματα';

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
  String get seerrNotificationsSection => 'Ειδοποιήσεις';

  @override
  String get seerrNotifyNewRequestsTitle => 'Ειδοποιήσεις νέων αιτημάτων';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Να ειδοποιούμαι όταν κάποιος υποβάλλει αίτημα';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ενημερώσεις αιτημάτων';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Εγκρίθηκε, απορρίφθηκε και προστέθηκε στη βιβλιοθήκη σας';

  @override
  String get seerrNotifyIssuesTitle => 'Ενημερώσεις ζητημάτων';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Νέα ζητήματα, απαντήσεις και επιλύσεις';

  @override
  String get seerrNotifyNewMediaTitle => 'Προστέθηκαν νέα πολυμέσα';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Οτιδήποτε νέο έχει προστεθεί στη βιβλιοθήκη του διακομιστή';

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
  String get notificationsTitle => 'Ειδοποιήσεις';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Βιβλιοθήκη';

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
  String get notificationsRecordings => 'Εγγραφές';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Αλλος';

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
  String get notificationChannelGeneral => 'Γενικά';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Ζητήματα';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Εγγραφές';

  @override
  String loggedInAs(String username) {
    return 'Συνδεθήκατε ως: $username';
  }

  @override
  String get discoverRows => 'Σελίδα ανακάλυψης Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Ενεργοποιήστε τις σειρές που θέλετε να βλέπετε στην κύρια σελίδα του Seerr. Σύρετε για αναδιάταξη. Η προσαρμοσμένη σειρά συγχρονίζεται με το Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Ενεργοποιήστε τις σειρές που θέλετε να βλέπετε στην κύρια σελίδα του Seerr. Σύρετε για αναδιάταξη. Η προσαρμοσμένη σειρά συγχρονίζεται με το Moonbase.';

  @override
  String get enabled => 'Ενεργοποιημένο';

  @override
  String get hidden => 'Κεκρυμμένος';

  @override
  String get aboutTitle => 'Σχετικά με';

  @override
  String versionValue(String version) {
    return 'Έκδοση $version';
  }

  @override
  String get openSourceLicenses => 'Άδειες ανοιχτού κώδικα';

  @override
  String get sourceCode => 'Πηγαίος κώδικας';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Ελέγξτε για ενημερώσεις τώρα';

  @override
  String get checksLatestDesktopRelease =>
      'Ελέγχει την τελευταία έκδοση για υπολογιστές για αυτήν την πλατφόρμα';

  @override
  String get youAreUpToDate => 'Είστε ενημερωμένοι.';

  @override
  String get couldNotCheckForUpdates =>
      'Δεν ήταν δυνατός ο έλεγχος για ενημερώσεις αυτήν τη στιγμή.';

  @override
  String get noCompatibleUpdate =>
      'Δεν βρέθηκε συμβατό πακέτο ενημέρωσης για αυτήν την πλατφόρμα.';

  @override
  String get updateChecksNotSupported =>
      'Οι έλεγχοι ενημέρωσης δεν υποστηρίζονται σε αυτήν την πλατφόρμα.';

  @override
  String get updateNotificationsDisabled =>
      'Οι ειδοποιήσεις ενημέρωσης είναι απενεργοποιημένες.';

  @override
  String get pleaseWaitBeforeChecking => 'Περιμένετε πριν ελέγξετε ξανά.';

  @override
  String get latestUpdateAlreadyShown =>
      'Η τελευταία ενημέρωση εμφανίστηκε ήδη.';

  @override
  String get updateAvailable => 'Διαθέσιμη ενημέρωση.';

  @override
  String updateAvailableVersion(String version) {
    return 'Διαθέσιμη ενημέρωση: v$version';
  }

  @override
  String get updateNotifications => 'Ενημέρωση ειδοποιήσεων';

  @override
  String get showWhenUpdatesAvailable =>
      'Εμφάνιση πότε είναι διαθέσιμες ενημερώσεις';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Διαθέσιμο';
  }

  @override
  String get readReleaseNotes => 'Διαβάστε τις Σημειώσεις Έκδοσης';

  @override
  String get downloadingUpdate => 'Λήψη ενημέρωσης...';

  @override
  String get updateDownloadFailed =>
      'Η λήψη της ενημέρωσης απέτυχε. Δοκιμάστε ξανά.';

  @override
  String get openReleasesPage => 'Ανοίξτε τη σελίδα εκδόσεων';

  @override
  String get navigation => 'Πλοήγηση';

  @override
  String get watchedIndicatorsBackdrops => 'Παρακολούθησαν δείκτες, σκηνικά';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Χρώμα εστίασης, δείκτες παρακολούθησης, σκηνικά';

  @override
  String get navbarStyleToolbarAppearance =>
      'Στυλ γραμμής πλοήγησης, κουμπιά γραμμής εργαλείων, εμφάνιση';

  @override
  String get featuredContentAppearance => 'Επιλεγμένο περιεχόμενο, εμφάνιση';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Όριο προσωρινής μνήμης εικόνων';

  @override
  String get clearImageCache => 'Εκκαθάριση προσωρινής μνήμης εικόνων';

  @override
  String get imageCacheCleared => 'Η προσωρινή μνήμη εικόνων εκκαθαρίστηκε';

  @override
  String get clear => 'Εκκαθάριση';

  @override
  String get browse => 'Ξεφυλλίζω';

  @override
  String get noResults => 'Κανένα αποτέλεσμα';

  @override
  String get seerrAvailableStatus => 'Διαθέσιμος';

  @override
  String get seerrRequestedStatus => 'Ζητήθηκε';

  @override
  String get seerrDownloading => 'Λήψη';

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
    return 'Λήψη · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Εισαγωγή';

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
    return '$count Είδη';
  }

  @override
  String get seerrSettings => 'Ρυθμίσεις Seerr';

  @override
  String get requestMore => 'Ζητήστε περισσότερα';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Αίτηση';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Ακύρωση αιτήματος';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Αναπαραγωγή στο Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Ζητήθηκε από $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Εγκρίνω';

  @override
  String get declineAction => 'Πτώση';

  @override
  String get similar => 'Παρόμοια';

  @override
  String get recommendations => 'συστάσεις';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ακύρωση αιτήματος για \"$title\";';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Να ακυρωθούν τα αιτήματα $count για \"$title\";';
  }

  @override
  String get keep => 'Διατήρηση';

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
      'Το αντικείμενο δεν βρέθηκε στη βιβλιοθήκη σας Moonfin';

  @override
  String get errorSearchingLibrary => 'Σφάλμα αναζήτησης στη βιβλιοθήκη';

  @override
  String budgetAmount(String amount) {
    return 'Προϋπολογισμός: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Έσοδα: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Αίτημα $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Υποβολή Αίτησης';

  @override
  String get allSeasons => 'Όλες τις εποχές';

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
  String get advancedOptions => 'Προηγμένες Επιλογές';

  @override
  String get noServiceServersConfigured =>
      'Δεν έχουν διαμορφωθεί διακομιστές υπηρεσιών';

  @override
  String get server => 'Υπηρέτης';

  @override
  String get qualityProfile => 'Προφίλ ποιότητας';

  @override
  String get rootFolder => 'Ριζικός φάκελος';

  @override
  String get showMore => 'Εμφάνιση περισσότερων';

  @override
  String get appearances => 'Εμφανίσεις';

  @override
  String get crewSection => 'Πλήρωμα';

  @override
  String get noRequests => 'Κανένα αίτημα';

  @override
  String get pendingStatus => 'Εκκρεμής';

  @override
  String get declinedStatus => 'Απορρίφθηκε';

  @override
  String get partiallyAvailable => 'Μερικώς Διαθέσιμο';

  @override
  String get downloadingStatus => 'Λήψη';

  @override
  String get approvedStatus => 'Εγκρίθηκε';

  @override
  String get notRequestedStatus => 'Δεν ζητήθηκε';

  @override
  String get blocklistedStatus => 'Στη λίστα αποκλεισμού';

  @override
  String get deletedStatus => 'Διαγράφηκε';

  @override
  String get failedStatus => 'Απέτυχε';

  @override
  String get processingStatus => 'Σε επεξεργασία';

  @override
  String modifiedByName(String name) {
    return 'Τροποποιήθηκε από $name';
  }

  @override
  String get completedStatus => 'Ολοκληρώθηκε';

  @override
  String get requestErrorDuplicate => 'Αυτός ο τίτλος έχει ήδη ζητηθεί';

  @override
  String get requestErrorQuota => 'Συμπληρώθηκε το όριο αιτημάτων';

  @override
  String get requestErrorBlocklisted =>
      'Αυτός ο τίτλος είναι σε λίστα αποκλεισμού';

  @override
  String get requestErrorNoSeasons => 'Δεν απομένουν σεζόν για αίτημα';

  @override
  String get requestErrorPermission =>
      'Δεν έχετε δικαίωμα να υποβάλετε αυτό το αίτημα';

  @override
  String get seerrRequestsTitle => 'Αιτήματα';

  @override
  String get seerrIssuesTitle => 'Ζητήματα';

  @override
  String get sortNewest => 'Νεότερα';

  @override
  String get sortLastModified => 'Τελευταία τροποποίηση';

  @override
  String get noIssues => 'Κανένα ζήτημα';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Απομένουν $remaining από $limit αιτήματα ταινιών';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Απομένουν $remaining από $limit αιτήματα σεζόν';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Μέρος του $name';
  }

  @override
  String get viewCollection => 'Προβολή συλλογής';

  @override
  String get requestCollection => 'Αίτημα συλλογής';

  @override
  String requestMoviesCount(int count) {
    return 'Αίτημα για $count ταινίες';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Υποβολή αιτήματος $current από $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Ζητήθηκαν $count ταινίες';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Ζητήθηκαν $ok από $total ταινίες';
  }

  @override
  String get reportIssue => 'Αναφορά ζητήματος';

  @override
  String get issueTypeVideo => 'Βίντεο';

  @override
  String get issueTypeAudio => 'Ήχος';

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
  String get whatsWrong => 'Τι πρόβλημα υπάρχει;';

  @override
  String get allEpisodes => 'Όλα τα επεισόδια';

  @override
  String get episode => 'Επεισόδιο';

  @override
  String get openStatus => 'Ανοιχτό';

  @override
  String get resolvedStatus => 'Επιλύθηκε';

  @override
  String get resolveAction => 'Επίλυση';

  @override
  String get reopenAction => 'Επανάνοιγμα';

  @override
  String reportedByName(String name) {
    return 'Αναφέρθηκε από $name';
  }

  @override
  String commentsCount(int count) {
    return '$count σχόλια';
  }

  @override
  String get addComment => 'Προσθήκη σχολίου';

  @override
  String get deleteIssueConfirm => 'Διαγραφή αυτού του ζητήματος;';

  @override
  String get submitReport => 'Υποβολή αναφοράς';

  @override
  String get tmdbScore => 'Βαθμολογία TMDB';

  @override
  String get releaseDateLabel => 'Ημερομηνία κυκλοφορίας';

  @override
  String get firstAirDateLabel => 'Ραντεβού πρώτου αέρα';

  @override
  String get revenueLabel => 'Πρόσοδος';

  @override
  String get runtimeLabel => 'Χρόνος εκτέλεσης';

  @override
  String get budgetLabel => 'Προϋπολογισμός';

  @override
  String get originalLanguageLabel => 'Γλώσσα Πρωτότυπου';

  @override
  String get seasonsLabel => 'Κύκλοι';

  @override
  String get episodesLabel => 'Επεισόδια';

  @override
  String get access => 'Πρόσβαση';

  @override
  String get add => 'Προσθήκη';

  @override
  String get address => 'Διεύθυνση';

  @override
  String get analytics => 'Αναλυτικά στοιχεία';

  @override
  String get catalog => 'Κατάλογος';

  @override
  String get content => 'Περιεχόμενο';

  @override
  String get copy => 'Αντίγραφο';

  @override
  String get create => 'Δημιουργώ';

  @override
  String get disable => 'Καθιστώ ανίκανο';

  @override
  String get done => 'Τέλος';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get encoding => 'Κωδικοποίηση';

  @override
  String get error => 'Σφάλμα';

  @override
  String get forward => 'Εμπρός';

  @override
  String get general => 'Γενικά';

  @override
  String get go => 'Πάω';

  @override
  String get install => 'Εγκαθιστώ';

  @override
  String get installed => 'Εγκατεστημένο';

  @override
  String get interval => 'Διάστημα';

  @override
  String get name => 'Ονομα';

  @override
  String get networking => 'Δικτύωση';

  @override
  String get next => 'Επόμενο';

  @override
  String get path => 'Μονοπάτι';

  @override
  String get paused => 'Σε παύση';

  @override
  String get permissions => 'Άδειες';

  @override
  String get processing => 'Επεξεργασία';

  @override
  String get profile => 'Προφίλ';

  @override
  String get provider => 'Προμηθευτής';

  @override
  String get refresh => 'Φρεσκάρω';

  @override
  String get remote => 'Τηλεχειριστήριο';

  @override
  String get rename => 'Μετονομάζω';

  @override
  String get revoke => 'Ανακαλώ';

  @override
  String get role => 'Ρόλος';

  @override
  String get root => 'Ρίζα';

  @override
  String get run => 'Τρέξιμο';

  @override
  String get search => 'Αναζήτηση';

  @override
  String get select => 'Επιλέγω';

  @override
  String get send => 'Στέλνω';

  @override
  String get sessions => 'Συνεδρίες';

  @override
  String get set => 'Σειρά';

  @override
  String get status => 'Κατάσταση';

  @override
  String get stop => 'Διακοπή';

  @override
  String get streaming => 'Ροή';

  @override
  String get time => 'Φορά';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Απεγκατάσταση';

  @override
  String get up => 'Επάνω';

  @override
  String get update => 'Εκσυγχρονίζω';

  @override
  String get upload => 'Μεταφόρτωση';

  @override
  String get unmute => 'Κατάργηση σίγασης';

  @override
  String get mute => 'Σίγαση';

  @override
  String get branding => 'Επωνυμία';

  @override
  String get adminDrawerDashboard => 'Ταμπλό';

  @override
  String get adminDrawerAnalytics => 'Αναλυτικά στοιχεία';

  @override
  String get adminDrawerSettings => 'Ρυθμίσεις';

  @override
  String get adminDrawerBranding => 'Επωνυμία';

  @override
  String get adminDrawerUsers => 'Χρήστες';

  @override
  String get adminDrawerLibraries => 'Βιβλιοθήκες';

  @override
  String get adminDrawerDisplay => 'Εμφάνιση';

  @override
  String get adminDrawerMetadata => 'Μεταδεδομένα';

  @override
  String get adminDrawerNfo => 'Ρυθμίσεις NFO';

  @override
  String get adminDrawerTranscoding => 'Διακωδικοποίηση';

  @override
  String get adminDrawerResume => 'Συνέχεια';

  @override
  String get adminDrawerStreaming => 'Ροή';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Συσκευές';

  @override
  String get adminDrawerActivity => 'Δραστηριότητα';

  @override
  String get adminDrawerNetworking => 'Δικτύωση';

  @override
  String get adminDrawerApiKeys => 'Κλειδιά API';

  @override
  String get adminDrawerBackups => 'Αντίγραφα ασφαλείας';

  @override
  String get adminDrawerLogs => 'κούτσουρα';

  @override
  String get adminDrawerScheduledTasks => 'Προγραμματισμένες εργασίες';

  @override
  String get adminDrawerPlugins => 'Πρόσθετα';

  @override
  String get adminDrawerRepositories => 'Αποθετήρια';

  @override
  String get adminDrawerLiveTv => 'Ζωντανή τηλεόραση';

  @override
  String get adminExitTooltip => 'Έξοδος από το Admin';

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
  String get adminEmbyConnect => 'Emby Συνδεθείτε';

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
  String get adminTranscodingHwaAdvanced => 'Προχωρημένος';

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
  String get adminExternalIdTypeBook => 'Βιβλίο';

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
  String get adminImageTypeMenu => 'Μενού';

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
  String get adminMetadataFieldArtists => 'Καλλιτέχνες';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'Αλμπουμ';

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
  String get adminMetadataSectionRatings => 'Ακροαματικότητα';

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
  String get adminLiveTvTabRecordings => 'Εγγραφές';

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
  String get adminLogLevelNone => 'Κανένα';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Απέτυχε';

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
  String get adminLogWatch => 'Παρακολούθηση';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Επισκόπηση';

  @override
  String get adminGroupLibrary => 'Βιβλιοθήκη';

  @override
  String get adminGroupPlayback => 'Αναπαραγωγή';

  @override
  String get adminGroupPeople => 'Ανθρωποι';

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
  String get adminDashboardLoadFailed => 'Η φόρτωση του πίνακα ελέγχου απέτυχε';

  @override
  String get adminMediaOverview => 'Επισκόπηση πολυμέσων';

  @override
  String get adminMediaTotalsError =>
      'Δεν ήταν δυνατή η φόρτωση των συνόλων μέσων διακομιστή.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Μια γρήγορη ανάγνωση για το πόσο περιεχόμενο υπάρχει σε αυτόν τον διακομιστή.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Διαθέσιμες ενημερώσεις προσθηκών: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Πρόσθετα που απαιτούν επανεκκίνηση: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Αποτυχημένες προγραμματισμένες εργασίες: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Διανομή μέσων';

  @override
  String get analyticsVideoCodecs => 'Κωδικοποιητές βίντεο';

  @override
  String get analyticsAudioCodecs => 'Κωδικοποιητές ήχου';

  @override
  String get analyticsContainers => 'Εμπορευματοκιβώτια';

  @override
  String get analyticsTopGenres => 'Κορυφαία είδη';

  @override
  String get analyticsReleaseYears => 'Χρόνια κυκλοφορίας';

  @override
  String get analyticsContentRatings => 'Αξιολογήσεις περιεχομένου';

  @override
  String get analyticsRuntimeBuckets => 'Κάδοι χρόνου εκτέλεσης';

  @override
  String get analyticsFileFormats => 'Μορφές αρχείων';

  @override
  String get analyticsNoData => 'Δεν υπάρχουν διαθέσιμα δεδομένα.';

  @override
  String get adminServerInfo => 'Πληροφορίες διακομιστή';

  @override
  String get adminRestartPending => 'Επανεκκίνηση σε εκκρεμότητα';

  @override
  String get adminServerPaths => 'Διαδρομές διακομιστή';

  @override
  String get adminServerActions => 'Ενέργειες διακομιστή';

  @override
  String get adminRestartServer => 'Επανεκκινήστε τον διακομιστή';

  @override
  String get adminShutdownServer => 'Διακομιστής τερματισμού λειτουργίας';

  @override
  String get adminLibraryScanStarted => 'Η σάρωση της βιβλιοθήκης ξεκίνησε';

  @override
  String errorGeneric(String error) {
    return 'Σφάλμα: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Επανεκκίνηση διακομιστή σε εξέλιξη';

  @override
  String get adminServerRebootMessage =>
      'Επανεκκίνηση διακομιστή σε εξέλιξη, κάντε επανεκκίνηση Moonfin';

  @override
  String get adminActiveSessions => 'Ενεργές συνεδρίες';

  @override
  String get adminSessionsLoadFailed => 'Αποτυχία φόρτωσης συνεδριών';

  @override
  String get adminNoActiveSessions => 'Δεν υπάρχουν ενεργές συνεδρίες';

  @override
  String get adminRecentActivity => 'Πρόσφατη Δραστηριότητα';

  @override
  String get adminNoRecentActivity => 'Καμία πρόσφατη δραστηριότητα';

  @override
  String adminCommandFailed(String error) {
    return 'Η εντολή απέτυχε: $error';
  }

  @override
  String get adminSendMessage => 'Αποστολή μηνύματος';

  @override
  String get adminMessageTextHint => 'Κείμενο μηνύματος';

  @override
  String get adminSetVolume => 'Ρύθμιση έντασης';

  @override
  String get sessionPrev => 'Προηγ';

  @override
  String get sessionRewind => 'Πίσω';

  @override
  String get sessionForward => 'Εμπρός';

  @override
  String get sessionNext => 'Επόμενο';

  @override
  String get sessionVolumeDown => 'τόμος -';

  @override
  String get sessionVolumeUp => 'Τόμος +';

  @override
  String get uhd4k => '4Κ';

  @override
  String get nowPlaying => 'Παίζει τώρα';

  @override
  String get volume => 'Ένταση';

  @override
  String get actions => 'Δράσεις';

  @override
  String get videoCodec => 'Κωδικοποιητής βίντεο';

  @override
  String get audioCodec => 'Κωδικοποιητής ήχου';

  @override
  String get hwAccel => 'Επιτάχυνση υλικού';

  @override
  String get completion => 'Ολοκλήρωση';

  @override
  String get adminClearDates => 'Καθαρές ημερομηνίες';

  @override
  String get adminActivitySeverityAll => 'Όλα τα επίπεδα σοβαρότητας';

  @override
  String get adminActivityDateRange => 'Εύρος ημερομηνιών';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Η φόρτωση του αρχείου καταγραφής δραστηριότητας απέτυχε: $error';
  }

  @override
  String get adminNoActivityEntries =>
      'Δεν υπάρχουν καταχωρήσεις δραστηριότητας';

  @override
  String get adminEditDeviceName => 'Επεξεργασία ονόματος συσκευής';

  @override
  String get adminCustomName => 'Προσαρμοσμένο όνομα';

  @override
  String get adminDeviceNameUpdated => 'Το όνομα συσκευής ενημερώθηκε';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Η ενημέρωση της συσκευής απέτυχε: $error';
  }

  @override
  String get adminDeleteDevice => 'Διαγραφή συσκευής';

  @override
  String get adminDeviceDeleted => 'Η συσκευή διαγράφηκε';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής συσκευής: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Κατάργηση της συσκευής \"$name\"; Ο χρήστης θα χρειαστεί να συνδεθεί ξανά σε αυτήν τη συσκευή.';
  }

  @override
  String get adminDeleteAllDevices => 'Διαγραφή όλων των συσκευών';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Κατάργηση $count συσκευών; Οι χρήστες που επηρεάζονται θα χρειαστεί να συνδεθούν ξανά. Η τρέχουσα συσκευή σας δεν επηρεάζεται.';
  }

  @override
  String get adminDevicesDeletedAll => 'Οι συσκευές καταργήθηκαν';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Ορισμένες συσκευές καταργήθηκαν· $count δεν ήταν δυνατό να καταργηθούν.';
  }

  @override
  String get adminDevicesLoadFailed => 'Αποτυχία φόρτωσης συσκευών';

  @override
  String get adminSearchDevices => 'Αναζήτηση συσκευών';

  @override
  String get adminThisDevice => 'Αυτή η Συσκευή';

  @override
  String get adminEditName => 'Επεξεργασία ονόματος';

  @override
  String get adminLibrariesLoadFailed => 'Αποτυχία φόρτωσης βιβλιοθηκών';

  @override
  String get adminNoLibraries => 'Δεν έχουν διαμορφωθεί βιβλιοθήκες';

  @override
  String get adminScanAllLibraries => 'Σάρωση όλων των βιβλιοθηκών';

  @override
  String get adminAddLibrary => 'Προσθήκη βιβλιοθήκης';

  @override
  String adminScanFailed(String error) {
    return 'Αποτυχία έναρξης σάρωσης: $error';
  }

  @override
  String get adminRenameLibrary => 'Μετονομασία Βιβλιοθήκης';

  @override
  String get adminNewName => 'Νέο όνομα';

  @override
  String adminLibraryRenamed(String name) {
    return 'Η βιβλιοθήκη μετονομάστηκε σε \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Αποτυχία μετονομασίας: $error';
  }

  @override
  String get adminDeleteLibrary => 'Διαγραφή βιβλιοθήκης';

  @override
  String adminLibraryDeleted(String name) {
    return 'Η βιβλιοθήκη \"$name\" διαγράφηκε';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Απέτυχε η διαγραφή της βιβλιοθήκης: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Αποτυχία προσθήκης διαδρομής: $error';
  }

  @override
  String get adminRemovePath => 'Κατάργηση διαδρομής';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Κατάργηση του \"$path\" από αυτήν τη βιβλιοθήκη;';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Αποτυχία κατάργησης διαδρομής: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Η φόρτωση της βιβλιοθήκης απέτυχε';

  @override
  String get adminNoMediaPaths => 'Δεν έχουν διαμορφωθεί διαδρομές μέσων';

  @override
  String get adminAddPath => 'Προσθήκη διαδρομής';

  @override
  String get adminBrowseFilesystem =>
      'Περιήγηση στο σύστημα αρχείων διακομιστή:';

  @override
  String get adminPreferredMetadataLanguage =>
      'Προτιμώμενη γλώσσα μεταδεδομένων';

  @override
  String get adminMetadataLanguageHint => 'π.χ. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Κωδικός χώρας μεταδεδομένων';

  @override
  String get adminMetadataCountryHint => 'π.χ. ΗΠΑ, ΓΕ, Γαλλία';

  @override
  String get adminLibraryTabPaths => 'Διαδρομές';

  @override
  String get adminLibraryTabOptions => 'Επιλογές';

  @override
  String get adminLibraryTabDownloaders => 'Προγράμματα λήψης';

  @override
  String get adminLibMetadataSavers => 'Προγράμματα αποθήκευσης μεταδεδομένων';

  @override
  String get adminLibSubtitleDownloaders => 'Προγράμματα λήψης υπότιτλων';

  @override
  String get adminLibLyricDownloaders => 'Προγράμματα λήψης στίχων';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Προγράμματα λήψης μεταδεδομένων: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Προγράμματα ανάκτησης εικόνων: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Αυτός ο διακομιστής δεν παρέχει προγράμματα λήψης για αυτόν τον τύπο βιβλιοθήκης.';

  @override
  String get adminLibrarySectionGeneral => 'Γενικά';

  @override
  String get adminLibrarySectionMetadata => 'Μεταδεδομένα';

  @override
  String get adminLibrarySectionEmbedded => 'Ενσωματωμένες πληροφορίες';

  @override
  String get adminLibrarySectionSubtitles => 'Υπότιτλοι';

  @override
  String get adminLibrarySectionImages => 'Εικόνες';

  @override
  String get adminLibrarySectionSeries => 'Σειρές';

  @override
  String get adminLibrarySectionMusic => 'Μουσική';

  @override
  String get adminLibrarySectionMovies => 'Ταινίες';

  @override
  String get adminLibRealtimeMonitor =>
      'Ενεργοποίηση παρακολούθησης σε πραγματικό χρόνο';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Εντοπισμός αλλαγών στα αρχεία και αυτόματη επεξεργασία τους.';

  @override
  String get adminLibEnablePhotos => 'Εμφάνιση φωτογραφιών';

  @override
  String get adminLibSaveLocalMetadata =>
      'Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων';

  @override
  String get adminLibRefreshInterval => 'Αυτόματη ανανέωση μεταδεδομένων';

  @override
  String get adminLibRefreshNever => 'Ποτέ';

  @override
  String get adminLibDefault => 'Προεπιλογή';

  @override
  String get adminLibDisplayTitle => 'Εμφάνιση';

  @override
  String get adminLibDisplaySection => 'Εμφάνιση βιβλιοθήκης';

  @override
  String get adminLibFolderView =>
      'Εμφάνιση προβολής φακέλων για την εμφάνιση απλών φακέλων πολυμέσων';

  @override
  String get adminLibSpecialsInSeasons =>
      'Εμφάνιση των ειδικών επεισοδίων μέσα στις σεζόν όπου προβλήθηκαν';

  @override
  String get adminLibGroupMovies => 'Ομαδοποίηση ταινιών σε συλλογές';

  @override
  String get adminLibGroupShows => 'Ομαδοποίηση σειρών σε συλλογές';

  @override
  String get adminLibExternalSuggestions =>
      'Εμφάνιση εξωτερικού περιεχομένου στις προτάσεις';

  @override
  String get adminLibDateAddedSection => 'Συμπεριφορά ημερομηνίας προσθήκης';

  @override
  String get adminLibDateAddedLabel => 'Χρήση ημερομηνίας προσθήκης από';

  @override
  String get adminLibDateAddedImport => 'Ημερομηνία σάρωσης στη βιβλιοθήκη';

  @override
  String get adminLibDateAddedFile => 'Ημερομηνία δημιουργίας του αρχείου';

  @override
  String get adminLibMetadataTitle => 'Μεταδεδομένα και εικόνες';

  @override
  String get adminLibMetadataLangSection => 'Προτιμώμενη γλώσσα μεταδεδομένων';

  @override
  String get adminLibChaptersSection => 'Κεφάλαια';

  @override
  String get adminLibDummyChapterDuration =>
      'Διάρκεια εικονικών κεφαλαίων (δευτερόλεπτα)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Διάρκεια των κεφαλαίων που δημιουργούνται για πολυμέσα χωρίς κεφάλαια. Ορίστε 0 για απενεργοποίηση.';

  @override
  String get adminLibChapterImageResolution => 'Ανάλυση εικόνας κεφαλαίου';

  @override
  String get adminLibNfoTitle => 'Ρυθμίσεις NFO';

  @override
  String get adminLibNfoHelp =>
      'Τα μεταδεδομένα NFO είναι συμβατά με το Kodi και παρόμοιες εφαρμογές. Οι ρυθμίσεις ισχύουν για όλες τις βιβλιοθήκες που αποθηκεύουν μεταδεδομένα NFO.';

  @override
  String get adminLibKodiUser =>
      'Χρήστης για τον οποίο αποθηκεύονται τα δεδομένα παρακολούθησης στα αρχεία NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Αποθήκευση των διαδρομών εικόνων μέσα στα αρχεία NFO';

  @override
  String get adminLibPathSubstitution =>
      'Ενεργοποίηση αντικατάστασης διαδρομών για τις διαδρομές εικόνων NFO';

  @override
  String get adminLibExtraThumbs =>
      'Αντιγραφή των εικόνων extrafanart σε φάκελο extrathumbs';

  @override
  String get adminLibNone => 'Κανένα';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ημέρες';
  }

  @override
  String get adminLibEmbeddedTitles => 'Χρήση ενσωματωμένων τίτλων';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Χρήση ενσωματωμένων τίτλων για τα πρόσθετα';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Χρήση ενσωματωμένων πληροφοριών επεισοδίου';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Να επιτρέπονται οι ενσωματωμένοι υπότιτλοι';

  @override
  String get adminLibEmbeddedAllowAll => 'Όλοι';

  @override
  String get adminLibEmbeddedAllowText => 'Μόνο κειμένου';

  @override
  String get adminLibEmbeddedAllowImage => 'Μόνο εικόνας';

  @override
  String get adminLibEmbeddedAllowNone => 'Κανένα';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Παράλειψη της λήψης αν υπάρχουν ενσωματωμένοι υπότιτλοι';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Παράλειψη της λήψης αν το κομμάτι ήχου ταιριάζει με τη γλώσσα λήψης';

  @override
  String get adminLibRequirePerfectMatch =>
      'Απαίτηση απόλυτης αντιστοίχισης υπότιτλων';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Αποθήκευση των υπότιτλων στους φακέλους πολυμέσων';

  @override
  String get adminLibChapterImageExtraction => 'Εξαγωγή εικόνων κεφαλαίων';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Εξαγωγή εικόνων κεφαλαίων κατά τη σάρωση της βιβλιοθήκης';

  @override
  String get adminLibTrickplayExtraction =>
      'Ενεργοποίηση εξαγωγής εικόνων trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Εξαγωγή εικόνων trickplay κατά τη σάρωση της βιβλιοθήκης';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Αποθήκευση των εικόνων trickplay στους φακέλους πολυμέσων';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Αυτόματη συγχώνευση των σειρών που είναι μοιρασμένες σε πολλούς φακέλους';

  @override
  String get adminLibSeasonZeroName => 'Εμφανιζόμενο όνομα της σεζόν μηδέν';

  @override
  String get adminLibLufsScan =>
      'Ενεργοποίηση σάρωσης LUFS για κανονικοποίηση ήχου';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Προτίμηση της μη τυπικής ετικέτας καλλιτεχνών';

  @override
  String get adminLibAutoAddToCollection =>
      'Αυτόματη προσθήκη ταινιών σε συλλογές';

  @override
  String get adminLibraryNameRequired => 'Απαιτείται το όνομα της βιβλιοθήκης';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας βιβλιοθήκης: $error';
  }

  @override
  String get adminLibraryName => 'Όνομα βιβλιοθήκης';

  @override
  String get adminSelectedPaths => 'Επιλεγμένα μονοπάτια:';

  @override
  String get adminCreateLibrary => 'Δημιουργία βιβλιοθήκης';

  @override
  String get paths => 'Διαδρομές:';

  @override
  String get adminDisableUser => 'Απενεργοποίηση χρήστη';

  @override
  String get adminEnableUser => 'Ενεργοποίηση χρήστη';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Απενεργοποίηση $name; Δεν θα μπορούν να συνδεθούν.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Ενεργοποίηση $name; Θα μπορούν να συνδεθούν ξανά.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Ο χρήστης \"$name\" απενεργοποιήθηκε';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Ο χρήστης \"$name\" ενεργοποιήθηκε';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Η ενημέρωση της πολιτικής χρήστη απέτυχε: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Η φόρτωση των χρηστών απέτυχε';

  @override
  String get adminSearchUsers => 'Αναζήτηση χρηστών';

  @override
  String get adminEditUser => 'Επεξεργασία χρήστη';

  @override
  String get adminAddUser => 'Προσθήκη χρήστη';

  @override
  String adminUserCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας χρήστη: $error';
  }

  @override
  String get adminCreateUser => 'Δημιουργία χρήστη';

  @override
  String get adminPasswordOptional => 'Κωδικός πρόσβασης (προαιρετικό)';

  @override
  String get adminUsernameRequired =>
      'Το όνομα χρήστη δεν μπορεί να είναι κενό';

  @override
  String adminSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Οι κωδικοί πρόσβασης δεν ταιριάζουν';

  @override
  String adminFailed(String error) {
    return 'Απέτυχε: $error';
  }

  @override
  String get adminUserLoadFailed => 'Η φόρτωση του χρήστη απέτυχε';

  @override
  String get adminDeleteUser => 'Διαγραφή χρήστη';

  @override
  String get admin => 'Διαχειρ';

  @override
  String get adminFullAccessWarning =>
      'Οι διαχειριστές έχουν πλήρη πρόσβαση στον διακομιστή. Χορηγήστε με προσοχή.';

  @override
  String get administrator => 'Διαχειριστής';

  @override
  String get adminHiddenUser => 'Κρυφός χρήστης';

  @override
  String get adminAllowMediaPlayback =>
      'Να επιτρέπεται η αναπαραγωγή πολυμέσων';

  @override
  String get adminAllowAudioTranscoding =>
      'Να επιτρέπεται η διακωδικοποίηση ήχου';

  @override
  String get adminAllowVideoTranscoding =>
      'Να επιτρέπεται η διακωδικοποίηση βίντεο';

  @override
  String get adminAllowRemuxing => 'Επιτρέψτε την εκ νέου ανάμιξη';

  @override
  String get adminForceRemoteTranscoding =>
      'Αναγκαστική διακωδικοποίηση απομακρυσμένης πηγής';

  @override
  String get adminAllowContentDownloading =>
      'Να επιτρέπεται η λήψη περιεχομένου';

  @override
  String get adminAllowPublicSharing => 'Να επιτρέπεται η δημόσια κοινή χρήση';

  @override
  String get adminAllowRemoteControl =>
      'Επιτρέψτε τον απομακρυσμένο έλεγχο άλλων χρηστών';

  @override
  String get adminAllowSharedDeviceControl =>
      'Να επιτρέπεται ο έλεγχος της κοινόχρηστης συσκευής';

  @override
  String get adminAllowRemoteAccess => 'Επιτρέψτε την απομακρυσμένη πρόσβαση';

  @override
  String get adminLeaveEmptyNoLimit => 'Αφήστε κενό χωρίς όριο';

  @override
  String get adminMaxActiveSessions => 'Μέγιστος αριθμός ενεργών συνεδριών';

  @override
  String get adminAllowLiveTvAccess =>
      'Να επιτρέπεται η πρόσβαση σε ζωντανή τηλεόραση';

  @override
  String get adminAllowLiveTvManagement =>
      'Να επιτρέπεται η διαχείριση ζωντανής τηλεόρασης';

  @override
  String get adminAllowCollectionManagement =>
      'Να επιτρέπεται η διαχείριση συλλογής';

  @override
  String get adminAllowSubtitleManagement =>
      'Να επιτρέπεται η διαχείριση υποτίτλων';

  @override
  String get adminAllowLyricManagement => 'Επιτρέψτε τη διαχείριση στίχων';

  @override
  String get adminEnableAllLibraryAccess =>
      'Ενεργοποίηση πρόσβασης σε όλες τις βιβλιοθήκες';

  @override
  String get adminChangePassword => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get adminNewPassword => 'Νέος κωδικός πρόσβασης';

  @override
  String get adminConfirmPassword => 'Επιβεβαίωση κωδικού πρόσβασης';

  @override
  String get adminSetPassword => 'Ορισμός κωδικού πρόσβασης';

  @override
  String get adminResetPassword => 'Επαναφορά κωδικού πρόσβασης';

  @override
  String get adminPasswordReset => 'Επαναφορά κωδικού πρόσβασης';

  @override
  String get adminPasswordUpdated => 'Ο κωδικός ενημερώθηκε';

  @override
  String get adminUserSettings => 'Ρυθμίσεις χρήστη';

  @override
  String get adminLibraryAccess => 'Πρόσβαση στη βιβλιοθήκη';

  @override
  String get adminEnableAllDevices =>
      'Ενεργοποιήστε την πρόσβαση σε όλες τις συσκευές';

  @override
  String get adminEnableAllChannels =>
      'Ενεργοποιήστε την πρόσβαση σε όλα τα κανάλια';

  @override
  String get adminParentalControl => 'Γονικός έλεγχος';

  @override
  String get adminMaxParentalRating => 'Μέγιστη επιτρεπόμενη γονική διαβάθμιση';

  @override
  String get adminMaxParentalRatingHint =>
      'Το περιεχόμενο με υψηλότερη διαβάθμιση θα αποκρύπτεται από αυτόν τον χρήστη.';

  @override
  String get adminParentalRatingNone => 'Καμία';

  @override
  String get adminBlockUnratedItems =>
      'Αποκλεισμός των στοιχείων χωρίς διαβάθμιση ή με μη αναγνωρισμένες πληροφορίες διαβάθμισης';

  @override
  String get adminUnratedBook => 'Βιβλία';

  @override
  String get adminUnratedChannelContent => 'Κανάλια';

  @override
  String get adminUnratedLiveTvChannel => 'Ζωντανή τηλεόραση';

  @override
  String get adminUnratedMovie => 'Ταινίες';

  @override
  String get adminUnratedMusic => 'Μουσική';

  @override
  String get adminUnratedTrailer => 'Τρέιλερ';

  @override
  String get adminUnratedSeries => 'Σειρές';

  @override
  String get adminAccessSchedules => 'Προγράμματα πρόσβασης';

  @override
  String get adminAccessSchedulesHint =>
      'Να επιτρέπεται η πρόσβαση μόνο κατά τις προγραμματισμένες ώρες παρακάτω. Όταν δεν έχει οριστεί πρόγραμμα, η πρόσβαση επιτρέπεται όλη την ημέρα.';

  @override
  String get adminAddSchedule => 'Προσθήκη προγράμματος';

  @override
  String get adminScheduleDay => 'Ημέρα';

  @override
  String get adminScheduleStart => 'Έναρξη';

  @override
  String get adminScheduleEnd => 'Λήξη';

  @override
  String get adminDayEveryday => 'Κάθε μέρα';

  @override
  String get adminDayWeekday => 'Καθημερινή';

  @override
  String get adminDayWeekend => 'Σαββατοκύριακο';

  @override
  String get adminDaySunday => 'Κυριακή';

  @override
  String get adminDayMonday => 'Δευτέρα';

  @override
  String get adminDayTuesday => 'Τρίτη';

  @override
  String get adminDayWednesday => 'Τετάρτη';

  @override
  String get adminDayThursday => 'Πέμπτη';

  @override
  String get adminDayFriday => 'Παρασκευή';

  @override
  String get adminDaySaturday => 'Σάββατο';

  @override
  String get adminAllowedTags => 'Επιτρεπόμενες ετικέτες';

  @override
  String get adminAllowedTagsHint =>
      'Εμφανίζεται μόνο το περιεχόμενο με αυτές τις ετικέτες. Αφήστε το κενό για να επιτρέπονται όλα.';

  @override
  String get adminBlockedTags => 'Αποκλεισμένες ετικέτες';

  @override
  String get adminBlockedTagsHint =>
      'Το περιεχόμενο με αυτές τις ετικέτες αποκρύπτεται από αυτόν τον χρήστη.';

  @override
  String get adminAddTag => 'Προσθήκη ετικέτας';

  @override
  String get adminAuthProvider => 'Πάροχος ταυτοποίησης';

  @override
  String get adminPasswordResetProvider =>
      'Πάροχος επαναφοράς κωδικού πρόσβασης';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Μέγιστος αριθμός αποτυχημένων προσπαθειών σύνδεσης πριν από το κλείδωμα';

  @override
  String get adminLoginAttemptsHint =>
      'Ορίστε 0 για την προεπιλογή ή -1 για απενεργοποίηση του κλειδώματος.';

  @override
  String get adminSyncPlayAccess => 'Πρόσβαση SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Να επιτρέπεται η δημιουργία ομάδων και η συμμετοχή σε αυτές';

  @override
  String get adminSyncPlayJoin => 'Να επιτρέπεται η συμμετοχή σε ομάδες';

  @override
  String get adminSyncPlayNone => 'Χωρίς πρόσβαση';

  @override
  String get adminContentDeletionFolders =>
      'Να επιτρέπεται η διαγραφή περιεχομένου από';

  @override
  String get adminResetPasswordWarning =>
      'Αυτό θα αφαιρέσει τον κωδικό πρόσβασης. Ο χρήστης θα μπορεί να συνδεθεί χωρίς κωδικό πρόσβασης.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Ο διακομιστής επέστρεψε HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να διαγράψετε το $name;';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Ο χρήστης \"$name\" διαγράφηκε';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής χρήστη: $error';
  }

  @override
  String get adminCreateApiKey => 'Δημιουργία κλειδιού API';

  @override
  String get adminAppName => 'Όνομα εφαρμογής';

  @override
  String get adminApiKeyCreated => 'Δημιουργήθηκε το κλειδί API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Το κλειδί δημιουργήθηκε με επιτυχία. Ο διακομιστής δεν επέστρεψε το διακριτικό. Ελέγξτε τα κλειδιά API του διακομιστή.';

  @override
  String get adminKeyCopied => 'Το κλειδί αντιγράφηκε στο πρόχειρο';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας κλειδιού: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Λείπει το διακριτικό κλειδιού από την απάντηση διακομιστή';

  @override
  String get adminRevokeApiKey => 'Ανάκληση κλειδιού API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Ανάκληση κλειδιού για $name;';
  }

  @override
  String get adminApiKeyRevoked => 'Το κλειδί API ανακλήθηκε';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Απέτυχε η ανάκληση του κλειδιού: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Αποτυχία φόρτωσης κλειδιών API';

  @override
  String get adminApiKeysTitle => 'Κλειδιά API';

  @override
  String get adminCreateKey => 'Δημιουργία κλειδιού';

  @override
  String get adminNoApiKeys => 'Δεν βρέθηκαν κλειδιά API';

  @override
  String get adminUnknownApp => 'Άγνωστη εφαρμογή';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nΔημιουργήθηκε: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Δημιουργία αντιγράφου ασφαλείας';

  @override
  String get adminBackupDatabase => 'Βάση δεδομένων';

  @override
  String get adminBackupDatabaseAlways => 'Περιλαμβάνεται πάντα';

  @override
  String get adminBackupMetadata => 'Μεταδεδομένα';

  @override
  String get adminBackupSubtitles => 'Υπότιτλοι';

  @override
  String get adminBackupTrickplay => 'Εικόνες trickplay';

  @override
  String get adminCreatingBackup => 'Δημιουργία αντιγράφου ασφαλείας...';

  @override
  String get adminBackupCreated =>
      'Το αντίγραφο ασφαλείας δημιουργήθηκε με επιτυχία';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας αντιγράφου ασφαλείας: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Λείπει η εφεδρική διαδρομή στην απόκριση διακομιστή';

  @override
  String adminBackupManifest(String name) {
    return 'Μανιφέστο: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Η φόρτωση της δήλωσης απέτυχε: $error';
  }

  @override
  String get adminConfirmRestore => 'Επιβεβαιώστε την Επαναφορά';

  @override
  String get adminRestoringBackup => 'Επαναφορά αντιγράφου ασφαλείας...';

  @override
  String adminRestoreFailed(String error) {
    return 'Αποτυχία επαναφοράς του αντιγράφου ασφαλείας: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Αποτυχία φόρτωσης αντιγράφων ασφαλείας';

  @override
  String get adminCreateBackup => 'Δημιουργία αντιγράφων ασφαλείας';

  @override
  String get adminNoBackups => 'Δεν βρέθηκαν αντίγραφα ασφαλείας';

  @override
  String get adminViewDetails => 'Προβολή λεπτομερειών';

  @override
  String get restore => 'Επαναφέρω';

  @override
  String get adminLogsLoadFailed =>
      'Αποτυχία φόρτωσης αρχείων καταγραφής διακομιστή';

  @override
  String get adminNoLogFiles => 'Δεν βρέθηκαν αρχεία καταγραφής';

  @override
  String get adminLogCopied => 'Το αρχείο καταγραφής αντιγράφηκε στο πρόχειρο';

  @override
  String get adminSaveLogFile => 'Αποθήκευση αρχείου καταγραφής';

  @override
  String adminSavedTo(String path) {
    return 'Αποθηκεύτηκε στο $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης του αρχείου: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Αποτυχία φόρτωσης $fileName';
  }

  @override
  String get adminSearchInLog => 'Αναζήτηση στο log';

  @override
  String get adminNoMatchingLines => 'Δεν υπάρχουν αντίστοιχες γραμμές';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Αποτυχία φόρτωσης εργασιών: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Δεν βρέθηκαν προγραμματισμένες εργασίες';

  @override
  String get adminNoTasksMatchFilter =>
      'Καμία εργασία δεν ταιριάζει με το τρέχον φίλτρο';

  @override
  String adminTaskStartFailed(String error) {
    return 'Απέτυχε η έναρξη της εργασίας: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Η διακοπή της εργασίας απέτυχε: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Η φόρτωση της εργασίας απέτυχε: $error';
  }

  @override
  String get adminRunNow => 'Τρέξτε τώρα';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Αποτυχία κατάργησης κανόνα ετικέτας: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Αποτυχία προσθήκης κανόνα ετικέτας: $error';
  }

  @override
  String get adminLastExecution => 'Τελευταία Εκτέλεση';

  @override
  String get adminTriggers => 'Ενεργοποιητές';

  @override
  String get adminAddTrigger => 'Προσθήκη σκανδάλης';

  @override
  String get adminNoTriggers => 'Δεν έχουν διαμορφωθεί κανόνες ετικέτας';

  @override
  String get adminTriggerType => 'Τύπος σκανδάλης';

  @override
  String get adminNoLimit => 'Κανένα όριο';

  @override
  String adminHours(String hours) {
    return '$hours ώρα(ες)';
  }

  @override
  String get adminDayOfWeek => 'Ημέρα της εβδομάδας';

  @override
  String get adminSearchPlugins => 'Αναζήτηση προσθηκών...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Αποτυχία εναλλαγής προσθήκης: $error';
  }

  @override
  String get adminUninstallPlugin => 'Απεγκατάσταση πρόσθετου';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να απεγκαταστήσετε το \"$name\";';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Η απεγκατάσταση της προσθήκης απέτυχε: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Αποτυχία εγκατάστασης πακέτου: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Η εγκατάσταση της ενημέρωσης απέτυχε: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Αποτυχία φόρτωσης προσθηκών: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Δεν υπάρχουν πρόσθετα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminNoPluginsInstalled => 'Δεν έχουν εγκατασταθεί πρόσθετα';

  @override
  String adminInstallUpdate(String version) {
    return 'Εγκατάσταση ενημέρωσης (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Η φόρτωση του καταλόγου απέτυχε: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Δεν υπάρχουν πακέτα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminNoPackagesAvailable => 'Δεν υπάρχουν διαθέσιμα πακέτα';

  @override
  String get adminExperimentalIntegration => 'Πειραματική Ένταξη';

  @override
  String get adminExperimentalWarning =>
      'Η ενσωμάτωση ρυθμίσεων προσθηκών είναι ακόμα πειραματική. Ορισμένες σελίδες ρυθμίσεων ενδέχεται να μην αποδίδονται σωστά.';

  @override
  String get continueAction => 'Συνεχίζω';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Το \"$name\" θα αφαιρεθεί μετά την επανεκκίνηση του διακομιστή';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Η απεγκατάσταση απέτυχε: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ενημέρωση \"$name\" σε v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Η φόρτωση της προσθήκης απέτυχε: $error';
  }

  @override
  String get adminPluginNotFound => 'Το πρόσθετο δεν βρέθηκε';

  @override
  String adminPluginVersion(String version) {
    return 'Έκδοση $version';
  }

  @override
  String get adminEnablePlugin => 'Ενεργοποίηση προσθήκης';

  @override
  String get adminPluginSettingsPage => 'Σελίδα ρυθμίσεων προσθήκης';

  @override
  String get adminRevisionHistory => 'Ιστορικό αναθεώρησης';

  @override
  String get adminNoChangelog =>
      'Δεν υπάρχει διαθέσιμο αρχείο καταγραφής αλλαγών.';

  @override
  String get adminRemoveRepository => 'Κατάργηση αποθετηρίου';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να καταργήσετε το \"$name\";';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης αποθετηρίων: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Απέτυχε η φόρτωση των αποθετηρίων: $error';
  }

  @override
  String get adminRepositoryNameHint => 'π.χ. Jellyfin Σταθερό';

  @override
  String get adminRepositoryUrl => 'URL αποθετηρίου';

  @override
  String get adminAddEntry => 'Προσθήκη καταχώρισης';

  @override
  String get adminInvalidUrl => 'Μη έγκυρη διεύθυνση URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Δεν είναι δυνατή η φόρτωση ρυθμίσεων προσθήκης: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Δεν ήταν δυνατό το άνοιγμα $uri';
  }

  @override
  String get adminOpenInBrowser => 'Άνοιγμα στο πρόγραμμα περιήγησης';

  @override
  String get adminOpenExternally => 'Ανοίξτε εξωτερικά';

  @override
  String get adminGeneralSettings => 'Γενικές Ρυθμίσεις';

  @override
  String get adminServerName => 'Όνομα διακομιστή';

  @override
  String get adminPreferredMetadataCountry => 'Προτιμώμενη χώρα μεταδεδομένων';

  @override
  String get adminCachePath => 'Διαδρομή προσωρινής μνήμης';

  @override
  String get adminMetadataPath => 'Διαδρομή μεταδεδομένων';

  @override
  String get adminLibraryScanConcurrency => 'Συγχρονισμός σάρωσης βιβλιοθήκης';

  @override
  String get adminParallelImageEncodingLimit =>
      'Όριο κωδικοποίησης παράλληλης εικόνας';

  @override
  String get adminSlowResponseThreshold => 'Κατώφλι αργής απόκρισης (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Η φόρτωση των ρυθμίσεων επωνυμίας απέτυχε';

  @override
  String get adminLoginDisclaimer => 'Αποποίηση ευθυνών σύνδεσης';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML εμφανίζεται κάτω από τη φόρμα σύνδεσης';

  @override
  String get adminCustomCss => 'Προσαρμοσμένο CSS';

  @override
  String get adminCustomCssHint =>
      'Εφαρμόστηκε προσαρμοσμένο CSS στη διεπαφή ιστού';

  @override
  String get adminEnableSplashScreen => 'Ενεργοποίηση εκκίνησης οθόνης';

  @override
  String get adminStreamingLoadFailed => 'Αποτυχία φόρτωσης ρυθμίσεων ροής';

  @override
  String get adminStreamingDescription =>
      'Ορίστε παγκόσμια όρια ρυθμού bit ροής για απομακρυσμένες συνδέσεις.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Όριο ρυθμού bit απομακρυσμένου πελάτη (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Αφήστε κενό ή 0 για απεριόριστο';

  @override
  String get adminPlaybackLoadFailed =>
      'Αποτυχία φόρτωσης ρυθμίσεων αναπαραγωγής';

  @override
  String get adminHardwareAcceleration => 'Επιτάχυνση υλικού';

  @override
  String get adminVaapiDevice => 'Συσκευή VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Ενεργοποίηση κωδικοποίησης υλικού';

  @override
  String get adminEnableHardwareDecoding =>
      'Ενεργοποίηση αποκωδικοποίησης υλικού για:';

  @override
  String get adminEncodingThreads => 'Κωδικοποίηση νημάτων';

  @override
  String get adminAutomatic => '0 = αυτόματο';

  @override
  String get adminTranscodingTempPath =>
      'Διαδρομή θερμοκρασίας διακωδικοποίησης';

  @override
  String get adminEnableFallbackFont =>
      'Ενεργοποίηση εναλλακτικής γραμματοσειράς';

  @override
  String get adminFallbackFontPath => 'Εναλλακτική διαδρομή γραμματοσειράς';

  @override
  String get adminAllowSegmentDeletion => 'Να επιτρέπεται η διαγραφή τμήματος';

  @override
  String get adminSegmentKeepSeconds => 'Διατήρηση τμήματος (δευτερόλεπτα)';

  @override
  String get adminThrottleBuffering => 'Ρυθμιστικό γκάζι';

  @override
  String get adminTrickplayLoadFailed =>
      'Αποτυχία φόρτωσης ρυθμίσεων Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Ενεργοποίηση επιτάχυνσης υλικού';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Ενεργοποίηση εξαγωγής μόνο πλαισίου κλειδιού';

  @override
  String get adminKeyFrameSubtitle => 'Ταχύτερη αλλά χαμηλότερη ακρίβεια';

  @override
  String get adminScanBehavior => 'Συμπεριφορά σάρωσης';

  @override
  String get adminProcessPriority => 'Προτεραιότητα διαδικασίας';

  @override
  String get adminImageSettings => 'Ρυθμίσεις εικόνας';

  @override
  String get adminIntervalMs => 'Διάστημα (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Πόσο συχνά γίνεται λήψη καρέ';

  @override
  String get adminWidthResolutions => 'Αναλύσεις πλάτους';

  @override
  String get adminTileWidth => 'Πλάτος πλακιδίων';

  @override
  String get adminTileHeight => 'Ύψος πλακιδίων';

  @override
  String get adminQualitySubtitle =>
      'Χαμηλότερες τιμές = καλύτερη ποιότητα, μεγαλύτερα αρχεία';

  @override
  String get adminProcessThreads => 'Νήματα επεξεργασίας';

  @override
  String get adminResumeLoadFailed =>
      'Η φόρτωση των ρυθμίσεων συνέχισης απέτυχε';

  @override
  String get adminResumeDescription =>
      'Διαμορφώστε πότε το περιεχόμενο θα πρέπει να επισημαίνεται ως μερική αναπαραγωγή ή πλήρη αναπαραγωγή.';

  @override
  String get adminMinResumePercentage => 'Ελάχιστο ποσοστό βιογραφικού';

  @override
  String get adminMinResumeSubtitle =>
      'Για να αποθηκευτεί η πρόοδος, το περιεχόμενο πρέπει να αναπαραχθεί πέρα από αυτό το ποσοστό';

  @override
  String get adminMaxResumePercentage => 'Μέγιστο ποσοστό βιογραφικού';

  @override
  String get adminMaxResumeSubtitle =>
      'Μετά από αυτό το ποσοστό, το περιεχόμενο θεωρείται ότι έχει παιχτεί πλήρως';

  @override
  String get adminMinResumeDuration =>
      'Ελάχιστη διάρκεια βιογραφικού (δευτερόλεπτα)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Αντικείμενα μικρότερα από αυτό δεν μπορούν να συνεχιστούν';

  @override
  String get adminMinAudiobookResume =>
      'Ελάχιστο ποσοστό βιογραφικού ήχου βιβλίου';

  @override
  String get adminMaxAudiobookResume =>
      'Μέγιστο ποσοστό βιογραφικού ήχου βιβλίου';

  @override
  String get adminNetworkingLoadFailed => 'Αποτυχία φόρτωσης ρυθμίσεων δικτύου';

  @override
  String get adminNetworkingWarning =>
      'Οι αλλαγές στις ρυθμίσεις δικτύου ενδέχεται να απαιτούν επανεκκίνηση διακομιστή.';

  @override
  String get adminEnableRemoteAccess => 'Ενεργοποίηση απομακρυσμένης πρόσβασης';

  @override
  String get ports => 'λιμάνια';

  @override
  String get adminHttpPort => 'Θύρα HTTP';

  @override
  String get adminHttpsPort => 'Θύρα HTTPS';

  @override
  String get adminPublicHttpsPort => 'Δημόσια θύρα HTTPS';

  @override
  String get adminBaseUrl => 'Βασική διεύθυνση URL';

  @override
  String get adminBaseUrlHint => 'π.χ. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Ενεργοποίηση HTTPS';

  @override
  String get adminLocalNetwork => 'Τοπικό δίκτυο';

  @override
  String get adminLocalNetworkAddresses => 'Διευθύνσεις τοπικού δικτύου';

  @override
  String get adminKnownProxies => 'Γνωστοί πληρεξούσιοι';

  @override
  String get adminRemoteIpFilter => 'Φίλτρο απομακρυσμένου IP';

  @override
  String get adminRemoteIpFilterEntries => 'Απομακρυσμένο φίλτρο IP';

  @override
  String get adminCertificatePath => 'Διαδρομή πιστοποιητικού';

  @override
  String get whitelist => 'Λευκή λίστα';

  @override
  String get blacklist => 'Προγράφω';

  @override
  String get notSet => 'Δεν έχει οριστεί';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Αποτυχία φόρτωσης μεταδεδομένων: $error';
  }

  @override
  String get adminRefreshMetadata => 'Ανανέωση μεταδεδομένων';

  @override
  String get recursive => 'Αναδρομικό';

  @override
  String get adminReplaceAllMetadata => 'Αντικαταστήστε όλα τα μεταδεδομένα';

  @override
  String get adminMetadataRefreshRequested => 'Ζητήθηκε ανανέωση μεταδεδομένων';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Αποτυχία ανανέωσης μεταδεδομένων: $error';
  }

  @override
  String get adminNoRemoteMatches =>
      'Δεν βρέθηκαν απομακρυσμένες αντιστοιχίσεις';

  @override
  String get adminRemoteResults => 'Απομακρυσμένα αποτελέσματα';

  @override
  String get adminRemoteMetadataApplied =>
      'Εφαρμόστηκαν απομακρυσμένα μεταδεδομένα';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Η απομακρυσμένη αναζήτηση απέτυχε: $error';
  }

  @override
  String get adminUpdateContentType => 'Ενημέρωση τύπου περιεχομένου';

  @override
  String get adminContentType => 'Τύπος περιεχομένου';

  @override
  String get adminContentTypeUpdated => 'Ο τύπος περιεχομένου ενημερώθηκε';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Αποτυχία ενημέρωσης τύπου περιεχομένου: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Η φόρτωση του προγράμματος επεξεργασίας μεταδεδομένων απέτυχε';

  @override
  String get adminNoPeopleEntries => 'Δεν υπάρχουν καταχωρήσεις ατόμων';

  @override
  String get adminNoExternalIds =>
      'Δεν υπάρχουν διαθέσιμα εξωτερικά αναγνωριστικά';

  @override
  String adminImageUpdated(String imageType) {
    return 'Η εικόνα $imageType ενημερώθηκε';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Η λήψη της εικόνας απέτυχε: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Μη υποστηριζόμενη μορφή εικόνας';

  @override
  String get adminImageReadFailed =>
      'Αποτυχία ανάγνωσης της επιλεγμένης εικόνας';

  @override
  String adminImageUploaded(String imageType) {
    return 'Η εικόνα $imageType ανέβηκε';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Αποτυχία μεταφόρτωσης εικόνας: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Διαγραφή εικόνας $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Η εικόνα $imageType διαγράφηκε';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής εικόνας: $error';
  }

  @override
  String get adminAllProviders => 'Όλοι οι πάροχοι';

  @override
  String get adminNoRemoteImages => 'Δεν βρέθηκαν απομακρυσμένες εικόνες';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Η ανακάλυψη δέκτη απέτυχε: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Δέκτης M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Αρχείο ή URL';

  @override
  String get adminTunerIpAddress => 'Διεύθυνση IP του δέκτη';

  @override
  String get adminTunerFriendlyName => 'Εμφανιζόμενο όνομα';

  @override
  String get adminTunerUserAgent => 'Πράκτορας χρήστη';

  @override
  String get adminTunerCount => 'Όριο ταυτόχρονων συνδέσεων';

  @override
  String get adminTunerCountHelp =>
      'Ο μέγιστος αριθμός ροών που επιτρέπει ταυτόχρονα ο δέκτης. Ορίστε 0 για απεριόριστες.';

  @override
  String get adminTunerFallbackBitrate => 'Εφεδρικός μέγιστος ρυθμός bit ροής';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Εισαγωγή μόνο των αγαπημένων καναλιών';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Να επιτρέπεται η διακωδικοποίηση με υλικό';

  @override
  String get adminTunerAllowFmp4 =>
      'Να επιτρέπεται το κοντέινερ διακωδικοποίησης fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Να επιτρέπεται η κοινή χρήση ροής';

  @override
  String get adminTunerEnableStreamLooping => 'Ενεργοποίηση επανάληψης ροής';

  @override
  String get adminTunerIgnoreDts => 'Παράβλεψη DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Ανάγνωση της εισόδου στον εγγενή ρυθμό καρέ';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Αρχείο ή URL';

  @override
  String get adminXmltvMoviePrefix => 'Πρόθεμα ταινιών';

  @override
  String get adminXmltvMovieCategories => 'Κατηγορίες ταινιών';

  @override
  String get adminXmltvCategoriesHelp =>
      'Διαχωρίστε τις κατηγορίες με κάθετη γραμμή.';

  @override
  String get adminXmltvKidsCategories => 'Κατηγορίες παιδικών';

  @override
  String get adminXmltvNewsCategories => 'Κατηγορίες ειδήσεων';

  @override
  String get adminXmltvSportsCategories => 'Κατηγορίες αθλητικών';

  @override
  String get adminSdUsername => 'Όνομα χρήστη';

  @override
  String get adminSdPassword => 'Κωδικός πρόσβασης';

  @override
  String get adminSdCountry => 'Χώρα';

  @override
  String get adminSdCountrySelect => 'Επιλέξτε χώρα';

  @override
  String get adminSdPostalCode => 'Ταχυδρομικός κώδικας';

  @override
  String get adminEnableAllTuners => 'Ενεργοποίηση όλων των δεκτών';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Αποτυχία κατάργησης του δέκτη: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Αποτυχία κατάργησης παρόχου: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Διαδρομή εγγραφής σειράς';

  @override
  String get adminMovieRecordingPath => 'Διαδρομή εγγραφής ταινιών';

  @override
  String get adminGuideDaysAuto => 'Αυτόματο';

  @override
  String get adminRecordingPostProcessor =>
      'Διαδρομή εφαρμογής μετεπεξεργασίας';

  @override
  String get adminRecordingPostProcessorArgs => 'Ορίσματα μετεπεξεργαστή';

  @override
  String get adminSaveRecordingNfo =>
      'Αποθήκευση μεταδεδομένων NFO της εγγραφής';

  @override
  String get adminSaveRecordingImages => 'Αποθήκευση εικόνων της εγγραφής';

  @override
  String get adminLiveTvSectionPaths => 'Διαδρομές εγγραφών';

  @override
  String get adminLiveTvSectionPostProcessing => 'Μετεπεξεργασία';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης ρυθμίσεων: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Η φόρτωση της διαχείρισης ζωντανής τηλεόρασης απέτυχε';

  @override
  String get adminTunerDevices => 'Συσκευές δέκτη';

  @override
  String get adminNoTunerHosts =>
      'Δεν έχουν διαμορφωθεί κεντρικοί υπολογιστές δέκτη';

  @override
  String get adminGuideProviders => 'Πάροχοι οδηγών';

  @override
  String get adminGuideRefreshStarted =>
      'Η ανανέωση των δεδομένων οδηγού ξεκίνησε';

  @override
  String get adminGuideRefreshUnavailable =>
      'Η εργασία ανανέωσης του οδηγού δεν είναι διαθέσιμη σε αυτόν τον διακομιστή.';

  @override
  String get adminNoListingProviders =>
      'Δεν έχουν διαμορφωθεί πάροχοι καταχώρισης';

  @override
  String get adminSettingsSaved => 'Οι ρυθμίσεις αποθηκεύτηκαν';

  @override
  String get adminBackupsNotAvailable =>
      'Τα αντίγραφα ασφαλείας δεν είναι διαθέσιμα σε αυτήν την έκδοση διακομιστή.';

  @override
  String get adminRestoreWarning1 =>
      'Η επαναφορά θα αντικαταστήσει ΟΛΑ τα τρέχοντα δεδομένα διακομιστή με τα εφεδρικά δεδομένα.';

  @override
  String get adminRestoreWarning2 =>
      'Οι τρέχουσες ρυθμίσεις διακομιστή, οι χρήστες και τα δεδομένα της βιβλιοθήκης θα αντικατασταθούν.';

  @override
  String get adminRestoreWarning3 =>
      'Ο διακομιστής θα επανεκκινήσει μετά την επαναφορά.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Επαναφορά αντιγράφου ασφαλείας $name τώρα;';
  }

  @override
  String get adminBackupsTitle => 'Αντίγραφα ασφαλείας';

  @override
  String get adminUnknownDate => 'Άγνωστη ημερομηνία';

  @override
  String get adminUnnamedBackup => 'Ανώνυμη δημιουργία αντιγράφων ασφαλείας';

  @override
  String get adminApply => 'Εφαρμογή';

  @override
  String get adminLogsTitle => 'Αρχεία καταγραφής διακομιστή';

  @override
  String get adminLogsNewestFirst => 'Πρώτα τα νεότερα';

  @override
  String get adminLogsOldestFirst => 'Πρώτος παλαιότερος';

  @override
  String get adminLogsJustNow => 'Μόλις τώρα';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m πριν';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h πριν';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d πριν';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Αποτυχία φόρτωσης $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count ταιριάζει';
  }

  @override
  String get adminLogViewerNoMatches => 'Δεν υπάρχουν αντίστοιχες γραμμές';

  @override
  String get adminMetadataEditorTitle => 'Επεξεργαστής Μεταδεδομένων';

  @override
  String get adminMetadataIdentify => 'Αναγνώριση';

  @override
  String get adminMetadataType => 'Τύπος';

  @override
  String get adminMetadataDetails => 'Καθέκαστα';

  @override
  String get adminMetadataExternalIds => 'Εξωτερικές ταυτότητες';

  @override
  String get adminMetadataImages => 'εικόνες';

  @override
  String get adminMetadataFieldTitle => 'Τίτλος';

  @override
  String get adminMetadataFieldSortTitle => 'Ταξινόμηση τίτλου';

  @override
  String get adminMetadataFieldOriginalTitle => 'Πρωτότυπος τίτλος';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Ημερομηνία πρεμιέρας (ΕΕΕΕ-ΜΜ-ΗΗ)';

  @override
  String get adminMetadataFieldEndDate => 'Ημερομηνία λήξης (ΕΕΕΕ-ΜΜ-ΗΗ)';

  @override
  String get adminMetadataFieldProductionYear => 'Έτος παραγωγής';

  @override
  String get adminMetadataFieldOfficialRating => 'Επίσημη βαθμολογία';

  @override
  String get adminMetadataFieldCommunityRating => 'Βαθμολογία κοινότητας';

  @override
  String get adminMetadataFieldCriticRating => 'Αξιολόγηση της κριτικής';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Περιγραφή';

  @override
  String get adminMetadataFieldOverview => 'Επισκόπηση';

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
  String get adminMetadataDisplayOrderTv => 'τηλεόραση';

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
  String get adminMetadataPersonKindAuthor => 'Συγγραφέας';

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
  String get adminMetadataLockFieldName => 'Ονομα';

  @override
  String get adminMetadataLockFieldOverview => 'Επισκόπηση';

  @override
  String get adminMetadataLockFieldGenres => 'Είδη';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Ανθρωποι';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Χρόνος εκτέλεσης';

  @override
  String get adminMetadataLockFieldStudios => 'Στούντιο';

  @override
  String get adminMetadataLockFieldTags => 'Ετικέτες';

  @override
  String get adminMetadataGenres => 'Είδη';

  @override
  String get adminMetadataTags => 'Ετικέτες';

  @override
  String get adminMetadataStudios => 'Στούντιο';

  @override
  String get adminMetadataPeople => 'Ανθρωποι';

  @override
  String get adminMetadataAddGenre => 'Προσθήκη είδους';

  @override
  String get adminMetadataAddTag => 'Προσθήκη ετικέτας';

  @override
  String get adminMetadataAddStudio => 'Προσθήκη στούντιο';

  @override
  String get adminMetadataAddPerson => 'Προσθήκη ατόμου';

  @override
  String get adminMetadataEditPerson => 'Επεξεργασία προσώπου';

  @override
  String get adminMetadataRole => 'Ρόλος';

  @override
  String get adminMetadataImagePrimary => 'Πρωταρχικός';

  @override
  String get adminMetadataImageBackdrop => 'σκηνικό';

  @override
  String get adminMetadataImageLogo => 'Λογότυπο';

  @override
  String get adminMetadataImageBanner => 'Σημαία';

  @override
  String get adminMetadataImageThumb => 'Αντίχειρας';

  @override
  String get adminMetadataProvider => 'Προμηθευτής';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Η εικόνα $imageType ενημερώθηκε';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Η εικόνα $imageType ανέβηκε';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Η εικόνα $imageType διαγράφηκε';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Η λήψη της εικόνας απέτυχε: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Αποτυχία ανάγνωσης της επιλεγμένης εικόνας';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Αποτυχία μεταφόρτωσης εικόνας: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Διαγραφή εικόνας $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Αυτό αφαιρεί την τρέχουσα εικόνα από το στοιχείο.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής εικόνας: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Επιλέξτε την εικόνα $imageType';
  }

  @override
  String get adminMetadataUpload => 'Μεταφόρτωση';

  @override
  String get adminMetadataUpdate => 'Εκσυγχρονίζω';

  @override
  String get adminMetadataRemoteImage => 'Απομακρυσμένη εικόνα';

  @override
  String get adminPluginsInstalled => 'Εγκατεστημένο';

  @override
  String get adminPluginsCatalog => 'Κατάλογος';

  @override
  String get adminPluginsActive => 'Ενεργός';

  @override
  String get adminPluginsRestart => 'Επανεκκίνηση';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Δεν υπάρχουν πρόσθετα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminPluginsNoneInstalled => 'Δεν έχουν εγκατασταθεί πρόσθετα';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Διαθέσιμη ενημέρωση: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Διαθέσιμη ενημέρωση';

  @override
  String get adminPluginsPendingRemoval =>
      'Εκκρεμεί αφαίρεση μετά την επανεκκίνηση';

  @override
  String get adminPluginsChangesPending =>
      'Αλλαγές σε εκκρεμότητα επανεκκίνησης';

  @override
  String get adminPluginsEnable => 'Καθιστώ ικανό';

  @override
  String get adminPluginsDisable => 'Καθιστώ ανίκανο';

  @override
  String get adminPluginsInstallUpdate => 'Εγκαταστήστε την ενημέρωση';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Εγκατάσταση ενημέρωσης (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Δεν υπάρχουν πακέτα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminPluginsCatalogEmpty => 'Δεν υπάρχουν διαθέσιμα πακέτα';

  @override
  String adminPluginsInstalling(String name) {
    return 'Το \"$name\" εγκαθίσταται...';
  }

  @override
  String get adminPluginDetailExperimental => 'Πειραματική Ένταξη';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Η ενσωμάτωση ρυθμίσεων προσθηκών είναι ακόμα πειραματική. Ορισμένα πεδία ή διατάξεις ενδέχεται να μην αποδίδονται ακόμα σωστά.';

  @override
  String get adminPluginDetailToggle404 =>
      'Αποτυχία εναλλαγής προσθήκης. Ο διακομιστής δεν μπόρεσε να βρει αυτήν την έκδοση προσθήκης. Δοκιμάστε να ανανεώσετε προσθήκες και μετά δοκιμάστε ξανά.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Αποτυχία εναλλαγής προσθήκης. Ελέγξτε τα αρχεία καταγραφής διακομιστή για λεπτομέρειες.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Ρυθμίσεις';
  }

  @override
  String get adminPluginDetailDetails => 'Καθέκαστα';

  @override
  String get adminPluginDetailDeveloper => 'Προγραμματιστής';

  @override
  String get adminPluginDetailRepository => 'Αποθήκη';

  @override
  String get adminPluginDetailBundled => 'Πακέτο';

  @override
  String get adminPluginDetailEnablePlugin => 'Ενεργοποίηση προσθήκης';

  @override
  String get adminPluginDetailRestartRequired =>
      'Απαιτείται επανεκκίνηση διακομιστή για να τεθούν σε ισχύ οι αλλαγές.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Αυτό το πρόσθετο θα αφαιρεθεί μετά την επανεκκίνηση του διακομιστή.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Αυτή η προσθήκη έχει δυσλειτουργήσει και ενδέχεται να μην λειτουργεί σωστά.';

  @override
  String get adminPluginDetailNotSupported =>
      'Αυτή η προσθήκη δεν υποστηρίζεται από την τρέχουσα έκδοση διακομιστή.';

  @override
  String get adminPluginDetailSuperseded =>
      'Αυτή η προσθήκη έχει αντικατασταθεί από μια νεότερη έκδοση.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Απέτυχε η φόρτωση των αποθετηρίων: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Κατάργηση αποθετηρίου';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να καταργήσετε το \"$name\";';
  }

  @override
  String get adminReposRemove => 'Αφαίρεση';

  @override
  String adminReposSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης αποθετηρίων: $error';
  }

  @override
  String get adminReposEmpty => 'Δεν έχουν διαμορφωθεί αποθετήρια';

  @override
  String get adminReposEmptySubtitle =>
      'Προσθέστε ένα αποθετήριο για να περιηγηθείτε στις διαθέσιμες προσθήκες';

  @override
  String get adminReposUnnamed => '(ανώνυμος)';

  @override
  String get adminReposEditTitle => 'Επεξεργασία αποθετηρίου';

  @override
  String get adminReposAddTitle => 'Προσθήκη αποθετηρίου';

  @override
  String get adminReposUrl => 'URL αποθετηρίου';

  @override
  String get adminReposNameHint => 'π.χ. Jellyfin Σταθερό';

  @override
  String get adminPluginSettingsInvalidUrl => 'Μη έγκυρη διεύθυνση URL';

  @override
  String get adminGeneralSettingsTitle => 'Γενικές Ρυθμίσεις';

  @override
  String get adminGeneralMetadataLanguage => 'Προτιμώμενη γλώσσα μεταδεδομένων';

  @override
  String get adminGeneralMetadataLanguageHint => 'π.χ. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Προτιμώμενη χώρα μεταδεδομένων';

  @override
  String get adminGeneralMetadataCountryHint => 'π.χ. ΗΠΑ, ΓΕ, Γαλλία';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Συγχρονισμός σάρωσης βιβλιοθήκης';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Όριο κωδικοποίησης παράλληλης εικόνας';

  @override
  String get adminUnknownError => 'Άγνωστο σφάλμα';

  @override
  String get adminBrowse => 'Ξεφυλλίζω';

  @override
  String get adminCloseBrowser => 'Κλείστε το πρόγραμμα περιήγησης';

  @override
  String get adminNetworkingTitle => 'Δικτύωση';

  @override
  String get adminNetworkingRestartWarning =>
      'Οι αλλαγές στις ρυθμίσεις δικτύου ενδέχεται να απαιτούν επανεκκίνηση διακομιστή.';

  @override
  String get adminNetworkingEnableHttps => 'Ενεργοποίηση HTTPS';

  @override
  String get adminNetworkingAddressHint => 'π.χ. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Γνωστοί πληρεξούσιοι';

  @override
  String get adminNetworkingProxyHint => 'π.χ. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Λευκή λίστα';

  @override
  String get adminNetworkingBlacklist => 'Προγράφω';

  @override
  String get adminNetworkingAddEntry => 'Προσθήκη καταχώρισης';

  @override
  String get adminBrandingTitle => 'Επωνυμία';

  @override
  String get adminBrandingLoginDisclaimer => 'Αποποίηση ευθυνών σύνδεσης';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML εμφανίζεται κάτω από τη φόρμα σύνδεσης';

  @override
  String get adminBrandingCustomCss => 'Προσαρμοσμένο CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Εφαρμόστηκε προσαρμοσμένο CSS στη διεπαφή ιστού';

  @override
  String get adminBrandingEnableSplash => 'Ενεργοποίηση εκκίνησης οθόνης';

  @override
  String get adminBrandingSplashUpload => 'Μεταφόρτωση εικόνας';

  @override
  String get adminBrandingSplashUploaded => 'Η οθόνη έναρξης ενημερώθηκε';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Η μεταφόρτωση της οθόνης έναρξης απέτυχε';

  @override
  String get adminBrandingSplashDeleted => 'Η οθόνη έναρξης καταργήθηκε';

  @override
  String get adminBrandingNoSplash => 'Καμία προσαρμοσμένη οθόνη έναρξης';

  @override
  String get adminPlaybackHwAccel => 'Επιτάχυνση υλικού';

  @override
  String get adminPlaybackHwAccelLabel => 'Επιτάχυνση υλικού';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Ενεργοποίηση κωδικοποίησης υλικού';

  @override
  String get adminPlaybackQsvDevice => 'Συσκευή QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Ενεργοποίηση του βελτιωμένου αποκωδικοποιητή NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Προτίμηση του εγγενούς αποκωδικοποιητή υλικού του συστήματος';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Αποκωδικοποίηση HEVC 10-bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Αποκωδικοποίηση VP9 10-bit';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Αποκωδικοποίηση HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Αποκωδικοποίηση HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Κωδικοποίηση με υλικό';

  @override
  String get adminPlaybackAllowHevcEncoding =>
      'Να επιτρέπεται η κωδικοποίηση HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding =>
      'Να επιτρέπεται η κωδικοποίηση AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Ενεργοποίηση του κωδικοποιητή Intel H.264 χαμηλής κατανάλωσης';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Ενεργοποίηση του κωδικοποιητή Intel HEVC χαμηλής κατανάλωσης';

  @override
  String get adminPlaybackToneMapping => 'Χαρτογράφηση τόνων';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Ενεργοποίηση χαρτογράφησης τόνων';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Ενεργοποίηση χαρτογράφησης τόνων VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Ενεργοποίηση χαρτογράφησης τόνων VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Αλγόριθμος χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingMode => 'Λειτουργία χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingRange => 'Εύρος χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingDesat => 'Αποκορεσμός χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingPeak => 'Κορυφή χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingParam => 'Παράμετρος χαρτογράφησης τόνων';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Φωτεινότητα χαρτογράφησης τόνων VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Αντίθεση χαρτογράφησης τόνων VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Προρύθμιση κωδικοποιητή';

  @override
  String get adminPlaybackH264Crf => 'CRF κωδικοποίησης H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF κωδικοποίησης H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Μέθοδος αποδιαπλοκής';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Διπλασιασμός του ρυθμού καρέ κατά την αποδιαπλοκή';

  @override
  String get adminPlaybackAudioSection => 'Ήχος';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Ενεργοποίηση κωδικοποίησης ήχου VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Ενίσχυση μείξης ήχου';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Αλγόριθμος στερεοφωνικής μείξης';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Μέγιστο μέγεθος ουράς πολυπλεξίας';

  @override
  String get adminPlaybackAutoOption => 'Αυτόματο';

  @override
  String get adminPlaybackEncoding => 'Κωδικοποίηση';

  @override
  String get adminPlaybackEncodingThreads => 'Κωδικοποίηση νημάτων';

  @override
  String get adminPlaybackFallbackFont =>
      'Ενεργοποίηση εναλλακτικής γραμματοσειράς';

  @override
  String get adminPlaybackFallbackFontPath =>
      'Εναλλακτική διαδρομή γραμματοσειράς';

  @override
  String get adminPlaybackStreaming => 'Ροή';

  @override
  String get adminResumeVideo => 'Βίντεο';

  @override
  String get adminResumeAudiobooks => 'Ηχητικά βιβλία';

  @override
  String get adminStreamingBitrateLimit =>
      'Όριο ρυθμού bit απομακρυσμένου πελάτη (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Αφήστε κενό ή 0 για απεριόριστο';

  @override
  String get adminTrickplayHwAccel => 'Ενεργοποίηση επιτάχυνσης υλικού';

  @override
  String get adminTrickplayHwEncoding => 'Ενεργοποίηση κωδικοποίησης υλικού';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Ενεργοποίηση εξαγωγής μόνο πλαισίου κλειδιού';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Ταχύτερη αλλά χαμηλότερη ακρίβεια';

  @override
  String get adminTrickplayNonBlocking => 'Μη Αποκλεισμός';

  @override
  String get adminTrickplayBlocking => 'Μπλοκάρισμα';

  @override
  String get adminTrickplayPriorityHigh => 'Ψηλά';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Πάνω από το κανονικό';

  @override
  String get adminTrickplayPriorityNormal => 'Κανονικός';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Κάτω από το κανονικό';

  @override
  String get adminTrickplayPriorityIdle => 'Αεργος';

  @override
  String get adminTrickplayImageSettings => 'Ρυθμίσεις εικόνας';

  @override
  String get adminTrickplayInterval => 'Διάστημα (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Πόσο συχνά γίνεται λήψη καρέ';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Πλάτη pixel διαχωρισμένα με κόμματα (π.χ. 320)';

  @override
  String get adminTrickplayQuality => 'Ποιότητα';

  @override
  String get adminTrickplayQScale => 'Κλίμακα ποιότητας';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Χαμηλότερες τιμές = καλύτερη ποιότητα, μεγαλύτερα αρχεία';

  @override
  String get adminTrickplayJpegQuality => 'Ποιότητα JPEG';

  @override
  String get adminTrickplayProcessing => 'Επεξεργασία';

  @override
  String get adminTasksEmpty => 'Δεν βρέθηκαν προγραμματισμένες εργασίες';

  @override
  String get adminTasksNoFilterMatch =>
      'Καμία εργασία δεν ταιριάζει με το τρέχον φίλτρο';

  @override
  String get adminTaskCancelling => 'Ακύρωση...';

  @override
  String get adminTaskRunning => 'Τρέξιμο...';

  @override
  String get adminTaskNeverRun => 'Μην τρέχετε ποτέ';

  @override
  String get adminTaskStop => 'Διακοπή';

  @override
  String get adminRunningTasks => 'Εργασίες σε εξέλιξη';

  @override
  String get adminTaskRun => 'Τρέξιμο';

  @override
  String get adminTaskDetailLastExecution => 'Τελευταία Εκτέλεση';

  @override
  String get adminTaskDetailStarted => 'Ξεκίνησε';

  @override
  String get adminTaskDetailEnded => 'Τελείωσε';

  @override
  String get adminTaskDetailDuration => 'Διάρκεια';

  @override
  String get adminTaskDetailErrorLabel => 'Σφάλμα:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Καθημερινά στο $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Κάθε $day στο $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Κατά την εκκίνηση της εφαρμογής';

  @override
  String get adminTaskTriggerTypeDaily => 'Καθημερινά';

  @override
  String get adminTaskTriggerTypeWeekly => 'Εβδομαδιαίος';

  @override
  String get adminTaskTriggerTypeInterval => 'Σε ένα διάστημα';

  @override
  String get adminTaskTriggerIntervalLabel => 'Διάστημα';

  @override
  String get adminTaskTriggerEveryHour => 'Κάθε ώρα';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ώρες',
      one: '1 ώρα',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Φορά';

  @override
  String get adminActivityJustNow => 'Μόλις τώρα';

  @override
  String get adminActivityLastHour => 'Τελευταία ώρα';

  @override
  String get adminActivityToday => 'Σήμερα';

  @override
  String get adminActivityYesterday => 'Εχθές';

  @override
  String get adminActivityOlder => 'Πιο παλιά';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d πριν';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h πριν';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m πριν';
  }

  @override
  String get adminActivityNow => 'τώρα';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesλ';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursω';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysη';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Διαμορφώστε τη δημιουργία εικόνων trickplay για μικρογραφίες προεπισκόπησης αναζήτησης.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Δημόσια θύρα HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Βασική διεύθυνση URL';

  @override
  String get adminNetworkingBaseUrlHint => 'π.χ. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Δημόσια θύρα HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Απαίτηση HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ανακατεύθυνση όλων των απομακρυσμένων αιτημάτων σε HTTPS. Δεν έχει καμία επίδραση αν ο διακομιστής δεν διαθέτει έγκυρο πιστοποιητικό.';

  @override
  String get adminNetworkingCertPassword => 'Κωδικός πρόσβασης πιστοποιητικού';

  @override
  String get adminNetworkingEnableIpv4 => 'Ενεργοποίηση IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Ενεργοποίηση IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Δίκτυα LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Απομακρυσμένο φίλτρο IP';

  @override
  String get adminPlaybackVaapiDevice => 'Συσκευή VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = αυτόματο';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Διαδρομή θερμοκρασίας διακωδικοποίησης';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Να επιτρέπεται η διαγραφή τμήματος';

  @override
  String get adminPlaybackSegmentKeep => 'Διατήρηση τμήματος (δευτερόλεπτα)';

  @override
  String get adminPlaybackThrottleBuffering => 'Ρυθμιστικό γκάζι';

  @override
  String get adminPlaybackThrottleDelay =>
      'Καθυστέρηση περιορισμού (δευτερόλεπτα)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Να επιτρέπεται η εξαγωγή υπότιτλων κατά την αναπαραγωγή';

  @override
  String get adminResumeMinPct => 'Ελάχιστο ποσοστό βιογραφικού';

  @override
  String get adminResumeMinPctSubtitle =>
      'Για να αποθηκευτεί η πρόοδος, το περιεχόμενο πρέπει να αναπαραχθεί πέρα από αυτό το ποσοστό';

  @override
  String get adminResumeMaxPct => 'Μέγιστο ποσοστό βιογραφικού';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Μετά από αυτό το ποσοστό, το περιεχόμενο θεωρείται ότι έχει παιχτεί πλήρως';

  @override
  String get adminResumeMinDuration =>
      'Ελάχιστη διάρκεια βιογραφικού (δευτερόλεπτα)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Αντικείμενα μικρότερα από αυτό δεν μπορούν να συνεχιστούν';

  @override
  String get adminTrickplayScanBehavior => 'Συμπεριφορά σάρωσης';

  @override
  String get adminTrickplayProcessPriority => 'Προτεραιότητα διαδικασίας';

  @override
  String get adminTrickplayTileWidth => 'Πλάτος πλακιδίων';

  @override
  String get adminTrickplayTileHeight => 'Ύψος πλακιδίων';

  @override
  String get adminTrickplayProcessThreads => 'Νήματα επεξεργασίας';

  @override
  String get adminTrickplayWidthResolutions => 'Αναλύσεις πλάτους';

  @override
  String get adminMetadataDefault => 'Αθέτηση';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Ο τύπος περιεχομένου ενημερώθηκε';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Αποτυχία ενημέρωσης τύπου περιεχομένου: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Κατώφλι αργής απόκρισης (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Ενεργοποίηση προειδοποιήσεων αργής απόκρισης';

  @override
  String get adminGeneralQuickConnect => 'Ενεργοποίηση του Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Διακομιστής';

  @override
  String get adminGeneralSectionMetadata => 'Μεταδεδομένα';

  @override
  String get adminGeneralSectionPaths => 'Διαδρομές';

  @override
  String get adminGeneralSectionPerformance => 'Επιδόσεις';

  @override
  String get adminGeneralCachePath => 'Διαδρομή προσωρινής μνήμης';

  @override
  String get adminGeneralMetadataPath => 'Διαδρομή μεταδεδομένων';

  @override
  String get adminGeneralServerName => 'Όνομα διακομιστή';

  @override
  String get adminGeneralDisplayLanguage => 'Προτιμώμενη γλώσσα εμφάνισης';

  @override
  String get adminSettingsLoadFailed => 'Αποτυχία φόρτωσης ρυθμίσεων';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Αποτυχία ενημέρωσης αντιστοιχίσεων: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Χρονικό όριο: $duration';
  }

  @override
  String get folders => 'Φάκελοι';

  @override
  String get libraries => 'Βιβλιοθήκες';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'Το SyncPlay απενεργοποιήθηκε';

  @override
  String get syncPlayDisabledMessage =>
      'Ενεργοποιήστε το SyncPlay στις Ρυθμίσεις για να χρησιμοποιήσετε τη συγχρονισμένη αναπαραγωγή.';

  @override
  String get syncPlayServerUnsupportedTitle =>
      'Ο διακομιστής δεν υποστηρίζεται';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Το SyncPlay απαιτεί διακομιστή Jellyfin. Ο τρέχων διακομιστής δεν το υποστηρίζει.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Ομάδα';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay ομάδα';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# συμμετέχοντες',
      one: '# συμμετέχων',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Αγνοήστε την αναμονή';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Μην κρατάτε ψηλά την ομάδα ενώ αυτή η συσκευή βρίσκεται σε προσωρινή μνήμη';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Συνεχίστε τοπικά χωρίς να περιμένετε αργά μέλη';

  @override
  String get syncPlayRepeat => 'Επαναλαμβάνω';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Ενας';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Ανακατεμένα';

  @override
  String get syncPlayShuffleModeSorted => 'Ταξινομημένο';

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
      'Συγχρονισμός της τρέχουσας ουράς αναπαραγωγής';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Αντικαταστήστε την ουρά ομάδας με αυτό που παίζει τοπικά';

  @override
  String get syncPlayLeaveGroup => 'Αποχώρηση από την ομάδα';

  @override
  String get syncPlayGroupQueue => 'Ομαδική ουρά';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Αντικείμενο $index';
  }

  @override
  String get syncPlayPlayNow => 'Αναπαραγωγή τώρα';

  @override
  String get syncPlayCreateNewGroup => 'Δημιουργήστε μια νέα ομάδα';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Όνομα ομάδας';

  @override
  String get syncPlayDefaultGroupName => 'Η ομάδα μου SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Δημιουργία ομάδας';

  @override
  String get syncPlayAvailableGroups => 'Διαθέσιμες ομάδες';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Δεν υπάρχουν διαθέσιμες ομάδες';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Εγγραφείτε στην ομάδα SyncPlay;';

  @override
  String get syncPlayJoinGroupWarning =>
      'Η συμμετοχή σε μια ομάδα SyncPlay μπορεί να αντικαταστήσει την τρέχουσα ουρά αναπαραγωγής. Συνεχίζω;';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Ενώνω';

  @override
  String get syncPlayStateIdle => 'Αεργος';

  @override
  String get syncPlayStateWaiting => 'Αναμονή';

  @override
  String get syncPlayStatePaused => 'Σε παύση';

  @override
  String get syncPlayStatePlaying => 'Αναπαράγεται';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'Ο $userName έγινε μέλος της ομάδας SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName αριστερά από την ομάδα SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Δεν επιτρέπεται η πρόσβαση SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Δεν έχετε πρόσβαση σε ένα ή περισσότερα στοιχεία σε αυτήν την ομάδα SyncPlay. Ζητήστε από τον κάτοχο της ομάδας να επαληθεύσει τα δικαιώματα βιβλιοθήκης ή να επιλέξει διαφορετική ουρά.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Συγχρονισμός αναπαραγωγής με $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Η φωνητική αναζήτηση δεν είναι διαθέσιμη.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Η άμεση αναπαραγωγή απέτυχε';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Η απευθείας αναπαραγωγή απέτυχε να ξεκινήσει για αυτήν τη ροή Dolby Vision. Δοκιμάστε ξανά τη χρήση διακωδικοποίησης διακομιστή;';

  @override
  String get retryWithTranscode => 'Δοκιμάστε ξανά με transcode';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Δεν υποστηρίζεται';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Αυτή η συσκευή δεν μπορεί να αποκωδικοποιήσει απευθείας το περιεχόμενο Dolby Vision. Χρησιμοποιήστε εναλλακτικό HDR10 ή ζητήστε διακωδικοποίηση διακομιστή.';

  @override
  String get rememberMyChoice => 'Θυμηθείτε την επιλογή μου';

  @override
  String get playHdr10Fallback => 'Αναπαραγωγή με εναλλακτική επιλογή HDR10';

  @override
  String get requestTranscode => 'Ζητήστε διακωδικοποίηση';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Βρέθηκαν # σειρές',
      one: 'Βρέθηκε # σειρά',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Δείτε όλα';

  @override
  String get noItems => 'Δεν υπάρχουν στοιχεία';

  @override
  String get switchUser => 'Εναλλαγή χρήστη';

  @override
  String get remoteControl => 'Τηλεχειριστήριο';

  @override
  String get mediaBarLoading => 'Φόρτωση γραμμής πολυμέσων...';

  @override
  String get mediaBarError => 'Η φόρτωση της γραμμής πολυμέσων απέτυχε';

  @override
  String get offlineServerUnavailable =>
      'Συνδέθηκε στο διαδίκτυο, αλλά ο τρέχων διακομιστής δεν είναι διαθέσιμος.';

  @override
  String get offlineNoInternet =>
      'Είστε εκτός σύνδεσης. Διατίθεται μόνο περιεχόμενο λήψης.';

  @override
  String get offlineFileNotAvailable => 'Το αρχείο δεν είναι διαθέσιμο';

  @override
  String get offlineSwitchServer => 'Εναλλαγή διακομιστή';

  @override
  String get offlineSavedMedia => 'Αποθηκευμένα μέσα';

  @override
  String get offlineBannerTitle => 'Είστε εκτός σύνδεσης';

  @override
  String get offlineBannerSubtitle => 'Εμφανίζονται οι λήψεις σας';

  @override
  String get serverUnreachableBannerTitle =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή σας';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Αναπαραγωγή από τις λήψεις μέχρι να επανέλθει';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Απομακρυσμένη αναπαραγωγή';

  @override
  String castControlFailed(String error) {
    return 'Ο έλεγχος μετάδοσης απέτυχε: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Στοιχεία ελέγχου';
  }

  @override
  String get castDeviceVolume => 'Ένταση συσκευής';

  @override
  String get castVolumeUnavailable => 'Δυσεύρετος';

  @override
  String castStopKind(String kind) {
    return 'Διακοπή $kind';
  }

  @override
  String get audioLabel => 'Ήχος';

  @override
  String get subtitlesLabel => 'Υπότιτλοι';

  @override
  String get pinConfirmTitle => 'Επιβεβαίωση PIN';

  @override
  String get pinSetTitle => 'Ορισμός PIN';

  @override
  String get pinEnterTitle => 'Εισαγάγετε το PIN';

  @override
  String get pinReenterToConfirm =>
      'Εισαγάγετε ξανά το PIN σας για επιβεβαίωση';

  @override
  String pinEnterNDigit(int length) {
    return 'Εισαγάγετε ένα ψηφίο PIN $length';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Εισαγάγετε το $length-ψηφίο PIN σας';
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
  String get pinIncorrect => 'Λανθασμένο PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'Τα PIN δεν ταιριάζουν';

  @override
  String get pinForgot => 'Ξεχάσατε το PIN;';

  @override
  String get pinClear => 'Εκκαθάριση';

  @override
  String get pinBackspace => 'Διαγραφή';

  @override
  String get quickConnectAuthorized => 'Εγκρίθηκε το αίτημα Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Ο κωδικός Quick Connect δεν είναι έγκυρος ή έχει λήξει.';

  @override
  String get quickConnectNotSupported =>
      'Το Quick Connect δεν υποστηρίζεται σε αυτόν τον διακομιστή.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Απέτυχε η εξουσιοδότηση του κωδικού Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Το Quick Connect είναι απενεργοποιημένο σε αυτόν τον διακομιστή.';

  @override
  String get quickConnectForbidden =>
      'Ο λογαριασμός σας δεν μπορεί να εξουσιοδοτήσει αυτό το αίτημα Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Ο κωδικός Quick Connect δεν βρέθηκε. Δοκιμάστε έναν νέο κωδικό.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Το Quick Connect απέτυχε: $message';
  }

  @override
  String get quickConnectEnterCode => 'Εισαγάγετε κωδικό';

  @override
  String get quickConnectAuthorize => 'Εξουσιοδοτώ';

  @override
  String remoteCommandFailed(String error) {
    return 'Η εντολή απέτυχε: $error';
  }

  @override
  String get remoteControlTitle => 'Τηλεχειριστήριο';

  @override
  String get remoteFailedToLoadSessions => 'Αποτυχία φόρτωσης συνεδριών';

  @override
  String get remoteNoSessions => 'Δεν υπάρχουν ελεγχόμενες συνεδρίες';

  @override
  String get remoteStartPlayback => 'Ξεκινήστε την αναπαραγωγή σε άλλη συσκευή';

  @override
  String get unknownUser => 'Αγνωστος';

  @override
  String get unknownItem => 'Αγνωστος';

  @override
  String get remoteNothingPlaying => 'Δεν παίζει τίποτα σε αυτή τη συνεδρία';

  @override
  String get castingStarted => 'Η μετάδοση ξεκίνησε σε επιλεγμένη συσκευή';

  @override
  String castingFailed(String error) {
    return 'Αποτυχία έναρξης μετάδοσης: $error';
  }

  @override
  String get noRemoteDevices =>
      'Δεν υπάρχουν διαθέσιμες συσκευές απομακρυσμένης αναπαραγωγής.';

  @override
  String get noRemoteDevicesIos =>
      'Δεν υπάρχουν διαθέσιμες συσκευές απομακρυσμένης αναπαραγωγής.\n\nΣε iOS, οι στόχοι AirPlay ενδέχεται να μην είναι διαθέσιμοι στον προσομοιωτή.';

  @override
  String get trackActionPlayNext => 'Αναπαραγωγή επόμενου';

  @override
  String get trackActionViewDetails => 'Προβολή λεπτομερειών';

  @override
  String get trackActionAddToQueue => 'Προσθήκη στην ουρά';

  @override
  String get trackActionAddToPlaylist => 'Προσθήκη στη λίστα αναπαραγωγής';

  @override
  String get trackActionCancelDownload => 'Ακύρωση λήψης';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Διαγραφή από τη λίστα αναπαραγωγής';

  @override
  String get trackActionMoveUp => 'Μετακίνηση προς τα επάνω';

  @override
  String get trackActionMoveDown => 'Μετακίνηση προς τα κάτω';

  @override
  String get trackActionRemoveFromFavorites => 'Αφαίρεση από τα Αγαπημένα';

  @override
  String get trackActionAddToFavorites => 'Προσθήκη στα Αγαπημένα';

  @override
  String get trackActionGoToAlbum => 'Μετάβαση στο Άλμπουμ';

  @override
  String get trackActionGoToArtist => 'Μεταβείτε στον Καλλιτέχνη';

  @override
  String trackActionDownloading(String name) {
    return 'Λήψη $name...';
  }

  @override
  String get trackActionDeletedFile => 'Διαγράφηκε το ληφθέν αρχείο';

  @override
  String get trackActionDeleteFileFailed =>
      'Δεν ήταν δυνατή η διαγραφή του ληφθέντος αρχείου';

  @override
  String get shuffleBy => 'Ανακάτεμα από';

  @override
  String get shuffleLibrary => 'Βιβλιοθήκη';

  @override
  String get shuffleGenre => 'Είδος';

  @override
  String get posterDisplayTitle => 'Προβολή';

  @override
  String get posterImageType => 'Τύπος εικόνας';

  @override
  String get imageTypePoster => 'Αφίσα';

  @override
  String get imageTypeThumbnail => 'Μικρογραφία';

  @override
  String get imageTypeBanner => 'Σημαία';

  @override
  String get playlistAddFailed => 'Αποτυχία προσθήκης στη λίστα αναπαραγωγής';

  @override
  String get playlistCreateFailed => 'Η δημιουργία λίστας αναπαραγωγής απέτυχε';

  @override
  String get playlistNew => 'Νέα λίστα αναπαραγωγής';

  @override
  String get playlistCreate => 'Δημιουργώ';

  @override
  String get playlistCreateNew => 'Δημιουργία νέας λίστας αναπαραγωγής';

  @override
  String get playlistNoneFound => 'Δεν βρέθηκαν λίστες αναπαραγωγής';

  @override
  String get addToPlaylist => 'Προσθήκη στη λίστα αναπαραγωγής';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Δεν υπάρχουν διαθέσιμοι στίχοι';

  @override
  String get upNext => 'Επόμενο';

  @override
  String get playNext => 'Αναπαραγωγή επόμενου';

  @override
  String get stillWatchingContent =>
      'Η αναπαραγωγή έχει διακοπεί. Παρακολουθείς ακόμα;';

  @override
  String get stillWatchingStop => 'Διακοπή';

  @override
  String get stillWatchingContinue => 'Συνεχίζω';

  @override
  String skipSegment(String segment) {
    return 'Παράλειψη $segment';
  }

  @override
  String get liveTv => 'Ζωντανή τηλεόραση';

  @override
  String get continueWatchingAndNextUp =>
      'Συνεχίστε την παρακολούθηση & Επόμενο';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Λήψη $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Λήψη $fileName';
  }

  @override
  String get nextEpisode => 'Επόμενο Επεισόδιο';

  @override
  String get moreFromThisSeason => 'Περισσότερα από αυτή τη σεζόν';

  @override
  String get playerTooltipPlaybackSpeed => 'Ταχύτητα αναπαραγωγής';

  @override
  String get playerTooltipCastControls => 'Χειριστήρια Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Ρυθμός bit';

  @override
  String get playerTooltipEnterFullscreen => 'Μπείτε σε πλήρη οθόνη';

  @override
  String get playerTooltipExitFullscreen => 'Έξοδος από πλήρη οθόνη';

  @override
  String get playerTooltipFloatOnTop => 'Να εμφανίζεται στην επιφάνεια';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Απενεργοποιήστε το float στην κορυφή';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Τοπίο κλειδαριάς';

  @override
  String get playerTooltipUnlockOrientation => 'Επιτρέψτε την περιστροφή';

  @override
  String get playerTooltipPrevious => 'Προηγούμενο';

  @override
  String get playerTooltipSeekBack => 'Αναζητήστε πίσω';

  @override
  String get playerTooltipSeekForward => 'Αναζητήστε μπροστά';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Επισήμανση ως παρακολούθησης';

  @override
  String get contextMenuMarkUnwatched => 'Επισήμανση ως απαρατήρητος';

  @override
  String get contextMenuAddToFavorites => 'Προσθήκη στα Αγαπημένα';

  @override
  String get contextMenuRemoveFromFavorites => 'Αφαίρεση από τα Αγαπημένα';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Μεταβείτε στη σειρά';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Απόκρυψη από τη Συνέχιση παρακολούθησης';

  @override
  String get contextMenuHideFromNextUp => 'Απόκρυψη από τα Επόμενα';

  @override
  String get contextMenuAddToCollection => 'Προσθήκη σε συλλογή';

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
      'Πρόσβαση στον πίνακα διαχείρισης διακομιστή';

  @override
  String get settingsDynamicContent => 'Δυναμικό περιεχόμενο';

  @override
  String get settingsDynamicContentSubtitle =>
      'Γραμμή πολυμέσων και οπτικές επικαλύψεις';

  @override
  String get settingsAboutSubtitle =>
      'Έκδοση εφαρμογής, νομικές πληροφορίες και πιστώσεις';

  @override
  String get settingsSortServersBy => 'Ταξινόμηση διακομιστών κατά';

  @override
  String get settingsLastUsed => 'Τελευταία χρήση';

  @override
  String get settingsAlphabetical => 'Αλφαβητικός';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Να επιτρέπονται τα αυτο-υπογεγραμμένα πιστοποιητικά';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Εμπιστοσύνη σε διακομιστές που χρησιμοποιούν αυτο-υπογεγραμμένα πιστοποιητικά TLS ή πιστοποιητικά ιδιωτικής CA. Ενεργοποιήστε το μόνο για διακομιστές που ελέγχετε εσείς. Απενεργοποιεί την επαλήθευση πιστοποιητικών για όλες τις συνδέσεις.';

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
  String get settingsHomePage => 'Αρχική Σελίδα';

  @override
  String get settingsTwentyFourHourClock => '24ωρο ρολόι';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Χρησιμοποιήστε τη μορφοποίηση ώρας 24 ωρών όπου κι αν εμφανίζεται το ρολόι';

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
      'Εμφάνιση του κουμπιού τυχαίας αναπαραγωγής στη γραμμή πλοήγησης';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Εμφάνιση του κουμπιού ειδών στη γραμμή πλοήγησης';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Εμφάνιση του κουμπιού αγαπημένων στη γραμμή πλοήγησης';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Εμφάνιση του κουμπιού βιβλιοθήκες στη γραμμή πλοήγησης';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Εμφάνιση του κουμπιού Seerr στη γραμμή πλοήγησης';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Πάντα εμφάνιση των ετικετών κειμένου στην επάνω γραμμή πλοήγησης';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Εναλλαγή ορατότητας αρχικής σελίδας ανά βιβλιοθήκη. Επανεκκινήστε το Moonfin για να τεθούν σε ισχύ οι αλλαγές.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Γραμμή πολυμέσων και τοπικές προεπισκοπήσεις';

  @override
  String get settingsVisualOverlays => 'Οπτικές επικαλύψεις';

  @override
  String get settingsSeasonalSurprise => 'Εποχιακή Έκπληξη';

  @override
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Παίξτε παιχνίδια με εγγενείς πυρήνες αντί για το πρόγραμμα αναπαραγωγής ιστού EmulatorJS';

  @override
  String get emulatorCores => 'Πυρήνες Εξομοιωτή';

  @override
  String get emulatorCoresSubtitle =>
      'Λήψη συστημάτων για την εκτέλεση παιχνιδιών σε εγγενή μορφή';

  @override
  String get emulatorCoresDescription =>
      'Επιλέξτε ποια συστήματα θέλετε να εγκαταστήσετε. Οι πυρήνες παρέχονται από το project libretro και επιτρέπουν την εκτέλεση των παιχνιδιών σε εγγενή περιβάλλον αντί για το περιβάλλον ενός προγράμματος περιήγησης.';

  @override
  String get emulatorCoreDownloading => 'Λήψη';

  @override
  String get emulatorCoreUnavailable =>
      'Δεν είναι διαθέσιμο για αυτή τη συσκευή';

  @override
  String get emulatorCoreDownloadFailed =>
      'Δεν ήταν δυνατή η λήψη του πυρήνα. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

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
  String get downloadedGames => 'Ληφθέντα Παιχνίδια';

  @override
  String get downloadedGamesSubtitle =>
      'Απελευθερώστε χώρο που καταλαμβάνουν τα αρχεία παιχνιδιών';

  @override
  String get downloadedGamesDescription =>
      'Τα παιχνίδια αντιγράφονται σε αυτή τη συσκευή πριν ξεκινήσει η αναπαραγωγή τους. Διαγράψτε αυτά που έχετε ολοκληρώσει για να ελευθερώσετε χώρο. Τα αποθηκευμένα δεδομένα διατηρούνται στον διακομιστή και δεν διαγράφονται.';

  @override
  String get downloadedGamesEmpty =>
      'Δεν έχει γίνει λήψη κανένα παιχνιδιού σε αυτή τη συσκευή μέχρι στιγμής.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count παιχνίδια, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Διαγραφή Όλων';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Θέλετε να διαγράψετε το $title από αυτή τη συσκευή; Θα γίνει εκ νέου λήψη την επόμενη φορά που θα το αναπαράγετε.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Θέλετε να διαγράψετε όλα τα παιχνίδια που έχετε κατεβάσει από αυτή τη συσκευή; Θα γίνουν εκ νέου λήψη την επόμενη φορά που θα τα παίξετε.';

  @override
  String get settingsHigh => 'Ψηλά';

  @override
  String get settingsLow => 'Χαμηλός';

  @override
  String get settingsCustomPath => 'Προσαρμοσμένη διαδρομή';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Εισαγάγετε τη διαδρομή του φακέλου λήψης';

  @override
  String get settingsConcurrentDownloads => 'Ταυτόχρονες λήψεις';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Μέγιστος αριθμός στοιχείων για λήψη ταυτόχρονα.';

  @override
  String get settingsAppInfo => 'ΠΛΗΡΟΦΟΡΙΕΣ ΕΦΑΡΜΟΓΗΣ';

  @override
  String get settingsReportAnIssue => 'Αναφορά προβλήματος';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Ανοίξτε το πρόγραμμα παρακολούθησης προβλημάτων στο GitHub';

  @override
  String get settingsJoinDiscord => 'Εγγραφείτε Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Συζήτηση με την κοινότητα';

  @override
  String get settingsJoinTheDiscord => 'Εγγραφείτε στο Discord';

  @override
  String get settingsSupportMoonfin => 'Υποστήριξη Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Δωρίστε έναν καφέ στον προγραμματιστή';

  @override
  String get settingsLegal => 'ΝΟΜΙΚΟΣ';

  @override
  String get settingsLicenses => 'Άδειες';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Ειδοποιήσεις άδειας ανοιχτού κώδικα';

  @override
  String get settingsPrivacyPolicy => 'Πολιτική Απορρήτου';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Πώς χειρίζεται ο Moonfin τα δεδομένα σας';

  @override
  String get settingsCheckForUpdates => 'Ελέγξτε για Ενημερώσεις';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Ελέγξτε για την πιο πρόσφατη έκδοση Moonfin';

  @override
  String get settingsBoth => 'Και οι δύο';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Τυχαία αναπαραγωγή φίλτρου τύπου περιεχομένου';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Επιλογές κομματιών ήχου, επεξεργασίας και διέλευσης';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Αυτοματοποιημένη αναπαραγωγή και αλληλουχία';

  @override
  String get settingsSyncplaySubtitle =>
      'Λογική συγχρονισμού για ομαδικές συνεδρίες';

  @override
  String get settingsSkipIntrosAndOutros => 'Παράλειψη εισαγωγών και εξόδων;';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Αντίστροφη μέτρηση τμήματος πολυμέσων';

  @override
  String get settingsProgressBar => 'Γραμμή προόδου';

  @override
  String get settingsTimer => 'Χρονόμετρο';

  @override
  String get settingsNone => 'Κανένα';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Προτροπή χρήστη';

  @override
  String get settingsSkip => 'Παραλείπω';

  @override
  String get settingsDoNothing => 'Μην κάνετε τίποτα';

  @override
  String get settingsMaxBitrateDescription =>
      'Κλείστε τον ρυθμό μετάδοσης bit ροής. Το περιεχόμενο πάνω από αυτό το όριο θα διακωδικοποιηθεί ώστε να ταιριάζει.';

  @override
  String get settingsMaxResolutionDescription =>
      'Περιορίστε τη μέγιστη ανάλυση που θα ζητήσει η συσκευή αναπαραγωγής. Το περιεχόμενο υψηλότερης ανάλυσης θα αποκωδικοποιηθεί.';

  @override
  String get settingsPlayerZoomDescription =>
      'Πώς πρέπει να κλιμακωθεί το βίντεο ώστε να ταιριάζει στην οθόνη.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Μηχανή αναπαραγωγής (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Επιλέξτε την προεπιλεγμένη μηχανή αναπαραγωγής σε συσκευές Android TV. Οι αλλαγές ισχύουν για την επόμενη περίοδο λειτουργίας αναπαραγωγής.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (προτείνεται)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (παλαιού τύπου)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision Επιστροφή';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Συμπεριφορά για τίτλους Dolby Vision σε συσκευές χωρίς αποκωδικοποίηση Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Ρωτήστε κάθε φορά';

  @override
  String get settingsPreferHdr10Fallback => 'Προτιμήστε το εναλλακτικό HDR10';

  @override
  String get settingsPreferServerTranscode =>
      'Προτιμήστε τη διακωδικοποίηση διακομιστή';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Προφίλ 7 Απευθείας αναπαραγωγή';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Ελέγχει εάν οι ροές επιπέδου βελτίωσης προφίλ 7 Dolby Vision θα πρέπει να κατευθύνουν την αναπαραγωγή.';

  @override
  String get settingsAutoAftkrtEnabled => 'Αυτόματο';

  @override
  String get settingsEnabledOnThisDevice => 'Ενεργοποιημένο';

  @override
  String get settingsDisabledPreferTranscode => 'Ανενεργό';

  @override
  String get settingsResumeRewindDescription =>
      'Κατά τη συνέχιση της αναπαραγωγής (από τη Συνέχεια παρακολούθησης ή μια σελίδα στοιχείου πολυμέσων), πόσα δευτερόλεπτα πρέπει να επαναληφθούν;';

  @override
  String get settingsUnpauseRewindDescription =>
      'Κατά τη συνέχιση της αναπαραγωγής αφού πατήσετε το κουμπί παύσης, πόσα δευτερόλεπτα πρέπει να επαναληφθούν;';

  @override
  String get settingsSkipBackLengthDescription =>
      'Πόσα δευτερόλεπτα για να επιστρέψετε μετά το πάτημα του κουμπιού επαναφοράς.';

  @override
  String get settingsOneSecond => '1 δευτερόλεπτο';

  @override
  String get settingsThreeSeconds => '3 δευτερόλεπτα';

  @override
  String get settingsFortyFiveSeconds => '45 δευτερόλεπτα';

  @override
  String get settingsSixtySeconds => '60 δευτερόλεπτα';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Πόσα δευτερόλεπτα να μεταπηδήσετε προς τα εμπρός αφού πατήσετε το κουμπί γρήγορης προώθησης.';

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
      'Bitstream AC3 σε εξωτερικό αποκωδικοποιητή';

  @override
  String get settingsCinemaMode => 'Λειτουργία κινηματογράφου';

  @override
  String get settingsCinemaModeSubtitle =>
      'Αναπαραγωγή τρέιλερ/προ-διαφημίσεων πριν από την κύρια προβολή';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Το Extended εμφανίζει μια πλήρη κάρτα με εξώφυλλο επεισοδίου και περιγραφή. Το Minimal δείχνει μια συμπαγή επικάλυψη αντίστροφης μέτρησης. Το Disabled αποκρύπτει εντελώς το μήνυμα.';

  @override
  String get settingsShort => 'Μικρός';

  @override
  String get settingsLong => 'Μακρύς';

  @override
  String get settingsVeryLong => 'Πολύ Μακρύ';

  @override
  String get settingsVideoStartDelay => 'Καθυστέρηση έναρξης βίντεο';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Απευθείας ζωντανή τηλεόραση';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Ενεργοποίηση απευθείας αναπαραγωγής για ζωντανή τηλεόραση';

  @override
  String get settingsOpenGroups => 'Ανοίξτε τις Ομάδες';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Δημιουργήστε, εγγραφείτε ή διαχειριστείτε ομάδες SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Ενεργοποιήθηκε';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Ενεργοποιήστε τις λειτουργίες ομαδικής παρακολούθησης';

  @override
  String get settingsSyncplayButton => 'Κουμπί SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Εμφανίστε το κουμπί SyncPlay στη γραμμή πλοήγησης';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Προηγμένη διόρθωση';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ενεργοποίηση λεπτομερούς λογικής συγχρονισμού';

  @override
  String get settingsSyncplaySyncCorrection => 'Διόρθωση συγχρονισμού';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Προσαρμόστε αυτόματα την αναπαραγωγή για να παραμείνετε συγχρονισμένοι';

  @override
  String get settingsSyncplaySpeedToSync => 'Ταχύτητα για συγχρονισμό';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Χρησιμοποιήστε τη ρύθμιση ταχύτητας αναπαραγωγής για συγχρονισμό';

  @override
  String get settingsSyncplaySkipToSync => 'Μετάβαση στο Συγχρονισμός';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Χρησιμοποιήστε την αναζήτηση για συγχρονισμό';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Καθυστέρηση ελάχιστης ταχύτητας';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Καθυστέρηση μέγιστης ταχύτητας';

  @override
  String get settingsSyncplaySpeedDuration => 'Διάρκεια ταχύτητας';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Ελάχιστη καθυστέρηση παράλειψης';

  @override
  String get settingsSyncplayExtraOffset => 'Πρόσθετη αντιστάθμιση SyncPlay';

  @override
  String get onNow => 'Στο Τώρα';

  @override
  String get collections => 'Συλλογές';

  @override
  String get lastPlayed => 'Τελευταία αναπαραγωγή';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Πρόσφατα προστέθηκε το $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Πρόσφατες κυκλοφορίες: $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Αυτόματη αναπαραγωγή του επόμενου επεισοδίου';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Αυτόματη αναπαραγωγή του επόμενου επεισοδίου, όταν είναι διαθέσιμο.';

  @override
  String get skipSilenceTitle => 'Παράλειψη σιωπής';

  @override
  String get skipSilenceSubtitle =>
      'Αυτόματη παράβλεψη σιωπηρών τμημάτων ήχου όταν υποστηρίζονται από τη ροή.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Επιτρέψτε εξωτερικά ηχητικά εφέ';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Να επιτρέπεται στις εφαρμογές ισοσταθμιστή και εφέ (π.χ. Wavelet) να προσαρτώνται σε περιόδους αναπαραγωγής Media3.';

  @override
  String get disableTunnelingTitle => 'Απενεργοποίηση σήραγγας';

  @override
  String get disableTunnelingSubtitle =>
      'Αναγκαστική αναπαραγωγή χωρίς σήραγγα. Χρήσιμο σε συσκευές με ασυνέχειες ήχου/εικόνας με σήραγγα.';

  @override
  String get enableTunnelingTitle => 'Ενεργοποίηση διοχέτευσης';

  @override
  String get enableTunnelingSubtitle =>
      'Για προχωρημένους. Δρομολογεί τον ήχο και το βίντεο μέσω μιας συζευγμένης διαδρομής υλικού. Είναι απενεργοποιημένο από προεπιλογή επειδή προκαλεί διακοπές ήχου/βίντεο σε ορισμένες συσκευές.';

  @override
  String get mapDolbyVisionP7Title =>
      'Χαρτογράφηση Dolby Vision προφίλ 7 στο HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Αναπαραγωγή ροών Dolby Vision προφίλ 7 ως HEVC συμβατό με HDR10 σε συσκευές που δεν υποστηρίζουν Dolby Vision.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Χρησιμοποιήστε ενσωματωμένα στυλ υπότιτλων';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Εφαρμόστε χρώματα, γραμματοσειρές και τοποθέτηση ενσωματωμένων στο κομμάτι υπότιτλων. Απενεργοποιήστε τη χρήση των προτιμήσεων στυλ υπότιτλων.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Χρησιμοποιήστε ενσωματωμένα μεγέθη γραμματοσειράς υπότιτλων';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Εφαρμόστε υποδείξεις μεγέθους γραμματοσειράς που είναι ενσωματωμένες στο κομμάτι υπότιτλων. Απενεργοποιήστε τη χρήση του μεγέθους υποτίτλων από τις προτιμήσεις στυλ σας.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Εμφάνιση λεπτομερειών πολυμέσων';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Εμφάνιση των λεπτομερειών του επιλεγμένου στοιχείου στο επάνω μέρος των σελίδων της Βιβλιοθήκης.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings =>
      'Χρησιμοποιήστε λεπτομερείς υποεπικεφαλίδες';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Εμφάνιση λεπτομερούς ή ελάχιστου υπογράμματος στις σελίδες της Βιβλιοθήκης.';

  @override
  String get savedThemesDeleteDialogTitle => 'Διαγραφή αποθηκευμένου θέματος;';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Κατάργηση του \"$themeName\" από αυτήν την προσωρινή μνήμη της συσκευής;';
  }

  @override
  String get themeStore => 'Κατάστημα θεμάτων';

  @override
  String get themeStoreSubtitle =>
      'Περιηγηθείτε και αποθηκεύστε θέματα της κοινότητας';

  @override
  String get themeStoreDescription =>
      'Αποθηκεύστε ένα θέμα για να το χρησιμοποιείτε όπως τα υπόλοιπα αποθηκευμένα θέματά σας.';

  @override
  String get themeStoreEmpty =>
      'Δεν υπάρχουν διαθέσιμα θέματα αυτήν τη στιγμή.';

  @override
  String get themeStoreLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση του Καταστήματος θεμάτων. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get themeStoreSave => 'Αποθήκευση';

  @override
  String get themeStoreSaveAndApply => 'Αποθήκευση και εφαρμογή';

  @override
  String get themeStoreSaved => 'Αποθηκεύτηκε';

  @override
  String get themeStoreInvalidMessage =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του θέματος.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Αποθηκεύτηκε το «$themeName».';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Διαγράφηκε το \"$themeName\" από αυτήν τη συσκευή.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Δεν ήταν δυνατή η διαγραφή του \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Αποθηκευμένα θέματα';

  @override
  String get savedThemesEmpty =>
      'Δεν βρέθηκαν αποθηκευμένα θέματα για αυτόν τον διακομιστή.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Αυτήν τη στιγμή ενεργό';
  }

  @override
  String get savedThemesDeleteTooltip => 'Διαγραφή αποθηκευμένου θέματος';

  @override
  String get savedThemesManageSubtitle =>
      'Διαχειριστείτε τα ληφθέντα θέματα προσθηκών σε αυτήν τη συσκευή';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Διατήρηση';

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
  String get themeEditor => 'Επεξεργαστής θεμάτων';

  @override
  String get themeEditorSubtitle =>
      'Ανοίξτε το πρόγραμμα επεξεργασίας θεμάτων Moonfin στο πρόγραμμα περιήγησής σας';

  @override
  String get homeScreen => 'Αρχική οθόνη';

  @override
  String get bottomBar => 'Μπάρα κάτω';

  @override
  String get homeRowsStyleClassic => 'Κλασσικός';

  @override
  String get homeRowsStyleModern => 'Σύγχρονος';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Αρχικές Σειρές';

  @override
  String get rowsType => 'Τύπος σειρών';

  @override
  String get rowsTypeDescription =>
      'Το Classic διατηρεί τον τύπο εικόνας ανά σειρά και την επικάλυψη πληροφοριών. Το Modern χρησιμοποιεί σειρές από πορτραίτο σε φόντο.';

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
  String get homeRowOptions => 'Επιλογές';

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
  String get displayFavoritesRows => 'Εμφάνιση αγαπημένων σειρών';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Εμφάνιση αγαπημένων ταινιών, σειρών και άλλων αγαπημένων σειρών στις Αρχικές ενότητες.';

  @override
  String get favoritesRowSorting => 'Ταξινόμηση σειρών αγαπημένων';

  @override
  String get favoritesRowSortingDescription =>
      'Ταξινομήστε τις αγαπημένες σειρές κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Εμφάνιση σειρών συλλογών';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Εμφάνιση σειρών Συλλογών στις Αρχικές ενότητες.';

  @override
  String get collectionsRowSorting => 'Συλλογές Ταξινόμηση σειρών';

  @override
  String get collectionsRowSortingDescription =>
      'Ταξινόμηση σειρών Συλλογών κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Εμφάνιση σειρών ειδών';

  @override
  String get displayGenresRowsSubtitle =>
      'Εμφάνιση σειρών Ειδών στις Αρχικές ενότητες.';

  @override
  String get genresRowSorting => 'Είδη Ταξινόμηση σειρών';

  @override
  String get genresRowSortingDescription =>
      'Ταξινόμηση σειρών Ειδών κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Είδη Στοιχείων σειρών';

  @override
  String get genresRowItemsDescription =>
      'Εμφάνιση Ταινιών, Σειρών ή και των δύο στις σειρές Ειδών.';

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
  String get sinceYouWatchedSourceLocal => 'Προτάσεις Moonfin';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'Ομοιότητα TMDb';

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
  String get selectAllStudios => 'Επιλέξτε Όλα';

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
  String get filtersHeader => 'Φίλτρα';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Εμφάνιση σειρών λιστών αναπαραγωγής';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Εμφάνιση των σειρών λιστών αναπαραγωγής στις Ενότητες αρχικής.';

  @override
  String get playlistsRowSorting => 'Ταξινόμηση σειρών λιστών αναπαραγωγής';

  @override
  String get playlistsRowSortingDescription =>
      'Ταξινομήστε τις σειρές λιστών αναπαραγωγής κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Εμφάνιση σειρών ήχου';

  @override
  String get displayAudioRowsSubtitle =>
      'Εμφάνιση των σειρών ήχου στις Ενότητες αρχικής.';

  @override
  String get audioRowsSorting => 'Ταξινόμηση σειρών ήχου';

  @override
  String get audioRowsSortingDescription =>
      'Ταξινομήστε τις σειρές ήχου κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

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
  String get externalRowSortName => 'Ονομα';

  @override
  String get externalRowSortReleaseDate => 'Ημερομηνία κυκλοφορίας';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Τυχαία αναπαραγωγή';

  @override
  String get audioPlaylists => 'Λίστες αναπαραγωγής ήχου';

  @override
  String get appearance => 'Εμφάνιση';

  @override
  String get layout => 'Διάταξη';

  @override
  String get theme => 'Θέμα';

  @override
  String get keyboard => 'Πληκτρολόγιο';

  @override
  String get navButtons => 'Κουμπιά';

  @override
  String get rendering => 'Απόδοση';

  @override
  String get mpvConfiguration => 'Διαμόρφωση MPV';

  @override
  String get cardSize => 'Μέγεθος κάρτας';

  @override
  String get externalPlayerApp => 'Εξωτερική εφαρμογή αναπαραγωγής';

  @override
  String get externalPlayerAppDescription =>
      'Ορίστε εξωτερικό πρόγραμμα αναπαραγωγής για να ενεργοποιηθεί η επιλογή αναπαραγωγής με παρατεταμένο πάτημα';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Εμφάνιση του επιλογέα εφαρμογής κατά την έναρξη της αναπαραγωγής.';

  @override
  String get loadingInstalledPlayers => 'Φόρτωση εγκατεστημένων παικτών...';

  @override
  String get connection => 'Σύνδεση';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Διέλευση';

  @override
  String get supportedOnThisDevice => 'Υποστηρίζεται σε αυτήν τη συσκευή';

  @override
  String get notSupportedOnThisDevice =>
      'Δεν υποστηρίζεται σε αυτήν τη συσκευή';

  @override
  String get mediaPlayerBehavior => 'Συμπεριφορά Media Player';

  @override
  String get playbackEnhancements => 'Βελτιώσεις αναπαραγωγής';

  @override
  String get alwaysOn => 'Πάντα αναμμένο.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Αντικαταστήστε το Skip Outro με το Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Εμφάνιση της επικάλυψης Next Up αντί για το κουμπί Skip Outro.';

  @override
  String get playerRouting => 'Δρομολόγηση παίκτη';

  @override
  String get preferSoftwareDecoders =>
      'Προτιμήστε τους αποκωδικοποιητές λογισμικού';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Χρησιμοποιήστε FFmpeg (ήχος) και libgav1 (AV1) πριν από αποκωδικοποιητές υλικού. Απενεργοποιήστε εάν διακοπεί η μετάδοση ήχου HDMI.';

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
  String get useExternalPlayer =>
      'Χρησιμοποιήστε εξωτερική συσκευή αναπαραγωγής';

  @override
  String get useExternalPlayerSubtitle =>
      'Ανοίξτε την αναπαραγωγή βίντεο στην επιλεγμένη εξωτερική εφαρμογή στο Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Αυτόματη ουρά';

  @override
  String get preferSdhSubtitles => 'Προτιμήστε υπότιτλους SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Δώστε προτεραιότητα στα κομμάτια υποτίτλων SDH/CC κατά την αυτόματη επιλογή.';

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
  String get webDiagnostics => 'Διαγνωστικά Web';

  @override
  String get webDiagnosticsTitle => 'Moonfin Διαγνωστικά Ιστού';

  @override
  String get webDiagnosticsIntro =>
      'Χρησιμοποιήστε αυτήν τη σελίδα για να διαγνώσετε προβλήματα συνδεσιμότητας του προγράμματος περιήγησης (CORS, μικτό περιεχόμενο και ρυθμίσεις εντοπισμού).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Εντοπίστηκε αποτυχία μικτού περιεχομένου';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Εντοπίστηκε αποτυχία CORS/Προκαταρκτικής πτήσης';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Ο Moonfin εντόπισε μια σελίδα HTTPS που προσπαθεί να καλέσει μια διεύθυνση URL διακομιστή HTTP. Τα προγράμματα περιήγησης αποκλείουν αυτό το αίτημα πριν φτάσει στον διακομιστή σας.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Ο Moonfin εντόπισε μια αποτυχία αιτήματος σε επίπεδο προγράμματος περιήγησης που συνήθως προκαλείται από έλλειψη κεφαλίδων CORS ή προκαταρκτικής πτήσης στον διακομιστή πολυμέσων.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Διεύθυνση URL στόχου: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Λεπτομέρεια: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Τρέχον περιβάλλον χρόνου εκτέλεσης';

  @override
  String get webDiagnosticsOrigin => 'Προέλευση';

  @override
  String get webDiagnosticsScheme => 'Σχέδιο';

  @override
  String get webDiagnosticsPluginMode => 'Λειτουργία προσθήκης';

  @override
  String get webDiagnosticsWebRtcScan => 'Σάρωση WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl =>
      'Αναγκαστική διεύθυνση URL διακομιστή';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'Προεπιλεγμένη διεύθυνση URL διακομιστή';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Διεύθυνση URL διακομιστή μεσολάβησης Discovery';

  @override
  String get notConfigured => 'δεν έχει ρυθμιστεί';

  @override
  String get webDiagnosticsMixedContent => 'Μικτό Περιεχόμενο';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Αυτή η σελίδα φορτώνεται μέσω HTTPS, αλλά μία ή περισσότερες διαμορφωμένες διευθύνσεις URL είναι HTTP. Τα προγράμματα περιήγησης εμποδίζουν τις σελίδες HTTPS να καλούν HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Διόρθωση: εξυπηρετήστε τον διακομιστή πολυμέσων ή το τελικό σημείο του διακομιστή μεσολάβησης μέσω HTTPS ή φορτώστε το Moonfin μέσω HTTP μόνο σε αξιόπιστα τοπικά δίκτυα.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Δεν εντοπίστηκε προφανής διαμόρφωση μικτού περιεχομένου από τις τρέχουσες ρυθμίσεις χρόνου εκτέλεσης.';

  @override
  String get webDiagnosticsCorsChecklist => 'Λίστα ελέγχου CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Να επιτρέπεται η προέλευση του προγράμματος περιήγησης στο Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Συμπεριλάβετε Εξουσιοδότηση, X-Emby-Εξουσιοδότηση και X-Emby-Token στο Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Εκθέστε το Content-Range και το Accept-Ranges για συμπεριφορά ροής και αναζήτησης.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Επιστροφή 204 στις OPTIONS αιτήματα προκαταρκτικής πτήσης.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Παράδειγμα αποσπάσματος κεφαλίδας (στυλ nginx)';

  @override
  String get note => 'Σημείωμα';

  @override
  String get webDiagnosticsNonWebNote =>
      'Αυτή η διαδρομή διάγνωσης προορίζεται για εκδόσεις ιστού. Εάν το βλέπετε σε άλλη πλατφόρμα, αυτοί οι έλεγχοι ενδέχεται να μην ισχύουν.';

  @override
  String get backToServerSelect => 'Επιστροφή στον διακομιστή Επιλογή';

  @override
  String get signOutAllUsers => 'Αποσύνδεση όλων των χρηστών';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Η άδεια μικροφώνου απορρίπτεται οριστικά. Ενεργοποιήστε το στις ρυθμίσεις συστήματος.';

  @override
  String get voiceSearchPermissionRequired =>
      'Απαιτείται άδεια μικροφώνου για φωνητική αναζήτηση.';

  @override
  String get voiceSearchNoMatch => 'Δεν το έπιασα. Προσπαθήστε ξανά.';

  @override
  String get voiceSearchNoSpeechDetected => 'Δεν εντοπίστηκε ομιλία.';

  @override
  String get voiceSearchMicrophoneError => 'Σφάλμα μικροφώνου.';

  @override
  String get voiceSearchNeedsInternet =>
      'Η φωνητική αναζήτηση χρειάζεται διαδίκτυο.';

  @override
  String get voiceSearchServiceBusy =>
      'Η φωνητική υπηρεσία είναι απασχολημένη. Προσπαθήστε ξανά.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Η άδεια μικροφώνου απορρίπτεται οριστικά.';

  @override
  String get microphonePermissionDenied =>
      'Η άδεια μικροφώνου δεν επιτρέπεται.';

  @override
  String get speechRecognitionUnavailable =>
      'Η αναγνώριση ομιλίας δεν είναι διαθέσιμη σε αυτήν τη συσκευή.';

  @override
  String get openIosRoutePicker => 'Ανοίξτε το εργαλείο επιλογής διαδρομής iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Το εργαλείο επιλογής διαδρομής AirPlay δεν είναι διαθέσιμο σε αυτήν τη συσκευή.';

  @override
  String get videos => 'Βίντεο';

  @override
  String get programs => 'Προγράμματα';

  @override
  String get songs => 'Τραγούδια';

  @override
  String get photoAlbums => 'Άλμπουμ φωτογραφιών';

  @override
  String get photos => 'Φωτογραφίες';

  @override
  String get people => 'Ανθρωποι';

  @override
  String get recentlyReleasedEpisodes => 'Επεισόδια που κυκλοφόρησαν πρόσφατα';

  @override
  String get watchAgain => 'Παρακολουθήστε ξανά';

  @override
  String get guestAppearances => 'Εμφανίσεις καλεσμένων';

  @override
  String get appearancesSeerr => 'Εμφανίσεις (Seerr)';

  @override
  String get crewContributionsSeerr => 'Συμμετοχές συντελεστών (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Παρακολουθήστε με ομάδα';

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
  String get watchPartyType => 'Τύπος';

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
  String get disk => 'Δίσκος';

  @override
  String get openInBrowser => 'Άνοιγμα στο πρόγραμμα περιήγησης';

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
    return '+$count περισσότερα';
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
  String get achievementsDailyQuests => 'Καθημερινά';

  @override
  String get achievementsWeeklyQuests => 'Εβδομαδιαίος';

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
  String get achievementsAppearance => 'Εμφάνιση';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Τίτλοι';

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
  String get achievementsStatsWatched => 'Παρακολουθημένα';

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
  String get achievementsStatUsers => 'Χρήστες';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Δραστηριότητα';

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
  String get achievementsPeriodYear => 'Έτος';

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
  String get friendsDecline => 'Πτώση';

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
  String get chatGroupName => 'Όνομα ομάδας';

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
  String get chatAdmin => 'Διαχειρ';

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
  String get chatLeave => 'Αποχώρηση από την ομάδα';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Δημιουργία ομάδας';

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
      'Το ενσωματωμένο πρόγραμμα περιήγησης δεν είναι διαθέσιμο σε αυτήν την πλατφόρμα.';

  @override
  String get adminRestartServerConfirmation =>
      'Είστε βέβαιοι ότι θέλετε να κάνετε επανεκκίνηση του διακομιστή;';

  @override
  String get adminShutdownServerConfirmation =>
      'Είστε βέβαιοι ότι θέλετε να τερματίσετε τη λειτουργία του διακομιστή; Θα χρειαστεί να το επανεκκινήσετε χειροκίνητα.';

  @override
  String get internal => 'Εσωτερικός';

  @override
  String get idle => 'Αεργος';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Δεν βρέθηκαν χρήστες';

  @override
  String get adminNoUsersMatchSearch =>
      'Κανένας χρήστης δεν αντιστοιχεί στην αναζήτησή σας';

  @override
  String get adminNoDevicesFound => 'Δεν βρέθηκαν συσκευές';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Καμία συσκευή δεν ταιριάζει με τα τρέχοντα φίλτρα';

  @override
  String get remoteAccess => 'Απομακρυσμένη πρόσβαση';

  @override
  String get localOnly => 'Μόνο τοπικά';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Η φόρτωση των αναλυτικών στοιχείων πολυμέσων απέτυχε';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Συνδυασμένα αναλυτικά στοιχεία σε όλες τις βιβλιοθήκες πολυμέσων.';

  @override
  String get analyticsTopArtists => 'Κορυφαίοι καλλιτέχνες';

  @override
  String get analyticsTopAuthors => 'Κορυφαίοι Συγγραφείς';

  @override
  String get analyticsTopContributors => 'Κορυφαίοι Συντελεστές';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count βιβλιοθήκες',
      one: '1 βιβλιοθήκη',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Δεν υπάρχουν ακόμη διαθέσιμα σύνολα μέσων με ευρετήριο για αυτήν την επιλογή.';

  @override
  String get analyticsLibraryDetails => 'Στοιχεία βιβλιοθήκης';

  @override
  String get analyticsLibraryBreakdown => 'Ανάλυση βιβλιοθήκης';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Δεν υπάρχουν διαθέσιμες βιβλιοθήκες.';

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
  String get adminServerAdministrationTitle => 'Διαχείριση διακομιστή';

  @override
  String get adminServerPathData => 'Δεδομένα';

  @override
  String get adminServerPathImageCache => 'Προσωρινή μνήμη εικόνων';

  @override
  String get adminServerPathCache => 'Κρύπτη';

  @override
  String get adminServerPathLogs => 'κούτσουρα';

  @override
  String get adminServerPathMetadata => 'Μεταδεδομένα';

  @override
  String get adminServerPathTranscode => 'Διακωδικοποίηση';

  @override
  String get adminServerPathWeb => 'Ιστός';

  @override
  String get adminNoServerPathsReturned =>
      'Δεν επιστράφηκαν διαδρομές διακομιστή από αυτόν τον διακομιστή.';

  @override
  String adminPercentUsed(int percent) {
    return 'Χρησιμοποιείται $percent%';
  }

  @override
  String get userActivity => 'Δραστηριότητα χρήστη';

  @override
  String get systemEvents => 'Συμβάντα συστήματος';

  @override
  String get needsAttention => 'Χρειάζεται προσοχή';

  @override
  String get homeVideos => 'Αρχική Βίντεο';

  @override
  String get mixedContent => 'Μικτό Περιεχόμενο';

  @override
  String get homeVideosAndPhotos => 'Αρχική Βίντεο & Φωτογραφίες';

  @override
  String get mixedMoviesAndShows => 'Μικτές ταινίες και εκπομπές';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Δεν βρέθηκαν εγγραφές';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Δεν βρέθηκαν σελίδες εικόνων μέσα στο αρχείο .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Η ενσωματωμένη απόδοση απόδοσης απέτυχε ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Η απόδοση EPUB απέτυχε ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Λείπει τοπικό αρχείο για τον αναγνώστη: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status κατά το άνοιγμα δεδομένων βιβλίου από $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Δεν υπάρχει διαθέσιμο τελικό σημείο αναγνώσιμου βιβλίου';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Μη υποστηριζόμενη μορφή αρχείου κόμικ: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Το πρόσθετο εξαγωγής CBR δεν είναι διαθέσιμο σε αυτήν την πλατφόρμα.';

  @override
  String get failedToExtractCbrArchive => 'Απέτυχε η εξαγωγή του αρχείου .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Η εξαγωγή CB7 δεν είναι διαθέσιμη σε αυτήν την πλατφόρμα.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Το πρόσθετο εξαγωγής CB7 δεν είναι διαθέσιμο σε αυτήν την πλατφόρμα.';

  @override
  String get autoHdrSwitching => 'Αυτόματη εναλλαγή HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Ενεργοποιήστε αυτόματα το HDR για αναπαραγωγή βίντεο HDR και επαναφέρετε τη λειτουργία προβολής κατά την έξοδο.';

  @override
  String get whenFullscreen => 'Σε πλήρη οθόνη';

  @override
  String get changeArtwork => 'Αλλαγή γραφικών';

  @override
  String get missing => 'Λείπει';

  @override
  String get clearAllArtworkButton => 'Εκκαθάριση όλων των γραφικών;';

  @override
  String get clearAllArtworkWarning =>
      'Είστε βέβαιοι ότι θέλετε να διαγράψετε όλα τα ληφθέντα γραφικά;';

  @override
  String get confirmClear => 'Επιβεβαίωση εκκαθάρισης';

  @override
  String confirmClearMessage(String itemType) {
    return 'Είστε βέβαιοι ότι θέλετε να διαγράψετε το εξής: $itemType;';
  }

  @override
  String get uploadButton => 'Μεταφόρτωση;';

  @override
  String get resolutionLabel => 'Ανάλυση: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Εμφάνιση μόνο των γραφικών στη γλώσσα του περιβάλλοντος';

  @override
  String get confirmClearAll => 'Επιβεβαίωση εκκαθάρισης όλων';

  @override
  String get imageUploadSuccess => 'Η εικόνα μεταφορτώθηκε με επιτυχία!';

  @override
  String imageUploadFailed(String error) {
    return 'Η μεταφόρτωση της εικόνας απέτυχε: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Ο ορισμός της εικόνας απέτυχε: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Η διαγραφή της εικόνας απέτυχε: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Η εκκαθάριση όλων των γραφικών απέτυχε: $error';
  }

  @override
  String get yes => 'Ναι';

  @override
  String get posterCategory => 'Αφίσα';

  @override
  String get backdropsCategory => 'Εικόνες φόντου';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Λογότυπο';

  @override
  String get thumbnailCategory => 'Μικρογραφία';

  @override
  String get artCategory => 'Εικαστικό';

  @override
  String get discArtCategory => 'Εικαστικό δίσκου';

  @override
  String get screenshotCategory => 'Στιγμιότυπο';

  @override
  String get boxCoverCategory => 'Εξώφυλλο κουτιού';

  @override
  String get boxRearCoverCategory => 'Οπισθόφυλλο κουτιού';

  @override
  String get menuArtCategory => 'Εικαστικό μενού';

  @override
  String get confirmItemPoster => 'αφίσα';

  @override
  String get confirmItemBackdrop => 'εικόνα φόντου';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'λογότυπο';

  @override
  String get confirmItemThumbnail => 'μικρογραφία';

  @override
  String get confirmItemArt => 'εικαστικό';

  @override
  String get confirmItemDiscArt => 'εικαστικό δίσκου';

  @override
  String get confirmItemScreenshot => 'στιγμιότυπο';

  @override
  String get confirmItemBoxCover => 'εξώφυλλο κουτιού';

  @override
  String get confirmItemBoxRearCover => 'οπισθόφυλλο κουτιού';

  @override
  String get confirmItemMenuArt => 'εικαστικό μενού';

  @override
  String get resolutionAll => 'Όλες';

  @override
  String get resolutionHigh => 'Υψηλή (1080p+)';

  @override
  String get resolutionMedium => 'Μεσαία (720p)';

  @override
  String get resolutionLow => 'Χαμηλή (<720p)';

  @override
  String get sources => 'Πηγές';

  @override
  String get audiobookChapters => 'Κεφάλαια';

  @override
  String get audiobookBookmarks => 'Σελιδοδείκτες';

  @override
  String get audiobookNotes => 'Σημειώσεις';

  @override
  String get audiobookQueue => 'Ουρά';

  @override
  String get audiobookTimeline => 'Χρονολόγιο';

  @override
  String get audiobookTimelineEmpty => 'Το χρονολόγιο είναι κενό';

  @override
  String get audiobookFocusedTimeline => 'Εστιασμένο χρονολόγιο';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Εξαγωγή σελιδοδεικτών';

  @override
  String get audiobookExportNotes => 'Εξαγωγή σημειώσεων';

  @override
  String get audiobookExportAll => 'Εξαγωγή όλων';

  @override
  String audiobookExportSuccess(String path) {
    return 'Έγινε εξαγωγή στο $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Η εξαγωγή απέτυχε: $error';
  }

  @override
  String get audiobookLyrics => 'Στίχοι';

  @override
  String get audiobookAddBookmark => 'Προσθήκη σελιδοδείκτη';

  @override
  String get audiobookAddNote => 'Προσθήκη σημείωσης';

  @override
  String get audiobookEditNote => 'Επεξεργασία σημείωσης';

  @override
  String get audiobookNoteHint => 'Γράψτε μια σημείωση για αυτό το σημείο';

  @override
  String get audiobookSleepTimer => 'Χρονοδιακόπτης ύπνου';

  @override
  String get audiobookSleepOff => 'Ανενεργό';

  @override
  String get audiobookSleepEndOfChapter => 'Τέλος κεφαλαίου';

  @override
  String get audiobookSleepCustom => 'Προσαρμοσμένος';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Απομένουν $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λεπτά',
      one: '1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Ταχύτητα αναπαραγωγής';

  @override
  String get audiobookRemainingTime => 'Απομένει';

  @override
  String get audiobookElapsedTime => 'Πέρασε';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Πίσω $secondsδ';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Μπροστά $secondsδ';
  }

  @override
  String get audiobookPreviousChapter => 'Προηγούμενο κεφάλαιο';

  @override
  String get audiobookNextChapter => 'Επόμενο κεφάλαιο';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Κεφάλαιο $current από $total';
  }

  @override
  String get audiobookNoChapters => 'Χωρίς κεφάλαια';

  @override
  String get audiobookNoBookmarks => 'Δεν υπάρχουν ακόμα σελιδοδείκτες';

  @override
  String get audiobookNoNotes => 'Δεν υπάρχουν ακόμα σημειώσεις';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Προστέθηκε σελιδοδείκτης στο $position';
  }

  @override
  String get audiobookSpeedReset => 'Επαναφορά σε 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Αποθήκευση';

  @override
  String get audiobookCancel => 'Ακύρωση';

  @override
  String get audiobookDelete => 'Διαγραφή';

  @override
  String get subtitlePreferencesDescription =>
      'Αλλάξτε τις λειτουργίες υπότιτλων, τις προεπιλεγμένες γλώσσες, την εμφάνιση και τις επιλογές απόδοσης.';

  @override
  String get subtitleRendering => 'Απόδοση υπότιτλων';

  @override
  String get displayOptions => 'Επιλογές εμφάνισης';

  @override
  String get releaseDateAscending => 'Ημερομηνία κυκλοφορίας (αύξουσα)';

  @override
  String get releaseDateDescending => 'Ημερομηνία κυκλοφορίας (φθίνουσα)';

  @override
  String get groupContributions => 'Ομαδοποίηση συμμετοχών';

  @override
  String get groupMultipleRoles => 'Ομαδοποίηση πολλαπλών ρόλων';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Προειδοποίηση δικαιωμάτων εγγραφής βιβλιοθήκης';

  @override
  String get libraryWriteAccessHowToFix => 'Πώς να το διορθώσετε:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Παραχωρήστε δικαιώματα εγγραφής στον χρήστη της υπηρεσίας Jellyfin (π.χ. jellyfin ή Docker PUID/PGID) για τους φακέλους της βιβλιοθήκης πολυμέσων σας στον διακομιστή.\n\n2. Εναλλακτικά, μεταβείτε στον Πίνακα ελέγχου του Jellyfin -> Βιβλιοθήκες, επεξεργαστείτε αυτήν τη βιβλιοθήκη και απενεργοποιήστε την επιλογή «Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων», ώστε τα εξώφυλλα να αποθηκεύονται στην εσωτερική βάση δεδομένων του Jellyfin.';

  @override
  String get dismiss => 'Απόρριψη';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Η βιβλιοθήκη σας «$libraryName» έχει ρυθμιστεί να αποθηκεύει τα εξώφυλλα απευθείας στους φακέλους πολυμέσων (η επιλογή «Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων» είναι ενεργοποιημένη). Ωστόσο, το Jellyfin έλεγξε τα δικαιώματα εγγραφής και δεν έχει άδεια να γράψει αρχεία σε αυτόν τον κατάλογο:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Φαίνεται ότι το Jellyfin δεν κατάφερε να ενημερώσει τα εξώφυλλα. Η βιβλιοθήκη σας έχει ρυθμιστεί να αποθηκεύει τα εξώφυλλα απευθείας στους φακέλους πολυμέσων (η επιλογή «Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων» είναι ενεργοποιημένη). Αυτό το σφάλμα συνήθως προκύπτει όταν η διεργασία του διακομιστή Jellyfin δεν έχει άδεια να γράψει αρχεία στους καταλόγους πολυμέσων σας.';

  @override
  String get replay => 'Επανάληψη';

  @override
  String get fileInformation => 'Πληροφορίες αρχείου';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Μέγεθος: $size  •  Μορφή: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Εμφάνιση όλων των κομματιών ήχου ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Εμφάνιση όλων των κομματιών υπότιτλων ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Έλεγχος δυνατότητας απευθείας αναπαραγωγής...';

  @override
  String get directPlayCapabilityLabel => 'Δυνατότητα απευθείας αναπαραγωγής: ';

  @override
  String get forced => 'Εξαναγκασμένο';

  @override
  String get transcodeContainerNotSupported =>
      'Η μορφή κοντέινερ δεν υποστηρίζεται από το πρόγραμμα αναπαραγωγής.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Ο κωδικοποιητής βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Ο κωδικοποιητής ήχου δεν υποστηρίζεται.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Η μορφή υπότιτλων δεν υποστηρίζεται (απαιτείται εγγραφή στην εικόνα).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Το προφίλ ήχου δεν υποστηρίζεται.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Το προφίλ βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Το επίπεδο βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Η ανάλυση του βίντεο δεν υποστηρίζεται από αυτήν τη συσκευή.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Το βάθος bit του βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Ο ρυθμός καρέ του βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Ο ρυθμός bit του αρχείου υπερβαίνει το όριο ροής του προγράμματος αναπαραγωγής.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Ο ρυθμός bit του βίντεο υπερβαίνει το όριο ροής.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Ο ρυθμός bit του ήχου υπερβαίνει το όριο ροής.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Ο αριθμός των καναλιών ήχου δεν υποστηρίζεται.';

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
  String get sortAlphabetical => 'Αλφαβητικά';

  @override
  String get sortReleaseAscending => 'Σειρά κυκλοφορίας (αύξουσα)';

  @override
  String get sortReleaseDescending => 'Σειρά κυκλοφορίας (φθίνουσα)';

  @override
  String get sortCustomDragDrop => 'Προσαρμοσμένη (μεταφορά και απόθεση)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Επιλογές ταξινόμησης λίστας αναπαραγωγής';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Επαναφορά ταξινόμησης';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Νέα παρακολούθηση Σ$season:Ε$episode';
  }

  @override
  String get rewatchPlaylist => 'Νέα παρακολούθηση λίστας αναπαραγωγής';

  @override
  String get noSubtitlesFound => 'Δεν βρέθηκαν υπότιτλοι.';

  @override
  String get adminControls => 'Στοιχεία ελέγχου διαχειριστή';

  @override
  String get impellerRendering => 'Μηχανή απόδοσης (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Το Impeller είναι ο σύγχρονος επεξεργαστής απόδοσης GPU του Flutter, για πιο ομαλά κινούμενα γραφικά και λιγότερα κολλήματα. Σε ορισμένα TV box και παλαιότερες GPU μπορεί να προκαλέσει προβλήματα εμφάνισης ή μαύρο βίντεο· απενεργοποιήστε το αν παρατηρήσετε κάτι τέτοιο. Το Αυτόματο επιλέγει την καλύτερη προεπιλογή για τη συσκευή σας. Επανεκκινήστε το Moonfin για να εφαρμοστεί.';

  @override
  String get impellerAuto => 'Αυτόματο';

  @override
  String get impellerOn => 'Ενεργό';

  @override
  String get impellerOff => 'Ανενεργό';

  @override
  String get impellerRestartTitle => 'Απαιτείται επανεκκίνηση';

  @override
  String get impellerRestartMessage =>
      'Το Moonfin πρέπει να επανεκκινήσει για να αλλάξει η μηχανή απόδοσης. Κλείστε την εφαρμογή τώρα και ανοίξτε την ξανά για να εφαρμοστεί.';

  @override
  String get impellerCloseNow => 'Κλείσιμο εφαρμογής τώρα';

  @override
  String get adminRefreshLibrary => 'Ανανέωση βιβλιοθήκης';

  @override
  String get adminRefreshAllLibraries => 'Ανανέωση όλων των βιβλιοθηκών';

  @override
  String get adminRepoSortDateOldest =>
      'Ημερομηνία προσθήκης (παλαιότερα πρώτα)';

  @override
  String get adminRepoSortDateNewest => 'Ημερομηνία προσθήκης (νεότερα πρώτα)';

  @override
  String get adminRepoSortNameAsc => 'Αλφαβητικά (Α έως Ω)';

  @override
  String get adminRepoSortNameDesc => 'Αλφαβητικά (Ω έως Α)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Φόρτωση αναλυτικών στοιχείων διακομιστή... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Ίδια με την πηγή';

  @override
  String get imdbTop250Movies => 'IMDb: Κορυφαίες 250 ταινίες';

  @override
  String get imdbTop250TvShows => 'IMDb: Κορυφαίες 250 τηλεοπτικές σειρές';

  @override
  String get imdbMostPopularMovies => 'IMDb: Δημοφιλέστερες ταινίες';

  @override
  String get imdbMostPopularTvShows =>
      'IMDb: Δημοφιλέστερες τηλεοπτικές σειρές';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb: Ταινίες με τη χαμηλότερη βαθμολογία';

  @override
  String get imdbTopEnglishMovies => 'IMDb: Κορυφαίες αγγλόφωνες ταινίες';

  @override
  String get addToWatchlist => 'Προσθήκη στη λίστα παρακολούθησης';

  @override
  String get removeFromWatchlist => 'Κατάργηση από τη λίστα παρακολούθησης';

  @override
  String get watchlistUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της λίστας παρακολούθησης';

  @override
  String get adminSearchParameters => 'Παράμετροι Αναζήτησης';

  @override
  String get adminCurrentMetadata => 'Τρέχοντα Μεταδεδομένα';

  @override
  String get adminLabelYear => 'Έτος';

  @override
  String get adminReplaceImages => 'Αντικατάσταση υπαρχουσών εικόνων';

  @override
  String get adminBackToSearch => 'Επιστροφή στα Κριτήρια Αναζήτησης';

  @override
  String get grouping => 'Grouping';

  @override
  String get groupByType => 'Group by Type';

  @override
  String get playlistTypes => 'Playlist Types';

  @override
  String get playlistTypeVideo => 'Βίντεο';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'Ηχητικό βιβλίο';

  @override
  String get playlistTypeBook => 'Βιβλίο';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Λίστες αναπαραγωγής ήχου';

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
  String get filterTrailers => 'Τρέιλερ';

  @override
  String get filterExtras => 'Πρόσθετα';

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
  String get seerrOriginalLanguage => 'Γλώσσα Πρωτότυπου';

  @override
  String get seerrRuntime => 'Χρόνος εκτέλεσης';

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
  String get setupStyleClassic => 'Κλασικό';

  @override
  String get setupStyleModern => 'Μοντέρνο';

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
  String get setupStylePremiere => 'Πρεμιέρα';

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
  String get autoDownloadKeepAll => 'Ολοι';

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
  String get autoDownloadDeleteNever => 'Ποτέ';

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
  String get downloadNotificationRunning => 'Λήψη';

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
  String get animationSpeedMedium => 'Μέσον';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Ανενεργό';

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
  String get bottomNavbarTabsAutomatic => 'Αυτόματο';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'Διαθέσιμος';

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
  String get integrations => 'Ενσωματώσεις';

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
  String get settingsAdvancedSection => 'Προχωρημένος';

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
  String get playlistSortReleaseDate => 'Ημερομηνία κυκλοφορίας';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Χρόνος εκτέλεσης';

  @override
  String get playlistSortLastPlayed => 'Τελευταία αναπαραγωγή';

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
  String get librarySortAlbum => 'Αλμπουμ';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Είδος';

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
  String get detailsBackdropFit => 'Κατάλληλος';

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
  String get recordPromptNow => 'Τώρα';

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
  String get siloApproveSignInApprove => 'Εγκρίνω';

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
  String get musicSortYear => 'Έτος';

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
  String get calendarSettingsView => 'Θέα';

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
  String get calendarSettingsSpecials => 'Ειδικά';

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
  String get calendarSettingsColorByType => 'Τύπος';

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
  String get calendarSettingsActions => 'Δράσεις';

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
  String get afterHoursPlay => 'Αναπαραγωγή';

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
  String get afterHoursStart => 'Έναρξη';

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
  String get afterHoursCastStatic => 'Στατικό';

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
  String get topNavbarStyleClassic => 'Κλασικό';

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
  String get sidebarStyleClassic => 'Κλασικό';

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
  String get sharedKeep => 'Διατήρηση';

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
  String get originalTitleModeOff => 'Ανενεργό';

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
  String get readerThemeOriginal => 'Πρωτότυπο';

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
  String get readerFontMono => 'Μονοφωνικό';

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
  String get readerFontBook => 'Βιβλίο';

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
